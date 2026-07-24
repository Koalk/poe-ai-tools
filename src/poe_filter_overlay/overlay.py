"""Apply a build's overlay rules onto a parsed NeverSink FilterDocument.

Design constraints (see README for the full rationale):

- Existing segments are never reordered, edited, or removed. Rules only ever
  insert new RuleBlock segments immediately before an anchor's insertion
  point, which is what keeps hardcore safety catches intact and guarantees
  first-match priority for the new rules.
- Leveling rules self-expire via an `AreaLevel <= N` condition rendered onto
  the inserted block, instead of a manual "delete this later" step.
- `verify_or_insert` rules first check whether any existing rule block
  already references the target BaseType; if so, nothing is inserted and
  the match is reported for the user to sanity-check instead of guessing
  whether the existing tiering is "good enough".
- Re-running apply on an already-overlaid document is a no-op per rule
  (idempotency via a per-rule marker comment containing the rule id).
"""

from __future__ import annotations

from .anchors import find_anchors
from .model import (
    BuildConfig,
    FilterDocument,
    OverlayResult,
    OverlayRule,
    RuleBlock,
    Segment,
    SummaryEntry,
    TextSegment,
)

_LAYER_LABELS = {"leveling": "LEVELING", "endgame": "ENDGAME"}


def marker_comment(rule: OverlayRule) -> str:
    label = _LAYER_LABELS.get(rule.layer, rule.layer.upper())
    return f"# --- {label} RULE: {rule.id} ---"


def _rule_already_applied(document: FilterDocument, rule: OverlayRule) -> bool:
    needle = marker_comment(rule)
    for segment in document.segments:
        if isinstance(segment, TextSegment):
            if any(needle in line for line in segment.lines):
                return True
    return False


def _find_existing_block_for_base_type(
    document: FilterDocument, base_type: str
) -> RuleBlock | None:
    for block in document.rule_blocks():
        if block.contains_unique_base_type(base_type):
            return block
    return None


def _render_rule_block(rule: OverlayRule) -> RuleBlock:
    raw_lines = [line for line in rule.block_text.splitlines() if line.strip() != ""]
    if not raw_lines:
        raise ValueError(f"rule {rule.id!r} has an empty block_text")

    header, body = raw_lines[0], raw_lines[1:]
    body = [f"\t{line.strip()}" for line in body]

    if rule.area_level_max is not None and not any(
        "AreaLevel" in line for line in body
    ):
        body.insert(0, f"\tAreaLevel <= {rule.area_level_max}")

    lines = [header + "\n", *[line + "\n" for line in body]]
    return RuleBlock(lines=lines)


def apply_rules(document: FilterDocument, build: BuildConfig) -> OverlayResult:
    anchors = find_anchors(document)
    summary: list[SummaryEntry] = []

    # Group rendered insertions by the segment index they must precede, so a
    # single forward pass over the original segments can splice everything
    # in without needing to recompute indices as the list grows.
    insertions: dict[int, list[Segment]] = {}

    for rule in build.all_rules():
        if _rule_already_applied(document, rule):
            summary.append(
                SummaryEntry(
                    rule_id=rule.id,
                    layer=rule.layer,
                    status="already_applied",
                    detail="marker comment already present; skipped",
                )
            )
            continue

        if rule.mode == "verify_or_insert":
            if rule.base_type_check is None:
                raise ValueError(
                    f"rule {rule.id!r} uses verify_or_insert but has no base_type_check"
                )
            existing = _find_existing_block_for_base_type(document, rule.base_type_check)
            if existing is not None:
                summary.append(
                    SummaryEntry(
                        rule_id=rule.id,
                        layer=rule.layer,
                        status="confirmed_existing",
                        detail=f"already handled by: {existing.header}",
                    )
                )
                continue

        anchor = anchors.get(rule.anchor_section)
        if anchor is None:
            raise KeyError(
                f"rule {rule.id!r} targets unknown section {rule.anchor_section!r} "
                "(no fenced section banner with that id was found)"
            )

        marker = marker_comment(rule)
        segments_to_insert: list[Segment] = [
            TextSegment(lines=[marker + "\n"]),
            _render_rule_block(rule),
            TextSegment(lines=["\n"]),
        ]
        insertions.setdefault(anchor.insert_segment_index, []).extend(segments_to_insert)

        summary.append(
            SummaryEntry(
                rule_id=rule.id,
                layer=rule.layer,
                status="inserted",
                detail=f"before section [{rule.anchor_section}] {anchor.title}",
            )
        )

    new_segments: list[Segment] = []
    for idx, segment in enumerate(document.segments):
        new_segments.extend(insertions.get(idx, []))
        new_segments.append(segment)
    # Anchors pointing past the end of the document (section not found /
    # tail of file) are handled by find_anchors returning len(segments); that
    # index never occurs in the loop above, so append leftovers explicitly.
    new_segments.extend(insertions.get(len(document.segments), []))

    return OverlayResult(document=FilterDocument(segments=new_segments), summary=summary)

"""Locate insertion points using NeverSink's numbered section banners.

NeverSink wraps every section header in a fence of repeated `=` (top-level,
`[[NNNN]]`) or `-` (sub-section, `[NNNN]`) characters, e.g.:

    #===============================================================
    # [[0100]] Global overriding rules
    #===============================================================

    #------------------------------------
    #   [5304] Attack Wand Progression
    #------------------------------------

The same `[[NNNN]]`/`[NNNN]` id also appears, unfenced, in the file's table
of contents near the top. We only treat a fenced occurrence as a real
section anchor so the ToC doesn't shadow the real insertion point.

An anchor's insertion point is the index of the first RuleBlock segment that
follows the banner — inserting immediately before it guarantees a new rule
is checked ahead of every existing rule in that section (first-match-wins).
"""

from __future__ import annotations

import re

from .model import Anchor, FilterDocument, RuleBlock, TextSegment

_FENCE_EQ = re.compile(r"^#=+\s*$")
_FENCE_DASH = re.compile(r"^#-+\s*$")
_TOP_HEADER = re.compile(r"^#\s*\[\[(\d{4})\]\]\s*(.*?)\s*$")
_SUB_HEADER = re.compile(r"^#\s*\[(\d{4})\]\s*(.*?)\s*$")


def find_anchors(document: FilterDocument) -> dict[str, Anchor]:
    anchors: dict[str, Anchor] = {}

    for seg_index, segment in enumerate(document.segments):
        if not isinstance(segment, TextSegment):
            continue

        stripped_lines = [line.rstrip("\r\n") for line in segment.lines]

        for i, line in enumerate(stripped_lines):
            match = _TOP_HEADER.match(line) or _SUB_HEADER.match(line)
            if match is None:
                continue

            section_id, title = match.group(1), match.group(2)
            if section_id in anchors:
                continue

            prev_line = stripped_lines[i - 1] if i > 0 else ""
            next_line = (
                stripped_lines[i + 1] if i + 1 < len(stripped_lines) else ""
            )
            is_top_fenced = bool(_FENCE_EQ.match(prev_line) and _FENCE_EQ.match(next_line))
            is_sub_fenced = bool(_FENCE_DASH.match(prev_line) and _FENCE_DASH.match(next_line))
            if not (is_top_fenced or is_sub_fenced):
                continue

            insert_index = _next_rule_block_index(document, seg_index)
            anchors[section_id] = Anchor(
                section_id=section_id,
                title=title,
                insert_segment_index=insert_index,
            )

    return anchors


def _next_rule_block_index(document: FilterDocument, from_segment_index: int) -> int:
    for idx in range(from_segment_index + 1, len(document.segments)):
        if isinstance(document.segments[idx], RuleBlock):
            return idx
    return len(document.segments)

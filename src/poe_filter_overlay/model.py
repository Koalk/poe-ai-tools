"""Data model for filter documents, overlay rules, and build configs."""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Literal, Union


@dataclass(frozen=True)
class TextSegment:
    """A run of raw lines that is not part of a Show/Hide rule block.

    Covers banners, table-of-contents comments, blank-line separators, etc.
    Lines are stored with their original line terminators so the document
    round-trips byte-for-byte when unchanged.
    """

    lines: list[str]


@dataclass(frozen=True)
class RuleBlock:
    """A single Show/Hide rule block, stored as raw lines (header + body)."""

    lines: list[str]

    @property
    def header(self) -> str:
        return self.lines[0].strip()

    def contains_unique_base_type(self, base_type: str) -> bool:
        """Whether this block is a Unique-rarity rule covering `base_type`.

        Every current `verify_or_insert` use case (Honourhome, Allelopathy,
        Cane of Unravelling, ...) is about confirming a *unique* item is
        elevated, and several uniques share a BaseType with unrelated rares
        (e.g. "Sorcerer Gloves" is both Allelopathy and plain rare gloves).
        Requiring `Rarity Unique` in the same block avoids false positives
        against generic rare/magic rules for the same base.
        """
        needle = f'"{base_type}"'
        body = self.lines[1:]
        has_base_type = any(needle in line for line in body)
        has_unique_rarity = any("Rarity Unique" in line for line in body)
        return has_base_type and has_unique_rarity


Segment = Union[TextSegment, RuleBlock]


@dataclass
class FilterDocument:
    """An ordered sequence of segments that make up a `.filter` file."""

    segments: list[Segment]

    def render(self) -> str:
        parts: list[str] = []
        for segment in self.segments:
            parts.extend(segment.lines)
        return "".join(parts)

    def rule_blocks(self) -> list[RuleBlock]:
        return [s for s in self.segments if isinstance(s, RuleBlock)]


@dataclass(frozen=True)
class Anchor:
    """An insertion point derived from one of NeverSink's numbered sections."""

    section_id: str
    title: str
    insert_segment_index: int


Layer = Literal["leveling", "endgame"]
Mode = Literal["insert", "verify_or_insert"]


@dataclass
class OverlayRule:
    """One build-specific rule to overlay onto a NeverSink filter."""

    id: str
    layer: Layer
    anchor_section: str
    block_text: str
    mode: Mode = "insert"
    area_level_max: int | None = None
    base_type_check: str | None = None
    notes: str = ""


@dataclass
class BuildConfig:
    """A build's full personalization data, loaded from a YAML file."""

    name: str
    league: str
    source_build_guide: str | None
    leveling_rules: list[OverlayRule] = field(default_factory=list)
    endgame_rules: list[OverlayRule] = field(default_factory=list)
    vendor_tips: list[str] = field(default_factory=list)
    hardcore_notes: list[str] = field(default_factory=list)
    platform: str = "PC"
    game_type: str = "Path of Exile"
    public: bool = False
    description: str | None = None

    def all_rules(self) -> list[OverlayRule]:
        return [*self.leveling_rules, *self.endgame_rules]


@dataclass
class SummaryEntry:
    """One line of the human-readable apply summary."""

    rule_id: str
    layer: Layer
    status: Literal["inserted", "confirmed_existing", "already_applied"]
    detail: str = ""


@dataclass
class OverlayResult:
    document: FilterDocument
    summary: list[SummaryEntry]

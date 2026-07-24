"""Parse `.filter` text into a FilterDocument and render it back.

NeverSink filters are first-match-wins sequences of Show/Hide rule blocks
interleaved with comments and blank lines. We split the file into an ordered
list of segments (TextSegment | RuleBlock), each holding its original raw
lines (with line terminators). Rendering just concatenates every segment's
lines back together, so an unmodified document round-trips byte-for-byte.
"""

from __future__ import annotations

from .model import FilterDocument, RuleBlock, Segment, TextSegment


def _is_block_header(line: str) -> bool:
    stripped = line.strip()
    return stripped.startswith("Show") or stripped.startswith("Hide")


def parse_filter(text: str) -> FilterDocument:
    raw_lines = text.splitlines(keepends=True)

    segments: list[Segment] = []
    current_text: list[str] = []
    current_block: list[str] | None = None

    def flush_text() -> None:
        nonlocal current_text
        if current_text:
            segments.append(TextSegment(lines=current_text))
            current_text = []

    def flush_block() -> None:
        nonlocal current_block
        if current_block is not None:
            segments.append(RuleBlock(lines=current_block))
            current_block = None

    for line in raw_lines:
        stripped = line.strip()
        if _is_block_header(line):
            flush_block()
            flush_text()
            current_block = [line]
        elif current_block is not None and stripped != "":
            current_block.append(line)
        else:
            flush_block()
            current_text.append(line)

    flush_block()
    flush_text()

    return FilterDocument(segments=segments)


def render_filter(document: FilterDocument) -> str:
    return document.render()

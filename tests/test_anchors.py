from pathlib import Path

from poe_filter_overlay.anchors import find_anchors
from poe_filter_overlay.model import RuleBlock
from poe_filter_overlay.parser import parse_filter

FIXTURES = Path(__file__).parent / "fixtures"


def _document():
    text = (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")
    return parse_filter(text)


def test_finds_top_level_and_sub_section_anchors():
    anchors = find_anchors(_document())
    assert set(anchors) == {"0100", "4700", "4701", "5300", "5302", "5304", "5307"}


def test_toc_occurrence_is_not_mistaken_for_the_anchor():
    document = _document()
    anchors = find_anchors(document)
    # The ToC lists every id, unfenced, before any of the real fenced banners.
    # The real [[4700]] banner (fenced) is well after the ToC block, and its
    # insertion point must point at the Soldier Helmet rule block, not at
    # anything inside the ToC's own TextSegment.
    anchor = anchors["4701"]
    target_segment = document.segments[anchor.insert_segment_index]
    assert isinstance(target_segment, RuleBlock)
    assert 'BaseType == "Soldier Helmet"' in "".join(target_segment.lines)


def test_insert_index_points_at_first_rule_block_in_section():
    document = _document()
    anchors = find_anchors(document)
    anchor = anchors["5304"]
    target = document.segments[anchor.insert_segment_index]
    assert isinstance(target, RuleBlock)
    assert 'BaseType == "Somatic Wand"' in "".join(target.lines)

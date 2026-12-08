from pathlib import Path

from poe_filter_overlay.model import RuleBlock, TextSegment
from poe_filter_overlay.parser import parse_filter, render_filter

FIXTURES = Path(__file__).parent / "fixtures"
VENDOR_REGULAR = (
    Path(__file__).parent.parent
    / "vendor"
    / "poe1"
    / "neversink-filter"
    / "NeverSink's filter - 1-REGULAR.filter"
)


def test_round_trip_is_byte_identical():
    text = (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")
    document = parse_filter(text)
    assert render_filter(document) == text


def test_round_trip_real_submodule_file_smoke():
    if not VENDOR_REGULAR.is_file():
        return  # submodule not checked out in this environment
    text = VENDOR_REGULAR.read_text(encoding="utf-8")
    document = parse_filter(text)
    assert render_filter(document) == text
    assert len(document.rule_blocks()) > 100


def test_rule_blocks_are_identified():
    text = (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")
    document = parse_filter(text)
    blocks = document.rule_blocks()
    assert len(blocks) == 6
    assert blocks[0].header.startswith("Show")


def test_text_segments_preserve_banners():
    text = (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")
    document = parse_filter(text)
    joined_text_lines = "".join(
        "".join(seg.lines) for seg in document.segments if isinstance(seg, TextSegment)
    )
    assert "[[4700]] Uniques" in joined_text_lines
    assert "[5304] Attack Wand Progression" in joined_text_lines


def test_rule_block_contains_unique_base_type():
    block = RuleBlock(
        lines=[
            "Show\n",
            '\tRarity Unique\n',
            '\tBaseType == "Soldier Helmet"\n',
        ]
    )
    assert block.contains_unique_base_type("Soldier Helmet")
    assert not block.contains_unique_base_type("Sorcerer Gloves")


def test_rule_block_base_type_without_unique_rarity_is_not_confirmed():
    block = RuleBlock(
        lines=[
            "Show\n",
            "\tRarity Rare\n",
            '\tBaseType == "Sorcerer Gloves"\n',
        ]
    )
    assert not block.contains_unique_base_type("Sorcerer Gloves")

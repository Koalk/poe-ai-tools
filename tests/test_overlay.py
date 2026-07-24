from pathlib import Path

from poe_filter_overlay.model import BuildConfig, OverlayRule, RuleBlock
from poe_filter_overlay.overlay import apply_rules, marker_comment
from poe_filter_overlay.parser import parse_filter, render_filter

FIXTURES = Path(__file__).parent / "fixtures"


def _document():
    text = (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")
    return parse_filter(text)


def _base_text():
    return (FIXTURES / "sample_neversink.filter").read_text(encoding="utf-8")


def test_insert_rule_lands_before_anchor_and_renders_area_level():
    rule = OverlayRule(
        id="test_wand_rule",
        layer="leveling",
        anchor_section="5304",
        area_level_max=28,
        block_text="Show\n\tClass == \"Wands\"\n\tRarity Magic Rare\n\tSetFontSize 45",
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, leveling_rules=[rule])

    result = apply_rules(_document(), build)
    rendered = result.document.render()

    assert marker_comment(rule) in rendered
    assert "AreaLevel <= 28" in rendered

    marker_pos = rendered.index(marker_comment(rule))
    wand_progression_pos = rendered.index('BaseType == "Somatic Wand"')
    assert marker_pos < wand_progression_pos

    assert len(result.summary) == 1
    assert result.summary[0].status == "inserted"


def test_existing_blocks_are_never_reordered_or_dropped():
    rule = OverlayRule(
        id="test_wand_rule",
        layer="leveling",
        anchor_section="5304",
        area_level_max=28,
        block_text="Show\n\tClass == \"Wands\"\n\tSetFontSize 45",
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, leveling_rules=[rule])

    original_headers = [b.header for b in _document().rule_blocks()]
    result = apply_rules(_document(), build)

    # The inserted rule's bare "Show" header never collides with NeverSink's
    # own headers (which all carry a "# ..." comment suffix), so filtering
    # the result down to headers that match an original one recovers the
    # original sequence untouched, in its original relative order.
    surviving_original_headers = [
        b.header for b in result.document.rule_blocks() if b.header in original_headers
    ]
    assert surviving_original_headers == original_headers


def test_verify_or_insert_confirms_existing_unique_without_inserting():
    rule = OverlayRule(
        id="honourhome_check",
        layer="leveling",
        anchor_section="4701",
        mode="verify_or_insert",
        base_type_check="Soldier Helmet",
        block_text='Show\n\tRarity Unique\n\tBaseType == "Soldier Helmet"',
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, leveling_rules=[rule])

    result = apply_rules(_document(), build)

    assert result.summary[0].status == "confirmed_existing"
    assert marker_comment(rule) not in result.document.render()
    # No new rule block was added.
    assert len(result.document.rule_blocks()) == len(_document().rule_blocks())


def test_verify_or_insert_inserts_when_base_type_absent():
    rule = OverlayRule(
        id="missing_unique_check",
        layer="endgame",
        anchor_section="4701",
        mode="verify_or_insert",
        base_type_check="Ezomyte Staff",
        block_text='Show\n\tRarity Unique\n\tBaseType == "Ezomyte Staff"',
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, endgame_rules=[rule])

    result = apply_rules(_document(), build)

    assert result.summary[0].status == "inserted"
    assert marker_comment(rule) in result.document.render()


def test_reapplying_is_idempotent():
    rule = OverlayRule(
        id="test_wand_rule",
        layer="leveling",
        anchor_section="5304",
        area_level_max=28,
        block_text="Show\n\tClass == \"Wands\"\n\tSetFontSize 45",
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, leveling_rules=[rule])

    first = apply_rules(_document(), build)
    second = apply_rules(first.document, build)

    assert second.summary[0].status == "already_applied"
    assert first.document.render() == second.document.render()


def test_unknown_anchor_raises():
    import pytest

    rule = OverlayRule(
        id="bad_rule",
        layer="leveling",
        anchor_section="9999",
        block_text="Show\n\tClass == \"Wands\"",
    )
    build = BuildConfig(name="Test Build", league="Test", source_build_guide=None, leveling_rules=[rule])

    with pytest.raises(KeyError):
        apply_rules(_document(), build)

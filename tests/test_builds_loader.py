from pathlib import Path

import pytest

from poe_filter_overlay.builds.loader import load_build

REPO_ROOT = Path(__file__).parent.parent
REAL_BUILD = REPO_ROOT / "builds" / "poe1" / "ed_contagion_occultist_3_29.yaml"


def test_loads_real_build_file():
    build = load_build(REAL_BUILD)
    assert build.name == "ED/Contagion Occultist 3.29"
    assert build.league == "Curse of the Allflame"
    assert len(build.leveling_rules) >= 1
    assert len(build.endgame_rules) >= 1
    assert build.vendor_tips
    assert build.hardcore_notes


def test_real_build_rules_have_required_fields():
    build = load_build(REAL_BUILD)
    for rule in build.all_rules():
        assert rule.id
        assert rule.anchor_section
        assert rule.block_text.strip().startswith("Show")
        if rule.mode == "verify_or_insert":
            assert rule.base_type_check


def test_missing_required_field_raises(tmp_path):
    bad_file = tmp_path / "bad.yaml"
    bad_file.write_text("league: Test\n", encoding="utf-8")
    with pytest.raises(ValueError):
        load_build(bad_file)


def test_verify_or_insert_without_base_type_check_raises(tmp_path):
    bad_file = tmp_path / "bad.yaml"
    bad_file.write_text(
        """
name: Test
league: Test
layers:
  leveling:
    - id: rule1
      anchor_section: "5304"
      mode: verify_or_insert
      block_text: "Show\\n\\tClass == \\"Wands\\""
""",
        encoding="utf-8",
    )
    with pytest.raises(ValueError):
        load_build(bad_file)

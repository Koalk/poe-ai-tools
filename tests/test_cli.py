from pathlib import Path

import pytest

from poe_filter_overlay.cli import main

REPO_ROOT = Path(__file__).parent.parent
VENDOR_PATH = REPO_ROOT / "vendor" / "poe1" / "neversink-filter"


def _vendor_available() -> bool:
    return (VENDOR_PATH / "NeverSink's filter - 1-REGULAR.filter").is_file()


@pytest.mark.skipif(not _vendor_available(), reason="submodule not checked out")
def test_apply_check_against_real_submodule_prints_summary(capsys):
    exit_code = main(
        [
            "apply",
            "--build",
            "ed_contagion_occultist_3_29",
            "--strictness",
            "regular",
            "--neversink-path",
            str(VENDOR_PATH),
            "--check",
        ]
    )
    captured = capsys.readouterr()
    assert exit_code == 0
    assert "Overlay summary for build 'ED/Contagion Occultist 3.29'" in captured.out
    assert "wand_flat_elemental_early" in captured.out


@pytest.mark.skipif(not _vendor_available(), reason="submodule not checked out")
def test_apply_writes_output_file(tmp_path):
    output_path = tmp_path / "personalized.filter"
    exit_code = main(
        [
            "apply",
            "--build",
            "ed_contagion_occultist_3_29",
            "--strictness",
            "regular",
            "--neversink-path",
            str(VENDOR_PATH),
            "--output",
            str(output_path),
        ]
    )
    assert exit_code == 0
    assert output_path.is_file()
    content = output_path.read_text(encoding="utf-8")
    assert "wand_flat_elemental_early" in content


@pytest.mark.skipif(not _vendor_available(), reason="submodule not checked out")
def test_apply_writes_account_header(tmp_path):
    output_path = tmp_path / "personalized.filter"
    exit_code = main(
        [
            "apply",
            "--build",
            "ed_contagion_occultist_3_29",
            "--strictness",
            "semi_strict",
            "--neversink-path",
            str(VENDOR_PATH),
            "--output",
            str(output_path),
        ]
    )
    assert exit_code == 0
    content = output_path.read_text(encoding="utf-8")
    lines = content.splitlines()
    assert lines[0] == "# --- Account upload fields (copy-paste into pathofexile.com/item-filter) ---"
    assert any(line.startswith("# Filter Name: ED/Contagion Occultist 3.29") for line in lines)
    assert any(line.startswith("# Platform: PC") for line in lines)
    assert any(line.startswith("# Game Type: Path of Exile") for line in lines)
    assert any(line.startswith("# Public: No") for line in lines)
    assert any(line.startswith("# Description:") for line in lines)
    assert any(line.startswith("# Filter Version:") and "Semi-Strict" in line for line in lines)
    assert any(line.startswith("# Validate Current Game Version: Yes") for line in lines)


def test_apply_requires_output_or_check():
    with pytest.raises(SystemExit):
        main(
            [
                "apply",
                "--build",
                "ed_contagion_occultist_3_29",
                "--strictness",
                "regular",
                "--neversink-path",
                str(VENDOR_PATH),
            ]
        )


def test_unknown_strictness_raises():
    with pytest.raises(SystemExit):
        main(
            [
                "apply",
                "--build",
                "ed_contagion_occultist_3_29",
                "--strictness",
                "nonsense",
                "--neversink-path",
                str(VENDOR_PATH),
                "--check",
            ]
        )


POE2_VENDOR_PATH = REPO_ROOT / "vendor" / "poe2" / "neversink-filter"


def _poe2_vendor_available() -> bool:
    return (POE2_VENDOR_PATH / "NeverSink's filter 2 - 1-REGULAR.filter").is_file()


@pytest.mark.skipif(not _poe2_vendor_available(), reason="PoE2 submodule not checked out")
def test_poe2_game_uses_poe2_filenames_and_build_folder(tmp_path):
    output_path = tmp_path / "poe2.filter"
    exit_code = main(
        [
            "apply",
            "--game",
            "poe2",
            "--build",
            "storm_blade_master_at_arms_1_0",
            "--strictness",
            "uber_plus_strict",
            "--neversink-path",
            str(POE2_VENDOR_PATH),
            "--output",
            str(output_path),
        ]
    )
    assert exit_code == 0
    content = output_path.read_text(encoding="utf-8")
    assert "# Game Type: Path of Exile 2" in content
    assert 'Class == "One Hand Swords" "Two Hand Swords" "Targes"' in content

from pathlib import Path

import pytest

from poe_filter_overlay.cli import main

REPO_ROOT = Path(__file__).parent.parent
VENDOR_PATH = REPO_ROOT / "vendor" / "neversink-filter"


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

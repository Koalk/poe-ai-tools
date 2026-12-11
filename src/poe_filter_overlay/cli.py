"""CLI: overlay a build's rules onto a NeverSink filter variant.

    poe-filter-overlay apply --build ed_contagion_occultist_3_29 \\
        --strictness regular --neversink-path vendor/poe1/neversink-filter \\
        --output out/poe1/my-personalized.filter

    poe-filter-overlay apply --game poe2 --build storm_blade_master_at_arms_1_0 \\
        --strictness regular --output out/poe2/storm-blade-regular.filter

Add --check to print the summary without writing an output file — useful for
sanity-checking anchors/rules against a newly-updated NeverSink submodule
before committing to a real personalized filter.
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

from .builds.loader import load_build
from .model import BuildConfig, OverlayResult
from .overlay import apply_rules
from .parser import parse_filter

_STRICTNESS_SUFFIXES = {
    "soft": "0-SOFT",
    "regular": "1-REGULAR",
    "semi_strict": "2-SEMI-STRICT",
    "strict": "3-STRICT",
    "very_strict": "4-VERY-STRICT",
    "uber_strict": "5-UBER-STRICT",
    "uber_plus_strict": "6-UBER-PLUS-STRICT",
}

# NeverSink's file prefix per game: "NeverSink's filter - 1-REGULAR.filter" (PoE 1,
# NeverSink-Filter) vs "NeverSink's filter 2 - 1-REGULAR.filter" (PoE 2,
# NeverSink-Filter-for-PoE2).
_GAME_FILE_PREFIXES = {
    "poe1": "NeverSink's filter",
    "poe2": "NeverSink's filter 2",
}

_STRICTNESS_LABELS = {
    "soft": "Soft",
    "regular": "Regular",
    "semi_strict": "Semi-Strict",
    "strict": "Strict",
    "very_strict": "Very Strict",
    "uber_strict": "Uber Strict",
    "uber_plus_strict": "Uber Plus Strict",
}


def _detect_neversink_version(neversink_path: Path) -> str:
    try:
        result = subprocess.run(
            ["git", "-C", str(neversink_path), "describe", "--tags", "--always"],
            capture_output=True,
            text=True,
            check=True,
        )
        version = result.stdout.strip()
        if version:
            return version
    except (OSError, subprocess.CalledProcessError):
        pass
    return "unknown"


def _render_account_header(build: BuildConfig, strictness: str, neversink_path: Path) -> str:
    """Render the 7-field block pathofexile.com's "create filter" form asks for.

    Placed at the top of every generated filter so it can be copy-pasted
    straight into the account upload form.
    """
    strictness_label = _STRICTNESS_LABELS.get(strictness, strictness)
    neversink_version = _detect_neversink_version(neversink_path)
    filter_version = f"{build.league} — NeverSink {neversink_version} — {strictness_label}"
    description = build.description or f"{build.name} ({build.league})"

    fields = [
        ("Filter Name", build.name),
        ("Platform", build.platform),
        ("Game Type", build.game_type),
        ("Public", "Yes" if build.public else "No"),
        ("Description", description),
        ("Filter Version", filter_version),
        ("Validate Current Game Version", "Yes"),
    ]

    lines = ["# --- Account upload fields (copy-paste into pathofexile.com/item-filter) ---"]
    for label, value in fields:
        lines.append(f"# {label}: {value}")
    lines.append("# ---------------------------------------------------------------------")
    return "\n".join(lines) + "\n\n"


def _format_summary(build_name: str, result: OverlayResult) -> str:
    lines = [f"Overlay summary for build '{build_name}':", ""]
    for entry in result.summary:
        lines.append(f"  [{entry.layer}] {entry.rule_id}: {entry.status} — {entry.detail}")
    return "\n".join(lines)


def _resolve_source_path(neversink_path: Path, strictness: str, game: str = "poe1") -> Path:
    suffix = _STRICTNESS_SUFFIXES.get(strictness)
    if suffix is None:
        valid = ", ".join(sorted(_STRICTNESS_SUFFIXES))
        raise SystemExit(f"unknown strictness {strictness!r}; expected one of: {valid}")

    candidate = neversink_path / f"{_GAME_FILE_PREFIXES[game]} - {suffix}.filter"
    if not candidate.is_file():
        raise SystemExit(f"expected NeverSink filter file not found: {candidate}")
    return candidate


def _resolve_build_path(build: str, game: str = "poe1") -> Path:
    """Accept an explicit YAML path, or a build name looked up under builds/<game>/."""
    if build.endswith((".yml", ".yaml")):
        return Path(build)
    return Path("builds") / game / f"{build}.yaml"


def _default_neversink_path(game: str) -> Path:
    return Path("vendor") / game / "neversink-filter"


def apply_command(args: argparse.Namespace) -> int:
    build_path = _resolve_build_path(args.build, args.game)
    if not build_path.is_file():
        raise SystemExit(f"build file not found: {build_path}")

    build = load_build(build_path)
    neversink_path = Path(args.neversink_path or _default_neversink_path(args.game))
    source_path = _resolve_source_path(neversink_path, args.strictness, args.game)

    document = parse_filter(source_path.read_text(encoding="utf-8"))
    result = apply_rules(document, build)

    print(_format_summary(build.name, result))

    if args.check:
        return 0

    if not args.output:
        raise SystemExit("--output is required unless --check is passed")

    header = _render_account_header(build, args.strictness, neversink_path)

    output_path = Path(args.output)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(header + result.document.render(), encoding="utf-8")
    print(f"\nWrote personalized filter to {output_path}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="poe-filter-overlay")
    subparsers = parser.add_subparsers(dest="command", required=True)

    apply_parser = subparsers.add_parser(
        "apply", help="overlay a build's rules onto a NeverSink filter variant"
    )
    apply_parser.add_argument(
        "--game",
        choices=sorted(_GAME_FILE_PREFIXES),
        default="poe1",
        help="which game's NeverSink filter and builds/ folder to use (default: poe1)",
    )
    apply_parser.add_argument("--build", required=True, help="build name or path to a YAML file")
    apply_parser.add_argument(
        "--strictness", required=True, choices=sorted(_STRICTNESS_SUFFIXES)
    )
    apply_parser.add_argument(
        "--neversink-path",
        help="path to the vendored NeverSink checkout (default: vendor/<game>/neversink-filter)",
    )
    apply_parser.add_argument("--output", help="where to write the personalized filter")
    apply_parser.add_argument(
        "--check",
        action="store_true",
        help="print the summary only; do not write an output file",
    )
    apply_parser.set_defaults(func=apply_command)

    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())

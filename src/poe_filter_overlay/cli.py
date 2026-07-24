"""CLI: overlay a build's rules onto a NeverSink filter variant.

    poe-filter-overlay apply --build ed_contagion_occultist_3_29 \\
        --strictness regular --neversink-path vendor/neversink-filter \\
        --output out/my-personalized.filter

Add --check to print the summary without writing an output file — useful for
sanity-checking anchors/rules against a newly-updated NeverSink submodule
before committing to a real personalized filter.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from .builds.loader import load_build
from .model import OverlayResult
from .overlay import apply_rules
from .parser import parse_filter

_STRICTNESS_FILENAMES = {
    "soft": "NeverSink's filter - 0-SOFT.filter",
    "regular": "NeverSink's filter - 1-REGULAR.filter",
    "semi_strict": "NeverSink's filter - 2-SEMI-STRICT.filter",
    "strict": "NeverSink's filter - 3-STRICT.filter",
    "very_strict": "NeverSink's filter - 4-VERY-STRICT.filter",
    "uber_strict": "NeverSink's filter - 5-UBER-STRICT.filter",
    "uber_plus_strict": "NeverSink's filter - 6-UBER-PLUS-STRICT.filter",
}


def _format_summary(build_name: str, result: OverlayResult) -> str:
    lines = [f"Overlay summary for build '{build_name}':", ""]
    for entry in result.summary:
        lines.append(f"  [{entry.layer}] {entry.rule_id}: {entry.status} — {entry.detail}")
    return "\n".join(lines)


def _resolve_source_path(neversink_path: Path, strictness: str) -> Path:
    filename = _STRICTNESS_FILENAMES.get(strictness)
    if filename is None:
        valid = ", ".join(sorted(_STRICTNESS_FILENAMES))
        raise SystemExit(f"unknown strictness {strictness!r}; expected one of: {valid}")

    candidate = neversink_path / filename
    if not candidate.is_file():
        raise SystemExit(f"expected NeverSink filter file not found: {candidate}")
    return candidate


def apply_command(args: argparse.Namespace) -> int:
    build_path = Path(args.build) if args.build.endswith((".yml", ".yaml")) else Path(
        "builds"
    ) / f"{args.build}.yaml"
    if not build_path.is_file():
        raise SystemExit(f"build file not found: {build_path}")

    build = load_build(build_path)
    source_path = _resolve_source_path(Path(args.neversink_path), args.strictness)

    document = parse_filter(source_path.read_text(encoding="utf-8"))
    result = apply_rules(document, build)

    print(_format_summary(build.name, result))

    if args.check:
        return 0

    if not args.output:
        raise SystemExit("--output is required unless --check is passed")

    output_path = Path(args.output)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(result.document.render(), encoding="utf-8")
    print(f"\nWrote personalized filter to {output_path}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(prog="poe-filter-overlay")
    subparsers = parser.add_subparsers(dest="command", required=True)

    apply_parser = subparsers.add_parser(
        "apply", help="overlay a build's rules onto a NeverSink filter variant"
    )
    apply_parser.add_argument("--build", required=True, help="build name or path to a YAML file")
    apply_parser.add_argument(
        "--strictness", required=True, choices=sorted(_STRICTNESS_FILENAMES)
    )
    apply_parser.add_argument(
        "--neversink-path",
        required=True,
        help="path to the vendored NeverSink-Filter checkout (e.g. vendor/neversink-filter)",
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

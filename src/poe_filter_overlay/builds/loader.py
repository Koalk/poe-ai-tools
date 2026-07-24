"""Load a build's YAML data file into a BuildConfig."""

from __future__ import annotations

from pathlib import Path
from typing import Any

import yaml

from ..model import BuildConfig, OverlayRule

_REQUIRED_BUILD_FIELDS = ("name", "league")
_REQUIRED_RULE_FIELDS = ("id", "anchor_section", "block_text")


def _load_rule(layer: str, data: dict[str, Any]) -> OverlayRule:
    missing = [f for f in _REQUIRED_RULE_FIELDS if f not in data]
    if missing:
        raise ValueError(f"rule in layer {layer!r} missing required field(s): {missing}")

    mode = data.get("mode", "insert")
    if mode not in ("insert", "verify_or_insert"):
        raise ValueError(f"rule {data['id']!r} has invalid mode {mode!r}")
    if mode == "verify_or_insert" and not data.get("base_type_check"):
        raise ValueError(
            f"rule {data['id']!r} uses verify_or_insert but is missing base_type_check"
        )

    return OverlayRule(
        id=data["id"],
        layer=layer,  # type: ignore[arg-type]
        anchor_section=str(data["anchor_section"]),
        block_text=data["block_text"],
        mode=mode,
        area_level_max=data.get("area_level_max"),
        base_type_check=data.get("base_type_check"),
        notes=data.get("notes", ""),
    )


def load_build(path: str | Path) -> BuildConfig:
    path = Path(path)
    raw = yaml.safe_load(path.read_text(encoding="utf-8"))

    missing = [f for f in _REQUIRED_BUILD_FIELDS if f not in raw]
    if missing:
        raise ValueError(f"build file {path} missing required field(s): {missing}")

    layers = raw.get("layers", {})
    leveling_rules = [_load_rule("leveling", r) for r in layers.get("leveling", [])]
    endgame_rules = [_load_rule("endgame", r) for r in layers.get("endgame", [])]

    return BuildConfig(
        name=raw["name"],
        league=raw["league"],
        source_build_guide=raw.get("source_build_guide"),
        leveling_rules=leveling_rules,
        endgame_rules=endgame_rules,
        vendor_tips=raw.get("vendor_tips", []),
        hardcore_notes=raw.get("hardcore_notes", []),
        platform=raw.get("platform", "PC"),
        game_type=raw.get("game_type", "Path of Exile"),
        public=raw.get("public", False),
        description=raw.get("description"),
    )

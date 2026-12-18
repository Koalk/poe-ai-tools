"""Re-apply this repo's local PoB changes to a PoB (PoE2) install that already has the pob-mcp bridge.

    python tools/pob-local/apply_local.py "<PoB install dir>" [--dev-src <PathOfBuilding-PoE2-dev>/src] [--flags-only|--hooks-only]

Run it after every `install.ps1` (which overwrites the bridge) and after every PoB update (which restores the
data files). It is idempotent. Backups of changed data files go next to them as `*.orig`.

1. Sword skill baseFlags (data): PoB 0.26.0 still ships empty `baseFlags` for Perforate, Charged Slash,
   Engage, Bloodied Blade, Rending Dash, Eviscerate, Earthrend, Sand Scour and 2H Sword Slash, so they ignore the
   weapon (Perforate 24,979 DPS instead of 63,566 on the Storm Blade build). The correct flags are copied from a
   patched dev checkout (`--dev-src`), only into blocks that are empty. Eviscerate was added to the dev checkout
   on 2026-12-18 (attack, melee, area); a skill missing there stays empty, so check new sword skills first.
2. Bridge hooks: `Stage.lua` (loadout generator) and the `__stage/__clear/__variant/__rank/__greedy/__dbg`
   hooks in the bridge's `stats_get`, see AGENTS.md.
"""

import argparse
import re
import shutil
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEFAULT_DEV_SRC = Path.home() / "Git" / "PathOfBuilding-PoE2-dev" / "src"
SKILL_FILES = ["act_str", "other"]


def _read(path: Path) -> tuple[str, bool]:
    raw = path.read_text(encoding="utf-8", newline="")
    return raw.replace("\r\n", "\n"), "\r\n" in raw


def _flag_blocks(text: str) -> dict[str, tuple[int, list[tuple[int, int, str]]]]:
    out = {}
    # The lookahead leaves the newline for the next skill's match; consuming it skipped every other skill.
    for m in re.finditer(r'\nskills\["(\w+)"\] = \{(.*?)\n\}(?=\n)', text, re.S):
        blocks = [(b.start(1), b.end(1), b.group(1))
                  for b in re.finditer(r"baseFlags = \{(.*?)\n\t\t\t\},", m.group(2), re.S)]
        out[m.group(1)] = (m.start(2), blocks)
    return out


def apply_flags(pob: Path, dev_src: Path) -> int:
    changed = 0
    for name in SKILL_FILES:
        target = pob / "Data" / "Skills" / f"{name}.lua"
        source = dev_src / "Data" / "Skills" / f"{name}.lua"
        if not source.exists():
            sys.exit(f"patched dev data not found: {source}")
        text, crlf = _read(target)
        dev_text, _ = _read(source)
        have, want = _flag_blocks(text), _flag_blocks(dev_text)
        edits = []
        for skill, (offset, blocks) in have.items():
            if skill not in want or len(want[skill][1]) != len(blocks):
                continue
            for (s, e, content), (_, _, dev_content) in zip(blocks, want[skill][1]):
                if "= true" not in content and "= true" in dev_content:
                    edits.append((offset + s, offset + e, dev_content))
        for s, e, content in sorted(edits, reverse=True):
            text = text[:s] + content + text[e:]
        if edits:
            backup = target.with_suffix(".lua.orig")
            if not backup.exists():
                shutil.copy(target, backup)
            target.write_text(text.replace("\n", "\r\n") if crlf else text, encoding="utf-8", newline="")
        print(f"{name}.lua: {len(edits)} empty baseFlags blocks filled")
        changed += len(edits)
    return changed


def apply_hooks(pob: Path) -> None:
    bridge = pob / "PoBMCP"
    if not (bridge / "Api.lua").exists():
        sys.exit(f"no bridge in {pob}: run install.ps1 first")
    shutil.copy(HERE / "Stage.lua", bridge / "Stage.lua")
    api = bridge / "Api.lua"
    text, crlf = _read(api)
    if '"__stage"' in text:
        print("Api.lua: hooks already present")
        return
    hooks = (HERE / "stats_hooks.lua.txt").read_text(encoding="utf-8")
    start = text.index("function api.stats_get")
    anchor = text.index("\tlocal res, missing = {}, {}", start)
    text = text[:anchor] + hooks + text[anchor:]
    api.write_text(text.replace("\n", "\r\n") if crlf else text, encoding="utf-8", newline="")
    print("Api.lua: stats_get hooks inserted, Stage.lua copied")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("pob_dir", type=Path)
    ap.add_argument("--dev-src", type=Path, default=DEFAULT_DEV_SRC)
    ap.add_argument("--flags-only", action="store_true")
    ap.add_argument("--hooks-only", action="store_true")
    a = ap.parse_args()
    if not (a.pob_dir / "Launch.lua").exists():
        sys.exit(f"Launch.lua not found in {a.pob_dir}")
    if not a.hooks_only:
        apply_flags(a.pob_dir, a.dev_src)
    if not a.flags_only:
        apply_hooks(a.pob_dir)

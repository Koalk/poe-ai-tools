"""Re-apply this repo's local bridge hooks to a PoB (PoE2) install that already has the pob-mcp bridge.

    python tools/pob-local/apply_local.py "<PoB install dir>"

Run it after every `install.ps1` (which overwrites the bridge). A PoB update does not touch the bridge files, so it
is not needed after one, but it is safe to run: it also lists attack skills whose `baseFlags` are empty. It is
idempotent.

1. Bridge hooks: `Stage.lua` (loadout generator) and the `__stage/__clear/__variant/__rank/__greedy/__dbg`
   hooks in the bridge's `stats_get`, see AGENTS.md.
2. baseFlags check (read-only): PoB 0.26.0 shipped empty `baseFlags` for the sword skills, so they ignored the weapon
   (Perforate 24,979 DPS instead of 63,566), and this script used to fill them in. PoB 0.27.0 fixed all of them
   (checked 2026-12-22), so the data patch is gone. If a later version lists a skill here, its DPS is wrong.
"""

import argparse
import re
import shutil
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
HOOKS_START = '\tif args.names[1] == "__stage"'
HOOKS_END = "\tlocal res, missing = {}, {}"


def _read(path: Path) -> tuple[str, bool]:
    raw = path.read_text(encoding="utf-8", newline="")
    return raw.replace("\r\n", "\n"), "\r\n" in raw


def empty_attack_flags(pob: Path) -> list[str]:
    """Attack skills with a stat set whose baseFlags are empty (PoB then ignores the weapon)."""
    found = []
    for path in sorted((pob / "Data" / "Skills").glob("*.lua")):
        text, _ = _read(path)
        # The lookahead leaves the newline for the next skill's match; consuming it skips every other skill.
        for m in re.finditer(r'\nskills\["(\w+)"\] = \{(.*?)\n\}(?=\n)', text, re.S):
            types = re.search(r"skillTypes = \{(.*?)\}", m[2])
            if not types or "SkillType.Attack]" not in types[1]:
                continue
            blocks = re.findall(r"baseFlags = \{(.*?)\n\t\t\t\},", m[2], re.S)
            if any("= true" not in b for b in blocks):
                found.append(f"{path.name}: {m[1]}")
    return found


def apply_hooks(pob: Path) -> None:
    bridge = pob / "PoBMCP"
    if not (bridge / "Api.lua").exists():
        sys.exit(f"no bridge in {pob}: run install.ps1 first")
    shutil.copy(HERE / "Stage.lua", bridge / "Stage.lua")
    api = bridge / "Api.lua"
    text, crlf = _read(api)
    hooks = (HERE / "stats_hooks.lua.txt").read_text(encoding="utf-8")
    start = text.index("function api.stats_get")
    end = text.index(HOOKS_END, start)
    begin = text.find(HOOKS_START, start, end)  # hooks from an earlier run are replaced
    text = text[: begin if begin != -1 else end] + hooks + text[end:]
    api.write_text(text.replace("\n", "\r\n") if crlf else text, encoding="utf-8", newline="")
    print(f"Api.lua: stats_get hooks {'updated' if begin != -1 else 'inserted'}, Stage.lua copied")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("pob_dir", type=Path)
    a = ap.parse_args()
    if not (a.pob_dir / "Launch.lua").exists():
        sys.exit(f"Launch.lua not found in {a.pob_dir}")
    apply_hooks(a.pob_dir)
    empty = empty_attack_flags(a.pob_dir)
    print("attack skills with empty baseFlags:", ", ".join(empty) if empty else "none")

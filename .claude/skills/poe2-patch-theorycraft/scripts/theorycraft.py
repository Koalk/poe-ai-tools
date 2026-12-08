#!/usr/bin/env python3
"""PoE2 patch theorycraft calculator: before/after damage ratios from patch-note numbers.

No dependencies. Every result is "[Patch-math]": arithmetic on the inputs only, so the assumptions
(dilution pool, crit chance...) must be stated next to the result.

Subcommands
-----------
delta  Chain independent factors into one effective DPS ratio.
       Factor tokens (percent values are written as numbers, e.g. 25 = 25%):
         base:OLD->NEW              base/added damage            NEW/OLD
         more:OLD->NEW              a "more" multiplier, %       (1+NEW)/(1+OLD)
         inc:POOL:OLD->NEW          an "increased" source inside a total pool of POOL% (POOL includes OLD)
         speed:OLD->NEW             attack/cast speed or uses/sec NEW/OLD
         time:OLD->NEW              cast time / cooldown / attack time   OLD/NEW
         crit:C,B->C2,B2            crit chance % and crit damage bonus %   (1+C*B)/(1+C2... )
         res:OLD->NEW               enemy resistance %           (1-NEW)/(1-OLD)
         stacks:OLD->NEW            steady-state stack count     NEW/OLD
         dur:OLD->NEW               duration (total damage per application, NOT dps)  NEW/OLD
         x:LABEL=RATIO              any raw ratio you derived yourself
       Ranges "a-b" are averaged:  base:14-21->17-25

gem    Compare two gem damage tables given as endpoints, interpolating geometrically
       (PoE gem damage grows roughly exponentially with level).
         gem --old 19.3@3 443.5@20 --new 16.5@3 454.8@20 --levels 3 5 10 15 20 25 30
       Values may be ranges ("2-35@11"). Levels outside the given points are EXTRAPOLATED and marked.

Examples
--------
  python theorycraft.py delta "base:384-576->461-691" "more:0->0"
  python theorycraft.py delta "inc:300:60->0" "x:critweakness=0.95"
  python theorycraft.py delta "stacks:60->20" "x:easier_apply=1.3" --horizon endgame
"""
from __future__ import annotations

import argparse
import math
import re
import sys

def verdict(r: float) -> str:
    # Neutral band is (0.90, 1.10); boundaries follow knowledge/poe2/theorycraft-heuristics.md
    if r >= 1.30:
        return "Big buff"
    if r >= 1.10:
        return "Buff"
    if r > 0.90:
        return "Neutral / sidegrade"
    if r > 0.70:
        return "Nerf"
    return "Big nerf / gutted"


def num(s: str) -> float:
    s = s.strip().rstrip("%")
    if re.fullmatch(r"-?\d+(\.\d+)?-\d+(\.\d+)?", s) and not s.startswith("-"):
        a, b = s.split("-")
        return (float(a) + float(b)) / 2
    return float(s)


def split_arrow(s: str) -> tuple[str, str]:
    if "->" not in s:
        raise ValueError(f"expected OLD->NEW in '{s}'")
    a, b = s.split("->", 1)
    return a, b


def factor(token: str) -> tuple[str, float, str]:
    kind, _, rest = token.partition(":")
    kind = kind.strip().lower()
    if kind == "x":
        label, _, val = rest.partition("=")
        return (f"x:{label}", float(val), "raw ratio")
    if kind == "inc":
        pool, _, change = rest.partition(":")
        p = num(pool)
        o, n = map(num, split_arrow(change))
        r = (1 + (p - o + n) / 100) / (1 + p / 100)
        return (token, r, f"pool {p:.0f}% -> {p - o + n:.0f}%")
    o_s, n_s = split_arrow(rest)
    if kind == "crit":
        c1, b1 = map(num, o_s.split(","))
        c2, b2 = map(num, n_s.split(","))
        f1 = 1 + min(c1, 100) / 100 * b1 / 100
        f2 = 1 + min(c2, 100) / 100 * b2 / 100
        return (token, f2 / f1, f"crit factor {f1:.3f} -> {f2:.3f}")
    o, n = num(o_s), num(n_s)
    if kind in ("base", "speed", "stacks"):
        return (token, n / o, "")
    if kind == "dur":
        return (token, n / o, "total dmg per application, not DPS")
    if kind == "more":
        return (token, (1 + n / 100) / (1 + o / 100), "")
    if kind == "time":
        return (token, o / n, "")
    if kind == "res":
        return (token, (1 - n / 100) / (1 - o / 100), "")
    raise ValueError(f"unknown factor kind '{kind}'")


def cmd_delta(args: argparse.Namespace) -> int:
    total = 1.0
    rows = []
    for t in args.factors:
        label, r, note = factor(t)
        if "not DPS" not in note:
            total *= r
        rows.append((label, r, note))
    w = max(len(r[0]) for r in rows)
    print(f"{'factor':<{w}}  ratio    change   note")
    for label, r, note in rows:
        print(f"{label:<{w}}  {r:7.3f}  {(r - 1) * 100:+7.1f}%  {note}")
    print("-" * (w + 30))
    print(f"{'TOTAL (dps factors)':<{w}}  {total:7.3f}  {(total - 1) * 100:+7.1f}%  "
          f"verdict: {verdict(total)}" + (f" ({args.horizon})" if args.horizon else ""))
    print("[Patch-math] state the assumptions (pool sizes, crit, stacks) next to this result.")
    return 0


def parse_points(pts: list[str]) -> list[tuple[int, float]]:
    out = []
    for p in pts:
        v, _, lvl = p.partition("@")
        out.append((int(lvl), num(v)))
    out.sort()
    if len(out) < 2:
        raise ValueError("need at least two value@level points")
    return out


def interp(points: list[tuple[int, float]], lvl: int) -> tuple[float, bool]:
    """Geometric interpolation between bracketing points; extrapolate from nearest segment."""
    extrap = lvl < points[0][0] or lvl > points[-1][0]
    for (l0, v0), (l1, v1) in zip(points, points[1:]):
        if l0 <= lvl <= l1 or (lvl < points[0][0] and l0 == points[0][0]) or (
            lvl > points[-1][0] and l1 == points[-1][0]
        ):
            if v0 <= 0 or v1 <= 0:
                return v0 + (v1 - v0) * (lvl - l0) / (l1 - l0), extrap
            g = math.log(v1 / v0) / (l1 - l0)
            return v0 * math.exp(g * (lvl - l0)), extrap
    return points[-1][1], extrap


def cmd_gem(args: argparse.Namespace) -> int:
    old, new = parse_points(args.old), parse_points(args.new)
    print("level   old        new        ratio    change")
    for lvl in args.levels:
        o, e1 = interp(old, lvl)
        n, e2 = interp(new, lvl)
        flag = "  (extrapolated)" if (e1 or e2) else ""
        print(f"{lvl:>5}   {o:9.2f}  {n:9.2f}  {n / o:7.3f}  {(n / o - 1) * 100:+7.1f}%{flag}")
    print("[Patch-math] geometric interpolation between published points; real gem tables may deviate.")
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    d = sub.add_parser("delta", help="chain factors into one DPS ratio")
    d.add_argument("factors", nargs="+")
    d.add_argument("--horizon", choices=["leveling", "early-maps", "endgame"])
    d.set_defaults(fn=cmd_delta)
    g = sub.add_parser("gem", help="compare gem damage tables by level")
    g.add_argument("--old", nargs="+", required=True, metavar="VAL@LVL")
    g.add_argument("--new", nargs="+", required=True, metavar="VAL@LVL")
    g.add_argument("--levels", nargs="+", type=int, default=[1, 5, 10, 15, 20])
    g.set_defaults(fn=cmd_gem)
    args = ap.parse_args(argv)
    try:
        return args.fn(args)
    except ValueError as e:
        print(f"error: {e}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())

# Theorycraft Heuristics: Reading a Patch Before It's Playable

Use with the `poe2-patch-theorycraft` skill (method + calculator). This file holds the **judgement rules**; the skill
holds the **procedure**.

## 1. Classify every change by what it actually scales

| Change type | How to value it | Typical impact |
|---|---|---|
| Gem base damage at level N | ratio new/old **at the levels that matter** (campaign gem ~5–15, endgame 20+) | Direct multiplier on everything the skill does |
| New/removed **more** multiplier | multiply directly | Full value, no dilution |
| Change in **increased** | dilute by the typical increased pool: Δ/(1+pool) | Usually smaller than it looks |
| Cast/attack time, cooldown, cost | DPS ∝ 1/time; for cooldown skills ∝ uses per second | Often bigger than it looks |
| Cap changes (stack caps, max charges) | Recompute steady-state stacks | Can kill an archetype (Impale 60 → 20) |
| Duration of DoT / ailment | Usually a **damage-per-application** buff (more total), not more DPS, unless stacks are limited | Check whether DPS or total damage matters |
| Source removal (tree no longer gives X) | Cost = the investment needed to replace it from gear/supports | Hurts budget builds most |
| Keystone / ascendancy rework | Re-derive from scratch | Highest uncertainty |
| Mechanic semantics (e.g. cooldown starts when the effect begins, totems share costs) | Model actual uptime | Easy to misjudge; spell out the assumption |

## 2. Evaluate **two** horizons separately

- **Leveling viability**: low gem levels, few supports, no uniques, little Spirit. A change can be an endgame buff and a
  leveling nerf at the same time (1.0 Essence Drain: weaker at gem 3–10, stronger at 20+).
- **Endgame ceiling**: gem 20+, full supports, best-in-slot uniques, all ascendancy points.

Always report both verdicts. A league-start recommendation also needs a **budget** verdict (cheap gear).

## 3. Dilution reference values (when the build has no PoB yet)

Use these to estimate "increased" dilution; state that they are assumptions:

| Build state | Typical increased damage pool |
|---|---|
| Early campaign (Lv 10–20) | 20–60% |
| End of campaign | 100–200% |
| Early maps | 200–300% |
| Endgame | 300–500%+ |

## 4. Read designer intent

GGG often states why ("We were unhappy that Chaos DoT was outscaled..."). Intent statements predict:
- which direction follow-up hotfixes will go,
- whether a nerfed archetype got a replacement (new support/keystone) elsewhere in the notes.

Search the whole patch for the archetype's keywords (skill name, ailment, weapon type, support names) before giving a
verdict. Changes are spread across Skill, Support, Ascendancy, Passive Tree, Item changes **and Bug Fixes**.

## 5. Second-order effects to always check

- **Does the build lose a *source* of a mechanic it needs?** (1.0 removed Bleed/Poison/Impale/Blind/Daze/Armour Break
  sources from the tree.)
- **Spirit budget**: unique Spirit nerfs (1.0) can break an aura/minion setup.
- **Support availability**: a support rework can change the supports a skill can use.
- **Interaction removals**: e.g. Volatility deleted in 1.0, so its supports were deleted too.
- **Defence changes** affect how much damage investment the build can afford.
- **Monster/boss changes** (lines 1642+) and **endgame changes** (lines 1607+).

## 6. Verdict scale (use exactly these words)

| Verdict | Meaning |
|---|---|
| **Big buff** | ≥ +30% effective DPS or a new defensive layer, at the horizon in question |
| **Buff** | +10% to +30% |
| **Neutral / sidegrade** | −10% to +10%, or a trade-off |
| **Nerf** | −10% to −30% |
| **Big nerf / gutted** | ≤ −30%, or a required mechanic removed |
| **Unknown** | Can't be estimated without data (new skill with no numbers). Say what data would decide it. |

## 7. Confidence labels (attach one to every number)

- `[PoB]`: calculated in Path of Building on the target patch
- `[PoB-sim]`: PoB on the old patch, with the change simulated through custom modifiers/config
- `[Patch-math]`: arithmetic from numbers in the patch notes (calculator output attached)
- `[Estimate]`: depends on stated assumptions (e.g. dilution pool)
- `[Unknown]`: not enough information

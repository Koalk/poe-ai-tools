# Sword archetypes in PoE2 1.0.0: patch theorycraft (pre-launch)

> **Written:** 2026-12-08 (3 days before the 1.0 launch on 2026-12-11) · **Calc engine:** Patch-math + poe2db datamine only.
> **PoB:** not usable. PoB-PoE2 has no 1.0 support yet (no Duelist, no 1.0 tree), and the PoB MCP bridge is not
> installed on this machine (`pob_state` → `NOT_INSTALLED`). No number in this file is `[PoB]` or `[PoB-sim]`.
> Old-patch simulation is not possible either: swords, the Duelist and every skill below are new in 1.0.

## Sources used

| Source | What it gave | Trust |
|---|---|---|
| `builds/poe2/patch-notes/1.0.0/patch-notes-full.md` | Duelist skill list (L40–76), global mechanics (L555–612), tree changes (L845–884), support changes (L1122+) | Primary |
| `builds/poe2/patch-notes/1.0.0/new-ascendancies.md` | Knight notables (transcribed from the official images) | Primary |
| poe2db.tw (gem pages, Duelist page, Swords page), fetched 2026-12-08 | Gem tags, tiers, attack-damage %, costs at the displayed gem level | Datamine, pre-launch; values can change |
| poecaddy.com (30 Nov 2026), nextlevelguides.app (17 Nov 2026) | Stance descriptions, livestream notes | Secondary; used only for flavour and cross-checks |

The poe2db gem pages show a **single gem level** each (Charged Slash / Earthrend / Rending Dash / Engage at gem 13,
Bloodied Blade / Sand Scour / Haemorrhage / Perforate at gem 20). There are **no per-level tables yet**, so leveling
damage per gem level is `[Unknown]`. Never compare a gem-13 number with a gem-20 number as if they were the same level.

## The three candidates

| # | Archetype | Core skills (tier) | Ascendancy |
|---|---|---|---|
| A | **Charged Slash "storm blades"**: lightning chain-projectile clear + Earthrend Buried Blades + Seething Metal | Charged Slash (T1), Sand Scour (T1), Earthrend (T3), Rending Dash (T5), Seething Metal (Spirit T4) | Knight |
| B | **Blood Stance bleed**: Haemorrhage ruptures, Perforate drill | Bloodied Blade (T1), Haemorrhage (T3), Perforate (T5), Herald of Blood (Spirit T4) | Knight |
| C | **Master at Arms** (any sword skill) | n/a | Master at Arms: **no node published** (patch notes L48, new-ascendancies.md L8; poe2db has only an "unofficial, could be fake" note) |

Cyclone (T7) and Worldcutter (T11) were dropped at once: both are **channelled** main skills, and the user doesn't want
heavy channelling. Liberator's Chariot (Knight) is also a channel, so it is not used. Slicing Winds is marked
**removed** on poe2db's Duelist page.

Class choice: swords are a new weapon type, the 140 new Duelist passives sit in the Duelist/Mercenary area (L850), and
the Duelist's sword gems all need equal Str/Dex (poe2db: 51/51 at gem 13, 86/86 at gem 20), which matches the Duelist
start (11 Str / 11 Dex / 7 Int, poe2db). No other class has a published sword ascendancy. **Duelist it is.**

## Verdict table

Verdict words per `knowledge/poe2/theorycraft-heuristics.md` §6. Because these are new skills, "Buff/Nerf" doesn't
apply; the verdict is an absolute rating of the horizon (Strong / Good / Weak / Unknown).

| Archetype | Leveling (Acts 1–6) | Early maps | Endgame ceiling | Confidence | One-line reason |
|---|---|---|---|---|---|
| **A: Charged Slash** | **Strong** | **Good** | Unknown (likely good) | `[Estimate]` from poe2db mechanics | Tier 1 gem, 5 chaining projectiles from the readied spin = ranged-feeling clear at level 1; Sand Scour gives Blind + backstep + Heavy Stun |
| B: Bleed | Good (slow start) | Good | Unknown (likely strong single target) | `[Patch-math]` on bleed, `[Estimate]` on the skills | Bleed is 2× stronger per stack in 1.0, but early application needs Parry or Frenzy Charges, and Perforate is T5 |
| C: Master at Arms | Unknown | Unknown | Unknown | `[Unknown]` | Zero published data; can't be planned as a league start |

**Pick: A, Charged Slash Knight** (B is the planned pivot if Charged Slash is weak at gem 20; both share the 2H sword,
the Str/Dex tree and the Knight).

## Relevant changes and facts (file:line → classification → factor)

| Source | Change / fact | Type | Factor / note |
|---|---|---|---|
| L40–76 | Duelist, swords and 23 new sword skills added | New content | `[Unknown]` until gem tables exist |
| new-ascendancies.md "Lead the Crusade" | 15% more Damage vs a single Rare/Unique in Presence **and** 15% less damage taken while Surrounded (option 1) | More multiplier | ×1.15 boss damage `[Patch-math]` |
| new-ascendancies.md "Honourbound" | Valour from Rares/Uniques in Presence; while Honourbound, Strikes spend 5 Valour to trigger Waves of Justice | New damage source | `[Unknown]` (no damage numbers on the image) |
| new-ascendancies.md "Esteemed Mentor" | Summon Squire: reviving companion, uses your socketed melee gems, takes 80% less damage, +30% all ele res | Defensive layer (tank/aggro) | Spirit cost `[Unknown]` |
| new-ascendancies.md "Oathsworn" | Random non-damaging Shrine buff for 20s on becoming Honourbound | Utility | n/a |
| L564–565 | Bleed magnitude 30% (was 15%), 8s on monsters (was 5s) | Base ailment | ×2.0 bleed DPS per stack, ×1.6 duration `[Patch-math]` |
| L875 | Bleed sources removed from the tree | Source removal | Bleed must come from the skill itself (B's early weakness) |
| L1235 | Bleed I–IV supports can no longer be obtained | Source removal | Same |
| L1106 | Herald of Blood: 10–29% increased bleed magnitude (lv 4–20), no more aggravate | Rework | Smaller for B |
| L570 | Exposure −30% res (was −20%) | Res | ×1.11 vs a 30%-res target `[Patch-math]` |
| L1329 | Lightning Penetration support removed → converted to the new Elemental Penetration | Rename/merge | A uses Elemental Penetration |
| L1326 | Innervate: gain 25% damage as Lightning for 5s on **Shock** (was on killing shocked) | Rework | Charged Slash's slash has 325% more Shock chance → near-permanent uptime `[Estimate]` |
| L1254 | Chain supports: penalty no longer applies to the first hit | Buff | Free value on Charged Slash projectiles |
| L1408 | Thrill of the Kill I: gain 25% damage as Lightning (now for all skills) | Rework | Condition text not in the notes; `[Unknown]` uptime |
| L599 | Channelled skills interrupted need a re-press (Parry exempt) | Semantics | Affects holding Ready Stance: release and re-press if you get stunned out of it |
| L887 | Hooded One reshapes gems into uncut gems for gold | Leveling | Makes the A→B pivot cheap |
| L1644 | Rattlecage (Sekhemas) drops an Uncut Spirit Gem on first kill | Leveling | Do Sekhemas floor 1 in Act 2 |
| L1481 | Targes grant Parry instead of Raise Shield | Item | Parry also comes from dual swords and the Flourished Longsword base (poe2db) |
| L1627 | Swords added to Corrupted Precursor Beacon rewards | Endgame | Sword bases farmable in endgame |

## poe2db mechanics for archetype A (datamine, pre-launch)

| Gem | Level shown | Key numbers | Notes |
|---|---|---|---|
| Charged Slash (T1) | 13 | Slash 144% attack dmg, 75% phys→lightning, 325% more Shock chance, 18 mana. **Readied spin** (from Ready Stance): 133% at 60% attack speed + **5 projectiles × 129%, chain 3 times**, 100% phys→lightning, 34 mana. "Charges Buried Blades on Hit." | Clear engine. Spin and projectiles cannot Shock, so the plain slash is the Shock applier. |
| Sand Scour (T1) | 20 | 218%, +0.25s added attack time, Blinds, Heavy Stuns Primed targets, hops back, **can interrupt other skills**; with a Frenzy Charge fires 3 sand disks (91%). Hold → Ready Stance (or Sand Stance on Heavy Stun / charge use). | The defensive button and the Ready Stance entry. |
| Earthrend (T3) | 13 | Fissure → Buried Blade at the end (66%); from Ready Stance, blades along the whole fissure. Blades last 8s, max 10. Charged blades zap 28% lightning every 0.6s, 3.5 m radius, 3 targets. | Boss tool + Seething Metal fuel. |
| Rending Dash (T5) | 13 | 141%, 4.5s cooldown, travel, usable in Ready Stance without breaking it. | Movement. |
| Seething Metal (Spirit T4) | 1 | 30 Spirit. Liquefies a Buried Blade every 2s into a floating sword (max 6); skills used from Ready Stance launch them. | Damage numbers `[Unknown]`. |
| Engage (T1) | 13 | 144%, 100% more stun buildup, interrupts; on a Parried target explodes (249%) and grants a Frenzy Charge. | Endgame combo piece if Parry is used. |

Gem tier = minimum Uncut Skill Gem level (0.5 rule, **verify in 1.0**). Under that rule Charged Slash and Sand Scour
are available from the first uncut gem, Earthrend from uncut level 3, Rending Dash from level 5, Seething Metal from an
Uncut Spirit Gem of level 4+.

## Math (calculator output)

```
$ python theorycraft.py delta "base:15->30" --horizon endgame        # bleed per stack, 0.5 -> 1.0
base:15->30    2.000   +100.0%     TOTAL 2.000  verdict: Big buff (endgame)
$ python theorycraft.py delta "base:15->30" "dur:5->8"               # bleed total per application
base:15->30 2.000 ; dur:5->8 1.600 (total dmg per application, not DPS)
$ python theorycraft.py delta "more:0->15" --horizon leveling        # Lead the Crusade vs a boss
more:0->15     1.150    +15.0%     verdict: Buff (leveling)
$ python theorycraft.py delta "res:10->0" --horizon endgame          # Exposure -20 -> -30 vs 30% lightning res
res:10->0      1.111    +11.1%
$ python theorycraft.py delta "more:0->15" "res:10->0" --horizon endgame
TOTAL 1.278  +27.8%   (Lead the Crusade + Lightning Exposure vs a 30%-res boss)
```

Assumptions: the boss counts as "a single Rare or Unique in your Presence" (true for most act bosses, false when the
boss summons a Rare add); the target has 30% lightning res before Exposure (a placeholder; 1.0 monster res values are
`[Unknown]`).

## Second-order checks

- **Ailment sources**: A doesn't need Bleed/Impale/Blind from the tree (L875–876); Shock comes from the gem itself and
  Blind from Sand Scour. B loses the tree's bleed chance and has to apply bleed via Parry or Frenzy (Bloodied Blade) or
  via Perforate's drill (T5). **This is why A levels more smoothly.**
- **Crit**: almost all crit chance left the tree (L874).
  A does not plan around crit, so this does not hurt it.
- **Spirit**: Seething Metal 30 (poe2db). Herald of Thunder and Squire Spirit costs are `[Unknown]` for 1.0. The 100
  Spirit total depends on the former-Interlude +40 Spirit reward, whose 1.0 location is unknown (`VERIFY-1.0`).
- **Support availability**: Lightning Penetration is gone (→ Elemental Penetration). Rapid Attacks III removed
  (I/II fine). Chain, Innervate, Lightning Exposure, Magnified Area, Vanguard and Stun still exist (poe2db list).
- **Channelling semantics (L599)**: Ready Stance is a short hold, not a sustained channel. If a stun interrupts it you
  must release and re-press. This is the only "channel" in the build, and Sand Scour's Blind + backstep make it safe.
- **Sekhemas**: Ward damage now costs Honour (L571). This build has no Ward/ES, so the change doesn't affect it.

## Assumptions & unknowns (what would change the verdict)

1. **Gem damage per level** for Charged Slash, Earthrend and Haemorrhage (poe2db per-level tables after launch). If
   readied Charged Slash scales poorly from gem 13 to 20, endgame shifts toward B.
2. **Whether projectiles of the readied spin can hit the same target more than once** (via chains) — decides single
   target. `[Unknown]`.
3. **Damage conversion and global "increased Physical"** in 1.0: local % phys on the weapon always counts; whether
   global % phys applies to the 75–100% converted lightning is `[Unknown]` (verify in PoB once it supports 1.0).
4. **Knight's small nodes and pathing**: only notables are published officially. A Reddit screenshot (poecaddy) shows
   different numbers (e.g. "1 Glory every 2 s" and "5 Valour") than the official image ("3 Glory every 2 s", "4 Valour");
   **this file uses the official image**.
5. **Master at Arms**: if it launches with strong sword/weapon-swap nodes, it may beat Knight for endgame. Re-run this
   comparison on launch day.

## Recommendation

**Play A: Charged Slash Knight with a two-handed sword.** It has the safest and fastest campaign of the three (T1 main
skill, chaining lightning projectiles, Blind/backstep defensive button, a Squire tank from the 2nd ascendancy), uses
only a light hold for Ready Stance, and has a clean pivot to B via Hooded One reshaping if Charged Slash falls off in
red maps. Don't start the league on Master at Arms until its tree is datamined and checked.

# Bleed rework: trunk, bleed skills, supports (2026-12-19)

Question from the user: rename the build around bleed, take the trunk into Bleeding Out / Coagulation / Slicing Stance
(+ jewel socket), fill Blood of the Arena's empty sockets, and check whether Eviscerate (or Worldcutter, or another
weapon's skill) is the right bleed one-shotter. PoB is not trusted for absolute DPS (it skips many lines of the new
nodes and ascendancy), so every number below is a *comparison on the same build*, labelled.

Sources: poe2db gem pages fetched 2026-12-19 (Blood of the Arena, Worldcutter, Blood Hunt, Gladiator's Prowess,
Rending Dash, Haemorrhage, Eviscerate, Perforate, Guillotine, Rake, Blood Sacrifice, Herald of Blood, Bloodhound's Mark,
Parry, Intimidate, Engage, Combat Frenzy, Blood Ground, Bleeding, Apron of Emiran); PoB 0.26.0 via the MCP.

## 1. PoB measurements `[PoB]`
Setup: loaded build "Perforate Eviscerate pivots", loadout 02 (PoB reads Lv 65), main skill **Perforate (Blood Waves)**,
enemy as loaded (level 65 boss), `conditionReadied` + `conditionUsedSkillFromReadyStanceRecently` on (needed or Slicing
Stance reads ±0), previews only (`tree_allocate preview`). All configs and the main skill restored afterwards.

| State | Hit DPS | Bleed DPS | Combined | vs base | Points |
|---|---|---|---|---|---|
| Current tree | 12,079 | 5,609 | 17,688 | – | – |
| + Bleeding Out + Coagulation | 12,889 | 6,697 | 19,585 | +10.7% | 9 |
| + Slicing Stance, Staggering Wounds, Non Lethal (no trunk) | – | 9,310 | 21,389 | +20.9% | 13 |
| + all five (trunk) | 12,889 | 10,330 | 23,218 | +31.3% | 18 |
| + jewel socket 24912 (1 off the path) | – | – | – | – | 19 |
| Bleed **Aggravated** (config only) | 12,079 | 11,155 | 23,266 | +31.5% | – |
| Aggravated + all five | 12,889 | 20,624 | 33,512 | +89% | 18 |

- Bleed is already **32%** of Perforate's combined damage in PoB (hit 12.1k, bleed 5.6k, bleed lasts 7.3 s); with the
  five nodes and an aggravated bleed it is **62%** (20.6k vs 12.9k).
- The trunk costs +5 points over the 13-point no-trunk package (Slicing Stance drops from 8 to 4 points, Non Lethal to 1)
  and adds +8.6% on top of it: the same ~1.6% per point as the rest of the package.
- Bleeding Out + Coagulation alone are ~+11%, but part of that is path nodes (+15 Str, +33 life) and Coagulation's Blood
  Ground bonus is **not modelled** (`[Unknown]`: its Blood Nova pool is the only Perforate-related ground).
- Aggravation doubles bleed in PoB (+99%). Sources: Compound Fracture (Heavily Stunned target), Rusted Spikes (Pin),
  **Apron of Emiran** (permanent, see §3), Rake's alternate quality.
- Regular points are the catch: the 19 points must come from the shared pool (set points can't pay for trunk nodes), so
  ~14 shared points have to be cut elsewhere. Not decided: needs a pass over which shared nodes go.

## 2. Candidate "bleed one-shot" skills (poe2db)
| Skill | Verdict | Why |
|---|---|---|
| **Perforate** (T5) | **Keep, the bleed skill** | Drill: "400% more Magnitude of Bleeding inflicted", inflicts Bleeding; Blood Waves inflict Bleeding too |
| **Haemorrhage** (T3, Lv 6 gem, sword) | **Add as the payoff** | Ruptures Bleeding: normal strikes 200%, Final Strike **400% of the physical Hit damage**, dealt faster; from Ready Stance the Final Strike is immediate. Scales with hit damage supports. Rupture not modelled by PoB `[Unknown]`; own hit is small (81% at gem 20) |
| **Rending Dash** (T5) | Keep as the Blood Loss cash-in | "Lose Life equal to 35-50% of consumed Blood Loss at 10% of max Life per second" (gem; unique version flat 50%) |
| **Eviscerate** (T11) | **Burst skill, not a bleed skill** | No Bleeding line at all ("Killing Blows Dismember" only). 3 Strikes per Frenzy Charge, +5% per previous Strike. Keep for burst only |
| **Worldcutter** (T11, 2H sword) | Rejected | Channel, 3 stages, "150% more Damage per additional Stage", attack time 2.67 s, no Bleeding line (Blood version leaves Blood Ground 56 DPS at gem 15, 126 at 20). PoB (Brutality II + Heavy Swing + Close Combat I, gem 15): 4,659 DPS at 1.55/s, i.e. ~3.0k per cast before stages; ×6.25 at stage 3 ≈ 19k per cast `[Estimate: stage multiplier by hand]`, one cast ~3.5 s ⇒ ~5k DPS vs Perforate's hit 12k, and no bleed. Eviscerate bursts 23k / 48k / 78k per cast |
| **Blood Hunt** (T7, spear) | Rejected | "Enemies lose Life equal to 25% of Consumed Blood Loss": worse than Rending Dash (35-50%), needs a spear set |
| **Gladiator's Prowess** (T9, dual swords) | Rejected for now | Parry-consuming gore burst inflicts bleed; already measured at ~60% of Perforate (research/set3-and-gladiators-prowess.md) |
| **Guillotine** (any martial weapon, **Apron of Emiran** only) | Not as a skill; the Apron is the point | 0 mana, **10 s cooldown**, 2.5 s fall delay, 50% attack speed, culls, "Inflicts Bleeding on Hit", Level 1 (granted) so 180% base. Pointless as a boss skill at gem level 1, but see §3 |
| Rake / Rapid Assault (spear), Azmerian Wolf | Rejected | Spear / companion; Rake lost its 100% more bleed magnitude in 1.0.0 |
| Blood Sacrifice (unique Viper's Pledge) | Not now | "Attack Hits always inflict Bleeding" + Corrupted Blood % of max Life per second on enemies in Presence; costs 25% of max Life; unique gem. Perforate already bleeds 100% |

The real "one-shot" for a boss is a **sequence**, not one skill: bleed up (Perforate) → rupture it (Haemorrhage Final
Strike, 400% of the hit as bleed) → cash the Blood Loss in (Rending Dash) → Eviscerate on 2-3 charges for the hit burst.
Only the Eviscerate and Perforate parts are measurable in PoB.

## 3. Apron of Emiran `[poe2db]`
Hermit Garb (evasion / energy shield), unique body armour, **Requires Level 1**: "(100-150)% increased Evasion and
Energy Shield", "+(50-60) to maximum Life", "+(10-20) to Dexterity", **"Bleeding you inflict is Aggravated"**, grants
Level 1 Guillotine. Aggravated bleed = **+99% bleed / +31.5% combined** on Perforate in PoB, as much as the whole 18-point
bleed package, and it multiplies with it (+89% together). Costs: the body-armour slot (a rare with life and resistances
is better on defence) and the item's drop source is `[Unknown]`. The same effect is available from Compound Fracture
(Heavily Stunned target; uptime `[Unknown]`) and Rusted Spikes (Pin).

## 4. Blood of the Arena sockets `[poe2db]`
Gem: Buff, Persistent, Physical, level 1-20, reservation (Spirit). Base "20% of Physical damage dealt by your Hits
causes Blood Loss", "(25-35)% of Blood Loss on enemies Leeched as Life on Killing Blow", "(11-20)% of Blood Loss
Consumed is Leeched as Life"; quality up to +5% Blood Loss share. poe2db shows 33 compatible supports and no socket
count: the **3 sockets are `[Unknown]`** until seen in game (the guide had "no sockets"). None of the supports adds
bleed damage; only Physical Mastery / Uhtred's levels touch the leech numbers.
Useful here: Vitality I/II (life regeneration while active), Cannibalism I/II (life on kill), Her Declaration (enemies in
your Presence become Intimidated), Precision I/II, Herbalism I/II (flask life), Atziri's Communion (reserves Life
instead of Spirit). Skip: Direstrike (needs Low Life), Mysticism, Upwelling, Puppet Master, Clarity, Cool Headed /
Warm Blooded / Strong Hearted (only useful if you have an ailment problem).

## 5. Supports in order of precedence
Precedence = what to add as you improve the skill; sockets fill from the top. Source tags: `[PoB]` measured in this
repo, `[poe2db]` the gem page's tier list, `[Estimate]` reasoned from the skill text.
The final table lives in the guide's "Bleed rework" section.

## 6. Revision (2026-12-19, after the user's review)
- **Haemorrhage rejected:** a rupture deals the existing bleed faster, not more of it; the bleed is not large enough for
  that to pay. (§2's "add as payoff" is superseded.)
- **Coagulation = dud:** poe2db Blood Ground sources are Worldcutter, Blood Nova (life-flask trigger, Sevira's Devotion
  support), and spinning skills (Cyclone, Blade Plunge) interacting with it; Perforate's page doesn't create it. PoB:
  deallocating Coagulation removes 5 nodes (it is on the path to Slicing Stance / Staggering Wounds / Non Lethal / socket).
- **Aggravated vs moving `[PoB]`:** `conditionEnemyMoving` and `conditionBleedAggravated` each give bleed 5.6k → 11.2k
  (10.3k → 20.6k with the nodes) and together add nothing, matching poe2db ("treated as always moving, 100% extra damage").
  Aggravation therefore only helps against a boss that stands still.
- **Aggravate sources `[poe2db]`:** Compound Fracture (T3, Heavily Stunned), Rusted Spikes (Pin), Vaal Artefacts (10% per
  Hit), Aggravation Liquid Emotion (Hits aggravate bleed older than 4 s), Perforation Liquid Emotion (Jagged Ground), The Smiling
  Knight (helmet, Lv 26, crit), Legacy of The Smiling Knight, Beetlebite (boots, Lv 16, enemies entering Presence), Saitha's
  Spear, Shattered Moon, Spirit of the Boar, Crimson Assault keystone (1 s base duration, 50% more magnitude), Apron of Emiran
  (~10 chaos, user: not worth it over a good chest).
- **Supports:** now five per skill incl. Blood of the Arena (sockets unlock with level); the table lives in guide.md.
- **Pools (rebase attempt):** the trunk's shortest path runs through 5 weapon-set nodes (Greatsword 10048, Two Handed Damage
  37084 / 58815 in Set 1; Strength 14340 / 26786 in Set 2), so PoB turns them into shared nodes: loadout 06 has **71 shared**
  points (02: 58) = Lv 77, and sets 25 / 29. Applying the same edit to 03 / 04 / 05 gives 76 / 78 / 78 shared (Lv 82 / 84 / 84):
  not feasible at their Lv 72-74 gates, so they stay on 02's tree. Combined with the trunk (same PoB state): 03 20.5k → 26.8k,
  04/05 61.6k → 81.9k, EHP −7% to −8%.

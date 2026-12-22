# Brief: hybrid armour/evasion vs full armour for Koalkado (written 2026-12-22)

Written for: a fresh Claude session with no memory of the one that wrote this. Follow-up to
[survivability-and-blood-rage-brief-2026-12-22.md](survivability-and-blood-rage-brief-2026-12-22.md), which describes the
character. The provisional decisions are in [guide.md](../guide.md), "Survivability in early maps (2026-12-22)". The
PoB code, planner files and page are unchanged; ask before changing them.

## The question

Which defence should this build commit to: hybrid armour + evasion (with or without Deflection), or full armour through
Iron Reflexes? The player is open to either, but wants:
1. every side weighed, not only physical hits;
2. lines PoB marks "Not supported in PoB yet" judged by hand (their example: Blood of the Arena);
3. several other players' builds evaluated, not only passive popularity.

What kills them: one big hit, many medium hits in quick succession, stuns, freezes.

## Current reading (treat as a claim to check)

Hybrid looks better than full armour on this character. That reverses the Iron Reflexes advice given in chat earlier the
same day, which leaned on the physical numbers.

### PoB 0.27.0 comparison `[PoB]`

Fresh import, Perforate / Blood Waves, Rage 30, Readied, used skill from Ready Stance recently, enemy bleeding, Leeching,
Standard Boss, enemy level 66. "Points" = net shared points. Tempered = the 6-point Tempered Defences branch
(51561, 62498, 7716, 11786, 29447, 18157). Bleed branch = the 13 points behind 54099 (Coagulation, Bleeding Out, Slicing
Stance, jewel socket 59740).

| Variant | Points | DPS | EHP | Stun per hit taken | Evade | Deflect | Max hit phys / cold / lightning |
|---|---|---|---|---|---|---|---|
| Now | 0 | 18,745 | 3,655 | 89% | 31% | 0 | 1,780 / 2,991 / 1,813 |
| Iron Reflexes + Talon + Hide | 6 | same | 3,915 | 56% | 0 | 0 | 2,131 / 3,400 / 2,079 |
| Iron Reflexes + Chitus + Izaro | 9 | same | 4,445 | 51% | 0 | 0 | 2,041 / 3,287 / 2,092 |
| Talon + Hide + Backup Plan | 7 | same | 4,651 | 82% | 41% | 0 | 1,813 / 3,282 / 1,966 |
| Same, minus Tempered | 1 | same | 4,330 | 88% | 41% | 0 | 1,777 / 3,210 / 1,911 |
| Chitus + Izaro + Talon + Hide | 13 | same | 5,246 | 78% | 39% | 22% | 1,798 / 3,323 / 2,006 |
| Chitus + Izaro + Talon + Hide + Backup, minus Tempered | 9 | same | 5,236 | 81% | 41% | 24% | 1,777 / 3,258 / 1,959 |
| Same five, keep Tempered, minus bleed branch | 2 | 14,669 | 5,539 | 77% | 41% | 24% | 1,777 / 3,271 / 1,980 |
| Glancing Blows alone | 7 | same | 2,781 | 90% | 10% | 0 | 1,780 / 2,991 / 1,813 |
| Glancing Blows + Chitus + Izaro | 15 | same | 3,366 | 84% | 10% | 29% | 1,780 / 3,026 / 1,847 |

Node ids: Iron Reflexes 28492, Saqawal's Talon 62237, Saqawal's Hide 35743, Backup Plan 53853, Knight of Chitus 24736,
Knight of Izaro 9863, Glancing Blows 19288, Knight of Tarcus 1861.

With invented better gear (2,666 armour, 4,612 evasion, 1,717 life, 75% elemental resistances, 40% of evasion as
Deflection from gear) the order holds: Iron Reflexes + Talon + Hide 9,562 EHP, Talon + Hide + Backup 19,279, minus
Tempered plus all five 22,835, Glancing Blows + all five 18,917.

### By hand `[Estimate]`

- **Stun per enemy swing** (stun chance x chance to be hit): now 61%, Iron Reflexes route 56%, hybrid routes 48-52%.
- **Average damage from 400-damage hits**, physical / cold / lightning: now 245 / 154 / 255; Iron Reflexes + Talon + Hide
  188 / 158 / 266; minus Tempered plus Talon + Hide + Backup 200 / 125 / 210; the same plus Chitus + Izaro 181 / 108 / 181.
  Formula: armour / (armour + 10 x hit), then resistance, evade, 40% less when Deflected.
- **Against hybrid:** all averages hide streaks. Evade does nothing for the hit that lands, so Iron Reflexes keeps the
  larger max hit (physical +18%, cold +4%, lightning +6% over Talon + Hide + Backup).

## Deflection as the third layer (the player's main interest)

By "glancing blows" the player meant the Deflect mechanic (40% less damage from a Deflected hit), not the keystone. The
keystone is only a side option, and it tested badly. Base plan for these rows: minus Tempered, plus Talon + Hide + Backup.

| `[PoB]` | Net points | Evade | Deflect | EHP |
|---|---|---|---|---|
| Base plan | 1 | 41% | 0 | 4,330 |
| + 40% of evasion as Deflection from gear (about two suffixes) | 1 | 41% | 19% | 4,686 |
| + Chitus + Izaro | 9 | 41% | 24% | 5,236 |
| + both | 9 | 41% | 38% | 5,582 |
| + both, invented better gear | 9 | 59% | 62% | 22,835 |

- The gear rows put the line on a test jewel in socket 2491, so their DPS is 2.3% low.
- Suffix "Gain Deflection Rating equal to X% of Evasion Rating" rolls on evasion and armour/evasion armour pieces
  `[PoB data]`. It competes with resistance suffixes.
- Runes `[PoB data]`: Idol of Greust 20% (buckler), Legacy of Briskwrap 30% (body).
- More tree Deflection: a cluster of 8% small nodes starting at 24963 (5 points away); not simulated.
- **Refraction II** on War Banner: the guide lists 20% of evasion as Deflection and 30% of armour applying to elemental
  hits. The character already has War Banner; check the text, tier and banner uptime.
- Max hit doesn't improve unless Deflect chance is 100%: it helps against streaks, not the single big hit.
- Things that trigger on Deflect, all ignored or partly ignored by PoB: **Bait and Switch** (ascendancy: a Frenzy Charge,
  at most about every 4 s), **Elevore** (helmet: uses a random Charm, Charms use no Charges; could fire Stone or Thawing
  Charm), **Daresso's Defiance**. Evaluate these together, they may decide the question.

## Lines PoB ignores on this character

Found by matching allocated nodes with PoB's `Data/ModCache.lua`. Gear, supports and other skills were not scanned.

| Source | Line | First judgement |
|---|---|---|
| Blood of the Arena (Pit Fighter), level 16 | 20% of physical hit damage causes Blood Loss; 33% of Blood Loss on the target Leeched as Life on Killing Blow; 18% of Blood Loss Consumed Leeched | About 6.6% of the physical hit damage on a kill, 10.6% with Conviction. Large while clearing, little on bosses unless something consumes Blood Loss. Same for hybrid and armour, but it heals between hits, so it makes steady damage less lethal and spikes relatively more important: a point for max hit |
| Conviction (Set 1) | 20% of Blood Loss Leeched on Killing Blow; Final Strikes twice in succession | See above; second line is damage |
| Determination (Set 2) | Vampirically Boosted Strikes every 6 s; Intimidate on kill; Parried +1 s | Healing and less damage taken, Set 2 only |
| Ruin (Set 3) | Splash; 1 Glory per kill | Not defensive |
| Bravado (Set 2) | 100% increased Stun Threshold during Empowered Attacks | Real stun protection PoB leaves out, Set 2 only |
| Grandstanding (Set 2) | 20% increased effect of Intimidate | Small |
| Coagulation | Bleed magnitude also applies to Blood Ground; 20% more ground area | Damage; PoB undervalues the bleed branch |
| Spirit of Daresso | 20% chance to Echo from Ready Stance | Damage; PoB undervalues the sword cluster |
| Knight of Izaro (not taken) | 25% reduced Armour Break taken | Small, favours armour |
| Unwavering Stance (not taken) | Two sprint drawbacks | Cost is understated |

Open: how Blood Loss is consumed, whether this Leech has a rate cap, and what share of dangerous boss hits can't be evaded.

## What others run

poe.ninja, Perforate Masters at Arms.
- Level 76-86, day 2, 273 with Perforate + Bloodied Blade: Tempered Defences 37%, Hide 27%, Talon 26%, Backup Plan 21%,
  Iron Reflexes 15%.
- Level 90+, 419 characters: Tempered Defences 58%, Talon 27%, Hide 27%, Backup Plan 26%, Iron Reflexes 24%, Izaro 11%,
  Chitus 10%, Unwavering Stance 10%, Glancing Blows 1%.
- Popularity only. Nobody has opened individual characters, so what gear makes each route work is unknown.
- Query: `timemachine=day-2&min-level=76&max-level=86`; `heatmap=true` gives passive popularity.

## To do

1. Import 3-4 real characters per camp (Iron Reflexes, hybrid with Deflection, hybrid without) near level 80 and compare
   armour, evasion, Deflection, life, resistances, max hits and gear cost.
2. Scan gear, supports and all skill groups for unsupported lines, and finish the table above from poe2db.
3. Model streaks: chance to die to 3-5 medium hits in about 2 s, with Leech, for each route.
4. Judge gear that changes the answer:
   - **Daresso's Defiance** (Gladiator Armour, level 58, 51 Str / 51 Dex) `[poe2db]`: 120-160% armour and evasion; each
     Frenzy Charge consumed gives a stack (up to 10) of 10% of evasion as Deflection Rating and 2% Skill Speed, one lost
     per damaging hit; +5% of armour applies to elemental damage per 5% Deflect chance. It fits the Frenzy plan, but it
     replaces a body with 43 Spirit and most of the resistances. Price not checked.
   - Deflection suffixes on evasion gear: 15-17% of evasion at item level 36, 18-20% at 48, 21-23% at 66 `[PoB data]`.
5. Decide the 13-point bleed branch: it is 21.7% of DPS `[PoB]`, and PoB leaves out part of Coagulation.
6. Give one tree with an order of points, and state what each step costs in DPS.

## Player decisions to respect

- No quality, socket, anoint or exalt spending until the gear is long-term. Hard to Kill rejected; Defiance only as filler.
- Blood Rage supports: Charge Profusion + Second Wind + Cooldown Recovery.
- Open to dropping the armour-applies-to-elemental nodes, and to dropping the bleed branch if it isn't worth 13 points.
- Jewels: happy to try a cheap Time-Lost Ruby now, in socket 2491 (sword cluster) or 59740 (bleed branch).

## Method notes

- `Stage.lua` mode `simlist` runs many `build_simulate` cases in one call. `build_simulate` ignores `equip` when `config`,
  `level` or `act` is passed too: set the config first with `config_set`, and select Perforate / Blood Waves first.
- PoB snapshot of the untouched import: `koalkado-fresh-2026-12-22`. Restore it when done.
- Repo rules: [AGENTS.md](../../../../../../../AGENTS.md).

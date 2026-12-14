# Independent validation of the Storm Blade Duelist build (2026-12-14)

Reviewer pass over `guide.md` (Current plan), `research/review-2026-12-14.md`, `site/index.html`, `pob-leveling.txt`
and `game/*.build`. Nothing in the repo was edited except this file. PoB (dev checkout, `pob` MCP) was used read-mostly;
see "How this was measured" for what was touched and restored. Labels: `[PoB-dev]` measured here, `[Estimate]` my
inference, `[Unknown]` not determinable from the repo or PoB. `BLOCKER` = plan wrong or infeasible, `FIX` = numbers or
text out of sync, `NICE` = optional.

## Verdict in one paragraph

The numbers are sound: every baseline and target-gear figure in the route table and on the page reproduces **exactly**
(0.0% difference, far inside the 2% tolerance) `[PoB-dev]`. The code on the page is byte-identical to `pob-leveling.txt`
and to the saved PoB build, and decodes to 11 loadouts. The plan has four real problems, none of them about damage:
(1) **attribute requirements are not met on baseline gear** in 03-08 and 10 (Int 7 against 10-15; Dex 87 against the
Machete's 94 at 10); (2) **Spirit**: PoB shows 100 Spirit in every loadout, but the campaign gives 30 until Act 3, and
loadout 03 reserves 60; (3) **support picks**: PoB finds sets that beat the chosen Perforate and Charged Slash supports
by well over 5% (Concentrated Area, Chaos Attunement), the review's "picks are within ~1-7% of the best" does not hold
on my re-run; (4) **gem levels run one level ahead of the area levels the guide itself states** at 04-06. Details and
evidence below.

## How this was measured

- Snapshot `validation-start-2026-12-14` taken before any change. Final state restored from it (see the last section).
- Baseline gear: PoB has no tool to switch item sets, so for each of 03-11 I activated the loadout (Stage `activate`)
  and re-equipped the **baseline** version of the items that differ between the loadout set and its
  `<loadout> (baseline gear)` set (weapon, Set 3 weapon, gloves, ring 1; amulet and ring 2 at 09 and 11), text taken
  from the saved XML, **including `Quality: 20` on the weapons** (my first pass dropped it and read 17% low; fixed and
  re-run). Then Stage `mainall` for Charged Slash (stat set Base) and Perforate (stat set Blood Waves). Target numbers
  come from the loadouts as saved, same stage mode. Support search: Stage `bestsupports` (non-destructive).
- A temporary copy `zz-validation-baseline.xml` was put in PoB's Builds folder to try opening a swapped copy of the
  build; that route was not taken (opening it needed discarding unsaved edits, which was refused) and the file was
  deleted again. `build_save` was never called, nothing in the repo or in PoB's saved files was changed.
- Two `bestsupports` runs with the full candidate list made PoB unresponsive for several minutes (the bridge dropped
  those calls); the 07 and 09 runs therefore use a 21-support shortlist.

## 1. Numbers (all loadouts, both gear levels)

Config per loadout as saved (Standard Boss Lv 83). "Δ" = difference to the guide's route table, which the page repeats.

| Loadout | Charged Slash tap, baseline | Perforate hit + bleed, baseline | Δ | Target gear CS / Perforate | Δ | Life / EHP | Res F/C/L | Verdict |
|---|---|---|---|---|---|---|---|---|
| 01 | 143 (target only, no baseline set) | – | 0 | – | – | 433 / 1,092 | 30/35/35 | OK |
| 02 | 330 (same) | – | 0 | – | – | 597 / 1,634 | 36/38/36 | OK |
| 03 | 789 | 1,609 (1,272 + 337) | 0% | 1,154 / 1,927 | 0% | 974 / 2,937 | 46/45/45 | OK |
| 04 | 1,333 | 2,394 (1,889 + 505) | 0% | 1,881 / 2,821 | 0% | 1,157 / 4,431 | 44/57/52 | OK |
| 05 | 1,781 | 3,617 (2,863 + 754) | 0% | 2,601 / 4,452 | 0% | 1,362 / 9,427 | 64/63/63 | OK |
| 06 | 4,326 | 6,246 (4,010 + 2,236) | 0% | 6,080 / 7,346 | 0% | 1,632 / 12,403 (CS-main 1,611 / 12,243) | 68/73/68 | OK |
| 07 | 6,601 | 12,480 (6,682 + 5,798) | 0% | 9,845 / 14,459 | 0% | 1,966 / 20,185 (CS-main 1,976 / 20,288) | 75/75/75 | OK |
| 08 | 10,325 | 29,580 (15,593 + 13,986) | 0% | 15,257 / 36,062 | 0% | 2,430 / 21,671 (CS-main 2,440 / 21,760) | 75/75/75 | OK |
| 09 | 15,880 | 33,319 (20,767 + 12,551) | 0% | 29,607 / 45,182 | 0% | 2,586 / 27,873 (CS-main 2,597 / 27,992) | 75/75/75 (chaos 56) | OK |
| 10 | – | 16,567 (10,436 + 6,131) | 0% | – / 18,304 | 0% | 2,331 / 40,309, block 31% | 75/75/75 (chaos 8) | OK |
| 11 | – | 30,342 (19,664 + 10,678) | 0% | – / 39,135 | 0% | 2,555 / 52,279, block 38% | 75/75/75 (chaos 56) | OK |

Notes:
- 01-02 were audited only as saved (no baseline set exists for them; their gear has flat lightning and is Act 1).
- The table's Life/EHP column mixes the two mains: 06 uses the Perforate-main values, 07-09 the Charged Slash-main
  values, which differ by 0.5-1% because the main skill decides which weapon set is active. Harmless; **NICE**: say
  which.
- Mana per second on the page ("Charged Slash about 109 mana/s and Perforate 120/s at Lv 85"): Charged Slash at 09
  is **108.6/s** (matches); Perforate at 09 is **101/s** and Perforate at 11 (1H + Targe) **174/s** `[PoB-dev]`, so
  the 120 matches neither. The guide's Open question 3b says "175/s and 125/s". See fixes.

## 2. Gates and timing, on baseline numbers

| Claim | Baseline evidence `[PoB-dev]` | Verdict |
|---|---|---|
| Perforate joins at Act 2 / loadout 03 and beats a Charged Slash tap on a boss at every stage | Total (hit + bleed): 1,609 vs 789, 2,394 vs 1,333, 3,617 vs 1,781, 6,246 vs 4,326, 12,480 vs 6,601, 29,580 vs 10,325, 33,319 vs 15,880. **Hit only**: 06 is 4,010 vs 4,326 (−7%), 07 is 6,682 vs 6,601 (+1%) | OK with a caveat: at 06-07 the win comes entirely from the bleed, which the guide itself calls the most generous number (P4). Say so on the page. |
| Charged Slash clears, Set 3 | Charged Slash needs Set 3 tree: elemental branch; 03-05 Set 3 gain was measured in the review, not re-run here | OK (not re-measured) |
| Weapon-set split option B for 06-09 (bleed nodes in Set 1, chain in Set 3) | Not re-run; set contents verified in the audit (section 4) | VERIFY (review numbers only) |
| Gate step 1: 1H + Targe in Set 1 from Act 5-6 gives −28% Perforate, +87% EHP at Lv 65 | No saved loadout holds it; the guide says it was measured "with the supports of that moment, then restored". Items named there (Falchion, Grand Targe) are not in the build. | VERIFY: not reproducible from the repo. It is on baseline gear by construction (a life/res 1H + Targe), but the number can't be checked. |
| Gate step 2 (pivot) at Lv ~72-75: nothing refunded, same regular tree 08 → 10 | Shared nodes are identical in 08 and 10 (23 shared notables and the same small-node counts); Set 1 and Set 2 identical; only Set 3 (12 nodes) is dropped | OK |
| Phase 2 keeps ~90% of Phase 1 boss damage, ~1.9x EHP | 10 vs 08: 16,567 vs 29,580 hit+bleed (56%) at Lv 75 but 40.3k vs 21.7k EHP (+86%); 11 vs 09: 30,342 vs 33,319 (91%), EHP 52.3k vs 27.9k (+87%) | OK at Lv 85. At the pivot level (Lv 75) Phase 2 does only **56%** of Phase 1 boss damage, not "~90%"; the page's "~90% damage" is a Lv 85 figure. **FIX (text).** |
| Pivot "costs no refund" | Shared tree identical (above) but 08 → 10 swaps 2H for Machete + Targe, **Dex 87 vs the Machete's 94** and Int 7 vs 15 (section 3) | Issue: the gear step needs attributes the regular tree does not give by Lv 75. |

Timings that hold only on target gear: none found. The target-vs-baseline table in the review reproduces and no
decision flips.

Spirit timing (a timing claim that is **not** justified): see section 3.

## 3. Feasibility

### 3a. Attribute requirements on baseline gear: **BLOCKER-class for the utility supports, FIX for the rest**
`build_issues` and the audit stats, `[PoB-dev]`:

| Loadout | Int have / need | Dex have / need | Str have / need | Result |
|---|---|---|---|---|
| 01-02 | 7 / none | ok | ok | OK |
| 03 | 7 / **10** | 52 / 28 | 120 / 48 | **Int not met** |
| 04 | 7 / **10** | 58 / 37 | 132 / 65 | **Int not met** |
| 05 | 7 / **10** | 69 / 41 | 149 / 74 | **Int not met** |
| 06 | 7 / **10** | 75 / 51 | 171 / 92 | **Int not met** |
| 07 | 7 / **10** | 81 / 62 | 208 / 113 | **Int not met** |
| 08 | 7 / **10** | 87 / 70 | 220 / 126 | **Int not met** |
| 09 | 25 / 15 | 106 / 80 | 241 / 147 | OK (the belt's +18 Int is baseline) |
| 10 | 7 / **15** | 87 / **94** (Machete) | 223 / 74 | **Int and Dex not met** |
| 11 | 25 / 15 | 106 / 94 | 261 / 80 | OK |

The Int shortfall comes from Magnified Area I (Intimidate) and Thrill of the Kill I (Rending Dash, Engage), both Int
supports (PoB data: Int 100%); Elemental Penetration at 09 also needs Int. In game a support whose attribute
requirement is not met does not apply `[Estimate]`. The guide only mentions Int once (Cyclone/Burgeon). It needs an
Int source (a few points of Int on jewellery, three Int in 03-08) or different supports. At 10 the plan says "any 1H
sword", but the Machete in the loadout needs Dex 94 against 87; pick a base with lower Dex requirement or add Dex.
Manifold Master's "20% reduced weapon attribute requirements" is not modelled by PoB, so the Dex gap at 10 may shrink
in game `[Unknown]`.

### 3b. Skill gem levels vs uncut skill gem levels
Wiki table (mechanics.md §1, pre-1.0, VERIFY-1.0): 27 → 8, 32-33 → 9, 37 → 10, 42-45 → 11, 47 → 12, 53-55 → 13,
58 → 14, 62 → 14-15, 66 → 14-16, 70 → 15-17, 74 → 16-18, 78 → 17-19, 80 → 17-20, 86 → 19-20.

| Loadout | Gem level in PoB | Area the guide gives | Max uncut skill level for that area | Verdict |
|---|---|---|---|---|
| 03 | 8 | ~26-29 | 8 at 27+ | OK |
| 04 | 10 | ~30-35 | **9** (10 needs area 37) | issue: one level ahead |
| 05 | 11 | ~37-40 | **10** (11 needs area 42-45) | issue |
| 06 | 13 | ~47-50 | **12** (13 needs area 53-55) | issue |
| 07 | 15 | ~55-65 | 13-15; 15 only from area ~62 | OK only at the end of the stage |
| 08 | 17 | 66-75 | 14-17; 17 only from area ~70-74 | OK only at the end of the stage |
| 09 | 19 | 80+ | 17-20 at 80, 19-20 at 86 | OK |
| 10 / 11 | 17 / 19 | 75 / 85 | as 08 / 09 | OK |

At 04-06 the loadouts assume the area level of the character level (37, 45, 53) rather than the range printed in the
support table (30-35, 37-40, 47-50). The page says "about 8 at area 27, 10 at 37, 13 at 55" which fits the character
levels. **FIX (text)**: either print the areas that match the gem levels or lower the gem level by one at 04-06.
Size of the damage effect of one gem level `[Unknown]` (not measured). Also **VERIFY**: the skills Perforate and
Rending Dash are Tier 5 in PoB's gem data (Intimidate and Haemorrhage Tier 3, Herald of Ash / War Banner / Herald of
Blood Tier 4), and the plan cuts Perforate at Lv 17 and Rending Dash at Act 2 with gem level 8. Guide Open question 7
says the tier-to-uncut-level rule for **skills** has no official source; if tier N needs an uncut gem of level N, a
level-8 uncut gem cannot make Perforate at Act 2 and the plan's boss skill arrives later than stated.

### 3c. Support tiers vs uncut support drop levels (2 from area 16, 3 from 33, 4 from 45, 5 from 55)
Tiers from PoB `Gems.lua`: Lightning Attunement, Innervate, Rapid Attacks I, Fire Attunement, Rage I, Tireless,
Magnified Area I, Shattering Parry, Prolonged Duration I, Vanguard I, Thrill of the Kill I = T1; Elemental Armament II,
Defensive Stance, Momentum = T2; Close Combat I, Cleaving Stance = T3; Rapid Attacks II, Heavy Swing = T4; Close
Combat II, Pure Brutality, Heft, Rage III, Culling Strike II = T5. Elemental Penetration is **Tier 0** in the data (the
guide and the research note call it T2; no tier needed).

| Loadout | Highest support tier used | Available at the stage | Verdict |
|---|---|---|---|
| 03 | T2 (Elemental Armament II, Defensive Stance not yet) | T2 from area 16 | OK |
| 04 | T2 | T3 from area 33 | OK |
| 05 | T3 (Close Combat I) | T3 | OK |
| 06 | T4 (Rapid Attacks II, Heavy Swing) | T4 from 45 | OK |
| 07 | T5 (Close Combat II, Pure Brutality, Heft) | T5 from 55 | OK |
| 08-11 | T5 (+ Rage III, Culling Strike II) | T5 | OK |

All pairings are tier-feasible. The count of **uncut supports** is the real risk (scarce in the campaign) and is not
checkable here.

### 3d. Sockets vs the Jeweller's Orb plan
Socket counts in PoB match the plan at every loadout (2 per gem to 03; Charged Slash 3 at 04; Perforate 3 and Bloodied
Blade 3 at 05; Perforate 4 at 06; Charged Slash and Perforate 4 at 07; Perforate 5 at 08; Charged Slash 5 at 09).
Issues:
- **Lesser supply**: the plan spends three Lessers by Act 3 end (Charged Slash at 04, Perforate and Bloodied Blade at
  05) and a fourth ("any spare Lesser", Parry's Vanguard I) at 06. Only **one** is guaranteed (Orok Camp, Act 3); the
  rest are drops `[Unknown]` (area 25+). **FIX (text)**: say what to do with one Lesser, in priority order.
- The Lesser put on Perforate at 05 is replaced by the Greater at 06 (Greater sets 4 on a 3-socket gem), so that Lesser
  is spent for one stage. Putting the 05 Lesser on Parry or Bloodied Blade's second would keep the Perforate Lesser
  for later. **NICE.**
- **10-11**: Bloodied Blade carries **4** supports (Rage III, Rapid Attacks II, Defensive Stance, Cleaving Stance)
  but the Orb table has no row for a third Greater (Perforate and Charged Slash took the two). **FIX (text)**.
- Page: "Lesser x3 (first one guaranteed)" matches; the guide's "(Greater #1)/(#2), Perfect #1/#2" rows match the PoB
  sockets.

### 3e. Spirit reservations: **FIX, with a plan-level consequence at 03**
PoB shows **Spirit 100 in every loadout including 01-06**, but the campaign gives +30 at Freythorn (Act 1), +30 at
Azak Bog (Act 3) and +40 in Act 5 (campaign.md §1b, VERIFY-1.0).
- Reservations with the Perforate set active `[PoB-dev]`: 02: Herald of Ash 30; 03-04: Herald of Ash + War Banner 60;
  05-06: 60 (06 has Blood of the Arena as a free group); 07-09: + Herald of Blood = 90; 10-11: Herald of Blood 30.
- At **03 (Act 2 end, real Spirit 30)** the loadout holds Herald of Ash **and** War Banner (60). Azak Bog is Act 3, so
  War Banner at 03 does not fit. 04 ("Act 3 first half") fits only if Ignagduk is already dead `[Unknown]`. 07 (Lv 65)
  fits (90 of 100) only if the Act 5 +40 is real and collected (VERIFY-1.0 in the guide).
- Side effect: with a Set 3 skill as main the audit read "Spirit unreserved 100" (reservations of the skills pinned to
  Sets 1-3 are not counted while Set 3 is active). Cosmetic, but don't read spirit off a Charged Slash-main sidebar.
- Fix: remove War Banner from 03, or label it Act 3 only; set the Spirit total per loadout (30 / 60 / 100) so PoB flags
  overspend.

### 3f. Ascendancy points vs trials reached
`ascendancyPointsUsed`: 03 = 2, 08 = 6, 11 = 8 `[PoB-dev]` (others inferred from the node lists: 06 = 4, 09 = 8; 10 = 6 with
Vaal replacing Karui). That is trial 1 (Act 2), trial 2 (Act 4), trial 3 (maps), trial 4 (maps): consistent with the
guide's table. Two points:
- Guide VERIFY #16: in 0.5 the first two trials are Act 2 Sekhemas and Act 3 Chaos, which would give 4 points by Act 3;
  the plan leaves 04-05 at 2 points. If Chaos is in Act 3 the plan is leaving 2 points unspent for two loadouts
  `[Unknown]`.
- **Loadout 11 does not hold the picks the guide says it has**: the Formative Years and Defensive Styles nodes carry
  no choice (the audit lists them under their base names, no Pit Fighter, no Abundance), and loadout 11 has no Blood
  of the Arena skill group. Loadout 10 does hold Pit Fighter. The guide and page say Phase 2 endgame takes
  **Abundance** and keeps Blood of the Arena. **FIX**: PoB code/planner files for 11. Effect on the 11 numbers is
  probably small (PoB models neither the Blood Loss payoff nor the leech) `[Estimate]`.

### 3g. Character level vs passive points used
PoB's auto level reproduces the loadout's title level at **all 11 loadouts** (12, 16, 30, 37, 45, 53, 65, 75, 85, 75,
85) `[PoB-dev]`. Caveat: the points PoB reports as `used` equal **shared nodes + the sum of the three sets** (03: 50 =
32 + 6 + 6 + 6; 08: 123 = 87 + 12 + 12 + 12; 11: 124 = 93 + 16 + 15), while the guide's rule is "cost = shared +
largest set". Either PoB's level estimate is conservative (the build would be reachable earlier) or the guide's rule
is too generous. **VERIFY** in game with a Lv 30 character: can you hold 32 regular + 6 per set?

## 4. Weapon sets

Counts from the audit (notables + small nodes per set), all as the guide states:

| Loadout | Set 1 | Set 2 | Set 3 | Shared (derived) | Matches guide? |
|---|---|---|---|---|---|
| 03-05 | 6 | 6 | 6 | 32 / 39 / 51 | yes (6/6/6) |
| 06 | 15 | 14 | 15 | 54 | yes |
| 07 | 13 | 14 | 14 | 75 | yes |
| 08 | 12 | 12 | 12 | 87 | yes |
| 09 | 12 | 12 | 12 | 97 | yes |
| 10 | 12 | 12 | 0 | 87 | yes |
| 11 | 16 | 15 | 0 | 93 | yes |

- Set contents: Set 1 = Overwhelm + 5 Two Handed Damage (03-05); Perfectly Placed Knife, Staggering Wounds, Slicing
  Stance + bleed/Str smalls from 06 (Non Lethal at 07 only); Set 3 = elemental branch (03-05), + Overwhelm,
  Colossal Weapon, Flash Storm chain from 06 (Flash Storm until 07, gone at 08); Set 2 = Combatant, Grandstanding +
  Parry/warcry smalls, Reverberating Parry and Full Counter from 06. All as in the Current plan table. OK.
- **Same 2H sword in Set 1 and Set 3 from 03** (earlier than "from 06" in the brief): the two weapon slots hold
  identical items in 03-09 on both gear levels (item text compared). OK. Game feasibility is `VERIFY-same-item`.
- **Skill pins** `[PoB-dev]`: Charged Slash [3]; Bloodied Blade, Perforate, Rending Dash [1]; Intimidate and Parry [2];
  Herald of Ash, War Banner, Herald of Blood, Blood of the Arena [1,2,3]; in 10-11 Perforate, Engage, Bloodied Blade,
  Haemorrhage, Rending Dash, Sword Slash [1], Intimidate and Parry [2], no Charged Slash. OK.
- **Set 3 empty in 10-11**: yes (`ws 12/12/0`, `16/15/0`, no Set 3 weapon). PoB warns "16 Weapon set 3 passives
  available" at 11: expected, but it also warns "1 Weapon set 2 passive available" there: **NICE**, one spare point in
  Set 2.
- **Parry group disabled only in 10-11**: yes. It is `(off)` at 10 and 11 and enabled at 02-09. The guide's Phase 2
  text still lists Parry on Set 2, so say on the page that PoB's 10-11 numbers carry no Parry value `[PoB-dev]`.
- Per-set masteries: PoB holds one (Ruin in 03-09, Conviction in 10-11), so the three-mastery plan is unmodelled, as
  the guide says.

## 5. Does every support earn its socket?

Method: Stage `bestsupports` (greedy fill + one swap round over every compatible support at or below the stage's tier;
stat set Blood Waves for Perforate, Base for Charged Slash), baseline gear, same socket count as the loadout, compared
with the measured value of the chosen set. Attribute requirements are **not** part of that search.

| Loadout | Skill (metric) | Chosen set | Value | Best set found | Value | Δ |
|---|---|---|---|---|---|---|
| 05 | Perforate (hit + bleed) | Fire Attunement, Rapid Attacks I, Close Combat I | 3,617 | Concentrated Area, Chaos Attunement, Fire Attunement | 4,325 | **+19.6%** |
| 05 | Charged Slash (tap) | Lightning Attunement, EA II, Rapid Attacks I | 1,781 | Concentrated Area, Innervate, Elemental Armament II | 2,065 | **+15.9%** |
| 07 | Perforate | Pure Brutality, Heavy Swing, Heft, Close Combat II | 12,480 | Pure Brutality, Concentrated Area, Heavy Swing, Heft | 13,789 | **+10.5%** |
| 07 | Charged Slash | Lightning Attunement, EA II, Rapid Attacks II, Close Combat II | 6,601 | Concentrated Area, Innervate, EA II, Lightning Attunement | 7,585 | **+14.9%** |
| 09 | Perforate | Pure Brutality, Heavy Swing, Heft, Close Combat II, Rapid Attacks II | 33,319 | Pure Brutality, Concentrated Area, Heavy Swing, Heft, Close Combat II | 39,212 | **+17.7%** |
| 09 | Charged Slash | Lightning Attunement, EA II, Rapid Attacks II, Close Combat II, Elemental Penetration | 15,880 | Concentrated Area, Innervate, Elemental Focus, Lightning Attunement, EA II | 19,520 | **+22.9%** |

07 and 09 searches were restricted to a 21-support shortlist (the chosen ones, the attunements, Concentrated Area,
Chaos Attunement, Open Wound II, Deep Cuts II, Elemental Focus, Rage, Innervate, Brutality II) because the full
search made PoB unresponsive and the bridge drop the call. The 05 search used all 151 / 161 compatible supports.

Reading the 05 rows:
- Both searches choose **Concentrated Area I** (T1) first (+31.6% alone on Perforate, +31.7% alone on Charged Slash).
  The review excluded it on Charged Slash for "smaller area" and listed no reason for Perforate, where area is
  irrelevant against a single boss. PoB treats it as a straight more-damage support `[PoB-dev]`; whether the game does
  the same at gem level 1 is `[Unknown]`. For Perforate it is the clearest miss: the chosen supports are below the best
  by far more than 5%.
- Chaos Attunement (T3) scores second on Perforate; it needs a chaos-damage source, which Blood Waves does not
  obviously have. Treat as a PoB artefact until checked in game `[Estimate]`.
- At 07 and 09 the pattern is the same: Concentrated Area replaces **Rapid Attacks II** on Perforate (the other four
  chosen supports stay) and is the first pick on Charged Slash. Perforate's chosen sets are 10-18% below the best
  found; the T5 core (Pure Brutality, Heavy Swing, Heft, Close Combat II) is confirmed as right.
- Caveats `[Estimate]`: (a) PoB counts Concentrated Area as unconditional more damage and ignores the smaller area; it
  is a single-target boss win for Perforate, a clear-speed loss for Charged Slash; (b) the Charged Slash search also
  likes Innervate and Elemental Focus, which the guide excluded for Shock reasons (Innervate halves Shock chance,
  Elemental Focus removes ailments); read only the Concentrated Area result as meaningful there; (c) Concentrated
  Area is an Int support, so it adds to the Int shortfall in 3a at 05 and 07.

## 6. Consistency: guide vs page vs PoB vs planner files

Grep results:
- Dropped names in the **Current plan**: Open Wound / Deep Cuts appear once, as "don't use" (fine). No "Cyclone", no
  "permissive gear". "Defensive Stance" appears only at 05+ (matches PoB: absent at 04).
- On the **page**: Open Wound and Deep Cuts appear in "Not on Perforate: Open Wound and Deep Cuts (below no support in
  PoB), Bleed IV, Bloodlust, Haemocrystals (they stop the bleed)". AGENTS.md says the page has no "why we rejected X"
  lines. **NICE**: delete the sentence. "Bleed IV, Bloodlust, Haemocrystals" are not in the guide's Current plan.
  Defensive Stance is on Bloodied Blade at "Lesser 3" in the Act 3 row, i.e. 05, consistent.
- Dated sections below the Current plan still contain Cyclone (13 lines), Open Wound (4), Deep Cuts (3); they are
  history and say so. Not a defect.

Numbers: every route-table number on the page equals the guide's table (checked row by row: Perforate / CS / EHP and
the target pair), and both equal PoB (section 1). Things that disagree:
1. **Perforate mana per second** on the page (120 at Lv 85) vs PoB 101/s (loadout 09) and 174/s (loadout 11); the
   guide's Open question 3b says 175 / 125. Charged Slash's 109 matches. **FIX.**
2. **Ascendancy names** on the page route table and in the ascendancy table: "Formative Years → Pit Fighter" at 06 and
   "Defensive Styles → Bait and Switch" at 09, "→ Abundance" at 11. PoB 06 and 09 carry Pit Fighter / Bait and Switch;
   loadout **11 carries neither Pit Fighter nor Abundance** (section 3f). **FIX.**
3. Page "Phase 2 ... ~90% damage" is a Lv 85 figure only (section 2). Route row 10 shows 16.6k against 29.6k at Lv 75.
4. Page route row 03 lists "Set 3: Forces of Nature branch (6)" and Spirit for Act 2 as "same" (Herald of Ash only);
   PoB 03 also holds War Banner (section 3e).
5. Guide Current plan says the support-table areas are "03 ~26-29, 04 ~30-35, 05 ~37-40, 06 ~47-50" while the gem
   levels follow 27 / 37 / 45 / 55 (section 3b).
6. Planner files (`game/*.build`): see section 7; they carry the same trees and sets (counted below).

## 7. Import check

- `pob-leveling.txt` (24,208 chars) equals the code embedded in `site/index.html` **character for character**.
- It decodes (base64url, zlib) to 320,070 bytes of XML that is **identical** to the saved PoB build file; it contains
  11 specs, 11 skill sets, 11 config sets and 20 item sets (the 11 loadout sets plus nine `(baseline gear)` sets).
- Loadout titles inside the code match the guide (01 ... 11).
- Planner files: not decoded here beyond existence (Charged Slash route 56.7 KB, Bleed route 59.8 KB, both dated
  2026-12-14 19:47, same time as `pob-leveling.txt`). Whether they carry the same set splits was not diffed `[Unknown]`.

## 8. Open VERIFY items and whether the repo settles them

| Item | Settled in the repo? |
|---|---|
| Uncut support drop levels (2 from 16, 3 from 33, 4 from 45, 5 from 55), VERIFY-1.0 | No: single pre-1.0 wiki source. The plan's tier use is consistent with it (3c). |
| Uncut skill gem levels by area, and the rule for skill tiers (Perforate T5, Rending Dash T5) | No (guide Open question 7: "nothing official"). Needs a check in game before relying on Perforate at Act 2. |
| `VERIFY-same-item`: same 2H in Set 1 and Set 3 | No. PoB allows it. If not, the guide says a weaker second 2H only loses Charged Slash damage. |
| `VERIFY-set-dup` (same node in two sets) | Settled as **not needed** by the review (different nodes per set). |
| Q19: does a weapon swap end a stance? | Not settled. The guide notes "your Parry test suggests no"; the pack loop (Set 1 → Set 3) and the boss loop (Set 2 → Set 1) both rely on it. |
| Parried vs bleed (P1, P4), Parried survives the swap (P2) | No. The page's "Parried" rows are hand estimates and labelled so. |
| Spirit: +30 Azak Bog (Act 3), +40 Act 5, `VERIFY-1.0` | campaign.md lists them as mostly resolved from PoB data and trackers (one guide says Matlan Waterways); not confirmed in game. Plan depends on +40 for Herald of Blood at 07. |
| Second trial location/level, Chaos trial at Act 3 | No (VERIFY #16). |
| Quest weapon-set points (8 / 10-12 / 16 / 22 / 24, +6 Manifold Master) | The guide's numbers cover every loadout (max Set size 16 at 11, 15 at 06); campaign.md says trackers list 11 rewards, PoB counts 12. Not confirmed. |
| Manifold Master "20% reduced weapon attribute requirements", Giant's Blood math (3d) | No; PoB parses neither. Matters for the Dex gap at 10. |
| Per-set masteries active only on their set | No. |
| Perforate's bleed realism (P4) | No. Every Perforate number depends on it. |
| Re-check after PoB 1.0 release | Not applicable yet. |

## Ranked list

### Blockers (plan wrong or infeasible)
1. **Attribute requirements unmet on baseline gear** (3a): Int 7 vs 10 in 03-08 and vs 15 at 10; Dex 87 vs 94 for the
   Machete at 10. Two utility supports (Magnified Area I, Thrill of the Kill I) and the pivot weapon do not work as
   built. Give the build an Int source, or swap those supports for Str/Dex ones, and choose a pivot weapon with a Dex
   requirement the tree reaches.
2. **Spirit at 03 (and unverified at 04, 07)**: War Banner is in loadout 03 while only 30 Spirit exists; PoB hides it
   because it reports 100 Spirit everywhere (3e).
3. **Perforate / Rending Dash are Tier 5 skills used from Act 2** (3b): unverified rule for skill tiers. If tier N
   needs an uncut skill of level N the boss skill is not available at 03 and the whole Phase 1 boss plan moves later.

### Fixes (numbers or text out of sync)
4. Support picks: on baseline gear Concentrated Area beats the chosen sets by +10.5% to +19.6% on Perforate (05, 07,
   09) and +14.9% to +22.9% on Charged Slash (05, 07, 09, with the caveats in section 5). Replace the review's
   "within ~1-7%" line for Charged Slash and the review's Perforate choice at 07-09 (Rapid Attacks II → Concentrated
   Area). Confirm in game that Concentrated Area adds damage the way PoB models it.
5. Loadout 11 has no Pit Fighter and no Abundance picks and no Blood of the Arena group; guide and page say it does.
6. Perforate mana/s on the page (120) vs PoB 101 (2H, 09) and 174 (Phase 2, 11); Charged Slash 109 is right.
7. Gem level one ahead of the stated area at 04, 05 and 06 (3b); the "areas" column in the supports table.
8. Jeweller's Orb plan: three Lessers by Act 3 end plus a fourth at 06 (only one guaranteed); Bloodied Blade's 4th
   socket at 10-11 has no orb; the 05 Lesser on Perforate is superseded at 06.
9. The "~90% damage" for Phase 2 holds at Lv 85 only; at the Lv 75 pivot it is 56% (10 vs 08). Say it on the page.
10. "Perforate beats a tap at every stage" holds on hit + bleed; on hit only it loses at 06 (−7%) and ties at 07.
11. Step 1 gate numbers (−28% / +87%) are not reproducible from the repo: add a loadout or an item set that holds
    the 1H + Targe so they can be re-measured.
12. Page still carries "Not on Perforate: Open Wound and Deep Cuts ... Bleed IV, Bloodlust, Haemocrystals".
13. PoB reports `used` = shared + sum of sets; the guide's cost rule is shared + largest set (3g).

### Nice to have
14. Table of Life/EHP states which main skill it was read with.
15. Spend or note the spare Set 2 point at 11.
16. Per-loadout Spirit total in PoB (30 / 60 / 100) so overspend is flagged.
17. Decode and diff the two `.build` planner files against the PoB sets.

## Restore and clean-up

Restored with `snapshot_restore validation-start-2026-12-14` (PoB also keeps the pre-restore state as
`before restoring 'validation-start-2026-12-14'`). Verified afterwards: the Stage `audit` dump of all 11 loadouts
(trees by set, items, gems with pins, stats) is **identical** to the one taken before any change, loadout 11 is
active, Perforate Blood Waves reads 39,134.5 combined as at the start. PoB marks the build "unsaved" after a restore;
it was not saved. `git status` shows only this new file.

## Applied (same day, by the build session)

| # | Finding | Done |
|---|---|---|
| 1 | Int / Dex unmet | +10 Int on Ring 2 in 03-08 (+15 at 10), both gear levels. Dex at 10: Manifold Master's "Martial Weapons have 20% reduced Attribute Requirements" (PoB doesn't parse it) makes the Machete ~76 Dex `[Patch-math]`; no change |
| 2 | Spirit | PoB quest checkboxes per loadout config (01-03: 30, 04-06: 60, 07+: 100); War Banner off in 03. Side effect: life/res at 01-06 now exclude later acts' quest rewards (e.g. 03 life 928, fire res 36%) |
| 3 | Tier 5 skills at Act 2 | Not an issue: 1.0 guide sites say an uncut skill gem of level N cuts any tier ≤ N (tiers 1/3/5/…/13), so level 8 cuts Perforate. Still VERIFY in the Gemcutting window |
| 4 | Concentrated Area | On Perforate in every loadout (replaces Rapid Attacks; Close Combat II at 07). Not on Charged Slash (clear area) |
| 5 | Loadout 11 ascendancy | Pit Fighter + Abundance chosen; Blood of the Arena group appears. Numbers unchanged (PoB models neither payoff) |
| 6 | Gem levels 04-06 | Lowered to 9 / 10 / 12 |
| 7 | Mana | 109 (CS) / 87 (Perforate 2H) / 103 (Phase 2) at Lv 85 |
| 8 | Orbs | Guide says which Lesser is guaranteed, the priority for later ones, Greater #3 for Bloodied Blade; a Lesser is a prerequisite for the Greater (3rd socket before 4th), so the 05 Lesser isn't wasted |
| 9 | Phase 2 at Lv 75 | Text says 56% at the pivot, 91% at Lv 85 |
| 10 | Hit-only | With Concentrated Area Perforate's hit alone beats the tap at 06 (+4%) and 07 (+12%) |
| 11 | Gate step 1 | Item set `07 Acts 5-6 end Lv 65 (gate step 1: 1H + Targe, baseline)` (Falchion + Grand Targe, Lv ≤ 65): Perforate −41%, EHP +93% |
| 12 | Page rejection line | Removed |
| 13 | Point counting | PoB's level estimate (`EstimatePlayerProgress`) already subtracts all sets but the largest; the `used` counter is a raw sum. Rule unchanged, VERIFY in game |
| 14 | Life/EHP main | Column now read with Perforate main, stated |
| 15-17 | Spare Set 2 point, planner diff | Not done |

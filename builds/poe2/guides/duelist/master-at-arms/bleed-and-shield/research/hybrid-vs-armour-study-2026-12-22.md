# Hybrid vs armour study: results and hand-over (2026-12-22)

Written for: the session that maintains the rest of this build. It answers
[hybrid-vs-armour-brief-2026-12-22.md](hybrid-vs-armour-brief-2026-12-22.md).

**Status:** applied 2026-12-22. Merged with the damage changes in `guide.md`, section "Final build (2026-12-22)", which holds the final
point order and numbers. The text below is the study as written; its open choice (Bait and Switch or Vaal) ended as Abundance, then Vaal.

Labels: `[PoB]` = PoB 0.27.0 on the fresh Lv 66 import (Perforate / Blood Waves, Rage 30, Readied, enemy bleeding, leeching,
Hit Recently, standard boss Lv 66). `[Estimate]` = my own streak / stun / freeze model fed with PoB stats.

## Decision proposed
**Hybrid armour/evasion, Deflect as a later layer, no Iron Reflexes for now.** The margin is small. Iron Reflexes (28492) is
1 point on the same tree, so it stays available as a switch.

| Talon + Hide + Backup Plan, no Tempered | Hybrid | + Iron Reflexes | Hybrid, new body + boots | + Iron Reflexes, new body + boots |
|---|---|---|---|---|
| Max physical hit `[PoB]` | 1,590 | **1,866** | 1,911 | **2,112** |
| 5 mixed hits in 2 s `[Estimate]` | **645** | 577 | **820** | 751 |
| Same, unevadable `[Estimate]` | 452 | **577** | 652 | **751** |
| 5 cold / 5 lightning hits `[Estimate]` | **1,110 / 647** | 695 / 405 | **1,559 / 846** | 1,247 / 677 |
| Freeze chance, 400 damage hit `[Estimate]` | **15%** | 28% | **10%** | 15% |
| EHP `[PoB]` | **4,487** | 2,910 | **6,639** | 4,397 |

Streak rows = size of each hit at which the streak kills 5% of the time. EHP averages evasion out, so it flatters hybrid.
"New body + boots" = test rares on Str/Dex bases, 80 and 60 life, three resistances each; enemies Lv 70 in the model.

## Tree, in order
Every step is 0% DPS `[PoB]` with the banner not planted. The cost is the damage nodes not taken (for scale: Cruel Methods, 3 points, +7%).
"Net" is against today's tree. Streak = 5 mixed hits.

| Step | Nodes | Net points | EHP now / new gear `[PoB]` | Streak now / new gear `[Estimate]` |
|---|---|---|---|---|
| Today | | 0 | 3,655 / 5,790 | 509 / 699 |
| 1. Refund Tempered branch (6); Backup Plan 2, Saqawal's Talon 3, Saqawal's Hide 1 | out: 51561 62498 7716 11786 29447 18157; in: 36170 53853, 59281 1221 62237, 35743 | 0 | 4,487 / 6,639 | 645 / 820 |
| 2. General's Bindings | 23888 7390 17150 | 3 | 4,696 / 6,887 | 664 / 839 |
| 3. Retake the Tempered branch | the six above | 9 | 5,172 / 8,558 | 691 / 898 |
| 4a. Knight of Tarcus | 37612 13279 61657 17750 658 1861 | 15 | 5,772 / 10,200 | 703 / 929 |
| 4b. Knight of Izaro | 65324 9863 | 17 | 6,149 / 10,960 | 708 / 930 |
| 4c. Knight of Chitus | 3191 24736 | 19 | 6,443 / 11,495 | 720 / 930 |

- With 6 spare points, skip the refund in step 1. Tempered before the Knights: 6 points give about the same streak gain as the Knights' 10.
- **Optional, only if stuns still kill:** Unwavering Stance, 4 points (27439 22975 16845 14540). No light stuns; sprint speed bonus halved.
- **Keep** the 13-point bleed branch (−21.8% DPS without it, and PoB undervalues it) and Fortifying Blood (−8.3% EHP without it, leech).

### All three Knights (user's question): yes
- Chitus + Izaro alone is 8 points through 45808 / 35623. **All three is 10** through Tarcus. For those 2 points: EHP
  6,091 → 6,443 now, 10,514 → 11,495 with new gear; the 5-hit streak barely moves (720 → 720, 924 → 930).
- Texts (tree data; Izaro checked on poe2db). Tarcus: +20% of armour applies to elemental damage, 30% Presence area, 15% Glory generation. Izaro: +12%, 10% of evasion as
  Deflection, 25% reduced Armour Break taken, **Banner Skills have 15% increased Aura Magnitudes**. Chitus: 12% of evasion as Deflection, block, 15% Parried debuff magnitude.
- **Banner `[PoB]`:** planted War Banner 18,745 → 27,012 DPS (+44%). With Izaro 27,931, a further **+3.4%, only while planted**. Tarcus's
  Glory should bring banners sooner, but uptime is `[Unknown]` (100 Glory, 10 s, 50% less Glory from uniques `[poe2db]`).
- Deflect chance with all three: 25% now, 18% with the new gear (less evasion).
- Path nodes 37612 and 13279 are "+5 to any Attribute". Set to Dex they give +10, which is what is missing (72 → 82) if the Bushwhack boots go.

## Gear
1. Unclaimed in the import: Sisters of Garukhan, +10% lightning (quest node 49308). The user checks campaign rewards themselves.
2. Body and boots with life + resistances matter more than the camp: EHP 3,655 → 5,790, max lightning hit 1,633 → 2,728,
   or about 3,000 with step 1's nodes. Bases: Golden Mail (Lv 62), Dastard Armour (Lv 65), Bold Sabatons. Costs in that test: free Spirit 53 → 10, Dex 92 → 72.
3. Charms: Valako's Roar (lightning), Stone (stun), Thawing (freeze).
4. Deflection suffixes only once resistances are capped. With the test body and boots and no tree changes `[PoB]`, two 20% Deflection
   suffixes give only 9% Deflect `[Estimate]`. In place of both lightning suffixes: max lightning hit 2,728 → 1,437, EHP 5,790 → 4,816. In
   place of one fire and one cold: max cold hit 4,674 → 2,814, EHP 5,296. The streak doesn't improve in either case.

## Deflect package `[Estimate]`
- **Bait and Switch** (Defensive Styles 57008, ascendancy points 5-6): guaranteed Deflect on the first hit if none Recently, no
  Deflection Rating needed. Largest first hit survived +54-58% on either route; a small hit can use it up. **Competes with Vaal
  Artefacts**, so decide it together with the damage changes.
- Refraction II on War Banner: +2-4% streak, only while planted. Daresso's Defiance, Elevore, Atziri's Step: worse than life/resistance rares until capped.

## Ladder check
129 of 207 matching characters (Lv 77-81; poe.ninja rate limit), re-run under one PoB config. Streak at equal life and
resistances, 5% / 50% death chance: Iron Reflexes 927 / 927, hybrid 858 / 990, hybrid + Deflect 855 / 1,050. Deflect users: median 20%, max 25%
chance. The brief's 62% Deflect / 22,835 EHP is not realistic at this level.

## What conflicts with the damage plan
- Loadout **06** removes Tempered, Backup Plan, Fortifying Blood and Goring to pay for the bleed trunk; this study wants the first three. One of the two has to move or wait for levels.
- Points: steps 1-4 need 19 net. Ascendancy 5-6: Bait and Switch or Vaal Artefacts.
- If the damage changes raise banner uptime, Izaro and Tarcus move up the order.

## Would change the answer
- **To Iron Reflexes:** deaths mostly from red-flash boss slams, or a very strong pure armour body. Asked the user what kills them most; not answered yet.
- **Evasion not entropy-based:** the model assumes it is, from search summaries of the wiki, not a test. With independent rolls Iron Reflexes wins the streak test too.
- **Deflect sooner:** resistances capped cheaply, or more than about 40% Deflect reachable.

## Corrections and measuring traps
- `guide.md` "Survivability in early maps" lists Talon + Hide + Backup Plan as 7 points / EHP 4,330 and Chitus + Izaro as +8 / 5,236. Here: **6 points / 4,487**, and 5,128 after those two. Update it when the plan is agreed.
- `build_simulate` / `simlist` add **each listed node's own full path from the current tree**. Listing a chosen route silently adds
  other routes' nodes. Compare `pointsAdded` with the intended count, or really allocate and restore a snapshot. The first chat
  answer had this error (Deflect step shown as 6,300 / 6,920 EHP), and gave the new-gear max
  lightning hit as about 4,500 (it is 2,728) and the Deflection suffix swap as 5,423 → 3,084. This file replaces those figures.
- After many preview calls the open build had lost its node variant choices (Dex 92 → 87, EHP 3,655 → 3,324; cause not proven). Start and end every batch with a no-op row; `snapshot_restore` fixes it.
- PoB snapshots: `koalkado-study-configured` (then set `conditionBeenHitRecently`), `koalkado-study-import-raw`, and
  `pre-study-open-build-2026-12-22` (the unsaved build that was open before).

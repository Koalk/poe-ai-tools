# Bloodletter Duelist (formerly Storm Blade): Perforate bleed + Eviscerate burst, Act 4 → endgame maps, PoE2 1.0

> **Update log (newest first).** This is the only change history. The public page ([site/index.html](site/index.html))
> is a one-page sheet of the *current* plan with a single "Updated <date>" line: when the build changes, rewrite the
> affected parts of the page (no log there) and re-embed `pob-leveling.txt`. Keep guide, page and PoB code in step.
> - **2026-12-22 (night, your call: Battle Trance and new Perforate supports).** **Battle Trance** is the first buy after Lv 66 (4 points, Lv 70): maximum Rage 44, +11%.
>   **Perforate** drops Open Wound and Close Combat I for **Heavy Swing and Heft**: 20.1k → 28.2k at Lv 66 `[PoB]`. Ancestral Crescendo is the fifth support. Heft was
>   confirmed on 2026-12-14 and got lost in the bleed rework without a reason; it is also Eviscerate's fourth support now. Herald of Blood gets Magnified Area I as third.
>   **Order after Lv 66 changed** (4 points later): Battle Trance, Heavy Weaponry, Greatsword, socket 24912, Tempered Defences, General's Bindings, Cruel Methods, Knight of Tarcus.
>   Knights of Izaro and Chitus no longer fit by Lv 98 (EHP 12,258 → 11,526, DPS 46.9k → 58.0k). Loadout names: 04 and 06 are Lv 89, 07 and 08 are Lv 91.
> - **2026-12-22 (night, your call: Blood Rage in, Engage out of loadouts 01-05).** Two sources of Frenzy Charges: **Combat Frenzy** fed by **Pin on Herald of
>   Blood** (now from loadout 01), and **Blood Rage** (Charge Profusion I, Second Wind I, Cooldown Recovery I). Bloodied Blade takes Rage II in 01-02 instead of
>   Close Combat I, to refill Rage. Set 2 is Parry only. DPS and EHP unchanged `[PoB]`. Pivots 06-08 keep Engage (the Greentusk loop) and have no free
>   gem slot for Blood Rage. **Corrected:** at 30 Rage it gives about 1.8 charges, not the 2.5 of the earlier brief, which assumed Battle Trance (44 Rage).
> - **2026-12-22 (late, your call: Abundance replaces Bait and Switch; every output refreshed again).** Ascendancy points 5-6 =
>   **Abundance** (leech overflow), 7-8 = **Vaal Artefacts** with the last trial, and that trial is the **Giant's Blood gate**. Why: overflow
>   gives up to +50% life and should keep the leech bonuses on at full life (leech on vs off: +17.8% DPS, +6% EHP at Lv 66 `[PoB]`); Bait and Switch
>   helps one hit at most every 4 s. Vaal cuts a Sable Edge under Giant's Blood from 201 / 141 to 126 / 88 Str / Dex. 07 and 08 switch one attribute node to Dexterity.
>   Planner files fixed the same night: Blood of the Arena and Parry (granted skills) were missing with their supports, and each skill now says its weapon set.
> - **2026-12-22 (FINAL version: study merged with the damage changes; tree, sets, loadouts, supports, PoB code, planner files,
>   page and filter all rebuilt).** Section [Final build](#final-build-2026-12-22) replaces everything below it as the plan.
>   PoB build `Bloodletter Duelist 2026-12-22 final` (8 loadouts), built from the live Lv 66 character on PoB 0.27.0.
>   **New:** hybrid armour/evasion with Deflection; damage-only nodes moved from the shared tree to Set 1 (frees 16 shared points
>   at no DPS cost); **Set 3 gets a job: Mark and Banner**; three Knights as the long-term defence.
>   **Reversed on purpose:** (1) ascendancy points 5-6 went to Bait and Switch (replaced the same day, entry above), Vaal Artefacts moves to 7-8 (survival is the
>   problem now); (2) PoB Spirit is legal again, so the best-in-slot Blood of the Arena list waits for
>   Spirit; (3) **Pure Brutality is out**: PoB applies it instead of Brutality II, −24%; (4) Intimidate leaves the main loadouts
>   (9 skill gems is the cap, the old loadouts had 10) and stays in the pivots.
>   **Dropped by your call:** the whole Mass Hysteria cluster (half of it needs allies).
>   **Fixed:** Greatsword costs 6 points from attribute node 37258 (the 58815-37084 link never existed); node 11037 is **Combatant** for a Duelist, older
>   text calls it Volatile Catalyst; War Banner must not be pinned to one set, because a reserved skill turns off when you leave it.
> - **2026-12-22 (survivability in tier 1 maps, decisions for the live character; loadouts, PoB code, planner files and page NOT
>   changed yet):** direction is hybrid armour/evasion with Deflection, provisional until the
>   [hybrid vs armour study](research/hybrid-vs-armour-brief-2026-12-22.md) is done. Section "Survivability in early maps (2026-12-22)".
>   (Superseded the same day by the entry above.) Still open from PoB 0.27.0: the tree link 58815-37084 (to Greatsword) never existed, so routes in 01-06 that use it need a fix.
> - **2026-12-20 (pivots rebased on the trunk, you asked for the nodes in every version):** pivots 03-05 now sit on 06's tree
>   (Bleeding Out, Slicing Stance, Staggering Wounds, Non Lethal, socket 24912 all in) plus **10 extra regular points** of their
>   own nodes (03: Cruel Methods, Spirit of Daresso, Readied Stance Damage, Armour Break and Physical Damage, Bleeding Damage and
>   the 5 path nodes they hang off; 04/05: Giant's Blood + its Attribute node and the same paths, **without Cruel Methods and
>   Spirit of Daresso**, which did not fit). The old 11 trunk cuts (Tempered Defences chain, Backup Plan, Fortifying Blood, Goring)
>   stay cut. The pivot gate therefore moves from Lv 72-74 to **Lv 87** (81 regular points: 06's 71 + 10). Planner files for the three
>   pivots now run 01 (Lv 52), 02 (Lv 61), 06 (Lv 77), pivot (Lv 87), so every file shows the trunk nodes from Lv 77. `[PoB]` vs the
>   old pivot loadouts: 03 25.7k combined (was 20.5k), 04/05 78.6k (was 61.6k), EHP 03 1,922 (1,962), 04 1,741 (1,802), 05 2,691 (2,805).
>   PoB build `Bloodletter Duelist 2026-12-20.xml` (6 loadouts), `pob-leveling.txt` and `game/` re-exported. **Page not republished yet**
>   (source text still says Lv 74 pivots).
> - **2026-12-20 (best-in-slot supports for Blood of the Arena and War Banner, Spirit ignored by your call; PoB code and planner files):** BotA: Cannibalism II, Vitality II, Her Declaration, Herbalism II, Physical Mastery (all loadouts). **War Banner** (30 Spirit, Glory 100 to place, 10 s, aura 25% more Attack damage / 25% attack speed / 50% accuracy `[poe2db]`): Daresso's Passion (50% less Glory needed, so about twice the uptime), Prolonged Duration II (+35% duration), Glorious Carnage (+1 Glory per kill), Refraction II (defence: 20% of Evasion as Deflection, 30% of Armour applies to elemental Hits); added to loadouts 02 and 06 (they had none) and filled on 03-05. Left out: Subjugation (elemental exposure only, our damage is physical), Uhtred's (aura numbers don't scale with level), Delayed Gratification (needs 150% more Glory). PoB models neither skill's support effects `[Est]`; Spirit in PoB now exceeds the budget on 02/06 (+4 before), ignored by choice.
> - **2026-12-19 (ranked supports written into PoB, all 6 loadouts):** every skill group now holds its ranked supports (up to 5; Parry 5, Perforate, Bloodied Blade, Eviscerate, Rending Dash, Engage, Intimidate, Herald, Mark, Combat Frenzy). Spirit checked per loadout (unreserved: 01 +14, 02/06 +4, 03-05 +54/+54/+54 `[PoB]`). **Blood of the Arena supports all raise its Spirit cost** (Precision I +10, Vitality I +20, Cannibalism I +15, Herbalism I +15, Her Declaration +30 `[PoB]`), so PoB holds none; the ranked list stays in the table for when Spirit allows. Herald list lost Vitality I (+20 Spirit); Combat Frenzy gained Warm Blooded. PoB code, planner files and page re-exported.
> - **2026-12-19 (bleed rework, APPLIED; revised the same day on your feedback):** rename around bleed (**Bloodletter
>   Duelist**), trunk to Bleeding Out, ranked supports (five per skill, Blood of the Arena included). Section
>   [Bleed rework](#bleed-rework-2026-12-19), evidence in [research/bleed-rework-2026-12-19.md](research/bleed-rework-2026-12-19.md).
>   **Your corrections:** Haemorrhage dropped (its rupture only speeds the bleed up); Coagulation is a pass-through node (no
>   Blood Ground source in the build); Apron of Emiran not worth ~10 chaos over a good chest; BotA's sockets grow with level.
>   Found: bleed doubles when the enemy moves OR is aggravated, never both (`[PoB]`), so aggravation only helps vs a standing boss.
>   **Outputs:** PoB build "Bloodletter Duelist 2026-12-19" (old "pivots" file left on disk), loadout **06 Bleed trunk Lv 77** =
>   02's tree + Bleeding Out, Slicing Stance, Staggering Wounds, Non Lethal, jewel socket 24912 (19 points, paid by cutting
>   Tempered Defences chain, Backup Plan, Fortifying Blood, Goring = 11), Perforate + Open Wound. `[PoB]` Perforate Blood Waves
>   12.9k hit + 10.3k bleed = **23.2k** (02: 17.7k), EHP 1,606 (−7.6%). `pob-leveling.txt` (6 loadouts),
>   `game/Bloodletter Duelist - Bleed trunk.build` (01 from Lv 52, 02 from Lv 61, **06 from Lv 77**), the three pivot planner files (renamed
>   "Bloodletter Duelist - ..."; the old Storm Blade files are deleted from `game/`, copies stay in your BuildPlanner folder) and the page re-exported.
>   **Pools:** the trunk path pulls 5 weapon-set nodes (Greatsword, 2× Two Handed Damage, 2× Strength) into the shared tree, so
>   06's shared tree is **71 points = Lv 77**, not 66 (Lv 72); 4 Set 1 points are spare. **Pivots stay on 02's tree**: with the trunk
>   they would need 76 / 78 / 78 shared points (Lv 82 / 84 / 84), past their Lv 72-74 gates (re-based, then reverted). `tools/pob-local/Stage.lua` gained a
>   `clone` mode and `set1/set2/set3` on `groups`.
> - **2026-12-19 (pivot loadouts built, separate PoB build; 01/02 and the page untouched):** [pob-leveling.txt](pob-leveling.txt)
>   = build "Perforate Eviscerate pivots 2026-12-19": 01 and 02 unchanged, **03** Greentusk twin (Set 2, Engage) + Ferocious
>   Roar talisman and all armour-break nodes (Set 3), War Banner for the freed Spirit, no Combat Frenzy / Rending Dash /
>   Bushwhack boots / shield Parry; **04** Giant's Blood twin 2H; **05** Giant's Blood 2H + shield. Trunk proposal applied
>   (Cruel Methods, Spirit of Daresso, Set 1 Readied Stance nodes). `[PoB]` 03 13.8k hit / 20.5k combined (02: 12.1k / 17.7k);
>   04 81k / 113k (twin Sable Edge); 05 40.4k / 61.6k, EHP 2,805. Directions, stash and test list are in the build's Notes;
>   sources in `research/set-audit-2026-12-19.md` and `research/pivot-options-2026-12-19.md`. Updated later the same day: pob-leveling.txt (now 5 loadouts, replaces the old 03 Greentusk variant) and `game/` (3 route files; Ferocious Roar is a meta gem the planner cannot hold). Page republished 2026-12-19 (site/, 5 loadouts, pivots section). Formerly not updated:
>   (done). Giant's Blood swords need not be twins (any two good 2H swords). `[Unknown]`: x1.5 vs x2.5 Giant's Blood requirements, two Greentusks, Engage charges.
> - **2026-12-18 (sets re-planned: Set 2 = Parry only, Eviscerate on Set 1, Set 3 unused):** your call: you stand on Set 1
>   nearly always and use Set 2 for about a second per Parry, so defence on Set 2 vanished when you swapped out and
>   Eviscerate on Set 3 added a swap. **(1)** Eviscerate and Rending Dash moved to **Set 1**: PoB gives Eviscerate
>   10,113 / 13,970 DPS on Set 1 vs 8,664 / 12,131 on the old Set 3 tree (01 / 02), so Set 3's tree was worth less. Set 3 is empty.
>   **(2)** Set 2's armour / evasion / Defiance / Saqawal's / Tarcus / Feel no Pain removed (~15 points that never counted
>   in the life / EHP figures); the points now buy Parried debuff nodes (Reverberating Parry, Reprisal in 02) chosen by
>   path cost: Parried magnitude +40% → +81% (01) / +117% (02), duration +65% → +65% / +93% `[Estimate]`, pending test P6.
>   **(3)** No persistent defence added (set points can't be moved to Set 1 or the trunk: separate pools). Perforate
>   unchanged (14.9k / 20.8k), life 1,433 / 1,639 (PoB reads one level higher). PoB code, both planner files and the
>   public page updated (page republish: see below).
> - **2026-12-18, outputs (the route is now Perforate + Eviscerate):** your call: the PoB code, planner files and
>   public page hold **only** the new loadouts. `pob-leveling.txt` = one build, 3 loadouts built from Koalkado:
>   **01 Acts 4-5 Lv 60**, **02 Act 6 to early maps Lv 72**, **03 Greentusk variant Lv 72**; the old 11 loadouts
>   (Charged Slash route, bleed pivot) and both old planner files are gone (git history keeps them). New planner files:
>   `game/Storm Blade Duelist - Perforate Eviscerate.build` (01 from Lv 52, 02 from Lv 61) and `game/Storm Blade
>   Duelist - Greentusk variant.build`. Trees fit both pools (54 / 66 regular, 26 / 30 per set + the free mastery);
>   Set 2's dead nodes removed; Sets 1-3 filled by a per-set greedy search `[PoB]`. 02 takes **Vaal Artefacts**
>   (aggravated bleed: Perforate +35% while up; Karui +14% life instead). Numbers on your Act 4 gear, Rage 30:
>   Perforate 14.9k / 20.8k, Eviscerate 8.7k / 12.1k DPS, life 1,421 / 1,626 `[PoB]`. Found: the Dex gems want 92 / 116
>   Dex, you have 82. Section below renamed and given the loadout table; "Current plan (2026-12-14)" is now history.
> - **2026-12-18, second pass (what PoB can't compute):** audit of every "±0" result: gem stats against PoB's stat maps
>   and calc code, all allocated tree lines against `ModCache.lua`, item lines via `build_issues`; table in
>   [research §1b](research/eviscerate-interim-2026-12-18.md#1b-does-nothing-vs-pob-doesnt-compute-it-audit-second-pass).
>   Found a bug in `tools/pob-local/apply_local.py` (its regex skipped every other skill): Eviscerate, Haemorrhage, the
>   gem Rending Dash, Gladiator's Prowess and the 1H sword attacks still had empty `baseFlags`; fixed and re-applied.
>   With flags, Heavy Swing (+17%) and Concentrated Area (+31%) **do** work on Eviscerate → its supports are now
>   **Brutality II + Concentrated Area + Heavy Swing** (3,559 per Strike at full Rage, Rage-independent; Rageforged
>   3,637 but only at full Rage and it spends 10). Burst ≈ 11k / 24k / 38k for 1/2/3 charges. Your tree vs loadout 06
>   corrected to Eviscerate **+30%** per Strike (was +76%, flagless). Measured stand-ins `[PoB-sim]`: Open Wound
>   **+14.2% to everything** on a bleeding boss; Herald of Blood's unapplied bleed bonus +3.1%; aggravated bleed
>   (Compound Fracture) +30.7% while it's up. Genuinely 0 for this build: Practiced Combo, Tear, Excision. Really
>   worse: Deep Cuts (−9% Perforate, −26% Eviscerate).
> - **2026-12-18 (your character, Perforate + Eviscerate interim):** from about Act 3 end you play a Lowepe-style
>   Perforate build (Bushwhack Pin + Combat Frenzy for Frenzy Charges, Bloodied Blade → Perforate). Character Koalkado
>   (Lv 51, mid Act 4) imported and reviewed in PoB 0.26.0 (local patch re-applied; Eviscerate's empty `baseFlags`
>   added to it). New section [Current route](#current-route-2026-12-18-perforate--eviscerate-act-4--early-maps), evidence
>   in [research/eviscerate-interim-2026-12-18.md](research/eviscerate-interim-2026-12-18.md). Findings: Perforate
>   supports Brutality II + Concentrated Area + Close Combat I **+58%** over Brutality II / Deep Cuts / Open Wound
>   (Deep Cuts −9%; Open Wound unmodelled, moved to Bloodied Blade); Eviscerate fits as the **boss burst**, fed by
>   **Parry → Engage** (2 charges at gem 8-15) instead of Greentusk; on one target a charge is worth ~3× more in
>   Eviscerate than in Bloodied Blade, in packs the reverse. **Your tree beats this guide's loadout 06 for this plan**
>   (same gear: Perforate +6%, Eviscerate per Strike +76% [corrected to +30% in the second pass], EHP −12%). Set 2 has ~5 points that do nothing (Bravado,
>   Empowered Attack Damage, cooldown nodes); Set 3 has 14 unspent. Safety: resistances read fire 5 / cold −20 /
>   lightning 1 at the Act 4 penalty. Loadouts, planner files and the public page **not changed** (the guide's route
>   below stays documented until you decide).
> - **2026-12-15 (offence-first trees, 03-11):** your call at Lv 37: loadouts 04-05 spent ~22 points on defence
>   (Battle-hardened, Strong Chin, Insulated Treads, Tolerant Equipment, Careful Consideration, three res notables) and
>   0 of 50 Lv 45 ladder Charged Slash Master at Arms take any of them
>   ([research/tree-priorities-2026-12-15.md](research/tree-priorities-2026-12-15.md): ladder and three creator trees
>   put Remorseless, Ricochet, Overwhelm, Colossal Weapon, Ripping Blade, Spirit of Daresso, Heavy Blade first; the first
>   real defence comes in the Act 3-6 tree or later). **Every loadout 03-11 re-planned**: the notables that enable the
>   build come first, defence arrives as a few milestones, resistances come from gear. New order `[PoB-dev tree]`:
>   03 Prolonged Assault (Careful Consideration gone) · 04 **Crushing Judgement** (Brinerot Ferocity, Mutewind Agility
>   gone) · 05 **Colossal Weapon** (Set 1, moves to Set 3 at 06), **Ripping Blade, Spirit of Daresso** (no Redblade
>   Discipline, Path of the Renegade, Tolerant Equipment, Insulated Treads, Strong Chin, Battle-hardened; Prolonged
>   Assault stays) · 06 **Feel no Pain, Heavy Blade**, Non Lethal / Perfectly Placed Knife / Staggering Wounds / Slicing
>   Stance (Set 1), Reverberating Parry (Set 2), no Backup Plan · 07 **Singular Purpose**, Strong Chin, Tolerant
>   Equipment · 08 the defence returns: Afterimage, Defiance, Backup Plan, Careful Consideration, Insulated Treads,
>   Traditions of Combat · 09 Knight of Izaro and Tarcus, Redblade Discipline, Defensive Styles · 11 Untouchable (PoB: Battle-hardened)
>   (dropped: Knight of Chitus, General's Bindings, Leather Bound Gauntlets, Impenetrable Shell, Swift Blocking,
>   Mutewind Agility, Brinerot Ferocity, Path of the Renegade). Loadout 07 now has 15 set-only nodes per set (was 14).
>   **08 → 10 and 09 → 11 still refund no regular node** (Set 3 is dropped; Singular
>   Purpose is now one of the Set 3 / Ruin nodes that leave). PoB code and both planner files re-exported.
>   **Not re-measured:** the DPS / EHP / resistance figures below are from the 2026-12-14 trees. No PoB window was
>   opened for this update, so treat them as `[Estimate]` for the new trees (damage should be at or above them, EHP
>   and resistances at or below until the gear catches up) and re-run before anything is decided on them.
>   Also: your test answered **Q19**: a stance entered in one weapon set **survives into the next skill even if that skill
>   is on another set**, so Bloodied Blade → Charged Slash across sets works. The dual-Greentusk trigger set
>   ([research/set3-and-gladiators-prowess.md](research/set3-and-gladiators-prowess.md) §3) is a candidate only, pending
>   in-game tests; Cyclone stays rejected for now.
> - **2026-12-14 (Set 2 = Parry, not defence):** your call: Set 2 is only up for the Parry and the warcry, so its
>   spare points go to Parry nodes. **Full Counter** (+30% Parried duration, +20% Parry area) moves from 06 to **03**
>   (Strength shared with Set 1 → Parry Debuff Duration → Full Counter, replacing 3 armour/evasion fills); 04-05 keep
>   it by skipping Careful Consideration in Set 2. Other Set 2 options listed (Exposed Wounds 2 points from 06 if a
>   Parry doesn't Fully Break a boss: test first; Cruel Methods, Reverberating Parry, Consistent Intake, Crushing
>   Fear). No DPS/EHP number changes; PoB shows 03-05 one level high (it can't put one node in two sets).
> - **2026-12-14 (weapon set points, two pools):** you found it in game at Lv 28: the counters read 6 (12) per set,
>   so 6 set points per set were unused. The old rule ("shared + the largest set", PoB's level estimate) gets the total
>   right but ignores that the game keeps **two pools**: regular points (level − 1 + 1 ascendancy point − 6 converted by
>   Manifold Master) pay for the shared tree, and each set separately has its own quest + Manifold Master set points.
>   Every loadout from 01 put more nodes in the shared tree than regular points allow (4 to 18 too many). Re-planned
>   in PoB: the trunk nodes past the regular budget are now **taken in every set** (1 set point per set each), path
>   nodes only one set needs moved into that set, and the freed set points were spent (Set 3 **Flash Storm + Elemental
>   Attack Damage from 03**, Set 1 Melee Damage / Physical Damage, Set 2 armour and evasion). New table:
>   [Weapon set points per loadout](#weapon-set-points-per-loadout-two-pools). Same levels, no notable lost. Numbers:
>   03 Charged Slash 789 → 890, Perforate 1,887 → 1,950; 04/05 Charged Slash +13%; 07 Perforate 13,789 → 14,620;
>   08-11 unchanged.
> - **2026-12-14 (validation fixes):** independent check in
>   [research/validation-2026-12-14.md](research/validation-2026-12-14.md); every number reproduced, fixes applied:
>   **Concentrated Area** replaces Rapid Attacks II on Perforate (Close Combat II at 07; +10.5% at 07, +17.7% at 09);
>   **+10 Int** on a ring in 03-08 (+15 at 10) so the Int supports work; **Spirit** per loadout via PoB's quest
>   checkboxes (30 / 60 / 100; War Banner off in 03); gem levels at 04-06 lowered to 9 / 10 / 12 to match the areas;
>   loadout 11 now holds **Pit Fighter + Abundance**; gate step 1 kept as an item set on 07 (−41% Perforate, +93% EHP);
>   Phase 2 is 56% of Phase 1's boss damage at the Lv 75 pivot, 91% at Lv 85; orb plan says which Lessers are
>   guaranteed. Not issues: skill tier 5 = any uncut level 5+ (Perforate at Act 2 is fine); PoB's level estimate
>   already uses "shared + largest set"; Machete Dex covered by Manifold Master's 20% (PoB doesn't parse it).
> - **2026-12-14 (two gear levels):** rule clarified by you: target gear in the build file is fine (it shows what to
>   hunt and the ceiling), but gates and skill timing must use realistic gear. The PoB loadouts are back on the
>   **target gear** (+melee levels, flat lightning); the stripped **baseline gear** stays in PoB as item sets
>   `<loadout> (baseline gear)`. Every decision below is still measured on baseline, and none of them flips on target
>   gear (Perforate still beats a Charged Slash tap at every stage). Route table shows both. PoB code and both
>   planner files re-exported (the planner's gear hints are now the target stats).
> - **2026-12-14 (late night, full review of 03-11):** see [Current plan](#current-plan-full-review-2026-12-14) and
>   [research/review-2026-12-14.md](research/review-2026-12-14.md). (1) **Gear made permissive**: the example rares lost
>   +melee levels and flat lightning (Charged Slash −29 to −46%, Phase 2 Perforate −12 to −26%); those lines are now
>   upgrades. (2) **Perforate supports replaced**: Open Wound and Deep Cuts scored below no support in PoB; new sets
>   (Fire Attunement filler → Heavy Swing, Close Combat, Rapid Attacks, Pure Brutality, Heft) give +16 to +80%.
>   (3) **Weapon sets, same 2H in two sets with different trees**: from 06 Set 3 holds the 2H chain + elemental branch for
>   Charged Slash and Set 1 holds the bleed nodes for Perforate (+3 to +26%, 0 points). (4) **Phase 2 aligned**: Set 1
>   keeps the Phase 1 bleed nodes, Set 2 is unchanged, Set 3 is dropped; 08 → 10 refunds no regular node.
>   (5) **Gem levels and support tiers follow uncut-gem drop levels**, with fillers and a Jeweller's Orb plan.
>   (6) **Two-step gate**: 1H + Targe on Set 1 whenever one drops (−28% Perforate, +87% EHP at Lv 65), then the pivot.
>   PoB code and both planner files re-exported.
> - **2026-12-14 (night):** phases and sets re-planned and applied. Loadouts 03-05: Set 3 = same 2H sword + 6-node
>   elemental branch, Charged Slash pinned to it (+12% / +12% / +11%, 0 points). Loadouts 10-11: three-set Phase 2 (Set 1
>   damage with Perforate's own nodes, Set 2 = Phase 1's support set unchanged with Grandstanding, Full Counter, then
>   Reverberating Parry, Set 3 optional); Intimidate added back; Perforate 10.1k / 20.3k and EHP 46.0k / 60.3k unchanged.
>   The pivot refunds no regular node. New section [The gate and the two phases](#the-gate-and-the-two-phases-2026-12-14).
>   PoB code and both planner files re-exported (the planner carries Set 3 nodes).
> - **2026-12-14 (evening):** rule clarified by you: the **pivot is not a weapon set**. Phase 1 (lightning Charged
>   Slash) runs to a gate; Phase 2 (phys/bleed) shares ~70-80% of the tree. Weapon sets are planned per phase, so a
>   Set 3 Charged Slash clear set is **Phase 1 only** and all three sets get re-planned for Phase 2 (clear / support /
>   single target). Findings, not yet applied: [research/set3-and-gladiators-prowess.md](research/set3-and-gladiators-prowess.md)
>   (Set 3 clear set +21-22% in 03-05 for 1 point; Gladiator's Prowess isn't the boss damage skill but stays open as
>   the Phase 2 support-set opener).
> - **2026-12-14 (cleanup):** public page rewritten as a one-pager (skill bar, combos, scaling, gems by stage, route,
>   gear, ascendancy, pivot, code, tests); launch-day board, update log and dropped-skill content removed from it.
> - **2026-12-14 (later):** per-set Weapon Masteries decided by inference (PoB models none of their lines): Set 1
>   Conviction, Set 2 Determination, Set 3 Ruin, Pinpoint spare. PoB still holds only the one Ruin node it can allocate.
> - **2026-12-14:** second weapon set modelled (1H sword + Buckler, Parry and Intimidate on Set 2); weapon set points
>   split between Set 1 (2H nodes) and Set 2 (Parry/warcry nodes) in loadouts 03-09; Overwhelm first, elemental branch
>   at loadout 06; lightning-res filler node removed; Perforate per-loadout table re-measured. Next investigation (third
>   set as a lightning clear set, Gladiator's Prowess): [research/next-investigation-brief.md](research/next-investigation-brief.md).
> - **2026-12-13:** Perforate as the boss payoff on the 2H set; Cyclone rejected; Rapid Attacks on Bloodied Blade.
> - **2026-12-12:** Parry swap plan, filler supports, launch review, third weapon set confirmed.
> - **2026-12-11:** launch-day PoB pass, 11 loadouts, in-game planner files.

> **Ascendancy: Master at Arms (D1, updated 2026-12-10).** GGG published its full tree on 2026-12-10
> ([transcription](../../../../patch-notes/1.0.0/new-ascendancies.md#duelist--master-at-arms)). It fits the bleed endgame
> (Blood of the Arena, Vaal Artefacts, Lucky phys, Parry masteries) and gives the campaign Manifold Master from trial 1.
> **Knight** stays the documented fallback (see [Knight fallback](#knight-fallback)).

> **Game version:** 1.0.0 "Conquerors of Wraeclast" (launch 2026-12-11) · **Written:** 2026-12-08, **updated
> 2026-12-11** (PoB pass: real numbers for both phases, one loadout per milestone) ·
> **Calc engine:** PoB-PoE2 **dev branch** (commit 77f9432, 1.0 tree + 1.0 sword gems) via the PoB MCP bridge, plus
> Patch-math / poe2db where PoB has no model. Numbers from it are labelled `[PoB-dev]`. **Caveat:** the dev data ships
> ~200 skills (all sword skills included) with empty `baseFlags`, so they ignore the weapon. The numbers here use a local
> fix that marks them as melee attacks (projectile/area where the skill says so). Re-check every `[PoB-dev]` number
> once upstream fixes this or PoB-PoE2 makes a 1.0 release.
> **PoB code:** [pob-leveling.txt](pob-leveling.txt): one build, **8 loadouts** from Lv 52 (see [Final build](#final-build-2026-12-22)). Paste into
> PoB-PoE2 (Import/Export → Import from code) or Solved Exile (app.solvedexile.com/poe2).
> **In-game planner:** [game/](game/) has four Build Planner files: the main route and one per pivot. They mark the Defensive Styles
> node but not the option inside it: pick **Abundance** yourself.
> **Patch theorycraft:** [theorycraft.md](theorycraft.md) (shortlist, verdicts, calculator output).
> **Community research (2026-12-08/10):** [research/](research/): [knight](research/knight.md),
> [master-at-arms](research/master-at-arms.md) (superseded by the official tree), [sword-gems](research/sword-gems.md),
> [weapon-combos](research/weapon-combos.md) (sword/spear/mace and weapon sets, 2026-12-10),
> [creator-previews](research/creator-previews.md). Every fact there carries a source and a trust tag. No named creator
> (Zizaran, Carn, fubgun…) had indexed preview content; most opinions come from guide sites.
> **Launch-day pass:** see [Launch-day decision board](#launch-day-decision-board) before playing.
> **Update 2026-12-13 (night):** Charged Slash stays for trash, Cyclone rejected (the tree changed again on 2026-12-14, see the log above), and **Perforate is added
> to the boss kit on the 2H set from Lv 17**. See
> [Perforate as the boss payoff](#perforate-as-the-boss-payoff-on-the-2h-set-and-what-we-checked-about-cyclone-2026-12-13-late).
> **Launch review 2026-12-12 (player feedback at Lv 12):** see [What changed on 2026-12-12](#what-changed-on-2026-12-12)
> and [research/community-1.0-launch.md](research/community-1.0-launch.md) (poe.ninja + creator guides, with trust tags).

## Final build (2026-12-22)

This is the plan. Everything below this section is history or evidence. Numbers are `[PoB]` 0.27.0 unless labelled: standard
boss, full Rage (30, or 44 with Battle Trance), leeching, enemy bleeding, Readied, hit recently, **banner not planted**. EHP includes about 11% from the buckler's
Enfeeble (4,604 → 4,129 without it at Lv 66). Evidence for the defence part:
[hybrid vs armour study](research/hybrid-vs-armour-study-2026-12-22.md).

### Weapon sets
| Set | Weapon | Pinned skills | Nodes | Mastery |
|---|---|---|---|---|
| 1: damage | 2H sword | Perforate, Bloodied Blade, Eviscerate, Rending Dash | 30: Overwhelm, Colossal Weapon, Singular Purpose, Bleeding Out, Slicing Stance, Bloodletting, Heavy Blade, Ripping Blade, Spirit of Daresso | Conviction |
| 2: Parry debuff | 1H sword + buckler | Parry (pivots: Engage) | 29: Full Counter, Combatant, Reverberating Parry, Reprisal, Exposed Wounds. Parried magnitude +117%, duration +73% | Determination |
| 3: Mark and Banner | the same 2H sword | Bloodhound's Mark | 30: Inspiring Leader, Reinforced Rallying, Symbol of Defiance, Bannerman, Everlasting Glory, Marked for Sickness, Marked for Death | Ruin |

- **Set 2** is worth about +28% damage against a Parried enemy over the live Set 2 (magnitude 25% → 117% on a base of 50% more
  damage taken) `[Estimate]`, if the debuff keeps its magnitude after the swap `[Unknown]`.
- **Set 3, how it works:** cast the Mark (pinned, so it swaps you to Set 3), then place War Banner while you are still there, then attack
  (swaps back to Set 1). War Banner stays on **all sets**: bound to Set 3 only, its reservation and Glory gain would stop whenever you
  leave the set `[mechanics.md §3]`.
- **What Set 3 gives:** the banner itself is +44% DPS while planted (19.7k → 28.3k). Reinforced Rallying adds +3.4% on top. Not in PoB:
  Marked for Sickness (10% more damage taken, 10% less accuracy), Inspiring Leader (+25% to all elemental resistances), 8% life on placing.
  Whether these survive the swap back is `[Unknown]`. It costs no shared points, so nothing is lost if the answer is no.
- Eviscerate stays in Set 1: moved to Set 3 it would need that set's points for damage.

### Point budget
Shared points = level − 6; each set can hold 30 more (24 quest + 6 Manifold Master). From Lv 66 all sets are full, so each level is
one shared point. PoB shows "1 too many" on a full set because it counts the free mastery.

### Loadouts (`pob-leveling.txt`, planner files in `game/`)
| Loadout | Shared | Adds | Perforate / Eviscerate | Life / EHP |
|---|---|---|---|---|
| **01 Acts 4-6 Lv 60** (from 52) | 54 | Armed to the Teeth, Guts and Glory, Voracious, Readied Recovery, Fortifying Blood, Goring, two jewel sockets | 24.4k / 8.1k | 1,466 / 4,132 |
| **02 Early maps Lv 66** (from 61) | 60 | Backup Plan, Saqawal's Talon, Saqawal's Hide | 28.2k / 8.4k | 1,518 / 4,604 |
| **03 Maps Lv 79** (from 67) | 73 | **Battle Trance** (Lv 70), Heavy Weaponry (73), Greatsword (79) | target 45.7k / 19.5k; live gear 47.0k / 20.1k | 2,046 / 8,549; 1,708 / 4,587 |
| **04 Maps Lv 89** (from 80) | 83 | Socket 24912 (80), Tempered Defences (86), General's Bindings (89) | 51.9k / 24.8k; 52.9k / 25.4k | 2,199 / 10,145; 1,861 / 5,346 |
| **05 Long-term Lv 98** (from 90) | 92 | Cruel Methods (92), Knight of Tarcus (98); Knight of Izaro at Lv 100 | 58.0k / 28.6k; 59.1k / 29.2k | 2,327 / 11,526; 1,989 / 6,087 |
| **06 Pivot Greentusk twin Lv 89** | 83 | 2× Greentusk, talisman in Set 3 | 51.9k / 24.8k | 2,199 / 8,855 |
| **07 Pivot Giant's Blood twin 2H Lv 91** | 85 | + Giant's Blood, two Sable Edge | 125k / 57.8k | 2,051 / 8,259 |
| **08 Pivot Giant's Blood sword and board Lv 91** | 85 | + Sable Edge, Feathered Fortress | 125k / 57.8k | 2,079 / 11,529 |

- 01-02 wear the live gear. 03-05 wear target gear and have a second item set "(live gear)" for the honest number. 06-08 have target gear only.
- Eviscerate is one Strike's DPS; its Strikes per charge are not in PoB.
- 07 and 08: if PoB empties the off-hand slot, load the other Giant's Blood loadout once and set the slot again.

**Respec from the live Lv 66 tree (net 0 points):** refund Tempered Defences (6), take Backup Plan, Saqawal's Talon and Saqawal's Hide
(6), and re-buy 16 damage-only shared nodes (Bleeding Out, Slicing Stance, Bloodletting, sword cluster and their paths) with Set 1
points. Same DPS, EHP 3,655 → 4,487 (4,604 with the lightning resistance quest reward).

**Value per step** (live gear / target gear): Heavy Weaponry +2.9% DPS and +2.1% EHP for 1 point; General's Bindings +4.7% / +4.1% EHP for 3;
Greatsword +15.9% DPS for 6; Cruel Methods +6.4% DPS for 3; Tempered Defences +7.1% / +15.6% EHP for 6; three Knights +20.5% / +27.2% EHP
for 10. Tested and not taken: Afterimage, Escape Strategy, Smash, Champion of Theopolis, Unyielding, Giantslayer (6 points for +14.8%, rares and uniques only).

### Skills and supports
Nine skill gems (the cap): Perforate, Bloodied Blade, Eviscerate, Rending Dash, Blood Rage, Bloodhound's Mark, War Banner, Herald of Blood,
Combat Frenzy. Parry comes from the buckler, Blood of the Arena from the ascendancy. Fill supports from the left.

| Skill | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Perforate | Brutality II | Heavy Swing | Heft (Close Combat I until owned) | Concentrated Area | Ancestral Crescendo |
| Bloodied Blade | Open Wound | Rapid Attacks I | Close Combat I (Rage II in 01-02) | Rage III | Defensive Stance |
| Eviscerate | Brutality II | Concentrated Area | Heavy Swing | Heft | Close Combat I |
| Rending Dash | Second Wind I | Cooldown Recovery I | Dismember I | Magnified Area I | Close Combat I |
| Parry | Shattering Parry | Prolonged Duration I | Armour Demolisher I | Vanguard I | Steadfast I |
| Blood Rage | Charge Profusion I | Second Wind I | Cooldown Recovery I | | |
| Engage (pivots only) | Charge Profusion I | Rapid Attacks I | Impaling Blade I | Stun I | Maim |
| Bloodhound's Mark | Eternal Mark | Compound Fracture | Mark of Siphoning II | Brutality I | |
| War Banner | Prolonged Duration II | Glorious Carnage | Refraction II | Daresso's Passion (from 04) | |
| Herald of Blood | Pin | Brutality II | Magnified Area I | Stun I | Maim |
| Combat Frenzy | Charge Profusion I | | | | |
| Blood of the Arena | Physical Mastery | Cannibalism II (30 Spirit) | Vitality I (20 Spirit) | | |

- **Blood Rage:** spends all Rage, 5% chance of a Frenzy Charge per Rage `[poe2db]`. At 30 Rage: 1.5, plus 0.3 from Charge Profusion I = about 1.8
  `[Estimate]`; at 20 Rage about 1.3. Second Wind I stores two uses but halves recovery: 8.6 s / (1.3 × 0.5) = about 13 s per use at gem 14 `[Patch-math]`. Life cost
  20 × 1.5 × 1.3 × 1.2 = about 47 `[Patch-math]`. It is not pinned to a set, so it does not swap weapons. Same attributes as Engage.
- **Rage cost:** 30 → 0 Rage is −23.5% DPS `[PoB]`, 44 → 0 about −31%. Refill: three "+1 Rage on Melee Hit" nodes, plus 5 from Rage II/III on Bloodied Blade; only one hit per 0.5 s
  counts `[poe2db]`. So use it right after a big hit or when a pack dies.
- **Combat Frenzy:** Herald of Blood only hits on kills, so with Bushwhack gone a boss without adds gives no Pins. There Blood Rage carries the charges alone.
- **Battle Trance** (52556, 16347, 52373, 37276; 4 points): maximum Rage 30 → 44, +11.0% DPS at full Rage `[PoB]`, and Blood Rage
  gives about 2.5 charges `[Estimate]`. Per point about the same as Greatsword.
- **Perforate supports, measured at Lv 66** (Blood Waves, hit + bleed) `[PoB]`, each added to Brutality II + Heavy Swing (17.2k): Concentrated Area +31%, Heft +25%,
  Close Combat II +18%, Close Combat I +12%, Rapid Attacks II +11%, Swift Affliction I +9%, Deep Cuts I −3%. Not modelled by PoB: Open Wound, Ancestral Crescendo, Execute I, Rage III.
  - **Open Wound** stays on Bloodied Blade only: its explosion bleeds whenever it enters Blood Stance `[poe2db]`, so the 15% is already on the target.
  - **Concentrated Area** shrinks each Blood Wave from 1.1 m to 0.7 m and the drill's reach from 5 to 3.5 `[PoB]`. It is the slot to swap when clear matters more.
  - **Ancestral Crescendo** boosts the Final Strike: two spirits echo it, each at 50% less damage `[poe2db]`. The Blood Nova comes from the drill's *first hit on each enemy*, and an echo
    is part of the same skill use `[poe2db]`, so on one target the spirits probably add the drill only, and new Blood Waves only on enemies you did not hit yourself `[Estimate]`.
    One use deals about as much hit damage with the drill (5.9k) as with the waves (6.0k) `[Patch-math]`. 63% of Lv 65+ Perforate Masters at Arms used it at launch
    ([community-1.0-launch.md](research/community-1.0-launch.md)).
- **Dexterity:** only the Mark and Combat Frenzy are pure Dexterity gems; both stay at level 12 (82 Dex).
- **Spirit:** live gear leaves 53 free, used by Cannibalism II and Vitality I. The target body has no Spirit, so both go in 03. When
  Spirit allows, add in this order: Cannibalism II, Vitality II, Her Declaration, Herbalism II.
- Pivots drop Combat Frenzy, Blood Rage and Rending Dash for Engage, Intimidate and Ferocious Roar (level 10: 43 Int). That is nine gems again.

### Combos
- **Packs:** Bloodied Blade → Perforate → Rending Dash the survivors. Blood Rage when the pack dies. With 3 charges, Eviscerate.
- **Boss, once:** Bloodhound's Mark → War Banner (still in Set 3).
- **Boss, loop:** Parry → Bloodied Blade → Perforate → Rending Dash, then Blood Rage → Perforate until Rage is back → Parry → Eviscerate (charges last 15 s).
  While you hold charges, Eviscerate before Bloodied Blade.

### Ascendancy
Manifold Master → Pit Fighter → **Abundance** (03) → **Vaal Artefacts** (04, last trial).

- **Abundance:** "Life Leech can Overflow maximum Life; 80% less amount of Life Leeched while on Full Life" `[poe2db]`. Overflow is capped at 1.5×
  maximum life `[poe2db]`: 1,518 → about 2,280. Leech is normally removed at full life `[poe2db]`, which switches off Voracious, Readied Recovery and
  Fortifying Blood; with overflow it should keep running `[Estimate]`. All DPS numbers here already assume leeching. PoB does not model overflow.
  Perforate leeches roughly 200 life per hit `[PoB]`, about 40 at full life, so filling the buffer on one boss takes around 20 s `[Estimate]`.
- **Blood of the Arena feeds it:** 20% of physical hit damage becomes Blood Loss, and part of that is leeched on kills and when Rending Dash consumes it
  `[poe2db]`. Blood Loss is not Bleeding: the bleed comes from Perforate and Open Wound.
- **Vaal Artefacts:** its fire-damage leech line does nothing here (no fire damage). It is for the requirements and the 10% aggravate.
- **Bait and Switch** (rejected): stronger only against a single big first hit (+55% vs up to +50%) `[Estimate]`; five medium hits +9% vs up to +50%.

**Giant's Blood gate:** last trial done, two-handed sword(s) level 65+, and the attributes. Sable Edge (84 Str / 59 Dex) × 3, minus 20% (Manifold
Master) and 30% (Vaal) = **126 / 88** `[PoB]`, against 201 / 141 without Vaal. Loadouts 07 and 08 have 90 Dex before the swords' own bonus. If the swords and the
trial come early, take it from loadout 03: 4 points (51561, 62498, 3446, 32349), Lv 83, with Cruel Methods later.

### Gear
1. Boots (Bold Sabatons: 30% movement speed, 70 life, cold and lightning resistance, Dexterity), 2. belt (90 life, fire and lightning), 3. second
ring (60 life, cold and lightning), 4. body (Golden Mail, 90 life, three resistances). Live resistances in maps: fire 65, cold 47, lightning 19.
- Charms: Stone and Thawing; Valako's Roar with a third slot. Deflection suffixes only once resistances are capped.
- No quality, sockets, anoint or exalts until a piece is long-term.
- Loot filter: `builds/poe2/bleed_master_at_arms_1_0.yaml` (swords, armour + evasion gear, jewellery, the two charms, pivot unique bases).

### Test in game
1. Does the banner keep Set 3's aura and resistance bonuses after the swap to Set 1? 2. Does the Mark keep Marked for Sickness?
3. Does Parried keep Set 2's magnitude? 4. Is Blood Rage enough on a boss alone? If not, Engage back in place of Combat Frenzy. 5. Perforate: Ancestral Crescendo against Concentrated Area in the fourth slot. Pin on Herald of Blood feeding Combat Frenzy without Bushwhack.
6. If stuns still kill with the Stone Charm: Unwavering Stance (4 points: 27439, 22975, 16845, 14540). 7. Does Second Wind store two
Blood Rage uses? 8. Pivots: two Greentusks at once; Sable Edge tooltip shows 126 / 88 with Vaal. 9. Abundance: life above maximum, and leech
buffs still on at full life.

## Bleed rework (2026-12-19)

**History since 2026-12-22:** evidence only. Loadouts, support order and point routes are in [Final build](#final-build-2026-12-22).

Applied as loadout **06 Bleed trunk Lv 77** (PoB build "Bloodletter Duelist 2026-12-19"). Evidence and sources:
[research/bleed-rework-2026-12-19.md](research/bleed-rework-2026-12-19.md). PoB is used for same-build comparisons only
(it skips parts of the new nodes and the ascendancy); absolute DPS is not a claim.

**What is a bleed skill.** Perforate is (Drill: 400% more bleed magnitude). **Eviscerate is not**: no Bleeding line, it
is the hit burst (3 Strikes per Frenzy Charge). Rending Dash is the Blood Loss cash-in (35-50% of consumed Blood Loss as
life loss). Rejected: **Haemorrhage** (your call: its rupture only deals the bleed faster, and the bleed is not large
enough for that to matter), Worldcutter (no bleed; ~19k per 3-stage cast `[Estimate]`, below Eviscerate's 23-78k burst),
Blood Hunt (spear, 25% of Blood Loss), Gladiator's Prowess (~60% of Perforate), Guillotine (granted at level 1 by the
Apron), Rake / Rapid Assault (spears).
Boss sequence: Parry → Engage → Eviscerate (burst), then Parry → Bloodied Blade → Perforate (bleed), Rending Dash to cash in.

**Trunk to Bleeding Out `[PoB]` (Perforate Blood Waves, Readied conditions on, previews):**
| Package | Points | Combined | vs now |
|---|---|---|---|
| Bleeding Out + Coagulation | 9 | 19.6k | +10.7% |
| Slicing Stance + Staggering Wounds + Non Lethal, no trunk | 13 | 21.4k | +20.9% |
| **All through the trunk** (+ jewel socket 24912: 19) | 18 | 23.2k | **+31.3%** |
**Coagulation is a dud** (your call, confirmed): it makes bleed magnitude apply to Blood Ground, and on poe2db only
Worldcutter, Blood Nova (life-flask trigger or the Sevira's Devotion support, not Perforate), Blade Plunge / Cyclone
interactions create it. It stays only because it is a path node: deallocating it removes the 5 nodes behind it (Slicing
Stance, Staggering Wounds, Non Lethal, socket). The trunk is paid from **regular** points: 06 cuts 11 shared points
(Tempered Defences chain 4, Backup Plan 2, Fortifying Blood 3, Goring 2) and adds 24 (19 new + 5 set nodes the path pulls into
the shared tree), so its shared tree is 71 points = **Lv 77** (02: 58, 8 spare at Lv 72). PoB Perforate 23.2k combined
(02: 17.7k), EHP 1,606 (02: 1,737, −7.6%). The path also brings 2 Bleeding Damage, 2 Bleeding Duration, 2 Bleeding Speed, 2 Attack
Damage against Bleeding Enemies, 4 Strength and a second jewel socket; the 4 spare Set 1 points can take Set 1 nodes.

**Aggravated bleed `[poe2db]`:** an aggravated bleed is treated as always moving, "100% extra damage". `[PoB]` the same
+99% bleed appears when the enemy is **moving** (`conditionEnemyMoving`) or the bleed is aggravated, and they do not stack
(bleed 5.6k → 11.2k alone; with the five nodes 10.3k → 20.6k, combined 23.2k → 33.5k either way). So aggravation only
adds anything against a boss that stands still. **Apron of Emiran** (permanent aggravate, ~10 chaos, Level 1 so low
attributes) is not worth chasing over a good rare chest or a high-level unique (your call). Other sources: Compound Fracture
(Heavily Stunned), Rusted Spikes (Pinned; Bushwhack already Pins), Vaal Artefacts (10% chance per Hit, already taken), the
**Aggravation** Liquid Emotion jewel (Hits aggravate bleed older than 4 s), The Smiling Knight helmet (Lv 26, on a crit),
Beetlebite boots (Lv 16, enemies entering your Presence), Crimson Assault keystone (always aggravated, but base bleed
duration 1 s, 50% more magnitude: not planned).

**Blood of the Arena sockets.** 3 sockets now, more as you level (your read, like common attacks). None of its supports adds
bleed damage; see the list.

### Supports in order of precedence (five per skill; fill from the top as sockets unlock)
`[PoB]` = measured in this repo, `[poe2db]` = the gem page's tier list, `[Est]` = reasoned from the skill text.
| Skill | 1 | 2 | 3 | 4 | 5 | Next |
|---|---|---|---|---|---|---|
| **Perforate** | Brutality II `[PoB]` | Concentrated Area `[PoB]` | Close Combat I `[PoB]` (→ Heavy Swing when owned) | Open Wound (→ II at T5): it is the bleeding source `[Est]` | Compound Fracture (aggravate on Heavy Stun; only pays vs a standing boss) | Pure Brutality · Gouge · Rapid Attacks II. Not Deep Cuts (−9% `[PoB]`) |
| **Eviscerate** | Brutality II `[PoB]` | Concentrated Area `[PoB]` | Heavy Swing `[PoB]` | Close Combat I or Culling Strike I | Pure Brutality (T5) | Rageforged (only at full Rage) |
| **Rending Dash** | Second Wind I | Cooldown Recovery I | Dismember I `[poe2db]` | Magnified Area I `[poe2db]` | Close Combat I | Opening Move · Second Wind II |
| **Bloodied Blade** | Open Wound `[PoB-sim]` (move to Perforate if BB doesn't count as the bleed source) | Rapid Attacks I → II | Close Combat I `[Est]` | Rage III | Defensive Stance | – |
| **Parry** | Shattering Parry | Prolonged Duration I | Armour Demolisher I | Vanguard I `[poe2db]` | Steadfast I `[poe2db]` | Stun I · Retaliate II |
| **Engage** | Charge Profusion I | Rapid Attacks I `[poe2db]` | Impaling Blade I `[poe2db]` | Stun I | Maim | Close Combat I |
| **Intimidate** | Tireless | Magnified Area I | Cooldown Recovery I `[poe2db]` | Brutality II `[poe2db]` | Infernal Empowerment | Raging Cry |
| **Herald of Blood** (bleed +10-26%) | Magnified Area I | Pin | Maim | Bounty | Stun I | Magnified Area II · Life Leech II. These cost 0 Spirit `[PoB]`; Vitality I would add +20 Spirit `[PoB]` |
| **Bloodhound's Mark** | Eternal Mark | Compound Fracture (if its explosion aggravates `[Unknown]`) | Brutality I | Pin | Mark of Siphoning I | Close Combat I · Pure Brutality |
| **Combat Frenzy** | Charge Profusion I | Vitality I (+20 Spirit `[PoB]`) | Herbalism I (+15) | Warm Blooded (~+15) | Precision II (~+19, only with Spirit spare) | Charge Profusion II. PoB holds the first four on 02/06; 01 holds Charge Profusion I only |
| **War Banner** (30 Spirit, from loadout 02) | Daresso's Passion (lineage, Lv 65) | Prolonged Duration II | Glorious Carnage | Refraction II | – | Precision II / Vitality II (Persistent Buff supports, +20 / +40 Spirit). `[Est]` from poe2db texts: the banner needs 100 Glory and lasts 10 s, so uptime is what to buy; Subjugation, Uhtred's and Delayed Gratification skipped |
| **Blood of the Arena** (3 now, five in PoB; best in slot, Spirit ignored) | **Cannibalism II** (3% max Life per kill) | **Vitality II** (2%/s, stacks with Combat Frenzy's) | **Her Declaration** (enemies in your Presence Intimidated, Lv 65 lineage; may replace the Intimidate gem) | **Herbalism II** (+50% flask recovery) | Physical Mastery (+1 level, ~+0.5 pt leech) | Precision II. Skip: Direstrike (Low Life), Thornskin, Strong Hearted, Clarity, Mysticism, Upwelling, Puppet Master, Atziri's Communion, Seraph's Heart (20% of hits at 90% res, 45 Spirit). `[Est]`: no BotA support adds bleed, so they buy sustain and Presence debuff. In real play drop from the bottom if Spirit gets short (Herbalism II 30, Vitality II 40, Cannibalism II 30, Her Declaration 30) |

**Still open:** the in-game tests (pivots 03-05 now sit on the trunk tree plus 10 own points, gate Lv 87; 04/05 lack Cruel Methods and Spirit of Daresso):
whether Open Wound on Perforate or Bloodied Blade holds uptime, Compound Fracture uptime, whether Her Declaration replaces
Intimidate, the real cost of losing Tempered Defences / Backup Plan / Fortifying Blood / Goring (EHP −7.6% in PoB, leech nodes included).

## Current route (2026-12-18): Perforate + Eviscerate, Act 4 → early maps

**History since 2026-12-22:** replaced by [Final build](#final-build-2026-12-22). Kept for its reasoning and measurements.

What you play from about Act 3 end (character Koalkado, Lv 51 mid Act 4): Lowepe's Act 3-6 bleed Perforate base plus
the weapon sets and Parry, with Eviscerate added as a boss burst **before** Greentusk. Evidence and every number:
[research/eviscerate-interim-2026-12-18.md](research/eviscerate-interim-2026-12-18.md) (`[PoB]` on your imported
character, Standard Boss Lv 45, Act 4 penalty). PoB code, planner files and the public page follow this section
(loadouts table below). The next section (Charged Slash clear, three-set route) is history: kept for its reasoning.

**First: resistances.** PoB reads fire 5%, cold −20%, lightning 1% at the Act 4 penalty. Take the +5% resistance
options in the Halls of the Dead and at Qimah (Interlude), and buy/craft resistances on rings, helmet, gloves and body
before any damage upgrade. Keep Bushwhack (it's the Pin that feeds Combat Frenzy).

### Frenzy Charges: where they come from (max 3)
| Source | Gives | When |
|---|---|---|
| Combat Frenzy + Pin (Bushwhack) | 1 (+30% chance of 2, Charge Profusion I) | at most once per 7.1 s: the limit on bosses |
| Rending Dash (unique) kills | 1 per kill, more for magic/rare | packs: finish low-life enemies with it |
| **Parry (Set 2) → Engage** | **2 per Parried** at gem level 8-15 (1 below 8, 3 from 16) | bosses and rares: the Greentusk-free battery |

Bloodied Blade **spends a charge by itself** whenever you hold one `[Estimate]`. A charge is worth several times more
in Eviscerate (≈ 11k) than in Bloodied Blade (≈ 1k) on one target, and the reverse in packs (Blood Stance makes BB explode on every
target and Perforate nova on every enemy). Other weapon types add nothing here: a spear's Disengage does what Engage
already does, bows/talismans have no fitting source. Blood Rage (Rage → charges) is optional and conflicts with
Rageforged.

### Combos
- **Packs:** Bloodied Blade (spends a charge: Blood Stance) → Perforate. Rending Dash the survivors to refill charges.
  With 3 charges and a big pack or a rare: Eviscerate instead.
- **Bosses:** Bloodhound's Mark + Intimidate once. Then loop:
  1. **Parry → Engage** (+2 charges) → **Eviscerate** (2-3 charges, ≈ 24-38k burst `[Patch-math]`).
  2. **Parry → Bloodied Blade** (consumes Parried: Blood Stance with 0 charges) → **Perforate** (bleed lasts 7.3 s).
  3. Rending Dash once the boss bleeds (Blood Loss cash-in). Recast Perforate before the bleed runs out.
  Charges from Combat Frenzy go to Eviscerate. Always Eviscerate **before** Bloodied Blade, or BB eats the charge.

### Weapon sets
You stand on Set 1 almost all the time and are on Set 2 for about a second per Parry, so Set 2 holds only what acts
while you Parry, and everything else sits in the shared tree or Set 1. Decided 2026-12-18 (see the update log).
| Set | Weapons | Pin these skills | Nodes | Mastery |
|---|---|---|---|---|
| 1: damage | 2H sword | Bloodied Blade, Perforate, **Eviscerate, Rending Dash** | 2H damage ×11, Overwhelm, Colossal Weapon, Singular Purpose, Smash (02): unchanged | Conviction |
| 2: Parry | 1H sword + buckler | Parry, Engage, Intimidate | **Parry-debuff nodes only**: no armour, evasion, Defiance, Saqawal's, Knight of Tarcus, Feel no Pain | Determination |
| 3: unused | (same 2H, Sword Slash placeholder) | none | none (its 26 / 30 set points stay unspent) | none |

- **Why Eviscerate moved from Set 3 to Set 1:** PoB, same gear, Eviscerate on Set 1 vs on the old Set 3 tree: 10,113 vs
  8,664 DPS (01) and 13,970 vs 12,131 (02) `[PoB]`, so the Set 3 tree was worth less than Set 1's. It also saves a swap per
  loop: Parry/Engage (Set 2) → Eviscerate / Bloodied Blade / Perforate (all Set 1).
- **Why defence left Set 2:** the life / EHP / resist numbers in this guide are Set 1's, so Set 2's armour, evasion and
  Defiance never counted and vanished the moment you swapped out. They were ~15 of Set 2's points. Pools are separate
  (regular points pay the shared tree, each set its own points), so those points cannot be moved to Set 1 or the
  trunk; they went to Parry-debuff nodes instead. Nothing persistent was lost. No persistent defence was added: the
  tree stays offence-first (offence first, resistances from gear).
- **Pin every skill to one set.** A skill on "any set" fires from the set you're in, so after a Parry it would swing
  the 1H sword with Set 2's tree.
- **Set 2 picks** `[Estimate]` (PoB models no Parried values; chosen by path cost per Parried magnitude / duration /
  area point, weights 1 / 0.4 / 0.25, Intimidate effect 0.15): 01 = Full Counter, Volatile Catalyst, Reverberating
  Parry, Knight of Chitus, Grandstanding + paths (25 nodes): Parried magnitude +81%, duration +65%. 02 = the same minus
  Chitus / Grandstanding plus **Reprisal** (13 nodes of path): magnitude +117%, duration +93%. Before: +40% / +65%.
  If magnitude scales Parried's base 50% more damage taken, that is ×1.905 / ×2.085 instead of ×1.70 while the debuff
  is up. Depends on test P6 (does the debuff keep its magnitude after you swap to Set 1?). If it does not, move
  Reprisal, Reverberating Parry and Volatile Catalyst into Set 1 and the shared tree.
- **Set 3, later** (warcry set idea): the Empowered-attack nodes only pay on the set you swing from, so they would
  need Set 1 or a Set 3 that also holds Eviscerate: Crushing Fear 4 points, Bolstering Yell 7, Vocal Empowerment 8
  (path costs from the shared tree). Warcry-effect nodes (cooldown, area, duration) belong on the set that casts it.

### Supports (what you can cut now; T = support tier)
| Skill | Supports | Why `[PoB]` |
|---|---|---|
| Perforate | **Brutality II, Concentrated Area, Close Combat I**; Heavy Swing (T4) replaces Close Combat I when you have one | 6,291 → 6,930 vs 3,979 now. Deep Cuts −9% (really worse: it cuts the hit, and the Blood Stance hit is most of the damage). For pack-heavy play: Brutality II, Heavy Swing, Close Combat I (5,955, full area). Compound Fracture is a test candidate for the Close Combat slot (+30.7% while the bleed is aggravated, uptime `[Unknown]`) |
| Eviscerate | **Brutality II, Concentrated Area, Heavy Swing**; 4th: Close Combat I or Culling Strike I | 2,724 per Strike at Rage 0, 3,559 at full Rage (unsupported 1,241 / 1,630). Rageforged instead of Heavy Swing: 3,637 at full Rage but 2,042 at Rage 0, and it spends 10 Rage. In packs, Close Combat I replaces Concentrated Area if Eviscerate stops reaching targets (the −50% area may shrink its zone `[Unknown]`) |
| Bloodied Blade | **Open Wound**, Rapid Attacks I | Open Wound = **+14.2% to all your damage** on a bleeding boss `[PoB-sim]` (PoB itself shows ±0: unmodelled). Needs the boss to count as bleeding *from BB*; if the in-game test says no, put it on Perforate instead of Close Combat I (≈ +2%) |
| Engage | none needed (Charge Profusion if you have a spare copy) | only the charges matter; keep the gem at level 8+ |
| Combat Frenzy | Charge Profusion I | as now |
| Rending Dash | Second Wind I, Cooldown Recovery I | more dashes = more kills = more charges |
| Parry | Shattering Parry, Prolonged Duration I, Armour Demolisher I | duration = time for the follow-up |

### Loadouts (PoB `pob-leveling.txt`, planner files in `game/`)
Built from Koalkado's Lv 51 tree (it beat this guide's old loadout 06 on the same gear: Perforate +6%, Eviscerate per
Strike +30%, EHP −12%). Numbers `[PoB]` on your Act 4 gear, standard boss, Rage 30, leeching, enemy bleeding.

| Loadout | Pools | Shared tree | Set 1 (all damage skills) | Set 2 (Parry only) | Perforate / Eviscerate / life |
|---|---|---|---|---|---|
| **01 Acts 4-5 Lv 60** (from Lv 52) | 54 + 26/set | Armed to the Teeth, Guts and Glory, Voracious, Readied Recovery, Fortifying Blood, Goring, Heavy Weaponry, Backup Plan, 3× Rage on Hit | Overwhelm, Colossal Weapon, Singular Purpose, Greatsword, Blazing Arms, Mass Hysteria, Bloodletting, 2H damage | Full Counter, Volatile Catalyst, Reverberating Parry, Knight of Chitus, Grandstanding + paths (25 nodes) | 14.9k / 10.1k / 1,433 |
| **02 Act 6 to early maps Lv 72** (from Lv 61) | 66 + 30/set | + Stomped, Tempered Defences; Traditions of Combat → **Vaal Artefacts** | + Smash | Full Counter, Volatile Catalyst, Reverberating Parry, **Reprisal** + paths (30 nodes) | 20.8k / 14.0k / 1,639 |
| **03 Greentusk variant Lv 72** | as 02 | as 02 | as 02 | as 02, Greentusk in the off-hand instead of the buckler | same in PoB (the gain is charges) |

- **06 Bleed trunk Lv 77 (2026-12-19)** takes over from 02 at Lv 77: see [Bleed rework](#bleed-rework-2026-12-19) (shared tree 71 = 02's 58 − 11 + 24; Set 1 / Set 2 as 02 minus 5 nodes now shared; 12.9k hit + 10.3k bleed = 23.2k, EHP 1,606 `[PoB]`).
- Set 3 is empty in all three loadouts. PoB's auto level reads one higher than before (63 / 71) because of the point
  count it uses; the pools above still fit (shared 54 = 54 regular at Lv 60; Set 1 27 and Set 2 26 incl. the free mastery).
- Set 1 keeps the Perforate-greedy picks; Set 2 comes from the path-cost solver described under "Weapon sets" (the old
  greedy EHP picks are gone). Bloodletting is in Set 1 only.
- Eviscerate burst per cast at Lv 72 ≈ 23k / 48k / 78k for 1 / 2 / 3 charges `[Estimate: PoB per Strike × Strike
  multiplier, attack speed unchanged, scaled +15% from the 2026-12-18 morning figures]`. Eviscerate at Rage 0 ≈ 7.7k / 10.6k DPS `[Estimate]`.
- **Dexterity:** Combat Frenzy, Engage and Charge Profusion need 92 Dex (01 gem levels) / 116 (02); you have 82.
  Dex on rings/amulet, or keep those gems a few levels lower.
- Resistances read negative in 01/02 because the loadouts carry your Act 4 gear; the gear plan above still applies.

### Greentusk (loadout 03)
Greentusk (1H Sanctuary Sword, Lv 10: "Engage applies Parried on Hit while in Off-hand", "Hits do not remove the Parried
Debuff while in your Main Hand" `[poe2db]`) goes in Set 2's **off-hand**, with your 1H sword in the main hand: Engage
alone gives the charges, so the boss loop becomes Engage → Eviscerate → Engage → Eviscerate. A second Greentusk in the
main hand keeps Parried on the boss (Lowepe's endgame). PoB shows the same DPS as 02 because it models neither the charge
loop nor Parried uptime. If PoB-side scaling falls short later, the endgame step is Lowepe's (Giant's Blood, two 2H in
Set 1); not planned yet.

### What PoB can't compute (so the numbers above are partly inferred)
Not modelled, with the inference used: Eviscerate's 3 Strikes per charge (multiplied by hand) · Open Wound (+14.2%,
measured with a stand-in mod) · Herald of Blood's bleed bonus (+3%) · Compound Fracture's aggravation (+30.7% while up)
· Rageforged's 10-Rage spend · how many of Perforate's 5 Blood Waves hit one boss · Conviction's double Final Strike ·
Parried magnitude / duration values (Set 2 picks) · Determination's +1 s Parried. Practiced Combo, Tear and Excision really do nothing for this build.
Table: [research §1b](research/eviscerate-interim-2026-12-18.md#1b-does-nothing-vs-pob-doesnt-compute-it-audit-second-pass).

### Test in game
P6: does the Parried debuff keep the magnitude / duration it got in Set 2 after you swap to Set 1? · Conviction's double Final Strike on Perforate · BB auto-spending a held
charge · Engage charges per Parry at your gem level · Pin (and so Combat Frenzy) on bosses · "Leeching" uptime at full
life · resistances in the character sheet match PoB · Open Wound on BB still applies while Perforate's bleed is the
active one (boss damage with/without the gem) · how often a boss is Heavy Stunned (Compound Fracture's uptime) · how many
Blood Waves hit a single boss · Eviscerate's reach with Concentrated Area in packs.

## Current plan (full review 2026-12-14)

**History since 2026-12-18:** the route is [Final build](#final-build-2026-12-22); PoB loadouts, planner files and the public page no
longer follow this one. Dated sections further down keep the reasoning and the older measurements; where a
number or pick there disagrees with this section, this section wins. Evidence and test details:
[research/review-2026-12-14.md](research/review-2026-12-14.md). All numbers `[PoB-dev]`, Standard Boss Lv 83 config per
loadout, quest rewards ticked only up to the loadout's act (so Spirit is 30 to Act 2, 60 in Acts 3-4, 100 from
Act 5). **Two gear levels** (below): every decision (skill jobs, when a skill joins, the gate, refunds) is measured
on **baseline gear**; **target gear** is what the PoB loadouts show, so you can see the stats to hunt and the ceiling.
Independent check: [research/validation-2026-12-14.md](research/validation-2026-12-14.md) (its fixes are applied here).

### Two jobs, two skills, one sword
- **Charged Slash clears** (lightning, Shock, chaining spin from Ready Stance). **Perforate kills bosses and rares**
  (Blood Waves from Blood Stance: hit + bleed). On baseline gear Perforate beats a Charged Slash tap on a boss at every
  stage from Act 2, also on the hit alone (+4% at 06, the closest stage), so neither skill is there "because it
  exists": each wins its own job.
- **Bloodied Blade** is the stance button (Ready Stance for the spin, Blood Stance for Perforate). **Parry** (Set 2)
  puts Parried on a boss and lets Bloodied Blade enter Blood Stance. **Intimidate** opens fights.
  **Rending Dash** is the in-stance dodge and Blood Loss cash-in.

### Weapon sets: the same 2H sword, a different tree per skill
Two pools (confirmed in game 2026-12-14): **regular points** pay for the shared tree, and **each set** has its own
set points (2 per quest reward + 6 from Manifold Master), so three sets are three small trees on top of one shared
tree. When the shared tree needs more than your regular points, take the rest of it **in every set** (1 set point per
set each). Per-loadout split: [Weapon set points per loadout](#weapon-set-points-per-loadout-two-pools). (PoB doesn't
enforce the pools: its level estimate only checks shared + the largest set.)

| Set | Weapons | Skills pinned | 03-05 nodes | 06-09 nodes | Phase 2 (10-11) | Mastery |
|---|---|---|---|---|---|---|
| **1: boss** | 2H sword (Phase 2: 1H sword + Targe) | Perforate, Bloodied Blade, Rending Dash (Phase 2: + Haemorrhage, Engage, Sword Slash) | Overwhelm + 5 Two Handed Damage, + 2 Strength on its path, + Melee Damage at 03 (9 / 8 / 8) | **bleed nodes**: Perfectly Placed Knife, Staggering Wounds, Slicing Stance + bleed/Str smalls (15 / 14 / 12 / 12; Non Lethal and a Physical Damage node in 07 only) | **same bleed nodes kept** (12); + Coated Arms chain at 11 (16) | Conviction |
| **2: support** | 1H sword (Sanctuary → Mortuary Sword, +1 s Parried) + Buckler | Parry, Intimidate | Combatant, Grandstanding + **Full Counter** (with a Strength node shared with Set 1) (9 / 9 / 9) | + Reverberating Parry, Warcry Area (15 / 14 / 12 / 12) | **same set**: 12 at 10, 16 at 11 | Determination |
| **3: clear** | **the same 2H sword** (equip it in both slots) | Charged Slash | elemental branch: Forces of Nature, Lightning Penetration, 5 Elemental Attack Damage, **Flash Storm** (+ a Strength path node at 03) (9 / 8 / 8) | Overwhelm chain + Colossal Weapon + elemental branch (Flash Storm until 07) (15 / 14 / 12 / 12) | **dropped** | Ruin (Strike splash) |

- Bosses: stance entry (Bloodied Blade) and payoff (Perforate) sit on the **same set**, so they don't depend on a set
  swap keeping the stance (Q19, answered 2026-12-15: it does). Packs: Bloodied Blade (Set 1) → Charged Slash (Set 3) crosses
  sets and the stance carries over.
- Why not one shared 2H chain? It would cost 7 regular points taken from defence (+39% Perforate at Lv 65); an option
  for later, not the plan.

### Weapon set points per loadout (two pools)

> **Superseded in part (2026-12-15):** the "Take in every set" and "Spare set points" columns below describe the
> 2026-12-14 trees with their defence nodes. The loadouts were re-planned offence-first; the counts per pool still follow
> the same rules, but read the node lists from the PoB code (or the planner files) and the log entry above.

**Regular points** = level − 1 + 1 (ascendancy "Passive Points" node) − 6 (Manifold Master converts them, from 03).
**Set points per set** = 2 per quest reward (`Data/QuestRewards.lua` `[PoB data]`) + 6 from Manifold Master; each set
gets the full amount. Re-planned 2026-12-14 in PoB-dev (Stage `pools`): the shared tree is cut to the regular points by
moving its outermost nodes into the sets, then each set's spare points go to the node with the best ΔDPS (Sets 1 and
3) or ΔEHP (Set 2) per point. Levels are unchanged and no notable was lost.

| Loadout | Regular | Set points per set | Take in **every set** (count) | Moved into one set | Spare set points spent on |
|---|---|---|---|---|---|
| 01 (Lv 12) | 11 | 4 (Sets 1-2) | Saqawal's Hide, Saqawal's Talon, Armour and Evasion ×2 (4) | – | – |
| 02 (Lv 16) | 15 | 4 | same 4 | – | – |
| 03 (Lv 30) | 24 | 14 | + Careful Consideration (5) | Set 1: Strength ×2 (the first one in Set 2 too) · Set 3: Strength | Set 1: Melee Damage · Set 2: Parry Debuff Duration, **Full Counter** · Set 3: **Flash Storm**, Elemental Attack Damage |
| 04 (Lv 37) | 31 | 14 `[Estimate: Act 3 rewards not yet counted]` | + Evasion (6; Set 2 skips Careful Consideration) | Set 1: Strength ×2 (the first one in Set 2 too) | Set 2: Full Counter as at 03 · Set 3: Flash Storm, Elemental Attack Damage |
| 05 (Lv 45) | 39 | 18 | + Tolerant Equipment, Insulated Treads, Evasion ×2 (10; Set 2 skips Careful Consideration) | Set 1: Strength ×2 (the first one in Set 2 too) | Set 2: Full Counter as at 03 · Set 3: Flash Storm, Elemental Attack Damage |
| 06 (Lv 53) | 47 | 22 | Careful Consideration, Saqawal's Hide, Tolerant Equipment, Insulated Treads, Evasion ×3 (7) | – | Set 2: Armour and Evasion |
| 07 (Lv 65) | 59 | 30 | 06's 7 + Afterimage, Strong Chin, Armour and Evasion ×5, Evasion ×2 (16) | – | Set 1: Physical Damage |
| 08-09 (Lv 75 / 85) | 69 / 79 | 30 | 07's 16 + Strength, Armour and Evasion (18) | – | – |
| 10 (Lv 75) | 69 | 30 (Sets 1-2) | same 18 as 08 | – | – |
| 11 (Lv 85) | 79 | 30 (Sets 1-2) | 14 (Careful Consideration, Saqawal's Hide and 2 Evasion go back to regular) | – | Set 2: Armour applies to Elemental Damage and Deflection |

In game:
- **Spend regular points on the shared tree first.** When the regular counter hits 0 and the plan still has shared
  nodes, take them in Set 1, Set 2 and Set 3 (switch the set at the top of the tree). Which nodes end up "every set" is
  up to you; the count above is what fits. When a later loadout has fewer, leave them: a regular point can go to a
  set-only node instead.
- **Set nodes:** every set starts with its "every set" nodes, then its own nodes (Sets table above). Check the
  counters: each set should end at its "set points per set".
- **Set 2 is for Parry and Intimidate, not defence** (your call, 2026-12-14): you are only on it for the Parry and the
  warcry, and its Parried/Intimidate nodes should keep working after you swap away (the debuff sits on the enemy; check P6),
  while its defence nodes don't. So its spare points go to Parry nodes, and it may skip an "every set" defence node (Careful
  Consideration at 04-05) to afford them. Full Counter: +30% Parried Debuff Duration, +20% Parry area, from 03.
- PoB and the planner files can't hold one node in several sets, so there the "every set" nodes (and the Strength that
  Sets 1 and 2 share in 03-05) sit in the shared tree. That's why PoB shows 03-05 one level high (31 / 38 / 46); the
  numbers in this guide are read at the real levels, where Full Counter (Set 2 only) changes none of them.
- **Other Set 2 options** (costs in Set 2 points from that loadout's tree, `[PoB-dev]` tree data; none modelled in the
  DPS numbers):
  - **Exposed Wounds** ("Hits Break 30% increased Armour on targets with Ailments", +15% ailment chance): 4 points at
    03 (it shares Overwhelm's two Strength nodes), **2 from 06** (Ailment Chance + the notable). It only helps if
    Shattering Parry's break counts as a hit's break and the boss has an ailment when you Parry (Shock from Charged
    Slash, Bleeding from Set 1), and only if one Parry doesn't already Fully Break the boss (Fully Broken = +25%
    physical damage taken for Perforate's hit and bleed). `[Unknown]`: test first (see What to test); if a Parry
    doesn't Fully Break, take it from 06 by skipping 2 "every set" defence nodes in Set 2.
  - **Cruel Methods** (Break 40% increased Armour, 15% physical): 4 points from 06; same test.
  - **Reverberating Parry** (+15% Parried magnitude, +20% Parry area): 4 points; planned at 06, or at 05 if Set 2
    skips 4 defence nodes.
  - **Consistent Intake** (+15% Parried magnitude, can't be crit while Parrying): 8 points, endgame.
  - **Crushing Fear** (+10% Intimidate effect, Empowered Attacks +35%): 5 points at 09 / 11.
  - Nothing closer boosts warcries: Grandstanding is the only warcry notable within 8 points.

### Route (one PoB loadout per row)

| Loadout | Allocate (S = shared, sets as above) | Refund | Ascendancy | Charged Slash (baseline) | Perforate, hit + bleed (baseline) | Target gear: Charged Slash / Perforate | Life / EHP | Res F/C/L |
|---|---|---|---|---|---|---|---|---|
| **03 Act 2 end Lv 30** | S: Prolonged Assault · Set 1 Overwhelm · Set 2 Combatant, Grandstanding, **Full Counter** · Set 3 elemental branch + **Flash Storm** · set points as in the table above | – | Manifold Master | 890 | **1,950** (1,511 + 439) | 1,307 / 2,328 | 918 / 2.7k | 36/45/45 |
| **04 Act 3 first half Lv 37** | S: **Crushing Judgement** | – | – | 1,441 | **2,677** (2,071 + 606) | 2,014 / 3,151 | 1,102 / 4.0k | 34/57/52 |
| **05 Act 3 end Lv 45** | S: **Colossal Weapon** (Set 1), **Ripping Blade, Spirit of Daresso** | – | – | 1,910 | **4,077** (3,169 + 909) | 2,812 / 5,001 | 1,297 / 9.0k | 64/63/63 |
| **06 Act 4 end Lv 53** | S: **Feel no Pain, Heavy Blade**, Formative Years · Set 1 → Non Lethal, Perfectly Placed Knife, Staggering Wounds, Slicing Stance · Set 2 + Reverberating Parry · Set 3 → Overwhelm, Colossal Weapon (Flash Storm kept) | Colossal Weapon and Overwhelm move from Set 1 to Set 3 | Pit Fighter | 4,111 | **6,939** (4,273 + 2,666) | 5,768 / 8,136 | 1,554 / 11.8k | 68/73/68 |
| **07 Acts 5-6 end Lv 65** | S: **Singular Purpose**, Strong Chin, Tolerant Equipment | – | – | 6,601 | **14,620** (7,857 + 6,762) | 9,845 / 16,929 | 1,966 / 20.2k | 75/75/75 |
| **08 Early maps Lv 75** | S: Afterimage, Defiance, Backup Plan, Careful Consideration, Insulated Treads, Traditions of Combat | Set 3 Flash Storm + Lightning Penetration, Set 1 Non Lethal | Karui | 10,325 | **34,741** (17,366 + 17,375) | 15,257 / 42,306 | 2,430 / 21.7k | 75/75/75 |
| **09 Phase 1 endgame Lv 85** | S: Knight of Izaro, Knight of Tarcus, Redblade Discipline, Defensive Styles | – | Bait and Switch | 15,880 | **39,212** (23,537 + 15,675) | 29,607 / 53,034 | 2,586 / 27.9k | 75/75/75 |
| **10 Pivot Lv 75** (from 08) | nothing new: same regular tree as 08 | Set 3 (dropped) | Karui → **Vaal** | – | **19,327** (11,689 + 7,638) on 1H + Targe | – / 21,333 | 2,331 / **40.3k**, 31% block | 75/75/75 |
| **11 Phase 2 endgame Lv 85** | S: **Untouchable** (PoB: Battle-hardened), Redblade Discipline, Defensive Styles, Combatant (now shared) · Set 1 Non Lethal, Coated Arms | – | Pit Fighter kept, Bait and Switch → **Abundance** | – | **35,635** (22,272 + 13,362) | – / 45,855 | 2,555 / **52.3k**, 38% block | 75/75/75 |

*The damage, life, EHP and resistance columns are the 2026-12-14 measurements and were not re-run on the 2026-12-15 trees (see the log).*

Life, EHP and resistances are the same on both gear levels (the target lines are damage only) and are read with
Perforate as the main skill (Set 1 active; with Charged Slash on Set 3 they differ by under 1%). Charged Slash is the
tap's DPS on a Shocked boss. Perforate is Blood Waves only (no Parried, no Intimidate, no planted War Banner: those
come on top, and PoB's bleed is the most generous number here, see P4). Chaos res 0% to Lv 37, 8% from Path of the
Renegade, 56% on the endgame gear. Loadouts 01-02 (Act 1): Charged Slash 143 / 330, life 392 / 569, EHP 0.9k / 1.5k.
**Mana:** Charged Slash 109/s at Lv 85; Perforate 87/s (09, 2H) and 103/s (11, 1H + Targe) `[PoB-dev]`.
**Attributes** (baseline): Concentrated Area, Magnified Area I and Thrill of the Kill I are Int supports (Int 15 needed in
03-08, 20 from 09): a **+10 Intelligence** roll on a ring covers 03-08, +15 at 10, the endgame belt's Int covers 09
and 11. Phase 2's Machete asks Dex 94 (you have 87): Manifold Master's "Martial Weapons have 20% reduced Attribute
Requirements" makes it ~76 `[Patch-math; PoB doesn't parse that line]`.

### Gear: baseline for decisions, target gear in PoB
- **Baseline gear** is what you can count on: **life, resistances, attributes, armour/evasion, and physical damage +
  attack speed on the weapon**. Every gate, skill timing and job split in this guide is measured on it. In PoB it is
  the item set `<loadout> (baseline gear)` (Items tab → item set list; not linked to a loadout).
- **Target gear** is what the PoB loadouts show: the same rares plus **+levels to melee skills** (weapon, amulet) and
  **flat lightning to attacks** (gloves, rings, the weapon). That's the shopping list. Worth **+39-49% to
  Charged Slash** through Lv 75 and **+86%** at Lv 85, **+16-23% to Perforate** through Lv 75 and **+35%** at Lv 85,
  **+10% / +29%** to Phase 2 Perforate (Lv 75 / 85). None of the decisions change on target gear.
- Weapon rule: swap when a 2H sword's physical DPS is ~20% higher (`[Estimate]`). The same sword goes in Set 1 and
  Set 3. Set 2's 1H sword barely matters for damage (Parry hits for little): take a Sanctuary or Mortuary Sword base.
- Defence targets per act stay in the stage sections (life, then res to 75% by maps).
- Phase 2 needs **any 1H sword with physical damage and any Targe with life/res**; nothing unique.

### Supports by stage: tiers, fillers and Jeweller's Orbs
Support tier = the uncut support gem level that cuts it. Drop levels (poe2wiki, pre-1.0, `VERIFY-1.0`): **level 2 from
area 16, 3 from 33, 4 from 45, 5 from 55**. Uncut supports are scarce in the campaign: cut them in this order:
**Charged Slash → Perforate → Bloodied Blade → Parry → Intimidate / Rending Dash**. Skill gem levels in PoB follow the
uncut skill gems of the area you're in during the stage (about 8 at area 27, 9 at 32-33, 10 at 37, 12 at 47, 15 at
62-66, 17 at 74-78, 19-20 at 80+). **Skill tiers:** skills come in tiers 1/3/5/…/13 and an uncut skill gem of level N
cuts any skill of tier ≤ N (guide sites for 1.0, `VERIFY` in the Gemcutting window). Perforate and Rending Dash are
tier 5, so any uncut skill gem of level 5+ (Act 2) cuts them; the level 8 one at area 27 does.

| Loadout (area) | Charged Slash | Perforate | Bloodied Blade | Parry / Intimidate / Rending Dash |
|---|---|---|---|---|
| 03 (Act 2, ~26-29) | L8: Lightning Attunement (T1), Elemental Armament II (T2) | L8: **Fire Attunement** (T1, filler), **Concentrated Area** (T1) | Rage I, Rapid Attacks I | Shattering Parry, Prolonged Duration I · Tireless, Magnified Area I · Momentum, Thrill of the Kill I |
| 04 (Act 3, ~32-35) | L9: + **Rapid Attacks I** (Lesser #1, the guaranteed one) | L9: same 2 | same 2 | same |
| 05 (Act 3 end, ~37-40) | L10: same 3 | L10: + **Close Combat I** (T3, Lesser #2) | + **Defensive Stance** (T2, Lesser #3) | same |
| 06 (Act 4, ~47-50) | L12: Rapid Attacks I → **II** (T4) | L12: **Heavy Swing** (T4), Close Combat I, Concentrated Area, Fire Attunement (Greater #1) | Rapid Attacks I → II | Parry + **Vanguard I** (Lesser #4) |
| 07 (Acts 5-6, ~55-65) | L15: + **Close Combat II** (T5, Greater #2) | L15: **Pure Brutality, Heavy Swing, Heft, Concentrated Area** (T5s replace the fillers) | same | same |
| 08 (maps, ~66-75) | L17: same 4 | L17: + **Close Combat II** (Perfect #1) | Rage I → **Rage III** (T5) | same |
| 09 (maps, 80+) | L19: + **Elemental Penetration** (Perfect #2) | L19: same 5 | same | same |
| 10-11 (Phase 2) | – | same 5 (no new supports at the pivot) | + Cleaving Stance (Greater #3) | Engage: Momentum, Thrill of the Kill I · Haemorrhage: Culling Strike II, Rapid Attacks II |

**Jeweller's Orbs:** a Lesser makes a gem's 3rd socket, a Greater its 4th, a Perfect its 5th, so each skill takes them
in that order (Perforate's Lesser at 05 is what lets the Greater at 06 add a 4th; nothing is wasted). Only **one**
Lesser is guaranteed (Act 3, Orok Camp); #2-#4 are drops from area 25 on `[Unknown]` how many. With one Lesser:
Charged Slash. Each later one: Perforate, then Bloodied Blade, then Parry. Greaters drop from area 45, Perfects from 65.
**Concentrated Area on Perforate** (−50% area, 30% more area damage in PoB's data): +10.5% at 07, +17.7% at 09
over the old Close Combat II / Rapid Attacks II pick on baseline gear (same gem levels) `[PoB-dev]`; against one boss the
smaller area costs nothing. `VERIFY` that the game applies it to the Blood Waves.

**Filler rule:** a support you'll replace later is still worth its socket: Close Combat I → II, Rapid Attacks I → II,
Rage I → III, Fire Attunement until Perforate's T5s arrive. **Don't use:** Open Wound / Deep Cuts on Perforate (below
no support in PoB), Hit and Run (only after moving), Concentrated Area and Elemental Focus on Charged Slash (PoB says
+15-23% on a boss tap, but the clear skill loses half its area / Shock), Ancestral Call for bosses (extra targets only).
**Spirit:** 30 from Act 1 (Freythorn): Herald of Ash only until Act 3. +30 at Azak Bog (Act 3): War Banner. +40 in Act 5
(PoB's data: Kriar Village): Herald of Blood from Lv 64. Phase 2: Herald of Blood. PoB's loadouts now hold exactly that
(War Banner is off in 03).

### The gate, in two steps
1. **Step 1 (any time from Act 5-6): a 1H sword + Targe with life/res drops → put them in Set 1.** At Lv 65 with a
   plain Falchion + Grand Targe `[Estimate rolls]` that is Perforate **−41%** (8.6k vs 14.6k), EHP **+93%** (38.9k vs
   20.2k, 31% block) `[PoB-dev]`, but only while Set 1 is out (bosses); clearing on Set 3 keeps the 2H's 20.3k. Charged
   Slash is unchanged and no passive changes. Do it when bosses kill you more than they take long. In PoB: item set
   `07 Acts 5-6 end Lv 65 (gate step 1: 1H + Targe, baseline)` on loadout 07.
2. **Step 2, the pivot (Lv ~72-75):** Blood of the Arena is up (Lv 64), the third trial is done (Karui → Vaal),
   Perforate has its T5 supports. Drop Set 3 and Charged Slash; Engage and Haemorrhage join Set 1. **No Set 1 or
   regular node is refunded** (08 → 10 is the same regular tree), so the cost is gems and one ascendancy respec.
3. **Why pivot at all:** Phase 2 doesn't kill bosses faster. At the pivot (Lv 75) it does **56%** of Phase 1's boss
   damage (19.3k vs 34.7k; target gear 50%); by Lv 85, once Coated Arms and the Phase 2 tree are in, **91%** (35.6k vs
   39.2k; target gear 86%). It **almost doubles EHP** (40.3k vs 21.7k at Lv 75, 52.3k vs 27.9k at Lv 85) and adds
   block. If Phase 1 never dies, stay; if you pivot at 75, expect bosses to take about twice as long until Lv 85.
4. **The gate is gear-independent on purpose:** both steps depend on drops you can see (a 1H + Targe with life/res),
   your level, Blood of the Arena and the third trial, never on +levels or flat damage rolls.

## Parry swap: boss and single-target plan (2026-12-12, from your play test)

> Numbers in this section and the dated ones after it come from the 2026-12-12/13 gear and supports (before the
> review). Current numbers: [Current plan](#current-plan-full-review-2026-12-14).

**Your loop:** Parry (buckler set) → **Bloodied Blade** (2H set) → Parry → Bloodied Blade …
- **Parry** `[your tooltip]`: the target takes **50% more Attack damage**, **can't evade**, for **2 s** (+1 s on two sword
  bases, +1 s Determination mastery, +% from jewels/runes). In Ready or Blood Stance it **dashes to the target** first.
  Its hit also builds a lot of Heavy Stun (stun multiplier +400%) and breaks armour with **Shattering Parry**.
- **Bloodied Blade** on a Parried target **consumes Parried**: the second statset ("Explosion", 235%→ at gem 19 about
  2.4× weapon, radius 1.5 m) **bleeds**, and you enter **Blood Stance**, which counts as Ready Stance, so the next
  **Parry dashes again**. That is why the two-button loop works without standing still.
- **Blood Stance** also makes **Perforate** fire a **Blood Nova** (5 waves, bleeds). That is the "something else"
  to add: Parry → Bloodied Blade → **Perforate** → Bloodied Blade …
- Facts from PoB's skill data: Bloodied Blade and Engage are the only skills that consume Parried; Charged Slash and
  Sword Slash don't. Parry is a real gem (Tier 0, levels 1–20, 65%→171%), so **supports fit it** (below).
  A patch note (L1771) says multiplicative duration now applies to the Parried debuff, so **Prolonged Duration I**
  (30% more duration) works on it.

### What PoB says about the loop `[PoB-dev]`, Lv 85, Standard Boss Lv 83

PoB has no Parried value in its data, so I applied your **+50% to hits** by hand. I assumed it does **not** apply to
the bleed (Parried is "attack damage taken"; a bleed is damage over time) `[Unknown]`. Per use:

| | Hit per use | Bleed |
|---|---|---|
| Charged Slash tap (2H, Shocked) | 13.1k (30.8k DPS at 2.36/s) | none |
| Bloodied Blade, 2H gear: Strikes + Explosion | 5.4k + 7.0k | 2.8k DPS for 8 s |
| Bloodied Blade, 1H + Targe, phys gear: Strikes + Explosion | 2.75k + 3.4k | 3.9k DPS for 8 s |
| Perforate Blood Waves, 1H + Targe | 4.6k | **10.1k DPS** |
| Parry | about 0.26k | none (utility) |

| Loop (cycle length) | Sustained DPS, with Parried | Versus |
|---|---|---|
| **A. Parry ↔ Bloodied Blade, 2H gear** (1.2 s) | **about 18.6k** (15.8k hits + 2.8k bleed) | Charged Slash tap 30.8k |
| **A. Parry ↔ Bloodied Blade, 1H + Targe** (1.15 s) | **about 12k** | Phase 2 Perforate 20.3k |
| **B. Bloodied Blade → Perforate, no Parry** (1.0 s) | **about 21k** | – |
| **C. Parry → Bloodied Blade → Perforate** (1.6 s) | **about 19k** | B is higher |
| **D. Bloodied Blade (stance) → Parry → Charged Slash taps for the 3 s window** (4.2 s) | **about 34k**; 35k with a 4 s window | plain taps 30.8k, so **+11–14%** |

**Reading it honestly:**
- **Bloodied Blade's bleed is small** next to Perforate's (2.8–3.9k vs 10.1k DPS), and its explosion hit is about half
  a Charged Slash tap. On these numbers the Parry ↔ Bloodied Blade loop does **less** sustained damage than either
  Charged Slash (30.8k) or Perforate from Blood Stance (21k), because Parried is spent on the one Bloodied Blade that
  consumes it. Parry in front of every cycle costs 0.6 s for +3 k of hit damage, so it **loses** to loop B.
- **What the loop still gives, and PoB doesn't count:** a big Heavy Stun from Parry's hit (a stunned boss can't act),
  armour break, no evasion for the boss, Guard and block from the buckler, and a bleed you can start from range.
  If what you saw in play was "the boss stops attacking and melts", that is probably the stun, not the bleed.
- **Best damage use of Parried is loop D:** the debuff lasts 2–4 s, so use it on **fast, big hits**: Charged Slash taps
  (13.1k each → 19.6k). Don't use Bloodied Blade while it's up; use it only to re-enter stance.
- **Test in game:** the bleed tooltip on the boss after one Bloodied Blade, and whether bleed damage counts as "attack
  damage taken" for Parried. If it does, loop A rises by about 1.4k–2k DPS.

### Rapid Attacks on Bloodied Blade (2026-12-13)

The same support can sit on several skills (never twice on one gem), and Bloodied Blade is your way into Ready and
Blood Stance and one of the two loop buttons, so it gets **Rapid Attacks** (I in the campaign, II from Act 4) next to
Rage. In PoB at Lv 85 it takes Bloodied Blade from **1.72 to 1.98 casts/s on 2H gear (+15%)** and **1.86 to 2.13 on
1H + Targe gear (+15%)**. That shortens every combo. Revised loop estimates (same method as above): **A 2H about 19.7k**
(was 18.6k), **A 1H about 12.7k** (was 12k), **B about 21.8k** (was 21k), **C about 19.3k**, **D about 34.5k**.
Cleaving Stance (extra area) and Defensive Stance's early slot gave way to it: Defensive Stance returns at the 3rd
socket (Act 3), Cleaving Stance only fits in the 4-socket Phase 2 setup. This supersedes the older Bloodied Blade
rows in the stage tables.

### How to play it: boss loop, pack loop, Intimidate and Rending Dash (2026-12-13)

**Boss loop (your version).** Open once with **Bloodied Blade** (hold it: Ready Stance) → **Parry** (dashes in, Parried
lands) → **Bloodied Blade** (consumes Parried: Strikes and bleeding explosion at +50%, and you are in **Blood Stance**,
which counts as Ready Stance) → **Parry** again straight from that stance → Bloodied Blade → … You never leave the
stance, so the opener happens once and the steady state is the **Parry ↔ Bloodied Blade** cycle. That is exactly the
cycle my "loop A" numbers model (Parry about 0.6 s + Bloodied Blade about 0.5 s per cycle, +50% on the Bloodied Blade
hits only, bleed not boosted), so the table above is the steady state of your loop, not of a different one. What PoB
can't see and you can: the real cycle time (Parry's dash and swap), the real bleed size, and whether Parried boosts the
bleed. **Read three numbers off the boss in game** (bleed DPS after one Bloodied Blade, Bloodied Blade hit on a Parried
boss, seconds per Parry + Bloodied Blade) and I'll recalibrate. If the bleed is much bigger than PoB's 2.8–3.9k DPS, the
loop moves up.
**Pack loop:** Bloodied Blade → Charged Slash (spin, projectiles). No Parry: Parried is one target.

**Intimidate (8 s cooldown, 0.8 s cast)** `[PoB-dev data]`: a warcry, so it **doesn't end Ready Stance**, works while
moving, and can skip its cooldown by spending an Endurance Charge. Intimidated enemies take **10% more damage and deal 10%
less**; it also **Empowers your next melee attacks** to trigger a shockwave (Ruin: one more attack). It isn't part of the
loop. Use it: (1) **at the start of a boss**, just before the first Parry, so the first Bloodied Blade and Parry hits are
Empowered; (2) **again whenever it is off cooldown and the boss is busy**: recovering, repositioning, or Heavy Stunned. A
0.8 s cast in the middle of a damage window costs more than the 10% gains, so don't cast it mid-burst.

**Rending Dash (about 4.5 s cooldown)** `[PoB-dev data]`: it **keeps Ready Stance** and does three useful things.
1. **It replaces the dodge roll while you're in stance.** The boss telegraphs a big hit, you dash out and the stance is
   still there, so the next Parry or Bloodied Blade continues the loop. This is its main job.
2. **It closes the gap** when the boss walks away, again without losing the stance.
3. **It cashes in Blood Loss** (the meter from Blood of the Arena, Lv 64+; 70% of the consumed Blood Loss is dealt at
   once `[research]`), **culls** low-life enemies, and every kill gives a **Frenzy Charge**. Cashing in turns damage
   that would tick over seconds into a burst, and the 30% it loses means it is **not extra damage**. Use it where the
   remaining Blood Loss would be wasted: the boss is about to die or go untargetable, or you are wiping adds and want
   Frenzy Charges (Bloodied Blade then explodes from every target it hits).

**On the "long combo" worry:** don't plan one. The chain Bloodied Blade → Intimidate → Rending Dash → Parry → Bloodied
Blade is not something to execute; each piece is a reaction. Parry's hit has a ×4 stun multiplier, so the clean windows
come when the boss is **Heavy Stunned**: nothing is threatening you, so that's when to throw Intimidate and, if the
boss is nearly dead, a Rending Dash cash-in. Otherwise: **loop, and dash when something dangerous is coming.**

### Weapon set points: Set 1 vs Set 2 (2026-12-14)

I had left the second set out of PoB and put every node in the shared tree. Fixed: every loadout from 02 now has the
1H sword + Buckler in the swap slots, Parry and Intimidate pinned to Set 2, and 03-09 split the weapon set points.

**How it works (read from PoB's passive code, matches the wiki):**
- Each node is **shared** (regular points) or **set-only** (that set's points). *Corrected 2026-12-14 from the
  in-game counters:* the two pools are separate. Regular points pay only for the shared tree; each set has its own
  set points (quest rewards + Manifold Master's 6), so Set 2's nodes cost Set 2's points, not Set 1's. A shared node
  you can't afford with regular points can be taken in every set instead. See
  [Weapon set points per loadout](#weapon-set-points-per-loadout-two-pools).
- Set nodes must connect to the start through shared nodes or their own set's nodes (not through the other set's).
  Keystones and jewel sockets cannot be set nodes.
- Each skill uses its pinned set's weapons and nodes. Quest points available per set: 8 at the end of Act 2, 10 / 12 at
  the Act 3 stops, 16 after Act 4, 22 after Act 6, 24 total (+6 from Manifold Master).

Current per-loadout set-only nodes (Set 1 / Set 2 / Set 3, not counting the "every set" nodes): **03** 9 / 9 / 9,
**04-05** 8 / 9 / 8, **06** 15 / 15 / 15, **07** 14 / 14 / 14, **08-09** 12 / 12 / 12, **10** 12 / 12 / 0, **11**
16 / 16 / 0. What each set holds:
[Current plan → Weapon sets](#weapon-sets-the-same-2h-sword-a-different-tree-per-skill). The key change of the
2026-12-14 review: from 06 the **same 2H sword sits in Set 1 and Set 3 with different trees** (Set 3 = 2H chain +
elemental branch for Charged Slash, Set 1 = bleed nodes for Perforate). No node has to be in two sets, so it doesn't
depend on `VERIFY-set-dup`.

Set 2 ends up with about **+66% Parried Debuff Magnitude** (Combatant 15, three +5-6% nodes, two +10%, Reverberating
15), **+55% Parried Debuff Duration** (Combatant 15, one +10%, Full Counter 30) and **+20% Intimidate effect**, for no
extra points. The nodes I moved to Set 1 were useless in Set 2 anyway (2H damage).

**What this is worth, and what is not proven:**
- Parried makes the enemy take **50% more attack damage** for about **2 s** (magnitude scales the 50%, duration the 2 s;
  +104% from every magnitude node on the tree) `[web: Fextralife / Mobalytics / game8, not checked in game]`. +66%
  magnitude would be about 83% more damage instead of 50%, roughly **+22% on everything you hit it with**.
- **PoB does not model Parried or Intimidate at all.** The boss numbers earlier in this guide do not include them. PoB
  does model Set 2 (Parry on Set 2: 03 shows 4.7k EHP with the Buckler against 2.9k on the 2H set), but the Parry hit
  itself is only ~64 DPS.
- **Open question (P6):** whether the magnitude and duration stay as Set 2 values after you swap back to the 2H set. The
  wiki says skill modifiers are snapshotted when the skill is used, so a debuff applied by a Set 2 Parry should keep
  Set 2's numbers. Test on a boss in game: Parry, swap, Bloodied Blade, and look at the Parried duration.
- **Masteries (revised 2026-12-14, inference; PoB models none of these lines):** Set 1 **Conviction** (Lucky physical
  hits, Final Strikes twice, Blood Loss leech on kill: the boss kit is Perforate, Bloodied Blade and bleed), Set 2
  **Determination** (Parried lasts +1 s, Intimidate on kill, Vampiric Strikes: it sits on the set that casts Parry),
  Set 3 **Ruin** (Strike splash for Charged Slash clear, Glory on kill, one more Empowered attack), all three picked
  at the first trial (Manifold Master). Charged Slash is a Strike `[PoB data]`, so Ruin's splash works on it, and it stays on Set 3
  through 09. Phase 2 keeps Conviction and Determination; Set 3 (Ruin) is dropped at the pivot. Unverified: that a mastery is active only while its own
  set is, and whether a pick can be changed later; test in game (P7).
- At the pivot (loadouts 10-11) **Set 3 is dropped** (the 2H chain and elemental branch go with it), **Set 1 keeps its
  bleed nodes** and Set 2 stays the same support set. No regular node is refunded. See
  [The gate, in two steps](#the-gate-in-two-steps).

### Perforate as the boss payoff on the 2H set, and what we checked about Cyclone (2026-12-13, late)

**Decisions:** Charged Slash stays the trash skill (no stance setup). **Cyclone is out** (your call after seeing it: too
tricky to keep clear speed up). The passive tree is **unchanged**. The boss and rare kit gains **Perforate** on the 2H
set, cut from Lv 17 (Act 2) with filler supports in every socket.

**Tree: Overwhelm first, the elemental branch later (decided 2026-12-13).** Flash Storm and Forces of Nature are not
2 points: the path to them is 7 nodes (4 Elemental Attack Damage, Lightning Penetration and the two notables), all
elemental-specific. At Lv 30 that branch is worth +62% to Charged Slash but only about +12% to the Perforate boss kit,
while **Overwhelm** (8 points, 25% damage with two-handed weapons) is generic and lifts Perforate +18% (Charged Slash
-18% against the branch) `[PoB-dev]`. So loadouts 03-05 take the Overwhelm path first (Charged Slash 1.03k / 1.68k /
2.35k instead of 1.26k / 2.05k / 2.84k) and the elemental branch moves to loadout 06 (Lv 46-53), which is point-neutral
because Overwhelm no longer costs points there. At Lv 85 the branch is down to 5 nodes (Flash Storm is gone by 08) and
is worth 10.6% to Charged Slash and 3.3% to the boss kit. Overwhelm is 2H-only and is refunded at the pivot, with the
branch. I also removed the +2% Lightning Resistance / 8% Armour and Evasion filler node next to Saqawal's Hide from every
loadout: it connects nothing, and the freed point went to Melee Damage (02), Elemental Attack Damage (06), Critical
Bleeding Damage (10) or another Armour and Evasion node (07-09, 11).

**Perforate Blood Waves per loadout:** superseded by the review: current numbers and supports are in
[Current plan → Route](#route-one-pob-loadout-per-row) and [Supports by stage](#supports-by-stage-tiers-fillers-and-jewellers-orbs).
The old picks here (Open Wound, Deep Cuts) scored **below no support** in PoB's support search, and the bleed nodes
(Perfectly Placed Knife, Staggering Wounds, Slicing Stance) now sit in Set 1 from loadout 06 instead of waiting for the
pivot. PoB's bleed from Perfectly Placed Knife still looks generous: treat the Lv 85 Perforate number as a ceiling.

**How you get into the stances** (datamine and guide sites, **not yet tested in game**):
- **Blood Stance:** hold Bloodied Blade after it inflicts bleeding: on a **Parried** target (set 2 buckler Parry, your
  loop), or on every target when it **spends a Frenzy Charge**. A 2H sword can't Parry, so the 2H-only route needs a
  Frenzy Charge (Rending Dash kills give one; Blood Rage from about Lv 31–40; Defensive Styles later).
- **Sand Stance:** hold **Sand Scour** after it **Heavy Stuns** an enemy, or after it spends a Frenzy Charge. No Parry
  needed: hit the target until it is Primed (stun bar full), then Sand Scour. It backsteps, which you said breaks
  your flow, so use it on bosses and tough rares only.
- You have to keep the button held after the skill lands. Only **Blood Stance** gives Perforate its Blood Nova; Sand
  Stance gives Sand Disks.

**Perforate by stance at Act 2, 2 supports `[PoB-dev]`** (components added by me; PoB reports each stat set alone):
Ready Stance only (drill, bleed) about **490**, Sand Stance (drill + disks) about **960**, Blood Stance (drill + waves)
about **2,000** (measured on the old tree; Blood Waves alone is now 1,747), against a Charged Slash tap of **1,028** now (1,258 on the old tree). Only Blood Stance beats the tap, which is why the boss kit needs the
Parry opener or a Frenzy Charge.

**Cyclone, checked and rejected `[PoB-dev]` + `[LADDER]`.** After patching its data (it had no weapon flags), plain
Cyclone with the best two physical supports does **514–594** at Lv 30 (Charged Slash 1,258 on the tree of that day, 1,028 now) and **15.5k** at Lv 85
(30.8k). Its Blood-Enhanced version shows 75.7k at Lv 85, but that is a few seconds of burst per channel that PoB
probably over-counts, and Sand-Enhanced is only 7.6k. The ladder says Cyclone is the **most common main skill at
Lv 20–40** (24% of 4,451 Master at Arms, Hour 12 snapshot; Charged Slash 21%, Bloodied Blade 10%, Perforate 5%), 89% on a
2H sword, linked Burgeon I 71%, Rapid Attacks I 49%, Close Combat I 41%, Rage I 34%, Brutality II 23%. But its median
displayed DPS at Lv 35 equals Charged Slash's (700 for both), so its popularity doesn't show it hits harder. PoB also
ran Cyclone on a 1H sword and shield although the skill is tagged "requires both hands": the game may not allow it.
Burgeon I also raised the Intelligence requirement (your Act 2 build has 7).

### Gear: what to look for when a vendor refreshes (2026-12-13)

| Slot | Look for | Why |
|---|---|---|
| **2H sword (Sets 1 and 3)** | Higher physical DPS than yours by about 20% (local % physical, flat physical, attack speed). **Bonus, not required:** flat lightning, +levels to melee skills | Charged Slash converts 75% of physical to lightning, and Perforate's hit and bleed are physical, so physical DPS helps both. The PoB gear has no flat lightning and no +levels (2026-12-14 review) |
| **1H sword (set 2)** | **Sanctuary Sword** (level 10+, Str 11 / Dex 15) or **Mortuary Sword** (level 67+, Str 57 / Dex 78): their implicit is **+1 s Parried duration** `[PoB-dev]`. The weapon's own damage barely matters (Parry hits for about 0.26k) | Parried goes from 2 s to 3 s for the price of a cheap base |
| **Buckler (set 2)** | The highest-evasion Buckler you can wear: Wooden 5, Plated 11, Iron 16, Ridged 22, Spiked 26, Ringed 33, Edged 39, Laminate 45. All need Dex only | 20% block on every Buckler. Parry adds physical damage per 5 shield armour and evasion, so a better base helps a little. A Targe replaces it in Phase 2 |
| **Armour pieces** | Life first, then resistances to 75% by maps; Strength/Dex for the equal Str/Dex your sword gems need; hybrid armour/evasion | Same priorities as the stage table in the Leveling guide |
| **Boots** | Movement speed | Highest quality-of-life item; stance channelling already costs you speed |
| **Gloves and rings** | Life and resistances first; flat lightning to attacks is a **bonus** | Flat lightning only feeds Charged Slash (about +30% with the weapon's +levels); Perforate ignores it |
| **Runes and jewels** | Anything that adds **Parried duration** or **Parried magnitude** (PoB's data has runes with +1 s duration and 30–50% increased magnitude, and jewels with 10–15% increased duration) | Longer Parried is the cheapest way to make Parry count; check which item each rune goes in |

Also: re-check **vendor gems and Jeweller's Orbs** each refresh (the first Lesser is in Act 3).

### Shattering Parry, and what the supports do

- **Shattering Parry** (T1) on Parry: breaks armour whenever Parry inflicts Parried. Fully broken armour (5,684 → 600
  on the config boss) gave **+9.8%** to Perforate's hit and **+12.6%** to Bloodied Blade's explosion hit `[PoB-dev]`.
  **Bleed ignores armour**, so it adds nothing there. Worth it, but it's a +10% on hits, not a game-changer. Armour
  break amount scales with Parry's gem level (range 3 → 5,361 on poe2db), so level the Parry gem.
- **Prolonged Duration I** (T1, 30% more duration): lengthens Parried (and Parry's own duration). Best second support.
- **Vanguard I** (T1): Guard when Parry stuns. Third socket.
- Frenzied Riposte can't be used: it excludes skills that already consume Parried.

### Weapon sets for this plan

| Set | Items | Pinned skills | Mastery |
|---|---|---|---|
| 1 | 2H sword (Phase 2: 1H sword + Targe) | Bloodied Blade, Perforate, Rending Dash (Phase 2: + Engage, Haemorrhage) | Conviction |
| 2 | 1H sword (Sanctuary Sword, then Mortuary Sword: **+1 s Parried** implicit) + **Buckler** (kept in Phase 2) | **Parry** and **Intimidate** (both pinned to Set 2 only) | Determination (+1 s Parried) |
| 3 | the same 2H sword (equip it in Sets 1 and 3) | **Charged Slash, loadouts 03-09** (own tree: elemental branch, plus the 2H chain from 06); dropped at the pivot | Ruin (Pinpoint as spare) |

Parry is gated by the buckler, so the 2H sword alone gets none. Earthrend and Seething Metal are **out of the plan**.

### Filler supports: every socket is filled in PoB (2026-12-12)

Done in all 11 loadouts. A skill gem has 2 support sockets until Jeweller's Orbs raise it; each socket now holds a
valid Tier 1–2 support, and the real support replaces it as it unlocks. PoB's own compatibility test: nothing ignored.

| Skill | Fillers (until the real one unlocks) |
|---|---|
| Charged Slash | Lightning Attunement + **Innervate** (Lv 1–10) → Elemental Armament II; Rapid Attacks I → II, Close Combat I → II |
| Perforate | **Fire Attunement** + Rapid Attacks I → Close Combat I → Heavy Swing; T5s (Pure Brutality, Heft, Close Combat II) from Act 5 |
| Bloodied Blade | Rage I + **Rapid Attacks I** (T1) → Rapid Attacks II (Act 4+), + Defensive Stance (3rd socket), **Rage III** in maps. Same support as Charged Slash: repeats across skills are allowed |
| Intimidate | Tireless + **Magnified Area I** |
| Rending Dash (optional) | Momentum + **Thrill of the Kill I** |
| Parry (from Act 1 end, once you have a buckler) | **Shattering Parry** + **Prolonged Duration I**; + Vanguard I with a spare Lesser Jeweller's (Act 4) |
| Engage, Rending Dash (bleed route) | Momentum + Thrill of the Kill I |
| Sword Slash, spirit gems, Blood of the Arena | no sockets |

**PoB state:** in 03-09 Parry is pinned to Set 2 and doesn't touch the Set 1 / Set 3 numbers. In **10-11 the Parry
group is disabled**: there an enabled Parry stops PoB counting your evasion, which isn't true while you're not
parrying. The group is there so the gems and the in-game planner list it. Full per-stage socket plan:
[Supports by stage](#supports-by-stage-tiers-fillers-and-jewellers-orbs).

### Bleed nodes and a jewel socket (2026-12-12, late) `[PoB-dev]`

**Staggering Wounds** (15% increased Bleeding magnitude, 4 points from the loadout 11 tree) and **Non Lethal** (20%
increased Bleeding duration, +1 point once you hold Staggering Wounds): both together are **+9.1% DPS (20.3k → 22.2k)**,
+18.4% bleed DPS, for 5 points. **Updated 2026-12-14 (review):** Perforate is the boss skill from Act 2, so the bleed
nodes come in **Set 1 from loadout 06** (Perfectly Placed Knife, Staggering Wounds, Slicing Stance; Non Lethal in 07),
paid for by the set points Set 3 needs anyway, and they stay through the pivot.

**Jewel sockets:** at the Lv 16 tree the nearest socket is **7 points** away (node 60735); from the Lv 45 tree (Act 3 end)
**node 36044 is 1 point** off the path, and still is at Lv 85. So keep a jewel in your bag until about Act 3, then take
36044. Loadouts 03, 04 and 06–09 weren't checked. The tool call `tree_path_to` **allocates** the node it reports on
(it is not a preview): use `tree_allocate` with `preview` to look, and `tree_path_to` only to commit.

## What changed on 2026-12-12

From your Lv 12 feedback (Sand Scour's backstep breaks the flow, Charged Slash supports feel weak, mana is fine),
checked in PoB and against poe.ninja and creator guides on day 2:

| Change | Why | Numbers |
|---|---|---|
| **Bloodied Blade replaces Sand Scour** as the Ready Stance button (hold it, then Charged Slash) | It whirls you **forward** with two Strikes; Sand Scour steps you back. 92% of the 5,058 Charged Slash Master at Arms on poe.ninja run it | Lv 12: 98.7 vs 109.7 DPS on its own `[PoB-dev]`; its job is the stance, not the damage |
| **Charged Slash: Lightning Attunement + Innervate** (drop Chain I); **later the same day: Innervate → Elemental Armament II** (see below) | Chain I only adds one chain to the spin projectiles; PoB gives it 0 damage | **+20%** at Lv 12 `[PoB-dev]` |
| Later supports (PoB re-run, late 2026-12-12): **Rapid Attacks I → II** (3rd socket), **Close Combat I → II** (4th), **Elemental Penetration** (5th); Lightning Exposure, Chain II and Ancestral Call dropped | Measured per loadout | **30.8k vs 21.2k (+45%) at Lv 85**, before War Banner (+29% planted) `[PoB-dev]` |
| **Intimidate + Tireless** joins as the boss warcry (T3, Act 2) | 73% of the same ladder use it; Ruin makes warcries Empower one more attack | Not modelled in PoB `[Unknown]` |
| ~~Rending Dash as soon as you have a level-5 uncut gem~~ **optional** (ladder check, below) | Works inside Ready Stance, but most Charged Slash players just dodge roll | – |
| Mana sustain dropped from the plan | You report a flask charge or two is enough | – |
| **Third weapon set confirmed**; plan: same weapon in all three sets, one mastery each | [Weapon sets](#weapon-sets-endgame) | – |
| **Giant's Blood (PoE2's Titan's Grip) exists**: an optional Phase 2 upgrade to 2H sword + Targe | [Titan's Grip](#titans-grip-giants-blood) | +13.9% DPS, −10.7% EHP for 8 points `[PoB-dev]` |
| The bleed pivot now costs damage | Phase 1 rose to 30.8k; Phase 2 stays 20.3k (23.1k with Giant's Blood) | Pivot = 2.2× EHP for −34% DPS |

### Ladder check by level and over time (2026-12-12, evening)

poe.ninja's time machine (Hour 3 / 6 / 12 / 18 / latest) and level filters, for Charged Slash Master at Arms. Full
tables, method and character links: [research/community-1.0-launch.md](research/community-1.0-launch.md#ladder-over-time-and-by-level-poeninja-pulled-2026-12-12-1730-utc).
All numbers are `[LADDER]` (what people equip, not proof it's best). The support ideas were then tested in PoB (late
2026-12-12); where PoB disagreed with the ladder, the verdict says so.

| Our plan | Ladder (Lv 20–35 → 45–64 → 65+ → 80+) | Verdict |
|---|---|---|
| Bloodied Blade as the stance button | 96% → 89% → 87% → 100% | **Confirmed** |
| Lightning Attunement on Charged Slash | 77% → 72% → 73% → 75% | **Confirmed** |
| Innervate as the 2nd support (Lv 12) | 8% → 8% → 7% (20% at Hour 6, then dropped) | **Contradicted.** Players run **Elemental Armament II** from the start (79% → 89% → 95% → 100%). EA II is an unconditional 25% more elemental damage; Innervate only adds damage after a Shock and halves your Shock chance `[PoB data]`. **Applied** below |
| Elemental Armament II, Rapid Attacks II | EA II as above; RA II on Charged Slash 21% → 40% → 58% | Confirmed |
| Elemental Penetration as the 5th support | 3% → 5% → 5% → 17% | Ladder runs **Ancestral Call II** (1% → 10% (+26% Ancestral Call I) → 60% → 100%). **PoB disagrees for single target:** Ancestral Boost on a Strike only adds 2 extra targets, so Ancestral Call I/II add **0** boss DPS; it's a clear support. **Close Combat II** gives +18% on the 4th socket `[PoB-dev]`. Plan: Close Combat, keep Elemental Penetration |
| Intimidate + Tireless | 77% / 61% → 69% / 56% → 64% / 56% | **Confirmed** |
| Rending Dash as the movement skill | 26% → 25% → 14% (82% on Perforate builds) | **Weaker than we said.** Most Charged Slash players just dodge roll. Optional on Charged Slash; still core for Perforate |
| Earthrend + Galvanising Blades + Seething Metal for bosses | Earthrend 18% → 13% → 14%; Seething Metal 5% → 4% → 2% | **Contradicted as a default.** Spirit goes to **War Banner** (22% → 44% → 61% → 75%) plus Herald of Blood or Herald of Ash |
| Bloodied Blade: Rage I, Defensive Stance, Cleaving Stance | Lv 65+: RA II 77%, Rage III 52%, Defensive Stance 32%, Cleaving Stance 22% | Partly. Rage III (T5) replaces Rage I in maps |
| Third weapon set, same weapon in each | Manifold Master 62% → 82% → 92%. Some top characters put a different item (Talisman, buckler) in one set | Can't be checked fully: poe.ninja doesn't show per-set masteries |
| Giant's Blood late, after Vaal Artefacts | 0% at Hour 3 → 2% now; 8% of Charged Slash Lv 65+, 12% of Perforate Lv 65+, 19% of all Lv 80+ | **Earlier than we said.** Duel_WASD (Lv 80) runs it with **Karui Artefacts, no Vaal**: a Regalia Longsword (shows 68 Str / 48 Dex) and a Tower Shield at 171 Str / 118 Dex |
| Bleed pivot to 1H sword + Targe | Perforate Lv 65+: 2H sword 66%, dual sword 15%, sword + shield 7%, 2H sword + shield 3% | **Minority path.** Most bleed players stay 2H. Our pivot is for EHP, and stays optional |
| Perforate: Deep Cuts II, Heft, Open Wound II, Heavy Swing | Ancestral Crescendo 63%, Brutality II 62%, Deep Cuts II 37%, Heft 21%, Heavy Swing 19% | **Superseded 2026-12-14:** PoB's support search put Open Wound and Deep Cuts below no support; Perforate now runs Pure Brutality, Heavy Swing, Heft, Close Combat II, Rapid Attacks II |

**Applied to the leveling guide (2026-12-12, late).** The [Leveling guide](#leveling-guide) and the
[gem table](#gems-per-stage-from-lv-10-2026-12-12-late) now follow the ladder where it disagreed with us. The goal is a
smooth campaign, not top-ladder numbers. Summary:

- **Lv 10+:** Lightning Attunement + Innervate until a **level-2 uncut support** drops, then Innervate → **Elemental
  Armament II** (T2). Innervate leaves the build for good.
- **3rd socket (Act 3):** Rapid Attacks I. **4th (Act 4+):** Rapid Attacks I → II, plus **Close Combat I** (T3).
  **Maps:** Close Combat I → II (T5), and the 5th socket gets **Elemental Penetration** once Flash Storm is refunded.
  (The first text pass had Ancestral Call here; PoB shows it adds no single-target damage. See the PoB re-run.)
- **Spirit:** Herald of Ash at 30, War Banner at 60, then Herald of Blood from Lv 64 (Blood of the Arena feeds it) or
  Seething Metal if you play with Earthrend blades. Herald of Thunder is out (Dex).
- **Earthrend and Rending Dash are optional** in the campaign. Bloodied Blade gets the second Lesser Jeweller's Orb
  (Cleaving Stance).
- **Giant's Blood:** a **Regalia Longsword** base is the cheap way in (low base requirements). Vaal Artefacts isn't
  needed for it. Not a campaign pick.
- **Bleed:** Phase 2 stays optional. If you pivot, test Ancestral Crescendo and Brutality II on Perforate first.
- **Rule check (settled 2026-12-13):** the same support can sit on several skills (never twice on one gem), as top
  characters do with Rapid Attacks II and Ancestral Call II on Charged Slash and Bloodied Blade. The old "one support
  per character" rule is gone. **Rapid Attacks is now on Bloodied Blade too** (see the Parry swap section).
- **PoB status:** done (late 2026-12-12). pob-leveling.txt loadouts 02–09 and both `.build` files now carry these
  gems and Spirit. Results: [PoB loadouts](#pob-loadouts-one-per-milestone-2026-12-12-pob-dev).

**Your unfinished sentence** ("I wonder if there is some ideas here we are not exploring about using the …") got cut
off. Finish it and I'll look into it.

Labels: `[Patch-math]` = arithmetic on patch-note numbers · `[poe2db]` = datamined gem value at the gem level shown,
pre-launch · `[Estimate]` = assumption stated · `[Unknown]` = no data · `VERIFY-1.0` = 0.5 fact not yet confirmed for 1.0.
Patch-note line numbers refer to `builds/poe2/patch-notes/1.0.0/patch-notes-full.md`.

## TL;DR

- **Playstyle:** two-handed sword. Tap **Charged Slash** to Shock, and hold **Bloodied Blade** (it whirls you forward)
  to enter Ready Stance; the next Charged Slash becomes a spin that throws **5 chaining lightning projectiles**. On
  bosses, shout **Intimidate** and plant **War Banner**. Dodge roll to move (**Rending Dash** and **Earthrend** blades
  are optional extras).
- **Strengths:** Tier 1 main skill (works from level 1) · clear that reaches off-screen through chains · the stance
  combo moves you forward · Master at Arms gives a free Weapon Mastery per set (three sets) from trial 1 (Ruin: Strikes
  deal Splash Damage), then life/defence nodes and a bleed engine (Blood of the Arena) for the endgame.
- **Weaknesses:** mana per second is far above regen at high levels (you report flasks cover it; see
  [Mana](#mana-the-real-problem-found-by-pob)) · needs a short hold for the spin (Ready Stance) · swords "feel rough"
  for some creators on day 1 without a good weapon · Phase 2's 2H payoff (Haemorrhage rupture) can't be checked in PoB.
- **Numbers at Lv 85 `[PoB-dev]`, baseline rare gear (life, res, attributes, weapon phys; no +levels, no flat
  lightning), Standard Boss Lv 83** (loadouts 09 and 11, after the 2026-12-14 review):
  | | Boss skill DPS | Clear skill | Life | EHP | Block |
  |---|---|---|---|---|---|
  | Phase 1 (2H in Sets 1 and 3) | Perforate Blood Waves **39.2k** (23.5k hit + 15.7k bleed), 53.0k on target gear | Charged Slash tap 15.9k | 2,586 | 27.9k | 0% |
  | Phase 2 (1H + Targe in Set 1) | Perforate Blood Waves **35.6k** (22.3k hit + 13.4k bleed), 45.9k on target gear | Perforate / Bloodied Blade | 2,555 | **52.3k** | 38% |

  Without Parried, Intimidate or a planted War Banner (+28.8% on the old Lv 85 tree). At Lv 85 the pivot keeps 91% of the boss
  damage (56% right at the Lv 75 pivot) and almost doubles EHP. Pivot if you die, not to kill faster.
- **Budget:** day-1 trade league with zero currency: yes. Every core gem is Tier 1–5; no unique is required at any
  stage. SSF: also fine (nothing trade-dependent).
- **Leveling difficulty:** easy–medium. Easy from Act 1 (plain Charged Slash is fine); the two-button stance combo
  takes ~10 minutes to get used to.
- **Weapon sets (per phase, review 2026-12-14):** Phase 1: **Set 1 = 2H sword** with the bleed nodes (Perforate,
  Bloodied Blade), **Set 2 = 1H sword + Buckler** (Parry, Intimidate), **Set 3 = the same 2H** with the 2H chain and
  elemental branch (Charged Slash) through loadout 09. Phase 2: Set 1 = 1H sword + Targe with the same bleed nodes,
  Set 2 unchanged, Set 3 dropped. See [Current plan](#current-plan-full-review-2026-12-14).

## Viability verdict

| Horizon | Verdict | Confidence | Why |
|---|---|---|---|
| Leveling (Acts 1–6) | **Good** | `[PoB-dev]` at Lv 6, `[Estimate]` after | Sword Slash carries Lv 1–~8 (the plain Charged Slash tap is 0.65× Sword Slash until Innervate + Shock); then T1 gem, chaining projectiles, Blind + backstep defence |
| Early maps | **Good** | `[PoB-dev]` | Lv 75 on baseline rares: Perforate 34.7k, Charged Slash tap 10.3k, 21.7k EHP; Lv 85: 39.2k / 15.9k / 27.9k (banner not planted) |
| Endgame ceiling | **Good; Phase 2 is as strong and far safer** | `[PoB-dev]` | Phase 1 Perforate 39.2k / 27.9k EHP vs sword and board Perforate 35.6k / 52.3k (Lv 85). Target gear (+levels, flat lightning) adds 29-35% to Perforate on top. The 2H Haemorrhage payoff stays unproven |

Alternatives considered (full table in theorycraft.md): **Knight** (all nodes known: Lead the Crusade ×1.15 vs a lone
boss from trial 1, Squire at Lv 64; the stronger campaign start, but nothing for bleed; see
[Knight fallback](#knight-fallback)). Cyclone and Worldcutter were excluded: they are channelled main skills.

## Key mechanics

How it deals damage:
1. **Charged Slash** `[poe2db, gem 13]`: the plain slash deals 144% attack damage (65% at gem 1 → 203% at gem 20
   `[PoB data]`), converts 75% phys to lightning and has 325% more chance to Shock. From **Ready Stance** it becomes a spin (133% at 60% attack speed) that fires **5
   projectiles at 129%, each chaining 3 times**, with 100% phys→lightning. It also "Charges Buried Blades on Hit".
2. **Ready Stance**: hold a Ready-capable skill after it fires (here **Bloodied Blade**, which whirls you forward; Sand
   Scour also works but steps you back) to stay in stance. Cliptis reports that **releasing** it still leaves a short
   Ready Stance window for the next skill, so you don't have to stand still `[creator, 2026-12-12]`. The next sword
   skill gets its stronger version and ends the stance. Warcries and Marks don't end it, and **Rending Dash** can be
   used in Ready Stance without breaking it `[poe2db]`.
3. **Earthrend** `[poe2db, gem 13]`: a fissure that leaves a Buried Blade (66%; 8s, max 10). From Ready Stance it leaves
   a row of blades along the fissure. Blades hit by chaining lightning become **charged** and zap 28% lightning every
   0.6s in 3.5 m, up to 3 targets.
4. **Seething Metal** (Spirit, 30) `[poe2db]`: every 2s a Buried Blade in your Presence becomes a floating sword (max 6).
   Using a skill **from Ready Stance** launches them. Each sword hits for 80% (gem 1) → 327% (gem 20), max swords 6 → 9
   `[PoB data]`; at Lv 85 the swords are worth **12.1k DPS** on their own `[PoB-dev]` (not seen on poe.ninja's top Spirit picks; test it against War Banner).
5. **Innervate** (L1326): 25% of damage gained as extra Lightning for 5s after you Shock, with **50% less chance to
   Shock** `[PoB data]`. Used only until a level-2 uncut support drops (Lv ~10–20); **Elemental Armament II** (25% more
   elemental damage, no condition `[PoB data]`) replaces it. 2026-12-12.
6. **Master at Arms, Manifold Master**: a free Weapon Mastery per weapon set. **Ruin** = "Strikes deal Splash
   Damage" (Charged Slash, Sand Scour and Engage are Strikes) `[ascendancy text]`. It also gives 20% reduced attribute
   requirements on **weapons** (not gems: the 86/86 Str/Dex at gem 20 still comes from the tree and gear).
7. **Lightning Exposure** (support, T4): Exposure is now −30% res (L570, was −20%).

How it survives:
1. Sand Scour (optional since 2026-12-12): backstep + **Blind** + Heavy Stun on Primed targets + interrupts your own
   animation `[poe2db]`. Keep it on a spare key for bosses if you like the panic button.
2. **Defensive Stance** on Bloodied Blade: Guard whenever you enter Ready Stance `[PoB data]` (32% of Bloodied Blade
   users on poe.ninja run it). (Vanguard I/II give Guard on Stun but only support **Shield** skills.)
3. Life + Str/Dex armour/evasion hybrid gear; 25% stun threshold from Venom Crypts; Kaimana's 30% global defences
   (`VERIFY-1.0`).
4. **Traditions of Combat → Karui Artefacts** (3rd trial): +200 maximum Life, and Guard equal to 100% of a mana
   flask's recovery for 4s `[ascendancy text]`.
5. **Defensive Styles → Bait and Switch** (4th trial): deflect the next Hit if you haven't Deflected Recently, plus a
   Frenzy Charge `[ascendancy text]`. (The three options are named Restraint, Abundance and Bait and Switch in the PoB
   data.)
6. 1.0 flasks: life recovery ×2, charge regen ×2.5; up to 6 charm slots (L572).

---

## Boss routine and early-game risks (added 2026-12-10)

Goal: skip boss mechanics. Prime the stun bar, Heavy Stun the boss, then burst it while it can't act. A Heavy Stunned
enemy can't act and counts as Immobilised for "multiple seconds"; re-stunning is harder for a short time afterwards
`[poe2db Stun, 2026-12-10]`. Primed thresholds: Normal 40%, Magic 50%, Rare 60%, **Unique and bosses 70%**.

**Routine (2026-12-12, late):** (1) **Intimidate** (from Act 2) and **War Banner** once Glory is full (from Act 2–3)
→ (2) Charged Slash taps to Shock → (3) hold **Bloodied Blade** into Ready Stance, release into the **Charged Slash
spin** → (4) plain slash spam, repeat (3) when the boss is in reach. With Earthrend (optional), fire it from Ready
Stance before the spin so the lightning charges the blades. Dodge-roll the one big attack, don't learn the fight. Act 1 boss tip from Cliptis: stack cold res toward 75%
for it, even at the cost of damage gear.

**Why not the Bear Talisman:** the community routine is Maul (Rage) → prime → Boneshatter → normal attacks. Rage is 1%
more attack damage per Rage, max 30 (Talismans +7–10), decaying 1 per 0.2 s `[poe2db Rage]`. For this build the Talisman
costs a weapon slot and the swap back to the sword may outlast the 4 s decay pause `[Unknown]`. Rage on a sword is
also possible without the bear: Rage I/II/III supports and the Bestial Rage passive give Rage on melee hit. Test one
on the Act 1 boss; don't plan around it. **Fallback if bosses stay slow:** a Druid-style Talisman set is the cheese.

### Early-level risks (Lv 1–15), ranked by how likely they hurt

1. **Obsolete since 2026-12-12 (Sand Scour is out of the plan); kept for reference.** **Priming speed is unproven**. Sand Scour only finishes; something else must fill the bar to 70%. Physical gives 50%
   more Heavy Stun buildup `[poe2db]` and Charged Slash converts 75% of it to lightning, so it may prime *slower* than a
   plain physical hit. `[Unknown]` whether buildup counts before or after conversion. Swords also have no stun-focused
   skill like the mace Boneshatter `[Estimate]`. **Test on the first unique:** count taps to Prime. If it is more than
   ~8, add the Stun support (numbers not found) or tap Sword Slash (pure physical) to prime, then Sand Scour.
2. **Resolved by PoB (2026-12-11): the plain Charged Slash tap is weaker than free Sword Slash early.** The tap's
   multiplier is always 0.65× Sword Slash's (65% vs 100% at gem 1, 203% vs 312% at gem 20 `[PoB data]`). At Lv 6, gem
   3, Corroded Longsword `[PoB-dev]`: Sword Slash **15.7 DPS** (18.8 vs Shocked) for 0 mana; Charged Slash tap 14.1
   (17.0 vs Shocked) for 6 mana; tap + Shock + Innervate **21.7**. Sand Scour 11.6, Bloodied Blade 10.4, spin 7.4 (each
   projectile 11.6). **So: use Sword Slash until you have Innervate on Charged Slash**, then switch. The tap's value is
   the Shock and the stance combo, not raw damage.
3. **Mana.** Level-1 costs `[PoB data]`: Charged Slash 4, Sand Scour 8, Earthrend 5; a Lv 6 Duelist has 71 mana. Fine
   early. It gets worse with levels and supports: at Lv 85 the tap costs 61 mana (see
   [Mana](#mana-the-real-problem-found-by-pob)). Take mana flask nodes, and keep Sword Slash on a key as the 0-mana
   fallback.
4. **Stance fiddliness at Lv 1–6.** The spin needs a Bloodied Blade hold (or a release and a quick follow-up). If it
   feels slow at Lv 1–6, plain taps are the plan.
5. **Gem level gates.** Earthrend needs an uncut gem of level 3+, Rending Dash 5+, Seething Metal 4+ (guide tier rule,
   `VERIFY-1.0`). Until then the boss plan is taps + Bloodied Blade spins.

**Day-1 checks that decide this** (add results here): taps to Prime a unique, whether Sword Slash primes faster, mana
over a pack, Charged Slash level-1 damage vs Sword Slash, and whether a Rage I support is worth the slot.

---

## Leveling guide

General rules for the whole campaign:
- **Weapon rule:** check every vendor in every town. Swap to a 2H sword when its physical DPS (shown on the item) is
  **~20% higher** than yours `[Estimate rule of thumb]`, or when it has flat lightning damage and similar pDPS. Local
  "% increased Physical Damage" on the weapon always counts. Whether *global* % phys affects the converted lightning
  is `[Unknown]`, so don't path for global phys nodes.
- **Gem tiers:** skills come in tiers 1/3/5/…/13 and an Uncut Skill Gem of level N cuts any tier ≤ N, starting at level
  N (several 1.0 guide sites, 2026-12-14; one undated snippet said 2N−1; nothing official, `VERIFY-1.0` in the Gemcutting window). Tiers `[poe2db]`:
  Charged Slash T1, Sand Scour T1, Engage T1, Bloodied Blade T1, Earthrend T3, Rending Dash T5, Seething Metal
  (Spirit) T4, Herald of Blood (Spirit) T4. Haemorrhage is **T3** `[PoB data]`. Support tiers `[PoB data]`: Innervate,
  Chain I, Rapid Attacks I, Magnified Area I, Galvanising Blades I, Thrill of the Kill I, Shattering Parry,
  Open Wound T1 · Momentum, Stun I, Elemental Penetration T2 · Galvanising Blades II, Thrill of the Kill II T3 ·
  Lightning Exposure T4 · Blade Plunge T5, Blade Conduit T9, Rain of Steel T13. Added 2026-12-12 `[PoB data]`:
  Lightning Attunement T1, Rage I T1, Tireless T1, Elemental Armament II T2, Defensive Stance T2, Cleaving Stance T3,
  Rapid Attacks II T4; skills Intimidate T3, Infernal Cry T3. Full per-level tables:
  [research/pob-gem-data-1.0.md](research/pob-gem-data-1.0.md).
- **Support sockets:** every skill gem has **2 support sockets** until you use a Jeweller's Orb on it (Lesser → 3,
  Greater → 4, Perfect → 5 `[poe2db]`). The first Lesser is a guaranteed drop at Orok Camp in Act 3 (`VERIFY-1.0`), so
  plan for 2 supports per skill until then. Orb order (review 2026-12-14): Lesser #1 → Charged Slash, #2 → Perforate,
  #3 → Bloodied Blade; Greater #1 → Perforate, #2 → Charged Slash; Perfect #1 → Perforate, #2 → Charged Slash. Spare Lessers: Parry
  (Vanguard I), then Intimidate.
- **Check every support fits its skill.** A support's description says what it supports ("Supports Shield Skills",
  "Supports Strikes", …). PoB shows an invalid support without complaint and simply ignores it.
- **Gemcutter's Prism:** none until maps, then Charged Slash.
- **Hooded One reshaping (L887):** if you cut a gem you no longer want, reshape it into an uncut gem of the same level
  for gold. Use this for the Earthrend/Rending Dash upgrades and for a bleed pivot.
- **Attributes:** sword gems need equal Str and Dex (51/51 at gem 13, 86/86 at gem 20 `[poe2db]`). Take +Str/+Dex small
  nodes on your path whenever a gem level-up is blocked.
- **Supports repeat across skills** (user-confirmed 2026-12-13): the same support can go on several skills, never twice on one gem. Rapid Attacks sits on both Charged Slash and Bloodied Blade.
  `[VERIFY-1.0]` One guide site says regular supports can be reused on several skills since 0.3, and only lineage and
  Spirit supports are unique. Check the gem panel on launch. If reuse is allowed, put Elemental Penetration and
  Lightning Exposure on Earthrend too ([research](research/stances-and-supports-1.0.md)).
- **League mechanic:** the Varric supply caches (L22) are optional XP/loot. Grab the ones on your path; don't detour.

### PoB loadouts: one per milestone (2026-12-12) `[PoB-dev]`

[pob-leveling.txt](pob-leveling.txt) is **one PoB build with 11 loadouts**. Pick a loadout in PoB's loadout dropdown
and the tree, gear, gems and config all switch together. Level is on Auto, so each loadout shows its own level.
Config per loadout: Standard Boss at the zone level, that act's resistance penalty (Act 1: 0, Act 2: −10, Act 3: −20,
Act 4: −30, Act 6: −50, maps: −60 `[PoB data]`), and for Phase 1 the enemy counted as Shocked.

**In game:** the same route is in the game's own Build Planner (see [In-game Build Planner](#in-game-build-planner)).

> **PoB re-run done (2026-12-12, late).** Loadouts 02–09 now hold the gems and Spirit from
> [Gems per stage from Lv 10](#gems-per-stage-from-lv-10-2026-12-12-late). Trees, gear, ascendancy and config are
> unchanged; 01, 10 and 11 are unchanged. The support check passes for all 11 loadouts (2 supports until Act 3, then
> 3/4/5). Earthrend was taken out of 02–09 (optional now); Seething Metal was replaced by Herald of Ash, War Banner and
> (from 07) Herald of Blood. The DPS column below is the new set. "Was" is the earlier set with Innervate's
> "killed a Shocked enemy recently" condition **on** (always up), which flattered it; the number with that
> condition off is given where it matters. What the re-run changed in the plan:
> - **Ancestral Call is out.** In PoB, an Ancestrally Boosted Strike gets 2 extra targets and nothing else, so Ancestral
>   Call I and II add **0** single-target DPS (Lv 45, 53 and 85 `[PoB-dev]`). The 4th socket is **Close Combat I** (T3,
>   +12% at Lv 53), then **Close Combat II** (T5, +18%) `[PoB-dev]`.
> - **Elemental Armament II beats Innervate** even with Innervate always on: 314 vs 311 at Lv 16, and vs 260 with the
>   condition off (+21%) `[PoB-dev]`.
> - **Rapid Attacks I as the 3rd support:** 2,837 vs Innervate 2,509 (condition off, +13%) or 3,056 (always on) at
>   Lv 45 `[PoB-dev]`. Bosses don't keep Innervate up, packs do; Rapid Attacks wins where it matters.
> - **Elemental Penetration stays 5th** from Lv 66: Lv 85 with LA, EA II, RA II, CC II, EP = **30.8k**, vs 26.0k for the
>   old set with Innervate off (+18.5%) `[PoB-dev]`. Lightning Exposure, Rageforged II and Ancestral Call II in that
>   slot add 0. Elemental Focus would add +4% but stops Shock, so no.
> - **War Banner planted: +28.8%** on the Lv 85 tree (26.0k → 33.5k with the old supports) `[PoB-dev]`. Herald of Ash,
>   Herald of Blood and an unplanted banner add 0 to the tap (clear-only).
> - **Rage III** on Bloodied Blade: +8% to its own DPS through attack speed (1.59 → 1.72 /s) `[PoB-dev]`.
> - **Perforate (10–11) unchanged.** Ancestral Crescendo and Brutality II add 0 in PoB; our Deep Cuts II, Heft, Open
>   Wound II, Heavy Swing (20.3k) beat every ladder-style mix tested (best 20.0k) `[PoB-dev]`.

How the trees were made: each loadout starts from the previous one. A greedy search adds the notable with the most
%DPS + 2×%EHP per point. Then up to 4 rounds of **refund and re-spend**: it drops the branch that is worth least now,
spends the points again, and keeps the change only if the build improves. The refunds below come from that search, not
from a rule of thumb. Gear in loadouts 01–08 is **example** level-appropriate rare gear (what PoB assumes you wear);
09 and 11 use the reference endgame gear.

**The per-loadout route table (allocate, refund, ascendancy, DPS, EHP, res) now lives in
[Current plan → Route](#route-one-pob-loadout-per-row)** (re-measured 2026-12-14 with the reviewed sets and supports;
baseline and target gear). Loadouts 01-02 are unchanged: Armed to the Teeth → Saqawal's Talon → Saqawal's Hide → Guts and
Glory by Lv 12 (Charged Slash 143, 433 life, 1.1k EHP, res 30/35/35), Heavy Weaponry by Lv 16 (330, 597 life, 1.6k
EHP, 36/38/36).

#### Gems per stage from Lv 10 (2026-12-12, late)

This is the plan to play. It replaces the earlier table (Innervate kept to the end, Earthrend as the default boss
skill, Seething Metal Spirit). Labels: `[PoB-dev]` measured, `[LADDER]` poe.ninja usage in that level bracket (Charged
Slash Master at Arms, 2026-12-12), `[Unknown]` not measured.

**Superseded by [Current plan → Supports by stage](#supports-by-stage-tiers-fillers-and-jewellers-orbs)** (tiers,
area levels, fillers, Jeweller's Orb order, Perforate included). The reasons below for the Charged Slash picks still
hold.

**Why each change:**
- **Elemental Armament II over Innervate.** EA II is 25% more elemental damage with no condition; Innervate is 25%
  of damage as extra lightning only after a Shock, and it **halves your Shock chance** `[PoB data]`. PoB's Lv 12 test
  had the enemy permanently Shocked and Innervate always on (119.6 vs 115.6 DPS alone `[PoB-dev]`), which flatters
  Innervate. 79% of Lv 20–35 Charged Slash players already run EA II, 8% Innervate `[LADDER]`; at Hour 6 of the league
  it was already 85% vs 20%. PoB re-run: EA II wins even with Innervate always on (314 vs 311 at Lv 16) `[PoB-dev]`.
- **When a level-2 uncut support is realistic:** EA II is a Tier 2 support `[PoB data]`. The exact uncut-support drop
  levels are `[Unknown]`; the ladder says most players have it by Lv 20, and the Hour 6 snapshot shows it on almost
  everyone that early `[LADDER]`. Expect it in late Act 1 or early Act 2 `[Estimate]`. Until then keep Innervate.
- **Rapid Attacks I as the 3rd support** (61% at Lv 20–35 `[LADDER]`): attack speed makes the campaign feel faster
  and doesn't depend on Shock. PoB at Lv 45: +13% over Innervate when the Shock-kill condition is off (bosses), −7%
  when it is always on (packs) `[PoB-dev]`.
- **Close Combat, not Ancestral Call.** Ancestral Call (every 3 s the next Strike is Ancestrally Boosted) is what the
  ladder runs (26% I at Lv 45–64, 60% II at Lv 65+ `[LADDER]`), but in PoB a boosted Strike only hits 2 extra targets:
  0 single-target DPS `[PoB-dev]`. Close Combat I (T3) gives +12% at Lv 53 and Close Combat II (T5) +18% at Lv 53–85
  `[PoB-dev]`; its bonus falls off with distance, so stand close for the tap. If packs feel slow in maps, Ancestral
  Call II is a fair swap for Close Combat II (clear over boss damage).
- **Elemental Penetration last.** It adds nothing while Flash Storm and Forces of Nature already take the enemy's
  lightning res to 0 (Lv 45–65 `[PoB-dev]`), and adds damage once Flash Storm is refunded in maps (with Close Combat
  II: 30.8k at Lv 85 `[PoB-dev]`).
- **Spirit.** Herald of Ash (30): enemies you overkill explode and Ignite nearby enemies `[PoB data]`, so packs chain.
  War Banner (30): build Glory by attacking, then place a banner for attack damage, attack speed and accuracy
  `[PoB data]`, the boss buff. War Banner use climbs 22% → 44% → 61% with level; Herald of Ash is 44% at Lv 20–64
  `[LADDER]`. Herald of Blood needs kills with Blood Loss, so it waits for Blood of the Arena (Lv 64). Seething Metal
  only pays when Earthrend blades are down (2–5% use `[LADDER]`). PoB: a **planted** War Banner adds +28.8% at Lv 85;
  the Heralds add 0 to the boss number (clear only) `[PoB-dev]`. Banner uptime in real fights is `[Unknown]`.
- **Optional skills.** Rending Dash (26% at Lv 20–35, 14% at 65+ on Charged Slash `[LADDER]`) and Earthrend (13–18%)
  are extras, not core. Take Rending Dash if you like a gap-closer (usable in Ready Stance); skip both if you'd rather
  keep the bar simple.

**Support rules this table follows (2026-12-12):**
- **Sockets:** a cut skill gem has **2 support sockets**. **Lesser Jeweller's Orb** sets it to 3 (drops from area level
  25; one guaranteed at **Orok Camp, Act 3** per Game8, `VERIFY-1.0`), **Greater** to 4 (drop level 45), **Perfect** to
  5 (drop level 65) `[poe2db]`. Each orb *sets* the count, so a Perfect can take a 2-socket gem straight to 5. Plan
  for **2 supports on every skill until Act 3**.
- **Compatibility:** each support lists the skill types it can support. **Vanguard I/II only support Shield skills**,
  so they never worked on Sand Scour (an earlier version of this guide had them there). PoB accepts an invalid support
  silently. The loadouts were checked with PoB's own support-vs-skill test (re-run 2026-12-12: no invalid support in
  any loadout). **Defensive Stance** (T2: Guard when you enter Ready Stance) now sits on Bloodied Blade.

**Early picks that get refunded, and why:**
- **Prolonged Assault** (16% attack damage, 16% skill duration) carries Act 2, then gives way to **Untouchable** (15%
  armour, 10% block, +5 Str/Dex) at the end of Act 3, when the search values defence more. It comes **back** at Lv 85
  with the spare points. If you'd rather not respec it twice, keep it and skip Untouchable until maps.
- **Flash Storm** (30% Shock chance, 15% lightning penetration) comes in at loadout 03 in Set 3 (Charged Slash's set, paid with the set points freed on 2026-12-14), carries Acts 2–6 and goes in early maps for
  **Crushing Judgement** (25% attack area damage) once Elemental Penetration is socketed.
- **The pivot (loadout 10)** refunds nothing in the regular tree or Set 1 (review 2026-12-14): Set 3 (2H chain,
  Colossal Weapon, elemental branch) is simply dropped. Loadout 11 then adds Swift Blocking, Combatant (shared) and
  Coated Arms. Respec cost: one ascendancy choice (Karui → Vaal), `[Unknown]` gold.
- **Resistance notables (superseded 2026-12-15):** Saqawal's Talon/Hide stay; Brinerot Ferocity, Mutewind Agility and
  Path of the Renegade are no longer taken and Redblade Discipline waits until 09. Fix resistances with gear. The
  paragraph below is the 2026-12-14 reasoning. Saqawal's Talon/Hide, Brinerot Ferocity, Mutewind Agility and Redblade Discipline were
  taken for their res early (Acts 1–3 have no res gear to speak of). The search keeps them at Lv 85 even though the
  endgame gear overcaps fire/cold/lightning by ~30–56%, because their other half still counts: +30% armour against
  lightning/cold/fire, 25% armour and evasion. If you want points back in maps, these are the first to re-test.

**What it costs compared with a tree built only for Lv 85:** carrying the early picks forward gave Phase 1 at Lv 85
**21.2k DPS / 27.9k EHP** (old supports and gear), against 25.7k / 26.6k for a one-shot tree built at Lv 85 (old
setup, not re-run). Phase 2 was 20.3k / 60.3k vs 24.9k / 50.5k. So a full respec toward damage in maps is worth
roughly 15–20% DPS, at the cost of EHP (measured before the 2026-12-14 review; the ratio is what matters).

### Stage S0: Level 1 → first uncut gems (Lv ~1–4)

**Skills:** your starting sword skill is **Bloodied Blade** (devs at the ExileCon livestream, per poecaddy
2026-11-30). **Sword Slash** is the sword's default attack: 100% at level 1, 312% at level 20 `[poe2db]`, 0 mana.
**It is your main attack until Innervate** (PoB: it out-damages the plain Charged Slash tap, see risk 2). Cut the
**first Uncut Skill Gem into Charged Slash** (for Shock and the stance combo). Bloodied Blade is already your stance
button: hold it to enter Ready Stance (2026-12-12: Sand Scour is no longer needed).
**Weapon:** the starting sword. **Passives:** the first 3 points go to the nearest attack-damage / melee-damage small
nodes from the Duelist start (it shares the start area with the Mercenary, L862).
**First supports:** **Lightning Attunement** and **Innervate** (both T1) on Charged Slash, then **Rage I** (T1) on
Bloodied Blade.

### Stage S1: Act 1 (→ Lv ~15)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | **Charged Slash** | **Lightning Attunement** (T1) + **Innervate** (T1) (2 sockets) → swap Innervate for **Elemental Armament II** (T2) as soon as a level-2 uncut support drops | LA + Innervate is +20% over the old Innervate + Chain I `[PoB-dev]`. EA II is the long-term 2nd support (79% of Lv 20–35 `[LADDER]`) |
| Stance | **Bloodied Blade** (starting gem) | **Rage I** + **Rapid Attacks I** (T1) | Whirls you forward; hold → Ready Stance → press Charged Slash. Releasing early still leaves a short window (Cliptis) |
| Boss (optional) | Earthrend (uncut level 3+) | Magnified Area I (T1) | Only if you like the blades; spend early level-3 uncut gems on Intimidate first (Act 2) |
| Movement | Dodge roll. **Rending Dash** (uncut level 5+) is optional | – | 5 s cooldown, usable inside Ready Stance. p4wnyhof got a T5 gem at The Executioner (end of Act 1) |

**Combo to learn:** `Bloodied Blade (hold) → Charged Slash` for packs, walking forward into the next pack;
`Bloodied Blade (hold) → Charged Slash spin → plain slash spam`, repeated, on bosses. If
stunned out of the hold, release and press again (L599).

**Passive tree** (loadouts **01** and **02**): **Armed to the Teeth** first (15% melee damage, 15% area with a 2H),
then **Saqawal's Talon** and **Saqawal's Hide** (+5% cold / +5% lightning res, 25% armour and evasion each), then
**Guts and Glory** (15% attack damage, +5 Str/Dex) by Lv 12. **Heavy Weaponry** (15% melee damage, +15 Str) by the end
of Act 1. Take +Str/+Dex small nodes when a gem level is blocked.
Avoid crit nodes (L874: crit chance was removed from the tree; what's left is conditional) and bleed nodes (no bleed
sources remain, L875).

**Gear priorities:** 2H sword (vendor rule above) · life on every armour piece · any resistances · boots with movement
speed as soon as one drops or is sold (top quality-of-life item).
**Runes:** a damage rune (flat lightning or physical) in the weapon if it has a socket; resistance runes in armour.
**Charms:** a freeze-removal charm and a stun-related charm when they drop (0.5 names Thawing / Stone Charm, verify).
**Spirit (+30 at Freythorn, Act 1 `[PoB data]`, VERIFY-1.0):** cut a level-4+ Uncut Spirit Gem into **Herald of Ash**
(T4, 30 Spirit): overkills explode and Ignite the pack. (Seething Metal only if you run Earthrend.)
**Campaign rewards:** Crowbell (+2 pts), Una's Lute (+2 pts), Candlemass (+20 life), Beira (+10% cold res); all
`VERIFY-1.0`. These are cheap and permanent; always do them.
**Safety check before the Act 1 boss:** life **400+** `[Estimate: 0.5 melee norm]` · res: no requirement · Charged Slash
with 2+ supports · a weapon upgrade within the last ~5 levels.
**Boss tips (Count Geonor, 0.5 name):** dodge-roll his melee combos, then hold Bloodied Blade and spin. Creators found this boss hard: get cold res toward 75% for it. Dodge-roll the big area hits; don't try to hold the stance through them.

### Stage S2: Act 2 + first ascendancy (→ Lv ~28)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | Charged Slash | Lightning Attunement + **Elemental Armament II** | Still 2 sockets. If no level-2 uncut support has dropped yet, keep Innervate until one does |
| Stance | Bloodied Blade | Rage I + Rapid Attacks I | |
| Boss buff | **Intimidate** (T3 warcry, uncut level 3+) | **Tireless** (T1) | Empowers your next melee attacks to trigger a shockwave; Ruin makes it Empower one more. 77% of Lv 20–35 Charged Slash Master at Arms run it `[LADDER]`. Not modelled in PoB |
| Boss payoff (new 2026-12-13) | **Perforate** (tier 5: any uncut skill gem of level 5+, Act 2) | **Fire Attunement** (T1, filler) + Concentrated Area | Fire it from Blood Stance (Parry → Bloodied Blade, or a Frenzy Charge). PoB: 1,950 vs a Charged Slash tap 890 at Lv 30 (baseline gear). Supports per stage: [Supports by stage](#supports-by-stage-tiers-fillers-and-jewellers-orbs) |
| Boss (optional) | Earthrend | Magnified Area I → Thrill of the Kill I (T1; II is T3) | |
| Movement (optional) | Rending Dash (uncut level 5+) | Momentum (T2) if spare | Usable inside Ready Stance |
| Spirit 30 | Herald of Ash | – | Clear |
| Spirit +30 (Azak Bog `[PoB data]`, VERIFY-1.0) | **War Banner** (T4) | – | Boss buff: attack damage, attack speed, accuracy |

**Passive tree** (loadout **03**): **Prolonged Assault** (16% attack damage, 16% skill duration) and **Careful
Consideration** (100% evasion if not hit recently) in the shared tree, but by Lv 30 your regular points run out
first: take Careful Consideration, Saqawal's Hide/Talon and 2 Armour and Evasion **in every set** (14 set points per
set at the end of Act 2). Set-only: Set 1 **Overwhelm** + Melee Damage (Perforate), Set 2 **Combatant**,
**Grandstanding** and **Full Counter** (Parry, Intimidate), Set 3 **Forces of Nature** branch + **Flash Storm**
(Charged Slash); see [Weapon set points per loadout](#weapon-set-points-per-loadout-two-pools).
**Gear priorities:** fire res and lightning res to ~30% each by the end of Act 2 `[Estimate]` · a 2H sword with flat
lightning or high pDPS · Transmute/Augment a good 2H sword base, Regal it if it gets 2 damage mods.
**Campaign choices:** Kabala (+2 pts), Final Letter (+2 pts), Sisters of Garukhan (+10% lightning res) `VERIFY-1.0`.
**Valley of the Titans:** take **charm charges + charm slot** (`VERIFY-1.0`); this build uses charms as its
ailment answer.
**Trial: Trial of the Sekhemas (floor 1) in Act 2.** Why: your clear is projectile-based (good for its timed rooms),
you have no Ward/ES, so the 1.0 Ward→Honour change (L571) doesn't affect you, and **Rattlecage drops an Uncut Spirit
Gem on first kill** (L1644). If you lose too much Honour, skip it and do the Trial of Chaos in Act 3 instead.
**Ascendancy points 1–2: small node 2 → Manifold Master.** Every Master at Arms node costs 1 point (tree graph in
the [transcription](../../../../patch-notes/1.0.0/new-ascendancies.md#duelist--master-at-arms)). Manifold Master works
immediately:
- **A third weapon set (confirmed 2026-12-12)** and a free Weapon Mastery **per set**: Set 1 **Conviction** (2H sword:
  Bloodied Blade, Perforate), Set 2 **Determination** (1H sword + Buckler: Parry, Intimidate), Set 3 **Ruin** (lock the
  same 2H sword into Set 3; pin **Charged Slash** there for clear). Pin each skill to its set in the skill's info panel.
  The Readied Spin (hold Bloodied Blade on Set 1 → Charged Slash on Set 3) crosses sets; Q19 is answered (the stance
  survives the swap), so no second pin is needed.
- 20% reduced attribute requirements on martial weapons (PoB doesn't apply this; check requirements in game).
- 6 passive points become weapon set points (in each set). Spend Set 3's on the elemental branch (Forces of Nature,
  Lightning Penetration, Elemental Attack Damage nodes, then **Flash Storm**: +9% Charged Slash on its own
  `[PoB-dev]`).
Skip **Lessons in War** (its three skills need Lv 64 and it costs 5 points for a full row).
**Safety check before the Act 2 boss:** life **800+** `[Estimate]` · fire/lightning res 30%+ `[Estimate]` · a
movement-speed boot.
**Boss tips (Jamanra, 0.5 name):** kill adds first if he summons any; Ruin's splash cleans them up while you hit him.
Place War Banner once Glory is full; roll out of ground effects.

### Stage S3: Act 3 (→ Lv ~40)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | Charged Slash | Lightning Attunement → Elemental Armament II → **Rapid Attacks I** (T1) | 3rd socket: first **Lesser Jeweller's** (Orok Camp). 61% of Lv 20–35 `[LADDER]`; +13% over Innervate on a boss at Lv 45 `[PoB-dev]` |
| Boss payoff | Perforate | Fire Attunement + Rapid Attacks I → + **Close Combat I** (T3, 3rd socket, Act 3 end) | 3rd socket: second Lesser. Perforate beats a Charged Slash tap on a boss at every stage (2,394 vs 1,333 at Lv 37 `[PoB-dev]`) |
| Stance | Bloodied Blade | Rage I + Rapid Attacks I → + **Defensive Stance** (3rd socket, Act 3 end) | 3rd socket: third Lesser. Rapid Attacks makes the stance entry faster; Cleaving Stance dropped (area, not single target) |
| Boss buff | Intimidate | Tireless | |
| Optional | Earthrend / Rending Dash | as in S2 (Galvanising Blades I if a third Lesser is spare) | |
| Spirit 60 | Herald of Ash + War Banner | – | Herald of Thunder is skipped: at gem 19 it needs 147 Dex `[PoB-dev]` |

**Passive tree** (loadouts **04** at Lv 37 and **05** at Lv 45, offence first since 2026-12-15): **Crushing Judgement**
at 04, then by the end of Act 3 **Colossal Weapon** (Set 1 first, Set 3 from 06), **Ripping Blade** and **Spirit of
Daresso** (VERIFY: whether Perforate from Blood Stance counts as "used from Ready Stance"). Prolonged Assault stays.
No defence notables yet; resistances come from gear (Brinerot Ferocity, Mutewind Agility, Redblade Discipline, Path of
the Renegade, Strong Chin, Insulated Treads, Tolerant Equipment and Untouchable are dropped from Act 3; Strong Chin and
Tolerant Equipment return at 07). Keep checking Str/Dex for gem levels (gem 13 needs 51/51).
**Gear priorities:** cold res joins the list (all three ele res ~40% by the end of Act 3 `[Estimate]`) · a 2H sword
upgrade around Lv 30–35 · gloves/rings with flat lightning damage to attacks if found.
**Venom Crypts (permanent):** **25% stun threshold** (`VERIFY-1.0`). Melee needs it more than ailment threshold.
**Other rewards:** Silverfist (+2), Sacrificial Heart (+2), Blackjaw (+10% fire res) `VERIFY-1.0`.
**Trial:** if you skipped Sekhemas, do the Trial of Chaos here for points 1–2 (Manifold Master).
**Safety check before the Act 3 boss:** life **1100+** `[Estimate]` · ele res ~40% · Spirit 60 used (Herald of Ash +
War Banner).
**Boss tips (Doryani, 0.5 name):** Intimidate, War Banner, then stance spins between his combos. Dodge roll is the
panic button.

### Stage S4: Act 4 + second ascendancy (→ Lv ~50)

**Skills:** same as S3. When a level-4 uncut support drops (area 45+), **Rapid Attacks I → Rapid Attacks II** (T4) on
Charged Slash and Bloodied Blade. The first **Greater Jeweller's** (drop level 45) goes on **Perforate** (4th support):
**Heavy Swing** (T4), Close Combat I, Concentrated Area, Fire Attunement (6,939 at Lv 53 `[PoB-dev]`). Charged Slash
gets its 4th socket from the second Greater (Act 5-6, Close Combat II).
The ladder's Ancestral Call I adds 0 boss damage in PoB (extra targets only). Not Lightning
Exposure or Elemental Penetration yet: with Flash Storm and Forces of Nature the enemy's lightning res is already 0.
**Passive tree** (loadout **06**): **Backup Plan** (armour/evasion) shared. Weapon sets get re-spent here: **Set 3**
(Charged Slash) takes Overwhelm and Colossal Weapon next to the elemental branch and Flash Storm; **Set 1** (Perforate)
takes the bleed nodes **Perfectly Placed Knife, Staggering Wounds, Slicing Stance**; Set 2 adds Reverberating Parry
(Full Counter since 03). Equip the same 2H sword in Sets 1 and 3. Fix any Str/Dex shortfall.
**Gear priorities:** **resistances to 50%+ each** by the end of Act 4 `[Estimate]` · life on all armour · a 2H sword
with 2+ damage mods (flat phys, flat lightning, local %phys, attack speed).
**Halls of the Dead:** take the **resistance** option of each trial where you are short (Tasalio cold, Ngamahu fire,
Tawhoa lightning); take the attribute option instead only if a gem level is blocked (`VERIFY-1.0`).
**Abandoned Prison:** **life flask recovery** (`VERIFY-1.0`). **Whakapanu (Kaimana):** **30% increased global
defences** (`VERIFY-1.0`).
**Other rewards:** Omniphobia (+2), Yama the White (+2), Silent Hall (+5% mana) `VERIFY-1.0`.
**Second trial (location for 1.0 `VERIFY-1.0`), ascendancy points 3–4: small node 1 → Formative Years.** This is a
gateway: Traditions of Combat and Defensive Styles both sit behind it. Pick **Pit Fighter → Blood of the Arena** (Lv 64 skill:
20% of physical hit damage causes Blood Loss, leech from Blood Loss). It does nothing until Lv 64 and little for
lightning Charged Slash, but it's the Phase 2 bleed engine. (Blades of the Blackguard, Lv 52, triggers from Slams;
this build has none. Sand of the Dunes stops you stunning.)
If Acts 4–6 feel squishy, there's no faster defence on this tree: Karui (+200 life) needs Formative Years first. Fix
it with gear and life nodes instead.
**Safety check before the Act 4 boss:** life **1500+** `[Estimate]` · ele res 50%+ · stun threshold node + Venom Crypts.

### Stage S5: Acts 5–6 (→ Lv ~62–65) [new in 1.0]

These acts are new (L8–16: 24 areas, 18 new unique bosses). PoB's 1.0 data puts **+40 Spirit at Kriar Village (Act 5)**
`[PoB data, VERIFY-1.0]`; other boss names and rewards are unknown. Quest passive points in 1.0 are **+2 Weapon Set
Passive Skill Points** each, 24 in total `[PoB data]`.
**Skills:** level-5 uncut supports drop from area 55: **Perforate** gets its T5s (**Pure Brutality, Heavy Swing, Heft**,
with Concentrated Area: 14,620 at Lv 65 `[PoB-dev]`), Charged Slash gets the second Greater Jeweller's and **Close Combat II**
(Lightning Attunement, Elemental Armament II, Rapid Attacks II, Close Combat II). Bloodied Blade: Rage I, Rapid Attacks II,
Defensive Stance; Intimidate: Tireless, Magnified Area I.
**Gate step 1:** if a 1H sword + Targe with life/res drops, put them in Set 1 now (−41% Perforate, +93% EHP while Set 1 is out); see
[The gate, in two steps](#the-gate-in-two-steps).
**Passive tree** (loadout **07**, Lv 65): **Afterimage** and **Defiance** (evasion / armour), then the three
**Knight** notables (Tarcus, Izaro, Chitus: armour against elemental hits, Deflection); Set 1 takes **Non Lethal**. Res are capped at 75% here on
the example gear.
**Spirit:** after Kriar Village you are at 100 (Freythorn 30 + Azak Bog 30 + Kriar 40 `[PoB data]`; the trackers place
the +40 in the Blighted Crypt, see campaign.md): Herald of Ash + War Banner + **Herald of Blood** from Lv 64 (Blood of
the Arena makes Blood Loss kills), or **Seething Metal** if you play with Earthrend blades.
**Gear priorities:** **75% fire/cold/lightning by the end of Act 6** (maps need it) · chaos res stops being negative if
cheap · boots 25%+ movement speed.
**Safety check before entering maps:** life **2000+** `[Estimate]` · **75% ele res** · 4 supports on
Charged Slash · stun threshold invested.
**Boss tips:** unknown bosses. Default plan: Intimidate, War Banner, spin from Ready Stance, dodge roll on every
telegraphed big hit. Don't hold the stance through a telegraph.

### Stage S6: Early maps (Lv 65–80)

**Skills:** the first **Perfect Jeweller's** (drop level 65) goes on **Perforate** (+ Close Combat II: 34,741 at
Lv 75 `[PoB-dev]`), the second on Charged Slash for **Elemental Penetration** (worth it once Flash Storm is refunded
below). Bloodied Blade: Rage I → **Rage III** (T5; 52% of Lv 65+ Bloodied Blade users `[LADDER]`). Charged Slash on
baseline gear: 10,325 at Lv 75, 15,880 at Lv 85; Perforate 34,741 / 39,212 `[PoB-dev]` (target gear: 15,257 / 29,607 and
42,306 / 53,034), War Banner not planted.
If map packs feel slow, swap Close Combat II for Ancestral Call II (2 extra targets per boosted Strike, 0 boss DPS).
**Third ascendancy (points 5–6): small node 3 → Traditions of Combat.** Pick **Karui Artefacts** (+200 life, Guard
from mana flasks) while you're still on Charged Slash. If you're about to pivot to bleed and choices can't be changed
cheaply (`VERIFY-1.0`), pick **Vaal Artefacts** instead (10% chance to Aggravate Bleeding on attack hits, 30% reduced
attribute requirements, Life Leech also from fire damage).
**Passive tree** (loadout **08**, Lv 75): **Leather Bound Gauntlets**, **General's Bindings** (evasion → armour)
and **Crushing Judgement** (25% attack area damage); **refund Flash Storm** (Set 3) and Non Lethal (Set 1) to keep the
sets at 12.
Loadout **09** (Lv 85, re-planned 2026-12-15) adds Knight of Izaro and Tarcus, Redblade Discipline and Defensive Styles (no Impenetrable Shell or Effortless Grace any more). Jewel
sockets (behind notables, L849) were not modelled; add them by hand.
**Gear / uniques to buy:** nothing mandatory. Buy a rare 2H sword with high pDPS + flat lightning; consider a
**Chieftain Sword** (req. Lv 47, 39–72) or, at the top end, **Ancestral Sword** (req. Lv 76, 59–110); both have "Buried Blades
are Ancestrally Boosted" for Earthrend damage `[PoB data]`. The pure-pDPS pick is **Balanced Longsword** (92–124, 1.2 APS, needs 104 Str / 74 Dex)
`[PoB data]`. 2H weapons can roll **+5 to Level of all Melee Skills** (ilvl 81; +4 from ilvl 55). Corrupted Precursor
Beacons can now reward swords (L1627).
**Defence targets:** 75% ele res, life 2800+ `[Estimate]`, chaos res ≥ 0%, stun threshold from tree + Stone runes in
armour (+50–140 stun and ailment threshold, L1468).

### Stage S7: Endgame (80+)

**Fourth ascendancy (points 7–8): small node 4 → Defensive Styles.** Phase 1: **Bait and Switch** (deflect the next
Hit if you haven't Deflected Recently, plus a Frenzy Charge). Phase 2 (bleed): **Abundance** (Life Leech can Overflow
maximum Life, 80% less leech while on full life), fed by Blood of the Arena's leech. That's all 8 points: Manifold Master, Formative
Years, Traditions and Defensive Styles. See "Final build" below.

---

## Final build

### Skills & supports
| Skill | Supports | Purpose | Lv 85 DPS `[PoB-dev]` |
|---|---|---|---|
| Charged Slash (Set 3) | Lightning Attunement, Elemental Armament II, Rapid Attacks II, Close Combat II, Elemental Penetration | Clear | tap **15.9k** on baseline gear, 29.6k on target gear |
| Perforate (Set 1) | Pure Brutality, Heavy Swing, Heft, Close Combat II, Concentrated Area | Boss and rare damage (Blood Stance) | Blood Waves **39.2k** (23.5k hit + 15.7k bleed), 53.0k on target gear |
| Earthrend (optional) | Magnified Area II (T3), Thrill of the Kill II (T3), Galvanising Blades II (T3) | Boss blades, Seething Metal fuel | fissure 6.2k |
| Bloodied Blade (Set 1) | Rage III, Rapid Attacks II, Defensive Stance | Ready / Blood Stance entry (forward), Guard | not measured (stance button) |
| Intimidate | Tireless | Boss warcry (Empower) | not modelled |
| Rending Dash (optional) | Momentum | Movement | 2.8k per hit |
| Herald of Ash, War Banner | – | Spirit 60 (from the campaign) | War Banner planted: +28.8% to the tap; Herald of Ash: clear only (0 on the boss number) |
| Herald of Blood **or** Seething Metal | – | Spirit 30 (the Act 5 +40) | Herald of Blood in the PoB code (clear only); Seething Metal swords 12.1k if Earthrend blades are down |
| Herald of Thunder | – | dropped (needs 147 Dex at gem 19) | bolts 2.6k |

Gems are level 19 in the PoB code (what area-80+ uncut gems give), and the gear has no +levels. All numbers are
loadout 09 (review 2026-12-14); Earthrend, Rending Dash and Herald of Thunder were measured on the earlier one-shot tree.

This is the Phase 1 final build (single set). For the endgame bleed build, see the
[Two-phase plan](#two-phase-plan-blast-the-campaign-then-bleed-with-sword-and-board) and
[Weapon sets](#weapon-sets-endgame).

### Passive tree and key notables
109 points at Lv 85 (24 quest points = weapon set points, `[PoB data]`). The tree grows loadout by loadout (see
[PoB loadouts](#pob-loadouts-one-per-milestone-2026-12-12-pob-dev)): a greedy search adds whichever notable gives the
most %DPS + 2×%EHP per point, from 531 notables within 22 steps of the Duelist start, and refunds picks that stop
paying `[PoB-dev]`. Treat it as a strong draft, not a hand-polished tree.

**Phase 1 notables (loadout 09, re-planned 2026-12-15):** shared: Remorseless, Ricochet, Heavy Weaponry, Prolonged
Assault, Saqawal's Talon, Saqawal's Hide, Manifold Master, Weapon Mastery: Ruin, Crushing Judgement, Ripping Blade,
Spirit of Daresso, Feel no Pain, Heavy Blade, Singular Purpose, Formative Years, Strong Chin, Tolerant Equipment,
Careful Consideration, Insulated Treads, Afterimage, Defiance, Backup Plan, Traditions of Combat, Knight of Izaro,
Knight of Tarcus, Redblade Discipline, Defensive Styles. Set 1: Perfectly Placed Knife, Staggering Wounds, Slicing
Stance. Set 2: Combatant, Full Counter, Grandstanding, Reverberating Parry. Set 3: Overwhelm, Colossal Weapon,
Forces of Nature.

**Phase 2 notables (loadout 11, 2026-12-15):** the Phase 1 shared tree minus Singular Purpose and the Set 3 nodes, plus **Untouchable**
(PoB: Battle-hardened) and **Combatant** (now shared). Set 1 adds Non Lethal and **Coated Arms**; Set 2 keeps Grandstanding,
Full Counter, Reverberating Parry; Set 3 is gone.

The pivot itself (08 → 10) refunds no regular node; 10 → 11 adds 10 points. The reworked **Dance
with Death** keystone (L870) is a Parry keystone in the Duelist area; the search didn't pick it, but test it by hand
for Phase 2.

### Gear by slot
| Slot | Required | Nice to have |
|---|---|---|
| 2H sword | high pDPS (flat phys + local %phys), flat lightning | +4/+5 melee skill levels (exists in 1.0), Balanced Longsword or Ancestral Sword base |
| Helmet / body / gloves / boots | life, resistances | armour/evasion hybrid bases, flat lightning on gloves, 30% MS boots |
| Amulet | life, res | +melee skill levels (verify), Str/Dex |
| Rings | res, flat lightning to attacks | mana, attributes |
| Belt | life, res | flask/charm stats |
| Jewels | life, lightning/attack damage | new Duelist jewel mods (L1560, `[Unknown]` text) |
| Charms (up to 6, L572) | freeze, stun, bleed answers | |

**Which affix to buy next** `[PoB-dev affix_rank]`: the gain from one typical high roll, measured on the Lv 85 build.
| Phase 1 (Charged Slash) | Phase 2 (Perforate) |
|---|---|
| 8% life **+7.6% EHP** · 8% extra fire as damage **+6.8% DPS** · 25% attack damage +5.3% · +1 melee skill levels +5.2% · +20% chaos res +5.5% EHP · 25% lightning/elemental damage +4.6% | 20% ailment magnitude **+8.5% DPS** · 8% life **+7.4% EHP** · 25% attack damage +6.9% · 25% phys +6.5% · 25% crit damage bonus +6.3% · +20% chaos res +5.4% EHP |

PoB shows **0% from attack speed** for Charged Slash (PoB models the tap's rate some other way, `VERIFY`); for
Perforate, 8% attack speed is +3.9%. Fire/cold/lightning res are capped on the reference gear.

### Ascendancy order (Master at Arms, 1 point per node)
| Trial | Points | Nodes | Pick |
|---|---|---|---|
| 1 (Act 2, or Trial of Chaos in Act 3) | 1–2 | small 2 → **Manifold Master** (+1 passive point) | Third weapon set + one free mastery per set (0 points `[PoB-dev]`). Revised 2026-12-14 (inference): Set 1 Conviction, Set 2 Determination, Set 3 Ruin (Pinpoint spare), picked here and kept in both phases (see Weapon sets) |
| 2 (Act 4, `VERIFY-1.0`) | 3–4 | small 1 → **Formative Years** | **Pit Fighter** → Blood of the Arena (active from Lv 64) |
| 3 (maps) | 5–6 | small 3 → **Traditions of Combat** | Karui (Phase 1, worth ~210 life `[PoB-dev]`) or Vaal (Phase 2) |
| 4 (maps) | 7–8 | small 4 → **Defensive Styles** | **Bait and Switch** (Phase 1) or **Abundance** (Phase 2) |

Lessons in War (thrown-weapon skills, Lv 64) is skipped: the 8 points don't stretch to it.

### Stats snapshot `[PoB-dev]`
Lv 85, rare gear (loadouts 09 and 11 in the PoB code), config: Standard Boss, enemy Lv 83, −60% res penalty. Phase 1
also has enemy Shocked (the "killed a Shocked enemy recently" switch is still on but nothing in loadout 09 uses it
now that Innervate is gone); War Banner is **not** planted. Phase 2 has no shock source, so both are off. No flasks, charms or jewels.

| Stat | Phase 1 (2H) | Phase 2 Set 1 (1H + Targe) |
|---|---|---|
| Boss skill | Perforate Blood Waves **39.2k** (23.5k + 15.7k); Charged Slash tap 15.9k for clear | Perforate Blood Waves **35.6k** (22.3k hit + 13.4k bleed) |
| Life / EHP | 2,586 / 27.9k | 2,555 / 52.3k |
| Armour / Evasion | 6,583 / 7,983 | 7,325 / 9,065 |
| Block | 0% | 38% |
| Res (fire/cold/lightning/chaos) | 75/75/75/56 | 75/75/75/56 |
| Str / Dex / Int | 241 / 106 / 25 (needs 147 / 80 / 15) | 261 / 106 / 25 (needs 80 / 94 / 15) |
| Spirit | 100: Herald of Ash, War Banner, Herald of Blood (90), 10 free | 100: Herald of Blood 30, 70 free |
| Mana | 441, regen ~18/s; Charged Slash **109/s** at full speed, Perforate 87/s | 441, regen ~18/s; Perforate **103/s** |

#### Mana: PoB says short, play says fine
**Player report 2026-12-12:** mana is not an issue outside bosses, and a flask charge or two refills it, so the plan
carries **no mana support** and the fixes below are only for when that changes. The new supports keep the cost the
change it: at Lv 85 Charged Slash 109/s, Perforate 87/s (2H) and 103/s (Phase 2) `[PoB-dev, validation 2026-12-14]`.
Neither main skill sustains itself on paper against 17.6/s regen, so a
full pool lasts ~4–5 s of non-stop attacking `[PoB-dev]`. In play you won't attack non-stop, but a boss fight will
drain you. Fixes, cheapest first `[Estimate]`: mana flask nodes and a mana flask in every slot you can spare; "mana
leech" / "mana on kill" / "% mana regeneration" lines on rings and amulet (the reference gear has none); alternate
with 0-mana Sword Slash. Check how much each support multiplies the cost on launch day (Rapid Attacks II is the likely
big one) before buying mana gear.

### In-game Build Planner

Two Build Planner files are in [game/](game/) and were also written to the game's own folder
(`Documents/My Games/Path of Exile 2/BuildPlanner`). The game lists them in its build planner; it picks up new files
while running.
- **Storm Blade Duelist - Bleed route**: loadouts 01–08, then the pivot (10) at Lv 72 and Phase 2 (11) from Lv 76.
- **Storm Blade Duelist - Charged Slash route**: loadouts 01–09, no pivot.

Last re-exported 2026-12-14 (late night, after the full review): the reviewed sets (Set 1 bleed nodes and Set 3 Charged
Slash tree from loadout 06), the Perforate supports by stage, the gem levels by area, and the gear hints.
Re-exported again later that day with the **target gear** hints (+melee levels, flat lightning: the stats to hunt).
Stage start levels unchanged.

Each passive, gem, support and gear hint carries the level range of the loadouts it is used in. A node refunded later
(e.g. Prolonged Assault at Lv 38) shows a range that ends there. To use them on another PC, copy the `.build` files
into that folder.
Limits: within one loadout the planner can't show the order of nodes (01 covers Lv 1–12 in one go: take Armed to the
Teeth first). **Quest points are weapon set points in 1.0**: from 2026-12-14 the files carry the Set 1 / Set 2 node split
(30 weapon-set nodes in the Charged Slash route); re-exported 2026-12-14 (night) with the **Set 3** nodes of loadouts
03-09 (the planner stores `weapon_set: 3`) and the Phase 2 Set 1/Set 2 split. They still don't pin skills to sets or pick per-set masteries: do that
by hand (Weapon sets section). The gear hints are the **target gear** (the stats to hunt); the gates don't depend on them.

## Upgrade path (cheap → expensive)

1. **Day 1–3, zero currency:** self-crafted rares. Transmute/Augment 2H sword bases, Regal two-damage-mod swords,
   Exalt only a sword that already has 3 good mods. Buy cheap life+res rares with the first Chaos/Exalted orbs; buy
   30% MS boots early.
2. **Early maps:** rare 2H sword with flat phys + flat lightning + local %phys; 75% res with life on every slot; 5th
   support on Charged Slash; Gemcutter's Prisms on Charged Slash.
3. **Mid:** Balanced Longsword / Ancestral Sword or the highest-pDPS 2H base available with 4+ good mods; jewels with life + damage; gloves
   and rings with flat lightning; chaos res.
4. **High:** a 21/20 corrupted Charged Slash; fractured weapon mods via the league's castle treasury crafting material
   (L25); +melee skill levels where they exist; for Phase 2, a phys-heavy 2H sword for Set 2.

Prices: `[Unknown]` until the economy exists. Don't plan around specific uniques: the sword uniques seen on poe2db
(Agnar, Hiltless, Elysium, Benevolence, Oro's Sacrifice) grant other skills and don't support this setup in any
known way.

## Patch notes that matter for this build

| Line | Change |
|---|---|
| L40–76 | Duelist, Knight, Master at Arms, sword bases, sword skills |
| new-ascendancies.md L12–101 | Knight notables (official images, transcribed) |
| new-ascendancies.md "Master at Arms" | Master at Arms tree (official news post 2026-12-10, transcribed with graph) |
| L564–565 | Bleed 30% of the phys hit per second (was 15%), 8 s on monsters |
| L1481 | Targes grant Parry |
| L570 | Exposure −30% (was −20%) |
| L571 | Sekhemas: Ward damage costs Honour (doesn't affect this build) |
| L572 | Up to 6 charm slots |
| L599 | Interrupted channels need a re-press (affects holding Ready Stance) |
| L848–849 | Tree JSON published only "shortly before release"; jewel sockets behind notables |
| L862, L870 | Duelist/Mercenary start shared; Dance with Death moved to the Duelist area |
| L874–876 | Crit, Bleed, Poison, Blind, Impale sources removed from the tree |
| L887 | Hooded One gem reshaping |
| L1254 | Chain: no damage penalty on the first hit |
| L1326 | Innervate: 25% as lightning for 5s on Shock |
| L1329 | Lightning Penetration removed → Elemental Penetration |
| L1368 | Rapid Attacks III removed (I/II OK) |
| L1417–1418 | Vanguard I/II: Guard on Stun / Heavy Stun (Shield skills only, so not used here) |
| L1468 | Stone runes: stun and ailment threshold |
| L1627 | Swords from Corrupted Precursor Beacons |
| L1644 | Rattlecage drops an Uncut Spirit Gem |

## Two-phase plan: blast the campaign, then bleed with sword and board

The player's preference (2026-12-08): bleed and sword and board are the fantasy, but the campaign should go fast on
whatever raw-damage skill is strongest at launch. So the build has two phases with a planned switch.

### The gate and the two phases (2026-12-14)

A pivot is a switch to another build at a gate, not a weapon set (definition:
`knowledge/poe2/leveling-playbook.md` §1b). Each phase has its own set plan.

| | Phase 1 (to the gate) | Phase 2 (after the gate) |
|---|---|---|
| Damage | lightning (Charged Slash) for clear, phys/bleed (Perforate) for bosses | phys/bleed for both |
| Set 1 | 2H sword: Bloodied Blade → Perforate, Rending Dash; bleed nodes from 06; Conviction | 1H sword + Targe: the same skills + Haemorrhage, Engage; **the same bleed nodes**, + Coated Arms; Conviction |
| Set 2 | 1H sword + Buckler: Parry, Intimidate, Determination | **identical** (same items, skills, notables, mastery) |
| Set 3 | the same 2H: Charged Slash with its own tree (elemental branch; + 2H chain from 06), Ruin | dropped |
| Regular tree | | 08 → 10: **identical** |

**What the switch costs (08 → 10, `[PoB-dev]`, review 2026-12-14):** no regular or Set 1 / Set 2 node refunded; Set 3
dropped. Gear: a 1H sword and a Targe in Set 1 (Set 2's sword and Buckler stay). Gems: Perforate keeps its supports;
Engage and Haemorrhage are new; Charged Slash leaves. Ascendancy: Karui → Vaal. Result at Lv 75: Perforate 34.7k → 19.3k,
EHP 21.7k → 40.3k; at Lv 85 (11 vs 09): Perforate 39.2k → 35.6k, EHP 27.9k → 52.3k.

**The gate, in two steps** (the short version is in [Current plan](#the-gate-in-two-steps)):
1. **Step 1, Set 1 to sword and board (any time from Act 5-6).** When a 1H sword with physical damage and a Targe with
   life/res drop, equip them in Set 1. Measured at Lv 65 (07, Falchion + Grand Targe with `[Estimate]` rolls): Perforate −41% (14.6k → 8.6k), EHP +93% (20.2k → 38.9k) `[PoB-dev]`, while Set 1 is out.
   Charged Slash keeps clearing from Set 3 on the 2H; no passive changes. Take it when deaths, not kill speed, are
   the problem.
2. **Step 2, the pivot.** All of: **Blood of the Arena is up** (Pit Fighter, Lv 64); the third trial is done (Karui →
   Vaal); Perforate has its T5 supports and the Perfect Jeweller's; resistances stay at 75% with the Targe. Then drop
   Set 3 and Charged Slash. In PoB that is loadout 10 at Lv 75 (stage starts Lv 72 in the planner).
3. **Earlier than Lv 64** the bleed engine is missing: keep step 1 only.

The damage-side alternative is **Giant's Blood** (2H + Targe, +8 points, tripled attribute requirements: a Regalia
Longsword works with Manifold Master alone), a late Phase 2 upgrade below; 34% of Master at Arms on poe.ninja run it
`[LADDER, 2026-12-14]`.

**Phase 1, campaign (S0–S5): two-handed sword, highest base damage.** This is the guide above. Charged Slash is the
default because it's Tier 1 and needs nothing. On day 1, check whether another **non-channelled** sword skill is clearly
overtuned and swap the main skill if so. Candidates: Earthrend → Blade Plunge loop (MMOEXP budget idea), plain Bloodied
Blade. Cyclone (reported bugged at 2× damage in the LA event) and Worldcutter (reported overtuned) are channelled and
likely to be fixed; they stay off the plan. Bleed in Phase 1 comes from the skills (Perforate, Bloodied Blade), not the tree's sources (L875: removed; Bleed I–IV
supports gone, L1235); the bleed-magnitude notables go in Set 1 from loadout 06, where they only cost set points Set 3
needs anyway.

**Phase 2, maps: bleed with sword and board (three sets, same weapons, one mastery each; Giant's Blood 2H + Targe later).** `[Estimate]` design, to be confirmed with launch
numbers and PoB. The pivot itself is a **respec + regear** (shared tree to physical/bleed, new gear), not a weapon swap.
- **Why it fits 1.0:** bleed is ×2.0 per stack and ×1.6 duration `[Patch-math]`. **Targes grant Parry** (L1481), so
  bleed comes from Parry → **Bloodied Blade** (its gore explosion bleeds Parried targets) and **Engage** (consumes
  Parried for an explosion + Frenzy Charge), then **Haemorrhage** (ruptures 200% / 400% of the hit `[poe2db, gem 20]`)
  and **Perforate** (drill with 400% more bleed magnitude, T5). **Rending Dash** consumes Blood Loss: the target loses
  70% of it as life `[poe2db, gem 13]`.
- **Ascendancy (Master at Arms):** Blood of the Arena turns 20% of every physical hit into Blood Loss and leeches from
  it; Vaal Artefacts adds 10% Aggravate Bleeding and 30% reduced attribute requirements (enables Giant's Blood);
  Defensive Styles → leech overflow. Masteries (one per set, three sets): **Conviction** (Physical Damage with Hits is
  Lucky; Final Strikes twice in succession) for Perforate, **Ruin** for Bloodied Blade, **Determination** (Strikes
  Vampirically Boosted every 6 s) for Rending Dash. Whether choices can be changed later, and the cost, is `[Unknown]`.
- **Spirit:** Herald of Blood (10–29% increased bleed magnitude, L1106; enemies with Blood Loss explode on kill) joins,
  replacing Herald of Thunder. Spirit is recalculated per set, so check that it fits on **both** sets. PoB doesn't
  model its bonus (0 change), so its value is `[Patch-math]` only.

### Phase 2 in PoB (2026-12-11) `[PoB-dev]`
**Bleed comes from the skills themselves.** Bleed I–IV are gone in 1.0 (L1235), and none are needed: **Perforate**
has 100% bleed chance and +400% bleed magnitude built in, and Bloodied Blade inflicts bleed. **Haemorrhage and
Rending Dash can't bleed**; they only cash in bleed (rupture) and Blood Loss. Avoid **Bleed IV / Bloodlust /
Haemocrystals** on an applier: each says "cannot inflict Bleeding".

| Skill (Set 1: Machete 1H + Runeforged Soaring Targe) | Supports | DPS |
|---|---|---|
| **Perforate** (main) | Pure Brutality, Heavy Swing, Heft, Close Combat II, Concentrated Area (validation 2026-12-14) | Blood Waves **35.6k** (22.3k hit + 13.4k bleed, loadout 11, baseline gear; 45.9k on target gear) · Drill and Strikes not re-measured |
| Bloodied Blade | Rage III, Rapid Attacks II, Defensive Stance, Cleaving Stance | stance entry (4.7k strikes on the 2026-12-11 setup) |
| Engage | Momentum | 5.2k hit |
| Haemorrhage | Culling Strike II, Rapid Attacks II | strikes 3.2k, Final Strike 2.4k hit; **rupture not modelled** |
| Rending Dash · Herald of Blood | – | Blood Loss / bleed bonus not modelled |

Support test on Perforate Blood Waves, 4th slot (one-shot tree; the order is what matters): Heavy Swing > Close Combat
II (−6%) > Swift Affliction II (−22%) > Brutality II (no gain: the damage is already all physical).

**Correction (2026-12-11):** the first Phase 2 run reported 30.0k. That config still had "enemy Shocked" on from Phase
1, and Phase 2 has no shock source. With it off, the same tree gives 22.7k; the loadout tree gives 20.3k. The table above is
loadout 11 with Shock off.

**Set 1 numbers (loadout 11, review 2026-12-14):** EHP 52.3k (**almost double** Phase 1's 27.9k), 38% block, 2,555 life.
**Set 2 (2H payoff) is not proven.** On a Balanced Longsword (first run), Haemorrhage's Final Strike went up ~13%, and EHP drops by ~59% while you hold it. Its real value is the rupture (200%/400% of the
hit as fast bleed `[poe2db]`), which PoB doesn't model. Until a launch test shows the rupture beating Perforate, **play Phase 2 as sword and board with Perforate on Set 1** (re-planned 2026-12-14: Set 1 damage, Set 2 support, Set 3 optional; see [Weapon sets](#weapon-sets-endgame)). Treat a separate 2H set as an experiment; Giant's Blood is the better way to get a 2H.

**Engage** needs the Parried debuff, which Parry applies. Parry comes **from the Targe** (it isn't a gem in PoB). The
Runeforged Soaring Targe's implicit "Maintain Ready Stance when you Parry" isn't read by PoB.

### Weapon sets (endgame)

**Updated 2026-12-12.** Manifold Master's third weapon set is real (PoB-PoE2 dev models it as `AdditionalWeaponSet`;
live Lv 63–72 Master at Arms characters use it; [research](research/community-1.0-launch.md)). What a set gives:
its own **weapon** (or the same one), its own **free mastery**, and its own copy of the **30 weapon set points** (24
quest + 6 from Manifold Master). Skills pinned to a set swap to it when used. Creators read each mastery as active only
while its set is active.

**Recommendation (review 2026-12-14): sets per phase.** Set 2 (support) is the same in both phases; Set 1 keeps its
bleed nodes and only changes weapons at the gate; Set 3 is dropped. It costs no extra gear beyond the Phase 2 Targe and 1H sword.

| Set | Phase 1 (Charged Slash; 2H sword in Sets 1 and 3, 1H + Buckler in Set 2) | Phase 2 (bleed, after the gate; re-planned 2026-12-14) | Weapon set points |
|---|---|---|---|
| **1** | **Conviction**: boss kit, Perforate, Bloodied Blade, Rending Dash (Lucky physical hits, Final Strikes twice) | **Damage set, 1H sword + Targe, Conviction**: Perforate, Bloodied Blade, Haemorrhage, Engage, Rending Dash; clear and boss with different combos | Phase 1: 2H chain in 03-05, **bleed nodes from 06**. Phase 2: the same bleed nodes, + Coated Arms chain |
| **2** | **Determination**: Parry, Intimidate (Parried +1 s, Intimidate on kill) | **Unchanged support set**: same 1H sword + Buckler (or lock the Targe here too, for more EHP while parrying; numbers from before the review), Parry, Intimidate, Determination | Parried magnitude/duration, Intimidate: Grandstanding, Full Counter, Reverberating Parry in both phases |
| **3** | **Ruin**: Charged Slash with its own tree on the same 2H, 03-09 | **Dropped** (an optional Ruin clear copy of Set 1 would need `VERIFY-set-dup`) | Phase 1: elemental branch (6), + 2H chain and Colossal Weapon from 06. Phase 2: none |

Rules for it:
- Keystones and jewel sockets stay in the shared tree (mechanics.md §3.2).
- **Bloodied Blade → Charged Slash** (or → Perforate) may cross sets: your own test (2026-12-15) showed a stance entered
  in one weapon set survives into the next skill on another set (Open question 19, resolved).
- Spirit is recalculated per set: Seething Metal / Herald of Blood must fit on every set (same weapons, so it does).
- PoB: the code models the skills on one shared tree with one mastery; per-set masteries and pins are **not** in the
  loadouts. Set them by hand.

**Other weapons in the second or third set: checked, not worth it here.**

| Idea | What it adds | Why not for this build |
|---|---|---|
| **Mace for armour break** (Armour Breaker T3; Fully Broken Armour = +25% physical damage taken for 15 s, L574–575) | Boss debuff | Phase 1 deals lightning, so it does nothing. Phase 2 already breaks armour from the Targe's Parry with **Shattering Parry + Armour Demolisher I** (p4wnyhof). Only worth it for a 2H build without Parry |
| **Spear for bleed procs / consumption** (Rake T3, Blood Hunt T7) | Another bleed applier and a Blood Loss payoff | Rake lost its 100% more bleed (L1058). Perforate applies bleed better; Rending Dash (70% of Blood Loss) and Haemorrhage already consume. Blood Rage needs no spear |
| **Dagger for Shroud / talisman for Pounce** (Ronarray, Ulfhednar) | Movement | Shroud has a 9 s cooldown vs Rending Dash's 5 s `[PoB data]`; Rending Dash also works inside Ready Stance |
| **2H sword for a Haemorrhage payoff set** (the old Set 2 plan) | Bigger hits for the rupture | Still unmodelled in PoB. Giant's Blood (below) gets the big weapon into Set 1 instead, keeping block |

**Compared with the old 2-set plan** (Set 1 1H + Targe, Set 2 big 2H for Haemorrhage): the 3-set plan keeps block and
Parry on every skill, adds two masteries the old plan didn't use, and drops a weapon you'd have to buy. The old plan
only wins if the Haemorrhage rupture on a 2H turns out much stronger than Perforate, which nobody has shown yet.

#### Titan's Grip: Giant's Blood

It exists in 1.0 as the **Giant's Blood** keystone `[PoB data, poe2way 1.0.0 data]`: "You can wield Two-Handed Axes,
Maces and Swords in one hand · Triple Attribute requirements of Martial Weapons · Inherent Life granted by Strength is
halved". Not changed in the 1.0 notes. 8 points from the Phase 2 tree `[PoB-dev]`.

| Setup (Set 1, loadout 11, Lv 85) | Points | Perforate DPS | Life | EHP | Block | Parry |
|---|---|---|---|---|---|---|
| 1H sword + Targe (pre-review gear and supports; now 35.6k / 52.3k) | 0 | 20.3k | 2,565 | 60.3k | 43% | yes (Targe) |
| **2H sword + Targe (Giant's Blood)** | +8 | **23.1k (+13.9%)** | 2,286 | 53.9k (−10.7%) | 43% | yes (Targe) |
| 2H sword alone | 0 | 21.4k (+5.4%) | 2,387 | 24.4k (−60%) | 0% | **no** |
| 2H + 2H (Giant's Blood) | +8 | `[Unknown]` (PoB can't equip it) | lower | much lower | 0% | **no** (2H + 2H grants no Parry `[PoB data]`) |

The 2H uses the same-tier mods as the 1H (Balanced Longsword, 170% phys, 30–52 flat, +4 melee levels). The 8 points
are on top of 109, so a real tree gives up ~2 small notables for it.

**Requirements are the catch.** Balanced Longsword needs 104 Str / 74 Dex; tripled that is 312 / 222. PoB doesn't apply
Master at Arms' reductions, so by hand: with Manifold Master (20%) and **Vaal Artefacts** (30%) it is about **156 / 111**
if the reductions add, 175 / 124 if they multiply `[Estimate]`. Loadout 11 has 266 / 106, so you need **~5–20 more
Dex** on gear. Ulfhednar's endgame takes Vaal Artefacts for exactly this.

**Verdict:** for the **bleed route**, Giant's Blood with a 2H sword + Targe is a good **late Phase 2 upgrade**: after
Vaal Artefacts (3rd trial), with a Dex roll to spare and a high-pDPS 2H. It also fixes the old plan's weakness (the big
weapon sat in a set without block). **Dual 2H is not for this build**: it gives up block and Parry, and only ~1–2% of the
ladder runs it. For the **Charged Slash route** Giant's Blood adds nothing: you'd hold a shield for block, and the tree
has no shield nodes.

**Ladder update (2026-12-12 evening, `[LADDER]`):** Vaal Artefacts isn't required. Duel_WASD (Lv 80, Perforate) runs
Giant's Blood with **Karui Artefacts**, a **Regalia Longsword** (poe.ninja shows "Requires Level 58, 68 Str, 48 Dex")
and an Ezomyte Tower Shield at 171 Str / 118 Dex. Tripled and reduced by Manifold Master's 20%, that's 68 × 3 × 0.8 ≈
163 Str and 48 × 3 × 0.8 ≈ 115 Dex `[Patch-math]`, which matches what he has. Compare Balanced Longsword at about
250 Str / 178 Dex. So: **if you take Giant's Blood, use a Regalia Longsword; it works with Manifold Master alone.** Giant's Blood
use rises with level (8% of Charged Slash Lv 65+, 12% of Perforate Lv 65+, 19% of all Master at Arms Lv 80+). At the
very top it carries 2H maces + shield, not swords. Whether a Tower Shield gives Parry is open (he has Parry socketed).

**Boss loop (Phase 2):** Set 2 Intimidate and Parry (Shattering Parry breaks armour) → Set 1 Bloodied Blade into
Blood Stance → Perforate (Conviction: final strike twice) → Rending Dash to cash in Blood Loss → repeat. Stance entry
and payoff sit in the same set, so it doesn't depend on Q19.

**When to switch:** see [The gate and the two phases](#the-gate-and-the-two-phases-2026-12-14) (Blood of the Arena up,
Targe + 1H sword with res held, points for 7 regular nodes, and deaths rather than kill speed as the problem).

Until then, Phase 1's Charged Slash keeps clearing maps. If the bleed numbers disappoint on launch day, Phase 1 simply
becomes the endgame build.

## Launch-day decision board

The skeleton is **Duelist core + Master at Arms**. Everything up to the first trial (S0–S1) is the same whichever
ascendancy you end up with, so you can start playing before every question below is answered. Run through this list on
launch day (the 1.0 tree, poe2db per-level tables and ideally PoB 1.0), then lock the plan.

### D1: Ascendancy: Master at Arms (decided 2026-12-10), Knight as fallback
GGG published the full Master at Arms tree on 2026-12-10, so the choice is no longer blind. Why it wins for this build:
- **Phase 2 bleed support no other Duelist option has:** Blood of the Arena (20% of phys hits → Blood Loss, leech),
  Vaal Artefacts (10% Aggravate Bleeding), Conviction (Lucky phys hits, Final Strikes twice), Determination (Parried
  +1 s).
- **Useful from trial 1:** Manifold Master (Ruin's Strike splash, 20% reduced attribute requirements, per-set masteries).
- **Cost:** a weaker campaign than Knight's 15% more damage vs a lone boss. The 2nd trial's Formative Years is a
  gateway with no campaign value.
- **Deadline: the first trial.** In 0.x the ascendancy choice was **permanent per character** (`VERIFY-1.0`).
- **Is it in the game on launch day?** The 2026-12-10 news post makes it very likely. Check the trial's choice
  screen. If it's missing, take Knight (see below) rather than stall.

#### Knight fallback
All node numbers are known ([research/knight.md](research/knight.md), Knight transcription in new-ascendancies.md).
Order: **Lead the Crusade** (option 1: 15% more damage while a single Rare/Unique is in your Presence, 15% less damage
taken while Surrounded) → **Esteemed Mentor** (Summon Squire; requires Lv 64, so take Righteous Bastion or Bannerlord
at trial 2 if that holds) → **Honourbound** → **Oathsworn** (or Righteous Bastion with a shield). The Squire takes
80% less damage and uses 2–3 different melee gems you give it; its Spirit cost is `[Unknown]`.

### D2: Main skill, Charged Slash or a pivot (decide in Act 2–3, once gem tables exist)
| Trigger (check on poe2db / in game) | Action |
|---|---|
| Charged Slash spin projectiles **can** hit the same target repeatedly, or the gem-20 spin is ≥ ~150% per projectile | Stay. Charged Slash is the clear **and** single-target skill |
| Spin projectiles can't overlap on one target, **and** bosses feel slow by Act 3 | Keep Charged Slash for clear; move single target to **Earthrend + Galvanising Blades + Seething Metal** (the "lightning Buried Blade" setup several guide sites propose) |
| Global % phys **doesn't** apply to converted lightning | Path for lightning / elemental attack nodes only, no phys |
| You die too often in maps and have a 1H sword + Targe (PoB, Lv 85: Perforate 35.6k vs 39.2k, with 52.3k vs 27.9k EHP) | Switch to **Phase 2, bleed sword and board with Perforate** (see Two-phase plan) via Hooded One reshaping |
| On day 1 another non-channelled sword skill is clearly overtuned (e.g. Earthrend → Blade Plunge) | Use it as the Phase 1 main skill instead; the stage plan stays the same |
| Cyclone (49 mana/s, 78% `[poe2db, gem 20]`) or Worldcutter turn out to be the only things that work | Not for this guide (channelled). Note: Mobalytics reports Cyclone was bugged to 2× damage and Worldcutter overtuned at the LA event; expect both to be fixed |

**Day-2 community notes (2026-12-12, [research](research/community-1.0-launch.md)):**
- **Cyclone (T7, Lv ~23)**: Ronarray reports it was nerfed before launch and needs a two-stance setup; p4wnyhof
  dropped it in Act 2. Stay on Charged Slash. **Corrected 2026-12-13:** the ladder shows Cyclone as the most common
  main skill at Lv 20–40 (24%), and a Mobalytics bleed guide uses it with Burgeon I in Act 2, so "dropped it" was
  too strong. We still stay on Charged Slash (PoB: Cyclone does about half its damage here, see
  [Perforate as the boss payoff](#perforate-as-the-boss-payoff-on-the-2h-set-and-what-we-checked-about-cyclone-2026-12-13-late)).
- **Perforate from Lv 14** (T5, first level-5 uncut gem): p4wnyhof ran it Acts 1–6 with Bloodied Blade, Rending Dash,
  Blood Rage and Echoing Strikes (Lv 63 character). If you want bleed **now** rather than in maps, that is the proven
  early route; it skips the Charged Slash phase entirely. This guide keeps Charged Slash for clear and uses Perforate for bosses from Act 2 (validation 2026-12-14: Perforate 39.2k
  on the 2H at Lv 85, Charged Slash tap 15.9k, both on baseline gear).

### D3: Spirit budget
Known: Seething Metal 30, Herald of Blood 30 `[poe2db]`, **Herald of Thunder exists in 1.0** (T4, 30 Spirit,
`[PoB data]`). Unknown: where the +40 Spirit from the old Interludes went (PoB's Lv 85 build assumes 100 Spirit). Phase 1 (since 2026-12-12, late): Herald of Ash, War Banner, then Herald of Blood or Seething Metal; Herald of Thunder dropped. Phase 2: Herald of Blood first. The
Consideration mastery (10% increased Spirit) is an option if Spirit is short. Check Spirit on **both** weapon sets.

### D4: Master at Arms choices to check on day 1
- Can the pick-one choices (Traditions, Defensive Styles, Formative Years, masteries) be changed after allocation, and
  at what cost? This decides Karui → Vaal and Deflect → leech overflow at the pivot.
- **Resolved 2026-12-12:** yes, three sets, one free mastery each (PoB data + live characters). Still open: whether
  a set's mastery is active only while that set is active, and how to cycle three sets by hand.
- Does Blood of the Arena require Lv 64 as shown (gem level 15), or does it scale?
- Does Haemorrhage's final strike count as a "Final Strike" for Conviction?

### Ideas pool (unresearched, worth a look on day 1)
- **Blade Plunge, Blade Conduit, Rain of Steel**: new sword skills that guide sites pair with Earthrend for a
  lightning Buried Blade build (skycoach, MMOPIXEL). Check their gem tiers and whether they work with Charged Slash's
  "Charges Buried Blades".
- **Budget boss loop (MMOEXP):** one rare 2H sword with Earthrend → Blade Plunge. A possible Act 3+ boss button if
  Seething Metal turns out weak.
- **Shattering Parry** (new support, L1196): "Break 50 Armour on applying the Parried Debuff" at level 1, copies the
  gem's level. Socketed in Parry it gives the Set 1 loop armour break (Fully Broken = +25% phys taken for 15 s) with no
  mace. Break amount at gem 20 `[Unknown]`.
- **Open Wound** (new support): targets take 15% increased physical damage while bleeding from the supported skill.
- **Armour Breaker (mace)**: only worth a slot if Shattering Parry is too weak and the extra weapon set is real.
- **Consideration mastery**: "Fissures Branch an additional time" may work with Earthrend's fissures.
- **Galvanising Blades II** (new): check whether it's a straight upgrade over I and at which tier.

---

## Open questions / unverified

Statuses updated 2026-12-08 from [research/](research/). **Resolved** items stay listed so the reasoning is traceable.

**Blocking PoB work**
1. **Mostly resolved 2026-12-11:** PoB-PoE2's dev branch has the 1.0 tree, Master at Arms and the sword gems; the codes
   and `[PoB-dev]` numbers above come from it. Still open: (a) the empty-`baseFlags` data bug (numbers use a local
   fix); (b) ~~per-stage tree specs~~ done as 11 loadouts in pob-leveling.txt; ~~the in-game `.build`~~ done (two files in [game/](game/), re-exported 2026-12-12); (c) whether Solved Exile imports these codes (not
   tested); (d) Haemorrhage rupture, Herald of Blood, Rending Dash Blood Loss and the Targe implicit aren't modelled.
2. **Resolved:** the 1.0 passive tree is in PoB (notables listed under Final build). Per-stage node order: see
   [PoB loadouts](#pob-loadouts-one-per-milestone-2026-12-12-pob-dev).

**Skills and supports**
3. **Resolved:** per-level tables for every skill in this guide are in
   [research/pob-gem-data-1.0.md](research/pob-gem-data-1.0.md) (from PoB's 1.0 gem data).
3b. Mana sustain (Charged Slash 109/s, Perforate 87-103/s vs 17.6/s regen at Lv 85 on paper). **Player report 2026-12-12:** fine in play with
    flasks; deprioritised.
3c. **New 2026-12-12:** PoB doesn't model Intimidate's Empower, and Herald of Ash / Herald of Blood only add clear
    (0 on the boss number). **Partly resolved (PoB re-run):** War Banner is modelled when planted (config "banner
    planted"): +28.8% at Lv 85 `[PoB-dev]`; how often it is planted in a real fight is `[Unknown]`. Rage III adds +8% to
    Bloodied Blade's own DPS. Seething Metal (12.1k swords) only pays with Earthrend, so it is now the alternative.
3d. **New 2026-12-12:** Giant's Blood attribute math: do Manifold Master's 20% and Vaal Artefacts' 30% reduced
    requirements add or multiply, and do they apply after the tripling? PoB parses neither.
4. Can the spin's chaining projectiles hit the same target more than once? (decides single target, see D2). Still
   open: no source found.
5. Does global "% increased Physical Damage" apply to Charged Slash's converted lightning in 1.0? Still open.
6. **Resolved:** the starting skill is Bloodied Blade; Sword Slash is the weapon's default attack. Starting weapon type
   (1H or 2H) is still open.
7. Gem tier ↔ uncut gem level rule: several 1.0 guide sites say skills come in tiers 1/3/5/…/13 and an uncut skill gem of
   level N cuts tier ≤ N (Perforate and Rending Dash T5: fine from any level-5 uncut, Act 2); nothing official, check the
   Gemcutting window. Support tiers (Stun I,
   Elemental Penetration) still open. Stun III is renamed Relentless Stun (official).
8. **Partly resolved:** Galvanising Blades I/II = +3% more melee weapon damage per nearby Buried Blade, max 5
   `[poe2db]`. Blade Eruption and Sharpened Blades: poe2db 404, still open.
9. **Resolved:** Seething Metal swords 80% → 327% each, 12.1k DPS at Lv 85; Herald of Thunder exists (T4, 30 Spirit).
   Arcane Parry: still open.

**Ascendancy**
10. **Resolved:** 3 Glory / 4 Valour (official image, 7 Dec) is correct; 1 / 5 were pre-release values. Squire
    attributes are +90, not 78. Small-node stats are known only from pre-release sources; their path placement is
    still open.
11. Knight fallback only: Summon Squire Spirit cost, and Waves of Justice damage (Honourbound). Still open.
12. **Resolved 2026-12-10:** Master at Arms tree published (official news post); transcribed with graph and costs.
13. Master at Arms open items: see D4 (changing picks, per-set masteries, third set, Blood of the Arena level,
    Conviction + Haemorrhage).
13b. **Blood Loss** = accumulated physical damage over time on a target (bleeding included); payoffs read it
    ([poe2db](https://poe2db.tw/us/Blood_Loss)). Blood of the Arena adds to it but does not inflict Bleeding.

**Campaign (`VERIFY-1.0`, see knowledge/poe2/campaign.md)**
14. Every Act 1–4 reward location used above (passive points, Spirit, res, Venom Crypts, Halls of the Dead, Prison,
    Kaimana, Valley of the Titans).
15. **Mostly resolved 2026-12-12** (PoB data + Mobalytics quest trackers, knowledge/poe2/campaign.md §1b): Spirit is
    +30 Freythorn (Act 1), +30 Azak Bog (Act 3; one guide says Matlan Waterways), +40 in Act 5 (tracker: Blighted Crypt;
    PoB: Kriar Village). Quest points: the trackers list 11 rewards of +2 (Act 4 Captain Hartlin and Yama, Act 5 Den of
    Pleasure and Grand Arena, Act 6 Oriana's Dream); PoB counts 12. Still open: +5% life.
16. Second-trial location and level for the 1.0 6-act layout. (One unsourced boosting site says Sekhemas in Act 2 and
    Chaos in Act 3, as in 0.5.) The official notes only say Interlude content "has been moved elsewhere in the game".
17. Campaign resistance penalties in 1.0. All life/res stage targets here are `[Estimate]` from 0.5 melee norms.
18. Uncut Spirit Gem level from the King in the Mist (needs level 4+ for Seething Metal).

**Stances and supports (launch day, see [research](research/stances-and-supports-1.0.md))**
19. **Resolved 2026-12-15 (your test): no, the stance survives the swap.** Original question: does a weapon-set swap end Ready / Blood / Sand Stance? This decides whether Bloodied Blade (Ruin set) →
    Perforate / Charged Slash (another set) keeps the stance. p4wnyhof's boss combo implies it does. **Test:** pin
    Bloodied Blade to Set 1 and Charged Slash to Set 2, hold Bloodied Blade, press Charged Slash: do you get the spin?
20. ~~Are supports character-unique?~~ Settled: reusable across skills, not twice on one gem.
21. Innervate's "50% less chance to Shock": is Shock uptime on Charged Slash still near-permanent?
22. Perforate Blood Nova / Sand Disk numbers: 312% / 326% (sword-gems.md) vs 121–265% / 71–156% (poe2db).
23. Supports to test: Amplification (Charged Slash), Electromagnetism (pack clear), Cleaving Stance (Bloodied Blade),
    Blade Eruption (Earthrend), Wind Blades on Rending Dash (phase 2). Never put Blood Reave on a bleed applier.
24. **Resolved in PoB (2026-12-12, late), except (f):** (a) EA II beats Innervate at Lv 16 even with Innervate always
    on (314 vs 311; 260 with it off); (b) Ancestral Call I/II and Rageforged II add 0 single-target, Close Combat II
    +18%, Elemental Penetration stays 5th (30.8k at Lv 85); (c) Rage III +8% Bloodied Blade DPS; (d) Ancestral
    Crescendo + Brutality II add 0, Perforate supports unchanged; (e) War Banner planted +28.8%, Seething Metal only
    with Earthrend. All `[PoB-dev]`. pob-leveling.txt and both `.build` files are updated. Still open: (f) Giant's
    Blood on a Regalia Longsword with Manifold Master only, and whether PoB's Ancestral Boost (extra targets only)
    matches the game; if a boosted Strike also hits harder in game, Ancestral Call II comes back into the plan.
25. **New 2026-12-12 (ladder):** can the same support go on two skills in 1.0? Top characters do it (Duelistlox: Rapid
    Attacks II and Ancestral Call II on Charged Slash and Bloodied Blade; GaulShattering: Tireless, Raging Cry and
    Cooldown Recovery II on three warcries). Check in game: try to socket a second copy. If it works, update
    `knowledge/poe2/mechanics.md` §1 and add Rapid Attacks II to Bloodied Blade.
26. **New 2026-12-12:** does a Tower Shield give Parry? Duel_WASD has Parry socketed with 2H sword + Ezomyte Tower
    Shield; the KB says only Buckler/Targe off hands (or sword pairs) grant it.

**Re-check after launch / the first hotfix**
- poe2db gem tables → redo the A vs B (bleed) comparison in theorycraft.md.
- PoB 1.0 release (or upstream baseFlags fix) → re-import pob-leveling.txt, re-check every `[PoB-dev]` number and
  re-export the two in-game `.build` files from the release build.
- poe.ninja after week 1: if Charged Slash Duelists are absent from the top ladders, check for a hidden weakness;
  look at what Master at Arms players run.

**Parry swap (2026-12-12)**
- P1. Parried is 50% more Attack damage taken, 2 s (your tooltip). Still unknown: does it scale with Parry's gem level, and does it apply to bleed?
- P2. Does Parried survive the swap back to the 2H, and for how many seconds? Does Charged Slash really leave it up?
- P3. Parry is a gem in PoB's data (supports pass its compatibility test). Confirm in game that the support sockets show on it.
- P4 (2026-12-13). Perforate from Blood Stance on the 2H set: does the Blood Nova fire, and how big is the bleed on a boss
  (tooltip) compared with a Charged Slash tap? Does Parried boost it? PoB's Blood Waves numbers are the most generous part
  of this plan.
- P5. How do you get Blood Stance without Parry (2H only): is a Rending Dash kill's Frenzy Charge enough for Bloodied Blade,
  and does Sand Scour on a Primed enemy reliably give Sand Stance? Both are datamine only.

**Phases and sets (2026-12-14)**
- `VERIFY-set-dup`: can one node be allocated in two weapon sets at once? Guide sites say yes `[COMMUNITY]`; PoB can't
  model it. **No longer needed for the plan** (review 2026-12-14: Set 1 and Set 3 hold different nodes). If yes, the 2H
  chain could sit in both Set 1 and Set 3 for free (option C costs 7 regular points without it: +39% Perforate at Lv 65).
- Earliest gate: **done** (review 2026-12-14): Lv 65 with 1H + Targe on Set 1 = gate step 1 (−41% Perforate, +93% EHP; item set in PoB);
  the pivot itself stays at Blood of the Arena + third trial.
- `VERIFY-1.0` uncut gem drop levels (pre-1.0 wiki: supports level 2 from area 16, 3 from 33, 4 from 45, 5 from 55):
  note the area level of the first uncut support of each level you find, and shift the Supports by stage table.
- `VERIFY-same-item`: can the same 2H sword be equipped in Set 1 and Set 3 at once, or do you need a second copy? PoB
  allows it; if the game doesn't, a second, weaker 2H in Set 3 only loses Charged Slash damage.
- Gladiator's Prowess as the Phase 2 support-set opener (dual swords instead of sword + Buckler): only if Perforate in Blood + Sand Stance fires both payoffs. See
  [research](research/set3-and-gladiators-prowess.md).

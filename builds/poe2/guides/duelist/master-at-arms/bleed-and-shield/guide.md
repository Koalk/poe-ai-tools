# Storm Blade Duelist: Charged Slash campaign → bleed sword and board, PoE2 1.0.0 league starter

> **Update log (newest first).** This is the only change history. The public page ([site/index.html](site/index.html))
> is a one-page sheet of the *current* plan with a single "Updated <date>" line: when the build changes, rewrite the
> affected parts of the page (no log there) and re-embed `pob-leveling.txt`. Keep guide, page and PoB code in step.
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
> **PoB code:** [pob-leveling.txt](pob-leveling.txt): one build, **11 loadouts** from Lv 12 to Lv 85, the bleed pivot
> included (see [PoB loadouts](#pob-loadouts-one-per-milestone-2026-12-12-pob-dev)). Paste into PoB-PoE2 (Import/Export
> → Import from code) or Solved Exile (app.solvedexile.com/poe2).
> **In-game planner:** [game/](game/) has two Build Planner files: the bleed route and the Charged Slash route (see
> [In-game Build Planner](#in-game-build-planner)).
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

## Parry swap: boss and single-target plan (2026-12-12, from your play test)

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
- A weapon set point is a normal passive point that can be spent per set. Each node is **shared** (both sets) or
  **Set 1 only** / **Set 2 only**. The cost is *shared nodes + the larger of the two sets*, so Set 2's nodes are
  **free up to the size of Set 1's**. That is the whole trick: the 2H-only nodes had to be paid for anyway.
- Set nodes must connect to the start through shared nodes or their own set's nodes (not through the other set's).
  Keystones and jewel sockets cannot be set nodes.
- Each skill uses its pinned set's weapons and nodes. Quest points available per set: 8 at the end of Act 2, 10 / 12 at
  the Act 3 stops, 16 after Act 4, 22 after Act 6, 24 total (+6 from Manifold Master). The split below stays inside the
  campaign-only numbers.

| Loadout | Set 1 only (2H: boss kit) | Set 2 only (1H + Buckler: support) | Set 3 only (2H: Charged Slash clear) | Points |
|---|---|---|---|---|
| 03-05 | Overwhelm and its 5 Two Handed Damage nodes (6) | Combatant and its 2 Block and Parry Debuff Magnitude nodes (3), Grandstanding and its 2 Warcry Duration nodes (3) | **Forces of Nature, Lightning Penetration, 4 Elemental Attack Damage (6)**; Charged Slash pinned here | 6 / 6 / 6, cost 6 |
| 06 | Overwhelm path (6), Colossal Weapon, the elemental branch (Flash Storm, Forces of Nature and 6 more, 8) = 15 | the 6 above + Reverberating Parry chain (3 Parry nodes + notable) + Full Counter chain (2) + 2 Warcry Area = 14 | – (Charged Slash back on Set 1) | 15 / 14 |
| 07 | same, 14 (the extra Elemental Attack Damage is not allocated yet) | same 14 | – | 14 / 14 |
| 08-09 | Overwhelm path, Colossal Weapon, Forces of Nature branch = 12 | same minus the 2 Warcry Area = 12 | – | 12 / 12 |
| **10 pivot** (1H + Targe) | **Perfectly Placed Knife** and its 4 path nodes (5) | **same 1H sword + Buckler**: Grandstanding chain (3), Full Counter chain (2) = 5; Combatant and one Block and Parry node become shared | – | 5 / 5 |
| **11** | + Coated Arms and its 3 One Handed Damage nodes = 9 | + **Reverberating Parry** chain (4) = 9 | – | 9 / 9 |

**Set 3 in the campaign (2026-12-14, `[PoB-dev]`):** Charged Slash clears from Set 3, which holds the elemental
branch for free (6 nodes, the size of the other sets). Charged Slash **+12% at Lv 30 (1,028 → 1,154), +12% at Lv 37
(1,680 → 1,881), +11% at Lv 45 (2,352 → 2,601)**, no extra points; Perforate and Bloodied Blade on Set 1 are
unchanged. Flash Storm (the 7th node) would add another +9% for 1 point; it comes in Set 1 at loadout 06. From 06
Set 1 holds the branch and the 2H chain together, so Charged Slash moves back to Set 1 and Set 3 is spare (respec the
6 Set 3 points into Set 1). Keeping Charged Slash on Set 3 from 06 on needs the same node in two sets
(`VERIFY-set-dup`, see [research](research/set3-and-gladiators-prowess.md)).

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
  at the first trial (Manifold Master). Charged Slash is a Strike `[PoB data]`, so Ruin's splash works on it. In 06-09
  Charged Slash is back on Set 1 and loses the splash unless `VERIFY-set-dup` lets it stay on Set 3. Phase 2 keeps
  the same three picks (Set 3 = optional clear copy with Ruin). Unverified: that a mastery is active only while its own
  set is, and whether a pick can be changed later; test in game (P7).
- At the pivot (loadouts 10-11) the 2H nodes and the elemental branch are refunded and **every set is re-planned for
  Phase 2**: Set 1 = damage (Perforate's own nodes), Set 2 = the **same support set as Phase 1** (weapons, Parry and
  Intimidate, Parry/warcry notables), Set 3 = optional clear copy. No set stays for a Phase 1 skill. See
  [The gate and the two phases](#the-gate-and-the-two-phases-2026-12-14).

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

**Perforate Blood Waves on the 2H set, per loadout `[PoB-dev]`, re-measured 2026-12-14 on the Overwhelm-first trees** (Blood Stance, the Blood Nova stat set only: no
Parried bonus, no drill or strikes, Standard Boss Lv 83; Charged Slash is the tap DPS from the same loadout):

| Loadout | Sockets and supports on Perforate | Charged Slash | Perforate (hit + bleed) |
|---|---|---|---|
| 03 Lv 30 | 2: Open Wound, Rapid Attacks I | 1,028 | **1,747** (1,423 + 324) |
| 04 Lv 37 | 3: + Deep Cuts I | 1,680 | **2,162** (1,522 + 640) |
| 05 Lv 45 | 3: same | 2,352 | **3,027** (2,128 + 899) |
| 06 Lv 53 | 4: Open Wound, Rapid Attacks II, Deep Cuts I, Heavy Swing | 6,826 | 6,068 (4,393 + 1,674) |
| 07 Lv 65 | 4: same | 9,333 | 8,658 (6,052 + 2,606) |
| 08 Lv 75 | 5: Deep Cuts II, Heft, Open Wound II, Heavy Swing, Close Combat II | 18,386 | **22,564** (12,409 + 10,156) |
| 09 Lv 85 | 5: same | 30,841 | **29,536** (19,675 + 9,861) |

So on a 2H sword Perforate from Blood Stance is level with a Charged Slash tap, and it adds the bleed and a pack-wide
nova. With **Perfectly Placed Knife** (4 points) it reaches 36.7k at Lv 85, and with **Staggering Wounds + Non Lethal**
(9 points in total) 40.1k. Those are bleed-route nodes, so they wait for the pivot unless Perforate becomes your main.
PoB's bleed jump from Perfectly Placed Knife (+73% bleed, hit unchanged) looks too generous: treat 36–40k as a ceiling.
The groups are in PoB loadouts 03–09 (Perforate gem level equals the Charged Slash gem level) and in both planner files.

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
| **2H sword (set 1)** | Higher physical DPS than yours by about 20%, or similar pDPS with **flat lightning**; **+levels to melee skills**; local % physical; attack speed | Charged Slash converts 75% of physical to lightning, and Bloodied Blade's hit and bleed are physical, so local physical and attack speed help both |
| **1H sword (set 2)** | **Sanctuary Sword** (level 10+, Str 11 / Dex 15) or **Mortuary Sword** (level 67+, Str 57 / Dex 78): their implicit is **+1 s Parried duration** `[PoB-dev]`. The weapon's own damage barely matters (Parry hits for about 0.26k) | Parried goes from 2 s to 3 s for the price of a cheap base |
| **Buckler (set 2)** | The highest-evasion Buckler you can wear: Wooden 5, Plated 11, Iron 16, Ridged 22, Spiked 26, Ringed 33, Edged 39, Laminate 45. All need Dex only | 20% block on every Buckler. Parry adds physical damage per 5 shield armour and evasion, so a better base helps a little. A Targe replaces it in Phase 2 |
| **Armour pieces** | Life first, then resistances to 75% by maps; Strength/Dex for the equal Str/Dex your sword gems need; hybrid armour/evasion | Same priorities as the stage table in the Leveling guide |
| **Boots** | Movement speed | Highest quality-of-life item; stance channelling already costs you speed |
| **Gloves and rings** | Flat lightning damage to attacks | Added to every Charged Slash hit |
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
| 1 | 2H sword | Bloodied Blade, Perforate, Rending Dash; Charged Slash from loadout 06 | Conviction |
| 2 | 1H sword (Sanctuary Sword, then Mortuary Sword: **+1 s Parried** implicit) + **Buckler** (kept in Phase 2) | **Parry** and **Intimidate** (both pinned to Set 2 only, 2026-12-14) | Determination (+1 s Parried) |
| 3 | the same 2H sword (lock it in Sets 1 and 3) | **Charged Slash in loadouts 03-05** (lightning clear set); spare from 06; ends at the pivot | Ruin (Pinpoint as spare) |

Parry is gated by the buckler, so the 2H sword alone gets none. Earthrend and Seething Metal are **out of the plan**.

### Filler supports: every socket is filled in PoB (2026-12-12)

Done in all 11 loadouts. A skill gem has 2 support sockets until Jeweller's Orbs raise it; each socket now holds a
valid Tier 1–2 support, and the real support replaces it as it unlocks. PoB's own compatibility test: nothing ignored.

| Skill | Fillers (until the real one unlocks) |
|---|---|
| Charged Slash | Lightning Attunement + **Innervate** (Lv 1–10) → Elemental Armament II |
| Bloodied Blade | Rage I + **Rapid Attacks I** (T1) → Rapid Attacks II (Act 4+), + Defensive Stance (3rd socket), **Rage III** in maps. Same support as Charged Slash: repeats across skills are allowed |
| Intimidate | Tireless + **Magnified Area I** |
| Rending Dash (optional) | Momentum + **Thrill of the Kill I** |
| Parry (from Act 1 end, once you have a buckler) | **Shattering Parry** + **Prolonged Duration I**; + Vanguard I with the Greater Jeweller's |
| Engage, Rending Dash (bleed route) | Momentum + Thrill of the Kill I |
| Sword Slash, spirit gems, Blood of the Arena | no sockets |

**PoB state:** the **Parry group is disabled** in every loadout. PoB can't model the weapon swap, and an enabled Parry
stops it counting your evasion (27.9k → 26.0k EHP at Lv 85), which isn't true while you're not parrying. So the
loadout DPS numbers are unchanged. The group is there so the gems and the in-game planner list it.

### Bleed nodes and a jewel socket (2026-12-12, late) `[PoB-dev]`

**Staggering Wounds** (15% increased Bleeding magnitude, 4 points from the loadout 11 tree) and **Non Lethal** (20%
increased Bleeding duration, +1 point once you hold Staggering Wounds): both together are **+9.1% DPS (20.3k → 22.2k)**,
+18.4% bleed DPS, for 5 points. **Not for Phase 1**: Charged Slash has no bleed source, and Bloodied Blade's bleed is only
2.8–3.9k DPS. Take them in the pivot (loadout 10) and Phase 2 (loadout 11), or as soon as Perforate is your main skill.
Nothing is allocated in the loadouts yet.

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
| Perforate: Deep Cuts II, Heft, Open Wound II, Heavy Swing | Ancestral Crescendo 63%, Brutality II 62%, Deep Cuts II 37%, Heft 21%, Heavy Swing 19% | **Kept after PoB test.** Ancestral Crescendo and Brutality II add 0 single-target in PoB (Strike boost = extra targets; no physical-only gain on the hit+bleed total). Our four: 20.3k; the best ladder-style set: 20.0k `[PoB-dev]` |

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
- **Numbers at Lv 85 `[PoB-dev]`, rare gear, Standard Boss Lv 83** (loadouts 09 and 11, supports as of 2026-12-12):
  | | Main skill DPS | Life | EHP | Block / Deflect |
  |---|---|---|---|---|
  | Phase 1 (2H, Charged Slash tap, enemy Shocked) | **30.8k**; War Banner planted adds ~29% | 2,597 | 27.9k | 0 / 40% |
  | Phase 2 Set 1 (1H + Targe, Perforate Blood Waves) | **20.3k** (10.2k hit + 10.1k bleed) | 2,565 | **60.3k** | 43% / 47% |
  | Phase 2 with Giant's Blood (2H + Targe, +8 points) | 23.1k | 2,286 | 53.9k | 43% / – |

  DPS is without War Banner planted (+28.8% when planted, measured on the Lv 85 tree `[PoB-dev]`) and without
  Innervate-style conditions; the earlier 31.7k figure assumed Innervate was always up.

  The pivot now trades about a third of the damage for **more than double the EHP**. Pivot if you die, not to kill faster.
- **Budget:** day-1 trade league with zero currency: yes. Every core gem is Tier 1–5; no unique is required at any
  stage. SSF: also fine (nothing trade-dependent).
- **Leveling difficulty:** easy–medium. Easy from Act 1 (plain Charged Slash is fine); the two-button stance combo
  takes ~10 minutes to get used to.
- **Weapon sets (per phase, 2026-12-14):** Phase 1: **Set 1 = 2H sword** (boss kit: Bloodied Blade, Perforate),
  **Set 2 = 1H sword + Buckler** (Parry, Intimidate), **Set 3 = the same 2H** with the elemental branch for Charged
  Slash clear in loadouts 03-05 (from 06 Charged Slash is back on Set 1). Phase 2: Set 1 = 1H sword + Targe (every
  damage skill), Set 2 = the **same support set**, Set 3 optional. See
  [The gate and the two phases](#the-gate-and-the-two-phases-2026-12-14) and [Weapon sets](#weapon-sets-endgame).

## Viability verdict

| Horizon | Verdict | Confidence | Why |
|---|---|---|---|
| Leveling (Acts 1–6) | **Good** | `[PoB-dev]` at Lv 6, `[Estimate]` after | Sword Slash carries Lv 1–~8 (the plain Charged Slash tap is 0.65× Sword Slash until Innervate + Shock); then T1 gem, chaining projectiles, Blind + backstep defence |
| Early maps | **Good** | `[PoB-dev]` | Lv 75: 18.4k tap DPS / 21.8k EHP on example rares; Lv 85: 30.8k / 27.9k (2026-12-12 supports, banner not planted) |
| Endgame ceiling | **Good; Phase 1 hits harder, Phase 2 is safer** | `[PoB-dev]` | Charged Slash 30.8k / 27.9k EHP vs sword and board Perforate 20.3k / 60.3k (23.1k / 53.9k with Giant's Blood). The 2H Haemorrhage payoff stays unproven |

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
- **Gem tiers:** guide sites (skycoach 2026-12-06) pair a Tier N gem with an Uncut Gem of level N; one undated snippet
  says 2N−1. No official or poe2db statement found (`VERIFY-1.0`: check the Gemcutting window on day 1). Tiers `[poe2db]`:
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
  plan for 2 supports per skill until then. Lesser #1 → Charged Slash, #2 → Bloodied Blade, #3 → Earthrend (only if you
  use it); the first Greater → Charged Slash; the first Perfect → Charged Slash.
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

| Loadout | Points | Allocate | Refund | Ascendancy | DPS / Life / EHP | Res (F/C/L) |
|---|---|---|---|---|---|---|
| **01 Act 1 to Lv 12** | 15 | Armed to the Teeth → Saqawal's Talon → Saqawal's Hide → Guts and Glory | – | – | 143 (was 120) / 433 / 1.1k | 30/35/35 |
| **02 Act 1 end Lv 16** | 19 | Heavy Weaponry | – | – | 314 (was 311; 260 with Innervate off) / 597 / 1.7k | 36/38/38 |
| **03 Act 2 end Lv 30** | 38 | Prolonged Assault, **Overwhelm** (8-point path, Set 1), Combatant and Grandstanding (Set 2), **Forces of Nature branch (6, Set 3: Charged Slash)**, Careful Consideration | – | Manifold Master (Set 1 Conviction, Set 2 Determination, Set 3 **Ruin**) | **1.15k** from Set 3 (1.03k from Set 1) / 974 / 2.9k | 46/45/45 |
| **04 Act 3 first half Lv 37** | 45 | Brinerot Ferocity, Mutewind Agility | – | – | **1.88k** from Set 3 (1.68k from Set 1) / 1,157 / 4.4k | 44/57/52 |
| **05 Act 3 end Lv 45** | 57 | Redblade Discipline, Path of the Renegade, Tolerant Equipment, Insulated Treads, Strong Chin, Untouchable | **Prolonged Assault** | – | **2.60k** from Set 3 (2.35k from Set 1) / 1,362 / 9.4k | 64/63/63 |
| **06 Act 4 end Lv 53** | 69 | Backup Plan, Colossal Weapon and **the elemental branch** (Flash Storm, Forces of Nature and their 5 path nodes, 7 points) (Set 1), Reverberating Parry and Full Counter (Set 2) | – | Formative Years → **Pit Fighter** | 6.83k / 1,611 / 12.2k | 68/73/68 |
| **07 Acts 5-6 end Lv 65** | 89 | Afterimage, Defiance, Knight of Tarcus, Knight of Izaro, Knight of Chitus | – | – | 9.33k / 1,976 / 20.3k | 75/75/75 |
| **08 Early maps Lv 75** | 99 | Leather Bound Gauntlets, General's Bindings, Crushing Judgement | **Flash Storm** | Traditions → **Karui** | 18.4k (was 18.9k; 15.5k off) / 2,440 / 21.8k | 75/75/75 |
| **09 Phase 1 endgame Lv 85** | 109 | Impenetrable Shell, Effortless Grace, Prolonged Assault (back) | – | Defensive Styles → **Bait and Switch** | **30.8k** (was 31.7k; 26.0k off) / 2,597 / **27.9k** | 75/75/75 |
| **10 Pivot to bleed Lv 75** (from 08) | 99 | Perfectly Placed Knife (Set 1), Swift Blocking, Block; Set 2 keeps Grandstanding + Full Counter; **no regular node refunded** | **Set 1's 2H chain and elemental branch, Reverberating Parry (Set 2, back at 11)** | **Karui → Vaal** | 10.1k (4.8k hit + 5.4k bleed) / 2,321 / 46.0k | 75/75/75 |
| **11 Phase 2 endgame Lv 85** | 109 | Coated Arms (Set 1), Shield Expertise, Reverberating Parry (Set 2) | – | Defensive Styles → **Abundance** | **20.3k** (10.2k hit + 10.1k bleed) / 2,565 / **60.3k** | 75/75/75 |

DPS is the main skill: Charged Slash tap in 01–09 (Standard Boss, enemy Shocked, War Banner **not** planted),
Perforate Blood Waves (hit + bleed) in 10–11. Chaos res is 0% to
Lv 37, 8% from Path of the Renegade, and 56% on the endgame gear.

#### Gems per stage from Lv 10 (2026-12-12, late)

This is the plan to play. It replaces the earlier table (Innervate kept to the end, Earthrend as the default boss
skill, Seething Metal Spirit). Labels: `[PoB-dev]` measured, `[LADDER]` poe.ninja usage in that level bracket (Charged
Slash Master at Arms, 2026-12-12), `[Unknown]` not measured.

| Stage (loadout) | Charged Slash | Bloodied Blade | Other skills | Spirit |
|---|---|---|---|---|
| Lv 10–~16, Act 1 (01–02) | **Lightning Attunement + Innervate** → swap Innervate for **Elemental Armament II** when a level-2 uncut support drops | Rage I + **Rapid Attacks I** (T1) | Sword Slash on a key (0 mana) | +30 Freythorn → **Herald of Ash** (T4) |
| Lv 17–30, Act 2 (03) | Lightning Attunement + **Elemental Armament II** | Rage I + Rapid Attacks I | **Intimidate** (T3) + Tireless · optional: Rending Dash (T5), Earthrend (T3) | +30 Azak Bog → **War Banner** (T4) |
| Lv 31–45, Act 3 (04–05) | + **Rapid Attacks I** (Lesser #1, Orok Camp) | + **Defensive Stance** (Lesser #2) | Intimidate + Tireless | Herald of Ash, War Banner |
| Lv 46–64, Acts 4–6 (06–07) | Rapid Attacks I → **II**, + **Close Combat I** (T3, Greater #1) | Rapid Attacks I → **II** (T4) | same | +40 Kriar (Act 5) → **Herald of Blood** from Lv 64 (Blood of the Arena), or Seething Metal if you use Earthrend |
| Lv 65+, maps (08–09) | Close Combat I → **II** (T5), + **Elemental Penetration** (Perfect, after Flash Storm is refunded) | Rage I → **Rage III** (T5), keeps Rapid Attacks II + Defensive Stance | same | same |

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
- **Flash Storm** (30% Shock chance, 15% lightning penetration) comes in at loadout 06 with its 7-point branch (Overwhelm is taken first), carries Acts 4–6 and goes in early maps for
  **Crushing Judgement** (25% attack area damage) once Elemental Penetration is socketed.
- **The pivot (loadout 10)** refunds the two-hand and elemental picks: Colossal Weapon, Overwhelm and Forces of Nature
  (12 points) for Perfectly Placed Knife, Swift Blocking and Combatant. Respec cost is `[Unknown]` until gold costs
  are known.
- **Resistance notables stay.** Saqawal's Talon/Hide, Brinerot Ferocity, Mutewind Agility and Redblade Discipline are
  taken for their res early (Acts 1–3 have no res gear to speak of). The search keeps them at Lv 85 even though the
  endgame gear overcaps fire/cold/lightning by ~30–56%, because their other half still counts: +30% armour against
  lightning/cold/fire, 25% armour and evasion. If you want points back in maps, these are the first to re-test.

**What it costs compared with a tree built only for Lv 85:** carrying the early picks forward gave Phase 1 at Lv 85
**21.2k DPS / 27.9k EHP** (old supports; 30.8k with the 2026-12-12 supports), against 25.7k / 26.6k for a one-shot tree
built at Lv 85 (old support setup, not re-run). Phase 2 is
20.3k / 60.3k vs 24.9k / 50.5k. So a full respec toward damage in maps is worth roughly 15–20% DPS, at the cost of EHP.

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
| Boss payoff (new 2026-12-13) | **Perforate** (cut it as soon as you have the gem; Lv 14+) | Open Wound (T1) + Rapid Attacks I | Fire it from Blood Stance (Parry → Bloodied Blade, or a Frenzy Charge). PoB: 1,747 vs a Charged Slash tap 1,028 at Lv 30 (Overwhelm-first tree). More supports per stage: see [the boss payoff table](#perforate-as-the-boss-payoff-on-the-2h-set-and-what-we-checked-about-cyclone-2026-12-13-late) |
| Boss (optional) | Earthrend | Magnified Area I → Thrill of the Kill I (T1; II is T3) | |
| Movement (optional) | Rending Dash (uncut level 5+) | Momentum (T2) if spare | Usable inside Ready Stance |
| Spirit 30 | Herald of Ash | – | Clear |
| Spirit +30 (Azak Bog `[PoB data]`, VERIFY-1.0) | **War Banner** (T4) | – | Boss buff: attack damage, attack speed, accuracy |

**Passive tree** (loadout **03**): **Prolonged Assault** (16% attack damage, 16% skill duration), **Flash Storm** (30%
shock chance, 15% lightning penetration, a temporary pick), **Forces of Nature** (15% elemental penetration) and
**Careful Consideration** (100% evasion if not hit recently). Overwhelm is a Set 1 weapon set node, and Set 2 gets the
Combatant and Grandstanding clusters (see [Weapon set points](#weapon-set-points-set-1-vs-set-2)).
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
  The Readied Spin (hold Bloodied Blade on Set 1 → Charged Slash on Set 3) crosses sets: if the swap ends the stance
  (Q19), also pin Bloodied Blade to Set 3.
- 20% reduced attribute requirements on martial weapons (PoB doesn't apply this; check requirements in game).
- 6 passive points become weapon set points. Spend Set 3's on the elemental branch (Forces of Nature, Lightning
  Penetration, 4 Elemental Attack Damage): free up to the size of Set 1/Set 2, +12% Charged Slash `[PoB-dev]`.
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
| Stance | Bloodied Blade | Rage I + Rapid Attacks I → + **Defensive Stance** (3rd socket) | 3rd socket: second Lesser. Rapid Attacks makes the stance entry faster; Cleaving Stance dropped (area, not single target) |
| Boss buff | Intimidate | Tireless | |
| Optional | Earthrend / Rending Dash | as in S2 (Galvanising Blades I if a third Lesser is spare) | |
| Spirit 60 | Herald of Ash + War Banner | – | Herald of Thunder is skipped: at gem 19 it needs 147 Dex `[PoB-dev]` |

**Passive tree** (loadouts **04** at Lv 37 and **05** at Lv 45): first **Brinerot Ferocity** and **Mutewind Agility**
(+8% lightning / cold res, armour also applies to those). Then by the end of Act 3: **Redblade Discipline** (+8% fire
res, stun threshold), **Path of the Renegade** (+8% chaos res), **Strong Chin**, **Insulated Treads**, **Tolerant
Equipment** (armour/evasion, stun and ailment threshold) and **Untouchable** (15% armour, 10% block, +5 Str/Dex).
**Refund Prolonged Assault** for them. Keep checking Str/Dex for gem levels (gem 13 needs 51/51).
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

**Skills:** same as S3. When a level-4 uncut support drops, **Rapid Attacks I → Rapid Attacks II** (T4; Rapid Attacks II
was +55% at Lv 53 over the old setup `[PoB-dev]`). The first **Greater Jeweller's** (drop level 45) on Charged Slash
adds a 4th support: **Close Combat I** (T3; +12% at Lv 53 `[PoB-dev]`; stay close, the bonus drops with distance).
The ladder's Ancestral Call I adds 0 boss damage in PoB (extra targets only). Not Lightning
Exposure or Elemental Penetration yet: with Flash Storm and Forces of Nature the enemy's lightning res is already 0.
**Passive tree** (loadout **06**): **Backup Plan** (armour/evasion), **Overwhelm** (25% two-handed damage) and
**Colossal Weapon** (12% attack area, +10 Str). Fix any Str/Dex shortfall.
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
**Skills:** unchanged from S4 (Charged Slash: Lightning Attunement, Elemental Armament II, Rapid Attacks II, Close
Combat I; Bloodied Blade: Rage I, Defensive Stance, Cleaving Stance; Intimidate: Tireless).
**Passive tree** (loadout **07**, Lv 65): **Afterimage** and **Defiance** (evasion / armour), then the three
**Knight** notables (Tarcus, Izaro, Chitus: armour against elemental hits, Deflection). Res are capped at 75% here on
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

**Skills:** Close Combat I → **Close Combat II** (T5). A **Perfect Jeweller's** (drop level 65) on Charged Slash for
the 5th support: **Elemental Penetration** (worth it once Flash Storm is refunded below). Bloodied Blade: Rage I →
**Rage III** (T5; 52% of Lv 65+ Bloodied Blade users `[LADDER]`; +8% to its own DPS through attack speed `[PoB-dev]`).
Final Charged Slash: Lightning Attunement, Elemental Armament II, Rapid Attacks II, Close Combat II, Elemental
Penetration: **18.4k** at Lv 75 and **30.8k** at Lv 85 `[PoB-dev]`, War Banner not planted (planted: about +29%).
If map packs feel slow, swap Close Combat II for Ancestral Call II (2 extra targets per boosted Strike, 0 boss DPS).
**Third ascendancy (points 5–6): small node 3 → Traditions of Combat.** Pick **Karui Artefacts** (+200 life, Guard
from mana flasks) while you're still on Charged Slash. If you're about to pivot to bleed and choices can't be changed
cheaply (`VERIFY-1.0`), pick **Vaal Artefacts** instead (10% chance to Aggravate Bleeding on attack hits, 30% reduced
attribute requirements, Life Leech also from fire damage).
**Passive tree** (loadout **08**, Lv 75): **Leather Bound Gauntlets**, **General's Bindings** (evasion → armour)
and **Crushing Judgement** (25% attack area damage); **refund Flash Storm** now that Elemental Penetration is socketed.
Loadout **09** (Lv 85) adds **Impenetrable Shell**, **Effortless Grace** and takes **Prolonged Assault** back. Jewel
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
| Charged Slash | Lightning Attunement, Elemental Armament II, Rapid Attacks II, Close Combat II, Elemental Penetration | Clear + main damage | tap **30.8k** (old setup 21.2k); about +29% with War Banner planted |
| Earthrend (optional) | Magnified Area II (T3), Thrill of the Kill II (T3), Galvanising Blades II (T3) | Boss blades, Seething Metal fuel | fissure 6.2k |
| Bloodied Blade | Rage III, Rapid Attacks II, Defensive Stance | Ready Stance entry (forward), Guard | not measured (stance button) |
| Intimidate | Tireless | Boss warcry (Empower) | not modelled |
| Rending Dash (optional) | Momentum | Movement | 2.8k per hit |
| Herald of Ash, War Banner | – | Spirit 60 (from the campaign) | War Banner planted: +28.8% to the tap; Herald of Ash: clear only (0 on the boss number) |
| Herald of Blood **or** Seething Metal | – | Spirit 30 (the Act 5 +40) | Herald of Blood in the PoB code (clear only); Seething Metal swords 12.1k if Earthrend blades are down |
| Herald of Thunder | – | dropped (needs 147 Dex at gem 19) | bolts 2.6k |

Gems are level 19/20 quality in the PoB code (+4 melee levels on the weapon, +2 on the amulet on top). All numbers are loadout 09; Rending Dash and
Herald of Thunder were measured on the earlier one-shot tree.

This is the Phase 1 final build (single set). For the endgame bleed build, see the
[Two-phase plan](#two-phase-plan-blast-the-campaign-then-bleed-with-sword-and-board) and
[Weapon sets](#weapon-sets-endgame).

### Passive tree and key notables
109 points at Lv 85 (24 quest points = weapon set points, `[PoB data]`). The tree grows loadout by loadout (see
[PoB loadouts](#pob-loadouts-one-per-milestone-2026-12-12-pob-dev)): a greedy search adds whichever notable gives the
most %DPS + 2×%EHP per point, from 531 notables within 22 steps of the Duelist start, and refunds picks that stop
paying `[PoB-dev]`. Treat it as a strong draft, not a hand-polished tree.

**Phase 1 notables (loadout 09):** Armed to the Teeth, Guts and Glory, Saqawal's Talon, Saqawal's Hide, Heavy
Weaponry, Prolonged Assault, Careful Consideration, Brinerot Ferocity, Mutewind Agility, Redblade Discipline, Path of
the Renegade, Tolerant Equipment, Insulated Treads, Strong Chin, Backup Plan, Afterimage, Defiance, Exploit,
Overwhelm, Colossal Weapon, Knight of Tarcus, Knight of Izaro, Knight of Chitus, Catalysis, Impenetrable Shell, Curved
Weapon, Leather Bound Gauntlets, General's Bindings.

**Phase 2 notables (loadout 11):** the same, minus Overwhelm, Colossal Weapon, Exploit, Catalysis, Impenetrable Shell
and Curved Weapon, plus **Perfectly Placed Knife, Swift Blocking, Coated Arms, Untouchable, Combatant, Shield
Expertise, Spiked Shield** and Effortless Grace.

22 notables are shared, so the Phase 2 respec is 6 notables plus their paths (about 20 points). The reworked **Dance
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
| Main skill | Charged Slash tap **30.8k** (21.2k with the pre-2026-12-12 supports; ~29% more with War Banner planted) | Perforate Blood Waves 20.3k (10.2k hit + 10.1k bleed) |
| Life / EHP | 2,597 / 27.9k | 2,565 / 60.3k |
| Armour / Evasion | 6,537 / 7,940 | 7,437 / 9,169 |
| Block / Deflect | 0 / 40% | 43% / 47% |
| Res (fire/cold/lightning/chaos) | 75/75/75/56 | 75/75/75/56 |
| Str / Dex / Int | 241 / 106 / 25 (needs 147 / 80 / 5) | 266 / 106 / 25 (needs 80 / 94 / 5) |
| Spirit | 100: Herald of Ash, War Banner, Herald of Blood (90), 10 free | 100: Herald of Blood 30, 70 free |
| Mana | 441, regen 17.6/s; tap **175/s** at full speed (Rapid Attacks II) | 441, regen 17.6/s; Perforate **125/s** |

#### Mana: PoB says short, play says fine
**Player report 2026-12-12:** mana is not an issue outside bosses, and a flask charge or two refills it, so the plan
carries **no mana support** and the fixes below are only for when that changes. The new supports keep the cost the
raise it a little: 175/s at Lv 85 with Rapid Attacks II and Close Combat II, from 144/s `[PoB-dev]`.
Neither main skill sustains itself on paper: Phase 1 spends 175 mana/s and Phase 2 spends 125/s against 17.6/s regen, so a
full pool lasts ~3–5 s of non-stop attacking `[PoB-dev]`. In play you won't attack non-stop, but a boss fight will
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

Both files were re-exported late on 2026-12-12 after the PoB re-run (Elemental Armament II from Lv 13, Rapid
Attacks, Close Combat, Elemental Penetration; Herald of Ash, War Banner, Herald of Blood; same stage levels) and
again on 2026-12-13 (night) with the **Perforate boss group from Lv 17** (Open Wound, Rapid Attacks, Deep Cuts, Heavy
Swing, then Heft, Close Combat II). The trees did not change.

Each passive, gem, support and gear hint carries the level range of the loadouts it is used in. A node refunded later
(e.g. Prolonged Assault at Lv 38) shows a range that ends there. To use them on another PC, copy the `.build` files
into that folder.
Limits: within one loadout the planner can't show the order of nodes (01 covers Lv 1–12 in one go: take Armed to the
Teeth first). **Quest points are weapon set points in 1.0**: from 2026-12-14 the files carry the Set 1 / Set 2 node split
(30 weapon-set nodes in the Charged Slash route); re-exported 2026-12-14 (night) with the **Set 3** nodes of loadouts
03-05 (the planner stores `weapon_set: 3`) and the Phase 2 Set 1/Set 2 split. They still don't pin skills to sets or pick per-set masteries: do that
by hand (Weapon sets section). The gear hints are the PoB example rares, not items to hunt for.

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
| Set 1 | 2H sword: boss kit (Bloodied Blade → Perforate), Conviction | 1H sword + Targe: Perforate, Bloodied Blade, Haemorrhage, Engage, Rending Dash, Conviction |
| Set 2 | 1H sword + Buckler: Parry, Intimidate, Determination | **identical** (same items, skills, notables, mastery) |
| Set 3 | same 2H: Charged Slash clear in 03-05 (Ruin), spare from 06 | optional Ruin clear copy of Set 1 (needs `VERIFY-set-dup`) |
| Tree | 92 of 10's 104 node entries are the same as 08's | |

**What the switch costs (08 → 10, `[PoB-dev]`):** **no regular passive refunded**; 7 regular nodes added (Swift
Blocking, 3 Block, Armour applies to Elemental, and Combatant + one Block and Parry node moving from Set 2 to shared);
weapon set points: Set 1's 12 (2H chain, elemental branch) become the 5-node Perfectly Placed Knife chain, Set 2 drops
Reverberating Parry (4) and one Block and Parry node until loadout 11 brings Reverberating Parry back. Gear: a 1H sword
and a Targe for Set 1; Set 2's sword and Buckler stay. Gems: Perforate already has its Phase 2 supports (Deep Cuts II,
Heft, Open Wound II, Heavy Swing) from loadout 08; Engage and Haemorrhage are new.

**The gate: switch when all of these hold.**
1. **Blood of the Arena is up**: Pit Fighter from the second trial; the skill is active from Lv 64.
2. **A Targe with life and resistances** and a 1H sword with flat physical damage, while keeping 75% resistances
   (loadout 10 stays at 75/75/75 with them).
3. **Enough points for the 7 new regular nodes**: loadout 10 has the same 99 points as 08 (Lv 75).
4. **You are dying, not killing too slowly.** At Lv 75 the switch takes EHP from **21.8k to 46.0k**, but the boss
   payoff drops from Perforate on the 2H (22.6k) to Perforate on 1H + Targe (**10.1k**). At Lv 85 it is 60.3k EHP and
   20.3k Perforate, against Phase 1's 27.9k EHP and 29.5k Perforate / 30.8k Charged Slash.

**Can the gate move earlier?** Conditions 1-3 can all be met at about **Lv 65** (end of Act 6): no regular node has to
go, and shrinking the weapon sets from 14 nodes (loadout 07) to 5 frees 9 points, enough for the 7 new regular nodes
(cost = shared + the largest set). That is `[Estimate]`: only the Lv 75 pivot is
built in PoB. Earlier than Lv 64 the bleed engine (Blood of the Arena) is missing, so don't. The cheaper damage-side
option is **Giant's Blood** (2H + Targe, 23.1k at Lv 85, 53.9k EHP, +8 points, tripled attribute requirements: a
Regalia Longsword works with Manifold Master alone), which keeps Phase 1's 2H sword and its nodes; it is the late
Phase 2 upgrade below, and 34% of Master at Arms on poe.ninja run it now `[LADDER, 2026-12-14]`.

**Phase 1, campaign (S0–S5): two-handed sword, highest base damage.** This is the guide above. Charged Slash is the
default because it's Tier 1 and needs nothing. On day 1, check whether another **non-channelled** sword skill is clearly
overtuned and swap the main skill if so. Candidates: Earthrend → Blade Plunge loop (MMOEXP budget idea), plain Bloodied
Blade. Cyclone (reported bugged at 2× damage in the LA event) and Worldcutter (reported overtuned) are channelled and
likely to be fixed; they stay off the plan. Don't invest in bleed during Phase 1: the tree has no bleed sources (L875),
Bleed I–IV supports are gone (L1235), and early bleed is the slow start that previews complained about.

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
| **Perforate** (main) | Deep Cuts II, Heft, Open Wound II, **Heavy Swing** | Blood Waves **20.3k** (10.2k hit + 10.1k bleed, loadout 11) · Drill 10.9k (mostly bleed) · Strikes don't bleed |
| Bloodied Blade | Magnified Area II | 4.7k strikes |
| Engage | Momentum | 5.2k hit |
| Haemorrhage | Culling Strike II, Rapid Attacks II | strikes 3.2k, Final Strike 2.4k hit; **rupture not modelled** |
| Rending Dash · Herald of Blood | – | Blood Loss / bleed bonus not modelled |

Support test on Perforate Blood Waves, 4th slot (one-shot tree; the order is what matters): Heavy Swing > Close Combat
II (−6%) > Swift Affliction II (−22%) > Brutality II (no gain: the damage is already all physical).

**Correction (2026-12-11):** the first Phase 2 run reported 30.0k. That config still had "enemy Shocked" on from Phase
1, and Phase 2 has no shock source. With it off, the same tree gives 22.7k; the loadout tree gives 20.3k. The table above is
loadout 11 with Shock off.

**Set 1 numbers (loadout 11):** EHP 60.3k (**more than double** Phase 1's 27.9k), 43% block, 47% Deflect, 2,565 life.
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

**Recommendation (re-planned 2026-12-14): sets per phase.** Set 2 (support) is the same in both phases; Set 1 and
Set 3 change at the gate. It costs no extra gear beyond the Phase 2 Targe and 1H sword.

| Set | Phase 1 (Charged Slash; 2H sword in Sets 1 and 3, 1H + Buckler in Set 2) | Phase 2 (bleed, after the gate; re-planned 2026-12-14) | Weapon set points |
|---|---|---|---|
| **1** | **Conviction**: boss kit, Perforate, Bloodied Blade (Lucky physical hits, Final Strikes twice); Charged Slash too from 06 | **Damage set, 1H sword + Targe, Conviction**: Perforate, Bloodied Blade, Haemorrhage, Engage, Rending Dash; clear and boss with different combos | Phase 1: 2H chain (+ branch from 06). Phase 2: Perfectly Placed Knife chain, then Coated Arms chain |
| **2** | **Determination**: Parry, Intimidate (Parried +1 s, Intimidate on kill) | **Unchanged support set**: same 1H sword + Buckler (or lock the Targe here too: 60.3k EHP while parrying instead of 39.7k), Parry, Intimidate, Determination | Parried magnitude/duration, Intimidate: Grandstanding, Full Counter, Reverberating Parry in both phases |
| **3** | **Ruin**: Charged Slash lightning clear set in 03-05; spare from 06 | **Optional clear copy** of Set 1 with **Ruin** (Strike splash for packs); needs `VERIFY-set-dup` to copy Set 1's nodes, otherwise leave it empty | Phase 1 03-05: elemental branch (6). Phase 2: a copy of Set 1 |

Rules for it:
- Keystones and jewel sockets stay in the shared tree (mechanics.md §3.2).
- Keep **Bloodied Blade → Charged Slash** (or → Perforate) on one set until you have checked that a set swap keeps
  Ready/Blood Stance. p4wnyhof's boss combo (Bloodied Blade on Set 1, Perforate on Set 2) suggests it does, but no one
  states it. That's Open question 19.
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
| 1H sword + Targe (current) | 0 | 20.3k | 2,565 | 60.3k | 43% | yes (Targe) |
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
| You die too often in maps and have currency for a 1H sword + targe (PoB: 20.3k vs 30.8k DPS, with 60.3k vs 27.9k EHP) | Switch to **Phase 2, bleed sword and board with Perforate** (see Two-phase plan) via Hooded One reshaping |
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
  early route; it skips the Charged Slash phase entirely. This guide keeps Charged Slash (PoB at Lv 85: 30.8k vs 20.3k
  for sword-and-board Perforate; since 2026-12-13 a 2H Perforate from Blood Stance is modelled too: 29.5k at Lv 85, see
the boss payoff section).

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
3b. Mana sustain (175/s and 125/s vs 17.6/s regen at Lv 85 on paper). **Player report 2026-12-12:** fine in play with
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
7. Gem tier ↔ uncut gem level rule: guide sites say tier N = uncut N, nothing official. Support tiers (Stun I,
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
19. (Your Parry test suggests **no**: confirm.) Does a weapon-set swap end Ready / Blood / Sand Stance? This decides whether Bloodied Blade (Ruin set) →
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
- `VERIFY-set-dup`: can one node be allocated in two weapon sets at once (select set 3, allocate Overwhelm while
  Set 1 has it)? Guide sites say yes `[COMMUNITY]`; PoB can't model it. If yes, Charged Slash can stay on Set 3 in
  06-09 (with a copy of the 2H chain), Set 1 gets Staggering Wounds + Non Lethal (+7% Perforate, Lv 85), and Phase 2's
  Set 3 can be a real clear copy of Set 1.
- Earliest gate: build a Lv 65 pivot loadout in PoB (from 07) to confirm the `[Estimate]` in
  [The gate and the two phases](#the-gate-and-the-two-phases-2026-12-14).
- Gladiator's Prowess as the Phase 2 support-set opener (dual swords instead of sword + Buckler): only if Q19 shows a
  stance survives a set swap and Perforate in Blood + Sand Stance fires both payoffs. See
  [research](research/set3-and-gladiators-prowess.md).

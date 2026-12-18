# Third weapon set as a lightning clear set, and Gladiator's Prowess (findings, 2026-12-14)

Answers the two questions in [next-investigation-brief.md](next-investigation-brief.md). **Applied the same night**
(see "Applied" at the end): the final numbers there replace the 7-node figures in part 1.

Labels: `[PoB-dev]` = the dev PoB (Standard Boss Lv 83, same config as the guide), `[LADDER]` = poe.ninja on
2026-12-14 ~14:30 UTC, `[COMMUNITY]` = guide sites, not GGG, `[DATA]` = PoB gem data / poe2db, `[Unknown]` = not
modelled or not sourced.

**Framing (corrected the same day, user rule in `knowledge/poe2/leveling-playbook.md` §1b/§3b):** the pivot and the
weapon sets are different things. **Phase 1** (Charged Slash, lightning, 2H) runs until the gate; at the pivot the
build becomes **Phase 2** (physical/bleed, ~70-80% of the tree shared). Weapon sets are planned per phase. So part 1
below is a **Phase 1-only** plan that ends at the gate. After the gate, all three sets are re-planned for phys/bleed
(clear / support / single target, or all three with different combos), and part 2 judges Gladiator's Prowess for a
**Phase 2 set role**, not as a replacement for the pivot.

**Local PoB fix added this session:** Gladiator's Prowess had empty `baseFlags` like the other 1.0 sword skills, so PoB
ignored the weapons. Its three stat sets now carry `attack, melee, area` (Strike) and `attack, area` (Explosion, Sand
Disks) in `PathOfBuilding-PoE2-dev/src/Data/Skills/act_str.lua`. Like the other local patches, it has to be done
again after `git pull`.

---

## 1. Set 3 as the Charged Slash clear set (Phase 1 only, until the gate)

This set exists only while Charged Slash is the clear skill: loadouts 03-08 on the bleed route (the pivot is
loadout 10, Lv ~72-75), 03-09 on the Charged Slash route. At the pivot, Set 3 is re-specced for Phase 2 like the
other two sets.

### The one thing that decides the cost

A set's own nodes are free up to the size of the largest set. The catch is that **Set 3 also needs the 2H nodes**
(Overwhelm, Colossal Weapon, the 5 Two Handed Damage nodes): they are Set 1-only today. Moving only the elemental
branch to Set 3 drops Charged Slash from **30.8k to 25.1k (−18.7%)** at Lv 85 `[PoB-dev]`.

So the plan works at no point cost only if **one node can be allocated in Set 1 and Set 3 at once**:
- Guide sites say you can put the same nodes in both sets `[COMMUNITY]`
  ([Raiddex](https://raiddex.com/en/path-of-exile-2/guides/weapon-sets),
  [ConquestCapped](https://conquestcapped.com/guides/path-of-exile-2/passive-tree/)). The game's character API stores
  a separate node list per set (`specialisations.set1/set2/set3`, read in PoB's `ImportTab.lua`), so the data format
  allows it.
- **PoB can't model it**: each node has one weapon set (`allocMode`). When PoB imports a node that is in two sets, the
  last set it reads wins. To get the numbers below I made the 2H chain shared and counted the points by hand.
- `VERIFY-set-dup` (in game, 1 minute): in the passive tree, select weapon set 3 and try to allocate Overwhelm while
  it is already allocated in set 1.

### Numbers `[PoB-dev]`

**Campaign, loadouts 03-05** (Set 1 = Overwhelm chain, 6 nodes; Set 2 = 6). Set 3 holds the 7-node elemental branch
(62510, 56818, 51336, 64140, 3985, 53965, 12337) instead of Overwhelm, and Charged Slash is pinned to Set 3:

| Loadout | Charged Slash today (Set 1) | Charged Slash from Set 3 | Cost |
|---|---|---|---|
| 03 Lv 30 | 1,028 | **1,258 (+22%)** | 1 point (Set 3 holds 7, the largest other set 6) |
| 04 Lv 37 | 1,680 | ~2,050 (+22%), from the 2026-12-13 run of the same swap | 1 point |
| 05 Lv 45 | 2,352 | **2,837 (+21%)** | 1 point |

PoB measures these directly (no duplicate nodes needed). Set 3 can't hold Overwhelm **and** the branch here (13
nodes, against 8 weapon set points at Act 2 end and 12 at Act 3 end). Perforate and Bloodied Blade stay on Set 1 and
don't change.

**Maps, loadouts 06-09** (the branch is already in Set 1 alongside the 2H chain). Set 3 = 2H chain + branch (a copy
of today's Set 1), so Charged Slash from Set 3 is **unchanged (30,840 = 30,840 at Lv 85)**. The gain is in Set 1:
the branch's slots there become free for bleed nodes. Loadout 09, Lv 85, Perforate Blood Nova:

| Set 1 (12 nodes: 2H chain 7 + 5 free) | Perforate | vs today (29,536) |
|---|---|---|
| Branch removed, nothing added | 28,574 | −3.3% |
| + **Staggering Wounds + Non Lethal** (5) | **31,637** | **+7.1%** |
| + Slicing Stance (4: three 10% bleed nodes + 40% bleed while Readied) | 31,532 | +6.8% |
| + Perfectly Placed Knife (4) | 35,773 | +21% (PoB ceiling, see below) |

Points: Set 1 = 12, Set 2 = 12, Set 3 = 12. **0 extra points**, provided duplicates are allowed.
Perfectly Placed Knife: with "enemy is Bleeding" on, its 30% increased attack damage adds 8.7% to the hit, as
expected, but PoB also adds +73% to the bleed with or without that option. It looks like double counting, so treat
35.8k as a ceiling (the guide already says this). Staggering Wounds + Non Lethal is the number to trust.

### Brief questions

1. **Cycling three sets.** Skills pinned to a set swap to it when used, and swapping has been instant since 0.3.0
   (knowledge/poe2/mechanics.md §3.1). Every skill here is pinned, so no extra key bind is needed. How to cycle three sets
   by hand is still undocumented `[Unknown]`, and nothing in this plan needs it.
2. **A second 2H sword isn't needed.** The same weapon can sit in several sets (right-click the set button;
   p4wnyhof locks one 2H sword in all three `[COMMUNITY]`). The PoB tests above used the same sword in Sets 1 and 3.
   A dedicated lightning sword for Set 3 is a late luxury: the current Storm Edge rolls both physical and lightning
   damage, so splitting them gains little for a second chase item.
3. **Measured above.** Swap cost before a boss: none in the button sequence, because Bloodied Blade and Perforate
   both sit on Set 1. Charged Slash taps on a Parried boss come from Set 3, and Parried is a debuff on the enemy, so
   it stays.
4. **Stances across a swap (Q19, P-stance).** Still unknown, and this now matters in one place: the *Readied Spin*
   (hold Bloodied Blade, then Charged Slash) would cross Set 1 → Set 3. Your Parry test suggested that a swap ends the
   stance. If it does, also pin Bloodied Blade to Set 3 (a skill can be pinned to several sets) so the spin is cast
   in one set. Trash in maps doesn't use the spin, so clearing doesn't depend on it.
5. **Masteries still hold in Phase 1, and get simpler.** Charged Slash, Perforate, Bloodied Blade and Gladiator's Prowess all
   carry the Strike tag `[DATA]`, so **Ruin on Set 3** splashes Charged Slash. **Conviction can sit on Set 1 from the
   first trial**: the guide's "Ruin on Set 1 until the boss phase" goes away, because clearing no longer uses Set 1.
   **Determination stays on Set 2** (Parry, Intimidate). P7 (a mastery is active only while its set is) is still
   untested, and the plan relies on it now. At the pivot, the masteries are picked again with the Phase 2 set roles.

---

## 2. Gladiator's Prowess

### What it is `[DATA]` (PoB 1.0 data, poe2db)

Tier 9 (uncut level 9, character level 31). It needs **dual swords**: poe2db says "Dual Swords"; PoB's weapon types
also list 2H swords, which means 2H + 2H with Giant's Blood. Tags: Strike, Area, Sustained, Channelling. It is a whirl
in which each sword hits separately, and holding it gives Ready Stance. Hitting a Parried target consumes the debuff
for a bleeding gore explosion (1.5 m), and hitting a Primed target Heavy Stuns it. You get Blood Stance after an
explosion and Sand Stance after a Heavy Stun. **With a Frenzy Charge** it explodes on hit, sends out 3 Sand Disks
**and enters Blood and Sand Stance at once**. Damage: Strike 156%, Explosion 245%, Disks 47% at gem level 20.

### PoB, loadout 11 (Lv 85), two Phase 2 Machetes in Set 2, Perforate's supports `[PoB-dev]`

| Skill (set) | DPS | Notes |
|---|---|---|
| Perforate Blood Nova (Set 1, 1H + Targe) | **20,305** | today's Phase 2 payoff |
| Perforate Sand Disks (Set 1) | 2,943 | the most a second stance could add: **+14%**, only if both stances apply to one Perforate `[Unknown]` |
| Bloodied Blade explosion (Set 1) | 11,216 | today's Blood Stance entry |
| **Gladiator's Prowess explosion** (Set 2, dual swords) | **12,086** (5.1k hit + 6.9k bleed) | needs Parried or a Frenzy Charge each time; PoB assumes every hit explodes |
| Gladiator's Prowess strike only | 4,758 | no explosion: no Parried, no charge |
| Gladiator's Prowess Sand Disks | 498 | |
| EHP / block while in the dual-sword set | **24.9k / 0%** | against 60.3k / 43% with the Targe |

So as a stance opener, Gladiator's Prowess is about as strong as Bloodied Blade (+8%). It is **far below Perforate**
as a payoff, and it costs the Targe for as long as you stand in that set.

### Ladder `[LADDER]` (poe.ninja, Conquerors of Wraeclast, 2026-12-14)

- Master at Arms, 23,501 characters: Gladiator's Prowess is a "main skill" for 21%. **Giant's Blood is 34%** (2% on
  2026-12-12) and **dual 2H swords 19%** (1%). The meta moved to Giant's Blood dual-2H.
- Gladiator's Prowess users (5,025): their main skills are **Cyclone 81%** and **Engage 78%**, and the most common
  weapon setup is still a 2H sword (66%; poe.ninja seems to show only the first set). Prowess is linked with Ancestral
  Advantage 67%, Rapid Attacks II 57%, Defensive Stance 57% and Perpetual Charge 18%. Parry is a main skill for only 8%.
- Top characters (Lv 92–94: CoW_BOAR, JohnatanRogers, Mitch_help, komudivision; Giant's Blood + Vaal/Karui):
  Gladiator's Prowess shows **0.4k to 20k** DPS, next to **Eviscerate 50–121k** and Cyclone 10–25k. Two of them link
  **Blood Reave**, so their Prowess can't bleed at all. **They use it as a stance and charge setup**, not as damage: a
  Frenzy Charge (from Engage hitting a Parried enemy, or Blood Rage) → Prowess → Blood and Sand Stance + Ancestral
  Advantage → a boosted Eviscerate or Cyclone. That is a different build from this one, and Cyclone was rejected
  on 2026-12-13.

### Brief questions

1. **Fit, as a Phase 2 set role.** It needs a dual-sword set, and two 1H swords also grant Parry
   (`CharacterMeleeSkills.lua`). Its natural place is the **Phase 2 support/setup set**: two swords with Parry,
   Intimidate, Engage and Gladiator's Prowess, giving Parried + Frenzy Charge + both stances from one set. That is
   exactly how the ladder uses it. Only one set loses its shield, and only while you stand in it: the opener windows,
   not the whole fight. The catch is the hand-off: the stances would be entered in the support set and spent by
   Perforate in the single-target set. That depends on Q19, and your Parry test suggests a swap ends the stance.
   Today's loop enters Blood Stance with Bloodied Blade in the same set as Perforate, so it doesn't have that problem.
2. **PoB data**: see above. Its Frenzy Charge behaviour and both stances are not modelled `[Unknown]`.
3. **Against Perforate and Bloodied Blade:** equal to Bloodied Blade as an opener, about 60% of Perforate as damage.
   On the ladder, the Master at Arms who use Perforate don't play Prowess for damage either.
4. **Frenzy supply.** Engage grants one when it hits a Parried enemy; Blood Rage turns Rage into Frenzy Charges; Rending
   Dash kills (per the guide). That is enough for one charge per boss window, which is also all Bloodied Blade needs.
5. **Against the pivot plan:** this is a question about one of the three Phase 2 sets, not about the pivot. The
   pivot (Phase 1 lightning 2H → Phase 2 bleed) stays. What's open is whether Phase 2's support set is
   **1H sword + Targe/Buckler** (block while parrying, Bloodied Blade opener) or **dual swords** (no block in that set,
   Gladiator's Prowess opener with both stances). On numbers alone the openers are even (12.1k vs 11.2k). The dual-sword
   set wins only if the second stance pays off (+14% at most) **and** stances survive the swap. A Phase 2 where *every*
   set is dual swords is a different question: it gives up the Targe's 60.3k EHP / 43% block in all three sets, and
   nothing here supports that.

**Side find worth a test:** **Ancestral Advantage** ("Supports Skills which can Consume Parried, causing your next
Strike or Slam after doing so to be Ancestrally Boosted") also fits **Bloodied Blade**, which consumes Parried, and
Perforate and Charged Slash are Strikes. So Parry → Bloodied Blade (Ancestral Advantage) → a boosted Perforate.
PoB models Ancestral Boost as extra targets only (open question 24f), so the single-target gain is `[Unknown]`.

---

## Recommendation

**1. Phase 1 only: use Set 3 as the Charged Slash clear set, with the same 2H sword, in two steps.** It ends at the
gate (loadout 10); Phase 2 re-plans all three sets (point 3).
- **Now, loadouts 03-05:** Set 3 = the elemental branch (7 nodes), Charged Slash pinned to Set 3 only; Set 1 keeps
  Overwhelm. **+21–22% clear for 1 point**, and Perforate is unchanged. This needs no unproven mechanic beyond the
  third set itself.
- **After `VERIFY-set-dup`, loadouts 06-09:** Set 3 = 2H chain + branch, Set 1 = 2H chain + **Staggering Wounds +
  Non Lethal**. Perforate +7% (Lv 85), clear unchanged, 0 points. If duplicates turn out *not* to be allowed, keep
  06-09 as they are: a Set 3 without the 2H chain loses 18.7% clear, and making the chain shared costs 7 points.
- Phase 1 masteries: Set 1 **Conviction from the first trial**, Set 2 Determination, Set 3 Ruin. Pinpoint is spare.

**2. Gladiator's Prowess: not the boss damage skill** (about 60% of Perforate). It **stays open as the opener of the
Phase 2 support set** (dual swords: Parry, Intimidate, Engage, Prowess), against today's 1H + Targe/Buckler with
Bloodied Blade. Decide that in the Phase 2 set plan, after two in-game tests: (a) Q19, whether a stance survives a set
swap; (b) whether Perforate in Blood + Sand Stance fires Blood Nova **and** Sand Disks (+14% at most).

**3. New task: the Phase 2 three-set plan.** The guide's Phase 2 column ("1H sword + Targe in all three") was written
before this rule. Re-plan the three sets for phys/bleed with PoB numbers, using the existing Phase 2 tree (loadout 11)
as the shared part: a **clear** set (e.g. Perforate Blood Nova / Haemorrhage / Rending Dash, area and bleed-spread
nodes, Ruin's splash), a **support** set (Parry, Intimidate, Engage or Prowess, Parried magnitude/duration nodes,
Determination), a **single-target** set (Perforate, bleed magnitude/duration nodes, Conviction). Or check whether all
three sets in constant use, with different combos, does better. Gladiator's Prowess and the support-set weapon get
decided inside that plan.

## Applied (2026-12-14, night)

Final numbers `[PoB-dev]`, Standard Boss Lv 83. Guide, PoB code, planner files and public page carry these.

| Item | Result |
|---|---|
| Loadouts 03-05, Set 3 | 6 elemental nodes (Flash Storm left out), Charged Slash pinned to Set 3, 2H sword copy in `Weapon 1 Set 3`. Clear 1,028 → **1,154** (03), 1,680 → **1,881** (04), 2,352 → **2,601** (05): +12/+12/+11%, **0 extra points**. Flash Storm adds ~+9% for 1 point (optional). The 7-node +22% above needs 1 more point. |
| Loadouts 06-09 | Unchanged (branch back in Set 1 at 06). Staggering Wounds + Non Lethal waits for `VERIFY-set-dup`. |
| Masteries | All three picked at trial 1 and kept through both phases: Set 1 Conviction, Set 2 Determination, Set 3 Ruin. |
| Loadout 10 (the pivot) | 92 of 104 tree entries same as 08; **0 regular refunds**, 7 regular adds, only weapon set changes. Set 1 = PPK chain (5), Set 2 = Grandstanding + Full Counter (5). Mortuary Sword + Laminate Buckler in the swap slots; Parry and Intimidate pinned to Set 2, the damage skills to Set 1. Perforate 10.1k, EHP 46.0k. |
| Loadout 11 | Set 1 = PPK + 1H chain (9), Set 2 = Grandstanding + Full Counter + Reverberating Parry (9). Perforate **20.3k**, EHP **60.3k** (Set 2 Buckler 39.7k). |
| Phase 2 Set 3 | Optional Ruin clear copy of Set 1; needs `VERIFY-set-dup`. |
| Gate | Four-item checklist in guide.md "The gate and the two phases". Earliest gate **~Lv 65** `[Estimate]`: shrinking the sets 14 → 5 frees 9 points. Giant's Blood option measured (23.1k / 53.9k, +8 points), not adopted. |
| Gladiator's Prowess | Unchanged verdict: not boss damage; open as the Phase 2 support-set opener pending Q19 and the double-stance test. |

Still open: `VERIFY-set-dup`, Q19, the Lv 65 gate estimate (needs a Lv 65 pivot loadout in PoB), the PoB build file
itself is not saved yet (ask first).

---

## 3. Candidate: dual-Greentusk trigger set (added 2026-12-15, **pending in-game test**; guide.md unchanged)

**Idea (user):** Set 2 holds two Greentusks (unique 1H Sanctuary Sword, level 10, Str 11 / Dex 15). Its only job is to
apply Parried in an area and bank Frenzy Charges; the damage comes from the other sets. Chain: **Engage → buff skill
(Prowess, or Bloodied Blade) → swap → damage skill**. It replaces Parry's dash-and-channel as the Parried source and
could also serve clear (Cyclone or Charged Slash on the 2H set, entered in both stances).

**Item text `[PoB-dev ModItemExclusive.lua, poe2db]`:** "Engage applies Parried on Hit while in Off-hand" · "Hits do not
remove the Parried Debuff while in your Main Hand" · "All Hits count as Consuming the Parried Debuff while in your Main
Hand" · Parried lasts +1 s. Only **Engage** is named as an applier; Gladiator's Prowess and Slicing Winds have no
"apply Parried" line (Prowess consumes it; Slicing Winds spends all charges for a buff).

**Data `[PoB-dev]`:** Engage is Tier 1, 1H/2H swords. Frenzy Charges per consume: **1 at gem level 1, 2 at gem levels 8-10**
(char level 26 / 31 / 36); poe2db says the range is 1-3, higher levels `[Unknown]`. Prowess consumes **1** charge (both
stances + explosions + Sand Disks), Tier 9, dual-wield only, gem level 9 = char level 31, level 10 = 36. Mana at gem
level 9 / 10: Engage 26 / 29, Prowess 24 / 26. Cyclone: Tier 7, "Dual Swords, Two Hand Sword", gem level 7 = char level 22;
in Blood or Sand Stance it sends blood waves / sand disks for the first seconds of the channel.

**Result of the user's own test (2026-12-15): a stance entered in one weapon set survives into the next skill even if that
skill uses another set.** This answers Q19, and the old objection to a dual-sword support set (stance hand-off) is gone.
(guide.md L1367-1369 and L1617-1619 still call Q19 open; not yet updated.)

**Also from the user:** two 1H swords grant Parry, but not the active dash-and-apply version a shield gives; with
Greentusk that doesn't matter, Engage applies Parried.

### Cyclone reopened for clear (explicit)
Cyclone was rejected on 2026-12-13 ("too tricky to keep clear speed up"; PoB: plain Cyclone about half of Charged Slash,
`[LADDER]` most common main skill at Lv 20-40). New evidence: stances survive set swaps and a trigger set can enter Blood
and Sand Stance in one move (Prowess with a charge). Blood-Enhanced Cyclone showed 75.7k at Lv 85 in PoB, probably
over-counted; Sand-Enhanced 7.6k. **Not adopted**; only a test candidate for Set 3 clear.

### Lv 31-36 kit to test (gem level 9, area ~32-35; 10 from char level 36)
| Set | Weapons | Skills |
|---|---|---|
| 2 (trigger) | 2 x Greentusk | **Engage** (2 charges per consume at gem 8+), **Gladiator's Prowess** (consumes 1 charge, both stances), Intimidate |
| 1 (boss) | 2H sword | Perforate, Bloodied Blade (spends 1 charge: Blood Stance) |
| 3 (clear) | 2H sword | Charged Slash (current); Cyclone as the test alternative |

Chains: **boss** Engage (Parried + 2 charges) → Prowess (1 charge: both stances, bleed explosion) → swap Set 1 → Perforate;
the spare charge → Bloodied Blade. **Clear** Engage on the pack → Prowess → swap Set 3 → Cyclone or Charged Slash.
Gem supply is the limit at this level: one guaranteed Lesser Jeweller's Orb, Prowess needs a level 9 uncut skill gem
(area 32-33), and Perforate/Charged Slash come first in the cut order.

### Tests (in this order)
1. Engage with off-hand Greentusk: does the explosion put Parried on the whole pack, or only the struck target?
2. Charges per Engage with both swords (expected 2 at gem 8+); do both weapon hits count?
3. Parried duration with two copies (+1 s each, or +1 s total)?
4. Prowess with main-hand Greentusk: does every hit explode without removing Parried?
5. Cyclone / Perforate entered from both stances after the swap: does it fire waves and disks?

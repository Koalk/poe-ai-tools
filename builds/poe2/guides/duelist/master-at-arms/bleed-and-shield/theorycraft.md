# Sword archetypes in PoE2 1.0.0: patch theorycraft (pre-launch)

> **Updated 2026-12-12 (late, PoB re-run):** the final Charged Slash supports (LA, EA II, RA II, Close Combat II,
> Elemental Penetration) give Phase 1 **30.8k** at Lv 85 (was 21.2k; War Banner planted adds +28.8%), so the pivot is
> now a defence-for-damage trade. See [Launch review 2026-12-12](#launch-review-2026-12-12-player-feedback-at-lv-12-pob-dev--community-data).
>
> **Superseded in part (2026-12-11):** PoB's dev branch now runs both phases. Results (leveling loadouts 09 and 11): Charged Slash
> tap 21.2k DPS / 27.9k EHP vs Perforate sword and board 20.3k / 60.3k at Lv 85. Damage is about even; the pivot more
> than doubles EHP. (An earlier 30.0k for Perforate had "enemy Shocked" left on by mistake.) Bleed comes from Perforate itself (Bleed I–IV are gone), and
> the 2H Haemorrhage set is unproven. See guide.md "Stats snapshot" and "Phase 2 in PoB". The patch-math below
> stays as the reasoning record.
>
> **Written:** 2026-12-08 · **Updated:** 2026-12-10 (Master at Arms tree published, weapon-set plan, new 1.0 supports,
> passive tree status) · **Calc engine:** Patch-math + poe2db datamine only.
> **PoB:** not usable. PoB-PoE2 has no 1.0 support (latest release v0.24.0, 2026-12-08; dev commits on 2026-12-10 are
> fixes only), and the `pob` MCP failed to connect on 2026-12-10. No number in this file is `[PoB]` or `[PoB-sim]`.
> Old-patch simulation isn't possible either: swords, the Duelist and every sword skill are new in 1.0.
> **Passive tree:** the 1.0 tree data is **not public**. GGG's export repo (grindinggear/poe2-skilltree-export) is
> still on 0.5.5 (checked 2026-12-10); expected shortly before release (L848). See "Passive tree" below.
> **Launch-day re-check list:** [the last section](#launch-day-re-check-list). Re-run this file once the datamine is
> complete.

## Launch review 2026-12-12 (player feedback at Lv 12, PoB-dev + community data)

Player report: Sand Scour's backstep breaks the flow through maps, Charged Slash's supports "don't do much", mana is
fine outside bosses. Questions: better T1/T3 skills, Titan's Grip, and what to do with Manifold Master's third set.
Community sources and their trust: [research/community-1.0-launch.md](research/community-1.0-launch.md).

### Verdicts

| Question | Verdict | Confidence | Reason |
|---|---|---|---|
| Replace Sand Scour as the Ready Stance entry | **Yes: Bloodied Blade (T1)** | `[PoB data]` text + poe.ninja + 3 guides | Bloodied Blade "whirls forward" and enters Ready Stance when held, so the combo moves you toward the pack instead of back. 92% of 5,058 Charged Slash Master at Arms on poe.ninja run it. Sand Scour becomes an optional boss stun finisher |
| Charged Slash supports | **Lightning Attunement + Innervate**, then Elemental Armament II, Rapid Attacks II, Elemental Penetration | `[PoB-dev]` | +20% at Lv 12, +32% at Lv 45, +55% at Lv 53, **+49% at Lv 85** over the old set (Chain I/II and Lightning Exposure add 0 to hit damage in PoB) |
| Titan's Grip in 1.0 | **Exists as Giant's Blood**; worth it only for Phase 2 (2H + Targe) after Vaal Artefacts | `[PoB-dev]` + `[Estimate]` on requirements | 8 points, +13.9% Perforate DPS, −10.9% life/EHP, keeps 43% block and Parry. 2H + 2H gives up block and Parry |
| Third weapon set | **Real. Use it with the same weapon in every set**, different mastery per set | `[PoB data]` + live characters | Gains a mastery and 30 weapon set points per skill group for no gear cost. A mace or spear set adds nothing this build lacks (Parry already breaks armour; Rending Dash already cashes in Blood Loss) |
| Pivot to bleed sword and board | **Now a defensive trade, not a damage-neutral one** | `[PoB-dev]` | With the new supports Phase 1 is 30.8k vs Phase 2's 20.3k (Giant's Blood: 23.1k), for 27.9k vs 60.3k EHP |

### Charged Slash support test `[PoB-dev]`

Method: a local `supportrank` hook swaps the supports of one skill group, recalculates and reads the main skill's DPS
(loadout config: Standard Boss, act res penalty, enemy Shocked, enemy 30% lightning res unless noted). Tap = the plain
slash, the main-skill number of every loadout.

| Loadout (sockets) | Old supports | DPS | New supports | DPS | Change |
|---|---|---|---|---|---|
| 01 Lv 12 (2) | Innervate, Chain I | 119.6 | **Lightning Attunement, Innervate** | 143.2 | +19.7% |
| 01 Lv 12 (2), enemy 0% res | Innervate, Chain I | 163.7 | Lightning Attunement, Innervate | 197.4 | +20.6% |
| 01 Lv 12, spin projectiles | Innervate, Chain I | 69.5 | Lightning Attunement, Innervate | 83.0 | +19.4% |
| 05 Lv 45 (3) | Innervate, Chain I, Rapid Attacks I | 2,313 | **+ Elemental Armament II** (no RA) | 3,056 | +32.1% |
| 06 Lv 53 (4) | Innervate, Chain I, Rapid Attacks I, Lightning Exposure | 4,624 | **+ Rapid Attacks II** | 7,162 | +54.9% |
| 09 Lv 85 (5) | Innervate, Chain II, Rapid Attacks II, Lightning Exposure, Elemental Penetration | 21,207 | LA, Innervate, EA II, RA II, Elemental Penetration | 31,692 | +49.4% |

The Innervate rows above have its "killed a Shocked enemy recently" condition **on** (always up). The re-run below
turns it off and replaces Innervate.

Single supports at Lv 12 (no other support, 30% res): none 96.1 · Innervate 119.6 · Lightning Attunement 119.6 ·
Elemental Armament II 115.6 · Elemental Armament I 111.6 · Elemental Penetration 130.1 (0 against 0%-res packs) ·
Concentrated Area 124.4 (smaller area) · Rapid Attacks I 109.5 · Amplification 100.9 · **Chain I, Magnified Area I,
Momentum, Stun I, Lightning Exposure-type and conditional supports: +0** (PoB). That matches the player's report: Chain
I only adds one chain to the spin projectiles, and nothing to the tap.

Second-order notes:
- Elemental Penetration and Lightning Exposure add **0** at Lv 45–65, because Flash Storm + Forces of Nature already take
  the enemy's 30% to 0 (penetration doesn't go below 0). They come back after Flash Storm is refunded at Lv 75, which
  is why Elemental Penetration is the 5th support, not the 4th.
- Mana cost per second: 144/s with the first new set, 175/s with the final set (Rapid Attacks II, Close Combat II). The player reports mana is fine with a flask, so no
  sustain support is planned.
- poe.ninja agrees: Charged Slash Master at Arms link Elemental Armament II 85%, Lightning Attunement 74%, Rapid Attacks I
  41%, Innervate 8%, Chain II 11% (5,058 characters, 2026-12-12).

### Stance-entry skill test (Lv 12, gem 4, no supports) `[PoB-dev]`

| Skill (tier) | DPS | Moves you | Enters Ready Stance | Notes |
|---|---|---|---|---|
| Sand Scour (T1) | 109.7 | **back** (backstep) | yes (Sand Stance on Heavy Stun / Frenzy Charge) | Blind, Heavy Stuns Primed targets |
| **Bloodied Blade** (T1) | 98.7 | **forward** (whirl) | yes (Blood Stance on Parried / Frenzy Charge) | Two Strikes; gore explosion only on Parried targets |
| Engage (T1) | 109.7 | stab | no | Needs a Parried target for its explosion (Parry needs a shield or a 1H sword off hand) |
| Haemorrhage (T3) | 56.3 | no | uses it (instant Final Strike) | Bleed payoff; no bleed source in Phase 1 |
| Earthrend (T3), Intimidate / Infernal Cry (T3 warcries) | – | no | no | Warcries Empower attacks; Ruin makes them Empower one more |

PoB models neither Rage (Rage I) nor Intimidate's or War Banner's buffs on Charged Slash in these loadouts, so those are
community-backed, not PoB-backed.

### Giant's Blood and the endgame sets `[PoB-dev]`, loadout 11 (Perforate, Lv 85)

| Set 1 weapons | Points | Perforate DPS (hit + bleed) | Life | EHP | Block |
|---|---|---|---|---|---|
| Machete (1H) + Runeforged Soaring Targe (current) | 0 | 20.3k | 2,565 | 60.3k | 43% |
| Balanced Longsword (2H, same-tier mods) alone | 0 | 21.4k (+5.4%) | 2,387 | 24.4k (−60%) | 0% |
| **Balanced Longsword + Targe with Giant's Blood** | +8 | **23.1k (+13.9%)** | 2,286 | 53.9k (−10.7%) | 43% |
| 2H + 2H (Giant's Blood dual wield) | +8 | PoB can't place a 2H in the off hand: `[Unknown]` | | | 0%, no Parry |

Attribute requirement for the Giant's Blood row (PoB doesn't parse the Master at Arms reductions), Balanced Longsword
104 Str / 74 Dex `[PoB data]`:

| Reductions | Str | Dex | Loadout 11 has 266 / 106 |
|---|---|---|---|
| none (×3) | 312 | 222 | fails both |
| Manifold Master 20% only | 250 | 178 | Dex short by 72 |
| Manifold 20% + Vaal Artefacts 30%, additive (×1.5) `[Estimate]` | 156 | 111 | Dex short by 5 |
| Manifold + Vaal, multiplicative (×1.68) `[Estimate]` | 175 | 124 | Dex short by 18 |

So Giant's Blood is a **post-Vaal Artefacts** upgrade that needs ~20 more Dex on gear. A Dex-light 2H sword base
lowers this further.

### Three weapon sets: what each candidate weapon adds

| Set 3 candidate | Adds | Already covered by | Verdict |
|---|---|---|---|
| Same sword, different mastery (p4wnyhof's setup) | A mastery + 30 weapon set points for the skills pinned to it | – | **Take it** |
| 2H mace: Armour Breaker (T3), Fully Broken Armour = +25% phys damage taken | Armour break on bosses | Parry + **Shattering Parry** + Armour Demolisher I on the Targe set (p4wnyhof) | Only for a 2H build without Parry |
| Spear: Blood Hunt (T7, consumes Bleeding), Rake | Another Blood Loss payoff | Rending Dash (70% of Blood Loss), Haemorrhage | No |
| Dagger: Shroud (T1, 9 s cooldown) / Talisman: Pounce | Movement | Rending Dash (5 s cooldown, usable in Ready Stance) | No |

### Leveling plan from Lv 10 (2026-12-12, late), PoB re-run `[PoB-dev]`

The player's goal is a smooth campaign, not top-ladder numbers. First applied as text from the ladder, then tested in
PoB and corrected where PoB disagreed (Ancestral Call → Close Combat). Applied in guide.md ("Gems per stage from Lv 10")
and in pob-leveling.txt loadouts 02–09.

| Socket / slot | Before | Now | Evidence |
|---|---|---|---|
| Charged Slash 2nd (Lv ~13+) | Innervate | **Elemental Armament II** once a level-2 uncut support drops | Lv 16: EA II 314 vs Innervate 311 (always on) / 260 (off) `[PoB-dev]`. Innervate also has −50% Shock chance. 79% vs 8% at Lv 20–35 `[LADDER]` |
| Charged Slash 3rd (Lesser, Act 3) | Elemental Armament II | **Rapid Attacks I** | Lv 45: 2,837 vs Innervate 2,509 (off) / 3,056 (on); Close Combat I 2,815; Ancestral Call I 2,509 (+0) `[PoB-dev]` |
| Charged Slash 4th (Greater, Lv 45+) | Rapid Attacks II | RA I → **II** + **Close Combat I** (T3) | Lv 53 on LA/EA II/RA II: CC I 6,607 (+12%), CC II 6,969 (+18%), Innervate 5,884 off / 7,162 on, Ancestral Call I/II 5,884 (+0), Rageforged I +0, EP +0 `[PoB-dev]` |
| Charged Slash 5th (Perfect, maps) | Elemental Penetration | CC I → **II** (T5) + Elemental Penetration | Lv 85: EP + CC II **30,841**; EP + Innervate (off) 26,024; EP + AC II 26,024; CC II + Innervate (off) 26,576; EP + Lightning Exposure / Rageforged II 26,024; EP + Elemental Focus 31,999 (rejected: no Shock) `[PoB-dev]` |
| Bloodied Blade | Rage I, Defensive Stance, Cleaving Stance (Lesser #3) | Cleaving Stance from **Lesser #2**; Rage III (T5) in maps | Lv 85 own DPS: Rage I 8,558 (1.59 attacks/s), Rage III 9,253 (1.72/s, +8%) `[PoB-dev]` |
| Spirit 30 / 60 / 100 | Seething Metal / Herald of Thunder / free | **Herald of Ash / War Banner / Herald of Blood** (Seething Metal only with Earthrend) | Each adds 0 to the tap except **War Banner planted: 26,024 → 33,520 (+28.8%)** `[PoB-dev]`. Herald of Thunder needs 147 Dex at gem 19 |
| Earthrend, Rending Dash | Core | **Optional**; Earthrend removed from loadouts 02–09 | 13–18% and 14–26% on Charged Slash `[LADDER]` |
| Perforate (10–11) | Deep Cuts II, Heft, Open Wound II, Heavy Swing | **Unchanged** | 20,305 (10.2k hit + 10.1k bleed). Ladder-style mixes: Brutality II + DC II + Heft + Heavy Swing 19,969; CC II + Brutality II + DC II + Heft 18,867; Ancestral Crescendo + Brutality II + DC II + Heft 15,745 `[PoB-dev]` |

Why Ancestral Call shows 0: PoB applies an Ancestral Boost on a **Strike** as 2 additional strike targets (on a Slam it
is 30% more damage and 25% more area), so it helps packs, not a single boss. If the game does more than that, the
in-game test in open question 24 brings it back.

Per-loadout Charged Slash tap after the re-run (Standard Boss, enemy Shocked, War Banner not planted), old set with
Innervate always on / off in brackets: 02 314 (311 / 260) · 03 1,258 (1,244 / 1,027) · 04 2,049 (2,181 / 1,793) ·
05 2,837 (3,056 / 2,509) · 06 6,607 (7,162 / 5,884) · 07 9,333 (10,128 / 8,308) · 08 18,386 (18,906 / 15,519) ·
09 30,841 (31,692 / 26,024). Life and EHP unchanged. The new set beats the old one everywhere when Innervate isn't
up (bosses), and loses 3–8% in 04–08 when it is (packs). The compat check passes for all 11 loadouts.

### Ladder time series (poe.ninja time machine + level brackets, 2026-12-12 evening) `[LADDER]`

Method and full tables: [research/community-1.0-launch.md](research/community-1.0-launch.md#ladder-over-time-and-by-level-poeninja-pulled-2026-12-12-1730-utc).
This is usage data; PoB results for the same questions are in the section above.

| Question | Data | Verdict for our plan |
|---|---|---|
| Stance button | Bloodied Blade 96% (Lv 20–35) → 87% (65+) → 100% (80+) of Charged Slash Master at Arms | Confirmed |
| 2nd Charged Slash support | EA II 79% at Lv 20–35, Innervate 8% (20% at Hour 6, then dropped) | Swap Innervate → EA II once a level-2 uncut support drops. PoB at Lv 16: EA II ahead even with Innervate always on |
| Late supports | Ancestral Call II (T5) 60% at 65+, 100% at 80+; Elemental Penetration 5% / 17% | PoB: AC II adds 0 single-target; Close Combat II (+18%) and EP (5th) kept |
| Spirit | War Banner 22% → 44% → 61% → 75%; Seething Metal 5% → 2% | PoB: War Banner planted +28.8%; War Banner in the plan, Seething Metal only with Earthrend |
| Rending Dash | 26% → 25% → 14% on Charged Slash, 82% on Perforate | Optional on Charged Slash |
| Giant's Blood | 0% (Hour 3) → 2% (now); 8% CS 65+, 12% Perforate 65+, 19% all 80+ | Reachable with Manifold Master alone on a Regalia Longsword (Duel_WASD). Earlier than we planned |
| Bleed pivot shape | Perforate 65+: 2H 66%, sword + shield 7% | Our sword-and-board pivot is a minority, EHP-driven choice |
| Perforate supports | Ancestral Crescendo 63%, Brutality II 62% | PoB: both +0; our four kept |
| Duplicate supports | Several top characters do it | KB rule probably wrong for 1.0; check in game |
| What the top converges on | Lv 80+: warcry/slam with 2H mace + shield (GaulShattering, Lv 89, 20k EHP) and Sunder (Prozuuuuu, 191k DPS, 4.6k EHP) | Not sword builds. No reason to change our skill, but the top end isn't Charged Slash |

## Sources used

| Source | What it gave | Trust |
|---|---|---|
| `builds/poe2/patch-notes/1.0.0/patch-notes-full.md` | Duelist skills (L40–76), player changes (L555–612), tree changes (L845–884), skill changes (L885–921), supports (L1122+) | Primary |
| `builds/poe2/patch-notes/1.0.0/new-ascendancies.md` | Knight and Master at Arms notables, transcribed from official images; Master at Arms tree graph | Primary |
| poe2db.tw gem / support / skill pages, fetched 2026-12-08 and 2026-12-10 | Gem tags, tiers, attack-damage %, costs at one displayed gem level | Datamine, pre-launch; can change |
| [research/weapon-combos.md](research/weapon-combos.md) | Spear / mace / sword comparison, existing bleed and armour-break builds | Mixed, tagged per fact |
| poecaddy.com (30 Nov), nextlevelguides.app (17 Nov) | Stance descriptions, livestream notes | Secondary; flavour and cross-checks only |

The poe2db gem pages still show **a single gem level** each (Charged Slash / Earthrend / Rending Dash / Engage at gem
13; Bloodied Blade / Sand Scour / Haemorrhage / Perforate at gem 20; re-checked Haemorrhage 2026-12-10: still no
table). Never compare a gem-13 number with a gem-20 number as if they were the same level.

## The plan being evaluated

The build has **two phases** (a pivot = respec + regear, not a weapon swap) on **one ascendancy**:

| Phase | Skills | Weapon sets |
|---|---|---|
| **A, campaign** (Lv 1 → ~65): Charged Slash "storm blades" | Charged Slash (T1), Sand Scour (T1), Earthrend (T3), Rending Dash (T5), Seething Metal (Spirit T4) | Single set: the same 2H sword in both |
| **B, maps**: bleed sword and board + 2H payoff | Bloodied Blade (T1), Engage (T1), Haemorrhage (T3), Perforate (T5), Rending Dash (T5), Herald of Blood (Spirit T4) | Set 1: 1H sword + Targe (build-up, Parry, block). Set 2: big 2H sword (Haemorrhage final strike, Rending Dash) |

Cyclone (T7) and Worldcutter (T11) were dropped at once: both are **channelled** main skills, and the user doesn't want
heavy channelling. Liberator's Chariot (Knight) is also a channel. Slicing Winds is marked **removed** on poe2db.

Class: swords are new, the 140 new Duelist passives sit in the Duelist/Mercenary area (L850), and every sword gem needs
equal Str/Dex (poe2db: 51/51 at gem 13, 86/86 at gem 20), which matches the Duelist start (11/11/7, poe2db).

## Verdict table

Verdicts per `knowledge/poe2/theorycraft-heuristics.md` §6 (new skills, so absolute ratings, not buff/nerf).

| | Leveling (Acts 1–6) | Early maps | Endgame ceiling | Confidence | One-line reason |
|---|---|---|---|---|---|
| **Phase A: Charged Slash** | **Strong** | **Good** | Unknown | `[Estimate]` from poe2db mechanics | T1 gem, 5 chaining projectiles from the readied spin; Sand Scour gives Blind + backstep + Heavy Stun |
| **Phase B: bleed S&B + 2H** | Weak start (not used) | Good | **Unknown, likely strong single target** | `[Patch-math]` on bleed, `[Estimate]` on skills | Bleed ×2 per stack in 1.0; Master at Arms adds Blood Loss, aggravation, Lucky phys; Parry gives a clean bleed + armour-break loop |
| Ascendancy: **Master at Arms** | Weak (only Manifold Master helps) | Good | **Strong for B** | `[Official]` node text, numbers partly `[Unknown]` | Only Duelist option with bleed support |
| Ascendancy: Knight (fallback) | **Strong** (×1.15 vs a lone boss from trial 1) | Good | Good for A, weak for B | `[Official]` | Boss multiplier + Squire tank, nothing for bleed |

**Pick:** Phase A for the campaign → Phase B in maps, on **Master at Arms**. Knight only if Master at Arms isn't
selectable on day 1.

## Relevant changes and facts (file:line → classification → factor)

### Ailments, damage taken and mechanics
| Source | Change / fact | Type | Factor / note |
|---|---|---|---|
| L564–565 | Bleed magnitude 30% of pre-mitigation phys hit per second (was 15%), 8 s on monsters (was 5) | Base ailment | ×2.0 per stack, ×1.6 duration `[Patch-math]` |
| L875, L1235, L1574 | Bleed sources gone from the tree, Bleed I–IV gone, chance to bleed gone from jewels / corruptions / desecrations | Source removal | Bleed must come from skills (Bloodied Blade explosion, Perforate, Haemorrhage) |
| L876, L1222 | Armour Break sources gone from the tree; Armour Break I–III become Break Endurance | Source removal | Armour break needs a skill or support (see Shattering Parry) |
| L574–575 | Fully Broken Armour: +25% increased phys damage taken (was 20%), 15 s (was 12) | Debuff | ×1.25 phys `[Patch-math]`; applies to bleed if "physical damage taken" covers DoT `[VERIFY]` |
| L577 | Impale easier to apply, cap 20 (was 60) | Mechanic | Malice mastery: Empowered Attacks Impale |
| L557 | Corrupted Blood reworked: extra life loss when taking damage (doubles life lost up to the stored amount) | Rework | Malice mastery: Ambushing Hits inflict Corrupted Blood = 30% of damage |
| L559 | **Opening Blows** keyword (enemy above 65/80/90/95% life) | New keyword | Check Duelist nodes for Opening Blow effects |
| L586 | Combo falloff always after 6 s | Mechanic | Relevant if Haemorrhage's final strike uses a combo count `[VERIFY]` |
| L587–588 | Dual wield attack speed / weapon used by triggers standardised | Mechanic | Not this build (sword + shield) |
| L599 | Interrupted channels need a re-press (Parry exempt) | Semantics | Ready Stance hold; Parry unaffected |
| L570 | Exposure −30% (was −20%) | Res | ×1.11 vs a 30%-res target (Phase A) `[Patch-math]` |
| L900 | Ancestrally boosted strikes now create **2 Ancestors at 50% less damage** | Rework | Chieftain Sword ("Buried Blades are Ancestrally Boosted"), Fist of War III |
| L915 | Parry and Raise Shield scale with gem level 1–20 | Buff | Parry damage 65–171% (L1118), added phys from the shield's armour **and** evasion (L1119) |
| L1481 | Targes grant Parry | Item | Phase B Set 1 shield |
| L1483 | 2H martial weapons ≈ 1.3× a 1H (was ≈ 1.4×) | Weapon | Set 2 hit ×1.3 over the Set 1 sword `[Patch-math]` |

### Supports (new or changed in 1.0)
| Source | Support | Text (poe2db 2026-12-10 unless noted) | Use |
|---|---|---|---|
| L1196 | **Shattering Parry** (new) | "Break 50 Armour on applying the Parried Debuff" (level 1, copies the socketed gem's level) | **Armour break without a mace**: socket in Parry. Break amount at gem 20 `[Unknown]` |
| L1180–1181 | **Open Wound / II** (new) | "Targets take 15% increased Physical Damage while they are Bleeding from Supported Skills" (I; 120% cost) | Phase B: on the bleed applier. Stacks additively with Fully Broken Armour → 40% increased taken |
| L1203 | **Vampirism** (new) | "Supported Skills are Vampirically Boosted once every 6 seconds" (Strikes) | Same text as the Determination mastery's third line; check whether they stack |
| L1168 | **Gouge** (new) | "Trigger Flesh Chunks when they inflict Bleeding" (Fragment, Projectile) | Extra phys hits on bleed application `[Unknown dmg]` |
| L1122–1205 | Blood Reave, Bloodthirst, Excision, Dismember I/II, Cleaving Stance, Defensive Stance, Sharpened Blades, Blade Eruption | Not on poe2db yet (404) | **Read on launch day** |
| L1246–1247 | Brutality I/II | Gain 25% / 30% of damage as extra Physical, 50% less Elemental | Phase B damage support (bigger phys hit = bigger bleed) |
| L1309 | Haemocrystals | Triggers on hitting a bleeding enemy; Fragment, 1.5 m | Phase B option |
| L1254 | Chain: no penalty on the first hit | Buff | Phase A |
| L1326 | Innervate: 25% of damage as Lightning for 5 s on Shock | Rework | Phase A, near-permanent uptime `[Estimate]` |
| L1329 | Lightning Penetration → Elemental Penetration | Merge | Phase A |
| L1106 | Herald of Blood: 10–29% increased bleed magnitude (gem 4–20), no aggravate, 30 Spirit | Rework | Phase B Spirit |

### Ascendancy (Master at Arms, official images 2026-12-10)
| Node | Text | Factor / note |
|---|---|---|
| Manifold Master | +1 Weapon Set; 1 free Weapon Mastery per set; **Weapons** have 20% reduced attribute requirements; 6 passive points become weapon set points | Weapon requirements only, **not gem** requirements. Plan with two sets until the third is confirmed |
| Ruin mastery | Strikes deal Splash Damage; +1 Glory on kill; Warcries Empower an additional Attack | Phase A clear (Charged Slash, Sand Scour are Strikes) |
| Pinpoint mastery | 20% more Ignite duration; 20% increased Cooldown Recovery Rate; 20% less movement penalty while using skills | Rending Dash cooldown 4.5 s → 3.75 s `[Patch-math]` |
| Conviction mastery | 20% of Blood Loss Leeched on Killing Blow; **Physical Damage with Hits is Lucky**; Final Strikes twice in succession | Lucky = ×1.07–1.17 hit (and bleed) depending on weapon spread, see Math |
| Determination mastery | Intimidate on kill; **Parried lasts +1 s**; Strikes Vampirically Boosted every 6 s | Phase B Set 1 |
| Consideration mastery | +15% Block chance; 10% increased Spirit; Fissures branch an extra time | Spirit fix if short; Earthrend fissures? `[VERIFY]` |
| Malice / Bombardment masteries | Impale on Empowered Attacks, Corrupted Blood on Ambush, +5 Darkness / Repeat chance, Chain chance, +1 Poison | Not for this build |
| Formative Years → **Blood of the Arena** | Persistent buff, Lv 64: 20% of phys hit damage causes Blood Loss; 32% of Blood Loss leeched on Killing Blow; 18% of consumed Blood Loss leeched | Feeds Rending Dash (70% of consumed Blood Loss as life loss) and Herald of Blood (15% of Blood Loss as phys) |
| Traditions → **Vaal Artefacts** | 10% chance to Aggravate Bleeding on attack hits; weapons 30% reduced attribute requirements; leech from fire as well as phys | Aggravate value `[Unknown]` in 1.0 |
| Traditions → **Karui Artefacts** | +200 maximum Life; attacks gain phys = 15% of their Life Cost; mana-flask Guard = 100% of recovery for 4 s | Phase A defence |
| Defensive Styles | (1) prevent 0.5% life loss per Rage, up to 50%, then lose it over 4 s; (2) leech overflow, 80% less leech at full life; (3) Deflect next hit + Frenzy Charge | Phase A: (3). Phase B: (2) |
| Lessons in War | 3 thrown-weapon skills (fire / cold / lightning), Lv 64, each with a 4-notable row | Skipped: 5 points for a full row; maybe revisit for a lightning Phase A endgame (Conduit + Tsoatha's Blessing) |
| **4 small nodes** (small 1 → Formative Years, small 2 → Manifold Master, small 3 → Traditions, small 4 → Defensive Styles) | **Stats not shown** in the images | `[Unknown]`. Read their tooltips on launch day: they are 4 of the 8 points |

Point budget (user-read graph, 1 point per node): Manifold Master 2 + Formative Years 2 + Traditions 2 + Defensive Styles
2 = **8**. Nothing is left for Lessons in War.

### Knight (fallback) for comparison
Lead the Crusade option 1 = 15% more damage vs a single Rare/Unique in Presence + 15% less taken while Surrounded
(×1.15 `[Patch-math]`); Squire and Honourbound Blade require Lv 64; Righteous Bastion = Guard equal to 25% of damage
blocked. Small-node stats only from pre-release sources ([research/knight.md](research/knight.md)).

## Passive tree (1.0): what is known, what we need

The 1.0 tree JSON is not public (L848; export repo on 0.5.5 as of 2026-12-10). Known from the notes:

| Line | Change | Impact on this build |
|---|---|---|
| L847 | Free passive refund for existing characters | n/a (new character) |
| L849 | 63 jewel sockets, now **behind notables**, off the highways | Plan the S6 sockets next to notables you want anyway |
| L850 | **140 new Duelist passives** in the Duelist/Mercenary area | All node names, sword/bleed/Parry/stance clusters `[Unknown]` |
| L862–863 | New keystones south-east of the Duelist start: Emergency Aid (companions use your life flasks), Trarthan Ingenuity (grenades on martial weapons) | Not used |
| L870 | **Dance with Death** reworked (Duelist area): Parry hits Heavy Stun unless Danced with Death; Danced with Death on Heavy Stun with Parry, 2 s per Monster Power; hits while parrying Heavy Stun you unless you started Parry in the last 0.5 s; Parry adds 20% Heavy Stun buildup on you | Phase B option: free Heavy Stuns from Parry, at a defensive cost. The old "25% more Skill Speed with an empty off hand" version is gone |
| L871, L881 | Max Endurance/Frenzy/Power charge sources removed except former +2 notables (now +1) | Frenzy Charges for Bloodied Blade / Sand Scour come from Engage and Deflect, not the tree |
| L873 | Slam Aftershock chance sources are Surpassing and larger | Not this build (no slams) |
| L874 | Almost all increased crit chance removed | Don't plan crit |
| L875–876 | Bleed, Poison, Armour Break, Blind, Daze, Impale sources removed | See ailments above |
| L877–880 | Flask nodes: fixed-duration bonuses, life recovery ×2, mana ×2.5, charges/s ×2.5 | Karui's mana-flask Guard scales with mana flask recovery |
| L1560–1561 | 16 new jewel mods and 14 Time-Lost jewel mods for Duelist, Shadow and Warrior | Text `[Unknown]` |
| L1563 | Jewel radius −30% | Fewer nodes per radius jewel |

**What to look for in the tree on launch day:** sword damage / attack speed clusters; bleed magnitude and duration
(magnitude scaling may survive even though bleed *chance* is gone); physical damage; Parry / Block / shield clusters (and
whether Parry nodes stack with Determination); Ready / Blood / Sand Stance nodes; weapon set point nodes; life and stun
threshold near the Duelist start; Str/Dex for 86/86 gem requirements; Opening Blow nodes; Spirit.

## poe2db mechanics (datamine, pre-launch)

### Phase A
| Gem | Level shown | Key numbers | Notes |
|---|---|---|---|
| Charged Slash (T1) | 13 | Slash 144%, 75% phys→lightning, 325% more Shock chance, 18 mana. **Readied spin**: 133% at 60% attack speed + **5 projectiles × 129%, chain 3 times**, 100% phys→lightning, 34 mana. Charges Buried Blades on Hit | Clear engine; the plain slash is the Shock applier |
| Sand Scour (T1) | 20 | 218%, +0.25 s added attack time, Blinds, Heavy Stuns Primed targets, hops back, interrupts other skills; with a Frenzy Charge fires 3 sand disks (91%) | Defensive button, Ready Stance entry |
| Earthrend (T3) | 13 | Fissure → Buried Blade (66%); from Ready Stance, blades along the fissure; 8 s, max 10; charged blades zap 28% lightning every 0.6 s, 3.5 m, 3 targets | Boss tool + Seething Metal fuel |
| Rending Dash (T5) | 13 | 141%, 4.5 s cooldown, usable in Ready Stance; **consumes Blood Loss: target loses 70% of it as life** (at 10% max life/s) | Movement (A), Blood Loss payoff (B) |
| Seething Metal (Spirit T4) | 1 | 30 Spirit; a Buried Blade → floating sword every 2 s (max 6); launched by skills from Ready Stance | Damage `[Unknown]` |

### Phase B
| Gem | Level shown | Key numbers | Notes |
|---|---|---|---|
| Bloodied Blade (T1) | 20 | Two strikes, 187%; **hitting a Parried target → gore explosion 235% that inflicts Bleeding**; with a Frenzy Charge, explodes from every target hit; Blood Stance if it bled | Main bleed applier after Parry |
| Engage (T1) | 13 | 144%; consumes Parried → explosion 249% + 1 Frenzy Charge; interrupts other skills | Frenzy source for Bloodied Blade |
| Haemorrhage (T3) | 20 | 103%, 125% attack speed; ruptures Bleeding = **200% of phys hit** (normal), **400%** (final strike, 25% less attack speed); explosion 250% | Set 2 payoff; what "rupture" does exactly `[VERIFY]` |
| Perforate (T5) | 20 | 140% strikes; drill 56%, **400% more bleed magnitude**, +100% AoE with a 2H; Blood Stance waves 312% bleed | Set 1 clear (or Set 2 for the 2H AoE) |
| Parry | – | 65–171% at gem 1–20 (L1118), added phys from shield armour + evasion (L1119) | With Shattering Parry → armour break |
| Herald of Blood (Spirit T4) | 4–20 | 30 Spirit; enemies with Blood Loss explode on kill: 15% of their Blood Loss as unscalable phys + base phys | Phase B clear |

Gem tier = minimum Uncut Skill Gem level (0.5 rule, **verify in 1.0**).

## Math (calculator output)

```
$ python theorycraft.py delta "base:15->30" --horizon endgame        # bleed per stack, 0.5 -> 1.0
base:15->30    2.000   +100.0%     TOTAL 2.000  verdict: Big buff (endgame)
$ python theorycraft.py delta "base:15->30" "dur:5->8"               # bleed total per application
base:15->30 2.000 ; dur:5->8 1.600 (total dmg per application, not DPS)
$ python theorycraft.py delta "base:1.0->1.3" --horizon endgame      # Set 2 2H hit vs Set 1 1H hit (L1483)
base:1.0->1.3  1.300   +30.0%
$ python theorycraft.py delta "more:0->25" --horizon endgame         # Fully Broken Armour vs phys (incl. bleed if it applies to DoT)
more:0->25     1.250   +25.0%
$ python theorycraft.py delta "more:0->40" --horizon endgame         # Fully Broken Armour + Open Wound (both "increased taken", additive)
more:0->40     1.400   +40.0%
$ python theorycraft.py delta "more:0->15" --horizon leveling        # Knight: Lead the Crusade vs a lone boss
more:0->15     1.150   +15.0%
$ python theorycraft.py delta "more:0->15" "res:10->0" --horizon endgame
TOTAL 1.278  +27.8%   (Knight + Lightning Exposure vs a 30%-res boss, Phase A)
```

**Conviction (Lucky physical hits):** expected hit = min + ⅔·(max − min) instead of the average `[Patch-math]`:

| Weapon damage spread (min:max) | Lucky factor |
|---|---|
| 1 : 1.5 | ×1.067 |
| 1 : 2 | ×1.111 |
| 1 : 3 | ×1.167 |

Bleed is a % of the hit, so the same factor applies to bleeds those hits inflict. Wide-spread phys 2H bases gain the most.

**Blood of the Arena → Rending Dash:** each phys hit adds 20% of its damage to Blood Loss; Rending Dash makes the
target lose 70% of consumed Blood Loss, so ≈ 14% of the phys hit damage dealt since the last consume comes back as life
loss, plus 70% of the bleed damage taken (bleed counts as Blood Loss) `[Patch-math; assumes Blood Loss doesn't decay
and Rending Dash consumes all of it]`.

Assumptions: bosses count as "a single Rare or Unique in Presence" (Knight); 30% boss lightning res is a placeholder
(1.0 monster res `[Unknown]`); "increased damage taken" effects add with each other but multiply with your own damage.

## Second-order checks

- **Ailment sources**: Phase A needs none from the tree (Shock from the gem, Blind from Sand Scour). Phase B gets bleed
  only from skills: Bloodied Blade (needs Parried or a Frenzy Charge), Perforate, Blood Stance waves. That's why Phase B
  starts in maps.
- **Armour break**: Shattering Parry on Parry makes the Set 1 loop break armour; no mace needed. Its break amount at
  gem 20 and whether it reaches Fully Broken on bosses are `[Unknown]`.
- **Charges**: max-charge nodes gone (L871). Frenzy Charges come from Engage and Deflect (Defensive Styles 3).
- **Spirit**: Seething Metal 30, Herald of Blood 30, Herald of Thunder `[Unknown in 1.0]`. Spirit is recalculated per
  weapon set: check both. Consideration mastery (+10% Spirit) if short.
- **Weapon sets**: Parried, Bleeding and Blood Loss live on the enemy, so they should survive a swap to Set 2
  `[Likely, VERIFY]`. Skill modifiers snapshot at use (mechanics.md §3.3).
- **Attribute requirements**: Manifold (20%) and Vaal (30%) reduce **weapon** requirements only; the sword gems' 86/86
  Str/Dex at gem 20 still has to come from the tree and gear.
- **Channelling semantics (L599)**: Ready Stance is a short hold; re-press after a stun. Parry is exempt.
- **Sekhemas**: Ward damage costs Honour (L571); no Ward/ES here.

## Assumptions & unknowns (what would change the verdict)

1. **Per-level gem tables** for Charged Slash, Earthrend, Haemorrhage, Perforate, Bloodied Blade. If readied Charged
   Slash scales poorly to gem 20, switch to Phase B earlier.
2. **Spin projectiles hitting one target more than once** (decides Phase A single target).
3. **Global % physical vs converted lightning** (Phase A pathing).
4. **Master at Arms small nodes**: 4 of the 8 points, stats unknown.
5. **Can Master at Arms picks be changed** (Traditions, Defensive Styles, masteries, Formative Years) and at what cost?
   Decides Karui → Vaal and Deflect → leech overflow at the pivot.
6. **Per-set masteries / third weapon set**: one free mastery per set, or a pool? Does "Gain an additional Weapon Set"
   add a usable third set?
7. **Bleed mechanics**: what "rupture" does (instant damage vs added bleed), Aggravate in 1.0, whether Fully Broken
   Armour's "increased physical damage taken" applies to bleeding, whether Haemorrhage's final strike is a "Final
   Strike" for Conviction.
8. **The 1.0 passive tree** (all node names, bleed magnitude and Parry clusters).

## Launch-day re-check list

Tick these off on 2026-12-11 as the datamine and the game fill in. Then update this file, the guide and the page.

**Data sources to pull**
- [ ] GGG tree export (grindinggear/poe2-skilltree-export) or the official planner: 1.0 tree with Duelist nodes.
- [ ] poe2db per-level tables: Charged Slash, Sand Scour, Earthrend, Rending Dash, Bloodied Blade, Engage, Haemorrhage,
      Perforate, Parry, Herald of Blood, Seething Metal.
- [ ] poe2db support pages that 404'd: Blood Reave, Bloodthirst, Excision, Dismember I/II, Cleaving Stance, Defensive
      Stance, Sharpened Blades, Blade Eruption, Open Wound II. Shattering Parry at gem 20.
- [ ] PoB-PoE2 1.0 release, then reconnect the `pob` MCP and build specs S1–S7 + the Phase B two-set spec.

**In game**
- [ ] Master at Arms on the ascendancy screen; ascendancy still permanent?
- [ ] Tooltips of the 4 Master at Arms small nodes.
- [ ] Can the pick-one choices be changed later, and the cost?
- [ ] Mastery per set; third weapon set real?
- [ ] Blood of the Arena's Lv 64 requirement fixed?
- [ ] Parried / Blood Loss survive a weapon swap.
- [ ] Haemorrhage final strike + Conviction "Final Strikes twice".
- [ ] Gem tier ↔ uncut gem level rule.
- [ ] Herald of Thunder exists in 1.0.

**Re-run**
- [ ] Phase A vs Phase B single target with real gem tables (PoB when possible).
- [ ] Lucky factor with the actual 2H bases' damage ranges.
- [ ] Knight vs Master at Arms once the small nodes and tree are known.

## Recommendation

**Level Phase A (Charged Slash, 2H sword, single weapon set) on Master at Arms, then pivot to Phase B in early maps:**
1H sword + Targe in Set 1 (Parry with Shattering Parry, Bloodied Blade, Engage, Perforate) and a big phys 2H sword in
Set 2 (Haemorrhage final strike, Rending Dash). Master at Arms gives up Knight's ×1.15 campaign boss damage in exchange
for the only bleed kit a Duelist has. If Master at Arms isn't selectable on day 1, take Knight and play Phase A as the
endgame.

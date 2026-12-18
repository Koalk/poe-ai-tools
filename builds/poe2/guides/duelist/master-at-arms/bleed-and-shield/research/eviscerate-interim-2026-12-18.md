# Koalkado review and the Perforate + Eviscerate interim (2026-12-18)

Trigger: from about the end of Act 3 you stopped following this guide's tree and played a build closer to Lowepe's
"[1.0] Bleed/Eviscerate Starter" (mobalytics, updated 2026-12-18, German; `input/Akt 3-6 Bleed ...build` and
`input/Akt 4 - T15 Maps (Eviscerate) ...build`). Your play loop: Bloodied Blade → Perforate, Frenzy Charges from
Bushwhack's Pin + Combat Frenzy, the second combo in Blood Stance. Questions: is the tree and the support setup sound,
how should Eviscerate fit in **without Greentusk**, how should the three weapon sets be used, and is this guide's own
latest tree better?

**Method.** Character "Koalkado" (Master at Arms, Lv 51, mid Act 4) imported through the pob MCP on 2026-12-18.
PoB 0.26.0 with `tools/pob-local/apply_local.py` re-applied after the PoB update. **Correction (same day, second
pass):** apply_local's skill regex skipped every other skill, so Eviscerate (plus Haemorrhage, the gem Rending Dash,
Gladiator's Prowess, the 1H sword and sword-and-shield basic attacks) still had empty `baseFlags` in the first pass. All
Eviscerate support numbers below are from the second pass with attack/melee/area flags; the Perforate numbers were
unaffected (re-checked: 9,816). Config: Act 4 resistance penalty (−30%), quest rewards Acts
1-3 ticked (Spirit 74), Standard Boss level 45, enemy Bleeding, "Leeching" on unless stated, Rage 0 unless stated.
Numbers are `[PoB]` unless labelled. Test skill groups were added to an unsaved copy; nothing was saved.

## 1. What PoB can't see (read before the numbers)
- **Eviscerate is modelled as one Strike.** PoB has no flicker model. The gem: consumes **all** Frenzy Charges (needs at
  least 1), **3 Strikes per charge**, each Strike **+5% more damage per previous Strike**, +1/+2/+3 Strikes per
  normal/magic/rare kill, Strikes 480% faster `[PoB data, act_str.lua]`. Burst per cast below =
  per-Strike damage × Σ(1 + 0.05k) `[Patch-math]`: ×3.15 (1 charge), ×6.75 (2), ×10.8 (3). Max Frenzy Charges: 3.
- **Parried** = enemy takes 50% more Attack damage; normal hits remove it (Greentusk's "Hits do not remove the Parried
  Debuff while in your Main Hand" implies this). Bloodied Blade and Engage consume it for their effect.
- **Rage**: max 30, decays 10/s after 2 s without gaining. Your 3 "Rage on Melee Hit" nodes give 3 Rage per hit.
  At 30 Rage: **+30.4%** Perforate DPS.

### 1b. "Does nothing" vs "PoB doesn't compute it" (audit, second pass)
How it was checked: every stat id of each gem against `SkillStatMap.lua` and the gem's own `statMap`, then a grep of
`Modules/` for skill-specific code; every allocated tree line (all three sets) against `Data/ModCache.lua` (a non-empty
remainder = PoB ignores that part); item lines via `build_issues`. Where PoB has an equivalent config box or a
parsable custom mod, the effect was measured with it on Perforate (Brutality II, Concentrated Area, Close Combat I,
Rage 30, 9,816 DPS) `[PoB-sim]`.

| Thing | PoB status | Real effect / inference |
|---|---|---|
| **Open Wound** | stat unmapped → ±0 | Custom mod "enemies take 15% increased physical damage": **+14.2% to everything** on a bleeding boss (hit +13.9%, bleed +14.9%), all skills, as long as the bleed comes from the supported skill `[PoB-sim]` |
| **Herald of Blood** "Bleeding deals increased damage" (17% at gem 11) | unmapped → missing from every number here | +17% increased bleed magnitude: bleed +9.9%, Perforate total **+3.1%** `[PoB-sim]`. All bleed numbers in this note are ~10% low |
| **Compound Fracture** (aggravate Bleeding on hitting a Heavy Stunned enemy) | unmapped; PoB *does* model Aggravated bleed via the config box | While aggravated: bleed ×2, Perforate total **+30.7%** `[PoB-sim]`. Average = 30.7% × aggravated uptime, which depends on how often the boss is Heavy Stunned `[Unknown]`; ≥40% uptime beats Close Combat I (+12%) |
| **Rage I** | Rage on hit mapped, but PoB uses the configured Rage; its damage stat is 0 at gem 1 | Worth only faster Rage build-up. With 3 Rage per hit from the tree and steady hitting you sit at 30 anyway; Rage I helps after gaps (dodging, Parry swaps) and after Rageforged spends 10 `[Estimate]`: low priority |
| **Rageforged I** | 35% more modelled (needs ≥10 Rage), the **10 Rage spent per use is not** | Each Rageforged cast costs the following hits ~10% (Rage 30 → 20) until 3-4 hits refill it `[Estimate]` |
| **Practiced Combo** | unmapped | Combo gain: Perforate/Eviscerate don't use Combo → genuinely 0 here |
| **Tear** | unmapped | On-kill effects twice vs bleeding: 0 on bosses; a clear perk only → genuinely 0 for damage |
| **Excision** | unmapped | Extra Impale removal: you don't Impale → genuinely 0 |
| **Deep Cuts I** | modelled | **Really worse** (−25% hit, +75% bleed): −9% Perforate, −26% Eviscerate |
| **Eviscerate** flickers (3 per charge, +5% per strike, kill bonuses) | unmapped | Multiplied by hand below `[Patch-math]` |
| **Perforate Blood Waves** (5 waves) | PoB scores one wave hit | How many of the 5 waves hit one boss is `[Unknown]`; boss numbers may be low |
| **Perforate from Readied** (skips to Final Strike; quality: gain % as physical) | unmapped | Quality 0 → no gain-as-physical; skip-to-Final-Strike matters with Conviction ↓ |
| **Conviction** "Final Strikes twice" | tree line ignored | Up to ×2 on the Final Strike of Perforate `[Unknown]` until tested in game |
| **Conviction** "20% of Blood Loss leeched on killing blow" | partly parsed | Sustain only |
| **Determination** (+1 s Parried, Intimidate on kill, Vampiric Boost every 6 s) | all ignored | +1 s Parried = longer Parry → Engage window; no direct DPS |
| **Ruin** (Strike splash, Glory on kill) | ignored | Splash = clear only; 0 on one boss |
| **Bravado** (stun lines), **Grandstanding** (Intimidate effect +20%), **Full Counter** (Parry area) | partly parsed / ignored | Intimidate itself is modelled; its +20% effect isn't → Intimidate slightly understated |
| **Ripping Blade** | parsed (attack speed per enemy killed recently) | ±0 only because the boss config has no kills; up to +20% attack speed in packs |
| Blood of the Arena (extra Blood Loss, leech), Second Wind (double cooldown uses), Bloodhound's Mark (bleed as build-up), Eternal Mark | unmapped | Utility/sustain; no DPS inference needed |
| Items | only the two charms' trigger lines unread | No damage lines lost |

## 2. Frenzy Charges without Greentusk
All sources in PoB's data, any weapon (`[PoB data]`):

| Source | Charges | Rate / condition | Fits? |
|---|---|---|---|
| **Combat Frenzy** + Pin (Bushwhack) | 1 (+30% chance of 2 with Charge Profusion I) | once per **7.1 s** at gem 10 (6.1 s at 20) | yes, passive; the bottleneck on bosses |
| **Rending Dash** (your unique version) | 1 per kill, more for magic/rare | kills with the dash | yes: packs, use it as the finisher |
| **Engage** on a Parried enemy | **1 at gem 1-7, 2 at gem 8-15, 3 at 16+** | one per Parried; Engage can't apply Parried itself | **yes**: Parry (Set 2 buckler) → Engage. This is what Greentusk automates (it lets Engage apply Parried) |
| **Blood Rage** (skill, tier 7) | 5% per Rage spent: 30 Rage = 1 + 50% for a 2nd | 8.8 s cooldown at gem 12, instant | only if short on charges: it empties Rage (−30% damage until rebuilt) |
| Frenzied Riposte (support, T2) | 1 when the supported attack consumes Parried | can't go on Bloodied Blade (it consumes Parried itself) | weaker than Engage |
| Frenzied Slicing (support) | 1 per Dismember | tier 0 in PoB data (no normal drop) | `[Unknown]` availability |
| Other weapons | Disengage (spear, consumes Parried), Cull Weak (spear), Sniper's Mark (crits), Moonbeam (Talisman) | – | **no gain over Engage**; a spear set would copy what Engage already does |

**Bloodied Blade spends a charge automatically** whenever you hold one (skill type "consumes Frenzy Charges on use";
matches your "second combo in Blood Stance") `[Estimate]`. On bosses, cast Eviscerate **before** Bloodied Blade or BB
eats the charge.

## 3. What a charge is worth
Per-hit numbers, Perforate Blood Waves vs Drill (no Blood Stance), current supports, Rage 0:
- Perforate: Blood Waves **3,979** DPS (hit 2,114 + bleed 1,865), Drill 2,074 (hit 333 + bleed 1,741). Bleed: **one
  stack** counts (strongest), **7.3 s** duration. On a single target a charge spent in Bloodied Blade adds about 1,000
  damage (one Perforate hit upgraded).
- Eviscerate (gem 12, flags fixed): **1,241 per Strike** unsupported at Rage 0 (1,630 at Rage 30, leeching) → 3 Strikes
  per charge ≈ 3,900-5,100 per charge unsupported, ≈ 11k supported (§4).
- So on **one target a charge is worth several times more in Eviscerate**. In **packs** Bloodied Blade wins (Blood Stance makes BB
  explode on every target hit and Perforate nova on every enemy).

## 4. Supports (gem levels as on the character: Perforate 11, Eviscerate 12)
**Perforate, Blood Waves** (unsupported 3,303):

| Single support | DPS | Δ |
|---|---|---|
| Concentrated Area (T1) | 4,323 | +31% |
| Brutality II (T2) | 4,277 | +29% |
| Heavy Swing (T4) | 4,010 | +21% |
| Close Combat I (T3) | 3,710 | +12% |
| Rapid Attacks I | 3,639 | +10% |
| Culling Strike I | 3,477 | +5% |
| Open Wound | 3,303 | ±0 in PoB; **+14.2% on everything** `[PoB-sim]` (§1b) |
| Compound Fracture | 3,303 | ±0 in PoB; +30.7% while aggravated × uptime `[Unknown]` (§1b) |
| Rage I | 3,303 | ±0: Rage build-up only (§1b) |
| Practiced Combo, Tear, Excision | 3,303 | genuinely ±0 for this build (§1b) |
| Deep Cuts I (−25% hit, +75% bleed) | 3,017 | **−9%** |

| 3 supports | DPS | vs current 3,979 |
|---|---|---|
| current: Brutality II, Deep Cuts I, Open Wound | 3,979 | – |
| Brutality II, Heavy Swing, Concentrated Area | **6,930** | +74% |
| Brutality II, Concentrated Area, Close Combat I | 6,291 | +58% |
| Brutality II, Heavy Swing, Close Combat I | 5,955 | +50% (full area, for packs) |
| Brutality II, Heavy Swing, Open Wound | 5,307 in PoB → ≈ 6,060 with Open Wound's +14.2% `[PoB-sim]` | ≈ +52% |
| Brutality II, Concentrated Area, Open Wound | ≈ 10,000 at Rage 30 `[Estimate: 9,816 / 1.12 × 1.142]` | ≈ +2% over Close Combat I |

Open Wound is worth more **on Bloodied Blade** (applies to every skill, frees a Perforate slot), *if* the boss counts
as "Bleeding from Bloodied Blade" while Perforate's stronger bleed is the one dealing damage `[Unknown]`. If an in-game
test shows it doesn't, put it on Perforate instead of Close Combat I.

**Eviscerate, second pass with flags** (gem 12, unsupported 2,670 DPS = 1,241 per Strike at Rage 0):

| Single support (Rage 0) | DPS | Δ |
|---|---|---|
| Concentrated Area | 3,504 | +31% |
| Brutality II | 3,351 | +26% |
| Heavy Swing | 3,118 | +17% (−10% attack speed; per Strike +30%) |
| Close Combat I | 3,004 | +13% |
| Culling Strike I | 2,841 | +6% |
| Rageforged I | 2,670 | ±0 at Rage 0 (needs ≥10 Rage) |
| Deep Cuts I | 1,975 | **−26%** |

| 3 supports | Rage 0: DPS / per Strike | Rage 30 (leeching): DPS / per Strike |
|---|---|---|
| none | 2,670 / 1,241 | 3,504 / 1,630 |
| **Brutality II, Concentrated Area, Heavy Swing** | **5,263 / 2,724** | 6,876 / **3,559** |
| Brutality II, Concentrated Area, Rageforged I | 4,391 / 2,042 | **7,821 / 3,637** |
| Brutality II, Concentrated Area, Close Combat I | 4,949 / 2,301 | 6,467 / 3,007 |
| Brutality II, Close Combat I, Rageforged I (first-pass pick) | 3,769 / 1,753 | 6,695 / 3,113 |

The burst depends on damage **per Strike** (flicker speed comes from the skill), so Heavy Swing's −10% attack speed
barely matters. Heavy Swing is within 2% of Rageforged at full Rage, **33% ahead when Rage is low**, and doesn't spend
10 Rage that the next Perforate misses → **Brutality II + Concentrated Area + Heavy Swing**. Caveat: Concentrated
Area's −50% area may shrink Eviscerate's teleport zone (base radius 60) `[Unknown]`: on one boss irrelevant; in packs
swap it for Close Combat I if Eviscerate stops reaching targets.

Burst per cast, Brutality II + Concentrated Area + Heavy Swing at full Rage `[Patch-math on PoB per-Strike]`:
**1 charge ≈ 11.2k, 2 ≈ 24.0k, 3 ≈ 38.4k** (with Open Wound +14%: ≈ 12.8k / 27.4k / 43.9k `[Estimate]`), against one
Perforate Blood Waves hit of 3.4k (Brutality II, Concentrated Area, Close Combat I at full Rage: 9,816 DPS = 6,770 hit +
3,046 bleed). Mana per cast not re-measured.

## 5. Tree (your Lv 51 tree, Perforate Brutality II / Concentrated Area / Close Combat I, leeching on, 7,527 DPS)
- **Leech cluster** (Readied Recovery, Damage while Leeching, Voracious, Fortifying Blood, Goring + 6 leech smalls):
  "while Leeching" = **+19.6% DPS, +11.5% EHP** (attack speed +13%, armour/evasion +35%). Leech stops at full life
  `[Unknown in 1.0]`, so the uptime decides its value.
- Removing one notable: Voracious −9.1% DPS, Bloodletting −6.6%, Readied Recovery −4.6% (2 pts), Fortifying Blood
  −10.3% EHP, Goring −2.9% EHP, Ripping Blade 0 (needs kills: clear only). Guts and Glory and Armed to the Teeth are
  trunk (45+ dependants), not measurable this way.
- **Rage nodes (3 pts): +30% at full Rage**. Among the best points you have.
- Set 1 (2H cluster, Overwhelm, Colossal Weapon, Singular Purpose, Conviction): the reason Eviscerate hits hard
  (see §6). Conviction alone: −9% Eviscerate, −6% Perforate without it.
- ~20 Attribute travel nodes: pathing, and in 1.0 support gems cost attributes (Lowepe's "Support Gem Capacity"),
  so they pay for sockets.
- **Next regular points** (`__rank`, Δ DPS or EHP, points incl. path): Cruel Methods +7.2% / 3, Crushing Judgement +9.4% / 5,
  Perfectly Placed Knife +21% / 9, Prolonged Assault +7.4% / 5, Lasting Trauma +11.8% / 8, Heavy Blade +2.7% / 2;
  defence: Careful Consideration +31% EHP / 8, Afterimage +23% / 6, Tolerant Equipment +20% / 10, Defiance +11% / 3
  (EHP gains inflated by the low resistances below).

## 6. This guide's latest tree vs yours, same gear
Your gear, skills and config on loadout **06 Act 4 end Lv 53** (2026-12-15 offence-first tree, 2 levels higher):

| | Your tree (Lv 51) | Guide 06 (Lv 53) |
|---|---|---|
| Perforate, Blood Waves | **7,527** (hit 5,185, bleed 2,343) | 7,084 (hit 3,980, bleed 3,085), −6% |
| Eviscerate per Strike (Brutality II, Close Combat I, Rage 0; second pass with flags) | **1,752** | 1,352, **−23%** |
| Life / EHP | 1,252 / 2,003 | 1,204 / **2,264** (+13%) |
| Armour / Evasion | 541 / 1,028 | 679 / 1,402 |

The guide's Set 1 holds bleed nodes (help Perforate's bleed only) and its Set 3 spends 15 points on Charged Slash,
which you don't use. **For Perforate + Eviscerate your tree is the better base.** The guide's tree is only ahead on
defence.

## 7. Weapon sets
Set nodes apply **only while that set is active**; effects applied at cast (a debuff on the enemy, a warcry's
duration) persist after the swap (the guide's P6/P7 assumption). Consequences for your Set 2 (Parry + warcry):
- Work: Grandstanding (Intimidate effect, warcry area), Warcry Duration ×2, Full Counter, Parry Debuff Duration,
  Combatant's Parried duration, Determination's +1 s Parried.
- **Wasted** (they only act while Set 2 is out): **Bravado** and **Empowered Attack Damage** (your empowered attacks
  fire from Set 1), **Warcry Cooldown** and **2× Cooldown Recovery** (cooldowns recover while you're in Set 1),
  Combatant's "+20% attack damage with a Shield". About 5 points.
- Parried **magnitude** is worth little: Bloodied Blade or Engage consumes it on the first hit.
- **Set 3 is empty (Ruin only, 14 unspent points).**
- Skills marked usable in Sets 1 and 2 in the import (Perforate, Bloodied Blade, Eviscerate, Rending Dash, Herald):
  if a skill is on "any set" in game it fires from the **active** set, so after a Parry it would swing the 1H sword
  with Set 2's tree. Pin each skill to its set.

## 8. Recommended interim (Act 4-6, no Greentusk)
See guide.md "Play as of 2026-12-18". Tests listed there: same 2H in two sets (`VERIFY-same-item`), Conviction's
"Final Strike twice" on Perforate, Bloodied Blade auto-spending charges, Engage charges per Parry, Pin on bosses,
leech uptime at full life, actual resistances in the character sheet.

## 9. Safety finding
Resistances at the Act 4 penalty: **fire 5%, cold −20%, lightning 1%, chaos 9%** `[PoB, check the character sheet]`.
Gear has 25% fire + 7% lightning (belt), 14% lightning (boots rune), 9% chaos (ring). Act 4 quest choices (Halls of
the Dead: +5% fire/cold/lightning instead of attributes; Interlude Qimah +5% all) and resistance rolls on rings, gloves,
helmet and body come before any damage upgrade.

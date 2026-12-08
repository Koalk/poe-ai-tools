# PoE2 1.0 sword gems and supports: research log

**Researched:** 2026-12-08 (3 days before 1.0 launch on 2026-12-11). **Game status:** nothing is playable yet; every number below is pre-launch.

## Trust legend

| Tag | Meaning |
|---|---|
| OFFICIAL | Official pathofexile2.com patch notes (local copy: `builds/poe2/patch-notes/1.0.0/patch-notes-full.md`) |
| DATAMINE | poe2db.tw gem/skill pages, or guide sites that copy the preview tooltip. poe2db does not state its method on the page. Guide-site copies are secondary. |
| CREATOR-OBSERVED | Creator video or written recap describing what they saw in play. **None found.** |
| CREATOR-OPINION | Guide author's stated view. |
| SPECULATION | Unverified, conflicting, or from a non-official fan page. |

Gem level matters. Every poe2db gem page shows **one** level only (see the "Level shown" column). **No source found has level 1 / 5 / 10 / 20 per-level tables for any sword gem except Sword Slash.** Do not compare numbers across levels.

---

## 1. Coverage summary

| Gem | Found on poe2db | Level shown | Per-level table | Official notes | Best-source numbers |
|---|---|---|---|---|---|
| Sword Slash (default sword attack) | Yes | 1 to 40 table | **Yes** (L1-40) | Not in notes | Full table |
| Bloodied Blade (T1) | Yes | 20 | No | New skill | Lvl 20 |
| Charged Slash (T1) | Yes | 13 | No | New skill | Lvl 13 |
| Sand Scour (T1) | Yes | 20 | No | New skill | Lvl 20 |
| Earthrend (T3) | Yes | 13 | No | New skill | Lvl 13 |
| Haemorrhage (T3) | Yes | 20 | No | New skill | Lvl 20 |
| Perforate (T5) | Yes | 20 | No | New skill | Lvl 20 |
| Seething Metal (Spirit, T4) | Yes | 1 | No | New skill | Lvl 1 (Spirit only) |
| Cyclone (T7) | Yes | 20 | No | New skill | Lvl 20 |
| Worldcutter (T11) | Yes | 13 | No | New skill | Lvl 13 |
| Herald of Thunder | Yes, but history ends at 0.4.0 | 4-20 table | Yes (old) | **Not mentioned** | Unclear if 1.0 |
| Galvanising Blades I/II (support) | Yes (I/II as one page) | none | No | New, I and II | Effect text, 130%, +5 Dex |
| Elemental Penetration (support) | Yes | none | No | New | 30% pen, 120%, +5 Int |
| Stun I / II / III (support) | Yes, page thin | none | No | Stun III renamed Relentless Stun (notes L1400) | **No numbers** |
| Sharpened Blades (support) | **404 on poe2db** | - | - | New | Nothing found |
| Blade Eruption (support) | **404 on poe2db** | - | - | New | Nothing found |

---

## 2. Gem data

### 2.1 Sword Slash (default sword attack)

| Field | Value | Source | Date | Trust |
|---|---|---|---|---|
| Tags | AoE, Melee, Strike (one-hand and dual-wield); two-hand card lists Sustained too | https://poe2db.tw/us/Sword_Slash | 2026-12-08 | DATAMINE |
| Mana cost | 0 | same | same | DATAMINE |
| Tier | Not stated | same | same | - |
| Requirements | One Hand Sword or Two Hand Sword; char level 1-90 by gem level | same | same | DATAMINE |
| Cooldown | Not listed | same | same | - |
| Projectile speed | 32.6 m/s | same | same | DATAMINE |
| Stance effect | Shockwave from Ready Stance, blood wave from Blood Stance, sand disk from Sand Stance; causes Shock from Ready Stance | same | same | DATAMINE |

Per-level damage (attack damage, % of base), from poe2db:

| Lvl | Dmg | Char lvl req | | Lvl | Dmg | Char lvl req |
|---|---|---|---|---|---|---|
| 1 | 100% | 0 | | 11 | 201% | 41 |
| 2 | 110% | 3 | | 12 | 211% | 46 |
| 3 | 121% | 6 | | 13 | 222% | 52 |
| 4 | 132% | 10 | | 14 | 233% | 58 |
| 5 | **142%** | 14 | | 15 | 244% | 64 |
| 6 | 153% | 18 | | 16 | 257% | 66 |
| 7 | 164% | 22 | | 17 | 269% | 72 |
| 8 | 174% | 26 | | 18 | 283% | 78 |
| 9 | 182% | 31 | | 19 | 297% | 84 |
| 10 | **191%** | 36 | | 20 | **312%** | 90 |

Levels 21-40 (no requirement listed): 21 327%, 22 344%, 23 361%, 24 379%, 25 398%, 26 418%, 27 439%, 28 461%, 29 484%, 30 508%, 31 533%, 32 560%, 33 588%, 34 618%, 35 648%, 36 681%, 37 715%, 38 751%, 39 788%, 40 828%.

Dual wield: each weapon hits separately with 30% less attack speed (poe2db).

**Starting sword skill:** Sword Slash is the default attack a sword grants (poe2db; skycoach guide). Bloodied Blade is a T1 gem, not the default.

### 2.2 Charged Slash (T1)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Projectile, Lightning | 13 | https://poe2db.tw/us/Charged_Slash | 2026-12-08 | DATAMINE |
| Tier | 1 | - | same | same | DATAMINE |
| Requirements | Level 52, 51 Str, 51 Dex; One or Two Hand Sword | 13 | same | same | DATAMINE |
| Mana cost (slash) | 18 | 13 | same; also skycoach guide (article 2026-12-06) | same | DATAMINE |
| Attack damage (slash) | 144% | 13 | same | same | DATAMINE |
| Conversion (slash) | 75% phys to lightning | 13 | same | same | DATAMINE |
| Shock (slash) | +325% more chance to Shock | 13 | same | same | DATAMINE |
| Range | +0.5 m melee strike | 13 | same | same | DATAMINE |
| Quality | 0-25% increased Shock magnitude | 13 | same | same | DATAMINE |
| Readied spin (from Ready Stance) | Mana 34; attack speed 60% of base; attack damage 133%; cannot Shock | 13 | same | same | DATAMINE |
| Spin projectiles | **5 projectiles, 129% attack dmg each, 100% phys to lightning, chains 3 times**, cannot Shock | 13 | same | same | DATAMINE |
| Projectile quality | Chains +0-2 times | 13 | same | same | DATAMINE |
| Charges Buried Blades on hit | Yes | - | poe2db (per local notes), fextralife/skycoach summaries | same | DATAMINE |
| Cooldown | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

**Conflict:** A search snippet (secondary aggregator, source not named) gave "Cost: 38 Mana" at level 13. poe2db and skycoach both say **18**. Use 18; the 38 is unexplained.

**Does the readied spin scale with % physical damage?** Not found. Per poe2db, the projectiles convert 100% of physical to lightning, so physical-scaling is in question, but no source states whether global "increased physical damage" applies to the converted lightning. `[Unknown]`.

### 2.3 Sand Scour (T1)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Sustained, Channelling | 20 | https://poe2db.tw/us/Sand_Scour | 2026-12-08 | DATAMINE |
| Tier | 1 | 20 | same | same | DATAMINE |
| Requirements | Level 90, 86 Str, 86 Dex; One or Two Hand Sword | 20 | same | same | DATAMINE |
| Mana cost | 54 | 20 | same; skycoach guide | same | DATAMINE |
| Attack time | +0.25 s added | 20 | same | same | DATAMINE |
| Attack damage (strike) | 218% | 20 | same | same | DATAMINE |
| Strike effect | Blinds on hit; +1.9 m strike range | 20 | same | same | DATAMINE |
| Sand Disks | 3 disks at 91% attack dmg each; need a Frenzy Charge (consumed if possible) | 20 | same | same | DATAMINE |
| Disk timing | Hit every 0.15 s; area grows up to 150% over 1.40 s; radius 0.7 m | 20 | same | same | DATAMINE |
| Cooldown | Not listed | - | - | - | - |
| Chain count / conversion | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

Behaviour per local notes (poe2db, pre-launch): Heavy-stuns Primed targets, backsteps, can interrupt skills. Not re-checked this session.

### 2.4 Earthrend (T3)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Trigger, Sustained, Duration | 13 | https://poe2db.tw/us/Earthrend | 2026-12-08 | DATAMINE |
| Tier | 3 | 13 | same | same | DATAMINE |
| Requirements | Level 52, 51 Str, 51 Dex; One or Two Hand Sword | 13 | same | same | DATAMINE |
| Mana cost | 19 | 13 | same; skycoach | same | DATAMINE |
| Fissure / eruption damage | 66% attack dmg | 13 | same | same | DATAMINE |
| Fissure end | Triggers Buried Blade at fissure end | 13 | same | same | DATAMINE |
| Blade duration / cap | 8 s; max 10 active | 13 | same | same | DATAMINE |
| Charged blades | 28% attack dmg, 100% phys to lightning; zap every 0.6 s; radius 3.5 m; 3 targets; blades charge 4 s when hit by Lightning Beams | 13 | same | same | DATAMINE |
| Quality | 0-20% increased AoE | 13 | same | same | DATAMINE |
| Cooldown | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

Guide-site "Tier 3, level 6" in the mmoexp/skycoach summary is a character-level requirement, not a gem level.

### 2.5 Haemorrhage (T3)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Physical, Payoff | 20 | https://poe2db.tw/us/Haemorrhage | 2026-12-08 | DATAMINE |
| Tier | 3 | 20 | same | same | DATAMINE |
| Requirements | Level 90, 86 Str, 86 Dex; One or Two Hand Sword | 20 | same | same | DATAMINE |
| Mana cost | 30 | 20 | same | same | DATAMINE |
| Attack speed | 125% of base | 20 | same | same | DATAMINE |
| Attack damage (normal strikes) | 103% | 20 | same | same | DATAMINE |
| Normal strike bleed | Ruptures Bleeding = 200% of phys hit damage | 20 | same | same | DATAMINE |
| Final strike | 400% of phys hit damage ruptured as bleeding; 25% less attack speed; +4.8 m range; immediate if used from Ready Stance | 20 | same | same | DATAMINE |
| Explosion | 250% attack dmg; radius 1.4 m; 20% less per weapon when dual wielding | 20 | same | same | DATAMINE |
| Cooldown / projectiles / chains / conversion | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

Cross-check: a guide article (mmoexp or skycoach, dated 2026-12-06) gives 103% and "Ruptures Bleeding 400%" with the same level 90 requirement. Consistent with poe2db. Trust stays DATAMINE.

### 2.6 Perforate (T5)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Sustained, Physical | 20 | https://poe2db.tw/us/Perforate | 2026-12-08 | DATAMINE |
| Tier | 5 | 20 | same | same | DATAMINE |
| Requirements | Level 90, 86 Str, 86 Dex; One or Two Hand Sword | 20 | same | same | DATAMINE |
| Mana cost | 29 | 20 | same; skycoach | same | DATAMINE |
| Attack speed | 130% of base | 20 | same | same | DATAMINE |
| Attack damage (strikes) | 140% | 20 | same | same | DATAMINE |
| Drill | 56% attack dmg; 400% more Bleeding magnitude; inflicts Bleeding; 3.2 m length; hits every 0.15 s; +100% AoE with two-handed | 20 | same | same | DATAMINE |
| Blood Waves (Blood Stance) | 312% attack dmg; 5 waves in a nova; 1 m radius; inflicts Bleeding | 20 | same | same | DATAMINE |
| Sand Disks (Sand Stance) | 326% attack dmg; hits every 0.15 s; radius 0.5 m; 1 disk per side | 20 | same | same | DATAMINE |
| Cooldown / projectiles / chains / conversion | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

**Conflict on the same page:** a second entry describes a ground smash that summons spears (Blood Stance default, ActiveSkillsCode `blood_spears`, Slam tag). It contradicts the main entry's Strike tag. Treat the second entry as an unreconciled poe2db artifact.

### 2.7 Seething Metal (Spirit, T4)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | Buff, Persistent, AoE, Projectile, Trigger, Duration | 1 | https://poe2db.tw/us/Seething_Metal | 2026-12-08 | DATAMINE |
| Tier | 4 | 1 | same | same | DATAMINE |
| Spirit reservation | **30 Spirit** | 1 | same | same | DATAMINE |
| Liquefy rate | 1 Buried Blade every 2 s into a floating sword | 1 | same | same | DATAMINE |
| Cap | Up to 6 floating swords | 1 | same | same | DATAMINE |
| Projectile interaction | 50% Surpassing chance for extra floating sword from projectile-count mods | 1 | same | same | DATAMINE |
| Cooldown-recovery interaction | Speeds liquefy rate | 1 | same | same | DATAMINE |
| Mana / damage / cooldown / requirements | **Not listed** | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

Seething Metal's damage numbers from the floating-sword launch are **not found anywhere**. The Projectiles sub-skill heading exists on poe2db with no stats.

### 2.8 Cyclone (T7)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Sustained, Channelling, Wind | 20 | https://poe2db.tw/us/Cyclone | 2026-12-08 | DATAMINE |
| Tier | 7 | 20 | same; skycoach (2026-12-06) | same | DATAMINE |
| Requirements | Level 90, 86 Str, 86 Dex; Dual Swords or Two Hand Sword | 20 | same | same | DATAMINE |
| Cost | **49.3 Mana per second** | 20 | same | same | DATAMINE |
| Attack speed | 330% of base | 20 | same | same | DATAMINE |
| Attack damage | 78% | 20 | same | same | DATAMINE |
| Dual wield | 35% less attack speed; weapons hit separately | 20 | same | same | DATAMINE |
| Sand enhancement | 62% dmg; disks every 0.15 s; area up to 150% over 1.20 s; radius 0.9 m; 1 disk every 0.33 s | 20 | same | same | DATAMINE |
| Blood enhancement | 234% dmg; inflicts Bleeding; 5 waves every 3.1 s in a spiral; radius 1.5 m | 20 | same | same | DATAMINE |
| Enhancement duration | 8 s | 20 | same | same | DATAMINE |
| Other | Cannot be knocked back while channelling; elemental cyclones gain 50% of damage as that element | 20 | same | same | DATAMINE |
| Cooldown / conversion | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

**Note:** poe2db also has a second "Cyclone" entry (300% speed, 66% dmg, `cyclone_channelled`, 229 supports). Ambiguous; treat it as a legacy or monster variant until proven otherwise.

### 2.9 Worldcutter (T11)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Duration, Channelling, Staged | 13 | https://poe2db.tw/us/Worldcutter | 2026-12-08 | DATAMINE |
| Tier | 11 | 13 | same | same | DATAMINE |
| Requirements | Level 52, 51 Str, 51 Dex; **Two Hand Sword** | 13 | same | same | DATAMINE |
| Mana cost | 15 (flat; no cost per second listed) | 13 | same | same | DATAMINE |
| Attack time | 2.67 s | 13 | same | same | DATAMINE |
| Attack damage | 282% | 13 | same | same | DATAMINE |
| Stages | Max 3; channelling ends 1 s after max; **+200% more damage per additional stage**; +1.3 m range | 13 | same | same | DATAMINE |
| Quality | +0-10% more damage per stage | 13 | same | same | DATAMINE |
| Blood variant | 72.2 phys damage per second; 8 s Blood Ground | - | same | same | DATAMINE |
| Sand variant | 111% dmg; sandstorm 1.2 s, hits every 0.15 s | - | same | same | DATAMINE |
| Cooldown / radius / conversion | Not listed | - | - | - | - |
| Per-level values | **Not found** | - | - | - | - |

### 2.10 Bloodied Blade (T1)

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | AoE, Melee, Strike, Physical, Channelling | 20 | https://poe2db.tw/us/Bloodied_Blade | 2026-12-08 | DATAMINE |
| Tier | 1 | 20 | same | same | DATAMINE |
| Requirements | Level 90, 86 Str, 86 Dex; One or Two Hand Sword | 20 | same | same | DATAMINE |
| Mana cost | 62 | 20 | same | same | DATAMINE |
| Attack time | +0.50 s added | 20 | same | same | DATAMINE |
| Strikes | 187% attack dmg; +0.8 m range; extra main-hand hit when dual wielding | 20 | same | same | DATAMINE |
| Explosion | 235% attack dmg; radius 1.5 m; inflicts Bleeding; triggered on Parried target | 20 | same | same | DATAMINE |
| Frenzy Charge | Spending one makes every target hit explode | 20 | poe2db mechanics summary | same | DATAMINE |
| Quality | 0-20% more Bleeding magnitude | - | skycoach/mmoexp article (guide copy of tooltip) | 2026-12-06 | DATAMINE (secondary copy) |
| Per-level values | **Not found** | - | - | - | - |

**Level 19 numbers from the guide copy** (article 2026-12-06): mana 57, 178% attack dmg, char lvl 84, 80 Str / 80 Dex. These are consistent with the level 20 page (lower gem level). Not a per-level table.

### 2.11 Herald of Thunder (Spirit, T4), **1.0 status unconfirmed**

| Field | Value | Level shown | Source | Date | Trust |
|---|---|---|---|---|---|
| Tags | Buff, Attack, Persistent, AoE, Lightning, Herald, Payoff | - | https://poe2db.tw/us/Herald_of_Thunder | 2026-12-08 | DATAMINE |
| Tier | 4 | - | same | same | DATAMINE |
| Spirit reservation | 30 | - | same | same | DATAMINE |
| Gem level range | 4-20 (unique variant 1-20) | - | same | same | DATAMINE |
| Bolt damage | 40-122% (levels 4-20) | 4-20 table | same | same | DATAMINE |
| Hits per cycle | 2 at lvl 10, 3 at 11-20 (cycle lengths: 2 at lvl 4-10, 3 at 11-20, 4 at 21-30, 5 at 31-40) | table | same | DATAMINE |
| Sources | Lament Amulet; Uncut Spirit Gem (level 4) | - | same | DATAMINE |
| Version history | 0.4.0: bolt dmg changed to 40-122% (was 47-143%); 0.3.0 and 0.2.0 radius changes | - | same | DATAMINE (old) |

**Conflict / gap:** the page's version history stops at 0.4.0. The official 1.0 patch notes (local copy) mention Herald of Blood, Herald of Ash, and Herald Plague, but **not Herald of Thunder** by name (grep of `patch-notes-full.md` found no entry). So Herald of Thunder's 1.0 existence and Spirit cost are **unconfirmed**. Treat the table as 0.4-era data.

---

## 3. Supports

| Support | Source | Effect text (exact or paraphrase) | Cost multiplier | Requirements | Tags / category | Numbers and level | Trust |
|---|---|---|---|---|---|---|---|
| Galvanising Blades (I/II) | https://poe2db.tw/us/Galvanising_Blades (2026-12-08) | Supports skills that create Buried Blades; you and Allies gain more damage the more Buried Blades are nearby. Each Buried Blade from supported skills: +3% more melee weapon damage to you or Allies within 2 m. Max 5 blades affect each target. | 130% | +5 Dex | Support | Level-independent on page; no level table | DATAMINE. Official notes list I and II as new (OFFICIAL that they exist). |
| Elemental Penetration | https://poe2db.tw/us/Elemental_Penetration (2026-12-08) | Supported skills Penetrate 30% of enemy elemental resistances. | 120% | +5 Int | Lightning, Cold, Fire; category "Elemental Penetration" (only one per skill) | 30% (no level) | DATAMINE. Official L1329 says Lightning Penetration converted into this. |
| Stun I | https://poe2db.tw/us/Stun (2026-12-08) | Supports skills that hit enemies, building Stun more quickly. | **not found** | **not found** | Support | **no numbers** | DATAMINE (thin); Stun II same text; Stun III builds Stun faster "at the cost of Damage". Official notes L1400: "Stun III: Has renamed Relentless Stun" (name conflict with poe2db). |
| Sharpened Blades | poe2db URL 404 (2026-12-08) | **not found on poe2db** | - | - | - | - | Official notes list it as New Support (OFFICIAL that it exists). A Japanese leak write-up (note.com) mentions a damage line that is **not confirmed** to be Sharpened Blades. Do not use. |
| Blade Eruption | poe2db URL 404 (2026-12-08) | **not found** | - | - | - | - | Official notes list it (OFFICIAL that it exists). No stats found. |

Local official notes also list other 1.0 changes that touch these supports: chain supports' penalty no longer applies to first hit (L1254), Innervate now triggers on Shock (L1326), Thrill of the Kill I gives 25% dmg as lightning (L1408). These are rules, not new supports, and they are **OFFICIAL**.

---

## 4. Behaviour questions

| Question | Finding | Source | Date | Trust |
|---|---|---|---|---|
| Can Charged Slash's Ready Stance spin projectiles hit the same target more than once? | **Not found for Charged Slash.** Official 1.0 notes contain a gem-specific rule for Spark and Twister: "Projectiles fired same time can Hit same target no more than once every 1 second (previously 0.66)." Nothing names Charged Slash. The generic wiki rule: simultaneously fired projectiles normally cannot all hit one target; chained hits are a separate question. | Official notes L984, L1064 (local); poe2wiki Projectile page (via search) | 2026-12-08 | OFFICIAL (for Spark/Twister); Charged Slash: `[Unknown]` |
| Does Charged Slash scale with % physical damage? | **Not found.** Slash converts 75% of phys to lightning and the spin converts 100%. Whether global "increased Physical" applies to converted lightning is not stated. | poe2db | 2026-12-08 | `[Unknown]` |
| Cooldowns | No cooldown listed on any sword gem page checked. | poe2db | 2026-12-08 | - |
| Projectile / chain counts | Charged Slash: 5 projectiles, chains 3 times (+0-2 quality). Sand Scour: 3 disks (not labelled projectile). Earthrend: 3 targets zapped (not chains). Worldcutter: 3 stages (not projectiles). | poe2db | 2026-12-08 | DATAMINE |
| Conversion | Charged Slash slash 75% phys to lightning; spin and projectiles 100%. Earthrend charged blades 100% phys to lightning. Cyclone and others: none listed. | poe2db | 2026-12-08 | DATAMINE |
| Ready Stance / stances | Charged Slash spin needs Ready Stance. Sand Scour hold → Ready Stance (local notes). Haemorrhage Final Strike immediate from Ready Stance. | poe2db | 2026-12-08 | DATAMINE |
| Channelling interruptions | Official L599: channelled skills interrupted need a re-press (Parry exempt). | OFFICIAL, local notes | 2026-12-08 | OFFICIAL |
| Is Charged Slash tested in play (damage, DPS, clear)? | **Not found.** No creator video, Reddit thread, or recap with measured numbers was found. Preview-era articles only relay tooltips. | Searches 2026-12-08 | 2026-12-08 | - |

---

## 5. Tier vs. uncut gem level

| Source | Claim | Date | Trust |
|---|---|---|---|
| skycoach guide (2026-12-06, per fetch) | "Gem Unlock Tier refers to the tier of Uncut Skill Gem needed to unlock each listed skill." Tier 3 gem pairs with char lvl 6, Tier 5 with 14, Tier 7 with 22, Tier 9 with 31, Tier 11 with 41, Tier 13 with 52. | 2026-12-06 | CREATOR-OPINION / secondary. Pairs tier N with the same uncut level N. |
| BoostBae (seller site, via search) | Uncut III needs char lvl 6, V 14, VII 22, IX 31, XI 41, XIII 52, XIV 58, XV 64, XVI 66, XVII 72, XVIII 78, XIX 84, XX 90 (I = 1). | undated | SPECULATION (seller copy, Early Access era) |
| Early Access era summary (search snippet, unnamed) | Rows: row 1 = uncut Lvl 1, row 2 = Lvl 3, row 3 = Lvl 5 ... row 7 = Lvl 13 (so row N = uncut 2N-1). | undated | SPECULATION; conflicts with the rule above |
| Local `theorycraft.md` | Assumes "0.5 rule": tier N = min uncut level N. | 2026-12-08 | Not verified in any source found |

**Answer:** The sources agree that a tier-N gem needs at least uncut level **N** in the skycoach/BoostBae framing. One undated snippet suggests 2N-1. **No official or poe2db statement found** that explicitly defines it. The "0.5 rule" in the local theorycraft file is **not supported by any source** I could find. Verify in-game on launch (Gemcutting window).

---

## 6. Things checked that did not exist as sword gems

| Name | Result |
|---|---|
| Slicing Winds | Official notes list it as a new skill; poe2db Duelist page marks it removed (per prior local notes). Not re-verified. |
| Rain of Steel, Rending Dash, Engage, Blade Conduit, Blade Plunge | Official new skills; not researched (outside requested list). |

---

## 7. Conflicts and staleness

| Item | Conflict | Resolution |
|---|---|---|
| Charged Slash cost | 18 (poe2db, skycoach) vs 38 (search snippet, unnamed) | Use 18; 38 unexplained |
| Herald of Thunder | poe2db data ends at 0.4.0; official 1.0 notes do not name it | Unconfirmed in 1.0 |
| Stun III name | poe2db "Stun III" vs official "Relentless Stun" | Official name wins |
| Perforate | Two entries on poe2db (strike entry vs spear-smash entry) | Strike entry used |
| Cyclone | Two entries on poe2db (channelled vs 300%-speed variant) | Channelled entry used |
| Earthrend "level 6" (guide) | Character-level requirement, not gem level | Read as char lvl |
| Seething Metal tier | Local notes say "Spirit T4"; poe2db confirms tier 4 | Agree |
| Galvanising Blades name | Official "I" and "II"; Galvanic/Galvanising spelling varies | Use "Galvanising Blades I/II" |
| Sharpened Blade vs Sharpened Blades | Singular in vaal.tools snippet; plural in official notes | Use plural (official) |

poe2db pages carry a "Copyright 2014-2026" footer and no per-gem patch dates. Every poe2db page is pre-launch and may change at 1.0.

---

## 8. What is missing (do not assume these)

| Item | Status |
|---|---|
| Per-level (1, 5, 10, 20) damage for Charged Slash, Sand Scour, Earthrend, Haemorrhage, Perforate, Seething Metal, Cyclone, Worldcutter, Bloodied Blade | **Not found** (every poe2db page shows one level) |
| Seething Metal damage numbers | **Not found** |
| Charged Slash projectile same-target behaviour | **Not found** |
| Charged Slash cooldown (none on any page) | **Not found** |
| Charged Slash scaling with % physical | **Not found** |
| Blade Eruption stats | **Not found** (poe2db 404) |
| Sharpened Blades stats | **Not found** (poe2db 404) |
| Stun I numbers | **Not found** |
| Creator observations (Zizaran, Carn, fubgun, Mathil, Ghazzy) | **Not found**; no creator page or recap surfaced in searches |
| Reddit preview testing | **Not found** |
| Herald of Thunder in 1.0 | **Unconfirmed** |
| Tier-to-uncut exact rule | **Unverified** |

**Recommended next steps after launch (2026-12-11):** re-fetch poe2db gem pages (per-level tables may appear), check the Gemcutting window for tiers, confirm Charged Slash projectile behaviour in game, and enter the sword skills into PoB once it supports 1.0.

---

## Sources (all fetched or searched 2026-12-08)

| # | URL | Used for | Trust |
|---|---|---|---|
| 1 | https://poe2db.tw/us/Charged_Slash | Charged Slash | DATAMINE |
| 2 | https://poe2db.tw/us/Sand_Scour | Sand Scour | DATAMINE |
| 3 | https://poe2db.tw/us/Earthrend | Earthrend | DATAMINE |
| 4 | https://poe2db.tw/us/Haemorrhage | Haemorrhage | DATAMINE |
| 5 | https://poe2db.tw/us/Perforate | Perforate | DATAMINE |
| 6 | https://poe2db.tw/us/Seething_Metal | Seething Metal | DATAMINE |
| 7 | https://poe2db.tw/us/Cyclone | Cyclone | DATAMINE |
| 8 | https://poe2db.tw/us/Worldcutter | Worldcutter | DATAMINE |
| 9 | https://poe2db.tw/us/Bloodied_Blade | Bloodied Blade | DATAMINE |
| 10 | https://poe2db.tw/us/Sword_Slash | Sword Slash (table) | DATAMINE |
| 11 | https://poe2db.tw/us/Herald_of_Thunder | Herald of Thunder | DATAMINE (old) |
| 12 | https://poe2db.tw/us/Galvanising_Blades | Galvanising Blades | DATAMINE |
| 13 | https://poe2db.tw/us/Elemental_Penetration | Elemental Penetration | DATAMINE |
| 14 | https://poe2db.tw/us/Stun | Stun I/II/III | DATAMINE (thin) |
| 15 | https://poe2db.tw/us/Sharpened_Blades, https://poe2db.tw/us/Blade_Eruption | 404 | - |
| 16 | https://pathofexile2.com/community/post/683 (local copy `builds/poe2/patch-notes/1.0.0/patch-notes-full.md`) | New skill/support names, Spark/Twister same-target rule, Stun III rename, channel rule | OFFICIAL |
| 17 | https://skycoach.gg/blog/path-of-exile-2/articles/duelist-guide (2026-12-06 per fetch) | Cross-check numbers, tier-to-uncut pairing | CREATOR-OPINION / secondary |
| 18 | https://www.mmoexp.com/News/poe-2-1-0-duelist-guide-all-sword-skills-stances-ascendancies-and-league-starter-potential.html (dated 2026-11-28 per fetch) | Tier/char-level summary, Galvanising Blades text | CREATOR-OPINION / secondary |
| 19 | https://www.mtmmo.com/news/2364--poe-2-10-new-skill-gems-and-support-gem-changes (dated 2026-11-10 per fetch) | Support text cross-check | SPECULATION-level (no source stated) |
| 20 | Search snippets (aoeah.com, poe2wiki Projectile page, BoostBae, vaal.tools) | Support costs, projectile rule, uncut table | SPECULATION unless cited above |

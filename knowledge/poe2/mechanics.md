# PoE2 Core Mechanics (build-relevant)

Legend: **[1.0]** = changed or added in 1.0.0 (the patch-note line is cited where useful). **(verify)** = from 0.x
knowledge and not re-confirmed for 1.0; check in PoB, poe2db or the game before you rely on an exact number.

Patch-note line numbers refer to `builds/poe2/patch-notes/1.0.0/patch-notes-full.md`.

---

## 1. Skills, gems and supports

- **Gems are not items in sockets on gear.** Skills are gems in the Skills panel. Support gems socket **into the skill gem**.
- **Uncut gems**: drops are *Uncut Skill / Support / Spirit Gems* with a level (tier). You "cut" them into any gem of
  that tier or lower that your class/page offers. This means skill *availability* during leveling is gated by
  uncut gem level and drops, not by quest rewards.
- **Support sockets** on a skill gem are added with Jeweller's Orbs (Lesser / Greater / Perfect), up to 5 supports
  (6-link equivalent) (verify).
- **Each support gem can only be socketed once across the whole character** (verify). Plan support allocation across
  skills; don't give two skills the same support.
- **Support tiers** (I / II / III) and **Lineage supports** (unique-like supports from endgame bosses) exist. 1.0 changes
  many supports; check the Support Gem Changes section (patch notes line 1122+).
- **Gem level** is capped by character level and needs attributes. Quality comes from Gemcutter's Prisms.
- **[1.0] The Hooded One can reshape gems**: for gold, any skill or support gem turns back into an uncut gem of matching
  type and level (line 887). This is huge for leveling: switching skills mid-campaign no longer wastes a high uncut gem.
  Build guides should plan skill swaps around it.
- **[1.0]** Spirit gem cutting menus changed: Convalescence was removed from the Witch page, and Raging Spirits moved to
  the Witch page (lines 1103 and 1111).

## 2. Spirit

- Spirit is the reservation resource for persistent skills: auras, heralds, minions, companions, buffs.
- Sources: the campaign (see campaign.md; 100 total in 0.5), sceptres, some body armours/amulets, some uniques and jewels.
- **[1.0]** Several uniques' Spirit was nerfed (e.g. +100 → +60; several have "50% reduced Spirit"). Check line 209 and
  lines 434–508 before planning a Spirit budget around a unique.
- **[1.0]** Embrace the Night keystone: **You have no Spirit**, with Nightguard as a life buffer instead (line 867).
- **[1.0]** Bind Spectre Spirit cost reduced by up to 35% for weaker monsters (line 1015).

## 3. Weapon sets and passive points

- Two weapon sets. Some passive points are **Weapon Set passive points** that can be allocated per weapon set
  (campaign quest rewards give these).
- Builds commonly use weapon swap for a second skill set (e.g. a bow set plus a spear set, or a curse/utility set).
- **[1.0]** Spells cast by "Idle Hands" style uniques use the first valid weapon set (line 275), so weapon-set specifics
  matter for some uniques.
- **[1.0]** Jewel sockets moved off the travel paths: 63 total, behind notables. A free respec is granted at launch.

## 4. Damage calculation (for theorycrafting)

```
Hit DPS   = AvgHit × UsesPerSecond × HitChance × CritFactor
AvgHit    = Σ_type [ (BaseDamage_type + Added_type) × (1 + Σ increased) × Π(1 + more_i) ] × (1 + gain-as-extra)
CritFactor = 1 + CritChance × (CritBonus − 1)          (crit bonus in PoE2 is "+x% Critical Damage Bonus")
EnemyMitigation = (1 − EnemyRes) for elemental/chaos; Armour applies to physical
```

- **Increased/reduced is additive** in one pool. **More/less is multiplicative**. Losing 60% increased from a 400% pool
  costs 60/500 = 12% of damage. A 20% more multiplier is always 20%.
- **Gain X% as extra** applies to the base, before increased/more of the *new* type. Some sources say it is scaled by the
  modifiers of the converted damage type too (verify per source).
- **Gem damage tables**: skill gems list damage per level. Patch notes often give "level 1 → level 20" values. Compare
  ratios at the levels that matter for the task: campaign (gem ~5–15) and endgame (20+, corrupted 21+, +levels from gear).
- **[1.0] Added Attack Time** replaced "Total Attack Time", so those skills now scale with attack speed.
- **[1.0] Crit**: almost all increased crit chance was removed from the tree. Critical Weakness is now +1% *total* crit per
  stack (max 10, 8s), which no longer scales with increases (line ~580).
- **[1.0] Cooldowns start when the effect begins**. Totems and objects share your cooldowns, charges and costs, and you
  pay for totem skills.
- **[1.0] Exposure** −30% res (was −20%).
- **[1.0] Volatility** removed completely. **Arcane Surge** lasts 8s (was 4).
- **[1.0] Combo** falloff is always 6s.
- **[1.0] Dual wield**: hits that use both weapons use the average attack speed. Triggered attacks use the triggering
  weapon's damage.

## 5. Ailments and debuffs (1.0 values)

| Mechanic | 1.0 value | Was |
|---|---|---|
| Poison base duration | 4s | 2s |
| Necrotic Poison **[1.0]** | doesn't count toward the poison stack limit | — |
| Gas clouds | always apply a single Necrotic Poison while you stand in them | repeated poisons |
| Bleed magnitude | 30% of pre-mitigation phys hit per second | 15% |
| Bleed duration vs monsters | 8s | 5s |
| Ignite duration | 5s | 4s |
| Wildfire-type ignite spread | every 0.5s | 1s |
| Impale stack cap | 20 (easier to apply) | 60 |
| Impale extraction on a Poisoned target | explodes (unscalable phys, 1.5m) | — |
| Armour Break / Fully Broken duration | 15s | 12s |
| Fully Broken Armour | +25% phys damage taken | 20% |
| Freeze / Pin consumption | Normal/Magic 1×, Rare 2×, Unique 3× | 1× |
| Withered | 5% increased **DoT** taken, max 10 stacks | 5% chaos taken |
| Jagged Ground | 4s, slows 40% | — |
| Decay **[1.0]** | Chaos debuff (Contagion, Essence Drain, Profane Ritual), consumed by Soul Extraction etc. | — |
| Corrupted Blood **[1.0]** | reworked into extra life loss when taking damage, capped at 50% life | — |

The tree lost most **sources** of Bleed, Poison, Impale, Blind, Daze and Armour Break in 1.0. Ailments are harder to
apply and stronger per stack, so ailment builds need the skill or support itself to apply them.

## 6. Defences

- **Armour** (physical mitigation, worse against big hits), **Evasion** (+ **Deflection**, partial avoidance) (verify
  how deflection works in 1.0), **Energy Shield**, **Block** (shields, Raise Shield), **resistances** (cap 75%, max res
  can go higher).
- **[1.0]** Parry and Raise Shield now scale from gem level 1 to 20 (line 915).
- Campaign resistance penalty: there is a penalty as you progress. Treat 75% elemental res as required by the endgame and
  aim for about 50% or more by the end of the campaign. Check campaign.md for where penalties apply (verify the 1.0 values).
- **Chaos resistance** starts negative. Plan for it on Witch / Sorceress / ES builds.
- **Stun / Heavy Stun / Ailment threshold**: PoE2 punishes low stun threshold hard while leveling. Include stun
  threshold in each act's safety check for melee and low-life builds.
- **[1.0] Flasks**: charge regen ×2.5, life recovery ×2, mana recovery ×2.5. Flask nodes give fixed-duration bonuses.
  **Up to 6 charm slots** (was 3).
- **[1.0]** Players have 1 Power (was 5) where player Power matters.

## 7. Minions and companions

- **[1.0]** Companions revive after 15s, other minions after 7.5s.
- **[1.0]** A minion damage fix makes spell-based Spectres and Tamed Beasts deal much less (around −55% at gem 20).
  Attack-based high-power ones gain damage.
- **[1.0]** Banners: 1 per type, 100 Glory, 10s duration.
- **[1.0]** The Archon of Undeath buff now gives 25% more *Undead* Minion damage.

## 8. New keystones (1.0)

Emergency Aid, Trarthan Ingenuity, Arcane Archery, Withering Disintegration (Witch/Sorc NE: Withered also increases
chaos hit damage taken, but you deal no DoT), Indomitable Will, Embrace the Night (Shadow/Monk NE: no Spirit, uses
Nightguard). **Reworked:** Pain Attunement, Unwavering Stance, Dance with Death. Full text is in Passive Skill Tree
Changes (line 845+).

## 9. Azmeri Spirits / Rite of Passage buffs (1.0 values)

These are possession buffs from Rite of Passage and the Atlas. The full table is at lines 589–598. Owl, Serpent, Primate,
Bear, Boar, Ox, Wolf, Stag and Cat each give a different package, e.g. Stag gives +3% max ele res and 20% damage as
extra lightning. These matter for mapping strategy, not for the leveling plan.

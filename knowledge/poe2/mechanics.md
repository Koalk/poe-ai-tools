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
- **Uncut gem drop levels** `[poe2wiki "Uncut Support Gem", edited Oct 2025, pre-1.0, VERIFY-1.0]`: Uncut **Support**
  Gem level 1 from area level 4, **2 from 16, 3 from 33, 4 from 45, 5 from 55**. Uncut **Skill** Gem level by area level:
  27 → 8, 32-33 → 9, 37 → 10, 42-45 → 11, 47 → 12, 53-55 → 13, 58 → 14, 62 → 14-15, 66 → 14-16, 70 → 15-17,
  74 → 16-18, 78 → 17-19, 80 → 17-20, 86 → 19-20. A support's tier = the uncut support level that cuts it (supports
  have no levels). Uncut supports are scarce in the campaign (timesaver.gg 0.5.5 article, no numbers): rank which skills
  get them, and keep a lower-tier filler in each socket until the upgrade's drop level (e.g. Close Combat I → II at
  area 55). Used in the Storm Blade guide's review, 2026-12-14.
- **Support sockets**: a cut skill gem has **2 support sockets**. Jeweller's Orbs *set* the count: **Lesser → 3**
  (drop level 25; one guaranteed at Orok Camp, Act 3, per Game8, VERIFY-1.0), **Greater → 4** (drop level 45),
  **Perfect → 5**, the maximum (drop level 65) `[poe2db 2026-12-12]`. An orb only works on a gem with fewer sockets
  than it sets, so a Perfect can take a 2-socket gem straight to 5. Consequence for leveling: **plan 2 supports per
  skill until Act 3**, 3 on the main skill after the first Lesser, 4 around Lv 45+, 5 in maps. Ascendancy-granted skills
  gain sockets at character levels 36, 64 and 90 (guide sites, VERIFY).
- **Support compatibility**: every support lists the skill types it can support (e.g. Vanguard I/II: Shield skills
  only; Steadfast: Channelling; Vampirism/Stunforged: Strikes; Defensive Stance: skills that enter Ready Stance). The
  in-game panel refuses a wrong pairing; **PoB keeps it and silently ignores it**, so check every pairing (see the
  pob-workflow skill §2b).
- **Each support gem can only be socketed once across the whole character** (verify). Plan support allocation across
  skills; don't give two skills the same support.
  **Contrary evidence, 2026-12-12 (poe.ninja `[LADDER]`, real characters from the game API):** many top 1.0 characters
  socket the same support on several skills. Duelistlox (Lv 82) has Rapid Attacks II and Ancestral Call II on both
  Charged Slash and Bloodied Blade. GaulShattering (Lv 89) has Raging Cry, Cooldown Recovery II and Tireless on three
  warcries. 1.0 does have a **per-skill family** rule: one support per "family" on a skill, e.g. Rapid Attacks I and II
  can't share a skill (patch notes lines 1294, 1370). So the per-character rule is probably gone. Confirm in game
  before guides rely on duplicates.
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

## 3. Weapon sets (a.k.a. weapon swap) and weapon set passive points

Source: poe2wiki "Weapon set" (read 2026-12-10, version history up to 0.5.5), 1.0 patch notes and the Master at Arms
transcription. Weapon sets are one of PoE2's biggest build levers. **Every guide must say what each set is for.**

### 3.1 How swapping works

- A character has **two weapon sets** (main hand + off hand each), and both are equipped all the time. You swap
  manually with the keybind (default **X**) or in the inventory. **Swapping is instant** (since 0.3.0).
- **Skills are bound to weapon sets.** By default a skill uses the active set if it can, and **automatically swaps** to
  the other set if it needs that set's weapon. In the skill's info panel you can pin each skill to Set 1, Set 2 or both.
  Pressing a skill pinned to the other set swaps weapons (and the passive tree, see 3.2) and then uses it. This is how
  builds run e.g. a bow skill on Set 1 and a spear skill on Set 2 from one skill bar.
- Some skills (e.g. **Blink**) must be assigned to **all** weapon sets to be usable.
- **The same weapon can be used in both sets**: right-click the weapon set button in the Equipment panel (on
  controller, hold Y/triangle). Use this when the second set exists only for its **weapon set passive points** (3.2).
- **[1.0] Master at Arms, Manifold Master notable**: gain an **additional (third) weapon set**, 1 free Weapon Mastery per
  set, and **6 regular passive points become weapon set points** (new-ascendancies.md line ~113). The wiki says
  "6 additional", but the official text is a conversion, not extra points.
  **Verified 2026-12-12:** the third set is real and in use. PoB-PoE2 dev parses "Gain an additional Weapon Set" as the
  `AdditionalWeaponSet` flag and shows Set 3 (skill groups get a `set3` pin, specs get `WeaponSet3` nodes). Live 1.0
  characters run it (Mobalytics: p4wnyhof Lv 63, Ulfhednar Lv 72, Ronarray's gear tab has Set 3), and poe.ninja shows
  Manifold Master on 57–74% of Master at Arms sword builds. Each set picks its own mastery, and creators read the
  mastery as **active only while its set is active**. Common uses: the **same weapon in all three sets**, each with a
  different mastery and its own weapon set points, with skills pinned per set (p4wnyhof: Ruin for Bloodied Blade,
  Conviction for Perforate, Determination for Rending Dash); or a utility weapon in set 2/3 (dagger for Shroud, talisman
  for Pounce, 2H mace for warcries). How to cycle three sets by hand (one key vs a new bind) is not documented.
  PoB does **not** parse Manifold Master's "Martial Weapons have 20% reduced Attribute Requirements", and it misreads
  Vaal Artefacts' "30% reduced Attribute Requirements" as +10 to each requirement, so check weapon requirements by
  hand on Master at Arms.
- **[1.0] Two-handed weapons in one hand: Giant's Blood keystone** (PoE2's Titan's Grip). Text in the 1.0 tree
  (PoB 1.0 data, poe2way 1.0.0 data): "You can wield Two-Handed Axes, Maces and Swords in one hand · Triple Attribute
  requirements of Martial Weapons · Inherent Life granted by Strength is halved". It allows 2H + shield and 2H + 2H
  (dual wield). The weapon still counts as two-handed for passives (poe2wiki / forum). Not changed in the 1.0 notes.
  Bottom-left of the tree; 8–15 points from the Duelist's usual paths `[PoB]`. Requirement reductions apply to the
  tripled value (Ulfhednar takes Vaal Artefacts for this reason). Treefingers grants it as an item.
  Ladder evidence 2026-12-12 `[LADDER]`: Duel_WASD (Lv 80) uses it with Manifold Master and **no Vaal**: a Regalia
  Longsword (poe.ninja shows 68 Str / 48 Dex) + Ezomyte Tower Shield at 171 Str / 118 Dex, which is about 68×3×0.8 /
  48×3×0.8. So low-requirement 2H bases make it reachable early. Use: 2% of all Master at Arms, 19% of Lv 80+
  (mostly 2H mace + shield).
- **[1.0] Which weapon pairs grant Parry** `[PoB data, CharacterMeleeSkills.lua]`: any Buckler or Targe off hand;
  **1H sword + 1H sword**; **2H sword + 1H sword** (Giant's Blood). A lone 2H sword and 2H + 2H get **no** Parry. Dagger
  pairs have their own Parry. So a sword build that wants Parry without a shield dual-wields swords.
  Open: Duel_WASD has Parry socketed with 2H sword + Tower Shield. Either Tower Shields also grant it, or another set does.

### 3.2 Weapon set passive skill points

- Weapon set points are a **separate pool per set**: the quest rewards ("+2 passive points") and conversions such as
  Manifold Master's "6 Passive Skill Points become Weapon Set Skill Points" give each set its own points, and the tree
  switches with the weapon. **Regular points** (level − 1 + ascendancy passive points − converted points) pay only
  for the shared tree. In game each set shows its own counter, e.g. "6 (12)" = 6 of 12 spent (seen 2026-12-14, Lv 28,
  Manifold Master + 3 quests). A node can be taken in every set with each set's points. PoB doesn't enforce the two
  pools (its level estimate checks shared + the largest set only).
- **Sources (0.5): campaign rewards** (Book of Specialisation and similar: Crowbell, Una's Lute, Kabala, Tradition's
  Toll, Silverfist, Aggorat heart, Dark Mists, Hinekora, plus 4 former-Interlude rewards). That's **24 points**,
  i.e. the "+2 passive points" quest rewards in campaign.md are the weapon set points. Each set can use up to all 24.
  Olroth's Boon (rare 10-rune Verisium remnant) gives +1. `VERIFY-1.0`: the 4 Interlude rewards moved in 1.0.
- **Restrictions:** **keystones and jewel sockets cannot be weapon-set specific.** Jewels in weapon-set-allocated
  sockets are not possible. Put keystones and jewel sockets in the shared part of the tree.
- Reallocating a weapon set point as a regular point requires unspeccing the same number of weapon set points.
- The wiki also claims the Witch Hunter notable "Weapon Master" converts up to 100 regular points to weapon set points
  (verify on the 1.0 tree; the wiki text is garbled).

### 3.3 What recalculates on swap

| Thing | On swap |
|---|---|
| Character stats (life, res, damage mods...) | Recalculated **instantly** for the new set (weapons + that set's passives) |
| Life / ES / Runic Ward | If above the new max, capped immediately. If below, unchanged |
| Mana | If above the new max, **decays rapidly** to the new max |
| **Spirit** | Recalculated instantly. Persistent skills that no longer fit are **disabled**; they come back when Spirit allows |
| Skill modifiers (damage, duration, cooldown...) | **Snapshotted when the skill is used.** A buff cast on Set 2 keeps Set 2's duration after you swap back |

Implications:
- **Spirit can differ per set** (sceptres give Spirit, weapon-set passives, persistent skills bound to one set). A setup
  that reserves on Set 2 using a sceptre's Spirit **turns off** when you swap to Set 1. Check Spirit on **both** sets.
- **Buff/duration snapshot trick**: cast a buff or debuff skill from a set specced for duration/effect, then fight on
  the damage set (wiki example: Mana Tempest + Arcane Surge on Set 2 with +50% duration keeps 15s on Set 1).
- Swapping away from a set with more life can't hurt you; swapping back doesn't refill. Avoid builds that swap to a
  lower-max set mid-fight unless planned.
- **[0.5.5 fixes]**: auras/supports from the inactive set no longer apply; alternate-set skills can no longer be used
  without the swap; unique-granted skills need that unique in the active set. Old "free" weapon-swap tricks from
  before 0.5.5 are gone.
- **[1.0]** Fixed: companions from skills bound to one set sometimes didn't spawn (line 1787). Fixed: weapon swapping
  could slow Time of Need's timer (line 1786).
- **[1.0]** Idle Hands puppets cast spells from your **first valid weapon set** (line 275).

### 3.4 Common build patterns

**Many builds use just one set**, and that's fine, **especially during the campaign** before any min-maxing: put the same weapon in both sets and allocate the weapon set points
identically, so they act as normal points. A second set is only worth the complexity when it gains something concrete.

| Pattern | Set 1 | Set 2 | Weapon set points |
|---|---|---|---|
| **Single set (default)** | main weapon | same weapon ("use in both sets") | identical on both sets |
| Two weapon types | main skill weapon (e.g. bow) | second skill weapon (e.g. spear, mace) | each set's weapon nodes and damage type |
| Damage vs utility | damage weapon | sceptre / focus for Spirit, curses, buffs, banners | Set 2: duration, curse, aura effect |
| Clear vs single target | clear skill weapon | boss skill weapon | specialise each set |
| Same weapon, two trees | same weapon (right-click "both sets") | same weapon | e.g. Set 1 offence nodes for mapping, Set 2 defence nodes; or per-skill damage nodes |
| Leveling | main weapon | the off-type weapon you found, or a Spirit sceptre | early campaign: usually both sets identical, then split |

Set roles belong to a **build phase**. A build that pivots (leveling-playbook.md §1b) re-plans every set at the gate
for the new damage type (e.g. clear / support / single target). A set used only for a Phase 1 skill ends at the pivot.

### 3.5 Other tree notes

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

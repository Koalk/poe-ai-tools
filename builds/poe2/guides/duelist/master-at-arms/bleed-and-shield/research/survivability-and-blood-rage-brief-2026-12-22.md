# Brief: survivability and Blood Rage for Koalkado (written 2026-12-22)

Written for: a fresh Claude session with no memory of the one that wrote this. It holds the request, what is known and
how well, and what is still open. Nothing here has been applied to the guide, the PoB code, the planner files or the page.

> **Done 2026-12-22.** Outcome: [guide.md](../guide.md), "Survivability in early maps (2026-12-22)". Several claims below were
> corrected; the open defence question moved to [hybrid-vs-armour-brief-2026-12-22.md](hybrid-vs-armour-brief-2026-12-22.md).

## What the player asked for

Koalkado (Duelist / Master at Arms, Lv 66 at the 2026-12-22 import, league Conquerors of Wraeclast) has just finished the
campaign and is starting to struggle in tier 1 maps. Build: Bloodletter Duelist (Bloodied Blade → Perforate, Eviscerate).

1. **Gear:** which pieces to change as soon as possible for survivability, in order.
2. **Passive tree:** which changes to make now for survivability.
3. **Blood Rage:** the player wants to test it a little as the main Frenzy Charge source. Give a concrete setup to test.
4. **A good critical pass over the existing build and the ideas below.** Treat the earlier conclusions as claims to check.

The goal behind the Frenzy work, in the player's words: "generate the frenzy charges as passively as possible then i can
spend them on whatever combo I want". They also said "Before we add this on the guide I want to make sure we have
investigated correctly", so the first output is recommendations in chat, not guide edits.

## Read this before using PoB

- **PoB went from 0.26.0 to 0.27.0 on 2026-12-22 at 12:54. Every `[PoB 0.26]` number below was measured before that.**
  Re-measure the ones a recommendation rests on.
- **Quest rewards are now free nodes on the tree** (off by default), no longer Config checkboxes, and older builds are not
  migrated. Node ids and the `act` argument: [poe2-pob-workflow](../../../../../../../.claude/skills/poe2-pob-workflow/SKILL.md),
  "Per-loadout feasibility". Allocate them after importing. I assumed the player claimed every reward; not confirmed.
- **The open build is misleading as it stands.** `Bloodletter Duelist 2026-12-20` (saved, loadout 06, Lv 77) shows 14
  Spirit, −266 unreserved, fire −35 / cold −60 / lightning −39. That fits the missing quest nodes for the most part, not a
  sudden change in the build. It is also the *plan*, not the character.
- **0.26.0 had a false tree link (58815-37084).** Loadouts 01-06 used it to reach Greatsword (10048), and 03-06 also jewel
  socket 24912. 0.27.0 drops those nodes. Reconnecting in 06 costs 6 points instead of 3. The guide, PoB code, planner
  files and page still show the old route, so don't copy a tree route from them without checking it. The player planned to
  fix that build in a separate session.
- **Start from a fresh import:** `character_import {"name": "Koalkado", "target": "new"}`. My earlier import was never saved
  and is gone.
- **Config used for the numbers below:** `multiplierRage` 30, `conditionReadied`, `conditionUsedSkillFromReadyStanceRecently`,
  `conditionEnemyBleeding` on, `enemyIsBoss` "Boss"; main skill Perforate, statSet "Blood Waves"; all quest rewards on.

## The character at import `[PoB 0.26]`

| Stat | Value |
|---|---|
| Life / EHP | 1,553 / 2,823 |
| Resistances | fire 60, cold 37, lightning 14, chaos 14 |
| Attributes | Str 169, Dex 87 (needs 82: body armour and Combat Frenzy 12), Int 43 |
| Spirit | 143, 53 free |
| Armour / Evasion / Deflection | 359 / 1,372 / 0 |
| Perforate, Blood Waves | 17,085 combined (10,048 hit + 7,037 bleed) |

**Ascendancy, 4 points used:** Manifold Master, Pit Fighter, masteries Conviction / Determination / Ruin.

**Tree, 104 points.** Notables seen: Armed to the Teeth, Bleeding Out, Bloodletting, Bravado, Coagulation, Combatant, Full
Counter, Grandstanding, Heavy Blade, Readied Recovery, Singular Purpose, Spirit of Daresso, Tempered Defences, Voracious,
plus 7 that the output cut off. Jewels: Blight Eye (socket 2491), Haemorrhaging Ruby of Stunning (59740).

**Gear:**

| Slot | Item | Notes |
|---|---|---|
| Set 1 weapon | Honour Beak, Claymore | "Bonded: 40% increased effect of Fully Broken Armour" |
| Set 2 | Ghoul Saw cutlass + Rondel de Ezo buckler | Parry comes from the buckler |
| Helmet | Behemoth Crown | +98 life, +35% fire. The player called it bad, but it is one of the better pieces |
| Body | Vengeance Hide (Smuggler Coat) | 43 Spirit, fire 23, cold 20 + 14, lightning 14, **no life** |
| Gloves | Torment Caress | 49 life, cold 34, lightning 19, 5% attack speed |
| Boots | Bushwhack (unique) | Gives the Pins that feed Combat Frenzy. **No life or resistance** except runes; about 20 Dex |
| Amulet | Mind Rosary | +112 life, +12 all attributes, +26 Str, +12 Dex, cold 19 |
| Ring 1 | Horror Knuckle | fire 27, **no life** |
| Ring 2 | Sol Grip | lightning 17, weak |
| Belt | Woe Lock | fire 25, chaos 14, 2 charm slots, **no life** |
| Charms | Staunching, Breath of the Mountains | |

**Skills (9 groups, the maximum):** Herald of Blood 12, Combat Frenzy 12, Bloodhound's Mark 11, War Banner 5, Engage 13,
Bloodied Blade 14 (Open Wound, Rapid Attacks I, Close Combat I), Rending Dash 13, Eviscerate 12, Perforate 14 (Brutality II,
Concentrated Area, Close Combat I, Open Wound). Gems can be level 16 at Lv 66.

## Findings so far

### Gear `[PoB 0.26]`

| Swap | Life | EHP | Side effects |
|---|---|---|---|
| Bushwhack → rare boots (80 life, 30 cold, 30 lightning) | +87 | +22% | Dex 67, below the 82 needed |
| Same boots with 16 Dex and a lightning rune, plus rare ring 2 (60 life, 30 lightning, 15 fire) | +153 | **+50%** (4,241) | fire 75, cold 67, lightning 57; Dex 76, still 6 short; −2% DPS |
| Mind Rosary → Serpent's Egg | −172 | −14% | cold 18, chaos 34, Dex 78 |
| Behemoth Crown → Elevore | −63 | −13% | fire 25, Dex 112 |
| Both uniques | −235 | −26% | fire 25, cold 18 |

- The rare items are example rolls I made up, not market finds. Nobody has checked what such pieces cost.
- One typical high roll is worth, in EHP: 12% all resistances +12.8%, 30% cold or lightning +10.5% each, 8% maximum life
  +7.3%, 80 life +5.6%, 30% fire +5%.
- My reading: ring 2 and the belt can go first at no cost to the build. The boots are the biggest gain, but only once
  something replaces Bushwhack's Pins (that is what Blood Rage would do) and its Dex.
- The two uniques don't pay for themselves until other slots cap resistances.

### Blood Rage

- 5% chance of a Frenzy Charge per Rage spent `[poe2db]`. Maximum 3 charges, 15 s duration.
- **Battle Trance** (node 37276) is 4 points away: three +2 nodes then +8, so 30 → 44 maximum Rage. That is about 2.2
  charges per cast, about 2.5 with Charge Profusion I `[Estimate]`.
- Cooldown 8.6 s at gem 14, 8.4 s at 16 (64 Str / 64 Dex). Cooldown Recovery II (T4, +40%) brings it to about 6 s;
  I (T3) is +30%. **Second Wind** stores two uses but recovers 50% (I) or 40% (II, III) slower: a better opener, fewer
  charges over time.
- Rate: about 0.41 charges/s against about 0.19 from Pins today `[Estimate]`.
- Damage: 30 → 0 Rage is −23.5%; 44 Rage with Battle Trance is +11% `[PoB 0.26]`. So cast it right after the big hit or as
  a pack dies.
- Refill: only one hit per 0.5 s can grant Rage. The character has three "+1 Rage on Melee Hit" nodes. Rage support on
  Bloodied Blade: I (T1) +3, II (T4) +5, III (T5) +5. About 4.5 s of attacking for 44 `[Estimate]`. Prolonged Fury (49550,
  1 point) slows Rage loss by 25%.
- Suggested test: Blood Rage replaces Engage; Bloodied Blade gets Rage II or III + Perpetual Charge; loop Bloodied Blade →
  Perforate → Blood Rage. Keep Combat Frenzy and Bushwhack at first. If Blood Rage carries the charges alone, dropping
  Combat Frenzy frees 30 Spirit, and Bushwhack frees the boots.

### Other Frenzy sources

- **Defensive Styles** (ascendancy, 57008) costs the next 2 points and offers one of three:
  - *Bait and Switch:* Deflect a hit if you haven't Recently (4 s), and that Deflect grants a charge. Up to one per 4 s
    while being hit. Deflecting also reduces that hit, so it has a defensive side.
  - *Restraint:* prevents 0.5% of life loss from hits per Rage (maximum 50%), then you lose that much over 4 s; 30% less
    effects of Rage. At 44 Rage that is 22%. **I did not evaluate it.** Blood Rage empties the Rage it depends on.
  - *Abundance:* life leech can overflow maximum life.
  - It competes with Traditions of Combat → Vaal Artefacts, the guide's plan for these points.
- **Valako's Roar** charm (about 1 ex) can replace Breath of the Mountains at no stat cost.

### Armour break if Parry leaves the loop

- Fully Broken Armour is +29% hit, +17% combined, nothing on bleed `[PoB 0.26]`, and lasts 12 s.
- One Parry with Shattering Parry (2,376 at gem 16) and Armour Demolisher I (×1.5) breaks about 3,560, against monster
  armour of 2,146 at Lv 66 and 2,712 at 70, before any boss multiplier. One Parry per 12 s should do on bosses `[Estimate]`.
- Ferocious Roar (talisman in Set 3) gives 2 Rage per enemy Power in range, 40 from one boss, plus armour break. With Int 43
  the gem is limited to level 11. It costs a gem slot and a button.

### Rejected, and why

| Idea | Reason |
|---|---|
| Resonance | 17-20 points, no anoint, no passive Endurance source that fits |
| Oro's Sacrifice in Set 3 | Charge line is on the weapon, so it should stop on swap (inference, not tested); 2,400 fire damage before resistance to build 3 Flames. In Set 1 it has no physical damage |
| Pragmatism | About 29 div, and 1.0 removed its free charms |
| Rending Apex, Mark for Death | Rending Apex can't be obtained in 1.0; Mark for Death no longer breaks armour itself |
| Hitting yourself with lightning for Valako's Roar | No item, passive or skill found that does it |

## Not looked at yet

- **Defensive passives.** I never searched for them. Nothing here says which life, resistance, armour/evasion or recovery
  nodes are near this tree, or what to refund for them.
- Whether the Parry nodes (Full Counter, Grandstanding, Combatant and similar) are still worth their points if Parry drops
  to once per 12 s. Check which pool each one is in: weapon set points can't be moved to the shared tree.
- Empty rune sockets, jewels with life or resistances, and flasks as cheap fixes.
- What actually kills the character: big hits, elemental hits, chaos, or bleed/poison. The player hasn't said.
- Weapon upgrade, and gem levels as cheap damage (Perforate 14 → 16 is about +10% `[Estimate]`).
- Real prices for the rare gear.

## What the player has confirmed or decided

- In game: Perpetual Charge (25% not to consume) still gives Blood Stance, and extra-charge chances add together.
- They have no Greentusk pair and expect Engage to feel clunky.
- They see Blood Rage as a promising option and noted it removes Parry, and with it the armour breaking.
- They would accept Bait and Switch + Valako's Roar, maybe with the amulet, as the fallback.
- Older preference (2026-12-15, while leveling): damage nodes first, defence only as a few milestones. This request asks for
  survivability explicitly, so defensive nodes are in scope; show what damage each one costs.
- Not reported yet: whether Serpent's Egg gives 2 charges per Pin.

## Where things are

- Guide: [guide.md](../guide.md), sections "Frenzy Charges", "Supports", "Weapon sets", "Loadouts" and the update log.
- Earlier research: [set audit](set-audit-2026-12-19.md), [bleed rework](bleed-rework-2026-12-19.md),
  [pivot options](pivot-options-2026-12-19.md), [stances and supports](stances-and-supports-1.0.md),
  [tree priorities](tree-priorities-2026-12-15.md).
- The repo had uncommitted changes in the guide, PoB code, planner files, page source and `tools/pob-local/` when this was
  written. They are the player's, from before this brief.
- Repo rules (sources, number labels, asking before saving a PoB build or republishing): [AGENTS.md](../../../../../../../AGENTS.md).

## Useful result

An ordered list of gear changes with the stats to look for per slot, a list of passive changes with node names, cost and
what each does to EHP and DPS, and a Blood Rage setup to try in maps. If the player agrees after testing, the guide, PoB
loadouts, planner files and page follow in one pass.

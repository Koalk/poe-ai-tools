# Classes and Ascendancies (1.0.0)

Ascendancy change details: patch notes lines 613–844, plus the
[ascendancy section index](../../builds/poe2/patch-notes/1.0.0/README.md). For new ascendancies use
[new-ascendancies.md](../../builds/poe2/patch-notes/1.0.0/new-ascendancies.md). A per-ascendancy buff/nerf
verdict page is in `builds/poe2/patch-notes/1.0.0/summary.html` (its data is in `_src/build_summary.py`).

| Class | Signature weapons / theme | Ascendancies | 1.0 status |
|---|---|---|---|
| Warrior | Maces, slams, warcries | Titan · Warbringer · Smith of Kitava | Warbringer & Smith changed; Titan minor |
| Mercenary | Crossbows, grenades | Tactician · Witch Hunter · Gemling Legionnaire | **Gemling heavily changed** (long section) |
| Ranger | Bows | Deadeye · Pathfinder | Pathfinder changed (Explosive Concoction buff) |
| Huntress | Spears, buckler/parry | Amazon · Ritualist · Spirit Walker | Amazon unchanged; Spirit Walker tamed beasts reworked |
| Witch | Minions, chaos, fire | Infernalist · Blood Mage · Lich · Abyssal Lich | Infernalist: Altered Flesh is now phys→**fire** |
| Sorceress | Elemental spells, staves | Stormweaver · Chronomancer · Disciple of Varashta | Stormweaver unchanged; Chronomancer bug fix only |
| Monk | Quarterstaves, martial | Invoker · Acolyte of Chayula · **Martial Artist** | Chayula: new nodes (Shared Teachings, Herald of the Dreamer), chaos contributes to freeze/ignite/shock |
| Druid | Talismans, shapeshifting, primal | Oracle · Shaman | Oracle changed; Shaman unchanged |
| **Duelist (new)** | Swords (1H/2H), Glory/Valour, blocks | **Knight** · **Master at Arms** | Knight and Master at Arms transcribed (Master at Arms: 2026-12-10 news post) |
| **Shadow (new)** | Daggers, traps, darkness | **Assassin** · **Infiltrator** | Both transcribed |

## Start positions

- The Shadow shares a start area with the Monk (the Embrace the Night keystone is "north-east of the Shadow/Monk start",
  line 867).
- Duelist start: (verify on the 1.0 tree; very likely between Warrior and Mercenary/Ranger, as in PoE1).

## New skill lists (useful for leveling-skill picks)

- **Duelist skills** (lines 54–76): Arcane Parry, Blade Conduit, Blade Plunge, Bloodied Blade, Charged Slash, Cyclone,
  Earthrend, Echoing Strikes, Engage, Eviscerate, Gladiator's Prowess, Haemorrhage, Intimidate, Perforate, Rain of Steel,
  Rending Dash, Sand Scour, Sandblast, Seething Metal, Slicing Winds, Shock and Awe, Skewer, Worldcutter.
- **Shadow skills** (lines 92–122): Blade of Night, Blade Vortex, Cloak of Darkness, Cluster Trap, Cobra Lash, Concussive
  Trap, Contingency Plan, Detonate, Duplicity, Eclipse, Electrocution Trap, Ethereal Knives, Fire Trap, Freezing Trap,
  Grim Bargain, Jagged Edge, Nightmare, Null Trap, Pestilent Volley, Poison Trap, Scrap Collector, Shadow Assault, Shadow
  Extraction, Shroud, Viper's Bite, Viper Strike, Weaver's Trap, Whirling Blades, Whispers of the Damned.
- **Other new skills**: Molten Forge (mace), Blood Rage (spear), Spirits of Solerai (Sorceress persistent), Soul
  Extraction (occult).

Gem tiers and exact numbers for the new skills are **not in the patch notes**. Get them from poe2db once datamined (see
sources.md) and label anything before that as an estimate.

## Choosing a class for a requested archetype

Any class can use any skill gem in PoE2. Class choice is about **start position + ascendancy**. When the user asks for
"X skill build", compare the 2–3 ascendancies that scale X best, and give a reason for each: the multiplier source,
the defensive layer, and how it plays while leveling.

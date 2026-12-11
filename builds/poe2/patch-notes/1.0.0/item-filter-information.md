# PoE2 1.0.0 item filter information (GGG)

Source: GGG, "Full Release Item Filter Information", https://pathofexile2.com/news/1420 (posted 2026-12-11,
Kelly_GGG). Transcribed from the page on 2026-12-11. GGG lists **no new filter keywords or syntax changes**: only
item class changes, new, renamed and removed items, and gem metadata paths (not copied here).

NeverSink replied under the post: "FINALLY! Thanks for the data [...] Time cranking." His last PoE2 release was
0.10.4a (2026-10-15), so a 1.0 release was not out yet when this was written.

## What this breaks in NeverSink 0.10.4a (checked 2026-12-11 against `1-REGULAR`)

- 52 active rules use `Class == "Shields"`. 1.0 splits that class into **Tower Shields**, **Crest Shields** and
  **Targes** (Bucklers stay a separate class). `==` is an exact match, and "Targes" doesn't contain "Shields".
- 91 bases on the removed list below are still in active rules, and 5 old names from the renamed list are too
  (Rune of Acrobatics, Armoured Cap, Armoured Vest, Wyrm Quarterstaff, Plated Raiment). Expect the 1.0 client to
  reject or misread those lines.
- No rules exist for the new classes One Hand Swords, Two Hand Swords, Daggers or Traps, or for the league
  currency (Crimson Iron etc.).
- Conclusion: wait for NeverSink's 1.0 release before generating a real filter.

**Update, same day:** NeverSink released 1.0.0 (2026-12-11 16:28 UTC) and the submodule now points at it. Rechecked
against the lists below: no removed or renamed bases left, no `"Shields"` class, all new classes and the league
currency covered. Section ids and the campaign cut-off (`AreaLevel <= 64`) are unchanged from 0.10.4a.

## Item class changes: Shields split

- **Tower Shields** (17): Splintered Tower Shield, Painted Tower Shield, Braced Tower Shield, Barricade Tower Shield, Effigial Tower Shield, Rampart Tower Shield, Heraldric Tower Shield, Stone Tower Shield, Crucible Tower Shield, Ancestor Tower Shield, Phalanx Tower Shield, Defiant Tower Shield, Blacksteel Tower Shield, Royal Tower Shield, Fortress Tower Shield, Vaal Tower Shield, Tawhoan Tower Shield
- **Targes** (15): Hardwood Targe, Pelage Targe, Studded Targe, Crescent Targe, Chiseled Targe, Feathered Targe, Stratified Targe, Carved Targe, Mosaic Targe, Aureate Targe, Grand Targe, Mammoth Targe, Baroque Targe, Soaring Targe, Golden Targe
- **Crest Shields** (15): Blazon Crest Shield, Sigil Crest Shield, Emblem Crest Shield, Jingling Crest Shield, Sectarian Crest Shield, Omen Crest Shield, Wayward Crest Shield, Seer Crest Shield, Stoic Crest Shield, Empyreal Crest Shield, Deified Crest Shield, Intricate Crest Shield, Sekheman Crest Shield, Vaal Crest Shield, Blacksteel Crest Shield

## New items by class

- **Stackable Currency** (18): Crimson Iron, Sanguine Iron, Sovereign Iron, Crimson Copper, Scarlet Hide, Incurable Hide, Undying Hide, Crimson Leather, Vermilion Gold, Auric Gold, Eternal Gold, Crimson Silver, Raw Bloodstone, Bloodvial of Komaki, Bloodvial of Eldra, Bloodvial of Rithva, Bloodvial of Sevira, Mark of Silas
- **Skill Gems** (56): Soul Extraction, Molten Forge, Arcane Parry, Bloodied Blade, Sand Scour, Cyclone, Engage, Rending Dash, Perforate, Charged Slash, Haemorrhage, Worldcutter, Slicing Winds, Eviscerate, Rain of Steel, Intimidate, Seething Metal, Blade Conduit, Poison Trap, Fire Trap, Concussive Trap, Freezing Trap, Electrocution Trap, Blood Rage, Detonate, Ethereal Knives, Pestilent Volley, Blade of Night, Shadow Assault, Shadow Extraction, Whirling Blades, Null Trap, Cluster Trap, Whispers of the Damned, Contingency Plan, Blade Vortex, Viper's Bite, Cobra Lash, Scrap Collector, Grim Bargain, Cloak of Darkness, Eclipse, Jagged Edge, Nightmare, Duplicity, Gladiator's Prowess, Skewer, Shock and Awe, Sandblast, Weaver's Trap, Spirits of Solerai, Viper Strike, Earthrend, Blade Plunge, Echoing Strikes, Shroud
- **Support Gems** (90): Abundant Remnants I, Abundant Remnants II, Amplification, Ancestral Advantage, Ancestral Inferno, Armour Implosion, Atmospheric Mana, Beguiling Shades, Blade Eruption, Blood Reave, Bloodthirst, Breaking Pin, Calculated Traps, Chain Reaction, Cleaving Stance, Cloud Of Vipers, Cold Inhibitor, Combustion, Conceal, Dark Torture, Darktongue's Reproach, Deatheater, Decay Support, Defensive Stance, Dismember I, Dismember II, Durability II, Elemental Penetration, Eroding Sands, Escalating Totems, Excision, Explosive Retreat, Fire Inhibitor, Font of Anger, From the Icy Brink, Galvanising Blades I, Galvanising Blades II, Glorious Carnage, Gouge, Greatwolf's Bane, Grounding Rod, Growing Storm, Hyrri's Draw, Imminent Doom, Impaling Blade I, Impaling Blade II, Impaling Blade III, Infernal Empowerment, Infusion Inhibitor, Inner Rage, Lightning Inhibitor, Lunar Bombardment, Lundara's Gale, Meginord's Pride, Multitrap, Ngamahu's Fire, Open Wound, Open Wound II, Overchannel, Overpowering Fury, Pinned, Planned Fuse, Prolonged Electrocution, Puppet Master I, Puppet Master II, Quench, Reprieve, Resilient Shades I, Resilient Shades II, Sand and Death, Sandstorm, Searing Flame III, Sevira's Devotion, Sevira's Malice, Sharpened Blades, Shattering Parry, Silas' Hunger, Sitting Duck, Skitterbots, Solerai's Spite, Spectral Staggershot, Spectral Twinshot, Splintering Ice, Stunforged, Unstable Ground, Vampirism, Viridi's Lead, Volatile Shades, Wasting Hex, Wind Blades
- **Augment** (11): Legacy of Seske's Spoon, Legacy of Ervig's Cane, Legacy of Gatecrasher, Soul Core of Vizoma, Legacy of Winter's Bite, Legacy of Shiversting, Legacy of Greentusk, Legacy of Bluetongue, Legacy of Redbeak, Legacy of Aegis Aurora, Legacy of The Fallen Formation
- **Pinnacle Keys** (3): Sevira's First Signet, Sevira's Second Signet, Sevira's Third Signet
- **Amulets** (1): Scarlet Pendant
- **Belts** (1): Loaded Belt
- **One Hand Swords** (24): Kalguuran Shortsword, Vampiric Sword, Temporal Blade, Gothic Sword, Dark Blade, Imperial Sword, Shortsword, Broadsword, Sanctuary Sword, Scimitar, Charred Shortsword, Sickle Sword, Slaughter Blade, Treasured Blade, Cutlass, Runic Shortsword, Kopis, Commander Sword, Falchion, Mortuary Sword, Sabre, Molten Shortsword, Messer, Machete
- **Two Hand Swords** (27): Montante, Ornate Longsword, Holy Longsword, Tyrant Blade, Covetous Blade, Cursed Blade, Primordial Blade, Greatsword, Ancestral Sword, Corroded Longsword, Bastard Sword, Vampiric Longsword, Rippled Longsword, Ritual Sword, Arced Blade, Flourished Longsword, Saw Blade, Arming Longsword, Claymore, Twilight Longsword, Regalia Longsword, Dread Longsword, Khanda, Flamberge, Hungering Longsword, Lithe Blade, Balanced Longsword
- **One Hand Maces** (3): Lumen Mace, Execratus Hammer, Torment Club
- **Two Hand Maces** (3): Greatmace, Precise Greathammer, Giant Maul
- **Quarterstaves** (3): Pious Quarterstaff, Anima Quarterstaff, Graceful Quarterstaff
- **Spears** (3): Temple Spear, Striking Spear, Helix Spear
- **Talismans** (3): Roaring Talisman, Wingbeat Talisman, Condemned Talisman
- **Daggers** (22): Crescent Dagger, Glass Shank, Crone Knife, Simple Dagger, Skinning Knife, Moon Dagger, Engraved Knife, Obsidian Dagger, Bloodletting Dagger, Mail Breaker, Phantom Kris, Parrying Dagger, Charged Dirk, Cinquedea, Hexed Blade, Honed Dagger, Ornate Knife, Midnight Dirk, Ritual Dagger, Plate Piercer, Spectral Kris, Storm Dagger
- **Traps** (22): Jaw Trap, Amphora Trap, Arsonist's Trap, Lethal Trap, Voltaic Trap, Hook Trap, Heavy Trap, Mechanised Trap, Masterwork Trap, Clay Trap, Clamping Trap, Urn Trap, Brazier Trap, Bladed Trap, Spike Trap, Conduit Trap, Snare Trap, Lead Trap, Medallion Trap, Clockwork Trap, Refined Trap, Basket Trap
- **Bows** (5): Chieftain Bow, Warbow, Double Limb Bow, Greatbow, Heavy Bow
- **Crossbows** (7): Intricate Crossbow, Infernal Crossbow, Extravagant Crossbow, Conscripted Instrument, Cumbrous Crossbow, Dedalian Crossbow, Esoteric Crossbow
- **Wands** (2): Searing Wand, Frigid Wand
- **Sceptres** (2): Clasped Sceptre, Chronal Sceptre
- **Staves** (2): Druidic Staff, Rending Staff
- **Helmets** (15): Sentinel Greathelm, Goliath Greathelm, Guardian Greathelm, Velvet Cap, Covert Hood, Noble Circlet, Twilight Tiara, Magus Tiara, Decorated Helm, Gallant Helm, Lavish Crown, Archon Crown, Shaded Mask, Death Mask, Shabby Hood
- **Boots** (13): Featherweight Boots, Monument Greaves, Totemic Greaves, Leatherplate Boots, Embroidered Boots, Studded Sandals, Elaborate Sandals, Flexile Sabatons, Bold Sabatons, Gilt Leggings, Pious Leggings, Velour Shoes, Bladed Shoes
- **Gloves** (12): Titan Mitts, Destroyer Mitts, Hardened Bracers, Engraved Bracers, Embroidered Gloves, Adorned Gloves, Burnished Gauntlets, Ornate Gauntlets, Righteous Cuffs, Signet Cuffs, Furtive Wraps, Utility Wraps
- **Body Armours** (29): Maji Platemail, Colosseum Plate, Champion Cuirass, Glorious Plate, Conqueror Plate, Abyssal Cuirass, Strider Vest, Hardleather Coat, Exquisite Vest, Belted Coat, Imperial Robe, Havoc Raiment, Arcane Raiment, Enlightened Robe, Lamellar Mail, Gladiator Armour, Heroic Armour, Tournament Mail, Overclad Armour, Gilded Vestments, Venerated Mantle, Revered Vestments, Corvus Mantle, Zenith Vestments, Clandestine Jacket, Monastic Garb, Reckoner Jacket, Umbral Garb, Assassin Garb
- **Tower Shields** (3): Phalanx Tower Shield, Defiant Tower Shield, Blacksteel Tower Shield
- **Crest Shields** (3): Stoic Crest Shield, Empyreal Crest Shield, Deified Crest Shield
- **Targes** (3): Mosaic Targe, Aureate Targe, Grand Targe
- **Bucklers** (3): Ornate Buckler, Array Buckler, Aegis Buckler
- **Foci** (3): Attuned Focus, Radiant Focus, Oracular Focus
- **Mana Flasks** (1): Anemic Flask
- **Coin** (1): Prospero's Coin

## Renamed (59)

- Ancient Greatblade → Chieftain Sword
- Sword Spear → Bladed Spear
- Stun III → Relentless Stun
- Jagged Ground I → Jagged Ground
- Jagged Ground II → Tectonic Ground
- Brutality III → Pure Brutality
- Eternal Flame III → Inferno
- Elemental Armament III → Elemental Conflux
- Nova Projectiles I → Nova Projectiles
- Blind I → Surprise Attack
- Blind II → Blinding Potency
- Projectile Acceleration I → Projectile Acceleration
- Projectile Acceleration II → Phasing
- Projectile Deceleration I → Heavy Projectiles I
- Projectile Deceleration II → Heavy Projectiles II
- Overcharge → Overamplification
- Pin I → Pin
- Bounty I → Bounty
- Crescendo III → Ancestral Crescendo
- Swift Affliction III → Acute Affliction
- Shock Conduction → Shock Conduction I
- Ambush → Find Weakness
- Rapid Casting III → Shifting Rapid Casting
- Galvanic Shards → Shockburst Shards
- Shockburst Rounds → Galvanic Rounds
- Ammo Conservation III → Measured Ammo Conservation
- Fresh Clip I → Fresh Clip
- Fresh Clip II → Rapid Clip
- Mirage Archer → Projected Mirage
- Upheaval I → Upheaval
- Upheaval II → Seismic Upheaval
- Bidding III → Master's Will
- Profanity I → Profanity
- Profanity II → Pervasive Profanity
- Flamepierce → Innocence's Ambition
- Freezefork → Sin's Lament
- Ambrosia → Ambrosia I
- Remnant Potency I → Remnant Potency
- Remnant Potency II → Remnant Resonance
- Refraction III → Subjugation
- Mark for Death → Mark for Death I
- Inhibitor → Charge Inhibitor
- Living Lightning → Living Lightning I
- Durability → Durability I
- Mark of Siphoning → Mark of Siphoning I
- Thrill of the Kill → Thrill of the Kill I
- Accelerated Growth II → Malignant Growth
- Fan The Flames → Fan The Flames I
- Empowered Sparks I → Charged Sparks
- Empowered Sparks II → Polar Sparks
- Practical Magic I → Practical Magic
- Nova Projectiles II → Burst Nova
- Rune of Acrobatics → Rune of Liberation
- Legacy of A Worthy Foe → Legacy of Eyes of the Runefather
- Legacy of Horns of Bynden → Legacy of Horns of Brynden
- Armoured Cap → Plumed Cap
- Armoured Vest → Adorned Coat
- Wyrm Quarterstaff → Aeonic Quarterstaff
- Plated Raiment → Scholar's Raiment

## Removed (91)

Marching Mace, Bandit Mace, Structured Hammer, Solemn Maul, Heavy Greathammer, Disintegrating Maul, Waxing Quarterstaff, Bladed Quarterstaff, Guardian Quarterstaff, Twin Bow, Adherent Bow, Militant Bow, Twin Crossbow, Cannonade Crossbow, Bleak Crossbow, Branched Spear, Jagged Spear, Howling Talisman, Fury Talisman, Cruel Talisman, Elegant Plate, Heavy Plate, Stone Cuirass, Layered Vest, Runner Vest, Lizardscale Coat, River Raiment, Adherent's Raiment, Ceremonial Robe, Mantled Mail, Trailblazer Armour, Golden Mail, Occultist Mantle, Plated Vestments, Heartcarver Mantle, Itinerant Jacket, Hatungo Garb, Hawker's Jacket, Elegant Greathelm, Noble Greathelm, Wrapped Cap, Deerstalker Hood, Sandsworn Tiara, Jungle Tiara, Cabalist Helm, Cassis Helm, Hallowed Crown, Inquisitor Crown, Pariah Mask, Avian Mask, Ancient Mitts, Feathered Mitts, Refined Bracers, Spiked Bracers, Baroque Gloves, Gold Gloves, Zealot Gauntlets, Ornate Cuffs, Adorned Wraps, Elegant Greaves, Carved Greaves, Serpentscale Boots, Elegant Slippers, Dunerunner Sandals, Bastion Sabatons, Shamanistic Leggings, Treerunner Shoes, Bulwark Tower Shield, Noble Tower Shield, Goldworked Tower Shield, Polished Targe, Stone Targe, Avian Targe, Dekharan Crest Shield, Quartered Crest Shield, Glowering Crest Shield, Spikeward Buckler, Jingling Buckler, Bladeguard Buckler, Arrayed Focus, Cultist Focus, Hallowed Focus, Vision Rune, Lesser Vision Rune, Greater Vision Rune, Omen of Chaotic Rarity, Omen of Chaotic Quantity, Omen of Chaotic Monsters, Omen of Chaotic Effectiveness, Brutus' Brain, Shrouded Mail

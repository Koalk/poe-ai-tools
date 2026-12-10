# PoE2 1.0.0 — New Ascendancies (transcribed from patch-note images)

These ascendancies were only shown as images in the official patch notes. Everything below is a
transcription of those images (originals in [images/](images/)). Values marked `0(0-20)%` are
quality-scaling values exactly as shown in the tooltips. Skill gem levels shown are as in the preview
(level 15 / 18 tooltips, "Requires Level 64/78").

The **Master at Arms** (Duelist) was not in the patch-note images; it was revealed in an official news post on
2026-12-10 (images `web.poecdn.com/public/news/2026-12-10/Master1-5.png`, saved as `images/MasterAtArms1-5.jpg`,
linked from poe2db). Transcription in the next section.

---

## Duelist — Master at Arms

Source: `images/MasterAtArms1.jpg` … `MasterAtArms5.jpg` (official, 2026-12-10). Node costs and paths are not
labelled; the tree layout below comes from reading the images.

**Graph** (read from the images by the user, 2026-12-10). Each node costs 1 point and the start is free:

```
Start ─┬─ Lessons in War ─┬─ Deadly Current / Myriad Flurry / Forged in Pain      (lightning / cold / fire)
       │                  ├─ Lightning Strikes / Avalanche / Heat Mirage
       │                  ├─ The Storm Lord / One with Winter / From the Ashes
       │                  └─ Tsoatha's Blessing / Mountain's Favour / Molten Offering
       ├─ small 1 ── Formative Years ─┬─ small 3 ── Traditions of Combat
       │                              └─ small 4 ── Defensive Styles
       └─ small 2 ── Manifold Master (→ Weapon Masteries, free)
```

Cumulative costs: Manifold Master 2 · Formative Years 2 · Traditions or Defensive Styles 4 · whole centre 6 ·
Manifold + whole centre = **8 (all points)** · Lessons in War 1 + 1 per row notable.

### Lessons in War (notable, multi-choice)
- Select a Skill learned from your time with a Warband. Enables a set of passives associated with the selected Skill.
  1. Grants Skill: **Forge of the Molten One**
  2. Grants Skill: **Tempest of the Snowy Peaks**
  3. Grants Skill: **Conduit of the Stormy Seas**

All three are Attacks · Lv 15 · Cooldown 6.00s · Requires Level 64 · **Requires any non-Talisman Melee Martial
Weapon** · "Cannot Attack with thrown weapon until recalled" · reusing the skill recalls the weapon.

**Forge of the Molten One** (Trigger, AoE, Fire, Duration; Cost 66 Mana; sub-skills Flare, Eruption)
- Superheat your weapon and hurl it at the target location, encapsulating it in a molten sphere. Standing near the
  sphere periodically grants you Redblade-Forged, which is Consumed by your Strikes to unleash a fiery flare. Slams
  that hit the sphere cause an eruption of lava.
- Molten Sphere has 6 base Durability; Slams reduce Sphere Durability by 1
- Gain Redblade-Forged every 0.6 seconds while within 3 metres of your Molten Sphere
- Redblade-Forged causes Strikes to Trigger a Flare
- Molten Sphere duration is 10 seconds
- Quality: Molten Sphere has +0(0-4) base Durability
- Notables: **Forged in Pain** (Molten Eruptions grant Redblade-Forged on Hit) · **Heat Mirage** (Consuming
  Redblade-Forged causes a Forged Mirage to Echo the Strike) · **From the Ashes** (Ignites you inflict spread to other
  Enemies that stay within 1.5 metres for 0.5 seconds) · **Molten Offering** (Gain added Fire Attack damage equal to
  30% of thrown weapon's Fire damage)

**Tempest of the Snowy Peaks** (Trigger, Melee, AoE, Cold, Duration; sub-skill Ice Burst)
- Coat your weapon in frost and hurl it at the target location, enveloping it in an icy Tempest. Projectiles that
  touch the Tempest are copied and Trigger a burst of ice at the end of their flight. Slamming the Tempest Triggers
  bursts of ice under nearby enemies.
- Tempest has 10 base Durability; Slams reduce it by 2; Projectiles reduce it by 1
- Icy Slam targets enemies within radius of 4 metres; Tempest duration is 10 seconds
- Quality: Copied Projectiles gain added Cold damage equal to 0(0-10)% of thrown weapon's damage
- Notables: **Myriad Flurry** (Create 3 Tempests with 40% less Durability; Tempests no longer copy Projectiles) ·
  **Avalanche** (Tempests destroyed by Projectiles Trigger Icy Slam under enemies within their radius) · **One with
  Winter** (Freeze you inflict can be Consumed +1 times before being removed) · **Mountain's Favour** (Gain added
  Cold Attack damage equal to 30% of thrown weapon's Cold damage)

**Conduit of the Stormy Seas** (Trigger, Melee, Projectile, AoE, Lightning, Duration, Chaining; sub-skills Living
Conduit, Living Bolt, Brinerot Arc)
- Charge your weapon and hurl it at the target location, creating an electrified Conduit. Striking the Conduit
  Triggers Living Conduits to emerge and fire lightning bolts at enemies. Projectiles that pass through the Conduit
  cause it to Trigger deadly Brinerot Arcs.
- Conduit can Trigger Brinerot Arc once every 0.15 seconds; Conduit base Durability is 10
- Quality: Conduit base Durability is 0(0-4)
- Notables: **Deadly Current** (Brinerot Arcs Chain an additional time; Create an additional Conduit) · **Lightning
  Strikes** (Strike Skills you use within the Conduit's radius also cause it to Trigger Brinerot Arc) · **The Storm
  Lord** (Lightning Damage from Hits does not contribute to Shock Chance; Lightning damage from Hits Contributes to
  Electrocution Buildup; Targets you Electrocute are Shocked) · **Tsoatha's Blessing** (Gain added Lightning Attack
  damage equal to 30% of thrown weapon's Lightning damage)

### Traditions of Combat (notable, multi-choice)
- Choose a culture from which to learn and unlock passive benefits
  - **Vaal Artefacts:** 10% chance to Aggravate Bleeding on targets you Hit with Attacks · Weapons have 30% reduced
    Attribute Requirements · Life Leech recovers based on your Fire damage as well as Physical damage
  - **Maraketh Artefacts:** Cold Damage from Hits also Contributes to Flammability and Ignite Magnitudes · Hits from
    your Sand Disks inflict 1 Wind Blade · 15% increased Strength
  - **Karui Artefacts:** +200 to maximum Life · Attacks gain added Physical damage equal to 15% of their Life Cost ·
    Using a Mana Flask grants Guard equal to 100% of Flask's recovery amount for 4 seconds

### Defensive Styles (notable, multi-choice)
1. Prevent 0.5% of Life Loss from Hits per Rage up to 50%, then lose that much Life over 4 seconds; 30% less effect
   of Rage
2. Life Leech can Overflow maximum Life; 80% less amount of Life Leeched while on Full Life
3. Deflect the next Hit you take if you haven't Deflected Recently; Deflecting grants a Frenzy Charge if you haven't
   Deflected Recently

### Formative Years (notable, multi-choice)
- Select a clever trick learned in your youth
  1. **Blades of the Blackguard** (Attack; Trigger, Melee, Sustained, Duration; Lv 13; Cost 0; Cooldown 0.50s (5
     uses); Attack Damage 66%; Requires Level 52; any Martial Weapon or Unarmed): Your Slams Trigger Blades to erupt
     at their target location. Blades can be charged with Chaining Lightning beams, firing their own periodic Chain
     Lightning. A Blade Eruption per 2.5 m² of Slam area, up to 5 Blades; eruption radius 1 m; Blade duration 8s;
     Blades charge for 4s when Hit by Lightning beams; limit 10 active Blades. Quality: +0(0-0.4) m eruption radius.
  2. **Blood of the Arena** (Buff; Persistent, Physical; Lv 15; Requires Level 64): Your Physical Hits cause Blood
     Loss, and Leech Life based on the target's Blood Loss. 20% of Physical damage dealt by your Hits causes Blood
     Loss · 32% of Blood Loss on enemies Leeched as Life on Killing Blow · 18% of Blood Loss Consumed is Leeched as
     Life. Quality: 0(0-5)% of Physical damage dealt by your Hits causes Blood Loss.
  3. **Sand of the Dunes** (Attack; Trigger, AoE, Sustained, Duration; Lv 15; Attack Damage 47%; Requires Level 64):
     Trigger a Sand Disk when you Heavy Stun a target. Cannot Stun enemies · Disks gain up to 150% more area of effect
     over their base duration · Disks Hit every 0.15s · Disk duration 1.4s. Quality: +0(0-0.4)s Disk duration.

### Manifold Master (notable)
- Gain an additional Weapon Set
- Select 1 free Weapon Mastery for each Weapon Set
- Weapons have 20% reduced Attribute Requirements
- 6 Passive Skill Points become Weapon Set Skill Points

Weapon Masteries (each "This Passive Skill is free to allocate"):
- **Pinpoint:** 20% more Ignite duration · 20% increased Cooldown Recovery Rate · 20% less Movement Speed Penalty
  from using Skills while moving
- **Ruin:** Strikes deal Splash Damage · Generate 1 Glory when you kill an enemy · Warcries Empower an additional Attack
- **Conviction:** 20% of Blood Loss on enemies Leeched as Life on Killing Blow · Physical Damage with Hits is Lucky ·
  Final Strikes can be performed twice in succession
- **Malice:** Hits with Empowered Attacks Impale · Ambushing Hits inflict Corrupted Blood equal to 30% of Damage · +5
  to Maximum Darkness
- **Consideration:** +15% to Block chance · 10% increased Spirit · Fissures Branch an additional time
- **Bombardment:** Repeatable Attacks have 20% chance to Repeat an additional time · Projectiles have 50% additional
  chance to Chain · Targets can be affected by +1 of your Poisons at the same time
- **Determination:** Intimidate enemies in your Presence on kill · Parried Debuff lasts for an additional +1 second ·
  Your Strikes are Vampirically Boosted once every 6 seconds

**Blood Loss** ([poe2db](https://poe2db.tw/us/Blood_Loss)): "All Physical damage over time taken by a target
(including Bleeding) is accumulated as Blood Loss." It is a running total that payoffs read, not a damage-dealing
debuff. Blood of the Arena adds hit damage to that total but does **not** apply Bleeding. Payoffs: Herald of Blood
(explosion partly based on accumulated Blood Loss), Blood Hunt, Bloodhound's Mark, Herald of the Royal Queen
(Atziri's Acuity), Hiltless.

Open: whether the multi-choice picks (Lessons in War, Traditions, Defensive Styles, Formative Years, masteries) can
be changed after allocation, and at what cost; whether thrown-weapon skills need the weapon in a spare set.

---

## Duelist — Knight

Source: `images/Knight1.jpg`, `images/Knight2.jpg`

### Honourbound (notable)
- Grants Skill: **Honourbound Blade**
- Gain 4 Valour every 2 seconds while a Rare or Unique monster is in your Presence
- Gain 4 Valour per 10 Glory consumed

**Honourbound Blade** — Attack · Trigger, Melee, AoE · Level 15 · Requires Level 64
- Generate Valour in combat to become Honourbound, causing your Strikes to consume Valour to launch forward Waves of Justice.
- Become Honourbound on reaching maximum Valour
- While Honourbound, Strikes consume 5 Valour to trigger Waves of Justice
- Cannot gain Valour while Honourbound
- Count as having maximum Valour while Honourbound

### Oathsworn (notable)
- When you become Honourbound, gain a random non-damaging Shrine buff for 20 seconds

### Righteous Bastion (notable)
- Gain Guard for 4 seconds equal to 25% of Damage Blocked

### Lead the Crusade (notable, multi-choice)
- Skills which require Glory generate 3 Glory every 2 seconds
- Select one:
  1. 15% more Damage while a single Rare or Unique enemy is in your Presence; 15% less Damage taken while Surrounded
  2. 15% more Damage while Surrounded; 15% less Damage taken while a single Rare or Unique enemy is in your Presence

### Glorious Entrance (notable)
- Grants Skill: **Liberator's Chariot**

**Liberator's Chariot** — Banner · Attack, Melee, AoE, Physical, Duration, Channelling, Travel, Conditional · Level 15 · Cost 7.2 Mana per second · Added Attack Time +0.10s · Attack Damage 558% · Requires Level 64
- Build Glory by Attacking enemies. When you have maximum Glory, you may Channel to ride into battle on the Liberator's Chariot, causing significant Stun buildup, pushing through enemies and exploding when crashing into obstacles that cannot be pushed. Provides a Banner Aura while Channelling which is placed when the charge ends.
- This skill generates 50% less Glory from Unique Monsters
- Requires 100 Glory to use
- This skill generates 100% of Monster Power as Glory when you Hit with an Attack
- 400% more Stun buildup
- Charge speed is affected by Movement Speed modifiers instead of Attack Speed modifiers
- 30% increased Movement Speed while Charging
- Standards are Triggered while Charging with 100% increased Cooldown Recovery Rate

### Esteemed Mentor (notable)
- Grants Skill: **Summon Squire**

**Summon Squire** — Minion · Companion, Persistent, Meta · Level 15 · Requires Level 64
- Summon a Reviving Companion to aid you in combat. Your Squire can be given equipment in the Skills Panel and will use socketed Skills.
- Squire is one level lower than you
- Squire has 90 to all Attributes
- Squire has +25 to each Attribute per Socketed Gem which requires that Attribute, doubled for Single-Attribute Gems
- Can only use Non-Talisman Melee Martial Weapons
- Can only use Melee Attacks, Warcries and Marks
- Cannot use Skills granted by Equipment
- Squire deals 20% more Damage for each different Skill they have used in the past 8 seconds
- Squire takes 80% less Damage
- Increases and Reductions to Squire's maximum Life instead apply to Toughness
- Squire has +30% to all Elemental Resistances
- Quality: Squire has 0(0-20) to all Attributes
- Place one or more Skill Gems into this Meta Gem's sockets in the Skills Panel. The socketed skills will be incorporated into the Meta Gem's effect.

### Bannerlord (notable, multi-choice — choose one Standard)
All Standards: Level 15, Requires Level 64, Meta gems ("Place one or more Skill Gems into this Meta Gem's sockets…").

1. **Maraketh Standard** — Attack · Buff, Persistent, Trigger, AoE, Duration
   - Your placed Banners periodically kick up Whirlwinds, Slowing enemies and Blinding them in its area of effect. Entering or leaving the Whirlwind collapses it, dealing damage, causing Knockback and Buffing nearby Allies.
   - Create 3 Whirlwinds when you place a Banner
   - Placed Banners create a Whirlwind every 2.2 seconds
   - Placed Banners add a stage to a Whirlwind in their area every second
   - Modifiers to Cooldown Recovery Rate also apply to Whirlwind creation and stage gain frequency
2. **Karui Standard** — Attack · Buff, Persistent, Trigger, Melee, Slam, AoE, Duration
   - Your placed Banners periodically thrust Earthen protrusions from the ground. Warcries performed near these protrusions will cause them to shatter, Slamming surrounding enemies and Buffing nearby Allies.
   - Create 3 Earthen Protrusions when you place a Banner
   - Placed Banners create an Earthen Protrusion every 1.4 seconds
   - Modifiers to Cooldown Recovery Rate also apply to Earthen Protrusion frequency
3. **Vaal Standard** — Spell · Buff, Persistent, Trigger, AoE, Physical, Duration
   - Your placed Banners periodically form fields of Blood Ground, dealing damage over time to enemies in its area of effect, and Buffing Allies that enter them for a short time.
   - Create 2 Blood Fields when you place a Banner
   - Placed Banners create a Blood Field every 8 seconds
   - Modifiers to Cooldown Recovery Rate also apply to Blood Field frequency
4. **Ezomyte Standard** — Buff · Persistent, AoE, Aura, Meta
   - Your placed Banners apply the socketed Curse Skill to any enemies within their area.
   - Banner Auras also apply socketed Curse Skills to enemies
   - Supported Curses have 20% less Magnitudes
   - Quality: Supported Curses have 0(0-5)% more Magnitudes
5. **Kalguuran Standard** — Attack · Buff, Persistent, Trigger, AoE, Lightning, Duration, Hazard
   - Your placed Banners periodically mark the ground with runes. These Runemarks explode when enemies approach dealing Attack damage that is not based on your Weapon's damage, applying Electrocution Buildup, and Buffing nearby Allies.
   - Create 6 Runemarks when you place a Banner
   - Placed Banners create a Runemark every 0.75 seconds
   - Modifiers to Cooldown Recovery Rate also apply to Runemark frequency

---

## Shadow — Assassin

Source: `images/Assassin_Tree_Part1.jpg`, `images/Assassin_Tree_Part2.jpg`

### Reaper's Touch (notable)
- Gain 1 Reaper's Touch per Power of slain Rare or Unique Enemies
- 15% more Damage against Unique enemies

**Reaper's Touch (mechanic)**
- You can have up to 100 Reaper's Touch.
- You lose 1 Reaper's Touch if able when Hitting a Normal or Magic target to give that Hit Culling Strike and infinite Culling Strike threshold.
- All Reaper's Touch is lost if you go 10 seconds without gaining any.

### Soul Collector (notable)
- Gain 1 Killstreak per Power of slain enemies

**Killstreak (mechanic)** — Killstreak causes you to become stronger the more monsters you kill within an area, unlocking bonuses at the milestones below. Milestone rewards are permanent within each area. If you go 8 seconds without killing an enemy, your Killstreak resets to the highest milestone you've achieved.

| Killstreak | Reward |
|---|---|
| 25 | 15% more Evasion and Energy Shield |
| 60 | Gain 20 Reaper's Touch (once per area) |
| 100 | Gain 5 life on Opening Blow |
| 150 | Enemies in your Presence are Haunted |
| 250 | 8% increased Skill Speed |
| 400 | Intimidate enemies in your Presence on kill |
| 600 | Gain 5% increased Critical Hit chance per second up to 40%, resetting when you Critically Hit |
| 800 | 50% increased Opening Blow Threshold |
| 1000 | Culling Strike against Unique Enemies, with 100% increased Culling Strike Threshold |

### Lethal Venom (notable)
- Poisons you inflict deal Damage 30% faster
- Cannot inflict non-Necrotic Poison on targets already inflicted with non-Necrotic Poison
- Non-Necrotic Poison you inflict has 20% chance to be re-inflicted as Necrotic Poison after expiring, with an unscalable duration of 20 seconds

**Necrotic Poison (mechanic)** — behaves identically to regular Poison, except that Necrotic Poison does not count towards the maximum number of Poisons that can affect a target. This means that any number of Necrotic Poisons can affect a target at the same time, in addition to regular Poisons. Necrotic Poison also cannot be Spread. A target can only be affected by a single Necrotic Poison from gas clouds at a time.

### Prospero's Blade (notable)
- Unlocks: Soul Contracts
- Unique Bosses drop Prospero's Coins when slain
- You can equip up to 2 Prospero's Coins

### Elusive Shade (notable)
- Grants Skill: **Into The Shadows**
- Deflect all Hits while in Stealth

### Veil of Night (notable)
- Grants Skill: **Into The Shadows**
- Deflected Hits do not break Stealth

**Into The Shadows** — Spell · Trigger, AoE, Duration · Level 18 · Cooldown 8.00s · Cast Time Instant · Requires Level 78
- Your supernaturally enhanced reflexes allow you to turn the tables on enemies. This Skill is automatically Triggered when you are Hit, causing you to enter Stealth, create a Shade, and dull the senses of enemies around you, reducing their ability to detect you as if they were Blinded.
- Cannot be detected for 2 seconds after entering Stealth
- Shades have 1433 maximum Life
- Dulls the senses of enemies within 10 metre radius
- Enemy senses are dulled for 4 seconds
- Quality: 0(0-20)% increased Cooldown Recovery Rate

### First Blood (notable)
- Grants Skill: **Bloodstalker**

**Bloodstalker** — Spell · Attack, Trigger, Projectile, AoE, Duration · Level 18 · Cost 80 Mana · Cooldown 9.00s · Cast Time 0.60s · Requires Level 78 · Requires any Martial Weapon, Unarmed
- Single out your prey and close in for the kill, entering Stealth and creating a Shade. A random nearby enemy is chosen as your Prey, and all other nearby enemies are Deathtouched, reducing their detection range. Killing your Prey heals you and Triggers a bloodsoaked dagger that Chains between Deathtouched enemies. This Skill can be used while using other Skills to interrupt them.
- Shades have 1433 maximum Life
- Deathtouch radius is 10 metres
- 10% increased Movement Speed while in Stealth
- Your Prey is singled out for 8 second duration
- Recover 15% of maximum Life when your Prey is slain
- Killing an enemy resets this Skill's Cooldown if it has no uses available and you are not in Stealth
- Quality: 0(0-20)% increased Cooldown Recovery Rate

### Marked for Death (notable)
- Grants Skill: **Assassin's Mark**

**Assassin's Mark** — Mark · Duration · Level 18 · Cost 59 Mana · Cooldown 1.00s · Use Time 0.50s · Requires Level 78
- Mark a target, making them more susceptible to being Immobilised. Immobilising the target Activates the Mark, inflicting potent Critical Weakness and Consuming the Mark.
- Limit 1 Marked target
- Hits against Marked target cause 34% increased Immobilisation buildup
- Marked target is Frozen, Electrocuted, Stunned or Pinned when Hit while Primed for the corresponding Debuff
- Inflict 10 Critical Weakness with 42% increased Magnitude on the target when Activated
- Mark duration is 4 seconds
- Quality: Hits against Marked target cause +0(0-20)% increased Immobilisation buildup

### Dark Fortune (notable)
- Regenerate 3 Darkness per second
- Darkness Remnants you create also grant 5 Shadowcloak

**Darkness (mechanic)** — Ambushing Attacks expend all of your Darkness to deal 2% more damage per Darkness expended. By default you have 30 maximum Darkness, and Darkness only decays if you do not gain any for a long time. Darkness and Rage fight for control of your emotions. Gaining Darkness while you have Rage will cause you to lose Rage if there isn't space for both, and vice versa.

**Shadowcloak (mechanic)** — Shadowcloak is a stacking Buff with infinite duration. Each stack of Shadowcloak causes you to take -1 Pre-mitigation Physical Damage from Hits. You lose stacks equal to the amount of damage that was Mitigated.

---

## Shadow — Infiltrator

Source: `images/Infiltrator_Part1.jpg`, `images/Infiltrator_Part2.jpg`

### Stolen Sight (notable)
- Enemies Blinded by you have 30% reduced Critical Hit Chance
- You have Stolen Sight while a Blinded enemy is in your Presence

**Stolen Sight (buff)** — Vision is a valuable tool of the master thief. The Stolen Sight Buff grants:
- 20% more Accuracy Rating
- 20% more Evasion Rating
- 30% increased Critical Hit Chance
- Modifiers to Magnitude of Blind you inflict also apply to Stolen Sight.

### Leave No Trace (notable)
- Non-Persistent Area Fire Skills are Detonators
- Skills detonated by Detonators deal 20% more Damage

### Expert Planning (notable)
- 30% increased Cooldown Recovery Rate
- Non-Instant Skills have +1 Cooldown Use

### Perfect Crime (notable)
- Grants Skill: **Scapegoat**
- 20% of Damage from Hits is taken from your nearest Shade's Life before you

**Scapegoat** — Buff · Persistent, Trigger, Duration · Level 18 · Cooldown 3.00s · Requires Level 78
- When you're caught in a sticky situation, a decoy is the perfect tool to throw pursuers off the scent. While active, being Hit Triggers the creation of a Shade near you.
- Shades have 1433 maximum Life
- Quality: Shades have 0(0-20)% increased maximum Life

### Target: Maligaro's Workshop (notable)
- You discovered Maligaro's Workshop and stole the Black Venom, granting:
  - Impales inflicted are Spectral
  - Chaos area damage dealt when Extracting Impales inflicts Neurotoxin

**Neurotoxin (mechanic)** — Certain effects allow Chaos damage from Hits to inflict Neurotoxin. Neurotoxin accumulates until it reaches 100%, then Immobilises the target for 5 seconds, preventing them from moving or acting. Players instead have their movement speed Slowed by 70% and cannot act for 3 seconds. In all cases, the target also takes 20% increased Chaos damage for the duration.
- The base Magnitude of Neurotoxin is 1% for every 5% of the target's Ailment Threshold dealt as Chaos damage. Neurotoxin from multiple Hits stacks, but all accumulated Neurotoxin on a target is lost if they do not gain any for 8 seconds.
- A target that accumulates 100% Neurotoxin while already Immobilised will maintain 100% Neurotoxin until they gain more while no longer Immobilised.
- Targets are immune to Neurotoxin for 12 seconds after its effects end.

**Spectral Impale (mechanic)** — Spectral Impales behave identically to Impale, except that when Extracted they add Chaos damage instead of Physical damage, and cause an explosion that deals unscalable Chaos damage equal to 60% of the stored damage to the target and all other targets within 1.5 metres.

### The Grand Heist (notable, multi-choice — select one option to allocate)
1. Grants Item: **Maligaro's Perfection**
2. Grants Skill: **Izaro's Prototype**
3. Grants Skill: **Cadigan's Masterwork**

> "Put your life on the line for the ultimate prize."

**Maligaro's Perfection** (item) — Implicit: Grants Skill: Level 1 Maligaro's Extraction; Extract an additional Impale on Hit.

**Maligaro's Extraction** — Attack · Projectile, AoE, Physical, Channelling · Level 1 · Cost 4.7 Mana per second · Attack Speed 130% of base · Attack Damage 10% · Requires any Martial Weapon
- Channel Maligaro's Power, extend your arm and rip the Impales from targets in front of you, pulling the shards into your grasp. Releasing the Skill fires the shards.
- Hits up to 4 targets per Attack time
- Removes Impales from Corpses instead if no target was Hit
- Cannot Impale
- Modifiers to Attack speed also affect this Skill's cost
- Extraction radius is 6 metres
- Can Extract up to 50 Impales per use
- Quality: Hits up to +0(0-2) targets per Attack time

**Izaro's Prototype** — Totem · AoE, Duration, Nova · Level 18 · Cost 78 Mana · Requires Level 78
- Raise Izaro's Prototype Totem, which holds your Hazards in stasis, preventing them from being Triggered by enemies. It periodically releases a Pulse, detonating and Rearming the Hazards.
- Totem duration is 10 seconds
- Limit 1 Totem
- Totem has +55% to all Elemental Resistances
- Totem has +25% to Chaos Resistance
- Pulse radius is 4 metres
- Pulses every 2 seconds
- Modifiers to Cooldown Recovery Rate also apply to Pulse frequency
- Quality: +0(0-2) seconds to Totem duration

**Cadigan's Masterwork** — Buff · Persistent · Level 18 · Requires Level 78
- You are accompanied by a Masterwork Verisium Sentry that grants you random Runic Modifiers. The Modifiers granted change randomly between areas.
- 52% chance to grant one Runic Modifier
- 35% chance to grant two Runic Modifiers
- 13% chance to grant three Runic Modifiers

### Target: The Lord's Labyrinth (notable)
- Grants Skill: **Dart Traps**
- You secretly entered the Lord's Labyrinth, taking its defences for your own:
  - Trigger Dart Traps when one of your Hazards detonate

**Dart Traps** — Attack · Trigger, Projectile, Hazard · Level 18 · Cooldown 0.40s (5 uses) · Attack Damage 120% · Requires Level 78
- This skill is Triggered when your Hazards are activated, and fires Maiming and Poisoning darts in a cross pattern.
- Hits inflict Poison
- Maim on Hit
- Fires 4 Projectiles in a circle
- Quality: 0(0-20)% increased Effect of Maim

### Target: Cadigan's Forge (notable, multi-choice)
- You infiltrated the forges of Kalguur, and returned with the secrets of Runeforging:
  - +1 to maximum Runic Ward per 5 Armour and Evasion on Equipped Body Armour
  - +2 to maximum Runic Ward per 5 Energy Shield on Equipped Body Armour
  - Chosen Skill has 100% increased Runic Ward Cost Efficiency and no Reservation
- Select one option to allocate:
  1. Grants Skill: Leylines
  2. Grants Skill: Remnants of Kalguur
  3. Grants Skill: Conductive Runes
  4. Grants Skill: Fragments Of The Past

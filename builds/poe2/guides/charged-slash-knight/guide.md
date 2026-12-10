# Storm Blade Duelist: Charged Slash campaign → bleed sword and board, PoE2 1.0.0 league starter

> **Ascendancy is open (D1):** Master at Arms is the likely favourite but unpublished; the Knight details below are the
> documented fallback. The campaign plan up to the first trial doesn't depend on the choice.

> **Game version:** 1.0.0 "Conquerors of Wraeclast" (launch 2026-12-11) · **Written:** 2026-12-08 (pre-launch) ·
> **Calc engine:** Patch-math + poe2db datamine only. **No PoB numbers**: PoB-PoE2 has no 1.0 support yet (no Duelist,
> no 1.0 tree), and the PoB MCP bridge is not installed on this machine. Every number carries a label.
> **PoB code:** **not shipped yet** (`pob.txt` is TODO). It will be created once PoB-PoE2 supports 1.0. The same code
> will import into Solved Exile (app.solvedexile.com/poe2). Solved Exile already has a 1.0 PTR mode with Duelist
> placeholders, but the 1.0 tree JSON wasn't public on 2026-12-08 (patch notes L848).
> **In-game planner:** TODO (needs PoB `build_export_game`).
> **Patch theorycraft:** [theorycraft.md](theorycraft.md) (shortlist, verdicts, calculator output).
> **Community research (2026-12-08):** [research/](research/): [knight](research/knight.md),
> [master-at-arms](research/master-at-arms.md), [sword-gems](research/sword-gems.md),
> [creator-previews](research/creator-previews.md). Every fact there carries a source and a trust tag. No named creator
> (Zizaran, Carn, fubgun…) had indexed preview content; most opinions come from guide sites.
> **Launch-day pass:** see [Launch-day decision board](#launch-day-decision-board) before playing.

Labels: `[Patch-math]` = arithmetic on patch-note numbers · `[poe2db]` = datamined gem value at the gem level shown,
pre-launch · `[Estimate]` = assumption stated · `[Unknown]` = no data · `VERIFY-1.0` = 0.5 fact not yet confirmed for 1.0.
Patch-note line numbers refer to `builds/poe2/patch-notes/1.0.0/patch-notes-full.md`.

## TL;DR

- **Playstyle:** two-handed sword. Tap **Charged Slash** to Shock, and hold **Sand Scour** briefly to enter Ready Stance;
  the next Charged Slash becomes a spin that throws **5 chaining lightning projectiles**. Drop **Earthrend** blades on
  bosses, which your Charged Slash electrifies and Seething Metal turns into flying swords. **Rending Dash** to move.
- **Strengths:** Tier 1 main skill (works from level 1) · clear that reaches off-screen through chains · built-in
  defensive button (Sand Scour: backstep, Blind, Heavy Stun, interrupts other skills) · Knight gives 15% more damage
  vs bosses + 15% less damage taken when surrounded, then a Squire tank.
- **Weaknesses:** brand-new skills with no level tables yet `[Unknown]` · needs a short hold for the spin (Ready Stance)
  · Spirit plan depends on 1.0 reward locations (`VERIFY-1.0`) · endgame single target unproven.
- **Budget:** day-1 trade league with zero currency: yes. Every core gem is Tier 1–5; no unique is required at any
  stage. SSF: also fine (nothing trade-dependent).
- **Leveling difficulty:** easy–medium. Easy from Act 1 (plain Charged Slash is fine); the two-button stance combo
  takes ~10 minutes to get used to.
- **Weapon swap:** not needed. (You're OK with it, but nothing here requires it. Set II is reserved for a later boss
  Parry option; see S7.)

## Viability verdict

| Horizon | Verdict | Confidence | Why |
|---|---|---|---|
| Leveling (Acts 1–6) | **Strong** | `[Estimate]` from poe2db mechanics | T1 gem, chaining projectiles, Blind + backstep defence, Lead the Crusade ×1.15 boss damage `[Patch-math]` |
| Early maps | **Good** | `[Estimate]` | Clear stays good; Squire + 75% res + Guard from Vanguard; damage depends on the gem-20 table `[Unknown]` |
| Endgame ceiling | **Unknown (likely good)** | `[Unknown]` | No per-level gem data, no 1.0 tree; Lead the Crusade + Lightning Exposure = ×1.28 vs a 30%-res boss `[Patch-math]` |

Alternatives considered (full table in theorycraft.md): **Bleed Knight** (Haemorrhage/Perforate; Good leveling with a
slow start, likely stronger single target; the planned pivot), **Master at Arms** (Unknown: not a single node
published; don't league-start it blind). Cyclone and Worldcutter were excluded: they are channelled main skills.

## Key mechanics

How it deals damage:
1. **Charged Slash** `[poe2db, gem 13]`: the plain slash deals 144% attack damage, converts 75% phys to lightning and has
   325% more chance to Shock. From **Ready Stance** it becomes a spin (133% at 60% attack speed) that fires **5
   projectiles at 129%, each chaining 3 times**, with 100% phys→lightning. It also "Charges Buried Blades on Hit".
2. **Ready Stance**: hold a Ready-capable skill after it fires (here **Sand Scour**) to stay in stance. The next sword
   skill gets its stronger version and ends the stance. Warcries and Marks don't end it, and **Rending Dash** can be used
   in Ready Stance without breaking it `[poe2db]`.
3. **Earthrend** `[poe2db, gem 13]`: a fissure that leaves a Buried Blade (66%; 8s, max 10). From Ready Stance it leaves
   a row of blades along the fissure. Blades hit by chaining lightning become **charged** and zap 28% lightning every
   0.6s in 3.5 m, up to 3 targets.
4. **Seething Metal** (Spirit, 30) `[poe2db]`: every 2s a Buried Blade in your Presence becomes a floating sword (max 6).
   Using a skill **from Ready Stance** launches them. Its damage is `[Unknown]`.
5. **Innervate** (L1326): 25% of damage gained as extra Lightning for 5s after you Shock. The plain slash keeps it up.
6. **Knight**: Lead the Crusade = **15% more damage** while a single Rare/Unique is in your Presence + **15% less damage
   taken** while Surrounded `[Patch-math ×1.15]`. Honourbound adds Waves of Justice on Strikes (Charged Slash is a
   Strike) `[Unknown dmg]`.
7. **Lightning Exposure** (support, T4): Exposure is now −30% res (L570, was −20%).

How it survives:
1. Sand Scour: backstep + **Blind** + Heavy Stun on Primed targets + interrupts your own animation `[poe2db]`.
2. **Vanguard I/II** on Sand Scour: Guard when you Stun / Heavy Stun, scaling with gem level (L1417–1418).
3. Life + Str/Dex armour/evasion hybrid gear; 25% stun threshold from Venom Crypts; Kaimana's 30% global defences
   (`VERIFY-1.0`).
4. Lead the Crusade: 15% less damage taken while Surrounded.
5. **Squire** (2nd ascendancy): reviving companion that takes 80% less damage and has +30% all ele res; it pulls aggro
   and uses melee gems you give it.
6. 1.0 flasks: life recovery ×2, charge regen ×2.5; up to 6 charm slots (L572).

---

## Leveling guide

General rules for the whole campaign:
- **Weapon rule:** check every vendor in every town. Swap to a 2H sword when its physical DPS (shown on the item) is
  **~20% higher** than yours `[Estimate rule of thumb]`, or when it has flat lightning damage and similar pDPS. Local
  "% increased Physical Damage" on the weapon always counts. Whether *global* % phys affects the converted lightning
  is `[Unknown]`, so don't path for global phys nodes.
- **Gem tiers:** guide sites (skycoach 2026-12-06) pair a Tier N gem with an Uncut Gem of level N; one undated snippet
  says 2N−1. No official or poe2db statement found (`VERIFY-1.0`: check the Gemcutting window on day 1). Tiers `[poe2db]`:
  Charged Slash T1, Sand Scour T1, Engage T1, Bloodied Blade T1, Earthrend T3, Rending Dash T5, Seething Metal
  (Spirit) T4, Herald of Blood (Spirit) T4.
- **Jeweller's Orbs:** every Lesser Jeweller's goes into **Charged Slash** until it has 3 supports, then Sand Scour.
- **Gemcutter's Prism:** none until maps, then Charged Slash.
- **Hooded One reshaping (L887):** if you cut a gem you no longer want, reshape it into an uncut gem of the same level
  for gold. Use this for the Earthrend/Rending Dash upgrades and for a bleed pivot.
- **Attributes:** sword gems need equal Str and Dex (51/51 at gem 13, 86/86 at gem 20 `[poe2db]`). Take +Str/+Dex small
  nodes on your path whenever a gem level-up is blocked.
- **Supports are character-unique:** every support appears once in the tables below. Don't copy one to a second skill.
- **League mechanic:** the Varric supply caches (L22) are optional XP/loot. Grab the ones on your path; don't detour.

### Stage S0: Level 1 → first uncut gems (Lv ~1–4)

**Skills:** your starting sword skill is **Bloodied Blade** (devs at the ExileCon livestream, per poecaddy
2026-11-30). **Sword Slash** is the sword's default attack: 100% at level 1, 312% at level 20 `[poe2db]`, 0 mana. Cut the **first Uncut Skill Gem into Charged Slash** and the second into **Sand Scour**.
**Weapon:** the starting sword. **Passives:** the first 3 points go to the nearest attack-damage / melee-damage small
nodes from the Duelist start (it shares the start area with the Mercenary, L862).
**First support:** the first Uncut Support Gem → **Innervate** (T1) on Charged Slash.

### Stage S1: Act 1 (→ Lv ~15)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | **Charged Slash** | Innervate (T1) → Chain I (T1) → Rapid Attacks I (T1) | Spam the plain slash until ~Lv 6, then start the spin combo |
| Defence / stance | **Sand Scour** | Vanguard I (T1) | Press, keep holding ~0.3s → Ready Stance → press Charged Slash |
| Boss | **Earthrend** (once you have an uncut gem of level 3+) | Magnified Area I (T1) | Hold Sand Scour → Earthrend = row of blades; Charged Slash spin charges them |
| Movement | Dodge roll | – | Rending Dash comes in S2 (T5) |

**Combo to learn:** `Sand Scour (hold) → Charged Slash` for packs; `Sand Scour (hold) → Earthrend → plain Charged
Slash spam` on bosses. If stunned out of the hold, release and press again (L599).

**Passive tree** (spec "S1 Act1 Lv15"): node names are TODO until the 1.0 tree JSON is out. Allocation order by type:
1. Nearest **melee / attack damage** cluster from the Duelist start (3–5 points).
2. The first **life** cluster on the way (2–3 points).
3. **Lightning / elemental attack damage** small nodes if they are on the path.
4. +Str/+Dex small nodes as needed for gem levels.
Avoid crit nodes (L874: crit chance was removed from the tree; what's left is conditional) and bleed nodes (no bleed
sources remain, L875).

**Gear priorities:** 2H sword (vendor rule above) · life on every armour piece · any resistances · boots with movement
speed as soon as one drops or is sold (top quality-of-life item).
**Runes:** a damage rune (flat lightning or physical) in the weapon if it has a socket; resistance runes in armour.
**Charms:** a freeze-removal charm and a stun-related charm when they drop (0.5 names Thawing / Stone Charm, verify).
**Spirit (30 from the King in the Mist, Freythorn, `VERIFY-1.0`):** cut the Uncut Spirit Gem into **Seething Metal**
(T4, 30 Spirit) if Earthrend is in your bar and the uncut gem is level 4+. Otherwise keep it until you have both.
**Campaign rewards:** Crowbell (+2 pts), Una's Lute (+2 pts), Candlemass (+20 life), Beira (+10% cold res); all
`VERIFY-1.0`. These are cheap and permanent; always do them.
**Safety check before the Act 1 boss:** life **400+** `[Estimate: 0.5 melee norm]` · res: no requirement · Charged Slash
with 2+ supports · a weapon upgrade within the last ~5 levels.
**Boss tips (Count Geonor, 0.5 name):** fight next to Earthrend blades; tap Sand Scour when he winds up a melee combo
(backstep + Blind), then spin. Dodge-roll the big area hits; don't try to hold the stance through them.

### Stage S2: Act 2 + first ascendancy (→ Lv ~28)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | Charged Slash | Innervate → Chain I → Rapid Attacks I | 3 supports via Lesser Jeweller's |
| Defence / stance | Sand Scour | Vanguard I → Stun I (verify tier) | Stun I makes Sand Stance (Heavy Stun) easier |
| Boss | Earthrend | Magnified Area I → Thrill of the Kill (T1) | |
| Movement | **Rending Dash** (uncut level 5+) | – | 4.5s cooldown; usable inside Ready Stance |
| Spirit | Seething Metal (30) | – | |

**Passive tree** (spec "S2 Act2 Lv28"): continue the attack/lightning damage line, then pick up the **second life
cluster** before leaving Act 2. Rough guide: ≥ 4 life nodes by Lv 28 `[Estimate]`. Spend Weapon Set passive points on
the same damage nodes for set I.
**Gear priorities:** fire res and lightning res to ~30% each by the end of Act 2 `[Estimate]` · a 2H sword with flat
lightning or high pDPS · Transmute/Augment a good 2H sword base, Regal it if it gets 2 damage mods.
**Campaign choices:** Kabala (+2 pts), Final Letter (+2 pts), Sisters of Garukhan (+10% lightning res) `VERIFY-1.0`.
**Valley of the Titans:** take **charm charges + charm slot** (`VERIFY-1.0`); this build uses charms as its
ailment answer.
**Trial: Trial of the Sekhemas (floor 1) in Act 2.** Why: your clear is projectile-based (good for its timed rooms),
you have no Ward/ES, so the 1.0 Ward→Honour change (L571) doesn't affect you, and **Rattlecage drops an Uncut Spirit
Gem on first kill** (L1644). If you lose too much Honour, skip it and do the Trial of Chaos in Act 3 instead.
**Ascendancy points 1–2:** **Lead the Crusade**, option 1 (15% more damage while a single Rare/Unique is in your
Presence; 15% less damage taken while Surrounded). If a small node sits in front of it, take that first. Pre-release
small nodes (may have changed): 25% Banner duration, 15% Companion damage, 15% Armour and Evasion, 8% Block, 1 Glory per
2s (×2), maybe 20% Empowered Attack damage. Which path each sits on, and whether Lead the Crusade needs Bannerlord or
Glorious Entrance first, is unverified ([research/knight.md](research/knight.md) §3).
**Safety check before the Act 2 boss:** life **800+** `[Estimate]` · fire/lightning res 30%+ `[Estimate]` · a
movement-speed boot.
**Boss tips (Jamanra, 0.5 name):** Lead the Crusade's 15% more works when he is the only Rare/Unique in your Presence;
kill adds first if he summons any. Rending Dash out of ground effects.

### Stage S3: Act 3 (→ Lv ~40)

**Skills**
| Slot | Gem | Supports (priority) | Notes |
|---|---|---|---|
| Main clear | Charged Slash | Innervate → Chain I → Rapid Attacks I → **Lightning Exposure** (T4) | 4th socket |
| Defence / stance | Sand Scour | Vanguard I → Stun I | |
| Boss | Earthrend | Magnified Area I → Thrill of the Kill | |
| Movement | Rending Dash | Momentum (T2) if you have a spare | |
| Spirit 30 | Seething Metal | – | |
| Spirit +30 (Bog Witch) | **Herald of Thunder** (30) **if it exists in 1.0**: poe2db history ends at 0.4.0 and the 1.0 notes don't name it. Fallback: Herald of Blood (T4) only if you pivot to bleed; otherwise save the Spirit for the Squire | – | Charged Slash Shocks, so the herald procs on kills |

**Passive tree** (spec "S3 Act3 Lv40"): a **stun threshold** small cluster (melee in PoE2 gets Heavy Stunned a lot),
more life, then the first **lightning damage** notable. Keep checking Str/Dex for gem levels (gem 13 needs 51/51).
**Gear priorities:** cold res joins the list (all three ele res ~40% by the end of Act 3 `[Estimate]`) · a 2H sword
upgrade around Lv 30–35 · gloves/rings with flat lightning damage to attacks if found.
**Venom Crypts (permanent):** **25% stun threshold** (`VERIFY-1.0`). Melee needs it more than ailment threshold.
**Other rewards:** Silverfist (+2), Sacrificial Heart (+2), Blackjaw (+10% fire res) `VERIFY-1.0`.
**Trial:** if you skipped Sekhemas, do the Trial of Chaos here for points 1–2 (Lead the Crusade).
**Safety check before the Act 3 boss:** life **1100+** `[Estimate]` · ele res ~40% · Spirit 60 used.
**Boss tips (Doryani, 0.5 name):** place Earthrend blades before the fight starts, stand in them, spin to charge them.
Sand Scour interrupts your own animation `[poe2db]`, so use it as a panic button mid-combo.

### Stage S4: Act 4 + second ascendancy (→ Lv ~50)

**Skills:** same as S3. Charged Slash gets its **5th support: Elemental Penetration** (new in 1.0; it replaced
Lightning Penetration, L1329; tier `[Unknown]`).
**Passive tree** (spec "S4 Act4 Lv50"): finish the lightning/attack damage cluster nearest the start; add the next
life notable. Fix any Str/Dex shortfall.
**Gear priorities:** **resistances to 50%+ each** by the end of Act 4 `[Estimate]` · life on all armour · a 2H sword
with 2+ damage mods (flat phys, flat lightning, local %phys, attack speed).
**Halls of the Dead:** take the **resistance** option of each trial where you are short (Tasalio cold, Ngamahu fire,
Tawhoa lightning); take the attribute option instead only if a gem level is blocked (`VERIFY-1.0`).
**Abandoned Prison:** **life flask recovery** (`VERIFY-1.0`). **Whakapanu (Kaimana):** **30% increased global
defences** (`VERIFY-1.0`).
**Other rewards:** Omniphobia (+2), Yama the White (+2), Silent Hall (+5% mana) `VERIFY-1.0`.
**Second trial (location for 1.0 `VERIFY-1.0`), ascendancy points 3–4: Esteemed Mentor (Summon Squire).**
⚠ The official image shows Summon Squire "Requires: Level 64" (see D4). If that holds on launch day, the Squire stays
inactive until ~Lv 64; take a node that works now (e.g. Righteous Bastion if you use a shield, otherwise Bannerlord)
and move Esteemed Mentor to the 3rd trial.
- Give the Squire a cheap 2H sword and armour with resistances. Socket 2–3 **different** cheap melee gems into its
  meta gem (e.g. a spare Engage and Bloodied Blade). It deals 20% more damage per different skill used in the past 8s
  `[ascendancy text]`.
- Its Spirit cost is `[Unknown]`. If it costs more than you have free, drop Herald of Thunder for it (the tank matters
  more than the clear). If it doesn't fit at all, take **Honourbound** now and the Squire at the 3rd trial.
**Safety check before the Act 4 boss:** life **1500+** `[Estimate]` · ele res 50%+ · stun threshold node + Venom Crypts.

### Stage S5: Acts 5–6 (→ Lv ~62–65) [new in 1.0]

These acts are new (L8–16: 24 areas, 18 new unique bosses). Boss names, rewards and the location of the former
Interlude rewards (+passive points, +5% life, **+40 Spirit**) are **unknown** (`VERIFY-1.0`).
**Skills:** unchanged. Add a **Greater Jeweller's** to Sand Scour (third support: **Momentum** moves here if Rending
Dash had it; never on both).
**Passive tree** (spec "S5 Act6 Lv63"): defence-first now: remaining life clusters on the path and stun threshold,
then damage. Respec any early filler (e.g. melee-only small nodes that don't help the lightning projectiles) once
gold allows.
**Spirit:** if the +40 Spirit reward is in Act 5/6, you are at 100: Seething Metal + Herald of Thunder + Squire
(costs `[Unknown]`; fit what you can, Squire first).
**Gear priorities:** **75% fire/cold/lightning by the end of Act 6** (maps need it) · chaos res stops being negative if
cheap · boots 25%+ movement speed.
**Safety check before entering maps:** life **2000+** `[Estimate]` · **75% ele res** · Squire summoned · 4–5 supports on
Charged Slash · stun threshold invested.
**Boss tips:** unknown bosses. Default plan: blades down, Squire in front, spin from Ready Stance, Sand Scour or
dodge roll on every telegraphed big hit. Don't hold the stance through a telegraph.

### Stage S6: Early maps (Lv 65–80)

**Skills:** Charged Slash 5 supports. Swap Chain I → **Chain II** (T2) and Rapid Attacks I → **Rapid Attacks II**
(same families, one of each). Vanguard I → **Vanguard II** on Sand Scour.
**Third ascendancy (points 5–6): Honourbound** (or the Squire if you took Honourbound earlier). Valour builds while a
Rare/Unique is in your Presence and from Glory consumed; when full, every Strike spends 5 Valour to fire Waves of
Justice.
**Passive tree** (spec "S6 Maps Lv80"): first jewel sockets (63 total, now behind notables, L849); more life; the
lightning/elemental attack notables near the Duelist/Mercenary start.
**Gear / uniques to buy:** nothing mandatory. Buy a rare 2H sword with high pDPS + flat lightning; consider a
**Chieftain Sword** base ("Buried Blades are Ancestrally Boosted" `[poe2db]`) for Earthrend damage. Corrupted Precursor
Beacons can now reward swords (L1627).
**Defence targets:** 75% ele res, life 2800+ `[Estimate]`, chaos res ≥ 0%, stun threshold from tree + Stone runes in
armour (+50–140 stun and ailment threshold, L1468).

### Stage S7: Endgame (80+)

**Fourth ascendancy (points 7–8): Oathsworn** (random non-damaging Shrine buff for 20s whenever you become
Honourbound). Alternative if you run a Parry setup: Righteous Bastion (Guard equal to 25% of damage blocked).
See "Final build" below.

---

## Final build

### Skills & supports
| Skill | Supports | Purpose |
|---|---|---|
| Charged Slash | Innervate, Chain II, Rapid Attacks II, Lightning Exposure, Elemental Penetration | Clear + main damage |
| Earthrend | Magnified Area II (T3), Thrill of the Kill, Galvanising Blades I (each Buried Blade gives +3% more melee weapon damage to you/allies within 2 m, max 5 = +15%; 130% cost `[poe2db]`) | Boss blades, Seething Metal fuel, +15% more when standing in 5 blades |
| Sand Scour | Vanguard II, Stun I, Momentum | Defence, Ready Stance entry, Sand Stance |
| Rending Dash | – | Movement |
| Seething Metal | – | Spirit 30 |
| Herald of Thunder | – | Spirit (verify cost) |
| Summon Squire | Squire gems: 2–3 different melee skills | Spirit `[Unknown]` |

Option for weapon set II (late, after PoB confirms the numbers): a **Flourished Longsword** (2H base that grants Parry
`[poe2db]`) for bosses: Parry → **Engage** consumes Parried for an explosion + Frenzy Charge → Sand Scour spends it for
sand disks. This also enables Righteous Bastion. Not part of the core plan.

### Passive tree and key notables
TODO: 1.0 tree data wasn't public (L848). Region plan: the Duelist/Mercenary start area (Str/Dex), lightning and
elemental attack damage, life, stun threshold, armour/evasion. Skip crit (L874) and bleed (L875). The reworked
**Dance with Death** keystone (L870) is now in the Duelist area and is a Parry keystone; ignore it for this setup.

### Gear by slot
| Slot | Required | Nice to have |
|---|---|---|
| 2H sword | high pDPS (flat phys + local %phys), flat lightning | attack speed, +level to melee skills (verify the mod exists in 1.0), Chieftain Sword base |
| Helmet / body / gloves / boots | life, resistances | armour/evasion hybrid bases, flat lightning on gloves, 30% MS boots |
| Amulet | life, res | +melee skill levels (verify), Str/Dex |
| Rings | res, flat lightning to attacks | mana, attributes |
| Belt | life, res | flask/charm stats |
| Jewels | life, lightning/attack damage | new Duelist jewel mods (L1560, `[Unknown]` text) |
| Charms (up to 6, L572) | freeze, stun, bleed answers | |

### Ascendancy order
1. **Lead the Crusade** (option 1) · 2. **Esteemed Mentor** (Squire) · 3. **Honourbound** · 4. **Oathsworn**.
Swap 2 and 3 if the Squire's Spirit cost doesn't fit at that point.

### Stats snapshot
TODO `[PoB]`: DPS, life, EHP, res, Spirit once PoB supports 1.0.

## Upgrade path (cheap → expensive)

1. **Day 1–3, zero currency:** self-crafted rares. Transmute/Augment 2H sword bases, Regal two-damage-mod swords,
   Exalt only a sword that already has 3 good mods. Buy cheap life+res rares with the first Chaos/Exalted orbs; buy
   30% MS boots early.
2. **Early maps:** rare 2H sword with flat phys + flat lightning + local %phys; 75% res with life on every slot; 5th
   support on Charged Slash; Gemcutter's Prisms on Charged Slash.
3. **Mid:** Chieftain Sword or the highest-pDPS 2H base available with 4+ good mods; jewels with life + damage; gloves
   and rings with flat lightning; chaos res.
4. **High:** a 21/20 corrupted Charged Slash; fractured weapon mods via the league's castle treasury crafting material
   (L25); +melee skill levels where they exist; a Squire weapon upgrade (it uses uniques too).

Prices: `[Unknown]` until the economy exists. Don't plan around specific uniques: the sword uniques seen on poe2db
(Agnar, Hiltless, Elysium, Benevolence, Oro's Sacrifice) grant other skills and don't support this setup in any
known way.

## Patch notes that matter for this build

| Line | Change |
|---|---|
| L40–76 | Duelist, Knight, Master at Arms, sword bases, sword skills |
| new-ascendancies.md L12–101 | Knight notables (official images, transcribed) |
| L570 | Exposure −30% (was −20%) |
| L571 | Sekhemas: Ward damage costs Honour (doesn't affect this build) |
| L572 | Up to 6 charm slots |
| L599 | Interrupted channels need a re-press (affects holding Ready Stance) |
| L848–849 | Tree JSON published only "shortly before release"; jewel sockets behind notables |
| L862, L870 | Duelist/Mercenary start shared; Dance with Death moved to the Duelist area |
| L874–876 | Crit, Bleed, Poison, Blind, Impale sources removed from the tree |
| L887 | Hooded One gem reshaping |
| L1254 | Chain: no damage penalty on the first hit |
| L1326 | Innervate: 25% as lightning for 5s on Shock |
| L1329 | Lightning Penetration removed → Elemental Penetration |
| L1368 | Rapid Attacks III removed (I/II OK) |
| L1417–1418 | Vanguard I/II: Guard on Stun / Heavy Stun, scales with gem level |
| L1468 | Stone runes: stun and ailment threshold |
| L1627 | Swords from Corrupted Precursor Beacons |
| L1644 | Rattlecage drops an Uncut Spirit Gem |

## Two-phase plan: blast the campaign, then bleed with sword and board

The player's preference (2026-12-08): bleed and sword and board are the fantasy, but the campaign should go fast on
whatever raw-damage skill is strongest at launch. So the build has two phases with a planned switch.

**Phase 1, campaign (S0–S5): two-handed sword, highest base damage.** This is the guide above. Charged Slash is the
default because it's Tier 1 and needs nothing. On day 1, check whether another **non-channelled** sword skill is clearly
overtuned and swap the main skill if so. Candidates: Earthrend → Blade Plunge loop (MMOEXP budget idea), plain Bloodied
Blade. Cyclone (reported bugged at 2× damage in the LA event) and Worldcutter (reported overtuned) are channelled and
likely to be fixed; they stay off the plan. Don't invest in bleed during Phase 1: the tree has no bleed sources (L875),
Bleed I–IV supports are gone (L1235), and early bleed is the slow start that previews complained about.

**Phase 2, maps: one-handed sword + targe, bleed.** `[Estimate]` design, to be confirmed with launch numbers and PoB.
- **Why it fits 1.0:** bleed is ×2.0 per stack and ×1.6 duration `[Patch-math]`. **Targes grant Parry** (L1481), so
  bleed comes from Parry → **Engage** (explodes on Parried targets and grants a Frenzy Charge) and from **Haemorrhage**
  (ruptures 200% / 400% of the hit `[poe2db, gem 20]`), later **Perforate** (drill with 400% more bleed magnitude, T5).
- **Ascendancy:** open (D1). Master at Arms is the likely favourite but has no published nodes.
  - *If Knight:* it fits a shield better than a 2H. Lead the Crusade (15% more vs a lone boss), **Righteous Bastion**
    (Guard equal to 25% of damage blocked: the shield makes it work), Squire as a second tank, Honourbound for boss
    Waves. Order: Lead the Crusade → Righteous Bastion → Esteemed Mentor (Squire, Lv 64) → Honourbound.
  - *If Master at Arms:* plan the order on launch day from its real nodes.
  - Whether 1.0 lets you respec ascendancy points, and its cost, is `[Unknown]`. If it's cheap, re-pick at the switch;
    if not, plan trial 2 with Phase 2 in mind (see D4).
- **Spirit:** Herald of Blood (10–29% increased bleed magnitude, L1106) joins, replacing Herald of Thunder.

**Switch when all of these are true** (expected: early maps, Lv ~65–72):
1. Haemorrhage / Perforate per-level tables (or PoB) show the bleed setup beating Charged Slash on single target.
2. You can afford a 1H sword with flat physical damage plus a targe with life and resistances, without losing 75% res.
3. Uncut gems are ready: Haemorrhage and Engage at a decent level (use the Hooded One's reshaping, L887, on the gems you
   drop).
4. Your resistances and life hold up with the new gear (the shield adds block, but you lose the 2H's damage mods).

Until then, Phase 1's Charged Slash keeps clearing maps. If the bleed numbers disappoint on launch day, Phase 1 simply
becomes the endgame build.

## Launch-day decision board

The skeleton is **Duelist core + an open ascendancy slot**. Everything up to the first trial (S0–S1) is the same
whichever ascendancy wins, so you can start playing before every question below is answered. Run through this list on
launch day (the 1.0 tree, poe2db per-level tables and ideally PoB 1.0), then lock the plan.

### D1: Ascendancy, Master at Arms or Knight (decide before the first trial, ~Act 2)
The player's lean (2026-12-08): **Master at Arms is likely the better fit** for this build. A "master of a thousand
forms of combat... skills and weaponry" (the only official text) suggests weapon-swap and multi-weapon play, which
matches the two-phase plan (2H campaign → sword and board bleed). Knight stays the fallback because it's the only one with
published nodes. Don't over-commit to Knight-only details (Glory, Valour, Squire) in the plan until D1 is settled.
- **Deadline: the first trial.** In 0.x the ascendancy choice was **permanent per character** (`VERIFY-1.0`). If
  Master at Arms isn't in the game on launch day and arrives later, a character that ascended as Knight can't switch.
  Options in that case: (a) take Knight and accept it, (b) stall the first trial (play on without ascendancy points
  until news on its timing), or (c) level a second Duelist later. Recommended: (a) for the league start, since the
  campaign plan is ascendancy-neutral, unless GGG gives a date within days.
- **Does Master at Arms exist at launch?** GGG contradicts itself: the patch notes and class page list it, the ExileCon
  press release says "a later date", Fextralife (~Dec 5) says Duelists get Knight only. Check the trial's ascendancy
  choice screen or poe2db on day 1.
- **If it exists, take it if its nodes support either phase.** What to look for:
  - weapon-set mechanics (the "third weapon slot" rumour, poe2db labels it "not official, could be fake") that make the
    2H → sword-and-board switch or a dedicated Parry set free;
  - weapon quality / weapon-damage scaling (the second rumour) that would boost both a 2H and a 1H sword;
  - anything for bleed, Parry, block, or stances;
  - early power: its first two points should roughly match Lead the Crusade (15% more damage vs a lone boss, 15% less
    damage taken while Surrounded).
- **Knight:** all node numbers are known (see the Knight notes in research/knight.md). It covers the boss multiplier
  (Lead the Crusade), shield defence (Righteous Bastion) and a tank (Squire, level 64).

### D2: Main skill, Charged Slash or a pivot (decide in Act 2–3, once gem tables exist)
| Trigger (check on poe2db / in game) | Action |
|---|---|
| Charged Slash spin projectiles **can** hit the same target repeatedly, or the gem-20 spin is ≥ ~150% per projectile | Stay. Charged Slash is the clear **and** single-target skill |
| Spin projectiles can't overlap on one target, **and** bosses feel slow by Act 3 | Keep Charged Slash for clear; move single target to **Earthrend + Galvanising Blades + Seething Metal** (the "lightning Buried Blade" setup several guide sites propose) |
| Global % phys **doesn't** apply to converted lightning | Path for lightning / elemental attack nodes only, no phys |
| Bleed per-level numbers look strong (Haemorrhage final strike 400% rupture `[poe2db, gem 20]`) **and** you have currency for a 1H sword + targe | Switch to **Phase 2, bleed sword and board** (see Two-phase plan) via Hooded One reshaping |
| On day 1 another non-channelled sword skill is clearly overtuned (e.g. Earthrend → Blade Plunge) | Use it as the Phase 1 main skill instead; the stage plan stays the same |
| Cyclone (49 mana/s, 78% `[poe2db, gem 20]`) or Worldcutter turn out to be the only things that work | Not for this guide (channelled). Note: Mobalytics reports Cyclone was bugged to 2× damage and Worldcutter overtuned at the LA event; expect both to be fixed |

### D3: Spirit budget (decide when the Squire is unlocked)
Known: Seething Metal 30 `[poe2db]`. Unknown: Squire cost (one wiki snippet says companion-type meta gems reserve 100;
speculation), Herald of Thunder's existence, where the +40 Spirit from the old Interludes went.
Priority: **Squire > Seething Metal > Herald**. If the Squire costs 100 and you have < 130 Spirit, run the Squire alone
and drop Seething Metal until you have more Spirit.

### D4: Squire setup (Esteemed Mentor)
- Check whether supports in the Squire's gems count toward your one-support-per-character limit. If they do, give it
  **no supports** and spend your supports on Charged Slash.
- **Confirmed from the official image (Knight1.jpg):** the granted skills **Summon Squire** and **Honourbound Blade**
  both show "Requires: Level 64" (gem level 15). Lead the Crusade and the other passive notables have no level gate.
  So in the campaign, the 2nd trial's points can't put a usable Squire on the field before ~Lv 64 (end of Act 6 /
  early maps). Check on launch day whether the requirement scales or is fixed. If it's fixed, take **Righteous
  Bastion** or Bannerlord (whatever is reachable and active below 64) at the 2nd trial, and Esteemed Mentor at the 3rd
  trial when you're near 64.

### Ideas pool (unresearched, worth a look on day 1)
- **Blade Plunge, Blade Conduit, Rain of Steel**: new sword skills that guide sites pair with Earthrend for a
  lightning Buried Blade build (skycoach, MMOPIXEL). Check their gem tiers and whether they work with Charged Slash's
  "Charges Buried Blades".
- **Budget boss loop (MMOEXP):** one rare 2H sword with Earthrend → Blade Plunge. A possible Act 3+ boss button if
  Seething Metal turns out weak.
- **Sword and shield Knight** for Righteous Bastion (guard from blocked damage) if the campaign feels too squishy. It
  costs the 2H damage; it's only a fallback.
- **Galvanising Blades II** (new): check whether it's a straight upgrade over I and at which tier.

---

## Open questions / unverified

Statuses updated 2026-12-08 from [research/](research/). **Resolved** items stay listed so the reasoning is traceable.

**Blocking PoB work**
1. PoB-PoE2 1.0 support (no Duelist/tree as of 2026-12-08) and the PoB MCP bridge on this machine (`NOT_INSTALLED`;
   run its `install.ps1` and start PoB with the "+ Claude" shortcut). Until both exist: no `pob.txt`, no in-game
   `.build`, no `[PoB]` numbers, no per-stage tree specs.
2. The 1.0 passive tree (node names for every stage).

**Skills and supports**
3. Per-level damage tables for Charged Slash, Earthrend, Sand Scour, Rending Dash. Still open: poe2db shows one level
   each; only Sword Slash has a full table.
4. Can the spin's chaining projectiles hit the same target more than once? (decides single target, see D2). Still
   open: no source found.
5. Does global "% increased Physical Damage" apply to Charged Slash's converted lightning in 1.0? Still open.
6. **Resolved:** the starting skill is Bloodied Blade; Sword Slash is the weapon's default attack. Starting weapon type
   (1H or 2H) is still open.
7. Gem tier ↔ uncut gem level rule: guide sites say tier N = uncut N, nothing official. Support tiers (Stun I,
   Elemental Penetration) still open. Stun III is renamed Relentless Stun (official).
8. **Partly resolved:** Galvanising Blades I/II = +3% more melee weapon damage per nearby Buried Blade, max 5
   `[poe2db]`. Blade Eruption and Sharpened Blades: poe2db 404, still open.
9. Seething Metal damage: still open. Herald of Thunder: **unconfirmed for 1.0** (not in the notes; poe2db history ends
   at 0.4.0). Arcane Parry: still open.

**Ascendancy**
10. **Resolved:** 3 Glory / 4 Valour (official image, 7 Dec) is correct; 1 / 5 were pre-release values. Squire
    attributes are +90, not 78. Small-node stats are known only from pre-release sources; their path placement is
    still open.
11. Summon Squire Spirit cost, and whether supports in the Squire's gems count toward "one support per character".
    Still open (D3, D4).
12. Waves of Justice damage (Honourbound): still open; the tooltip has no number.
13. Master at Arms: **may not launch on Dec 11** (sources conflict); no nodes known. See D1.

**Campaign (`VERIFY-1.0`, see knowledge/poe2/campaign.md)**
14. Every Act 1–4 reward location used above (passive points, Spirit, res, Venom Crypts, Halls of the Dead, Prison,
    Kaimana, Valley of the Titans).
15. Where the former Interlude rewards went (+40 Spirit, +passive points, +5% life), and Acts 5–6 bosses/rewards.
16. Second-trial location and level for the 1.0 6-act layout. (One unsourced boosting site says Sekhemas in Act 2 and
    Chaos in Act 3, as in 0.5.) The official notes only say Interlude content "has been moved elsewhere in the game".
17. Campaign resistance penalties in 1.0. All life/res stage targets here are `[Estimate]` from 0.5 melee norms.
18. Uncut Spirit Gem level from the King in the Mist (needs level 4+ for Seething Metal).

**Re-check after launch / the first hotfix**
- poe2db gem tables → redo the A vs B (bleed) comparison in theorycraft.md.
- PoB 1.0 release → build the S1–S7 specs, export `pob.txt` (also for Solved Exile) and the in-game `.build`.
- poe.ninja after week 1: if Charged Slash Knights are absent from the top ladders, check for a hidden weakness.

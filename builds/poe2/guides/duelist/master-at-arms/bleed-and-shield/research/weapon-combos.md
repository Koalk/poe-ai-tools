# Master at Arms weapon-set combos: sword, spear, mace (research, 2026-12-10)

Question: with Manifold Master (3 weapon sets, 1 free Weapon Mastery per set), should the bleed sword-and-board plan
mix in spears (bleed) or maces (armour break), and which loadout fits best? Pre-launch: no PoB, numbers are
datamine/patch notes only.

## Facts that constrain the answer

| Fact | Source | Trust |
|---|---|---|
| Bleed base magnitude 30% of pre-mitigation phys hit per second (was 15%), 8 s on monsters | patch notes L564-565 | OFFICIAL |
| Bleed sources removed from the tree (incl. Incision); Bleed I-IV unobtainable; chance-to-bleed off jewels/corruptions/desecrations | L875, L1235, L1574 | OFFICIAL |
| Armour Break sources removed from the tree; Armour Break I-III become Break Endurance | L876, L1222 | OFFICIAL |
| Fully Broken Armour: +25% increased phys damage taken (was 20%), Armour Break lasts 15 s (was 12) | L574-575 | OFFICIAL |
| 2H martial weapons now ~1.3x a 1H (was ~1.4x) | L1483 | OFFICIAL |
| **Spears are one-handed only.** No 2H spear base exists (all 36 bases on poe2db are spears that grant Spear Throw; no 2H class) | https://poe2db.tw/us/Spears | DATAMINE |
| Targes grant Parry (instead of Raise Shield) | L1481 | OFFICIAL |
| Blood Loss = accumulated phys DoT on a target; a meter that payoffs read | https://poe2db.tw/us/Blood_Loss | DATAMINE |

## Skills by weapon (bleed / Blood Loss / armour break only)

**Sword** (already the build's weapon; details in [sword-gems.md](sword-gems.md))
- Bloodied Blade (T1): Parried target → gore explosion that inflicts Bleeding; with a Frenzy Charge, explodes from every target hit. [poe2db]
- Engage (T1): consumes Parried → explosion + 1 Frenzy Charge; can interrupt other skills. No bleed. [poe2db]
- Haemorrhage (T3): ruptures bleeding, final strike 400%. [poe2db, lvl 20]
- Rending Dash (T5, 4.5 s CD): **consumes the target's Blood Loss → it loses Life equal to 70% of the consumed Blood Loss**
  (at 10% max life per second); activates Wind Blades. [poe2db, lvl 13]
- Perforate (T5): drill with 400% more Bleeding magnitude. [poe2db, lvl 20]
- Earthrend (T3): creates fissures (Consideration mastery: "Fissures Branch an additional time"). [poe2db]

**Spear** (1H; pairs with a shield)
- Rake (T3): dash strike that inflicts Bleeding on hit; **1.0 removed its 100% more bleed magnitude** (L1058). Alt quality: 0-20% chance to Aggravate. [poe2db]
- Blood Hunt (T7): hitting a target with Blood Loss → blood explosion (170-487%), consumes Bleeding, enemies lose Life = 25% of consumed Blood Loss, AoE grows with Blood Loss. [poe2db]
- Bloodhound's Mark (T9): Blood Loss builds Heavy Stun; explosion on stun/death. [poe2db Blood_Loss page]
- Spearfield, Spear Throw, Rapid Assault: bleed appliers in 0.4/0.5 builds, mostly via Bleed supports that 1.0 removed.
- Blood Rage (new, T9): consume Rage → Frenzy Charges. **No weapon requirement**, so no reason to carry a spear for it. [poe2db]
- Barbed/Jagged/Spiked spears: implicit "Bleeding you inflict deals damage 10-20% faster". [poe2db]
- "Spear with an empty off hand gets a multiplier": most likely the **pre-1.0 Dance with Death keystone**, "25% more
  Skill Speed while Off Hand is empty and you have a One-Handed Martial Weapon equipped in your Main Hand". It wasn't
  spear-only (any 1H martial weapon), but bleed-spear Ritualists ran a lone spear for it. **1.0 reworked it into a
  Parry keystone** (patch notes L870), so that bonus is gone. [poe2db Dance_with_Death + guides-factory Ritualist]

**Mace**
- Armour Breaker (T3): Hits Break 11-4918 Armour (gem lvl 3-20), knocks back; 1.0: 100% base attack speed + 0.15 s added time. The break amount is **flat from gem level**, so it needs no damage investment. [poe2db + L991]
- Implicits: Brigand Mace (Hits break 15-25 Armour), Marauding Mace (150-250), Morning Star (15-20% chance to Sunder Fully Broken Armour). Existing items unaffected. [L1547-1549]
- Molten Forge (new): anvil slam, Forged in Flame (fire for slams). Not relevant to bleed. [poe2db]

**Any martial weapon:** Herald of Blood (30 Spirit): enemies with Blood Loss explode on kill; 1.0 grants 10-29% increased bleed magnitude, no longer aggravates. [poe2db + L1106]

## Existing builds worth borrowing from

| Build | Patch | Takeaway for us |
|---|---|---|
| Titan spear & shield bleed (guides-factory, updated 2026-12-07, untested on 1.0) | 1.0 (from 0.5.5) | Uses weapon sets for a boss swap: break armour fully (Resonating Shield), then swap. The author admits 1.0 "needs another way to bleed": Rake is the only spear applier left. Shield kept in both sets. |
| Bleed Ritualist (guides-factory, updated 2026-12-08, 0.5 numbers) | 0.5 → 1.0 | Rake + Spearfield apply, Herald of Blood clears, Blood Hunt finishes, Bloodhound's Mark on bosses. Its bleed chance came from Venopuncture and tree nodes, both gone in 1.0. Leech overflow via Couture of Crimson (compare Defensive Styles option 2). |
| Full Bleed Ritualist (game8) | 0.4 | Same loop: apply → Herald of Blood → Blood Hunt finisher. |
| FaceBreaker / Boneshatter Titan (mobalytics, rpgstash) | 0.3-0.5 | Armour Breaker in one set as the boss opener: fully break, then the payoff. Same shape as our mace-set idea. |

Sources: https://guides-factory.com/guides/poe2-titan-spear-bleed-build ,
https://guides-factory.com/guides/poe2-ritualist-build , https://game8.co/games/Path-of-Exile-2/archives/550590 ,
https://mobalytics.gg/poe-2/builds/facebreaker-titan-league-starter-inner-blaze ,
https://www.rpgstash.com/blog/path-of-exile-2-boneshatter-titan-build-guide . No Master at Arms builds exist yet
(mobalytics, 2026-12-10). The poe2dex "Stance of the Blade" notable does not appear in the official images; ignore it.

## Analysis (rewritten 2026-12-10 after the user's correction on weapon sets)

**Weapon set rules used here** (from the user; see [mechanics.md §3](../../../../../../../knowledge/poe2/mechanics.md)):
- Plan with **two sets**. Ignore Manifold Master's "additional Weapon Set" until it's confirmed in game.
- The same weapon *can* be used in both sets (right-click the set button). That's for when set 2 only exists for its
  weapon set points. Here the two sets hold different weapons on purpose.
- Typical use: **Set 1 = 1H + shield** for filler and build-up skills, block and shield defences. **Set 2 = a big 2H**
  with high base damage for one or two specific payoff skills. Putting a shield in both sets is usually a mistake:
  set 2 exists to get a 2H's numbers.
- A **build pivot** (campaign 2H Charged Slash → endgame bleed) is a respec plus regear, not a weapon set.

1. **Sword is still the main weapon.** In 1.0, spears lost their bleed tools (Rake's 100% more, the Bleed supports,
   Venopuncture, bleed chance on the tree). The sword kit has Perforate (400% more magnitude), Haemorrhage, Bloodied
   Blade and Blood Stance. Spears are 1H only, so a spear can't be the set 2 "big weapon" either.
2. **Set 2 should be a 2H sword.** Bleed magnitude is 30% of the pre-mitigation physical hit, and Haemorrhage ruptures
   200% / 400% of the physical hit. Bigger single hits mean bigger bleeds and ruptures, which is exactly what a high-base
   2H gives. Perforate gets +100% AoE with a 2H. Bloodied Blade's explosion (bleeds Parried targets) also scales with
   weapon damage.
3. **Parry crosses the swap.** Parried is a debuff on the enemy, so it should stay when you swap to the 2H. Engage and
   Bloodied Blade consume it on set 2 `[Likely; VERIFY]`. The Determination mastery's +1 s Parried duration covers the swap.
4. **Mace / Armour Breaker loses its slot.** The break amount is flat (gem level), so it doesn't need a big weapon. With
   two sets, it would replace either the sword + shield or the 2H. Drop it unless 1.0 gives another armour break source.
   If a third set from Manifold is confirmed, a cheap mace is the obvious filler for it.
5. **Spear (Blood Hunt / Bloodhound's Mark):** no slot. Rending Dash (sword) already cashes in Blood Loss at 70%.
6. **Weapon set points:** set 1 → defence (block, armour/evasion, life, Parry) plus build-up speed. Set 2 → 2H and
   physical damage, bleed magnitude. Keystones and jewel sockets stay shared. Spirit is recalculated per set, so check
   that Herald of Blood fits on both.

## Endgame loadout (after the pivot)

| Set | Items | Skills pinned | Weapon set points |
|---|---|---|---|
| **1** | 1H sword + Targe | Parry, Engage (Frenzy Charge), Bloodied Blade / Perforate for clear and bleed build-up, movement | Block, defences, attack speed |
| **2** | High-base 2H sword | Haemorrhage (final strike payoff), Rending Dash (Blood Loss cash-out); maybe Perforate for bosses | 2H and phys damage, bleed magnitude |

Rejected: shield on both sets (wastes the 2H slot); spear or mace in set 2 (set 2 should be the
big bleed-hit weapon).

**Boss loop (sketch):** Set 1 Parry → Engage (Frenzy Charge, consumes Parried) or keep Parried for the swap →
build bleed with Bloodied Blade / Perforate → swap to set 2 → Haemorrhage strikes → final strike (400% rupture) →
Rending Dash to cash in Blood Loss → back to set 1 to Parry. Blood of the Arena adds 20% of every phys hit to
Blood Loss on both sets.

**Masteries (if each set gets its own):** set 1 Determination (Parried +1 s, Vampirically Boosted strikes) or
Consideration (+15% Block, 10% Spirit). Set 2 Conviction (Lucky phys hits; Final Strikes twice if Haemorrhage's
final strike counts).

**Campaign (before the pivot):** a 2H sword with Charged Slash in set 1. Set 2 holds a different 2H or a 1H + shield
only if something concrete needs it; otherwise use the same 2H in both sets (playbook §3b default).

## Verify on launch day
- Does Manifold Master really add a third set, and is the "1 free Weapon Mastery per Weapon Set" one mastery per set?
- Does Parried (and Blood Loss/bleed) survive a weapon swap? Expected yes (they're debuffs on the enemy).
- Does Haemorrhage's final strike count as a "Final Strike" for Conviction?
- Does Fully Broken Armour's "increased physical damage taken" apply to Bleeding? (Only matters if armour break returns.)

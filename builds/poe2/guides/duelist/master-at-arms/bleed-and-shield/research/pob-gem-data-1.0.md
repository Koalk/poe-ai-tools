# 1.0 gem data from Path of Building (dev branch), 2026-12-11

Source: PathOfBuilding-PoE2 `dev` branch, commit 77f9432 (2026-12-11), `src/Data/Skills/*.lua` and `src/Data/Gems.lua`.
These are PoB's datamined tables: `[PoB-data]`. The 0.25.0 release from the same day has the 1.0 tree and Master at
Arms, but **none of the 1.0 sword gems**. Use a dev checkout (or the next release) to calculate this build.

"Damage" = percent of weapon damage (`baseMultiplier`). Mana = cost per use.

## Phase 1 skills

| Gem (tier) | Part | Gem 1 | Gem 5 | Gem 10 | Gem 13 | Gem 16 | Gem 20 | Notes |
|---|---|---|---|---|---|---|---|---|
| Charged Slash (T1) | Tap | 65% | 93% | 124% | 144% | 167% | 203% | 75% phys→lightning, +325% more Shock chance, +15% more attack speed |
| | Ready Stance spin | 65% | 93% | 124% | 144% | 167% | 203% | **−40% more attack speed**, never Shocks |
| | Spin projectiles (×5, 3 chains) | 60% | 85% | 115% | 133% | 154% | 187% | 100% phys→lightning, never Shock |
| | Mana | 4 | 8 | 14 | 18 | 24 | 33 | |
| Sword Slash (free weapon skill) | Strike | 100%* | 142% | 191% | 222% | 257% | 312% | 0 mana. *Gem 1 value from poe2db |
| | Ready Stance shockwave | 130% | 185% | 249% | 288% | 334% | 405% | |
| | Blood Stance wave (bleeds) | 130% | 185% | 249% | 288% | 334% | 405% | |
| | Sand Stance disk | 25% | 36% | 48% | 55% | 64% | 78% | |
| Sand Scour (T1) | Strike | 60% | 85% | 115% | 133% | 154% | 187% | 100% Blind, mana 8→54 |
| | Sand Disks (×3, Frenzy Charge) | 20% | 28% | 38% | 44% | 51% | 62% | per hit, every 0.15 s for 1.4 s |
| Earthrend (T3) | Fissure / blade | 30% | 43% | 57% | 66% | 77% | 94% | mana 5→34 |
| Seething Metal (T4, 30 Spirit) | Floating sword, each | 80% | 116% | 164% | 199% | 244% | 327% | 1 blade → sword every 2 s; max swords 6 (gem 1) → 9 (gem 16+) |
| Rending Dash (T5) | Dash | 60% | 86% | 119% | 141% | 169% | 217% | cooldown 5 → 4.1 s, mana 13→92, consumes 100% of Blood Loss |
| Herald of Thunder (T4, 30 Spirit) | Bolts | – | – | – | – | – | – | **exists in 1.0** (was an open question) |

## Phase 2 skills

| Gem (tier) | Part | Gem 1 | Gem 10 | Gem 13 | Gem 16 | Gem 20 | Notes |
|---|---|---|---|---|---|---|---|
| Haemorrhage (**T3**) | Strikes | 26% | 50% | 58% | 67% | 81% | +25% attack speed; ruptures bleeding = **200%** of phys dealt |
| | Final Strike | 26% | 50% | 58% | 67% | 81% | ruptures **400%**, −25% attack speed; skipped to from Ready Stance |
| | Gore explosion | 15% | 29% | 33% | 38% | 47% | on bleeding targets |
| Bloodied Blade (T1) | 2 strikes | 60% | 115% | 133% | 154% | 187% | −10% attack speed; consumes Parried |
| | Explosion (bleeds) | ? | 133% | 162% | 199% | 265% | |
| Engage (T1) | Stab | 60% | 115% | 133% | 154% | 187% | +100% more stun; Parried → explosion + Frenzy Charge |
| Perforate (T5) | Stabs | 45% | 86% | ? | 115% | 140% | +30% attack speed |
| | Drill hits | 16% | 31% | 35% | 41% | 50% | 100% bleed chance, **+400% more bleed magnitude** |
| | Blood Waves (×5, Blood Stance) | 85% | 163% | 188% | 218% | 265% | inflict bleeding |
| | Sand Disks (Sand Stance) | 50% | 96% | 111% | 128% | 156% | |
| Parry (Targe/Buckler) | Sweep | 65% | 119% | 134% | 150% | 171% | 0 mana |
| Herald of Blood (T4, 30 Spirit) | | | | | | | |

## Support tiers (PoB data)

T1: Innervate, Chain I, Rapid Attacks I, Vanguard I, Magnified Area I, Galvanising Blades I, Shattering Parry, Open
Wound. T2: Momentum, Stun I, **Elemental Penetration**. T3: Galvanising Blades II. T4: Lightning Exposure.
Other sword skills: Blade Plunge T5, Blade Conduit T9, Rain of Steel T13.

## What this changes in the guide

1. **Sword Slash is stronger per hit than Charged Slash's tap** at every level (312% vs 203% at gem 20, 0 mana). Charged
   Slash earns its slot through lightning conversion, Shock, and the 5×187% chaining projectiles, not through its tap.
2. **The spin is slow:** −40% more attack speed against the tap's +15%. The spin is a clear tool, not single target.
3. **Seething Metal is the real boss burst:** up to 9 swords × 327% at gem 20 (9 × 199% at gem 13), as long as there are
   Buried Blades in your Presence for it to convert.
4. Herald of Thunder is in 1.0 (30 Spirit, T4). Haemorrhage is T3, Elemental Penetration T2, Stun I T2.
5. Haemorrhage's own hit is small (81% at gem 20). Its value is the 200%/400% rupture of bleeding already on the
   target, so it needs a separate bleed applier (Perforate drill, Bloodied Blade explosion, Blood Stance waves).

# Intermediate "double Greentusk" loadout and Giant's Blood endgame options (2026-12-19)

Design notes, **nothing applied** to `guide.md`, `pob-leveling.txt`, planner files or the public page. Labels: `[PoB]` measured in
copies of the live build (spec 02 + the audit proposal: Cruel Methods, Daresso, Readied Stance Damage x3, `conditionReadied` on),
Perforate (Blood Waves part) hit DPS unless stated; `[poe2db]`; `[Estimate]`; `[Unknown]`. Continues
[set-audit-2026-12-19.md](set-audit-2026-12-19.md) sections 7-8.

## A. Loadout 12 (proposal): "double Greentusk", between today's build and Giant's Blood
Gate: you have found **two Greentusks** (poe2db lists no "Limited to" line `[poe2db]`; two copies allowed `[Unknown]`).
Greentusk (Sanctuary Sword, lvl 10, 11 Str / 15 Dex) `[poe2db]`: grants Parry, +1 s Parried Debuff, 8-12 to 14-20 phys, 10-15% attack
speed, +10-20 Dex, **"Engage applies Parried on Hit while in Off-hand"**, "Hits do not remove the Parried Debuff while in your Main Hand",
"All Hits count as Consuming the Parried Debuff while in your Main Hand". Engage (T1) `[poe2db]`: hitting a Parried enemy consumes it,
explodes (2 m) and gives **1-3 Frenzy Charges** (range only; Disengage's 2 at lvl 8 to 3 at lvl 16 is the closest datum); dual wielding
makes each hand hit separately with 35% less damage; no Spirit cost.

| Change | Why |
|---|---|
| Set 2 = Greentusk main hand + Greentusk off hand (swap slots), Engage pinned to Set 2 | off-hand Engage applies Parried, main hand consumes it: charges without Parry |
| Remove Parry + Shattering Parry + Prolonged Duration I + Armour Demolisher I, Plated Buckler | no shield Parry, so no Shattering Parry (it supports Parry and Refutation only `[poe2db]`) |
| Remove Combat Frenzy (30 Spirit, 116+ Dex gem), Rending Dash group, Bushwhack | frenzy now comes from Engage only; frees the boots and 3 gem groups |
| Boots free: Darkray Vectors (+1 max Frenzy Charge, 5% move speed per charge `[poe2db]`) is the only frenzy boot found | rares otherwise |

Items to keep in mind: Eviscerate wants the charges, Bloodied Blade eats one if you hold it (guide: Eviscerate first). Engage
must be tested in game: charges per swing with two Greentusks, whether the Parried debuff survives the swap to Set 1 (open test P6),
and whether the main-hand "does not remove Parried" line lets Set 1 hits keep it. `[Unknown]`: all three.
Parried debuff matters: `parryActive` ("Enemy has Parry Debuff") took the build 14.0k -> 29.1k `[PoB]`, so keeping Parried up is
worth far more than anything Parry's armour break did (Fully Broken +28.5% hit `[PoB]`).

**Spirit (total 114, 54 free now `[PoB]`; Combat Frenzy 30 + Herald of Blood 30 reserved).** Removing Combat Frenzy frees 30.
Replacement, all 30 Spirit `[poe2db]`:
- **War Banner** (T4, Str+Dex 86 at gem 20; gem 16 here): "Aura grants 25% more Attack damage, 50% increased Accuracy, 25% increased Attack
  Speed", banner lasts 10 s, needs 100 Glory (100% of monster power per Attack Hit, 50% less from Uniques). `[PoB]` Perforate hit
  +25.8%, combined +25.7% with the banner planted. Uptime `[Unknown]` (Glory on bosses is slow: 50% less from uniques), so treat the +25% as a ceiling.
- Berserk (T14, lvl 58, 103 Str): +53-59% Rage effect, loses 0.1% max life per Rage per second while not losing Rage; the build
  already sits on 30 Rage in the config. PoB check not run `[Unknown]`.
- Overwhelming Presence (T8): -25% enemy Stun/Elemental Ailment threshold: no damage, skip. Defiance Banner: armour/evasion +30%/MS, no damage.
- Arcane Parry (Parry-gated, needs the buckler): no.
Recommendation: War Banner in the freed Spirit (30), later Berserk if Rage is a real resource (84 free - 30 = 54 left, 24 left after Berserk).

**Passive tree for loadout 12.** Parry Area nodes (5077, 9441 and the Area halves of Full Counter / Reverberating Parry /
Parry Area and Debuff Magnitude) lose their purpose without the Parry skill; the Parried magnitude/duration nodes stay. Armour break:
Cruel Methods stays (its +15% physical is the point), Exposed Wounds and "Break X% increased Armour" nodes have **no armour break
source** left unless one is added: Elysium (1H sword, lvl 27, "Breaks (100-150) Armour on Hit", 26-48 phys, 10-15% attack speed
`[poe2db]`) is the only sword unique found; Ferocious Roar was ruled out earlier (Talisman gem, T7). Decision for the user: keep
the break nodes only if a break source is planned. Spare Set 2 points (the two Parry Area nodes) can go to Parried nodes.

## B. Loadout 13: Giant's Blood endgame, weapon options (the "stash" list)
Giant's Blood needs: the keystone path (2 points: Attribute 3446 + Giant's Blood 32349), -11.5% Life `[PoB]`, weapon requirement
x1.5 (Manifold Master and Vaal Artefacts -50% included, tripled; `[Unknown]` whether the game adds instead, which makes it x2.5, see
set-audit section 8). Perforate gains from dual wield (both hands hit separately, 20% less damage `[poe2db]`); **Eviscerate does not**
(no second hit, ±0 `[PoB]`). So the second hand is worth only Perforate/Bloodied Blade damage, not Eviscerate.

| Rank | Setup | Perforate hit / combined `[PoB]` | Eviscerate | Life / EHP | Needs |
|---|---|---|---|---|---|
| 0 | today: Havoc Slicer 2H + (buckler in Set 2) | 13.8k / 20.5k | 14.5k | 1,639 / 1,824 | - |
| 1 | **Twin Sable Edge + Giant** | **81.2k / 112.6k** (+7 Dual Wielding nodes: 92.6k / 126.3k) | 44.9k | 1,535 / 1,708 | 2 Sable Edges, 126 Str / 88 Dex each at x1.5; each gives +25 Str, +25 Dex |
| 2 | Sable Edge + good rare 2H (Havoc) + Giant | 45.7k / 72.2k | 44.9k | 1,507 / 1,677 | 1 Sable |
| 3 | **Sable Edge 2H alone, no Giant** | 40.4k / 61.6k | 44.9k | 1,694 / 1,885 | 1 Sable, no pivot at all |
| 4 | Twin rare 2H (Havoc) + Giant | 21.7k / 29.6k | 14.5k | 1,480 / 1,647 | two good rares |
| 5 | Sable + shield + Giant (below) | 40.4k / 61.6k (same as 3) | 44.9k | 1,507-1,562 / 2,322-3,282 | shield |

Sable Edge assumptions: 300% phys (range 250-350), +2 melee levels (2-3), +25 Str and Dex (20-30), 17.5% leech; "bleed deals damage 100%
faster" doubles bleed DPS but only about x1.5 total damage per application, so bleed-DPS numbers are optimistic, hit numbers are not.
Havoc Slicer is a modest crafted rare (ilvl 49), so the Sable gain is partly a rare-vs-unique effect. **Finding: Sable Edge matters far
more than Giant's Blood**; as a single 2H it is already +193% hit / +200% combined with no pivot. Price and availability `[Unknown]`.
Other 2H sword uniques (poe2db): Hiltless / Edge of Confluence (Arced Blade lvl 27, 33/24, 80-130% phys, 8-20% attack speed;
Hiltless costs 8% max life per attack: skip), Makoto (73% phys->chaos: skip), Echo of Kalandra (main hand only, lvl 90), Oro's Sacrifice
(no physical, fire + Frenzy Charge gain every second at max Sacrificial Flame: a Fire/Frenzy oddity, not tested), Agnar/Shiversting
(cold, low level). Rare 2H sword bases by requirement: Regalia 68/48 (x1.5: 102/72), Dread 75/53, Khanda 100/71, Greatsword 114/41 (Dex-light).

## C. Shield options with Giant's Blood (balanced damage + EHP)
A shield means one 2H sword in one hand, so **Perforate stays at the single-weapon number** (row 3), and the shield only adds EHP and
"Attack Skills deal 10% increased Damage while holding a Shield" nodes. Tested on Sable Edge + each, all `[PoB]`, mid rolls:
| Off-hand | Life / EHP | Notes |
|---|---|---|
| Grand Targe (white) | 1,507 / 2,356 | +25% block base; also grants Parry (shield Parry in Set 2 possible) |
| Feathered Fortress (Crescent Targe, lvl 26) | 1,535 / 2,585 | +25 Str, +25 Dex, +25% fire and cold res: pays for requirements; 22/22 Str/Dex |
| Arvil's Wheel (Hardwood Targe, lvl 1) | 1,562 / 2,322 | +50 life offsets Giant's -11.5%; 80% armour+evasion |
| Svalinn (Crucible Tower Shield, lvl 60, 64 Str) | 1,507 / 2,619 | armour 250%, Block lucky, 10% of blocked-hit damage; Raise Shield skill instead of Parry |
| The Surrender (Vaal Tower Shield, lvl 75, 107 Str) | 1,507 / **3,282** | 50% more block, 175% armour, +175 Stun Threshold, 4% life on Block; best EHP, `[Unknown]` Block modelling |
Other unique shields (poe2db): Eyes of the Runefather (Venerable Defender targe, 300-400% armour+evasion, Off-hand hits inflict Runefather's Challenge,
lvl 62, 64/64), Redblade Banner (tower, +20-30 Str, warcry-power effects), Wulfsbane (+40-60 life, Intimidate on Block), Nightfall (+150 Str requirement:
no). Shield Damage nodes: 5 points (incl. jewel socket 24912) = +8.8% hit `[PoB]`.
Reference for the EHP gain: Sable 2H without Giant is 1,885 EHP; a shield adds +25% (Grand Targe) to +74% (The Surrender), minus the 11.5% life cost.

## D. Where to keep the options (proposal)
- **Loadout 12 (Double Greentusk) and loadout 13 (Giant's Blood) as separate loadouts**, as the user asked; 13 branches from 12 (shares Set 2).
- **Do not make each weapon a loadout.** Keep a "Giant's Blood stash" table in `guide.md` (rows 1-5 + shield table above) and in the page's
  pivot section; the PoB loadout 13 holds the best-case Set 1 (twin Sable), with an **Item Set "13b shield"** copy (same tree) for the
  shield variant. A third weapon *set* for the shield is only worth it if you want to swap mid-fight (swaps are free): Set 1 twin 2H,
  Set 2 double Greentusk (Engage), Set 3 Sable + shield (tank, Shield Damage nodes in Set 3's own pool). `[Unknown]` whether you want a
  weapon set for tanking; the cost is two more weapons.
- Points: loadout 13 = trunk +2 (Giant) and Set 1 +7 Dual Wielding nodes (1 point each, all next to Set 1) if the twin is real.

## E. Next steps (waiting for the user)
1. Decide: build loadouts 12/13 in PoB + planner files + guide, or only document options first?
2. Ask in game: Greentusk twin limits, Engage charges, Parried persistence (P6), x1.5 vs x2.5 weapon requirement.
3. Find prices (trade) for Sable Edge, Greentusk, Elysium: not reachable from here (poe2 trade is JS-only, poe.ninja 403).

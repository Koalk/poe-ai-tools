# PoE2 1.0.0 (Full Release) — Patch Notes Index

Source: <https://pathofexile2.com/community/post/683> — fetched 2026-12-08, including the
"Updated Patch Notes" block of 8 Dec. Forum replies stripped.

## Files

| File | What it is |
|---|---|
| [patch-notes-full.md](patch-notes-full.md) | Full patch-note text, cleaned to Markdown (one bullet per change, nesting preserved). |
| [new-ascendancies.md](new-ascendancies.md) | **Image-only content** transcribed to text: Knight and Master at Arms (Duelist), Assassin and Infiltrator (Shadow). Every node, granted skill tooltip and keyword box. |
| [images/](images/) | The 11 original ascendancy-tree images (re-encoded to JPG, full 3840×2160). |
| [summary.html](summary.html) | One-page per-ascendancy buff/nerf summary, English. Published: <https://claude.ai/artifact/KjSRzxQhtr1m7qnMrmUw53> |
| [summary.es.html](summary.es.html) | Same summary in Spanish, using the official in-game Spanish names (from poe2db `/sp/`). Names new in 1.0 stay in English until they are localized. Published: <https://claude.ai/artifact/TqQBnJLGEDBsFF6rYpzP2R> |
| [_src/](_src/) | Generator for both summaries: verdict data in `build_summary.py`, layout in `summary_tpl.html`. Run `uv run python _src/build_summary.py .` from this folder. |

## Quick lookups

- Grep for a skill, support or unique: `rg -n "Skill Name" builds/poe2/patch-notes/1.0.0/`
- Fixes to a mechanic often live in **Bug Fixes** at the end too. Check both places.
- Late corrections are in **Updated Patch Notes** at the bottom of the full file. Entries marked `(NEW)` were added after the first publish.

## Class → Ascendancy map (1.0.0)

| Class | Ascendancies (section in full notes) |
|---|---|
| Warrior | Titan · Warbringer · Smith of Kitava |
| Mercenary | Tactician · Witch Hunter · Gemling Legionnaire |
| Ranger | Deadeye · Pathfinder |
| Huntress | Amazon (no changes) · Ritualist · Spirit Walker |
| Witch | Infernalist · Blood Mage · Lich · Abyssal Lich |
| Sorceress | Stormweaver (no changes) · Chronomancer (bug fix only) · Disciple of Varashta |
| Monk | Invoker · Acolyte of Chayula · Martial Artist |
| Druid | Oracle · Shaman (no changes) |
| **Duelist (new)** | **Knight** · **Master at Arms** (→ new-ascendancies.md; Master at Arms from the 2026-12-10 news post) |
| **Shadow (new)** | **Assassin** · **Infiltrator** (→ new-ascendancies.md) |

## Global mechanics that change build math (high-signal list)

Details at the **Player Changes** and **Passive Skill Tree Changes** line ranges below.

- **Crit**: nearly all increased crit chance removed from the tree. Critical Weakness now adds +1% *total* crit per stack (max 10, 8s).
- **Charges**: max Endurance/Frenzy/Power sources removed from the tree. The former +2 notables are now +1.
- **Ailments**: Poison base 4s (was 2). Bleed magnitude 30% (was 15%) and 8s on monsters. Ignite 5s. Bleed, Poison, Impale, Blind, Daze and Armour Break sources were **removed from the tree**: harder to apply, stronger per stack.
- **New keywords**: Opening Blow, Necrotic Poison, Decay, Neurotoxin, Spectral Impale, Darkness, Shadowcloak, Killstreak, Valour, Nightguard.
- **Impale**: easier to apply, but the cap is 20 (was 60). Extracting from Poisoned targets explodes.
- **Freeze/Pin**: can be consumed multiple times (Rare 2×, Unique 3×).
- **Exposure** −30% (was −20%). Fully Broken Armour +25% phys taken. Armour Break lasts 15s.
- **Volatility removed** entirely. Arcane Surge lasts 8s.
- **Flasks**: charge regen ×2.5, life recovery ×2, mana recovery ×2.5, and flask nodes now give fixed-duration bonuses. Up to 6 charm slots.
- **Attack time**: "Total Attack Time" was replaced by "Added Attack Time", so these skills now scale with attack speed. Mace and Spear skills got faster.
- **Cooldowns** start when the effect begins. Totems/objects share your cooldowns, charges and costs. Totem skill costs are paid by the player.
- **Molten Fissure aftershocks**: 70% less damage, min 0.5s between them.
- **Spectres/Tamed Beasts**: the minion damage fix means spell-based ones deal much less (−55% at gem level 20), while high-power attack ones gain.
- **Banners**: 1 per type, 100 Glory, 10s duration.
- **Jewel sockets** moved off the highways (63 total, behind notables). A free respec is granted.
- **New keystones**: Emergency Aid, Trarthan Ingenuity, Arcane Archery, Withering Disintegration, Indomitable Will, Embrace the Night. **Reworked**: Pain Attunement, Unwavering Stance, Dance with Death.

## Section index (patch-notes-full.md)

- [The Complete Six-Act Campaign](patch-notes-full.md#L8) — lines 8–16
- [Conquerors of Wraeclast League](patch-notes-full.md#L17) — lines 17–34
- [New Platforms and Languages](patch-notes-full.md#L35) — lines 35–39
- [New Class: The Duelist](patch-notes-full.md#L40) — lines 40–76
- [New Class: The Shadow](patch-notes-full.md#L77) — lines 77–123
- [Other New Skills](patch-notes-full.md#L124) — lines 124–130
- [Unique Items](patch-notes-full.md#L131) — lines 131–554
- [Player Changes](patch-notes-full.md#L555) — lines 555–612
- [Ascendancy Changes](patch-notes-full.md#L613) — lines 613–616
  - [Warbringer](patch-notes-full.md#L617) — lines 617–627
  - [Smith of Kitava](patch-notes-full.md#L628) — lines 628–632
  - [Titan](patch-notes-full.md#L633) — lines 633–636
  - [Oracle](patch-notes-full.md#L637) — lines 637–642
  - [Tactician](patch-notes-full.md#L643) — lines 643–646
  - [Witch Hunter](patch-notes-full.md#L647) — lines 647–650
  - [Gemling Legionnaire](patch-notes-full.md#L651) — lines 651–732
  - [Deadeye](patch-notes-full.md#L733) — lines 733–736
  - [Pathfinder](patch-notes-full.md#L737) — lines 737–754
  - [Spirit Walker](patch-notes-full.md#L755) — lines 755–767
  - [Ritualist](patch-notes-full.md#L768) — lines 768–771
  - [Blood Mage](patch-notes-full.md#L772) — lines 772–778
  - [Infernalist](patch-notes-full.md#L779) — lines 779–792
  - [Lich](patch-notes-full.md#L793) — lines 793–796
  - [Abyssal Lich](patch-notes-full.md#L797) — lines 797–808
  - [Disciple of Varashta](patch-notes-full.md#L809) — lines 809–813
  - [Acolyte of Chayula](patch-notes-full.md#L814) — lines 814–827
  - [Martial Artist](patch-notes-full.md#L828) — lines 828–836
  - [Invoker](patch-notes-full.md#L837) — lines 837–844
- [Passive Skill Tree Changes](patch-notes-full.md#L845) — lines 845–884
- [Skill Changes](patch-notes-full.md#L885) — lines 885–921
  - [Bow Skill Changes](patch-notes-full.md#L922) — lines 922–942
  - [Crossbow Skill Changes](patch-notes-full.md#L943) — lines 943–965
  - [Elemental Skill Changes](patch-notes-full.md#L966) — lines 966–986
  - [Mace Skill Changes](patch-notes-full.md#L987) — lines 987–1008
  - [Occult Skill Changes](patch-notes-full.md#L1009) — lines 1009–1029
  - [Primal Skill Changes](patch-notes-full.md#L1030) — lines 1030–1048
  - [Spear Skill Changes](patch-notes-full.md#L1049) — lines 1049–1067
  - [Quarterstaff Skill Changes](patch-notes-full.md#L1068) — lines 1068–1084
  - [Kalguuran Skill Changes](patch-notes-full.md#L1085) — lines 1085–1093
  - [Spirit Skill Changes](patch-notes-full.md#L1094) — lines 1094–1114
  - [Item Skill Changes](patch-notes-full.md#L1115) — lines 1115–1121
- [Support Gem Changes](patch-notes-full.md#L1122) — lines 1122–1427
- [Item Changes](patch-notes-full.md#L1428) — lines 1428–1606
- [Endgame Changes](patch-notes-full.md#L1607) — lines 1607–1628
- [League Changes](patch-notes-full.md#L1629) — lines 1629–1641
- [Monster Changes](patch-notes-full.md#L1642) — lines 1642–1649
- [Quest Changes](patch-notes-full.md#L1650) — lines 1650–1656
- [User Interface Changes](patch-notes-full.md#L1657) — lines 1657–1692
- [Microtransaction Changes](patch-notes-full.md#L1693) — lines 1693–1701
- [General Changes and Improvements](patch-notes-full.md#L1702) — lines 1702–1721
- [Bug Fixes](patch-notes-full.md#L1722) — lines 1722–1723
  - [Bug Fixes — Character](patch-notes-full.md#L1724) — lines 1724–1734
  - [Bug Fixes — Skill Gems](patch-notes-full.md#L1735) — lines 1735–1798
  - [Bug Fixes — Monsters](patch-notes-full.md#L1799) — lines 1799–1804
  - [Bug Fixes — Support Gems](patch-notes-full.md#L1805) — lines 1805–1815
  - [Bug Fixes — Ascendancy Classes](patch-notes-full.md#L1816) — lines 1816–1828
  - [Bug Fixes — Passive Skill Tree](patch-notes-full.md#L1829) — lines 1829–1834
  - [Bug Fixes — Items](patch-notes-full.md#L1835) — lines 1835–1846
  - [Bug Fixes — Campaign](patch-notes-full.md#L1847) — lines 1847–1855
  - [Bug Fixes — Endgame](patch-notes-full.md#L1856) — lines 1856–1874
  - [Bug Fixes — Leagues](patch-notes-full.md#L1875) — lines 1875–1888
  - [Bug Fixes — User Interface](patch-notes-full.md#L1889) — lines 1889–1917
  - [Bug Fixes — Microtransactions](patch-notes-full.md#L1918) — lines 1918–1938
  - [Bug Fixes — Audio](patch-notes-full.md#L1939) — lines 1939–1947
  - [Updated Patch Notes](patch-notes-full.md#L1948) — lines 1948–1964

# PoE2 Leveling Playbook

How to design the **campaign half** of a build. A guide that only shows the level-90 snapshot fails the user. Every build
the agent produces must answer: *what do I press, what do I wear, which points do I take, and what do I check before the
next boss, at every stage from level 1 to maps?*

## 1. The core principle: the leveling build is a different build

Endgame builds often depend on uniques, high-level supports, ascendancy notables or Spirit you don't have at level 12.
Design the leveling path **backwards and forwards**:

1. **Forward from level 1**: what does this class do well with weapon-base damage and early uncut gems? (Early PoE2
   leveling is dominated by **weapon damage for attacks** and **gem level for spells**.)
2. **Backward from the endgame**: which tree regions, attributes, ascendancy nodes and weapon types must you reach, and by
   when?
3. **Find the transition point**: the level or act where the endgame skill becomes better than the leveling skill.
   **[1.0]** The Hooded One's gem reshaping (gold → uncut gem of the same level) makes transitions cheap. Use it.

## 1b. Pivots: phases and gates (defined by the user, 2026-12-14)

A **pivot** is a planned switch from one build to another, and the guide treats them as **two phases**:
- **Phase 1 (before the gate)** prioritises one damage type, one main skill and its combos: whatever gets you to the
  gate fastest and safest (e.g. lightning Charged Slash through the campaign).
- **The gate** is the condition that makes Phase 2 work. Examples: a level (enough tree points), ascendancy points, an
  amount of currency, or gear stats. Name the gate and how to tell you've reached it.
- **Phase 2 (after the gate)** can be a **complete departure**: another damage type (elemental → physical/bleed),
  other skills, other combos, other supports. It should **share about 70-80% of the tree** (and some gear if
  possible), so the respec stays affordable. Plan the Phase 1 tree with that in mind.
- In PoB the pivot is its own loadout (§5); the in-game planner gets one file per route.

**A pivot is not a weapon set.** Weapon sets are a tool *inside* each phase (§3b). At the pivot, every set is
re-planned for the Phase 2 build. Don't keep a set for a Phase 1 skill after the gate.

## 2. Stage model (use these stages in every guide)

| Stage | Range | Must define |
|---|---|---|
| S0 Start | Lv 1 → first uncut skill gems (~Lv 3–5) | starting skill, weapon type, first supports |
| S1 Act 1 | → ~Lv 15 | main clear skill, single-target skill, movement, first passive path (what to path to first), Spirit at Freythorn |
| S2 Act 2 + first ascendancy | → ~Lv 28 | first trial (Sekhemas or Chaos) and the 2 ascendancy points, first Spirit skill(s), weapon upgrade plan |
| S3 Act 3 | → ~Lv 40 | skill transition if any, second Spirit budget (Bog Witch), Venom Crypts choice |
| S4 Act 4 + second ascendancy | → ~Lv 50 | second ascendancy notable, resistance plan, gear pieces to look for |
| S5 Acts 5–6 **[1.0]** | → ~Lv 62–65 | final skill setup before maps, respec points, endgame transition |
| S6 Early maps | Lv 65–80 | third ascendancy, uniques to buy, defence targets |
| S7 Endgame | 80+ | the "final" build |

For each stage give: **Skills** (gem + supports, in priority order), **Passive tree** (allocation order with node names
and a PoB spec for it), **Gear** (bases, key mods, uniques worth using, vendor tips), **Ascendancy** (if it changes),
**Choices** (permanent campaign rewards to pick), **Safety check** (life/ES, res, stun threshold, spirit) and
**Boss notes** (when the build struggles and what to press).

## 3. Skill timeline rules

- Have **one clear skill + one single-target skill + one movement/defensive skill** from Act 1 onward.
- The same support may be used on several skills, but never twice on one skill gem (user-confirmed 2026-12-13).
- Plan the **supports by uncut-gem availability**: early guides should prefer the low-tier supports that the
  gemcutting menu actually offers at that tier. Use the drop-level table in mechanics.md §1 (support level 2/3/4/5
  from area 16/33/45/55, VERIFY-1.0) and set each loadout's skill gem levels to what that area's uncut gems give.
- **Two gear levels (user rule, 2026-12-14).** The loadouts' own item sets may carry **target gear** (aspirational:
  shows the player which stats to hunt and PoB's ceiling). Every *decision* is measured on **baseline gear**: when
  a skill joins, which skill does which job, gate/pivot timing, refunds, safety targets. Baseline = life,
  resistances, attributes, armour/evasion, weapon physical damage + attack speed; no +skill levels, no flat elemental
  to attacks, nothing that needs a unique or a lucky roll. Keep it in PoB as an unlinked item set
  `<loadout> (baseline gear)` (Stage `gearstrip`, then `gearpair`), report both numbers, and cite baseline for every
  gate or timing call. Never use target/BiS gear to justify a gate.
- Plan the **supports by socket count** (mechanics.md §1): **2 per skill gem until Act 3**. The first Lesser
  Jeweller's (guaranteed at Orok Camp, Act 3) gives the main skill its 3rd; Greater (~Lv 45+) the 4th; Perfect (maps)
  the 5th. Say which orb goes on which skill, in order.
- Check each support **can support** that skill (its required skill types). PoB won't tell you; the game will.
- If the endgame skill is bad with low gem level or missing supports, give a **leveling skill** of the same weapon type,
  so the tree and weapon carry over.
- Mark which gems are worth a **Gemcutter's Prism** during leveling (usually none before maps, except the main skill).
- Spirit: 30 at Act 1 (Freythorn) is the first reservation window. Plan exactly what goes into it (e.g. a herald, a
  minion, a companion, a buff) and what the next 30 at the Bog Witch adds.

## 3b. Weapon set plan (decide it in every guide)

**Default for the campaign (S0–S5): a single set.** Same weapon in both sets, weapon set points allocated the same on
both, nothing extra to gear, upgrade or think about while leveling. A second set is usually a **min-max step for maps
and endgame** (S6–S7). Introduce it during the campaign only when the build's core needs it from the start (e.g. the
main single-target skill uses a different weapon type, or the Spirit plan depends on a sceptre). In that case, explain
why it can't wait. Use two sets only when it gains something concrete: a second skill that needs another weapon
type, Spirit from a sceptre, buff snapshotting, or clearly better specialised trees. Say which you chose and why. If
you use two sets (mechanics.md §3):
- **When to split the sets**: early on, both sets usually hold the same weapon (right-click the set button: "use in
  both sets"). Split when the build has a second skill that needs another weapon type, a Spirit sceptre, or enough
  weapon set points (after ~Act 2) to make two specialised trees worth it.
- **Skill bindings**: for each stage, list which skills are pinned to Set 1, Set 2 or both. Skills on the other set
  auto-swap when pressed. Blink-type skills need both sets.
- **Spirit per set**: check reservations on **both** sets. A herald or minion that relies on Set 2's sceptre turns off
  on Set 1.
- **Snapshot tricks**: cast buffs/curses/banners from the set specced for duration or effect, then fight on the damage
  set.
- **Leveling weapons**: tell the player to keep the second weapon type upgraded too (vendor checks), or to put the same
  weapon in both sets if Set 2 is only a passive variant.

**Plan the sets per phase (user rule, 2026-12-14).** Each phase (§1b) gets its own set plan, and every set serves
*that* phase's damage type:
- **Before the pivot**, a set may exist only for the Phase 1 skill (e.g. a lightning-specced set for the clear skill).
  It ends at the gate.
- **After the pivot**, every set (three with Manifold Master) is **re-planned to min-max the Phase 2 damage type for
  both clear and bosses**. Typical splits: **one set for clear, one for support** (Parry, warcries, debuffs, setup),
  **one for single target**; or all sets in constant use, with different combos for clear and for bosses. A set kept
  for a Phase 1 skill after the gate is a planning error.
- When judging a skill or weapon for Phase 2, ask "which Phase 2 set role does it fill, and does it beat what fills
  that role now?", not "does it replace the pivot?".

## 4. Gear & crafting while leveling

- **Weapon** is the main damage source for attacks. Tell the user to check vendors every town visit for a higher-damage
  base of the right type with flat added damage. Give a concrete rule: "replace when the new weapon's physical DPS is
  around 20% higher", etc.
- **Spellcasters**: wands/staves/sceptres with +level to (element) spell skills beat everything else.
- **Runes / Soul Cores** in sockets: name the rune (e.g. resistance or damage runes) to use in each slot during leveling.
- **Currency to use while leveling**: Transmutation/Augmentation on good bases, Regal on 2-mod weapons, Exalted only on
  a strong weapon base. Don't hoard Jeweller's Orbs; they go into the main skill first.
- **Resistances**: by end of Act 4, aim for 40–50% each; by maps, 75%. List which slots fix resistances.
- **Movement speed boots** are the top quality-of-life upgrade; call them out.
- **Charms / flasks**: **[1.0]** up to 6 charm slots; flask recovery buffed. Name the charms that counter the build's
  weaknesses (freeze, stun, bleed...).

## 5. Passive tree progression

- Build **one PoB loadout per milestone** in a single build: Act 1 ~Lv 12, end of Act 1, end of Act 2, Act 3 split in
  two, end of Act 4, end of Act 6, early maps, endgame, plus a separate loadout for any pivot. `build_export_game` merges
  them into one in-game levelling guide.
- **Temporary picks are fine.** Early on, take nodes that cap resistances, add a defensive layer, or give an effect you
  can't get from gear or gems yet, then refund them as gear and gems take over or at a pivot. Name each refund and
  its reason in the guide.
- Order the allocation: **damage first in Act 1, then life/defence**, but never go past Act 2 with fewer life nodes
  than the level × ~0.1 rule of thumb (very rough; check the EHP numbers in PoB).
- Pick up **attributes** needed for gem/gear requirements before you need them. Name the attribute nodes.
- **Weapon set points** (mechanics.md §3): the "+2 passive points" quest rewards are weapon set points. Never leave
  them as "just more points". For each stage, say what Set 1 and Set 2 are for, and which weapon set nodes go on each.
  **Two pools:** the shared tree must fit the regular points (level − 1 + ascendancy passive points − conversions);
  each set has its own set points. When the shared tree is bigger, its outer nodes are taken in every set. Give a
  per-stage count of both (PoB doesn't check it).
  Keystones and jewel sockets must be in the shared tree.
- Respecs cost gold. List the **respec points** where nodes get swapped, and how many refunds each needs.

## 6. Safety checks per stage

Before each act boss, the guide states the targets and how to reach them:
- Life (or life + ES) target
- Elemental resistances, and chaos resistance if relevant
- Stun threshold / ailment threshold if melee
- Flask / charm setup
- A "panic" plan: how to deal with the boss mechanic that kills this build (dodge roll timing, Parry, Raise Shield,
  minion tanking).

## 7. Common mistakes the guide should prevent

- Taking the endgame skill too early (low gem level, missing supports).
- Ignoring stun threshold as melee.
- Running out of Spirit after picking a unique that **[1.0]** lost Spirit.
- Duplicated supports, more supports than the gem has sockets, or a support that can't support that skill.
- Skipping the permanent passive point quests (cheap and huge).
- Trying the Trial of the Sekhemas with an ES/Ward-reliant character after the **[1.0]** Ward → Honour change.

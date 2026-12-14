# Next investigation: third weapon set and Gladiator's Prowess (written 2026-12-14)

Written for: a fresh Claude session (a larger model) that will pick up the Storm Blade Duelist build. Everything below
is what the previous session knew when it stopped, so nothing has to be re-derived.

## Where the build stands

- One PoB build, 11 loadouts (`pob-leveling.txt` is the code; the saved file is
  `PathOfBuilding-PoE2-dev/src/Builds/Duelist_Storm Blade Duelist 1.0 - Leveling.xml`). Loadouts 01-09 are Phase 1
  (2H sword, Charged Slash for trash, Perforate/Bloodied Blade for bosses), 10-11 are the bleed pivot (1H sword + shield).
- **Weapon sets today (modelled in PoB since 2026-12-14):** Set 1 = 2H sword, Set 2 = 1H sword + Buckler with Parry and
  Intimidate pinned to it, Set 3 = unused. Weapon set points are split: Set 1 holds the 2H-only nodes (Overwhelm chain,
  Colossal Weapon, the elemental branch), Set 2 holds Combatant, Grandstanding, Reverberating Parry, Full Counter. See
  `guide.md`, section "Weapon set points: Set 1 vs Set 2".
- Weapon set rule (read from PoB's `PassiveSpec.lua`): the cost of the tree is *shared nodes + the largest set*. A set's
  nodes are free up to the size of the biggest set. Set nodes connect only through shared nodes or their own set's nodes.
  Keystones and jewel sockets cannot be set nodes. Each skill uses its pinned set's weapons and nodes.
- PoB models none of: the Parried debuff (50% more attack damage taken, ~2 s, magnitude/duration scale it), Intimidate,
  per-set masteries, or the set-swap time.

## Idea 1: use the third set (Manifold Master) as a lightning Charged Slash clear set

The user's idea: Manifold Master gives a third weapon set. Put a **second 2H sword** in Set 3 and spec Set 3 into
lightning damage, so Charged Slash clears from Set 3, while Set 1 becomes the physical/bleed boss set.

What is already known:
- The 7-node elemental branch (4 Elemental Attack Damage, Lightning Penetration, Flash Storm, Forces of Nature; node ids
  62510, 56818, 51336, 64140, 3985, 53965, 12337, plus 30905 in loadout 06) is currently Set 1 only. It could move to
  Set 3 only. Set 1 would then hold phys/bleed nodes instead (Overwhelm chain, Colossal Weapon, bleed nodes).
- At Lv 30 that branch is worth +62% to Charged Slash and about +12% to the Perforate boss kit. At Lv 85 it is 5 nodes,
  worth 10.6% and 3.3%. So Set 3 mostly buys back the clear speed that Overwhelm-first gave up in loadouts 03-05.
- Cost: sets are free up to the size of the biggest set, so Set 1 / Set 3 can both be big if Set 2 is smaller.
- PoB supports the third set (`Weapon 1 Set 3` / `Weapon 2 Set 3` slots, `set3` pin on skill groups, `WeaponSet3` nodes,
  the `weaponSet="3"` attribute of an item set). The local hook `Stage.lua` mode `ws` converts nodes to set 3 with
  `{"convert":[{"set":3,"nodes":[...]}]}`.

To find out:
1. Does the game really let you cycle three sets quickly in a fight (key binds, swap time, skill auto-swap to set 3)?
2. A second 2H sword costs a second good weapon at every tier. Is the clear gain worth it, or is one lightning-capable
   weapon in Set 1 plus Charged Slash's own damage enough?
3. Charged Slash with Set 3's weapon and passives, against Set 1 as it is: measure per loadout in PoB, and include the
   cost of swapping before every boss.
4. Skills pinned to different sets and Ready/Blood/Sand Stance: do stances survive a set swap? (Open question P-stance in
   the guide; Parried-debuff snapshotting after a swap is open question P6.)
5. Each set gets its own free Weapon Mastery. Current inferred picks (2026-12-14, PoB models none of the lines): Set 1 Conviction, Set 2 Determination, Set 3 Ruin, Pinpoint spare. Do they still hold if Set 3 is a lightning clear set or Gladiator's Prowess is used? Is a mastery active only while its own set is (open question P7)?

## Idea 2: Gladiator's Prowess (dual-wield swords) for the final build

From the PoB-dev gem data (`Data/Skills/act_str.lua`, `GladiatorsProwessPlayer`): "Whirl around you, Striking with both
of your Swords. Hitting a Parried target consumes the debuff to cause an explosion of gore that inflicts Bleeding, and
hitting an enemy that is Primed for Stun will Heavy Stun them. Holding the skill places you in a Ready Stance. This skill
can place you in **both Blood and Sand Stances**: Blood if you caused a blood explosion, Sand if you Heavy Stunned an
enemy. Consumes a Frenzy Charge if possible to cause blood explosions on hit, send out Sand Disks on use, and
automatically enter Blood **and** Sand Stance." Skill types include `DualWieldOnly`, `Strike`, `Area`, `Physical`.

Why it matters: Blood Stance feeds Perforate's Blood Nova, Sand Stance feeds Sand Disks; today only one stance at a time
is practical, and entering a stance needs a Parried target (Blood) or a Heavy Stun (Sand). Gladiator's Prowess might
give both stances from one button and could replace the Parry/swap loop in the final build.

To find out:
1. Does it fit this build at all? It needs **two 1H swords** (no shield, so no Buckler Parry from the same set). Which
   set would hold it, and where does Parry come from (the sword pair also grants Parry per the knowledge base:
   "1H sword + 1H sword" pairs get Parry)?
2. PoB data for its stat sets, damage, bleed and the Frenzy Charge behaviour. The stance supports (Defensive Stance,
   Cleaving Stance) support it too. Check `Data/Skills/act_str.lua` around line 24865. PoB baseFlags for newer skills are
   often empty in the dev data (Cyclone needed `attack = true, melee = true, area = true` added by hand): check this one.
3. Compare, in PoB and on poe.ninja (Master at Arms ladder, skills filter): Gladiator's Prowess versus Perforate and
   Bloodied Blade for the boss kit, and how the dual-wield weapon set points would be split.
4. Frenzy Charge supply (Rending Dash kills, Blood Rage, Defensive Styles): is there enough to run on a charge?
5. What happens to the pivot plan: would dual-wield swords replace the 1H sword + shield pivot (loadouts 10-11)?

## Tools and gotchas for the next session

- PoB MCP bridge: start the dev PoB with the desktop shortcut "PoB PoE2 DEV + Claude" (its target file name contains
  the literal text `{space}`). The release install in AppData has no 1.0 sword gems.
- Local hook: `stats_get names=["__stage", "<abs path to a JSON spec>", "<mode>"]`. Modes: `activate`, `tree`, `compat`,
  `export`, `dumpalloc`, `nbrs`, `ws` (convert / alloc / probe / prune / dealloc / groups / itemSet). It lives in
  `PathOfBuilding-PoE2-dev/src/PoBMCP/Stage.lua` and is not upstream. The mode `tree` and others act on the **active**
  loadout, whatever `name` the spec says: always run `activate` first (a wrong order once added picks to the wrong loadout).
- The PoB build file is saved. Take a `snapshot_create` before experiments.
- Public page: Claude artifact `dbc88724-0c5f-4c44-816a-9c4cd42a276d` (public: publishing needs `shared_live: "public"`
  and `artifact_title: "Storm Blade Duelist"`). Source is `site/index.html`. Ask before republishing.
- Build Planner exports: `build_export_game` with explicit `stages` (levels in `guide.md`, "In-game Build Planner").

## Prompt to paste into the new session

> You are continuing the PoE2 1.0 Storm Blade Duelist (Master at Arms) build in this repo. Read
> `builds/poe2/guides/duelist/master-at-arms/bleed-and-shield/research/next-investigation-brief.md` first, then the
> "Weapon set points" and "Weapon sets (endgame)" sections of `guide.md`. Investigate two things and write up findings
> before changing any loadout: (1) using the Manifold Master third weapon set for a second 2H sword specced into
> lightning damage (the elemental branch moves to Set 3 only) so Charged Slash clears from Set 3 while Set 1 is the
> physical/bleed boss set; (2) Gladiator's Prowess (two 1H swords, enters Blood and Sand Stance) as the final-build
> boss skill, and whether it replaces the Parry/Perforate loop or the 1H + shield pivot. Use PoB-dev numbers labelled
> `[PoB-dev]`, check each claim against poe2db or the ladder, mark anything unverified, and finish with a recommendation
> and the changes it would need to the loadouts, the planner files and the guide. Do not publish or commit without asking.

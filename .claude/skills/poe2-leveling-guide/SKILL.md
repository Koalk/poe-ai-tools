---
name: poe2-leveling-guide
description: Produce a complete PoE2 build guide that walks the player from level 1 through every campaign act, ascendancy trial and early maps to the endgame. It covers skills, supports, passive order, gear, Spirit, campaign choices and safety checks at each stage, backed by a PoB build with per-stage tree specs. Use when asked to make, plan, write or adapt a PoE2 build or leveling guide.
---

# PoE2 Leveling Build Guide

Deliverable: `builds/poe2/guides/<class>/<ascendancy>/<build-slug>/guide.md` (from `knowledge/poe2/templates/build-guide.md`), plus `pob.txt`,
plus the in-game Build Planner export if PoB supports the patch.

## Inputs to settle first (ask only for what you can't infer)

- Skill / archetype / ascendancy (or "suggest one": then shortlist 2–3 with reasons)
- Game version / league (default: the version in `knowledge/poe2/README.md`)
- Budget: league start / mid / high · Trade or **SSF** · Softcore or **Hardcore**
- Playstyle limits (no minions, no melee, controller, etc.)

## Procedure

1. **Load knowledge**: `knowledge/poe2/README.md` (version stamp), then `leveling-playbook.md`, `campaign.md`, and the
   class row in `classes-and-ascendancies.md`. Load `mechanics.md` sections as needed.
2. **Patch check**: grep the patch notes for the skill, supports, ascendancy and key uniques. If the archetype changed in
   the patch, run the `poe2-patch-theorycraft` skill and put the verdict table in the guide.
3. **Design the endgame target first** (briefly): damage engine, defence layers, required uniques, Spirit plan,
   ascendancy order. That tells you which tree regions and weapon type leveling must reach.
4. **Design the leveling path** with the stage model S0–S7 (playbook §2):
   - Choose a leveling skill per stage, and the transition point (use Hooded One gem reshaping in 1.0).
   - Assign supports (the same support may repeat across different skills, never twice on one gem), limited to what the uncut gem tiers allow at each stage **and to the socket
     count**: 2 per skill gem until a Jeweller's Orb is used on it (Lesser → 3, first one guaranteed in Act 3, drop
     level 25; Greater → 4, drop level 45; Perfect → 5, drop level 65 `[poe2db]`). Say which orb unlocks each extra
     support and which skill gets each orb.
   - Check every support can support its skill (its required skill types: Shield, Strike, Channelling, Projectile…).
     PoB accepts invalid supports silently.
   - Plan the Spirit use at 30 / 60 / 100 (check the `VERIFY-1.0` locations in campaign.md).
   - Choose the first trial (Sekhemas vs Chaos) and the ascendancy node at each 2-point step.
   - Decide the **weapon set plan** per stage (playbook §3b, mechanics §3): default to "single set" in the campaign
     (S0–S5), and add a second set as a maps/endgame min-max step unless the core build needs it earlier. Otherwise give what each set holds, which skills are pinned to which set, where the weapon set
     passive points go, and the Spirit on each set.
   - If the build **pivots** (playbook §1b: Phase 1 → gate → Phase 2, ~70-80% shared tree, possibly a new damage type
     and new skills), name the gate, and plan the weapon sets **separately for each phase**. At the pivot every set is
     re-planned for Phase 2 (e.g. clear / support / single target). No set survives only to serve a Phase 1 skill.
   - Pick each permanent campaign choice (Venom Crypts, Halls of the Dead, etc.) with a reason.
5. **Build it in PoB** (follow the `poe2-pob-workflow` skill): one **loadout** per milestone in a single build (tree +
   item set + skill set + config with the same title, e.g. `03 Act 2 end Lv 30`), the pivot as its own loadout,
   verification loop per loadout, real numbers in the guide. Let early picks (res, defensive notables, effects you
   can't get from gear or gems yet) be refunded in later loadouts, and list each refund with its reason. If PoB doesn't support the patch, build what's possible on
   the old patch as `[PoB-sim]`, or skip PoB and say so in the header.
6. **Write the guide** from the template. Requirements:
   - Every stage has: skills table, passive allocation order (node names), gear priorities, Spirit, choices, safety
     check, boss tips.
   - Every number has a confidence label, or comes from PoB.
   - Every `VERIFY-*` fact you used is listed under "Open questions".
   - Cite patch-note lines for anything that changed in the current patch.
7. **Export**: `pob.txt`, and the in-game Build Planner `.build` (`build_export_game` with `stages`: each loadout's
   starting level = the previous loadout's level + 1; a branching build (pivot vs no pivot) gets one file per route).
   Copy the `.build` files into the guide folder too, and optionally put a summary in the build notes.
8. **Hand-off message**: a 5-line summary, the file paths, what is unverified, and what to re-check after launch day or
   the first hotfix.

## Quality bar (self-check before handing off)

- [ ] A new player could follow S0→S5 without opening another guide.
- [ ] No stage asks for gear, gems or Spirit the character can't plausibly have by then.
- [ ] No skill holds the same support twice (repeats across different skills are fine).
- [ ] No skill has more supports than its sockets at that stage (2 until a Lesser Jeweller's, Act 3).
- [ ] Every support is valid for its skill (checked in PoB, not by eye).
- [ ] Every stage states the weapon set plan: "single set", or Set 1 / Set 2 contents, skill bindings and weapon set
      point allocation, with the reason two sets are worth it. No keystones or jewel sockets on weapon set points. With
      two sets, Spirit is checked on both.
- [ ] Attribute requirements are met at every stage (PoB `build_issues`).
- [ ] Res/life targets are stated per stage and reachable.
- [ ] HC/SSF variants are noted where relevant (e.g. no trade-dependent uniques for SSF).
- [ ] Nothing from pre-1.0 (Interludes, Volatility, old ailment values, 3 charm slots) appears as current.

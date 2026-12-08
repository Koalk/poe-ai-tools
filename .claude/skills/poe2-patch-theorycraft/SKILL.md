---
name: poe2-patch-theorycraft
description: Judge how strong or weak a PoE2 skill, ascendancy, archetype or build will be after a patch, using only the patch-note numbers, before the patch is playable or supported by Path of Building. Use for "is X still viable after the patch", "what got buffed/nerfed", league-start picks, patch-day reviews, and whenever PoB doesn't support the target game version yet.
---

# PoE2 Patch Theorycraft

Goal: a defensible **verdict per horizon** (leveling / early maps / endgame), with every number labelled by how it was
obtained. Read `knowledge/poe2/theorycraft-heuristics.md` first; it has the change-type table, dilution values, verdict
scale and confidence labels this procedure uses.

## Procedure

1. **Pin the versions.** Old version = what the user knows or what PoB supports. New version = the patch folder in
   `builds/poe2/patch-notes/<ver>/`. If the folder is missing, fetch the official notes into that layout first (see that
   folder's README for the format).

2. **Collect every relevant line.** Grep the full notes for each keyword of the archetype: skill name, its supports, the
   ailment or mechanic, weapon type, ascendancy, key uniques, keystones. Also check **Bug Fixes** and **Updated Patch
   Notes** (late corrections). Record each hit as `file:line` and a one-line summary. Missing a line is the most common
   theorycraft error, so err toward more keywords.
   ```bash
   rg -n -i "essence drain|decay|chaos damage over time|withered" builds/poe2/patch-notes/1.0.0/patch-notes-full.md
   ```

3. **Classify each hit** with the change-type table (base damage / more / increased / speed / cap / duration / source
   removal / rework / semantics).

4. **Do the math with the calculator**, never in your head:
   ```bash
   S=.claude/skills/poe2-patch-theorycraft/scripts/theorycraft.py
   # gem table changes, per level (geometric interpolation between published points)
   python $S gem --old 19.3@3 443.5@20 1955.8@30 --new 16.5@3 454.8@20 2368.1@30 --levels 3 6 10 15 20 25 30
   # chain independent factors into one DPS ratio
   python $S delta "base:189-568->133-398" "time:2->2.4" --horizon endgame
   # dilution of an "increased" change inside a pool
   python $S delta "inc:350:80->0" "crit:45,150->30,150"
   ```
   Run `python $S --help` for all factor kinds. Paste the calculator output into the answer or `theorycraft.md`.

5. **Use PoB when it helps, even on the old patch** (`[PoB-sim]`): load a representative build on the supported version
   and simulate the change with `build_simulate`, or add the delta as a custom modifier in the PoB config (e.g. "20%
   more Damage", "-60% increased Critical Hit Chance"), then read the stat changes. This catches interactions
   arithmetic misses (conversion, ailment scaling, attribute requirements). Say clearly that the base build is the old
   patch.

6. **Second-order checks** (heuristics §5): lost *sources* of a mechanic, Spirit budget, support availability,
   deleted interactions, defence changes, monster changes.

7. **Read intent.** Quote any designer-intent sentence for the archetype; it predicts hotfix direction.

8. **Verdict table.** For each horizon: verdict word, % estimate, confidence label, one-line reason. Then list the
   assumptions and what data would change the verdict (e.g. "poe2db gem table at level 10", "PoB 1.0 support").

9. **Recommend.** Answer the user's real question: play it / play it with change X / avoid for league start / wait for
   PoB. If a build is nerfed, propose the nearest buffed alternative from the same notes.

## Output skeleton

```markdown
## <Archetype> in <version>: patch theorycraft
| Horizon | Verdict | Est. | Confidence | Reason |
|---|---|---|---|---|
### Relevant changes (file:line → classification → factor)
### Math (calculator output)
### Second-order effects
### Assumptions & unknowns
### Recommendation
```

## Pitfalls

- A **duration** buff is not a DPS buff unless the stack cap or uptime was the limit.
- "**Increased** X removed from the tree" is diluted; "**more** X removed" is not.
- Cast-time and cooldown changes multiply DPS by old/new. Watch "Total" vs "Added" time wording.
- A skill can be nerfed for leveling and buffed for endgame (gem-level-scaling changes). Always split the horizons.
- Brand-new skills without numbers are `[Unknown]`. Say what to look up (poe2db gem page after the datamine).

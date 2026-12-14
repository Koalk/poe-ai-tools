# PoE2 Build Knowledge Base

Curated knowledge for the `poe2-build-architect` agent ([.claude/agents/poe2-build-architect.md](../../.claude/agents/poe2-build-architect.md)).
Read this index first, then open only the files the task needs.

## Version stamp

| Field | Value |
|---|---|
| Game version this KB targets | **PoE2 1.0.0 "Conquerors of Wraeclast"** (launch 2026-12-11 11:00 PST) |
| Baseline the KB was written from | 0.5.x knowledge + the official 1.0.0 patch notes |
| Last reviewed | 2026-12-12 (launch +1 day): campaign.md §1b reward locations from creator trackers, mechanics.md §3.1 third weapon set / Giant's Blood / sword Parry verified |
| Path of Building (PoE2) 1.0 support | **Partial**: release 0.25.0 has the 1.0 tree but no 1.0 sword gems; the **dev branch** has both (used through a local checkout with a data fix, see the Storm Blade guide). PoB doesn't parse Manifold Master's or Vaal Artefacts' attribute-requirement reductions. Re-check: <https://github.com/PathOfBuildingCommunity/PathOfBuilding-PoE2/commits/dev> |
| Solved Exile 1.0 support | 1.0 **PTR mode** with Shadow/Duelist placeholders since 2026-12-08 |

When this stamp is older than the current patch, run the **KB refresh checklist** at the bottom before trusting any file.

## Files

| File | Use it for |
|---|---|
| [mechanics.md](mechanics.md) | Core PoE2 rules: gems, supports, spirit, weapon sets, damage formula, ailments, defences. Every 1.0 delta is marked **[1.0]**. |
| [campaign.md](campaign.md) | Act structure, permanent rewards (passive points, spirit, resistances), ascendancy trials, and level targets per act. Unconfirmed 1.0 locations are flagged. |
| [leveling-playbook.md](leveling-playbook.md) | How to level in PoE2: skill and weapon timelines, gear and crafting while levelling, respec strategy, safety checks per act. |
| [classes-and-ascendancies.md](classes-and-ascendancies.md) | Class → ascendancy map, start positions, which ones are new or changed in 1.0. |
| [theorycraft-heuristics.md](theorycraft-heuristics.md) | Rules of thumb for judging patch changes (what makes a change a big buff or a non-event). Pairs with the `poe2-patch-theorycraft` skill. |
| [sources.md](sources.md) | Where to get data and how far to trust each source. |
| [templates/build-guide.md](templates/build-guide.md) | The output template every build guide follows. |

## Primary sources in this repo

- **Patch notes 1.0.0**: [builds/poe2/patch-notes/1.0.0/](../../builds/poe2/patch-notes/1.0.0/README.md). The README there has a line-range index per section; grep the full text for any skill, support or unique.
- **New ascendancies** (image-only in the official notes, transcribed): [new-ascendancies.md](../../builds/poe2/patch-notes/1.0.0/new-ascendancies.md).

## Where finished builds go

`builds/poe2/guides/<class>/<ascendancy>/<build-slug>/` (lowercase kebab-case, e.g. `duelist/master-at-arms/bleed-and-shield`):
- `guide.md`: the human-readable guide, following [templates/build-guide.md](templates/build-guide.md)
- `pob.txt` (or `pob-leveling.txt`): the PoB export code (it also imports into Solved Exile)
- `theorycraft.md`: optional, for patch-day viability notes with the calculator output
- `game/<name>.build`: optional, for the in-game Build Planner export made by `build_export_game`
- `site/`: optional source of a public one-page build sheet; rules in [AGENTS.md](../../AGENTS.md)

## KB refresh checklist (run after every patch / league launch)

1. Fetch the new patch notes into `builds/poe2/patch-notes/<version>/` (same layout as 1.0.0).
2. Update the version stamp above.
3. `campaign.md`: re-verify every row marked `VERIFY-1.0` (or the next version), using a current campaign guide (see sources.md) or the user's own run.
4. `mechanics.md`: apply new global changes. Keep the old value in parentheses for one patch, e.g. "Poison 4s (was 2s)".
5. Check PoB-PoE2 releases for support of the new version, and update the stamp.
6. Re-check Solved Exile's `/updates` page for an API or MCP (the user wants builds to work there too).

# poe-ai-tools

Tooling and data for Path of Exile 1 and 2. The filter-overlay tool works for both games
(`--game poe1|poe2`).

## Layout

```
builds/poe1/, builds/poe2/     per-game build data (YAML)
vendor/poe1/neversink-filter/  NeverSink-Filter (PoE 1) submodule
vendor/poe2/neversink-filter/  NeverSink-Filter-for-PoE2 submodule
out/poe1/, out/poe2/           generated filters (gitignored)
src/poe_filter_overlay/        Python package / CLI
knowledge/poe2/                PoE2 build knowledge base (for the poe2-build-architect agent)
builds/poe2/guides/            PoE2 build + leveling guides produced by the agent
.claude/agents, .claude/skills Claude Code agent + skills for PoE2 builds
```

### PoE2 build agent

`poe2-build-architect` designs PoE2 builds with full campaign leveling guides, judges patch changes from patch-note
numbers, and drives Path of Building through the `pob` MCP
([zediir/poe2-pob-mcp](https://github.com/zediir/poe2-pob-mcp)). Start in `knowledge/poe2/README.md`.

---

Overlays build-specific Path of Exile loot filter rules onto a
[NeverSink-Filter](https://github.com/NeverSinkDev/NeverSink-Filter) base, without ever
modifying the vendored copy. Designed to be reusable across builds and leagues: each
build is a data-only YAML file under `builds/<game>/`.

## Why

NeverSink's filter is huge and general-purpose. A specific build often needs a handful
of early visibility bumps (e.g. "highlight this wand mod during leveling") and a few
endgame identified-mod rules — without hand-editing thousands of lines every league,
and without losing the ability to re-diff against a clean upstream copy.

## How it works

- NeverSink-Filter is vendored as a git submodule at `vendor/poe1/neversink-filter/`,
  untouched.
- A build YAML (`builds/poe1/<name>.yaml`) declares a list of rules per layer
  (`leveling` / `endgame`). Each rule targets one of NeverSink's numbered sections
  (e.g. `"5304"` for `[5304] Attack Wand Progression`) and provides the raw `Show`/`Hide`
  block text to insert.
- `poe-filter-overlay apply` parses the target NeverSink variant, inserts each rule's
  block immediately before its anchor section's first existing rule (guaranteeing
  first-match priority), tags it with a marker comment, and writes a **new** output
  file — the vendored/base filter is never overwritten.
- Leveling rules carry an `area_level_max`, rendered as an `AreaLevel <= N` condition —
  they stop matching once you've out-leveled the bracket, so there's no manual
  "delete this rule later" step.
- `verify_or_insert` rules (mostly for named uniques) first check whether the base
  filter already elevates that BaseType as a Unique; if so, nothing is inserted and it's
  reported as confirmed instead of assumed.
- Re-running `apply` on an already-personalized file is a no-op per rule (idempotent via
  the marker comment).

### A real limitation, by design

PoE filters can only match unique items by their underlying `BaseType`, never by unique
name. Several uniques share a `BaseType` with unrelated items (all five Timeless Jewel
variants share `"Timeless Jewel"`; Anathema shares `"Moonstone Ring"` with any rare ring
on that base). Where that happens, the build YAML documents it honestly in each rule's
`notes` rather than pretending the filter can discriminate further.

### `HasExplicitMod` placeholders

NeverSink's `HasExplicitMod` conditions match an item's in-game affix *name*
(e.g. `"Tacati's"`, `"of the Underground"`), not the stat description. Build YAML files
ship these as clearly marked `TODO-AFFIX-...` placeholders rather than guessed values —
an unresolved placeholder can never match a real affix name, so the rule is a safe
no-op until someone fills in the real name against the live filter/a mod database at
actual application time.

## Usage

```bash
uv sync
uv run poe-filter-overlay apply \
  --build ed_contagion_occultist_3_29 \
  --strictness regular \
  --neversink-path vendor/poe1/neversink-filter \
  --output out/poe1/ed-contagion-regular.filter
```

PoE 2: add `--game poe2`. Builds are then looked up under `builds/poe2/`, the NeverSink files are
`NeverSink's filter 2 - <strictness>.filter`, and `--neversink-path` defaults to `vendor/<game>/neversink-filter`:

```bash
uv run poe-filter-overlay apply --game poe2 \
  --build bleed_master_at_arms_1_0 \
  --strictness regular \
  --output out/poe2/bleed-regular.filter
```

Strictness options: `soft`, `regular`, `semi_strict`, `strict`, `very_strict`,
`uber_strict`, `uber_plus_strict` (maps to NeverSink's `0-SOFT` through `6-UBER-PLUS-STRICT`
variants).

Add `--check` to print the rule summary without writing an output file — useful for
sanity-checking anchors after `git submodule update --remote` pulls in a new NeverSink
release.

## Workflow for a new league/build

1. `git submodule update --remote vendor/<game>/neversink-filter` once NeverSink publishes the
   new league's release. For PoE 2, also check GGG's "Item Filter Information" post for the patch
   (1.0: `builds/poe2/patch-notes/1.0.0/item-filter-information.md`) for renamed or split item classes.
2. Add a new `builds/poe1/<name>.yaml` (or edit an existing one) — no code changes needed.
3. `apply --check` first, review the summary.
4. `apply` for real, review the diff (`git diff --no-index` between the vendored file
   and the output, or between two runs), then copy the output into your PoE filter
   folder (typically `Documents/My Games/Path of Exile/`).

## Development

```bash
uv sync
uv run pytest
```

Python >= 3.11.

## License

[MIT](LICENSE) for this repo's own code and writing. It does not cover third-party material: the NeverSink
filters in `vendor/` (their own licenses), or Path of Exile text, images and data (including
`builds/poe2/patch-notes/`), which belong to Grinding Gear Games.

This is a fan project, not affiliated with or endorsed by Grinding Gear Games.

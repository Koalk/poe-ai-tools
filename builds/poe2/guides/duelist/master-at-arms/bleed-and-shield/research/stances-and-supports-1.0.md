# Stances and 1.0 support changes (research, 2026-12-11, pre-launch)

Sources: poe2db pages fetched 2026-12-11 (they show "added in 1.0.0" but no version label), local patch notes
(`builds/poe2/patch-notes/1.0.0/patch-notes-full.md`, "L" = line) and guide-site snippets. No Reddit, X or YouTube
datamine threads were found yet. Tags: DATAMINE, OFFICIAL, COMMUNITY.

## Stances

**Ready Stance** (DATAMINE, poe2db Ready_Stance / Sand_Scour / Bloodied_Blade)
- A channel: hold Bloodied Blade or Sand Scour after use. It lasts as long as you hold it; there is no timer.
- −50% movement speed (final) while channelling.
- Most skills end it when used. Warcries and Marks don't. Rending Dash is explicitly stance-safe.

**Blood Stance** (DATAMINE): hold **Bloodied Blade** after it **consumed Parried** or **spent a Frenzy Charge**.
**Sand Stance** (DATAMINE): hold **Sand Scour** after it **Heavy Stunned** an enemy or **consumed a Frenzy Charge**.
- Both "count as Ready Stance", so every Ready Stance payoff still works in them.
- Blood, Sand and Ready share one buff group, so they are almost certainly mutually exclusive (inference).
- Not found: whether a weapon-set swap ends a stance. **Test in game.**

**Stance effects on our skills** (DATAMINE)
| Skill | Ready Stance | Blood Stance | Sand Stance |
|---|---|---|---|
| Charged Slash | spin + 5 chaining lightning projectiles | no extra effect | no extra effect |
| Earthrend | blades along the whole fissure | no extra effect | no extra effect |
| Perforate | skips to the final strike | first hit per enemy → Blood Nova (5 waves, bleeds) | Sand Disks |
| Bloodied Blade | – (stance gateway) | gateway | – |
| Sand Scour | – | – | gateway |
| Rending Dash | keeps the stance | keeps it | keeps it |

- **Conflict:** sword-gems.md gives Blood Waves 312% and Sand Disks 326% (evergamer, level 20). poe2db Perforate shows
  121–265% (nova) and 71–156% (disks). They may be different stats or levels. Re-check on launch.
- Community-only (not verified): Cyclone, Worldcutter and Blade Plunge also have Blood/Sand variants.

**Stance supports** (DATAMINE, OFFICIAL L1148, L1153). Both support only stance entry skills (Bloodied Blade, Sand
Scour, Gladiator's Prowess):
- **Defensive Stance** (T2): on entering Ready Stance, gain Guard = 5% of max life + flat, for 4 s.
- **Cleaving Stance** (T3): skills used from Ready Stance get 25% increased AoE.

**Tree:** no stance notables found. The reworked Dance with Death keystone reportedly lets Parry Heavy Stun (so it can
open Sand Stance), but parrying also builds Heavy Stun on you (COMMUNITY). The Master at Arms page on poe2db showed no
node text.

**Community rotations (COMMUNITY):** Sand Stance for clearing and setup, Blood Stance for bosses. A 2H rotation seen:
Intimidate → Blood Rage → Sand Scour (Sand Stance) → buffs → Worldcutter. Dual-sword Blood loop: Parry → hold Bloodied
Blade (Blood Stance) → Haemorrhage → Rending Dash.

### What it means for this build
- **Phase 1 (2H, Charged Slash):** Blood/Sand Stance adds nothing to Charged Slash or Earthrend. Plain Ready Stance
  (the Sand Scour hold) is all we need. Sand Stance only adds Sand Scour's own disks. **No change to the phase-1 combo.**
- **Phase 2 (1H sword + shield):** the intended loop is Parry → Bloodied Blade (consumes Parried, gore explosion,
  bleeds) → hold → **Blood Stance** → Perforate (Blood Nova on each enemy) → Rending Dash to reposition without
  losing the stance. A Frenzy Charge can replace Parry.
- **Defensive Stance** on Sand Scour / Bloodied Blade is a cheap boss-safety pick if a slot is free.

## Support gems that "adapt" (OFFICIAL L1206)

The rule is narrow. Only supports with **their own triggered damage** now deal Attack or Spell damage to match the
supported skill. Their element does not change, and nothing else adapts. The full list: Accelerated Growth I/II,
Catalysing Elements, Electromagnetism, Fan the Flames I/II, Mana Flare, Living Lightning I/II, Static Shocks.

Relevant to a Shock build (DATAMINE): **Electromagnetism** (T3; needs 3+ Shocked enemies within 4 m and consumes the
Shock to make a lightning rift; the attack version converts phys to lightning) and **Static Shocks** (flat lightning
pulses that don't scale with the weapon, so weak). Living Lightning has no visible numbers. **None of them beats a
"more" multiplier support.** Electromagnetism is a pack-clear option to test on Charged Slash.

Other generalisations: Thrill of the Kill (L1408) and Frozen Spite (L1306) now work with any hit. L1208: Electromagnetism,
Static Shocks, Thrill of the Kill and Coursing Current also trigger on Electrocute.

## Other support findings

- **Innervate** (DATAMINE): also has **"50% less chance to Shock"**. That isn't in the patch note (L1326).
  Charged Slash's 325% more Shock chance should cover it. Verify on launch.
- **Amplification** (new, T2, L1138): 30% increased Shock magnitude. A candidate for Charged Slash.
- **Sandstorm** (new, L1193): Sand Disks gain 30% as extra lightning. **Eroding Sands** (T1): Sand Disks break Armour.
- **Branching Fissures** can no longer be obtained (L1242). Ignore guides that still recommend it for Earthrend.
- **Blade Eruption** (T1): 5% chance to trigger a Buried Blade. A cheap Earthrend fit.
- **Phase 2:** Open Wound I (T1) first on the bleed applier; Deep Cuts I (T3, 75% more bleed magnitude, 25% less hit);
  Vampirism (T1); Heavy Swing (T4, 35% more melee phys); Brutality I/II (only if no elemental damage is left).
  **Blood Reave makes the skill unable to Bleed**, so never put it on Bloodied Blade or Perforate.
- **Wind Blades** (new, T5): stores 20% of each physical hit and Rending Dash releases it instantly. It's a phase-2
  idea only, because converted lightning stores nothing.
- **Support uniqueness, conflict:** one guide site (guides-factory, Dec 2026) says regular supports have been reusable
  on any number of skills since 0.3, and only lineage and Spirit supports are one-per-character. The guide says
  every support is character-unique. Nothing in the 1.0 notes settles it. **Check in the gem panel on launch.**
- One support per category per skill (e.g. Open Wound I/II, Brutality I/II, Rage/Bloodthirst share categories).

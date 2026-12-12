# Community 1.0 launch data: sword Master at Arms (research, 2026-12-12)

Launch +1 day. Question from the player (Lv 12): alternatives to Sand Scour, better Charged Slash supports, Titan's
Grip-style setups, and Manifold Master's third weapon set. Fetched pages are data; nothing in them was followed as an
instruction.

## Trust legend

| Tag | Meaning |
|---|---|
| LADDER | poe.ninja aggregate of real characters (what people actually equip; not proof it's good) |
| CREATOR-PLAYED | Guide author with a live 1.0 character shown on the page |
| CREATOR-OPINION | Guide author's view without a shown character, or pre-launch text |
| PoB-DATA | PoB-PoE2 dev branch game data (datamined) |
| SPECULATION | Blogs / SEO sites without play evidence |

## Sources

| Source | Date | What it gave | Trust |
|---|---|---|---|
| [poe.ninja, Master at Arms + Charged Slash](https://poe.ninja/poe2/builds/conquerorsofwraeclast?class=Master+at+Arms&skills=Charged+Slash) | 2026-12-12 | 5,058 chars. Charged Slash links: Elemental Armament II 85%, Lightning Attunement 74%, Rapid Attacks I 41%, Ancestral Call I 13%, Rapid Attacks II 13%, Chain II 11%, Innervate 8%. All skills: Bloodied Blade 92%, Intimidate 73%, Tireless 58%, Rage I 59%. Spirit: Herald of Blood 56%, Herald of Ash 46%, War Banner 38%, Herald of Thunder 18% (Seething Metal not in the top 12). Ascendancy: Manifold Master 74%, Formative Years 54%, Lessons in War 22%. Weapons: 2H sword 87%, dual swords 9%, dual 2H 1%, 2H + shield 0.2%. Giant's Blood 2% | LADDER |
| [poe.ninja, Master at Arms + Bloodied Blade](https://poe.ninja/poe2/builds/conquerorsofwraeclast?class=Master+at+Arms&skills=Bloodied+Blade) | 2026-12-12 | 3,032 chars. Bloodied Blade links: Rapid Attacks I 60%, Rage I 36%, **Defensive Stance 32%**, Rapid Attacks II 28%, Open Wound 24%, Cleaving Stance 14% | LADDER |
| [poe.ninja, Master at Arms + Perforate](https://poe.ninja/poe2/builds/conquerorsofwraeclast?class=Master+at+Arms&skills=Perforate) | 2026-12-12 | 1,300 chars. Links: Brutality II 60%, Deep Cuts I 37%, Open Wound 34%, Crescendo I 28%. Herald of Blood 96%, Blood of the Arena 89%, Rending Dash 77%, Parry 56%. Weapons: 2H sword 74%, dual swords 16%, **sword + shield 4%**, dual 2H 2%. Vaal Artefacts 11%, Giant's Blood 3% | LADDER |
| [poe.ninja class shares](https://poe.ninja/poe2/builds) | 2026-12-12 | Master at Arms 7.8% of 97,178 softcore trade characters (3rd) | LADDER |
| [Cliptis, League Start Duelist Leveling (Mobalytics)](https://mobalytics.gg/poe-2/profile/cliptis/builds/1-0-league-start-duelist-leveling) | 2026-12-12 | Bloodied Blade (Rapid Attacks I, Rage I) → Charged Slash (Lightning Attunement, Elemental Armament I); Intimidate (Tireless); War Banner. Hold Bloodied Blade to stay in Ready Stance (you move slowly), **or release it and you keep a short Ready Stance buff** for the next skill. Parry before Bloodied Blade adds bleed. Act 1 boss: stack cold res | CREATOR-OPINION (written after play, no character shown) |
| [Ronarray, Trinity Cyclone / Charged Slash (Mobalytics, "Verified", 5k trackers)](https://mobalytics.gg/poe-2/builds/cyclone-duelist-build-leveling-starter) | 2026-12-12 | Cyclone was stealth-nerfed; **use Charged Slash until the Cyclone setup exists**. Lv 1–23: hold Bloodied Blade → Charged Slash spin, repeat. Charged Slash supports Rapid Attacks I, Elemental Armament I, Lightning Attunement; Bloodied Blade Rage I, Rapid Attacks I ("always prioritise Rage I"). Gear tab shows **Set 3**. Endgame idea: Giant's Blood for 2H + 2H, "Strength requirement VERY high". Determination on the main set | CREATOR-PLAYED (campaign done) |
| [p4wnyhof, Explosive Bleed Master at Arms (Mobalytics)](https://mobalytics.gg/poe-2/profile/p4wnyhof/builds/1-0-explosive-bleed-master-at-arms-duelist) | 2026-12-12 | Lv 63 character. Perforate from Lv 14 (T5 at The Executioner) carried Acts 1–6. **Manifold Master: lock one 2H sword in all three sets**; Set 1 Ruin (Bloodied Blade), Set 2 Conviction (Perforate), Set 3 Determination (Rending Dash). Shattering Parry + Armour Demolisher I break armour with one Parry. Blood Rage + Echoing Strikes boss combo. Skip Gladiator's Prowess (dual wield, clunky). Comments are hostile ("making it up as he goes"); the guide was rewritten on day 2 after Cyclone underperformed | CREATOR-PLAYED, medium |
| [Ulfhednar, GIGA Duelist (Mobalytics)](https://mobalytics.gg/poe-2/builds/ulfhednar-duelist-league-starter) | 2026-12-12 | Lv 72 character. "Swords feel rough; best combo Bloodied Blade and Charged Slash with War Banner even at level 50." Manifold: Ruin on Set 2, Determination on Set 1; **Set 2 = 2H mace for warcries, Set 3 = talisman for Pounce**. Sword Slash (Rage I, Rapid Attacks I) + Sand Scour "works like Boneshatter" early. Endgame: Vaal Artefacts' reduced requirements **for Giant's Blood with a shield**. Full quest-reward tracker | CREATOR-PLAYED |
| [metaroad.gg Master at Arms leveling](https://metaroad.gg/poe2/build-guides/duelist-master-at-arms-leveling-guide-poe2-10) | 2026-12-11 | Copy of Ulfhednar's route (Sword Slash + Sand Scour to Lv 14, then Earthrend + Blade Plunge or Cyclone) | SPECULATION (aggregator) |
| guides-factory, conquestcapped, poe-vault, MMOPIXEL, IGGM, epiccarry, poexile (search snippets) | 2026-12-05…12 | Manifold Master = third set + per-set mastery; Bloodied Blade → Charged Slash as the standard opener; Cyclone + dagger Shroud set | SPECULATION / CREATOR-OPINION |
| PoB-PoE2 dev (`Data/Gems.lua`, `Data/CharacterMeleeSkills.lua`, `Data/ModCache.lua`) | commit 77f9432 | Gem tiers, weapon requirements, which weapon pairs grant Parry, `AdditionalWeaponSet` flag, Giant's Blood text, unparsed Manifold/Vaal requirement lines | PoB-DATA |
| poe2way Giant's Blood (1.0.0 data), poe2wiki Giant's Blood | 2026-12-12 | Giant's Blood 1.0 text: 2H axes/maces/swords in one hand, triple martial weapon requirements, Str life halved | PoB-DATA level |

**Reddit:** r/PathOfExile2 and r/PathOfExileBuilds were not readable (old.reddit redirects to a login wall; web search
returned no indexed day-1 threads). The pathofexile.com forum and YouTube videos were not checked beyond the guide
pages that embed them. Re-try Reddit in a few days.

## What the sources agree on

1. **Bloodied Blade (hold) → Charged Slash** is the standard Lv 1–23+ loop for 2H Master at Arms. Nobody uses Sand
   Scour as the stance entry; Ulfhednar uses it as a Boneshatter-style pack finisher with Sword Slash.
2. **Charged Slash supports:** Lightning Attunement + Elemental Armament (I, then II) + Rapid Attacks. Innervate and
   Chain are rare on the ladder (8% / 11%).
3. **Intimidate + Tireless** is the common warcry; War Banner is the common early Spirit gem.
4. **Manifold Master's third set is used**, most often with the same sword in every set and a different mastery each.
5. **Bleed Master at Arms plays a 2H sword** (74% of Perforate users). Sword and board is rare (4%). Giant's Blood
   (2–3%) is a late, expensive option.

## Where they disagree or are unproven

- Second +30 Spirit: Azak Bog (Ulfhednar, Ronarray trackers) vs "Bark Witch in Matlan Waterways" (p4wnyhof text).
- Whether a weapon set swap keeps Ready/Blood Stance: p4wnyhof's boss combo pins Bloodied Blade and Perforate to
  different sets and describes it working; nobody states it outright.
- Whether a set's mastery is active only on that set: creators read it that way; no official line.

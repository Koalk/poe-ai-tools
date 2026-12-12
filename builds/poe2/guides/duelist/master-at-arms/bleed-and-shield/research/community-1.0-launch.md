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

## Ladder over time and by level (poe.ninja, pulled 2026-12-12 ~17:30 UTC)

All data is `LADDER` (league Conquerors of Wraeclast, softcore trade, class = Master at Arms).

**How poe.ninja's time and level controls work** (checked in the page, not guessed):
- **Time machine** dropdown: `Latest snapshot`, `Hour 18`, `Hour 12`, `Hour 6`, `Hour 3` (hours since league start).
  URL parameter `timemachine=hour-N`. There is no day-2+ snapshot yet.
- **Level range**: two dropdowns on the character table, URL `min-level=` / `max-level=`. The ladder only lists
  characters of level 20+, so Act 1 (Lv 1–15) can't be sampled.
- Other URL filters: `skills=` (main skill; comma = AND), `allskills=` (any gem), `weaponmode=`. Each filter list on
  the page is virtualised: scrolling it shows every entry, not just the top 12.
- "ALL SKILLS" counts every gem in the character's gem panel, including idle ones. Treat it as "has the gem", not
  "uses it".

### Time machine: whole Master at Arms ladder

| Snapshot | Chars | Top level | Main skill (CS / Cyclone / Bloodied Blade / Perforate) | Herald of Blood / Herald of Ash / War Banner | Manifold / Formative Years / Giant's Blood | 2H sword / dual sword / dual 2H |
|---|---|---|---|---|---|---|
| Hour 3 | 75 | 37 | 9% / 8% / – / 7% | 35 / 43 / 29% | 52 / 36 / 0% | 72 / 11 / 0% |
| Hour 6 | 389 | – | 14 / 13 / 6 / 5% | 37 / 46 / 26% | 57 / 39 / 0.3% | 75 / 12 / 0% |
| Hour 12 | 7,898 | 84 | 31 / 33 / 17 / 8% | 54 / 40 / 30% | 64 / 54 / 1% | 76 / 12 / 0.8% |
| Hour 18 | 13,338 | 88 | 34 / 33 / 20 / 9% | 58 / 38 / 30% | 63 / 58 / 1% | 75 / 12 / 1% |
| Latest | 16,194 | 89 | 37 / 34 / 24 / 10% | 62 / 36 / 31% | 64 / 63 / 2% | 74 / 12 / 1% |

Charged Slash links in the time machine: at **Hour 6** (55 Charged Slash characters) Elemental Armament II 85%,
Lightning Attunement 75%, Rapid Attacks I 53%, **Innervate 20%**, Chain II 9%. By the latest snapshot Innervate is 7–8%
in every bracket. Sand Scour as a *main* skill: 4% of Charged Slash users at Hour 6, 2% of all Master at Arms at Hour 12.

### Level brackets: Charged Slash Master at Arms (latest snapshot)

| Bracket (stage) | Chars | Charged Slash links | Other gems owned | Keystones / ascendancy |
|---|---|---|---|---|
| Lv 20–35 (Acts 2–3) | 1,077 | EA II 79%, LA 77%, RA I 61%, EA I 18%, Chain II 14%, Living Lightning I 12%, Innervate 8%, Chain I 2% | Bloodied Blade 96%, Intimidate 77%, Rage I 64%, Tireless 61%, Parry 32%, Rending Dash 26%, Defensive Stance 23%, War Banner 22%, Earthrend 18%, Sand Scour 15%, Galvanising Blades I 9%, Seething Metal 5% | Manifold Master 62%, Formative Years 26%, Lessons in War 12% |
| Lv 45–64 (Acts 4–6) | 2,896 | EA II 89%, LA 72%, RA I 27%, Ancestral Call I 26%, RA II 21%, Ancestral Call II 10%, Chain II 9%, Innervate 8% | Bloodied Blade 89%, Intimidate 69%, Herald of Blood 65%, RA II 47%, War Banner 44%, Herald of Ash 44%, Blood Rage 25%, Rending Dash 25%, Sand Scour 14%, Earthrend 13%, Elemental Penetration 5%, Galvanising Blades II 5%, Seething Metal 4% | (not pulled) |
| Lv 65+ (maps) | 520 | EA II 95%, LA 73%, **Ancestral Call II 60%**, RA II 40%, Close Combat II 18%, Ancestral Call I 15%, Living Lightning II 13%, Elemental Focus 9%, Innervate 7%, Elemental Penetration 5% | Bloodied Blade 87%, RA II 86%, Intimidate 64%, War Banner 61%, Herald of Ash 55%, Herald of Blood 54%, Rage III 51%, Prolonged Duration II 47%, Blood Rage 36%, Rending Dash 14%, Earthrend 14%, Momentum 7%, Seething Metal 2% | Manifold Master 82%, Formative Years 71%, Lessons in War 28%, Traditions 10%, Giant's Blood 8%, Blood Magic 8%, Iron Reflexes 8%, Lightning Strikes 8% |
| Lv 80+ (top) | 12 | **Ancestral Call II 100%, EA II 100%**, LA 75%, RA II 58%, Close Combat II 33%, Rageforged II 33%, Elemental Penetration 17% | Bloodied Blade 100%, War Banner 75% | Manifold Master 92%, Formative Years 83%, Defensive Styles 33%, Giant's Blood 17% |

Weapons, Charged Slash Lv 65+: 2H sword 85%, dual 2H sword 6%, dual sword 5%, 2H sword + shield 1%, sword + shield 1%.
Spirit, Lv 65+: War Banner 61%, Herald of Ash 55%, Herald of Blood 54%, Herald of Thunder 23%, Attrition 20%.

Bloodied Blade links, Master at Arms Lv 65+ (468): Rapid Attacks II 77%, Rage III 52%, Defensive Stance 32%, Cleaving
Stance 22%, Rapid Attacks I 18%, Open Wound 14%.

Perforate Master at Arms Lv 65+ (144): links Ancestral Crescendo 63%, Brutality II 62%, Deep Cuts II 37%, Swift
Affliction II 25%, Open Wound II 24%, Heft 21%, Heavy Swing 19%. Herald of Blood 92%, Rending Dash 82%, Parry 53%.
Weapons 2H sword 66%, dual sword 15%, sword + shield 7%, dual 2H 4%, 2H sword + shield 3%. Formative Years 99%,
Manifold 76%, Vaal Artefacts 16%, Giant's Blood 12%.

### The top end (Master at Arms Lv 80+, 63 characters)

The top characters are **not sword builds**: main skills Infernal Cry 24%, Bloodied Blade 22%, Intimidate 22%, Charged
Slash 19%, Forge Hammer 16%, crossbow skills 14% each. Weapons: 2H sword 35%, crossbow 21%, **2H mace + shield 13%**,
2H mace 8%. Giant's Blood 19%, Traditions of Combat 44%, Defensive Styles 35%, Karui Artefacts 27%, Vaal Artefacts 17%,
Blood Magic 17%. Sword users at Lv 80+ (22): Bloodied Blade / Charged Slash 45% each, Cyclone 36%, Engage 27%; War
Banner 77%, Herald of Blood 64%.

### Representative characters (poe.ninja, fetched 2026-12-12)

| Character | Lv | What it shows | Link |
|---|---|---|---|
| 海に強い弁護士 | 85 | Highest Charged Slash. CS: EA II, LA, Ancestral Call II, Rageforged II, Elemental Penetration. Bloodied Blade: RA II, Rage I, Defensive Stance. Worldcutter, Echoing Strikes, Blood Rage, Intimidate, War Banner. 1,620 life, 9.4k armour, 5.3k EHP. A Talisman shows in another weapon set | [poe.ninja](https://poe.ninja/poe2/builds/conquerorsofwraeclast/character/Barbarian-1175/%E6%B5%B7%E3%81%AB%E5%BC%B7%E3%81%84%E5%BC%81%E8%AD%B7%E5%A3%AB) |
| Duelistlox | 82 | CS: Ancestral Call II, LA, EA II, RA II, Rageforged II. **Bloodied Blade also has RA II and Ancestral Call II** (same support on two skills). Iron Reflexes, Abundance. Weapon tabs show dual 1H swords, a 2H Greatsword and a buckler across the three sets (read from tooltips; the set-to-item mapping is not certain) | [poe.ninja](https://poe.ninja/poe2/builds/conquerorsofwraeclast/character/keklox-4119/Duelistlox) |
| Duel_WASD | 80 | **Giant's Blood with Karui Artefacts (no Vaal)**: Regalia Longsword (shows "Requires 68 Str, 48 Dex") + Ezomyte Tower Shield at 171 Str / 118 Dex. Perforate: Close Combat II, Heft, Ancestral Crescendo, Heavy Swing. Parry with Shattering Parry + Armour Demolisher II. Blood Magic, Iron Reflexes. 51% block | [poe.ninja](https://poe.ninja/poe2/builds/conquerorsofwraeclast/character/skc3878-3190/Duel_WASD) |
| GaulShattering | 89 | Top Master at Arms. 2H mace + shield via Giant's Blood + Vaal Artefacts + Blood Magic: Earthshatter, Forge Hammer, Infernal/Seismic/Intimidate warcries each with Raging Cry, Cooldown Recovery II, Tireless. 2,451 life, 10k armour, 50% block, 20k EHP | [poe.ninja](https://poe.ninja/poe2/builds/conquerorsofwraeclast/character/GaulCon-1444/GaulShattering) |
| Prozuuuuu | 88 | Highest DPS (Sunder 191k) but 4.6k EHP: mace slam, Karui Artefacts, Unwavering Stance | [poe.ninja](https://poe.ninja/poe2/builds/conquerorsofwraeclast/character/prozureofficial-4985/Prozuuuuu) |

### Trends

1. **Bloodied Blade is the stance button from the start** (96% of Lv 20–35 Charged Slash users; 91% already at Hour 6).
   Sand Scour stays at 14–15% *owned* in every bracket and is almost never the main skill.
2. **Elemental Armament II + Lightning Attunement are the core links at every level.** Innervate was 20% at Hour 6
   and fell to 7–8%. Chain is 2–14% and falls with level.
3. **Ancestral Call is the late addition**: 1% at Lv 20–35, 36% (I + II) at Lv 45–64, 60% (II) at Lv 65+, 100% at
   Lv 80+. It replaces Rapid Attacks I in the 3rd/4th socket, with Rapid Attacks II moving to Bloodied Blade.
4. **Spirit converges on War Banner + a Herald** (War Banner 22% → 44% → 61% → 75%). Seething Metal is 2–5%;
   Earthrend 13–18%; Galvanising Blades ≤9%. The "blades" boss setup is rare.
5. **Rending Dash falls with level on Charged Slash (26% → 25% → 14%)** but is 82% on Perforate builds.
6. **Giant's Blood grows over time and level**: 0% at Hour 3, 2% overall now, 8% of Charged Slash Lv 65+, 12% of
   Perforate Lv 65+, 19% of all Lv 80+. At the very top it carries 2H maces, not swords.
7. **Bleed players stay on a 2H sword** (66%); sword + shield is 7%. Perforate links are Ancestral Crescendo +
   Brutality II, not the Deep Cuts / Heft / Open Wound set.
8. **The same support on several skills is common** (Duelistlox: RA II and Ancestral Call II on two skills;
   GaulShattering: Raging Cry, Cooldown Recovery II and Tireless on three warcries). This contradicts the KB's
   "one support per character" line, which was already marked "verify".

### What could not be read

- Act 1 (Lv < 20) is not on the ladder.
- Masteries per weapon set aren't shown on poe.ninja, so the 3-set mastery split can't be checked against the ladder.
- The weapon-set tabs on character pages read unreliably through tooltips; set-to-item mapping is not certain.
- No time-machine snapshot exists after Hour 18 yet, so "after a few days" trends aren't available.
- PoB was not running during this pass (the bridge reported NOT_INSTALLED and the dev window didn't start), so none of
  the ladder supports (Ancestral Call II, Rageforged II, Close Combat II, Ancestral Crescendo, Brutality II, Rage III)
  has a PoB number yet.

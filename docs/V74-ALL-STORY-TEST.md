# Full Moon and Compact story — local test build

Installed 03/12/2026. Each faction has twelve story chapters and three narrative quest battles. The new module appends Moon chapters 7–12 and Compact chapters 8–12; Compact chapter 7 was already installed separately.

## Quick battle test

Keep **Aulorians - Quest Battle QA** active **above Aulorians**. Open **Battle > Quest Battle > Aulorians** and select Huyen Ve or Thieu Uy. Existing Moon rescue and both Preenn escorts remain available.

| Lord | New battle | Enemy regiments, excluding commander | Experience |
|---|---|---:|---|
| Huyen Ve | False Lanterns | 20 | 3–5 |
| Huyen Ve | A Night Without Moonlight | 32 | 6–9 |
| Thieu Uy | Guns Above the Pass | 26 | 5–7 |
| Thieu Uy | Before the Walls of Dai Loa | 36 | 7–9 |

Each new battle has Deployed/Counter-battery Support and Flanking Support variants. These are alternative preparations for one encounter. Enemies are identical between variants. The fixed frontend army is only a test preview; campaign entry uses the player's actual army.

## Objectives to test

- **False Lanterns:** rout the guards at all three ping-marked posts and bring a friendly unit within 55m without an active enemy contesting. Defeat the commander and armoured reserve. Flanking guards arrive after 35 seconds.
- **A Night Without Moonlight:** secure both outer positions, stopping their periodic Winds reserve support to the enemy Fire Sorcerer Lord. Defeat all columns and occupy the marked centre. Alternate preparation adds 20 Winds reserve and flanking guards.
- **Guns Above the Pass:** clear and occupy both gun positions. The free preparation's two allied halberd units enter once both positions are secured; paid preparation deploys two cannon units from the start.
- **Before the Walls of Dai Loa:** protect the marked command line. Thirty continuous seconds of uncontested enemy presence loses the battle. Losing the outer store after twenty seconds is allowed and reduces the final campaign treasury reward from 2,500 to 1,500. Defeat every column to win.

The wave budget allows at most 24 active script units before releasing another full column; initial ritual deployment is 24 regiments plus commander. Timers permit arrival, never award victory. Capturing posts alone does not defeat an intact army. Marks use native garrison/deployment positions, with no new beacon or city meshes. Four native maps are coastal Noctilus, Altar of Ultimate Darkness, Skarsnik pass and Altdorf outskirts; they are stand-ins for the story locations.

## Campaign progression

Original six-chapter Moon and seven-chapter Compact journals are retained. The separate new journal activates only once the relevant old chapter is completed. An existing completed save can continue without receiving old equipment or rewards again.

Moon levels: **24,25,26,28,30,32** for chapters 7–12. Compact levels: **16,20,22,24,28** for chapters 8–12. Independent Heroes perform surveys; embedded, loaned or wounded Heroes do not count. Evidence delivery uses a separate return marker rather than merely standing anywhere in the destination province. Existing qualifying buildings count.

Moon's chapter 8 chooses 1,500-paid guards or an additional survey for the free flanking route. Compact's chapter 8 chooses 2,000-paid cannon support or a qualifying military muster building for household infantry. Choice requirements, ownership and funds are rechecked; invalid choices charge nothing and may return next turn. Preparation is not charged again after a battle loss. Other preparations and exact building requirements are described in each mission.

New survey/preparation chapters give 800 leader XP. Chapter 9 gives 1,500 treasury, 1,200 XP and an eight-turn recovery benefit. Final battles give 2,500 treasury (1,500 with Compact store loss), 2,000 XP, a unique permanent oath trait and a twenty-turn faction benefit. No new item set is granted. Prior administration choices remain intact; no forced war between the factions or explanation for the ancient barrier is added.

Campaign reward needs the correct lord's battle victory, native mission success and battle-script objective proof. A frontend QA victory cannot advance a campaign journal. Failed or wrongly commanded attempts can be retried.

## Validation and remaining checks

Passed Lua 5.3 syntax; four full controller scenarios; all eight battle variants through CA's actual generated battle library with simulated engine units; command-line defeat; native unit/map/faction/name/effect/scope/icon audits; DB/Loc roundtrips; migration, markers, funds, retries and reward replay guards. All 4,475 pre-existing release payloads are preserved, with 33 new payloads added. QA contains only frontend tables and labels.

**Not a real game playthrough.** Remaining tests: startup/menu rendering, actual deployment zones and terrain, reinforcement paths, capture pings, movement during VictoryCountdown, both loss routes, native campaign mission retries and save/load across battle results. User retains manual control; no game launch or save-file edits were performed.

Main SHA256: `851c079e0203e016863e4e0f186571ea54150ae9aed3e4e97803f1a0c64adce6`. QA SHA256: `046720f4fd82998c032ac0e8b2a088edafba1e5301cdaf2620966a35aec199d1`. Reports/backups are in `build/v74-live-qa/all-story/`. Workshop has not been updated.

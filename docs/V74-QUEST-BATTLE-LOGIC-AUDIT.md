# Quest battle logic audit — all six encounters

Installed locally on 03/12/2026 after the user requested a complete logic review. Scope: six narrative encounters and eleven preparation/escort variants. No game was launched; user retains manual control.

## Findings and corrections

| Encounter | Review result |
|---|---|
| The Last Moonwatcher | No new defect found. Existing rescue objectives, escort-targeting and exact Da Lien death boundary passed CA-library fixtures. Script unchanged. |
| The Road to Preenn, Standard/Veteran | Corrected the 25% escort-health calculation from average regiment health percentages to weighted combined initial HP. The 35s cavalry and 80s reserve orders wait for complete deployment; master death and both 4/6-regiment escort thresholds passed. |
| False Lanterns | Corrected direct AI target type; capture ignores off-map friendlies and includes partially arrived enemy columns; rampaging enemies remain active. |
| A Night Without Moonlight | Corrected field-presence and rampage accounting, including partial reserves. Every surviving column must be defeated; both outer posts and centre occupation remain required. Inline loader repair retained. |
| Guns Above the Pass | Same AI/presence fixes. Allied infantry release is now one-shot. If all controllable troops become irrecoverable before opening the pass, remove the still-locked off-map support and lose cleanly instead of waiting forever. Routed troops that can still rally are not declared defeated. |
| Before the Walls of Dai Loa | Corrected AI target type and command/store presence: off-map support cannot defend a location, while rampaging deployed troops still contest it. The command-line loss condition and optional store loss remain distinct. |

`generated_army:attack_force` requires a script_units collection. The on-message helper accepts a generated army and converts it internally; direct calls must supply `.sunits`. The previous late scripts used the helper's argument type for direct calls, which could leave AI without a target.

CA's `is_routing_or_dead` treats rampage as routed by default. Explicit `(unit,false,true)` retains rampaging units in threat, capture and win checks. Capture and command checks now use actual unit deployment, including partial columns. Wave budgets count deployed troops, while victory still checks all surviving enemies and whole-column readiness. No timer grants victory or silently removes surviving enemies.

Preenn escorts are peasants and Jade infantry, with different initial HP per model (56 and 69). Weights use initial model count and installed entity HP plus land-unit bonus HP; installed type bindings were checked. Thus the unchanged requirement really is 25% combined escort health, rather than a mean of percentages. Unknown externally substituted escort types log a diagnostic and fall back to model-count weighting; current installed types all resolve exactly.

The late controllers emit a compact `[MC_LATE_STATE]` report each minute with active enemy count, pending columns and captured positions to diagnose runtime stalls.

## Validation

- Eight normal late-battle variant scenarios and eight edge cases through CA's actual generated battle and miscellaneous helpers, with simulated engine objects.
- Eight negative controls reintroduce defects individually and must fail: AI target type, rampage, off-map presence, partial columns, repeated support, capture-locked support, departed routing and Preenn average-health calculation.
- Five Preenn scenarios cover Standard/Veteran, exact quarter-health boundary, mixed health and master death. Existing Moon rescue fixture covers positive health and exact death.
- Actual installed campaign modules were snapshotted for reward regressions: 58 Moon chain checks, ten Da Lien reward-service cases and four late-story branch scenarios.
- Native DB audit confirms all eleven variants, script label bindings, reinforcement flags, equal enemy rosters between support variants and actual escort HP weights.
- Lua syntax and all installed replacement payloads verified. Ten scripts changed; 4,498 payloads preserved.

**Not an engine playthrough.** Native terrain/pathfinding, reinforcement entry and actual victory/campaign retry still require manual testing. No blanket runtime-pass claim is made.

Installed SHA256: `e32830b9dac59f874d93860f46005a81dcd657c2eb38b8c0a6e5da4192f3ebe8`. QA remains `c34a37323e2b6c5ce9d92c528ecb70a2b51499a6ebc286035d535ab823cdcfa8`, enabled above the release. Launcher, save files, DB records, enemy budgets and rewards were not changed. Workshop not updated.

Reports, snapshots, negative controls and backup: `build/v74-live-qa/quest-battle-logic-audit/`.

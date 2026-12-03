# Late quest battle loader repair

User report: A Night Without Moonlight remains unfinished after visible opponents are killed.

Runtime evidence from `script_log_031226_0308.txt` shows the correct battle entrypoint and Deployed phase, with 25 initial enemy units including commander and an eight-unit reinforcement group. It contains no generated-battle/controller startup or objective messages. This supports the diagnosis that the late-battle controller was not started, leaving hidden reserves outstanding.

The old wrapper called `bm:load_script` for shared code. CA's battle_manager library does not provide that helper; unknown methods forward to the native battle object. The previous test supplied an invented mock implementation, hiding the defect. The repair embeds the shared controller directly in each of the eight entrypoints, following library initialization and scenario configuration. It also places configuration after initialization so it cannot be reset while libraries load.

Validation removes the invented mock, requires the old wrapper to fail as a negative control, and executes each exact new entrypoint with CA's generated battle library and simulated engine units. All eight pass objective capture, reinforcement release/deployment, support and victory-proof scenarios; the command-line defeat scenario also passes. Lua syntax and unchanged scenario configurations are checked.

Installed locally with the game closed. Nine script payloads changed and 4,499 payloads preserved. No DB, map, army, enemy budget, capture rule or reward edits. QA, faction/lord names, selection guards and saves remain intact. No game launch or Workshop update.

**Engine retest pending.** Restart and replay the battle. Check that objectives/pings appear and the reserve arrives. Capture both outer positions, occupy the centre and defeat every column. New logs must include `[MC_LATE_BOOT]` and `[MC_LATE_BATTLE]`, including `releases reserve1` and `objectives met`. If any stage stalls, inspect that log instead of treating fixtures as proof of runtime success.

Installed SHA256: `b4b11a136851ff3edcf03b9f7a42a638ab41101cd9838ed90be4f01a12bed7bd`. Reports, excerpt and backup: `build/v74-live-qa/late-battle-loader-fix/`.

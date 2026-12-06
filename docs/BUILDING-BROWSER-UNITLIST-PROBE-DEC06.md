# BROWSER-CARD-001 — Building Browser unit-list probe (R7, 2026-12-06)

## Why

The Building Browser shows no unit cards for the Aulorian private buildings
(`mc_arb_*`, `mc_agb_*`), while heroes appear. Static data matches the base
game (see the BROWSER-CARD-001 entries in `AULORIAN_BUG_STATUS.txt`), so the
next step is to see what the engine itself returns at runtime.

## What changed in the pack

One payload changed in `mc_agents_of_the_moon_v74_lore_flag.pack` (same
filename, same load order):

`script/campaign/mod/zzzzzzzzzzzzzzzzzzzzzz_mc_qa_runtime_state.lua`

- **Removed:** the D5/D6 diagnostics. These wrapped every listener, called
  `AddScriptEventReporter` on browser nodes and hooked hover events. They
  might have interfered with native tooltips. A copy is kept at
  `build/browser-unitlist-probe-dec06/removed-d5-d6-runtime-v6.lua`.
- **Kept:** the CAM-001 guard. The rule that `CharacterSelected`/`UnitCreated`
  without a real `Pointer<EVENT>` context are dropped is unchanged. The
  `is_uicomponent` fix is also kept.
- **Kept off:** `core.mc_fleet_tab_trace`, so Fleet tab trace logging stays off.
- **Added:** a read-only probe. It does not construct, recruit, select,
  register UI reporters or change any context. It runs when the Building
  Browser opens, at most 3 times per game session. It writes lines tagged
  `[MC_BROWSER_PROBE]` to script_log:
  - `BEGIN`: the local faction and the campaign.
  - `SCOPE`: whether `Buildings.StoredSettlementOrCharacter` and
    `PlayersFaction` resolve from script.
  - `RECORD`: for the private Training Camp, Gunners and Long Vi levels, and
    the base-game levels they were copied from, the record key and
    `UnitList(...).Size` read through `common.get_context_value`.
  - `UNITREC`: whether the clone unit records and the base-game unit records
    resolve (Name, CategoryName).
  - `BUILDING`: every building the browser binds, with `UnitList(...).Size`
    read through the bound context object (the same expression the native
    UI uses).
  - `UNITLIST`/`CARD`: the actual `unit_list` components and the unit-card
    records under them.
  - `END`: totals, including the empty `unit_list` count and whether the
    25,000-node scan cap was hit.

## What the watcher does with it

`tools/AulorianWatcher.Core.psm1` now collects every `[MC_BROWSER_PROBE]`
line:

- Each probe run, from `BEGIN` to `END`, becomes ONE record of kind
  `BROWSER_PROBE` in `AULORIAN_BUG_STATUS.txt`, containing all the result
  lines, plus a log snapshot under `reports/auto-bugs`.
- If the game closes or the watcher stops before `END`, the partial result is
  still written and marked as possibly incomplete.
- Probe lines never count as Lua errors.
- There are at most 6 probe records per watcher run.

## Steps on the test machine

1. Make sure the test machine has this pack. Check its SHA256 against
   `src/campaign/active-project-pack.json`. The Workshop copy is the OLD pack
   until it is uploaded again.
2. Make sure it has the updated watcher. Pull the Git changes to
   `tools/AulorianWatcher.Core.psm1`.
3. Run `Start-Aulorian-Test.cmd` BEFORE starting the game.
4. Load a Moon (Agents of the Moon) campaign. Select Long Vi and open the
   Building Browser. Wait 2 seconds, close it, then open it once more.
5. Optional: repeat as Compact.
6. Exit the game normally. The watcher appends the `BROWSER_PROBE` records to
   `AULORIAN_BUG_STATUS.txt`.
7. Commit or push that file (plus `reports/auto-bugs` if needed) back.

## How to read the result

- If `BUILDING key=mc_arb_... unitlist_size=0` while the base-game level in
  `RECORD` returns a positive size, the engine filters the private level itself.
- If both are 0 for Moon, the filter is on the unit/faction side. Compare the
  `UNITREC` lines.
- If `RECORD ... units=ERR:` appears, `Buildings` does not resolve outside the
  browser UI. That is expected, so use the `BUILDING` lines instead.
- If there are no `UNITLIST` lines, the cards may live in a separate tooltip
  panel. That is still useful evidence.

None of this has been verified in the engine. The Lua 5.1 fixture
(`tools/tests/aulorian-qa-runtime-r7-browser-probe.lua`) and the 36 PS5.1
watcher checks run offline only.

---
layout: default
title: Tests
permalink: /tests/
---

# Tests

DCSExt is tested in two layers: busted unit tests that run in CI, and a DCS
in-game integration suite that exercises the live scripting environment
(timers, units, RPC, UI) — things unit tests cannot reach. The integration
suite writes its results to a dedicated log file, which is read by hand
rather than by CI.

## Unit tests

Run the whole suite with:

```bash
make tests
```

The CI gate is `make check`, which runs the luacheck lint, the unit tests,
the generated documentation build, and a shadowed-global scan.

To work on a single test file:

```bash
(cd tests && busted test_007_vector.lua)
```

To filter by test name:

```bash
(cd tests && busted -t <name>)
```

Test configuration lives in `tests/.busted`. DCS globals are stubbed by
`api/dcs-world-api.lua`, test files are named `test_NNN_<topic>.lua`, and
benchmark files named `bench_*.lua` run with `make bench` (or
`make bench-full` for the full set).

## Integration suite (in-game)

### What it does

The suite runner, `tests/integrations/runner.lua`, auto-loads the suite's
test modules — command, events, rpc, timer, life, ui, spawn, weapon, and
bundle — roughly five seconds after mission start, through the shared
harness class `dcsext.debug.ITHarness`. About ten seconds after the last
module finishes, the runner logs a final summary.

### Installing

```bash
make itests PREFIX="<SAVED_GAMES>/DCS"
```

This installs the full mod (the source tree to `Scripts/`,
`loadplugins.lua`, and the `Config/missionplugins.cfg` template), the
single-file mission bundle `Scripts/dcsext-mission.lua`, and the suite
itself at `Scripts/integrations/`.

### Loading in a mission

1. Hook the mission environment with the `MissionScripting.lua` one-liner
   described in [Modifying `MissionScripting.lua`](https://jtoppins.github.io/lua-libs/#modifying-missionscriptinglua).
   The hook runs `loadplugins.lua`, which loads the DCSExt library itself
   from the source tree.

2. List only the suite runner in
   `<SAVED_GAMES>/DCS/Config/missionplugins.cfg`:

   ```lua
   plugins = {
       "integrations.runner",
   }
   ```

   No library entry is needed there; extra `dcsext`/`dcsext-mission`
   entries are redundant (duplicate loads are skipped safely by the
   library).

3. Launch any mission.

### Results

Results are written to `<SAVED_GAMES>/DCS/Logs/DCSEXT-IT.log`.

The parser contract uses a marker prefix; `<PREFIX>` is the harness
marker, default `DCSEXT_IT`:

- per check: `<PREFIX>_RESULT: PASS|FAIL <name>[ - <detail>]`
- final summary: `<PREFIX>_SUMMARY: passed=N failed=N total=M`

### Custom harness identities

Other consumers can construct their own harness instance instead of
reusing the suite's:

```lua
local ITHarness = dcsext.debug.ITHarness
local T = ITHarness("DCT_IT", "DCT-IT", "DCT_IT")
```

All constructor arguments (name, logfile, marker) are optional; the
defaults are `DCSEXT_IT` / `DCSEXT-IT` / `DCSEXT_IT`, preserving the
suite's own behavior. Methods are called with colons: `T:pass`, `T:fail`,
`T:run`, `T:check`, `T:schedule`, `T:after`, and `T:finish`. Results then
land in the consumer's own log file under the consumer's prefix. See
`dcsext.debug.ITHarness` in the generated API Reference collection for
the full method documentation.

### Loading without the MissionScripting hook

A `DO SCRIPT FILE` trigger pointing at `dcsext-mission.lua` loads the
library only; the suite runner cannot run there because the sanitized
mission environment has no `require`. Loading the bundle when the
library is already present is a harmless no-op.

`env.terrain` is omitted by the standalone bundle but present when the
source tree loads through the MissionScripting hook, and the suite's
terrain check accepts either.

### Upgrading from older installs

Installs made before the library promotion may still contain an inert
`Scripts/integrations/harness.lua`. Delete it by hand — the runner no
longer loads it.

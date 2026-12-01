# aoc_2026

A minimal Advent of Code 2026 project in Gleam.

## Getting started

On CachyOS/Arch Linux, run:

```sh
./prime.sh
```

This installs missing Gleam, Erlang/OTP, and Rebar3 tools using `pacman`
(prompting for sudo when necessary), downloads project dependencies, and builds
the project. It can be rerun and works from any directory.

On other Linux distributions, install
[Gleam](https://gleam.run/getting-started/installing/) 1.19 or newer, Erlang/OTP,
and Rebar3 first, then run `./prime.sh`.

On Windows, run from PowerShell:

```powershell
.\prime.ps1
```

The script installs missing tools with [Scoop](https://scoop.sh/), installing
Scoop for the current user if needed, then downloads dependencies and builds.
It installs Git if needed for Scoop updates, updates Scoop's package metadata
when tools are missing, and can be rerun from any directory. Scoop requires
PowerShell 5 or newer and an execution policy that permits scripts. If needed,
start it with `powershell -ExecutionPolicy Bypass -File .\prime.ps1`. Use a
non-administrator PowerShell when installing Scoop.

Run these commands from the project root:

```sh
gleam run -- 1       # Run Day 1
gleam test           # Run all tests
gleam format --check
gleam build
```

Gleam downloads dependencies automatically on the first build or test.
Running without a day, with an unsupported day, or with extra arguments prints
a usage message.

## Layout

```text
src/
  aoc_2026.gleam         # CLI entry point and day dispatch
  common/input.gleam     # Input reading; add shared helpers here
  day_01/
    input.txt           # Replace with your downloaded Day 1 input
    solution.gleam      # Pure solve(input) returning both answers as strings
test/
  aoc_2026_test.gleam    # Standard gleeunit runner and dispatch tests
  common/input_test.gleam
  day_01/solution_test.gleam
```

Tests use the standard Gleam `test/` layout, mirroring the production modules.
Public test functions end in `_test` and are discovered by `gleam test`.
For TDD, put sample inputs directly in your tests and call `solution.solve`
without file I/O. Day 1 currently returns `TODO` for both parts; replace its
placeholder test and implementation once the puzzle is available.

## Adding a day

1. Create `src/day_02/solution.gleam` and `src/day_02/input.txt`.
2. Add tests in `test/day_02/solution_test.gleam`.
3. Import the solution in `src/aoc_2026.gleam`, add a `["2"]` dispatch arm
   following Day 1, and update the available-days message.
4. Run `gleam test`, then `gleam run -- 2`.

Keep reusable parsing or other helpers under `src/common/`, with corresponding
tests under `test/common/`.

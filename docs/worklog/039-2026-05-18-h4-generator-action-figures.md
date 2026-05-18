# 2026-05-18 H4 Generator Action Figures

Bead: `thompson-group-yx3.5`.

## Scope

Added deterministic before/after TikZ panels for the sourced q=4 H4
generators `S = [0 -1; 1 0]` and `T = [1 sqrt2; 0 1]`. The work stayed
inside the H4 tessellation display convention and did not assert a `PPH4`
theorem.

## Source Decisions

- Reused the q=4 Hecke/Farey tessellation display from report shard 35.
- Used the H4 generator conventions from report shard 33 and the exact
  fixtures from report shard 34.
- Computed image vertices exactly over `Q(sqrt2)` before sampling the
  Short-Walker `psi_4` disk coordinates.

## Changes

- Added `scripts/generate_h4_generator_actions.jl`.
- Added `report/figures/h4-generator-actions.tikz`.
- Added `test/h4_generator_actions_tikz_test.jl` and included it in
  `test/runtests.jl`.
- Added `report/36-h4-generator-action-figures.tex` and included it from
  `report.tex`.
- Updated `scripts/check_all.sh` to reproduce and diff the new TikZ asset.

## Validation

- Red check first failed on the missing generator-action script.
- Targeted smoke test passed:
  `julia --project=. -e 'include("test/h4_generator_actions_tikz_test.jl")'`.
- Full local gate passed: `scripts/check_all.sh`.

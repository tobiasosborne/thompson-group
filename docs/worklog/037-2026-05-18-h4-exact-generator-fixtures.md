# 2026-05-18 H4 Exact Generator Fixtures

Bead: `thompson-group-yx3.3`.

## Scope

Implemented a small exact Julia fixture layer for the q=4 Hecke group `H4`.
No tessellation plotting, path enumeration, or `PPH4` theorem was added.

## Changes

- Added `src/h4_hecke.jl` with `h4_domain()`, raw generator matrices, exact
  `PSL2Element` constructors, `h4_generators()`, and `h4_rho() = h4_T()*h4_S()`.
- Exported the H4 helpers from `src/ThompsonGroup.jl`.
- Added `test/h4_hecke_fixtures_test.jl` and included it from
  `test/runtests.jl`.
- Added `report/34-h4-exact-generator-fixtures.tex` and included it from
  `report.tex`.

## Validation

- Red check before implementation:
  `julia --project=. -e 'include("test/h4_hecke_fixtures_test.jl")'`
  failed on missing `h4_domain`.
- After implementation, the same targeted command passed:
  22 assertions across exact generator and projective-action testsets.
- `julia --project=. -e 'using Pkg; Pkg.test()'` passed.
- `scripts/check_all.sh` passed, including line-count, ASCII, Julia tests,
  and report build.

## Next

Use these fixtures as the input layer for tessellation numerics and TikZ
generation in the next beads.

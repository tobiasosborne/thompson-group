# Qsqrt2 PSL2 Fixtures

Bead: `thompson-group-87x.5`

## Scope

Implemented determinant-one PSL2 fixtures over the explicit `Zsqrt2`
coefficient order as focused tests. No Beads commands were run or mutated in
this subtask.

## Work

- Added `test/q_sqrt2_psl2_fixtures_test.jl`.
- Added `docs/design/016-q-sqrt2-psl2-fixtures.md`.
- Added `report/23-q-sqrt2-psl2-fixtures.tex`.
- Updated `test/runtests.jl`, `report.tex`, and the design/worklog/handoff
  indexes.

## Checks

The fixtures use `alpha = 1 + sqrt2` and check translations, lower shears,
their product, inverses, center normalization, fraction-entry rejection, and
projective action on affine points and infinity.

## Validation

- `scripts/check_all.sh` passed.
- This covered line counts, ASCII scan, Julia tests, and report build.

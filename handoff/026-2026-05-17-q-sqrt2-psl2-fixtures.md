# Qsqrt2 PSL2 Fixtures

Bead: `thompson-group-87x.5`

## Summary

Added test-scoped PSL2 fixtures over `Zsqrt2`, using
`alpha = 1 + sqrt2`. The checked matrices are the upper translation, lower
shear, and their product under the project convention that `left * right`
acts as `left` after `right`.

## Files

- `test/q_sqrt2_psl2_fixtures_test.jl`
- `docs/design/016-q-sqrt2-psl2-fixtures.md`
- `report/23-q-sqrt2-psl2-fixtures.tex`

## Validation

- `scripts/check_all.sh` passed.
- The report PDF was rebuilt at `build/report/report.pdf`.

## Residual Risk

This bead does not implement piecewise maps and does not define a canonical
algebraic breakpoint set. The test domain uses an empty explicit breakpoint
policy only to satisfy the `NumberFieldDomain` constructor contract.

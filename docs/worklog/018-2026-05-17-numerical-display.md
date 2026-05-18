# 2026-05-17 Numerical Display Layer

Bead: `thompson-group-pnk.13`

## Work Done

- Added `src/numerical_display.jl`.
- Added `test/numerical_display_test.jl`.
- Added design, report, and handoff shards.
- Updated `CONVENTIONS.md` and `GLOSSARY.md`.

## Design Decisions

- Numerical conversion accepts an explicit embedding function.
- Numerical values are only generated from already-validated exact objects.
- `NumericalPiecewiseData` packages source breakpoints, image breakpoints, and
  piece matrices for plotting/debugging.

## Validation

- `scripts/check_all.sh` passed.
- Julia tests included numerical display conversion and a collapsing embedding
  guardrail.

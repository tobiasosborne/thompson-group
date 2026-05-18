# 2026-05-18 Qsqrt5 Second Backend

Bead: `thompson-group-6gp.4`.

## Scope

Added a second exact quadratic-field backend using
`K = Q(sqrt(5))` and the ring-of-integers basis `1, phi`, where
`phi = (1 + sqrt(5))/2`.

## Source

Milne's archived quadratic ring-of-integers example covers square-free
`m congruent 1 mod 4`, giving the integral basis
`1, (1 + sqrt(m))/2`.

Sources:

- `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
  Example 2.41.
- `report/26-algebraic-number-ground-truth-ok.tex`.

## Changes

- Added `Qsqrt5Backend`, `Qsqrt5Integer`, `Qsqrt5Element`, `zsqrt5`, and
  `qsqrt5`.
- Added exact arithmetic in the `(1, phi)` basis with `phi^2 = phi + 1`.
- Added `PositiveSqrt5Order`, using exact sign comparisons through
  `2(a + b*phi) = (2a + b) + b*sqrt5`.
- Added `ExplicitQsqrt5Breakpoints` as a finite whitelist policy.
- Added focused arithmetic, order, breakpoint, and PSL2 contract tests.
- Added glossary, convention, design, report, worklog, and handoff updates.
- Parent review removed accidental dependence on private `Qsqrt2` helper
  functions by giving `Qsqrt5` local scalar-coercion and rational-sign
  helpers.

## Validation

Focused Qsqrt5 tests passed:

```text
julia --project=. -e 'using Test; include("test/q_sqrt5_domain_test.jl"); include("test/q_sqrt5_order_test.jl"); include("test/q_sqrt5_breakpoints_test.jl"); include("test/q_sqrt5_psl2_fixtures_test.jl")'
```

Final all-up validation is recorded in the handoff after
`scripts/check_all.sh`.

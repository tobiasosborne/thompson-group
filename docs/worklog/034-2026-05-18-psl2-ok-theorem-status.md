# 2026-05-18 PSL2 OK Theorem Status

Bead: `thompson-group-2ho`.

## Scope

Wrote the endpoint synthesis for the completed `PSL_2(O_K)` exact-action
track.  No new mathematical claims were added beyond the existing proof
contract, report shards, and checked backend tests.

## Changes

- Added `notes/006-psl2-ok-theorem-status.md`.
- Added `report/31-psl2-ok-theorem-status.tex` and included it from
  `report.tex`.
- Updated `docs/worklog/README.md` and `handoff/README.md`.
- Updated `RESEARCH_NOTES.md` to point to the endpoint synthesis.

## Synthesis

The exact-action result is conditional: any compliant `NumberFieldDomain`
backend gives exact determinant-one homogeneous projective action over
`P^1(K)` through the generic `ProjectivePoint`/`PSL2Element` contract.

The computational validation covers two concrete exact backends:

- `Qsqrt2`, via the generic contract fixtures.
- `Qsqrt5`, via the second-backend fixtures and breakpoint/order checks.

The track still does not prove a general `PPSL(2,O_K)` or Thompson-like
theorem.  Breakpoint policy, topology/circle model, embedding policy, and
finite combinatorics remain unresolved.

## Validation

All-up validation is recorded in
`handoff/034-2026-05-18-psl2-ok-theorem-status.md`.

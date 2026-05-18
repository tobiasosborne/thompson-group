# 2026-05-17 Qsqrt2 Explicit Breakpoints

Bead: `thompson-group-87x.4`

## Changes

- Added `ExplicitQsqrt2Breakpoints` as a finite explicit breakpoint policy for
  the `Qsqrt2` guiding example.
- Implemented exact normalization and exact finite membership for domains with
  `Qsqrt2Backend`, `PositiveSqrt2Order`, and this explicit policy.
- Kept unsupported order policies as interface errors.
- Added focused tests for membership, equivalent representatives, cyclic
  partition construction, rejection of missing breakpoints, and invalid policy
  points.
- Updated glossary, conventions, design, report, and handoff shards.

## Validation

- `scripts/check_all.sh` passed.
- The Julia tests covered exact membership, equivalent representatives,
  cyclic partition construction, missing-breakpoint rejection, invalid policy
  points, and unsupported order-policy behavior.

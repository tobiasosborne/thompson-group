# 2026-05-17 Qsqrt2 Explicit Breakpoints

Bead: `thompson-group-87x.4`

## Summary

Added `ExplicitQsqrt2Breakpoints`, a finite whitelist policy for selected
projective points over `Qsqrt2`. The implementation normalizes raw coordinate
pairs and `ProjectivePoint` values exactly, de-duplicates equivalent points,
and implements `is_breakpoint` only for the explicit positive embedding order.

## Residual Risk

This is an experimental finite policy, not a sourced canonical
algebraic-integer breakpoint set. It enables selected cyclic partitions for
the guiding example while leaving the general mathematical choice open.

## Validation

- `scripts/check_all.sh` passed.

# Qsqrt2 Piecewise Projective Map Fixture

Bead: `thompson-group-87x.6`

## Purpose

The first algebraic-number-field smoke test should use the existing
`CyclicPartition` and `PiecewiseProjectiveMap` machinery directly over the
`Qsqrt2` domain. The fixture is deliberately modest: it checks exact
continuity, image cyclic order, breakpoint membership, refinement, and
coalescing without claiming a canonical algebraic breakpoint set.

## Fixture

Use `PositiveSqrt2Order` and `ExplicitQsqrt2Breakpoints`. The source
partition is

```text
0 < 1 < sqrt2 < infty
```

and every interval carries the same determinant-one translation

```text
[ 1  1 + sqrt2 ]
[ 0      1     ] .
```

The image breakpoints are

```text
1 + sqrt2 < 2 + sqrt2 < 1 + 2 sqrt2 < infty .
```

The finite breakpoint policy also whitelists the preimages used to verify
refinement and identity composition:

```text
-1 - sqrt2, -sqrt2, -1.
```

## Checks

The test shard `test/q_sqrt2_piecewise_map_test.jl` asserts that:

- the constructor accepts the translated multi-interval global map;
- the source and image partitions are the expected exact Qsqrt2 points;
- finite points and `infty` are mapped exactly;
- replacing one piece by the identity creates a discontinuity and throws;
- refinement by a whitelisted preimage preserves the represented map;
- left and right composition with an identity piecewise map preserve the map;
- refinement by a non-whitelisted point still fails.

## Guardrail

This is a computational fixture, not a theorem about `PPSL(2,O_K)`.
The breakpoint policy remains a finite explicit whitelist. Any future
closed-under-composition policy needs a separate sourced or locally proved
mathematical argument.

Identity composition was enabled in bead `thompson-group-87x.7` after the
generic group-operation helpers were adjusted to avoid tuple-heavy inference
inside the hot path. See `docs/design/018-q-sqrt2-compose-specialization.md`.

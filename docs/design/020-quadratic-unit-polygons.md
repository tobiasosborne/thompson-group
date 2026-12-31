# Quadratic Unit Polygons

Bead: `thompson-group-1m8`.

## Purpose

`ThompsonGroup.QuadraticUnitPolygons` is a small exact module for finite
certificates about unimodular polygons over the ring of integers of a real
quadratic field. It supports `notes/007-unimodular-subdivision-status.md` and
`notes/008-unimodular-subdivision-derivations.md`. It is deliberately
independent of the `DomainPolicy` / `PSL2Element` layers: it needs any
squarefree `D`, unit determinants of either sign, and no breakpoint policy.

It does not define a group, a breakpoint set, or a piecewise map.

## Files

- `src/quadratic_unit_polygons.jl`: `QuadInt{D}` arithmetic, exact sign,
  fundamental unit, orientation, and `unimodular_triangulations`.
- `src/quadratic_unit_enumeration.jl`: sampled rooted unit-mediant polygons
  and shortest positive-unit relations.
- `src/quadratic_unit_reachability.jl`: unit-subtractive Euclid search.
- `test/quadratic_unit_polygons_test.jl`: the certificates.

## Ground Truth

- Integral basis `(1, w)`, `w = sqrt D` or `(1 + sqrt D)/2`:
  `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
  Example 2.41.
- Unit group `+- e^Z` of a real quadratic field: the same source, Theorem 5.1
  and Example 5.3.
- Everything else is the local derivation in `notes/008`.

## Exactness Contract

- Elements are pairs of `Int128` with overflow-checked `+`, `-`, `*`; an
  overflow throws instead of wrapping.
- `qsign` decides the sign of `A + B sqrt D` by comparing `A^2` with `D B^2`.
- `orientation(a, b, c)` is the sign of `det(a,b) det(b,c) det(c,a)`, which is
  independent of lifts; `+1` means increasing cyclic order.
- `unimodular_triangulations` returns every triangulation, so "exactly two
  triangulations" is a checked statement about the given polygon.
- `euclid_reachability` certifies only positive answers: a reached pair has a
  chain inside the window. Unreachability is proved by the invariants in
  `notes/008`, Section 6, never by this search.

## Validation

`test/quadratic_unit_polygons_test.jl` asserts fundamental units for
`D = 2, 3, 5, 6, 7, 13, 17, 29, 53`, relation lengths `t + 1`, the hexagon,
both decagons, the 12-gon and its order-3 symmetry, two common-refinement
chains, sampled rigidity, and reachability windows.

Mutation check (2026-12-31): replacing `is_unit` by `abs(qnorm(x)) <= 2`
makes the hexagon, chain, and sampled-rigidity test sets fail; the original
was restored.

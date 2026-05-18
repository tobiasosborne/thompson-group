# Qsqrt2 Compose Specialization

Bead: `thompson-group-87x.7`

## Diagnosis

The omitted Qsqrt2 identity-composition assertion was not blocked by a
mathematical discontinuity in the map. A fresh process reached the generic
`compose` path, but the first `compose(fixture.map, identity_map)` call spent
about 26 seconds compiling before returning.

The hot path was the combination of deeply parameterized Qsqrt2 partition and
piece tuple types with `ntuple` construction in generic group operations. The
same pattern also affected equality and refinement checks because they build
piece tuples over common refinements.

## Change

`src/piecewise_group_operations.jl` now uses runtime vectors inside the
generic refinement, coalescing, inverse, equality, and composition helpers.
Those vectors are converted to tuples only at the existing
`PiecewiseProjectiveMap` constructor boundary. The generic helpers also use
`Base.@nospecialize` on map and partition arguments so Julia does not infer
through the full Qsqrt2 fixture type on every helper.

This is an implementation-performance change only. The external map
semantics, exact arithmetic, continuity validation, and endpoint convention
are unchanged.

## Executable Check

`test/q_sqrt2_piecewise_map_test.jl` now includes both identity laws for the
translation fixture:

```text
fixture.map * identity_map == fixture.map
identity_map * fixture.map == fixture.map
```

The explicit finite breakpoint policy was extended by `-sqrt2` and `-1`.
Together with the existing `-1 - sqrt2`, these are exactly the additional
preimages needed when the identity map is composed after the translation.

## Residual Risk

The first Qsqrt2 piecewise-map test shard still has visible Julia compilation
cost: the all-up gate reported roughly 16 seconds for the identity-composition
test set. This is acceptable for the current local CI gate but should be
revisited if the fixture grows or if closure tests over many pieces are added.

The test proves only the identity law for this selected finite whitelist. It
does not prove a canonical closed breakpoint policy for `PPSL(2,O_K)`.

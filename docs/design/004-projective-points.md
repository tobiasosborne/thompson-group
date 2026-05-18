# Projective Points

Bead: `thompson-group-pnk.6`

## Purpose

`ProjectivePoint` is the first geometric layer above `DomainPolicy`.
It represents a point of `RP^1` as a nonzero homogeneous pair `(x:y)`.
For the base `ZZDomain`, finite points are rational points and infinity is
the class `(1:0)`.

## Domain Contract

Construction calls `normalize_projective_pair(domain, x, y)` immediately.
The returned coordinates are stored, so integer inputs in `ZZDomain` become
`Rational{BigInt}` projective coordinates.

Equality remains projective rather than tuple equality:

```text
(x1:y1) = (x2:y2) iff x1*y2 = x2*y1
```

The equality test is routed through `exact_equal`, so future domains can
replace bare `==` when algebraic-number equality needs a canonical backend.

## API

- `ProjectivePoint(domain, x, y)` constructs a checked point.
- `ProjectivePoint(domain, (x, y))` accepts a coordinate tuple.
- `projective_coordinates(point)` returns the stored homogeneous pair.
- `normalized_coordinates(point)` reruns domain normalization.
- `affine_point(domain, value)` constructs `(value:1)`.
- `infinity_point(domain)` constructs the normalized infinity point.
- `is_infinity(point)` detects the class with second coordinate zero.
- `affine_coordinate(point)` returns the finite affine coordinate.

## Number-Field Constraint

No ordering, embedding, or breakpoint set is chosen here. Ordering delegates
to `compare_projective_pairs`, which remains part of the active domain policy.

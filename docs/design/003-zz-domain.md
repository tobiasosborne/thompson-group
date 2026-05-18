# 003 - ZZDomain

Bead: `thompson-group-pnk.5`.

## Purpose

Implement the production exact domain for the base `PPSL_2(Z)` case.

## Representation

`ZZDomain` uses:

- `BigInt` for matrix coefficients;
- `Rational{BigInt}` for affine projective coordinates;
- homogeneous pairs `(x, y)` for projective points until `ProjectivePoint`
  lands in a later bead;
- four-tuples `(a, b, c, d)` for `2 x 2` matrices until `PSL2Element` lands.

## Semantics

- Determinants are exact.
- Matrix inverses are accepted only when determinant is exactly `1`.
- `normalize_psl2_matrix` coerces entries to `BigInt`, checks determinant
  one, and orients the sign by making the first nonzero entry positive.
- Projective pairs normalize finite points to `(x/y, 1)` and all infinities to
  `(1, 0)`.
- Matrix center equivalence identifies `M` with `-M`.
- Projective comparison uses rational order with infinity placed last.
- Breakpoint membership is exactly membership in `Q union {infty}` for the
  current tuple representation.

Sources:

- `PZ = Q union {infty}` source:
  `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
  Definition 4.2.
- `PSL_2(Z)` modulo sign source:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1`.

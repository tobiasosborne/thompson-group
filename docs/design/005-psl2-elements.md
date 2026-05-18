# PSL2 Elements

Bead: `thompson-group-pnk.7`

## Purpose

`PSL2Element` represents exact determinant-one projective matrix classes over
the active domain. It is the matrix layer needed before cyclic partitions and
piecewise projective maps.

## Matrix Convention

The stored matrix is

```text
[ a  b ]
[ c  d ]
```

and acts on homogeneous projective points by

```text
(x:y) -> (a*x + b*y : c*x + d*y).
```

For affine `t = x/y`, this is `(a*t+b)/(c*t+d)`, matching
`CONVENTIONS.md`.

## Center Normalization

The constructor calls `normalize_psl2_matrix(domain, matrix)`. For
`ZZDomain`, this checks determinant one, coerces entries to `BigInt`, and
chooses the sign whose first nonzero entry is positive. Hence a matrix and
its negative have the same stored representative, equality, and hash.

## Composition

`left * right` is matrix multiplication and therefore means `left` after
`right` as a function on `RP^1`. This follows the project convention for
composition order.

## Source-Backed Generators

The tests use Fossas's matrices

```text
a = [ 0 -1 ; 1 0 ]
b = [ 0 -1 ; 1 1 ]
```

with projective relations `a^2 = 1` and `b^3 = 1`.

Source: `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1`.

# Qsqrt5 Second Backend

Bead: `thompson-group-6gp.4`.

## Purpose

`Qsqrt5` is a second exact quadratic-field backend for the generic
`NumberFieldDomain`, `ProjectivePoint`, and `PSL2Element` contract. It tests
the same exact action layer as `Qsqrt2`, but with the ring-of-integers basis
`(1, phi)` rather than `(1, sqrt2)`.

This is a backend and fixture exercise only. It does not define a canonical
breakpoint set, topology, circle model, piecewise group, or new theorem about
`PPSL(2,O_K)`.

## Ground Truth

Milne's quadratic-field example says that for square-free `m congruent 1 mod
4`, the element `(1 + sqrt(m))/2` gives the integral basis
`1, (1 + sqrt(m))/2`.

For `m = 5`, this grounds the local convention
`phi = (1 + sqrt(5))/2`, `O_{Q(sqrt5)} = Z[phi]`, and the basis `(1, phi)`.

Sources: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Example 2.41; `report/26-algebraic-number-ground-truth-ok.tex`.

## Arithmetic

Use exact coefficient types:

- `Qsqrt5Integer`, representing `a + b*phi` with `a,b::BigInt`.
- `Qsqrt5Element`, representing `a + b*phi` with
  `a,b::Rational{BigInt}`.

The defining relation is:

```text
phi^2 = phi + 1
```

Thus:

```text
(a,b) * (c,d) = (a*c + b*d, a*d + b*c + b*d)
conj(a,b) = (a+b, -b)
norm(a,b) = a^2 + a*b - b^2
inv(a,b) = (a+b, -b) / norm(a,b)
```

Matrix coefficients remain integral in `Z[phi]`; projective coordinates are
normalized into `Q(phi)`.

## Policies

`PositiveSqrt5Order` is an explicit real-embedding order policy. It compares
`a + b*phi` without floats by doubling:

```text
2(a + b*phi) = (2a + b) + b*sqrt5
```

The sign of `A + B*sqrt5` is decided by rational signs and by comparing
`A^2` with `5B^2` when signs differ.

`ExplicitQsqrt5Breakpoints` is a finite whitelist policy, parallel to
`ExplicitQsqrt2Breakpoints`. It stores normalized homogeneous projective
points supplied by the caller. No canonical breakpoint set is claimed.

## Validation

The test shards `test/q_sqrt5_domain_test.jl`,
`test/q_sqrt5_order_test.jl`, `test/q_sqrt5_breakpoints_test.jl`, and
`test/q_sqrt5_psl2_fixtures_test.jl` check exact arithmetic, sign
comparison, explicit breakpoint membership, determinant-one rejection,
center normalization, inverse/product laws, and projective action
compatibility.

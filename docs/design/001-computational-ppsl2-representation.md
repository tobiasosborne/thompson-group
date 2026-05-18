# 001 - Computational PPSL2 Representation

Bead: `thompson-group-pnk.1`.

## Purpose

Design a computational representation of `PPSL_2(Z)` that can later be
extended to piecewise projective maps over algebraic number fields without
rewriting the core representation.

## Ground Rules

- Equality, determinant checks, continuity, and group laws are exact.
- Numerical evaluation is only for display, plotting, debugging, or a declared
  real embedding order policy.
- The base case is `PPSL_2(Z)` acting on `RP^1`.
- The future number-field case must supply an explicit coefficient domain,
  order/embedding policy, and breakpoint policy.

Sources:

- Projective action convention:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:55`.
- `PPSL_2(Z) ~= T` source chain:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:79`.
- Base breakpoints `PZ = Q union {infty}`:
  `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`,
  Definition 4.2.
- Generalization caution:
  `notes/001-psl2z-thompson-ground-truth.md`.

## Core Layers

The representation is layered:

```text
DomainPolicy
  -> ProjectivePoint
  -> PSL2Element
  -> CyclicPartition
  -> PiecewiseProjectiveMap
```

Each layer must be parametric in a domain policy rather than hard-coded to
`Z` or `Q`.

## Domain Policy

`DomainPolicy` owns the arithmetic and order semantics needed by the higher
layers.

Required operations:

- coefficient ring and fraction field constructors;
- exact zero, one, equality, and unit tests;
- determinant and inverse for admissible `2 x 2` matrices;
- projective point normalization;
- matrix equivalence modulo the projective center;
- order comparison for points when the model requires ordered intervals;
- breakpoint membership and validation.

For `ZZDomain`, coefficients are integers, affine projective coordinates lie
in `Q`, the point at infinity is represented separately or as denominator
zero, and ordering is the usual rational order with `infty` handled by the
chosen cyclic convention.

For `NumberFieldDomain`, no default breakpoint set is allowed. The caller must
provide a ring/order of coefficients, a fraction field, an embedding/order
policy when intervals are ordered, and a breakpoint policy.

## Projective Points

`ProjectivePoint{D}` represents a point of `RP^1` as a pair `(x, y)` over the
fraction field of `D`, read as `x/y` when `y != 0` and `infty` when `y = 0`.

Invariants:

- `(x, y)` is not `(0, 0)`;
- equality is cross multiplication, not floating comparison;
- normalization is delegated to the domain policy;
- affine conversion is partial and fails at `infty`.

This matches Fossas's use of fractions `p/q` and the representatives `1/0`
and `-1/0` for the point at infinity in the local source.

## PSL2 Elements

`PSL2Element{D}` represents a projective class of determinant-one `2 x 2`
matrices over the coefficient ring of `D`.

Invariants:

- determinant is exactly one in the domain;
- matrix equality is modulo the projective center;
- application to projective points is exact;
- composition follows the repository convention `(f o g)(x) = f(g(x))`.

For `ZZDomain`, center equivalence is matrix equality up to sign. For future
domains, center equivalence is delegated to `DomainPolicy`.

## Cyclic Partitions

`CyclicPartition{D}` stores a finite cyclic list of breakpoints in the domain's
breakpoint set and enumerates the corresponding intervals of `RP^1`.

Invariants:

- breakpoints are distinct projective points;
- every breakpoint satisfies the active breakpoint policy;
- the cyclic order is valid under the active order policy;
- interval endpoint conventions are explicit and do not affect map values at
  breakpoints because valid piecewise maps are continuous there.

For the base case, the partition policy is `PZ`.

## Piecewise Projective Maps

`PiecewiseProjectiveMap{D}` pairs a cyclic partition with one `PSL2Element{D}`
per interval.

Validation checks:

- piece count equals interval count;
- each piece is valid over the same domain;
- adjacent pieces agree exactly at shared breakpoints;
- image intervals respect the active orientation/order policy;
- adjacent equal pieces are coalesced by reduction.

## Algorithms

Application:

1. Validate or normalize the input projective point.
2. Locate its interval under the active partition.
3. Apply the interval's `PSL2Element`.
4. At breakpoints, use continuity to make the value side-independent.

Composition:

1. For `f o g`, start from the source partition of `g`.
2. On each interval of `g`, pull back every breakpoint of `f` that lies in the
   image interval using the inverse of the active `g` piece.
3. Refine the source partition by these pulled-back breakpoints.
4. On each refined interval, set the matrix to `f_piece * g_piece`.
5. Validate and reduce the result.

Inverse:

1. Map each source interval by its piece to obtain the image partition.
2. Attach inverse matrices to the image intervals.
3. Validate, sort cyclically, and reduce.

Equality:

1. Build a common refinement of both source partitions.
2. Compare the induced `PSL2Element` on each refined interval modulo the
   domain's projective center.

## Test Plan

Base tests must include:

- projective equality and `infty` handling;
- exact action of matrices on finite points and `infty`;
- Fossas generators `a` and `b`, with `a^2 = 1` and `b^3 = 1`;
- rejection of discontinuous piecewise maps;
- identity, inverse, and associativity on small fixtures;
- equality after refinement;
- the Fossas piecewise preimage of the classical `B` generator as a fixture.

Mutation checks should deliberately perturb a determinant, breakpoint, or
continuity condition and confirm that validation fails.

## Number-Field Extension Points

The number-field extension must not change `ProjectivePoint`, `PSL2Element`,
`CyclicPartition`, or `PiecewiseProjectiveMap` APIs. It should add a new domain
policy.

Open decisions for the future domain:

- which ring/order of algebraic integers supplies matrix coefficients;
- whether the action is through one real embedding, multiple embeddings, or a
  different boundary;
- what the breakpoint set is;
- how cyclic order is determined;
- how to handle non-real embeddings, where an `RP^1` interval model is not
  immediately available.

Until these decisions are source-backed, code may expose hooks but must not
claim a mathematical analogue of `PPSL_2(Z)`.

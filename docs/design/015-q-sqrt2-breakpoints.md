# Qsqrt2 Explicit Breakpoint Policy

Bead: `thompson-group-87x.4`

## Purpose

The first `Qsqrt2` breakpoint policy is deliberately finite and explicit. It
exists to let the generic cyclic-partition and piecewise-projective layers run
over selected projective points in `Q(sqrt(2))`.

This is not a canonical algebraic-integer replacement for `PZ`. It is an
experimental admissibility filter chosen by the caller.

## Policy

`ExplicitQsqrt2Breakpoints` stores a tuple of normalized homogeneous
coordinate pairs in the fraction field:

```text
(x, y) -> (x/y, 1) if y != 0
(x, 0) -> (1, 0)
```

The constructor accepts raw coordinate pairs or existing `ProjectivePoint`
values over a `Qsqrt2` domain. Equivalent input points are de-duplicated after
normalization, so `(1,1)` and `(2,2)` describe the same allowed breakpoint.

Membership is exact tuple equality after the same normalization. The method is
implemented only for
`NumberFieldDomain{Qsqrt2Backend,PositiveSqrt2Order,ExplicitQsqrt2Breakpoints}`
so the order/embedding choice remains visible in domains that construct cyclic
partitions.

## Guardrail

The policy is a finite whitelist. It does not assert closure under
`PSL_2(Zsqrt2)`, under a larger algebraic matrix group, or under a sourced
analogue of the rational projective line. Those questions remain separate
mathematical work.

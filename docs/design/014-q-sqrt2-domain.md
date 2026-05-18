# Qsqrt2 Domain Design

Bead: `thompson-group-87x.1`

## Purpose

`Q(sqrt(2))` is the first algebraic-number-field guiding example. The goal is
to exercise the existing exact projective architecture without claiming a
canonical Thompson-like group over algebraic integers.

## Representation

Use two exact coefficient types:

- `Qsqrt2Integer`, representing `a + b*sqrt2` with `a,b::BigInt`.
- `Qsqrt2Element`, representing `a + b*sqrt2` with
  `a,b::Rational{BigInt}`.

Arithmetic is coefficient-wise in the basis `(1, sqrt2)` with `sqrt2^2 = 2`:

```text
(a,b) + (c,d) = (a+c, b+d)
(a,b) * (c,d) = (a*c + 2*b*d, a*d + b*c)
inv(a,b) = (a,-b) / (a^2 - 2*b^2)
```

The implementation will call the integral coefficient ring `Zsqrt2` unless a
separate sourced note proves and names it as the full ring of integers.

## Domain Object

Use the existing `NumberFieldDomain` wrapper with a `Qsqrt2Backend`:

```text
NumberFieldDomain(Qsqrt2Backend();
    order_policy = PositiveSqrt2Order(),
    breakpoint_policy = ExplicitBreakpointPolicy(...))
```

No constructor should select an order or breakpoint policy by default.

## Exact Methods

The Qsqrt2 backend owns these exact `DomainPolicy` methods:

- `coefficient_type`, returning `Qsqrt2Integer`.
- `fraction_type`, returning `Qsqrt2Element`.
- `domain_zero` and `domain_one`.
- `exact_equal`.
- `det2` and `inverse2`.
- `normalize_projective_pair`.
- `normalize_psl2_matrix`.
- `center_equivalent`.

Projective-pair normalization follows the `ZZDomain` pattern: a finite point
is stored as `(x/y, 1)` in the fraction field, and infinity as `(1, 0)`.

## Center Normalization

Matrix entries live in the integral order. Since matrix-center normalization
is only a deterministic representative choice, not an order on the field, use
lexicographic sign in the basis `(1, sqrt2)` for the first nonzero matrix
entry. If that first nonzero entry is lexicographically negative, multiply all
entries by `-1`.

## Deferred Policies

The embedding/order policy owns comparison of projective points. For the first
real embedding, `sqrt2` maps to the positive real square root. The comparison
can be exact by deciding the sign of `a + b*sqrt2` algebraically, not by
floating-point approximation.

The breakpoint policy owns admissibility. The first implementation should use
an explicit finite breakpoint set or another policy that is visibly marked
experimental. This is not the analogue of `PZ` until a mathematical source
justifies that statement.

## Generalization Signal

If this design works, a general number-field backend should replace the
hard-coded basis formulas with backend-provided exact arithmetic,
normalization, center representatives, real embeddings, and breakpoint
policies. The projective and piecewise layers should not change.

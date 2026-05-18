# 002 - Domain Interface

Bead: `thompson-group-pnk.4`.

## Purpose

Define the exact arithmetic interface that all computational layers use before
any production domain such as `ZZDomain` is implemented.

## Interface Functions

The initial Julia interface is:

```text
coefficient_type(domain)
fraction_type(domain)
domain_zero(domain)
domain_one(domain)
exact_equal(domain, left, right)
det2(domain, matrix)
inverse2(domain, matrix)
normalize_psl2_matrix(domain, matrix)
normalize_projective_pair(domain, x, y)
center_equivalent(domain, left, right)
compare_projective_pairs(domain, left, right)
is_breakpoint(domain, point)
```

The exported `domain_interface()` function returns this list as a stable
contract for tests and later implementation.

## Semantics

- `coefficient_type` is the matrix coefficient type.
- `fraction_type` is the affine projective-coordinate type.
- `domain_zero` and `domain_one` are exact domain constants.
- `exact_equal` defaults to `==`, but domains may override it.
- `det2` and `inverse2` are exact operations on `2 x 2` matrices.
- `normalize_psl2_matrix` checks determinant one and chooses a canonical
  representative modulo the projective center.
- `normalize_projective_pair` rejects `(0,0)` and canonicalizes projective
  pairs.
- `center_equivalent` compares matrices modulo the projective center.
- `compare_projective_pairs` supplies the active interval order.
- `is_breakpoint` implements the active breakpoint policy.

## Current Test Instance

The tests define a private `TestRationalDomain` using integers and rationals.
This proves the interface shape without committing the production `ZZDomain`
implementation, which remains the next bead.

Sources:

- Projective action and determinant-one matrix source:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1`.
- Projective coordinates and infinity source:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:24`.
- Design note:
  `docs/design/001-computational-ppsl2-representation.md`.

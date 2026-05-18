# Qsqrt5 Backend Terms

Bead: `thompson-group-6gp.4`.

## Qsqrt5

Project-local shorthand for the field `Q(sqrt(5))`. Elements are represented
exactly in the integral basis `(1, phi)`, where
`phi = (1 + sqrt(5))/2`.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Example 2.41.

## Z[phi]

The ring of integers of `Q(sqrt(5))` in the basis `(1, phi)`. This is the
special case `m = 5` of Milne's square-free `m congruent 1 mod 4` quadratic
ring-of-integers example.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Example 2.41; `report/26-algebraic-number-ground-truth-ok.tex`.

## Qsqrt5Backend / Qsqrt5Integer / Qsqrt5Element

Project-local code names for the exact `Qsqrt5` arithmetic layer.
`Qsqrt5Integer` stores coefficients in `Z[phi]`; `Qsqrt5Element` stores
fraction-field coordinates; `Qsqrt5Backend` plugs these operations into
`NumberFieldDomain`.

Source: `docs/design/019-q-sqrt5-second-backend.md`.

## PositiveSqrt5Order

Project-local order policy for the real embedding of `Qsqrt5` that sends
`sqrt(5)` to the positive real square root. It compares signs exactly through
the identity `2(a + b*phi) = (2a + b) + b*sqrt(5)`.

Source: `docs/design/019-q-sqrt5-second-backend.md`.

## ExplicitQsqrt5Breakpoints

Project-local finite breakpoint policy for the `Qsqrt5` backend. It admits
exactly the normalized projective points supplied by the caller and is not a
canonical algebraic-integer analogue of `PZ`.

Source: `docs/design/019-q-sqrt5-second-backend.md`.

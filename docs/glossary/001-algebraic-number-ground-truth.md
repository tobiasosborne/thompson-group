# Algebraic-Number Ground Truth Terms

Beads: `thompson-group-6gp.1`, `thompson-group-6gp.2`.

## Ring Of Integers / O_K

For a number field `K`, `O_K` is the integral closure of `Z` in `K`.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Definition 2.5.

## Integral Basis

For a number field `K`, an integral basis is a `Z`-basis of `O_K`.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Definition 2.32.

## Field Norm And Trace

For a finite free extension, the trace and norm of an element are the trace
and determinant of the multiplication map. For finite separable field
extensions, Milne expresses them as the sum and product over embeddings.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
pp. 31-32.

## Projective Line Over A Ring

For a unital ring `R`, Blunck-Havlicek define `P(R)` as the `GL_2(R)` orbit
of the free cyclic submodule `R(1,0)`.

Source: `references/papers/BlunckHavlicek2000-projective-representations-I-arxiv.pdf`,
Section 2.

## Admissible Pair

A pair `(a,b) in R^2` is admissible when it occurs as the first row of an
invertible `2 x 2` matrix over `R`. Blunck-Havlicek use admissible pairs as
coordinates for points of `P(R)`.

Source: `references/papers/BlunckHavlicek2000-projective-representations-I-arxiv.pdf`,
Section 2.

## Archimedean Embedding Data

For a number field with `r` real embeddings and `2s` nonreal complex
embeddings, Milne records the real tensor product decomposition into
`R^r x C^s` and the associated embedding map. This grounds explicit
embedding/order policies but not a canonical order on every `O_K`.

Source: `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`,
Theorem 4.3 and Proposition 4.26.

## Working PSL_2(O_K) Quotient

Project-local convention for exact-action contracts:
`PSL_2(O_K) := SL_2(O_K) / { scalar matrices in SL_2(O_K) }`. This is a
working convention pending source or proof review, not a theorem about a
Thompson-like group.

Source: `notes/003-psl2-ok-exact-action-conjectures.md`.

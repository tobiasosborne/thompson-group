# 001 - PSL_2(Z) Ground Truth For F And T

## Claim Under Review

The base statement for this project is that Thompson's group `T` can be
modeled as the group `PPSL_2(Z)` of piecewise `PSL_2(Z)` homeomorphisms of
`RP^1`, and that `F` is the stabilizer of `infty` in this model.

## Source Chain

The canonical theorem source is Imbert 1997, Theorem 1.1. We have not yet
archived the PDF, but Fossas 2010 cites the theorem and gives a proof sketch
in local arXiv source:

- The cited theorem is at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:79`.
- The conjugating map is `Inn_?(g) = ? o g o ?^{-1}` at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:85`.
- The proof uses preservation of Farey mediants under `PSL_2(Z)` pieces at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:55`.
- The proof checks images of the standard `PSL_2(Z)` generators and then
  gives a preimage for the remaining classical generator of `T`; see
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:98` and
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159`.

For `F`, the current source is Bonatti-Lodha-Triestino 2019, Definition 4.2:
in the `RP^1` model, `F` is the piecewise `PSL_2(Z)` subgroup fixing
`infty`, hence the stabilizer of `infty` in `T`.

Cannon-Floyd-Parry 1996 supplies the standard PL definitions of `F` and `T`
and records Thurston's piecewise integral projective interpretation in
Section 7.

## Working Conclusion

Use the following as the bootstrap convention:

- `T = PPSL_2(Z)` on `RP^1`, with breakpoints in `Q union {infty}`.
- `F = Stab_T(infty)`.
- The bridge to the usual dyadic PL model is conjugation by Minkowski's
  question-mark function.

This conclusion is sourced enough for orientation and notation. It is not yet
the final literature review because the Imbert chapter PDF is still missing.

## Caution

Do not generalize from `Z` to algebraic integers by simply replacing
coefficients. The `Z` proof depends on Farey intervals, the rational
breakpoint set, and the question-mark conjugacy to dyadic subdivisions.

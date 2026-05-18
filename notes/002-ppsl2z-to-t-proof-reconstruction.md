# 002 - Reconstructing `PPSL_2(Z) ~= T`

Bead: `thompson-group-hvs`

## Status

This is a local reconstruction from archived Imbert, Fossas, and
Bonatti-Lodha-Triestino sources.

## Anchors

- Fossas states the standard `PSL_2(Z)` presentation and generators at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1-19`.
- Fossas defines the question-mark map on `Q union {infty}` and extends it to
  `RP^1 -> [0,1]` at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:22-46`.
- Fossas defines Farey intervals at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:47-53`.
- Fossas proves the mediant-preservation lemma for `PSL_2(Z)` pieces at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:55-77`.
- Fossas cites Imbert Theorem 1.1 for `PPSL_2(Z) ~= T` at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:79-84`.
- The Imbert chapter is archived at
  `references/papers/Imbert1997-sur-isomorphisme-thompson-ptolemee.pdf`;
  Theorem 1.1 is on extracted PDF page 2.
- Fossas defines `Inn_?(g) = ? o g o ?^{-1}` at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:85-92`.
- Fossas records generator images and PL representatives at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:98-148`.
- Fossas records well-definedness, injectivity, and the surjectivity strategy
  at `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:150-160`.
- Fossas gives a preimage for the classical generator `B` at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-169`.
- Fossas records the subgroup consequence at
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:172-182`.
- Bonatti-Lodha-Triestino define the `RP^1` model of `T` and identify `F` as
  the subgroup fixing infinity in Definition 4.2, printed p. 1849, local PDF
  `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`.

## Proof Skeleton

1. Work on `RP^1 = R union {infty}` with breakpoints in
   `Q union {infty}`. Fossas's `PPSL_2(Z)` is the group of orientation-
   preserving homeomorphisms that are piecewise `PSL_2(Z)` with finitely many
   rational nondifferentiability points; see Fossas 2010 arXiv PDF,
   Definition 4, local page 2.

2. The question-mark function sends `Q union {infty}` to dyadic rationals and
   extends to `RP^1 -> [0,1]`. This supplies the candidate conjugacy from the
   projective line model to the dyadic PL circle model.

3. On a Farey interval, a `PSL_2(Z)` matrix sends the Farey mediant of adjacent
   endpoints to the Farey mediant of the image endpoints. This is Fossas's
   Lemma at lines 55-77. Under the question-mark function, Farey mediants
   become dyadic midpoints, so projective pieces become dyadic PL pieces.

4. Define `Inn_?(g) = ? o g o ?^{-1}`. Fossas states that the mediant lemma
   makes this map well-defined and a homomorphism.

5. Injectivity follows because the question-mark function is a bijective
   conjugating map on the dense rational/projective skeleton and extends to
   the full line. Fossas cites this as another consequence of the mediant
   lemma at lines 150-151.

6. For surjectivity, Fossas compares with the classical generators `A`, `B`,
   and `C` of `T`. The two `PSL_2(Z)` generators satisfy `Inn_?(b) = C` and
   `Inn_?(a) = CA`; see lines 159-160.

7. Fossas then writes an explicit piecewise `PSL_2(Z)` element `d` whose
   image is `B`; see lines 159-169. Therefore the image contains `A`, `B`,
   and `C`, hence all of `T`.

8. Thus the local proof chain establishes the working theorem
   `PPSL_2(Z) ~= T`, with Imbert Theorem 1.1 now archived locally and
   Fossas providing a source-level reconstruction.

## `F` Stabilizer

Bonatti-Lodha-Triestino Definition 4.2 states the same `RP^1` model and says
that `F` is the group of piecewise `PSL_2(Z)` homeomorphisms with breakpoints
in `PZ` that fix infinity. Therefore, in this project convention,
`F = Stab_T(infty)`.

## Residual Risk

This note still relies on later supporting references for some classical
background cited by Fossas, such as Farey fractions and the question-mark
function. Those are tracked separately.

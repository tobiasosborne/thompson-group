# SOURCES

Retrieved on 2026-05-17 unless noted. Hashes are SHA256.
Continued in `references/manifest/SOURCES-002.md`.

## Base-Case Sources

### CFP1996

- Citation: J. W. Cannon, W. J. Floyd, and W. R. Parry, "Introductory notes on
  Richard Thompson's groups", Enseign. Math. 42 (1996), 215-256.
- Role: standard `F`, `T`, tree-pair, PL, and piecewise integral projective
  background.
- URL: https://www.e-periodica.ch/digbib/view?pid=ens-001:1996:42::455
- Local PDF:
  `references/papers/CannonFloydParry1996-introductory-notes-thompson-groups.pdf`
- SHA256:
  `7378f239c4de911d824de5fd070b8ad4bfdf4b202cd99c2837ed0d76d26a3e59`

### Imbert1997

- Citation: Michel Imbert, "Sur l'isomorphisme du groupe de Richard Thompson
  avec le groupe de Ptolemee", in Geometric Galois Actions, LMS Lecture Note
  Series 243, Cambridge University Press, 1997, 313-324.
- Role: canonical theorem cited by Fossas for `PPSL_2(Z) ~= T`.
- DOI: https://doi.org/10.1017/CBO9780511666124.013
- Local metadata:
  `references/metadata/Imbert1997-cambridge-core-metadata.md`
- Local PDF:
  `references/papers/Imbert1997-sur-isomorphisme-thompson-ptolemee.pdf`
- PDF SHA256:
  `e8aa935765960263b4193d6b99b9a5227e52ea6f39347ddfc032436a6f81ab0d`
- Access route: extracted from the local Lochak-Schneps volume found in
  `/home/tobias/Downloads`; source volume SHA256
  `96da6f24fa288d113ced851de2ee967ab76384407838aac3ec50b42516601b0e`.
- Prior failed routes: Cambridge/TIB browser access redirected to the abstract
  page; the PagePlace preview contained only front matter and abstracts.

### Fossas2010

- Citation: Ariadna Fossas, "PSL(2,Z) as a non distorted subgroup of Thompson's
  group T", arXiv:1006.0508, later Indiana Univ. Math. J. 60 (2011).
- Role: explicit `PPSL_2(Z) ~= T` discussion and `PSL_2(Z) < T` analysis.
- URL: https://arxiv.org/abs/1006.0508
- Local PDF:
  `references/papers/Fossas2010-psl2z-nondistorted-subgroup-T-arxiv.pdf`
- PDF SHA256:
  `b979bec8e65a432e60e6900ae275444c9408e5ec174d0665894dcf60de6ff6cd`
- Local source:
  `references/source/Fossas2010-psl2z-nondistorted-subgroup-T-arxiv-source.tar.gz`
- Source SHA256:
  `9d4030670a27ce20f3b991fef8919e8fdd02f5bce1ff842b0d4c3040a55b9209`
- Local Section 2 TeX:
  `references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex`
- Section SHA256:
  `f82fa3d417c5b90000a0c0d9683b9192cf6e15480a0677953fb9d3619a2085e0`

### BonattiLodhaTriestino2019

- Citation: Christian Bonatti, Yash Lodha, and Michele Triestino,
  "Hyperbolicity as an obstruction to smoothability for one-dimensional
  actions", Geometry & Topology 23 (2019), 1841-1876.
- Role: concise modern `RP^1` model for `T`; `F` as stabilizer of `infty`.
- DOI: https://doi.org/10.2140/gt.2019.23.1841
- URL: https://msp.org/gt/2019/23-4/gt-v23-n4-p04-p.pdf
- Local PDF:
  `references/papers/BonattiLodhaTriestino2019-hyperbolicity-obstruction-smoothability.pdf`
- SHA256:
  `8766a639d4e8ac4901b1c1b66cef76b2bd9e86b4bc7b40b1a7be63d4cd2a1c6d`

## H4 Hecke / Rosen Sources

### RosenSchmidt1992

- Citation: David Rosen and Thomas A. Schmidt, "Hecke groups and continued
  fractions", Bull. Austral. Math. Soc. 46 (1992), 459-474.
- Role: source for Hecke groups `G_q`, Rosen/lambda continued fractions,
  periodic continued fractions, and cusp/convergent terminology.
- DOI: https://doi.org/10.1017/S0004972700012120
- URL: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4BE3E818D34440CCBE94F9906B68E6B8/S0004972700012120a.pdf/hecke_groups_and_continued_fractions.pdf
- Local PDF: `references/papers/RosenSchmidt1992-hecke-groups-continued-fractions-cambridge.pdf`
- SHA256: `23b77c41b35b60eb5266b1de96f81714ff3711276ec92e91b3d582eca63ce3e8`
- Retrieval date: 2026-05-18.

### ShortWalker2016

- Citation: Ian Short and Mairi Walker, "Geodesic Rosen continued fractions",
  arXiv:1310.1585v2, 2015; later Quarterly Journal of Mathematics.
- Role: main local ground truth for the q-indexed Hecke group `G_q`, the
  generators `sigma(z) = -1/z` and `tau_q(z) = z + lambda_q`, the relation
  `sigma^2 = (tau sigma)^q = I`, the fundamental quadrilateral, the normal
  subgroup whose ideal `q`-gon images tessellate the hyperbolic plane, and the
  Farey graph/cusp-orbit model.
- URL: https://arxiv.org/abs/1310.1585
- Local PDF: `references/papers/ShortWalker2016-geodesic-rosen-continued-fractions-arxiv.pdf`
- SHA256: `b47473530b5b8d48399c82a9995d3c98981c7b08a7cf309982c0212e7e3f7c06`
- Retrieval date: 2026-05-18.

### Soares2020

- Citation: Louis Soares, "Hecke triangle groups, transfer operators and
  Hausdorff dimension", arXiv:2005.11808, 2020; Annales Henri Poincare 22
  (2021), 3825-3866.
- Role: modern reference for the standard Hecke-triangle notation
  `Gamma_w = <S,T_w>`, `S:z -> -1/z`, `T_w:z -> z+w`, Hecke's discreteness
  criterion, and the strip/circle fundamental-domain convention.
- URL: https://arxiv.org/abs/2005.11808
- DOI: https://doi.org/10.1007/s00023-021-01117-1
- Local PDF: `references/papers/Soares2020-hecke-triangle-groups-transfer-operators-hausdorff-dimension-arxiv.pdf`
- SHA256: `a275dcb803a48b2df01bccdfcea8861680f14fe46076d21275ba8befdae43197`
- Retrieval date: 2026-05-18.

### BesbesHbaibJellali2024

- Citation: Yosra Besbes, Mohamed Hbaib, and Manel Jellali, "On the
  transcendance of quasi-periodic Rosen continued fractions", Arabian Journal
  of Mathematics 13 (2024), 573-581.
- Role: open-access cross-check for Rosen continued fractions in the q=4 and
  q=6 cases, including the explicit specialization `lambda_4 = sqrt(2)`.
- DOI: https://doi.org/10.1007/s40065-024-00478-9
- URL: https://link.springer.com/content/pdf/10.1007/s40065-024-00478-9.pdf
- Local PDF: `references/papers/BesbesHbaibJellali2024-quasi-periodic-rosen-continued-fractions-springer.pdf`
- SHA256: `1c1212c35ee469069d54243e9e4fbd9a5b6b286fd713161840215ed9ef8b40bc`
- Retrieval date: 2026-05-18.

## Forward References

### Milne2020

- Citation: J. S. Milne, "Algebraic Number Theory", version 3.08,
  July 19, 2020.
- Role: ground truth for rings of integers, integral bases, field norm and
  trace, embeddings, Minkowski embedding, and exact algebraic-number
  arithmetic conventions.
- URL: https://www.jmilne.org/math/CourseNotes/ANT.pdf
- Notes page: https://www.jmilne.org/math/CourseNotes/ant.html
- Local PDF:
  `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`
- SHA256:
  `24b83c789a89f25aebffb3cbe4ae5ca29edd0075acc072de093d140770630847`

### Morris2015

- Citation: Dave Witte Morris, "Introduction to Arithmetic Groups",
  Deductive Press, 2015.
- Role: ground truth for arithmetic-group notation and examples involving
  `SL(n,Z)`, `SL(n,O)`, rings of integers, embeddings into products of
  Archimedean completions, and `S`-arithmetic variants.
- Publisher page: https://deductivepress.ca/
- arXiv URL: https://arxiv.org/abs/math/0106063
- DOI: https://doi.org/10.48550/arXiv.math/0106063
- Local PDF:
  `references/papers/Morris2015-introduction-to-arithmetic-groups.pdf`
- SHA256:
  `b08e0faff5dd1e26a96dc838ffd1497e05a8a0f5fe46ce75a87c79d470c799fa`

### BlunckHavlicek2000

- Citation: Andrea Blunck and Hans Havlicek, "Projective representations I:
  Projective lines over rings", Abh. Math. Sem. Univ. Hamburg 70 (2000),
  287-299; arXiv:1304.0098.
- Role: ground truth for the projective line over a unital ring as a
  `GL_2(R)` orbit, admissible pairs, the distant relation, and functorial
  maps induced by ring homomorphisms.
- URL: https://arxiv.org/abs/1304.0098
- DOI: https://doi.org/10.1007/BF02940921
- Local PDF:
  `references/papers/BlunckHavlicek2000-projective-representations-I-arxiv.pdf`
- PDF SHA256:
  `4a6395c73a9671fb2f984e6e005eaf89b96e868af46ff628d603cb05967c64ef`
- Local source:
  `references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`
- Source SHA256:
  `77268af2c58a090afbaf633750d3e0c29a9f1e9aee8e8fc8b5089e2e9f5b4e15`

### FunarKapoudjianSergiescu2011

- Citation: Louis Funar, Christophe Kapoudjian, and Vlad Sergiescu,
  "Asymptotically rigid mapping class groups and Thompson's groups",
  arXiv:1105.0559.
- URL: https://arxiv.org/abs/1105.0559
- Local PDF:
  `references/papers/FunarKapoudjianSergiescu2011-asymptotically-rigid-mcg-thompson-arxiv.pdf`
- SHA256:
  `a2c2c34fe7c4793b6c5ae2bfc58b6590026890a1de1a80376b8d24cbbd93e3ba`

### Monod2012

- Citation: Nicolas Monod, "Groups of piecewise projective homeomorphisms",
  arXiv:1209.5229; PNAS 110 (2013), 4524-4527.
- Role: future source for `G(A)` and `H(A)`.
- DOI: https://doi.org/10.1073/pnas.1218426110
- URL: https://arxiv.org/abs/1209.5229
- Local PDF:
  `references/papers/Monod2012-groups-piecewise-projective-homeomorphisms-arxiv.pdf`
- SHA256:
  `ab302e80d7dfb2d61bc379adbb96c608662da3ede27b33200b8dcc2fa9c56c23`

### Penner2023-I

- Citation: Robert Penner, "Universal Spin Teichmueller Theory, I. The action
  of P(SL(2,Z)) on Tess^+", arXiv:2309.13709.
- URL: https://arxiv.org/abs/2309.13709
- Local PDF:
  `references/papers/Penner2023-universal-spin-teichmuller-I-arxiv.pdf`
- SHA256:
  `8e572d81994004f02fcf32ea2a0e872833ceef930415d84a79945f26d64d5928`

### Penner2023-II

- Citation: Robert Penner, "Universal Spin Teichmueller Theory, II. Finite
  Presentation of P(SL(2,Z))", arXiv:2309.13710.
- URL: https://arxiv.org/abs/2309.13710
- Local PDF:
  `references/papers/Penner2023-universal-spin-teichmuller-II-arxiv.pdf`
- SHA256:
  `2d2e451850a439ba6fbcf42e2db48b4b7e7eec71959d905732c5bb2bd0aeab35`

# RESEARCH_NOTES

## Acquisition Queue

1. Supporting classical references. Bead: `thompson-group-m5f`.
   - Serre, Trees, for `PSL_2(Z) ~= Z/2 * Z/3`.
   - Salem or Viader-Paradis-Bibiloni for Minkowski's question-mark function.
   - These are cited by Fossas but not yet needed for the first local note.

2. Older source for the `F` stabilizer statement. Bead: `thompson-group-l62`.
   - Bonatti-Lodha-Triestino 2019 states the `RP^1` model cleanly.
   - Cannon-Floyd-Parry credits Thurston for piecewise integral projective
     interpretations.
   - Find whether Imbert, Sergiescu, or another source proves the exact
     `F = Stab_T(infty)` projective statement directly.

## Resolved Acquisition Notes

1. Imbert 1997 chapter PDF. Bead: `thompson-group-3fa`.
   - Canonical citation: Michel Imbert, "Sur l'isomorphisme du groupe de
     Richard Thompson avec le groupe de Ptolemee", in Geometric Galois
     Actions, LMS Lecture Note Series 243, Cambridge, 1997, pp. 313-324.
   - DOI: 10.1017/CBO9780511666124.013.
   - Current status: chapter PDF archived at
     `references/papers/Imbert1997-sur-isomorphisme-thompson-ptolemee.pdf`.
   - SHA256:
     `e8aa935765960263b4193d6b99b9a5227e52ea6f39347ddfc032436a6f81ab0d`.
   - Earlier status: Cambridge metadata archived. Plain `curl` and a headed
     Chromium session authenticated by TIB both redirected the PDF URL to the
     chapter abstract page.
   - Follow-up web check: the indexed PagePlace preview PDF contains only
     front matter and abstracts; direct Cambridge PDF URL patterns still
     redirect to the abstract page.

2. Algebraic-number ground truth for `O_K`. Bead: `thompson-group-6gp.1`.
   - Archived Milne 2020 for rings of integers, integral bases, norm, trace,
     embeddings, and the `Q(sqrt2)` integral-basis check.
   - Archived Morris 2015 for arithmetic-group notation involving rings of
     integers and `SL(n,O)`/`G(O)` context.
   - Archived Blunck-Havlicek 2000 for projective lines over unital rings,
     admissible pairs, the distant relation, and compatibility with
     `GL_2(R)` actions.
   - Manifest entries and hashes are in `references/manifest/SOURCES.md`.

3. Exact `PSL_2(O_K)` action contract map. Bead: `thompson-group-6gp.2`.
   - Added `notes/003-psl2-ok-exact-action-conjectures.md`.
   - The note records a project-local quotient convention
     `SL_2(O_K) / { scalar matrices in SL_2(O_K) }` for exact action
     contracts only.
   - The sourced layer is `O_K`, Blunck-Havlicek `P(R)`, exact
     determinant-one homogeneous action, and explicit real embedding/order
     policy requirements.
   - No theorem about a Thompson-like `PPSL(2,O_K)` group is claimed.

4. Generic exact `PSL2Element` domain proof contract.
   Bead: `thompson-group-6gp.3`.
   - Added `notes/004-generic-psl2-domain-contract-proof.md`.
   - The note proves the exact determinant-one matrix/projective-action layer
     for any `NumberFieldDomain` backend satisfying the stated coefficient,
     fraction-field, determinant, inverse, normalization, and scalar-center
     normalization/equivalence obligations. Equality modulo center is a
     backend obligation, not an automatic generic quotient relation.
   - Added executable `Qsqrt2` contract checks for product/action
     compatibility, inverse action, scalar-center action, center-normalized
     equality, and determinant-one rejection.
   - This resolves the exact-action proof contract only. It does not choose
     breakpoints, topology, cyclic order, finite combinatorics, or a
     Thompson-like `PPSL(2,O_K)` theorem.

5. Breakpoint closure analysis for `PSL_2(O_K)`.
   Bead: `thompson-group-6gp.5`.
   - Added `notes/005-psl2-ok-breakpoint-closure.md`.
   - Exact action remains settled at the determinant-one homogeneous
     projective-point contract layer.
   - Finite explicit `Qsqrt2`/`Qsqrt5` breakpoint whitelists are useful for
     computation but are not closed under arbitrary determinant-one action
     unless the image points are explicitly included; focused tests check the
     translation `[1 1; 0 1]`.
   - Breakpoint closure remains the key blocker for `PPSL(2,O_K)` theorem
     prose unless using an explicitly closed candidate such as all
     homogeneous `P^1(K)` together with a specified embedding/topology
   policy. Blunck-Havlicek `P(O_K)` is algebraically source-backed but is
   not automatically an ordered circle under one embedding.

6. Endpoint status for the `PSL_2(O_K)` exact-action track.
   Bead: `thompson-group-2ho`.
   - Added `notes/006-psl2-ok-theorem-status.md`.
   - The synthesis records the final safe headline: conditional exact
     `PSL_2(O_K)` homogeneous projective action is proved for compliant
     backends and checked for `Qsqrt2` and `Qsqrt5`; a general
     `PPSL(2,O_K)` or Thompson-like theorem remains blocked by breakpoint,
     topology/circle, embedding, and finite-combinatorics choices.

7. H4 Hecke/Rosen tessellation source archive.
   Bead: `thompson-group-yx3.1`.
   - Archived Rosen-Schmidt 1992, Short-Walker 2016/arXiv, Soares 2020/arXiv,
     and Besbes-Hbaib-Jellali 2024. Manifest entries and hashes are in
     `references/manifest/SOURCES.md`.
   - Grounded facts now include the Short-Walker `G_q` convention
     `sigma(z) = -1/z`, `tau_q(z) = z + lambda_q`,
     `lambda_q = 2 cos(pi/q)`, the relation
     `sigma^2 = (tau sigma)^q = I`, the upper-half-plane fundamental
     quadrilateral, the `Gamma_q` ideal `q`-gon tessellation, the Farey graph
     `F_q`, and the cusp/parabolic vertex description.
   - The q=4 parameter `lambda_4 = sqrt2` is cross-checked in
     Besbes-Hbaib-Jellali 2024.
   - Direct Project Euclid retrieval of Rosen 1954 returned an Incapsula HTML
     error on 2026-05-18; the bad file was removed and Rosen 1954 remains an
     acquisition gap.

8. H4/PPH4 conjecture status synthesis.
   Bead: `thompson-group-yx3.6`.
   - Added `report/37-h4-conjecture-status.tex`.
   - Safe status: H4 source facts, exact generator/tile checks, and numerical
     displays are separate layers. `PPH4` remains conjectural notation for a
     future piecewise-H4 construction preserving/refining the Short-Walker
     `F_4` tessellation.

## Open Mathematical Questions

- What is the right breakpoint set for piecewise `PSL_2(O_K)` maps when
  `O_K` is a ring of algebraic integers? Current status:
  `notes/005-psl2-ok-breakpoint-closure.md` narrows the safe choices to
  explicit whitelists with stated image closure, all homogeneous `P^1(K)`
  with explicit embedding/topology, source-backed algebraic `P(O_K)`, or a
  separately proved orbit/arithmetic-boundary policy.
- Should the projective line be over `R`, over a chosen real embedding of `K`,
  over all Archimedean embeddings, or an arithmetic boundary?
- Which features of the `Z` proof use the Farey tessellation specifically,
  and which survive for Hecke/Farey-like tessellations over extension fields?
  Current status: `report/37-h4-conjecture-status.tex` records the q=4
  working conjecture and proof obligations, but no local construction yet maps
  it to a `PPSL(2,O_K)` or Thompson-like theorem.
- Proof-reconstruction task for the base `PPSL_2(Z)` case:
  `thompson-group-hvs`.
- General `PSL_2(O_K)` literature convention gap: the exact scalar-center
  quotient is locally proved for the project action contract, but an external
  source for arbitrary-ring notation is still needed before using it as
  literature-backed theorem prose outside this contract.
- H4 Poincare disk figures now use the locally recorded Short-Walker `psi_4`
  display convention, but the disk coordinates remain numerical display data
  only.
- Rosen 1954 original Duke paper still needs lawful local acquisition.
- Unit-mediant subdivision over real quadratic `O_K`
  (`notes/007-unimodular-subdivision-status.md`, bead `thompson-group-1m8`):
  does `Q(sqrt29)` (unit trace 5) have a unimodular polygon with two
  triangulations? Any example has at least 30 vertices by the delegate bound.
- Same track: is the full common-refinement (Ore) property true for
  arbitrary triangulated polygons over `Z[sqrt2]`, `Z[phi]`, and
  `Z[(1+sqrt13)/2]`? Only root triangles on one edge are handled so far.
- Same track: independent review (gate R) of the delegate proofs archived in
  `notes/009`-`notes/011` is outstanding; see the gate table in `notes/007`.

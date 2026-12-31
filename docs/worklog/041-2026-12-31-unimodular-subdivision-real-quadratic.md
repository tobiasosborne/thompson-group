# 2026-12-31 Unimodular Subdivision Over Real Quadratic Fields

Beads: `thompson-group-1m8`, `thompson-group-0nt`.

## Session Record

1. Question from the user: can one make sense of piecewise `PSL_2(O_K)`, and
   does a subdivision calculus exist over `Z[sqrt2]` and other `O_K`?
2. Session agent derived the unit-mediant description of triangles on a
   unimodular edge, the fan lemma, rigidity for `N(e) = +1`, the congruence of
   fan sizes modulo the unit trace, and the `2t + 2` lower bound
   (`notes/008-unimodular-subdivision-derivations.md`).
3. Exact scratch probes over `D = 2, 3, 5, 6, 7, 13, 17, 29, 53` (not in the
   repository) found the hexagon relation over `Z[sqrt2]`, and, by a search
   for polygons invariant under an order-3 element, a 12-gon over
   `Z[(1+sqrt13)/2]` with three triangulations containing a decagon with two.
4. One delegated prover (model `gpt-6.3-astra`, reasoning effort xhigh) was
   asked for an analytic attack. Its report is archived verbatim up to ASCII
   normalization in `notes/009`-`notes/011`; its scripts are in
   `scripts/delegate_unimodular/`. It found a decagon independently, proved
   uniqueness of triangulations for `N(e) = -1`, `t >= 6`, and gave the
   reachability criterion.
5. The session agent checked the delegate rigidity proof step by step,
   machine-checked both decagons, the 12-gon, and the common-refinement
   chains, and reran selected rows of the delegate table.
6. Promoted the certificates to `ThompsonGroup.QuadraticUnitPolygons` with
   `test/quadratic_unit_polygons_test.jl`; registered the new source; added
   glossary, convention, design, report, and status documents.

## Commands

- `julia --project=. -e 'using Test, ThompsonGroup; include("test/quadratic_unit_polygons_test.jl")'`:
  103 passed.
- Mutation: `is_unit` weakened to `abs(qnorm(x)) <= 2`; the test file failed
  in three test sets; restored.
- `python3` runs of `scripts/delegate_unimodular/prover_cert.py` and
  `prover_verify.py` as listed in `scripts/delegate_unimodular/README.md`.
- `scripts/check_all.sh`: passed after the changes.

## Notes For The Next Session

- Gate R is open for everything in this track; see `notes/007`.
- The source PDFs live in the git-ignored `references/papers/`; hashes are in
  `references/manifest/SOURCES.md` and `references/manifest/SOURCES-002.md`.

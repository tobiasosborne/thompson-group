# 2026-12-31 Unimodular Subdivision Over Real Quadratic Fields Handoff

Beads: `thompson-group-1m8` (probe, closed by this handoff),
`thompson-group-0nt` (open follow-up).

## Completed

Probed whether a Farey-like subdivision calculus exists for `O_K`, `K` real
quadratic, using unit mediants on unimodular edges. Added:

- `notes/007-unimodular-subdivision-status.md` (status and gate table)
- `notes/008-unimodular-subdivision-derivations.md` (checked derivations)
- `notes/009`-`notes/011` (archived delegate prover report, three shards)
- `docs/glossary/004-unimodular-subdivision.md`, `CONVENTIONS.md` section
  "Unimodular Polygons"
- `src/quadratic_unit_polygons.jl`, `src/quadratic_unit_enumeration.jl`,
  `src/quadratic_unit_reachability.jl`,
  `test/quadratic_unit_polygons_test.jl`,
  `docs/design/020-quadratic-unit-polygons.md`
- `report/39-unimodular-subdivision-real-quadratic.tex`
- `references/manifest/SOURCES-002.md` (Morgan-Rapinchuk-Sury 2018)
- `scripts/delegate_unimodular/` (delegate Python scripts and README)

## Main Conclusion

With `e` the fundamental unit and `t` its trace: a unimodular polygon can
have two unimodular triangulations only over `Q(sqrt5)`, `Q(sqrt2)`,
`Q(sqrt13)` (smallest examples: 4-gon, 6-gon, 10-gon) and possibly
`Q(sqrt29)`. For `N(e) = +1` and for `N(e) = -1`, `t >= 6`, triangulations
are unique. Every positive primitive cusp is reachable from `(0, infty)`
exactly when `N(e) = -1` and `O_K = Z[e]`. No group-theoretic theorem is
claimed; the `PPH4` status in `handoff/040` is unchanged.

## Validation Gates

- `S`: `Milne2020` reused (hash re-verified on a fresh download);
  `MorganRapinchukSury2018` acquired from arXiv, hash and first-page identity
  checked, registered in `references/manifest/SOURCES-002.md`.
- `D`: twelve project-local terms in `docs/glossary/004-unimodular-subdivision.md`;
  column, determinant, and orientation convention in `CONVENTIONS.md`.
- `M`: session derivations in `notes/008`, Sections 1-6. Delegate proofs in
  `notes/009`-`notes/011`; only delegate Sections 9.1-9.3, 1, 6.1 and part of
  6.2 were checked step by step (`notes/008`, Section 7).
- `C`: `test/quadratic_unit_polygons_test.jl`, 103 exact assertions; mutation
  check recorded in `docs/design/020-quadratic-unit-polygons.md`. Selected
  rows of the delegate table rerun (`scripts/delegate_unimodular/README.md`).
- `R`: NOT run. No independent or human review of any statement. This is a
  Core-tier change under `AGENTS.md` rule 10 and needs user review.
- `B`: `scripts/check_all.sh` passed (see worklog 041).

## Residual Risk

- The reachability sufficiency proof, the `2t+3` and 30-vertex bounds, the
  root-triangle extension constructions, and the bounded-determinant chain
  calculus rest on delegate arguments that were read but not re-derived.
- The exploratory searches that found the 12-gon and decagon over
  `Q(sqrt13)` and that found nothing over `Q(sqrt29)` up to 16 vertices are
  local scratch scripts, not in the repository. The positive results do not
  depend on them (the certificates are in the test); the negative
  `Q(sqrt29)` search is not reproducible from the repository and is not used
  as evidence in `notes/007`.
- The delegate Python scripts are archived unreviewed and are not run by the
  local gate.

## Next

See bead `thompson-group-0nt`: `Q(sqrt29)`, the full common-refinement
property, hexagon-move connectivity beyond 13 vertices, and gate R.

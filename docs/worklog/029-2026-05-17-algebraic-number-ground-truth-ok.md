# Algebraic-Number Ground Truth For O_K

Bead: `thompson-group-6gp.1`

## Scope

Archived and registered the source layer for general `PSL(2,O_K)` theorem
track prerequisites. After the delegated worker stalled, the parent narrowed
the scope to the already archived files and completed the bookkeeping locally.

## Sources Registered

- Milne 2020, Algebraic Number Theory:
  `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`
- Morris 2015, Introduction to Arithmetic Groups:
  `references/papers/Morris2015-introduction-to-arithmetic-groups.pdf`
- Blunck-Havlicek 2000, Projective representations I:
  `references/papers/BlunckHavlicek2000-projective-representations-I-arxiv.pdf`
  and source TeX gzip under `references/source/`.

## Notes

- Added manifest entries with SHA256 hashes and retrieval routes.
- Added report shard `report/26-algebraic-number-ground-truth-ok.tex` and
  included it from `report.tex`.
- Updated `RESEARCH_NOTES.md` with resolved acquisition status and the
  remaining `PSL_2(O_K)` quotient-convention gap.
- Updated glossary/conventions for `O_K`, integral basis, trace/norm, the
  projective line over a ring, admissible pairs, and the now-sourced
  `Zsqrt2 = O_{Q(sqrt2)}` fact.
- Sharded the algebraic-number glossary additions under `docs/glossary/` to
  keep the root glossary within the file-size target.

## Validation

`scripts/check_all.sh` passed after source, glossary, report, worklog, and
handoff edits. The report PDF rebuilt at `build/report/report.pdf`.

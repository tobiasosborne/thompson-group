# 2026-05-18 PSL2 OK Breakpoint Closure

Bead: `thompson-group-6gp.5`.

## Scope

Analyzed candidate breakpoint policies for piecewise `PSL_2(O_K)` maps and
kept the result separate from any Thompson-like theorem claim.

## Source

Used only local ground truth:

- Milne for `O_K` and Archimedean embedding data:
  `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf`.
- Blunck-Havlicek for `P(R)`, admissible/unimodular pairs, and functorial
  `GL_2(R)` compatibility:
  `references/source/BlunckHavlicek2000-projective-representations-I-arxiv-source.tex.gz`,
  lines 188-226 and 379-404.
- Existing exact-action contract:
  `notes/004-generic-psl2-domain-contract-proof.md`.

## Changes

- Added `notes/005-psl2-ok-breakpoint-closure.md`.
- Added `report/30-psl2-ok-breakpoint-closure.tex` and included it from
  `report.tex`.
- Added focused `Qsqrt2` and `Qsqrt5` tests showing finite explicit
  whitelists are not closed under the translation `[1 1; 0 1]` unless the
  translated image point is included.
- Updated `RESEARCH_NOTES.md` with the resolved analysis and remaining
  theorem blocker.
- Added this worklog and the matching handoff shard.

## Conclusions

The safest algebraically closed candidate currently available is all
homogeneous `P^1(K)` with an explicit embedding/topology policy.  The
Blunck-Havlicek `P(O_K)` candidate is source-backed as an algebraic
projective line over the ring, but not as an ordered circle under one real
embedding.  Orbit and arithmetic-boundary policies need more topology or
source work before theorem prose.

## Validation

All-up validation is recorded in `handoff/033-2026-05-18-psl2-ok-breakpoint-closure.md`.

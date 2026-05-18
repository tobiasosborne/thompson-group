# PRD - Thompson Groups via Piecewise Projective Arithmetic

## Purpose

This repo studies Thompson-like groups built from piecewise projective maps,
starting from the ground-truth model of Thompson's groups `F` and `T` as
piecewise `PSL_2(Z)` homeomorphism groups.

The motivating question is what changes when `PSL_2(Z)` is replaced by
projective matrix groups over rings of algebraic integers in extension fields.

## First Milestone

Establish the base case carefully:

- Archive the primary references for the `PSL_2(Z)` model of `T`.
- Record the corresponding `F` convention.
- Fix notation for projective-line actions, composition, breakpoints, and
  stabilizers.
- Identify which parts are proved locally, which are cited, and which still
  need source acquisition.

## Non-Goals For Bootstrap

- No new claims over algebraic integer rings yet.
- No computational implementation until definitions and conventions are stable.
- No formal proof attempts until the base model has a source-backed glossary.

## Success Criteria

- `references/manifest/SOURCES.md` lists every archived source and hash.
- `GLOSSARY.md` and `CONVENTIONS.md` define the terms used in notes.
- A first note identifies the source chain for `T` and `F`.
- Open acquisition gaps are visible in `RESEARCH_NOTES.md`.

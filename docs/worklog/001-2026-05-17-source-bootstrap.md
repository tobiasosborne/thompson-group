# 001 - 2026-05-17 - Source Bootstrap

## Context

Started the project with a source-acquisition warmup for the statement that
Thompson's groups `F` and `T` have a piecewise `PSL_2(Z)` projective model.

## What Changed

- Created the initial source archive layout under `references/`.
- Downloaded the base PDFs and arXiv source bundle listed in
  `references/manifest/SOURCES.md`.
- Added bootstrap project files: `PRD.md`, `GLOSSARY.md`, `CONVENTIONS.md`,
  `RESEARCH_NOTES.md`, and `PROVENANCE.md`.
- Added the first source-backed note under `notes/`.
- Added worklog and handoff index files.

## Key Findings

- Fossas 2010 gives a local TeX proof sketch for `PPSL_2(Z) ~= T`, citing
  Imbert 1997 Theorem 1.1.
- Bonatti-Lodha-Triestino 2019 gives a compact statement of the `RP^1` model
  and the `F = Stab_T(infty)` convention.
- Cannon-Floyd-Parry 1996 is the standard reference for Thompson group basics
  and Thurston's piecewise integral projective interpretation.

## Friction

The Imbert chapter PDF was not obtained. Cambridge metadata and the PDF URL
were visible, but plain `curl` redirected PDF requests back to the HTML product
page. A headed `playwright-cli` Chromium session confirmed Cambridge recognizes
TIB authentication but does not grant electronic access to this chapter. The
TIB resolver reports no electronic full text and points to a local print holding
plus document delivery. This is recorded in `RESEARCH_NOTES.md`.

## Acceptance

- Source files are local.
- Hashes are recorded.
- Bootstrap notes cite local paths.
- No algebraic-integer generalization claims were added.

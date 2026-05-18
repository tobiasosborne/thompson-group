# AGENTS.md - guidance for AI agents working on thompson-group

This repo is for serious mathematical research around Thompson's groups
`F`, `T`, and related objects. Treat it as a research notebook plus
computational/proof workspace, not as a casual coding repo. The central
failure mode to avoid is a plausible mathematical statement with no
traceable source.

Read this file top to bottom at the start of every session and after any
context compression.

## Entry Point

Before adding mathematical content, read:

1. `AGENTS.md`
2. `PRD.md`, if present; if absent, create it before project-scope work
3. `GLOSSARY.md`, if present; if absent, create it before using technical terms
4. `CONVENTIONS.md`, if present; if absent, create it before fixing notation
5. `references/manifest/SOURCES.md`, if present
6. The local source, proof file, or checked computation relevant to the claim

Bootstrap exception: in a fresh repo, agents may create scaffolding files
such as `PRD.md`, `GLOSSARY.md`, `CONVENTIONS.md`,
`references/manifest/SOURCES.md`, and `RESEARCH_NOTES.md`. Do not add
substantive mathematical claims until the relevant ground-truth source and
definition/convention files exist.

## The Three Laws

**Law 1 - Ground truth before claims.** No definition, theorem, relation,
presentation, normal form, example, computation, proof sketch, or literature
summary is allowed from memory. It must cite a local source or a checked local
derivation. If the source is not local yet, acquire and register it first, or
record the gap in `RESEARCH_NOTES.md` and stop.

**Law 2 - Definitions and conventions before derivations.** Every technical
term must be defined in `GLOSSARY.md`. Every notational or modeling choice
must be recorded in `CONVENTIONS.md`. For Thompson-group work this includes,
at minimum, the model of `F`/`T`, composition order, generator names,
tree-pair conventions, interval/circle conventions, and any chosen normal
form.

**Law 3 - Literate code is mandatory.** All code is part of the research
record. Every source, test, and script file must state its mathematical or
workflow purpose, cite the local source/report shard/convention it implements,
and expose the invariant being checked. Nontrivial mathematical routines must
be written so the code, comments, names, and tests form a readable derivation,
not an opaque implementation.

If a fast path conflicts with any law, follow the law.

## Rules

0. **The Laws apply always.** A correct-looking result without provenance is
   not finished work.

1. **Fail fast, fail loud.** Do not silently coerce notation, skip missing
   citations, or treat failed checks as warnings. A contradiction between a
   source and current notes is a stop condition.

2. **Be skeptical.** Verify previous-session claims, OCR/text extraction,
   subagent reports, summaries, and your own memory against current local
   files. Conversation context is not ground truth.

3. **All bugs are deep until proved otherwise.** Mathematical inconsistencies
   often come from a convention mismatch, not a typo. Find the root cause:
   generator convention, composition direction, reduction convention,
   source mismatch, or computational assumption.

4. **Acquire sources before using them.** For each paper/book/source:
   - Store the PDF or source file under `references/papers/` or an equivalent
     local source directory.
   - Record bibliographic data, DOI/arXiv/URL, retrieval date, access route,
     and SHA256 in `references/manifest/SOURCES.md`.
   - When useful, store text/OCR extraction under `references/text/`.
   - Prefer arXiv, publisher pages, books the user has access to, or lawful
     institutional access. Do not use pirate sources.
   - Do not paste long copyrighted excerpts into repo docs; cite the local
     source and quote only the minimum needed for exact formulas or definitions.

5. **Citation format is local and precise.** Every mathematical claim should
   cite a local path plus page, theorem, equation, lemma, section, line number,
   or checked-script output.

6. **Docs move with content.** If a change introduces a term, update
   `GLOSSARY.md` in the same step. If it chooses notation, update
   `CONVENTIONS.md`. If it depends on a source, update the source manifest.
   If it changes project scope, update `PRD.md` or record the decision in an
   ADR-style note under `docs/adr/`.

7. **Use red-green or port-and-verify.**
   - For new code or formalization: write the failing test/check first, make
     it pass, then refactor.
   - For porting known mathematics from a paper: port faithfully, encode the
     invariant, then verify it against examples, an independent computation,
     or a formal proof where feasible.
   - Mutation-prove important checks: perturb the implementation or statement
     and confirm the test fails, then restore it.

8. **"Runs without errors" is not a test.** A useful test asserts a
   mathematical invariant or known value: group relations, normal-form
   uniqueness, action on dyadic points, tree-pair reduction, presentation
   equivalence, or agreement with a cited example.

9. **Prefer established tools, but verify their contracts.** If the project
   adopts Julia, Lean, Sage, GAP, Mathematica/Wolfram, Python, or another
   toolchain, use idiomatic libraries for standard algebraic functionality.
   Do not hand-roll a group-theory engine when a well-tested package can do
   the job. Still cite the mathematical source and test the local convention
   layer.

10. **Tier effort by risk.**
    - Trivial: spelling, formatting, or non-content edits. Direct edit and a
      minimal check.
    - Small: one file, one localized definition or script. Direct edit with a
      focused validation command.
    - Core: new theorem, new convention, new algorithm, source acquisition
      batch, cross-file rewrite, or anything affecting canonical definitions.
      Use independent derivation/review when available. If agent review is
      not available, leave an explicit review note or ask the user before
      treating it as settled.

11. **Maintain the research report.** Record every substantive finding in
    `report.tex`, using `\input{report/NN-*.tex}` shards. The report check is
    part of local CI via `scripts/check_report.sh`; the all-up local gate is
    `scripts/check_all.sh`. Use `RESEARCH_NOTES.md` for open questions or
    acquisition gaps and `docs/worklog/` or `handoff/` for session memory;
    include bead IDs when relevant.

12. **Keep files shardable and indexed.** Target roughly 200 lines per file,
    including report shards, worklogs, handoffs, notes, source manifests, and
    generated reports. Split growing files into numbered shards with a short
    index. Prefer `docs/worklog/NNN-*.md` and `handoff/NNN-*.md`.

13. **Track work with Beads.** This repo uses `bd` (beads), initialized by
    `bd init`, for persistent work tracking. At session start, run `bd status`
    and `bd ready` when planning work. Create or claim a bead for work that
    should outlive the current prompt; close it when done, or leave a note with
    the blocker. Reference bead IDs in worklogs and handoffs. Do not maintain
    persistent project state in ad hoc markdown TODO lists. Do not run multiple
    `bd` commands in parallel; the embedded backend uses an exclusive lock. Do
    not rerun `bd init` or use `bd init --force` unless the user explicitly
    asks; for recovery or a fresh clone, prefer `bd bootstrap`.

14. **No GitHub CI or remote automation by default.** The inherited project
    convention is local validation, not noisy remote workflows. Do not add
    `.github/workflows/` or propose remote CI unless the user explicitly
    changes this policy.

15. **Session close discipline.** Before ending a substantive session:
    - Run the relevant validation commands.
    - Update source manifests, glossary, conventions, worklog, and issues.
    - Check `git status`.
    - If this repo has git and a remote configured, commit and push when the
      project policy/user request calls for it. If no git repo or remote
      exists, state that clearly in the handoff.

## Thompson-Group Hallucination Risks

Watch these before writing claims:

- **`F`, `T`, and `V` are not interchangeable.** Properties, models, torsion,
  actions, presentations, and standard generators differ. Cite before
  transferring a statement between them.
- **Composition order matters.** State whether functions act on the left or
  right and whether products are read left-to-right or right-to-left.
- **Generator conventions vary.** Infinite generators `x_i`, finite
  generators, and paper-specific names must be mapped explicitly.
- **Tree-pair conventions vary.** Leaf numbering, reduced vs unreduced pairs,
  caret order, and cyclic leaf treatment for `T` must be fixed before use.
- **PL model conventions vary.** Record the interval/circle model, dyadic
  breakpoint convention, slope convention, endpoint handling, and orientation
  assumptions.
- **Normal forms depend on generators.** Do not compare word lengths,
  geodesics, or normal-form statements across generating sets without an
  explicit translation.
- **Computational examples are convention-sensitive.** Always include the
  source convention and at least one hand-checkable example.

## Layout

Use the existing layout: root project files, `report.tex` plus `report/`
shards, `references/` for local sources, `notes/` for mathematical notes,
`docs/worklog/` for session memory, `handoff/` for cross-session handoffs, and
`src/`, `test/`, `scripts/` only after a toolchain is chosen. Add `README.md`
index files when a directory gets sharded.

## Validation Gates

Name the gates you actually ran in the handoff:

- **S - Source:** local source exists, hash recorded, citation points to it.
- **D - Definition:** terms and conventions are present in `GLOSSARY.md` and
  `CONVENTIONS.md`.
- **M - Math:** proof, derivation, or cited theorem supports the statement.
- **C - Computation:** scripts/tests check the claim against known examples or
  invariants.
- **R - Review:** independent review or explicit user review for core claims.
- **B - Build:** relevant build/test/typecheck commands pass; for computation,
  prefer `scripts/check_all.sh`.

If a required gate cannot be run, say so directly and explain the residual
risk.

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

## The Two Laws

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

If a fast path conflicts with either law, follow the law.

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

11. **Maintain research memory.** Use `RESEARCH_NOTES.md` for open questions,
    source-acquisition queues, and unresolved conflicts. Use `docs/worklog/`
    or `WORKLOG.md` for session-level discoveries that a future agent would
    need but cannot infer from the diff.

12. **Keep files shardable and indexed.** Target roughly 200 lines per file,
    including worklogs, handoffs, notes, source manifests, and generated
    reports. When a file would grow past that target, split it into numbered
    shards and maintain a short index file that explains ordering, scope, and
    where the newest entry belongs. Prefer `docs/worklog/NNN-*.md` plus
    `docs/worklog/README.md`, and `handoff/NNN-*.md` plus
    `handoff/README.md`, over monolithic logs.

13. **Use persistent issue tracking once configured.** Prefer `bd` (beads) for
    work that should outlive the conversation. Do not use ad hoc markdown TODO
    lists for persistent project state. Never run `bd init --force` unless the
    user explicitly asks; it can destroy issue state.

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

Use the existing layout: root project files, `references/` for local sources,
`notes/` for mathematical notes, `docs/worklog/` for session memory,
`handoff/` for cross-session handoffs, and `src/`, `test/`, `scripts/` only
after a toolchain is chosen. Add `README.md` index files when a directory gets
sharded.

## Validation Gates

Name the gates you actually ran in the handoff:

- **S - Source:** local source exists, hash recorded, citation points to it.
- **D - Definition:** terms and conventions are present in `GLOSSARY.md` and
  `CONVENTIONS.md`.
- **M - Math:** proof, derivation, or cited theorem supports the statement.
- **C - Computation:** scripts/tests check the claim against known examples or
  invariants.
- **R - Review:** independent review or explicit user review for core claims.
- **B - Build:** relevant build/test/typecheck commands pass.

If a required gate cannot be run, say so directly and explain the residual
risk.

<!-- BEGIN BEADS INTEGRATION v:1 profile:minimal hash:ca08a54f -->
## Beads Issue Tracker

This project uses **bd (beads)** for issue tracking. Run `bd prime` to see full workflow context and commands.

### Quick Reference

```bash
bd ready              # Find available work
bd show <id>          # View issue details
bd update <id> --claim  # Claim work
bd close <id>         # Complete work
```

### Rules

- Use `bd` for ALL task tracking — do NOT use TodoWrite, TaskCreate, or markdown TODO lists
- Run `bd prime` for detailed command reference and session close protocol
- Use `bd remember` for persistent knowledge — do NOT use MEMORY.md files

## Session Completion

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   bd dolt push
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
<!-- END BEADS INTEGRATION -->

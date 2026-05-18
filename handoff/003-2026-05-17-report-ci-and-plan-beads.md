# 003 - 2026-05-17 - Report CI And Plan Beads Handoff

## Landed

- `report.tex` is now the canonical report entry point.
- Report content is sharded under `report/` and imported with `\input`.
- `scripts/check_report.sh` is the local CI check for report line count and
  compilation.
- `AGENTS.md` now requires all substantive findings to be recorded in the
  report.

## Beads

- `thompson-group-pnk` remains the parent design bead.
- `thompson-group-pnk.1` through `thompson-group-pnk.15` register the granular
  plan steps for the computational representation.

## Next

Claim `thompson-group-pnk.1` before writing the computational design note.

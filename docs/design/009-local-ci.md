# Local CI Gates

Bead: `thompson-group-pnk.15`

## Purpose

The default computational validation command is:

```text
scripts/check_all.sh
```

It is local-only and does not add GitHub or remote automation.

## Gates

The all-up script checks:

- line counts for project-authored text, code, report, and script files;
- ASCII cleanliness for project-authored files;
- Julia package tests through `Pkg.test()`;
- report compilation through `scripts/check_report.sh`.

The line-count ceiling is `220` by default. This enforces the project's
roughly-200-line sharding target while allowing small header and index
overhead.

## Subgate

`scripts/check_report.sh` remains the report-specific gate. It checks report
shard line counts and builds `report.tex` into `build/report/report.pdf`.

## Usage

Run the all-up gate before closing computational beads, and name it in the
handoff or Beads note.

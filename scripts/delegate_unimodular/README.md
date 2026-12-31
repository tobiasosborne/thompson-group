# scripts/delegate_unimodular/

Python scripts written by the delegated prover whose report is archived in
`notes/009`-`notes/011` (bead `thompson-group-1m8`). They implement the
finite exact test of delegate Section 7 and are kept for reproducibility of
the delegate table in Section 7.4. They are not part of the Julia package and
are not run by `scripts/check_all.sh`.

Status: delegate-authored, not line-reviewed. Outputs reproduced by the
session agent on 2026-12-31 with Python 3:

- `python3 -c "import prover_cert as c; [c.test(n, 2) for n in (6, 7, 8, 9)]"`
  printed pairs and solutions `4 6`, `0 0`, `32 20`, `135 315`.
- `c.test(8, 3)` and `c.test(9, 3)` printed `4 0` and `3 0`; `c.test(10, 3)`
  stopped at a relation, as the delegate reports (its `SEPARATION` line).
- `c.test(12, 5)` and `c.test(13, 5)` printed `6 0` and `0 0`.
- `python3 prover_verify.py` printed `verified coordinates` for trace 2,
  sizes 9 to 12, in about 20 seconds.

`prover_orbits.py` (size 13, trace 2) and the full `__main__` loop of
`prover_cert.py` were not rerun.

# 2026-05-18 H4 Exact Generator Fixtures Handoff

Bead: `thompson-group-yx3.3`.

## Completed

Added executable q=4 Hecke fixtures over the existing exact `Qsqrt2` and
`PSL2Element` infrastructure:

- `src/h4_hecke.jl`
- `test/h4_hecke_fixtures_test.jl`
- `report/34-h4-exact-generator-fixtures.tex`
- `docs/worklog/037-2026-05-18-h4-exact-generator-fixtures.md`

The API is intentionally small: `h4_domain()`, `h4_S_matrix()`,
`h4_T_matrix()`, `h4_rho_matrix()`, `h4_S()`, `h4_T()`,
`h4_generators()`, and `h4_rho()`.

## Checked Claims

- `S = [0 -1; 1 0]`, `T = [1 sqrt2; 0 1]`, and `rho = T*S`.
- The raw matrix computation has `(T*S)^4 = -I`.
- In `PSL2Element` projective equality, `S^2 = 1` and `(T*S)^4 = 1`.
- The point actions `T(0)=sqrt2`, `T(infty)=infty`, `S(1)=-1`,
  `S(0)=infty`, and `S(infty)=0` pass exactly.

## Validation Gates

- `S`: provenance constant points to local report/source PDFs from yx3.2.
- `D`: no new terms beyond existing H4/Qsqrt2/PSL2 conventions.
- `M`: relations are checked by exact matrix arithmetic in tests.
- `C`: targeted H4 tests and full Julia package tests passed.
- `R`: parent agent review still needed for this bead.
- `B`: `scripts/check_all.sh` passed, including report build.

## Blockers

None for the fixture layer. The next work should build tessellation numerics
without broadening this bead into an ambient `PSL_2(Zsqrt2)` theorem.

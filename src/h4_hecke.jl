# Literate fixture layer for bead thompson-group-yx3.3.
# It implements the q=4 Hecke generators fixed in CONVENTIONS.md and
# report/33-h4-conventions-generators.tex, then leaves all tessellation and
# piecewise-H4 questions to later beads.
const H4_GENERATOR_SOURCE = (
    "report/33-h4-conventions-generators.tex:4-38",
    "references/papers/ShortWalker2016-geodesic-rosen-continued-fractions-arxiv.pdf:p.1",
    "references/papers/BesbesHbaibJellali2024-quasi-periodic-rosen-continued-fractions-springer.pdf:pp.1-2",
)

"""
    h4_domain(; breakpoint_policy=qsqrt2_breakpoint_policy([]))

Return the exact `Qsqrt2` domain used for H4 generator fixtures. The empty
breakpoint policy is deliberate: this layer checks group relations and actions,
not a future PPH4 breakpoint set.
"""
function h4_domain(; breakpoint_policy=qsqrt2_breakpoint_policy([]))
    return NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = breakpoint_policy,
    )
end

"""
    h4_S_matrix(), h4_T_matrix(), h4_rho_matrix()

Return raw determinant-one matrices over `Z[sqrt2]` for Short-Walker's
`sigma`, `tau_4`, and `rho = tau_4 sigma`. These are raw representatives;
`PSL2Element` may normalize by the central sign.
"""
h4_S_matrix() = (zsqrt2(0), -zsqrt2(1), zsqrt2(1), zsqrt2(0))

h4_T_matrix() = (zsqrt2(1), zsqrt2(0, 1), zsqrt2(0), zsqrt2(1))

h4_rho_matrix() = (zsqrt2(0, 1), -zsqrt2(1), zsqrt2(1), zsqrt2(0))

"""
    h4_S([domain]), h4_T([domain]), h4_rho([domain])

Return exact `PSL2Element` fixtures for H4. With the project product
convention, `h4_rho(domain) == h4_T(domain) * h4_S(domain)`.
"""
h4_S(domain::NumberFieldDomain{Qsqrt2Backend}=h4_domain()) =
    PSL2Element(domain, h4_S_matrix())

h4_T(domain::NumberFieldDomain{Qsqrt2Backend}=h4_domain()) =
    PSL2Element(domain, h4_T_matrix())

function h4_generators(domain::NumberFieldDomain{Qsqrt2Backend}=h4_domain())
    return (S = h4_S(domain), T = h4_T(domain))
end

h4_rho(domain::NumberFieldDomain{Qsqrt2Backend}=h4_domain()) =
    h4_T(domain) * h4_S(domain)

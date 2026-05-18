using Test
using ThompsonGroup

# Literate tests for bead thompson-group-yx3.3. They make the H4 convention
# executable by checking the sourced q=4 Hecke matrices, the PSL relations
# `S^2 = 1` and `(T*S)^4 = 1`, and hand-checkable projective actions.
function _h4_power(element, exponent)
    result = psl2_identity(element.domain)
    for _ in 1:exponent
        result = element * result
    end
    return result
end

function _h4_test_raw_mul(left, right)
    a, b, c, d = left
    e, f, g, h = right
    return (
        a * e + b * g,
        a * f + b * h,
        c * e + d * g,
        c * f + d * h,
    )
end

@testset "H4 Hecke exact generator fixtures" begin
    source = (
        "report/33-h4-conventions-generators.tex:4-38",
        "references/papers/ShortWalker2016-geodesic-rosen-continued-fractions-arxiv.pdf:p.1",
        "references/papers/BesbesHbaibJellali2024-quasi-periodic-rosen-continued-fractions-springer.pdf:pp.1-2",
    )
    domain = h4_domain()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)
    lambda = zsqrt2(0, 1)
    identity = psl2_identity(domain)

    @test H4_GENERATOR_SOURCE == source
    @test h4_S_matrix() == (z0, -z1, z1, z0)
    @test h4_T_matrix() == (z1, lambda, z0, z1)
    @test h4_rho_matrix() == (lambda, -z1, z1, z0)
    @test det2(domain, h4_S_matrix()) == z1
    @test det2(domain, h4_T_matrix()) == z1
    @test det2(domain, h4_rho_matrix()) == z1

    generators = h4_generators(domain)
    @test generators.S == h4_S(domain)
    @test generators.T == h4_T(domain)
    @test center_equivalent(domain, psl2_matrix(generators.S), h4_S_matrix())
    @test center_equivalent(domain, psl2_matrix(generators.T), h4_T_matrix())
    @test h4_rho(domain) == generators.T * generators.S
    @test center_equivalent(domain, psl2_matrix(h4_rho(domain)), h4_rho_matrix())

    @test generators.S * generators.S == identity
    @test _h4_power(h4_rho(domain), 4) == identity

    # The projective relation comes from the central quotient; the raw
    # matrix product is still `-I`.
    raw_rho_four = _h4_test_raw_mul(
        h4_rho_matrix(),
        _h4_test_raw_mul(
            h4_rho_matrix(),
            _h4_test_raw_mul(h4_rho_matrix(), h4_rho_matrix()),
        ),
    )
    @test raw_rho_four == (-z1, z0, z0, -z1)
end

@testset "H4 Hecke projective actions" begin
    domain = h4_domain()
    zero = affine_point(domain, qsqrt2(0))
    one = affine_point(domain, qsqrt2(1))
    neg_one = affine_point(domain, qsqrt2(-1))
    lambda = affine_point(domain, qsqrt2(0, 1))
    infinity = infinity_point(domain)

    @test h4_T(domain) * zero == lambda
    @test h4_T(domain) * infinity == infinity
    @test h4_S(domain) * one == neg_one
    @test h4_S(domain) * zero == infinity
    @test h4_S(domain) * infinity == zero
    @test h4_rho(domain) * one == h4_T(domain) * (h4_S(domain) * one)
end

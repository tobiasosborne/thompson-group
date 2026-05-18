using Test
using ThompsonGroup

struct Qsqrt2TestOrderPolicy <: EmbeddingOrderPolicy end

struct Qsqrt2TestBreakpointPolicy <: BreakpointPolicy end

function qsqrt2_test_domain()
    return NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = Qsqrt2TestOrderPolicy(),
        breakpoint_policy = Qsqrt2TestBreakpointPolicy(),
    )
end

@testset "Qsqrt2 exact arithmetic" begin
    s = zsqrt2(0, 1)

    @test s * s == zsqrt2(2)
    @test zsqrt2(1, 1) * zsqrt2(3, -1) == zsqrt2(1, 2)
    @test -zsqrt2(1, -2) == zsqrt2(-1, 2)
    @test qsqrt2(1 // 2, 3 // 4) + qsqrt2(1 // 2, -3 // 4) == qsqrt2(1)
    @test inv(qsqrt2(1, 1)) == qsqrt2(-1, 1)
    @test qsqrt2(1, 1) * inv(qsqrt2(1, -1)) == qsqrt2(-3, -2)
    @test zsqrt2(2, -1) == qsqrt2(2, -1)
    @test hash(zsqrt2(2, -1)) == hash(qsqrt2(2, -1))
    @test_throws ArgumentError inv(qsqrt2(0))
end

@testset "Qsqrt2 number-field domain methods" begin
    domain = qsqrt2_test_domain()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)
    identity = (z1, z0, z0, z1)
    neg_identity = (-z1, z0, z0, -z1)
    translation = (z1, zsqrt2(1, 1), z0, z1)

    @test coefficient_type(domain) === Qsqrt2Integer
    @test fraction_type(domain) === Qsqrt2Element
    @test domain_zero(domain) == z0
    @test domain_one(domain) == z1
    @test exact_equal(domain, zsqrt2(3, -2), qsqrt2(3, -2))
    @test !exact_equal(domain, zsqrt2(3, -2), qsqrt2(3, 2))

    @test det2(domain, identity) == z1
    @test det2(domain, translation) == z1
    @test inverse2(domain, translation) == (z1, zsqrt2(-1, -1), z0, z1)
    @test normalize_psl2_matrix(domain, neg_identity) == identity
    @test center_equivalent(domain, identity, neg_identity)
    @test !center_equivalent(domain, identity, translation)
    @test_throws ArgumentError det2(domain, (qsqrt2(1), z0, z0, z1))
    @test_throws ArgumentError inverse2(domain, (zsqrt2(2), z0, z0, z1))
end

@testset "Qsqrt2 projective and PSL2 integration" begin
    domain = qsqrt2_test_domain()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)
    translation = PSL2Element(domain, z1, zsqrt2(1, 1), z0, z1)
    identity = psl2_identity(domain)
    infinity = infinity_point(domain)

    point = ProjectivePoint(domain, zsqrt2(1, 1), zsqrt2(1, -1))
    @test affine_coordinate(point) == qsqrt2(-3, -2)
    @test point == ProjectivePoint(domain, qsqrt2(-6, -4), qsqrt2(2))
    @test projective_coordinates(infinity) == (qsqrt2(1), qsqrt2(0))
    @test is_infinity(ProjectivePoint(domain, zsqrt2(5, -3), z0))

    @test affine_coordinate(translation * affine_point(domain, qsqrt2(3, 1))) ==
          qsqrt2(4, 2)
    @test translation * infinity == infinity
    @test inv(translation) * translation == identity
    @test translation * inv(translation) == identity
    @test PSL2Element(domain, -z1, z0, z0, -z1) == identity
    @test_throws ArgumentError PSL2Element(domain, qsqrt2(1), z0, z0, z1)

    @test_throws DomainInterfaceError compare_projective_pairs(
        domain,
        (z0, z1),
        (z1, z1),
    )
    @test_throws DomainInterfaceError is_breakpoint(domain, (z0, z1))
end

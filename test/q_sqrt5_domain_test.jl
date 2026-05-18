using Test
using ThompsonGroup

struct Qsqrt5TestOrderPolicy <: EmbeddingOrderPolicy end

struct Qsqrt5TestBreakpointPolicy <: BreakpointPolicy end

function qsqrt5_test_domain()
    return NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = Qsqrt5TestOrderPolicy(),
        breakpoint_policy = Qsqrt5TestBreakpointPolicy(),
    )
end

@testset "Qsqrt5 exact arithmetic" begin
    phi = zsqrt5(0, 1)

    @test phi * phi == zsqrt5(1, 1)
    @test zsqrt5(1, 1) * zsqrt5(2, -1) == zsqrt5(1)
    @test -zsqrt5(1, -2) == zsqrt5(-1, 2)
    @test qsqrt5(1 // 2, 3 // 4) + qsqrt5(1 // 2, -3 // 4) == qsqrt5(1)
    @test inv(qsqrt5(0, 1)) == qsqrt5(-1, 1)
    @test inv(qsqrt5(1, 1)) == qsqrt5(2, -1)
    @test inv(qsqrt5(2, 1)) == qsqrt5(3 // 5, -1 // 5)
    @test zsqrt5(2, -1) == qsqrt5(2, -1)
    @test hash(zsqrt5(2, -1)) == hash(qsqrt5(2, -1))
    @test_throws ArgumentError inv(qsqrt5(0))
end

@testset "Qsqrt5 number-field domain methods" begin
    domain = qsqrt5_test_domain()
    z0 = zsqrt5(0)
    z1 = zsqrt5(1)
    identity = (z1, z0, z0, z1)
    neg_identity = (-z1, z0, z0, -z1)
    translation = (z1, zsqrt5(1, 1), z0, z1)

    @test coefficient_type(domain) === Qsqrt5Integer
    @test fraction_type(domain) === Qsqrt5Element
    @test domain_zero(domain) == z0
    @test domain_one(domain) == z1
    @test exact_equal(domain, zsqrt5(3, -2), qsqrt5(3, -2))
    @test !exact_equal(domain, zsqrt5(3, -2), qsqrt5(3, 2))

    @test det2(domain, identity) == z1
    @test det2(domain, translation) == z1
    @test inverse2(domain, translation) == (z1, zsqrt5(-1, -1), z0, z1)
    @test normalize_psl2_matrix(domain, neg_identity) == identity
    @test center_equivalent(domain, identity, neg_identity)
    @test !center_equivalent(domain, identity, translation)
    @test_throws ArgumentError det2(domain, (qsqrt5(1), z0, z0, z1))
    @test_throws ArgumentError inverse2(domain, (zsqrt5(2), z0, z0, z1))
end

@testset "Qsqrt5 projective and PSL2 integration" begin
    domain = qsqrt5_test_domain()
    z0 = zsqrt5(0)
    z1 = zsqrt5(1)
    translation = PSL2Element(domain, z1, zsqrt5(1, 1), z0, z1)
    identity = psl2_identity(domain)
    infinity = infinity_point(domain)

    point = ProjectivePoint(domain, zsqrt5(2, 1), zsqrt5(1, 1))
    @test affine_coordinate(point) == qsqrt5(3, -1)
    @test point == ProjectivePoint(domain, qsqrt5(6, -2), qsqrt5(2))
    @test projective_coordinates(infinity) == (qsqrt5(1), qsqrt5(0))
    @test is_infinity(ProjectivePoint(domain, zsqrt5(5, -3), z0))

    @test affine_coordinate(translation * affine_point(domain, qsqrt5(1, -1))) ==
          qsqrt5(2)
    @test translation * infinity == infinity
    @test inv(translation) * translation == identity
    @test translation * inv(translation) == identity
    @test PSL2Element(domain, -z1, z0, z0, -z1) == identity
    @test_throws ArgumentError PSL2Element(domain, qsqrt5(1), z0, z0, z1)

    @test_throws DomainInterfaceError compare_projective_pairs(
        domain,
        (z0, z1),
        (z1, z1),
    )
    @test_throws DomainInterfaceError is_breakpoint(domain, (z0, z1))
end

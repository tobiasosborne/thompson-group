using Test
using ThompsonGroup

function qsqrt5_psl2_fixture_domain()
    return NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = PositiveSqrt5Order(),
        breakpoint_policy = qsqrt5_breakpoint_policy([]),
    )
end

function qsqrt5_psl2_fixture_matrices()
    z0 = zsqrt5(0)
    z1 = zsqrt5(1)
    alpha = zsqrt5(1, 1)
    translation = (z1, alpha, z0, z1)
    lower_shear = (z1, z0, alpha, z1)
    composite = (z1 + alpha * alpha, alpha, alpha, z1)
    return (alpha = alpha, translation = translation, lower_shear = lower_shear, composite = composite)
end

@testset "Qsqrt5 PSL2 fixture determinants and normalization" begin
    domain = qsqrt5_psl2_fixture_domain()
    fixtures = qsqrt5_psl2_fixture_matrices()
    z0 = zsqrt5(0)
    z1 = zsqrt5(1)

    @test fixtures.alpha * fixtures.alpha == zsqrt5(2, 3)
    @test det2(domain, fixtures.translation) == z1
    @test det2(domain, fixtures.lower_shear) == z1
    @test det2(domain, fixtures.composite) == z1

    translation = PSL2Element(domain, fixtures.translation)
    lower_shear = PSL2Element(domain, fixtures.lower_shear)
    composite = PSL2Element(domain, fixtures.composite)
    neg_composite = PSL2Element(domain, map(-, fixtures.composite))

    @test translation * lower_shear == composite
    @test inv(translation) * translation == psl2_identity(domain)
    @test translation * inv(translation) == psl2_identity(domain)
    @test inv(lower_shear) * lower_shear == psl2_identity(domain)
    @test inv(composite) * composite == psl2_identity(domain)
    @test neg_composite == composite
    @test center_equivalent(domain, fixtures.composite, map(-, fixtures.composite))
    @test psl2_matrix(composite) == fixtures.composite

    @test_throws ArgumentError PSL2Element(domain, (qsqrt5(1), z0, z0, z1))
    @test_throws ArgumentError PSL2Element(domain, (z1, qsqrt5(1, 1), z0, z1))
end

@testset "Qsqrt5 PSL2 fixture projective actions" begin
    domain = qsqrt5_psl2_fixture_domain()
    fixtures = qsqrt5_psl2_fixture_matrices()

    translation = PSL2Element(domain, fixtures.translation)
    lower_shear = PSL2Element(domain, fixtures.lower_shear)
    composite = PSL2Element(domain, fixtures.composite)

    one = affine_point(domain, qsqrt5(1))
    one_minus_phi = affine_point(domain, qsqrt5(1, -1))
    infinity = infinity_point(domain)

    @test affine_coordinate(translation * one_minus_phi) == qsqrt5(2)
    @test translation * infinity == infinity
    @test affine_coordinate(lower_shear * infinity) == qsqrt5(2, -1)
    @test affine_coordinate(lower_shear * one) == qsqrt5(3 // 5, -1 // 5)
    @test affine_coordinate(composite * one) == qsqrt5(8 // 5, 4 // 5)
    @test composite * one == translation * (lower_shear * one)
end

@testset "Qsqrt5 exact PSL2 domain contract checks" begin
    domain = qsqrt5_psl2_fixture_domain()
    fixtures = qsqrt5_psl2_fixture_matrices()
    z0 = zsqrt5(0)
    z1 = zsqrt5(1)

    translation = PSL2Element(domain, fixtures.translation)
    lower_shear = PSL2Element(domain, fixtures.lower_shear)
    composite = translation * lower_shear
    center = PSL2Element(domain, -z1, z0, z0, -z1)
    identity = psl2_identity(domain)

    points = (
        affine_point(domain, qsqrt5(0)),
        affine_point(domain, qsqrt5(1, -1)),
        ProjectivePoint(domain, zsqrt5(2, 1), zsqrt5(1, 1)),
        infinity_point(domain),
    )

    for point in points
        @test composite * point == translation * (lower_shear * point)
        @test inv(composite) * (composite * point) == point
        @test composite * (inv(composite) * point) == point
        @test center * point == point
        @test PSL2Element(domain, map(-, psl2_matrix(composite))) * point ==
              composite * point
    end

    @test center == identity
    @test PSL2Element(domain, map(-, psl2_matrix(composite))) == composite
    @test_throws ArgumentError PSL2Element(domain, zsqrt5(2), z0, z0, z1)
end

using Test
using ThompsonGroup

function qsqrt2_psl2_fixture_domain()
    return NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = qsqrt2_breakpoint_policy([]),
    )
end

function qsqrt2_psl2_fixture_matrices()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)
    alpha = zsqrt2(1, 1)
    translation = (z1, alpha, z0, z1)
    lower_shear = (z1, z0, alpha, z1)
    composite = (z1 + alpha * alpha, alpha, alpha, z1)
    return (alpha = alpha, translation = translation, lower_shear = lower_shear, composite = composite)
end

@testset "Qsqrt2 PSL2 fixture determinants and normalization" begin
    domain = qsqrt2_psl2_fixture_domain()
    fixtures = qsqrt2_psl2_fixture_matrices()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)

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

    @test_throws ArgumentError PSL2Element(domain, (qsqrt2(1), z0, z0, z1))
    @test_throws ArgumentError PSL2Element(domain, (z1, qsqrt2(1, 1), z0, z1))
end

@testset "Qsqrt2 PSL2 fixture projective actions" begin
    domain = qsqrt2_psl2_fixture_domain()
    fixtures = qsqrt2_psl2_fixture_matrices()

    translation = PSL2Element(domain, fixtures.translation)
    lower_shear = PSL2Element(domain, fixtures.lower_shear)
    composite = PSL2Element(domain, fixtures.composite)

    one = affine_point(domain, qsqrt2(1))
    two_minus_sqrt2 = affine_point(domain, qsqrt2(2, -1))
    infinity = infinity_point(domain)

    @test affine_coordinate(translation * two_minus_sqrt2) == qsqrt2(3)
    @test translation * infinity == infinity
    @test affine_coordinate(lower_shear * infinity) == qsqrt2(-1, 1)
    @test affine_coordinate(lower_shear * one) == qsqrt2(1, -1 // 2)
    @test affine_coordinate(composite * one) == qsqrt2(2, 1 // 2)
    @test composite * one == translation * (lower_shear * one)
end

@testset "Qsqrt2 exact PSL2 domain contract checks" begin
    domain = qsqrt2_psl2_fixture_domain()
    fixtures = qsqrt2_psl2_fixture_matrices()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)

    translation = PSL2Element(domain, fixtures.translation)
    lower_shear = PSL2Element(domain, fixtures.lower_shear)
    composite = translation * lower_shear
    center = PSL2Element(domain, -z1, z0, z0, -z1)
    identity = psl2_identity(domain)

    points = (
        affine_point(domain, qsqrt2(0)),
        affine_point(domain, qsqrt2(1, -1)),
        ProjectivePoint(domain, zsqrt2(2, 1), zsqrt2(1, -1)),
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
    @test_throws ArgumentError PSL2Element(domain, zsqrt2(2), z0, z0, z1)
end

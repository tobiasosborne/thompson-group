using Test
using ThompsonGroup

function _q_sqrt2_piecewise_fixture()
    z0 = zsqrt2(0)
    z1 = zsqrt2(1)
    sqrt2 = zsqrt2(0, 1)
    alpha = zsqrt2(1, 1)

    allowed = [
        (zsqrt2(-1, -1), z1),
        (zsqrt2(0, -1), z1),
        (zsqrt2(-1), z1),
        (z0, z1),
        (z1, z1),
        (sqrt2, z1),
        (alpha, z1),
        (zsqrt2(2, 1), z1),
        (zsqrt2(1, 2), z1),
        (z1, z0),
    ]
    domain = NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = qsqrt2_breakpoint_policy(allowed),
    )
    partition = CyclicPartition(
        domain,
        [(z0, z1), (z1, z1), (sqrt2, z1), (z1, z0)],
    )
    translation = PSL2Element(domain, (z1, alpha, z0, z1))
    identity = psl2_identity(domain)

    return (
        domain = domain,
        partition = partition,
        translation = translation,
        identity = identity,
        map = PiecewiseProjectiveMap(partition, fill(translation, length(partition))),
    )
end

@testset "Qsqrt2 piecewise projective translation validates" begin
    fixture = _q_sqrt2_piecewise_fixture()
    domain = fixture.domain
    map = fixture.map

    @test cyclic_breakpoints(source_partition(map)) == (
        affine_point(domain, qsqrt2(0)),
        affine_point(domain, qsqrt2(1)),
        affine_point(domain, qsqrt2(0, 1)),
        infinity_point(domain),
    )
    @test cyclic_breakpoints(image_partition(map)) == (
        affine_point(domain, qsqrt2(1, 1)),
        affine_point(domain, qsqrt2(2, 1)),
        affine_point(domain, qsqrt2(1, 2)),
        infinity_point(domain),
    )
    @test all(piece -> piece == fixture.translation, piece_elements(map))

    @test map * affine_point(domain, qsqrt2(0)) == affine_point(domain, qsqrt2(1, 1))
    @test map * affine_point(domain, qsqrt2(1)) == affine_point(domain, qsqrt2(2, 1))
    @test map * infinity_point(domain) == infinity_point(domain)
    @test affine_coordinate(map * affine_point(domain, qsqrt2(1, -1))) == qsqrt2(2)
end

@testset "Qsqrt2 piecewise projective continuity is exact" begin
    fixture = _q_sqrt2_piecewise_fixture()
    pieces = collect(piece_elements(fixture.map))
    pieces[2] = fixture.identity

    @test_throws ArgumentError PiecewiseProjectiveMap(fixture.partition, pieces)
end

@testset "Qsqrt2 piecewise projective refinement" begin
    fixture = _q_sqrt2_piecewise_fixture()
    domain = fixture.domain

    preimage_zero = affine_point(domain, qsqrt2(-1, -1))
    refined_partition = refine_partition(fixture.partition, [preimage_zero])
    refined_map = refine_map(fixture.map, refined_partition)

    @test length(source_partition(refined_map)) == 5
    @test refined_map == fixture.map
    @test common_refinement(fixture.partition, source_partition(refined_map)) == refined_partition
    @test coalesce_adjacent(refined_map) == fixture.map
    @test_throws ArgumentError refine_partition(fixture.partition, [affine_point(domain, qsqrt2(-2))])
end

@testset "Qsqrt2 piecewise projective composition with identity" begin
    fixture = _q_sqrt2_piecewise_fixture()
    identity_map = PiecewiseProjectiveMap(
        fixture.partition,
        fill(fixture.identity, length(fixture.partition)),
    )

    @test fixture.map * identity_map == fixture.map
    @test identity_map * fixture.map == fixture.map
end

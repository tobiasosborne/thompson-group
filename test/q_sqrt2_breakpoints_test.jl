using Test
using ThompsonGroup

struct Qsqrt2BreakpointTestOrder <: EmbeddingOrderPolicy end

function explicit_qsqrt2_domain(points)
    return NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = qsqrt2_breakpoint_policy(points),
    )
end

@testset "ExplicitQsqrt2Breakpoints exact membership" begin
    policy = qsqrt2_breakpoint_policy([
        (zsqrt2(0), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(1)),
        (zsqrt2(0, 1), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(0)),
        (zsqrt2(2), zsqrt2(2)),
    ])
    domain = NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = PositiveSqrt2Order(),
        breakpoint_policy = policy,
    )

    @test length(explicit_qsqrt2_breakpoints(policy)) == 4
    @test is_breakpoint(domain, (zsqrt2(0), zsqrt2(1)))
    @test is_breakpoint(domain, (zsqrt2(2), zsqrt2(2)))
    @test is_breakpoint(domain, (zsqrt2(0, 2), zsqrt2(2)))
    @test is_breakpoint(domain, infinity_point(domain))
    @test !is_breakpoint(domain, (zsqrt2(2), zsqrt2(1)))
    @test !is_breakpoint(domain, ("bad", "point"))

    point_policy = qsqrt2_breakpoint_policy(domain, [affine_point(domain, qsqrt2(1))])
    @test explicit_qsqrt2_breakpoints(point_policy) == ((qsqrt2(1), qsqrt2(1)),)
end

@testset "ExplicitQsqrt2Breakpoints are finite whitelists, not action-closed" begin
    small_domain = explicit_qsqrt2_domain([
        (zsqrt2(1), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(0)),
    ])
    translation = PSL2Element(small_domain, (zsqrt2(1), zsqrt2(1), zsqrt2(0), zsqrt2(1)))
    seed = affine_point(small_domain, qsqrt2(1))
    image = translation * seed

    @test image == affine_point(small_domain, qsqrt2(2))
    @test is_breakpoint(small_domain, seed)
    @test !is_breakpoint(small_domain, image)

    enlarged_domain = explicit_qsqrt2_domain([
        (zsqrt2(1), zsqrt2(1)),
        (zsqrt2(2), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(0)),
    ])
    enlarged_translation =
        PSL2Element(enlarged_domain, (zsqrt2(1), zsqrt2(1), zsqrt2(0), zsqrt2(1)))
    enlarged_seed = affine_point(enlarged_domain, qsqrt2(1))

    @test is_breakpoint(enlarged_domain, enlarged_translation * enlarged_seed)
end

@testset "ExplicitQsqrt2Breakpoints cyclic partitions" begin
    domain = explicit_qsqrt2_domain([
        (zsqrt2(0), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(1)),
        (zsqrt2(0, 1), zsqrt2(1)),
        (zsqrt2(1), zsqrt2(0)),
    ])

    partition = CyclicPartition(
        domain,
        [(zsqrt2(1), zsqrt2(0)), (zsqrt2(0, 1), zsqrt2(1)), (zsqrt2(0), zsqrt2(1))],
    )
    points = cyclic_breakpoints(partition)

    @test points == (
        affine_point(domain, qsqrt2(0)),
        affine_point(domain, qsqrt2(0, 1)),
        infinity_point(domain),
    )
    @test interval_index(partition, affine_point(domain, qsqrt2(1))) == 1
    @test_throws ArgumentError CyclicPartition(
        domain,
        [(zsqrt2(0), zsqrt2(1)), (zsqrt2(2), zsqrt2(1)), (zsqrt2(1), zsqrt2(0))],
    )

    unsupported = NumberFieldDomain(
        Qsqrt2Backend();
        order_policy = Qsqrt2BreakpointTestOrder(),
        breakpoint_policy = breakpoint_policy(domain),
    )
    @test_throws DomainInterfaceError is_breakpoint(unsupported, (zsqrt2(0), zsqrt2(1)))
end

@testset "ExplicitQsqrt2Breakpoints rejects non-projective policy points" begin
    @test_throws ArgumentError qsqrt2_breakpoint_policy([(zsqrt2(0), zsqrt2(0))])
    @test_throws ArgumentError qsqrt2_breakpoint_policy([(zsqrt2(1),)])
end

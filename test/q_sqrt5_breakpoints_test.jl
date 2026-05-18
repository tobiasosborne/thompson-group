using Test
using ThompsonGroup

struct Qsqrt5BreakpointTestOrder <: EmbeddingOrderPolicy end

function explicit_qsqrt5_domain(points)
    return NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = PositiveSqrt5Order(),
        breakpoint_policy = qsqrt5_breakpoint_policy(points),
    )
end

@testset "ExplicitQsqrt5Breakpoints exact membership" begin
    policy = qsqrt5_breakpoint_policy([
        (zsqrt5(0), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(1)),
        (zsqrt5(0, 1), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(0)),
        (zsqrt5(2), zsqrt5(2)),
    ])
    domain = NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = PositiveSqrt5Order(),
        breakpoint_policy = policy,
    )

    @test length(explicit_qsqrt5_breakpoints(policy)) == 4
    @test is_breakpoint(domain, (zsqrt5(0), zsqrt5(1)))
    @test is_breakpoint(domain, (zsqrt5(2), zsqrt5(2)))
    @test is_breakpoint(domain, (zsqrt5(0, 2), zsqrt5(2)))
    @test is_breakpoint(domain, infinity_point(domain))
    @test !is_breakpoint(domain, (zsqrt5(2), zsqrt5(1)))
    @test !is_breakpoint(domain, ("bad", "point"))

    point_policy = qsqrt5_breakpoint_policy(domain, [affine_point(domain, qsqrt5(1))])
    @test explicit_qsqrt5_breakpoints(point_policy) == ((qsqrt5(1), qsqrt5(1)),)
end

@testset "ExplicitQsqrt5Breakpoints are finite whitelists, not action-closed" begin
    small_domain = explicit_qsqrt5_domain([
        (zsqrt5(1), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(0)),
    ])
    translation = PSL2Element(small_domain, (zsqrt5(1), zsqrt5(1), zsqrt5(0), zsqrt5(1)))
    seed = affine_point(small_domain, qsqrt5(1))
    image = translation * seed

    @test image == affine_point(small_domain, qsqrt5(2))
    @test is_breakpoint(small_domain, seed)
    @test !is_breakpoint(small_domain, image)

    enlarged_domain = explicit_qsqrt5_domain([
        (zsqrt5(1), zsqrt5(1)),
        (zsqrt5(2), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(0)),
    ])
    enlarged_translation =
        PSL2Element(enlarged_domain, (zsqrt5(1), zsqrt5(1), zsqrt5(0), zsqrt5(1)))
    enlarged_seed = affine_point(enlarged_domain, qsqrt5(1))

    @test is_breakpoint(enlarged_domain, enlarged_translation * enlarged_seed)
end

@testset "ExplicitQsqrt5Breakpoints cyclic partitions" begin
    domain = explicit_qsqrt5_domain([
        (zsqrt5(0), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(1)),
        (zsqrt5(0, 1), zsqrt5(1)),
        (zsqrt5(1), zsqrt5(0)),
    ])

    partition = CyclicPartition(
        domain,
        [(zsqrt5(1), zsqrt5(0)), (zsqrt5(0, 1), zsqrt5(1)), (zsqrt5(0), zsqrt5(1))],
    )
    points = cyclic_breakpoints(partition)

    @test points == (
        affine_point(domain, qsqrt5(0)),
        affine_point(domain, qsqrt5(0, 1)),
        infinity_point(domain),
    )
    @test interval_index(partition, affine_point(domain, qsqrt5(1))) == 1
    @test_throws ArgumentError CyclicPartition(
        domain,
        [(zsqrt5(0), zsqrt5(1)), (zsqrt5(2), zsqrt5(1)), (zsqrt5(1), zsqrt5(0))],
    )

    unsupported = NumberFieldDomain(
        Qsqrt5Backend();
        order_policy = Qsqrt5BreakpointTestOrder(),
        breakpoint_policy = breakpoint_policy(domain),
    )
    @test_throws DomainInterfaceError is_breakpoint(unsupported, (zsqrt5(0), zsqrt5(1)))
end

@testset "ExplicitQsqrt5Breakpoints rejects non-projective policy points" begin
    @test_throws ArgumentError qsqrt5_breakpoint_policy([(zsqrt5(0), zsqrt5(0))])
    @test_throws ArgumentError qsqrt5_breakpoint_policy([(zsqrt5(1),)])
end

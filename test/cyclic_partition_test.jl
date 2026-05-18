using Test
using ThompsonGroup

@testset "CyclicPartition" begin
    partition = CyclicPartition(ZZ, [(1, 0), (0, 1), (-1, 1), (1, 1)])
    points = cyclic_breakpoints(partition)
    intervals = cyclic_intervals(partition)
    infinity = infinity_point(ZZ)

    @test length(partition) == 4
    @test points == (
        ProjectivePoint(ZZ, -1, 1),
        ProjectivePoint(ZZ, 0, 1),
        ProjectivePoint(ZZ, 1, 1),
        infinity,
    )
    @test length(intervals) == 4
    @test interval_endpoints(intervals[1]) == (points[1], points[2])
    @test interval_endpoints(intervals[4]) == (points[4], points[1])
    @test endpoint_convention(partition) === :left_closed_right_open
    @test !is_wrap_interval(partition, intervals[1])
    @test is_wrap_interval(partition, intervals[4])

    @test interval_index(partition, ProjectivePoint(ZZ, -1, 1)) == 1
    @test interval_index(partition, ProjectivePoint(ZZ, 0, 1)) == 2
    @test interval_index(partition, ProjectivePoint(ZZ, 1, 2)) == 2
    @test interval_index(partition, ProjectivePoint(ZZ, 2, 1)) == 3
    @test interval_index(partition, infinity) == 4
    @test interval_index(partition, ProjectivePoint(ZZ, -2, 1)) == 4

    no_infinity = CyclicPartition(ZZ, [(-1, 1), (1, 1)])
    @test interval_index(no_infinity, infinity) == 2
    refined = refine_partition(no_infinity, [(0, 1), (1, 0), (0, 2)])
    @test cyclic_breakpoints(refined) == points
    @test refine_partition(refined, [(0, 1)]) == refined

    @test_throws ArgumentError CyclicPartition(ZZ, [])
    @test_throws ArgumentError CyclicPartition(ZZ, [(0, 1), (0, 2)])
    @test_throws ArgumentError CyclicPartition(ZZ, [("bad", "point")])
end

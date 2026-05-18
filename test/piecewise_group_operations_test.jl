using Test
using ThompsonGroup

function _rotate_points(points, steps)
    n = length(points)
    return [points[mod1(index + steps, n)] for index in 1:n]
end

@testset "piecewise group operations" begin
    source = [(-1, 1), (0, 1), (1, 1), (1, 0)]
    partition = CyclicPartition(ZZ, source)
    refined_partition = refine_partition(partition, [(1, 2)])

    identity = psl2_identity(ZZ)
    a = psl2z_a()
    identity_map = PiecewiseProjectiveMap(partition, fill(identity, length(partition)))
    refined_identity = PiecewiseProjectiveMap(refined_partition, fill(identity, length(refined_partition)))
    global_a = PiecewiseProjectiveMap(partition, fill(a, length(partition)))

    shift_one = PiecewiseProjectiveMap(partition, _edge_piece_sequence(source, _rotate_points(source, 1)))
    shift_two = PiecewiseProjectiveMap(partition, _edge_piece_sequence(source, _rotate_points(source, 2)))

    @test compose(identity_map, shift_one) == shift_one
    @test compose(shift_one, identity_map) == shift_one
    @test shift_one * inv(shift_one) == identity_map
    @test inv(shift_one) * shift_one == identity_map
    @test (shift_one * shift_two) * global_a == shift_one * (shift_two * global_a)

    common = common_refinement(source_partition(identity_map), source_partition(refined_identity))
    @test common == refined_partition
    @test refined_identity == identity_map

    refined_shift = refine_map(shift_one, refined_partition)
    @test refined_shift == shift_one
    @test length(source_partition(refined_shift)) == 5
    @test source_partition(coalesce_adjacent(refined_shift)) == source_partition(shift_one)
    @test coalesce_adjacent(refined_identity) == identity_map
    @test length(source_partition(coalesce_adjacent(refined_identity))) == 1

    @test global_a * global_a == identity_map
    @test inv(global_a) == global_a
    @test apply(shift_one * global_a, (0, 1)) == apply(shift_one, apply(global_a, (0, 1)))
end

using Test
using ThompsonGroup

function _edge_det(left, right)
    return left[1] * right[2] - right[1] * left[2]
end

function _edge_map(source_left, source_right, target_left, target_right)
    sdet = _edge_det(source_left, source_right)
    tdet = _edge_det(target_left, target_right)
    if tdet == -sdet
        target_right = (-target_right[1], -target_right[2])
        tdet = -tdet
    end
    @assert abs(sdet) == 1 && sdet == tdet

    a, b = source_left[1], source_right[1]
    c, d = source_left[2], source_right[2]
    e, f = target_left[1], target_right[1]
    g, h = target_left[2], target_right[2]
    source_inverse = (div(d, sdet), div(-b, sdet), div(-c, sdet), div(a, sdet))
    return PSL2Element(ZZ, (
        e * source_inverse[1] + f * source_inverse[3],
        e * source_inverse[2] + f * source_inverse[4],
        g * source_inverse[1] + h * source_inverse[3],
        g * source_inverse[2] + h * source_inverse[4],
    ))
end

function _edge_piece_sequence(source, target)
    n = length(source)
    return [
        _edge_map(source[i], source[i == n ? 1 : i + 1], target[i], target[i == n ? 1 : i + 1])
        for i in 1:n
    ]
end

@testset "PiecewiseProjectiveMap" begin
    source = [(-1, 1), (0, 1), (1, 1), (1, 0)]
    partition = CyclicPartition(ZZ, source)
    identity = psl2_identity(ZZ)
    a = PSL2Element(ZZ, 0, -1, 1, 0)

    identity_map = PiecewiseProjectiveMap(partition, fill(identity, length(partition)))
    @test source_partition(identity_map) == partition
    @test image_partition(identity_map) == partition
    @test length(piece_elements(identity_map)) == length(partition)
    @test apply(identity_map, (1, 2)) == ProjectivePoint(ZZ, 1, 2)

    global_a = PiecewiseProjectiveMap(partition, fill(a, length(partition)))
    @test image_partition(global_a) == partition
    @test global_a * ProjectivePoint(ZZ, 0, 1) == infinity_point(ZZ)

    target_good = [(0, 1), (1, 1), (1, 0), (-1, 1)]
    piecewise_good = PiecewiseProjectiveMap(partition, _edge_piece_sequence(source, target_good))
    @test image_partition(piecewise_good) == partition
    @test apply(piecewise_good, (-1, 1)) == ProjectivePoint(ZZ, 0, 1)
    @test apply(piecewise_good, (0, 1)) == ProjectivePoint(ZZ, 1, 1)

    translation = PSL2Element(ZZ, 1, 1, 0, 1)
    @test_throws ArgumentError PiecewiseProjectiveMap(partition, [identity, identity])
    @test_throws ArgumentError PiecewiseProjectiveMap(partition, [identity, translation, identity, identity])

    target_bad = [(0, 1), (-1, 1), (1, 0), (1, 1)]
    @test_throws ArgumentError PiecewiseProjectiveMap(partition, _edge_piece_sequence(source, target_bad))
end

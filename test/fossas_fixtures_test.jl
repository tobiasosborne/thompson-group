using Test
using ThompsonGroup

@testset "Fossas B preimage fixture" begin
    source = "references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-168"
    d = fossas_b_preimage_d()
    partition = CyclicPartition(ZZ, fossas_b_preimage_breakpoints())
    image = CyclicPartition(ZZ, [(-2, 1), (-1, 1), (0, 1), (1, 0)])

    @test FOSSAS_B_PREIMAGE_SOURCE == source
    @test source_partition(d) == partition
    @test image_partition(d) == image
    @test fossas_b_preimage_matrices() == (
        (3, 1, -1, 0),
        (1, 0, 1, 1),
        (1, 0, 0, 1),
        (1, -1, 0, 1),
    )
    @test all(
        center_equivalent(ZZ, psl2_matrix(piece_elements(d)[index]), fossas_b_preimage_matrices()[index])
        for index in 1:length(d)
    )

    @test apply(d, (-1, 1)) == ProjectivePoint(ZZ, -2, 1)
    @test apply(d, (-1, 2)) == ProjectivePoint(ZZ, -1, 1)
    @test apply(d, (0, 1)) == ProjectivePoint(ZZ, 0, 1)
    @test apply(d, (1, 0)) == infinity_point(ZZ)
    @test apply(d, (-3, 4)) == ProjectivePoint(ZZ, -5, 3)
    @test apply(d, (-1, 4)) == ProjectivePoint(ZZ, -1, 3)
end

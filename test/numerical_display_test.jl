@testset "numerical display layer" begin
    half = ProjectivePoint(ZZ, 1, 2)
    infinity = infinity_point(ZZ)

    @test numerical_projective_coordinates(half) == (0.5, 1.0)
    @test numerical_affine_coordinate(half) == 0.5
    @test numerical_affine_coordinate(infinity) == Inf
    @test numerical_affine_coordinate(infinity; infinity=missing) === missing

    @test numerical_psl2_matrix(psl2z_a()) == (0.0, 1.0, -1.0, 0.0)
    @test numerical_image_coordinate(psl2z_b(), infinity) == 0.0
    @test numerical_image_coordinate(psl2z_b(), (1, 0)) == 0.0

    collapsed_embedding = _value -> 1.0
    one = affine_point(ZZ, 1)
    two = affine_point(ZZ, 2)
    @test numerical_affine_coordinate(one; embedding=collapsed_embedding) == 1.0
    @test numerical_affine_coordinate(two; embedding=collapsed_embedding) == 1.0
    @test one != two

    d = fossas_b_preimage_d()
    data = numerical_piecewise_data(d)
    @test data.source_breakpoints == (-1.0, -0.5, 0.0, Inf)
    @test data.image_breakpoints == (-2.0, -1.0, 0.0, Inf)
    @test length(data.piece_matrices) == 4
    @test data.piece_matrices[3] == (1.0, 0.0, 0.0, 1.0)
    @test numerical_piece_matrices(d)[1] == (3.0, 1.0, -1.0, 0.0)
end

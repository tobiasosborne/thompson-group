using Test
using ThompsonGroup

@testset "PSL2Z fixtures" begin
    source = "references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1-19"
    identity = psl2_identity(ZZ)
    generators = psl2z_generators()

    @test PSL2Z_GENERATOR_SOURCE == source
    @test psl2z_a_matrix() == (0, -1, 1, 0)
    @test psl2z_b_matrix() == (0, -1, 1, 1)
    @test center_equivalent(ZZ, psl2_matrix(generators.a), psl2z_a_matrix())
    @test center_equivalent(ZZ, psl2_matrix(generators.b), psl2z_b_matrix())
    @test generators.a == psl2z_a()
    @test generators.b == psl2z_b()
    @test psl2z_a() * psl2z_a() == identity
    @test psl2z_b() * psl2z_b() * psl2z_b() == identity
end

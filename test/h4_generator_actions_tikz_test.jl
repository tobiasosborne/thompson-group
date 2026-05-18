using Test
using ThompsonGroup

# Literate smoke tests for bead thompson-group-yx3.5.
# Purpose: verify deterministic before/after TikZ panels for the q=4 H4
# generators, using the tessellation display from report/35.
# Sources: report/33-h4-conventions-generators.tex and
# report/35-h4-tessellation-tikz.tex.
# Invariant: S and T image tiles are computed exactly over Q(sqrt2) before
# the script samples Short-Walker's psi_4 disk coordinates for display.
include(joinpath(@__DIR__, "..", "scripts", "generate_h4_generator_actions.jl"))

@testset "H4 generator-action TikZ generator" begin
    domain = h4_domain()
    actions = H4GeneratorActionsTikZ.generator_action_records(domain)

    @test actions.S.after == [
        affine_point(domain, qsqrt2(0)),
        infinity_point(domain),
        affine_point(domain, qsqrt2(0, -1)),
        affine_point(domain, qsqrt2(0, -1 // 2)),
    ]
    @test actions.T.after == [
        infinity_point(domain),
        affine_point(domain, qsqrt2(0, 1)),
        affine_point(domain, qsqrt2(0, 3 // 2)),
        affine_point(domain, qsqrt2(0, 2)),
    ]

    tikz = H4GeneratorActionsTikZ.render_h4_generator_actions_tikz()

    @test occursin("panel: S before", tikz)
    @test occursin("panel: S after", tikz)
    @test occursin("panel: T before", tikz)
    @test occursin("panel: T after", tikz)
    @test occursin("h4 base action fill", tikz)
    @test occursin("h4 image action fill", tikz)
    @test count("\\draw[h4 action disk boundary]", tikz) == 4
end

using Test

# Literate smoke tests for bead thompson-group-yx3.4.
# Purpose: exercise the deterministic H4 tessellation TikZ generator without
# treating numerical disk coordinates as mathematical ground truth.
# Sources: report/32-h4-source-ground-truth.tex,
# report/33-h4-conventions-generators.tex, and Short-Walker pp. 2, 5, 8-9, 12.
# Invariant: the rendered asset contains the disk boundary, the sourced base
# q=4 tile, and several adjacent Gamma_4 tile paths.
include(joinpath(@__DIR__, "..", "scripts", "generate_h4_tessellation.jl"))

@testset "H4 tessellation TikZ generator" begin
    tikz = H4TessellationTikZ.render_h4_tessellation_tikz()

    @test occursin("\\draw[h4 disk boundary]", tikz)
    @test occursin("\\fill[h4 base tile]", tikz)
    @test occursin("base vertices: infty, 0, sqrt2/2, sqrt2", tikz)
    @test count("\\draw[h4 tile depth one]", tikz) >= 4
    @test count("\\draw[h4 tile depth two]", tikz) >= 8
    @test occursin("\\node[h4 cusp label]", tikz)
end

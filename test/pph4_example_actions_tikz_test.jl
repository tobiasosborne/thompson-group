using Test
using ThompsonGroup

# Literate smoke tests for bead thompson-group-95l.
# Purpose: verify deterministic before/after TikZ panels for concrete PPH4
# examples, using the same q=4 tessellation display as the H4 generator tests.
# Sources: src/pph4_examples.jl and scripts/generate_pph4_example_actions.jl.
# Invariant: the figure generator maps tessellation vertices exactly first;
# TikZ sampling is not used to validate algebra.
include(joinpath(@__DIR__, "..", "scripts", "generate_pph4_example_actions.jl"))

@testset "PPH4 example-action TikZ generator" begin
    domain = pph4_example_domain()
    actions = PPH4ExampleActionsTikZ.pph4_action_records(domain)
    source = cyclic_breakpoints(source_partition(actions.alpha.map))

    @test actions.alpha.image_graph == [actions.alpha.map * point for point in source]
    @test actions.beta.image_graph == [actions.beta.map * point for point in source]
    @test length(actions.alpha.before) == 17
    @test length(actions.alpha.after) == 17
    @test length(actions.beta.after) == 17

    tikz = PPH4ExampleActionsTikZ.render_pph4_example_actions_tikz()

    @test occursin("panel: alpha before", tikz)
    @test occursin("panel: alpha after", tikz)
    @test occursin("panel: beta before", tikz)
    @test occursin("panel: beta after", tikz)
    @test occursin("pph4 image graph", tikz)
    @test count("\\draw[pph4 disk boundary]", tikz) == 4
end

using Test
using ThompsonGroup

# Literate tests for bead thompson-group-95l.
# Purpose: pin two explicit experimental PPH4 elements before drawing them.
# Sources: report/33-h4-conventions-generators.tex and the construction in
# src/pph4_examples.jl.
# Invariant: alpha and beta preserve the six-cusp H4 partition exactly while
# coalescing to more than one projective piece.

function _pph4_expected_points(domain, multipliers)
    return Tuple(
        multiplier === :inf ?
            infinity_point(domain) :
            affine_point(domain, qsqrt2(0, multiplier))
        for multiplier in multipliers
    )
end

@testset "experimental PPH4 examples are exact piecewise-H4 maps" begin
    domain = pph4_example_domain()
    examples = pph4_example_maps(domain)
    source = _pph4_expected_points(domain, (-1, -1 // 2, 0, 1 // 2, 1, :inf))

    @test cyclic_breakpoints(source_partition(examples.alpha.map)) == source
    @test cyclic_breakpoints(source_partition(examples.beta.map)) == source
    @test examples.alpha.labels == ("T", "T", "StSt", "STS", "STS", "STST")
    @test examples.beta.labels == ("tS", "TST", "St", "St", "tSt", "tS")
    @test cyclic_breakpoints(image_partition(examples.alpha.map)) == source
    @test cyclic_breakpoints(image_partition(examples.beta.map)) == source

    alpha_images = _pph4_expected_points(domain, (0, 1 // 2, 1, :inf, -1, -1 // 2))
    beta_images = _pph4_expected_points(domain, (-1 // 2, 0, 1 // 2, 1, :inf, -1))

    @test Tuple(examples.alpha.map * point for point in source) == alpha_images
    @test Tuple(examples.beta.map * point for point in source) == beta_images
    @test length(coalesce_adjacent(examples.alpha.map)) == 4
    @test length(coalesce_adjacent(examples.beta.map)) == 4
end

@testset "experimental PPH4 graph rows match endpoint convention" begin
    examples = pph4_example_maps()
    alpha_graph = pph4_example_graph(examples.alpha)
    beta_graph = pph4_example_graph(examples.beta)

    @test first(alpha_graph).word == "T"
    @test first(beta_graph).word == "tS"
    @test alpha_graph[3].word == "StSt"
    @test beta_graph[5].word == "tSt"
    @test alpha_graph[6].right == alpha_graph[1].left
    @test beta_graph[6].image_right == beta_graph[1].image_left
end

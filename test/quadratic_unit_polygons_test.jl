# Exact certificates for unimodular polygons over real quadratic orders.
#
# Purpose: machine-check the finite claims of
# `notes/007-unimodular-subdivision-status.md` and
# `notes/008-unimodular-subdivision-derivations.md`: the fundamental units,
# the shortest positive-unit relations, the hexagon over `Z[sqrt2]`, the two
# decagons and the symmetric 12-gon over `Z[(1+sqrt13)/2]`, the common
# refinement chains, sampled rigidity, and small reachability windows.
# Terms: `docs/glossary/004-unimodular-subdivision.md`.
# Conventions: `CONVENTIONS.md`, section "Unimodular Polygons".
# Bead: `thompson-group-1m8`.
#
# Invariant: every assertion is an exact statement about determinants, cyclic
# order, or the complete list of unimodular triangulations of a stated polygon.

using ThompsonGroup.QuadraticUnitPolygons

quad_column(D, entry) = (QuadInt{D}(entry[1], entry[2]), QuadInt{D}(entry[3], entry[4]))
quad_polygon(D, entries) = [quad_column(D, entry) for entry in entries]

# Number of triangulations whose triangle on the root edge (first, last) has apex k.
function root_apex_count(triangulations, k, n)
    left(t) = k == 2 || (1, k) in t
    right(t) = k == n - 1 || (k, n) in t
    return count(t -> left(t) && right(t), triangulations)
end

@testset "quadratic unit polygons" begin
    @testset "fundamental units and exact signs" begin
        expected = Dict(2 => (1, 1, -1, 2), 5 => (0, 1, -1, 1), 13 => (1, 1, -1, 3),
            29 => (2, 1, -1, 5), 53 => (3, 1, -1, 7), 17 => (3, 2, -1, 8),
            3 => (2, 1, 1, 4), 6 => (5, 2, 1, 10), 7 => (8, 3, 1, 16))
        for (D, (a, b, norm, trace)) in expected
            e = fundamental_unit(QuadInt{D})
            @test (e.a, e.b) == (a, b)
            @test qnorm(e) == norm
            @test (e + qconj(e)) == QuadInt{D}(trace, 0)
            @test unit_power(e, 3) * unit_power(e, -3) == qone(QuadInt{D})
        end
        @test qsign(QuadInt{2}(-1, 1)) == 1          # sqrt2 - 1 > 0
        @test qsign(QuadInt{2}(3, -2)) == 1          # 3 - 2 sqrt2 > 0
        @test qsign(QuadInt{2}(7, -5)) == -1         # 7 - 5 sqrt2 < 0
        @test qsign(QuadInt{13}(1, -1)) == -1        # (1 - sqrt13)/2 < 0
        @test qsign(qzero(QuadInt{13})) == 0
        @test_throws ArgumentError fundamental_unit(QuadInt{12})
    end

    @testset "shortest positive-unit relations have trace + 1 terms" begin
        for (D, k) in ((5, 2), (2, 3), (13, 4), (29, 6))
            @test least_positive_unit_relation(fundamental_unit(QuadInt{D})) == k
        end
        for D in (3, 6, 7)                            # norm +1: no relation at all
            @test least_positive_unit_relation(fundamental_unit(QuadInt{D})) === nothing
        end
    end

    @testset "orientation convention" begin
        zero_cusp = quad_column(2, (0, 0, 1, 0)); one_cusp = quad_column(2, (1, 0, 1, 0))
        infinity = quad_column(2, (1, 0, 0, 0))
        @test orientation(zero_cusp, one_cusp, infinity) == 1
        @test orientation(one_cusp, zero_cusp, infinity) == -1
        @test same_cusp(one_cusp, quad_column(2, (1, 1, 1, 1)))
    end

    @testset "Z[sqrt2]: hexagon relation" begin
        # (0, 1/eps, sqrt2/2, sqrt2, eps, infty) and (0, 1, sqrt2, eps/sqrt2, eps, infty).
        for entries in (
            [(0, 0, 1, 0), (1, 0, 1, 1), (1, 0, 0, 1), (0, 1, 1, 0), (1, 1, 1, 0), (1, 0, 0, 0)],
            [(0, 0, 1, 0), (1, 0, 1, 0), (0, 1, 1, 0), (1, 1, 0, 1), (1, 1, 1, 0), (1, 0, 0, 0)])
            hexagon = quad_polygon(2, entries)
            @test is_cyclically_ordered(hexagon)
            @test has_unimodular_sides(hexagon)
            triangulations = unimodular_triangulations(hexagon)
            @test length(triangulations) == 2
            @test isempty(intersect(triangulations...))
        end
    end

    @testset "Z[(1+sqrt13)/2]: decagon relations" begin
        symmetric_decagon = [(0, 0, 1, 0), (1, 0, 1, 0), (1, 1, 0, 1), (3, 2, 2, 1), (2, 1, 2, 0),
            (4, 3, 2, 1), (2, 2, 0, 1), (1, 1, 1, 0), (2, 1, 1, 0), (1, 0, 0, 0)]
        # Delegate decagon: (0,1),(1,1),(e-2,1),(e,e-1),(2,e-2),(e,2),(1+e,e-1),(e-1,1),(e,1),(1,0), e = 1 + w.
        delegate_decagon = [(0, 0, 1, 0), (1, 0, 1, 0), (-1, 1, 1, 0), (1, 1, 0, 1), (2, 0, -1, 1),
            (1, 1, 2, 0), (2, 1, 0, 1), (0, 1, 1, 0), (1, 1, 1, 0), (1, 0, 0, 0)]
        # The root edge is (0, infty); the vertex 1 has index 2 and e has the stated index.
        for (entries, index_of_e) in ((symmetric_decagon, 8), (delegate_decagon, 9))
            decagon = quad_polygon(13, entries)
            @test is_cyclically_ordered(decagon)
            @test has_unimodular_sides(decagon)
            @test same_cusp(decagon[index_of_e], quad_column(13, (1, 1, 1, 0)))
            triangulations = unimodular_triangulations(decagon)
            @test length(triangulations) == 2
            @test isempty(intersect(triangulations...))
            @test [root_apex_count(triangulations, k, 10) for k in (2, index_of_e)] == [1, 1]
        end
        # Negative control: moving one vertex of the certificate destroys it.
        broken = copy(symmetric_decagon); broken[5] = (2, 1, 3, 0)
        @test !has_unimodular_sides(quad_polygon(13, broken))
    end

    @testset "Z[(1+sqrt13)/2]: 12-gon with a rotation of order 3" begin
        polygon = quad_polygon(13, [(1, 0, 0, 0), (0, -1, 1, 0), (1, -1, 1, 0), (-1, 0, 1, 0),
            (-2, 0, 0, 1), (-1, -1, 2, 1), (1, -1, 2, 0), (0, -1, 2, 1), (-1, 0, 0, 1),
            (2, -1, 1, 0), (0, 0, 1, 0), (1, 0, 1, 0)])
        @test is_cyclically_ordered(polygon)
        @test has_unimodular_sides(polygon)
        triangulations = unimodular_triangulations(polygon)
        @test length(triangulations) == 3
        @test isempty(intersect(triangulations...))
        @test all(length(intersect(triangulations[i], triangulations[j])) == 2 for i in 1:3 for j in i+1:3)
        # gamma = [-1 w'; w 2] has determinant 1 and trace 1, hence order 3 projectively.
        w = QuadInt{13}(0, 1); two = QuadInt{13}(2, 0)
        gamma(c) = (-c[1] + qconj(w) * c[2], w * c[1] + two * c[2])
        @test (-two) - qconj(w) * w == qone(QuadInt{13})
        images = [findfirst(v -> same_cusp(gamma(c), v), polygon) for c in polygon]
        @test images == [mod1(i + 8, 12) for i in 1:12]
        moved(t) = sort([minmax(images[i], images[j]) for (i, j) in t])
        @test Set(moved.(triangulations)) == Set(triangulations)
        @test all(moved(t) != t for t in triangulations)
    end

    @testset "common refinement chains for root triangles" begin
        # Z[sqrt2]: vertices 0, eps^i, eps^i sqrt2, eps^(i+1)/sqrt2 (0 <= i < 3), eps^3, infty.
        e = fundamental_unit(QuadInt{2}); s = QuadInt{2}(0, 1); one = qone(QuadInt{2})
        chain = [(qzero(QuadInt{2}), one)]
        for i in 0:2
            append!(chain, [(unit_power(e, i), one), (unit_power(e, i) * s, one), (unit_power(e, i + 1), s)])
        end
        append!(chain, [(unit_power(e, 3), one), (one, qzero(QuadInt{2}))])
        @test length(chain) == 12 && is_cyclically_ordered(chain) && has_unimodular_sides(chain)
        triangulations = unimodular_triangulations(chain)
        @test length(triangulations) == 10
        @test [root_apex_count(triangulations, k, 12) for k in (2, 5, 8, 11)] == [3, 2, 2, 3]

        # Z[(1+sqrt13)/2]: two scaled copies of the delegate chain from 1 to e.
        e = fundamental_unit(QuadInt{13}); Q = QuadInt{13}; one = qone(Q); two = Q(2, 0)
        gap = [(one, one), (e - two, one), (e, e - one), (two, e - two), (e, two), (one + e, e - one), (e - one, one)]
        chain = [(qzero(Q), one)]
        for i in 0:1, (p, q) in gap; push!(chain, (unit_power(e, i) * p, q)); end
        append!(chain, [(unit_power(e, 2), one), (one, qzero(Q))])
        @test length(chain) == 17 && is_cyclically_ordered(chain) && has_unimodular_sides(chain)
        triangulations = unimodular_triangulations(chain)
        @test length(triangulations) == 3
        @test [root_apex_count(triangulations, k, 17) for k in (2, 9, 16)] == [1, 1, 1]
    end

    @testset "sampled rigidity and first relation sizes" begin
        counts(D, n) = [length(unimodular_triangulations(V)) for V in
                        rooted_unit_polygons(fundamental_unit(QuadInt{D}), n)]
        @test all(maximum(counts(3, n)) == 1 for n in 3:6)       # norm +1
        @test all(maximum(counts(13, n)) == 1 for n in 3:6)      # trace 3: nothing below 10
        @test all(maximum(counts(2, n)) == 1 for n in 3:5)       # trace 2: nothing below 6
        @test maximum(counts(2, 6)) == 2
        @test maximum(counts(5, 3)) == 1
        @test maximum(counts(5, 4)) == 2                         # trace 1: the flip
        @test all(minimum(counts(D, 5)) >= 1 for D in (2, 3, 5, 13))
    end

    @testset "unit-subtractive Euclid reachability, small windows" begin
        reach(D) = euclid_reachability(QuadInt{D}; norm_bound = 10, window = 60)
        @test reach(2) == (37, 37)
        @test reach(5) == (13, 13)
        @test reach(13) == (31, 31)
        @test reach(29) == (43, 43)
        @test reach(3) == (9, 25)            # norm +1: most cusps are not reached
        @test reach(17) == (15, 57)          # norm -1 but Z[eps] is not the maximal order
        @test is_coprime_pair(QuadInt{2}(1, 0), QuadInt{2}(0, 1))
        @test !is_coprime_pair(QuadInt{2}(2, 0), QuadInt{2}(0, 1))
    end
end

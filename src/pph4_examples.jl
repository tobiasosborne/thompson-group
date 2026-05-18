# Literate experimental examples for bead thompson-group-95l.
# Purpose: keep concrete non-global piecewise-H4 maps available to tests and
# figure generators while the PPH4 definition remains conjectural.
# Sources: report/33-h4-conventions-generators.tex and report/37-h4-
# conjecture-status.tex; the exact validation is the constructor in report/10.
# Invariant: alpha and beta are continuous piecewise-H4 homeomorphisms of the
# listed six-cusp partition, with all pieces in <S,T> for T(z)=z+sqrt(2).
const PPH4_EXAMPLE_SOURCE = (
    "report/33-h4-conventions-generators.tex:20-38",
    "report/37-h4-conjecture-status.tex:10-55",
    "report/10-piecewise-projective-map-validation.tex:7-38",
)

function h4_word(domain::NumberFieldDomain{Qsqrt2Backend}, word::AbstractString)
    S = h4_S(domain)
    T = h4_T(domain)
    inverse_T = inv(T)
    element = psl2_identity(domain)
    for letter in word
        generator = if letter == 'S'
            S
        elseif letter == 'T'
            T
        elseif letter == 't'
            inverse_T
        else
            throw(ArgumentError("H4 words use only S, T, and t=T^-1"))
        end
        element = element * generator
    end
    return element
end

function pph4_example_breakpoint_coordinates()
    return (
        (qsqrt2(0, -1), qsqrt2(1)),
        (qsqrt2(0, -1 // 2), qsqrt2(1)),
        (qsqrt2(0), qsqrt2(1)),
        (qsqrt2(0, 1 // 2), qsqrt2(1)),
        (qsqrt2(0, 1), qsqrt2(1)),
        (qsqrt2(1), qsqrt2(0)),
    )
end

function pph4_example_domain()
    return h4_domain(
        breakpoint_policy = qsqrt2_breakpoint_policy(
            pph4_example_breakpoint_coordinates(),
        ),
    )
end

function pph4_example_breakpoints(domain=pph4_example_domain())
    return Tuple(ProjectivePoint(domain, point) for point in pph4_example_breakpoint_coordinates())
end

const PPH4_ALPHA_WORDS = ("T", "T", "StSt", "STS", "STS", "STST")
const PPH4_BETA_WORDS = ("tS", "TST", "St", "St", "tSt", "tS")

function _pph4_example_map(words, domain)
    partition = CyclicPartition(domain, pph4_example_breakpoints(domain))
    pieces = Tuple(h4_word(domain, word) for word in words)
    return PiecewiseProjectiveMap(partition, pieces)
end

pph4_alpha(domain=pph4_example_domain()) =
    _pph4_example_map(PPH4_ALPHA_WORDS, domain)

pph4_beta(domain=pph4_example_domain()) =
    _pph4_example_map(PPH4_BETA_WORDS, domain)

function pph4_example_maps(domain=pph4_example_domain())
    return (
        alpha = (word = "\\alpha", labels = PPH4_ALPHA_WORDS, map = pph4_alpha(domain)),
        beta = (word = "\\beta", labels = PPH4_BETA_WORDS, map = pph4_beta(domain)),
    )
end

function pph4_example_graph(example)
    map = example.map
    labels = example.labels
    points = cyclic_breakpoints(source_partition(map))
    n = length(points)
    return ntuple(n) do index
        right = points[index == n ? 1 : index + 1]
        (
            left = points[index],
            right = right,
            word = labels[index],
            image_left = map * points[index],
            image_right = map * right,
        )
    end
end

const FOSSAS_B_PREIMAGE_SOURCE =
    "references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:159-168"

fossas_b_preimage_breakpoints() = ((-1, 1), (-1, 2), (0, 1), (1, 0))

function fossas_b_preimage_matrices()
    return (
        (3, 1, -1, 0),
        (1, 0, 1, 1),
        (1, 0, 0, 1),
        (1, -1, 0, 1),
    )
end

function fossas_b_preimage_d()
    partition = CyclicPartition(ZZ, fossas_b_preimage_breakpoints())
    pieces = map(matrix -> PSL2Element(ZZ, matrix), fossas_b_preimage_matrices())
    return PiecewiseProjectiveMap(partition, pieces)
end

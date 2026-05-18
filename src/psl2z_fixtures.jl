const PSL2Z_GENERATOR_SOURCE =
    "references/text/Fossas2010-section2-ppsl2z-subgroup-T.tex:1-19"

psl2z_a_matrix() = (0, -1, 1, 0)

psl2z_b_matrix() = (0, -1, 1, 1)

"""
    psl2z_a()

Return Fossas's generator `a = [0 -1; 1 0]` for `PSL_2(Z)`.
Source: `PSL2Z_GENERATOR_SOURCE`.
"""
psl2z_a() = PSL2Element(ZZ, psl2z_a_matrix())

"""
    psl2z_b()

Return Fossas's generator `b = [0 -1; 1 1]` for `PSL_2(Z)`.
Source: `PSL2Z_GENERATOR_SOURCE`.
"""
psl2z_b() = PSL2Element(ZZ, psl2z_b_matrix())

psl2z_generators() = (a = psl2z_a(), b = psl2z_b())

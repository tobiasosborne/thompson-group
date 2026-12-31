# 010 - Delegate Report, Part 2: Substitute Calculus, Relation Sizes, Finite Tests

Bead: `thompson-group-1m8`. Index and review status: `notes/007-unimodular-subdivision-status.md`.

Editorial header (session agent, 2026-12-31). The text below the rule is the
report of a delegated prover (model `gpt-6.3-astra`, reasoning effort xhigh),
reproduced verbatim except for ASCII normalization of section signs, dashes,
and two accented or subscript characters, and for being split into three
shards (`notes/009`, `notes/010`, `notes/011`). It is delegate output, not
reviewed ground truth; `notes/007` records which parts were checked and how.
Its section numbers are cited as "delegate Section N". Its local source names
map to `references/papers/Milne2020-algebraic-number-theory-v3-08.pdf` ([M])
and `references/papers/MorganRapinchukSury2018-bounded-generation-sl2-s-integers-arxiv.pdf`
([E]). Its scripts are archived in `scripts/delegate_unimodular/`.

---

## 5. A substitute using finitely many interval types

**5.1. Bounded determinant chains.** For every real quadratic field there is a constant \(B\) for which the following calculus on primitive cusps is directed. Use oriented arcs whose endpoint determinants satisfy \(1\le |N\det|\le B\). Permit **every finite partition into such arcs**, with composition by concatenation of the finer lists. There are finitely many interval types modulo the orientation-preserving integral projective group. Any two partitions of an arc have a common refinement and any finite set of primitive interior points can be inserted. This includes the rigid norm-positive case. The claim concerns finitely many interval types. Finiteness of subdivision rules, a bound on their arity, and triangulability of the partitions are left open by this result.

*Proof.* Choose an integral basis \(1,w\) with \(w>0>w'\), using [M, Example 2.41]. Take \(B=\max(1,|Nw|)\). Every positive integer \(a\in O\) is a sum of positive unit multiples of \(1,w\). Indeed for large \(n\), \(b=\epsilon^{2n}a\) has \(b\to+\infty\) and \(b'\to0\). Its coordinates \((wb'-w'b)/(w-w')\) and \((b-b')/(w-w')\) are positive integers. Scale back. We can demand a unit at either end of the sum by first reserving two positive units small enough to leave a positive remainder.

In particular, given two distinct unimodular neighbors of a point \(y\), they can be joined along the arc avoiding \(y\) by such a chain with **both end edges unimodular**. Send \(y\) to infinity by an integral basis change. Its neighbors are then integral points. Use partial sums for their positive difference and transform back. Determinant norms and the arc avoiding \(y\) are preserved.

The graph of primitive points joined by unimodular edges is connected. Complete a primitive column to determinant one and factor the matrix as in [E, Theorem 1.1]. For each prefix \(g\) of this factorization, use the edge \(g\{0,\infty\}\). Consecutive edges share a vertex since an elementary factor fixes 0 or infinity. These edges connect the initial edge to one containing the column.

We prove by induction on distance from infinity in this graph that each finite primitive \(x\) has a chain from infinity to \(x\) on either arc, with its last edge unimodular. Distance one is immediate. Otherwise take a finite unimodular neighbor \(y\) one step nearer infinity. For the increasing chain starting at \(-\infty\), if \(y<x\), append \(x\) to the chain ending at \(y\). If \(x<y\), let \(z\) be the penultimate vertex of that chain. When \(z\) is finite we can arrange \(z<x\) by applying to the entire chain the increasing affine map
\[
 v\longmapsto y+\lambda(v-y)
\]
with a sufficiently large positive unit \(\lambda\equiv1\bmod q\), where \(y=p/q\). This map is integral unimodular, fixes infinity and \(y\), and such units exist by the finite residue argument of Section 4.1. If \(z\) is infinity no adjustment is needed. Replace the last edge by a chain from \(z\) to \(x\) avoiding \(y\) using the preceding neighbor construction. It has a unimodular last edge. For the decreasing arc negate coordinates, use the increasing result for \(-x\) (graph distance is unchanged), and negate back.

Send one endpoint of any prescribed gap to infinity to obtain a chain along that gap. Apply this separately in each gap of the ordered union of all requested vertices. This proves directedness and insertion, since every resulting subchain is allowed. Finally normalize the first endpoint to infinity. The second has a lift \((p,q)\); there are only finitely many possible principal ideals \((q)\) of index at most \(B\) (an index \(m\) subgroup contains \(mO\)). Choose one generator for each and rescale the lift. Translations reduce \(p\) modulo \(q\), a finite quotient. Orientation-preserving normalization is possible by a sign choice in the complementary column. This proves finiteness. \(\square\)

When the positive-sum criterion of Section 4 holds, exactly the same chain proof works with \(B=1\), since integral gaps are sums of positive units. Even in that case, the resulting chain partitions need not themselves admit unimodular triangulations. For example \((0,1/\sqrt2,\sqrt2,\infty)\) with lifts \((0,1),(1,\sqrt2),(\sqrt2,1),(1,0)\) has unit sides but both diagonals have absolute norm two.

**5.2. A limitation of a stricter substitute.** In norm-positive quadratic fields even adding finitely many other interval types cannot give insertion of every cusp if every allowed subdivision in every chart must express each new ray by a positive linear combination of the old endpoint lifts with both coefficients also positive under conjugation. Starting at the standard root, both coordinates of every new lift stay nonnegative at the conjugate embedding by induction. A positive integral \(w\) with \(w'<0\) is missed. This obstruction is conditional on the coefficient requirement and does not apply to Section 5.1.

## 6. Size of a relation

**6.1. Positive relation lengths.** For \(N\epsilon=-1\), every expression of a unit as a sum of \(m\) positive units has \(m\equiv1\bmod t\). Indeed evaluation \(\epsilon\mapsto1\) defines a homomorphism \(R=\mathbb Z[X]/(X^2-tX-1)\to\mathbb Z/t\), also sending inverse powers to 1. More generally the two triangle counts at each vertex of any two triangulations are congruent modulo \(t\), by Section 1.2 with the same extreme neighbors. For \(m>1\) normalize the sum to 1. Each summand is at most \(d=\epsilon^{-1}\), hence \(m\ge t+1\) since \(t<\epsilon<t+1\). At \(m=t+1\) the only multiset consists of \(t\) copies of \(d\) and one \(d^2\). Indeed at most \(t-1\) copies of \(d\) give a sum at most \((t-1)d+2d^2<1\), and \(t+1\) copies exceed 1. In particular there is no two-unit solution over \(\mathbb Z[\sqrt2]\), with no exponent cutoff.

**6.2. Lower bound and equality.** The least possible polygon size for two distinct triangulations is 4 for \(t=1\), 6 for \(t=2\), and at least \(2t+3\) for \(t\ge3\), if a relation exists at all. For norm \(+1\) there is no such polygon.

*Proof.* Take a polygon of minimal size with triangulations \(T,T'\). They have disjoint diagonal sets, since otherwise one side of a common diagonal would give a smaller example. Choose two ears of \(T'\). In \(T\) their fans each have at least \(t+1\) triangles by Sections 1.2, 6.1. At most two triangles are counted twice since each such triangle contains their connecting edge. Thus \(n-2\ge2t\). Sections 2.1 and 2.2 attain the bounds for the first two traces.

Suppose \(t\ge3\) and \(n-2=2t\). Both triangulations have exactly two ears. Indeed three ears of one would give three fans in the other, containing in union at least \(3(t+1)-5>2t\) triangles. The maximum saving of six from pair overlaps would require all three connecting edges, hence a filled central triangle (all vertices are in convex position), counted back once by inclusion-exclusion. Call the ears of \(T'\) vertices \(B,D\). Equality forces \(BD\) in \(T\), both fan sizes \(t+1\), and every triangle incident with \(B\) or \(D\). The same holds with the roles reversed for the ears \(A,C\) of \(T\).

On either arc of \(BD\), the tip of the triangle based on \(BD\) divides it into two paths, one fanned from \(B\), the other from \(D\). Each path with an intermediate vertex gives an ear next to its fan center, and if neither has any intermediate vertex the tip is itself an ear. Thus there is exactly one ear on each arc and all extra triangles on that arc use one fan center. Each center needs \(t-1\) extra triangles beyond the two shared ones. Consequently the two arcs supply opposite centers and have \(t+1\) edges each. After choosing direction and names the cyclic arcs \(BA,AD,DC,CB\) have lengths \(t,1,t,1\), respectively. The long path \(B\) to \(A\) is fanned from \(D\) in \(T\) and from \(C\) in \(T'\) by the same reasoning.

Send \(D\) to infinity, so that the \(t+1\) vertices on this path are consecutive monotone integral values \(x_i\) with positive absolute increments \(g_i\) that are units. Write \(C=h/k\) in primitive form. The values \(kx_i-h\) are units of constant sign since \(C\) is outside the path. Write their magnitudes as \(\epsilon^{a_i}\), with strictly monotone integer exponents. Each \(m_i=|a_{i+1}-a_i|\) satisfies
\[
 |N(\epsilon^{m_i}-1)|=|Nk|,
\]
by subtracting consecutive values. For \(m\ge1\) the left side equals \(\epsilon^m-\epsilon^{-m}\) for odd \(m\), and \(\epsilon^m+\epsilon^{-m}-2\) for even \(m\). It lies between \(\epsilon^m-2\) and \(\epsilon^m\) and is strictly increasing for \(\epsilon>3\). All \(m_i\) are therefore equal and the \(g_i\) form a strictly monotone geometric progression. But they are \(t\) of the \(t+1\) fan increments at \(D\), which by Section 6.1 have only two different sizes because \(D\) is an ear of \(T'\). Contradiction. \(\square\)

**6.3. Independence of the ambient order for Q1.** On the normalized root, every inserted column can be chosen in \(R^2\) by Section 1.1. A pair among such lifts has unit determinant over \(O\) exactly when it does over \(R\), since all units and their inverses already lie in \(R\). A common extension is itself a rooted triangulation and obeys the same constraint. Thus the proper-suborder obstruction to Q2 cannot by itself decide Q1. This also explains why nonprimitive ideal classes do not add vertices to rooted triangulations.

## 7. A finite exact test at each size and the trace-three decagon

The following algorithm covers **all** exponent choices for a fixed size. Its inputs are \(t\ge2,\ N\epsilon=-1\) and a vertex count. All scripts here are in this report's directory. The integer pairs used by the scripts mean \(a+b\epsilon\), even when \(t=2\).

**7.1. Exponent bound.** In an \(m>1\) term positive-unit sum equal to 1, each summand is \(d^j\), where \(d=\epsilon^{-1}\) and
\[
 1\le j\le 2(m-1)/t.
\]
To prove this let \(n_j\) be the multiplicities and \(L\) the largest index. Factor
\[
 1-\sum_{j=1}^L n_j X^j=(1-tX-X^2)\sum_{j=0}^{L-2}c_jX^j .
\]
This holds over the integers by the minimal polynomial of \(d\), with \(c_0=1,\ c_{L-2}=n_L>0,\ \sum c_j=(m-1)/t\) by evaluation at 1. Set \(c_{-1}=0\). For \(0\le j\le L-2\), comparing coefficients and using \(td+d^2=1\) gives
\[
 0<1-\sum_{i=1}^j n_i d^i=d^j(c_j+d c_{j-1}).
\]
Thus nonpositive coefficients are isolated. If \(c_j<0\), add it to its predecessor and replace it by zero. The predecessor stays strictly positive since \(c_{j-1}>-c_j/d\), and these changes involve disjoint pairs. The resulting list has \(L-1\) nonnegative integer entries, positive ends and no consecutive zeroes. It has at least \(\lceil L/2\rceil\) positive entries. This proves the bound, allowing for negative original coefficients.

**7.2. Determinants across a triangulation.** Fix a reference triangulation \(A\). Each internal diagonal has one integer label. To define it, write the cyclic quadrilateral across the diagonal as \(a,c,b,f\), with \(ab\) the diagonal and \(f\) the previous triangle tip. Choose primitive representatives \(a,b\) with the forward cone containing \(c\), scaled so the previous tip is represented by \(a-b\). This is possible since the coefficients are units of opposite sign. Then \(c\) is represented by \(a+h b\) for a unique positive unit \(h=\epsilon^k\). The label is unchanged on reversing the crossing. Indeed take representatives \(hb,-a\) for \(b,a\). Their difference is \(c\), and their sum with the second multiplied by \(h\) represents \(f\). Conversely labels can be assigned arbitrarily by starting at a standard triangle and attaching these new tips across the tree of faces. Each tip goes in its specified open boundary interval. There are no cycles of faces imposing further equations.

To test a chord \(xy\) outside \(A\), follow its crossed edges from \(x\) to \(y\). On each edge name the endpoint on the forward arc \(x\) to \(y\) by \(a\), the other by \(b\). Track the absolute determinants against \(x\) of their chosen columns as a pair \(u,v\), up to a common positive unit. Initially take \(u=v=1\) since \(x=a-b\). Both determinants have the same sign when taken in the same order, because \(x\) is outside the forward cone. At the next tip the value is \(u+h v\). If it is \(y\), test that value for being a unit. Otherwise the new pair is
\[
 (u,u+h v)\text{ if retaining }a,\qquad
 (u+h v,h v)\text{ if retaining }b .
\]
Indeed \(a-c=-hb\) and \(c-hb=a\) normalize the next backward tips. These replacements keep the forward cone nested. The crossing order is increasing in the forward endpoint and, on ties, decreasing in the other endpoint measured cyclically from \(x\), by noncrossing of \(A\).

Regard each sum as a multiset of powers, retaining multiplicities. At every step the two current lists share a power, initially 1. Thus \(u+h v\) contains powers whose exponent difference is the label \(k\) just used. This sum survives in the final expansion up to a common shift, since every subsequent update includes both previous components in its sum. If the expansion has \(m\) terms (computed by setting all \(h=1\)) and is a unit, Section 7.1 bounds every traversed \(|k|\) by \(2(m-1)/t-1\).

**7.3. Exhaustion and connectivity.** Generate all abstract labelled triangulations by the root triangle recursion, retaining pairs \(A,B\) with disjoint diagonals and with incidence counts congruent at each vertex modulo \(t\) (Section 6.1). Every diagonal of \(A\) crosses one of \(B\), since a noncrossing additional chord of a triangulation is impossible. Thus Section 7.2 gives finite ranges for *every* label. Impose all the tests for \(B\). For any surviving assignment, use Section 7.2 on every chord to determine the graph of all possible diagonals of this polygon.

For efficiency, when only one exponent \(k\) remains free on a path, its final sum is \(P+\epsilon^k Q\), \(P,Q>0\), by the recurrence. Recover these coefficients at \(h=1,\epsilon\) using \((\epsilon-1)(1-t+\epsilon)=t\). If the result is \(\epsilon^j\), either \(P\) or \(\epsilon^kQ\) is at least half the sum. In the first case \(j\) is the smallest integer with \(\epsilon^j>P\) since \(\epsilon>2\). The residual \(\epsilon^j-P\) must equal \(\epsilon^k Q\), so the difference of the integer parts of their logarithms (residual versus \(Q\), base \(\epsilon\)) fixes \(k\). In the second case divide by \(\epsilon^k\) and interchange \(P,Q\). The code uses integer comparisons of powers, with both operands scaled by \(t\), and verifies the candidates by norm. For \(a+b\epsilon\) the norm is \(a^2+tab-b^2\), and the sign follows by comparing \(2a+tb\) with \(-b\sqrt{t^2+4}\).

For nonexistence of relations it suffices to look at disjoint pairs at all sizes up to the test bound by Section 6.2. For hexagon connectivity use induction on size. A move replaces a triangulated six-vertex subpolygon by another admissible triangulation of that subpolygon and leaves the rest fixed. At size six all alternatives are a move apart. At larger sizes, if two triangulations share any diagonal they are connected by the smaller cases on its two sides. Thus it suffices to connect each disjoint pair by a chain of admissible triangulations successively sharing a diagonal. The code starts with the diagonals of \(A\), adjoins all diagonals of each admissible triangulation meeting the current set, and repeats to stability. Each added chord belongs to a triangulation so connected to \(A\). Query \(B\) against this set. This argument makes the test exhaustive for a *first* failure.

**7.4. Checked results.** Run `python3 prover_cert.py` (functions `pairs`, `solutions`, `component`, `test`), `python3 prover_verify.py` and `python3 prover_orbits.py` in the scratch directory. The second program reconstructs the columns directly from the reference triangulation, verifies order and all determinant tests through size 12 for trace two, and compares the one-variable optimization to a bounded independent enumeration. The third uses rotations at size 13 and also reconstructs every surviving representative. Rotations preserve the question, and the pair is sorted before orbit minimization. A nontrivial rotation of order 13 cannot interchange two triangulations and cannot fix a set of ten diagonals because each diagonal has orbit size 13. The count \(73\,827=13\cdot5\,679\) checks completeness of the orbit reduction.

| Trace | Sizes in order | Disjoint pairs after incidence test | Surviving assignments |
|---|---|---|---|
| 2 | 6, 7, 8, 9 | 4, 0, 32, 135 | 6, 0, 20, 315 |
| 2 | 10, 11, 12 | 445, 3069, 14444 | 115, 2541, 22458 |
| 2 | 13 | 5679 orbits | 1713 for those representatives |
| 3 | 8, 9, 10 | 4, 3, 5 | 0, 0, at least one (stopped at witness) |
| 4 | 10-14 | 5, 0, 4, 0, 56 | all zero |
| 5 | 12-14 | 6, 0, 0 | all zero |

The trace-three size-ten entry counts five candidate pairs over the full combinatorial list, computed independently as `sum(1 for _ in pairs(10,3))`. The early exit marked `SEPARATION` at trace three reports a relation with no connecting shared-diagonal chain. It is unrelated to the trace-two move assertion. In particular **all polygons over \(\mathbb Z[\sqrt2]\) with at most 13 vertices have connected hexagon-move graph whenever triangulable**. For trace four or five a relation would require at least 15 vertices.

**7.5. Trace three.** For \(t=3\) let \(e=\epsilon\), so \(e^2=3e+1\). Here is a decagon with columns in order, indexed from zero.
\[
 (0,1),(1,1),(e-2,1),(e,e-1),(2,e-2),
 (e,2),(1+e,e-1),(e-1,1),(e,1),(1,0).
\]
Use diagonal sets
\[
 A=(19,24,27,29,46,47,79),\qquad B=(03,05,08,13,35,58,68),
\]
where each two-digit string denotes its endpoints. These are noncrossing within each set by inspection of their index intervals, and each set has seven diagonals. For \(i<j\) form \(p_j q_i-p_i q_j\). Direct multiplication modulo \(e^2=3e+1\) gives powers of \(e\) with exponent lists \(0,-1,-1,-1,-1,0,0,0,0,0\) on the successive sides (use \(09\) last), \(0,-1,0,0,0,0,0\) on \(A\), and \(1,1,1,0,0,1,1\) on \(B\). This checks increasing order, primitivity and admissibility. The apexes at \(09\) are \(1\) and \(e\). Section 7.4 and the general lower bound prove the minimum is 10. As in Section 2.1, concatenate scaled copies of the chain from \(1\) to \(e\). Each copy can be filled from either endpoint \(0,\infty\) by deleting its root triangle from the appropriate triangulation. This gives strong common extensions of any finite family of root triangles, with \(7(b-a)+3\) vertices.

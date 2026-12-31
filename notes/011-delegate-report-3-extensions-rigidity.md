# 011 - Delegate Report, Part 3: Extensions, Rigidity For Trace At Least Six, Status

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

## 8. Additional prescribed triangles for Q1

**8.1. A two-sided local extension over \(\mathbb Z[\sqrt2]\).** Normalize the two root apexes to \(1,E^n\), \(n\ge1\). On the edge \([1,\infty]\) of the first triangle prescribe one further triangle, with apex \(1+E^k\). On \([0,E^n]\) of the second prescribe one further triangle, specified by the same rule with exponent \(\ell\) in the reflected coordinate \(x\mapsto E^n/x\). Either prescription can also be absent. There is a common strong extension in these cases.

* \(n=1\), arbitrary integers \(k,\ell\).
* Any \(n\), if both present exponents are nonpositive.

In the second case the two outer intervals \([0,1]\) on the first triangulation and \([E^n,\infty]\) on the second may also carry arbitrary prescribed subtrees. In the first case these outer subtrees may still be prescribed on an interval where the opposite construction below makes no addition.

*Proof.* Write \(h=1/s\). In the coordinate \(y=x-1\) the first gap of Section 2.1 followed by infinity gives the rooted chain
\[
 X=(0,d,h,s,\infty).
\]
Its triangulation uses the edges \(d\infty,ds\) (here \(ds\) as an edge means the two vertices \(d,s\)). To accommodate an apex \(E^k\) on this same root we extend \(X\) as follows.

* For \(k\le-1\), add the Section 2.1 chain from \(E^k\) to \(d\) inside \([0,d]\). It fills towards 0 to extend \(X\). To get apex \(E^k\), use the same chain filled towards infinity, retaining the filling to the right of \(d\). There is no change if \(k=-1\).
* For \(k=0\), insert 1 in \([h,s]\). It is adjacent to both endpoints because the two absolute determinants are \(d,d\). For the new root apex 1 use the diagonal \(0h\) in \((0,d,h,1)\) and the triangle \((1,s,\infty)\).
* For \(k\ge1\), insert \(E\) in \([s,\infty]\), then the Section 2.1 chain from \(E\) to \(E^k\) there. This extends \(X\) since \(E-s=1\) and the added chain fills towards infinity. For the other triangulation first use \((0,d,h,s,E)\) on the left of \(E\), with diagonals \(0h,hE\) (the latter determinant has magnitude \(sE-1=E\)). Fill the added chain towards 0 and use apex \(E^k\).

The reflected construction works at the last gap, since inversion with numerator \(E^n\) and translation are integral projective maps of unit determinant up to sign and units. For \(n>1\) the nonpositive cases act in disjoint gaps. For \(n=1\), reflection swaps the first and last subintervals of \([1,s,E/s,E]\). Thus additions by both constructions in the same subinterval can occur only when one exponent is \(<-1\) and the other is 0. By reflection take \(k<-1,\ell=0\). In \(y\) the reflected extra point is \(E/2-1=d/2\), in \([0,d]\).

Normalize that last interval by \(z=y/d\). We must respect both its midpoint split and the chain of the negative-exponent construction. Its last gap has vertices \(d,sd,h,1\); earlier additions in \([0,d]\) in the \(z\)-coordinate fill towards 0. Insert \(1/2\) between \(d\) and \(sd\). Its absolute determinants against those endpoints with lift \((1,2)\) are \(1-2d=2sd-1=d^2\), so this is a valid additional triangle in the chain. For the midpoint split use \((0,d,1/2)\) on the left after filling the earlier part towards 0. On the right triangulate \((1/2,sd,h,1)\) with diagonal joining \(sd\) to 1, of difference \(d\). This handles the only overlap. All unused outer intervals can now be extended independently in both triangulations. \(\square\)

**8.2. Exact remaining reduction.** Full strong Q1 is equivalent to the following requirement. On any root with an already triangulated polygon, a strong extension can be found whose vertex list also admits a triangulation with any prescribed root apex. Necessity follows by taking a single triangle as the other input. For sufficiency process the second tree from the root down. Once a desired root face has been obtained, apply the requirement to the triangulated subpolygons on each of its two child edges, using a single insertion for an empty child when needed. Any additions to boundary gaps can be copied into every previously retained triangulation, since the extending triangulation restricts to a filling on each old gap. This keeps both the entire first tree and the already processed faces of the second. The number of unprocessed faces of the second decreases.

In contrast, Section 2.1 alone only treats competing *single* apexes. To move a root from 1 to \(E\) with an arbitrary existing right subtree, the six-vertex method requires reconciling that subtree with the whole four-edge chain \(X\). Imposing its first split alone does not bound the number of faces left over in the child where its further splits must be imposed. I have no proof of termination for this step in general. By Section 3 one can always insert a finite prescribed vertex set successively into the boundary gaps of one triangulation. This settles the weaker vertex-only request when the second polygon is a triangle, without securing its requested root face.

## 9. Rigidity for all negative-norm traces at least six

**9.1. Large multiplicity.** Let \(t\ge5\) and \(N\epsilon=-1\). If a sum of \(m\) positive units equals a sum of \(r\in\{1,2\}\) positive units with \(m>r\), then some unit occurs at least \(t\) times on the larger side.

*Proof.* Write the two Laurent polynomials of multiplicities in \(d=\epsilon^{-1}\) as \(Q,P\) respectively, with \(Q(1)=m,\ P(1)=r\). Write \(P-Q=(1-tX-X^2)C\) in the integral Laurent ring, possible by clearing negative powers and using the minimal polynomial. With zero coefficients outside the supports,
\[
 q_{j+1}=p_{j+1}+tc_j+c_{j-1}-c_{j+1}.
\]
Let \(M=\max|c_j|\ge1\). A coefficient \(-M\) would give \(q_{j+1}\le2-(t-2)M<0\), impossible. At the last occurrence of \(M\), both \(c_{j-1}\ge1-M\) and \(c_{j+1}\le M-1\). Hence \(q_{j+1}\ge(t-2)M+2\ge t\). \(\square\)

**9.2. Counting the interruptions of a fan.** Suppose two triangulations \(T,T'\) of the same polygon have disjoint diagonal sets. Write \(m(v),m'(v)\) for their numbers of triangles at \(v\), and \(a,b\) for the respective ear counts. Call \(v\) a center for \(T\) if \(m'(v)\le2<m(v)\). Write \(f\) for the number of vertices with \(m(v)=2<m'(v)\) and \(g\) for the reverse. All ears of \(T'\) are centers for \(T\) by Section 6.1 and disjointness. There are \(b+g\) centers for \(T\) and \(a+f\) for \(T'\). Call an internal spoke \(vw\) at a center \(v\) regular if \(m(w)=m'(w)=2\). Let \(I\) count the remaining internal spokes at centers of \(T\), with each choice of center counted separately. Then for \(t\ge5\)
\[
 (t-1)(b+g)\ \le I\ \le 2(b+g)+3(a-2)+f.                 \tag{1}
\]

*Lower bound.* Normalize \(v\) to infinity. Its \(m(v)\) positive fan increments sum to the same quantity as \(m'(v)\) increments, so by Section 9.1 at least \(t\) are identical. A consecutive run of regular spokes separates a block of increments in which all values are distinct. Indeed an endpoint \(w\) with \(m(w)=2\) has exactly one diagonal, to \(v\). Its predecessor and successor in the fan are therefore its polygon neighbors. In the other triangulation its unique diagonal goes to some \(c\ne v\) by disjointness. For consecutive such \(w\)'s the tips \(c\) agree, by looking at the triangle of \(T'\) on their shared boundary edge. Consequently the entire block of consecutive boundary vertices, including one flanking vertex on each side, consists of neighbors of both \(v\) and \(c\). The calculation in Section 6.2 with \(D=v,C=c\) shows that the successive increments form a strictly monotone geometric progression. This includes a run of one spoke and its two flanking increments. Splitting the list of increments at every nonregular internal spoke thus gives blocks with distinct entries, allowing singleton blocks. At least \(t-1\) splits are necessary at each center.

*Upper bound.* A spoke ending at a vertex of \(T\)-count two which is not regular must end at one of the \(f\) vertices by Section 6.1. Such a vertex has only one diagonal and accounts for at most one spoke in total. Every other counted spoke ends at a vertex of \(T\)-count at least three. Allow two per center for its first and last internal diagonals. Consider one of the remaining directed spokes \(vw\). Each of the two triangles on \(vw\) has its other side through \(v\) internal, since this is neither the first nor the last spoke. At least one of the two other sides through \(w\) is internal as well, since \(m(w)\ge3\). Thus at least one incident triangle has three internal sides. Charge the directed spoke to the slot consisting of that triangle and its edge \(vw\). If both directions of the same edge require a charge, *both* incident triangles have three internal sides, so distinct slots can be used. Other edges use different slots. The dual tree has \(a\) leaves, degrees at most three, and therefore \(a-2\) degree-three vertices by summing degrees. This gives exactly \(3(a-2)\) slots, proving (1). \(\square\)

**9.3. Rigidity theorem.** Every polygon for \(N\epsilon=-1,\ t\ge6\) has at most one triangulation. Otherwise a smallest counterexample has disjoint diagonal sets. Sum (1) and its reverse to get
\[
 (t-3)(a+b+f+g)\le 3(a+b-4)+f+g .
\]
For \(t\ge6\) the left side exceeds the right by at least \(12+2(f+g)\). This proves the theorem. Thus Q1 fails already for any two distinct prescribed root faces. This gives a second obstruction to the proposed classification, independent of failure of Q2.

**9.4. A field separating Q1 and Q2.** For \(K=\mathbb Q(\sqrt{53})\), \(e=(7+\sqrt{53})/2\) has norm \(-1\) and generates \(O\) as a ring by [M, Example 2.41]. If \(1<v<e\) were a unit then \(v-v'=j\sqrt{53}\) with \(0<j<(e+1)/\sqrt{53}<2\). For \(j=1\) the equation for the square of the trace gives \(53\pm4\), hence trace \(\pm7\) and no intermediate unit. Thus \(t=7\). The class bound is \(\sqrt{53}/2<4\). The polynomial \(X^2-X-13\) of \((1+\sqrt{53})/2\) has no roots modulo 2 or 3, precluding any quotient ring of size 2 or 3. Thus the class number is one. Q2 holds and Q1 fails.

**9.5. Trace five restrictions.** Set \(t=5\) and take a smallest relation if one exists. Equation (1) gives \(a+b\ge12+f+g\). If \(t=5\), adding the two total triangle-incidence sums gives \(6(n-2)\ge4n+3(a+b)+5(f+g)\). Indeed an ear in one triangulation has count at least six in the other, a two-to-large change goes from two to at least seven, and all other vertices contribute at least four. Thus \(n\ge24+4(f+g)\), already stronger than the finite test. Existence remains open. Trace four cannot be the trace of a norm-negative fundamental unit of a real quadratic field, since \(2+\sqrt5=((1+\sqrt5)/2)^3\). The trace-four row in Section 7.4 concerns only the formal power system in that suborder.

**9.6. Improvement to 30 at trace five.** Let \(h\) count the vertices having both counts at least three, and \(F=f+g\). Form the graph of internal diagonals of \(T\) on their endpoints. It is connected, since successive diagonals along a path in the dual tree share a triangle and hence a vertex. There are \(n-a\) vertices and \(n-3\) edges. Remove the degree-one vertices, exactly the vertices with \(m=2\), leaving a connected graph on \(b+g+h\) vertices with \(b+g+h+a-3\) edges. Indeed a path between remaining vertices cannot have a leaf in its interior, and no two leaves are adjacent since at least two centers remain. The degree sum in the remaining graph is at least \(4(b+g)-f+h\) by the lower bound of (1), the allowance of \(f\) discarded spokes, and degree at least one at every remaining noncenter. Hence
\[
 4(b+g)-f+h\le 2(b+g+h+a-3).
\]
Adding the symmetric inequality gives \(2h\ge12+F\). Each such vertex also contributes at least six instead of four in the incidence sum of Section 9.5. Therefore \(n\ge24+4F+h\ge30\).

**9.7. Remaining fields.** The only real quadratic fields still possible for unrestricted Q1 are \(\mathbb Q(\sqrt5),\mathbb Q(\sqrt2),\mathbb Q(\sqrt{13}),\mathbb Q(\sqrt{29})\), corresponding to \(t=1,2,3,5\). Indeed \(K=\mathbb Q(\sqrt{t^2+4})\) in the norm-negative case and Section 9.5 excludes four. Each displayed trace occurs. For the odd traces set \(D=t^2+4\). Then \(e=(t+\sqrt D)/2\) generates the integer ring by [M, Example 2.41] and has norm \(-1\). A smaller unit \(1<v<e\) would have \(0<v-v'\le v+1/v<e+1/e=\sqrt D\), impossible since this difference must be a positive integer multiple of \(\sqrt D\). The even case is Section 2.1. The class bound is less than two except at \(D=29\), where it is less than three and \(X^2-X-7\) has no root modulo two, excluding index two. All four fields therefore satisfy Q2.

## 10. Status and scope

| Statement | Status | Basis or remaining issue |
|---|---|---|
| F1-F3 with strong extension | PROVED | Sections 1.1-1.2 |
| Q1, any finite family of prescribed root triangles for negative-norm trace 1, 2 or 3 | PROVED | Sections 2, 7.5 |
| Q1, extra triangles in the cases specified over \(\mathbb Z[\sqrt2]\) | PROVED | Section 8.1 |
| Q1, unrestricted polygons over \(\mathbb Z[\sqrt2]\) and the other small negative-norm traces | PARTIAL | Section 8.2 isolates the missing step. General positive cases remain open here. |
| Q2, one-step strict descent over \(\mathbb Z[\sqrt2]\) | PROVED | Section 3 |
| Q2, all real quadratic fields and more generally fields with a chosen real place, degree at least two | PROVED | Sections 4.1-4.5, with the primitive/class number distinction |
| Q3, negative norm alone sufficient for both Q1 and Q2, even at class number one | REFUTED | Sections 4.4, 9.4 give different obstructions |
| Q1, norm positive or negative-norm \(t\ge6\) | REFUTED | Rigidity in Sections 1.2, 9.3 |
| Q3, least sizes of relations | PARTIAL | \(4,6,10\) for \(t=1,2,3\) with negative norm. None for positive norm or negative-norm \(t\ge6\). Negative-norm \(t=5\) requires at least 30, existence open. |
| Q3, finite interval types with unrestricted chain subdivisions | PROVED | Section 5.1. No finite arity or presentation asserted. |
| Q3, higher-degree Q1 | PARTIAL | Fan obstruction and density observations only. The cubic example satisfies Q2. |
| Q4, all sizes through 13 | PROVED | Computer-assisted finite exhaustion, Section 7 |
| Q4, all sizes | PARTIAL | Section 7 decides any fixed bound. No uniform connectivity proof or counterexample. |

The statements marked proved are supported by the derivations above, with the finite portions specifically identified. No independent agent or formal proof review was conducted. The scripts and two source PDFs are scratch artifacts. Validation was confined to the scratch proofs, computations and source hashes. Repository files were left untouched.

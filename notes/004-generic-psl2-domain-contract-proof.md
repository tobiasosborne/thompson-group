# 004 - Generic PSL2 Domain Contract Proof

Bead: `thompson-group-6gp.3`

## Purpose

This note promotes the exact-action conjecture in
`notes/003-psl2-ok-exact-action-conjectures.md` to a project-level proof
contract for the generic `ProjectivePoint` and `PSL2Element` layers.

It proves only the exact determinant-one matrix and homogeneous projective
action layer for a backend satisfying the obligations below. It does not
define a breakpoint set, topology, circle model, piecewise group, or
Thompson-like `PPSL(2,O_K)` theorem.

## Ground Truth And Code Contract

The computational layers and names are fixed in
`docs/design/001-computational-ppsl2-representation.md`, especially the
`DomainPolicy -> ProjectivePoint -> PSL2Element` layers and the convention
that `left * right` means `left` after `right`. The generic interface is in
`src/domain.jl:12-25`; the number-field extension obligations are listed in
`src/number_field_domain.jl:29-43` and
`docs/design/012-number-field-domain.md:21-35`.

`ProjectivePoint` normalizes homogeneous pairs through the active domain and
tests equality by cross multiplication; see `src/projective_point.jl:6-20` and
`src/projective_point.jl:44-47`. `PSL2Element` constructs through
`normalize_psl2_matrix`, multiplies matrices, calls backend inverses, and
applies the homogeneous action formula; see `src/psl2_element.jl:5-17`,
`src/psl2_element.jl:24-32`, and `src/psl2_element.jl:46-62`.

For the checked `Qsqrt2` backend, exact coefficient/fraction arithmetic,
determinant, inverse, matrix normalization, projective normalization, and
center equivalence are implemented in `src/q_sqrt2_domain.jl:13-162` and
designed in `docs/design/014-q-sqrt2-domain.md:11-64`.

## Backend Obligations

Let a concrete number-field backend supply a commutative coefficient domain
`R`, fraction field `F`, and embedding `R -> F`. The backend obligations are:

1. Exact arithmetic in `R` and `F`, with no zero-divisors in `R`.
2. Correct coercion of matrix entries to `R` and projective coordinates to
   `F`.
3. Exact determinant `det2(a,b,c,d) = a*d - b*c`.
4. Exact rejection of any `PSL2Element` matrix whose determinant is not `1`.
5. Exact inverse `inverse2(a,b,c,d) = (d,-b,-c,a)` for determinant-one
   matrices.
6. Projective-pair normalization that rejects `(0,0)` and preserves
   homogeneous equivalence over `F`.
7. Matrix-center normalization/equivalence exactly implements the chosen
   scalar-center identification. In the current generic code, `PSL2Element`
   equality compares normalized matrices, so a backend that wants equality
   modulo center must normalize center-equivalent matrices to the same
   representative or route equality through an equivalent exact mechanism.

The code enforces the calls, shape checks, and rejection paths that the
generic API can see. It does not create an automatic quotient relation by
itself, prove that a new backend's arithmetic is a field/domain
implementation, prove that its center normalization/equivalence is complete,
or prove that its chosen order/breakpoint policies have mathematical meaning.

## Theorem

Let `D` be a `NumberFieldDomain` whose backend satisfies the obligations
above. Then the generic `PSL2Element{D}` layer represents determinant-one
matrices with the backend-supplied center normalization/equivalence, and it
acts exactly on `ProjectivePoint{D}` homogeneous projective classes over `F`.
When that backend normalization/equivalence implements the scalar-center
quotient, the represented elements are determinant-one matrix classes modulo
that center.

More explicitly, if

```text
A = [ a  b ]
    [ c  d ]
```

has entries in `R` and determinant `a*d - b*c = 1`, then the action

```text
A * (x,y) = (a*x + b*y, c*x + d*y)
```

is well-defined on nonzero homogeneous projective classes over `F`;
`(A*B)*p = A*(B*p)`; `inv(A)*(A*p) = p = A*(inv(A)*p)`; and replacing `A` by a
scalar-center representative gives the same projective action.

## Proof

Inverse. In a commutative ring,

```text
[ a  b ] [  d  -b ] = [ a*d - b*c      0      ]
[ c  d ] [ -c   a ]   [     0      a*d - b*c ]
```

and the same computation in the other order gives the identity matrix when
`a*d - b*c = 1`. Thus `inverse2` is the mathematical inverse whenever the
backend determinant and arithmetic obligations are correct.

Nonzero preservation. If `A*(x,y) = (0,0)`, applying the inverse matrix gives
`(x,y) = (0,0)`. Since `ProjectivePoint` only admits nonzero pairs, the image
of an admitted point is again nonzero.

Projective well-definedness. If `(x',y') = lambda*(x,y)` for nonzero
`lambda in F`, then by distributivity

```text
A*(x',y') = lambda*(A*(x,y)).
```

Therefore equivalent homogeneous representatives have equivalent images. The
generic equality check by cross multiplication is the corresponding exact
test after normalization.

Product/action compatibility. Let

```text
B = [ e  f ]
    [ g  h ].
```

Expanding `A*(B*(x,y))` gives

```text
((a*e + b*g)*x + (a*f + b*h)*y,
 (c*e + d*g)*x + (c*f + d*h)*y),
```

which is exactly the matrix product formula in `src/psl2_element.jl:24-32`.
Thus `(A*B)*p = A*(B*p)` under the repository composition convention.

Inverse-action compatibility. The inverse computation gives
`A^{-1}*A = I = A*A^{-1}` as matrices, so the product/action compatibility
implies `inv(A)*(A*p) = p = A*(inv(A)*p)` for every projective point.

Scalar-center normalization/equivalence. If a scalar matrix `u*I` lies in the
determinant-one center being identified by the backend, then
`(u*I)*(x,y) = (u*x,u*y)`, the same projective point. Centrality also gives
well-defined multiplication of center classes:
`(A*uI)*(B*vI) = (A*B)*(uv)I`. Hence determinant-one matrices identified by a
correct scalar-center normalization/equivalence have the same exact action.

## Executable Qsqrt2 Check

The theorem obligations are exercised for the concrete `Qsqrt2` backend in
`test/q_sqrt2_psl2_fixtures_test.jl`. The contract testset checks nontrivial
translation/lower-shear matrices and several points, including `infty`, for
product/action compatibility, inverse action, scalar-center action,
center-normalized equality, and determinant-one rejection.

These checks validate the implemented `Qsqrt2` instance of the contract. They
do not choose or validate a canonical breakpoint set, topology, cyclic order,
or Thompson-like group over an algebraic integer ring.

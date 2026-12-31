# Delegate-authored script, archived 2026-12-31 (bead thompson-group-1m8).
# Purpose and mathematics: see the module docstring and
# notes/010-delegate-report-2-substitute-relations.md, delegate Section 7.
# Status: written by the delegated prover, not line-reviewed by the session
# agent; selected outputs were reproduced, see scripts/delegate_unimodular/README.md.
# Only change from the delegate's file: ASCII normalization of comments.
"""Finite tests for Sections 6-7 of prover_report.md. An edge crossing a labelled
triangulation gives the two-term recurrence in Section 7. Every pair of disjoint
triangulations must pass the vertex congruences from Section 6.1. Use unbounded
integer arithmetic only. All vertices are labelled and indexed from zero.
"""
from functools import lru_cache
from collections import Counter, defaultdict
from itertools import combinations

@lru_cache(None)
def triang(i,j):
    """Split at the triangle touching ij. Count incidences as well as edges."""
    if j==i+1:
        return [((),(0,0))]
    out=[]
    for k in range(i+1,j):
        for a,p in triang(i,k):
            for b,q in triang(k,j):
                edges=a+b+(((i,k),) if i+1<k else ())+(((k,j),) if k+1<j else ())
                v=(p[0]+1,)+p[1:-1]+(p[-1]+q[0]+1,)+q[1:-1]+(q[-1]+1,)
                out.append((tuple(sorted(edges)),v))
    return out

def pairs(n,t):
    groups=defaultdict(list)
    for A,v in triang(0,n-1):
        groups[tuple(i%t for i in v)].append(A)
    for group in groups.values():
        for A,B in combinations(group,2):
            if set(A).isdisjoint(B):
                yield A,B

def paths(A,e,n):
    """Walk from i to j. Left endpoint a encountered on arc i..j and
    right endpoint b on j..i. Flag True means the next diagonal retains a.
    """
    i,j=e
    cross=[]
    for a,b in A:
        if e[0] in (a,b) or e[1] in (a,b): continue
        if (i<a<j)!=(i<b<j):
            if not i<a<j: a,b=b,a
            cross.append((a,(b-i)%n,tuple(sorted((a,b)))))
    cross.sort(key=lambda t:(t[0],-t[1]))
    edges=tuple(v[2] for v in cross)
    shape=tuple(p[0]==q[0] for p,q in zip(cross,cross[1:]))
    for p,q in zip(cross,cross[1:]):
        assert (p[0]==q[0]) != (p[1]==q[1])
    return edges,shape

def length(shape):
    a=b=1
    for keep in shape:
        a,b=(a,a+b) if keep else (a+b,b)
    return a+b

def plan(A,B,n):
    """Minimize the number of unassigned labels before branching."""
    todo=[(length(shape),edges,shape) for e in B
          for edges,shape in (paths(A,e,n),)]
    out=[]; seen=set()
    while todo:
        item=min(todo,key=lambda v:(len(set(v[1])-seen),v[0]))
        todo.remove(item)
        out.append(item)
        seen.update(item[1])
    return out

# Coefficients in 1, E, where E^2 = t E + 1 and E>1. Signs use squared integer comparisons.
@lru_cache(None)
def power(t,k):
    if k==0: return (1,0)
    if k>0:
        a,b=power(t,k-1)
        return b,a+t*b
    a,b=power(t,k+1)
    return b-t*a,a

def mul(t,x,y):
    a,b=x; c,d=y
    return (a*c+b*d,a*d+b*c+t*b*d)

def sign(t,a,b):
    # 2(a+b E)=2a+t b + b sqrt(t^2+4)
    h=2*a+t*b
    if b<0: return -sign(t,-a,-b)
    if h>=0: return int(h>0 or b>0)
    return 1 if (t*t+4)*b*b > h*h else -1

def add(x,y):
    return x[0]+y[0],x[1]+y[1]

def unit(t,x):
    a,b=x
    return abs(a*a+t*a*b-b*b)==1

def width(t,m):
    """Lemma 7.1 bounds the exponent spread, with all summands <1."""
    assert (m-1)%t==0
    return 2*((m-1)//t)-1

def det_value(t,shape,labels):
    """Compute one positive determinant up to a unit. On the final
    crossing add the two terms without needing a new pair."""
    u=v=(1,0)
    for i,k in enumerate(labels):
        w=mul(t,v,power(t,k))
        total=add(u,w)
        if i==len(shape): return total
        u,v=(u,total) if shape[i] else (total,w)
    raise ValueError('empty crossing list')

@lru_cache(None)
def labelings(t,shape,fixed):
    """Cache valid tuples for a local path. For a single free exponent k
    write determinant P+E^k Q. If it is E^j, one summand has size at
    least E^j/2. Hence j or j-k is uniquely located, since E>2."""
    if None not in fixed:
        return (fixed,) if unit(t,det_value(t,shape,fixed)) else ()
    i=fixed.index(None)
    def put(k):
        return fixed[:i]+(k,)+fixed[i+1:]
    if fixed.count(None)>1:
        W=width(t,length(shape))
        return tuple(v for k in range(-W,W+1) for v in labelings(t,shape,put(k)))
    # Isolate P and Q from evaluations at 1 and E by dividing by E-1.
    # Avoid division by using values multiplied by t = (E-1)(1-E').
    a,b=det_value(t,shape,put(0))
    c,d=det_value(t,shape,put(1))
    Q=mul(t,(c-a,d-b),(1-t,1))
    P=(t*a-Q[0],t*b-Q[1])
    assert sign(t,*P)>0 and sign(t,*Q)>0
    def above(x):
        j=0
        def atmost(i):
            a,b=power(t,i)
            return sign(t,x[0]-t*a,x[1]-t*b)>=0
        while atmost(j): j+=1
        while not atmost(j-1): j-=1
        return j
    # j>log_E(P/t), j-k>log_E(Q/t), so only the larger term's
    # integer is fixed. Determine the other by subtraction and a log.
    def cand(x,y):
        j=above(x)
        a,b=power(t,j)
        r=(t*a-x[0],t*b-x[1])
        return (above(r)-1)-(above(y)-1)
    return tuple(put(k) for k in sorted({cand(P,Q),-cand(Q,P)})
                 if unit(t,det_value(t,shape,put(k))))

def solutions(n,t,A,B):
    todo=plan(A,B,n)
    def solve(i,assigned):
        if i==len(todo):
            assert set(assigned)==set(A)
            yield assigned
            return
        _,edges,shape=todo[i]
        for values in labelings(t,shape,tuple(assigned.get(e) for e in edges)):
            yield from solve(i+1,assigned|dict(zip(edges,values)))
    yield from solve(0,{})

def allowed(n,t,A,d):
    result=set(A)
    for i in range(n):
        for j in range(i+2,n):
            if (i,j) in result or (i,j)==(0,n-1): continue
            edges,shape=paths(A,(i,j),n)
            if unit(t,det_value(t,shape,tuple(d[e] for e in edges))):
                result.add((i,j))
    return frozenset(result)

@lru_cache(None)
def component(n,graph,A):
    """For n>6 and connected smaller cases, sharing any diagonal suffices.
    Repeatedly split a triangulation at its base and filter by graph."""
    def available(i,j):
        return j==i+1 or (i,j) in graph
    def visit(i,j):
        if j==i+1:
            yield frozenset()
        for k in range(i+1,j):
            if available(i,k) and available(k,j):
                for L in visit(i,k):
                    for R in visit(k,j):
                        yield L|R|({(i,k),(k,j)}&graph)
    C=set(A)
    V=list(visit(0,n-1))
    touched=True
    while touched:
        touched=False
        for T in V:
            if T&C and T-C:
                C.update(T)
                touched=True
    return C

def test(n,t):
    count=0; found=0
    for A,B in pairs(n,t):
        count+=1
        for d in solutions(n,t,A,B):
            found+=1
            g=allowed(n,t,A,d)
            assert all(e in g for e in B)
            if n>6 and not set(B)<=component(n,g,A):
                print("SEPARATION",n,t,A,B,d,g,flush=True)
                return False
    print("size,trace,pairs,solutions",n,t,count,found,flush=True)
    return True

if __name__=="__main__":
    for t,M in [(2,12),(3,14),(4,14),(5,14)]:
        for n in range(2*t+2,M+1):
            if not test(n,t): break

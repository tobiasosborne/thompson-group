# Delegate-authored script, archived 2026-12-31 (bead thompson-group-1m8).
# Purpose and mathematics: see the module docstring and
# notes/010-delegate-report-2-substitute-relations.md, delegate Section 7.
# Status: written by the delegated prover, not line-reviewed by the session
# agent; selected outputs were reproduced, see scripts/delegate_unimodular/README.md.
# Only change from the delegate's file: ASCII normalization of comments.
"""Cross-check Section 7 of prover_report.md. Reconstruct actual columns from the
reference triangulation and compare every predicted adjacency and norm.
Small checks also compare the final one-variable solver with brute force.
"""
from prover_cert import *

def direct(n,t,A,d):
    z=(0,0); one=(1,0)
    def sub(v,w):
        return v[0]-w[0],v[1]-w[1]
    def delta(j,i):
        p,q=V[j];r,s=V[i]
        return sub(mul(t,p,s),mul(t,q,r))
    def scale(u,v):
        return tuple(mul(t,u,x) for x in v)
    def mag(x):
        return x if sign(t,*x)>0 else sub(z,x)
    def edge(i,j):
        return j==i+1 or (i,j) in A
    V={0:(z,one),n-1:(one,z)}
    def visit(i,j,p=None):
        if j==i+1: return
        k,=[k for k in range(i+1,j) if edge(i,k) and edge(k,j)]
        if p is None:
            V[k]=(one,one)
        else:
            # Rescale endpoint columns so previous tip is their signed
            # difference up to a unit. Determine the new tip by addition.
            a=mag(delta(p,j))
            b=mul(t,mag(delta(p,i)),power(t,d[i,j]))
            V[k]=tuple(add(v,w) for v,w in zip(scale(a,V[i]),scale(b,V[j])))
        visit(i,k,j)
        visit(k,j,i)
    visit(0,n-1)
    g=set()
    for i,j in combinations(range(n),2):
        x=delta(j,i)
        assert sign(t,*x)>0
        if edge(i,j) or (i,j)==(0,n-1):
            assert unit(t,x)
        if j>i+1 and (i,j)!=(0,n-1) and unit(t,x):
            g.add((i,j))
    return frozenset(g)

def verify(n,t):
    count=0
    for A,B in pairs(n,t):
        for d in solutions(n,t,A,B):
            assert direct(n,t,A,d)==allowed(n,t,A,d)
            count+=1
    print("verified coordinates",t,n,count,flush=True)

if __name__=="__main__":
    from itertools import product
    for t in (2,3,4,5):
        for k in range(1,5):
            for shape in product((False,True),repeat=k-1):
                for i in range(k):
                    for rest in product(range(-1,2),repeat=k-1):
                        F=rest[:i]+(None,)+rest[i:]
                        actual=set(labelings(t,shape,F))
                        trial=[rest[:i]+(j,)+rest[i:] for j in range(-10,11)]
                        assert {v for v in actual if abs(v[i])<=10}=={v for v in trial if unit(t,det_value(t,shape,v))}
    print("one free exponent checks passed",flush=True)
    for n in range(6,13): verify(n,2)

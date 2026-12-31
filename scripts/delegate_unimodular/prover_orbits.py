# Delegate-authored script, archived 2026-12-31 (bead thompson-group-1m8).
# Purpose and mathematics: see the module docstring and
# notes/010-delegate-report-2-substitute-relations.md, delegate Section 7.
# Status: written by the delegated prover, not line-reviewed by the session
# agent; selected outputs were reproduced, see scripts/delegate_unimodular/README.md.
# Only change from the delegate's file: ASCII normalization of comments.
"""One more finite size for Section 7 by cyclic symmetry. A pair's orbit is
represented once, preserving both the order of the circle and hexagon moves.
The group action is free at prime size 13 since an invariant pair would
have invariant individual triangulations, each with <13 diagonals.
"""
from prover_verify import *

def representative(A,B,n):
    def rot(T,r):
        return tuple(sorted(tuple(sorted(((a+r)%n,(b+r)%n))) for a,b in T))
    for r in range(1,n):
        C=rot(A,r)
        if C<A: return False
        D=rot(B,r)
        if D<A: return False
        if tuple(sorted((C,D)))<(A,B): return False
    return True

def check(n,t):
    count=orb=found=0
    for A,B in pairs(n,t):
        A,B=sorted((A,B))
        count+=1
        if not representative(A,B,n): continue
        orb+=1
        for d in solutions(n,t,A,B):
            found+=1
            g=allowed(n,t,A,d)
            assert direct(n,t,A,d)==g and set(B)<=g
            if n>6 and not set(B)<=component(n,g,A):
                print("SEPARATION",n,t,A,B,d,g,flush=True)
                return False
    print("size,trace,pairs,orbits,solutions",n,t,count,orb,found,flush=True)
    assert count==orb*n
    return True

if __name__=="__main__":
    assert check(13,2)

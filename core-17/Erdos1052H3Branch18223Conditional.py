"""Condition on each included candidate and enforce all of its ordinary parents.

The integer logarithm bounds are outward roundings of x-x?/2 <= log(1+x) <= x.
An inconclusive leaf supplies an explicit compatible subset surviving the exact
rational tests at the final window. This is a necessary-condition search only.
"""
from fractions import Fraction as F
from math import prod
from Erdos1052H3Branch18223Cover import cover


def ceil(x):
    return -(-x.numerator//x.denominator)


def conditional(row, windows, limit=1000000):
    X, N, U = tuple(row["X"]),row["N"],set(row["U"])
    opens = [p for p in X if p not in (5,13) and all((q+1)%p for q in X)]
    upper, _, edges = cover(X,opens,N,U,windows)
    if upper < 2:
        return "closed",0,None
    M = (N-1)*2**windows+1
    j = 1
    while 17**j <= M:
        j += 1
    W = prod(F(q+1,q) for q in X)
    gap=2/W-1
    if gap<=0:
        return "closed",0,None
    pure=sum(not parents for parents in edges.values())
    tail_log=(F(1,2**1698)+F(1,17**512)+F(2*(len(opens)+pure),M-1)
              +F(4*j,M-3)+F(3,17**j-3))
    scale=64*M
    target_hi = gap-gap**2/2+gap**3/3
    bottom=(scale*(target_hi-gap**4/4-tail_log)).__floor__()
    top=ceil(scale*target_hi)
    Q=sorted(edges)
    hi=[ceil(scale*(F(1,q)-F(1,2*q*q)+F(1,3*q**3))) for q in Q]
    lo=[(scale*(F(1,q)-F(1,2*q*q)+F(1,3*q**3)-F(1,4*q**4))).__floor__() for q in Q]
    suffix=[0]*(len(Q)+1)
    for i in range(len(Q)-1,-1,-1):
        suffix[i]=suffix[i+1]+hi[i]
    bits={q:1<<i for i,q in enumerate(opens+Q)}
    parents=[sum(bits[p] for p in edges[q]) for q in Q]
    jtail=F(M+1,M-3)**j*F(17**j,17**j-3)*(1+F(1,2**1698))*(1+F(1,17**512))
    tail=F(M+1,M-1)
    nodes=0
    def visit(i,selected,available,lower,higher):
        nonlocal nodes
        nodes+=1
        if nodes>limit:
            raise OverflowError
        if lower>top or higher+suffix[i]<bottom:
            return None
        if i==len(Q):
            choices=[q for q in Q if selected & bits[q]]
            weight=W*prod(F(q+1,q) for q in choices)
            if weight<2<=weight*tail**available.bit_count()*jtail:
                return choices
            return None
        q=Q[i]
        if (available & parents[i])==parents[i]:
            res=visit(i+1,selected|bits[q],(available ^ parents[i])|bits[q],
                      lower+lo[i],higher+hi[i])
            if res is not None:
                return res
        return visit(i+1,selected,available,lower,higher)
    try:
        witness=visit(0,0,sum(bits[p] for p in opens),0,0)
    except OverflowError:
        return "undecided",nodes,None
    return ("closed" if witness is None else "survives"),nodes,witness


"""Upper bounds for any completion of a dyadic frontier in the 18223 branch.

At [N,2N-1) every odd ordinary factor of q+1 is at most N-1.
Inductively retain a superset of the possible primes in each window. Initially
the only usable ordinary factors are the open primes. Thereafter retain every
candidate, including mutually incompatible choices. The other possible factors
are 2 and 17. Primality filters discard only numbers with a compositeness witness.

At the final cutoff M the usual dyadic tail lemma contributes the fresh-root
factor and one (M+1)/(M-1) per open path. A candidate with several ordinary
parents is assigned to exactly one of them. Whenever the candidate is present
this parent is present. Two actual successors cannot use the same ordinary
parent. The assigned edges are therefore disjoint increasing paths. Each such
path starts at an initial open or at a candidate with no ordinary parent.
An actual open at M has no actual child and hence is a terminal path vertex.
Charging one tail factor per path covers all such opens, including empty
extensions of initial paths. The coarse bound simply counts every candidate
as both present and an extra possible open.
"""
from collections import defaultdict
from fractions import Fraction
from math import prod
from Erdos1052H3Branch18223 import possible_prime


def cover(X, opens, start, excluded, windows):
    N = start
    available = list(opens)
    edges = {}
    for _ in range(windows):
        products = [(1, ())]
        for p in available:
            if p <= N:
                products += [(d*p, parents+(p,)) for d, parents in products
                             if d*p <= N]
        added = []
        for d, parents in products:
            while d <= N:
                q = (d << (N//d).bit_length()) - 1
                if (q+1 < 2*N and q not in X and q not in excluded
                        and ((q+1)%2311 or q >= 73951) and possible_prime(q)):
                    if q in edges:
                        # A retained pseudoprime may create a second factorization.
                        # Only parents present in every representation are forced.
                        edges[q] = tuple(p for p in edges[q] if p in parents)
                    else:
                        edges[q] = parents
                        added.append(q)
                d *= 17
        available.extend(added)
        N = 2*N-1

    j = 1
    while 17**j <= N:
        j += 1
    tail = Fraction(N+1, N-1)
    fresh = Fraction(N+1, N-3)**j * Fraction(17**j, 17**j-3)
    initial = (prod(Fraction(p+1, p) for p in X)
               * (1+Fraction(1, 2**1698)) * (1+Fraction(1, 17**512)) * fresh)
    coarse = initial * prod(Fraction(q+1, q) for q in edges) * tail**(len(opens)+len(edges))
    path = defaultdict(lambda: tail)
    roots = []
    for q in sorted(edges, reverse=True):
        charge = Fraction(q+1, q) * path[q]
        if edges[q]:
            parent = max(edges[q], key=lambda p: path[p])
            path[parent] = max(path[parent], charge)
        else:
            roots.append(charge)
    return initial*prod(roots)*prod(path[p] for p in opens), coarse, edges


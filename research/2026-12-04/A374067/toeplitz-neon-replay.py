"""Independent n=5 replay in the absolute-weight and cumulative-gap conventions."""
from collections import Counter
from itertools import permutations


def coefficients(ranks, gaps):
    n = len(ranks) + 1
    answer = Counter()
    for permutation in permutations(range(n)):
        terms = Counter({(): 1})
        for i,j in enumerate(permutation):
            if i == j:
                continue
            rank = ranks[abs(i-j)-1]
            if gaps:
                updated = terms.copy()
                for powers, count in terms.items():
                    if len(powers) == 3:
                        continue
                    for r in range(rank):
                        updated[tuple(sorted((*powers,r)))] += count
                terms = updated
            else:
                terms = Counter({tuple(sorted((*powers,rank-1))): count
                                 for powers,count in terms.items()})
        for powers,count in terms.items():
            answer[powers] += count
    return answer


if __name__ == "__main__":
    increasing = (1,2,3,4)
    swapped = (1,2,4,3)
    monomial = (1,1,3)
    y0,y1 = (coefficients(r,False) for r in (increasing,swapped))
    x0,x1 = (coefficients(r,True) for r in (increasing,swapped))
    print("absolute y_1^2 y_3:",y0[monomial],y1[monomial])
    print("cumulative gaps x_1^2 x_3 (zero-based):",x0[monomial],x1[monomial])
    print("all cumulative cubic coefficients nondecreasing from sorted to swap:",
          all(x1[p] >= v for p,v in x0.items() if len(p)==3))

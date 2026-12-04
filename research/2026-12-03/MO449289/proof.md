# Commuting increasing integer sequences for a quadratic map

For every positive integer n put f(n) = (n²+n+4)/2. There are continuum many strictly increasing sequences g of positive integers that satisfy

    g(f(n)) = f(g(n)),        f(n)+2 ≤ g(n) ≤ f(f(n))−2

and start with the eight values 5, 9, 17, 29, 47, 73, 109, 155. Among extensions of these very same values, continuum many are O(n³) and continuum many exceed every cubic bound. Moreover, for **every** solution, even without specifying the eight values, log g(n)/log n fails to converge. Therefore an asymptotic power law g(n)=n^(α+o(1)) cannot describe any solution.

The original MO449289 asks for solutions, free parameters and cubic growth. A Math Stack Exchange answer identifies the forced orbits. A previous OMA submission explicitly proposes the continuum cardinality of the full solution set and reports a checked proof. The two opposite cubic behaviours with an identical prescribed prefix and the uniform obstruction to a limiting exponent are the distinctions established here. General bibliographic priority has not been determined.

Sources: [MathOverflow](https://mathoverflow.net/questions/449289), [cross-post](https://math.stackexchange.com/questions/4671396), [prior cardinality submission](https://github.com/lefttosolve2/open-math-agents/pull/108425).

## Interpolating inside each gap

Choose bits ε₀, ε₁, … independently. Prescribe the eight values above. At n=9,10,11 use 156,157,158 if ε₀=0, and 400,410,420 if ε₀=1. The next endpoint, at n=f(4)=12, has value f(29)=437 in both cases.

For n≥12 take the unique i with f(i)≤n<f(i+1). The left endpoint has value A=f(g(i)). At an interior n set

    g(n) = max(f(n)+2, A+n−f(i)) + ε_(i−3).

This is a recursion on smaller arguments because f(i)>i. Inside a block both entries of the maximum are strictly increasing. At the next endpoint, g(i+1)≥g(i)+1 implies f(g(i+1))≥A+g(i)+1. The distance between endpoints is just i+1, and g(i)≥f(i)+2. The endpoint therefore beats the linear entry, including the optional bit. It beats the other entry because g(i+1)≥f(i+1)+2. These inequalities give strict increase by strong induction. The inequalities involving f and f² hold at the endpoints by applying f to those at i. They persist inside, since f² grows by more than two per unit step in these blocks. The finite prefix has the stated properties, including commutation whenever f(n)≤11. The result grows faster than every linear function because it dominates f. An interior value at f(i)+1 recovers the bit at that block once g(i) is known, and g(9) distinguishes ε₀. Thus the bit encoding is injective. All integer sequences together have cardinality continuum.

## The two growth regimes

Write X=2x+1 and Y=2y+1. The condition

    16Y ≤ X³+27X

is preserved by (x,y)↦(f(x),f(y)). Indeed 4(2f(x)+1)=X²+19, and

    (X²+19)³+432(X²+19) − (X³+27X)²−4864
      = 3X⁴+786X²+10203.

The bound holds for every low seed with 4≤x≤11. Incrementing x by d allows y to increase by 2d while preserving the bound for x≥4. The interior lower entry f(n)+3 also satisfies the bound for n≥8. Induction now gives the explicit cubic bound for all n≥4 when ε₀=0.

For ε₀=1 let x₀=9 and x_(k+1)=f(x_k). Then

    (k+6)(x_k+2)³ ≤ 20g(x_k)

for every k. It starts with 6·11³≤20·400. Square the inductive bound and use 2(f(x)+2)≤(x+2)² for x≥2, 2f(y)≥y², and 5(k+7)≤(k+6)². Hence g(n)/n³ is unbounded on this subsequence. Each choice of the first bit leaves the remaining infinitely many bits free.

[Lean source](Interpolation.lean) certifies the injection, commutation, both bounds, strict increase, the cubic majorant and violation of every cubic bound. Follow the [parent replay instructions](../README.md) for the pinned Lean environment.

## No common power-law exponent

For x≥1 let x_j=f^j(x). For large j, x_j≥2 and

    (x_j/2)² ≤ x_(j+1)/2 ≤ (x_(j+1)+2)/2 ≤ ((x_j+2)/2)².

Consequently 2^(−j)log(x_j/2) increases, while 2^(−j)log((x_j+2)/2) decreases, and their difference tends to zero. Write B(x) for their common limit, strictly positive by x₂≥8. For any commuting g,

    lim_(j→∞) log g(x_j)/log x_j = B(g(x))/B(x).

If g had one limiting exponent, the limits on the orbits of 1 and 2 would have to be equal. The defining inequalities give g(1)∈{5,6}. The following exact comparisons distinguish all possibilities. Each entry gives an upper bound on one orbit exponent and a strictly larger lower bound on the other.

| Values at 1 and 2 | Smaller exponent | Larger exponent |
|---|---:|---:|
| g(1)=5, g(2)≤9 | orbit 2 < 35/12 | orbit 1 > 47/16 |
| g(1)=5, g(2)≥10 | orbit 1 < 59/20 | orbit 2 > 3 |
| g(1)=6, g(2)≤11 | orbit 2 < 13/4 | orbit 1 > 10/3 |
| g(1)=6, g(2)≥12 | orbit 1 < 67/20 | orbit 2 > 27/8 |

For example, B(y)/B(x)<p/q is certified once ((f^j(y)+2)/2)^q < (f^j(x)/2)^p. The reverse bound uses ((f^j(x)+2)/2)^p < (f^j(y)/2)^q. Monotonicity suffices when only a bound on g(2) is specified. The eight comparisons require only the third or fourth iteration and are reproduced with exact rational arithmetic in [growth_test.py](growth_test.py).

The unconditional Lean theorem `envelope_excludes_power_law` in [Exponents.lean](Exponents.lean) proves that the usual logarithmic quotient has no finite limit for every map satisfying the two original inequalities and commutation. The proof propagates strict rational comparisons along the two orbits without defining B. Its refined separating exponents are at least 3/100 apart in every case; in the closest case they are 99/34 and 153/52. The eight finite comparisons at iterates 3, 4 and 5 are evaluated by the kernel. [Kernel audit](exponents-check.log)

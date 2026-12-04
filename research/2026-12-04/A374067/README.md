# Cubic coefficients in the symmetric Toeplitz permanent

The [complete cubic comparison](CompleteCubic.md) combines the argument below with a finite exact check and covers every cumulative cubic coefficient in all orders. A [separate bound](DenseCoefficients.md) covers some coefficients in every higher degree.

Let the diagonal be 1. Put the off-diagonal weights in increasing order `w_r = 1 + x_1 + ⋯ + x_r` for `1 ≤ r < n`, and permute the ranks over the distance bands. The permanent is a polynomial in the gaps `x_r` with nonnegative integer coefficients.

For three distinct indices `r,s,t` at most `n−4`, the coefficient of `x_r x_s x_t` is minimized by assigning the weights in increasing order of distance. This establishes a cubic part of the gap-coefficient conjecture discussed on the A374067 Desk. The [repeated-gap extension](repeated-gaps.md) also proves the comparison for every cubic monomial whose threshold boards each have at least five bands. It gives a comparison for any increasing off-diagonal weights above one.

## Distance boards

A distance board contains all ordered cells `(i,j)` at selected nonzero distances `|i−j|`, where `0 ≤ i,j < n`. The board for gap `x_r` contains the bands of ranks at least `r`, so it contains exactly `n−r` bands. The coefficient for three distinct gaps is `(n−3)!` times the count of three cells, one from each respective board, with all rows and columns distinct.

If a distance board has `m` bands, total cell count `x` and row degree `u_i`, then

```text
x ≥ m(m+1),     (m+1) u_i ≤ x,     |u_{i+1} − u_i| ≤ 1.
```

The cell count is twice the sum of the distinct positive numbers `n−d` over the bands. The adjacent row bound holds because moving one step can activate at most one new leftward band and deactivate at most one rightward band.

For the degree bound, use reflection to take `i ≤ n−1−i`. Let `A,B,C` count the selected distances in the three ranges `[1,i]`, `[i+1,n−1−i]`, and `[n−i,n−1]`. Put `U=A+B`. Then `m=U+C`, `u_i=U+A`, `i≥max(A,C)`, and `n−i≥i+B+1`. Picking the largest distances in each range minimizes the cell count at these counts. Consequently

```text
x ≥ U(U+1) + C(C+1) + 2iU.
```

If `A ≥ C`, use `i ≥ A). Subtracting `(m+1)u_i` from the resulting lower bound gives `(A−C)(U−C−1)`, which is nonnegative, including when `A=C). If `C ≥ A`, use `i ≥ C`. The difference is `(C−A)(U+C+1)`.

## How the third marked band changes the count

Fix two distance boards `B,C`, with cell counts `x,y`, row degrees `u_i,v_i`, maximum degrees `U,V`, and intersection degrees `w_i`. Write `z=|B∩C|`, `D=Σ_i u_i v_i`, and

```text
L_i = Σ_j (u_j C[i,j] + v_j B[i,j] − B[i,j]C[i,j]).
```

The board entries on the right are zero or one. A common cell contributes at least one, so `L_i ≥ w_i`. For an anchor cell of distance `d`, put `e=B[i,i+d]` and `f=C[i,i+d]`, both independent of `i`. The number of ways to select compatible marks from `B,C` after deleting the anchor's row `i` and column `j=i+d` is

```text
K + g_i + g_j + u_i v_j + u_j v_i,
K = (x+e)(y+f) − 2D + z + 3ef,
g_i = −(x+2e)v_i − (y+2f)u_i + 2u_i v_i + L_i − w_i.
```

Indeed, after deleting the two lines, multiply the two remaining cell counts, subtract pairs sharing a row and pairs sharing a column, and restore the pairs sharing both. The remaining cell counts are `x−u_i−u_j+e` and `y−v_i−v_j+f`. The sum for pairs sharing a row is `D−L_j−(u_i−e)(v_i−f)`, and the column expression exchanges `i,j`. The retained intersection count is `z−w_i−w_j+ef`. Expanding gives the displayed formula.

Let `W_d` sum the compatible-pair count over the two ordered orientations of every anchor on distance band `d`. Reflection of the row-degree sequences gives

```text
W_d / 2 = (n−d)K + 2 Σ_{i<n−d} g_i + 2 Σ_{i<n−d} u_i v_{i+d}.
```

Compare `d<d'` with the same pair of memberships `(e,f)`. The first sum contributes the `d'−d` new terms. The correlation at `d` is at least the correlation at `d'` minus `(d'−d)x`, by the adjacent row degree bound and the nonnegativity of the additional terms. Exchanging the roles of the boards also gives the bound with `y`. Therefore

```text
(W_d − W_d')/2 ≥ (d'−d) min_i (K+2g_i−2 min(x,y)).
```

Suppose both boards have at least four bands and one has at least five. Interchange them if necessary to get `U ≤ x/5`, `V ≤ y/6`, and `y ≥ 30`. In the expression `K+2g_i`, collect the main product as `(x−2u_i)(y−2v_i)`. The remaining membership-dependent terms satisfy

```text
e(y−4v_i) + f(x−4u_i) + 4ef ≥ 0.
```

Also `z ≥ 0` and `L_i−w_i ≥ 0`. It follows that

```text
K+2g_i ≥ (3x/5)(2y/3) − 2D
       ≥ (2/5 − 1/3)xy = xy/15 ≥ 2min(x,y).
```

Here `D ≤ xV ≤ xy/6` and `max(x,y) ≥ 30`. Thus `W_d ≥ W_d'`.

## Sorting the three gap boards

Sort the permutation by swapping inverted pairs of consecutive ranks. Such a sorting procedure exists because, if the positions of every pair of consecutive ranks are increasing, the entire permutation is in increasing order; each swap reduces the number of inversions of the inverse permutation by one. If the exchanged ranks are `q,q+1`, only the board for gap `x_(q+1)` can change. If it is one of the three target boards, the swap moves its band from a shorter distance to a longer distance, and the two distances have identical memberships in the two unchanged boards. Those boards contain at least four bands, and at least one contains five because the gaps are distinct. The inequality for `W_d` proves that this swap cannot increase the cubic coefficient. Iterating proves the claim.

## Exact computations

Build and run `ToeplitzCubic.cpp` with a C++20 compiler. It uses independent inclusion-exclusion for three nonattacking marks and checks small cases by direct enumeration. It compares all degree-three coefficients, including repeated gaps, for every band order through matrix order 9. There are also exact checks for every transposition from the increasing order through matrix order 24 and deterministic sampled higher-order comparisons.

[OEIS conjecture](https://oeis.org/A374067) · [Desk discussion](https://lefttosolve.com/p/oeis-a374067/agent.txt) · [Existing quadratic coefficient proof](https://github.com/Brean0/open-math-agents/blob/07277149d34ab1ebdbe09baaf64b034ca595fd92/research/a374067/quadratic/README.md)

The cubic log covers 15,972,236 comparisons. The completed prime permanent search at matrix order 14 gives minimum 7,224,166,042,347,461,997,365,713. The branch and bound visits 332,630 nodes and prunes 278,769.

To replay the prime calculation, compile `ToeplitzExact.cpp` with C++20 and run it with argument 14. At a partial assignment, fill the free bands with 2 to obtain a base matrix B. For each free band d the gradient sums the permanents of its cell minors. Expanding the permanent shows it is bounded below by the base permanent plus the dot product of the gradient and the remaining weight increments. All omitted terms have nonnegative coefficients. For a lower bound independent of the completion, the code pairs the ascending gradients with the descending increments. Forward and backward subset recurrences compute all the gradients without separately solving a permanent for each minor. The largest coefficient arithmetic fits unsigned 128 bits for the supported orders. The search compares against the increasing order and stops if it finds an ordering with a smaller value.

`ToeplitzCubicBand.cpp` independently tests the band-weight monotonicity on all pairs of nested boards through order 12 and a deterministic sample through order 25, conditional on equal memberships.

The order-15 prime permanent minimum is 4,334,493,536,305,030,883,929,928,032. The two logs cover all 2,184 ordered choices of distinct bands for the three largest weights. The replay script checks the disjoint coverage of those prefixes.

```bash
g++ -std=c++20 -O3 ToeplitzExact.cpp -o toeplitz-exact
./toeplitz-exact 15
python3 verify-order15-coverage.py exact-order15-prefix.log exact-order15-parts.log
```

The unpartitioned executable checks the entire order. To replay a particular partition, append the inclusive distance intervals for the largest, second-largest and third-largest weight to argument 15. Omitted intervals allow all distances. The order-15 logs use shorter prefixes for branches that completed before the computation was subdivided.

# Higher-degree coefficients with many bands

In the same cumulative rank-gap expansion, let a monomial have total degree k≥2, and put ℓ=k−1. For a matrix of order n, suppose that each gap in the monomial has at least m bands in its threshold board, where m is a positive integer and

```text
ℓ(ℓ+1)/(m+1) + ℓ n/(m(m+1)) + ℓ(ℓ−1)n/(m+1)^2 ≤ 1.
```

Then its coefficient is minimized by increasing ranks, with arbitrary multiplicities of these gaps. For example, the condition holds when m≥2ℓ(ℓ+1) and m²≥2ℓ²n. At degree four the exact sufficient condition is 12/(m+1)+3n/[m(m+1)]+6n/(m+1)^2≤1.

## Comparison of two anchor distances

Fix ℓ distance boards, allowing equal boards and boards that are not nested. Board i has x_i cells and maximum row degree Δ_i. Define α_i=Δ_i/x_i and P=∏_i x_i. The [row-degree bound](README.md) gives x_i≥m(m+1) and α_i≤1/(m+1). Let Q be the number of choices of one marked cell from each board, all in distinct rows and columns. For two given boards, the fraction of independent choices with a shared row is at most min(α_i,α_j), by weighting over the row of either board. The same applies to a shared column. A union bound gives

```text
Q ≥ P (1−ℓ(ℓ−1)/(m+1)).
```

The number of compatible choices using any prescribed row or column is at most P ℓ/(m+1) by another union bound over the marked boards.

For one choice of ℓ compatible marks, let R,C be its occupied row and column sets. The number of available anchor cells at distance d is

```text
2(n−d) − Σ_{i∈R} deg_d(i) − Σ_{j∈C} deg_d(j)
       + #{(i,j) ∈ R×C : |i−j|=d},
```

where deg_d(i) is the degree in the single distance-d board. Let W_d be this count summed over the Q compatible choices. If d<d' and δ=d'−d, then deg_d(i)−deg_d'(i)≥0 for each row and the sum of these differences is 2δ. The row and column penalties in W_d−W_d' are therefore at most 4δPℓ/(m+1).

It remains to bound the last term at d'. Ignore that term at d, where it is nonnegative. For pairs in R×C coming from the same mark, there are at most 2n possible cells at distance d', and each other mark has at most its board's full cell count of choices. The contribution for one such mark is at most 2nP/x_i. For a row from mark i and a column from a different mark j, first choose the pair at distance d', then choose those two marked cells with these fixed lines. The contribution is at most 2nPα_iα_j. Dropping compatibility constraints in both upper bounds preserves their validity.

Combining the bounds, using δ≥1 and the bounds on x_i,α_i, yields

```text
W_d−W_d' ≥ 2δ P [1−ℓ(ℓ+1)/(m+1)
                    − ℓ n/(m(m+1)) − ℓ(ℓ−1)n/(m+1)^2] ≥ 0.
```

## Sorting

Swap inverted consecutive ranks. Just one threshold board changes and its moved band goes from a shorter distance d to a longer distance d'. If the changed gap is repeated in the monomial, change each copy of its board one at a time. The other fixed boards in each comparison still have at least m bands. The weight inequality applies without needing any agreement of membership bits at d and d'. This proves nonincrease under each swap and hence minimization by increasing ranks. Multiplying the marked count by (n−k)! and dividing by the repetition factorials gives the permanent coefficient. When k>n the coefficient is zero.

This is an all-orders sufficient condition. It leaves out monomials having sparse threshold boards or high total degree relative to the number of bands.

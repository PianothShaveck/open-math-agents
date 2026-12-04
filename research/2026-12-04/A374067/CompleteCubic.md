# The complete cubic coefficient comparison

For every matrix order, every coefficient of total degree three in the cumulative Toeplitz rank-gap expansion is minimized by increasing ranks. This includes repeated gaps. The proof reduces the exceptional distance-board comparisons to a finite exact computation. The full permanent inequality also involves the coefficients of degree four and above.

The expansion uses a diagonal of 1 and off-diagonal weights w_j = 1 + x_1 + ... + x_j for ascending ranks j. The [degree bound, band-weight formula and sorting argument](README.md) and the [identities for repeated gaps](repeated-gaps.md) give the proof framework. The estimates below enlarge the range of those band-weight comparisons and bound the cases needing enumeration.

## Band-weight comparisons

Write W_d(B,C;e,f) for the weight of an anchor band of distance d with fixed other boards B,C. Treat the two membership bits as independent in its formula. For a comparison of d<d' with constant bits, the indices added to the prefix sum in W_d/2 − W_d'/2 are n−d' through n−d−1, which are interior indices. The correlation term decreases by at most 2(d'−d) min(x,y) in this difference, as in the band-weight formula, where x=|B| and y=|C|. Thus it is enough to bound K+2g_i ≥ 2min(x,y) at these interior indices.

A board in matrix order at least 7 has maximum degree at most a quarter of its cell count except for two boards. The exceptions consist of just the farthest band or just the two farthest bands. Indeed, three or more bands follow from the general degree bound. For a single band with setback r=n−d, a row has degree at most 2. If r is 2 or 3, then 2d>n−1, so its degree is at most 1. The case r=1 is the first exception. For two bands d,e, the cell count is at least 8 except for the two farthest bands. A row of degree at least 3 must have both orientations of one band and at least one orientation of the other, so d+e≤n−1. Its board then has at least 2(n+1)≥16 cells, and its degree is at most 4.

First take B outside the two exceptions. Let m be the number of bands in C and V be its maximum degree. Whenever m≥6 or y≥max(14m,28), we have V≤y/7 and y≥28. The bound follows from the general degree inequality in the former case and V≤2m in the latter. The bit-dependent terms in K+2g_i are nonnegative since both degrees are bounded by a quarter of the respective cell counts. With D=Σ_i u_i v_i≤xV we get

```text
K+2g_i ≥ (x−2u_i)(y−2v_i) − 2D
       ≥ (1/2)(5/7)xy − (2/7)xy = xy/14 ≥ 2min(x,y).
```

If B comprises the two farthest bands, its cell count is 6 and every interior row has degree at most 1. For m≥5, or y≥24m when m≥2, we have V≤y/6 and y≥18. All membership terms are nonnegative on the relevant interior indices. Here

```text
K+2g_i ≥ 4(y−2V) − 12V = 4y−20V ≥ 2y/3 ≥ 12.
```

If B comprises only the farthest band, x=2 and every interior row has degree zero. Also D=2m because each endpoint of C has degree m. For m≥4, the bit-dependent terms on the relevant interior indices are nonnegative and

```text
K+2g_i ≥ 2y−4V−4m ≥ 2m(m−3) ≥ 8.
```

For m≤3 and y≥20, the bound V≤2m gives K+2g_i≥2y−12m≥4. In this last case, the membership bit for B is zero in every comparison needed. Two different anchor distances cannot both belong to the single farthest band. The virtual comparisons used in the repeated-gap proof also set that bit to zero, or restrict it to a class containing only a single distance.

In the distinct-gap case and the case with one double gap, the fixed boards whose weights we compare are nested. Take the smaller board as B. The only cases left by the estimates are the following.

- Generic smaller board, with m≤5 and y<max(14m,28).
- Smaller board consisting of the two farthest bands, with m≤4 and y<24m.
- Smaller board consisting of just the farthest band, with m≤3 and y<20. These are included in the first enumeration by allowing every subset of the larger board.

For a cubed gap, the fixed boards in each of the three comparisons are identical or differ by one band. The identical pairs are nested. For the other pairs both have the same number of bands m. If m≥5, the earlier estimate with degrees at most one sixth of the respective cell counts applies. If m≤4 and both boards are generic, either board with y≥max(14m,28) can serve as C. The remaining pairs consist of two m-band boards differing by one band, with both cell counts below that bound. The pairs involving a single farthest band that are not proved by the estimates are included there. If either board consists of the two farthest bands, we additionally enumerate the two-band boards sharing one of its bands and with cell count below 48.

## A finite bound on the matrix order

The setback of distance d in an order-n matrix is r=n−d. The cell count of a distance board is twice the sum of its setbacks. In the first exceptional family, every setback is at most 34. In the second one, the largest possible setback is at most (12m−1)−m(m−1)/2 ≤41 for 2≤m≤4. The additional exceptional families have smaller setbacks. Take L=41 for all of them.

For n≥4L+2=166, these boards live in the two opposing corner blocks, so their row degrees and the g_i values are supported in the first and last L positions. For fixed setbacks their entries in those blocks are independent of n, in coordinates measured from the nearest endpoint. The weight formula then has three regimes.

- If d<L, the prefix of length n−d incorporates all of the left block and the first L−d indices of the right block. The correlation uses pairs in the same block. Both contributions are independent of n for fixed d, and the only order-dependent term in W_d/2 is (n−d)K. Both membership bits are zero.
- If L≤d≤n−2L, the prefix incorporates the full left block and none of the right block. The correlation vanishes. The weight is affine in d with slope −2K, where both membership bits are zero and K=xy−2D+z≥0 is the unconstrained compatible-pair count.
- If d>n−2L, the prefix, the cross-corner correlation, and the membership bits depend only on n−d. The weight is independent of n at fixed setback.

These descriptions also apply to the virtual comparisons with one or both membership bits forced to zero. Increasing the order from 166 adds the same nonnegative amount to all head weights at fixed d, preserves all tail weights at fixed setback, and inserts an affine middle segment with the same lower endpoint and a possibly larger upper endpoint. Thus every comparison at larger orders follows from the comparisons at 166. Compare a head weight against the largest middle weight and a tail weight against the smallest middle weight. Head-to-tail comparisons with the same membership bits also follow directly by the nonnegative head increment.

## Exact verification and repeated gaps

`ToeplitzCubicFinite.cpp` enumerates the listed cases for 7≤n≤166. Its prefix-and-correlation formulas calculate each W_d/2 exactly and check nonincrease for each fixed class of membership bits. The cases with one bit forced to zero are checked for the fixed class of the remaining true bit. The mixed pairs used in the cubed-gap case are checked with both bits forced to zero. No floating-point arithmetic is involved. `ToeplitzCubic.cpp` covers the remaining small orders by direct cubic coefficient comparisons.

For the repeated-gap identities, the sum Q_d(B,f) is nonincreasing because its prefix difference uses only interior degrees and every interior degree is at most |B|/4. In the first exceptional board all interior degrees vanish. In the second one they are at most 1 and the board has 6 cells. Consequently the repeated-gap proof works with the band-weight comparisons just verified. Sorting consecutive ranks therefore cannot increase any cubic coefficient.

## Absolute weights use different coefficients

The statement concerns the cumulative expansion around the all-ones matrix. In the absolute-weight variables y_0,y_1,..., with only the diagonal fixed at 1, degree-three terms come from directed three-cycles. At order 5, weights y_0,...,y_3 on distances 1,2,3,4 give two orientations of the triangle {0,2,4} in the coefficient y_1^2 y_3. Swapping the variables on distances 3 and 4 reduces that coefficient from 2 to 0. In the cumulative gap variables, the corresponding zero-based monomial increases from 52 to 144. The independent computation `toeplitz-neon-replay.py` enumerates all 120 permutations and verifies both statements, as well as the cumulative cubic comparison for every monomial at that swap.

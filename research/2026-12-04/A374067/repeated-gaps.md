## Repeated gaps

The same argument covers two equal gaps when their shared threshold board has at least five bands and the single-copy board has at least four. It also covers three equal gaps when their threshold board contains at least five bands. For repeated factors use ordered marked cells, dividing by the factorial of each repeated multiplicity at the end.

For clarity, let `W_d(B,C;e,f)` be the algebraic formula above with the membership bits treated as independent arguments. The proof of monotonicity in `d` holds for any constant choices of the bits. Define

```text
Q_d(B,f) = 2(n−d)(|B|+4f) − 8 Σ_{i<n−d} deg_B(i).
```

Adding membership in one fixed board increases `W_d` by `Q_d` of the other board. When both bits change from zero to one, the increment is `Q_d(B,0)+Q_d(C,0)+8(n−d)`. These statements follow by collecting the terms linear in each bit and the term `4ef` per ordered anchor in the formula. When `B` has at least four bands, `deg_B(i)≤|B|/5`, so for any `d<d'` we have `Q_d(B,f)≥Q_d'(B,f)`.

If a sorted pair of consecutive ranks moves a distance band from `d` to `d'>d`, write `A_o,A_n` for the old and new board. Let `M(A,B,C)` count the ordered triples of mutually nonattacking marked cells in the three boards. The difference `M(A_o,A_o,B)−M(A_n,A_n,B)` is the sum of the differences when changing one copy of `A` at a time. In the first comparison the unchanged copy `A_o` contains `d` but misses `d'`; in the second, `A_n` has the opposite membership. The fixed board `B` has the same membership `f` at both distances. First compare weights with the changing membership bit forced to zero in both comparisons, which is nonnegative by the earlier bound. Restoring it adds `Q_d(B,f)−Q_d'(B,f)≥0` to the difference. If the exchanged ranks change only the single-copy board, both fixed boards are equal. When these two have exactly four bands, the earlier estimate with degrees `x/5,y/6` is unavailable. Thus the two-equal result is unconditional for all three threshold counts at least five, and still holds when the repeated gap has at least five bands and the single one has four.

For a cubed gap, compare the three copies one at a time and first force both membership bits to zero. Since each fixed board has at least five bands, each of the three differences is nonnegative. Restoring the true bits adds

```text
2Q_d(A_o,0) − Q_d'(A_o,0) + Q_d(A_n,0) − 2Q_d'(A_n,0) + 8(d'−d).
```

Using monotonicity in `d`, it suffices to bound the expression below by `Q_d'(A_o,0)−Q_d'(A_n,0)+8(d'−d)`. Put `δ=d'−d`, so `|A_o|−|A_n|=2δ`. For `i<n−d'` both anchors have the forward incident cell in their respective band. The backward cell contributes the indicator of `i≥d` versus `i≥d'`. Thus the sum of degree differences over this prefix is at most `δ). Applying the definition of `Q` gives

```text
Q_d'(A_o,0)−Q_d'(A_n,0)+8δ ≥ 4(n−d')δ ≥ 0.
```

Every such rank swap therefore preserves or reduces the cubed-gap coefficient, which proves the additional claim.

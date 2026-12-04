# A372607

The dossier extends the currently published prefix by five terms. For each row, subtract the preceding product from the first ludic number strictly greater than that product plus one. All five differences are ludic. [OEIS A372607](https://oeis.org/A372607)

| Index | Preceding product | Ludic number reached | Difference |
| ---: | ---: | ---: | ---: |
| 10 | 293543250 | 293543317 | 67 |
| 11 | 19667397750 | 19667397803 | 53 |
| 12 | 1042372080750 | 1042372080779 | 29 |
| 13 | 30228790341750 | 30228790341793 | 43 |
| 14 | 1299837984695250 | 1299837984695287 | 37 |

A direct indexed sieve checks the first two new terms. A head-count algorithm and a compressed window simulation agree at the final three arguments. The optimized programs also agree with the elementary list sieve on 1,248 thresholds at each of three prefix sizes.

## Lean

The proof file imports the unchanged registered statement, included under `registered/` for replay. The main declarations use only `propext`, `Classical.choice`, and `Quot.sound`. [Proof and audit](lean-audit.log)

- `later_term_le_72_ludic` proves that every actual term at most 72 from index six onward is ludic. The first five terms and their product 2310 are kernel-checked, and that divisor persists in every later product. The first non-head removed after the five stages headed by 2, 3, 5, 7 and 11 is 73.
- `later_term_ludic_of_wheel` proves that once the preceding product is divisible by 62994381450, every subsequent term at most 292 is ludic. The first eleven stages have matching deletion phases on the translated interval and on the original interval. At the next stage, the head is 41 and the first other number removed is 293.
- `exists_ludic_larger` proves unboundedness directly for the registered finite-list definition. `run_length_eq_liveAfter` and `stops_deleting_tail` verify the count update and termination rule used by the exact counter.
- `preceding_six` computes the first six terms' product, 53130, with kernel verification. The five much larger numerical rows above are C++ calculations.

The general conjecture remains open. [Desk notes](https://lefttosolve.com/p/oeis-a372607/agent.txt)

## Count algorithm

After j deletion stages, let r be the number of live positions in [2,x]. The current head k removes 1+floor((r−1)/k). Once k is at least r, all remaining positions will themselves become heads. The quotient q=floor((r−1)/k) decreases, so s stages of constant q change the state to (j+s,r−(q+1)s).

At offset d inside such a block, the exact test is count(floor((r−1−(q+1)d)/q))>j+d, with count the number of ludic heads in [2,its argument]. The argument is smaller than x and the predicate decreases with d. The window version tracks only potential survivors close to the desired threshold. The distance from r to the next deletion rank (q+1)k increases within a constant-q block, so processing can skip the rest of that block once that distance exceeds the current window size.

To reproduce the table, build `ludic-count-v2.cpp` with C++20 and optimization, then use a base of 300000000 with the following thresholds.

```sh
g++ -O3 -std=c++20 ludic-count-v2.cpp -o ludic-count
./ludic-count 300000000 293543251 19667397751 1042372080751 30228790341751 1299837984695251
```

## Restartable window

The indexed executable can also use a persisted bitmap of the small heads. The optional checkpoint argument preserves the exact current window and prefix registers so a stopped run can continue. Both executables use C++20. The index is stored as a binary file, so the two programs should use the same machine byte order.

```sh
g++ -O3 -march=native -std=c++20 ludic-index.cpp -o ludic-index
g++ -O3 -march=native -std=c++20 ludic-indexed-portable.cpp -o ludic-indexed
./ludic-index 4000000000 ludic-4e9.bin
./ludic-indexed ludic-4e9.bin --resume 48094005433724251 ludic-checkpoint.txt
```

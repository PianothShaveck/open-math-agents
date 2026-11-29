# 18223 branch of #78946 H3: Opus HIGH slot notes (16:38 UTC slot, 29 Nov)

Status: **partial result. No uniform upper bound on m = v2(n).** Do not submit as a PR or note on its own.
These are three facts to merge into `Erdos1052H3Branch18223Sources.md` if a later note needs them.
They reuse the notation of that file. Neither repeats the primitive-divisor count or the finite weight cuts.
Replay: `python3 Replay.py` (standard library only, a few seconds; no Lean, so no lock).
The first admissible b values used in §2 were rerun with `python3 ../Erdos1052H3Branch18223Colour.py` under WSL on 29 Nov 16:45 UTC.
It finishes in a few seconds and prints the same (root, b, a) triples as the table below.
At 16:47 UTC, under the shared lock, the baseline `Erdos1052H3Branch18223SourceReplay.py` also passed again on all 13 + 219 prefixes.
On the H3 board, the latest note at 16:44 UTC was 423096, by PianothShaveck about 34303. No note there states a bound on m.

## 1. Binary roots for every squarefree divisor of u, not just prime ones

Let d>1 be a squarefree divisor of u. Then 4d | 2m and 12d | 2m, but neither divides m, because u/d is odd.
So Φ_{4d}(2) and Φ_{12d}(2) divide 2^m+1. Since d is odd, Φ_{4d}(x)=Φ_{2d}(x^2)=Φ_d(-x^2) and
Φ_{12d}(x)=Φ_{3d}(-x^2). For k>1 we have Φ_k(y) ≡ 1-μ(k)y (mod y^2). Take y=-4:

    Φ_{4d}(2)  ≡ 1 + 4μ(d)  (mod 16),     Φ_{12d}(2) ≡ 1 + 4μ(3d) (mod 16).

Every prime factor of u is at least 283, so 3∤d and μ(d), μ(3d) = ±1. Both values are therefore 5 mod 8.
For a non-squarefree d the residue would be 1 mod 16, which is why only squarefree d are used. Run
`Replay.py` to check the residues numerically on several values of d, including 283·293 and the
non-squarefree 25 and 49.
The source file already proves that no odd prime of 2m divides 2^m+1, using lifting and simplicity.
Hence every prime factor of Φ_{4d}(2) has order exactly 4d, and every prime factor of Φ_{12d}(2) has order exactly 12d.
As in the prime case, each factor has a prime divisor p ≡ 5 (mod 8), distinct from 5 and 13. That divisor has
an ordinary child q ≡ 3 (mod 4) dividing (p+1)/2 ≡ 1 (mod 2d).
The roots have pairwise distinct orders, so they are distinct. All roots are 1 mod 4, while all the chosen
children are 3 mod 4. Each ordinary prime has a unique supplier, so the children are distinct too.
The stored 5 mod 8 candidates are 16381, 1048573 and 2228221. Each has 9 | ord_p(2), and 9 never divides 4d or 12d.
So for the stored roots the source check applies to every d without change. Conclusion:

> Every completion has at least 2(2^{ω(u)} - 1) distinct binary roots outside each stored prefix, each with a
> distinct child ≡ 3 (mod 4). Each such root has v2(p+1)=1 and is 1 modulo its order (4d or 12d). The child can be stored.

This increases the count of exterior primes from 4 to 2^{ω(u)+1} (one exterior 17-root and its exterior child, plus the roots).
It does not bound m.

## 2. A lower bound m ≥ 40914 (m ≥ 40938 using p | u ⇒ p ≥ 283) from the colour test

From the source identity, m = a + a_S with a_S = Σ_{p∈S} v2(p+1), and 128/65 < 17^b/2^a < 2 forces
a = bitlen(17^b) - 1, which increases with b. The documented colour screen gives b ≥ 10004 on all 13 roots
and therefore on all their descendants. The minimum is attained only at root 100; the other roots need larger b.
Thus a ≥ bitlen(17^10004) - 1 = 40890.
In S, the vertices 5, 13, 3 and 7 contribute v2 values 1+1+2+3 = 7. The two exterior binary roots of order
4r and 12r contribute one unit each. Their chosen children are ≡ 3 (mod 4), so each contributes at least 2.
These children differ from 3 and 7, because 3 and 7 are already supplied by 5 and 13; this holds even if a
child is stored. Hence a_S ≥ 7 + 2 + 4 = 13, and

    m ≥ 40890 + 13 = 40903,   and m = 6u with u odd  ⇒  m ≡ 6 (mod 12)  ⇒  m ≥ 40914.

This is a **lower** bound. It is the companion to the documented e ≥ 10240, and is not the H3 target.
In general §1 gives a_S ≥ 7 + 3·2(2^{ω(u)} - 1): each root contributes 1 and each child at least 2. Hence
m ≥ bitlen(17^b) - 1 + 1 + 6·2^{ω(u)} for every completion.
On every root the components of 5 and 13 are exactly {3,5,7,13}, so stored S vertices add nothing to the 7 units used here.
The per-root first b then gives bounds that also hold for the descendants of each root. In the table, e is rounded up
to a multiple of 512 and m to the class 6 mod 12.

| Saved roots | first b | a ≥ | m ≥ | m ≥ (all p \| u at least 283) | e ≥ |
|---|---:|---:|---:|---:|---:|
| 100 | 10004 | 40890 | 40914 | 40938 = 6·6823 | 10240 |
| 101, 102, 107, 114, 115 | 17173 | 70193 | 70206 | 70206 = 6·11701 | 17408 |
| 88 | 83338 | 340640 | 340662 | 340674 = 6·56779 | 83456 |
| 5, 9, 10 | 100511 | 410834 | 410850 | 410862 = 6·68477 | 100864 |
| 87 | 120005 | 490515 | 490530 | 490566 = 6·81761 | 120320 |
| 1 | 137178 | 560709 | 560730 | 560778 = 6·93463 | 137216 |
| 86 | 230006 | 940140 | 940158 | 940206 = 6·156701 | 230400 |

The fifth column uses only the fact that every prime factor of u is at least 283. Up to row 87 the resulting u is prime,
and for row 86 it is a product of primes at least 283. The residue-class conditions of H3 on these primes can only raise these values.
That refinement has not been applied.

## 3. No stored open vertex can be supplied by a seed

Call a stored prime other than 5 and 13 *open* if it divides no stored shift. Suppose an open p is supplied by the
binary seed. Then ord_2(p) divides 2m = 12u but not m, so v2(ord_2 p) = 2, 4 | p-1 and 9 ∤ ord_2(p).
Suppose instead it is supplied by the 17-seed. Then v2(ord_17 p) = s+1 ≥ 10, so 1024 | p-1.
In all 13 + 219 saved rows, every open p has v2(p-1) = 1, or else lies in {16381, 1048573, 2228221}. Those three have
9 | ord_2(p) and v2(p-1) = 2 < 10. So every stored open needs an **ordinary** supplier, which is outside the
stored prefix and at least N. The packing in `Erdos1052H3Branch18223Colour.py` allows unused opens and seed endpoints for opens.
This fact only tightens H_S and H_T. The source file shows that the first-b minima come from the component inequalities alone,
so the minima do not change. The fact is recorded so that later tightening can use it. Replayed in `Replay.py`.

## 4. A mod-16 obstruction to minimal child coverage

For each squarefree divisor d > 1 of u, exactly one of Φ_{4d}(2) and Φ_{12d}(2) is 13 mod 16, since μ(3d) = −μ(d). Charge each factor for the full subtrees of its prime divisors in the binary forest. These charges are disjoint across factors and from the subtrees of 5 and 13, by exact orders and uniqueness of the ordinary supplier.

Each factor costs at least three units at 2 from a selected p ≡ 5 mod 8 and its chosen child q ≡ 3 mod 4. If it costs exactly three, its only root is p and its only other vertex is q, with v2(q+1) = 2. Its prime factors are simple, so the cyclotomic value equals p. With no further ordinary children, q+1 = 4·17^j and p+1 = 2·17^k·q for some j,k ≥ 0. Reducing modulo 16 gives q ≡ 3 and p ≡ 5, ruling out this minimal subtree for the factor that is 13 mod 16. Each pair of factors therefore spends at least seven units. Including the initial seven units from {3,5,7,13} gives

    m − a ≥ 7 + 7·(2^{ω(u)} − 1) = 7·2^{ω(u)} ≥ 14.

Equality in the four-unit charge for the factor that is 13 mod 16 requires v2(q+1) = 3. Otherwise the fourth unit buys one ordinary vertex of valuation one. This vertex has no ordinary children and is therefore 2·17^h−1 ≡ 1 mod 16. It can be a second root, a second child of p, or a child of q. In all three cases the cyclotomic value is still 5 mod 16. Thus in the four-unit case its only root and child satisfy q = 8·17^j−1, p = 2·17^k·q−1. Both j and k are even. An odd j would give 3 | q, and with j even an odd k would give 3 | p. Both primes differ from the already supplied 3.

This uses the original H3 assumptions and the valuation balance. For the saved roots, apply also the exact condition from H3 of #78946 that each prime divisor r of u satisfies r ≥ 283 and r mod 8 ∈ {1,3}. Starting at the lower bounds of §2, the replay factors successive odd u and checks both this condition and 6u ≥ a_min + 7·2^{ω(u)}.

| Saved roots | m ≥ |
|---|---:|
| 100 | 40962 |
| 101, 102, 107, 114, 115 | 70386 |
| 88 | 340674 |
| 5, 9, 10 | 410898 |
| 87 | 490566 |
| 1 | 560886 |
| 86 | 940242 |

These necessary conditions leave m unbounded. The minimum 40962 uses the published colour minima as inputs. The residue filter already attains the same numerical bound starting from the 13-unit charge.

## Ideas tried without success (so they are not repeated)

* **Weight route.** All forced roots from §1 and the 17-roots of order 2^{s+1}d are ≡ 1 modulo their order. Their
  weights go to 0 as u, e grow, so no form of W(S) < 2 or W(T) < 65/64 can bound m.
* **Higher 17-orders.** For d>1, Φ_{2^{s+1}d}(17) is odd and ≡ 1 (mod 17). The
  "outside ±1 mod 17" trick therefore gives no new forced exterior child; only the d=1 factor (17^{2^s}+1)/2 ≡ 9 works.
* **Budget identities.** m = a + a_S and e = b + b_T are identities; with both sides unbounded, every count of
  forced primes gives only lower bounds on m. Getting an upper bound would require bounding ω of the ordinary
  support, which is equivalent to finiteness on this branch.

Attribution: setting and H3 from @sarrazola (#78946); 18223 split from @PianothShaveck (#101380); frontier and dyadic
coverage from @aroth01, @cristian-frunze and @ChristFollower873461 (#60813); source and colour identities from the earlier slot notes in
`Erdos1052H3Branch18223Sources.md`.

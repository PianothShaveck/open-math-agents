# A power-law lower bound for the counterexamples to A339991

Let \(f\) be the map in A339991. It halves an even number, sends an odd prime
\(m\) to \(m^2-1\), and subtracts one from an odd composite. Let
\(p=\lceil\sqrt[3]{2^{8987}}\rceil\). The [Lean cycle certificate](https://github.com/PianothShaveck/open-math-agents/blob/81a67b859bfd62484457f7a80ab4320a7ed323c7/proofs/oeis-a339991.lean)
proves that \(p\) lies on a cycle above one.

**Theorem.** For every \(k\ge0\), the interval
\([8^k p,8^k(p+1))\) contains at least \(\lceil152\cdot4^k/255\rceil\)
distinct positive integers whose orbits reach \(p\). Their sequence value
is \(-1\). In particular, as \(X\) tends to infinity the number of such
integers up to \(X\) is \(\Omega(X^{2/3})\).

**Proof.** Append a binary digit to an integer \(m\ge p\). The child \(2m\)
returns to \(m\) in one iteration. Allow the child \(2m+1\) if it is divisible
by at least one of \(3,5,7,11,13,17\). This child is larger than each of those
primes and is therefore composite. Its first two iterates are \(2m,m\).
In particular all vertices along the resulting inverse path stay above one.

Put \(M=255255=3\cdot5\cdot7\cdot11\cdot13\cdot17\).
For a residue \(r\bmod M\), let \(D(r)\subseteq\{0,\ldots,7\}\)
consist of the three-bit words for which each successive digit is allowed
by the preceding rule. These tests depend only on \(r\).
There is an integer weight function \(h\) on the residues, with
\(0\le h(r)\le255\), such that

\[
 h(183202)=152,\qquad
 \sum_{d\in D(r)}h((8r+d)\bmod M)\ \ge\ 4h(r)\quad(0\le r<M).
\]

The finite verification takes integer arithmetic only. Initialize \(h(0)=0\)
and all other weights to 255. Replace every weight simultaneously by the
minimum of its previous value and the floor of one fourth of the sum on the
left. This descending sequence stabilizes because its entries are bounded
nonnegative integers. After 126 changes the stated seed weight and all
255255 inequalities hold. The [C++ verifier](basin.cpp) first generates
the weights by three one-digit passes, then checks each inequality by
separately testing all eight three-digit words. The intermediate sum fits
in 16 bits, since it is at most \(8\cdot255\). Integer bisection gives
\(p\bmod M=183202\); [seed.py](seed.py) checks the two bounding cubes.

Starting with \(p\), induction shows that the total weight of the surviving
words of length \(3k\) is at least \(152\cdot4^k\). Distinct words with the
same length give distinct integers in the stated interval, and each
contributes at most 255. This proves the interval bound. For \(X\ge p+1\),
choose \(k\) with \(8^k(p+1)\le X<8^{k+1}(p+1)\). It follows that
the count up to \(X\) exceeds
\(\frac{152}{255}(X/(8(p+1)))^{2/3}\).

The order of magnitude is a lower bound. The constant depends on the
certified seed, which has 902 decimal digits. The counting argument applies
to any other starting integer larger than 17 with positive residue weight.

Run `python3 seed.py`, followed by `c++ -O3 -std=c++17 basin.cpp -o basin`
and `./basin`. [Verification log](basin.log) · [OEIS A339991](https://oeis.org/A339991)

**Kernel certificate.** [Complete.lean](Complete.lean) proves the stated integer bound and avoidance of 1 for every element of the list. [Orbit.lean](Orbit.lean) connects the inverse tree to the original map. [WeightCheck.lean](WeightCheck.lean) certifies all 255255 inequalities. The final [audit](complete.log) reports only `propext`, `Classical.choice` and `Quot.sound`.

For a clean replay with the pinned Lean 4.33.1 project, expose the A339991 OMA statement and add the current directory to `LEAN_PATH`. Copy the standalone cycle proof at the link above to `RootResult.lean`. Compile each module with `lean -j1 -DElab.async=false -o NAME.olean NAME.lean` in the order RootResult, Weights, Basin, WeightCheck, Orbit, Complete. To regenerate the weight numerals, run `./basin weights.bin` followed by `python3 gen_weights.py weights.bin`. The two-prime cycle search uses the prime-prefix reduction proposed by @ordinarybob.

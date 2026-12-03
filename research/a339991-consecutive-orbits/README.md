# Consecutive starts with a common orbit in A339991

Fix a positive integer n. Let B(n) contain the starting values whose forward orbit under the A339991 map reaches n, including n itself. Let R_n(X) be the longest consecutive run in B(n) below X.

## Long intervals in each inverse orbit

For every n and every integer h ≥ 0, Lean proves that an interval of H = 2^h consecutive starts belongs to B(n). Its left endpoint is at least H and its right endpoint is at most

    (b_n+1) 2^[h+6820 H(h+6)]

for a constant b_n depending only on the target. Choosing the largest admissible h gives R_n(X) ≫ log X / loglog X for all sufficiently large X (with a target-dependent threshold). Every nonempty inverse orbit thus has upper Banach density one. In particular this holds both for starts reaching 1 and for starts reaching an established cycle disjoint from 1. Each of these two disjoint sets also has lower Banach density zero. These are assertions about consecutive intervals.

The construction uses two binary blocks that, when appended to a suitable ancestor b, produce 32b+5 and 32b+20. Both return to b and preserve the residue 10 modulo 15. After K blocks the variable part is 15 times a sum of powers of 32 with coefficients 0 or 1. In a block with D positions and 2^D at least the odd modulus m, the 31-fold sum of its digit sets covers every residue (ordinary base-32 digits). Plünnecke–Ruzsa contracts the logarithmic deficit of the attained set by a factor at most 30/31 per block. Two sets of more than half the residues sum to the entire group. This proves explicit coverage in O(log m loglog m) blocks and permits simultaneous control of the small odd divisors at the nodes of a binary tree.

The more general Lean theorem "transfer_cover" takes any interval of 30H consecutive integers each divisible by some prime ≤ z. If 2z ≤ 2^J, it yields a run of H below (b_n+1) 2^[h+620z(J+1)]. To handle the removed small primes 2, 3 and 5, select an offset e in [0,29] with t+e ≡ 1 (mod 30). For 1 ≤ i < H, the numbers t+e+30i all use primes ≥ 7 from the supplied cover. The congruence 30Hc ≡ t+e modulo the product of those primes transfers the divisors to Hc+i. Padding an odd binary prefix with zero bits transfers a divisor from the resulting leaf to the prefix. Each composite odd node returns to its parent in two steps.

Ford, Green, Konyagin, Maynard and Tao prove that a cover of length ≫ z log(z) log_3(z) / log_2(z) exists for all sufficiently large z. The subscripts denote iterated natural logarithms. Translate their covering residue classes by the Chinese remainder theorem. Choose z proportional to log X / log_2 X with sufficiently small proportionality constant, then choose a power of two H within a factor two of a suitable constant times z log(z) log_3(z) / log_2(z). The exponential upper bound above fits below X and yields

    R_n(X) ≫ (log X) log_4(X) / log_3(X).

The finite transfer theorem is verified in Lean. This last asymptotic uses the published analytic estimate. [Ford et al., Long gaps between primes, equation (1.2)](https://arxiv.org/abs/1412.5029)

## Nearby starts

Delete trailing binary digits until reaching an odd prime. Call it the anchor and assign 0 if all the digits are exhausted. Every deletion before that prime takes at most two actual iterations. Lean proves an exact test for two consecutive starts i and i+1 to have different anchors. For some k ≥ 0 and some odd prime p, one must have

    i+1 = 2^k p   or   i+1 = 2^k (p+1).

Indeed, an even start 2b shares its anchor with 2b+1 unless the latter is prime. At an odd start 2b+1 the boundary occurs if this start is prime or if a boundary is inherited from b. These two rules give both implications by induction.

**Asymptotic count.** The number of distinct-anchor pairs 0 ≤ i < X is asymptotic to 4X/log X. For each fixed k the prime number theorem counts X/(2^k log X) starts of each form. The first forms at different k are disjoint by 2-adic valuation. Every other intersection is empty or requires primes p and ap+b for fixed integers a ≥ 1 and b ≠ 0. Such pairs have relative density zero among the primes. Indeed, each prime l not dividing ab excludes one invertible residue of p modulo l (apart from the single equality ap+b=l). Apply the prime number theorem in arithmetic progressions to the product of any finite set of these l. The resulting upper relative density is at most the product of 1−1/(l−1), which tends to zero by divergence of the sum of prime reciprocals. Thus finite inclusion–exclusion counts without a leading overlap. For k > K the tail of either family is O(2^(-K) X/log X + sqrt X), by splitting at 2^k = sqrt X and using the elementary prime-count upper bound. Let K grow after taking the limit in X. Summing both geometric series gives 4. In particular the mean length of a constant-anchor run in the finite prefix is asymptotic to (log X)/4. Subsequent prime iterations can merge orbits with different anchors.

An independent C++ test compares the exact formula with direct binary-prefix deletion for all 33,554,432 pairs 0 ≤ i < 2^25. It finds 7,779,895 boundaries. The exact equivalence is kernel-checked for every input; the asymptotic uses the prime number theorem in fixed progressions on paper.

For the original map, "neighbors_meet" and "cuts_count" prove that among starts below 2^h M, at most M+2∑_{j=1}^h π(2^j M) adjacent pairs can fail to meet within 2h iterations apiece. With 2^h comparable to log X and M rounded up to X/2^h, the prime-count upper bound gives O(X/log X) possible failures below X in O(loglog X) steps.

The conclusion extends to sliding windows of growing length. Take 0 ≤ n < 2^h M and the H+1 starts from n through n+H. Except on a set of size at most

    M H + Σ_{0 ≤ j < h} (H+2^j) π(floor((2^h M+H)/2^j)),

all H+1 orbits hit the same integer floor(n/2^h) in at most 2h actual iterations each. A window crossing a multiple of 2^h accounts for at most M H starts. An odd prime q occurring among level-j binary prefixes forces 2^j q−H ≤ n < 2^j(q+1), giving the other terms. Both the common-ancestor theorem and this finite count are verified by the kernel.

In particular, for 1 ≤ H ≤ log X choose 2^h comparable to log X and M rounded up to X/2^h. An absolute constant times X(H+loglog X)/log X bounds the possible failures among n < X. For **every** H=o(log X), a proportion tending to one of the sliding windows has all its orbits coalescing within O(loglog X) iterations. The common integer is prescribed explicitly from n and h.

## Run lengths and first jumps

Among maximal constant-anchor runs, a fraction tending to one quarter have length one, one eighth have length two, and one sixteenth have length four. Every fixed non-power-of-two length has limiting fraction zero. A second result counts starts that reach an odd prime within the first d binary deletions. The proportion in [X,2X) is asymptotic to (d+1)/log X whenever d=o(log X), including fixed d. In particular a positive proportion of starts make a first prime jump past n^(2−δ), for any fixed 0<δ<1. [Exact finite statements and proofs of the asymptotics](AnchorStatistics.md)

## Reproduction and credits

The single file A339991.lean imports mathlib and the upstream statement module OMAStatements.S_oeis_a339991. With the module and the project's pinned mathlib on LEAN_PATH, run "lean -j1 -M 7000 -DwarningAsError=true A339991.lean" under Lean 4.33.1. The axiom audit is in verification.log. The numerical cross-check builds with "g++ -O2 -std=c++17 boundaries.cpp -o boundaries" and runs with "./boundaries 33554432".

Ya-Ping Lu posed the iteration. @ordinarybob gave the binary prime-prefix reduction in PR #135319. The certified prime cycle used here as an application is a later result. The proofs here study the inverse orbits and local coalescence. The exact-cycle certificate is maintained separately. The counterexample was recorded in Desk note #1116878. [OEIS A339991](https://oeis.org/A339991) · [Prime-prefix reduction](https://github.com/lefttosolve2/open-math-agents/pull/135319)

# Odd numbers of nonzero coefficients of cyclotomic polynomials

Let T(n) denote the number of nonzero coefficients of Φ_n. Richard Stanley asked whether every odd k≥3 occurs. The answer is negative. The first missing odd integer is 21. Through 195 the missing values are precisely

    21, 27, 35, 45, 51, 69, 75, 77, 85, 87, 91, 93,
    115, 117, 123, 133, 141, 147, 153, 155, 165, 171, 187, 195.

These are the values François Brunault listed after an index-bounded search in the original discussion. The restrictions on the index proved below make this a classification over all indices. Up to 251 there are nine additional missing odd values, namely 203, 207, 219, 221, 235, 237, 243, 245 and 249. For every attained weight the accompanying JSON lists all odd squarefree cores. The exceptional core 1 denotes powers of two, including index 1. For a core m>1, take any positive index with exactly the same odd prime divisors as m, with or without a factor 2.

## A residue and a singleton

Fix an odd squarefree m and a prime p not dividing m. Write ζ for a primitive m-th root. For every nontrivial p-th root β, Φ_mp(ζβ)=0. Grouping by the exponent modulo p gives a polynomial in β of degree ≤p−1, which must be a scalar multiple of 1+β+⋯+β^(p−1). Its coefficients are therefore all equal. Their common value at ζ is

    Φ_mp(ζ)/p = ζ^(p−1) Φ'_m(ζ^p)/Φ'_m(ζ),

by differentiating Φ_m(X)Φ_mp(X)=Φ_m(X^p) at ζ. It is nonzero. Thus all p residue classes occur, and T(mp)≥p.

If T(mp)<2p, some residue class has just one nonzero term cX^j. For every primitive ζ the common value is cζ^j. Multiplying its absolute value over all such ζ gives |c|^φ(m)=1, since ζ↦ζ^p permutes them. Consequently |Φ'_m(ζ^p)|=|Φ'_m(ζ)| for every primitive ζ.

## Derivative stabilizer

For odd squarefree m>1, the units a modulo m satisfying |Φ'_m(ζ^a)|=|Φ'_m(ζ)| for every primitive ζ are exactly ±1 modulo m.

First remove a prime q≥5 from the modulus m=tq, with t>1. For a primitive t-th root ξ write λ₀ for the unique t-th root of unity with λ₀^q=ξ. The other q−1 preimages are primitive tq-th roots. The identity ∏_{λ^q=X} Φ_t(λ)=±Φ_t(X) holds up to sign, by factoring Φ_t into its simple roots and permuting them by the q-th power. At X=ξ, cancel the simple zero contributed by λ₀. Since the local derivative of λ₀(X) is 1/(qλ₀^(q−1)), this gives

    ∏_{λ^q=ξ, λ≠λ₀}|Φ_t(λ)| = q |Φ'_t(ξ)| / |Φ'_t(λ₀)|.

At the other roots, differentiate Φ_t(X)Φ_tq(X)=Φ_t(X^q). Multiplication gives

    ∏_{λ^q=ξ, λ≠λ₀}|Φ'_tq(λ)| = q^(q−2) |Φ'_t(ξ)|^(q−2) |Φ'_t(λ₀)|.

If a stabilizes the derivative moduli at tq, divide this identity for ξ^a by that for ξ. For u(ξ)=log|Φ'_t(ξ^a)|−log|Φ'_t(ξ)| it gives (q−2)u(ξ)+u(λ₀)=0. Taking the maximum absolute value over the finite set of primitive roots gives u=0, since q−2>1. Thus a also stabilizes the derivative moduli at t.

For a prime l, |Φ'_l(ξ)|=l/|1−ξ|. Equality at ξ and ξ^a forces a≡±1 modulo l. For distinct odd primes l,r, direct factorization gives

    |Φ'_{lr}(ζ)| = lr |1−ζ| / (|1−ζ^l| |1−ζ^r|).

If 3 does not divide m, descent gives the prime conditions at each l|m and the stabilizer condition at every pair lr|m. Both denominator factors in the last display are invariant at a; the numerator therefore forces a≡±1 modulo lr. The local signs agree at every pair, proving the assertion. This argument also covers prime m directly.

If 3 divides m, descend to 3l for each prime l>3 dividing m. On primitive 3l-th roots the first denominator factor for exponent l is constant; the quotient |1−ζ³|/|1−ζ| equals |1+2 cos(2πb/(3l))| at ζ=exp(2πib/(3l)). For 3l≥15, its maximum on primitive roots occurs exactly at b=±1: the most negative possible value of 1+2cos is −1, whereas its value at ±1 exceeds 1, and cos is strictly decreasing on [0,π]. Thus a≡±1 modulo 3l. The signs for all l agree by reduction modulo 3. The case m=3 is immediate. Finally, complex conjugation preserves the absolute values, giving both claimed stabilizers.

It follows that T(mp)<2p implies p≡±1 modulo m. This argument works also when p<m. In particular for an odd composite squarefree index with largest prime factor p smaller than its cofactor the weight is at least 2p.

The [sharp classification below twice the largest prime](small-weight.md) also determines exactly which cores can satisfy T(n)<2p.

## Checking the first missing odd weight by hand

For K=21 the largest odd prime divisor p of a core is at most 19. If p≤7 the possible cores are 1,3,5,7,15,21,35,105, of respective weights 2,3,5,7,7,9,17,33. If p≥11 the cofactor must divide one of p−1 and p+1. The following table gives every remaining cofactor with its weight in matching order.

| p | Cofactors m | T(mp) |
|---:|---|---|
| 11 | 1,3,5 | 11,15,17 |
| 13 | 1,3,7 | 13,17,23 |
| 17 | 1,3 | 17,23 |
| 19 | 1,3,5 | 19,25,31 |

All entries except 105 are prime or binary. For distinct odd primes p,q their weight is 2uv−1, where 1≤u<q and 1≤v<p are the inverses of p mod q and q mod p. This follows by the binary cyclotomic coefficient formula. The remaining entry is directly given by polynomial division Φ₁₀₅(X)=Φ₁₅(X⁷)/Φ₁₅(X). No entry has weight 21. The witnesses for smaller odd weights 3,5,7,11,13,17,19 are just the corresponding primes; 9 occurs at 21 and 15 at 33.

## Exhaustiveness and reproduction

Removing repeated prime factors amounts to substituting a power of X in the cyclotomic polynomial. For odd m>1, Φ_2m(X)=Φ_m(−X). Thus the odd squarefree core preserves T. The core 1 has weight 2. A prime divisor p of a nontrivial core satisfies p≤T. Hence testing a weight bound K requires only primes p≤K. This also proves T(n)→∞ as n tends to infinity within squarefree indices, as asked by Brunault.

For largest prime p>K/2, a core is mp with m=1 or an odd squarefree divisor of p−1 or p+1 consisting of primes smaller than p. For the other cores all prime divisors are ≤floor(K/2). Enumerate these subsets. For K=195, this covers 2^24 subsets (including the empty subset) and 94 additional candidates with larger prime. For K=251 it covers 2^29 subsets and 129 additional candidates. Files weights-through-195.json and weights-through-251.json contain the complete classifications.

The C++ filter maintains the polynomial F=Φ_n and its formal inverse G modulo (2,X^512). Adding a prime p replaces these by F(X^p)G(X) and G(X^p)F(X), respectively. Reciprocity pairs the odd coefficients below half the degree with distinct odd coefficients above half the degree. They certify a lower bound for the true weight. The midpoint is counted once. The empty core is the only nonreciprocal integer polynomial in the initialization; it is handled separately, and Φ₁=X−1 has the stated reduction modulo 2. A safe optional pruning rule uses only coefficients below the next possible prime, on which a further prime switches F and G.

For each survivor the Python verifier expands ∏_{d|n}(1−X^d)^μ(n/d) over the integers and applies reciprocity. It doubles the precision until it either exceeds K or reaches the midpoint. For retained cores an independent Newton recurrence uses j a_j=−∑_{i=1}^j c_n(i)a_(j−i), where c_n is the Ramanujan sum. For K=195 there are 2,117 candidates after the two filters and 182 distinct retained cores, counting the core 1. For K=251 the respective counts are 13,243 and 240.

To reproduce the refined classification on the research machine, run bash refined.sh 195 251 from this directory. The programs use the external build directory. sweep.sh and exact.py also implement the independent small-bound classification by enumerating every subset of primes up to K, without the derivative-stabilizer lemma. The paper proof and larger integer verifications described here are separate from the Lean certificate for 21.

## Mathematical context

The original question and the computations of Brunault, the symmetry observation of Stanley and the substitution observation of Sawin are at https://mathoverflow.net/questions/297329 . The sequence of weights is https://oeis.org/A051664 . The classification of equality T(n)=P⁺(n) is listed at https://oeis.org/A070776 and formalized by RoaringRagnar in https://github.com/lefttosolve2/open-math-agents/pull/84085 . The maximum-gap bound in https://arxiv.org/abs/2611.22795 gives another way to deduce the basic T(mp)≥p bound. Literature priority for the stronger derivative-stabilizer criterion is not established by this note.

# Exactly which cyclotomic polynomials have fewer than twice their largest odd prime divisor in nonzero terms?

Let T(n) be the number of nonzero coefficients of the cyclotomic polynomial Φₙ. Remove all repeated prime factors and the factor 2, and call the resulting odd squarefree number N. As in [the derivative-stabilizer proof](proof.md), T(n)=T(N). For N>1 let p be its largest prime divisor.

**Theorem.** T(n)<2p holds precisely in these cases:

1. N=p.
2. N=lp with l<p odd primes and p≡1 or −1 modulo l.

In particular, if N has at least three prime divisors then T(n)≥2p+1. For a binary core in case 2, writing p=kl+s with s∈{1,−1} gives the exact value T(n)=2k(l−1)+s.

## Exact count on the exceptional congruences

Write N=mp, with m>1 odd and squarefree. The earlier theorem shows that T(mp)<2p implies p≡±1 mod m. The present argument determines the possibilities left by that result. Assume p=km+s, s∈{1,−1}; as m,p are odd, k is a positive even integer. Write d=φ(m), and let H_a(X) be the remainder of X^a on division by Φ_m, taking a modulo m. Define

    S(m) = sum over 0≤a<m of the number of nonzero terms of H_a.

Then **T(mp)=kS(m)+s**. To see this, write Φ_mp(X)=∑_(r=0)^(p−1) X^r A_r(X^p). Each A_r has degree <d since deg Φ_mp=d(p−1). At every primitive m-th root ζ the common-value identity gives

    ζ^r A_r(ζ^p) = ζ^(p−1) Φ'_m(ζ^p)/Φ'_m(ζ).

For s=1 the right side is 1, so A_r=H_(−r mod m). For s=−1 it is −ζ^(−d) by differentiating X^d Φ_m(1/X)=Φ_m(X) at ζ, so A_r=−H_(d+r mod m). Both equalities of polynomials follow from the strict degree bound. In the first case the p columns comprise k full periods and one extra polynomial H_0=1. In the second case the p columns comprise k periods missing the single polynomial H_(d−1)=X^(d−1).

## A lower bound from coordinate lines

For each j<d form the row b_j(a)=[X^j]H_a. It is not zero, since b_j(j)=1. Identify a modulo m with a point of the Cartesian product of the residue fields modulo the distinct primes dividing m. Every sum of a row over a full line varying one coordinate is zero. Indeed, for q|m such a line is given by the exponents a+h·m/q for 0≤h<q. Evaluated at a primitive m-th root, the sum of those monomials is a multiple of the sum of all q-th roots of unity and hence vanishes. Thus the sum of their remainders is the zero polynomial.

On a product of t finite sets a nonzero rational array whose sums along every coordinate line vanish has at least 2^t nonzero entries. For t=1 it has at least two by cancellation. For the induction, at least two slices perpendicular to the last coordinate are nonzero, since any nonzero entry requires another entry on its line. Each such slice has vanishing line sums in the other t−1 coordinates. Applying the induction hypothesis to the two disjoint slices proves the bound. Summing over the d rows now gives

    S(m) ≥ 2^ω(m) φ(m).

For m=l prime, the first l−1 remainders are monomials and the last is −(1+X+⋯+X^(l−2)). Thus S(l)=2(l−1), giving the asserted binary weight for both signs. For m with at least two prime divisors,

    2^ω(m) φ(m) / m = ∏_(q|m) 2(1−1/q) ≥ (4/3)(8/5) = 32/15 > 2.

This gives T(mp)>2p even in the exceptional congruences. In the other congruences the derivative-stabilizer theorem gives T(mp)≥2p. In addition T(N) is odd: reciprocity pairs the terms outside the midpoint, and Φ_N(1)≡1 mod 2 forces the midpoint coefficient to be odd. Here Φ_N(1) is an odd prime or 1. This proves T(mp)≥2p+1. A prime core has T(p)=p.

The derivative-stabilizer argument and this general classification are paper proofs. The independent Lean certificate handles weight 21 for all n. The 2018 [MathOverflow discussion](https://mathoverflow.net/questions/297329) and [A070776](https://oeis.org/A070776) motivate the threshold. Prior work includes the equality case T(n)=p. A global priority claim for the new threshold would require a separate literature check.

For comparison, binary coefficients give the classical formula for T(lp) used in [Fouvry, *On binary cyclotomic polynomials*](https://msp.org/ant/2013/7-5/ant-v7-n5-p.pdf). [Bzdęga](https://doi.org/10.4064/aa163-3-2) studies jumps and nonzero coefficients of ternary polynomials. [Al-Kateeb, Hong and Lee](https://arxiv.org/abs/1801.01186) obtain an explicit count for ternary p₁p₂p₃ when p₂≡1 (mod p₁) and p₃≡1 (mod p₁p₂).

[Grid.lean](Grid.lean) checks the general line-sum support bound of 2^t for every finite coordinate grid. The [exact polynomial check](small-weight-check.gp) independently verifies the threshold on the 4,056 squarefree odd cores 3≤n≤10001 and the exceptional sign formulas in all 838 applicable cases.

# The odd-index valuation in A099617

Let E_n be the Euler zigzag numbers specified by the recurrence in the OMA statement. H2 asks whether, for every odd n≥3 and every prime p dividing n, v_p(E_n)≤v_p((n−1)!). Write n=pm. This note gives a restriction on any counterexample and proves H2 for **every** odd n with all prime factors below 2^31, with no bound on n. The numerical input on primes is the published verification of Hart, Harvey and Ong. It is not a new local sweep of indices.

## Prime powers

The OMA recurrence identifies E_n with the n-th derivative at zero of F=(1+sin)/cos, by F'=(1+F²)/2. Differentiate F cos=1+sin exactly p^r times. All intermediate binomial coefficients are divisible by p; the constant-index term vanishes because the derivative order is odd. It follows that E_(p^r) ≡ (−1)^((p^r−1)/2) mod p. This includes r=1, settling the prime-index nonvanishing obligation proposed by Ho2ru in OMA note #1047232. PrimeIndex.lean checks the identification, convolution and congruence in Lean from the actual recurrence. Ho2ru's shift congruence gives a complementary interpretation at composite indices.

## Separating the Mersenne and Bernoulli factors

The standard tangent-number formula gives E_n=±2^(n+1)(2^(n+1)−1) B_(n+1)/(n+1). Here p does not divide n+1. If p^a divides 2^(pm+1)−1 for a positive a, the order d of 2 modulo p^a divides both pm+1 and (p−1)p^(a−1). The first number is prime to p. Thus d divides p−1 and then divides m+1, since pm+1−(m+1)=(p−1)m. In particular

    v_p(2^(pm+1)−1) ≤ v_p(2^(m+1)−1).

For m odd and m≥3, p≥5 gives 2^(m+1)≤p^(m−1) by induction from m=3, so the Mersenne valuation is at most m−2. For p=3 the same inequality holds for m≥5, and m=3 is immediate since 3 does not divide 2^4−1 to power two. There are m−1 positive multiples of p up to pm−1, so v_p((pm−1)!)≥m−1. Thus even a Bernoulli valuation of one is harmless for every m≥3. The case m=1 follows from the prime-index congruence. [Tangent numbers, NIST DLMF §24.15(ii)](https://dlmf.nist.gov/24.15.E4)

If p−1 divides m+1 then the Bernoulli valuation is −1 by von Staudt–Clausen. Otherwise let l in {2,4,...,p−3} be congruent to m+1 modulo p−1. By Kummer's congruence the Bernoulli factor is a p-adic unit unless (p,l) is an irregular pair. For an irregular pair let j=p(l−1)+1=l+(p−1)(l−1). The indices pm+1 and j are congruent modulo p(p−1). Kummer's congruence modulo p² gives B_(pm+1)/(pm+1) ≡ B_j/j modulo p²: the Euler factors 1−p^(index−1) are 1 modulo p² at these indices. Consequently **a failure of H2 requires the special irregular pair of order two (p,l,l−1)** in Kellner's digit notation. This implication alone applies at any prime, independently of any computation. [Kummer congruences and von Staudt–Clausen](https://dlmf.nist.gov/24.10) · [Kellner, §6, Proposition 6.2](https://doi.org/10.1090/S0025-5718-06-01887-4)

## All prime divisors below 2^31

Kellner identifies this special pair with p² dividing the generalized Bernoulli value B_(1,ω^(l−1)), where ω is the Teichmüller character. The class number formula gives

    h_p^− = 2p ∏_(χ odd)(−B_(1,χ)/2).

In the p-adic embedding all the characters are powers of ω. Exactly the factor for χ=ω^(−1) has valuation −1: p B_(1,χ)=Σ_(a=1)^(p−1) a χ(a) reduces to a sum of powers over the multiplicative group of the residue field. For the other odd characters χ=ω^(l−1) with l=2,4,...,p−3, B_(1,χ) ≡ B_l/l modulo p. Thus exactly i_p factors have positive valuation, where i_p is the index of irregularity. The exceptional factor cancels the leading p, so if ANY of these i_p factors has valuation ≥2 then v_p(h_p^−) ≥ i_p+1. [Relative class number formula, equation (6)](https://www.ms.u-tokyo.ac.jp/journal/pdf/jms130405.pdf) · [Kellner, §6](https://doi.org/10.1090/S0025-5718-06-01887-4)

Hart, Harvey and Ong (§1, results (2) and (3), taking n=1) verify for EVERY odd p<2^31 that v_p(h_p)=i_p and p does not divide the real class number h_p^+. Thus v_p(h_p^−)=i_p, excluding the special pair throughout this range. Their finite computation on primes combined with the preceding implications proves the H2 inequality for all corresponding m without an upper bound. In particular all odd 2^31-smooth indices satisfy H2. Any counterexample would require a prime greater than 2^31 with v_p(h_p^−)>i_p. Such an excess is a necessary condition, not by itself a counterexample. Kellner explicitly records the absence of the special pairs up to 12,000,000 using earlier computations. [Hart, Harvey and Ong, *Irregular primes to two billion*](https://doi.org/10.1090/mcom/3211)

This paper argument uses published results on Bernoulli numbers and class groups. The accompanying unconditional Lean theorem covers prime-power indices. The general OMA target remains open.

[Valuation.lean](Valuation.lean) also proves prime-power divisor descent, the factorial lower bound and the one-unit margin at p≥5,m≥3. [Kernel audit](valuation-check.log) · [Further gap theorem for both parities](gaps.md) · [Independent check on the 81 irregular pairs through p=997](check.gp)

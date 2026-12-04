# Cyclotomic products and the permutation requested in MO191601

James Propp asks when a product P of cyclotomic polynomials, with nonnegative coefficients and rational values at every nth root of unity, admits a permutation whose kth power fixes |P(ζ^k)| points, and asks for a linear realization if a permutation is unavailable. Fix n≥1 and a primitive nth root ζ.

**Universal classification.** Every such P admits the requested permutation exactly for n=1,2. If one additionally requires all the evaluations to be nonnegative, the universal property holds exactly for n=1 and for prime n. These statements concern the permutation and linear-map questions in the [original post](https://mathoverflow.net/questions/191601); [the OMA statement and its prior proof](https://github.com/lefttosolve2/open-math-agents/pull/164275) treat one geometric-sum family.

## Testing an individual polynomial and constructing its linear map

Write P(X)=Σ a_j X^j and c_r=Σ_(j≡r mod n) a_j. The evaluations are all rational if and only if c_r=c_(ur mod n) for every unit u modulo n and every r. Indeed the Galois automorphism ζ↦ζ^u must fix each Fourier value, and the discrete Fourier transform is invertible. Conversely the displayed symmetry fixes the values under every Galois automorphism. The evaluations, being algebraic integers, are then ordinary integers.

This test also constructs the requested map **over the integers**. For each divisor d of n, the multiplicity m_d=c_r is constant on residues r with ζ^r of order d. Take m_d copies of the companion matrix of Φ_d. These integer matrices are invertible over the integers and their complex eigenvalues list exactly the required roots with multiplicities. On a free module of rank P(1) the result A satisfies A^n=I and tr(A^k)=P(ζ^k) for every integer k.

For an individual permutation let F(e)=|P(ζ^e)| for e|n. Rationality makes the desired value at k equal to F(gcd(k,n)). The unique possible number of cycles of length d is

    C_d = (1/d) Σ_(e|d) μ(d/e) F(e).

Their being nonnegative integers for all d|n is necessary and sufficient, by Möbius inversion of F(e)=Σ_(d|e)d C_d. If they pass, form that many cycles of each size. At k=n all N=P(1) points are fixed, so the permutation must have order dividing n. The unmodified nonnegative-evaluation case is the cyclic-sieving existence criterion of [Alexandersson and Amini, Theorem 2.7](https://doi.org/10.1016/j.disc.2019.01.037).

## Sharp constructions

For n=1 use the identity. For a prime n=p, put H=P(ζ)∈ℤ and N=P(1). Since the c_r for r≠0 are equal, N−H=p c_1 and |H|≤N. If H≥0 take H fixed points and c_1 cycles of length p. For p=2 we also have N≡|H| mod 2 for either sign, so |H| fixed points and (N−|H|)/2 transpositions suffice.

For any odd prime p take

    P(X)=(1+X+⋯+X^(p−2))^p.

The geometric sum is the product of Φ_d over d|p−1, d>1. At each nontrivial pth root z it equals −z^(−1) before taking the pth power, so P(z)=−1. But P(1)=(p−1)^p≡−1 mod p. A permutation with one fixed point, all of whose remaining cycles have length p, would require P(1)≡1 mod p. The smallest example is (1+X)^3 at n=3.

For **each composite n**, choose a prime p properly dividing n. For 1≤u<n coprime to n put H_u(X)=1+X^u+⋯+X^((p−1)u), and form

    Q(X) = (∏_(u∈U(n)) H_u(X))².

Every H_u is a product of cyclotomic polynomials by (X^(pu)−1)/(X^u−1). All coefficients are nonnegative. At any nth root z the Galois group permutes the evaluated factors, hence the product is a rational integer, and squaring makes it nonnegative. At a primitive nth root every factor is nonzero, since z^u has order n>p. At z=ζ^(n/p) every factor vanishes, since z^u has order p. A point fixed by a permutation must also be fixed by its (n/p)-th power. Positive fixed count at k=1 together with zero at k=n/p is therefore impossible. This proves both asserted classifications with a cyclotomic product for every prohibited modulus. No novelty claim for the general cyclic-sieving criterion is intended.

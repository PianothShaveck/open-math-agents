# A gap theorem for hypothetical failures at a fixed prime

For each odd prime p, write S_p for the positive odd integers m such that n=pm violates H2 at p. Then

    #{m ≤ X : m ∈ S_p} = O_p(1 + log* X).

Here log* counts iterations of the natural logarithm until the argument is at most 1. This bound holds even if irregular pairs of order two of the special type occur and even if their p-adic zeros are multiple. In particular for every fixed y, the number of odd y-smooth indices n≤X violating H2 at any prime is O_y(1+log* X). This is a paper proof.

From the tangent-number formula and the order argument in [proof.md](proof.md), every m in S_p satisfies

    v_p(B_(pm+1)/(pm+1)) ≥ (1−log_p 2)m − O_p(1).

The coefficient is positive for every odd p. The indices with p−1 dividing pm+1 are already excluded by von Staudt–Clausen, so fix one even residue l in {2,4,...,p−3} of pm+1 modulo p−1. For the Teichmüller character ω, the nonprincipal character ω^l has the Kubota–Leopoldt analytic branch. Along m≡l−1 mod p−1 it satisfies

    L_p(−pm,ω^l) = −(1−p^(pm)) B_(pm+1)/(pm+1).

The Euler factor is a p-adic unit. Put G(x)=L_p(−px,ω^l) for x∈Z_p. This analytic function is not identically zero on any open ball. Indeed every such ball contains a positive integer in the progression m≡l−1 mod p−1 by CRT, and the interpolation value is nonzero since the even positive Bernoulli numbers are nonzero. [Construction and interpolation of the p-adic L-functions, Part I](https://warwick.ac.uk/fac/sci/maths/people/staff/cwilliams/lecturenotes/lecture_notes_part_i.pdf)

Every zero α in Z_p is isolated and has a positive finite multiplicity e_α. To check this, factor the first nonzero term from the local convergent Taylor series and shrink the ball so that the remaining factor has constant absolute value. Since Z_p is compact and the zero set is closed, there are only finitely many zeros. Choose disjoint neighborhoods of them on which v_p(G(x))=b_α+e_α v_p(x−α). On the compact complement, v_p(G) is bounded above. Hence every sufficiently large m in S_p on this branch lies near one of its zeros and satisfies v_p(m−α)≥c_α m−C_α for some c_α>0.

If m<M are assigned to the same zero, the ultrametric inequality gives v_p(M−m)≥c_α m−C_α, hence

    M ≥ m + p^(c_α m−C_α).

Two successive applications of this gap exceed exp(m) for all sufficiently large m. There are consequently O_(p,l,α)(1+log* X) elements assigned to α up to X. Summing over the finitely many zeros and residues proves the assertion. For fixed y the number of possible prime divisors is finite as well, so the bound for y-smooth indices follows by summing over p≤y. At y<2^31, [the class-number result](proof.md) gives an empty exceptional set.

## Both parities and the original denominator equality

The same gap estimate applies at even indices n=pm. In this case E_n is the absolute value of the signed secant Euler number. Its value up to a sign is 2L(−n,χ₄), for the odd character of conductor four. The special-value identity also follows by expanding the generating function for these Dirichlet values: 2(e^t−e^(3t))/(1−e^(4t))=1/cosh(t). For any odd residue l of n+1 modulo p−1 use the branch L_p(−px,χ₄ω^l). Its character is nonprincipal because its conductor has a factor four. On the required progression it interpolates (1−χ₄(p)p^n)L(−n,χ₄), whose Euler factor is a p-adic unit for n>0. Every open ball contains positive even m in the progression with a nonzero value. The same compactness and zero-multiplicity argument now applies, with a threshold of m−1 from the factorial alone. For p=2 the even-index Euler numbers are odd: in the convolution for sech(t)cosh(t)=1 all smaller even derivatives are odd by induction, and the sum of the even binomial coefficients below the top one is 2^(n−1)−1 for positive even n. [Kubota–Leopoldt interpolation with tame character, Parts I.4.2–4.3](https://warwick.ac.uk/fac/sci/maths/people/staff/cwilliams/lecturenotes/lecture_notes_part_i.pdf)

Write N for the index of the coefficient of sec+tan, so that the comparator is the coefficient of order N−1 of (1+sin)^(−1). Their unsigned values are E_N/N! and E_N/(N−1)!, respectively, by differentiation and replacing x by −x. The denominator equality in the OMA root holds precisely when v_p(E_N)≤v_p((N−1)!) for every p dividing N (at all other primes the powers in N vanish). Consequently, for every **fixed y≥2**, the number of y-smooth N≤X violating the full A099617 denominator identity is O_y(1+log* X), encompassing both parities. The assertion gives relative density one inside each smooth-number family since that family already contains the powers of two up to X. The claim of no exceptions below prime bound 2^31 from the other note applies only to odd N.

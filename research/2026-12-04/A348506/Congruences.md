# Exponents in an arithmetic progression

Let the repeated part of a positive integer be the product of those prime powers whose exponents are at least two. Squarefree factors coprime to this part have ordinary-to-unitary divisor sum ratio one.

**Theorem.** Fix an odd prime L. Suppose every prime p other than L in the repeated part has exponent e congruent to -1 modulo L(L-1). The exponent of L is arbitrary. Then every nonsquarefree number in this family has a nonintegral ratio.

For a prime p other than L, write S=1+p+...+p^e. If p is not -1 modulo L, Fermat gives p^e=p^{-1} modulo L, so the denominator p^e+1 is a unit. The L consecutive blocks of length (e+1)/L in S all agree modulo L, because the block length is divisible by L-1. Thus the numerator is divisible by L. If p is -1 modulo L, cancel p+1 in both parts. The numerator becomes 1+p^2+...+p^(e-1), divisible by L because it has (e+1)/2 terms equal to 1 modulo L. The denominator becomes p^(e-1)-p^(e-2)+...-p+1, congruent to e=-1 modulo L. The local ratio at L itself has numerator and denominator prime to L.

If there are r>0 repeated primes other than L, an integer ratio would therefore be a multiple of L^r. Each such local ratio is strictly below p/(p-1) <= 2. Including the optional factor at L, the whole ratio is strictly below (L/(L-1))*2^r <= L^r. For r=0 and a nonempty repeated part, the local ratio at L is strictly between 1 and 2. This proof places no restriction on the size or number of prime factors.

**Kernel verification for L=3.** SixMinusOne.lean proves the factorization after cancellation and the numerator/denominator congruences. GlobalObstruction.lean verifies the product argument without a bound on the number of factors, together with the bound and denominator condition for the optional power of three. Both import TwoPrimes.lean; their printed axiom lists are in the accompanying logs. The argument for general L above is a paper proof.

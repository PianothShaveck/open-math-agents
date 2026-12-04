# Large fibres of the divisor quotient

Let τ(n) be the number of positive divisors and F(c) the number of positive integers n satisfying n=c τ(n).

## A switch

Choose odd primes p<q with q−p dividing p−1, put B=(p−1)/(q−p) and A=qB. Thus A+1=p(B+1). For X=p^A q^(B−1), Y=p^(A−1)q^B, both values of n/τ(n) equal p^(A−1)q^(B−1)/(B(B+1)). The two numbers are distinct.

Banks, Pollack and Pomerance (Lemma 3.2 in https://math.dartmouth.edu/~carlp/symmetric-20190826.pdf) give arbitrarily large collections of primes with this divisibility for each pair and largest prime less than twice the least. Pair 2k of them arbitrarily. Multiplicativity gives 2^k distinct products with the same rational quotient, whose denominator divides E=∏ B(B+1). Since q−p≥2, B+1=(q−1)/(q−p) is smaller than the least selected prime. If R is the radical of 2E, choose t with 2^t−1 ≥ max_{l|2E} v_l(E)+t ω(2E). Then U=R^(2^t−1) satisfies E | U/τ(U). Multiplying all products by U gives a positive integer c with F(c)≥2^k.

## Quantitative version by pigeonhole

For x large, take the s primes p in (x/2,x] equal to 1 modulo 210. The prime number theorem in arithmetic progressions gives s ∼ x/(96 log x). Start from n₀=∏ p^(p−2); optionally multiply by each p once. Doing so multiplies n/τ(n) by p−1. For a subset J the product ∏_{p∈J}(p−1) is 210^|J| times a divisor of floor(x/210)!, because the integers (p−1)/210 are all different. There are at most (s+1)τ(floor(x/210)!) possible multipliers.

For completeness, log τ(Y!) ≤ (2 log 2+o(1))Y/log Y. The contribution from primes ≤√Y is O(√Y log Y). For primes q>√Y the exact contribution per prime is log(1+floor(Y/q)), bounded above by log(1+Y/q). On [εY,Y] the prime number theorem and partial summation turn the sum into an integral of log(1+1/t) on [ε,1], times Y/log Y. On [√Y, εY] the dyadic intervals give O(ε(1+|log ε|)Y/log Y) by the elementary prime-counting upper bound. Letting ε tend to zero gives the stated constant. Thus some fibre has log size at least (log(2)(1/96−2/210)+o(1))x/log x, with positive leading coefficient.

Here E=∏(p−1) divides floor(x)!, and all its prime factors are <x/2. For the padding above max v_l(E) ≤ x, ω(2E)=O(x/log x) and log rad(2E)=O(x). Taking 2^t of order x with sufficiently large constant yields log U=O(x²), and log n₀=O(x²) as well. Hence for all sufficiently large X,
   log max_{1≤c≤X} F(c) ≫ sqrt(log X)/log log X.
Only the local switch, doubling and padding algebra are formalized in Switch.lean. These results concern unboundedness and multiplicity. OMA's surjectivity target asks for every exact fibre cardinality and was already addressed by an earlier submission (#185956).

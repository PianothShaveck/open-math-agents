# Integer values of the ordinary to unitary divisor-sum ratio

Put R(p,e) = (p^(e+1)-1)/((p-1)(p^e+1)). The ratio for a product of distinct prime powers is the product of these local factors. R(p,1)=1, so only primes of exponent at least two matter. We call their product with its original exponents the repeated part.

## Two repeated primes

For p<q and e,f>=2, the only integral value of R(p,e)R(q,f) is 2, attained only by 2^2·3^3=108. Both primes and both exponents are unrestricted. Indeed 1<R(p,e)<p/(p-1), so the ratio is below 3 and is below 2 for p>=3. With p=2, reduction modulo q in the divisor sum identity gives q|3. Cross multiplication for q=3 gives (2·2^e-7)(3^f-3)=24. The only possible exponents are e=2,f=3. The displayed equality of local sums and its classification are checked in Lean 4.33.1 by `TwoPrimes.lean`. The usual multiplicativity of the divisor sums identifies this local statement with the assertion about the repeated part.

## Prescribed prime support, without an exponent cutoff

R(p,e) is strictly increasing with e and converges from below to p/(p-1). On a prescribed finite set of primes one may include absent primes as e=1. Each integer c has finitely many exponent vectors by Dickson's lemma, since two distinct comparable vectors have strictly different products.

There is also a terminating rational algorithm. In a box of lower bounds, discard the box when the product at the lower corner exceeds c or when the product of the exact fixed factors and the upper limits of all free factors is at most c. Handle equality at the lower corner first. For a surviving box, all the free exponents greater than some common K would put the product above c. Partition by the first exponent below K, fix it, and recurse in one fewer dimension. With one free prime, R(p,e)=A/B requires p^e=((p-1)A+B)/(pB-(p-1)A). These arguments make no assumptions about a maximum exponent.

`smooth.py` implements this algorithm over rational numbers. The independent GMP C++ version, `smooth.cpp`, splits the coordinate with the widest multiplicative range. The elementary box bounds certify each completed run. The file `cpp41.log` classifies all repeated parts supported on primes up to 41 and gives 108 as the unique nontrivial one. Squarefree factors coprime to this part may be arbitrarily large.

## A wider certificate by exact factor balance

The second certificate allows every subset of 60,207 prime-power options, with at most one exponent per prime. The ranges are e=2..26 for p<=43, e=2..18 up to 200, e=2..10 up to 1500, e=2..7 up to 15000, and e=2,3 up to 300000. The unique nontrivial integral repeated part is again 108. For each target integer c, both sides of each prime valuation equation must balance. Rows whose remaining positive or negative capacity is insufficient are deleted. The search partitions all remaining solutions by the first row supplying a missing valuation. The cap for c follows from log R(p,e)<1/(p-1), summed over the distinct primes. The Python verifier checks the complete list of admissible input pairs and recomposes each local numerator and denominator. PARI's isprime proves primality of all 78,240 distinct factor labels.

Reproduce on Linux with the following commands.

```sh
gp -q breadth.gp > breadth.txt
python3 verify_factors.py breadth.txt prove-factors.gp
gp -q prove-factors.gp
python3 exact.py breadth.txt
g++ -O3 -std=c++17 smooth.cpp -lgmpxx -lgmp -o smooth
./smooth 2 3 5 7 11 13 17 19 23 29 31 37 41
```

The general conjecture remains open. Amiram Eldar recorded the primitive-term bound below 10^18 on [A063880](https://oeis.org/A063880). The present certificates impose conditions on repeated prime bases or their exponents and admit integers of unbounded size.

`Finiteness.lean` proves the finite-fiber theorem at every rational value and for any finite list of prescribed bases, using strict growth and the well-quasi-order on exponent vectors. It imports the checked `TwoPrimes` module.

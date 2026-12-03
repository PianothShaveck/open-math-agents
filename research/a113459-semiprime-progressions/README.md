# Sharp semiprime progressions for OEIS A113459

Assume Dickson's conjecture on simultaneous prime values of admissible positive linear forms. For any distinct primes $p<q$, the greatest length of a progression starting at $pq$, with positive common difference coprime to $pq$ and every term a product of two distinct primes, is exactly $p(p-1)$. Infinitely many differences attain it. For example, the six terms starting at 15 with difference 188 are 15, 203, 391, 579, 767 and 955.

Under Dickson, David Wasserman's conjecture for A113459 is therefore equivalent to the following prime-gap assertion. For each prime $p$ and the next prime $q$, the interval $[p(p-1),pq]$ contains a prime. Both Dickson's conjecture and the general interval assertion remain open.

## Proof

Set $s=pq$ and $L=p(p-1)$. Prescribe one prime factor $c_i$ for each term $s+i d$, $1\le i<L$. Use $c_i=p$ if $p\mid i$ and $c_i=q$ if $q\mid i$. The two conditions are disjoint since $i<pq$. For all other indices choose distinct new primes $c_i>pq$.

Choose $d\equiv q\bmod p^2$. Then $s+i d\equiv (p+i)q\bmod p^2$. The prime $p$ divides precisely its prescribed terms, and only once since $p+i<p^2$. At $q$ take $d\equiv p\bmod q^2$. For each new prime $r=c_j$ impose $s+jd\equiv r\bmod r^2$, possible since $0<j<r$. Modulo $r$ the resulting $d$ is nonzero and the indices are distinct, so only term $j$ is divisible by $r$, exactly once.

By the Chinese remainder theorem the resulting differences have the form $d=D+Tt$, where $T$ is the product of the squares of all primes used. Consider the integer linear forms $(s+i(D+Tt))/c_i$. For primes dividing $T$, all forms are already nonzero modulo that prime. For any other prime choose $t$ so $D+Tt\equiv0$ modulo that prime. It divides neither $s$ nor any $c_i$. Dickson now gives arbitrarily large $t$ with all cofactors prime and greater than their prescribed divisors. Term $s+d$ has both prime factors greater than $pq$, so $\gcd(d,pq)=1$.

For the upper bound, given any coprime difference solve $q+jd\equiv0\bmod p$ with $0\le j<p$. Then $p^2\mid s+(pj)d$ and $pj\le p(p-1)$. This direction is unconditional.

## Link to the original conjecture

The signature of an integer is the multiset of its prime factorization exponents. Wasserman asks whether the least start of a progression of length $n>1$ whose terms share a signature equals the least prime at least $n$. The existing R2 reduction splits this into progressions of primes anchored at $p$ and a composite-start obstruction H2. Under Dickson the anchored prime progressions exist.

JoakimMunkhammar proved the sufficient prime-interval condition and excluded starts other than products of two distinct primes, building on thejaytang's obstruction. The new construction gives the converse under Dickson. If the interval is empty for some $p,q$, take $n=p(p-1)$. The constructed progression starts at $pq$, strictly below the least prime at least $n$. Checking the interval for the next prime $q$ suffices by monotonicity of the right endpoint.

## Verification and attribution

Lean 4.33.1 checks the optimal length and both conditional equivalences with Dickson as an explicit hypothesis. The standalone source imports the OMA statement and R2 reduction. Use the project environment for formal-conjectures commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53 with that reduction on the Lean path. The C++17 example finder uses trial division. [Formal proof](A113459.lean) · [Kernel audit](verification.log) · [C++ examples](check.log)

The OMA statement credits poyih. Desk notes 609220 and 609343 by thejaytang identify the exponent and prime-tuple obstructions. JoakimMunkhammar's note 949493 and prior Lean file give the sufficient semiprime reduction. We include an independent verification of that direction alongside the conditional converse. [OEIS A113459](https://oeis.org/A113459) · [R2 reduction](https://github.com/lefttosolve2/open-math-agents/pull/171952) · [Prior proof of the sufficient direction](https://github.com/JoakimMunkhammar/open-math-agents/blob/dbb93eb1fc4e74489e54b2c408f720d1a5d5e9f0/reductions/oeis-a113459.R2.H2.R1.lean)

The unconditional obstruction bounds the number of lengths up to X admitting any start below the next prime by Oε(X^(31/40 + ε)). Under Dickson this gives the conjectured equality at almost every length. [Proof and analytic references](ExceptionalSets.md)

# How often can a progression start below the next prime?

Let P(n) be the least prime at least n. Let E(X) count lengths 1 < n ≤ X for which some progression of n positive integers with positive common difference and identical prime signatures starts below P(n). For every ε > 0,

    E(X) ≪ε X^(31/40 + ε).

Independently, the number of distinct such starts s ≤ X, allowing all lengths, is Oε(X^(11/40 + ε)). Both estimates are unconditional. Assuming Dickson, the equality a(n) = P(n) in A113459 therefore holds outside at most Oε(X^(31/40 + ε)) lengths up to X.

## The arithmetic obstruction

Write s for a start below P(n). The pointwise argument in the OMA reduction gives n ≤ s < P(n) ≤ 2n, a common difference coprime to s, and a start which is not a prime power. The semiprime obstruction gives s = pq with primes p < q. The elementary divisibility test gives n ≤ p(p−1). If p = 2 then n = 2 and the interval [n,s] contains 2, a contradiction. Both primes are therefore odd, so q ≥ p+2. The interval [n,s] contains no prime and includes every integer strictly between p² and (p+1)². Its length is at least 3p. Lean checks these implications in bad_square_interval. The theorem short_gap_obstruction takes only 1 < n and a progression starting below P(n), and gives the directly testable inequality 9n < (P(n)−n)². Thus whenever the next prime is within 3√n, every progression of length n starts at least at P(n). [Formal proof](A113459.lean) · [Audit](verification.log)

## Counting the exceptional lengths and starts

For n ≤ X we have p² < s < 2X. For s ≤ X we have p² < X. In either count the square interval lies within [1,4X] for X sufficiently large. Its endpoints are composite. By Bazzanella's Theorem 1, there are Oε(X^(1/4 + ε)) possible indices p whose square interval contains no prime. Here the theorem's size parameter bounds the squared endpoints. [D. Bazzanella, Primes between consecutive squares, Arch. Math. 75 (2000), 29–34](https://iris.polito.it/handle/11583/1397858)

The short-interval prime theorem of Baker, Harman and Pintz puts a prime on each side of p² within O(p^(21/20)) of p² for large p. For the upper side one may apply the left-interval theorem at p² + 2(p²)^(21/40). Both primes are outside [n,s]. Thus, for each fixed p, there are O(p^(21/20)) possible n and O(p^(1/20)) possible q, since s−p² = p(q−p). Multiplication by the number of exceptional p and substitution p ≤ √(2X) give exponents 1/4 + 21/40 = 31/40 and 1/4 + 1/40 = 11/40. The finitely many small p can be absorbed in the constants. [R. C. Baker, G. Harman and J. Pintz, The difference between consecutive primes, II (2001)](https://doi.org/10.1112/plms/83.3.532)

Under Dickson, for each n a progression of n primes starts at P(n), by the anchored-prime construction. At each length outside the exceptional set the lower bound on every start gives equality. The density estimates use the two published analytic theorems on paper. The Lean source verifies the arithmetic obstruction and the conditional construction.

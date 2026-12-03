# Four distinct prime divisors in OEIS A276465

Let (S(n)) be the sum of the decimal fractions obtained by putting the digits of each positive divisor after the decimal point. If (n>0) is coprime to 10 and has exactly four distinct prime divisors, (S(n)) is never an integer. The exponents and the length of (n) are unrestricted.

[FourPrimeCoverage.lean](FourPrimeCoverage.lean) proves the assertion for the [OMA statement](https://lefttosolve.com/p/oeis-a276465). The kernel closes 24 ranges for the smallest prime other than 3 and 7, checking decimal prefixes through 13 places and testing shorter inputs at their actual length. The earlier work on small prime divisors is described in [PR 144181](https://github.com/lefttosolve2/open-math-agents/pull/144181).

To reproduce, use the project's pinned formal-conjectures checkout with Lean 4.33.1 and the OMA statement file available as `OMAStatements/S_oeis_a276465.lean`. Set `FORMAL_CONJECTURES` to that checkout and run `bash replay.sh`. The [kernel audit](verification.log) lists the dependencies of `four_prime_card_ne_four`.

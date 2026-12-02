Cyclotomic smooth values and the eleventh term of A074270

The OEIS sequence asks for the least positive X at which every prime divisor
of Phi_d(X) is at most X. The LeftToSolve statement for the same ID asks a
strictly more general question about arbitrary nonzero integral polynomials.

Theorem (Smooth.lean). Given k > 0, one exponent m > 0 works for every
integer base b >= 2. Every prime dividing b^(mk)-1 is at most b^m. This
simultaneously covers all Phi_d(b^m) with d | k, and lets the argument X
exceed any prescribed threshold. In particular every term of the OEIS
sequence is defined. The result also follows from classical binomial
smoothness theorems. This is a direct Lean proof and an application to the
specific obstruction suggested in notes #556658 and #842810. The general
Wilson conjecture is open.

Choose m=N! with harmonic number H_N >= 2k. For i=1,...,N, the inequality
phi(m) <= i phi(m/i) follows by the prime multiplication formula for phi.
Summation gives H_N phi(m) <= sum_{d|m} phi(m/d) = m. Every d | mk has
phi(d) <= phi(mk) <= k phi(m). Factoring b^(mk)-1 over its cyclotomic
divisors and applying the root bound gives
    0 < Phi_d(b) <= (b+1)^phi(d) <= b^(2 phi(d)) <= b^m.
This proves the claim without estimating the frequency of smooth values.

Order 11. Eleven.lean verifies the upper bound a(11) <= 2^156 by an exact
factorization of Phi_11(2^156) into 29 positive integers <= 2^156. Primality
of the chunks is unnecessary. The factor data come from the Cunningham
Project. The certificate is self-contained and verifies the product in Lean.

An exhaustive C++ sieve gives a(11) > 4,000,000,000. For prime order l=11,
every prime divisor is either l itself (valuation one when x = 1 mod l) or
a prime p = 1 mod l for which x has exact order l modulo p. For the latter
find a nonidentity l-th root r modulo p, then g=r^p modulo p^2 is a lift
of the same order. The nonidentity powers of g give every root modulo p^2
and their reductions give every root modulo p. At a hit with x>=p, add an
upper bound ceil(bit_width(p)/2) on log_4(p). On each lifted progression
add the remaining powers using exact integer division. The sum is an upper
bound on the base-4 logarithm of the x-smooth part. A score at most
5 floor(log_2 x) is impossible for a smooth Phi_11(x), which exceeds x^10.
Score saturation at 255 is above every comparison threshold. Every survivor
undergoes exact division. x=1 fails directly. This lower bound is an
executable finite calculation, separate from the kernel-verified upper bound.

Reproduction (C++20 and GMP)
    g++ -std=c++20 -O3 -Wall phi11.cpp -lgmpxx -lgmp -o sieve
    ./sieve 500000000
    ./sieve 4000000000 500000001
Smaller prime orders 3, 5 and 7 can be selected as the third argument.

References
    OEIS, A074270: https://oeis.org/A074270
    J. Bober, D. Fretwell, G. Martin and T. Wooley, Smooth values of
    polynomials (Theorem 2.1): https://arxiv.org/abs/1710.01970
    Cunningham Project: https://homes.cerias.purdue.edu/~ssw/cun/

Translated polynomial divisors. Translate.lean proves the Wilson bound at
arbitrarily large n for every polynomial P in Z[X] dividing
((X+h)^k-1)^t, with h an arbitrary integer, k positive and t nonnegative.
Apply the binomial theorem above at order 2k and set n=b^(2m)-h. Every
prime divisor is bounded by b^m, which is at most n for large enough b.
The sieve independently reproduces the published first arguments 16, 2205
and 174037 for orders 3, 5 and 7. Both order-11 intervals were replayed
with the final executable.

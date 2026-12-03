# Pascal pair-sum collisions in A394957

Lean excludes three collision types in the increasing half of every row of Pascal’s triangle.

| Type | Exclusion |
| --- | --- |
| (4,0,1) | C(n,i) + C(n,i+5) ≠ 2 C(n,i+4) |
| (1,3,1) | C(n,i) + C(n,i+5) ≠ C(n,i+1) + C(n,i+4) |
| (2,1,2) | C(n,i) + C(n,i+5) ≠ C(n,i+2) + C(n,i+3) |

Here i+5 ≤ ⌊n/2⌋. The full classification of collision rows remains open. [A394957](https://oeis.org/A394957) · [Lean proof for (4,0,1)](RungeClosure.lean) · [Lean proofs for the distinct middle indices](SymmetricPatterns.lean)

## Type (4,0,1)

The adjacent binomial identities give m = i+1, h = 3i+14−n, and h,m > 0 with h ≤ m+3. If the collision occurs, then

> m(m+1)(m+2)(m+3)(m+4) = h d(d+1)(d+2)(d+3), where d = 2m−h+9.

Felix Huber gives this equation and a finite check through h = 10⁸. The proof here excludes every positive h. [Huber’s note](https://oeis.org/A394957/a394957.txt) · [Binomial reduction](RungeCurve.lean)

Set t = 1/h and x = m/h. For h ≥ 1000 a root has 13 ≤ x ≤ 16. The scaled polynomial F(0,x) factors as (x−1)(x⁴−15x³+17x²−7x+1). A rational Taylor approximation a(t) to the branch x = 1 makes F(t,a(t)) vanish to order eleven. Synthetic division by x−a(t) yields an integer auxiliary polynomial P(h,m) of total degree ten. Exact coefficient bounds give |P(h,m)| ≤ 10³⁵/h at a root. For h > 10³⁵, integrality gives P = 0. A Bézout identity for the curve and P then forces a polynomial in h to vanish, but it is positive on that entire range. [Scaled equation](RungeScaled.lean) · [Series identities](RungeTailSeries.lean) · [Bézout identity](RungeTailElimination.lean) · [Tail exclusion](RungeTail.lean)

In the range 1000 ≤ h ≤ 10³⁵, exact coefficients for a rational line give |m−α₀h−β₀| ≤ 35/h. For each interval H ≤ h ≤ U in the sieve, a rational p/q close to α₀ bounds the integer e = qm−ph. For each e, inverting p modulo q gives one residue class for h. The kernel checks all 107 intervals and rejects the 8,160 candidates. For 2 ≤ h < 1000 a checked bracket encloses the only possible crossing. The h = 1 range is checked directly. [Rational approximation](RungeApprox.lean) · [Interval checker](RungeSieve.lean) · [Small cases](RungeSmall.lean)

## Types (1,3,1) and (2,1,2)

Clearing the same adjacent binomial identities gives a cubic in i, with z = n−2(i+5) ≥ 0. Write q = z(z+9)/2, which is an integer. In type (1,3,1) the cubic must cross zero between q+3 and q+4. In type (2,1,2) it must cross between q+4 and q+5. At these brackets the evaluated polynomials have strictly opposite signs for every z ≥ 0. Multiplying the cubic by the square of the other endpoint proves the needed comparison on the entire nonnegative domain. [General binomial normalization](LocalPatterns.lean) · [Cubic exclusions](SymmetricPatterns.lean)

## Reproduction

Run `bash replay.sh` under WSL with the OMA Formal Conjectures checkout. Set `FORMAL_CONJECTURES` to override the checkout path. The default build directory is temporary. Set `A394957_BUILD` to retain compiled files at a location of your choice. The three exclusion theorems use only `propext`, `Classical.choice`, and `Quot.sound` under Lean 4.33.1. [Replay script](replay.sh) · [Runge verification log](runge_verification.log) · [Cubic verification log](symmetric_verification.log)

The certificate inputs are included. Optional regeneration uses Python 3 with SymPy and C++20 with GMP.

~~~sh
python3 -B runge_search.py > runge_parameters.txt
g++ -std=c++20 -O3 -Wall -Wextra -Wconversion runge_sieve.cpp -lgmpxx -lgmp -o /tmp/a394957-runge-sieve
/tmp/a394957-runge-sieve < runge_parameters.txt > runge_sieve.log
python3 -B emit_sieve.py
python3 -B emit_small.py
python3 -B emit_approx.py
python3 -B emit_tail.py
bash replay.sh
~~~

## Full-row search and gap bounds

The C++ search examined all unordered pairs in every increasing half-row through n = 10,000. It found exactly 295 rows with collisions and reproduced the conjectured classification throughout the interval. Row 52 was the only one with a collision of span greater than four. The program uses a 64-bit residue to find candidate equalities and exact GMP arithmetic to decide each equality of residues. Distinct exact sums with identical residues occupy separate table entries. [Search source](collision_search.cpp) · [Rows 0–1400](collision_control.log) · [Rows 1401–5000](collision_search.log) · [Rows 5001–10000](collision_search_10000.log)

For every normalized collision i < k ≤ l < j ≤ ⌊n/2⌋, Lean also proves (j−l)(n−j−l) < j and (n−j+1)^(j−l) < 2 j^(j−l). The first inequality gives j−l < √j and tightens away from the centre of the row. [Lean bounds](CollisionBounds.lean)

# A398139 search and reduction

The conjecture asks whether `440` is the last positive integer `m` for which the distinct prime divisors of `m(m+1)(m+2)` are an initial segment of the primes. [OEIS A398139](https://oeis.org/A398139)

Write `v=m(m+2)`. Since `v+1=(m+1)^2`, the two products `v(v+1)` and `m(m+1)(m+2)` have identical prime support. Consequently `X=2v+1` satisfies `X^2-1=4v(v+1)`. The Lean replay in this directory verifies the support identity and the three CRT residue classes for every odd prime dividing the product.

A complete check of the published 97-smooth tables yields exactly the listed thirteen values for this range of prime support. The maximum `m` for an arbitrary 97-smooth triple is 407498958, which independently matches the published Corollary 6. [Luca and Najman](https://web.math.pmf.unizg.hr/~fnajman/FLFNMC.pdf), [odd table](https://web.math.pmf.unizg.hr/~fnajman/oddsort.txt), [even table](https://web.math.pmf.unizg.hr/~fnajman/evensort.txt)

The published 113-smooth search bounds `X` by 38632316754147847668001. In the transformation above, that puts `m < 1.4 * 10^11` whenever the largest prime divisor is at most 113. The exhaustive integer search through `10^12` rules out this remaining interval beyond 440. Thus every counterexample must have a prime divisor at least 127, and prime-completeness then forces every prime through 127 to divide the product. [Costello, §5.3](https://eprint.iacr.org/2019/1145.pdf#page=14)

For a fixed height bound `M`, the product of the primes through the largest possible prime divisor must be at most `(M+2)^3`. This gives a prime cap `K`. For each prime `p <= 127`, the CRT requires `m` to be in (0,-1,-2mod p), with just two distinct classes at `p=2`. The combined modulus is 4014476939333036189094441199026045136645885247730. The meet-in-the-middle search enumerates all compatible CRT residues in `[441,M]`, then factors `m, m+1, m+2` by the primes up through `K`. At `M=10^42` the cap is 311. The search found 102575985 compatible residues, including 372 whose first integer is 311-smooth. None had its second integer 311-smooth.

The 256-bit enumeration was compared against an independent 128-bit implementation at `M=10^33` with CRT restrictions through 101. Their counts agree exactly. The smooth-enumeration check through `10^18` independently finished with no counterexample.

Replay: compile `scan-crt-wide.cpp` with C++20 and GMP and run it with the decimal range bound and the forced prime cap as its two arguments. The helper kernel replay is `replay-support.sh`. Exact counts and timings are stored in the scan logs. These are bounded results on the original sequence.

## Replay commands

Run the following from the directory containing these sources, with BUILD set to the absolute path of an output directory.

```bash
mkdir -p "$BUILD"
g++ -O3 -std=c++20 scan.cpp -o "$BUILD/scan"
"$BUILD/scan" 1000000000000 440
"$BUILD/scan" 1000000000000000000 440
g++ -O3 -std=c++20 scan-crt.cpp -lgmpxx -lgmp -o "$BUILD/scan-crt"
"$BUILD/scan-crt" 1000000000000000000000000000000000 101
g++ -O3 -std=c++20 scan-crt-wide.cpp -lgmpxx -lgmp -o "$BUILD/scan-crt-wide"
"$BUILD/scan-crt-wide" 1000000000000000000000000000000000000000000 127
```

For the independent table check, download oddsort.txt and evensort.txt from the linked source and put both in your working directory. Run python3 with the path to verify_tables.py. The script checks the hashes of the published files. The tables are available from the source links above.

For the Lean lemmas set FORMAL_CONJECTURES and RESEARCH_BUILD as in the parent directory and OMA_REPO to an Open Math Agents checkout that includes the A398139 statement. Run bash replay-support.sh.

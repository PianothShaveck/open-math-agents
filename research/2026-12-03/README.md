# Supplemental proofs and computations from 3 December 2026

| Topic | Main findings and proof |
| --- | --- |
| [OEIS A271775](A271775/) | Complete Lean classifications of unique representations, for both the written definition and the count computed by the posted program. The [asymptotic comparison](A271775/ordering-asymptotic.md) gives the cumulative ratio, also on fixed arithmetic progressions. |
| [MO297329](MO297329/) | Weight 21 is impossible, with a [Lean certificate](MO297329/no-twenty-one/NoTwentyOne.lean) and [paper proof](MO297329/no-twenty-one/proof.md). The [small-weight theorem](MO297329/sweep/small-weight.md) classifies weights below twice the largest odd prime factor. The [exact sweep](MO297329/sweep/weights-through-251.json) records the missing odd weights up through 251. |
| [MO449289](MO449289/proof.md) | A common eight-value prefix has continuum-many commuting continuations with cubic growth bound and continuum-many exceeding every cubic bound. The logarithmic exponent fails to converge under the envelope hypotheses. |
| [MO191601](MO191601/proof.md) | Complete classification of the orders satisfying the universal cyclic realization property, with and without nonnegative root-of-unity evaluations. |
| [OEIS A398139](A398139/README.md) | The exact search excludes counterexamples through 10^42. A published smooth-number bound and the finite sweep imply that any counterexample has a prime factor at least 127. |
| [OEIS A099617](A099617/proof.md) | The desired inequality holds for odd indices whose prime factors are all below 2^31. The [gap estimate](A099617/gaps.md) bounds exceptions to the denominator conjecture among integers supported on a fixed finite set of primes. The unrestricted H2 remains open. |
| [Divisor multiplicity](divisor-multiplicity/unbounded.md) | A proof of unbounded multiplicity via blocks of primes, with the elementary switching lemma verified in Lean. |
| [MO419963](MO419963/proof.md) | A paper counterexample within the modular group-algebra setting posed by the original question. |

## Reproduce the checks

Use Lean 4.33.1 with mathlib at 0df444a360eaa60ab8c11dca51a86af692955474. The public [Formal Conjectures revision](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) used in several original checks pins that environment. Set FORMAL_CONJECTURES to the local path of the project and RESEARCH_BUILD to an absolute build directory, then run bash replay-short-lean.sh from this directory. The source and audit logs are in each topic directory.

- Follow [the A271775 instructions](A271775/README.md) for its full dependency build. The b-file check requires Python 3 and the public OEIS b-file.
- Set CYCLOTOMIC_BUILD and CYCLOTOMIC_TMP to absolute output directories and run bash MO297329/no-twenty-one/replay.sh. The independent Python check is verify21.py in that directory.
- Set CYCLOTOMIC_SWEEP_BUILD to an absolute build directory and run bash MO297329/sweep/replay.sh 101 103 195 251. This requires a C++20 compiler and Python 3.
- The PARI/GP checks can be run with gp -q and the corresponding .gp file as standard input.

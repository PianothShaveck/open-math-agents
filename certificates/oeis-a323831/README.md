# A computer-assisted proof of the A323831 convergence conjecture

For every nonnegative integer, iterated decimal doubling followed by repeated simultaneous deletion of equal-digit runs visits 0, 1 or 5. The argument below reduces the infinite assertion to two explicit finite computations. The directory contains the inputs, verifiers and complete result logs for those computations. Run `bash replay.sh` from this directory with Bash and a C++20 compiler supporting unsigned 128-bit integers.

The conjecture is due to N. J. A. Sloane. Sudharsan Rajendiran contributed the Lean statement. The proof uses the verified base case through 100 from @RoaringRagnar's reduction. The window potentials, finite descent cover and accompanying verification were developed for @PianothShaveck. [Sequence A323831](https://oeis.org/A323831) · [Base case and reduction](https://github.com/lefttosolve2/open-math-agents/pull/69556)

## Entry into the finite interval

Write T for one update, including all rounds of simultaneous deletion, and write L for decimal length. After the first update, adjacent digits are distinct. For a stable integer with at least 16 digits, read an eight-digit window inward from each end. The supplied tries assign integer potentials P and Q to the head and tail. A terminal label applies to every valid completion of its prefix. Internal labels used for output lower bounds are the minimum over their completions.

During doubling the head allows either incoming carry and includes an extra leading carry digit when present. The tail takes incoming carry zero. Follow the positions from each observed prefix through the simultaneous erasures. A local pass removes all nonsingletons. If its inner boundary digit is a local singleton, equality with the neighboring external digit may erase that singleton as well. While the local word is stable, later boundary activity can only truncate its inner end. The head lookup discards leading zeros before matching the next canonical window. These cases include cascades and an empty intervening block.

For every stable input prefix certified by the traversal, the checker considers both head carries or the unique tail carry, the local passes, and every surviving prefix of each terminal. For every compatible successor window it proves

    25 h + P(next) − P(now) ≥ −4
     6 c + Q(next) − Q(now) ≥  1

Here h and c are the respective input lengths minus the surviving lengths, including normalization and the extra head digit. For two consecutive states of length at least 16, these observations charge disjoint positions, so L(now) − L(next) ≥ h+c. Consequently the integer 150 L − 6 P − 25 Q strictly decreases. Its range is bounded below. Every orbit therefore enters the interval below 10^15. The independent window traversal checks 73,825 head cylinders and 9,034 tail cylinders. The conditional Lean derivation is in `lean/Potential.lean`.

## Descent below the starting value

For a stable word of length at most 15, construct its decimal suffix one digit at a time, starting at the units end. At each explored suffix, test the integer consisting of that suffix itself whenever it has a nonzero leading digit. Values above 100 must reach a strictly smaller value. To cover all longer inputs ending with the suffix, let the higher part H range over every positive integer.

Let d be the suffix width, s its initial value, and k and r the width and value of its surviving digits at time t. A bound for the current higher part q has the form

    D q ≤ 2^t H + b.

Initially D=1 and b=0. Doubling sends b to 2b+cD where c is the carry from the low piece. If the boundary removes an extra singleton of the low piece, it also removes the units digit of the higher piece. Thus D may be multiplied by ten. Other deletions of high digits only lower the bound for q. If the higher part disappears then the total value is already below the starting value. The branch simulation retains the widths of zero-padded digit strings during a cascade.

A branch certifies descent simultaneously for all H≥1 once

    2^t · 10^k ≤ 10^d · D
    (2^t + b) · 10^k + r D < (10^d + s) D.

The first inequality compares the coefficients of H. The second checks the strict comparison at H=1. All possible branches must reach such a certificate before the solver prunes a suffix class. Otherwise it extends the suffix by each allowable next digit. At depth 15 the check on the integer itself exhausts the remaining cases.

The replay classifies 98,034,003 individual starts, including visits to the proved base cases. The largest recorded direct descent time is 60. It tests 85,143,790 suffix classes for possible pruning. The independent verifier reads each unresolved frontier, reconstructs all of its children and verifies the omitted classes, with a separate implementation of the local and numerical transitions. The saved per-level totals are reproduced by the script.

Strong induction now proves convergence from every stable start below 10^15. An intermediate iterate in a descent witness may temporarily exceed the threshold. Only its final, strictly smaller value is used for induction. Combining this result with entry into the finite interval proves the claim for every starting value.

## Verification status

The finite computations for the full result have been replayed in C++. The included Lean modules establish the implications used by the argument with explicit certificate hypotheses. This archive records a computer-assisted proof. The project's official Lean checker and ledger separately determine which formal submissions receive credit.

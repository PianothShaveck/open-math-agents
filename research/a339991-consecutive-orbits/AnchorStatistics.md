# Lengths of constant-anchor runs and the first prime jump

The map f halves even values, subtracts one from odd composites, and sends an odd prime p to p²−1. For a positive start n, let A(n) be the longest odd-prime binary prefix, viewed as an integer, with A(n)=0 when none exists. Until the first prime jump, deleting a binary digit costs one or two original iterations. If an odd prime occurs among the binary prefixes, the first prime jump therefore lands at A(n)²−1.

## Distribution of bounded run lengths

Fix H ≥ 1 and let B_H(X) count 0 ≤ n < X for which the H+1 integers from n to n+H do not all have the same anchor. Then

    B_H(X) ~ c_H X/log X,
    c_H = 2H + floor(log_2 H) + 1 + H / 2^floor(log_2 H).

Here log_2 in the floor denotes logarithm to base 2. At H=1 the constant is 4. In a long prefix of the integers, the limiting fraction of maximal constant-anchor runs of any fixed length m is 2^(-k-2) if m=2^k, and zero otherwise. The fractions for fixed finite m sum to one half. Equivalently, if one first lets X tend to infinity and then lets L tend to infinity, the fraction of runs of length at least L tends to one half.

**Proof.** By the kernel-checked exact boundary test, a varying window contains i with i+1=2^k p or 2^k(p+1), where p is an odd prime. Thus its starting n has the form 2^k p+a with a in the union of the two integer intervals [−H,−1] and [2^k−H,2^k−1]. For fixed k they contain H+min(H,2^k) distinct offsets in total. The prime number theorem counts X/(2^k log X) starts per fixed offset. For fixed k,l and offsets a,b, an intersection between distinct parametrizations is either empty or requires primes p and 2^u p+c with fixed nonzero integer c (divide the equality by the lower power of 2). If c=0 and u>0, the second value is even. For c≠0 the intersection is o(X/log X), by sieving finitely many reduced residue classes and using the prime number theorem for fixed progressions, as in the main README. Thus inclusion–exclusion counts distinct starts to leading order for any bounded k. The omitted k>K contribute O_H(2^(-K) X/log X + sqrt X), by the same prime-count tail estimate as for H=1, applied to X+H. Let K increase after the limit in X. Summing 2^(-k)(H+min(H,2^k)) gives c_H.

In a finite string of anchors with lengths L_1,...,L_r of its maximal runs, the count of varying windows of H+1 entries contained in the string is exactly Σ min(H,L_i)−H, when the string has at least H+1 entries. Passing between the finite string and B_H costs O(H) at the ends. Set c_0=0. Subtract the counts for H and H−1 to see that the number of runs of length at least H, divided by X/log X, tends to

    c_H−c_(H−1) = 2 + 2^(1−ceil(log_2 H)).

The difference at consecutive H gives coefficient 2^(-k) for length 2^k and zero at other fixed lengths. Division by c_1=4 gives the fractions above.

## Near-quadratic first jumps

Let n be uniform on the integers in [X,2X), with X an integer. Let J(n) be the first index h ≥ 0 for which floor(n/2^h) is an odd prime, or infinity if there is none. For every integer d=d(X) ≥ 0 satisfying d=o(log X),

    Pr(J(n) ≤ d) ~ (d+1)/log X.

Fixed d, including zero, is allowed. In particular with any 0<δ<1, a positive proportion (depending on δ) of starts in every sufficiently large [X,2X) have a first prime jump exceeding n^(2−δ). More precisely the upper and lower limiting proportions of that event, as X tends to infinity for fixed δ, are both δ/(2 log 2)+O(δ²) as δ tends to zero. This concerns the *first* prime jump only.

**Single levels.** Write E_h for the event that floor(n/2^h) is an odd prime. Apart from at most two incomplete blocks at the endpoints, each prime in [X/2^h,2X/2^h) accounts for exactly 2^h starts. The prime number theorem gives Pr(E_h)=(1+o(1))/log(X/2^h) uniformly when 2^h ≤ X^(1/2), because all arguments tend uniformly to infinity; the endpoint error is O(2^h/X).

**Pair bound.** Uniformly in 0 ≤ i < h with 2^h ≤ sqrt X,

    Pr(E_i ∩ E_h) ≪ 1 / log²(X/2^h).

Put N=floor(X/2^h) and B=2^(h−i). The two prefixes are q and Bq+t with 0≤t<B, q in [N,2N+2]. Each (q,t) represents at most 2^i starts. Even t cannot work for large N. For each odd t the number of q giving two primes is at most

    C N / log² N · ∏_{l|t, l odd prime}(1+1/(l−2))

with an absolute constant independent of B and t. Here is a derivation of the uniformity. Sieve by odd primes l≤z, where Q=floor(sqrt N) and z=Q^c for a small fixed c>0. There are ν_l=2 forbidden residues when l does not divide t, and one when it does. They are the roots of q(Bq+t) modulo l, since B is a power of two. Both prime values being counted exceed z. The large sieve gives an upper bound (N+O(1)+Q²)/G, where G sums ∏_{l|d}ν_l/(l−ν_l) over squarefree d≤Q with prime factors among the sieving primes. To see the lower large-sieve inequality, at l use f_l(x)=1−(l/ν_l)1_forbidden(x). It has mean zero, mean square (l−ν_l)/ν_l, and equals 1 on each survivor. The product over l|d has only primitive Fourier frequencies modulo d. Cauchy–Schwarz and Parseval bound the sum of the squared survivor exponential sums over these frequencies below by the square of the survivor count times ∏ν_l/(l−ν_l). Sum over d and apply the additive large sieve to the 1/Q²-separated frequencies. [Montgomery and Vaughan, The large sieve, Theorem 1](https://doi.org/10.1112/S0025579300004708)

The unrestricted Euler product for G is ∏(1−ν_l/l)^(-1). Under its normalized weights, l is selected independently with probability ν_l/l, so the expected log d is at most 2Σ_{l≤z}(log l)/l ≪ log z. Choose c small enough that this is at most (log Q)/2. Markov's inequality retains at least half the Euler product for d≤Q. By Mertens' product formula, ∏_{2<l≤z}(1−2/l)^(-1) ≫ log² z. Replacing two roots by one at l|t multiplies that product by (l−2)/(l−1). This proves the claimed two-prime bound. The correction factor averaged over t<B is bounded by an absolute constant: dominate it by ∏_{l|t}(1+3/l), expand over squarefree divisors and use Σ μ²(d)3^ω(d)/d² < ∞. Summing over t and multiplying by 2^i/X gives the pair bound.

**Union and heights.** The first two Bonferroni inequalities place Pr(J≤d) between Σ Pr(E_h) and that sum minus O((d+1)²/log²(X/2^d)) for d≤(log X)/(2 log 2). If d=o(log X), the error is of smaller order than the first moment. For the height statement use d=(δ/2)log X/log 2+O(1). Uniformly for X≤n<2X, the condition floor(n/2^h)²−1>n^(2−δ) cuts the admissible h at that value up to O(1) levels. The first prime encountered is at least as large as any deeper prime prefix. The limiting first moment is −log(1−δ/2)/log 2, the pair correction is O(δ²) as δ tends to zero and the O(1) endpoint levels cost o(1). This gives positivity for all sufficiently small fixed δ, hence for every larger δ by inclusion.

There is also a window version. Suppose d tends to infinity with d=o(log X), and H=o(d). The number of n in [X,2X) whose window [n,n+H] changes anchor is O(HX/log X), by a union bound over H adjacent boundaries and the exact boundary count up to 3X. This is o(dX/log X). Consequently, conditional on J(n)≤d, a proportion tending to one of these starts share their first prime jump with every neighbor through n+H.

**Metric context.** Harman proved a stronger almost-everywhere counting theorem for prime prefixes of a real number: in base 2 the count through K digits is asymptotic to log K/log 2. It also implies that A(n) tends to infinity in natural density. Indeed choose α uniform on [1,2), put n=floor(2^K α), and fix any cutoff for the prime value. For almost every α, a prefix exceeding the cutoff eventually occurs and remains among the prefixes of n at all later depths. Dominated convergence gives the claim on dyadic blocks, and summing completed blocks gives natural density zero for the exceptions (a partially used block contributes at most all its exceptions). The new calculations above concern the lengths of constant-anchor runs and primes near the *end* of a finite expansion. [Harman, Primes whose sum of digits is prime and metric number theory, introduction, equation (1)](https://pure.royalholloway.ac.uk/ws/files/4541685/sumofdigitsrev.pdf)

The window equivalence and the integer orbit lemmas are verified in Lean 4.33.1. The distribution and sieve deductions here are proofs on paper.

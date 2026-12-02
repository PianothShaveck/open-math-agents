# A power-of-logarithm bound for the exceptions in A304945

For every fixed 0<ε<1 the set of n in [X,2X] with fewer than (log X)^(1-ε) positive squarefree differences n-kL(k) has size

    O_ε(X / (log X)^(1-ε/2)).

This improves the first-moment estimate in AlmostAll.md. Gemini Neon suggested using higher moments on *distinct* intermediate primes and a Lucas collision estimate. The proof here uses ordered tuples; its large-prime range needs only the one-shift estimate. The analytic estimate below is a written proof. DistinctMass.lean verifies the combinatorial lower moment inequality in the Lean kernel.

## How many indices can one prime obstruct?

Use the progression k=k₀+Dt constructed in AlmostAll.md in each class of n modulo Q. Take the small-prime cutoff z to be an odd integer ≥5. Thus the initial product of primes through z+1 uses only primes ≤z, and so does D. Each selected k is 1 modulo all those primes. Use the indices in 0≤k≤H=floor(log X/(4 log 2)). Write M for their number in a given class, and choose the least nonnegative representative k₀, so t ranges from 0 to M-1.

For every prime q>z and every residue s mod q²,

    #{t<M : (k₀+Dt)L(k₀+Dt) ≡ s mod q²} ≤ M/q + 2(q+1) + M/z + 1.     (1)

Here is a proof working already modulo q. The eigenvalues α,β of the Fibonacci matrix are distinct, nonzero, and have product -1 in the field of q² elements. If Frobenius fixes them, L is periodic modulo q with period q-1. Otherwise Frobenius swaps them and α^(q+1)=β^(q+1)=-1, giving period 2(q+1). Choose this period P; it is coprime to q. On each class of t modulo P/gcd(P,D) the Lucas value is fixed. On the classes with nonzero Lucas value the congruence determines t modulo q. Their total contribution is at most M/q+2(q+1), by counting one residue modulo q·P/gcd(P,D) per class.

For the zero classes let e be the multiplicative order of α/β. If any selected k has L(k)=0 mod q, then e is even and k≡e/2 mod e. Put d=e/2. The case d=1 would imply α+β=0, whereas α+β=1. Hence d>1 and d divides such a k. Every prime factor of d exceeds z because k≡1 modulo the small primes. In particular d>z and gcd(d,D)=1. Just the requirement d|k bounds the number of such t by M/d+1. If there are no zero classes their contribution is zero. This proves (1).

## Distinct-prime moments

Choose z to be the largest odd integer at most ε log log X/(64 log 2), and put u=(log X)^(1-ε/2). Uniformly over the target classes,

    M ≫ (log X)^(1-ε/4),    Q ≪ (log X)^(ε/8),    u = o(M/z).

For z<q≤u write W_q(n) for the number of selected indices killed by q². Inequality (1) gives W_q(n)≤C M/z for an absolute constant C, for X sufficiently large depending on ε. If their total is at least M/4, after deleting any m-1 primes their total remains at least M/8, for m=floor(z/(8C)). Thus the sum of products W_(q1)⋯W_(qm) over *ordered, distinct* primes exceeds or equals (M/8)^m, by choosing the primes successively. This is the lower bound formalized, in integer form, in DistinctMass.lean.

For fixed distinct primes and fixed choices of their m indices, the conditional probability of their simultaneous congruences, among integers n in the chosen class modulo Q, is at most 4/(q1⋯qm)^2. Indeed the full modulus is at most Q·u^(2m)=exp(O_ε((log log X)^2))=o(X); the Chinese remainder theorem and direct interval counting give the bound uniformly, even if some of the indexed shifts coincide. Sum over the M^m choices of indices and all ordered distinct primes. The conditional expectation of the ordered moment is at most

    4 M^m (sum_{q>z} 1/q²)^m ≤ 4 (M/z)^m.

Consequently the fraction losing at least M/4 to intermediate primes is at most 4(8/z)^m=o(1/u). For q>u, apply the one-shift bound from AlmostAll.md with u in place of its tail cutoff: the conditional fraction of n for which a fixed selected k is killed is O(1/u+Q/sqrt X). This only uses gcd(q,Q)=1. By averaging over k, the same bound, up to a factor four, holds for losing at least M/4 to such primes. Outside the union of both exceptional sets at least M/2 indices survive. This exceeds (log X)^(1-ε) eventually. Summing the classwise estimate gives the claim.

The estimate permits infinitely many exceptions and leaves open the question whether the 22 proposed singletons exhaust them.

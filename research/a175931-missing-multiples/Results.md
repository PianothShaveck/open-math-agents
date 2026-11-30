# Twin primes from the plateau sequence A175931

Write $C=\{u\ge1:6u-1,6u+1\text{ are prime}\}$, $S=\mathrm{A175931}$, and $K(X)=|C\cap[1,X]|$. Write $c$ for the indicator of $C$, $P(m)$ for the unordered center pairs summing to $m$ including the diagonal, and $D(m)$ for the number of strict pairs. The starting identities are diptobiswas's `threeCounts` in [PR 140780](https://github.com/lefttosolve2/open-math-agents/pull/140780). The formal statement of the sequence is due to @luciusacarr. The earlier exact-count NTT is PianothShaveck's desk note 561058.

## An equivalence with a single progression

For **every** $k\ge1$,

$$
15k\notin S\quad\Longleftrightarrow\quad
5k\in C\quad\text{or}\quad 5k=u+v,\quad u,v\in C,\ u<v.
$$

Indeed $3m$ is a plateau exactly when $D(m)=c(m-1)=c(m)$. For $m=5k$, $m-1$ is 4 modulo 5 and cannot be a center. Thus $3m$ is a plateau precisely when both $D(m)$ and $c(m)$ vanish.

Every center $u>5$ has residue 0, 2 or 3 modulo 5. Add 5, 3 or 2, respectively. All three are themselves centers, and smaller than $u$. The sum equals $5(\lfloor u/5\rfloor+1)$, so $15(\lfloor u/5\rfloor+1)\notin S$. Conversely, a missing $15k$ supplies a center $v$ between $5k/2$ and $5k$, by taking the larger summand or the center itself. In particular there is a twin pair with lower prime in $[15k-1,30k-1]$.

**Consequently the twin prime conjecture is equivalent to the omission of arbitrarily large multiples of 15 from A175931.** This is unconditional as an equivalence. Establishing its right-hand side for arbitrarily large indices remains open. The stronger conjecture that the sixteen listed terms exhaust $S$ would suffice. These are `multiple_iff`, `block_witness`, `twin_in_multiple_window` and `twins_iff_missing_multiples` in `Multiples.lean`.

Two further checks use complementary information. The parity of $A129363(3m)$ detects the diagonal center. For each center $u$, at least one of $6u+1,6u+2$ is missing from $S$. Conversely any missing $n\ge2$ supplies a twin pair with lower prime in $[n-3,2n-1]$. See `Infinitude.lean` and `Location.lean`.

## Conditional restrictions on locations

Assume the A175931 completeness conjecture. For $m>701$, either $m\in C$ or $m$ is a sum of two distinct centers. For $m=9,14\bmod 35$ both centers can be taken to be 2 modulo 5, and for $m=16,21\bmod35$ both are 3 modulo 5. The residue modulo 7 excludes the exceptional addend 1. In particular, for every $X\ge351$ and each $r=2,3$ there is a center $v$ with $v\equiv r\bmod 5$ and $X<v\le2X+32$.

For any modulus $q\ge1$, let $R_q$ denote the residues containing arbitrarily large centers. Then $R_q+R_q=\mathbb Z/q\mathbb Z$. To force both summands beyond any proposed cutoff $B$, choose $a\equiv r\bmod q$ with $a>B+702$, and set $m=a+kq(6a)!$ for any $k\ge1$. For each $0\le u\le B$, $6(m-u)-1$ has the proper divisor $6(a-u)-1$. The case $u=0$ rules out $m$ itself. Taking $B$ beyond every center in the finitely occurring classes gives the claim.

For $q=35$ at least **ten** distinct classes contain infinitely many centers. In CRT coordinates split the classes into rows $0,2,3\bmod 5$. Each of rows 2 and 3 must cover all seven residues modulo 7 by self-sums, since targets 4 and 1 modulo 5 require exactly those rows. Three elements have at most six unordered sums. Row 0 has at least two elements, since row 0 plus row 2 must cover all seven residues and row 2 misses residues $1,-1\bmod7$. The resulting row bounds are $2,4,4$. In terms of lower primes the ten classes are modulo 210. `Residues.lean`, `Basis.lean` and `Ten.lean` formalize these implications.

The bound ten is sharp for this finite modular argument. Lean checks the ten-element set
`{0,2,3,10,12,17,18,23,32,33}`. All its elements are admissible, and its self-sum contains all 35 classes.
For a general finite prime sieve there is a related obstruction. For a target $m$, each sieve prime $p ≥ 5$ forbids at most four residues of $u$ through the four forms $6u ± 1, 6(m-u) ± 1$. At least one choice survives at each prime, and the Chinese remainder theorem realizes all choices together. The primes 2 and 3 never divide those forms. This explains why a finite residue sieve alone cannot decide that actual prime witnesses continue to exist.

The very same ten classes work at every finite sieve level. For any multiple $Q$ of 35 take the lift of the ten classes subject to $\gcd((6x-1)(6x+1),Q)=1$. For any target $m$, choose the residues of $x,m-x$ modulo 35 using the checked ten-element basis. Keep these choices at 5 and 7. At each new prime above 7 choose a residue of $x$ avoiding the four roots, which is possible even among 0 through 4. At 2 and 3 there is no restriction. Lift each choice to the corresponding prime power and combine by CRT. This gives a representation of each $m\bmod Q$ using only the original ten classes modulo 35. A sieve modulus not divisible by 35 can be replaced by its least common multiple with 35. Thus adjoining any finite collection of congruence restrictions of this kind cannot force an eleventh recurrent class modulo 35. The argument concerns local admissibility. It supplies no prime values for the four forms. The constructive verifier is `local_lifts.py`.

## A quantitative consequence on paper

If $S$ is complete then
$$
\liminf_{X\longrightarrow\infty}K(X)/\sqrt X\ \ge\ 1.637 .
$$
The argument actually needs only $\#\{m\le X:3m\in S\}=o(X)$. Compare the bound $\sqrt{5/2}$ obtained using modulo 5 alone. Below, the Fourier argument is a written proof and its last scalar inequalities have an exact rational checker.

To see why the weaker hypothesis suffices, absence of $3m$ implies a strict sum or a center for $m\ge3$. If $D(m)=0$, the center $m-1$ is impossible for $m\ge3$, since $1+(m-1)$ would be strict. Thus if $m$ is also not a center, $3m$ is a plateau.

Pass to a subsequence realizing the liminf. If it is finite, $K(X)=O(\sqrt X)$ there. Single centers and sums using 1 account for $O(K(X))=o(X)$ exceptions. Each residue modulo 35 has $X/35-o(X)$ remaining targets. Let $B$ be the smaller of rows 2 and 3 modulo 5, and $A$ row 0. Pass to a subsequence with the same choice of $B$. Let $t,s$ be the limits of their sizes divided by $\sqrt X$, taking further subsequences as needed. They are positive by the self-sum and mixed-sum counts below. Further subsequences give limiting probability distributions $b,a$ of those two rows modulo 7. Both vanish at $1,-1$. Every residue $j\bmod7$ obeys
$$
 t^2(b*b)(j)\ge 2/35,\qquad st(a*b)(j)\ge 1/35 .
$$
For the first inequality use targets $2r\bmod5$ where $r$ is the class of $B$. Each strict pair contributes two ordered pairs. For the second use targets $r\bmod5$; the only ordinary rows are 0 and $r$, so count each pair once. Allowing sums above $X$ in the upper count preserves both inequalities.

Use the unnormalized Fourier transform of probabilities on $\mathbb Z/7$. A probability measure $H$ with all entries $\ge(1-e)/7$ has all six nonconstant Fourier coefficients of magnitude $\le e$, by subtracting that uniform component. Hence $h=\sqrt{1-2/(5t^2)}$ bounds all $|\widehat b_j|$, and $v=1-1/(5st)$ bounds all $|\widehat a_j\widehat b_j|$ for $j\ne0$.

Put $w_j=2|\cos(2\pi j/7)|$ for $j=1,2,3$, $W=\sum w_j$, and $\beta=\min w_j$. Fourier inversion at $1,-1$, averaged, gives $1\le\sum w_j|\widehat b_j|$, and the same for $a$. Thus $h\ge1/W$. Choose $j$ with $|\widehat a_j|\ge1/W$. At that same frequency,
$$
 |\widehat b_j|\ \ge\ h-(Wh-1)/w_j\ \ge\ h-(Wh-1)/\beta .
$$
It follows that $v\ge W^{-1}\max(0,h-(Wh-1)/\beta)$. Finally the total limiting population is at least
$$
 2t+s=2t+\frac{1}{5t(1-v)},\qquad t=\sqrt{\frac{2}{5(1-h^2)}}.
$$
Here $W<3.494,\ \beta>0.445$. These inequalities follow by isolating the three real roots $2\cos(2\pi j/7)$ of $z^3+z^2-2z-1$. Replacing $W,\beta$ by those rational bounds in the lower bound for $v$ weakens it. For $0.286\le h\le0.328$, `bound.py` checks 420 intervals of width $10^{-4}$, rounding both square roots outwards with integer arithmetic. For $h\ge0.328$, use $v\ge0$ and monotonicity of $2t+1/(5t)$. The smallest certified lower bound from these tests exceeds 1.63767. The slightly weaker displayed constant 1.637 follows.

The one-row estimate $7\min(b*b)\le1-W^{-2}$ used implicitly here is sharp. Set $\widehat b_0=1$ and $\widehat b_j=-\mathrm{sgn}(\cos(2\pi j/7))/W$ for $j\ne0$. Its inverse is real, zero at $1,-1$ and nonnegative elsewhere: for each other nonzero input, multiplication permutes the six angles, so the signed sum of cosines is at most $W$. At zero the sum of signs is $-2$. The convolution has all nonconstant Fourier coefficients $W^{-2}$, attaining equality at every nonzero residue.

## Reproduction

Use the formal-conjectures checkout at `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, Lean 4.33.1 with the Mathlib cache. Run `bash verify.sh /absolute/path/to/formal-conjectures`. The two bundled OMA inputs retain their original attribution. The statement of the twin prime conjecture is used only via its type. The Lean audit excludes `sorryAx` from the proved theorems. `python bound.py` separately checks the exact scalar inequalities.

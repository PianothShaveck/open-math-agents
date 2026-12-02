# Four starting residues per gap for Lucas shifts

Let $L_k$ be the Lucas numbers and $b(k)=kL_k$. Write $a(n)$ for the number of positive
squarefree differences $n-b(k)$, indexed by $k$. For each fixed $0<\varepsilon<1$
there is $c_\varepsilon>0$ such that, for sufficiently large $X$,

    #{X ≤ n ≤ 2X : a(n) < (log X)^(1−ε)}
       ≪ε X exp(−cε log log X · log log log X).

In particular the exceptional count is $O_{\varepsilon,A}(X/(\log X)^A)$ for
**every** fixed $A>0$. This estimate still allows infinitely many exceptions to
Sun's proposed list. The hypothesis on ε is fixed throughout.

The local progression is from [AlmostAll.md](AlmostAll.md). The distinct-prime
moment method and the treatment of zero Lucas residues were developed with
Gemini Neon in [DistinctPrimes.md](DistinctPrimes.md). Here a bound on pairs
at a prescribed gap removes the upper cutoff on the primes in the collision estimate.

## A bound independent of the size of the prime

Use the same progression $k=k_0+tD$, $0\le t<M$, and the same odd
$z\asymp_\varepsilon\log\log X$. Each $k$ is odd and coprime to every prime
through $z$. Every prime divisor of $D$ is at most $z$, and $D$ is even.
We have $M\gg (\log X)^{1-\varepsilon/4}$ uniformly in the target class.
For all sufficiently large $X$, all primes $q>z$, and all residues $s\bmod q^2$,
at most $10M/z$ selected indices satisfy $kL_k\equiv s\pmod {q^2}$.

It suffices to work modulo $q$. If $z<q\le z^2$, (1) of DistinctPrimes.md
already gives the bound since $z^3=o(M)$. For $s=0\pmod q$, a hit has
$q\mid k$ or $q\mid L_k$. The first costs at most $M/q+1$ indices.
For the second, the multiplicative-order argument there gives at most $M/z+1$
at any prime $q>z$.

Suppose $q>z^2$ and $a=s\bmod q\ne0$. In a block of $B\le q$ consecutive
positions $t$, fix $1\le h<B$ and set $d=hD$. The integer $d$ is even
and is nonzero modulo $q$. For odd $k$ the identity

    L(k+d)² − L(d) L(k+d) L(k) + L(k)² = 5 F(d)²

holds for all even $d$. Indeed, writing the roots of $x^2-x-1$ as
$\alpha,\beta$, the left side factors as
$(L_{k+d}-\alpha^d L_k)(L_{k+d}-\beta^d L_k)
=-(\alpha\beta)^k(\alpha^d-\beta^d)^2$.
Here $F_d$ is the Fibonacci number and $\alpha\beta=-1$.

Two hits at $t,t+h$ have $kL_k=(k+d)L_{k+d}=a$ in the field.
Multiplying the displayed identity by $k^2(k+d)^2$ shows that the starting
residue $x=k\bmod q$ is a root of

    a² [x² − L(d) x(x+d) + (x+d)²] − 5 F(d)² x²(x+d)².

Its constant coefficient is $a^2d^2\ne0$, including when $q\mid F_d$.
There are at most four roots. Distinct starts in the block have distinct
residues since $q\nmid D$. If the block contains $v$ hits, counting their
pairs by gap gives $v(v-1)/2\le4(B-1)$ and hence $v\le4\sqrt B$.
If $q\le M$, use at most $2M/q$ blocks of size at most $q$, obtaining
at most $8M/\sqrt q\le8M/z$ hits. Otherwise the one block costs at most
$4\sqrt M\le4M/z$. This proves the claimed uniform bound.

## The exceptional count

Take $m=\lfloor z/80\rfloor$ and $u=(z/8)^m$. We may take $X$ large
enough that $m\ge1$ and $u>z$. In a fixed target class modulo $Q$,
let $W_q$ count indices killed by $q^2$. If the sum over $z<q\le u$
is at least $M/4$, removing at most $m-1$ primes leaves at least $M/8$
by the uniform bound. The ordered distinct-prime moment is therefore at least
$(M/8)^m$. Its conditional expectation is at most $4(M/z)^m$ by CRT,
as in DistinctPrimes.md. Indeed
$\log(Q u^{2m})=O_\varepsilon((\log\log X)^2\log\log\log X)=o(\log X)$.
All the simultaneous congruences thus have modulus at most $X$.
The conditional probability of this much loss is at most $4(8/z)^m=4/u$.

Above $u$ the one-index large-square estimate gives
$O(1/u+Q/\sqrt X)$ for the fraction losing at least $M/4$ indices.
Below or at $z$ there is no loss. Outside the exceptional sets at least
$M/2>(\log X)^{1-\varepsilon}$ distinct shifts survive. Averaging the
conditional bounds over the target classes gives the result, since
$\log u=m\log(z/8)\gg_\varepsilon\log\log X\,\log\log\log X$.

[Collision.lean](Collision.lean) certifies the four-root implication over any field.
[DistinctMass.lean](DistinctMass.lean) certifies the lower moment inequality.
The asymptotic argument is a written proof. An independent C++ check of the
identity and the gap count is in [collision.cpp](collision.cpp).

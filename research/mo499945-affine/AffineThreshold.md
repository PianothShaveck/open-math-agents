# Degree obstructions for composition independence over the reals

Let $k\ge3$. The full question MO 499945 requires an activation degree
**at least $3k-3$**, already for univariate affine inputs with positive,
pairwise distinct slopes. For inputs $p_i=b_i+s_i v$ with a common nonconstant
multivariate polynomial $v$ and all $s_i>0$, the generic threshold is
**exactly $3k-3$**, including repeated slopes when the inputs are distinct.
With arbitrary nonzero real slopes and independent translations, **$4k-4$
suffices** for this same family. All assertions concern nonempty real
Zariski-open subsets of coefficient space. The upper bounds concern only
the indicated family of inputs. At $k=2$ the general result for all inputs
of Kohn et al. applies from degree three onward.

It suffices below to use $v=x$: substitution of a nonconstant polynomial
into a univariate polynomial is injective, by degrees. Thus the dependence or
independence persists under arbitrary common polynomial reparametrization.

## 1. An open family of dependent tuples

Write $\mathcal P_d=\mathbb R[x]_{\le d}$,
$L_\theta F=\sum_i w_i F(s_i x+b_i)$ and $\mu_j=\sum_i w_i s_i^j$.
The map on coefficient vectors is upper triangular in increasing degrees
with diagonal $\mu_j$. On the parameter set $\mu_d=0$, $\mu_0,\ldots,
\mu_{d-1}\ne0$ it has a unique monic null polynomial of degree $d$.
The coefficients depend rationally, hence continuously, on the parameters.

Call a relation regular if the Jacobian of $\theta\mapsto L_\theta F$,
**holding $F$ fixed**, surjects onto $\mathcal P_d$. At such a point the
real implicit function theorem, applied to any invertible choice of columns,
gives a relation for every $F'$ in a Euclidean neighbourhood of $F$.
Positive distinct slopes and nonzero weights persist. Every nonempty
Zariski-open subset of coefficient space meets this neighbourhood.

**Three explicit seeds.** Take slopes $(1,2,3)$, translations $(0,1,3)$,
and weights $(1,1,-(1+2^d)/3^d)$. For $d=3,4,5$, descending triangular
substitution produces, respectively, the following lists of coefficients,
in increasing degree:

| $d$ | Coefficients of $F$ | Jacobian rank |
|---|---|---|
| 3 | $69/5,\ 18,\ 15/2,\ 1$ | 4 |
| 4 | $125793/2900,\ 20007/280,\ 297/7,\ 54/5,\ 1$ | 5 |
| 5 | $1459485/10268,\ 9531/34,\ 29025/136,\ 315/4,\ 85/6,\ 1$ | 6 |

The accompanying affine.cpp checks $L_\theta F=0$, every lower diagonal
entry and the Jacobian ranks by exact rational arithmetic. AffineSeeds.lean
also checks the three identities and supplies exact rational right inverses
for the three Jacobians in Lean. The columns are
$F(s_i x+b_i),\ w_ixF'(s_i x+b_i),\ w_iF'(s_i x+b_i)$.
The top three coefficients also show that none of the seeds is a translated
pure power.

**Induction from $(k,d)$ to $(k+1,d+3)$.** Start with a regular relation of
the triangular type above, $F$ not a translated pure power. Arrange that
$\mu_{-1},\mu_{-2},\mu_{-3}$ are nonzero: with fixed distinct positive
slopes, each of these is a linear form not proportional to $\mu_d$.
An arbitrarily small perturbation of the weights in $\mu_d=0$ avoids the
three hyperplanes. Solve again for the monic $F$. All the previous open
conditions persist, including not being a translated pure power (a closed
condition on monic polynomials).

Change the old weights to $W_i=w_i/s_i^3$. Choose a polynomial $G$ with
$G'''=F$. Differentiation gives $(L_WG)'''=L_w F=0$; here and below, the
slopes and translations in these operators are the old ones. On
$\mathcal P_2$, the diagonal of $L_W$ is $\mu_{-3},\mu_{-2},\mu_{-1}$.
There is a unique choice of the three integration constants with $L_WG=0$.
In degree $d+3$ this operator has zero top diagonal and invertible lower
diagonal. Moreover $G$ is not a translated pure power because $G'''=F$.

Let $V$ be the span of the old $3k$ Jacobian columns for $G$.
Third differentiation maps $V$ onto $\mathcal P_d$: differentiating
$(L_WG)'''=L_{(W_i s_i^3)}F$ with respect to the parameters preserves the
full old rank, since $(W_i,s_i,b_i)\mapsto(W_i s_i^3,s_i,b_i)$ is a local
diffeomorphism. Choose $d+1$ old columns spanning $V_0$ on which third
differentiation is an isomorphism. Projection along $V_0$ onto $\mathcal P_2$
is denoted by $\pi$. For a prospective new slope $a$ and translation $b$, put
$v=\pi(G(ax+b))$. As $a\to0$, its three coefficient rows have leading terms
$G(b),\,aG'(b),\,a^2G''(b)/2$, respectively; each remainder is $O(a^3)$.
The same expansion may be differentiated in $b$ or by $a\partial_a$.

There exists a real $b$ with $G(b)G'(b)G''(b)\ne0$ and
$(G G''/(G')^2)'(b)\ne0$. Indeed a constant ratio $C$ would give
$(G/G')'=1-C$, so $G/G'$ would be affine. Comparison at infinity gives
$G/G'=(x-h)/\deg G$, forcing $G$ to be a translated pure power.
After dividing the three coefficient rows by $1,a,a^2$, the columns
$v,\ a\partial_a v,\ \partial_b v$ have limiting determinant
nonzero precisely at such a $b$. To see this, write $g_0=G,\ g_1=G',
\ g_2=G''/2$. Its determinant is
$g_0g_1g_2(\log|g_0g_2/g_1^2|)'$.
For a sufficiently small positive $a$ distinct from the existing slopes the
three projected columns are independent.

Include this node initially with weight zero. Give it a small nonzero weight
$e$, compensating one old weight so the diagonal at $d+3$ stays zero.
The lower diagonal remains invertible. Solve again for $G_e$, with the
same leading coefficient as $G$. Then $G_e\to G$. In the new Jacobian,
divide the two columns differentiating the new slope and translation by $e$.
At $e=0$ their limits, together with the new weight column, are independent
modulo $V_0$ by the preceding calculation. The indicated minor remains
nonzero for sufficiently small nonzero $e$. This gives the next regular
relation, again away from translated pure powers. Rescaling to monic changes
no rank. This proves the induction.

For $k\ge3$ this gives degrees $3k-6,3k-5,3k-4$. Every degree from $3$
through $3k-4$ is therefore obstructed, using a smaller tuple and appending
unused distinct inputs if necessary. Degrees 1 and 2 for $k\ge3$ also fail
with positive distinct slopes: for a quadratic translate its vertex to the
origin and its dilates span at most the two-dimensional space spanned by
$1,x^2$; for a linear activation all such dilates about its root are proportional.

## 2. Positive slopes and a Zariski-open upper bound

Fix a minimal dependence with $n\le k$ terms, all weights nonzero. Group equal
positive slopes into $g$ groups. In a group $s$, the translations are distinct.
Put $M_{s,j}=\sum_{i:s_i=s}w_i b_i^j$ and let $l$ be the least $j$ for which
some $M_{s,j}\ne0$. Each group has at least $l+1$ terms, by its Vandermonde
matrix and the nonzero weights. On the monomial of degree $h\ge l$, the
coefficient of degree $h-l$ in $L_\theta x^h$ is
$\binom hl \sum_s M_{s,l}s^{h-l}$; all higher coefficients vanish. On degrees
less than $l$ the operator vanishes. We use $r\ge3k-3$, hence $r\ge l$.

Let $J$ be the integers $0\le j\le r-l$ where $\sum_s M_{s,l}s^j=0$.
For distinct positive $s$ any square minor made with increasing integer
exponents (of matching size) of their evaluation matrix is nonzero:
a nonzero linear combination of $m$ monomials has at most $m-1$ positive
zeros by Descartes' rule. Hence $|J|<g$ and the $|J|$ moment conditions
are independent. For fixed slopes and translations, the linear map from
weights to all $M_{s,0},\ldots,M_{s,l}$ is surjective by the within-group
Vandermonde matrices. The $lg+|J|$ constraints on the weights are therefore
independent. The triangular calculation above gives
$\dim\ker L_\theta\le l+|J|$, by the distinct leading degrees of the
nonresonant monomials.

There are finitely many grouping patterns, $l$ and $J$. On each stratum the
incidence of parameters and null polynomials has real semialgebraic dimension
at most
\[
     g+2n-1-lg-|J|+l+|J|.
\]
This counts $g$ slopes, $n$ translations and projectivized weights, then the
kernel. Two dimensions disappear on projection to the activation: common
precomposition of the inputs by $x\mapsto A x+B$, $A>0$, preserves every
identity and acts freely. It preserves the stratum: the moments below $l$
stay zero, the order-$l$ moments are unchanged by translation, and scaling
the slopes multiplies the $j$th leading moment by $A^j$. Equivalently,
normalize the first affine input to $x$. The dimension of the bad set is
at most $g+2n-3-l(g-1)\le3k-3$. A semialgebraic set of dimension less than
the ambient $r+1$ has proper real Zariski closure. Removing this closure gives
the asserted nonempty open set at all $r\ge3k-3$.

## 3. Mixed signs

Keep the signed slope groups, now numbering $g$, and let $h$ be the number of
distinct absolute slopes. There are $h$ free magnitude parameters. For each
magnitude $u$, write $M_+$ and $M_-$ for its two possible order-$l$ moments,
using zero for an absent sign. The even leading-moment sequence has amplitudes
$M_++M_-$ on the positive bases $u^2$. The odd one has amplitudes
$u(M_+-M_-)$ on those same bases.

If neither sequence vanishes identically, each has at most $h-1$ resonances.
Impose only the conditions from the parity with more resonances, say $q$.
They have rank $q$ in addition to $lg$: for either fixed parity the amplitudes
can be varied independently across the $h$ magnitudes. The kernel dimension
is at most $l+q+(h-1)$. Counting as above, including the two-dimensional
precomposition, gives an image of dimension at most
$2h+2n-4-l(g-1)\le4k-4$.

If one sequence vanishes identically, it imposes $h$ independent conditions.
Both cannot vanish, by choice of $l$. After these constraints, the other
amplitudes are free precisely at magnitudes having both signs. The further
resonances of the other sequence give independent conditions there, cancelling
their contribution to the kernel bound. The identically vanishing parity
contributes at most $\lceil(r-l+1)/2\rceil$ possible extra null directions.
The image therefore has dimension at most
$2n-3-l(g-1)+\lceil(r-l+1)/2\rceil$, strictly below $r+1$ when $r\ge4k-4$.
Thus the two parity cases both leave a nonempty Zariski-open complement.

## Scope and reproducibility

The induction and the dimension bounds above are ordinary mathematical proofs.
Their three base computations are checked by the Lean kernel over the rationals.
The Lean files
OneGap.lean and Moments.lean certify a separate real moment lemma, used in
Slopes.md for a common translation. They do not formalize this induction or
the semialgebraic dimension argument.

The dimension count leading to $3k-3$ was also suggested independently in
a short Opus review; dimension expectation alone does not give the required
real, persistent families. Positive slopes already suffice for those witnesses.
Chang and Hendi's upper bound for bounded input degree uses
$(5k^2-9k+8)/2$; their open set may depend on the input-degree bound.
The affine class treated here admits a common arbitrary-degree right
composition. No claim is made for unrestricted nonlinear inputs in the
upper bounds. [Kohn et al.](https://arxiv.org/html/2608.27113v1) ·
[Chang and Hendi, Theorem 1.1](https://arxiv.org/html/2610.20825v1).

To reproduce the base computations, compile affine.cpp with
g++ -std=c++17 -O2 affine.cpp -lgmpxx -lgmp and run the binary.
The same compiler options work for slopes.cpp. In a Lean 4.33.1 project with
the OMA-pinned Mathlib, check AffineSeeds.lean with lake env lean.
For Moments.lean, first compile OneGap.lean to OneGap.olean and add that
directory to LEAN_PATH. The computed rational inverse data are included
in AffineSeeds.lean, so no generator is needed for either Lean check.

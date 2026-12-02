# A sharp activation degree for inputs with a common centre

For MO 499945, let $k\ge2$ and let $\sigma$ be a real polynomial of degree $r$.
Consider inputs $p_i=c+s_i v$, with an arbitrary real centre $c$, a nonconstant
multivariate real polynomial $v$, and $k$ distinct nonzero real slopes $s_i$.
The least activation degree admitting a nonempty Zariski-open set which separates
all such tuples is **exactly $k+1$**. In particular any positive solution to
the original conjecture on unrestricted tuples must use $r\ge k+1$.

## The lower bound applies to every activation

Suppose $2\le r\le k$. Translate the variable by
$c=-a_{r-1}/(r a_r)$, where $a_j$ are the coefficients of $\sigma$. The
coefficient of degree $r-1$ in $\sigma(c+t)$ vanishes. Choose $r$ distinct
nonzero real slopes of sum zero, for instance $1,\ldots,r-1,-r(r-1)/2$.
Their monic node polynomial $G(t)=\prod_i(t-s_i)$ also has zero coefficient
at degree $r-1$. Thus its evaluations give a nontrivial row relation among the
$r$ rows $(s_i^j)_i$ for $j=0,\ldots,r-2,r$. This square matrix has dependent
columns. Multiplying its rows by the Taylor coefficients gives the coefficient
matrix of $\sigma(c+s_i t)$, so these $r$ outputs are dependent. Extend the
input tuple to $k$ by any additional distinct nonzero slopes. For $r=1$, take
the centre at the root of $\sigma$; every output is a multiple of $v$.
This proves the obstruction already in one variable.

## A real moment matrix with one missing row

Let $s_1,\ldots,s_k$ be distinct nonzero reals. The rows $(s_i^j)_i$ for
$0\le j\le k+1$ span $\mathbb R^k$ after deleting any one row $m$.
To see this, suppose weights $\lambda_i$ annihilate all retained rows and put
$M_j=\sum_i\lambda_i s_i^j$. The linear functional $F(f)=\sum_i\lambda_i f(s_i)$
on polynomials of degree at most $k+1$ then equals $M_m[t^m]f$.
It annihilates both $G$ and $tG$. If $M_m\ne0$, for $1\le m\le k$ this
would force consecutive coefficients of $G$ at $m-1,m$ both to vanish.
All roots of $G$ are real and simple, and Rolle's theorem gives the same
property for each nonconstant derivative. A pair of missing coefficients
would give a multiple root at zero for $G^{(m-1)}$. If $m=0$ use
$G(0)\ne0$; if $m=k+1$ use that $tG$ is monic. Thus every moment is zero
and ordinary Vandermonde interpolation gives $\lambda_i=0$ for every $i$.

## One open set works at all centres

Require the leading coefficient of $\sigma$ and every pairwise resultant of its
derivatives of orders $0,\ldots,r-1$ to be nonzero. This is a nonempty
Zariski-open condition: for orders $i<j<r$, the specialization
$\sigma(t)=t^r+t^i$ gives an $i$-th derivative with nonzero constant term
and a $j$-th derivative which is a monomial. Each resultant is consequently
a nonzero polynomial in the coefficients, as is their product.

At any real centre $c$, at most one Taylor coefficient vanishes, and the leading
coefficient never vanishes. For $r\ge k+1$, apply the moment lemma to the
coefficients of degrees $0,\ldots,k+1$ of the compositions. Substitution of
the nonconstant polynomial $v$ for $t$ is injective, since its powers have
distinct total degrees. This establishes the upper bound for the stated family.

The restriction to real slopes is used in the Rolle argument. The full MO
question also allows inputs outside a common affine pencil of this form.
Kohn, Marchetti, Massarenti and Mella prove the general two-input theorem;
Chang and Hendi's open set for larger families allows a prescribed bound on
the input degrees. [Kohn et al.](https://arxiv.org/abs/2608.27113) ·
[Chang and Hendi, Theorem 1.1](https://arxiv.org/html/2610.20825v1).

The accompanying C++ program uses exact integer elimination. It checks all
247 subsets of at least two of the eight slopes $\{-4,-3,-2,-1,1,2,3,4\}$,
including all 1,510 choices of omitted row at the upper threshold.

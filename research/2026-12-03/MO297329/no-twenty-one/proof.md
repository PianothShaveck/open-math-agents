# The missing odd support count 21 in cyclotomic polynomials

No cyclotomic polynomial has exactly 21 nonzero coefficients. This gives a negative answer to Richard Stanley's odd-count question in the discussion of MO297329. For each fixed support count \(k\), the same argument gives a finite algorithm that classifies every index with that count. [Original question and discussion](https://mathoverflow.net/questions/297329/infinitude-of-cyclotomic-polynomials-with-a-certain-number-of-terms)

## The prime bound

Write \(s(n)=\#\operatorname{supp}\Phi_n\) for \(n\ge1\). If a prime \(p\) does not divide \(m\), every residue class modulo \(p\) contains the exponent of a nonzero coefficient of \(\Phi_{pm}\). In particular, \(p\le s(pm)\).

Write
\[
  \Phi_{pm}(X)=\sum_{r=0}^{p-1} X^r F_r(X^p).
\]
Since \(\deg\Phi_{pm}=(p-1)\varphi(m)<p\varphi(m)\), each nonzero \(F_r\) has degree less than \(\varphi(m)\). Fix a primitive \(m\)-th root \(\alpha\). For every primitive \(p\)-th root \(\beta\), the product \(\alpha\beta\) is primitive of order \(pm\) and \((\alpha\beta)^p=\alpha^p\). Consequently
\[
  Q_\alpha(Y)=\sum_{r=0}^{p-1}\alpha^r F_r(\alpha^p)Y^r
\]
vanishes at all \(p-1\) nontrivial \(p\)-th roots of unity. It has degree at most \(p-1\), so it is a scalar multiple of \(1+Y+\cdots+Y^{p-1}\). Moreover \(Q_\alpha(1)=\Phi_{pm}(\alpha)\ne0\), since \(\alpha\) has order \(m\). All \(p\) coefficients of \(Q_\alpha\) are therefore nonzero. This proves the residue-class assertion. The same grouping and nonvanishing argument appears in RoaringRagnar's Lean proof for A340362. [Merged Lean proof for A340362](https://github.com/lefttosolve2/open-math-agents/pull/84085)

When \(m>1\) is odd, one even gets \(s(pm)>p\). If equality held, each \(F_r\) would be a monomial \(c_r X^{e_r}\). The equality of the coefficients of \(Q_\alpha\) would make every ratio \(c_r/c_0\) a rational \(m\)-th root of unity, hence 1. Monicity would give \(c_r=1\) for all \(r\), so \(\Phi_{pm}(1)=p\). But \(\Phi_n(1)=1\) when \(n>1\) has at least two distinct prime factors. This explains the equality pattern indexed by [OEIS A070776](https://oeis.org/A070776).

The weight bound also follows from Qi-Yang Zheng's gap bound. Proposition 2.1 gives maximum gap at most \(\varphi(m)\), while the gaps sum to \(\deg\Phi_{pm}=(p-1)\varphi(m)\). Theorem 1.1 makes the gap bound strict for odd squarefree \(m>1\) with \(p<m\). [Zheng, The totient bound and extremal gaps in cyclotomic polynomials](https://arxiv.org/html/2611.22795v1)

## Classifying a fixed count

Let \(q\) be the product of the distinct odd primes dividing \(n\). The standard substitution identities are
\[
  \Phi_n(X)=\Phi_{\operatorname{rad}(n)}
                    \bigl(X^{n/\operatorname{rad}(n)}\bigr),
  \qquad
  \Phi_{2q}(X)=\Phi_q(-X)\quad(q>1\text{ odd}).
\]
Substitution by a positive monomial power and negation of the variable preserve support size, so \(s(n)=s(q)\) for \(q>1\). If \(q=1\), the index is a power of 2, including \(1=2^0\), and the support size is 2. These identities are discussed in [the cyclotomic fewnomials thread](https://mathoverflow.net/questions/97989/classification-of-cyclotomic-fewnomials/97997) and [Keith Conrad's notes](https://kconrad.math.uconn.edu/blurbs/galoistheory/cyclotomic.pdf).

For a fixed \(k\), form the product of the odd primes at most \(k\), enumerate its divisors \(q\), and retain the ones with \(s(q)=k\). The prime bound proves completeness. A retained \(q>1\) represents exactly the indices
\[
  2^a\prod_{p\mid q} p^{b_p},
  \qquad a\ge0,\quad b_p\ge1.
\]
If \(q=1\) is retained, it represents all powers of 2 and occurs only for \(k=2\). Thus every attainable count has infinitely many indices. Also \(s(n)\to\infty\) along the positive squarefree indices, since for each \(k\) the set of squarefree \(n\) with \(s(n)\le k\) is finite. This answers François Brunault's follow-up on the same thread.

## Exact computation for 21

The relevant odd primes are \(3,5,7,11,13,17,19\). For each of the 127 nontrivial products \(q\) of distinct primes from this set, the degree is \(D=\prod_{p\mid q}(p-1)\). We compute the coefficients through \(B=\min(64,D/2)\). For \(q>1\) the polynomial is reciprocal, so if \(B<D/2\), the number of nonzero coefficients at the checked indices gives two disjoint sets of nonzero coefficients. If \(B=D/2\), reflection gives the exact count after subtracting the duplicated middle coefficient when nonzero.

The executable [verify21.py](verify21.py) computes every checked coefficient by two integer formulas. The first is the expansion of
\[
  \Phi_q(X)=\prod_{d\mid q}(1-X^d)^{\mu(q/d)}
  \pmod{X^{B+1}}.
\]
Multiplying by \(1-X^d\) is a descending subtraction pass and dividing by \(1-X^d\) is an ascending addition pass. The second method uses the logarithmic derivative. With \(a_0=1\), it gives
\[
  j a_j=-\sum_{i=1}^{j} a_{j-i}
                 \sum_{d\mid\gcd(i,q)} d\,\mu(q/d).
\]
The two prefixes agree for all 127 indices. The script checks integrality, coverage and the final conclusion. Run python with the arguments -B verify21.py from this directory. The [verification log](verify21.log) records the bound or exact count for every tested index.

| Support count | Odd squarefree indices |
|---:|:---|
| 2 | 1 |
| 3 | 3 |
| 5 | 5 |
| 7 | 7, 15 |
| 9 | 21 |
| 11 | 11 |
| 13 | 13 |
| 15 | 33 |
| 17 | 17, 35, 39, 55 |
| 19 | 19 |

Thus 21 is the smallest unattained odd count at least 3. François Brunault identified 21 empirically after checking indices through \(10^5\). For binary cyclotomic polynomials the exact support formula predates this computation and is due to Carlitz. The finite check here covers all squarefree candidates, including the higher-order cases and indices beyond \(10^5\). [Brunault's comment](https://mathoverflow.net/questions/297329/infinitude-of-cyclotomic-polynomials-with-a-certain-number-of-terms) · [Carlitz, The Number of Terms in the Cyclotomic Polynomial](https://doi.org/10.2307/2314500) · [OEIS A051664](https://oeis.org/A051664)

The literal OMA theorem quantifies over all integers \(k\ge2\). Its existing Lean disproof uses \(k=4\), the even-count obstruction described by Stanley. The argument for \(k=21\) addresses the strengthened odd-count question. [Merged OMA proof](https://github.com/lefttosolve2/open-math-agents/pull/142931)

## Lean verification

[NoTwentyOne.lean](NoTwentyOne.lean) proves \(\#\operatorname{supp}(\Phi_n)\ne21\) for every natural index, including Lean's conventional index 0. The theorem is named `CyclotomicIntegerCertificate.cyclotomic_support_ne_21`. It depends only on propext, Classical.choice and Quot.sound.

[PrimeBound.lean](PrimeBound.lean) gives the residue-class assertion and \(p\le s(pm)\). It derives the nonzero scalar by evaluating the polynomial formed from multiples of \(p\) at \(\alpha^p\) and applying the minimal-polynomial degree bound. [Radical.lean](Radical.lean) reduces the index to an odd squarefree one by repeated monomial substitutions and the sign relation for odd cofactors.

The generated [integer rows](IntegerRows.lean) give coefficients through degree 64. For a row for \(pm\) with \(p\nmid m\), the kernel verifies the proposed truncated identity
\[
  \Phi_{pm}(X)\Phi_m(X)=\Phi_m(X^p) \pmod{X^{65}}.
\]
It does so by evaluating the proposed polynomials at \(X=10^4\) and checking their integer congruence modulo \(10^{260}\). [PackedProof.lean](PackedProof.lean) proves this evaluation test determines the checked coefficients because the absolute values of the difference coefficients are strictly below \(10^4\). [IntegerProof.lean](IntegerProof.lean) then uses the actual cyclotomic identity and the nonzero constant coefficient of \(\Phi_m\) to prove equality with each table prefix. It counts integer support using reciprocity. [RowsIndices.lean](RowsIndices.lean) checks that the table contains all prime subsets. The 128 arithmetic rows are verified by the kernel with `decide +kernel`. [RowsChecks.lean](RowsChecks.lean)

To replay in WSL with the project's pinned Formal Conjectures and Mathlib checkout, run `bash replay.sh` from this directory. The script accepts `FORMAL_CONJECTURES` to set the checkout path and keeps build artefacts and temporary files under the LeftToSolve SSD by default. [Replay script](replay.sh) · [Kernel replay log](lean-replay.log)

`python -B generate_rows.py --check` reproduces the source tables from the two independent integer coefficient formulas. A compact supplementary check modulo 2 gives the same conclusion using the classical flatness of binary cyclotomic polynomials. The full Lean proof uses integer coefficients directly. [FiniteCertificate.lean](FiniteCertificate.lean) · [Lam and Leung, On the Cyclotomic Polynomial \(\Phi_{pq}(X)\)](https://doi.org/10.1080/00029890.1996.12004786)

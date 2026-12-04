# Unique representations in OEIS A271775

Let $a(n)$ count the tuples $(x,y,z,w)$ of nonnegative integers satisfying
$n=x^2+y^2+z^2+w^2$, $x\ge y\ge z$, $w\ge z$, and $x-y$ a
square. Then $a(n)\ge1$ for every $n\ge0$, and

$$
\{n\ge0:a(n)=1\}=\{0,3,11,47\}
\cup\{16^k s: k\ge0,\ s\in\{8,24,46,56,120,248,376,632\}\}.
$$

The eight even seeds have distinct orbits. The families with seeds 46, 248,
and 376 are missing from the uniqueness list in OEIS comment (i). The
classification uses the written tuple ordering in Zhi-Wei Sun's definition.
The page's example at 7 omits the second tuple $(2,1,1,1)$, which has
gap 1. The count from the written definition is $a(7)=2$.
[OEIS A271775](https://oeis.org/A271775)

## Reduction to odd parts

If four squares sum to a multiple of $8$, all four roots are even. Indeed,
the number of odd squares must be a multiple of $4$ by reduction modulo
$4$, and four odd squares sum to $4\bmod 8$. For even $n$, a tuple at
$16n$ can be divided by $2$ twice, since both $16n$ and $4n$ are
multiples of $8$. Its square gap is divisible by $4$, so the gap after
division by $4$ is again a square. Multiplication by $4$ gives the inverse
map. Thus $a(16n)=a(n)$ for every even $n$.

Write the remaining positive indices as $2^e u$ with $u$ odd and
$0\le e\le4$. For $e=0,1,2,3$ the table gives sufficient constructions.
At the reduced norm $m$, construct an ordered tuple with gap $g=j d^2$.
In the last two rows multiply all four coordinates by $2$ to reach the
original index and a square gap. These maps are injective.

| $e$ | $m$ | $j$ | Ternary norm $M$ | Eligible $d$ | Scale applied to the ternary triple |
|---|---:|---:|---|---|---:|
| 0 | $u$ | 1 | $2u-d^4$ | every $d$ | 1 |
| 1 | $2u$ | 1 | $4u-d^4$ | odd $d$ | 1 |
| 2 | $u$ | 2 | $2u-4d^4$ | every $d$ | 1 |
| 3 | $2u$ | 2 | $u-d^4$ | $M\bmod 8\in\{1,2,3,5,6\}$ | 2 |

For $e=4$, multiplication by $4$ gives $a(16u)\ge a(u)$, so only the
odd parts with $a(u)=1$ need an additional check once the $e=0$ row is
proved positive.

## Rotation bounds

For an integer triple $v=(A,B,C)$ with $A\ge0$ and $B\ge C\ge0$, put
$H=\max(A,B)$ and $J(w)=|w_1|-\big||w_2|-|w_3|\big|$. The exact
[geometry verifier](geometry.py) proves the following three bounds.

1. If $M=\lVert v\rVert^2$ and $-M$ is a nonzero square at every
   prime $3,7,11$, there is an integer matrix $R$ with
   $R^\top R=231^2 I$, $R\equiv I\bmod2$, $Rv\equiv0\bmod231$,
   and $J(Rv/231)\ge H/5\ge\sqrt{M}/(5\sqrt3)$.
2. For every $v$, a parity-preserving integer matrix $T$ with
   $T^\top T=9^2 I$ gives $J(Tv)\ge 9\lVert v\rVert/3$.
   This is a free scale by $9$.
3. If $M\bmod 7\in\{0,3,5,6\}$ and $A,B,C$ can be freely permuted
   before and after the rotation, there is an integer matrix $R$ with
   $R^\top R=7^2 I$, $Rv\equiv0\bmod7$, and
   $J(Rv/7)\ge\sqrt{M}/5$. Its parity matrix is the permutation used
   after the rotation.

When $v\ne0$, divide by $H$. Depending on whether $A\ge B\ge C$,
$B\ge A\ge C$, or $B\ge C\ge A$, the direction lies in one of the
three closed triangles in `geometry.py`. The last bound can start with
the first triangle by sorting $v$. Subdivide triangles at their edge
midpoints as needed. At each vertex $v_i$ of each subtriangle a single
matrix and a single pair of signs $s,t\in\{-1,1\}$ must make both
linear forms $s(Rv_i)_1\pm((Rv_i)_2+t(Rv_i)_3)$ be at least the
target. For bound 1 the target is $231H/5$, linear on each starting
face. For bounds 2 and 3 it is $q\lVert v_i\rVert/K$ with
$(q,K)=(9,3)$ and $(7,5)$ respectively. The triangle inequality extends
the latter vertex inequalities to the whole subtriangle. In either case
the resulting lower bound applies to $J(Rv)$ because

$$
\big||w_2|-|w_3|\big|=\min(|w_2+w_3|,|w_2-w_3|).
$$

The verifier squares only nonnegative quantities in comparisons involving
norms. It checks orthogonality and the parity matrix of each generated
rotation before using it. Permuting rows preserves orthogonality and
applies that same permutation to the parity matrix. The case $v=0$
satisfies every applicable bound with the identity or its scaled version.

Admissibility at any of the odd primes depends only on the projective class
of a nonzero vector, since a nonzero scalar preserves vanishing of the
linear forms modulo that prime and the indicated square class of its norm.
The zero vector class is included when the target norm residue allows it.
The verifier enumerates the normalized classes and applies the divisibility
test to each. In bound 1 the three tests combine by coprimality. It checks
all $6\cdot28\cdot66$ local class combinations for each of the 36
subtriangles. For bound 2 it uses 9 subtriangles. For bound 3 it uses 37
classes and 13 subtriangles.

## Applying the bounds to each progression

For $e=0,2$, use bound 1 if $u\not\equiv2\bmod3$. A gap is eligible
when $-M$ is a nonzero square modulo $3,7,11$. If $u\equiv2\bmod3$,
use bound 2 when $81\mid M$, starting with a triple of norm $M/81$.
In both cases $M$ is $1,2,5,$ or $6\bmod 8$. Division by $81$
preserves the residue modulo $8$. The Gauss–Legendre three-square
theorem supplies a nonnegative triple whenever the relevant norm is
positive. Modulo $4$, exactly one coordinate has parity $g$. Use it
for $A$, and assign the others to $B\ge C$. The rotations preserve
these parities.

For $e=1,3$, use bound 3 when $M\bmod7\in\{0,3,5,6\}$. With positive
norm, the table restricts $M\bmod8$ to residues to which the three-square
theorem applies. For $e=1$ all three coordinates are odd because
$M\equiv3\bmod8$. For $e=3$ all three coordinates are even after
multiplication by $2$. This allows the permutations in bound 3.

Write $L=2m-g^2$. In all four cases, after applying the indicated
rotation and ternary scaling and taking absolute values, the resulting
triple has squared norm $L$ and satisfies $A\equiv g\bmod2$ and
$B\equiv C\bmod2$. Its margin $A-|B-C|$ is at least
$\sqrt{L}/K$, with $K=5\sqrt3,3,5$ for bounds 1, 2, and 3.
The inequality $2m\ge (K^2+1)g^2$ ensures the norm is positive for
$u>0$ and the margin is at least $g$. The tuple

$$
\left(\frac{A+g}{2},\frac{A-g}{2},\frac{|B-C|}{2},\frac{B+C}{2}\right)
$$

has the required order, gap, and squared norm. Different $d\ge0$
give different gaps at the same index.

The [finite verifier](classify.cpp) finds two eligible $d$ in each
relevant odd residue class. It uses moduli $462$ and $162$ for bounds
1 and 2, respectively, and $56$ for bound 3. These moduli preserve
every eligibility test on $u$. For the larger of the two $d$ it computes
the least integer $u$ satisfying the size inequality. Every member of the
progression at or above that threshold has two distinct representations. The
verifier examines all previous members by advancing from the least
positive representative in steps of the modulus.

## Finite complement and replay

For each remaining index the verifier first tries to find two explicit
tuples at the reduced norm $m$ with gap $j d^2$. It searches up to
$d=8$ and uses a table indexed by the remainder
$r=m-x^2-y^2\le2{,}000{,}000$. The table stores the first two
nonnegative $z\le w$ by increasing $z$ for which $z^2+w^2=r$.
It checks each witness against the equations and ordering. The loops
cannot count a tuple twice because its $d,y,z$ uniquely determine it.

If the search fails to find two tuples, the program enumerates tuples at
the original index $n$ without the table. It tests every $d\ge0$ with
$d^4\le n$, and for $g=d^2$ all $y\ge0$ with
$2y+g\le\lfloor\sqrt{2n-g^2}\rfloor$. For each $x=y+g$ it
tests every $z\le \min(y,\lfloor\sqrt{(n-x^2-y^2)/2}\rfloor)$.
There is a unique possible $w\ge0$ for each remainder. These loops
count up to two, which is enough to decide uniqueness. Each square-root
estimate is corrected by integer inequalities.

| $e$ | Core values checked | Largest core checked | Indices requiring the count without the table | Largest such index |
|---|---:|---:|---:|---:|
| 0 | 33,326,466 | 1,406,572,099 | 3 | 47 |
| 1 | 4,000 | 15,601 | 1 | 46 |
| 2 | 133,305,882 | 5,626,288,165 | 10 | 380 |
| 3 | 8,242 | 62,415 | 7 | 632 |
| 4 | 3 | 47 | 3 | 752 |

The $e=0$ row gives the only odd indices with a unique representation,
$3,11,47$. The three corresponding $e=4$ indices $48,176,752$
all have at least two tuples. The even seeds are the remaining indices
with count one in the table. The calculation encounters no positive
index with count zero. At $n=0$ there is one tuple, with all coordinates
zero. This proves both the positivity and uniqueness assertions.

Run `bash replay.sh` with Python 3 and a C++20 compiler, or from the
workspace root on Windows run
`wsl bash dec03-a271775-classification/replay.sh`. The log reports all
unique tuples and the finite totals. The proof is computer-assisted.

## Lean replay

`A271775.Multiplicity.classify_written` in
[MultiplicityFinal.lean](MultiplicityFinal.lean) is the corresponding
theorem about the cardinality of the four-tuple type. It takes one
parameter, `FiniteOddCoreNonseeds`. This asks for two representations
at 166,632,345 non-seed cases in the finite complements of the $e=0$
and $e=2$ rows. The C++ replay checks those two fields.

Lean verifies the two-gap tables, the transfer to all members of each
progression, the three norm and margin bounds, the exact counts at each
unique seed, and the reduction across powers of $2$. The arithmetic
theorems in [MultiplicityRanges.lean](MultiplicityRanges.lean) identify
the finite complement with the residue progressions and verify all four
totals. The checked witness tables cover 4,000 cores in the $e=1$
row and 8,242 in the $e=3$ row. The three $e=4$ cases are verified
directly in Lean.
[Lean replay log](lean-replay.log)

To replay on Windows, run from the workspace

```powershell
& ./dec03-a271775-classification/replay_lean.ps1
```

The script uses Lean 4.33.1 and the Mathlib and bridge objects already
prepared for the positivity proof. Their paths can be set with
`A271775_LEAN_EXE`, `A271775_PINNED_LEAN_PATH`, and
`A271775_NATIVE_BRIDGE`. If the bridge objects are unavailable, the
script compiles them from the sources. Set `A271775_REBUILD_BRIDGE=1`
to force that step.
On Linux, `bash replay_lean.sh` uses the compiled Linux bridge and
loads Mathlib through `lake env`. Set `A271775_BRIDGE_BUILD` and
`FORMAL_CONJECTURES` to override the default paths.

The optional generators `generate_lean_cones.py` and
`generate_even_rows.py` regenerate the data files. Lean checks the
generated data with kernel reduction. For each of the denominator-7
and denominator-9 triangles, the Lean cover checks six quadratic
inequalities, one for each pair of vertices including the diagonal.
For denominator 7 it checks divisibility over all residue triples
modulo 7.

Zhi-Wei Sun posed the original conjecture. The $231$ construction
replays the rational-rotation cover from [the positivity proof](../dec03-a271775-odd/all-odd.txt).

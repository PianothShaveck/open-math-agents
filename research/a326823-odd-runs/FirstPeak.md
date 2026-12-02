# The first peak in the A326823 square iteration

For a positive integer $n$, let $H(n)$ be the value at the first even state, including the starting state if it is even. Each preceding odd step more than doubles the state. Thus $H(n)$ is the maximum up to that first even visit.

The order $n^{3/2}$ is sharp as a worst-case bound. In entirely integer form, the Lean kernel proves

* $H(n) ≤ 224 n ⌊√n⌋$ for every $n ≥ 64$.
* Above every prescribed threshold there exists $n$ with $168 H(n) ≥ n ⌊√n⌋$.

In particular no uniform estimate $H(n) ≤ C n^α$ with $α<3/2$ can hold. The constants 168 and 224 are convenient estimates.

## Controlling the first ascent

Write $r=1+⌊√n⌋$, $d=r²-n$, and $t=1+⌊√{n+r²}⌋$. During a long uninterrupted odd run the consecutive upper roots at times $2j,2j+1$ are $2^j r,2^j t$. This follows from the two-step band lemma in OddRuns.lean. Writing $a_i$ for the state at time $i$, summation gives the exact identity

$$3a_{2j}+(r²+t²)=3n+4^j(r²+t²).$$

Both $a_{2j}<4^jr²$ and $a_{2j+1}<4^jt²$ must hold. Apply the first inequality when $t²>2r²$ and the second when $t²<2r²$. Equality is impossible. If $4^K≥3d+1$, one of the first $2K+3$ states is even. SharpRuns.lean proves this gap-dependent estimate.

The weight $V(n)=n+4⌊√n⌋+7$ satisfies $V(f(n))≤2V(n)$. This uses $f(n)≤n+(⌊√n⌋+1)²$ and $2⌊√{f(n)}⌋≤3(⌊√n⌋+1)$. Choose the least power of four strictly greater than $3d+1$. The preceding results give $H(n)≤16(3d+1)V(n)$. The universal upper estimate follows using $d≤2⌊√n⌋+1$.

## Constructing sharp examples

Fix $k$ and put $W=4^k$. Choose a positive Pell solution $p²=2q²+1$ with $12W≤q≤84W$. Consecutive denominators in the Pell recurrence used in PellBands.lean increase by a factor at most seven. Set $s=2q$ and $t=2p$. Both are even and $t²=2s²+4$. Define $g(0,D)=1$ and $g(k+1,D)=D+g(k,4D)$.

Start at $n=s²-g(k,4)$. Each pair of odd additions uses the upper roots $s,t$ and replaces them by $2s,2t$, with defect $4D$ and one fewer pair left. The inequalities in run_from_gap verify the square-root choices at every step. The identity $3g(k,D)+D=3+D4^k$ keeps the required gap inside the first band. There are at least $2k$ odd additions, so $H(n)≥4^k n$. Since $⌊√n⌋≤2q≤168W$, this gives the lower estimate. These examples start arbitrarily far out.

The result controls the first ascent. The convergence problem also requires controlling successive ascents after halving.

## Verification

At the project pin, with the original statement module on LEAN_PATH, compile Bands, TwoBands, PellBands, OddRuns, OddExcursions, SharpRuns, and FirstPeak in that order. The final declarations are SquareBands.cubic_scale_upper and SquareBands.cubic_scale_attained. Both audits report only propext, Classical.choice, and Quot.sound. Gemini Neon suggested the Pell return construction used in the earlier descent theorem.

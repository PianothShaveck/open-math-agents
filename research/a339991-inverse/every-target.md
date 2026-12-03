# Every positive target has at least a power-law number of predecessors

Let \(f\) be the map of [OEIS A339991](https://oeis.org/A339991). For **every** fixed \(n\ge1\), put
\[
B_n(X)=\#\{u\le X:\ f^{j}(u)=n\text{ for some }j\ge0\}.
\]
Then \(B_n(X)\gg_n X^{2/3}\). The constant may depend on the target. This statement also applies to targets whose orbits terminate at 1.

**Lifting binary digits.** Fix an odd modulus \(M\) and a positive integer \(b\) already known to reach \(n\). Appending a zero gives \(2b\), which reaches \(b\) in one step. To realize the residue \(2b+1\pmod M\), set \(D=M(2b+1)\). Since \(D\) is odd, choose a positive \(k\) with \(2^k\equiv1\pmod D\) by Euler's theorem. Set
\[
b'=2^{k+1}b+1.
\]
Then \(b'\equiv2b+1\pmod M\), and \(2b+1\mid b'\). Since \(1<2b+1<b'\), the odd number \(b'\) is composite. Its first step subtracts one and its next \(k+1\) steps halve back to \(b\). Thus either binary digit may be realized in the residue while retaining a true path to the target.

For any residue \(s\pmod M\), take \(L\) with \(2^L\ge M\), and choose \(0\le v<M\) congruent to \(s-2^L n\pmod M\). Lift the \(L\) digits of \(v\), including leading zeroes, by the preceding rule. The resulting integer \(b\) reaches \(n\) and satisfies \(b\equiv s\pmod M\). It can be made arbitrarily large while preserving its residue and its return path by multiplying by arbitrary powers of \(2^{\varphi(M)}\).

**Counting.** Take \(M=255255\), \(s=183202\), and such a \(b>17\). The [weight certificate](WeightCheck.lean) and [inverse-tree counting lemma](Basin.lean) depend only on the residue of \(b\). The weight at \(s\) is 152. Hence each block \([8^j b,8^j(b+1))\) contains at least \(152\cdot4^j/255\) distinct integers whose forward orbits pass through \(b\), and then through \(n\). Choosing the largest \(j\) with \(8^j(b+1)\le X\) proves the stated lower bound. In particular every residue class modulo every odd modulus contains arbitrarily large predecessors of each positive target.

[Lifting.lean](Lifting.lean) verifies the one-digit and whole-word constructions. [EveryTarget.lean](EveryTarget.lean) proves the block count above for every positive target, with only the three standard axioms in the [kernel audit](every-target.log). The exponent follows immediately from the block endpoints and counts. Compile the two modules in that order after the [cycle and counting modules](basin.md).

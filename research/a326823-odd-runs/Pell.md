# Strict descent in even-root bands of the A326823 iteration

Let the strict upper root at $n$ be $1+\lfloor\sqrt n\rfloor$. For every Pell solution $t^2-2s^2=1$ with $s\ge6$ even and $t$ odd, **every** $n\in[(s-1)^2,s^2)$ has a positive iterate strictly below $(s-1)^2$. These bands have even upper root and are disjoint from the odd-upper-root bands covered by the earlier theorem.

The proof uses the earlier lemma `reaches_even_in_band`. If $n$ is odd, adding $s^2$ puts it in the band below $t^2$. There an even value $v$ is reached with $n+s^2\le v<t^2$. Its half lies strictly above $n$. If $v/2<s^2$, repeat in the original band with a strictly smaller positive gap to $s^2$. Otherwise, $v/2$ lies in the band below $(s+1)^2$. The odd-upper-root lemma then supplies an even state whose half is strictly below $(s-1)^2$. An initially even $n$ already descends by halving.

The Lean proof `two_band_descent` uses only inequalities on the two bands. The Pell equation supplies an infinite subfamily. Starting with $(s,t)=(12,17)$, the recurrence $(s,t)\mapsto(3s+2t,4s+3t)$ preserves the Pell equation and the required parities. The kernel checks the equations, the growing lower bound $s_k\ge k+12$, and the descent. The first four upper roots are 12, 70, 408 and 2378.

The original convergence question remains open for general even upper roots. Gemini Neon suggested following the return relative to the upper square and examining Pell bands. The proof uses the bounds on the actual even return.

With the pin and module path in `Result.md`, compile `Bands.lean`, `TwoBands.lean`, and `PellBands.lean` in that order. The three new theorem audits use only `propext`, `Classical.choice`, and `Quot.sound`.

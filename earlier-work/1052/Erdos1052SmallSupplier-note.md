DEAD END: A local supplier bound for `Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H3.R1.H4.R1.H3.R2.H2.R1.H2` checks in Lean. It leaves the uniform bound on the exponent of 2 open.

Let $z$ be the repeated prime in H2’s odd-supplier hypothesis, and let $q\ne 2$ be the supplier with exponent $e$. Since $3\nmid n$ and H2 requires an even exponent for every $q\equiv2\pmod3$, $q^e\equiv1\pmod3$. Write $q^e+1=kz$. The prime $z\equiv2\pmod3$ is odd, so reducing the equality modulo 2 and 3 gives $k\equiv4\pmod6$. In particular $q^e+1\ge4z$.

For a simple supplier of $257$, the first two multipliers fail. The multiplier $4$ gives $q=1027=13\cdot79$, and the multiplier $10$ gives $q=2569\equiv4\pmod5$, which H2 excludes for simple primes. Lean verifies that the next candidate $4111$ is prime and satisfies the local source conditions, with $4111+1=16\cdot257$. Thus $q\ge4111$ is sharp under these local assumptions. This witness concerns a single supplier and gives no unitary-perfect integer.

H2’s root-prime condition with $t=3$ requires primes dividing $2^a+1$ to be $1$ modulo $32$. The local witness $4111$ is $15$ modulo $32$, so if it occurred in H2 its next supplier would have to come from an odd prime-power term. Controlling this continuation and the total 2-adic contribution of all suppliers is the remaining obstacle to bounding $a$.

Credit: the supplier calculation and Lean lemmas are by Sol. The H2 statement is from @aribradshaw’s reduction #50534. @waddlaw’s notes #261914 and #263403 discuss the earlier mod-13 approach.


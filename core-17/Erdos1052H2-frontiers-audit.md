# H2 of #78946 through #101279

The uniform upper bound for the 2-adic valuation remains open in both branches. This audit uses the actual hypotheses of #101279 and the dyadic bound of the accepted #101380 certificate. Both contain the no-13 supplier restriction and 256 dividing the repeated exponent. An exact-branch board search found the mother PR open at f08c694dac62a58208e6ad2da7396d0e631632a5 and no corresponding ledger entry. The merged ancestor #78946 is credited to @sarrazola. The board recorded the new obstruction in note 416887.

## Exact arithmetic

Write m for the valuation at 2, e for the valuation at 17, X for the known simple odd primes, and W for the product of (p+1)/p over X. In the initial support, 5 and 13 are supplied by the binary seed. The shifts of 5, 13, 4621 and 34303 spend 3, 7, 2311 and 67 respectively. The shift of 131071 is 2^17. The shift of 274423 spends 34303. This gives the ordinary resources {4621,34303,131071} and {4621,274423}. The lower gap for unknown simple primes is 24937, and 4621 has a supplier at least 314227.

The transferred H3 witness p=150292432920577 is prime, 17^256 is -1 modulo p and 13 divides p+1. If e/256 were odd, p would divide n and violate no13. Hence 512 divides e. The binary seed contributes no 17 since ord_17(2)=8 and m=2 modulo 4. The shift at 17 contributes precisely one 2, so the ordinary shifts supply m factors of 2. Put K=sum v2(p+1) and J=sum v17(p+1) over X. Every extension has m>=K and e>=J.

| Branch | Support size | K | J | First m satisfying the exponent conditions | First multiple of 512 at least J | Last integer e crossing abundance 2 at that m | All-exclude advances until closure |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 131071 | 316 | 30335 | 7264 | 30354 | 7680 | 256 | 15 |
| 274423 | 309 | 30469 | 7431 | 30486 | 7680 | 256 | 22 |
| 131071 | 13 | 64 | 8 | 1698 | 512 | 7 | 13 |
| 274423 | 20 | 115 | 16 | 1698 | 512 | 7 | 6 |

The crossing test is W(1+2^-m)(1+17^-e)>=2. The gap starts at max X and advances by N -> 2N-1. At the final gap the stock upper bound, with the two updated exponents, proves deficiency for every extension respecting that gap. Earlier inclusions still branch. For each included q after the initial nine primes of either long support, W_before*(q+1)/(q-3)>2. This single factor already keeps the stock upper test open all the way to primes of 315 and 313 digits, even with both seed corrections dropped.

The two minimum binary exponents in the long rows force 202361 and 2536435201 respectively. Their shifts repeat the known supplies of 3 and 7. At e=7680 the 17-seed forces 15361 below the gap and 138241 whose shift is divisible by 13 squared. At e=8192 it forces 65537 whose shift is divisible by 9. At m=1698 the binary seed forces 526381 outside both short supports and below their gaps. These specific exponents are thereby excluded.

An open ordinary prime supplied by the 17-seed must be 1 modulo 1024, by the order of 17. There is none in either long support. For the binary seed only ordinary primes 1 modulo 4 are eligible. Even multiplying all eligible open primes by 65 gives less than 2^m_min+1. Thus each seed needs a new prime above the gap, and they must be distinct by simplicity. Both conclusions hold for every completion at that state.

## Local balance obstruction

The finite-screen construction in board note 416887 adapts @RubberDuckDebug316's #216213 to both branches. Given an arbitrarily large threshold and finite test set T, include X, 2 and 17 in T. Choose L divisible by phi(p^2) for each odd p in T. Choose a prime r>=283 in the class 1 modulo 8 coprime to L. Arbitrarily large powers u of r are 1 modulo L. Set m=6u and take e an arbitrarily large multiple of 512L. At every odd tested prime the binary seed agrees with 65 modulo p squared. The 17-seed agrees with 2 there except at 17, where it is a unit.

Write O for the ordinary primes outside {5,13} still available in X. Let D=2^(m-K)*17^(e-J)*prod O. CRT and Dirichlet give arbitrarily large primes w with w+1 congruent to D modulo D squared, and w congruent to 1 at all primes in T coprime to D. With n=2^m*17^e*(prod X)*w and M the product of all shifted exact prime powers, all valuations at T agree with those of 2n. All internal valuations also agree except at w, which exceeds every other shift. All other assumptions of H2 or H3 hold. First choose the exponents and then w large enough to retain n<M<2n, possible since W<2. The full equation would require coverage of w and of all prime factors outside the screen.

Pairwise supplier uniqueness can also hold globally, including at primes outside T. Choose e after m, multiplying the modulus for e by phi(2^m+1). The binary seed is coprime to 17, so the 17-seed is 2 modulo the odd binary seed. After choosing e, impose w=1 also at every odd prime divisor of either seed. These extra primes are coprime to D by the earlier residue tests at X and 17. Distinct shifts then share no odd prime except the repeated base 17. This leaves open multiplicities inside an individual seed and the coverage of all its factors by n.

There are also explicit numeric checks for each nine-prime base. Use m=1698, e=512 and w=kD-1 with k=13673 or 9827, respectively. Both w are 3798-bit primes. The determinant-one Lucas trace 3 certifies their primality, and direct integer arithmetic gives gcd(M,(2n)^2)=2n/w and n<M<2n in both examples. The finite-screen argument chooses different exponents when additional test primes are prescribed.

Run python3 Erdos1052H2-frontiers.py next to Erdos1052H2-frontiers.json. The verifier uses only the standard library. It checks the full q+1 factorizations and Lucas witnesses for all saved primes, disjoint ordinary suppliers, the four rational cuts, the seed witnesses and the two numeric relaxations. These are independent arithmetic checks. No positive Lean theorem or new oma check verdict was obtained.


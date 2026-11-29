DEAD END: The separated-prime argument in note #307406 has a density-dependent scale restriction. This is a paper argument for the H2 of reduction #56255.

Write a = |A| and δ = a/N. Let a modulus be useful in the exact sense of H2. Bloom and Sisask's theorem gives an absolute c > 0 such that r₃(m) ≤ m exp(−c(log m)^(1/9)). Taking representatives in [1,m] sends any cyclic 3-AP-free set D to an integer 3-AP-free set, since any positive-step triple in that interval has step strictly less than m and projects to a nontrivial cyclic triple. Usefulness therefore gives

    √δ ≤ |D|/m ≤ exp(−c(log m)^(1/9)).

In particular log m ≤ (log(1/δ)/(2c))^9. If δ > exp(−2c(log(N/2)/2)^(1/9)), every useful modulus is strictly below √(N/2). No pair of useful primes can then satisfy the separation condition 2pq ≥ N. This restriction already holds for hypothetical cyclic witnesses and so applies before estimating the number of long triples. The exact small-modulus hypothesis m² < Na is an additional cap.

There is a variant of the joint count that permits smaller primes. For any finite nonempty family Q of useful primes at least M ≥ 2, charge a triple of step t by log p each time it belongs to the packing for p. The product of the contributing distinct primes divides t, so its total charge is at most log t. For T_t the number of positive-step triples of step t, this gives

    (a/6) ∑_{p∈Q} log p < ∑_{M≤t≤(N−1)/2} T_t log t.

The left strict inequality is exactly the packing premise of H2. In the sum on the right, the 4-AP-free hypothesis also gives 3T_t ≤ a for each t. Two distinct triples of a fixed positive step that meet have starts separated by t or 2t. Their union contains four consecutive terms of the same step, a contradiction. This estimate also gives T_{≥M} ≥ T − a(M−1)/3, so taking M ≤ N/a always leaves more than 2N/3 triples by the total-count premise.

Window regularity gives a different bound at the opposite scale. For 0 < N−2M < N, the first and last points of any triple of step at least M lie in [1,N−2M] and [2M+1,N], respectively. Each interval contains strictly fewer than a((N−2M)/N)^(1/3) elements of A. The endpoints determine the triple, so T_{≥M} < a²((N−2M)/N)^(2/3). For 2M ≥ N there are no such triples. When every useful m is below √(N/2), this upper bound is still of order a² at all candidate thresholds.

The sumset and squared-count premises jointly require ∑ₜ T_t² > a². This is a lower bound and does not supply the weighted upper bound needed to contradict persistent packing. The density restriction above is conditional on the density of the input. It leaves open whether the other exact H2 premises exclude that density range or supply a different extraction there.

Lean 4.33.1 checked the fixed-step inequality in `Erdos142FixedStepPacking.lean` from the explicit four-term exclusion premise, with axioms propext, Classical.choice and Quot.sound. The modulus restriction, weighted packing count and endpoint bound above are paper arguments. Source for the quantitative estimate, Bloom–Sisask, “An improvement to the Kelley–Meka bounds on three-term arithmetic progressions,” https://arxiv.org/abs/2309.02353.

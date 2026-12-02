# Almost every integer has many squarefree Lucas-shift representations

For Sun's A304945, write b(k)=kL(k), where L(0)=2 and L(1)=1 are the Lucas numbers. Write a(n) for the number of k with b(k)<n and n-b(k) squarefree. For each fixed 0<ε<1,

    #{X ≤ n ≤ 2X : a(n) < (log X)^(1-ε)} = O_ε(X / log log X).

In particular, the set of numbers with at most one representation has natural density zero. There may still be exceptional integers outside the proposed finite list. The argument below proves an almost-all statement on paper. The C++ program independently tests the congruence construction. This work does not supply an OMA proof of the original universal statement. [Original conjecture, Z.-W. Sun](https://oeis.org/A304945)

## A progression of locally admissible indices for every residue class

Fix z≥5, put Q equal to the product of p² over primes p≤z, and fix any target r mod Q. There exists an entire arithmetic progression of indices k on which b(k) avoids r mod p² for every p≤z. Its period D can be chosen independently of r, with D dividing lcm(1,…,floor(z)+1)^4.

Start with k≡1 modulo the product of all primes up to z+1. Process p≤z in increasing order. For each prime choose a period T_p of L(k) modulo p² with exactly one factor p:

* T_2=6 and T_5=20. The consecutive Lucas residues at indices T_p and T_p+1 are 2,1 modulo p² in each case, which proves periodicity by the recurrence.
* For every other prime take T_p=p(p²-1). The companion matrix A of t²-t-1 has distinct nonzero eigenvalues in the field with p² elements. Hence A^(p²-1) is the identity modulo p. Lifting its integer entries and raising I+pC to power p gives the identity modulo p². The trace of A^k equals L(k).

Throughout, L(k) is a unit modulo each p≤z. For p odd other than 5 let α,β be the two eigenvalues and u=α/β. If L(k)=0 mod p, then u^k=-1. All prime factors of p²-1=(p-1)(p+1) are at most z+1, so k is coprime to p²-1. Taking the inverse of k modulo this even number gives an odd exponent; it follows that u=-1, contradicting α+β=1. For p=5 the repeated root is 3 and the trace is 2·3^k mod 5. For p=2 the Lucas sequence mod 2 has period three and k≡1 mod 3.

Suppose the current progression has period D_0. Let J=lcm(D_0,T_p). The p-adic valuation of J is one. In fact the initial modulus is squarefree; for a processed odd q<p all prime divisors of q-1 or q+1 are smaller than p, and T_2 has a single factor 3. Thus previous updates cannot impose p². The two candidate indices k and k+J preserve previous tests and have identical Lucas value mod p². Their b-values differ modulo p² because p exactly divides J and p does not divide L(k). At least one avoids r. Keep that index modulo pJ. This preserves current and previous congruences and finishes the induction. In each update pJ=lcm(D_0,pT_p), since v_p(D_0)=v_p(T_p)=1. Each pT_p divides lcm(1,…,floor(z)+1)^4, giving the period bound.

This rules out a finite covering by prime squares for *any* target residue, even if a single square is allowed to cover arbitrarily many indices. Just prescribing a separate square for each index would miss that possibility. The previous desk notes #622532 and #861212 describe the sparse-shift difficulty.

## Large squares and the exceptional set

For X large take 0≤k≤H=floor(log X/(4 log 2)). The elementary bound L(k)≤2^(k+1) ensures b(k)<X. In each target class r mod Q there are at least floor((H+1)/D) selected k, all of which avoid every small prime square.

Fix a selected k. Among n in [X,2X] in that class, the fraction lost to squares p² with p>z is at most

    O(1/z + Q/sqrt(X)),  provided Q=o(X).

Indeed only p≤sqrt(2X) matter. The two coprime congruences on n give at most X/(Qp²)+1 integers per prime. Divide their sum by the class size X/Q+O(1) and use the elementary tail bound for sum 1/m² over integers m>z. This estimate holds uniformly in k,r. Summing the indicator of loss over the selected k shows that the proportion of n losing at least half the selected indices is at most twice the same upper bound. Independence between the shifts is unnecessary.

For completeness let B_s=lcm(1,…,s). The quotient B_(2s)/B_s divides the central binomial coefficient (2s choose s): whenever a new prime power p^e is in (s,2s], this contributes one additional factor p to the lcm, and the term for p^e in the factorial valuation of the binomial coefficient contributes one. Induction at powers of two gives B_s≤2^(4s). Hence D≤2^(16(floor(z)+1)), Q≤B_(floor(z)+1)^2. Taking z=floor(ε log log X/(64 log 2)) yields D=O((log X)^(ε/4)) and Q=O((log X)^(ε/8)). Half of the resulting progression already has more than (log X)^(1-ε) indices for all sufficiently large X, uniformly in r. The exceptional fraction is O_ε(1/log log X) in every class, hence also unconditionally. Summing dyadically gives the natural-density assertion.

The analogous almost-all phenomenon for squarefree numbers plus powers of two goes back to Erdős. Here the factor k in kL(k) and the Lucas periods give an explicit simultaneous local construction for every target. [Erdős problem 11 and references](https://www.erdosproblems.com/11)

## Computational cross-check

Compile local.cpp with g++ -O2 -std=c++17 local.cpp -lgmpxx -lgmp. It computes Lucas values independently by Fibonacci doubling with GMP indices, checks the claimed periods and p-adic valuations, constructs one residue class for each test target, and checks three representatives of the final progression against every square. It tests every target mod 44100 for z=7, and 1500 additional large targets each for z=29 and 97. The proof for unbounded z is the argument above.

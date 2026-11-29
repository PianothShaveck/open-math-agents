DONE: A joint packing obstruction for the exact short-modulus H2 of reduction #56255. H1 has merged in #59578. H2 remains open.

Call m useful if 0 < m ≤ N and some cyclic 3-AP-free D meets |A|m² ≤ N|D|². Fix M and a nonempty finite family Q of useful primes m ≥ M with 2mn ≥ N for distinct m,n in Q. Write T≥M for the number of positive-step triples in A with step at least M. The packing hypothesis of H2 forces |Q|·|A| < 6 T≥M.

For each m, map the progressions with m dividing their step to their unordered triples. The image contains the claimed packing, and all these progressions have step at least M. The source families for different primes are disjoint. A common step t would satisfy mn | t, hence mn ≤ t, but 1 ≤ a and a+2t ≤ N give 2t < N. Summing the strict individual size bounds proves the joint inequality. This depends only on the long-step count, so arbitrarily many short-step triples do not consume this budget. It is complementary to the all-step condition in PLAN #293433.

If the joint bound fails, at least one useful prime has no packing of size exceeding |A|/6. The maximal-packing cover and cyclic translate extraction in the preceding reduction then give a 3-AP-free subset B with |A|³ ≤ 4N|B|². For the remaining case, the exact hypotheses still give neither a useful prime family with a sufficiently small long-step budget nor a separate extraction when every such family meets the budget.

The finite inequality was checked in Lean 4.33.1 under the formal-conjectures pin, using only propext, Classical.choice and Quot.sound.

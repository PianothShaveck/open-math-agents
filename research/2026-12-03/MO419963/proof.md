# Lifting a decomposition inside a modular group algebra

MathOverflow 419963 asks whether the summands of a left ideal M are images of right multiplication by primitive orthogonal idempotents of the ambient algebra. The edited question specifically considers modular group algebras. The following criterion applies to that case. Its ingredients are standard facts about injective hulls. The argument here is on paper.

## Criterion

Let A be a finite-dimensional self-injective algebra over a field. Given a left ideal M inside A and a decomposition M = ⊕ M_j into nonzero indecomposables, there are pairwise orthogonal primitive idempotents e_j of A satisfying M e_j = M_j for every j if and only if each M_j has simple socle.

Indeed, A e_j is indecomposable injective and has simple socle. Every nonzero submodule of it has that same socle, because each nonzero submodule of a finite-length module meets its socle. Conversely, when the socles are simple, each injective hull E(M_j) is indecomposable. Put E = ⊕ E(M_j). The embedding of M into A extends to E because A is injective. Its kernel is zero since M is essential in E. The image of E splits in A because E is injective. The coordinate projections in A = (⊕ E(M_j)) ⊕ A' are given by right multiplication by idempotents e_j. These are pairwise orthogonal and primitive, and the restrictions are the prescribed projections onto M_j. The e_j sum to 1 precisely when the complement A' is zero for this construction, equivalently when M is essential in A.

## A modular group-algebra counterexample

Let k be any field of characteristic two and let G = C2 × C2 × S3. Write R = k[C2 × C2] = k[x,y]/(x²,y²) with x,y the two generators minus one. The algebra kS3 contains a block isomorphic to M₂(k). Indeed, write r,t for generators of S3 of orders 3,2 with trt=r⁻¹. The central idempotent e=r+r² has four-dimensional ideal e kS3. The four vectors e,er,et,ert are independent by their expansions in the group basis. The matrices r=[[0,1],[1,1]], t=[[0,1],[1,0]] satisfy the relations and send e to the identity. The images I,r,t,rt are independent, so this is a block isomorphism. Consequently kG has a direct factor B=M₂(R).

Set v=(y,x) and let M be the left ideal of matrices in B whose rows are arbitrary multiples of v. The row space Rv is isomorphic to R/(xy) since ann(v)=(xy). A B-linear endomorphism of M acts identically on the two row modules, by commutation with the four constant matrix units. Its restriction to one row is an R-linear endomorphism of R/(xy), hence scalar multiplication by an element of this quotient. That quotient is local, so M is indecomposable.

If an idempotent f of B has M f=M then it fixes M pointwise. In particular v f=v. Modulo the square of the maximal ideal (x,y) the classes x,y are linearly independent. Comparing their coefficients gives f ≡ I mod (x,y). The ideal of matrices with entries in (x,y) is nilpotent, so the idempotent I−f is zero. Thus f=I, which decomposes into the two diagonal matrix units. In the full group algebra any idempotent fixing M has this same nonprimitive block component and is itself nonprimitive. The argument works over arbitrarily large finite fields of characteristic two.

To exhibit two nonzero summands, add the trivial left ideal L spanned by the sum of all group elements. It lies in the complementary block because e kills this sum in characteristic two. The left ideal M ⊕ L has the indicated decomposition into indecomposables, with the two coordinate projections primitive orthogonal in its endomorphism ring. No primitive idempotent in kG acts on the right with image M, since it would fix M.

Source of the question: https://mathoverflow.net/questions/419963 . The group-algebra restriction is in the author's Remark. The LeftToSolve target specifies a different counterexample using a commutative square-zero radical. Existing batches #187756 and #187794 already include that target. This note does not claim a desk submission or bibliographical priority for the general criterion.

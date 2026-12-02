import Mathlib

namespace LucasSquareSieve
open Polynomial

/-- In a field, two hits of the same nonzero residue a at a nonzero separation d
give at most four possible starting residues under a fixed Lucas norm relation. -/
theorem four_starts {K : Type*} [Field K] (a d l c : K) (ha : a ≠ 0) (hd : d ≠ 0)
    (S : Finset K)
    (hits : ∀ x ∈ S, ∃ u v : K, x*u = a ∧ (x+d)*v = a ∧ v^2-l*v*u+u^2 = c) :
    S.card ≤ 4 := by
  let f : K[X] := C (a^2) * (X^2 - C l * X * (X+C d) + (X+C d)^2)
    - C c * X^2 * (X+C d)^2
  have f0 : f ≠ 0 := by
    intro eq
    have atZero := congrArg (Polynomial.eval (0 : K)) eq
    simpa [f, ha, hd] using atZero
  have deg : f.natDegree ≤ 4 := by
    dsimp [f]
    compute_degree
  apply (Polynomial.card_le_degree_of_subset_roots (p := f) ?_).trans deg
  intro x hx
  obtain ⟨u,v,hu,hv,hn⟩ := hits x hx
  apply (Polynomial.mem_roots f0).mpr
  change f.eval x = 0
  simp [f]
  calc
    a ^ 2 * (x ^ 2 - l * x * (x + d) + (x + d) ^ 2) - c * x ^ 2 * (x + d) ^ 2 =
        ((x+d)*v)^2*x^2 - l*(x*u)*((x+d)*v)*x*(x+d) + (x*u)^2*(x+d)^2
          - c*x^2*(x+d)^2 := by rw [hu,hv]; ring
    _ = (v^2-l*v*u+u^2-c)*x^2*(x+d)^2 := by ring
    _ = 0 := by rw [hn]; ring

#print axioms four_starts
end LucasSquareSieve

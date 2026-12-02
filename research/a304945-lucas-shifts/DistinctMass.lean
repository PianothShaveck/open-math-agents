import Mathlib

namespace LucasSquareSieve
open Finset

/-- Weighted count of ordered choices of distinct obstructions. -/
def distinctMass {ι : Type*} [DecidableEq ι] (w : ι → ℕ) (A : Finset ι) : ℕ → ℕ
  | 0 => 1
  | m+1 => ∑ i ∈ A, w i * distinctMass w (A.erase i) m

/-- If no obstruction costs more than B and removing m of them still
leaves weight T, then the m-th ordered distinct moment is at least T^m. -/
theorem distinct_lower {ι : Type*} [DecidableEq ι] (w : ι → ℕ) (A : Finset ι)
    (m B T : ℕ) (cap : ∀ i ∈ A, w i ≤ B)
    (mass : T + m*B ≤ ∑ i ∈ A, w i) : T^m ≤ distinctMass w A m := by
  induction m generalizing A with
  | zero => simp [distinctMass]
  | succ m ih =>
    rw [Nat.succ_mul] at mass
    have leave (i) (hi : i ∈ A) : T^m ≤ distinctMass w (A.erase i) m := by
      apply ih
      · intro j hj
        exact cap j (mem_of_mem_erase hj)
      · have rest := sum_erase_add A w hi
        have small := cap i hi
        omega
    calc
      T^(m+1) = T*T^m := by rw [pow_succ, Nat.mul_comm]
      _ ≤ (∑ i ∈ A, w i)*T^m := Nat.mul_le_mul_right _ (by omega)
      _ = ∑ i ∈ A, w i*T^m := Finset.sum_mul _ _ _
      _ ≤ distinctMass w A (m+1) := by
        exact sum_le_sum fun i hi => Nat.mul_le_mul_left _ (leave i hi)

#print axioms distinct_lower
end LucasSquareSieve

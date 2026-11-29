import Mathlib

namespace A323831Bridge

/-- The two window recurrences supply lower bounds along actual large transitions. -/
theorem block_descent {X H C : Type*}
    (x : ℕ → X) (len : X → ℕ) (head : X → H) (tail : X → C)
    (vh : ℕ → H → ℤ) (vc : ℕ → C → ℤ) (threshold t : ℕ)
    (a b : ℤ)
    (zeroH : ∀ u, threshold ≤ len u → vh 0 (head u) ≤ 0)
    (zeroC : ∀ u, threshold ≤ len u → vc 0 (tail u) ≤ 0)
    (minH : ∀ u, threshold ≤ len u → a ≤ vh t (head u))
    (minC : ∀ u, threshold ≤ len u → b ≤ vc t (tail u))
    (positive : 0 < a + b)
    (step : ∀ i, threshold ≤ len (x i) → threshold ≤ len (x (i + 1)) →
      ∃ h c : ℤ, (len (x (i + 1)) : ℤ) + h + c ≤ len (x i) ∧
        (∀ j < t, vh (j + 1) (head (x i)) ≤ h + vh j (head (x (i + 1)))) ∧
        (∀ j < t, vc (j + 1) (tail (x i)) ≤ c + vc j (tail (x (i + 1)))) ) :
    ∀ i, (∀ j ≤ t, threshold ≤ len (x (i + j))) →
      len (x (i + t)) < len (x i) := by
  have aux : ∀ k ≤ t, ∀ i, (∀ j ≤ k, threshold ≤ len (x (i + j))) →
      (len (x (i + k)) : ℤ) + vh k (head (x i)) + vc k (tail (x i)) ≤ len (x i) := by
    intro k
    induction k with
    | zero =>
      intro _ i large
      have h : threshold ≤ len (x i) := by simpa using large 0 (by omega)
      simpa using show (len (x i) : ℤ) + vh 0 (head (x i)) + vc 0 (tail (x i)) ≤ len (x i) by
        have := zeroH (x i) h
        have := zeroC (x i) h
        omega
    | succ k ih =>
      intro kt i large
      obtain ⟨h, c, size, hh, hc⟩ := step i (by simpa using large 0 (by omega))
        (large 1 (by omega))
      have suffix := ih (by omega) (i + 1) (fun j hj => by
        simpa [Nat.add_assoc, Nat.add_comm 1 j] using large (1 + j) (by omega))
      rw [show i + (k + 1) = (i + 1) + k by omega]
      have := hh k (by omega)
      have := hc k (by omega)
      omega
  intro i large
  have := aux t le_rfl i large
  have h : threshold ≤ len (x i) := by simpa using large 0 (by omega)
  have := minH (x i) h
  have := minC (x i) h
  omega

/-- An infinite sequence with strict descent on each entirely large block must
visit a small value. The same rule bounds its subsequent excursions. -/
theorem visit_and_bound (l : ℕ → ℕ) {t K : ℕ} (ht : 0 < t)
    (desc : ∀ i, (∀ j ≤ t, K ≤ l (i + j)) → l (i + t) < l i)
    (grow : ∀ i, l (i + 1) ≤ l i + 1) :
    (∃ i, l i < K) ∧ ∀ i, l i ≤ max (l 0) K + (t - 1) := by
  constructor
  · by_contra! large
    have aux : ∀ k, l (k * t) + k ≤ l 0 := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have h := desc (k * t) (fun j _ => large (k * t + j))
        rw [Nat.succ_mul]
        omega
    have := aux (l 0 + 1)
    omega
  · have interval : ∀ i j, l (i + j) ≤ l i + j := by
      intro i j
      induction j with
      | zero => simp
      | succ j ih =>
        have := grow (i + j)
        rw [Nat.add_succ, ← Nat.add_one (i + j)]
        omega
    intro i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      by_cases early : i < t
      · have h := interval 0 i
        simp only [Nat.zero_add] at h
        omega
      · let s := i - t
        have si : s + t = i := by dsimp [s]; omega
        by_cases large : ∀ j ≤ t, K ≤ l (s + j)
        · have d := desc s large
          rw [si] at d
          exact (Nat.le_of_lt d).trans (ih s (by omega))
        · push Not at large
          obtain ⟨j, hj, small⟩ := large
          have h := interval (s + j) (t - j)
          rw [show s + j + (t - j) = i by omega] at h
          omega

/-- A map whose next value is always a point of an ordinary orbit inherits
boundedness of every ordinary orbit. -/
theorem sampled_bounded {F J : ℕ → ℕ}
    (reach : ∀ x, ∃ k, F^[k] x = J x)
    (bounded : ∀ x, ∃ B, ∀ k, F^[k] x ≤ B) :
    ∀ x, ∃ B, ∀ i, J^[i] x ≤ B := by
  intro x
  obtain ⟨B, hb⟩ := bounded x
  refine ⟨B, fun i => ?_⟩
  have lift : ∃ k, F^[k] x = J^[i] x := by
    induction i with
    | zero => exact ⟨0, rfl⟩
    | succ i ih =>
      obtain ⟨k, hk⟩ := ih
      obtain ⟨j, hj⟩ := reach (J^[i] x)
      exact ⟨j + k, by rw [Function.iterate_add_apply, hk, hj, Function.iterate_succ_apply']⟩
  obtain ⟨k, hk⟩ := lift
  rw [← hk]
  exact hb k

end A323831Bridge

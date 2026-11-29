import Descent
import Tripartition
import OMAReductions.R_oeis_a323831_R1

namespace A323831Bridge

open OMA.S_oeis_a323831
open OMA.R_oeis_a323831_R1

def decimalLength (n : ℕ) := (Nat.digits 10 n).length

def fixedDigits (n : ℕ) : Prop := localPass (Nat.digits 10 n) = Nat.digits 10 n

theorem canonical_prefix (w : List ℕ) (digits : ∀ a ∈ w, a < 10) :
    Nat.digits 10 (Nat.ofDigits 10 w) <+: w := by
  induction w using List.reverseRecOn with
  | nil => simp
  | append_singleton w a ih =>
    by_cases ha : a = 0
    · subst a
      rw [Nat.ofDigits_append_zero]
      exact (ih (fun a h => digits a (List.mem_append_left _ h))).trans ⟨[0], rfl⟩
    · rw [Nat.digits_ofDigits 10 (by decide) _ digits (by simpa using ha)]

theorem T_fixedDigits (n : ℕ) : fixedDigits (T n) := by
  let w := Nat.digits 10 (2 * n)
  have same : localPass = OMA.S_oeis_a323831.pass := funext localPass_eq_pass
  have fixed : localPass (strip w) = strip w := by
    simpa only [strip, same] using localPass_iterate_stable w le_rfl
  apply fixed_prefix _ fixed
  exact canonical_prefix _ (fun _ h => Nat.digits_lt_base (by decide) (iter_pass_mem h))

private theorem ofDigits_sublist {u v : List ℕ} (h : u.Sublist v) :
    Nat.ofDigits 10 u ≤ Nat.ofDigits 10 v := by
  induction h with
  | slnil => exact le_rfl
  | cons a h ih => rw [Nat.ofDigits_cons]; omega
  | cons_cons a h ih => simp only [Nat.ofDigits_cons]; omega

theorem T_length_grows (n : ℕ) : decimalLength (T n) ≤ decimalLength n + 1 := by
  let w := Nat.digits 10 (2 * n)
  have hs : (strip w).Sublist w := by
    have hs (i : ℕ) : (OMA.S_oeis_a323831.pass^[i] w).Sublist w := by
      induction i with
      | zero => exact List.Sublist.refl _
      | succ i ih =>
        rw [Function.iterate_succ_apply', ← localPass_eq_pass]
        exact (scan_sublist none none _).trans ih
    exact hs _
  have hv : T n ≤ 2 * n := by
    have sub := ofDigits_sublist hs
    rw [Nat.ofDigits_digits] at sub
    exact sub
  unfold decimalLength
  apply (Nat.digits_length_le_iff (by decide : 1 < 10) _).mpr
  have hn := Nat.lt_base_pow_length_digits (m := n) (by decide : 1 < 10)
  rw [pow_succ]
  omega

open Classical in
private noncomputable def jump (n : ℕ) : ℕ :=
  if h : ∃ i : ℕ, i < 21 ∧ T (2 ^ i * n) ≠ 2 ^ (i + 1) * n then
    T (2 ^ (Nat.find h) * n) else 0

private theorem jump_reach (n : ℕ) : ∃ k, T^[k] n = jump n := by
  classical
  by_cases hn : n = 0
  · subst n
    exact ⟨0, by simp [jump, show T 0 = 0 by decide]⟩
  obtain ⟨i, hi⟩ := deletion_within_21 (Nat.pos_of_ne_zero hn)
  have hex : ∃ j : ℕ, j < 21 ∧ T (2 ^ j * n) ≠ 2 ^ (j + 1) * n :=
    ⟨i.val, i.isLt, ne_of_lt hi⟩
  let j := Nat.find hex
  have before (k : ℕ) (hk : k ≤ j) : T^[k] n = 2 ^ k * n := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih (by omega)]
      by_contra! bad
      apply Nat.find_min hex (show k < j by omega)
      exact ⟨lt_of_lt_of_le (show k < j by omega) (Nat.find_spec hex).1.le, bad⟩
  refine ⟨j + 1, ?_⟩
  rw [Function.iterate_succ_apply', before j le_rfl]
  simp [jump, hex, j]

theorem bounded_implies_H2 (bounded : ∀ n, ∃ B, ∀ i, T^[i] n ≤ B) : H2 := by
  unfold H2
  exact sampled_bounded jump_reach bounded

/-- The window inequalities, once established for actual one-step updates,
imply entry into the small interval and the exact boundedness premise of R1. -/
theorem window_certificate {Head Tail : Type*}
    (head : ℕ → Head) (tail : ℕ → Tail)
    (vh : ℕ → Head → ℤ) (vc : ℕ → Tail → ℤ) (t : ℕ) (ht : 0 < t)
    (a b : ℤ)
    (zeroH : ∀ n, 16 ≤ decimalLength n → vh 0 (head n) ≤ 0)
    (zeroC : ∀ n, 16 ≤ decimalLength n → vc 0 (tail n) ≤ 0)
    (minH : ∀ n, 16 ≤ decimalLength n → a ≤ vh t (head n))
    (minC : ∀ n, 16 ≤ decimalLength n → b ≤ vc t (tail n))
    (positive : 0 < a + b)
    (step : ∀ n, fixedDigits n → 16 ≤ decimalLength n → 16 ≤ decimalLength (T n) →
      ∃ h c : ℤ, (decimalLength (T n) : ℤ) + h + c ≤ decimalLength n ∧
        (∀ j < t, vh (j+1) (head n) ≤ h + vh j (head (T n))) ∧
        (∀ j < t, vc (j+1) (tail n) ≤ c + vc j (tail (T n)))) :
    (∀ n, ∃ k, T^[k] n < 10 ^ 15) ∧ H2 := by
  have excursion (n : ℕ) :
        (∃ i, decimalLength (T^[i] (T n)) < 16) ∧
        ∀ i, decimalLength (T^[i] (T n)) ≤ max (decimalLength (T n)) 16 + (t-1) := by
    let x (i : ℕ) := T^[i] (T n)
    have next (i : ℕ) : x (i+1) = T (x i) := Function.iterate_succ_apply' _ _ _
    have stable (i : ℕ) : fixedDigits (x i) := by
      cases i with
      | zero => exact T_fixedDigits _
      | succ i => rw [next]; exact T_fixedDigits _
    apply visit_and_bound (fun i => decimalLength (x i)) ht
    · apply block_descent x decimalLength head tail vh vc 16 t a b
        zeroH zeroC minH minC positive
      intro i hi hj
      rw [next] at hj ⊢
      exact step _ (stable i) hi hj
    · intro i
      rw [next]
      exact T_length_grows _
  constructor
  · intro n
    obtain ⟨i, hi⟩ := (excursion n).1
    refine ⟨i+1, ?_⟩
    rw [Function.iterate_succ_apply]
    apply (Nat.digits_length_le_iff (by decide : 1 < 10) _).mp
    exact Nat.le_of_lt_succ hi
  · unfold H2
    change ∀ n, ∃ B, ∀ i, jump^[i] n ≤ B
    apply sampled_bounded jump_reach
    intro n
    let L := max (decimalLength n) (max (decimalLength (T n)) 16 + (t-1))
    refine ⟨10^L, ?_⟩
    intro i
    apply Nat.le_of_lt
    apply (Nat.digits_length_le_iff (by decide : 1 < 10) _).mp
    cases i with
    | zero => exact le_max_left _ _
    | succ i =>
      rw [Function.iterate_succ_apply]
      exact ((excursion n).2 i).trans (le_max_right _ _)

/-- Convergence on the remaining finite interval suffices once every orbit
enters that interval. -/
theorem convergence_of_finite_interval
    (enters : ∀ n, ∃ k, T^[k] n < 10 ^ 15)
    (small : ∀ n < 10 ^ 15, ∃ k, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5) :
    ∀ n, ∃ k, T^[k] n = 0 ∨ T^[k] n = 1 ∨ T^[k] n = 5 := by
  intro n
  obtain ⟨i, hi⟩ := enters n
  obtain ⟨j, hj⟩ := small _ hi
  exact ⟨j + i, by simpa only [Function.iterate_add_apply] using hj⟩

end A323831Bridge

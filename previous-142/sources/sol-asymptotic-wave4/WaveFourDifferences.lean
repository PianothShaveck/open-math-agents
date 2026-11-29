module

public import WaveThreeOuter
public meta import Mathlib.Tactic.IntervalCases

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset
open scoped Classical

def diff {G : Type*} [Sub G] (r : ℕ) (a : ℕ → G) (j : ℕ) : G :=
  match r with
  | 0 => a j
  | r + 1 => diff r a (j+1) - diff r a j

def DegreeFree (r k : ℕ) (U : Finset ℕ) : Prop :=
  ∀ a : ℕ → ℕ, (∀ j < k, a j ∈ U) →
    (∀ j, j+r+1 < k → diff (r+1) (fun i => (a i : ℤ)) j = 0) →
    ∀ j < k, a j = a 0

lemma diff_second {R : Type*} [CommRing R] (a : ℕ → R) (j : ℕ) :
    diff 2 a j = second a j := by
  simp only [diff, second, show j+1+1 = j+2 by omega]
  ring

lemma diff_third {R : Type*} [CommRing R] (a : ℕ → R) (j : ℕ) :
    diff 3 a j = third a j := by
  change diff 2 a (j+1) - diff 2 a j = _
  rw [diff_second, diff_second]
  rfl

lemma diff_shift {G : Type*} [Sub G] (r j v : ℕ) (a : ℕ → G) :
    diff r (fun n => a (j+n)) v = diff r a (j+v) := by
  induction r generalizing v with
  | zero => rfl
  | succ r ih => simp only [diff, ih, Nat.add_assoc]

lemma diff_cast (r : ℕ) (a : ℕ → ℤ) (j : ℕ) :
    (↑(diff r a j) : ℝ) = diff r (fun i => (a i : ℝ)) j := by
  induction r generalizing j with
  | zero => rfl
  | succ r ih => simp only [diff, Int.cast_sub, ih]

lemma diff_sum {d : ℕ} (r : ℕ) (a : Fin d → ℕ → ℝ) (j : ℕ) :
    diff r (fun n => ∑ i, a i n) j = ∑ i, diff r (a i) j := by
  induction r generalizing j with
  | zero => rfl
  | succ r ih => simp only [diff, ih, sum_sub_distrib]

lemma diff_modOne (r : ℕ) {k : ℕ} {x y : ℕ → ℝ} {j : ℕ}
    (hj : j+r < k) (h : ∀ i < k, ModOne (x i) (y i)) :
    ModOne (diff r x j) (diff r y j) := by
  induction r generalizing j with
  | zero => exact h j (by omega)
  | succ r ih => exact (ih (by omega : j+1+r < k)).sub (ih (by omega : j+r < k))

lemma diff_offset (r j : ℕ) (a : ℕ → ℝ) (s c : ℝ) :
    diff (r+1) (fun i => s+c*a i) j = c*diff (r+1) a j := by
  induction r generalizing j with
  | zero => simp only [diff]; ring
  | succ r ih =>
    change diff (r+1) _ (j+1) - diff (r+1) _ j = _
    rw [ih, ih]
    change _ = c * (diff (r+1) a (j+1) - diff (r+1) a j)
    ring

lemma diff_band (r : ℕ) {x : ℕ → ℝ} {j : ℕ} {l w : ℝ}
    (h : ∀ i ≤ r+1, l ≤ x (j+i) ∧ x (j+i) < l+w) :
    -(2:ℝ)^r*w < diff (r+1) x j ∧ diff (r+1) x j < 2^r*w := by
  induction r generalizing j with
  | zero =>
    have h₀ := h 0 (by omega)
    have h₁ := h 1 (by omega)
    simp only [Nat.add_zero] at h₀
    simp only [diff, pow_zero, neg_mul, one_mul]
    constructor <;> linarith
  | succ r ih =>
    have a := ih (j := j) (fun i hi => h i (by omega))
    have b := ih (j := j+1) (fun i hi => by
      rw [show j+1+i = j+(i+1) by omega]
      exact h (i+1) (by omega))
    change _ < diff (r+1) x (j+1)-diff (r+1) x j ∧
      diff (r+1) x (j+1)-diff (r+1) x j < _
    rw [pow_succ]
    constructor <;> linarith only [a.1, a.2, b.1, b.2]

lemma diff_zero_of_first {G : Type*} [AddGroup G] {k : ℕ} (a : ℕ → G)
    (h : ∀ j, j+1 < k → diff 1 a j = 0) : ∀ j < k, a j = a 0 := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    intro hj
    exact (sub_eq_zero.mp (h j hj)).trans (ih (by omega))

lemma lower_diff_of_head {G : Type*} [AddGroup G] {r k : ℕ} {a : ℕ → G}
    (h : ∀ j, j+r+1 < k → diff (r+1) a j = 0) (h₀ : diff r a 0 = 0) :
    ∀ j, j+r < k → diff r a j = 0 := by
  intro j
  induction j with
  | zero => exact fun _ => h₀
  | succ j ih =>
    intro hj
    have H : diff r a (j+1) - diff r a j = 0 := h j (by omega)
    exact (sub_eq_zero.mp H).trans (ih (by omega))

lemma degreeFree_two {k : ℕ} {U : Finset ℕ} (h : DegreeFree 2 k U) (hk : 2 < k) :
    QuadFree k U := by
  intro a ha hq
  have h' := h a ha (fun j hj => by change diff 3 _ j = 0; rw [diff_third]; exact hq j hj)
  exact ⟨h' 1 (by omega), h' 2 hk⟩

end Erdos142WaveFour

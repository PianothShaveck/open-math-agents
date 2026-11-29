module

public import WaveFourDifferences

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset
open scoped Classical

lemma diff_square (r : ℕ) (hr : 1 ≤ r ∧ r ≤ 4) (z : ℕ → ℝ)
    (hz : ∀ j < r, diff (r+1) z j = 0) :
    diff (2*r) (fun j => (z j)^2) 0 = (Nat.choose (2*r) r : ℝ) * (diff r z 0)^2 := by
  obtain rfl | rfl | rfl | rfl : r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
  · have hleft : diff 2 (fun j => (z j)^2) 0 = (z 0)^2 - 2*(z 1)^2 + (z 2)^2 := by
      norm_num [diff]
      ring
    have hright : diff 1 z 0 = -z 0 + z 1 := by
      norm_num [diff]
      ring
    have h0 : z 2 = -(z 0 - 2*z 1) := by
      have H := hz 0 (by decide)
      norm_num [diff] at H
      linarith
    rw [hleft, hright, h0]
    norm_num [Nat.choose]
    ring
  · have hleft : diff 4 (fun j => (z j)^2) 0 = (z 0)^2 - 4*(z 1)^2 + 6*(z 2)^2 - 4*(z 3)^2 + (z 4)^2 := by
      norm_num [diff]
      ring
    have hright : diff 2 z 0 = z 0 - 2*z 1 + z 2 := by
      norm_num [diff]
      ring
    have h0 : z 3 = -(-z 0 + 3*z 1 - 3*z 2) := by
      have H := hz 0 (by decide)
      norm_num [diff] at H
      linarith
    have h1 : z 4 = -(-z 1 + 3*z 2 - 3*z 3) := by
      have H := hz 1 (by decide)
      norm_num [diff] at H
      linarith
    rw [hleft, hright, h1, h0]
    norm_num [Nat.choose]
    ring
  · have hleft : diff 6 (fun j => (z j)^2) 0 = (z 0)^2 - 6*(z 1)^2 + 15*(z 2)^2 - 20*(z 3)^2 + 15*(z 4)^2 - 6*(z 5)^2 + (z 6)^2 := by
      norm_num [diff]
      ring
    have hright : diff 3 z 0 = -z 0 + 3*z 1 - 3*z 2 + z 3 := by
      norm_num [diff]
      ring
    have h0 : z 4 = -(z 0 - 4*z 1 + 6*z 2 - 4*z 3) := by
      have H := hz 0 (by decide)
      norm_num [diff] at H
      linarith
    have h1 : z 5 = -(z 1 - 4*z 2 + 6*z 3 - 4*z 4) := by
      have H := hz 1 (by decide)
      norm_num [diff] at H
      linarith
    have h2 : z 6 = -(z 2 - 4*z 3 + 6*z 4 - 4*z 5) := by
      have H := hz 2 (by decide)
      norm_num [diff] at H
      linarith
    rw [hleft, hright, h2, h1, h0]
    norm_num [Nat.choose]
    ring
  · have hleft : diff 8 (fun j => (z j)^2) 0 = (z 0)^2 - 8*(z 1)^2 + 28*(z 2)^2 - 56*(z 3)^2 + 70*(z 4)^2 - 56*(z 5)^2 + 28*(z 6)^2 - 8*(z 7)^2 + (z 8)^2 := by
      norm_num [diff]
      ring
    have hright : diff 4 z 0 = z 0 - 4*z 1 + 6*z 2 - 4*z 3 + z 4 := by
      norm_num [diff]
      ring
    have h0 : z 5 = -(-z 0 + 5*z 1 - 10*z 2 + 10*z 3 - 5*z 4) := by
      have H := hz 0 (by decide)
      norm_num [diff] at H
      linarith
    have h1 : z 6 = -(-z 1 + 5*z 2 - 10*z 3 + 10*z 4 - 5*z 5) := by
      have H := hz 1 (by decide)
      norm_num [diff] at H
      linarith
    have h2 : z 7 = -(-z 2 + 5*z 3 - 10*z 4 + 10*z 5 - 5*z 6) := by
      have H := hz 2 (by decide)
      norm_num [diff] at H
      linarith
    have h3 : z 8 = -(-z 3 + 5*z 4 - 10*z 5 + 10*z 6 - 5*z 7) := by
      have H := hz 3 (by decide)
      norm_num [diff] at H
      linarith
    rw [hleft, hright, h3, h2, h1, h0]
    norm_num [Nat.choose]
    ring

lemma diff_int_bound (r : ℕ) {M k j : ℕ} (a : ℕ → ℕ)
    (h : ∀ i < k, a i ≤ M) (hj : j+r < k) :
    (diff r (fun i => (a i : ℤ)) j).natAbs ≤ 2^r*M := by
  induction r generalizing j with
  | zero => simpa only [diff, Int.natAbs_natCast, pow_zero, one_mul] using h j (by omega)
  | succ r ih =>
    have h₀ := ih (j := j) (by omega)
    have h₁ := ih (j := j+1) (by omega)
    have H := Int.natAbs_sub_le (diff r (fun i => (a i : ℤ)) (j+1))
      (diff r (fun i => (a i : ℤ)) j)
    rw [pow_succ, Nat.mul_assoc, Nat.two_mul, Nat.mul_add]
    exact H.trans (Nat.add_le_add h₁ h₀)

lemma no_wrap_diff {m d Q M : ℕ} {e : ℤ} {R : ℕ} (hQ : 0 < Q) (hM : R*Q*M < m^d)
    (he : e.natAbs ≤ R*M) (hdvd : (m : ℤ)^d ∣ (Q : ℤ)*e) : e = 0 := by
  by_contra hne
  have habs := Int.natAbs_dvd_natAbs.mpr hdvd
  rw [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at habs
  have huv := Nat.le_of_dvd (Nat.mul_pos hQ (Int.natAbs_pos.mpr hne)) habs
  have hle := Nat.mul_le_mul_left Q he
  rw [← Nat.mul_assoc, Nat.mul_comm Q R] at hle
  exact (not_lt_of_ge (huv.trans hle)) hM

lemma band_eliminate {r k M m d Q : ℕ} {x : Fin d → ℕ → ℝ} {a : ℕ → ℕ}
    {l w : ℝ} {s : Fin d → ℝ} (hr : 1 ≤ r ∧ r ≤ 4) (hk : 2*r < k)
    (hm : 0 < m) (hQ : 0 < Q) (hM : 2^r*Q*M < m^d)
    (ha : ∀ j < k, a j ≤ M)
    (hx : ∀ i, ∀ j, j+r+1 < k → diff (r+1) (x i) j = 0)
    (ht : ∀ i, ∀ j < k, ModOne (x i j) (s i + ((Q : ℝ)/(m : ℝ)^(i.val+1))*(a j : ℝ)))
    (he : ∀ j < k, l ≤ ∑ i, (x i j)^2 ∧ (∑ i, (x i j)^2) < l+w)
    (hw : (2 : ℝ)^(2*r-1)*w ≤ 1/(m : ℝ)^2) :
    diff r (fun j => (a j : ℤ)) 0 = 0 := by
  have hchoose : 1 ≤ Nat.choose (2*r) r := Nat.succ_le_of_lt (Nat.choose_pos (by omega))
  have hchooser : (1 : ℝ) ≤ Nat.choose (2*r) r := by exact_mod_cast hchoose
  have hsum : (∑ i, (Nat.choose (2*r) r : ℝ)*(diff r (x i) 0)^2) < 1/(m : ℝ)^2 := by
    have h := (diff_band (2*r-1) (j := 0) (x := fun j => ∑ i, (x i j)^2)
      (fun i hi => by simpa only [Nat.zero_add] using he i (by omega))).2
    rw [show 2*r-1+1=2*r by omega, diff_sum] at h
    have hh := sum_congr rfl fun i (_ : i ∈ (univ : Finset (Fin d))) =>
      diff_square r hr (x i) (fun j hj => hx i j (by omega))
    exact (hh.symm ▸ h).trans_le hw
  have hsmall (i : Fin d) : (diff r (x i) 0)^2 < 1/(m : ℝ)^2 := by
    have hi := (single_le_sum (fun n (_ : n ∈ (univ : Finset (Fin d))) =>
      mul_nonneg (Nat.cast_nonneg _) (sq_nonneg (diff r (x n) 0))) (mem_univ i)).trans_lt hsum
    exact lt_of_le_of_lt (le_mul_of_one_le_left (sq_nonneg _) hchooser) hi
  have hcong (i : Fin d) : ModOne (diff r (x i) 0)
      (((Q * diff r (fun j => (a j : ℤ)) 0 : ℤ) : ℝ)/(m : ℝ)^(i.val+1)) := by
    refine (diff_modOne r (show 0+r < k by omega) (ht i)).congr rfl ?_
    obtain ⟨s,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r ≠ 0)
    rw [diff_offset, Int.cast_mul, Int.cast_natCast, diff_cast, div_mul_eq_mul_div]
    simp only [Int.cast_natCast]
  exact no_wrap_diff hQ hM (diff_int_bound r a ha (by omega))
    (radix_dvd hm _ _ hcong hsmall)

lemma diff_res_lift {r k : ℕ} {a : ℕ → ℤ} {x : ℕ → ℝ} {s c w : ℝ}
    (hmod : ∀ j < k, ModOne (x j) (s+c*(a j : ℝ)))
    (hx : ∀ j < k, 0 ≤ x j ∧ x j < w)
    (hw : (2 : ℝ)^r*w ≤ 1)
    (ha : ∀ j, j+(r+1) < k → diff (r+1) a j = 0) :
    ∀ j, j+(r+1) < k → diff (r+1) x j = 0 := by
  intro j hj
  have hm := (diff_modOne (r+1) hj hmod).congr rfl (show
    diff (r+1) (fun i => s+c*(a i : ℝ)) j = 0 by
      rw [diff_offset, ← diff_cast, ha j hj, Int.cast_zero, mul_zero])
  apply modOne_zero_of_abs_lt_one hm
  have h := diff_band r (l := 0) (w := w) (j := j) (x := x)
    (fun i hi => by rw [zero_add]; exact hx (j+i) (by omega))
  rw [abs_lt]
  rw [neg_mul] at h
  exact ⟨lt_of_le_of_lt (neg_le_neg hw) h.1, h.2.trans_le hw⟩

end Erdos142WaveFour

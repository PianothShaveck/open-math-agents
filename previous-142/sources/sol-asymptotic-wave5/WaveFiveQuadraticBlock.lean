module

public import WaveFourInterval

@[expose] public section

namespace Erdos142WaveFive

open Erdos142WaveThree Erdos142WaveFour Finset

def quadraticCap (b : ℕ) : ℤ := if b = 0 ∨ b = 3 ∨ b = 7 then 256 else 191

def quadraticGrid : GridBlock :=
  sheetGrid 8 768 (by decide) (by decide) quadraticCap

theorem quadraticGrid_density : quadraticGrid.density = 1723/6144 := by
  change (↑((sheetGrid 8 768 (by decide) (by decide) quadraticCap).cells.card) : ℝ) / 6144 = _
  rw [sheet_card 8 768 (by decide) (by decide) quadraticCap (by
    intro b _
    by_cases h : b = 0 ∨ b = 3 ∨ b = 7 <;> simp [quadraticCap,h])]
  rw [show (∑ j ∈ range 8, (quadraticCap j).toNat) = 1723 by decide +kernel]
  norm_num

theorem quadraticGrid_residue_bound {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1)
    (h : quadraticGrid.Has x) :
    0 ≤ Int.fract (8*x) ∧ Int.fract (8*x) < 1/3 := by
  have h := (sheet_has 8 768 (by decide) (by decide) quadraticCap hx hx').1 h
  refine ⟨Int.fract_nonneg _, ?_⟩
  unfold quadraticCap at h
  split at h <;> norm_num at h <;> linarith

private def defect (neg : Bool) (j : ℕ) : ℤ :=
  if (j % 2 == 0) == neg then -1 else 1

private def offset (neg : Bool) (j : ℕ) : ℤ :=
  if (j % 2 == 0) == neg then 192 else 0

private def nextSheet (a b c : ℕ) (e : ℤ) : ℕ :=
  ((3*(c : ℤ)-3*(b : ℤ)+(a : ℤ)-e) % 8).toNat

private def sheets (neg : Bool) (a b c : ℕ) : ℕ → ℕ
  | 0 => a
  | 1 => b
  | 2 => c
  | j+3 => nextSheet (sheets neg a b c j) (sheets neg a b c (j+1))
      (sheets neg a b c (j+2)) (defect neg j)

private def rows : List (ℕ × ℕ × ℕ × ℤ) :=
  [(0,1,2,1), (1,2,3,1), (0,3,4,1), (1,4,5,1),
   (0,1,8,-1), (0,5,6,1), (0,7,8,1), (1,6,7,1)]

private def bound (neg : Bool) (b : ℕ → ℕ) (j : ℕ) (w : ℤ) : ℤ :=
  w * ((if w < 0 then quadraticCap (b j) else 0) - offset neg j)

private def binom2 (j : ℕ) : ℤ := (j*(j-1)/2 : ℕ)

private def cert (neg : Bool) (b : ℕ → ℕ) (row : ℕ × ℕ × ℕ × ℤ) : Bool :=
  let (i,j,k,s) := row
  let u := s*((k : ℤ)-j)
  let v := -s*((k : ℤ)-i)
  let w := s*((j : ℤ)-i)
  decide (|(u*binom2 i+v*binom2 j+w*binom2 k)| ≤
    4*(bound neg b i u+bound neg b j v+bound neg b k w))

set_option maxHeartbeats 6000000 in
private lemma all_certified (neg : Bool) (a : Fin 8) :
    (List.finRange 64).all (fun i =>
      rows.any (cert neg (sheets neg a.val (i.val/8) (i.val%8)))) = true := by
  cases neg <;> fin_cases a <;> decide +kernel

private lemma fit (y : ℕ → ℝ) (h : ∀ j < 6, diff 3 y j = 0) (j : ℕ) (hj : j < 9) :
    y j = y 0 + (j : ℝ)*(y 1-y 0) + (binom2 j : ℝ)*(y 2-2*y 1+y 0) := by
  have h₀ := h 0 (by decide)
  have h₁ := h 1 (by decide)
  have h₂ := h 2 (by decide)
  have h₃ := h 3 (by decide)
  have h₄ := h 4 (by decide)
  have h₅ := h 5 (by decide)
  norm_num [diff] at h₀ h₁ h₂ h₃ h₄ h₅
  interval_cases j <;> norm_num [binom2] <;> linarith

private lemma farkas (neg : Bool) (b : ℕ → ℕ) (z y : ℕ → ℝ)
    (hlo : ∀ j < 9, 0 ≤ z j)
    (hhi : ∀ j < 9, 768*z j < (quadraticCap (b j) : ℝ))
    (hy : ∀ j, y j = 768*z j - (offset neg j : ℝ))
    (hq : ∀ j < 6, diff 3 y j = 0)
    (row : ℕ × ℕ × ℕ × ℤ) (hrow : row ∈ rows) (hc : cert neg b row = true) :
    (1 : ℝ)/4 < |y 2-2*y 1+y 0| := by
  obtain ⟨i,j,k,s⟩ := row
  have hi : i < 9 := by simp [rows] at hrow; rcases hrow with h|h|h|h|h|h|h|h <;> simp_all
  have hj : j < 9 := by simp [rows] at hrow; rcases hrow with h|h|h|h|h|h|h|h <;> simp_all
  have hk : k < 9 := by simp [rows] at hrow; rcases hrow with h|h|h|h|h|h|h|h <;> simp_all
  let u : ℤ := s*((k : ℤ)-j)
  let v : ℤ := -s*((k : ℤ)-i)
  let w : ℤ := s*((j : ℤ)-i)
  have hn : u < 0 ∨ v < 0 := by
    simp [rows] at hrow
    rcases hrow with h|h|h|h|h|h|h|h <;> obtain ⟨rfl,rfl,rfl,rfl⟩ := h <;> norm_num [u,v]
  let S := bound neg b i u + bound neg b j v + bound neg b k w
  let m := u*binom2 i+v*binom2 j+w*binom2 k
  have hcert : |m| ≤ 4*S := of_decide_eq_true hc
  have hcert' : |(m : ℝ)| ≤ 4*(S : ℝ) := by exact_mod_cast hcert
  have hcoef (n : ℕ) (hn : n < 9) (a : ℤ) :
      (bound neg b n a : ℝ) ≤ (a : ℝ)*y n := by
    rw [hy, bound]
    push_cast
    by_cases h : a < 0
    · simp only [if_pos h]
      exact mul_le_mul_of_nonpos_left (by linarith [hhi n hn]) (by exact_mod_cast h.le)
    · simp only [if_neg h]
      exact mul_le_mul_of_nonneg_left (by linarith [hlo n hn]) (by exact_mod_cast le_of_not_gt h)
  have hstrict (n : ℕ) (hn : n < 9) (a : ℤ) (ha : a < 0) :
      (bound neg b n a : ℝ) < (a : ℝ)*y n := by
    rw [hy, bound, if_pos ha]
    push_cast
    exact mul_lt_mul_of_neg_left (by linarith [hhi n hn]) (by exact_mod_cast ha)
  have hsum : (S : ℝ) < (u : ℝ)*y i+(v : ℝ)*y j+(w : ℝ)*y k := by
    dsimp [S]
    push_cast
    rcases hn with h|h
    · linarith only [hstrict i hi u h, hcoef j hj v, hcoef k hk w]
    · linarith only [hcoef i hi u, hstrict j hj v h, hcoef k hk w]
  have hfit : (u : ℝ)*y i+(v : ℝ)*y j+(w : ℝ)*y k =
      (m : ℝ)*(y 2-2*y 1+y 0) := by
    rw [fit y hq i hi, fit y hq j hj, fit y hq k hk]
    dsimp [m,u,v,w]
    push_cast
    ring
  rw [hfit] at hsum
  by_contra! h
  have hc := mul_le_mul_of_nonneg_left h (abs_nonneg (m : ℝ))
  rw [← abs_mul] at hc
  linarith only [hcert', hsum, hc, le_abs_self ((m : ℝ)*(y 2-2*y 1+y 0))]

private lemma stencil_fit (neg : Bool) (z y : ℕ → ℝ)
    (hy : ∀ j, y j = 768*z j - (offset neg j : ℝ))
    (hq : ∀ j < 6, diff 3 y j = 0) :
    stencil true (fun j => (z j)^2) = 48*((y 2-2*y 1+y 0)/768)^2 := by
  have hz (j : ℕ) : z j = (y j + (offset neg j : ℝ))/768 := by linarith [hy j]
  simp only [stencil, if_true, hz 0, hz 1, hz 2, hz 3, hz 4, hz 5, hz 6, hz 7]
  rw [fit y hq 3 (by decide), fit y hq 4 (by decide), fit y hq 5 (by decide),
    fit y hq 6 (by decide), fit y hq 7 (by decide)]
  cases neg <;> norm_num [offset, binom2] <;> ring

private lemma stencil_lifted (z : ℕ → ℝ) (hq : ∀ j < 6, diff 3 z j = 0) :
    stencil true (fun j => (z j)^2) = 48*(diff 2 z 0)^2 := by
  simp only [stencil, if_true]
  rw [fit z hq 3 (by decide), fit z hq 4 (by decide), fit z hq 5 (by decide),
    fit z hq 6 (by decide), fit z hq 7 (by decide)]
  norm_num [binom2, diff]
  ring

private lemma alternating_gap (neg : Bool) (z : ℕ → ℝ) (b : ℕ → ℕ)
    (hb : ∀ j < 9, b j < 8) (hlo : ∀ j < 9, 0 ≤ z j)
    (hhi : ∀ j < 9, 768 * z j < (quadraticCap (b j) : ℝ))
    (hd : ∀ j < 6, diff 3 z j = (defect neg j : ℝ))
    (hr : ∀ j < 6, b (j+3) = nextSheet (b j) (b (j+1)) (b (j+2)) (defect neg j)) :
    (1 : ℝ)/196608 < stencil true (fun j => (z j)^2) := by
  let y (j : ℕ) : ℝ := 768*z j - (offset neg j : ℝ)
  have hq (j : ℕ) (hj : j < 6) : diff 3 y j = 0 := by
    have he := hd j hj
    interval_cases j <;> cases neg <;> norm_num [y, diff, offset, defect] at he ⊢ <;> linarith
  let B := sheets neg (b 0) (b 1) (b 2)
  have hB (j : ℕ) (hj : j < 9) : B j = b j := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      by_cases hj' : 3 ≤ j
      · obtain ⟨j,rfl⟩ : ∃ n : ℕ, j = n+3 := ⟨j-3, by omega⟩
        rw [hr j (by omega)]
        change nextSheet (B j) (B (j+1)) (B (j+2)) _ = _
        rw [ih j (by omega) (by omega), ih (j+1) (by omega) (by omega),
          ih (j+2) (by omega) (by omega)]
      · interval_cases j <;> rfl
  let a : Fin 8 := ⟨b 0, hb 0 (by decide)⟩
  have h₁ := hb 1 (by decide)
  have h₂ := hb 2 (by decide)
  let t : Fin 64 := ⟨8*b 1+b 2, by omega⟩
  have ht₁ : t.val/8 = b 1 := by dsimp [t]; omega
  have ht₂ : t.val%8 = b 2 := by dsimp [t]; omega
  have hc := List.all_eq_true.mp (all_certified neg a) t (List.mem_finRange t)
  simp only [ht₁,ht₂] at hc
  obtain ⟨row, hrow, hcert⟩ := List.any_eq_true.mp hc
  have hgap := farkas neg B z y hlo (fun j hj => by rw [hB j hj]; exact hhi j hj)
    (fun _ => rfl) hq row hrow hcert
  rw [stencil_fit neg z y (fun _ => rfl) hq, div_pow]
  have hsq : (1/4 : ℝ)^2 < (y 2-2*y 1+y 0)^2 := by
    rw [← sq_abs (y 2-2*y 1+y 0)]
    exact (sq_lt_sq₀ (by norm_num) (abs_nonneg _)).2 hgap
  nlinarith only [hsq]

private lemma alternating {e : ℕ → ℤ}
    (h : ∀ j < 6, -1 ≤ e j ∧ e j ≤ 1)
    (hpair : ∀ j < 5, -3 < 3*e j+e (j+1) ∧ 3*e j+e (j+1) < 3 ∧
      -3 < e j+3*e (j+1) ∧ e j+3*e (j+1) < 3) :
    (∀ j < 6, e j = 0) ∨ ∃ neg : Bool, ∀ j < 6, e j = defect neg j := by
  have hadj (j : ℕ) (hj : j < 5) : e (j+1) = -e j := by
    have h₀ := h j (by omega)
    have h₁ := h (j+1) (by omega)
    have h₂ := hpair j hj
    omega
  obtain h₀ | h₀ | h₀ : e 0 = 0 ∨ e 0 = 1 ∨ e 0 = -1 := by have := h 0 (by decide); omega
  · left
    intro j hj
    induction j with
    | zero => exact h₀
    | succ j ih => rw [hadj j (by omega), ih (by omega), neg_zero]
  · right
    refine ⟨false, fun j hj => ?_⟩
    induction j with
    | zero => exact h₀
    | succ j ih =>
      rw [hadj j (by omega), ih (by omega)]
      unfold defect
      have : (j+1)%2 = 1-j%2 := by omega
      rw [this]
      rcases (show j%2 = 0 ∨ j%2 = 1 by omega) with h|h <;> simp [h]
  · right
    refine ⟨true, fun j hj => ?_⟩
    induction j with
    | zero => exact h₀
    | succ j ih =>
      rw [hadj j (by omega), ih (by omega)]
      unfold defect
      have : (j+1)%2 = 1-j%2 := by omega
      rw [this]
      rcases (show j%2 = 0 ∨ j%2 = 1 by omega) with h|h <;> simp [h]

/-- Nine modular quadratic terms either lift to a real quadratic or have a positive
gap under the eight-term energy stencil. -/
theorem quadratic_nine_potential (x : ℕ → ℝ)
    (hx : ∀ j < 9, 0 ≤ x j ∧ x j < 1 ∧ quadraticGrid.Has (x j))
    (hq : ∀ j < 6, ModOne (diff 3 x j) 0) :
    let z := fun j => Int.fract (8*x j)
    1/196608 < stencil true (fun j => (z j)^2) ∨
      ((∀ j < 6, diff 3 z j = 0) ∧ stencil true (fun j => (z j)^2) = 48*(diff 2 z 0)^2) := by
  dsimp only
  let z (j : ℕ) := Int.fract (8*x j)
  let m (j : ℕ) := ⌊8*x j⌋
  let b (j : ℕ) := (m j % 8).toNat
  have hm (j : ℕ) : 8*x j = (m j : ℝ)+z j := by
    linarith [Int.fract_add_floor (8*x j)]
  have hb (j : ℕ) : b j < 8 := by dsimp [b]; omega
  have hcast (j : ℕ) : (b j : ℤ) = m j % 8 := by dsimp [b]; omega
  have hz (j : ℕ) (hj : j < 9) : 0 ≤ z j ∧ z j < 1/3 := by
    obtain ⟨h₀,h₁,h₂⟩ := hx j hj
    exact quadraticGrid_residue_bound h₀ h₁ h₂
  have hcap (j : ℕ) (hj : j < 9) : 768*z j < (quadraticCap (b j) : ℝ) := by
    obtain ⟨h₀,h₁,h₂⟩ := hx j hj
    exact (sheet_has 8 768 (by decide) (by decide) quadraticCap h₀ h₁).1 h₂
  have hd (j : ℕ) (hj : j < 6) : ∃ e : ℤ, diff 3 z j = (e : ℝ) ∧
      8 ∣ diff 3 m j + e := by
    obtain ⟨q,h₀⟩ := modOne_eq_int (hq j hj)
    refine ⟨8*q-diff 3 m j, ?_, ⟨q, by ring⟩⟩
    rw [Int.cast_sub, diff_cast, diff_third, diff_third]
    rw [diff_third] at h₀
    simp only [third, second] at h₀ ⊢
    push_cast
    linarith [hm j, hm (j+1), hm (j+2), hm (j+1+1), hm (j+1+2)]
  let e (j : ℕ) : ℤ := if hj : j < 6 then (hd j hj).choose else 0
  have he (j : ℕ) (hj : j < 6) : diff 3 z j = (e j : ℝ) ∧ 8 ∣ diff 3 m j+e j := by
    simpa only [e, dif_pos hj] using (hd j hj).choose_spec
  have he' (j : ℕ) (hj : j < 6) :
      z (j+3)-3*z (j+2)+3*z (j+1)-z j = (e j : ℝ) := by
    have h := (he j hj).1
    rw [diff_third] at h
    simp only [third, second, show j+1+1=j+2 by omega, show j+1+2=j+3 by omega] at h
    linarith
  have hbnd (j : ℕ) (hj : j < 6) : -1 ≤ e j ∧ e j ≤ 1 := by
    have hl : (-2 : ℝ) < e j := by
      linarith only [he' j hj, (hz j (by omega)).2, (hz (j+2) (by omega)).2,
        (hz (j+3) (by omega)).1, (hz (j+1) (by omega)).1]
    have hu : (e j : ℝ) < 2 := by
      linarith only [he' j hj, (hz j (by omega)).1, (hz (j+2) (by omega)).1,
        (hz (j+3) (by omega)).2, (hz (j+1) (by omega)).2]
    have hl' : (-2 : ℤ) < e j := by exact_mod_cast hl
    have hu' : e j < 2 := by exact_mod_cast hu
    omega
  have hpair (j : ℕ) (hj : j < 5) : -3 < 3*e j+e (j+1) ∧ 3*e j+e (j+1) < 3 ∧
      -3 < e j+3*e (j+1) ∧ e j+3*e (j+1) < 3 := by
    have h₀ := he' j (by omega)
    have h₁ := he' (j+1) (by omega)
    rw [show j+1+3=j+4 by omega, show j+1+2=j+3 by omega, show j+1+1=j+2 by omega] at h₁
    have b₀ := hz j (by omega)
    have b₁ := hz (j+1) (by omega)
    have b₂ := hz (j+2) (by omega)
    have b₃ := hz (j+3) (by omega)
    have b₄ := hz (j+4) (by omega)
    have hA : (-3 : ℝ) < 3*(e j : ℝ)+(e (j+1) : ℝ) := by linarith
    have hB : 3*(e j : ℝ)+(e (j+1) : ℝ) < 3 := by linarith
    have hC : (-3 : ℝ) < (e j : ℝ)+3*(e (j+1) : ℝ) := by linarith
    have hD : (e j : ℝ)+3*(e (j+1) : ℝ) < 3 := by linarith
    exact ⟨by exact_mod_cast hA, by exact_mod_cast hB, by exact_mod_cast hC, by exact_mod_cast hD⟩
  rcases alternating hbnd hpair with hl | ⟨neg,h⟩
  · have hd0 (j : ℕ) (hj : j < 6) : diff 3 z j = 0 := by rw [(he j hj).1, hl j hj, Int.cast_zero]
    exact Or.inr ⟨hd0,stencil_lifted z hd0⟩
  · left
    refine alternating_gap neg z b (fun j _ => hb j) (fun j hj => (hz j hj).1) hcap
      (fun j hj => by rw [(he j hj).1, h j hj]) ?_
    intro j hj
    obtain ⟨q,hq⟩ := (he j hj).2
    rw [diff_third] at hq
    simp only [third, second, show j+1+1=j+2 by omega, show j+1+2=j+3 by omega] at hq
    have c₀ := hcast j
    have c₁ := hcast (j+1)
    have c₂ := hcast (j+2)
    have c₃ := hcast (j+3)
    unfold nextSheet
    rw [← h j hj]
    omega

end Erdos142WaveFive

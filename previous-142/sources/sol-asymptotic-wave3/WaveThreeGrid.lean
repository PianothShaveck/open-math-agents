module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Algebra.Order.Floor.Semifield
public meta import Mathlib.Tactic.FieldSimp
public meta import Mathlib.Tactic.Linarith
public meta import Mathlib.Tactic.NormNum
public meta import Mathlib.Tactic.Ring

@[expose] public section

namespace Erdos142WaveThree

open Finset
open scoped BigOperators Classical

/-- Congruence in the additive real torus. -/
def ModOne (x y : ℝ) : Prop := ∃ n : ℤ, x = y + n

lemma ModOne.add {a b c d : ℝ} (h : ModOne a b) (h' : ModOne c d) :
    ModOne (a+c) (b+d) := by
  obtain ⟨n, rfl⟩ := h
  obtain ⟨m, rfl⟩ := h'
  exact ⟨n+m, by push_cast; ring⟩

lemma ModOne.sub {a b c d : ℝ} (h : ModOne a b) (h' : ModOne c d) :
    ModOne (a-c) (b-d) := by
  obtain ⟨n, rfl⟩ := h
  obtain ⟨m, rfl⟩ := h'
  exact ⟨n-m, by push_cast; ring⟩

lemma ModOne.mul (q : ℤ) {a b : ℝ} (h : ModOne a b) :
    ModOne ((q : ℝ)*a) ((q : ℝ)*b) := by
  obtain ⟨n, rfl⟩ := h
  exact ⟨q*n, by push_cast; ring⟩

lemma ModOne.fract {a b : ℝ} (h : ModOne a b) :
    ModOne (Int.fract a) b := by
  obtain ⟨n, hn⟩ := h
  exact ⟨n - ⌊a⌋, by push_cast; linarith [Int.fract_add_floor a]⟩

lemma modOne_zero_of_abs_lt_one {x : ℝ} (h : ModOne x 0) (hx : |x| < 1) : x = 0 := by
  obtain ⟨n, hn⟩ := h
  rw [zero_add] at hn
  rw [hn, abs_lt] at hx
  have hl : -1 < n := by exact_mod_cast hx.1
  have hu : n < 1 := by exact_mod_cast hx.2
  rw [hn, show n = 0 by omega, Int.cast_zero]

/-- A union of half-open cells of length `1/L` on the torus. -/
structure GridBlock where
  L : ℕ
  positive : 0 < L
  cells : Finset ℕ
  bounded : cells ⊆ range L

noncomputable def GridBlock.density (B : GridBlock) : ℝ := B.cells.card / (B.L : ℝ)

def GridBlock.Has (B : GridBlock) (x : ℝ) : Prop := ⌊(B.L : ℝ) * x⌋₊ ∈ B.cells

noncomputable def grid (L R : ℕ) (z : ZMod (L*R)) : ℝ :=
  z.val / ((L*R : ℕ) : ℝ)

lemma grid_mem (L R : ℕ) [NeZero (L*R)] (z : ZMod (L*R)) :
    0 ≤ grid L R z ∧ grid L R z < 1 := by
  have h := ZMod.val_lt z
  have hcast : (z.val : ℝ) < ((L*R : ℕ) : ℝ) := by exact_mod_cast h
  exact ⟨by unfold grid; positivity, by unfold grid; exact (div_lt_one ((Nat.cast_nonneg _).trans_lt hcast)).mpr hcast⟩

lemma grid_floor (L R : ℕ) (hL : 0 < L) (hR : 0 < R) (z : ZMod (L*R)) :
    ⌊(L : ℝ) * grid L R z⌋₊ = z.val / R := by
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  have he : (L : ℝ) * grid L R z = z.val / (R : ℝ) := by
    unfold grid
    push_cast
    field_simp
  rw [he]
  exact Nat.floor_div_eq_div _ _

lemma grid_count (B : GridBlock) (R : ℕ) (hR : 0 < R) [NeZero (B.L*R)] :
    ((univ : Finset (ZMod (B.L*R))).filter (fun z => B.Has (grid B.L R z))).card =
      B.cells.card * R := by
  classical
  have hL := B.positive
  conv_rhs => rw [← card_range R, ← card_product]
  apply card_bij (fun z _ => (z.val / R, z.val % R))
  · intro z hz
    simp only [mem_product, mem_range]
    exact ⟨by simpa only [GridBlock.Has, grid_floor _ _ hL hR] using (mem_filter.mp hz).2,
      Nat.mod_lt _ hR⟩
  · intro z _ w _ h
    have he : z.val = w.val := by
      have hq := congrArg Prod.fst h
      have hr := congrArg Prod.snd h
      dsimp at hq hr
      calc
        z.val = z.val % R + R * (z.val / R) := (Nat.mod_add_div _ _).symm
        _ = w.val := by rw [hq, hr, Nat.mod_add_div]
    exact ZMod.val_injective _ he
  · rintro ⟨a,b⟩ hab
    obtain ⟨ha,hb⟩ := mem_product.mp hab
    have ha' := mem_range.mp (B.bounded ha)
    have hb' := mem_range.mp hb
    have hlt : a*R+b < B.L*R := calc
      _ < (a+1)*R := by rw [Nat.add_mul, Nat.one_mul]; omega
      _ ≤ _ := Nat.mul_le_mul_right R (by omega)
    let z : ZMod (B.L*R) := (a*R+b : ℕ)
    have hz : z.val = a*R+b := ZMod.val_natCast_of_lt hlt
    have hq : z.val / R = a := by rw [hz, Nat.mul_comm a R, Nat.mul_add_div hR]; simp [Nat.div_eq_of_lt hb']
    have hr : z.val % R = b := by rw [hz]; simp [Nat.add_mod, Nat.mod_eq_of_lt hb']
    exact ⟨z, mem_filter.mpr ⟨mem_univ _, by simpa only [GridBlock.Has, grid_floor _ _ hL hR, hq]⟩,
      Prod.ext hq hr⟩

lemma choose_shift (B : GridBlock) (R : ℕ) (hR : 0 < R) [NeZero (B.L*R)]
    (f : ℕ → ZMod (B.L * R)) (S : Finset ℕ) :
    ∃ t : ZMod (B.L*R), B.cells.card * S.card ≤
      B.L * (S.filter fun a => B.Has (grid B.L R (t + f a))).card := by
  classical
  let keep (t : ZMod (B.L*R)) (a : ℕ) := if B.Has (grid B.L R (t + f a)) then (1 : ℕ) else 0
  have row (t : ZMod (B.L*R)) :
      (∑ a ∈ S, keep t a) = (S.filter fun a => B.Has (grid B.L R (t + f a))).card := by
    simp [keep]
  have col (a : ℕ) : ∑ t, keep t a = B.cells.card * R := by
    rw [← grid_count B R hR]
    let indicator (z : ZMod (B.L*R)) := if B.Has (grid B.L R z) then (1 : ℕ) else 0
    calc
      ∑ t, keep t a = ∑ t, indicator t := Equiv.sum_comp (Equiv.addRight (f a)) indicator
      _ = _ := by simp [indicator]
  have hsum : ∑ t, (S.filter fun a => B.Has (grid B.L R (t + f a))).card =
      S.card * (B.cells.card * R) := by
    simp only [← row]
    rw [Finset.sum_comm]
    simp [col]
  obtain ⟨t, _, ht⟩ := Finset.exists_le_of_sum_le
    (s := (univ : Finset (ZMod (B.L*R)))) (f := fun _ => B.cells.card * S.card)
    (g := fun t => B.L * (S.filter fun a => B.Has (grid B.L R (t + f a))).card)
    ⟨0, mem_univ _⟩ (by
      rw [← Finset.mul_sum _ _ B.L, hsum]
      simp only [sum_const, card_univ, ZMod.card, smul_eq_mul]
      simpa only [mul_assoc, mul_left_comm, mul_comm] using (le_refl (B.L * R * (B.cells.card * S.card))))
  exact ⟨t, ht⟩

lemma choose_coordinates (B : GridBlock) (R : ℕ) (hR : 0 < R) [NeZero (B.L*R)]
    {d : ℕ} (f : Fin d → ℕ → ZMod (B.L*R)) (S : Finset ℕ) :
    ∃ (T : Finset ℕ) (t : Fin d → ZMod (B.L*R)),
      T ⊆ S ∧ B.density ^ d * S.card ≤ (T.card : ℝ) ∧
      ∀ a ∈ T, ∀ i, B.Has (grid B.L R (t i + f i a)) := by
  classical
  have hL : (0 : ℝ) < B.L := by exact_mod_cast B.positive
  have hρ : 0 ≤ B.density := by unfold GridBlock.density; positivity
  induction d generalizing S with
  | zero => exact ⟨S, Fin.elim0, Subset.rfl, by simp, fun _ _ i => i.elim0⟩
  | succ d ih =>
    obtain ⟨t₀, ht₀⟩ := choose_shift B R hR (f 0) S
    let S₀ := S.filter fun a => B.Has (grid B.L R (t₀ + f 0 a))
    have hcard₀ : B.density * S.card ≤ (S₀.card : ℝ) := by
      unfold GridBlock.density
      rw [div_mul_eq_mul_div, div_le_iff₀ hL, mul_comm (S₀.card : ℝ)]
      exact_mod_cast ht₀
    obtain ⟨T, t, hsub, hcard, hall⟩ := ih (fun i => f i.succ) S₀
    refine ⟨T, Fin.cases t₀ t, hsub.trans (filter_subset _ _), ?_, ?_⟩
    · rw [pow_succ, mul_assoc]
      exact (mul_le_mul_of_nonneg_left hcard₀ (pow_nonneg hρ _)).trans hcard
    · intro a ha i
      refine Fin.cases ?_ (fun j => ?_) i
      · exact (mem_filter.mp (hsub ha)).2
      · exact hall a ha j

def radixCoeff (L m d : ℕ) (i : Fin d) : ℕ := L * m ^ (d - 1 - i.val)

noncomputable def radix (L m d : ℕ) (t : Fin d → ZMod (L*m^d))
    (a : ℕ) (i : Fin d) : ℝ :=
  grid L (m^d) (t i + (radixCoeff L m d i * a : ℕ))

lemma radix_modOne {L m d : ℕ} (hL : 0 < L) (hm : 0 < m)
    (t : Fin d → ZMod (L*m^d)) (a : ℕ) (i : Fin d) :
    ModOne (radix L m d t a i)
      (grid L (m^d) (t i) + (a : ℝ)/(m : ℝ)^(i.val+1)) := by
  have hLp : 0 < L*m^d := Nat.mul_pos hL (pow_pos hm d)
  let : NeZero (L*m^d) := ⟨hLp.ne'⟩
  let v := (t i).val + radixCoeff L m d i * a
  have hv : (t i + (radixCoeff L m d i * a : ℕ)).val = v % (L*m^d) := by
    rw [← ZMod.natCast_zmod_val (t i), ← Nat.cast_add, ZMod.val_natCast]
  refine ⟨-((v / (L*m^d) : ℕ) : ℤ), ?_⟩
  unfold radix grid
  rw [hv]
  have h := congrArg (fun b : ℕ => (b : ℝ)) (Nat.mod_add_div v (L*m^d))
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hLr : (0 : ℝ) < L := by exact_mod_cast hL
  have hp : (m : ℝ)^d = (m : ℝ)^(d-1-i.val) * (m : ℝ)^(i.val+1) := by
    rw [← pow_add, show d-1-i.val+(i.val+1)=d by omega]
  simp only [Int.cast_neg, Int.cast_natCast, Nat.cast_mul, Nat.cast_pow]
  have hv' : (v : ℝ) = (t i).val + L * (m : ℝ)^(d-1-i.val) * a := by
    unfold v radixCoeff
    push_cast
    rfl
  have hsplit : (↑(v % (L*m^d)) : ℝ) / (L * (m : ℝ)^d) =
      (v : ℝ) / (L * (m : ℝ)^d) - (↑(v / (L*m^d)) : ℝ) := by
    push_cast at h
    field_simp
    linarith only [h]
  rw [hsplit, hv', hp]
  field_simp
  ring

lemma radix_dvd {m d : ℕ} (hm : 0 < m) (v : Fin d → ℝ) (e : ℤ)
    (hcong : ∀ i, ModOne (v i) ((e : ℝ)/(m : ℝ)^(i.val+1)))
    (hsmall : ∀ i, (v i)^2 < 1/(m : ℝ)^2) : (m : ℤ)^d ∣ e := by
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  suffices h : ∀ j ≤ d, (m : ℤ)^j ∣ e by exact h d le_rfl
  intro j hj
  induction j with
  | zero => simp
  | succ j ih =>
    let i : Fin d := ⟨j, by omega⟩
    obtain ⟨b, hb⟩ := ih (by omega)
    obtain ⟨n, hn⟩ := hcong i
    have hb' : (e : ℝ) = (m : ℝ)^j * (b : ℝ) := by exact_mod_cast hb
    have he : v i * (m : ℝ) = ((b + (m : ℤ)*n : ℤ) : ℝ) := by
      change v i = _ / (m : ℝ)^(j+1) + _ at hn
      rw [hn, hb', pow_succ]
      push_cast
      field_simp
    have hs : (v i * (m : ℝ))^2 < 1 := by
      rw [mul_pow]
      exact (lt_div_iff₀ (by positivity)).mp (hsmall i)
    have hz : v i * (m : ℝ) = 0 := by
      apply modOne_zero_of_abs_lt_one ⟨b + (m : ℤ)*n, by rw [zero_add]; exact he⟩
      rw [abs_lt]
      constructor <;> nlinarith [sq_nonneg (v i * (m : ℝ) + 1), sq_nonneg (v i * (m : ℝ) - 1)]
    have hzero : b + (m : ℤ)*n = 0 := by exact_mod_cast he.symm.trans hz
    refine ⟨-n, ?_⟩
    rw [hb, pow_succ, mul_assoc, mul_neg]
    congr 1
    omega

end Erdos142WaveThree

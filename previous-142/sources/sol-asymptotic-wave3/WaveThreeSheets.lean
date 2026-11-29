module

public import WaveThreeTerminal
public import QuadraticSeven
public import QuadraticEight
public import QuadraticEightRefined
public meta import Mathlib.Tactic.IntervalCases

@[expose] public section

namespace Erdos142WaveThree

open Finset

/-- A cap in each of the equally spaced sheets of the dilation map. -/
def sheetGrid (Q D : ℕ) (hQ : 0 < Q) (hD : 0 < D) (cap : ℕ → ℤ) : GridBlock where
  L := Q*D
  positive := Nat.mul_pos hQ hD
  cells := (range (Q*D)).filter fun n => ((n%D : ℕ) : ℤ) < cap (n/D)
  bounded := filter_subset _ _

lemma sheet_card (Q D : ℕ) (hQ : 0 < Q) (hD : 0 < D) (cap : ℕ → ℤ)
    (hc : ∀ j < Q, (cap j).toNat ≤ D) :
    (sheetGrid Q D hQ hD cap).cells.card = ∑ j ∈ range Q, (cap j).toNat := by
  conv_rhs =>
    enter [2, j]
    rw [← card_range (cap j).toNat]
  rw [← card_sigma]
  apply card_bij (fun n _ => ⟨n/D,n%D⟩)
  · intro n hn
    change n ∈ (range (Q*D)).filter _ at hn
    obtain ⟨hl,hr⟩ := mem_filter.mp hn
    have hf := (Nat.div_lt_iff_lt_mul hD).2 (mem_range.mp hl)
    have hg : n%D < (cap (n/D)).toNat := by omega
    simpa only [mem_sigma, mem_range] using And.intro hf hg
  · intro n _ r _ h
    have hq := congrArg Sigma.fst h
    have hr := congrArg (fun x : Σ _ : ℕ, ℕ => x.snd) h
    dsimp only at hq hr
    calc
      n = n%D+D*(n/D) := (Nat.mod_add_div n D).symm
      _ = r := by rw [hq,hr,Nat.mod_add_div]
  · rintro ⟨j,b⟩ hb
    obtain ⟨hj,hb⟩ := mem_sigma.mp hb
    have hj' := mem_range.mp hj
    have hb' := mem_range.mp hb
    change b < (cap j).toNat at hb'
    have hblt : b < D := hb'.trans_le (hc j hj')
    let n := D*j+b
    have hq : n/D=j := by dsimp [n]; rw [Nat.mul_add_div hD, Nat.div_eq_of_lt hblt, add_zero]
    have hr : n%D=b := by simp [n, Nat.add_mod, Nat.mod_eq_of_lt hblt]
    have hn : n < Q*D := by
      apply (Nat.div_lt_iff_lt_mul hD).mp
      rwa [hq]
    refine ⟨n, mem_filter.mpr ⟨mem_range.mpr hn, ?_⟩, ?_⟩
    · rw [hq,hr]
      omega
    · simp [hq,hr]

lemma sheet_has (Q D : ℕ) (hQ : 0 < Q) (hD : 0 < D) (cap : ℕ → ℤ)
    {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1) :
    (sheetGrid Q D hQ hD cap).Has x ↔
      (D : ℝ)*Int.fract ((Q : ℝ)*x) < (cap ((⌊(Q : ℝ)*x⌋ % (Q : ℤ)).toNat) : ℝ) := by
  have hQ' : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hD' : (0 : ℝ) < D := by exact_mod_cast hD
  let s : ℝ := (Q : ℝ)*x
  let u := ⌊s⌋₊
  let y : ℝ := (D : ℝ)*Int.fract s
  let v := ⌊y⌋₊
  have hs : 0 ≤ s := mul_nonneg hQ'.le hx
  have hy : 0 ≤ y := mul_nonneg hD'.le (Int.fract_nonneg _)
  have hu : u < Q := (Nat.floor_lt hs).2 (by dsimp [s]; nlinarith)
  have hv : v < D := (Nat.floor_lt hy).2 (by dsimp [y]; nlinarith [Int.fract_lt_one s])
  have hsheet : (⌊s⌋ % (Q : ℤ)).toNat = u := by
    rw [← Int.natCast_floor_eq_floor hs, ← Int.natCast_emod, Nat.mod_eq_of_lt hu, Int.toNat_natCast]
  have hs' : s = u + Int.fract s := by
    rw [natCast_floor_eq_intCast_floor hs]
    linarith [Int.fract_add_floor s]
  have heq : ((Q*D : ℕ) : ℝ)*x = (D : ℝ)*u+y := by
    push_cast
    dsimp only [y]
    rw [← mul_add, ← hs']
    dsimp [s]
    ring
  have hv' := (Nat.floor_eq_iff hy).1 (show ⌊y⌋₊ = v from rfl)
  have hfloor : ⌊((Q*D : ℕ) : ℝ)*x⌋₊ = D*u+v := by
    apply (Nat.floor_eq_iff (mul_nonneg (Nat.cast_nonneg _) hx)).2
    rw [heq]
    push_cast
    constructor <;> linarith [hv'.1, hv'.2]
  have hquot : (D*u+v)/D = u := by rw [Nat.mul_add_div hD, Nat.div_eq_of_lt hv, add_zero]
  have hrem : (D*u+v)%D = v := by simp [Nat.add_mod, Nat.mod_eq_of_lt hv]
  have hbound : D*u+v < Q*D := calc
    _ < D*(u+1) := by rw [Nat.mul_add, mul_one]; omega
    _ ≤ Q*D := by rw [Nat.mul_comm Q D]; exact Nat.mul_le_mul_left _ (by omega)
  change ⌊((Q*D : ℕ) : ℝ)*x⌋₊ ∈ (range (Q*D)).filter _ ↔
    y < (cap ((⌊s⌋ % (Q : ℤ)).toNat) : ℝ)
  rw [hfloor, hsheet, mem_filter, mem_range, hquot, hrem, and_iff_right hbound]
  constructor
  · intro h
    have ht : ((v : ℝ) + 1) ≤ (cap u : ℝ) := by
      exact_mod_cast (show (v : ℤ)+1 ≤ cap u by omega)
    exact hv'.2.trans_le ht
  · intro h
    have ht : (v : ℝ) < (cap u : ℝ) := hv'.1.trans_lt h
    exact_mod_cast ht

def grid5 : GridBlock := sheetGrid 1 4 (by decide) (by decide) (fun _ => 1)
def grid7 : GridBlock := sheetGrid 4 144 (by decide) (by decide) (Erdos142QuadraticSeven.upper true)
def grid8 : GridBlock := sheetGrid 8 576 (by decide) (by decide) Erdos142QuadraticEight.upper

theorem grid5_density : grid5.density = 1/4 := by
  have h : grid5.cells.card = 1 := by decide +kernel
  change ((grid5.cells.card : ℝ) / 4) = _
  rw [h]
  norm_num

theorem grid7_density : grid7.density = 49/192 := by
  have h : grid7.cells.card = 147 := by
    unfold grid7
    rw [sheet_card]
    · decide +kernel
    · intro j hj
      unfold Erdos142QuadraticSeven.upper
      split
      · norm_num
      · split <;> norm_num
  change ((grid7.cells.card : ℝ) / 576) = _
  rw [h]
  norm_num

theorem grid8_density : grid8.density = 641/2304 := by
  have h : grid8.cells.card = 1282 := by
    unfold grid8
    rw [sheet_card]
    · decide +kernel
    · intro j hj
      interval_cases j <;> decide +kernel
  change ((grid8.cells.card : ℝ) / 4608) = _
  rw [h]
  norm_num

lemma grid5_has {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1) :
    grid5.Has x ↔ x < 1/4 := by
  rw [grid5, sheet_has _ _ _ _ _ hx hx']
  simp [Int.fract_eq_self.mpr ⟨hx,hx'⟩]
  constructor <;> intro h <;> linarith

lemma grid7_has {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1) :
    grid7.Has x ↔ Erdos142QuadraticSeven.QuadBlock49_192 x := by
  rw [grid7, sheet_has _ _ _ _ _ hx hx']
  constructor
  · intro h
    refine ⟨?_, h⟩
    change ((0 : ℤ) : ℝ) ≤ 144 * Int.fract (4*x)
    rw [Int.cast_zero]
    positivity
  · exact And.right

lemma grid8_has {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1) :
    grid8.Has x ↔ Erdos142QuadraticEight.QuadBlock641_2304 x := by
  exact sheet_has _ _ _ _ _ hx hx'

private lemma modOne_zero_of_band {x₀ x₁ x₂ : ℝ}
    (h₀ : 0 ≤ x₀ ∧ x₀ < 1/4) (h₁ : 0 ≤ x₁ ∧ x₁ < 1/4) (h₂ : 0 ≤ x₂ ∧ x₂ < 1/4)
    (hq : ModOne (x₂ - 2*x₁ + x₀) 0) : x₂ - 2*x₁ + x₀ = 0 :=
  modOne_zero_of_abs_lt_one hq (abs_lt.mpr ⟨by linarith [h₀.1,h₁.2,h₂.1],
    by linarith [h₀.2,h₁.1,h₂.2]⟩)

private lemma fourth_squared_of_quadratic (x : ℕ → ℝ)
    (h₀ : third x 0 = 0) (h₁ : third x 1 = 0) :
    stencil false (fun j => (x j)^2) = 6*(second x 0)^2 := by
  norm_num [third, second] at h₀ h₁
  simp only [stencil, Bool.false_eq_true, ↓reduceIte]
  rw [show x 4 = 3*x 3-3*x 2+x 1 by linarith, show x 3 = 3*x 2-3*x 1+x 0 by linarith]
  norm_num [second]
  ring

def terminalQuarter (k : ℕ) (hk : 5 ≤ k) : TerminalBlock k where
  B := grid5
  Q := 1
  positive := Nat.one_pos
  eight := false
  length := hk
  affine x₀ x₁ x₂ hx hp := by
    have bound (x : ℝ) (h : x ∈ ({x₀,x₁,x₂} : Set ℝ)) : 0 ≤ x ∧ x < 1/4 :=
      ⟨(hx x h).1, (grid5_has (hx x h).1 (hx x h).2.1).1 (hx x h).2.2⟩
    have h₀ := bound x₀ (by simp)
    have h₁ := bound x₁ (by simp)
    have h₂ := bound x₂ (by simp)
    simp only [Nat.cast_one, one_mul]
    rw [Int.fract_eq_self.mpr ⟨h₀.1, by linarith [h₀.2]⟩,
      Int.fract_eq_self.mpr ⟨h₁.1, by linarith [h₁.2]⟩,
      Int.fract_eq_self.mpr ⟨h₂.1, by linarith [h₂.2]⟩]
    exact modOne_zero_of_band h₀ h₁ h₂ hp
  quadratic x hx hq := by
    have bound (j : ℕ) (hj : j < k) : 0 ≤ x j ∧ x j < 1/4 :=
      ⟨(hx j hj).1, (grid5_has (hx j hj).1 (hx j hj).2.1).1 (hx j hj).2.2⟩
    have lifts (j : ℕ) (hj : j+3 < k) : third x j = 0 := by
      have hb₀ := bound j (by omega)
      have hb₁ := bound (j+1) (by omega)
      have hb₂ := bound (j+2) (by omega)
      have hb₃ := bound (j+3) hj
      apply modOne_zero_of_abs_lt_one (hq j hj)
      rw [abs_lt]
      simp only [third, second, show j+1+1=j+2 by omega, show j+1+2=j+3 by omega]
      exact ⟨by linarith [hb₀.2,hb₁.1,hb₂.2,hb₃.1],
        by linarith [hb₀.1,hb₁.2,hb₂.1,hb₃.2]⟩
    right
    simp only [Nat.cast_one, one_mul]
    have hfr (j : ℕ) (hj : j < k) : Int.fract (x j) = x j :=
      Int.fract_eq_self.mpr ⟨(hx j hj).1,(hx j hj).2.1⟩
    have hsecond : second (fun j => Int.fract (x j)) 0 = second x 0 := by
      norm_num [second, hfr 0 (by omega), hfr 1 (by omega), hfr 2 (by omega)]
    have hstencil : stencil false (fun j => (Int.fract (x j))^2) = stencil false (fun j => (x j)^2) := by
      simp only [stencil, Bool.false_eq_true, ↓reduceIte, hfr 0 (by omega), hfr 1 (by omega),
        hfr 2 (by omega), hfr 3 (by omega), hfr 4 (by omega)]
    rw [hsecond,hstencil,fourth_squared_of_quadratic x (lifts 0 (by omega)) (lifts 1 (by omega))]
    nlinarith [sq_nonneg (second x 0)]

private lemma third_expand (x : ℕ → ℝ) (j : ℕ) :
    third x j = x (j+3) - 3*x (j+2) + 3*x (j+1) - x j := by
  rw [third, second, second, show j+1+1=j+2 by omega, show j+1+2=j+3 by omega]
  ring

def terminalSeven : TerminalBlock 7 where
  B := grid7
  Q := 4
  positive := by decide
  eight := false
  length := by decide
  affine x₀ x₁ x₂ hx hp := by
    have h (x : ℝ) (hx' : x ∈ ({x₀,x₁,x₂} : Set ℝ)) :
        Erdos142QuadraticSeven.QuadBlock49_192 x :=
      (grid7_has (hx x hx').1 (hx x hx').2.1).1 (hx x hx').2.2
    exact Erdos142QuadraticSeven.affine_lift_three true x₀ x₁ x₂
      (h _ (by simp)) (h _ (by simp)) (h _ (by simp)) (modOne_eq_int hp)
  quadratic x hx hq := by
    let xf (j : Fin 7) := x j.val
    have h (j : Fin 7) : Erdos142QuadraticSeven.QuadBlock49_192 (xf j) :=
      (grid7_has (hx _ j.isLt).1 (hx _ j.isLt).2.1).1 (hx _ j.isLt).2.2
    have hdiff : Erdos142QuadraticSeven.IsQuadModOne7 xf := by
      intro j
      simpa only [Erdos142QuadraticSeven.third, xf, third_expand] using
        modOne_eq_int (hq j.val (by have := j.isLt; omega))
    rcases Erdos142QuadraticSeven.quadratic_seven_potential true xf h hdiff with hg | ⟨_,he⟩
    · left
      change (1/2 : ℝ) ≤ stencil false (fun j => (Int.fract (4*x j))^2) at hg
      exact (by norm_num [smallGap] : smallGap ≤ 1/2).trans hg
    · right
      change stencil false (fun j => (Int.fract (4*x j))^2) =
        6*(second (fun j => Int.fract (4*x j)) 0)^2 at he
      change (second (fun j => Int.fract (4*x j)) 0)^2 ≤
        stencil false (fun j => (Int.fract (4*x j))^2)
      rw [he]
      nlinarith [sq_nonneg (second (fun j => Int.fract (4*x j)) 0)]

def grid8Refined : GridBlock := sheetGrid 8 768 (by decide) (by decide) Erdos142QuadraticEightRefined.upper

theorem grid8Refined_density : grid8Refined.density = 1711/6144 := by
  have h : grid8Refined.cells.card = 1711 := by
    unfold grid8Refined
    rw [sheet_card]
    · decide +kernel
    · intro j hj
      interval_cases j <;> decide +kernel
  change ((grid8Refined.cells.card : ℝ) / 6144) = _
  rw [h]
  norm_num

lemma grid8Refined_has {x : ℝ} (hx : 0 ≤ x) (hx' : x < 1) :
    grid8Refined.Has x ↔ Erdos142QuadraticEightRefined.QuadBlock1711_6144 x :=
  sheet_has _ _ _ _ _ hx hx'

def terminalEight : TerminalBlock 8 where
  B := grid8
  Q := 8
  positive := by decide
  eight := true
  length := by decide
  affine x₀ x₁ x₂ hx hp := by
    have h (x : ℝ) (hx' : x ∈ ({x₀,x₁,x₂} : Set ℝ)) :
        Erdos142QuadraticEight.QuadBlock641_2304 x :=
      (grid8_has (hx x hx').1 (hx x hx').2.1).1 (hx x hx').2.2
    exact Erdos142QuadraticEight.affine_lift_three x₀ x₁ x₂
      (h _ (by simp)) (h _ (by simp)) (h _ (by simp)) (modOne_eq_int hp)
  quadratic x hx hq := by
    let xf (j : Fin 8) := x j.val
    have h (j : Fin 8) : Erdos142QuadraticEight.QuadBlock641_2304 (xf j) :=
      (grid8_has (hx _ j.isLt).1 (hx _ j.isLt).2.1).1 (hx _ j.isLt).2.2
    have hdiff : Erdos142QuadraticEight.IsQuadModOne8 xf := by
      intro j
      simpa only [Erdos142QuadraticEight.third, xf, third_expand] using
        modOne_eq_int (hq j.val (by have := j.isLt; omega))
    rcases Erdos142QuadraticEight.quadratic_eight_potential xf h hdiff with hg | ⟨_,he⟩
    · left
      have hh : smallGap ≤ (1/388800 : ℝ) := by norm_num [smallGap]
      change (1/388800 : ℝ) < stencil true (fun j => (Int.fract (8*x j))^2) at hg
      exact hh.trans hg.le
    · right
      change stencil true (fun j => (Int.fract (8*x j))^2) =
        48*(second (fun j => Int.fract (8*x j)) 0)^2 at he
      change (second (fun j => Int.fract (8*x j)) 0)^2 ≤
        stencil true (fun j => (Int.fract (8*x j))^2)
      rw [he]
      nlinarith [sq_nonneg (second (fun j => Int.fract (8*x j)) 0)]

def terminalEightRefined : TerminalBlock 8 where
  B := grid8Refined
  Q := 8
  positive := by decide
  eight := true
  length := by decide
  affine x₀ x₁ x₂ hx hp := by
    have h (x : ℝ) (hx' : x ∈ ({x₀,x₁,x₂} : Set ℝ)) :
        Erdos142QuadraticEightRefined.QuadBlock1711_6144 x :=
      (grid8Refined_has (hx x hx').1 (hx x hx').2.1).1 (hx x hx').2.2
    exact Erdos142QuadraticEightRefined.affine_lift_three x₀ x₁ x₂
      (h _ (by simp)) (h _ (by simp)) (h _ (by simp)) (modOne_eq_int hp)
  quadratic x hx hq := by
    let xf (j : Fin 8) := x j.val
    have h (j : Fin 8) : Erdos142QuadraticEightRefined.QuadBlock1711_6144 (xf j) :=
      (grid8Refined_has (hx _ j.isLt).1 (hx _ j.isLt).2.1).1 (hx _ j.isLt).2.2
    have hdiff : Erdos142QuadraticEightRefined.IsQuadModOne8 xf := by
      intro j
      simpa only [Erdos142QuadraticEightRefined.third, xf, third_expand] using
        modOne_eq_int (hq j.val (by have := j.isLt; omega))
    rcases Erdos142QuadraticEightRefined.quadratic_eight_potential xf h hdiff with hg | ⟨_,he⟩
    · left
      change smallGap < stencil true (fun j => (Int.fract (8*x j))^2) at hg
      exact hg.le
    · right
      change stencil true (fun j => (Int.fract (8*x j))^2) =
        48*(second (fun j => Int.fract (8*x j)) 0)^2 at he
      change (second (fun j => Int.fract (8*x j)) 0)^2 ≤
        stencil true (fun j => (Int.fract (8*x j))^2)
      rw [he]
      nlinarith [sq_nonneg (second (fun j => Int.fract (8*x j)) 0)]

end Erdos142WaveThree

module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FunProp

/-! Slice widths of the untrimmed @CubeJerry / @eoin-or rational profile. -/
@[expose] public section
namespace Erdos142WaveSix

noncomputable section
def leftWidth (s : ℝ) := 69/56*s
def rightWidth (s : ℝ) := min (3/28+25/28*s) (1-leftWidth s)
def upperU (t : ℝ) := 1-69/28*t
def upperP (t : ℝ) := min (upperU t) (3/28+25/14*t)
def upperV (t : ℝ) := min (11/14-25/14*t) (25/56+19/56*t)
def upperM (t : ℝ) := min (upperV t) (13/56+69/28*t)

theorem lower_lower_constraints (x z : ℝ) :
    let t := (x+z)/2
    leftWidth x+leftWidth z+max (upperP t) (upperU t) ≤ 1 ∧
    rightWidth x+rightWidth z+max (upperV t) (upperM t) ≤ 1 := by
  dsimp [leftWidth, rightWidth, upperP, upperU, upperM, upperV]
  constructor <;> grind

theorem lower_upper_constraints (x z : ℝ) :
    let t := 1/4+(x+z)/2
    upperP z+2*rightWidth x+2*max (upperV t) (upperM t) ≤ 1 ∧
    upperM z+2*leftWidth x+2*max (upperP t) (upperU t) ≤ 1 := by
  dsimp [leftWidth, rightWidth, upperP, upperU, upperM, upperV]
  constructor <;> grind

theorem signed_caps (t : ℝ) (hl : 0 ≤ t) (hr : t < 50/119) :
    -1 ≤ upperP t ∧ upperP t ≤ 1 ∧ -1 ≤ upperU t ∧ upperU t ≤ 1 ∧
    0 ≤ upperV t ∧ upperV t ≤ 1 ∧ 0 ≤ upperM t ∧ upperM t ≤ 1 ∧
    0 < upperP t+upperV t ∧ 0 < upperM t+upperU t ∧
    upperP t+upperU t+2*max (upperV t) (upperM t) ≤ 2 := by
  dsimp [upperP,upperU,upperM,upperV]
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals try simp only [min_def,max_def]
  all_goals first | linarith | split_ifs <;> linarith

theorem signed_continuation (t : ℝ) (hl : 28/69 < t) (_hr : t < 50/119) :
    upperP t=upperU t ∧ upperU t < 0 ∧ upperM t=upperV t ∧
    upperP t+upperV t=17/4*(50/119-t) := by
  dsimp [upperP,upperU,upperM,upperV]
  grind

def lowerSlice (s : ℝ) := (leftWidth s+rightWidth s)/2
def upperSlice (t : ℝ) := (upperP t+upperU t+upperV t+upperM t)/4

private lemma integrate_piece (f : ℝ → ℝ) (a b v m : ℝ) (hab : a ≤ b)
    (h : ∀ x, a ≤ x → x ≤ b → f x = v+m*x) :
    (∫ x in a..b, f x) = (b-a)*v+m*((b^2-a^2)/2) := by
  have eq := intervalIntegral.integral_congr (μ := MeasureTheory.volume)
    (f := f) (g := fun x => v+m*x) (a := a) (b := b) (by
      rw [Set.uIcc_of_le hab]
      exact fun x hx => h x hx.1 hx.2)
  rw [eq,intervalIntegral.integral_add (f := fun _ => v) (g := fun x => m*x) (continuous_const.intervalIntegrable a b)
    ((continuous_const.mul continuous_id).intervalIntegrable a b),intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, integral_id, smul_eq_mul]

/-- Exact area before inserting positive height gaps. -/
theorem continuous_area :
    (∫ x in (0:ℝ)..1/2, lowerSlice x)+(∫ x in (0:ℝ)..50/119, upperSlice x)=579/1904 := by
  have lc : Continuous lowerSlice := by unfold lowerSlice rightWidth leftWidth; fun_prop
  have uc : Continuous upperSlice := by unfold upperSlice upperP upperM upperV upperU; fun_prop
  let split (f : ℝ → ℝ) (hf : Continuous f) (a b c : ℝ) :=
    (intervalIntegral.integral_add_adjacent_intervals (μ := MeasureTheory.volume) (hf.intervalIntegrable a b)
      (hf.intervalIntegrable b c)).symm
  rw [split _ lc 0 (50/119) (1/2), split _ uc 0 (12/119) (50/119),
    split _ uc (12/119) (19/119) (50/119), split _ uc (19/119) (25/119) (50/119)]

  rw [integrate_piece lowerSlice (0) (50/119) (3/56) (17/16) (by norm_num) (by
    intro x hx hy
    unfold lowerSlice rightWidth leftWidth
    grind)]
  rw [integrate_piece lowerSlice (50/119) (1/2) (1/2) (0) (by norm_num) (by
    intro x hx hy
    unfold lowerSlice rightWidth leftWidth
    grind)]
  rw [integrate_piece upperSlice (0) (12/119) (25/56) (17/32) (by norm_num) (by
    intro x hx hy
    unfold upperSlice upperP upperM upperV upperU
    grind)]
  rw [integrate_piece upperSlice (12/119) (19/119) (1/2) (0) (by norm_num) (by
    intro x hx hy
    unfold upperSlice upperP upperM upperV upperU
    grind)]
  rw [integrate_piece upperSlice (19/119) (25/119) (75/112) (-17/16) (by norm_num) (by
    intro x hx hy
    unfold upperSlice upperP upperM upperV upperU
    grind)]
  rw [integrate_piece upperSlice (25/119) (50/119) (25/28) (-17/8) (by norm_num) (by
    intro x hx hy
    unfold upperSlice upperP upperM upperV upperU
    grind)]
  norm_num

/-- An untrimmed upper slice, using its folded angular coordinate. -/
def continuousUpperMem (t a u : ℝ) : Prop :=
  0 < t ∧ t < 50/119 ∧
    ((-(1+upperV t)/4 < u ∧ u < (upperP t-1)/4 ∧ a=u+1/2) ∨
     (-(1+upperM t)/4 < u ∧ u < (upperU t-1)/4 ∧ a=u))

/-- Without trimming, the specified height-dominated folded-square potential
fails even on ordinary real midpoints, for every fixed finite height coefficient. -/
theorem untrimmed_potential_counterexample (C : ℝ) (hC : 0 ≤ C) :
    ∃ tx ty tz ax ay az ux uy uz : ℝ,
      continuousUpperMem tx ax ux ∧ continuousUpperMem ty ay uy ∧
      continuousUpperMem tz az uz ∧ tx+tz=2*ty ∧ ax+az=2*ay ∧
      C*(1/2+tx)^2+4*ux^2+(C*(1/2+tz)^2+4*uz^2) <
        2*(C*(1/2+ty)^2+4*uy^2) := by
  let e : ℝ := 1/(1000*(C+1))
  have ep : 0 < e := by dsimp [e]; positivity
  have ee : e*(C+1) = 1/1000 := by dsimp [e]; field_simp
  have eh : e ≤ 1/1000 := by nlinarith only [ee,mul_nonneg ep.le hC]
  let t : ℝ := 1/16
  let x : ℝ := (3/28+25/14*(t+e)-1)/4-e/4
  let z : ℝ := (-69/28*(t-e))/4-e/4
  let y : ℝ := (x+z)/2-1/4
  refine ⟨t+e,t,t-e,x+1/2,y+1/2,z,x,y,z,?_,?_,?_,by ring,?_,?_⟩
  · refine ⟨by dsimp [t]; linarith,by dsimp [t]; linarith,Or.inl ⟨?_,?_,rfl⟩⟩ <;>
      dsimp [x,t,upperV,upperP,upperU] <;> simp only [min_def] <;> split_ifs <;> linarith
  · refine ⟨by norm_num [t],by norm_num [t],Or.inl ⟨?_,?_,rfl⟩⟩ <;>
      norm_num [y,x,z,t,upperV,upperP,upperU] <;> linarith
  · refine ⟨by dsimp [t]; linarith,by dsimp [t]; linarith,Or.inr ⟨?_,?_,rfl⟩⟩
    · dsimp [z,t,upperM,upperV]; simp only [min_def]; split_ifs <;> linarith
    · dsimp [z,t,upperU]; linarith only [ep]
  · dsimp [y]; ring
  · have hx : x^2 ≤ (1/4:ℝ)^2 := by
      rw [← sq_abs x]
      apply (sq_le_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ)≤1/4)).2
      rw [abs_le]; dsimp [x,t]; constructor <;> linarith
    have hz : z^2 ≤ (1/16:ℝ)^2 := by
      rw [← sq_abs z]
      apply (sq_le_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ)≤1/16)).2
      rw [abs_le]; dsimp [z,t]; constructor <;> linarith
    have hy : (1/3:ℝ)^2 ≤ y^2 := by
      rw [show y^2=(-y)^2 by ring]
      have H : (1/3:ℝ) ≤ -y := by dsimp [y,x,z,t]; linarith
      exact pow_le_pow_left₀ (by norm_num) H 2
    have he2 : C*e^2 ≤ 1/1000 := by
      have he' : C*e ≤ 1/1000 := by linarith only [ee,ep,show e*(C+1)=C*e+e by ring]
      have h := mul_le_mul_of_nonneg_right he' ep.le
      nlinarith only [h,eh]
    nlinarith only [hx,hz,hy,he2]


end
end Erdos142WaveSix

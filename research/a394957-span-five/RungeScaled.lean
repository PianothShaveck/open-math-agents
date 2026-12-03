import RungeRange
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

namespace PascalSpanFive

def scaled (t x : ℝ) : ℝ :=
  x*(x+t)*(x+2*t)*(x+3*t)*(x+4*t) -
    (2*x-1+9*t)*(2*x-1+10*t)*(2*x-1+11*t)*(2*x-1+12*t)

theorem scaled_root {h m : ℤ} (hh : 0 < h) (root : curve h m = 0) :
    scaled (1 / (h : ℝ)) ((m : ℝ)/h) = 0 := by
  let t : ℝ := 1/(h : ℝ)
  let x : ℝ := (m : ℝ)*t
  let d : ℝ := 2*(m : ℝ)-(h : ℝ)+9
  have nz : (h : ℝ) ≠ 0 := by exact_mod_cast hh.ne'
  have inv : (h : ℝ)*t = 1 := by dsimp [t]; field_simp
  have heq : (m : ℝ)*((m : ℝ)+1)*((m : ℝ)+2)*((m : ℝ)+3)*((m : ℝ)+4) =
      (h : ℝ)*d*(d+1)*(d+2)*(d+3) := by
    change (m : ℝ)*((m : ℝ)+1)*((m : ℝ)+2)*((m : ℝ)+3)*((m : ℝ)+4) =
      (h : ℝ)*(2*(m : ℝ)-h+9)*(2*(m : ℝ)-h+9+1)*
        (2*(m : ℝ)-h+9+2)*(2*(m : ℝ)-h+9+3)
    exact_mod_cast sub_eq_zero.mp root
  have l (k : ℝ) : x+k*t = ((m : ℝ)+k)*t := by dsimp [x]; ring
  have r (k : ℝ) : 2*x-1+(9+k)*t = (d+k)*t := by
    dsimp [d,x]
    linear_combination inv
  have r0 : 2*x-1+9*t = d*t := by simpa using r 0
  have r1 : 2*x-1+10*t = (d+1)*t := by convert r 1 using 1; norm_num
  have r2 : 2*x-1+11*t = (d+2)*t := by convert r 2 using 1; norm_num
  have r3 : 2*x-1+12*t = (d+3)*t := by convert r 3 using 1; norm_num
  rw [show (m : ℝ)/h = x by simp [x,t,div_eq_mul_inv]]
  change scaled t x = 0
  rw [scaled, l 2, l 3, l 4, show x+t = ((m : ℝ)+1)*t by simpa using l 1, r0,r1,r2,r3]
  calc
    _ = ((m : ℝ)*((m : ℝ)+1)*((m : ℝ)+2)*((m : ℝ)+3)*((m : ℝ)+4))*t^5 -
      (d*(d+1)*(d+2)*(d+3))*t^4 := by dsimp [x]; ring
    _ = (((h : ℝ)*t)*t^4-t^4)*(d*(d+1)*(d+2)*(d+3)) := by rw [heq]; ring
    _ = 0 := by rw [inv]; ring

private theorem negative_left {t x : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/1000)
    (hx : 2 ≤ x) (hx' : x ≤ 13) : scaled t x < 0 := by
  have hx0 : 0 ≤ x := by linarith
  have hr0 : 0 ≤ 2*x-1 := by linarith
  have hq : x^2-15*x+17 ≤ -9 := by
    have := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ x-2 by linarith)
      (show x-13 ≤ 0 by linarith)
    nlinarith only [this]
  have hquad : x^2*(x^2-15*x+17) - 7*x+1 ≤ -(9*x^2) := by
    have := mul_le_mul_of_nonneg_left hq (sq_nonneg x)
    nlinarith only [this,hx]
  have h0 : scaled 0 x ≤ -(9*x^2) := by
    have fac : scaled 0 x = (x-1)*(x^2*(x^2-15*x+17)-7*x+1) := by unfold scaled; ring
    rw [fac]
    calc
      _ ≤ (x-1)*(-(9*x^2)) := mul_le_mul_of_nonneg_left hquad (by linarith)
      _ ≤ _ := by
        simpa using (mul_le_mul_of_nonpos_right (show (1 : ℝ) ≤ x-1 by linarith)
          (neg_nonpos.mpr (show 0 ≤ 9*x^2 by positivity)))
  have right : (2*x-1)^4 ≤
      (2*x-1+9*t)*(2*x-1+10*t)*(2*x-1+11*t)*(2*x-1+12*t) := by
    rw [show (2*x-1)^4=(2*x-1)*(2*x-1)*(2*x-1)*(2*x-1) by ring]
    gcongr <;> first | positivity | linarith
  have half : t ≤ x/2 := by linarith
  have step₂ := pow_le_pow_left₀ ht half 2
  have step₃ := pow_le_pow_left₀ ht half 3
  have extra : 10*x^4+35*t*x^3+50*t^2*x^2+24*t^3*x ≤ 43*x^4 := by
    nlinarith only [mul_le_mul_of_nonneg_right half (pow_nonneg hx0 3),
      mul_le_mul_of_nonneg_right step₂ (sq_nonneg x),
      mul_le_mul_of_nonneg_right step₃ hx0]
  have compare : scaled t x ≤ scaled 0 x + 43*t*x^4 := by
    have expansion : x*(x+t)*(x+2*t)*(x+3*t)*(x+4*t) =
        x^5+t*(10*x^4+35*t*x^3+50*t^2*x^2+24*t^3*x) := by ring
    unfold scaled at *
    rw [expansion]
    have := mul_le_mul_of_nonneg_left extra ht
    nlinarith only [this, right]
  have sq : x^2 ≤ 169 := by
    have := pow_le_pow_left₀ hx0 hx' 2
    norm_num at this
    exact this
  have prod : 43*t*x^2 < 9 := by
    have h := mul_le_mul ht' sq (sq_nonneg x) (by norm_num : (0 : ℝ) ≤ 1/1000)
    nlinarith only [h]
  have last : 43*t*x^4 < 9*x^2 := by
    have := mul_lt_mul_of_pos_right prod (show 0 < x^2 by positivity)
    nlinarith only [this]
  linarith only [compare,h0,last]

theorem normalized_bounds {h m : ℤ} (hh : 1000 ≤ h) (hm : 0 < m)
    (hmh : h ≤ m+3) (root : curve h m = 0) :
    13 ≤ (m : ℝ)/h ∧ (m : ℝ)/h ≤ 16 := by
  have low := lower_ratio hm hmh root
  have high := upper_large (by omega : 12 ≤ h) hm hmh root
  have hp : (0 : ℝ) < h := by exact_mod_cast (show 0 < h by omega)
  have hwide : 2 ≤ (m : ℝ)/h :=
    (le_div_iff₀ hp).mpr (by exact_mod_cast low.le)
  refine ⟨le_of_not_gt fun hsmall => ?_, (div_le_iff₀ hp).mpr (by exact_mod_cast high)⟩
  have ht : 0 ≤ (1 : ℝ)/h := by positivity
  have hth : (1 : ℝ)/h ≤ 1/1000 := by
    have hh' : (1000 : ℝ) ≤ h := by exact_mod_cast hh
    exact one_div_le_one_div_of_le (by norm_num) hh'
  exact (ne_of_lt (negative_left ht hth hwide hsmall.le)) (scaled_root (by omega) root)

private def c4 (t : ℝ) := 10*t+49
private def c3 (t : ℝ) := 35*t^2+184*t+890
private def c2 (t : ℝ) := 50*t^3-1271*t^2-2460*t+6970
private def c1 (t : ℝ) := 24*t^4-7856*t^3-48155*t^2-69620*t+17805
private def c0 (t : ℝ) := -11568*t^4-106000*t^3-334980*t^2-370640*t-19332

private theorem expansion (t x : ℝ) :
    scaled t x =
      (x-13)^5+c4 t*(x-13)^4+c3 t*(x-13)^3+c2 t*(x-13)^2+c1 t*(x-13)+c0 t := by
  unfold scaled c4 c3 c2 c1 c0
  ring

theorem scaled_separation {t x y : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/1000)
    (hy : 13 ≤ y) (hyx : y ≤ x) : 12000*(x-y) ≤ scaled t x - scaled t y := by
  have ht₂ := pow_le_pow_left₀ ht ht' 2
  have ht₃ := pow_le_pow_left₀ ht ht' 3
  have hx0 : 0 ≤ x-13 := by linarith
  have hy0 : 0 ≤ y-13 := by linarith
  have hyx' : y-13 ≤ x-13 := by linarith
  have h4 : 0 ≤ c4 t := by unfold c4; positivity
  have h3 : 0 ≤ c3 t := by unfold c3; positivity
  have h2 : 0 ≤ c2 t := by unfold c2; nlinarith only [ht',ht₂,pow_nonneg ht 3]
  have h1 : 12000 ≤ c1 t := by unfold c1; nlinarith only [ht',ht₂,ht₃,pow_nonneg ht 4]
  have dp (j : ℕ) : 0 ≤ (x-13)^j - (y-13)^j :=
    sub_nonneg.mpr (pow_le_pow_left₀ hy0 hyx' _)
  rw [expansion t x, expansion t y]
  nlinarith only [dp 5, mul_nonneg h4 (dp 4), mul_nonneg h3 (dp 3),
    mul_nonneg h2 (dp 2), mul_le_mul_of_nonneg_right h1 (sub_nonneg.mpr hyx)]

theorem scaled_abs_separation {t x y : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/1000)
    (hx : 13 ≤ x) (hy : 13 ≤ y) (root : scaled t x = 0) :
    12000*|x-y| ≤ |scaled t y| := by
  by_cases h : y ≤ x
  · have hs := scaled_separation ht ht' hy h
    rw [root, zero_sub] at hs
    have hyv : scaled t y ≤ 0 := by linarith
    rw [abs_of_nonneg (sub_nonneg.mpr h), abs_of_nonpos hyv]
    exact hs
  · have h' : x ≤ y := by linarith
    have hs := scaled_separation ht ht' hx h'
    rw [root, sub_zero] at hs
    have hyv : 0 ≤ scaled t y := by linarith
    rw [abs_of_nonpos (sub_nonpos.mpr h'), abs_of_nonneg hyv]
    linarith only [hs]

end PascalSpanFive

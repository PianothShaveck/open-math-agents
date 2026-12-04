import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Multiplicity
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Filter Finset Real
open scoped Topology

namespace ZigzagPrimeIndex

noncomputable def F (x : ℝ) : ℝ := (1+Real.sin x)/Real.cos x

theorem smooth (n : ℕ) : ContDiffAt ℝ n F 0 := by
  unfold F
  apply ContDiffAt.div
  · fun_prop
  · fun_prop
  · simp

theorem cos_near : ∀ᶠ x in 𝓝 (0 : ℝ), Real.cos x ≠ 0 :=
  Real.continuous_cos.continuousAt.eventually_ne (by simp)

theorem ode : deriv F =ᶠ[𝓝 (0:ℝ)] (fun x => (1+(F*F) x)/2) := by
  filter_upwards [cos_near] with x hx
  have hd := ((Real.hasDerivAt_sin x).const_add 1).div (Real.hasDerivAt_cos x) hx
  change deriv ((fun z : ℝ => 1+Real.sin z)/Real.cos) x = _
  rw [hd.deriv]
  simp only [Pi.mul_apply,F]
  field_simp
  nlinarith only [Real.sin_sq_add_cos_sq x]

theorem derivs {E : ℕ → ℕ} (h0 : E 0=1) (h1 : E 1=1)
    (hrec : ∀ m : ℕ, 1 ≤ m → 2*E (m+1) =
      ∑ j ∈ range (m+1), m.choose j*E j*E (m-j)) :
    ∀ n : ℕ, iteratedDeriv n F 0 = (E n:ℝ) := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp [F,h0]
    | succ m =>
      rw [iteratedDeriv_succ', ode.iteratedDeriv_eq m, iteratedDeriv_div_const]
      by_cases hm : m=0
      · subst m; simp [F,h1]
      rw [iteratedDeriv_const_add (by omega : 0<m),iteratedDeriv_mul (smooth m) (smooth m)]
      have hc : (2:ℝ)*(E (m+1):ℝ) =
          ∑ j ∈ range (m+1), (m.choose j:ℝ)*(E j:ℝ)*(E (m-j):ℝ) := by
        exact_mod_cast hrec m (by omega)
      have ht : (∑ j ∈ range (m+1), (m.choose j:ℝ)*iteratedDeriv j F 0*iteratedDeriv (m-j) F 0) =
          ∑ j ∈ range (m+1), (m.choose j:ℝ)*(E j:ℝ)*(E (m-j):ℝ) := by
        apply sum_congr rfl
        intro j hj
        have hj' := mem_range.mp hj
        rw [ih j (by omega),ih (m-j) (by omega)]
      rw [ht]
      linarith

def C (n : ℕ) : ℤ := if n%2=0 then (-1)^(n/2) else 0
def S (n : ℕ) : ℤ := if n%2=1 then (-1)^(n/2) else 0

theorem cos_coeff (n : ℕ) : iteratedDeriv n Real.cos 0 = (C n : ℝ) := by
  obtain ⟨k,h|h⟩ := Nat.even_or_odd' n <;> subst n
  · simp [Real.iteratedDeriv_even_cos,C]
  · simp [C]

theorem sin_coeff (n : ℕ) : iteratedDeriv n Real.sin 0 = (S n : ℝ) := by
  obtain ⟨k,h|h⟩ := Nat.even_or_odd' n <;> subst n
  · simp [Real.iteratedDeriv_even_sin,S]
  · simp [S, show (2*k+1)/2=k by omega]

theorem convolution {E : ℕ → ℕ} (h0 : E 0=1) (h1 : E 1=1)
    (hrec : ∀ m : ℕ, 1 ≤ m → 2*E (m+1) =
      ∑ j ∈ range (m+1), m.choose j*E j*E (m-j))
    {n : ℕ} (hn : 0<n) :
    (∑ j ∈ range (n+1), (n.choose j : ℤ)*(E j:ℤ)*C (n-j)) = S n := by
  have he : F*Real.cos =ᶠ[𝓝 (0:ℝ)] (fun x => 1+Real.sin x) := by
    filter_upwards [cos_near] with x hx
    simp [F,div_mul_cancel₀ _ hx]
  have h := he.iteratedDeriv_eq n
  rw [iteratedDeriv_const_add hn,iteratedDeriv_mul (smooth n) (by fun_prop),sin_coeff] at h
  simp only [derivs h0 h1 hrec,cos_coeff] at h
  exact_mod_cast h

theorem power_index {E : ℕ → ℕ} (h0 : E 0=1) (h1 : E 1=1)
    (hrec : ∀ m : ℕ, 1 ≤ m → 2*E (m+1) =
      ∑ j ∈ range (m+1), m.choose j*E j*E (m-j))
    {p : ℕ} (hp : p.Prime) (hodd : p%2=1) (r : ℕ) :
    (E (p^r) : ZMod p) = (-1)^((p^r)/2) := by
  have hn : (p^r)%2=1 := by rw [Nat.pow_mod,hodd,one_pow]; decide
  have h := congrArg (Int.castRingHom (ZMod p)) (convolution h0 h1 hrec (pow_pos hp.pos r))
  simp only [map_sum,map_mul,map_natCast,Int.coe_castRingHom] at h
  rw [sum_range_succ] at h
  have hz : (∑ j ∈ range (p^r), ((p^r).choose j : ZMod p)*(E j:ZMod p)*(C (p^r-j):ZMod p)) = 0 := by
    apply sum_eq_zero
    intro j hj
    by_cases hjz : j=0
    · subst j; simp [C,hn]
    · have hdiv := hp.dvd_choose_pow hjz (ne_of_lt (mem_range.mp hj))
      rw [(ZMod.natCast_eq_zero_iff _ _).mpr hdiv,zero_mul,zero_mul]
  rw [hz] at h
  simpa [C,S,hn] using h

theorem prime_index {E : ℕ → ℕ} (h0 : E 0=1) (h1 : E 1=1)
    (hrec : ∀ m : ℕ, 1 ≤ m → 2*E (m+1) =
      ∑ j ∈ range (m+1), m.choose j*E j*E (m-j))
    {p : ℕ} (hp : p.Prime) (hodd : p%2=1) :
    (E p : ZMod p) = (-1)^(p/2) := by simpa using power_index h0 h1 hrec hp hodd 1

theorem prime_index_nonzero {E : ℕ → ℕ} (h0 : E 0=1) (h1 : E 1=1)
    (hrec : ∀ m : ℕ, 1 ≤ m → 2*E (m+1) =
      ∑ j ∈ range (m+1), m.choose j*E j*E (m-j))
    {p : ℕ} (hp : p.Prime) (hodd : p%2=1) : ¬p ∣ E p := by
  have : Fact p.Prime := ⟨hp⟩
  rw [← ZMod.natCast_eq_zero_iff,prime_index h0 h1 hrec hp hodd]
  exact pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)

#print axioms power_index
#print axioms prime_index
#print axioms prime_index_nonzero

end ZigzagPrimeIndex
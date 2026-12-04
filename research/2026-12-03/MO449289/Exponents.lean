import Interpolation
import Mathlib.Analysis.SpecialFunctions.Log.Basic

open Filter Real
open scoped Topology

namespace CommutingInterpolation.Exponents

def iter : ℕ → ℕ → ℕ
  | 0, x => x
  | k+1, x => f (iter k x)

theorem iter_ge (k x : ℕ) : x+k ≤ iter k x := by
  induction k with
  | zero => simp [iter]
  | succ k ih => have := f_ge (iter k x); change x+(k+1) ≤ f (iter k x); omega

theorem iter_monotone (k : ℕ) : Monotone (iter k) := by
  induction k with
  | zero => exact monotone_id
  | succ k ih => exact f_strict.monotone.comp ih

theorem iter_add (k t x : ℕ) : iter (k+t) x = iter t (iter k x) := by
  induction t with
  | zero => rfl
  | succ t ih => change f (iter (k+t) x) = f (iter t (iter k x)); rw [ih]

theorem iter_comm (g : ℕ → ℕ) (hg : ∀ x ≥ 1, g (f x)=f (g x)) (k x : ℕ) (hx : 1 ≤ x) :
    g (iter k x)=iter k (g x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change g (f (iter k x))=f (iter k (g x))
    rw [hg _ (by have := iter_ge k x; omega),ih]

def lo (x : ℕ) : ℚ := (x : ℚ)/2
def hi (x : ℕ) : ℚ := ((x : ℚ)+2)/2

def Wins (x y a b : ℕ) : Prop := hi y ^ b < lo x ^ a
instance (x y a b : ℕ) : Decidable (Wins x y a b) := inferInstanceAs (Decidable (_ < _))

theorem step {x y a b : ℕ} (hy : 2 ≤ y) (h : Wins x y a b) :
    Wins (f x) (f y) a b := by
  have hf (z : ℕ) : 2*(f z:ℚ)=(z:ℚ)^2+z+4 := by exact_mod_cast f_formula z
  have hu : hi (f y) ≤ (hi y)^2 := by
    have hl : (2:ℚ) ≤ y := by exact_mod_cast hy
    dsimp [hi]; nlinarith only [hf y,hl]
  have hl : (lo x)^2 ≤ lo (f x) := by
    dsimp [lo]; nlinarith only [hf x, Nat.cast_nonneg (α:=ℚ) x]
  have hu' : 0 ≤ hi (f y) := by unfold hi; positivity
  have hl' : 0 ≤ lo x ^ a := by unfold lo; positivity
  have hu'' : 0 ≤ hi y ^ b := by unfold hi; positivity
  calc hi (f y)^b ≤ ((hi y)^2)^b := pow_le_pow_left₀ hu' hu b
       _ = (hi y^b)^2 := by rw [←pow_mul,←pow_mul,Nat.mul_comm 2 b]
       _ < (lo x^a)^2 := pow_lt_pow_left₀ (show hi y^b < lo x^a from h) hu'' (by decide)
       _ = ((lo x)^2)^a := by rw [←pow_mul,←pow_mul,Nat.mul_comm a 2]
       _ ≤ lo (f x)^a := pow_le_pow_left₀ (sq_nonneg _) hl a

theorem onward {x y a b : ℕ} (hy : 2 ≤ y) (h : Wins x y a b) (t : ℕ) :
    Wins (iter t x) (iter t y) a b := by
  induction t with
  | zero => exact h
  | succ t ih => exact step (by have := iter_ge t y; omega) ih

def Weak (x y a b : ℕ) : Prop := lo y ^ b < lo x ^ a

theorem upper {x y a b k : ℕ} {g : ℕ → ℕ}
    (hg : ∀ z ≥ 1, g (f z)=f (g z)) (hx : 1 ≤ x) (hxy : g x ≤ y)
    (hy : 2 ≤ iter k y) (h : Wins (iter k x) (iter k y) a b) :
    ∀ N, ∃ n ≥ N, Weak n (g n) a b := by
  intro N
  refine ⟨iter (k+N) x,by have := iter_ge (k+N) x; omega,?_⟩
  have hb := onward hy h N
  rw [←iter_add,←iter_add] at hb
  rw [iter_comm g hg _ _ hx]
  have hm := iter_monotone (k+N) hxy
  have hh : lo (iter (k+N) (g x)) ≤ hi (iter (k+N) y) := by
    dsimp [lo,hi]
    have hcast : (iter (k+N) (g x):ℚ) ≤ iter (k+N) y := by exact_mod_cast hm
    linarith
  exact lt_of_le_of_lt (pow_le_pow_left₀ (by dsimp [lo]; positivity) hh _) hb

theorem lower {x y a b k : ℕ} {g : ℕ → ℕ}
    (hg : ∀ z ≥ 1, g (f z)=f (g z)) (hx : 1 ≤ x) (hxy : y ≤ g x)
    (hx' : 2 ≤ iter k x) (h : Wins (iter k y) (iter k x) b a) :
    ∀ N, ∃ n ≥ N, Weak (g n) n b a := by
  intro N
  refine ⟨iter (k+N) x,by have := iter_ge (k+N) x; omega,?_⟩
  have hb := onward hx' h N
  rw [←iter_add,←iter_add] at hb
  rw [iter_comm g hg _ _ hx]
  have hm := iter_monotone (k+N) hxy
  have hxlo : lo (iter (k+N) x) ≤ hi (iter (k+N) x) := by dsimp [lo,hi]; linarith
  have hylo : lo (iter (k+N) y) ≤ lo (iter (k+N) (g x)) := by dsimp [lo]; gcongr
  exact lt_of_le_of_lt (pow_le_pow_left₀ (by dsimp [lo]; positivity) hxlo _) (lt_of_lt_of_le hb (pow_le_pow_left₀ (by dsimp [lo]; positivity) hylo _))

def numericIter : ℕ → ℕ → ℕ
  | 0,x => x
  | k+1,x => let y:=numericIter k x; (y^2+y+4)/2

theorem iter_numeric (k x : ℕ) : iter k x = numericIter k x := by
  induction k with
  | zero => rfl
  | succ k ih => change f (iter k x)=_; rw [f_eq,ih]; rfl

def Separated (g : ℕ → ℕ) : Prop :=
  ∃ a b c d : ℕ, 0<b ∧ 0<d ∧ a*d<c*b ∧ 100*(a*d)+3*(b*d) ≤ 100*(c*b) ∧
    (∀ N, ∃ n≥N, Weak n (g n) a b) ∧ (∀ N, ∃ n≥N, Weak (g n) n d c)

set_option maxRecDepth 8192 in
theorem separated {g : ℕ → ℕ} (hg : ∀ z ≥ 1, g (f z)=f (g z))
    (h1 : g 1=5 ∨ g 1=6) : Separated g := by
  rcases h1 with h1|h1
  · by_cases h2 : g 2≤9
    · refine ⟨99,34,153,52,by decide,by decide,by decide,by decide,upper (k:=4) hg (x:=2) (by decide) h2 ?_ ?_,lower (k:=5) hg (x:=1) (by decide) h1.ge ?_ ?_⟩ <;> simp only [iter_numeric] <;> decide +kernel
    · refine ⟨59,20,3,1,by decide,by decide,by decide,by decide,upper (k:=4) hg (x:=1) (by decide) h1.le ?_ ?_,lower (k:=3) hg (x:=2) (by decide) (by omega : 10 ≤ g 2) ?_ ?_⟩ <;> simp only [iter_numeric] <;> decide +kernel
  · by_cases h2 : g 2≤11
    · refine ⟨13,4,10,3,by decide,by decide,by decide,by decide,upper (k:=3) hg (x:=2) (by decide) h2 ?_ ?_,lower (k:=4) hg (x:=1) (by decide) h1.ge ?_ ?_⟩ <;> simp only [iter_numeric] <;> decide +kernel
    · refine ⟨67,20,339,100,by decide,by decide,by decide,by decide,upper (k:=4) hg (x:=1) (by decide) h1.le ?_ ?_,lower (k:=4) hg (x:=2) (by decide) (by omega : 12 ≤ g 2) ?_ ?_⟩ <;> simp only [iter_numeric] <;> decide +kernel

theorem log_comparison {x y a b : ℕ} (hy : 0<y) (h : Weak x y a b) :
    (b:ℝ)*Real.log ((y:ℝ)/2) < (a:ℝ)*Real.log ((x:ℝ)/2) := by
  have hc : ((y:ℝ)/2)^b < ((x:ℝ)/2)^a := by
    change ((y:ℚ)/2)^b < ((x:ℚ)/2)^a at h
    simpa using (Rat.cast_lt (K:=ℝ)).mpr h
  have hh := Real.log_lt_log (by positivity : 0 < ((y:ℝ)/2)^b) hc
  simpa only [Real.log_pow] using hh

theorem no_centered_limit {g : ℕ → ℕ} (hg : Separated g) (hp : ∀ n ≥ 1, 0<g n) (L:ℝ) :
    ¬ Tendsto (fun n : ℕ => Real.log ((g n:ℝ)/2)/Real.log ((n:ℝ)/2)) atTop (𝓝 L) := by
  intro hl
  obtain ⟨a,b,c,d,hb,hd,had,_hwidth,hu,hh⟩ := hg
  have bpos : (0:ℝ)<b := by exact_mod_cast hb
  have dpos : (0:ℝ)<d := by exact_mod_cast hd
  have gap : (a:ℝ)/b < (c:ℝ)/d := (div_lt_div_iff₀ bpos dpos).mpr (by exact_mod_cast had)
  by_cases hL : (a:ℝ)/b < L
  · obtain ⟨N,hN⟩ := eventually_atTop.1 ((tendsto_order.1 hl).1 _ hL)
    obtain ⟨n,hn,hw⟩ := hu (max N 3)
    have ht := hN n (by omega)
    have hz : (2:ℝ) < n := by exact_mod_cast (by omega : 2<n)
    have hlpos : 0 < Real.log ((n:ℝ)/2) := Real.log_pos (by linarith)
    have H := log_comparison (hp n (by omega)) hw
    have hc := (div_lt_div_iff₀ bpos hlpos).mp ht
    linarith
  · have hL' : L < (c:ℝ)/d := lt_of_le_of_lt (not_lt.mp hL) gap
    obtain ⟨N,hN⟩ := eventually_atTop.1 ((tendsto_order.1 hl).2 _ hL')
    obtain ⟨n,hn,hw⟩ := hh (max N 3)
    have ht := hN n (by omega)
    have hz : (2:ℝ) < n := by exact_mod_cast (by omega : 2<n)
    have hlpos : 0 < Real.log ((n:ℝ)/2) := Real.log_pos (by linarith)
    have H := log_comparison (by omega : 0<n) hw
    have hc := (div_lt_div_iff₀ hlpos dpos).mp ht
    linarith

theorem no_limiting_exponent {g : ℕ → ℕ} (hg : ∀ z ≥ 1, g (f z)=f (g z))
    (h1 : g 1=5 ∨ g 1=6) (hp : ∀ n ≥ 1, 0<g n) (L:ℝ) :
    ¬ Tendsto (fun n : ℕ => Real.log (g n:ℝ)/Real.log (n:ℝ)) atTop (𝓝 L) := by
  intro hlim
  have h₀ : Tendsto (fun n : ℕ => Real.log 2 / Real.log (n:ℝ)) atTop (𝓝 0) :=
    (Real.tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop (R:=ℝ))).const_div_atTop _
  have h₁ : Tendsto (fun n : ℕ => 1 - Real.log 2 / Real.log (n:ℝ)) atTop (𝓝 (1:ℝ)) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ))).sub h₀
  have h₂ := (hlim.sub h₀).div h₁ (by norm_num)
  apply no_centered_limit (separated hg h1) hp L
  apply Filter.Tendsto.congr' _ (by simpa using h₂)
  filter_upwards [eventually_ge_atTop (3:ℕ)] with n hn
  have hn' : 1<(n:ℝ) := by exact_mod_cast (by omega : 1<n)
  have hn₀ : (n:ℝ)≠0 := by linarith
  have hgn : (g n:ℝ)≠0 := by exact_mod_cast (hp n (by omega)).ne'
  have hn2 : (2:ℝ)<n := by exact_mod_cast (by omega : 2<n)
  have hlog := Real.log_lt_log (by norm_num : (0:ℝ)<2) hn2
  have hlog' := Real.log_pos hn'
  change (Real.log (g n:ℝ)/Real.log (n:ℝ)-Real.log 2/Real.log (n:ℝ)) /
         (1-Real.log 2/Real.log (n:ℝ)) = _
  rw [Real.log_div hgn (by norm_num),Real.log_div hn₀ (by norm_num)]
  field_simp [ne_of_gt hlog',sub_ne_zero.mpr (ne_of_gt hlog)]

/-- Every solution of the original envelope and commutation conditions has no power exponent. -/
theorem envelope_excludes_power_law {g : ℕ → ℕ}
    (hg : ∀ z ≥ 1, g (f z)=f (g z))
    (bounds : ∀ z ≥ 1, f z+2 ≤ g z ∧ g z+2 ≤ f (f z)) (L : ℝ) :
    ¬ Tendsto (fun n : ℕ => Real.log (g n:ℝ)/Real.log (n:ℝ)) atTop (𝓝 L) := by
  apply no_limiting_exponent hg
  · have H := bounds 1 (by decide)
    have h₁ : f 1=3 := by decide
    have h₃ : f 3=8 := by decide
    rw [h₁,h₃] at H
    omega
  · intro n hn
    have H := (bounds n hn).1
    omega

#print axioms envelope_excludes_power_law
#print axioms no_limiting_exponent
#print axioms separated
end CommutingInterpolation.Exponents

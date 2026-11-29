module

public import WaveFourInterval

@[expose] public section

namespace Erdos142WaveFive

open Erdos142WaveThree Erdos142WaveFour Finset

private lemma diff_congr_on (r j : ℕ) (f g : ℕ → ℝ)
    (h : ∀ i ≤ r, f (j+i) = g (j+i)) : diff r f j = diff r g j := by
  induction r generalizing j with
  | zero => simpa only [diff, Nat.add_zero] using h 0 le_rfl
  | succ r ih =>
    simp only [diff]
    rw [ih (j+1) (fun i hi => by rw [Nat.add_assoc]; exact h (1+i) (by omega)),
      ih j (fun i hi => h i (by omega))]

private lemma diff_linear (n j : ℕ) (f g : ℕ → ℝ) (c : ℝ) :
    diff n (fun i => f i+c*g i) j = diff n f j+c*diff n g j := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih => simp only [diff, ih]; ring

private lemma diff_mul_const (n j : ℕ) (f : ℕ → ℝ) (c : ℝ) :
    diff n (fun i => c*f i) j = c*diff n f j := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih => simp only [diff, ih]; ring

private lemma diff_next (r j : ℕ) (f : ℕ → ℝ) :
    diff r (fun i => diff 1 f i) j = diff (r+1) f j := by
  induction r generalizing j with
  | zero => rfl
  | succ r ih =>
    change diff r (fun i => diff 1 f i) (j+1) - diff r (fun i => diff 1 f i) j =
      diff (r+1) f (j+1) - diff (r+1) f j
    rw [ih, ih]

private lemma equal_on_of_first {a r : ℕ} {f : ℕ → ℝ}
    (h : ∀ i < r, diff 1 f (a+i) = 0) (i : ℕ) (hi : i ≤ r) : f (a+i) = f a := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [← Nat.add_assoc]
    exact (sub_eq_zero.mp (h i (by omega))).trans (ih (by omega))

private lemma diff_product (p q j : ℕ) (f g : ℕ → ℝ)
    (hf : ∀ i < q, diff (p+1) f (j+i) = 0)
    (hg : ∀ i < p, diff (q+1) g (j+i) = 0) :
    diff (p+q) (fun i => f i*g i) j =
      (Nat.choose (p+q) p : ℝ)*diff p f j*diff q g j := by
  cases p with
  | zero =>
    simp only [Nat.zero_add, Nat.choose_zero_right, Nat.cast_one, one_mul, diff]
    rw [diff_congr_on q j _ (fun i => f j*g i)
      (fun i hi => by rw [equal_on_of_first hf i hi]), diff_mul_const]
  | succ p =>
    cases q with
    | zero =>
      simp only [Nat.add_zero, Nat.choose_self, Nat.cast_one, one_mul]
      change diff (p+1) (fun i => f i*g i) j = diff (p+1) f j*g j
      rw [diff_congr_on (p+1) j (fun i => f i*g i) (fun i => g j*f i)
        (fun i hi => by rw [equal_on_of_first hg i hi, mul_comm]), diff_mul_const, mul_comm]
    | succ q =>
      let df := fun i => diff 1 f i
      let dg := fun i => diff 1 g i
      let gs := fun i => g (i+1)
      have hsum : (fun i => diff 1 (fun i => f i*g i) i) =
          fun i => df i*gs i + 1*(f i*dg i) := by
        funext i
        simp only [df, dg, gs, diff]
        ring
      have shift (r i : ℕ) : diff r gs i = diff r g (i+1) := by
        simpa only [gs, Nat.add_comm 1] using diff_shift r 1 i g
      have hleft := diff_product p (q+1) j df gs (by
        intro i hi
        change diff (p+1) (fun n => diff 1 f n) (j+i) = 0
        rw [diff_next]
        exact hf i hi) (by
        intro i hi
        rw [shift, Nat.add_assoc]
        exact hg (i+1) (by omega))
      have hright := diff_product (p+1) q j f dg (fun i hi => hf i (by omega)) (by
        intro i hi
        change diff (q+1) (fun n => diff 1 g n) (j+i) = 0
        rw [diff_next]
        exact hg i hi)
      have htop : diff (q+1) gs j = diff (q+1) g j := by
        rw [shift]
        have H := hg 0 (by omega)
        rw [Nat.add_zero] at H
        exact sub_eq_zero.mp H
      have hleft' : diff (p+q+1) (fun i => df i*gs i) j =
          (Nat.choose (p+q+1) p : ℝ)*diff (p+1) f j*diff (q+1) g j := by
        rw [show p+q+1 = p+(q+1) by omega, hleft, htop]
        exact congrArg (fun t => (Nat.choose (p+(q+1)) p : ℝ)*t*diff (q+1) g j) (diff_next p j f)
      have hright' : diff (p+q+1) (fun i => f i*dg i) j =
          (Nat.choose (p+q+1) (p+1) : ℝ)*diff (p+1) f j*diff (q+1) g j := by
        rw [show p+q+1 = p+1+q by omega, hright]
        exact congrArg (fun t => (Nat.choose (p+1+q) (p+1) : ℝ)*diff (p+1) f j*t) (diff_next q j g)
      have hchoose : Nat.choose (p+1+(q+1)) (p+1) =
          Nat.choose (p+q+1) p + Nat.choose (p+q+1) (p+1) := by
        rw [show p+1+(q+1) = (p+q+1)+1 by omega]
        exact Nat.choose_succ_succ (p+q+1) p
      rw [hchoose, Nat.cast_add, show p+1+(q+1) = (p+q+1)+1 by omega,
        ← diff_next, hsum, diff_linear, hleft', hright']
      ring
termination_by p+q
decreasing_by all_goals omega

/-- The highest forward difference of the square of a polynomial sequence. -/
theorem square_top (r j : ℕ) (z : ℕ → ℝ)
    (h : ∀ i < r, diff (r+1) z (j+i) = 0) :
    diff (2*r) (fun i => (z i)^2) j = (Nat.choose (2*r) r : ℝ)*(diff r z j)^2 := by
  simpa only [two_mul, pow_two, mul_assoc] using diff_product r r j z z h h

/-- Squaring a degree-at-most-r sequence gives degree at most 2r. -/
theorem square_next (r j : ℕ) (z : ℕ → ℝ)
    (h : ∀ i ≤ r, diff (r+1) z (j+i) = 0) :
    diff (2*r+1) (fun i => (z i)^2) j = 0 := by
  change diff (2*r) _ (j+1) - diff (2*r) _ j = 0
  rw [square_top r (j+1) z (fun i hi => by rw [Nat.add_assoc]; exact h (1+i) (by omega)),
    square_top r j z (fun i hi => h i (by omega))]
  have hzero := h 0 (by omega)
  rw [Nat.add_zero] at hzero
  have he : diff r z (j+1) = diff r z j := sub_eq_zero.mp hzero
  rw [he, sub_self]

/-- Energy bands of stride at least 2^r preserve the degree-r input labels. -/
theorem labels_degree {r k : ℕ} {E : ℕ → ℝ} {b : ℕ → ℕ} {l S c : ℝ}
    (hS : 0 < S) (hc : (2 : ℝ)^r ≤ c)
    (hb : ∀ j < k, l+c*(b j : ℝ)/S ≤ E j ∧ E j < l+c*(b j : ℝ)/S+1/S)
    (hE : ∀ j, j+r+1 < k → diff (r+1) E j = 0) :
    ∀ j, j+r+1 < k → diff (r+1) (fun n => (b n : ℤ)) j = 0 := by
  intro j hj
  let p (n : ℕ) := l+c/S*(b n : ℝ)
  have hp (n : ℕ) (hn : n < k) : p n ≤ E n ∧ E n < p n+1/S := by
    simpa only [p, div_mul_eq_mul_div] using hb n hn
  let e := diff (r+1) (fun n => (b n : ℤ)) j
  have hd : diff (r+1) (fun n => E n-p n) j = -(c/S)*(e : ℝ) := by
    have heq : (fun n => E n-p n) = fun n => E n+(-1)*p n := by
      funext n
      ring
    rw [heq, diff_linear, hE j hj]
    have hp' := diff_offset r j (fun n => (b n : ℝ)) l (c/S)
    change diff (r+1) p j = _ at hp'
    rw [hp', diff_cast]
    simp only [Int.cast_natCast]
    ring
  have H := diff_band r (j := j) (x := fun n => E n-p n) (l := 0) (w := 1/S)
    (fun i hi => by obtain ⟨h₀,h₁⟩ := hp (j+i) (by omega); constructor <;> linarith)
  rw [hd, mul_one_div, neg_mul, neg_div, mul_one_div] at H
  have hcs := div_le_div_of_nonneg_right hc hS.le
  have hcp : 0 < c/S := div_pos ((by positivity : (0 : ℝ) < 2^r).trans_le hc) hS
  have hlo : (-1 : ℝ) < e := by
    apply (mul_lt_mul_iff_right₀ hcp).mp
    rw [mul_neg_one]
    linarith only [H.2,hcs]
  have hhi : (e : ℝ) < 1 := by
    apply (mul_lt_mul_iff_right₀ hcp).mp
    rw [mul_one]
    linarith only [H.1,hcs]
  have h₁ : (-1 : ℤ) < e := by exact_mod_cast hlo
  have h₂ : e < 1 := by exact_mod_cast hhi
  change e = 0
  omega

end Erdos142WaveFive

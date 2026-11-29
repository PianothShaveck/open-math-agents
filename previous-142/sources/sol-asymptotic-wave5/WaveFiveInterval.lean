module

public import WaveFiveEnergy

@[expose] public section

namespace Erdos142WaveFive

open Erdos142WaveThree Erdos142WaveFour Finset
open scoped Classical

private lemma band_eliminate_high {r k M m d : ℕ} {x : Fin d → ℕ → ℝ} {a : ℕ → ℕ}
    {l w : ℝ} {s : Fin d → ℝ} (hr : 1 ≤ r) (hk : 2*r < k)
    (hm : 0 < m) (hM : 2^r*M < m^d)
    (ha : ∀ j < k, a j ≤ M)
    (hx : ∀ i, ∀ j, j+r+1 < k → diff (r+1) (x i) j = 0)
    (ht : ∀ i, ∀ j < k, ModOne (x i j) (s i + (1/(m : ℝ)^(i.val+1))*(a j : ℝ)))
    (he : ∀ j < k, l ≤ ∑ i, (x i j)^2 ∧ (∑ i, (x i j)^2) < l+w)
    (hw : (2 : ℝ)^(2*r-1)*w ≤ 1/(m : ℝ)^2) :
    diff r (fun j => (a j : ℤ)) 0 = 0 := by
  have hchoose : (1 : ℝ) ≤ Nat.choose (2*r) r := by
    exact_mod_cast Nat.succ_le_of_lt (Nat.choose_pos (by omega : r ≤ 2*r))
  have hsum : (∑ i, (Nat.choose (2*r) r : ℝ)*(diff r (x i) 0)^2) < 1/(m : ℝ)^2 := by
    have h := (diff_band (2*r-1) (j := 0) (x := fun j => ∑ i, (x i j)^2)
      (fun i hi => by simpa only [Nat.zero_add] using he i (by omega))).2
    rw [show 2*r-1+1=2*r by omega, diff_sum] at h
    have hh := sum_congr rfl fun i (_ : i ∈ (univ : Finset (Fin d))) =>
      square_top r 0 (x i) (fun j hj => hx i (0+j) (by omega))
    exact (hh.symm ▸ h).trans_le hw
  have hsmall (i : Fin d) : (diff r (x i) 0)^2 < 1/(m : ℝ)^2 := by
    have hi := (single_le_sum (fun n (_ : n ∈ (univ : Finset (Fin d))) =>
      mul_nonneg (Nat.cast_nonneg _) (sq_nonneg (diff r (x n) 0))) (mem_univ i)).trans_lt hsum
    exact lt_of_le_of_lt (le_mul_of_one_le_left (sq_nonneg _) hchoose) hi
  have hcong (i : Fin d) : ModOne (diff r (x i) 0)
      (((diff r (fun j => (a j : ℤ)) 0 : ℤ) : ℝ)/(m : ℝ)^(i.val+1)) := by
    refine (diff_modOne r (show 0+r < k by omega) (ht i)).congr rfl ?_
    obtain ⟨s,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r ≠ 0)
    rw [diff_offset, diff_cast, div_mul_eq_mul_div]
    simp only [Int.cast_natCast, one_mul]
  have hdvd := radix_dvd hm _ _ hcong hsmall
  apply no_wrap_diff (Q := 1) (by decide) (by simpa only [mul_one] using hM)
    (diff_int_bound r a ha (by omega))
  simpa using hdvd

private lemma interval_descend {R r k M m d : ℕ} {a : ℕ → ℕ} {x : Fin d → ℕ → ℝ}
    {s : Fin d → ℝ} {l : ℝ}
    (hr : r ≤ R) (hk : 2*R < k) (hm : 0 < m) (hM : 2^R*M < m^d)
    (ha : ∀ j < k, a j ≤ M)
    (ht : ∀ i, ∀ j < k, ModOne (x i j) (s i + (1/(m : ℝ)^(i.val+1))*(a j : ℝ)))
    (hx : ∀ i, ∀ j < k, 0 ≤ x i j ∧ x i j < 1/(2 : ℝ)^R)
    (he : ∀ j < k, l ≤ ∑ i, (x i j)^2 ∧
      (∑ i, (x i j)^2) < l+1/((2 : ℝ)^(2*R-1)*(m : ℝ)^2))
    (h : ∀ j, j+r+1 < k → diff (r+1) (fun i => (a i : ℤ)) j = 0) :
    ∀ j < k, a j = a 0 := by
  induction r with
  | zero =>
    exact fun j hj => Int.ofNat_inj.mp (diff_zero_of_first (fun i => (a i : ℤ)) h j hj)
  | succ r ih =>
    have hpow : (2 : ℝ)^(r+1) ≤ 2^R := pow_le_pow_right₀ (by norm_num) hr
    have hpow' : 2^(r+1)*M < m^d :=
      (Nat.mul_le_mul_right M (Nat.pow_le_pow_right (by decide : 0 < 2) hr)).trans_lt hM
    have hsmall : (2 : ℝ)^(2*(r+1)-1)*(1/((2 : ℝ)^(2*R-1)*(m : ℝ)^2)) ≤ 1/(m : ℝ)^2 := by
      have H : (2 : ℝ)^(2*(r+1)-1) ≤ 2^(2*R-1) := pow_le_pow_right₀ (by norm_num) (by omega)
      rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right H (sq_nonneg (m : ℝ))
    have htop : diff (r+1) (fun i => (a i : ℤ)) 0 = 0 := by
      refine band_eliminate_high (by omega) (by omega) hm hpow' ha ?_ ht he hsmall
      intro i
      have hscale : (2 : ℝ)^(r+1)*(1/(2 : ℝ)^R) ≤ 1 := by
        rwa [mul_one_div, div_le_one (by positivity)]
      intro j hj
      exact diff_res_lift (by simpa only [Int.cast_natCast] using ht i) (hx i) hscale
        (fun j hj => h j (by omega)) j (by omega)
    exact ih (by omega) (lower_diff_of_head h htop)

private lemma interval_coordinate {R m d : ℕ} (hm : 0 < m)
    (t : Fin d → ZMod ((intervalBlock (2^R) (pow_pos (by decide) _)).L*m^d))
    (i : Fin d) (a : ℕ)
    (h : (intervalBlock (2^R) (pow_pos (by decide) _)).Has (radix (2^R) m d t a i)) :
    0 ≤ Int.fract (radix (2^R) m d t a i) ∧
      Int.fract (radix (2^R) m d t a i) < 1/(2 : ℝ)^R := by
  let B := intervalBlock (2^R) (pow_pos (by decide) _)
  let : NeZero (B.L*m^d) := ⟨(Nat.mul_pos B.positive (pow_pos hm d)).ne'⟩
  obtain ⟨lo,hi⟩ := grid_mem B.L (m^d) (t i + (radixCoeff B.L m d i*a : ℕ))
  change 0 ≤ radix (2^R) m d t a i at lo
  change radix (2^R) m d t a i < 1 at hi
  rw [Int.fract_eq_self.mpr ⟨lo,hi⟩]
  refine ⟨lo, ?_⟩
  simpa only [Nat.cast_pow, Nat.cast_ofNat] using intervalBlock_bound (pow_pos (by decide) R) lo h

/-- An interval terminal stage at any polynomial degree. -/
theorem interval_terminal (R k M m d : ℕ) (hk : 2*R < k)
    (hm : 0 < m) (hM : 2^R*M < m^d) :
    ∃ V : Finset ℕ, V ⊆ Icc 1 M ∧ DegreeFree R k V ∧
      (M : ℝ)*(1/(2 : ℝ)^R)^d / ((2 : ℝ)^(2*R-1)*(m : ℝ)^2*d+17) ≤ (V.card : ℝ) := by
  let B := intervalBlock (2^R) (pow_pos (by decide) _)
  let S := 2^(2*R-1)*m^2
  have hs : 0 < S := by dsimp [S]; positivity
  obtain ⟨V,t,l,hV,hB,hb,hd⟩ := band_select B 1 M m d S 1 hm hs {1} (by simp)
  have hD : B.density = 1/(2 : ℝ)^R := by rw [intervalBlock_density]; norm_cast
  have hSr : (S : ℝ) = (2 : ℝ)^(2*R-1)*(m : ℝ)^2 := by norm_cast
  refine ⟨V,hV,?_,by simpa only [hD, hSr, card_singleton, Nat.cast_one, mul_one,
    add_assoc, show (16 : ℝ) + 1 = 17 by norm_num] using hd⟩
  intro a ha h
  let x (i : Fin d) (j : ℕ) := Int.fract (radix B.L m d t (a j) i)
  apply interval_descend (R := R) (r := R) (M := M) (d := d) (m := m) (x := x)
    (l := l+16/(S : ℝ)) (s := fun i => grid B.L (m^d) (t i)) le_rfl hk hm hM
    (fun j hj => (mem_Icc.mp (hV (ha j hj))).2) ?_ ?_ ?_ h
  · intro i j _
    simpa only [Nat.cast_one, one_mul] using residue_radix (Q := 1) B.positive hm t i (a j)
  · exact fun i j hj => interval_coordinate hm t i (a j) (hB _ (ha j hj) i)
  · intro j hj
    obtain ⟨b,hb,he⟩ := hb _ (ha j hj)
    have heq := mem_singleton.mp hb
    subst b
    rw [← hSr]
    simpa only [energy, x, Nat.cast_one, one_mul, mul_one] using he

/-- A quartic interval stage whose energy labels are supplied by an octic-free set. -/
theorem quartic_interval_finite {k : ℕ} (hk : 17 ≤ k) (M m d : ℕ) (hm : 0 < m)
    (hM : 16*M < m^d) (U : Finset ℕ) (hU : U ⊆ Icc 1 (m^2)) (hf : DegreeFree 8 k U) :
    ∃ V : Finset ℕ, V ⊆ Icc 1 M ∧ DegreeFree 4 k V ∧
      (M : ℝ)*(1/16)^d*U.card / ((128*(m : ℝ)^2)*d+256*(m : ℝ)^2+1) ≤ (V.card : ℝ) := by
  let B := intervalBlock 16 (by decide)
  let S := 128*m^2
  have hs : 0 < S := by dsimp [S]; positivity
  let f : ℕ ↪ ℕ := ⟨fun b => 16*b, by
    intro a b e
    change 16*a = 16*b at e
    omega⟩
  have hU' : U.map f ⊆ Icc 1 (16*m^2) := by
    intro b hb
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hb
    obtain ⟨hlo,hhi⟩ := mem_Icc.mp (hU ha)
    apply mem_Icc.mpr
    change 1 ≤ 16*a ∧ 16*a ≤ 16*m^2
    omega
  obtain ⟨V,t,l,hV,hB,hband,hd⟩ := band_select B 1 M m d S (16*m^2) hm hs (U.map f) hU'
  have hD : B.density = 1/16 := intervalBlock_density 16 (by decide)
  have hSr : (S : ℝ) = 128*(m : ℝ)^2 := by simp [S]
  have hS : (0 : ℝ) < S := by exact_mod_cast hs
  have hcard : (M : ℝ)*(1/16)^d*U.card / (128*(m : ℝ)^2*d+256*(m : ℝ)^2+1)
      ≤ (V.card : ℝ) := by
    rw [hD,card_map,hSr] at hd
    push_cast at hd
    convert hd using 1; ring
  refine ⟨V,hV,?_,hcard⟩
  intro a ha h
  let x (i : Fin d) (j : ℕ) := Int.fract (radix B.L m d t (a j) i)
  let E (j : ℕ) := ∑ i, (x i j)^2
  have hchoose (j : ℕ) (hj : j < k) : ∃ b ∈ U,
      l+256*(b : ℝ)/(S : ℝ) ≤ E j ∧ E j < l+256*(b : ℝ)/(S : ℝ)+1/(S : ℝ) := by
    obtain ⟨b,hb,he⟩ := hband _ (ha j hj)
    obtain ⟨v,hv,rfl⟩ := Finset.mem_map.mp hb
    have hc : (16 : ℝ)*(f v : ℕ)/(S : ℝ) = 256*(v : ℝ)/(S : ℝ) := by
      change (16 : ℝ)*↑(16*v : ℕ)/(S : ℝ) = _
      push_cast
      ring
    refine ⟨v,hv,?_⟩
    rw [hc] at he
    simpa only [E, x, energy, Nat.cast_one, one_mul] using he
  let b (j : ℕ) := if hj : j < k then (hchoose j hj).choose else 0
  have hb (j : ℕ) (hj : j < k) : b j ∈ U ∧
      l+256*(b j : ℝ)/(S : ℝ) ≤ E j ∧ E j < l+256*(b j : ℝ)/(S : ℝ)+1/(S : ℝ) := by
    simpa only [b, dif_pos hj] using (hchoose j hj).choose_spec
  have ht (i : Fin d) (j : ℕ) :
      ModOne (x i j) (grid B.L (m^d) (t i) + (1/(m : ℝ)^(i.val+1))*(a j : ℝ)) := by
    simpa only [Nat.cast_one, one_mul] using residue_radix (Q := 1) B.positive hm t i (a j)
  have hx (i : Fin d) (j : ℕ) (hj : j < k) : 0 ≤ x i j ∧ x i j < 1/(2 : ℝ)^4 :=
    interval_coordinate (R := 4) hm t i (a j) (hB _ (ha j hj) i)
  have hlift (i : Fin d) (j : ℕ) (hj : j+5 < k) : diff 5 (x i) j = 0 := by
    exact diff_res_lift (r := 4) (by simpa only [Int.cast_natCast] using fun j (_ : j < k) => ht i j)
      (hx i) (by norm_num) (fun j hj => h j (by omega)) j hj
  have hE (j : ℕ) (hj : j+9 < k) : diff 9 E j = 0 := by
    change diff 9 (fun j => ∑ i, (x i j)^2) j = 0
    rw [diff_sum]
    exact sum_eq_zero fun i _ => square_next 4 j (x i) (fun v hv => hlift i _ (by omega))
  have hlab := hf b (fun j hj => (hb j hj).1)
    (labels_degree (r := 8) hS (by norm_num) (fun j hj => (hb j hj).2)
      (fun j hj => hE j (by omega)))
  apply interval_descend (R := 4) (r := 4) (M := M) (d := d) (m := m) (x := x)
    (l := l+256*(b 0 : ℝ)/(S : ℝ)) (s := fun i => grid B.L (m^d) (t i))
    le_rfl (by omega) hm (by simpa using hM) (fun j hj => (mem_Icc.mp (hV (ha j hj))).2)
    (fun i j _ => ht i j) hx ?_ (fun j hj => h j (by omega))
  intro j hj
  have hh := (hb j hj).2
  rw [hlab j hj] at hh
  change _ ≤ E j ∧ E j < _
  rw [hSr] at hh ⊢
  norm_num at hh ⊢
  exact hh

end Erdos142WaveFive

import OMAStatements.S_oeis_a271775
import Mathlib

/-!
# Positivity of Zhi-Wei Sun's A271775

Every natural number is x²+y²+z²+w² with y≤x, z≤y, z≤w, and square difference x-y.
Credit: @PianothShaveck. Problem by Zhi-Wei Sun. OMA statement by
@Interne52105110. The formal three-square theorem below is from @R0kett's
proof of Erdos1107.erdos_1107.variants.two.R2.H1, building on @amurthy04
and @JamesSlash. The finite-prefix reduction R1 is by @gblacher2 (PR #120703).
Our proof establishes the original statement for all n.

For odd n, rotate a three-square representation of 2n-d^4 using integral
quaternion matrices of scale 231 (or scale 9 on the sphere of 1/81 the
squared radius). A common pair of linear inequalities on each closed triangle
gives an ordered witness with gap d² once n≥38d^4. A separate bitset certificate
checks the exact finite complement. All computations are reduced by the kernel.
-/

-- Extracted from OMA at 4bba6fc08239377ee713bbaa13cf9d9b544fe532.
-- Removed the reduction import and the OMA.solution wrapper. See README.md and LICENSE.

-- Step Erdos1107.erdos_1107.variants.two.R2.H1: Legendre's three-square theorem (sufficiency).
-- Credit: @R0kett (Antigravity Neon 5-Agent Team).
-- Reuses Ankeny's squarefree three-square core (via Dirichlet and Minkowski) from the merged
-- community proof proofs/OeisA241898.conjecture_2.lean by @amurthy04 (PR 1166) and
-- proofs/oeis-a377224.R1.H1.lean by @JamesSlash, adding the strong-induction 4^a reduction
-- and n = 0 case for all natural numbers not of the form 4^a * (8*b + 7).

open MeasureTheory

namespace OMA1107R2H1Legendre

/-- `k` is a sum of three natural squares. -/
def S3 (k : ℕ) : Prop := ∃ x y z : ℕ, x ^ 2 + y ^ 2 + z ^ 2 = k

/-- Reduction of the three-square theorem to squarefree numbers. -/
theorem three_squares_of_squarefree
    (T : ∀ m : ℕ, Squarefree m →
      (m % 8 = 1 ∨ m % 8 = 2 ∨ m % 8 = 3 ∨ m % 8 = 5 ∨ m % 8 = 6) → S3 m) :
    ∀ k : ℕ, (k % 8 = 1 ∨ k % 8 = 2 ∨ k % 8 = 3 ∨ k % 8 = 5 ∨ k % 8 = 6) → S3 k := by
  intro k hk
  obtain ⟨m, s, hsm, hm⟩ := Nat.sq_mul_squarefree k
  have hs : s % 2 = 1 := by
    by_contra hs
    obtain ⟨t, rfl⟩ : ∃ t, s = 2 * t := ⟨s / 2, by omega⟩
    have : k = 4 * (t ^ 2 * m) := by rw [← hsm]; ring
    omega
  have hs8 : s ^ 2 % 8 = 1 := by
    have h8 : s % 8 = 1 ∨ s % 8 = 3 ∨ s % 8 = 5 ∨ s % 8 = 7 := by omega
    rcases h8 with h | h | h | h <;> simp [Nat.pow_mod, h]
  have hmk : m % 8 = k % 8 := by
    rw [← hsm, Nat.mul_mod, hs8]; simp
  obtain ⟨x, y, z, hxyz⟩ := T m hm (by omega)
  exact ⟨s * x, s * y, s * z, by rw [← hsm, ← hxyz]; ring⟩



lemma dvd_of_dvd_sq_add (p : ℕ) [Fact p.Prime] (hp : p % 4 = 3) (m R : ℤ)
    (hmR : (p : ℤ) ∣ m - R ^ 2) (hpm : ¬ (p : ℤ) ∣ m) (e y : ℤ)
    (h : (p : ℤ) ∣ e ^ 2 + m * y ^ 2) : (p : ℤ) ∣ e ∧ (p : ℤ) ∣ y := by
  have hm' : (m : ZMod p) = (R : ZMod p) ^ 2 := by
    have h0 := (ZMod.intCast_zmod_eq_zero_iff_dvd (m - R ^ 2) p).mpr hmR
    push_cast at h0
    linear_combination h0
  have hR : (R : ZMod p) ≠ 0 := by
    intro hR
    apply hpm
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, hm', hR]
    simp
  have h' : (e : ZMod p) ^ 2 + (R : ZMod p) ^ 2 * (y : ZMod p) ^ 2 = 0 := by
    have h0 := (ZMod.intCast_zmod_eq_zero_iff_dvd (e ^ 2 + m * y ^ 2) p).mpr h
    push_cast at h0
    rw [hm'] at h0
    exact h0
  have hy : (y : ZMod p) = 0 := by
    by_contra hy
    have hRy : (R : ZMod p) * (y : ZMod p) ≠ 0 := mul_ne_zero hR hy
    have hsq : IsSquare (-1 : ZMod p) := by
      refine ⟨(e : ZMod p) * ((R : ZMod p) * (y : ZMod p))⁻¹, ?_⟩
      field_simp
      linear_combination -h'
    exact (ZMod.exists_sq_eq_neg_one_iff.mp hsq) hp
  have he : (e : ZMod p) = 0 := by
    rw [hy] at h'
    simpa using h'
  exact ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd e p).mp he,
    (ZMod.intCast_zmod_eq_zero_iff_dvd y p).mp hy⟩

lemma even_padicValNat_sq_add (p : ℕ) [Fact p.Prime] (hp : p % 4 = 3) (m R : ℤ)
    (hmR : (p : ℤ) ∣ m - R ^ 2) (hpm : ¬ (p : ℤ) ∣ m) :
    ∀ (N : ℕ) (e y : ℤ), (N : ℤ) = e ^ 2 + m * y ^ 2 → Even (padicValNat p N) := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro e y hN
    by_cases hN0 : N = 0
    · subst hN0; simp
    by_cases hpN : p ∣ N
    · have hpN' : (p : ℤ) ∣ e ^ 2 + m * y ^ 2 := by rw [← hN]; exact_mod_cast hpN
      obtain ⟨⟨e', rfl⟩, ⟨y', rfl⟩⟩ := dvd_of_dvd_sq_add p hp m R hmR hpm e y hpN'
      have hpp : p.Prime := Fact.out
      have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast hpp.ne_zero
      have hdvd : (p ^ 2 : ℕ) ∣ N := by
        have : ((p ^ 2 : ℕ) : ℤ) ∣ (N : ℤ) :=
          ⟨e' ^ 2 + m * y' ^ 2, by rw [hN]; push_cast; ring⟩
        exact_mod_cast this
      obtain ⟨N', rfl⟩ := hdvd
      have hN'0 : N' ≠ 0 := by rintro rfl; simp at hN0
      have hN' : (N' : ℤ) = e' ^ 2 + m * y' ^ 2 := by
        have h2 : (p : ℤ) ^ 2 * (N' : ℤ) = (p : ℤ) ^ 2 * (e' ^ 2 + m * y' ^ 2) := by
          have := hN; push_cast at this; linear_combination this
        exact mul_left_cancel₀ (pow_ne_zero 2 hp0) h2
      have hlt : N' < p ^ 2 * N' := by
        have h1 : 1 < p ^ 2 := Nat.one_lt_pow (by norm_num) hpp.one_lt
        nlinarith [Nat.pos_of_ne_zero hN'0]
      have hev := ih N' hlt e' y' hN'
      rw [padicValNat.mul (pow_ne_zero 2 hpp.ne_zero) hN'0, padicValNat.prime_pow]
      exact Even.add even_two hev
    · rw [padicValNat.eq_zero_of_not_dvd hpN]; exact Even.zero

lemma form_is_two_squares (m Q : ℕ) (hQ0 : 0 < Q) (hm : Squarefree m) (hQm : m ∣ Q + 1)
    (hQ : ∀ p : ℕ, p.Prime → p % 4 = 3 → ¬ p ∣ Q) (G : ℕ) (R e y : ℤ)
    (h1 : (m : ℤ) = R ^ 2 + G) (h2 : (Q : ℤ) * G = e ^ 2 + m * y ^ 2) (h3 : (m : ℤ) ∣ R - e) :
    ∃ u w : ℕ, G = u ^ 2 + w ^ 2 := by
  rw [Nat.eq_sq_add_sq_iff]
  intro p hp hp4
  obtain ⟨hpp, hpG, hG0⟩ := Nat.mem_primeFactors.mp hp
  have : Fact p.Prime := ⟨hpp⟩
  have hpG' : (p : ℤ) ∣ (G : ℤ) := by exact_mod_cast hpG
  have hprime : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hpp
  have hp0 : (p : ℤ) ≠ 0 := hprime.ne_zero
  have hpm : ¬ (p : ℤ) ∣ m := by
    intro hpm
    have hpR : (p : ℤ) ∣ R := by
      have hR2 : (p : ℤ) ∣ R ^ 2 := by
        have : R ^ 2 = m - G := by linear_combination -h1
        rw [this]; exact dvd_sub hpm hpG'
      exact hprime.dvd_of_dvd_pow hR2
    have hpe : (p : ℤ) ∣ e := by
      have hRe : (p : ℤ) ∣ R - e := dvd_trans hpm h3
      have h := dvd_sub hpR hRe
      simpa using h
    obtain ⟨R', rfl⟩ := hpR
    obtain ⟨e', rfl⟩ := hpe
    obtain ⟨G', hG'⟩ := hpG'
    obtain ⟨m', hm'⟩ := hpm
    have e1 : m' = p * R' ^ 2 + G' := by
      apply mul_left_cancel₀ hp0
      rw [← hm', h1, hG']; ring
    have e2 : G' * (Q - y ^ 2) = p * (e' ^ 2 + R' ^ 2 * y ^ 2) := by
      apply mul_left_cancel₀ hp0
      have h2' := h2
      rw [hG', hm', e1] at h2'
      linear_combination h2'
    have hdvd : (p : ℤ) ∣ G' * (Q - y ^ 2) := ⟨_, e2⟩
    rcases hprime.dvd_or_dvd hdvd with hG'p | hQy
    · have hm'p : (p : ℤ) ∣ m' := by rw [e1]; exact dvd_add (dvd_mul_right _ _) hG'p
      obtain ⟨m'', rfl⟩ := hm'p
      have hsq : p * p ∣ m := by
        have : ((p * p : ℕ) : ℤ) ∣ (m : ℤ) := ⟨m'', by rw [hm']; push_cast; ring⟩
        exact_mod_cast this
      have hu := hm p hsq
      rw [Nat.isUnit_iff] at hu
      exact hpp.one_lt.ne' hu
    · have hQ1 : (p : ℤ) ∣ (Q : ℤ) + 1 := by
        have hmQ : (m : ℤ) ∣ ((Q + 1 : ℕ) : ℤ) := by exact_mod_cast hQm
        have hpm' : (p : ℤ) ∣ (m : ℤ) := ⟨m', hm'⟩
        have := dvd_trans hpm' hmQ
        simpa using this
      have hy1 : (p : ℤ) ∣ y ^ 2 + 1 := by
        have h := dvd_sub hQ1 hQy
        have e : (Q : ℤ) + 1 - (Q - y ^ 2) = y ^ 2 + 1 := by ring
        rwa [e] at h
      have hz : ((y : ZMod p)) ^ 2 + 1 = 0 := by
        have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (y ^ 2 + 1) p).mpr hy1
        push_cast at h; exact h
      have hsq : IsSquare (-1 : ZMod p) := ⟨(y : ZMod p), by linear_combination -hz⟩
      exact (ZMod.exists_sq_eq_neg_one_iff.mp hsq) hp4
  have hmR : (p : ℤ) ∣ m - R ^ 2 := by
    have : (m : ℤ) - R ^ 2 = G := by linear_combination h1
    rw [this]; exact hpG'
  have hev := even_padicValNat_sq_add p hp4 m R hmR hpm (Q * G) e y (by push_cast; exact h2)
  rw [padicValNat.mul hQ0.ne' hG0, padicValNat.eq_zero_of_not_dvd (hQ p hpp hp4), zero_add] at hev
  exact hev



lemma mink (m Q : ℕ) (b : ℤ) (hm0 : 0 < m) (hQ0 : 0 < Q) :
    ∃ x y z : ℤ, ¬(x = 0 ∧ y = 0 ∧ z = 0) ∧
      (Q : ℤ) * (Q * x + b * y + m * z) ^ 2 + (Q * x + b * y) ^ 2 + m * y ^ 2 < 2 * m * Q := by
  classical
  have hQr : (0 : ℝ) < Q := by exact_mod_cast hQ0
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm0
  obtain ⟨a, ha0, ha2⟩ : ∃ a : ℝ, 0 < a ∧ a ^ 2 = Q :=
    ⟨Real.sqrt Q, Real.sqrt_pos.mpr hQr, Real.sq_sqrt hQr.le⟩
  obtain ⟨c, hc0, hc2⟩ : ∃ c : ℝ, 0 < c ∧ c ^ 2 = m :=
    ⟨Real.sqrt m, Real.sqrt_pos.mpr hmr, Real.sq_sqrt hmr.le⟩
  obtain ⟨r, hr0, hr2⟩ : ∃ r : ℝ, 0 < r ∧ r ^ 2 = 2 * m * Q :=
    ⟨Real.sqrt (2 * m * Q), Real.sqrt_pos.mpr (by positivity), Real.sq_sqrt (by positivity)⟩
  let M : Matrix (Fin 3) (Fin 3) ℝ := !![a * Q, a * b, a * m; Q, b, 0; 0, c, 0]
  have hdet : M.det = a * c * m * Q := by
    simp [M, Matrix.det_fin_three]
    ring
  let f : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) := Matrix.toLin' M
  have hfdet : LinearMap.det f = a * c * m * Q := by
    rw [LinearMap.det_toLin', hdet]
  have hdpos : 0 < a * c * m * Q := by positivity
  let g : (Fin 3 → ℝ) →ₗ[ℝ] EuclideanSpace ℝ (Fin 3) :=
    (WithLp.linearEquiv 2 ℝ (Fin 3 → ℝ)).symm.toLinearMap
  let B : Set (Fin 3 → ℝ) := g ⁻¹' (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r)
  let s : Set (Fin 3 → ℝ) := f ⁻¹' B
  have hBvol : volume B = ENNReal.ofReal r ^ 3 * ENNReal.ofReal (Real.pi * 4 / 3) := by
    have h1 := (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage
      (measurableSet_ball (x := (0 : EuclideanSpace ℝ (Fin 3))) (ε := r)).nullMeasurableSet
    rw [EuclideanSpace.volume_ball_fin_three] at h1
    exact h1
  have hsvol : volume s =
      ENNReal.ofReal |(a * c * m * Q)⁻¹| * (ENNReal.ofReal r ^ 3 * ENNReal.ofReal (Real.pi * 4 / 3)) := by
    have h1 := Measure.addHaar_preimage_linearMap (volume : Measure (Fin 3 → ℝ)) (f := f)
      (by rw [hfdet]; exact hdpos.ne') B
    rw [hfdet, hBvol] at h1
    exact h1
  have fund := ZSpan.isAddFundamentalDomain' (Pi.basisFun ℝ (Fin 3)) (volume : Measure (Fin 3 → ℝ))
  have hF : volume (ZSpan.fundamentalDomain (Pi.basisFun ℝ (Fin 3))) = 1 := by
    rw [ZSpan.fundamentalDomain_pi_basisFun, volume_pi, Measure.pi_pi]
    simp
  have h_symm : ∀ v ∈ s, -v ∈ s := by
    intro v hv
    simp only [s, B, Set.mem_preimage, mem_ball_zero_iff, map_neg, norm_neg] at hv ⊢
    exact hv
  have h_conv : Convex ℝ s :=
    ((convex_ball (0 : EuclideanSpace ℝ (Fin 3)) r).linear_preimage g).linear_preimage f
  have hvol : volume (ZSpan.fundamentalDomain (Pi.basisFun ℝ (Fin 3))) *
      2 ^ Module.finrank ℝ (Fin 3 → ℝ) < volume s := by
    rw [hF, hsvol, Module.finrank_fin_fun, one_mul, ← ENNReal.ofReal_pow hr0.le,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    have h8 : (2 : ENNReal) ^ 3 = ENNReal.ofReal 8 := by norm_num
    rw [h8, ENNReal.ofReal_lt_ofReal_iff (by positivity)]
    rw [abs_of_pos (by positivity)]
    have hac : (a * c) ^ 2 = m * Q := by rw [mul_pow, ha2, hc2]; ring
    have hr3 : r ^ 3 = 2 * (a * c) ^ 2 * r := by
      have : r ^ 3 = r ^ 2 * r := by ring
      rw [this, hr2, hac]; ring
    have hrac : 14 / 10 * (a * c) < r := by
      have h0 : 0 < a * c := by positivity
      by_contra hcon
      have hcon' := not_lt.mp hcon
      have h1 : r ^ 2 ≤ (14 / 10 * (a * c)) ^ 2 := by gcongr
      have h2 : (14 / 10 * (a * c)) ^ 2 = 196 / 100 * ((m : ℝ) * Q) := by
        rw [mul_pow, hac]; norm_num
      have hmQ : 0 < (m : ℝ) * Q := by positivity
      rw [hr2, h2] at h1
      nlinarith
    have hpi : (3 : ℝ) < Real.pi := Real.pi_gt_three
    have hden : a * c * m * Q = (a * c) ^ 3 := by
      have : a * c * m * Q = (a * c) * (m * Q) := by ring
      rw [this, ← hac]; ring
    rw [hden, hr3]
    have h0 : 0 < a * c := by positivity
    rw [show ((a * c) ^ 3)⁻¹ * (2 * (a * c) ^ 2 * r * (Real.pi * 4 / 3)) =
      (8 * (r * Real.pi)) / (3 * (a * c)) by field_simp; ring]
    rw [lt_div_iff₀ (by positivity)]
    nlinarith
  have hcount : Countable (Submodule.span ℤ (Set.range (Pi.basisFun ℝ (Fin 3)))).toAddSubgroup := by
    change Countable (Submodule.span ℤ (Set.range (Pi.basisFun ℝ (Fin 3))))
    infer_instance
  obtain ⟨x, hx0, hxs⟩ :=
    exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure fund h_symm h_conv hvol
  have hxmem := x.2
  have hint := ((Pi.basisFun ℝ (Fin 3)).mem_span_iff_repr_mem ℤ (x : Fin 3 → ℝ)).mp hxmem
  obtain ⟨n0, hn0⟩ := hint 0
  obtain ⟨n1, hn1⟩ := hint 1
  obtain ⟨n2, hn2⟩ := hint 2
  rw [Pi.basisFun_repr] at hn0 hn1 hn2
  simp only [algebraMap_int_eq, eq_intCast] at hn0 hn1 hn2
  refine ⟨n0, n1, n2, ?_, ?_⟩
  · rintro ⟨h0, h1, h2⟩
    apply hx0
    apply Subtype.ext
    funext i
    fin_cases i
    · simp [← hn0, h0]
    · simp [← hn1, h1]
    · simp [← hn2, h2]
  · have hnorm : ‖g (f (x : Fin 3 → ℝ))‖ < r := by
      simpa [s, B] using hxs
    have hsq : ‖g (f (x : Fin 3 → ℝ))‖ ^ 2 < r ^ 2 := by
      gcongr
    rw [EuclideanSpace.real_norm_sq_eq, hr2, Fin.sum_univ_three] at hsq
    have e0 : (g (f (x : Fin 3 → ℝ))) 0 = a * Q * n0 + a * b * n1 + a * m * n2 := by
      simp [g, f, M, dotProduct, Fin.sum_univ_three, hn0, hn1, hn2]
    have e1 : (g (f (x : Fin 3 → ℝ))) 1 = Q * n0 + b * n1 := by
      simp [g, f, M, dotProduct, Fin.sum_univ_three, hn0, hn1]
    have e2 : (g (f (x : Fin 3 → ℝ))) 2 = c * n1 := by
      simp [g, f, M, dotProduct, Fin.sum_univ_three, hn1]
    rw [e0, e1, e2] at hsq
    have key : ((Q : ℝ) * (Q * n0 + b * n1 + m * n2) ^ 2 + (Q * n0 + b * n1) ^ 2 + m * n1 ^ 2) <
        2 * m * Q := by
      have : (a * Q * n0 + a * b * n1 + a * m * n2) ^ 2 + (Q * n0 + b * n1) ^ 2 + (c * n1) ^ 2 =
          (Q : ℝ) * (Q * n0 + b * n1 + m * n2) ^ 2 + (Q * n0 + b * n1) ^ 2 + m * n1 ^ 2 := by
        rw [← ha2, ← hc2]; ring
      rw [← this]; exact hsq
    exact_mod_cast key

/-- The heart of the three-square theorem: from the auxiliary data `Q, b, h` to a
representation of the squarefree number `m`. -/
lemma three_squares_core (m Q : ℕ) (b h : ℤ) (hm0 : 0 < m) (hQ0 : 0 < Q) (hm : Squarefree m)
    (hQm : m ∣ Q + 1) (hQ : ∀ p : ℕ, p.Prime → p % 4 = 3 → ¬ p ∣ Q)
    (hb : (Q : ℤ) * h = b ^ 2 + m) : S3 m := by
  obtain ⟨x, y, z, hne, hlt⟩ := mink m Q b hm0 hQ0
  have hQz : (0 : ℤ) < Q := by exact_mod_cast hQ0
  have hmz : (0 : ℤ) < m := by exact_mod_cast hm0
  obtain ⟨e, he⟩ : ∃ e : ℤ, e = Q * x + b * y := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R : ℤ, R = e + m * z := ⟨_, rfl⟩
  obtain ⟨Gi, hGi⟩ : ∃ Gi : ℤ, Gi = Q * x ^ 2 + 2 * b * x * y + h * y ^ 2 := ⟨_, rfl⟩
  have hlt' : (Q : ℤ) * R ^ 2 + e ^ 2 + m * y ^ 2 < 2 * m * Q := by
    rw [hR, he]; exact hlt
  have hQG : (Q : ℤ) * Gi = e ^ 2 + m * y ^ 2 := by
    rw [hGi, he]; linear_combination y ^ 2 * hb
  have hG0 : 0 ≤ Gi := by
    by_contra hneg
    have h1 : (Q : ℤ) * Gi < 0 := mul_neg_of_pos_of_neg hQz (lt_of_not_ge hneg)
    have h2 : 0 ≤ e ^ 2 + (m : ℤ) * y ^ 2 := by positivity
    linarith
  have hF2 : R ^ 2 + Gi < 2 * m := by
    by_contra hcon
    have h1 : (Q : ℤ) * (2 * m) ≤ Q * (R ^ 2 + Gi) :=
      mul_le_mul_of_nonneg_left (not_lt.mp hcon) hQz.le
    nlinarith
  have hFpos : 0 < R ^ 2 + Gi := by
    by_contra hcon
    have hR2 : R ^ 2 = 0 := by nlinarith [sq_nonneg R]
    have hGi0 : Gi = 0 := by nlinarith [sq_nonneg R]
    have hR0 : R = 0 := by simpa using hR2
    have hsum : e ^ 2 + (m : ℤ) * y ^ 2 = 0 := by rw [← hQG, hGi0]; ring
    have hy0 : y = 0 := by
      by_contra hy
      have h1 : 0 < y ^ 2 := by positivity
      have h2 : 0 < (m : ℤ) * y ^ 2 := mul_pos hmz h1
      nlinarith [sq_nonneg e]
    have he0 : e = 0 := by
      rw [hy0] at hsum
      have : e ^ 2 = 0 := by linarith
      simpa using this
    have hx0 : x = 0 := by
      rw [he0, hy0] at he
      have h1 : (Q : ℤ) * x = 0 := by linarith
      rcases mul_eq_zero.mp h1 with h2 | h2
      · exact absurd h2 hQz.ne'
      · exact h2
    have hz0 : z = 0 := by
      rw [hR0, he0] at hR
      have h1 : (m : ℤ) * z = 0 := by linarith
      rcases mul_eq_zero.mp h1 with h2 | h2
      · exact absurd h2 hmz.ne'
      · exact h2
    exact hne ⟨hx0, hy0, hz0⟩
  obtain ⟨k, hk⟩ := hQm
  have hk' : (Q : ℤ) + 1 = m * k := by exact_mod_cast hk
  have hmF : (m : ℤ) ∣ R ^ 2 + Gi := by
    have h1 : (m : ℤ) ∣ Q * (R ^ 2 + Gi) := by
      refine ⟨k * e ^ 2 + 2 * Q * e * z + Q * m * z ^ 2 + y ^ 2, ?_⟩
      rw [hR]
      linear_combination hQG + e ^ 2 * hk'
    have hcop : IsCoprime (m : ℤ) (Q : ℤ) := ⟨k, -1, by linear_combination -hk'⟩
    exact hcop.dvd_of_dvd_mul_left h1
  have hFm : R ^ 2 + Gi = m := by
    obtain ⟨t, ht⟩ := hmF
    have ht0 : 0 < t := by
      by_contra hcon
      have : (m : ℤ) * t ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hmz.le (not_lt.mp hcon)
      linarith
    have ht2 : t < 2 := by
      by_contra hcon
      have : (m : ℤ) * 2 ≤ m * t := mul_le_mul_of_nonneg_left (not_lt.mp hcon) hmz.le
      linarith
    have ht1 : t = 1 := by omega
    rw [ht, ht1, mul_one]
  obtain ⟨G, hG⟩ : ∃ G : ℕ, (G : ℤ) = Gi := ⟨Gi.toNat, Int.toNat_of_nonneg hG0⟩
  obtain ⟨u, w, huw⟩ := form_is_two_squares m Q hQ0 hm ⟨k, hk⟩ hQ G R e y
    (by rw [hG]; exact hFm.symm) (by rw [hG]; exact hQG) ⟨z, by rw [hR]; ring⟩
  refine ⟨R.natAbs, u, w, ?_⟩
  have hcast : ((R.natAbs ^ 2 + u ^ 2 + w ^ 2 : ℕ) : ℤ) = (m : ℤ) := by
    have hG' : (G : ℤ) = (u : ℤ) ^ 2 + (w : ℤ) ^ 2 := by exact_mod_cast huw
    push_cast
    rw [sq_abs]
    linarith
  exact_mod_cast hcast

/-- A square root of `-m` modulo `q` gives an integer `b` with `q ∣ b ^ 2 + m`. -/
lemma exists_sq_add_dvd (q : ℕ) (m : ℤ) (hsq : IsSquare ((-m : ℤ) : ZMod q)) :
    ∃ b : ℤ, (q : ℤ) ∣ b ^ 2 + m := by
  obtain ⟨r, hr⟩ := hsq
  obtain ⟨b, rfl⟩ := ZMod.intCast_surjective r
  refine ⟨b, ?_⟩
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast at hr ⊢
  linear_combination -hr

/-- If `m ∣ a + 1` then the Jacobi symbols of `a` and `-1` over `m` agree. -/
lemma jacobi_eq_neg_one (a : ℤ) (m : ℕ) (hdvd : (m : ℤ) ∣ a + 1) :
    jacobiSym a m = jacobiSym (-1) m := by
  apply jacobiSym.mod_left'
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero]
  apply Int.emod_eq_zero_of_dvd
  have : a - -1 = a + 1 := by ring
  rw [this]; exact hdvd

/-- Case `m ≡ 1 (mod 4)`. -/
lemma exists_aux_one (m : ℕ) (hm4 : m % 4 = 1) :
    ∃ (Q : ℕ) (b h : ℤ), 0 < Q ∧ m ∣ Q + 1 ∧ (∀ p : ℕ, p.Prime → p % 4 = 3 → ¬ p ∣ Q) ∧
      (Q : ℤ) * h = b ^ 2 + m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = 4 * j + 1 := ⟨m / 4, by omega⟩
  have hcop : IsCoprime (8 * (j : ℤ) + 1) ((4 * (4 * j + 1) : ℕ) : ℤ) :=
    ⟨-(8 * j + 3), 4 * j + 1, by push_cast; ring⟩
  obtain ⟨q, -, hq, hqc⟩ := Nat.forall_exists_prime_gt_and_zmodEq 0 (by omega) hcop
  obtain ⟨t, ht⟩ := Int.modEq_iff_dvd.mp hqc
  push_cast at ht
  obtain ⟨T, hT⟩ : ∃ T : ℤ, T = (4 * j + 1) * t := ⟨_, rfl⟩
  have hq4 : q % 4 = 1 := by
    have : (q : ℤ) = 8 * j + 1 - 4 * T := by rw [hT]; linear_combination -ht
    omega
  have hdvd : ((4 * j + 1 : ℕ) : ℤ) ∣ (q : ℤ) + 1 :=
    ⟨2 - 4 * t, by push_cast; linear_combination -ht⟩
  have : Fact q.Prime := ⟨hq⟩
  have hqodd : Odd q := Nat.odd_iff.mpr (by omega)
  have hmodd : Odd (4 * j + 1) := Nat.odd_iff.mpr (by omega)
  have hJ : jacobiSym (-((4 * j + 1 : ℕ) : ℤ)) q = 1 := by
    have h1 : -((4 * j + 1 : ℕ) : ℤ) = (-1) * ((4 * j + 1 : ℕ) : ℤ) := by ring
    rw [h1, jacobiSym.mul_left, jacobiSym.at_neg_one hqodd, ZMod.χ₄_nat_one_mod_four hq4,
      jacobiSym.quadratic_reciprocity_one_mod_four' hmodd hq4,
      jacobi_eq_neg_one _ _ hdvd, jacobiSym.at_neg_one hmodd,
      ZMod.χ₄_nat_one_mod_four (by omega)]
    norm_num
  obtain ⟨b, h, hbh⟩ := exists_sq_add_dvd q _ (ZMod.isSquare_of_jacobiSym_eq_one hJ)
  refine ⟨q, b, h, hq.pos, ?_, ?_, by rw [hbh]⟩
  · have : ((4 * j + 1 : ℕ) : ℤ) ∣ ((q + 1 : ℕ) : ℤ) := by push_cast; push_cast at hdvd; exact hdvd
    exact_mod_cast this
  · intro p hp hp4 hpq
    have := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
    omega

/-- Case `m ≡ 2 (mod 4)`. -/
lemma exists_aux_two (m : ℕ) (hm4 : m % 4 = 2) :
    ∃ (Q : ℕ) (b h : ℤ), 0 < Q ∧ m ∣ Q + 1 ∧ (∀ p : ℕ, p.Prime → p % 4 = 3 → ¬ p ∣ Q) ∧
      (Q : ℤ) * h = b ^ 2 + m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = 4 * j + 2 := ⟨m / 4, by omega⟩
  have hcop : IsCoprime (4 * (j : ℤ) + 1) ((4 * (4 * j + 2) : ℕ) : ℤ) :=
    ⟨4 * j + 1, -j, by push_cast; ring⟩
  obtain ⟨q, -, hq, hqc⟩ := Nat.forall_exists_prime_gt_and_zmodEq 0 (by omega) hcop
  obtain ⟨t, ht⟩ := Int.modEq_iff_dvd.mp hqc
  push_cast at ht
  obtain ⟨T, hT⟩ : ∃ T : ℤ, T = (2 * j + 1) * t := ⟨_, rfl⟩
  have hqT : (q : ℤ) = 4 * j + 1 - 8 * T := by rw [hT]; linear_combination -ht
  have hq4 : q % 4 = 1 := by omega
  have hdvd : ((4 * j + 2 : ℕ) : ℤ) ∣ (q : ℤ) + 1 :=
    ⟨1 - 4 * t, by push_cast; linear_combination -ht⟩
  have hdvd1 : ((2 * j + 1 : ℕ) : ℤ) ∣ (q : ℤ) + 1 :=
    ⟨2 * (1 - 4 * t), by push_cast; linear_combination -ht⟩
  have : Fact q.Prime := ⟨hq⟩
  have hqodd : Odd q := Nat.odd_iff.mpr (by omega)
  have hm1odd : Odd (2 * j + 1) := Nat.odd_iff.mpr (by omega)
  have hJ : jacobiSym (-((4 * j + 2 : ℕ) : ℤ)) q = 1 := by
    have h1 : -((4 * j + 2 : ℕ) : ℤ) = (-1) * (2 * ((2 * j + 1 : ℕ) : ℤ)) := by push_cast; ring
    rw [h1, jacobiSym.mul_left, jacobiSym.mul_left, jacobiSym.at_neg_one hqodd,
      ZMod.χ₄_nat_one_mod_four hq4, jacobiSym.at_two hqodd,
      jacobiSym.quadratic_reciprocity_one_mod_four' hm1odd hq4,
      jacobi_eq_neg_one _ _ hdvd1, jacobiSym.at_neg_one hm1odd,
      ZMod.χ₈_nat_eq_if_mod_eight, ZMod.χ₄_nat_eq_if_mod_four]
    have hj : j % 2 = 0 ∨ j % 2 = 1 := by omega
    rcases hj with hj | hj
    · have e1 : q % 8 = 1 := by omega
      have e2 : (2 * j + 1) % 4 = 1 := by omega
      have e3 : q % 2 = 1 := by omega
      have e4 : (2 * j + 1) % 2 = 1 := by omega
      simp [e1, e2, e3, e4]
    · have e1 : q % 8 = 5 := by omega
      have e2 : (2 * j + 1) % 4 = 3 := by omega
      have e3 : q % 2 = 1 := by omega
      have e4 : (2 * j + 1) % 2 = 1 := by omega
      simp [e1, e2, e3, e4]
  obtain ⟨b, h, hbh⟩ := exists_sq_add_dvd q _ (ZMod.isSquare_of_jacobiSym_eq_one hJ)
  refine ⟨q, b, h, hq.pos, ?_, ?_, by rw [hbh]⟩
  · have : ((4 * j + 2 : ℕ) : ℤ) ∣ ((q + 1 : ℕ) : ℤ) := by push_cast; push_cast at hdvd; exact hdvd
    exact_mod_cast this
  · intro p hp hp4 hpq
    have := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
    omega

/-- Case `m ≡ 3 (mod 8)`. -/
lemma exists_aux_three (m : ℕ) (hm8 : m % 8 = 3) :
    ∃ (Q : ℕ) (b h : ℤ), 0 < Q ∧ m ∣ Q + 1 ∧ (∀ p : ℕ, p.Prime → p % 4 = 3 → ¬ p ∣ Q) ∧
      (Q : ℤ) * h = b ^ 2 + m := by
  obtain ⟨j, rfl⟩ : ∃ j, m = 8 * j + 3 := ⟨m / 8, by omega⟩
  have hcop : IsCoprime (4 * (j : ℤ) + 1) ((4 * (8 * j + 3) : ℕ) : ℤ) :=
    ⟨8 * j + 1, -j, by push_cast; ring⟩
  obtain ⟨q, -, hq, hqc⟩ := Nat.forall_exists_prime_gt_and_zmodEq 0 (by omega) hcop
  obtain ⟨t, ht⟩ := Int.modEq_iff_dvd.mp hqc
  push_cast at ht
  obtain ⟨T, hT⟩ : ∃ T : ℤ, T = (8 * j + 3) * t := ⟨_, rfl⟩
  have hqT : (q : ℤ) = 4 * j + 1 - 4 * T := by rw [hT]; linear_combination -ht
  have hq4 : q % 4 = 1 := by omega
  have hdvd : ((8 * j + 3 : ℕ) : ℤ) ∣ 2 * (q : ℤ) + 1 :=
    ⟨1 - 8 * t, by push_cast; linear_combination -2 * ht⟩
  have : Fact q.Prime := ⟨hq⟩
  have hqodd : Odd q := Nat.odd_iff.mpr (by omega)
  have hmodd : Odd (8 * j + 3) := Nat.odd_iff.mpr (by omega)
  have hJq : jacobiSym (q : ℤ) (8 * j + 3) = 1 := by
    have h2 : jacobiSym (2 * (q : ℤ)) (8 * j + 3) = jacobiSym (-1) (8 * j + 3) :=
      jacobi_eq_neg_one _ _ hdvd
    rw [jacobiSym.mul_left, jacobiSym.at_two hmodd, jacobiSym.at_neg_one hmodd,
      ZMod.χ₈_nat_eq_if_mod_eight, ZMod.χ₄_nat_eq_if_mod_four] at h2
    have e1 : (8 * j + 3) % 8 = 3 := by omega
    have e2 : (8 * j + 3) % 4 = 3 := by omega
    have e3 : (8 * j + 3) % 2 = 1 := by omega
    simp [e1, e2, e3] at h2
    linarith
  have hJ : jacobiSym (-((8 * j + 3 : ℕ) : ℤ)) q = 1 := by
    have h1 : -((8 * j + 3 : ℕ) : ℤ) = (-1) * ((8 * j + 3 : ℕ) : ℤ) := by ring
    rw [h1, jacobiSym.mul_left, jacobiSym.at_neg_one hqodd, ZMod.χ₄_nat_one_mod_four hq4,
      jacobiSym.quadratic_reciprocity_one_mod_four' hmodd hq4, hJq]
    norm_num
  obtain ⟨b0, hb0⟩ := exists_sq_add_dvd q _ (ZMod.isSquare_of_jacobiSym_eq_one hJ)
  -- make `b` odd
  obtain ⟨b, hbodd, hb⟩ : ∃ b : ℤ, b % 2 = 1 ∧ (q : ℤ) ∣ b ^ 2 + ((8 * j + 3 : ℕ) : ℤ) := by
    by_cases hpar : b0 % 2 = 1
    · exact ⟨b0, hpar, hb0⟩
    · refine ⟨b0 + q, by omega, ?_⟩
      obtain ⟨c, hc⟩ := hb0
      exact ⟨c + 2 * b0 + q, by linear_combination hc⟩
  have h2dvd : (2 : ℤ) ∣ b ^ 2 + ((8 * j + 3 : ℕ) : ℤ) := by
    obtain ⟨k, hk⟩ : ∃ k, b = 2 * k + 1 := ⟨b / 2, by omega⟩
    exact ⟨2 * k ^ 2 + 2 * k + 4 * j + 2, by rw [hk]; push_cast; ring⟩
  have hcop2 : IsCoprime (2 : ℤ) (q : ℤ) := by
    obtain ⟨s, hs⟩ : ∃ s : ℤ, (q : ℤ) = 2 * s + 1 := ⟨(q : ℤ) / 2, by omega⟩
    exact ⟨-s, 1, by rw [hs]; ring⟩
  obtain ⟨h, hh⟩ := hcop2.mul_dvd h2dvd hb
  refine ⟨2 * q, b, h, by have := hq.pos; omega, ?_, ?_, by push_cast at hh ⊢; linarith⟩
  · have : ((8 * j + 3 : ℕ) : ℤ) ∣ ((2 * q + 1 : ℕ) : ℤ) := by
      push_cast; push_cast at hdvd; exact hdvd
    exact_mod_cast this
  · intro p hp hp4 hpq
    rcases (Nat.Prime.dvd_mul hp).mp hpq with h2 | h2
    · have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h2
      omega
    · have := (Nat.prime_dvd_prime_iff_eq hp hq).mp h2
      omega

/-- **Legendre's three-square theorem** for squarefree numbers. -/
theorem three_squares_squarefree (m : ℕ) (hm : Squarefree m)
    (h8 : m % 8 = 1 ∨ m % 8 = 2 ∨ m % 8 = 3 ∨ m % 8 = 5 ∨ m % 8 = 6) : S3 m := by
  have hm0 : 0 < m := by omega
  have hcases : m % 4 = 1 ∨ m % 4 = 2 ∨ m % 8 = 3 := by omega
  rcases hcases with h | h | h
  · obtain ⟨Q, b, c, hQ0, hQm, hQ, hb⟩ := exists_aux_one m h
    exact three_squares_core m Q b c hm0 hQ0 hm hQm hQ hb
  · obtain ⟨Q, b, c, hQ0, hQm, hQ, hb⟩ := exists_aux_two m h
    exact three_squares_core m Q b c hm0 hQ0 hm hQm hQ hb
  · obtain ⟨Q, b, c, hQ0, hQm, hQ, hb⟩ := exists_aux_three m h
    exact three_squares_core m Q b c hm0 hQ0 hm hQm hQ hb



/-- Full sufficiency of Legendre's three-square theorem for all `n : ℕ`. -/
theorem legendre_three_squares :
    ∀ n : ℕ, (∀ a b : ℕ, n ≠ 4 ^ a * (8 * b + 7)) → S3 n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hne
    rcases n.eq_zero_or_pos with rfl | hpos
    · exact ⟨0, 0, 0, by norm_num⟩
    by_cases h4 : 4 ∣ n
    · obtain ⟨m, rfl⟩ := h4
      have hm_lt : m < 4 * m := by omega
      have hm_ne : ∀ a b : ℕ, m ≠ 4 ^ a * (8 * b + 7) := by
        intro a b hm
        apply hne (a + 1) b
        rw [hm, pow_succ]
        ring
      obtain ⟨x, y, z, hxyz⟩ := ih m hm_lt hm_ne
      exact ⟨2 * x, 2 * y, 2 * z, by linarith [hxyz]⟩
    · have hmod8 : n % 8 = 1 ∨ n % 8 = 2 ∨ n % 8 = 3 ∨ n % 8 = 5 ∨ n % 8 = 6 := by
        have hnot4 : n % 4 ≠ 0 := fun h0 => h4 (Nat.dvd_of_mod_eq_zero h0)
        have hnot7 : n % 8 ≠ 7 := by
          intro h7
          apply hne 0 (n / 8)
          simp only [pow_zero, one_mul]
          omega
        omega
      exact three_squares_of_squarefree three_squares_squarefree n hmod8

end OMA1107R2H1Legendre

namespace A271775

/-- The witness predicate of OMA's A271775 statement. -/
def Good (n : ℕ) : Prop :=
  ∃ x y z w : ℕ,
    n = x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 ∧ y ≤ x ∧ z ≤ y ∧ z ≤ w ∧ IsSquare (x - y)

def ThreeSquaresSuffices : Prop :=
  ∀ n : ℕ, (∀ j u : ℕ, n ≠ 4 ^ j * (8 * u + 7)) →
    ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n

private theorem ordered_three {n : ℕ} (h : ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n) :
    ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n ∧ c ≤ b ∧ b ≤ a := by
  obtain ⟨a, b, c, h⟩ := h
  rcases le_total a b with hab | hba <;>
    rcases le_total a c with hac | hca <;>
    rcases le_total b c with hbc | hcb
  all_goals
    first
    | exact ⟨a, b, c, h, by omega, by omega⟩
    | exact ⟨a, c, b, by linarith, by omega, by omega⟩
    | exact ⟨b, a, c, by linarith, by omega, by omega⟩
    | exact ⟨b, c, a, by linarith, by omega, by omega⟩
    | exact ⟨c, a, b, by linarith, by omega, by omega⟩
    | exact ⟨c, b, a, by linarith, by omega, by omega⟩

theorem good_sixteen_mul {n : ℕ} (h : Good n) : Good (16 * n) := by
  obtain ⟨x, y, z, w, hn, hyx, hzy, hzw, r, hr⟩ := h
  refine ⟨4*x, 4*y, 4*z, 4*w, ?_, by omega, by omega, by omega, 2*r, ?_⟩
  · rw [hn]
    ring
  · have hs : 4*x - 4*y = 4*(x-y) := by omega
    rw [hs, hr]
    ring

private theorem good_double {m : ℕ}
    (h : ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = m) : Good (2*m) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ := ordered_three h
  refine ⟨a, a, b-c, b+c, ?_, le_rfl, by omega, by omega, 0, by simp⟩
  have hb : b = (b-c) + c := by omega
  calc
    2*m = 2*a^2 + 2*b^2 + 2*c^2 := by linarith
    _ = a^2 + a^2 + (b-c)^2 + (b+c)^2 := by
      conv_lhs => rw [hb]
      conv_rhs => rw [show b+c = (b-c)+2*c by omega]
      ring

private theorem not_exception {n : ℕ} (h4 : n % 4 ≠ 0) (h8 : n % 8 ≠ 7) :
    ∀ j u : ℕ, n ≠ 4 ^ j * (8*u+7) := by
  intro j u heq
  cases j with
  | zero =>
    simp at heq
    omega
  | succ j =>
    rw [pow_succ, mul_assoc, mul_comm 4, ← mul_assoc, mul_comm _ 4] at heq
    omega

private theorem sq_residue (a : ℕ) :
    a ^ 2 % 8 = 0 ∨ a ^ 2 % 8 = 4 ∨ (a ^ 2 % 8 = 1 ∧ a % 2 = 1) := by
  have h : a % 8 < 8 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 8 % 2 := by omega
  rw [Nat.pow_mod a 2 8, he]
  generalize a % 8 = r at *
  interval_cases r <;> decide

private theorem order_residue3 {a b c u : ℕ} (h : a^2 + b^2 + c^2 = 32*u+27) :
    a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have hmod : (a^2 % 8 + b^2 % 8 + c^2 % 8) % 8 = 3 := by omega
  rcases sq_residue a with ha | ha | ha <;>
    rcases sq_residue b with hb | hb | hb <;>
    rcases sq_residue c with hc | hc | hc <;> omega

private theorem positive_residue6 {a b c u : ℕ} (h : a^2 + b^2 + c^2 = 8*u+6) : 0 < c := by
  by_contra hc
  have hc0 : c = 0 := by omega
  simp [hc0] at h
  have hmod : (a^2 % 8 + b^2 % 8) % 8 = 6 := by omega
  rcases sq_residue a with ha | ha | ha <;>
    rcases sq_residue b with hb | hb | hb <;> omega

private theorem good_exception_even_base (legendre : ThreeSquaresSuffices) (u : ℕ) :
    Good (2 * (8*u+7)) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ :=
    ordered_three (legendre (32*u+27) (not_exception (by omega) (by omega)))
  obtain ⟨ha, hb, hc⟩ := order_residue3 hsum
  let x := (a+1)/2
  let y := (a-1)/2
  let z := (b-c)/2
  let w := (b+c)/2
  have hgap : x - y = 1 := by dsimp [x, y]; omega
  have hyx : y ≤ x := by dsimp [x, y]; omega
  have hzy : z ≤ y := by dsimp [z, y]; omega
  have hzw : z ≤ w := by dsimp [z, w]; omega
  have hsa : a = x + y := by dsimp [x, y]; omega
  have hsb : b = w + z := by dsimp [w, z]; omega
  have hsc : w = c + z := by dsimp [w, z]; omega
  have hxy : x = y + 1 := by omega
  refine ⟨x, y, z, w, ?_, hyx, hzy, hzw, 1, by simpa using hgap⟩
  rw [hsa, hsb, hsc, hxy] at hsum
  rw [hxy, hsc]
  linarith only [hsum]

private theorem good_exception_odd_base (legendre : ThreeSquaresSuffices) (u : ℕ) :
    Good (2 * (4 * (8*u+7))) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ :=
    ordered_three (legendre (8*u+6) (not_exception (by omega) (by omega)))
  have hc := positive_residue6 hsum
  let y := a-1
  let z := b-c
  have hay : a = y+1 := by dsimp [y]; omega
  have hbz : b = z+c := by dsimp [z]; omega
  refine ⟨2*(a+1), 2*y, 2*z, 2*(b+c), ?_, by omega, ?_, ?_, 2, ?_⟩
  · rw [hay, hbz] at hsum ⊢
    linarith only [hsum]
  · dsimp [y, z]
    omega
  · dsimp [z]
    omega
  · norm_num
    omega

private theorem good_exception (legendre : ThreeSquaresSuffices) (j u : ℕ) :
    Good (2 * (4^j * (8*u+7))) := by
  induction j using Nat.strong_induction_on with
  | h j ih =>
    match j with
    | 0 => simpa using good_exception_even_base legendre u
    | 1 => simpa using good_exception_odd_base legendre u
    | k+2 =>
      convert good_sixteen_mul (ih k (by omega)) using 1
      rw [pow_add]
      ring

theorem good_even_of_three_squares (legendre : ThreeSquaresSuffices) (n : ℕ)
    (hn : Even n) : Good n := by
  obtain ⟨m, hm⟩ := hn
  rw [show n = 2*m by omega]
  by_cases h : ∃ j u : ℕ, m = 4^j * (8*u+7)
  · obtain ⟨j, u, rfl⟩ := h
    exact good_exception legendre j u
  · exact good_double (legendre m (fun j u hm => h ⟨j, u, hm⟩))

theorem good_even (n : ℕ) (hn : Even n) : Good n :=
  good_even_of_three_squares OMA1107R2H1Legendre.legendre_three_squares n hn

end A271775

namespace A271775

/-- OMA witness with a prescribed difference. -/
def GoodWithGap (n d : ℕ) : Prop :=
  ∃ x y z w : ℕ,
    n = x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 ∧ y ≤ x ∧ z ≤ y ∧ z ≤ w ∧ x - y = d

theorem GoodWithGap.good {n d : ℕ} (h : GoodWithGap n d) (hd : IsSquare d) : Good n := by
  obtain ⟨x, y, z, w, hn, hyx, hzy, hzw, hgap⟩ := h
  exact ⟨x, y, z, w, hn, hyx, hzy, hzw, hgap ▸ hd⟩


end A271775

namespace A271775

/-- Absolute difference in natural numbers. -/
def dist (a b : ℕ) : ℕ := a - b + (b - a)

theorem goodWithGap_of_margin {n a b c g : ℕ}
    (hs : a^2+b^2+c^2+g^2 = 2*n)
    (ha : a % 2 = g % 2) (hbc : b % 2 = c % 2)
    (hm : g + dist b c ≤ a) : GoodWithGap n g := by
  wlog hcb : c ≤ b generalizing b c
  · exact this (by linarith only [hs]) hbc.symm (by simpa [dist, add_comm] using hm) (by omega)
  let x := (a+g)/2
  let y := (a-g)/2
  let z := (b-c)/2
  let w := (b+c)/2
  have hm' : g + (b-c) ≤ a := by unfold dist at hm; omega
  have hxy : x = y+g := by dsimp [x, y]; omega
  have hsa : a = x+y := by dsimp [x, y]; omega
  have hsb : b = w+z := by dsimp [w, z]; omega
  have hsc : w = c+z := by dsimp [w, z]; omega
  have hzy : z ≤ y := by dsimp [z, y]; omega
  have hzw : z ≤ w := by dsimp [z, w]; omega
  refine ⟨x, y, z, w, ?_, by omega, hzy, hzw, by omega⟩
  rw [hsa, hsb, hsc, hxy] at hs
  rw [hxy, hsc]
  linarith only [hs]

theorem fourth_mod_eight (a : ℕ) : a^4 % 8 = a % 2 := by
  have h : a % 8 < 8 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 8 % 2 := by omega
  rw [Nat.pow_mod a 4 8, he]
  generalize a % 8 = r at *
  interval_cases r <;> decide

theorem sq_mod_four (a : ℕ) : a^2 % 4 = a % 2 := by
  have h : a % 4 < 4 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 4 % 2 := by omega
  rw [Nat.pow_mod a 2 4, he]
  generalize a % 4 = r at *
  interval_cases r <;> decide

theorem admissible {L : ℕ} (h4 : L % 4 ≠ 0) (h8 : L % 8 ≠ 7) :
    ∀ j u : ℕ, L ≠ 4^j*(8*u+7) := by
  intro j u heq
  cases j with
  | zero =>
    simp at heq
    omega
  | succ j =>
    rw [pow_succ, mul_assoc, mul_comm 4, ← mul_assoc, mul_comm _ 4] at heq
    omega

theorem parity_order {L d : ℕ} (hL : (L%4+d%2)%4 = 2)
    (h : ∃ a b c : ℕ, a^2+b^2+c^2 = L) :
    ∃ a b c : ℕ, a^2+b^2+c^2 = L ∧ a%2 = d%2 ∧ b%2 = c%2 ∧ c ≤ b := by
  obtain ⟨a, b, c, hs⟩ := h
  have hm : (a^2%4+b^2%4+c^2%4+d%2)%4 = 2 := by omega
  simp only [sq_mod_four] at hm
  have hp : (a%2 = d%2 ∧ b%2 = c%2) ∨ (b%2 = d%2 ∧ a%2 = c%2) ∨
      (c%2 = d%2 ∧ a%2 = b%2) := by omega
  rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rcases le_total c b with hcb | hbc
    · exact ⟨a, b, c, hs, h1, h2, hcb⟩
    · exact ⟨a, c, b, by linarith only [hs], h1, h2.symm, hbc⟩
  · rcases le_total c a with hca | hac
    · exact ⟨b, a, c, by linarith only [hs], h1, h2, hca⟩
    · exact ⟨b, c, a, by linarith only [hs], h1, h2.symm, hac⟩
  · rcases le_total b a with hba | hab
    · exact ⟨c, a, b, by linarith only [hs], h1, h2, hba⟩
    · exact ⟨c, b, a, by linarith only [hs], h1, h2.symm, hab⟩


end A271775

namespace A271775

def SplitAt (p M : ℕ) : Prop :=
  ∃ r : Fin p, 0 < r.val ∧ (r.val^2 + M) % p = 0

theorem splitAt_iff {p M : ℕ} :
    SplitAt p M ↔ ∃ r : ℕ, 0 < r ∧ r < p ∧ (r^2 + M) % p = 0 := by
  constructor
  · rintro ⟨r, hr, hz⟩
    exact ⟨r.val, hr, r.isLt, hz⟩
  · rintro ⟨r, hr, hp, hz⟩
    exact ⟨⟨r, hp⟩, hr, hz⟩

def ModularTest (M : ℕ) : Prop :=
  SplitAt 3 M ∧ SplitAt 7 M ∧ SplitAt 11 M

instance (p M : ℕ) : Decidable (SplitAt p M) :=
  inferInstanceAs (Decidable (∃ r : Fin p, 0 < r.val ∧ (r.val^2 + M) % p = 0))

instance (M : ℕ) : Decidable (ModularTest M) :=
  inferInstanceAs (Decidable (SplitAt 3 M ∧ SplitAt 7 M ∧ SplitAt 11 M))

def PreservesParity (a b c A B C : ℕ) : Prop :=
  A % 2 = a % 2 ∧ B % 2 = b % 2 ∧ C % 2 = c % 2

def ModularGeometry : Prop :=
  ∀ a b c : ℕ, c ≤ b → ModularTest (a^2 + b^2 + c^2) →
    ∃ A B C : ℕ, A^2 + B^2 + C^2 = a^2 + b^2 + c^2 ∧
      PreservesParity a b c A B C ∧ max a b ≤ 5 * (A - dist B C)

def ScaledGeometry : Prop :=
  ∀ a b c : ℕ, c ≤ b →
    ∃ A B C : ℕ, A^2 + B^2 + C^2 = 81 * (a^2 + b^2 + c^2) ∧
      PreservesParity a b c A B C ∧ 9 * max a b ≤ 5 * (A - dist B C)

private theorem initialTriple {n d k L : ℕ} (hn : Odd n)
    (hk : k % 8 = 1) (hs : k * L + d^4 = 2*n) :
    ∃ a b c : ℕ, a^2 + b^2 + c^2 = L ∧ a%2 = d%2 ∧ b%2 = c%2 ∧ c ≤ b := by
  have hr : (2*n)%8 = (L%8 + d%2)%8 := by
    rw [← hs, Nat.add_mod, Nat.mul_mod, hk, fourth_mod_eight]
    simp
  obtain ⟨t, ht⟩ := hn
  have hodd : (2*n)%8 = 2 ∨ (2*n)%8 = 6 := by omega
  have hparity : (L%4+d%2)%4 = 2 := by omega
  have h4 : L%4 ≠ 0 := by omega
  have h8 : L%8 ≠ 7 := by omega
  exact parity_order hparity
    (OMA1107R2H1Legendre.legendre_three_squares L (admissible h4 h8))

private theorem norm_le_max {a b c : ℕ} (hc : c ≤ b) :
    a^2 + b^2 + c^2 ≤ 3 * (max a b)^2 := by
  have ha := Nat.pow_le_pow_left (le_max_left a b) 2
  have hb := Nat.pow_le_pow_left (le_max_right a b) 2
  have hcc := Nat.pow_le_pow_left (hc.trans (le_max_right a b)) 2
  omega

private theorem goodWithGap_of_geometry {n d k a b c A B C : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hc : c ≤ b)
    (hs : k^2 * (a^2+b^2+c^2) + d^4 = 2*n)
    (hs' : A^2+B^2+C^2 = k^2 * (a^2+b^2+c^2))
    (ha : a%2 = d%2) (hb : b%2 = c%2)
    (hp : PreservesParity a b c A B C) (hm : k * max a b ≤ 5 * (A-dist B C)) :
    GoodWithGap n (d^2) := by
  have hnorm := Nat.mul_le_mul_left (k^2) (norm_le_max (a := a) hc)
  have hscaled : k^2*(a^2+b^2+c^2) ≤ 3*(k*max a b)^2 :=
    hnorm.trans_eq (by ring)
  have hmass : 75*d^4 ≤ k^2*(a^2+b^2+c^2) := by omega
  have hmpos : 0 < k*max a b := by
    by_contra! h
    have hz : k*max a b = 0 := by omega
    rw [hz] at hscaled
    have : 0 < n := hn.pos
    change k^2*(a^2+b^2+c^2) ≤ 0 at hscaled
    omega
  have hdist : dist B C ≤ A := by omega
  have hsquare : k^2*(a^2+b^2+c^2) ≤ 75*(A-dist B C)^2 := by
    calc
      _ ≤ 3*(k*max a b)^2 := hscaled
      _ ≤ 3*(5*(A-dist B C))^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hm 2)
      _ = _ := by ring
  have hgap : d^2 ≤ A-dist B C := by
    by_contra! he
    have ht := Nat.pow_lt_pow_left he (by decide : 2 ≠ 0)
    rw [← pow_mul] at ht
    change (A-dist B C)^2 < d^4 at ht
    omega
  obtain ⟨hpA, hpB, hpC⟩ := hp
  have hd := sq_mod_four d
  apply goodWithGap_of_margin (a := A) (b := B) (c := C)
  · rw [← pow_mul, hs']
    exact hs
  · omega
  · omega
  · omega

theorem goodWithGap_of_modular_residual (geom : ModularGeometry) {n d : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hM : ModularTest (2*n-d^4)) :
    GoodWithGap n (d^2) := by
  let M := 2*n-d^4
  have hs : M + d^4 = 2*n := by dsimp [M]; omega
  obtain ⟨a,b,c,hL,ha,hb,hc⟩ := initialTriple hn (k := 1) (by decide)
    (by simpa only [one_mul] using hs)
  obtain ⟨A,B,C,hs',hp,hm⟩ := geom a b c hc (by simpa only [hL] using hM)
  exact goodWithGap_of_geometry (k := 1) hn hsize hc
    (by simpa only [one_pow, one_mul, hL] using hs)
    (by simpa only [one_pow, one_mul] using hs') ha hb hp (by simpa only [one_mul] using hm)

theorem goodWithGap_of_residual_dvd_81 (geom : ScaledGeometry) {n d : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hM : 81 ∣ 2*n-d^4) :
    GoodWithGap n (d^2) := by
  obtain ⟨L,hL⟩ := hM
  have hs : 81*L + d^4 = 2*n := by omega
  obtain ⟨a,b,c,hL',ha,hb,hc⟩ := initialTriple hn (by decide : 81 % 8 = 1) hs
  obtain ⟨A,B,C,hs',hp,hm⟩ := geom a b c hc
  exact goodWithGap_of_geometry (k := 9) hn hsize hc
    (by simpa only [hL', show (9 : ℕ)^2 = 81 by decide] using hs) hs' ha hb hp hm

theorem good_odd_of_residual (modular : ModularGeometry) (scaled : ScaledGeometry)
    {n d : ℕ} (hn : Odd n) (hsize : 38*d^4 ≤ n)
    (hM : ModularTest (2*n-d^4) ∨ 81 ∣ 2*n-d^4) : Good n := by
  have hg : GoodWithGap n (d^2) := hM.elim
    (goodWithGap_of_modular_residual modular hn hsize)
    (goodWithGap_of_residual_dvd_81 scaled hn hsize)
  exact hg.good ⟨d, by ring⟩


end A271775

namespace A271775

def residue231 (r d : ℕ) : ℕ :=
  (2*r + 231 - d^4 % 231) % 231

/-- The first qualifying gap parameter in the same order as the direct search. -/
def gap231 (r : ℕ) : ℕ :=
  ((List.range 58).find? fun d => decide (ModularTest (residue231 r d))).getD 0

def gap81 (r : ℕ) : ℕ :=
  ((List.range 41).find? fun d => d^4 % 81 == (2*r) % 81).getD 0

def chosenGap (n : ℕ) : ℕ :=
  if n % 3 = 2 then gap81 (n % 81) else gap231 (n % 231)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem table231 :
    ∀ r : Fin 231, r.val % 3 ≠ 2 →
      gap231 r.val ≤ 57 ∧ ModularTest (residue231 r.val (gap231 r.val)) := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem table81 :
    ∀ r : Fin 81, r.val % 3 = 2 →
      gap81 r.val ≤ 40 ∧ (gap81 r.val)^4 % 81 = (2*r.val) % 81 := by
  decide +kernel

private theorem twice_mod (n m : ℕ) : (2*n) % m = (2*(n % m)) % m := by
  conv_lhs => rw [Nat.mul_mod]
  conv_rhs => rw [Nat.mul_mod, Nat.mod_mod]

private theorem residue231_eq {n d : ℕ} (h : d^4 ≤ 2*n) :
    (2*n-d^4) % 231 = residue231 (n%231) d := by
  let r := n % 231
  let v := d^4 % 231
  have hv : v < 231 := Nat.mod_lt _ (by decide)
  have hl : v ≤ 2*r + 231 := by omega
  have h1 := congrArg (· % 231) (Nat.sub_add_cancel h)
  have h2 := congrArg (· % 231) (Nat.sub_add_cancel hl)
  rw [Nat.add_mod (2*n-d^4), twice_mod] at h1
  rw [Nat.add_mod (2*r+231-v), Nat.mod_mod] at h2
  change ((2*n-d^4)%231 + v)%231 = (2*r)%231 at h1
  have h2' : ((2*r+231-v)%231 + v)%231 = (2*r)%231 := by omega
  unfold residue231
  change (2*n-d^4)%231 = (2*r+231-v)%231
  omega

private theorem splitAt_of_residue {M R p : ℕ} (hp : p ∣ 231) (he : M%231 = R)
    (h : SplitAt p R) : SplitAt p M := by
  obtain ⟨r, hr, hz⟩ := h
  have he' : M%p = R%p := by
    rw [← Nat.mod_mod_of_dvd M hp, he]
  refine ⟨r, hr, ?_⟩
  rw [Nat.add_mod _ M, he', ← Nat.add_mod]
  exact hz

theorem chosenGap_le (n : ℕ) : chosenGap n ≤ 57 := by
  by_cases h : n%3 = 2
  · have h' : (n%81)%3 = 2 := by omega
    simp only [chosenGap, if_pos h]
    exact (table81 ⟨n%81, Nat.mod_lt _ (by decide)⟩ h').1.trans (by decide : 40 ≤ 57)
  · have h' : (n%231)%3 ≠ 2 := by omega
    exact (by simpa only [chosenGap, if_neg h] using
      (table231 ⟨n%231, Nat.mod_lt _ (by decide)⟩ h').1)

theorem chosenGap_test {n : ℕ} (hn : 38*(chosenGap n)^4 ≤ n) :
    ModularTest (2*n-(chosenGap n)^4) ∨ 81 ∣ 2*n-(chosenGap n)^4 := by
  have hb : (chosenGap n)^4 ≤ 2*n := by omega
  by_cases h : n%3 = 2
  · let r := n%81
    have hr : r%3 = 2 := by dsimp [r]; omega
    have he := (table81 ⟨r, Nat.mod_lt _ (by decide)⟩ hr).2
    have he' : (chosenGap n)^4 % 81 = (2*n)%81 := by
      rw [chosenGap, if_pos h, twice_mod]
      exact he
    have hsum := congrArg (· % 81) (Nat.sub_add_cancel hb)
    rw [Nat.add_mod (2*n-(chosenGap n)^4), he'] at hsum
    exact Or.inr (Nat.dvd_of_mod_eq_zero (by omega))
  · have h' : (n%231)%3 ≠ 2 := by omega
    obtain ⟨h3,h7,h11⟩ := (table231 ⟨n%231, Nat.mod_lt _ (by decide)⟩ h').2
    have he := residue231_eq hb
    rw [chosenGap, if_neg h] at he ⊢
    exact Or.inl ⟨splitAt_of_residue (by decide) he h3, splitAt_of_residue (by decide) he h7,
      splitAt_of_residue (by decide) he h11⟩

/-- The precise finite complement of the two gap constructions. -/
def SmallOddCertificate : Prop :=
  ∀ n : ℕ, Odd n → n < 38 * (chosenGap n)^4 → Good n

theorem cutoff (n : ℕ) : 38*(chosenGap n)^4 ≤ 401128038 := by
  calc
    _ ≤ 38 * 57^4 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (chosenGap_le n) _)
    _ = _ := by decide

theorem good_of_certificates (modular : ModularGeometry) (scaled : ScaledGeometry)
    (small : SmallOddCertificate) (n : ℕ) : Good n := by
  rcases Nat.even_or_odd n with he | ho
  · exact good_even n he
  · by_cases h : 38 * (chosenGap n)^4 ≤ n
    · exact good_odd_of_residual modular scaled ho h (chosenGap_test h)
    · exact small n ho (Nat.lt_of_not_ge h)


end A271775

namespace A271775.Geometry

abbrev Vec := ℤ × ℤ × ℤ
abbrev Mat := Vec × Vec × Vec
abbrev Tri := Vec × Vec × Vec
def dot (u v : Vec) : ℤ := u.1*v.1+u.2.1*v.2.1+u.2.2*v.2.2
def norm (v : Vec) : ℤ := dot v v
def act (m : Mat) (v : Vec) : Vec := (dot m.1 v, dot m.2.1 v, dot m.2.2 v)
def margin (v : Vec) : ℤ := |v.1| - abs (|v.2.1| - |v.2.2|)
def height (v : Vec) : ℤ := max v.1 v.2.1
def col1 (m : Mat) : Vec := (m.1.1,m.2.1.1,m.2.2.1)
def col2 (m : Mat) : Vec := (m.1.2.1,m.2.1.2.1,m.2.2.2.1)
def col3 (m : Mat) : Vec := (m.1.2.2,m.2.1.2.2,m.2.2.2.2)
def regular (q : ℤ) (m : Mat) : Prop :=
  norm (col1 m)=q^2 ∧ norm (col2 m)=q^2 ∧ norm (col3 m)=q^2 ∧
  dot (col1 m) (col2 m)=0 ∧ dot (col1 m) (col3 m)=0 ∧ dot (col2 m) (col3 m)=0 ∧
  m.1.1%2=1 ∧ m.1.2.1%2=0 ∧ m.1.2.2%2=0 ∧
  m.2.1.1%2=0 ∧ m.2.1.2.1%2=1 ∧ m.2.1.2.2%2=0 ∧
  m.2.2.1%2=0 ∧ m.2.2.2.1%2=0 ∧ m.2.2.2.2%2=1
instance (q) (m) : Decidable (regular q m) := by unfold regular; infer_instance
def legal (p : ℤ) (m : Mat) (v : Vec) : Prop :=
  (act m v).1 % p=0 ∧ (act m v).2.1 % p=0 ∧ (act m v).2.2 % p=0
instance (p m v) : Decidable (legal p m v) := by unfold legal; infer_instance
theorem regular_norm {q m} (h : regular q m) (v : Vec) : norm (act m v) = q^2 * norm v := by
  rcases h with ⟨h1,h2,h3,h4,h5,h6,_⟩
  calc
    norm (act m v) = norm (col1 m)*v.1^2 + norm (col2 m)*v.2.1^2 + norm (col3 m)*v.2.2^2
        + 2*dot (col1 m) (col2 m)*v.1*v.2.1 + 2*dot (col1 m) (col3 m)*v.1*v.2.2
        + 2*dot (col2 m) (col3 m)*v.2.1*v.2.2 := by simp [col1,col2,col3,act,norm,dot]; ring
    _ = _ := by rw [h1,h2,h3,h4,h5,h6]; unfold norm dot; ring

private theorem dot_mod (r v : Vec) (p : ℤ) :
    dot r v % p = (r.1%p*(v.1%p)+r.2.1%p*(v.2.1%p)+r.2.2%p*(v.2.2%p))%p := by
  have this (x : ℤ) : x ≡ x%p [ZMOD p] := (Int.mod_modEq _ _).symm
  exact (((this _).mul (this _)).add ((this _).mul (this _))).add ((this _).mul (this _))

theorem regular_parity {q m} (h : regular q m) (v : Vec) :
    (act m v).1%2=v.1%2 ∧ (act m v).2.1%2=v.2.1%2 ∧ (act m v).2.2%2=v.2.2%2 := by
  rcases h with ⟨_,_,_,_,_,_,h1,h2,h3,h4,h5,h6,h7,h8,h9⟩
  simp [act,dot_mod _ _ 2,h1,h2,h3,h4,h5,h6,h7,h8,h9]

def red (p : ℤ) (v : Vec) : Vec := (v.1%p,v.2.1%p,v.2.2%p)
theorem legal_red {p m v} : legal p m (red p v) ↔ legal p m v := by
  have eqr (r : Vec) : dot r (red p v)%p = dot r v%p := by
    rw [dot_mod r (red p v),dot_mod r v]; simp [red]
  simp only [legal,act,eqr]

theorem norm_red (p : ℤ) (v : Vec) : norm (red p v)%p = norm v%p := by
  rw [norm,dot_mod,show norm v=dot v v from rfl, dot_mod v v]; simp [red]

def mix (x y z : ℤ) (t : Tri) : Vec :=
  (x*t.1.1+y*t.2.1.1+z*t.2.2.1,x*t.1.2.1+y*t.2.1.2.1+z*t.2.2.2.1,
   x*t.1.2.2+y*t.2.1.2.2+z*t.2.2.2.2)
def scale (k : ℤ) (v : Vec) : Vec := (k*v.1,k*v.2.1,k*v.2.2)
def Cone (t : Tri) (v : Vec) : Prop := ∃ x y z k : ℤ,
  0≤x ∧ 0≤y ∧ 0≤z ∧ 0<k ∧ scale k v = mix x y z t

theorem cone_nonneg {t v} (h : Cone t v) (r : Vec)
    (h1 : 0≤dot r t.1) (h2 : 0≤dot r t.2.1) (h3 : 0≤dot r t.2.2) : 0≤dot r v := by
  obtain ⟨x,y,z,k,hx,hy,hz,hk,eqn⟩ := h
  have hh : k*dot r v = x*dot r t.1+y*dot r t.2.1+z*dot r t.2.2 := by
    calc
      k*dot r v = dot r (scale k v) := by dsimp [dot,scale]; ring
      _ = dot r (mix x y z t) := by rw [eqn]
      _ = _ := by dsimp [dot,mix]; ring
  by_contra! hneg
  have := mul_neg_of_pos_of_neg hk hneg
  linarith only [this,hh,mul_nonneg hx h1,mul_nonneg hy h2,mul_nonneg hz h3]

def Three (r : Vec) (t : Tri) : Prop := 0 ≤ dot r t.1 ∧ 0 ≤ dot r t.2.1 ∧ 0 ≤ dot r t.2.2
instance (r t) : Decidable (Three r t) := by unfold Three; infer_instance
def lin (q : ℤ) (m : Mat) (s u e : ℤ) (first : Bool) : Vec :=
  (5*(s*m.1.1+e*(m.2.1.1+u*m.2.2.1))-(if first then q else 0),
   5*(s*m.1.2.1+e*(m.2.1.2.1+u*m.2.2.2.1))-(if first then 0 else q),
   5*(s*m.1.2.2+e*(m.2.1.2.2+u*m.2.2.2.2)))
def Signed (q : ℤ) (m : Mat) (t : Tri) (s u : ℤ) : Prop :=
  Three (lin q m s u 1 true) t ∧ Three (lin q m s u (-1) true) t ∧
  Three (lin q m s u 1 false) t ∧ Three (lin q m s u (-1) false) t
instance (q m t s u) : Decidable (Signed q m t s u) := by unfold Signed; infer_instance
def covers (q : ℤ) (m : Mat) (t : Tri) : Prop :=
  Signed q m t 1 1 ∨ Signed q m t 1 (-1) ∨ Signed q m t (-1) 1 ∨ Signed q m t (-1) (-1)
instance (q m t) : Decidable (covers q m t) := by unfold covers; infer_instance

private theorem sign_lower {x y z big : ℤ}
    (s u : ℤ) (hs : s=1 ∨ s= -1) (hu : u=1 ∨ u= -1)
    (hp : big ≤ 5*(s*x+(y+u*z))) (hm : big ≤ 5*(s*x-(y+u*z))) :
    big ≤ 5*(|x|-abs (|y|-|z|)) := by
  rcases le_total 0 (|y|-|z|) with hdiff|hdiff <;>
    first | rw [abs_of_nonneg hdiff] | rw [abs_of_nonpos hdiff]
  all_goals rcases hs with rfl|rfl <;> rcases hu with rfl|rfl <;>
    rcases le_total 0 x with hx|hx <;> rcases le_total 0 y with hy|hy <;>
    rcases le_total 0 z with hz|hz <;> simp_all [abs_of_nonneg,abs_of_nonpos] <;> omega

theorem covers_sound {q m t v} (ht : Cone t v) (h : covers q m t) :
    q*height v ≤ 5*margin (act m v) := by
  have get {r : Vec} (good : Three r t) := cone_nonneg ht r good.1 good.2.1 good.2.2
  obtain ⟨s,u,hs,hu,cert⟩ : ∃ s u : ℤ, (s=1 ∨ s= -1) ∧ (u=1 ∨ u= -1) ∧ Signed q m t s u := by
    rcases h with h|h|h|h
    · exact ⟨1,1,by decide,by decide,h⟩
    · exact ⟨1,-1,by decide,by decide,h⟩
    · exact ⟨-1,1,by decide,by decide,h⟩
    · exact ⟨-1,-1,by decide,by decide,h⟩
  obtain ⟨h1,h2,h3,h4⟩ := cert
  have h1' := get h1
  have h2' := get h2
  have h3' := get h3
  have h4' := get h4
  apply sign_lower (x := (act m v).1) (y := (act m v).2.1) (z := (act m v).2.2) s u hs hu
  all_goals
    dsimp [dot,lin] at h1' h2' h3' h4'
    dsimp [height,act,dot]
    rcases le_total v.1 v.2.1 with h|h
    · rw [max_eq_right h]; linarith only [h3',h4']
    · rw [max_eq_left h]; linarith only [h1',h2']

end A271775.Geometry

namespace A271775.Geometry

def bits {α : Type} : List α → (α → Bool) → Nat
  | [], _ => 0
  | x::xs, f => (bits xs f <<< 1) ||| (if f x then 1 else 0)

theorem bits_sound {α : Type} {xs : List α} {f : α → Bool} {i : Nat}
    (h : (bits xs f).testBit i = true) : ∃ x, xs[i]? = some x ∧ f x := by
  induction xs generalizing i with
  | nil => simp [bits] at h
  | cons x xs ih =>
    cases i with
    | zero =>
      refine ⟨x,by simp,?_⟩
      cases hx : f x <;> simp_all [bits]
    | succ i =>
      have hh : (bits xs f).testBit i = true := by
        cases hx : f x <;> simpa [bits,hx,Nat.testBit_one_eq_true_iff_self_eq_zero] using h
      obtain ⟨y,hy,hfy⟩ := ih hh
      exact ⟨y,by simpa using hy,hfy⟩

def localBits (ms : List Mat) (p : ℤ) (v : Vec) : Nat := bits ms (fun m => decide (legal p m v))
def splitAt (p : ℕ) (n : ℤ) : Bool :=
  (List.range p).any fun x => x != 0 && (n+(x:ℤ)^2) % (p:ℤ) == 0
def dirOK (ms : List Mat) (q : ℤ) (tri : Tri) (mask : ℕ) : Bool :=
  (List.range mask.log2.succ).all fun i =>
    !mask.testBit i || (ms[i]?.any fun m => decide (covers q m tri))

theorem dirOK_sound {ms q tri mask i} (h : dirOK ms q tri mask = true)
    (hi : mask.testBit i = true) : ∃ m, ms[i]? = some m ∧ covers q m tri := by
  have lt : i < mask.log2.succ := by
    by_contra! hn
    have bad := Nat.testBit_lt_two_pow (show mask < 2^i by
      calc mask < 2^(mask.log2+1) := Nat.lt_log2_self
           _ ≤ 2^i := Nat.pow_le_pow_right (by decide) hn)
    simp_all
  have hg := List.all_eq_true.mp h i (List.mem_range.mpr lt)
  simp only [hi,Bool.not_true,Bool.false_or] at hg
  rcases hm : ms[i]? with _|m <;> simp_all

def cross (ma mb mc : List Nat) (ang : Nat) : Bool :=
  ma.all fun x => mb.all fun y => mc.all fun z => ((x &&& y &&& z &&& ang) != 0)
theorem cross_sound {ma mb mc ang x y z} (h : cross ma mb mc ang = true)
    (hx : x ∈ ma) (hy : y ∈ mb) (hz : z ∈ mc) :
    ∃ i, (x.testBit i ∧ y.testBit i ∧ z.testBit i ∧ ang.testBit i) := by
  have hh := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h x hx) y hy) z hz
  obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero (show x &&& y &&& z &&& ang ≠ 0 by simpa using hh)
  refine ⟨i,?_⟩
  simpa only [Nat.testBit_and, Bool.and_eq_true, and_assoc] using hi

theorem split_red (p : ℕ) (v : Vec) :
    splitAt p (norm (red p v)) = splitAt p (norm v) := by
  unfold splitAt
  congr 1
  funext x
  have h : (norm (red p v)+(x:ℤ)^2) % p = (norm v+(x:ℤ)^2) % p :=
    (show norm (red p v) ≡ norm v [ZMOD (p:ℤ)] from norm_red _ _).add_right _
  simp only [h]

end A271775.Geometry

namespace A271775.Geometry

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def matrices : List Mat := [
  ((7,-224,-56),(224,-7,56),(56,56,-217)),
  ((7,-224,56),(224,-7,-56),(56,56,217)),
  ((7,-56,-224),(56,-217,56),(224,56,-7)),
  ((7,224,-56),(224,7,56),(56,-56,-217)),
  ((9,-228,-36),(204,-9,108),(108,36,-201)),
  ((9,-204,-108),(228,-9,36),(36,108,-201)),
  ((9,-204,108),(228,-9,-36),(36,108,201)),
  ((9,-36,-228),(108,-201,36),(204,108,-9)),
  ((9,108,204),(36,201,-108),(228,-36,9)),
  ((9,204,108),(228,9,-36),(36,-108,201)),
  ((9,228,36),(204,9,-108),(108,-36,201)),
  ((13,86,214),(46,-211,82),(226,38,-29)),
  ((13,214,-86),(226,-29,-38),(46,82,211)),
  ((13,214,86),(226,-29,38),(46,82,-211)),
  ((13,226,-46),(214,-29,-82),(86,38,211)),
  ((15,-144,-180),(144,-135,120),(180,120,-81)),
  ((15,180,-144),(180,81,120),(144,-120,-135)),
  ((15,180,144),(180,81,-120),(144,-120,135)),
  ((19,-230,-10),(130,19,-190),(190,10,131)),
  ((19,-230,10),(130,19,190),(190,10,-131)),
  ((19,-190,-130),(10,131,-190),(230,10,19)),
  ((19,-190,130),(10,131,190),(230,10,-19)),
  ((19,-178,-146),(218,61,-46),(74,-134,173)),
  ((19,-10,-230),(190,131,10),(130,-190,19)),
  ((19,178,146),(218,-61,46),(74,134,-173)),
  ((19,190,-130),(10,-131,-190),(230,-10,19)),
  ((19,190,130),(10,-131,190),(230,-10,-19)),
  ((29,-226,-38),(214,13,86),(82,46,-211)),
  ((29,-214,-82),(226,13,46),(38,86,-211)),
  ((29,-214,82),(226,13,-46),(38,86,211)),
  ((29,122,194),(158,131,-106),(166,-146,67)),
  ((29,166,158),(194,67,-106),(122,-146,131)),
  ((39,216,-72),(72,-81,-204),(216,-12,81)),
  ((39,216,72),(72,-81,204),(216,-12,-81)),
  ((49,-224,-28),(112,49,-196),(196,28,119)),
  ((49,-224,28),(112,49,196),(196,28,-119)),
  ((49,-28,-224),(196,119,28),(112,-196,49)),
  ((49,28,224),(196,-119,-28),(112,196,-49)),
  ((49,112,196),(224,-49,-28),(28,196,-119)),
  ((49,196,112),(28,-119,196),(224,-28,-49)),
  ((49,224,-28),(112,-49,-196),(196,-28,119)),
  ((49,224,28),(112,-49,196),(196,-28,-119)),
  ((55,-220,-44),(44,55,-220),(220,44,55)),
  ((55,-44,-220),(220,55,44),(44,-220,55)),
  ((55,220,-44),(44,-55,-220),(220,-44,55)),
  ((55,220,44),(44,-55,220),(220,-44,-55)),
  ((61,-202,94),(62,109,194),(214,26,-83)),
  ((61,-178,-134),(218,19,74),(46,146,-173)),
  ((61,46,218),(134,173,-74),(178,-146,-19)),
  ((61,214,62),(94,-83,194),(202,-26,-109)),
  ((67,-146,-166),(106,-131,158),(194,122,-29)),
  ((67,146,166),(106,131,-158),(194,-122,29)),
  ((67,166,-146),(194,29,122),(106,-158,-131)),
  ((67,166,146),(194,29,-122),(106,-158,131)),
  ((67,194,106),(166,29,-158),(146,-122,131)),
  ((77,-154,-154),(154,-77,154),(154,154,-77)),
  ((77,154,-154),(154,77,154),(154,-154,-77)),
  ((77,154,154),(154,77,-154),(154,-154,77)),
  ((81,-216,-12),(72,39,-216),(204,72,81)),
  ((81,-204,-72),(12,81,-216),(216,72,39)),
  ((81,72,204),(216,-39,-72),(12,216,-81)),
  ((81,180,120),(180,15,-144),(120,-144,135)),
  ((81,204,72),(12,-81,216),(216,-72,-39)),
  ((81,216,-12),(72,-39,-216),(204,-72,81)),
  ((81,216,12),(72,-39,216),(204,-72,-81)),
  ((83,194,94),(26,-109,202),(214,-62,-61)),
  ((83,214,-26),(94,-61,-202),(194,-62,109)),
  ((83,214,26),(94,-61,202),(194,-62,-109)),
  ((99,-198,-66),(66,99,-198),(198,66,99)),
  ((99,-198,66),(66,99,198),(198,66,-99)),
  ((99,66,198),(198,-99,-66),(66,198,-99)),
  ((99,198,-66),(66,-99,-198),(198,-66,99)),
  ((99,198,66),(66,-99,198),(198,-66,-99)),
  ((109,146,142),(166,-157,34),(118,86,-179)),
  ((109,166,118),(146,-157,86),(142,34,-179)),
  ((109,202,-26),(62,-61,-214),(194,-94,83)),
  ((109,202,26),(62,-61,214),(194,-94,-83)),
  ((115,-194,-50),(170,125,-94),(106,10,205)),
  ((119,-196,28),(28,49,224),(196,112,-49)),
  ((119,140,-140),(140,-175,-56),(140,56,175)),
  ((119,140,140),(140,-175,56),(140,56,-175)),
  ((119,196,-28),(28,-49,-224),(196,-112,49)),
  ((119,196,28),(28,-49,224),(196,-112,-49)),
  ((121,-176,-88),(176,143,-44),(88,-44,209)),
  ((121,-88,-176),(88,209,-44),(176,-44,143)),
  ((121,88,176),(88,-209,44),(176,44,-143)),
  ((121,176,-88),(176,-143,-44),(88,44,209)),
  ((121,176,88),(176,-143,44),(88,44,-209)),
  ((125,170,94),(194,-115,-50),(10,106,-205)),
  ((131,158,106),(122,29,-194),(146,-166,67)),
  ((135,120,144),(120,81,-180),(144,-180,15)),
  ((143,-44,176),(44,-209,-88),(176,88,-121)),
  ((143,176,-44),(176,-121,88),(44,-88,-209)),
  ((143,176,44),(176,-121,-88),(44,-88,209)),
  ((147,-126,-126),(126,189,-42),(126,-42,189)),
  ((147,126,-126),(126,-189,-42),(126,42,189)),
  ((147,126,126),(126,-189,42),(126,42,-189)),
  ((153,144,-96),(144,-177,-36),(96,36,207)),
  ((153,144,96),(144,-177,36),(96,36,-207)),
  ((173,134,-74),(46,61,218),(146,-178,19)),
  ((173,134,74),(46,61,-218),(146,-178,-19)),
  ((173,146,-46),(74,-19,218),(134,-178,-61)),
  ((173,146,46),(74,-19,-218),(134,-178,61)),
  ((175,140,-56),(140,-119,140),(56,-140,-175)),
  ((175,140,56),(140,-119,-140),(56,-140,175)),
  ((179,-58,134),(2,-211,-94),(146,74,-163)),
  ((179,86,118),(34,157,-166),(142,-146,-109)),
  ((189,42,126),(42,189,-126),(126,-126,-147)),
  ((189,126,-42),(126,-147,126),(42,-126,-189)),
  ((189,126,42),(126,-147,-126),(42,-126,189)),
  ((201,36,-108),(108,9,204),(36,-228,-9)),
  ((201,36,108),(108,9,-204),(36,-228,9)),
  ((209,44,-88),(44,143,176),(88,-176,121)),
  ((209,44,88),(44,143,-176),(88,-176,-121)),
  ((209,88,-44),(88,-121,176),(44,-176,-143)),
  ((209,88,44),(88,-121,-176),(44,-176,143)),
  ((211,46,-82),(86,-13,214),(38,-226,-29)),
  ((211,46,82),(86,-13,-214),(38,-226,29)),
  ((211,94,2),(74,-163,-146),(58,-134,179)),
  ((217,56,-56),(56,7,224),(56,-224,-7)),
  ((231,0,0),(0,231,0),(0,0,231))]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def angles : List (Tri × Nat) := [
  (((2,0,0),(2,1,0),(2,1,1)),1329227995784915872903807060280344576),
  (((4,4,0),(4,4,1),(4,3,0)),1329065711983843706055686099814318336),
  (((4,4,2),(4,3,1),(4,4,1)),1329227995784915872903807060280344576),
  (((4,2,0),(4,3,0),(4,3,1)),1329227995784915872903807060280344576),
  (((4,3,1),(4,3,0),(4,4,1)),1329227995784915872903807060280344576),
  (((2,2,2),(2,1,1),(2,2,1)),1329227995784915872903807060280344576),
  (((2,2,1),(2,1,1),(2,1,0)),1329227995784915872903807060280344576),
  (((0,4,0),(1,4,0),(1,4,1)),7969209665402071429219),
  (((2,4,0),(2,4,1),(1,4,0)),7969209665401568112739),
  (((2,4,2),(1,4,1),(2,4,1)),42349800157367941893063939327541803),
  (((2,4,1),(1,4,1),(1,4,0)),7969209665402071429219),
  (((4,4,0),(4,4,1),(3,4,0)),743472616975269496061340097220706403),
  (((4,4,2),(3,4,1),(4,4,1)),54681789919376541509996631743270944),
  (((2,4,0),(3,4,0),(3,4,1)),41873118962620658943966004422115433),
  (((3,4,1),(3,4,0),(4,4,1)),41873435875270718302656063028068449),
  (((2,2,2),(1,2,1),(2,2,1)),52735626861932814864758653738549768),
  (((4,4,2),(3,4,2),(3,4,1)),52085641490109127695731383578792032),
  (((2,4,2),(2,4,1),(3,4,2)),52085322101597879232212803476521773),
  (((2,4,0),(3,4,1),(2,4,1)),41873118962620658943966004422115433),
  (((2,4,1),(3,4,1),(3,4,2)),52409840655237416493064489506177385),
  (((0,4,0),(0,4,1),(1,4,1)),159084937117231792005155),
  (((0,8,4),(1,8,4),(0,8,3)),164721161196903293618553880),
  (((2,8,4),(1,8,3),(1,8,4)),252201579132747776),
  (((0,8,2),(0,8,3),(1,8,3)),252201579132747776),
  (((1,8,3),(0,8,3),(1,8,4)),252201579132747776),
  (((4,8,4),(3,8,3),(3,8,4)),42349800154156732682465453822574639),
  (((2,8,2),(2,8,3),(3,8,3)),9903546582662828722212839587),
  (((2,8,4),(3,8,4),(2,8,3)),203099538452051569919789080),
  (((2,8,3),(3,8,4),(3,8,3)),42349800154808419256538256002646571),
  (((1,4,2),(1,4,1),(0,4,1)),9903846497033739061171102753),
  (((0,2,2),(1,2,2),(0,2,1)),99509106823560639537542728720),
  (((2,2,2),(1,2,1),(1,2,2)),783467753295811300892477704),
  (((2,4,4),(2,4,3),(1,4,3)),222442350989284131752378368),
  (((2,4,2),(1,4,2),(2,4,3)),203099537875590817616365848),
  (((0,4,2),(1,4,3),(1,4,2)),79702066162715004681003863064),
  (((1,4,2),(1,4,3),(2,4,3)),203099537875450080136399128)]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def free9 : List (Tri × Mat) := [
  (((1,0,0),(1,1,0),(1,1,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))),
  (((0,2,0),(1,2,0),(1,2,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7))),
  (((2,2,0),(2,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))),
  (((2,2,2),(1,2,1),(2,2,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))),
  (((2,2,1),(1,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))),
  (((0,1,0),(0,1,1),(1,1,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7)))]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem all_regular : matrices.all (fun m => decide (regular 231 m)) = true := by decide +kernel

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem all_free : free9.all (fun tm => decide (regular 9 tm.2 ∧ covers 9 tm.2 tm.1)) = true := by decide +kernel

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def classes3 : List Nat := [
  1526438292556374514081706951898273781,
  1780903300944306197819285635874678770,
  1931504005025950530008865042468960247,
  2061210635166711413992010025645871096,
  2211811339248355746181589432240152573,
  2466276347636287429919168116216557562]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def classes7 : List Nat := [
  1995008370926930107293829358248002575,
  2000200673008069600716595623536771343,
  2000200673046752907555543968133563663,
  2005392975147221047570291122149328927,
  2005392975185904354409239466746121247,
  2010585277267043847832005732034890015,
  2037846246087770032600674634169589967,
  2037846246126453339439622978766382287,
  2043038548207592832862389244055151055,
  2048230850346744279716084742667708639,
  2078087657318682321952672188642361359,
  2078087657357365628791620533239153679,
  2083279959438505122214386798527922447,
  2088472261577656569068082297140480031,
  2120925532518205554098465809160741071,
  2161248073155423412826799007619613199,
  2161248073194106719665747352216405519,
  2166440375275246213088513617505174287,
  2171632677414397659942209116117731871,
  2204085948354946644972592628137992911,
  2244327359585858934324590182610764303,
  2350722221255187691377088273672867887,
  2350722221293870998216036618269660207,
  2355914523375010491638802883558428975,
  2361106825514161938492498382170986559,
  2393560096454710923522881894191247599,
  2433801507685623212874879448664018991,
  2516961923522364303749006267641270831]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
def classes11 : List Nat := [
  1407112526025812975414827990592520208,
  1407112565330409223301830445942177792,
  1407112585445650372223438735783493648,
  1407117873617316660136203395369533448,
  1407117893732557809057811685210849304,
  1407117933037154056944814140560506888,
  1407214531975565080927854787769417760,
  1407214552090806229849463077610733616,
  1407214591395402477736465532960391200,
  1407219899682309914570838482387746856,
  1407318003956111098404978036725516288,
  1407318024071352247326586326566832144,
  1407318063375948495213588781916489728,
  1407323371662855932047961731343845384,
  1407420030021104352839613123743729696,
  1407437004655914579920781013395182080,
  1407437024771155728842389303236497936,
  1407437064075751976729391758586155520,
  1407442372362659413563764708013511176,
  1407539030720907834355416100413395488,
  1407642502701453851832539349369494016,
  1407761523209563561915724348281626624,
  1407761543324804710837332638122942480,
  1407761582629400958724335093472600064,
  1407766890916308395558708042899955720,
  1407863549274556816350359435299840032,
  1407967021255102833827482684255938560,
  1408086021954906315343285660925604352,
  1492785384270489215980021746863833089,
  1492785404385730364901630036705148945,
  1492785443690326612788632492054806529,
  1492790751977234049623005441482162185,
  1492887410335482470414656833882046497,
  1492990882316028487891780082838145025,
  1493109883015831969407583059507810817,
  1493434401569480951402526394394255361,
  1574564059794830605358176176856957186,
  1574564079910071754279784466698273042,
  1574564119214668002166786922047930626,
  1574569427501575439001159871475286282,
  1574666085859823859792811263875170594,
  1574769557840369877269934512831269122,
  1574888558540173358785737489500934914,
  1575213077093822340780680824387379458,
  1660236938154747994844978222969585923,
  1739430893904028883374860587950669892,
  1739430914019270032296468877791985748,
  1739430953323866280183471333141643332,
  1739436261610773717017844282568998988,
  1739532919969022137809495674968883300,
  1739636391949568155286618923924981828,
  1739755392649371636802421900594647620,
  1740079911203020618797365235481092164,
  1825103772263946272861662634063298629,
  1906882447788287662239817064056422726,
  2071726485852256945682676589076939904,
  2071726505967498094604284878918255760,
  2071726545272094342491287334267913344,
  2071731853559001779325660283695269000,
  2071828511917250200117311676095153312,
  2071931983897796217594434925051251840,
  2072050984597599699110237901720917632,
  2072375503151248681105181236607362176,
  2157399364212174335169478635189568641,
  2239178039736515724547633065182692738,
  2404044873845714002564317476276405444]

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem all_dirs : angles.all (fun tm => dirOK matrices 231 tm.1 tm.2) = true := by decide +kernel
end A271775.Geometry

namespace A271775.Geometry
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row3_0 : ∀ b c : Fin 3, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row3_1 : ∀ b c : Fin 3, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row3_2 : ∀ b c : Fin 3, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem fin3 (a : Fin 3) : ∀ b c : Fin 3, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 3 (norm v) = true → (classes3.contains (localBits matrices 3 v)) = true := by
  fin_cases a
  · exact row3_0
  · exact row3_1
  · exact row3_2
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem local3 (v : Vec) (hs : splitAt 3 (norm v) = true) :
    localBits matrices 3 (red 3 v) ∈ classes3 := by
  let f (z : ℤ) : Fin 3 := ⟨(z%3).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%3 := by dsimp [f]; omega
  have hh := fin3 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 3 (norm (red 3 v)) from (split_red 3 v).trans hs))
end A271775.Geometry

namespace A271775.Geometry
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_0 : ∀ b c : Fin 7, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_1 : ∀ b c : Fin 7, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_2 : ∀ b c : Fin 7, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_3 : ∀ b c : Fin 7, let v : Vec := (3,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_4 : ∀ b c : Fin 7, let v : Vec := (4,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_5 : ∀ b c : Fin 7, let v : Vec := (5,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row7_6 : ∀ b c : Fin 7, let v : Vec := (6,(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem fin7 (a : Fin 7) : ∀ b c : Fin 7, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 7 (norm v) = true → (classes7.contains (localBits matrices 7 v)) = true := by
  fin_cases a
  · exact row7_0
  · exact row7_1
  · exact row7_2
  · exact row7_3
  · exact row7_4
  · exact row7_5
  · exact row7_6
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem local7 (v : Vec) (hs : splitAt 7 (norm v) = true) :
    localBits matrices 7 (red 7 v) ∈ classes7 := by
  let f (z : ℤ) : Fin 7 := ⟨(z%7).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%7 := by dsimp [f]; omega
  have hh := fin7 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 7 (norm (red 7 v)) from (split_red 7 v).trans hs))
end A271775.Geometry

namespace A271775.Geometry
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_0 : ∀ b c : Fin 11, let v : Vec := (0,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_1 : ∀ b c : Fin 11, let v : Vec := (1,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_2 : ∀ b c : Fin 11, let v : Vec := (2,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_3 : ∀ b c : Fin 11, let v : Vec := (3,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_4 : ∀ b c : Fin 11, let v : Vec := (4,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_5 : ∀ b c : Fin 11, let v : Vec := (5,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_6 : ∀ b c : Fin 11, let v : Vec := (6,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_7 : ∀ b c : Fin 11, let v : Vec := (7,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_8 : ∀ b c : Fin 11, let v : Vec := (8,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_9 : ∀ b c : Fin 11, let v : Vec := (9,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem row11_10 : ∀ b c : Fin 11, let v : Vec := (10,(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem fin11 (a : Fin 11) : ∀ b c : Fin 11, let v : Vec := ((a.val:ℤ),(b.val:ℤ),(c.val:ℤ))
    splitAt 11 (norm v) = true → (classes11.contains (localBits matrices 11 v)) = true := by
  fin_cases a
  · exact row11_0
  · exact row11_1
  · exact row11_2
  · exact row11_3
  · exact row11_4
  · exact row11_5
  · exact row11_6
  · exact row11_7
  · exact row11_8
  · exact row11_9
  · exact row11_10
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem local11 (v : Vec) (hs : splitAt 11 (norm v) = true) :
    localBits matrices 11 (red 11 v) ∈ classes11 := by
  let f (z : ℤ) : Fin 11 := ⟨(z%11).toNat,by omega⟩
  have val (z : ℤ) : ((f z).val:ℤ)=z%11 := by dsimp [f]; omega
  have hh := fin11 (f v.1) (f v.2.1) (f v.2.2)
  simp only [val] at hh
  exact List.contains_iff_mem.mp (hh (show splitAt 11 (norm (red 11 v)) from (split_red 11 v).trans hs))
end A271775.Geometry

namespace A271775.Geometry
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross0 : cross classes3 classes7 classes11 252201579132747776 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross1 : cross classes3 classes7 classes11 7969209665401568112739 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross2 : cross classes3 classes7 classes11 7969209665402071429219 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross3 : cross classes3 classes7 classes11 159084937117231792005155 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross4 : cross classes3 classes7 classes11 164721161196903293618553880 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross5 : cross classes3 classes7 classes11 203099537875450080136399128 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross6 : cross classes3 classes7 classes11 203099537875590817616365848 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross7 : cross classes3 classes7 classes11 203099538452051569919789080 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross8 : cross classes3 classes7 classes11 222442350989284131752378368 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross9 : cross classes3 classes7 classes11 783467753295811300892477704 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross10 : cross classes3 classes7 classes11 9903546582662828722212839587 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross11 : cross classes3 classes7 classes11 9903846497033739061171102753 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross12 : cross classes3 classes7 classes11 79702066162715004681003863064 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross13 : cross classes3 classes7 classes11 99509106823560639537542728720 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross14 : cross classes3 classes7 classes11 41873118962620658943966004422115433 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross15 : cross classes3 classes7 classes11 41873435875270718302656063028068449 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross16 : cross classes3 classes7 classes11 42349800154156732682465453822574639 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross17 : cross classes3 classes7 classes11 42349800154808419256538256002646571 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross18 : cross classes3 classes7 classes11 42349800157367941893063939327541803 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross19 : cross classes3 classes7 classes11 52085322101597879232212803476521773 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross20 : cross classes3 classes7 classes11 52085641490109127695731383578792032 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross21 : cross classes3 classes7 classes11 52409840655237416493064489506177385 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross22 : cross classes3 classes7 classes11 52735626861932814864758653738549768 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross23 : cross classes3 classes7 classes11 54681789919376541509996631743270944 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross24 : cross classes3 classes7 classes11 743472616975269496061340097220706403 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross25 : cross classes3 classes7 classes11 1329065711983843706055686099814318336 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
private theorem cross26 : cross classes3 classes7 classes11 1329227995784915872903807060280344576 = true := by decide +kernel
set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem all_cross : angles.all (fun tm => cross classes3 classes7 classes11 tm.2) = true := by
  simp only [angles,List.all_cons,List.all_nil,cross0,cross1,cross2,cross3,cross4,cross5,cross6,cross7,cross8,cross9,cross10,cross11,cross12,cross13,cross14,cross15,cross16,cross17,cross18,cross19,cross20,cross21,cross22,cross23,cross24,cross25,cross26,Bool.and_self]
end A271775.Geometry

namespace A271775.Geometry

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem cone_angles (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ tm ∈ angles, Cone tm.1 (a,b,c) := by
  by_cases hab : b ≤ a
  ·
    by_cases hh0_0 : 0 ≤ ((1)*a+(-2)*b)
    ·
      refine ⟨(((2,0,0),(2,1,0),(2,1,1)),1329227995784915872903807060280344576), by decide +kernel, ((1)*a+(-2)*b),((2)*b+(-2)*c),((2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    by_cases hh0_1 : 0 ≤ ((-1)*a+(2)*b+(-2)*c)
    ·
      by_cases hh1_0 : 0 ≤ ((-3)*a+(4)*b+(-4)*c)
      ·
        refine ⟨(((4,4,0),(4,4,1),(4,3,0)),1329065711983843706055686099814318336), by decide +kernel, ((-3)*a+(4)*b+(-4)*c),((4)*c),((4)*a+(-4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((-1)*a+(4)*c)
      ·
        refine ⟨(((4,4,2),(4,3,1),(4,4,1)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(4)*c),((4)*a+(-4)*b),((-2)*a+(4)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((3)*a+(-4)*b)
      ·
        refine ⟨(((4,2,0),(4,3,0),(4,3,1)),1329227995784915872903807060280344576), by decide +kernel, ((3)*a+(-4)*b),((-2)*a+(4)*b+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((4,3,1),(4,3,0),(4,4,1)),1329227995784915872903807060280344576), by decide +kernel, ((3)*a+(-4)*b+(4)*c),((1)*a+(-4)*c),((-3)*a+(4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    by_cases hh0_2 : 0 ≤ ((-1)*a+(2)*c)
    ·
      refine ⟨(((2,2,2),(2,1,1),(2,2,1)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(2)*c),((2)*a+(-2)*b),((2)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    refine ⟨(((2,2,1),(2,1,1),(2,1,0)),1329227995784915872903807060280344576), by decide +kernel, ((-1)*a+(2)*b),((1)*a+(-2)*b+(2)*c),((1)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
    ext <;> dsimp [scale,mix] <;> ring
  · by_cases hac : c ≤ a
    ·
      by_cases hh0_0 : 0 ≤ ((-2)*a+(1)*b)
      ·
        by_cases hh1_0 : 0 ≤ ((-4)*a+(1)*b)
        ·
          refine ⟨(((0,4,0),(1,4,0),(1,4,1)),7969209665402071429219), by decide +kernel, ((-4)*a+(1)*b),((4)*a+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((4)*a+(-1)*b+(-4)*c)
        ·
          refine ⟨(((2,4,0),(2,4,1),(1,4,0)),7969209665401568112739), by decide +kernel, ((4)*a+(-1)*b+(-4)*c),((4)*c),((-4)*a+(2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((-1)*b+(4)*c)
        ·
          refine ⟨(((2,4,2),(1,4,1),(2,4,1)),42349800157367941893063939327541803), by decide +kernel, ((-1)*b+(4)*c),((-4)*a+(2)*b),((4)*a+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((2,4,1),(1,4,1),(1,4,0)),7969209665402071429219), by decide +kernel, ((4)*a+(-1)*b),((-4)*a+(1)*b+(4)*c),((1)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((2)*a+(-1)*b+(-2)*c)
      ·
        by_cases hh1_0 : 0 ≤ ((4)*a+(-3)*b+(-4)*c)
        ·
          refine ⟨(((4,4,0),(4,4,1),(3,4,0)),743472616975269496061340097220706403), by decide +kernel, ((4)*a+(-3)*b+(-4)*c),((4)*c),((-4)*a+(4)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((-1)*b+(4)*c)
        ·
          refine ⟨(((4,4,2),(3,4,1),(4,4,1)),54681789919376541509996631743270944), by decide +kernel, ((-1)*b+(4)*c),((-4)*a+(4)*b),((4)*a+(-2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((-4)*a+(3)*b)
        ·
          refine ⟨(((2,4,0),(3,4,0),(3,4,1)),41873118962620658943966004422115433), by decide +kernel, ((-4)*a+(3)*b),((4)*a+(-2)*b+(-4)*c),((4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((3,4,1),(3,4,0),(4,4,1)),41873435875270718302656063028068449), by decide +kernel, ((-4)*a+(3)*b+(4)*c),((1)*b+(-4)*c),((4)*a+(-3)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((-1)*b+(2)*c)
      ·
        refine ⟨(((2,2,2),(1,2,1),(2,2,1)),52735626861932814864758653738549768), by decide +kernel, ((-1)*b+(2)*c),((-2)*a+(2)*b),((2)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_0 : 0 ≤ ((4)*a+(-3)*b)
      ·
        refine ⟨(((4,4,2),(3,4,2),(3,4,1)),52085641490109127695731383578792032), by decide +kernel, ((4)*a+(-3)*b),((-4)*a+(2)*b+(4)*c),((2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((-4)*a+(1)*b+(4)*c)
      ·
        refine ⟨(((2,4,2),(2,4,1),(3,4,2)),52085322101597879232212803476521773), by decide +kernel, ((-4)*a+(1)*b+(4)*c),((2)*b+(-4)*c),((4)*a+(-2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((1)*b+(-4)*c)
      ·
        refine ⟨(((2,4,0),(3,4,1),(2,4,1)),41873118962620658943966004422115433), by decide +kernel, ((1)*b+(-4)*c),((4)*a+(-2)*b),((-4)*a+(2)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((2,4,1),(3,4,1),(3,4,2)),52409840655237416493064489506177385), by decide +kernel, ((-4)*a+(3)*b),((4)*a+(-1)*b+(-4)*c),((-1)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    ·
      by_cases hh0_0 : 0 ≤ ((1)*b+(-2)*c)
      ·
        by_cases hh1_0 : 0 ≤ ((1)*b+(-4)*c)
        ·
          refine ⟨(((0,4,0),(0,4,1),(1,4,1)),159084937117231792005155), by decide +kernel, ((1)*b+(-4)*c),((-4)*a+(4)*c),((4)*a), 4, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_1 : 0 ≤ ((-4)*a+(-1)*b+(4)*c)
        ·
          by_cases hh2_0 : 0 ≤ ((-8)*a+(-3)*b+(8)*c)
          ·
            refine ⟨(((0,8,4),(1,8,4),(0,8,3)),164721161196903293618553880), by decide +kernel, ((-8)*a+(-3)*b+(8)*c),((8)*a),((4)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_1 : 0 ≤ ((8)*a+(-1)*b)
          ·
            refine ⟨(((2,8,4),(1,8,3),(1,8,4)),252201579132747776), by decide +kernel, ((8)*a+(-1)*b),((4)*b+(-8)*c),((-8)*a+(-2)*b+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_2 : 0 ≤ ((3)*b+(-8)*c)
          ·
            refine ⟨(((0,8,2),(0,8,3),(1,8,3)),252201579132747776), by decide +kernel, ((3)*b+(-8)*c),((-8)*a+(-2)*b+(8)*c),((8)*a), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          refine ⟨(((1,8,3),(0,8,3),(1,8,4)),252201579132747776), by decide +kernel, ((8)*a+(3)*b+(-8)*c),((-8)*a+(1)*b),((-3)*b+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        by_cases hh1_2 : 0 ≤ ((4)*a+(-1)*b)
        ·
          by_cases hh2_0 : 0 ≤ ((8)*a+(-3)*b)
          ·
            refine ⟨(((4,8,4),(3,8,3),(3,8,4)),42349800154156732682465453822574639), by decide +kernel, ((8)*a+(-3)*b),((4)*b+(-8)*c),((-8)*a+(8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_1 : 0 ≤ ((3)*b+(-8)*c)
          ·
            refine ⟨(((2,8,2),(2,8,3),(3,8,3)),9903546582662828722212839587), by decide +kernel, ((3)*b+(-8)*c),((-8)*a+(8)*c),((8)*a+(-2)*b), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          by_cases hh2_2 : 0 ≤ ((-8)*a+(-1)*b+(8)*c)
          ·
            refine ⟨(((2,8,4),(3,8,4),(2,8,3)),203099538452051569919789080), by decide +kernel, ((-8)*a+(-1)*b+(8)*c),((8)*a+(-2)*b),((4)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
            ext <;> dsimp [scale,mix] <;> ring
          refine ⟨(((2,8,3),(3,8,4),(3,8,3)),42349800154808419256538256002646571), by decide +kernel, ((-8)*a+(3)*b),((-3)*b+(8)*c),((8)*a+(1)*b+(-8)*c), 8, by omega, by omega, by omega, by decide, ?_⟩
          ext <;> dsimp [scale,mix] <;> ring
        refine ⟨(((1,4,2),(1,4,1),(0,4,1)),9903846497033739061171102753), by decide +kernel, ((-1)*b+(4)*c),((4)*a+(1)*b+(-4)*c),((-4)*a+(1)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((-2)*a+(-1)*b+(2)*c)
      ·
        refine ⟨(((0,2,2),(1,2,2),(0,2,1)),99509106823560639537542728720), by decide +kernel, ((-2)*a+(-1)*b+(2)*c),((2)*a),((2)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((2)*a+(-1)*b)
      ·
        refine ⟨(((2,2,2),(1,2,1),(1,2,2)),783467753295811300892477704), by decide +kernel, ((2)*a+(-1)*b),((2)*b+(-2)*c),((-2)*a+(2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_0 : 0 ≤ ((-3)*b+(4)*c)
      ·
        refine ⟨(((2,4,4),(2,4,3),(1,4,3)),222442350989284131752378368), by decide +kernel, ((-3)*b+(4)*c),((4)*a+(2)*b+(-4)*c),((-4)*a+(2)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_1 : 0 ≤ ((4)*a+(1)*b+(-4)*c)
      ·
        refine ⟨(((2,4,2),(1,4,2),(2,4,3)),203099537875590817616365848), by decide +kernel, ((4)*a+(1)*b+(-4)*c),((-4)*a+(2)*b),((-2)*b+(4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh1_2 : 0 ≤ ((-4)*a+(1)*b)
      ·
        refine ⟨(((0,4,2),(1,4,3),(1,4,2)),79702066162715004681003863064), by decide +kernel, ((-4)*a+(1)*b),((-2)*b+(4)*c),((4)*a+(2)*b+(-4)*c), 4, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((1,4,2),(1,4,3),(2,4,3)),203099537875450080136399128), by decide +kernel, ((3)*b+(-4)*c),((-4)*a+(-1)*b+(4)*c),((4)*a+(-1)*b), 4, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring

set_option maxRecDepth 32000 in
set_option maxHeartbeats 0 in
theorem cone_free9 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ tm ∈ free9, Cone tm.1 (a,b,c) := by
  by_cases hab : b ≤ a
  ·
    refine ⟨(((1,0,0),(1,1,0),(1,1,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((1)*a+(-1)*b),((1)*b+(-1)*c),((1)*c), 1, by omega, by omega, by omega, by decide, ?_⟩
    ext <;> dsimp [scale,mix] <;> ring
  · by_cases hac : c ≤ a
    ·
      by_cases hh0_0 : 0 ≤ ((-2)*a+(1)*b)
      ·
        refine ⟨(((0,2,0),(1,2,0),(1,2,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7))), by decide +kernel, ((-2)*a+(1)*b),((2)*a+(-2)*c),((2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_1 : 0 ≤ ((2)*a+(-1)*b+(-2)*c)
      ·
        refine ⟨(((2,2,0),(2,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((2)*a+(-1)*b+(-2)*c),((2)*c),((-2)*a+(2)*b), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      by_cases hh0_2 : 0 ≤ ((-1)*b+(2)*c)
      ·
        refine ⟨(((2,2,2),(1,2,1),(2,2,1)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((-1)*b+(2)*c),((-2)*a+(2)*b),((2)*a+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
        ext <;> dsimp [scale,mix] <;> ring
      refine ⟨(((2,2,1),(1,2,1),(1,2,0)),((-7,-4,-4),(-4,-1,8),(-4,8,-1))), by decide +kernel, ((2)*a+(-1)*b),((-2)*a+(1)*b+(2)*c),((1)*b+(-2)*c), 2, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring
    ·
      refine ⟨(((0,1,0),(0,1,1),(1,1,1)),((-1,-8,-4),(-8,-1,4),(-4,4,-7))), by decide +kernel, ((1)*b+(-1)*c),((-1)*a+(1)*c),((1)*a), 1, by omega, by omega, by omega, by decide, ?_⟩
      ext <;> dsimp [scale,mix] <;> ring

end A271775.Geometry

namespace A271775.Geometry

theorem select231 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b)
    (h3 : splitAt 3 (norm (a,b,c))) (h7 : splitAt 7 (norm (a,b,c)))
    (h11 : splitAt 11 (norm (a,b,c))) :
    ∃ m : Mat, regular 231 m ∧ legal 231 m (a,b,c) ∧
      231*height (a,b,c) ≤ 5*margin (act m (a,b,c)) := by
  let v : Vec := (a,b,c)
  obtain ⟨tm,hm,ht⟩ := cone_angles a b c ha hc hcb
  have cx := List.all_eq_true.mp all_cross tm hm
  obtain ⟨i,hi3,hi7,hi11,hdir⟩ := cross_sound cx (local3 v h3) (local7 v h7) (local11 v h11)
  obtain ⟨m,hm',hcov⟩ := dirOK_sound (List.all_eq_true.mp all_dirs tm hm) hdir
  have leg (p : ℕ) (h : (localBits matrices p (red p v)).testBit i = true) : legal p m v := by
    obtain ⟨m',he,hh⟩ := bits_sound h
    rw [hm'] at he
    cases he
    exact legal_red.mp (of_decide_eq_true hh)
  have hleg := leg 3 hi3
  have hleg' := leg 7 hi7
  have hleg'' := leg 11 hi11
  have hreg := of_decide_eq_true (List.all_eq_true.mp all_regular m (List.mem_of_getElem? hm'))
  refine ⟨m,hreg,?_,covers_sound ht hcov⟩
  dsimp only [legal] at hleg hleg' hleg'' ⊢
  change (act m v).1 % 231 = 0 ∧ (act m v).2.1 % 231 = 0 ∧ (act m v).2.2 % 231 = 0
  omega

theorem select9 (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :
    ∃ m : Mat, regular 9 m ∧ 9*height (a,b,c) ≤ 5*margin (act m (a,b,c)) := by
  obtain ⟨tm,hm,ht⟩ := cone_free9 a b c ha hc hcb
  have ⟨hreg,hcov⟩ := of_decide_eq_true (List.all_eq_true.mp all_free tm hm)
  exact ⟨tm.2,hreg,covers_sound ht hcov⟩

end A271775.Geometry

namespace A271775.Geometry

private theorem splitAt_of_split {p N : Nat} (h : A271775.SplitAt p N) :
    splitAt p (N:ℤ) := by
  obtain ⟨r,hr,he⟩ := h
  apply List.any_eq_true.mpr
  refine ⟨r.val, List.mem_range.mpr r.isLt, ?_⟩
  simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq]
  refine ⟨by omega,?_⟩
  rw [add_comm]
  exact_mod_cast he

private theorem natNorm (a b c : Nat) :
    norm ((a:ℤ),(b:ℤ),(c:ℤ)) = ((a^2+b^2+c^2:Nat):ℤ) := by
  simp [norm,dot,pow_two]

private theorem absParity (u : ℤ) : (u.natAbs:ℤ)%2 = u%2 := by
  rcases Int.natAbs_eq u with h|h <;> omega

private theorem absSq (u : ℤ) : (u.natAbs:ℤ)^2 = u^2 := by
  simp [pow_two]

private theorem absMargin (x y z : ℤ) :
    margin (x,y,z) = (x.natAbs:ℤ) - (A271775.dist y.natAbs z.natAbs:ℤ) := by
  simp only [margin,A271775.dist, Int.natCast_natAbs]
  rcases le_total y.natAbs z.natAbs with h|h
  · have hh : |y| ≤ |z| := by
      simpa only [← Int.natCast_natAbs] using (show (y.natAbs:ℤ) ≤ (z.natAbs:ℤ) by exact_mod_cast h)
    rw [abs_of_nonpos (by omega : |y|-|z| ≤ 0)]
    rw [Nat.sub_eq_zero_of_le h,zero_add,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]
    ring
  · have hh : |z| ≤ |y| := by
      simpa only [← Int.natCast_natAbs] using (show (z.natAbs:ℤ) ≤ (y.natAbs:ℤ) by exact_mod_cast h)
    rw [abs_of_nonneg (by omega : 0 ≤ |y|-|z|)]
    rw [Nat.sub_eq_zero_of_le h,add_zero,Int.natCast_sub h,Int.natCast_natAbs,Int.natCast_natAbs]

private theorem convert (a b c k : Nat) (x y z : ℤ)
    (hn : norm (x,y,z) = (k:ℤ)^2 * norm ((a:ℤ),(b:ℤ),(c:ℤ)))
    (hx : x%2=(a:ℤ)%2) (hy : y%2=(b:ℤ)%2) (hz : z%2=(c:ℤ)%2)
    (hm : (k:ℤ)*height ((a:ℤ),(b:ℤ),(c:ℤ)) ≤ 5*margin (x,y,z)) :
    ∃ A B C : Nat, A^2+B^2+C^2 = k^2*(a^2+b^2+c^2) ∧
      A271775.PreservesParity a b c A B C ∧ k*max a b ≤ 5*(A-A271775.dist B C) := by
  refine ⟨x.natAbs,y.natAbs,z.natAbs,?_,?_,?_⟩
  · rw [natNorm] at hn
    change x*x+y*y+z*z = _ at hn
    exact_mod_cast (show (x.natAbs:ℤ)^2+(y.natAbs:ℤ)^2+(z.natAbs:ℤ)^2 =
        (k:ℤ)^2*((a:ℤ)^2+(b:ℤ)^2+(c:ℤ)^2) by
      rw [absSq,absSq,absSq]; push_cast at hn; nlinarith only [hn])
  · refine ⟨?_,?_,?_⟩
    · exact_mod_cast (absParity x).trans hx
    · exact_mod_cast (absParity y).trans hy
    · exact_mod_cast (absParity z).trans hz
  · rw [absMargin] at hm
    have hheight : height ((a:ℤ),(b:ℤ),(c:ℤ)) = (max a b : Nat) := by simp [height]
    rw [hheight] at hm
    have hzle : ((A271775.dist y.natAbs z.natAbs):ℤ) ≤ (x.natAbs:ℤ) := by
      have hnon : 0 ≤ (k:ℤ)*(max a b:Nat) := by positivity
      omega
    have hzle' : A271775.dist y.natAbs z.natAbs ≤ x.natAbs := by exact_mod_cast hzle
    rw [← Int.natCast_sub hzle'] at hm
    exact_mod_cast hm

def Select231 : Prop := ∀ (a b c : ℤ), 0 ≤ a → 0 ≤ c → c ≤ b →
    splitAt 3 (norm (a,b,c)) → splitAt 7 (norm (a,b,c)) → splitAt 11 (norm (a,b,c)) →
    ∃ m : Mat, regular 231 m ∧ legal 231 m (a,b,c) ∧
      231*height (a,b,c) ≤ 5*margin (act m (a,b,c))

def Select9 : Prop := ∀ (a b c : ℤ), 0 ≤ a → 0 ≤ c → c ≤ b →
    ∃ m : Mat, regular 9 m ∧ 9*height (a,b,c) ≤ 5*margin (act m (a,b,c))

theorem modular_of_selection (sel : Select231) : A271775.ModularGeometry := by
  intro a b c hcb tests
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  obtain ⟨h3,h7,h11⟩ := tests
  have hs p (h : A271775.SplitAt p (a^2+b^2+c^2)) : splitAt p (norm v) := by
    rw [show norm v = _ from natNorm a b c]; exact splitAt_of_split h
  obtain ⟨m,hr,hl,hm⟩ := sel a b c (by positivity) (by positivity) (by exact_mod_cast hcb)
    (hs _ h3) (hs _ h7) (hs _ h11)
  let u := act m v
  let x := u.1/231
  let y := u.2.1/231
  let z := u.2.2/231
  obtain ⟨hl1,hl2,hl3⟩ := hl
  change u.1%231=0 at hl1
  change u.2.1%231=0 at hl2
  change u.2.2%231=0 at hl3
  have hx : u.1=231*x := by dsimp [x]; omega
  have hy : u.2.1=231*y := by dsimp [y]; omega
  have hz : u.2.2=231*z := by dsimp [z]; omega
  have hnorm := regular_norm hr v
  change u.1*u.1+u.2.1*u.2.1+u.2.2*u.2.2=231^2*norm v at hnorm
  rw [hx,hy,hz] at hnorm
  have ⟨h1,h2,h3'⟩ := regular_parity hr v
  change u.1%2=(a:ℤ)%2 at h1
  change u.2.1%2=(b:ℤ)%2 at h2
  change u.2.2%2=(c:ℤ)%2 at h3'
  change 231*height v ≤ 5*(|u.1|-abs (|u.2.1|-|u.2.2|)) at hm
  rw [hx,hy,hz,abs_mul,abs_mul,abs_mul,← mul_sub,abs_mul] at hm
  norm_num only [abs_of_nonneg,Int.reduceAbs] at hm
  have res := convert a b c 1 x y z
    (by change x*x+y*y+z*z=1^2*norm v; linarith only [hnorm])
    (by omega) (by omega) (by omega)
    (by change 1*height v ≤ 5*(|x|-abs (|y|-|z|)); linarith only [hm])
  simpa only [one_pow,one_mul] using res

theorem scaled_of_selection (sel : Select9) : A271775.ScaledGeometry := by
  intro a b c hcb
  let v : Vec := ((a:ℤ),(b:ℤ),(c:ℤ))
  obtain ⟨m,hr,hm⟩ := sel a b c (by positivity) (by positivity) (by exact_mod_cast hcb)
  have ⟨hx,hy,hz⟩ := regular_parity hr v
  exact convert a b c 9 _ _ _ (regular_norm hr v) hx hy hz hm

end A271775.Geometry

theorem A271775.modularGeometry : A271775.ModularGeometry :=
  Geometry.modular_of_selection Geometry.select231

theorem A271775.scaledGeometry : A271775.ScaledGeometry :=
  Geometry.scaled_of_selection Geometry.select9

namespace A271775Prefix

def Good (n : ℕ) : Prop :=
  ∃ x y z w : ℕ,
    n = x^2 + y^2 + z^2 + w^2 ∧ y ≤ x ∧ z ≤ y ∧ z ≤ w ∧ IsSquare (x - y)

def force {α : Type} (f : ℕ → α) (v : ℕ) : α :=
  match v with
  | 0 => f 0
  | k + 1 => f (k + 1)

theorem force_eq {α : Type} (f : ℕ → α) (v : ℕ) : force f v = f v := by
  cases v <;> rfl

def lowMask (bits : ℕ) : ℕ := 2^bits - 1

def SquareSound (parity mask : ℕ) : Prop :=
  ∀ i, mask.testBit i = true → ∃ w, w % 2 = parity ∧ w^2 / 2 = i

def squareLoop : ℕ → ℕ → ℕ → ℕ
  | 0, _, acc => acc
  | k + 1, w, acc =>
    force (squareLoop k (w + 2)) (acc ||| ((1 : ℕ) <<< (w^2 / 2)))

theorem squareLoop_sound (parity k w acc : ℕ) (hw : w % 2 = parity)
    (hacc : SquareSound parity acc) : SquareSound parity (squareLoop k w acc) := by
  induction k generalizing w acc with
  | zero => exact hacc
  | succ k ih =>
    rw [squareLoop, force_eq]
    apply ih _ _ (by omega)
    intro i hi
    rw [Nat.testBit_or, Bool.or_eq_true] at hi
    rcases hi with h | h
    · exact hacc i h
    · rw [Nat.testBit_shiftLeft, Bool.and_eq_true] at h
      obtain ⟨hl, ht⟩ := h
      have hzero := Nat.testBit_one_eq_true_iff_self_eq_zero.mp ht
      exact ⟨w, hw, by have := of_decide_eq_true hl; omega⟩

def squaresEven : ℕ := squareLoop 708 0 0
def squaresOdd : ℕ := squareLoop 707 1 0

theorem squaresEven_sound : SquareSound 0 squaresEven :=
  squareLoop_sound _ _ _ _ rfl (by simp [SquareSound])

theorem squaresOdd_sound : SquareSound 1 squaresOdd :=
  squareLoop_sound _ _ _ _ rfl (by simp [SquareSound])

def PairSound (maxZ mask : ℕ) : Prop :=
  ∀ i, mask.testBit i = true → ∃ z w, z ≤ maxZ ∧ z^2 + w^2 = 2*i+1

def pairRow (evenBits oddBits z : ℕ) : ℕ :=
  (((if z % 2 = 0 then oddBits else evenBits) <<< (z^2 / 2)) &&& lowMask 1000000)

private theorem sq_mod_two (x : ℕ) : x^2 % 2 = x%2 := by
  rw [Nat.pow_mod]
  have h : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases h with h | h <;> simp [h]

theorem pairRow_sound {evenBits oddBits z : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) :
    PairSound z (pairRow evenBits oddBits z) := by
  intro i hi
  unfold pairRow at hi
  rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
  obtain ⟨⟨hlt, hbit⟩, _⟩ := hi
  have hle : z^2 / 2 ≤ i := of_decide_eq_true hlt
  by_cases hz : z%2 = 0
  · rw [if_pos hz] at hbit
    obtain ⟨w, hw, hs⟩ := ho _ hbit
    have hz' := sq_mod_two z
    have hw' := sq_mod_two w
    exact ⟨z, w, le_rfl, by omega⟩
  · rw [if_neg hz] at hbit
    obtain ⟨w, hw, hs⟩ := he _ hbit
    have hz' := sq_mod_two z
    have hw' := sq_mod_two w
    exact ⟨z, w, le_rfl, by omega⟩

theorem pair_le {m n b : ℕ} (hmn : m ≤ n) (h : PairSound m b) : PairSound n b := by
  intro i hi
  obtain ⟨z,w,hz,hw⟩ := h i hi
  exact ⟨z,w,hz.trans hmn,hw⟩

theorem pair_or {m a b : ℕ} (ha : PairSound m a) (hb : PairSound m b) :
    PairSound m (a ||| b) := by
  intro i hi
  rw [Nat.testBit_or, Bool.or_eq_true] at hi
  exact hi.elim (ha i) (hb i)

def pairLoop (evenBits oddBits : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, b => b
  | k + 1, z, b =>
    force (pairLoop evenBits oddBits k (z+1)) (b ||| pairRow evenBits oddBits z)

theorem pairLoop_sound {evenBits oddBits : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits)
    (limit k z b : ℕ) (hbound : z + k ≤ limit+1) (hb : PairSound limit b) :
    PairSound limit (pairLoop evenBits oddBits k z b) := by
  induction k generalizing z b with
  | zero => exact hb
  | succ k ih =>
    rw [pairLoop, force_eq]
    apply ih _ _ (by omega)
    exact pair_or hb (pair_le (by omega) (pairRow_sound he ho))

def pairs (evenBits oddBits maxZ : ℕ) : ℕ := pairLoop evenBits oddBits (maxZ+1) 0 0

theorem pairs_sound {evenBits oddBits : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (maxZ : ℕ) :
    PairSound maxZ (pairs evenBits oddBits maxZ) :=
  pairLoop_sound he ho _ _ _ _ (by omega) (by simp [PairSound])

def CoverSound (lo mask : ℕ) : Prop :=
  ∀ i, mask.testBit i = true → Good (2*(lo+i)+1)

theorem cover_or {l a b : ℕ} (ha : CoverSound l a) (hb : CoverSound l b) :
    CoverSound l (a ||| b) := by
  intro i hi
  rw [Nat.testBit_or, Bool.or_eq_true] at hi
  exact hi.elim (ha i) (hb i)

theorem gap_zero (y r : ℕ) {z w : ℕ} (hzy : z ≤ y) (hs : z^2 + w^2 = 2*r+1) :
    Good (2*(y^2+r)+1) := by
  rcases le_total z w with hzw | hwz
  · exact ⟨y,y,z,w,by omega,le_rfl,hzy,hzw,by simp⟩
  · exact ⟨y,y,w,z,by omega,le_rfl,hwz.trans hzy,hwz,by simp⟩

def aligned (lo width y b : ℕ) : ℕ :=
  (if lo ≤ y^2 then b <<< (y^2-lo) else b >>> (lo-y^2)) &&& lowMask width

theorem aligned_sound {lo width y b : ℕ} (hb : PairSound y b) :
    CoverSound lo (aligned lo width y b) := by
  intro i hi
  unfold aligned at hi
  rw [Nat.testBit_and, Bool.and_eq_true] at hi
  obtain ⟨hi, _⟩ := hi
  by_cases h : lo ≤ y^2
  · rw [if_pos h, Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
    obtain ⟨hl, hb'⟩ := hi
    have hp : y^2-lo ≤ i := of_decide_eq_true hl
    obtain ⟨z,w,hz,hw⟩ := hb _ hb'
    have hg := gap_zero y (i-(y^2-lo)) hz hw
    rwa [show y^2 + (i-(y^2-lo)) = lo+i by omega] at hg
  · rw [if_neg h, Nat.testBit_shiftRight] at hi
    obtain ⟨z,w,hz,hw⟩ := hb _ hi
    have hg := gap_zero y (lo-y^2+i) hz hw
    rwa [show y^2 + (lo-y^2+i) = lo+i by omega] at hg

def coverLoop (evenBits oddBits full lo width : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, g => g
  | k + 1, y, b, g =>
    force (fun next =>
      force (coverLoop evenBits oddBits full lo width k (y+1) next)
        (g ||| aligned lo width y next))
      (if 1000 ≤ y then full else b ||| pairRow evenBits oddBits y)

theorem coverLoop_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (hfull : PairSound 1000 full)
    (lo width k y b g : ℕ) (hb : PairSound y b) (hg : CoverSound lo g) :
    CoverSound lo (coverLoop evenBits oddBits full lo width k y b g) := by
  induction k generalizing y b g with
  | zero => exact hg
  | succ k ih =>
    rw [coverLoop, force_eq, force_eq]
    have hnext : PairSound y (if 1000 ≤ y then full else b ||| pairRow evenBits oddBits y) := by
      split
      · exact pair_le (by assumption) hfull
      · exact pair_or hb (pairRow_sound he ho)
    apply ih _ _ _ (pair_le (Nat.le_succ y) hnext)
    exact cover_or hg (aligned_sound hnext)

/-- This search only sets loop bounds. The soundness proof works with any bounds. -/
def sqrtLoop (n : ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | k+1, x =>
    let t := x + 2^k
    sqrtLoop n k (if t*t ≤ n then t else x)

def sqrtBound (n : ℕ) : ℕ := sqrtLoop n 15 0

def band (evenBits oddBits full lo width : ℕ) : ℕ :=
  let first := sqrtBound (lo-1000000)
  let last := sqrtBound (lo+width-1)
  force (fun b => coverLoop evenBits oddBits full lo width (last+1-first) first b 0)
    (if 1000 ≤ first then full else pairs evenBits oddBits first)

theorem band_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (hfull : PairSound 1000 full)
    (lo width : ℕ) : CoverSound lo (band evenBits oddBits full lo width) := by
  simp only [band, force_eq]
  apply coverLoop_sound he ho hfull
  · split
    · exact pair_le (by assumption) hfull
    · exact pairs_sound he ho _
  · simp [CoverSound]

end A271775Prefix

namespace A271775Prefix

structure Progression where
  step : ℕ
  first : ℕ
  stop : ℕ
  deriving DecidableEq

def Progression.Valid (r : Progression) : Prop :=
  (r.step = 81 ∨ r.step = 231) ∧ r.first < r.step

instance (r : Progression) : Decidable r.Valid := by
  unfold Progression.Valid
  infer_instance

def Progression.Contains (r : Progression) (i : ℕ) : Prop :=
  i % r.step = r.first ∧ i < r.stop

def Target (ranges : List Progression) (i : ℕ) : Prop :=
  ∃ r ∈ ranges, r.Contains i

def geom (base : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => 1 + base * geom base k

private theorem geom_mul_add (base count : ℕ) (hb : 0 < base) :
    geom base count * (base-1) + 1 = base^count := by
  induction count with
  | zero => simp [geom]
  | succ n ih =>
    rw [geom, pow_succ']
    calc
      (1 + base * geom base n) * (base - 1) + 1 =
          ((base - 1) + 1) + base * (geom base n * (base - 1)) := by ring
      _ = base * (geom base n * (base - 1) + 1) := by
        rw [Nat.sub_add_cancel (by omega : 1 ≤ base)]
        ring
      _ = base * base ^ n := by rw [ih]

def stripe (step count : ℕ) : ℕ := (2^(step*count)-1)/(2^step-1)

private theorem one_lt_two_pow {step : ℕ} (h : 0 < step) : 1 < (2 : ℕ)^step := by
  cases step with
  | zero => omega
  | succ n =>
    rw [pow_succ]
    have hpos : 0 < (2 : ℕ)^n := Nat.two_pow_pos n
    omega

theorem stripe_eq_geom {step : ℕ} (h : 0 < step) (count : ℕ) :
    stripe step count = geom (2^step) count := by
  have hg := geom_mul_add (2^step) count (Nat.two_pow_pos step)
  have hm : geom (2^step) count * (2^step-1) = (2^step)^count-1 := by omega
  unfold stripe
  rw [pow_mul, ← hm]
  exact Nat.mul_div_cancel _ (by have := one_lt_two_pow h; omega)

theorem geom_bit {step count index : ℕ} (hstep : 0 < step) (hi : index < count) :
    (geom (2^step) count).testBit (step*index) = true := by
  have hb := one_lt_two_pow hstep
  induction count generalizing index with
  | zero => omega
  | succ count ih =>
    rw [geom, Nat.add_comm 1, Nat.testBit_two_pow_mul_add _ hb]
    cases index with
    | zero => simpa [hstep] using Nat.testBit_one_zero
    | succ k =>
      have hprod : step*(k+1) = step*k + step := Nat.mul_succ _ _
      rw [hprod, if_neg (by omega : ¬ step * k + step < step), Nat.add_sub_cancel]
      exact ih (by omega)

theorem stripe_bit {step count index : ℕ} (hstep : 0 < step) (hi : index < count) :
    (stripe step count).testBit (step*index) = true := by
  rw [stripe_eq_geom hstep]
  exact geom_bit hstep hi

def Progression.offset (r : Progression) (lo : ℕ) : ℕ :=
  (r.first + r.step - lo % r.step) % r.step

def Progression.mask (r : Progression) (lo width : ℕ) : ℕ :=
  if r.stop ≤ lo then 0 else
    let first := r.offset lo
    let stop := min width (r.stop-lo)
    if first < stop then
      stripe r.step ((stop-1-first)/r.step+1) <<< first
    else 0

theorem Progression.mask_complete {r : Progression} (hv : r.Valid) {lo width i : ℕ}
    (hi : i < width) (hc : r.Contains (lo+i)) : (r.mask lo width).testBit i = true := by
  obtain ⟨hm,hr⟩ := hv
  obtain ⟨he,hstop⟩ := hc
  have hstep : 0 < r.step := by omega
  have hoff : r.offset lo = i%r.step := by
    rcases hm with hs | hs
    · simp [Progression.offset, hs] at he hr ⊢
      omega
    · simp [Progression.offset, hs] at he hr ⊢
      omega
  have hf : r.offset lo ≤ i := hoff ▸ Nat.mod_le _ _
  have hi' : i < min width (r.stop-lo) := by omega
  have hlt : r.offset lo < min width (r.stop-lo) := by omega
  have heq : r.offset lo + r.step*(i/r.step) = i := by
    rw [hoff]
    exact Nat.mod_add_div i r.step
  have hcount : i/r.step < (min width (r.stop-lo)-1-r.offset lo)/r.step+1 := by
    apply Nat.lt_succ_iff.mpr
    apply (Nat.le_div_iff_mul_le hstep).2
    rw [Nat.mul_comm]
    omega
  unfold Progression.mask
  rw [if_neg (by omega), if_pos hlt, Nat.testBit_shiftLeft, Bool.and_eq_true]
  refine ⟨decide_eq_true hf, ?_⟩
  rw [show i-r.offset lo = r.step*(i/r.step) by omega]
  exact stripe_bit hstep hcount

def targetLoop (lo width : ℕ) : List Progression → ℕ → ℕ
  | [], g => g
  | r :: rs, g => force (targetLoop lo width rs) (g ||| r.mask lo width)

theorem targetLoop_mono (lo width : ℕ) (rs : List Progression) (g i : ℕ)
    (h : g.testBit i = true) : (targetLoop lo width rs g).testBit i = true := by
  induction rs generalizing g with
  | nil => exact h
  | cons r rs ih =>
    rw [targetLoop, force_eq]
    apply ih
    rw [Nat.testBit_or, Bool.or_eq_true]
    exact Or.inl h

theorem targetLoop_complete (rs : List Progression) (hv : ∀ r ∈ rs, r.Valid)
    (lo width i g : ℕ) (hi : i < width) (h : Target rs (lo+i)) :
    (targetLoop lo width rs g).testBit i = true := by
  induction rs generalizing g with
  | nil => simp [Target] at h
  | cons r rs ih =>
    obtain ⟨p,hp,hc⟩ := h
    rw [targetLoop, force_eq]
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      apply targetLoop_mono
      rw [Nat.testBit_or, Bool.or_eq_true]
      exact Or.inr (Progression.mask_complete (hv r (List.mem_cons_self ..)) hi hc)
    · exact ih (fun s hs => hv s (List.mem_cons_of_mem _ hs)) _ ⟨p,hm,hc⟩

end A271775Prefix

namespace A271775Prefix

structure Witness where
  index : ℕ
  x : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  d : ℕ

def Witness.check (v : Witness) : Bool :=
  decide (2*v.index+1 = v.x^2+v.y^2+v.z^2+v.w^2 ∧
    v.y ≤ v.x ∧ v.z ≤ v.y ∧ v.z ≤ v.w ∧ v.x-v.y = v.d*v.d)

theorem Witness.sound {v : Witness} (h : v.check = true) : Good (2*v.index+1) := by
  obtain ⟨hn,hy,hz,hw,hd⟩ := of_decide_eq_true h
  exact ⟨v.x,v.y,v.z,v.w,hn,hy,hz,hw,v.d,hd⟩

def exceptionMask (lo width : ℕ) : List Witness → ℕ
  | [] => 0
  | v :: vs =>
    (if lo ≤ v.index ∧ v.index < lo+width then (1 : ℕ) <<< (v.index-lo) else 0)
      ||| exceptionMask lo width vs

theorem exceptionMask_sound (lo width : ℕ) (vs : List Witness)
    (hv : ∀ v ∈ vs, v.check = true) : CoverSound lo (exceptionMask lo width vs) := by
  induction vs with
  | nil => simp [CoverSound, exceptionMask]
  | cons v vs ih =>
    rw [exceptionMask]
    apply cover_or
    · split
      · rename_i h
        intro i hi
        rw [Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
        obtain ⟨hl, hbit⟩ := hi
        have hle : v.index-lo ≤ i := of_decide_eq_true hl
        have h0 := Nat.testBit_one_eq_true_iff_self_eq_zero.mp hbit
        have hg := Witness.sound (hv v (List.mem_cons_self ..))
        rwa [show v.index = lo+i by omega] at hg
      · simp [CoverSound]
    · exact ih (fun w hw => hv w (List.mem_cons_of_mem _ hw))

def checkedBand (evenBits oddBits full : ℕ) (rows : List Progression) (vs : List Witness)
    (lo width : ℕ) : Bool :=
  force (fun target => if target = 0 then true else
    decide (((band evenBits oddBits full lo width ||| exceptionMask lo width vs) &&& target)
      = target)) (targetLoop lo width rows 0)

theorem checkedBand_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (hf : PairSound 1000 full)
    {rows : List Progression} (hv : ∀ r ∈ rows, r.Valid)
    {vs : List Witness} (hw : ∀ v ∈ vs, v.check = true)
    {lo width : ℕ} (h : checkedBand evenBits oddBits full rows vs lo width = true)
    {i : ℕ} (hi : i < width) (ht : Target rows (lo+i)) : Good (2*(lo+i)+1) := by
  have hb := targetLoop_complete rows hv lo width i 0 hi ht
  unfold checkedBand at h
  rw [force_eq] at h
  split at h
  · rename_i hh
    rw [hh] at hb
    simp at hb
  · have eq := of_decide_eq_true h
    have hh := congrArg (fun m : ℕ => m.testBit i) eq
    rw [Nat.testBit_and, hb, Bool.and_true] at hh
    exact cover_or (band_sound he ho hf lo width) (exceptionMask_sound lo width vs hw) i hh

def width : ℕ := 1048576

def checkLoop (evenBits oddBits full : ℕ) (rows : List Progression) (vs : List Witness) :
    ℕ → ℕ → Bool
  | 0, _ => true
  | k+1, lo =>
    checkedBand evenBits oddBits full rows vs lo width &&
      checkLoop evenBits oddBits full rows vs k (lo+width)

theorem checkLoop_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (hf : PairSound 1000 full)
    {rows : List Progression} (hv : ∀ r ∈ rows, r.Valid)
    {vs : List Witness} (hw : ∀ v ∈ vs, v.check = true)
    {count lo : ℕ} (h : checkLoop evenBits oddBits full rows vs count lo = true) :
    ∀ i, lo ≤ i → i < lo+width*count → Target rows i → Good (2*i+1) := by
  induction count generalizing lo with
  | zero => intro i hlo hhi hi; simp at hhi; omega
  | succ k ih =>
    intro i hlo hhi ht
    rw [checkLoop, Bool.and_eq_true] at h
    by_cases hnear : i<lo+width
    · have hlt : i-lo < width := by omega
      have hsum : lo+(i-lo) = i := by omega
      have hh := checkedBand_sound he ho hf hv hw h.1 hlt (by rwa [hsum])
      rwa [hsum] at hh
    · apply ih h.2 i (by omega) ?_ ht
      rw [Nat.mul_succ] at hhi
      omega

def replay (rows : List Progression) (vs : List Witness) (count lo : ℕ) : Bool :=
  force (fun e => force (fun o => force (fun full =>
    checkLoop e o full rows vs count lo) (pairs e o 1000)) squaresOdd) squaresEven

theorem replay_sound {rows : List Progression} (hv : ∀ r ∈ rows, r.Valid)
    {vs : List Witness} (hw : ∀ v ∈ vs, v.check = true)
    {count lo : ℕ} (h : replay rows vs count lo = true) :
    ∀ i, lo ≤ i → i < lo+width*count → Target rows i → Good (2*i+1) := by
  simp only [replay, force_eq] at h
  exact checkLoop_sound squaresEven_sound squaresOdd_sound (pairs_sound squaresEven_sound squaresOdd_sound _)
    hv hw h

end A271775Prefix

namespace A271775Prefix
namespace Data

def gaps81 : List ℕ := [
  0, 0, 17, 0, 0, 14, 0, 0, 38, 0, 0, 8, 0, 0, 5, 0, 0, 29, 0, 0, 1, 0, 0, 4, 0, 0, 20, 0, 0, 10, 0, 0, 13, 0, 0,
  11, 0, 0, 19, 0, 0, 22, 0, 0, 2, 0, 0, 28, 0, 0, 31, 0, 0, 7, 0, 0, 37, 0, 0, 40, 0, 0, 16, 0, 0, 35, 0, 0, 32, 0,
  0, 25, 0, 0, 26, 0, 0, 23, 0, 0, 34]

def gaps231 : List ℕ := [
  18, 8, 0, 3, 1, 0, 9, 10, 0, 18, 1, 0, 30, 7, 0, 0, 4, 0, 6, 2, 0, 18, 7, 0, 3, 1, 0, 9, 17, 0, 3, 4, 0, 9, 5,
  0, 21, 10, 0, 6, 5, 0, 18, 1, 0, 3, 8, 0, 0, 4, 0, 0, 2, 0, 12, 2, 0, 0, 10, 0, 6, 2, 0, 3, 7, 0, 9, 8, 0, 12,
  10, 0, 24, 1, 0, 51, 7, 0, 0, 4, 0, 57, 2, 0, 39, 8, 0, 12, 13, 0, 0, 10, 0, 3, 2, 0, 9, 5, 0, 0, 11, 0, 36, 2, 0,
  24, 1, 0, 6, 1, 0, 0, 4, 0, 0, 1, 0, 12, 2, 0, 15, 4, 0, 15, 19, 0, 3, 13, 0, 3, 29, 0, 0, 11, 0, 3, 1, 0, 9, 5,
  0, 6, 4, 0, 6, 19, 0, 24, 1, 0, 6, 8, 0, 12, 4, 0, 0, 1, 0, 9, 2, 0, 36, 4, 0, 15, 5, 0, 3, 1, 0, 6, 1, 0, 51,
  4, 0, 0, 4, 0, 9, 2, 0, 0, 14, 0, 15, 2, 0, 3, 1, 0, 3, 13, 0, 9, 4, 0, 0, 5, 0, 12, 2, 0, 6, 10, 0, 6, 23, 0,
  3, 7, 0, 9, 1, 0, 0, 25, 0, 18, 2, 0, 30, 14, 0, 6, 17, 0, 36, 5, 0]

def exceptions : List Witness := [
  ⟨2, 2, 1, 0, 0, 1⟩,
  ⟨7, 3, 2, 1, 1, 1⟩,
  ⟨14, 4, 3, 0, 2, 1⟩,
  ⟨26, 3, 2, 2, 6, 1⟩,
  ⟨32, 6, 5, 0, 2, 1⟩,
  ⟨74, 9, 8, 0, 2, 1⟩,
  ⟨77, 9, 8, 1, 3, 1⟩,
  ⟨110, 11, 10, 0, 0, 1⟩,
  ⟨119, 11, 10, 3, 3, 1⟩,
  ⟨185, 13, 12, 3, 7, 1⟩,
  ⟨40544609, 6285, 6285, 305, 1412, 0⟩,
  ⟨110879151, 10479, 10479, 70, 1461, 0⟩]

end Data
end A271775Prefix

namespace A271775Prefix
namespace Data

def choose231 (r : ℕ) : ℕ := gaps231.getD r 0
def choose81 (r : ℕ) : ℕ := gaps81.getD r 0

def row231 (r : ℕ) : Progression := ⟨231,r,19*(choose231 r)^4⟩
def row81 (r : ℕ) : Progression := ⟨81,r,19*(choose81 r)^4⟩

def ranges : List Progression :=
  ((List.range 231).filter (fun r => (2*r+1)%3 != 2)).map row231 ++
  ((List.range 81).filter (fun r => (2*r+1)%3 == 2)).map row81

theorem row231_mem {r : ℕ} (hr : r < 231) (hm : (2*r+1)%3 ≠ 2) :
    row231 r ∈ ranges := by
  apply List.mem_append.mpr
  left
  apply List.mem_map.mpr
  exact ⟨r, by simp [hr, hm], rfl⟩

theorem row81_mem {r : ℕ} (hr : r < 81) (hm : (2*r+1)%3 = 2) :
    row81 r ∈ ranges := by
  apply List.mem_append.mpr
  right
  apply List.mem_map.mpr
  exact ⟨r, by simp [hr, hm], rfl⟩

theorem ranges_valid : ∀ r ∈ ranges, r.Valid := by
  have h : ranges.all (fun r => decide r.Valid) = true := by decide +kernel
  intro r hr
  exact of_decide_eq_true (List.all_eq_true.mp h r hr)

theorem exceptions_valid : ∀ v ∈ exceptions, v.check = true := by
  have h : exceptions.all (fun v => v.check) = true := by decide +kernel
  exact List.all_eq_true.mp h

theorem target_bound {i : ℕ} (h : Target ranges i) : i < 200564019 := by
  have h' : ranges.all (fun r => decide (r.stop ≤ 200564019)) = true := by decide +kernel
  obtain ⟨r,hr,_,hstop⟩ := h
  exact hstop.trans_le (of_decide_eq_true (List.all_eq_true.mp h' r hr))

def Checked (lo hi : ℕ) : Prop :=
  ∀ i, lo ≤ i → i < hi → Target ranges i → Good (2*i+1)

theorem checked_of_replay (lo count : ℕ) (h : replay ranges exceptions count lo = true) :
    Checked lo (lo+width*count) := replay_sound ranges_valid exceptions_valid h

theorem join_checked {lo mid hi : ℕ} (left : Checked lo mid) (right : Checked mid hi) :
    Checked lo hi := by
  intro i hlo hhi ht
  rcases Nat.lt_or_ge i mid with h | h
  · exact left i hlo h ht
  · exact right i h hhi ht

end Data
end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified00 : Checked 0 8388608 :=
  checked_of_replay 0 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified01 : Checked 8388608 16777216 :=
  checked_of_replay 8388608 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified02 : Checked 16777216 25165824 :=
  checked_of_replay 16777216 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified03 : Checked 25165824 33554432 :=
  checked_of_replay 25165824 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified04 : Checked 33554432 41943040 :=
  checked_of_replay 33554432 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified05 : Checked 41943040 50331648 :=
  checked_of_replay 41943040 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified06 : Checked 50331648 58720256 :=
  checked_of_replay 50331648 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified07 : Checked 58720256 67108864 :=
  checked_of_replay 58720256 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified08 : Checked 67108864 75497472 :=
  checked_of_replay 67108864 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified09 : Checked 75497472 83886080 :=
  checked_of_replay 75497472 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified10 : Checked 83886080 92274688 :=
  checked_of_replay 83886080 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified11 : Checked 92274688 100663296 :=
  checked_of_replay 92274688 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified12 : Checked 100663296 109051904 :=
  checked_of_replay 100663296 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified13 : Checked 109051904 117440512 :=
  checked_of_replay 109051904 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified14 : Checked 117440512 125829120 :=
  checked_of_replay 117440512 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified15 : Checked 125829120 134217728 :=
  checked_of_replay 125829120 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified16 : Checked 134217728 142606336 :=
  checked_of_replay 134217728 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified17 : Checked 142606336 150994944 :=
  checked_of_replay 142606336 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified18 : Checked 150994944 159383552 :=
  checked_of_replay 150994944 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified19 : Checked 159383552 167772160 :=
  checked_of_replay 159383552 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified20 : Checked 167772160 176160768 :=
  checked_of_replay 167772160 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified21 : Checked 176160768 184549376 :=
  checked_of_replay 176160768 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified22 : Checked 184549376 192937984 :=
  checked_of_replay 184549376 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem verified23 : Checked 192937984 201326592 :=
  checked_of_replay 192937984 8 (by decide +kernel)

end A271775Prefix

namespace A271775Prefix
open Data

theorem verified_up_to_limit : Checked 0 201326592 :=
  join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (join_checked (verified00) verified01) verified02) verified03) verified04) verified05) verified06) verified07) verified08) verified09) verified10) verified11) verified12) verified13) verified14) verified15) verified16) verified17) verified18) verified19) verified20) verified21) verified22) verified23

theorem finite_good {i : ℕ} (h : Target ranges i) : Good (2*i+1) := by
  have hlt : i < 201326592 := Nat.lt_of_lt_of_le (target_bound h) (by decide)
  exact verified_up_to_limit i (Nat.zero_le _) hlt h

end A271775Prefix

namespace A271775Prefix

open Data

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem compare231 :
    ∀ r : Fin 231, (2*r.val+1)%3 ≠ 2 →
      choose231 r.val = A271775.gap231 ((2*r.val+1)%231) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem compare81 :
    ∀ r : Fin 81, (2*r.val+1)%3 = 2 →
      choose81 r.val = A271775.gap81 ((2*r.val+1)%81) := by
  decide +kernel

theorem target_of_small {i : ℕ} (h : 2*i+1 < 38 * (A271775.chosenGap (2*i+1))^4) :
    Target ranges i := by
  unfold A271775.chosenGap at h
  by_cases hm : (2*i+1)%3 = 2
  · rw [if_pos hm] at h
    let r := i%81
    have hr : r < 81 := Nat.mod_lt _ (by decide)
    have he : (2*i+1)%81 = (2*r+1)%81 := by dsimp [r]; omega
    have hmode : (2*r+1)%3 = 2 := by dsimp [r]; omega
    have hd := compare81 ⟨r, hr⟩ hmode
    refine ⟨row81 r, row81_mem hr hmode, rfl, ?_⟩
    change i < 19*(choose81 r)^4
    change choose81 r = A271775.gap81 ((2*r+1)%81) at hd
    rw [he, ← hd] at h
    omega
  · rw [if_neg hm] at h
    let r := i%231
    have hr : r < 231 := Nat.mod_lt _ (by decide)
    have he : (2*i+1)%231 = (2*r+1)%231 := by dsimp [r]; omega
    have hmode : (2*r+1)%3 ≠ 2 := by dsimp [r]; omega
    have hd := compare231 ⟨r, hr⟩ hmode
    refine ⟨row231 r, row231_mem hr hmode, rfl, ?_⟩
    change i < 19*(choose231 r)^4
    change choose231 r = A271775.gap231 ((2*r+1)%231) at hd
    rw [he, ← hd] at h
    omega

end A271775Prefix

theorem A271775.smallOddCertificate : A271775.SmallOddCertificate := by
  intro n hn h
  obtain ⟨i, hi⟩ := hn
  have he : n = 2*i+1 := by omega
  subst n
  exact A271775Prefix.finite_good (A271775Prefix.target_of_small h)

theorem OMA.solution : type_of% @OMA.S_oeis_a271775.main :=
  A271775.good_of_certificates A271775.modularGeometry A271775.scaledGeometry
    A271775.smallOddCertificate

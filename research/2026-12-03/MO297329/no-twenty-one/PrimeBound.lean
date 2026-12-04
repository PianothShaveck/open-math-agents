import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.Linarith

open Polynomial
open scoped BigOperators Polynomial

namespace CyclotomicSupport

/-- Each residue class of exponents occurs in the cyclotomic polynomial
when the prime denominator and the cofactor are coprime. -/
private theorem allResiduesRat (p m : ℕ) (hp : p.Prime) (hm : 0 < m)
    (hcop : p.Coprime m) {r : ℕ} (hr : r < p) :
    ∃ e ∈ (cyclotomic (p*m) ℚ).support, e % p = r := by
  classical
  by_contra hmissing
  let F : ℚ[X] := cyclotomic (p*m) ℚ
  have hno (e : ℕ) (he : e ∈ F.support) : e % p ≠ r :=
    fun h => hmissing ⟨e, he, h⟩
  let a := Complex.exp (2 * Real.pi * Complex.I / m)
  have ha : IsPrimitiveRoot a m := Complex.isPrimitiveRoot_exp m hm.ne'
  let Q : ℂ[X] := ∑ e ∈ F.support,
    monomial (e % p) ((F.coeff e : ℂ) * a^e)
  have hdegQ : Q.natDegree ≤ p-1 := by
    refine natDegree_sum_le_of_forall_le F.support _ (fun e he => ?_)
    exact natDegree_monomial_le _ |>.trans (by have := Nat.mod_lt e hp.pos; omega)
  have hQcoeff : Q.coeff r = 0 := by
    simp only [Q, finsetSum_coeff, coeff_monomial]
    exact Finset.sum_eq_zero (fun e he => if_neg (hno e he))
  have hrootQ (b : ℂ) (hb : IsPrimitiveRoot b p) : Q.IsRoot b := by
    rw [IsRoot.def]
    have hab : IsPrimitiveRoot (a*b) (p*m) := by
      rw [IsPrimitiveRoot.iff_orderOf,
        (Commute.all a b).orderOf_mul_eq_mul_orderOf_of_coprime (by
          rw [← ha.eq_orderOf, ← hb.eq_orderOf]
          exact hcop.symm), ← ha.eq_orderOf, ← hb.eq_orderOf, mul_comm]
    have hz : (cyclotomic (p*m) ℂ).eval (a*b) = 0 :=
      hab.isRoot_cyclotomic (Nat.mul_pos hp.pos hm)
    have hmap : F.map (algebraMap ℚ ℂ) = cyclotomic (p*m) ℂ :=
      map_cyclotomic _ _
    rw [← hmap, ← eval₂_eq_eval_map, eval₂_eq_sum] at hz
    rw [← hz]
    simp only [Q, eval_finsetSum, eval_monomial, Polynomial.sum, mul_pow]
    refine Finset.sum_congr rfl fun e he => ?_
    have heq : b ^ e = b ^ (e % p) := by
      conv_lhs => rw [← Nat.mod_add_div e p, pow_add, pow_mul, hb.pow_eq_one, one_pow, mul_one]
    rw [heq, mul_assoc]
    rfl
  have hQzero : Q = 0 := by
    by_contra hQne
    let Pp : ℂ[X] := cyclotomic p ℂ
    have hPpne : Pp ≠ 0 := cyclotomic_ne_zero _ _
    let : NeZero (p : ℂ) := ⟨by exact_mod_cast hp.ne_zero⟩
    have hdiv : Pp ∣ Q := by
      refine (IsAlgClosed.splits Pp).dvd_of_roots_le_roots hPpne ?_
      apply (Multiset.le_iff_subset (roots_cyclotomic_nodup (n := p) (R := ℂ))).2
      intro b hb
      exact (mem_roots hQne).2 (hrootQ b ((isRoot_cyclotomic_iff).1 ((mem_roots hPpne).1 hb)))
    obtain ⟨U, hU⟩ := hdiv
    have hUne : U ≠ 0 := by
      intro h
      rw [hU, h, mul_zero] at hQne
      exact hQne rfl
    have hUnat : U.natDegree = 0 := by
      rw [hU, natDegree_mul hPpne hUne, show Pp.natDegree = p-1 by
        exact (natDegree_cyclotomic _ _).trans (Nat.totient_prime hp)] at hdegQ
      omega
    obtain ⟨c, hc⟩ := natDegree_eq_zero.mp hUnat
    rw [hU, ← hc, coeff_mul_C] at hQcoeff
    have hpc : Pp.coeff r = 1 := by
      have : Fact p.Prime := ⟨hp⟩
      simp [Pp, cyclotomic_prime, coeff_X_pow, hr]
    rw [hpc, one_mul] at hQcoeff
    apply hUne
    rw [← hc, hQcoeff, map_zero]
  let S := F.support.filter (fun e => e % p = 0)
  let P0 : ℚ[X] := ∑ e ∈ S, monomial (e / p) (F.coeff e)
  have hP0eval : aeval (a^p) P0 = 0 := by
    rw [aeval_def, eval₂_finsetSum]
    have h := congrArg (fun T : ℂ[X] => T.eval 0) hQzero
    simp only [Q, eval_finsetSum, eval_monomial, eval_zero, zero_pow_eq] at h
    rw [← h, Finset.sum_filter]
    refine Finset.sum_congr rfl fun e he => ?_
    split_ifs with he0
    · simp only [eval₂_monomial, ← pow_mul, mul_one]
      have hpe : p * (e / p) = e := by simpa [he0] using Nat.mod_add_div e p
      rw [hpe]
      rfl
    · simp
  have hF0 : F.coeff 0 = 1 := by
    apply cyclotomic_coeff_zero
    have := hp.two_le
    exact (by nlinarith : 1 < p*m)
  have hP00 : P0.coeff 0 = 1 := by
    simp only [P0, finsetSum_coeff, coeff_monomial]
    rw [Finset.sum_eq_single 0]
    · simp [hF0]
    · intro e he hne
      have h0 := (Finset.mem_filter.mp (show e ∈ S from he)).2
      have hneq : e / p ≠ 0 := by
        intro he'
        have := Nat.mod_add_div e p
        rw [h0, he', mul_zero, add_zero] at this
        exact hne this.symm
      simp [hneq]
    · intro he
      exfalso
      apply he
      simp [S, hF0, mem_support_iff]
  have hP0ne : P0 ≠ 0 := by
    intro h
    rw [h, coeff_zero] at hP00
    exact zero_ne_one hP00
  have hP0deg : P0.natDegree < m.totient := by
    have hmphi := Nat.totient_pos.mpr hm
    have h : P0.natDegree ≤ m.totient-1 := by
      refine natDegree_sum_le_of_forall_le S _ fun e he => (natDegree_monomial_le _).trans ?_
      have he' := le_natDegree_of_mem_supp e (Finset.mem_filter.mp (show e ∈ S from he)).1
      change e ≤ (cyclotomic (p*m) ℚ).natDegree at he'
      rw [natDegree_cyclotomic, Nat.totient_mul hcop, Nat.totient_prime hp] at he'
      have hlt : e / p < m.totient := by
        rw [Nat.div_lt_iff_lt_mul hp.pos, mul_comm]
        exact he'.trans_lt (Nat.mul_lt_mul_of_pos_right (by have := hp.pos; omega) hmphi)
      omega
    omega
  have hdiv : cyclotomic m ℚ ∣ P0 := by
    rw [cyclotomic_eq_minpoly_rat (ha.pow_of_coprime p hcop) hm, minpoly.dvd_iff]
    exact hP0eval
  have hle := natDegree_le_of_dvd hdiv hP0ne
  rw [natDegree_cyclotomic] at hle
  omega

theorem prime_le_support (p m : ℕ) (hp : p.Prime) (hm : 0 < m) (hcop : p.Coprime m) :
    p ≤ (cyclotomic (p*m) ℤ).support.card := by
  classical
  have hsub : Finset.range p ⊆
      (cyclotomic (p*m) ℚ).support.image (fun e => e % p) := by
    intro r hr
    obtain ⟨e, he, her⟩ := allResiduesRat p m hp hm hcop (Finset.mem_range.mp hr)
    exact Finset.mem_image.mpr ⟨e, he, her⟩
  calc
    p = (Finset.range p).card := (Finset.card_range p).symm
    _ ≤ ((cyclotomic (p*m) ℚ).support.image (fun e => e % p)).card :=
      Finset.card_le_card hsub
    _ ≤ (cyclotomic (p*m) ℚ).support.card := Finset.card_image_le
    _ = (cyclotomic (p*m) ℤ).support.card := by
      rw [← map_cyclotomic_int, support_map_of_injective _ Int.cast_injective]

#print axioms prime_le_support

end CyclotomicSupport



import PrimeBound
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Data.Nat.Squarefree
import Mathlib.Tactic.NormNum

open Polynomial
open scoped BigOperators Polynomial

namespace CyclotomicSupport

noncomputable def weight (n : Nat) : Nat := (cyclotomic n ℤ).support.card

theorem supportCard_expand {k : Nat} (hk : 0 < k) (f : ℤ[X]) :
    (expand ℤ k f).support.card = f.support.card := by
  have he : (expand ℤ k f).support = f.support.image (fun i => k*i) := by
    ext e
    rw [mem_support_iff, coeff_expand hk, Finset.mem_image]
    by_cases hd : k ∣ e
    · rw [if_pos hd]
      constructor
      · intro hc
        exact ⟨e/k, mem_support_iff.mpr hc, Nat.mul_div_cancel' hd⟩
      · rintro ⟨i, hi, rfl⟩
        simpa [Nat.mul_div_cancel_left _ hk] using mem_support_iff.mp hi
    · rw [if_neg hd]
      simp only [ne_eq, not_true_eq_false, false_iff]
      rintro ⟨i, _, rfl⟩
      exact hd (dvd_mul_right _ _)
  rw [he]
  exact Finset.card_image_iff.mpr (fun x _ y _ h => Nat.eq_of_mul_eq_mul_left hk h)

theorem squarefree_weight (n : Nat) (hn : 0 < n) :
    ∃ q, Squarefree q ∧ weight q = weight n := by
  classical
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hs : Squarefree n
    · exact ⟨n,hs,rfl⟩
    · rw [Nat.squarefree_iff_prime_squarefree] at hs
      push Not at hs
      obtain ⟨p,hp,k,hk⟩ := hs
      let m := p*k
      have hnm : n = p*m := by simpa [m, mul_assoc] using hk
      have hm : 0 < m := by
        by_contra! h
        have hnzero : n = 0 := by rw [hnm, Nat.eq_zero_of_le_zero h, mul_zero]
        omega
      have hlt : m < n := by
        rw [hnm]
        simpa using Nat.mul_lt_mul_of_pos_right hp.one_lt hm
      obtain ⟨q,hq,hw⟩ := ih m hlt hm
      refine ⟨q,hq,hw.trans ?_⟩
      unfold weight
      rw [hnm, mul_comm p m, ← cyclotomic_expand_eq_cyclotomic (n:=m) hp
        (show p ∣ m from dvd_mul_right p k)]
      exact (supportCard_expand hp.pos _).symm

theorem prime_le_weight_of_squarefree {n p : Nat} (hn : Squarefree n) (hp : p.Prime)
    (hd : p ∣ n) : p ≤ weight n := by
  obtain ⟨m, hm⟩ := hd
  have hmpos : 0 < m := by
    by_contra! h
    have := hn.ne_zero
    rw [hm, Nat.eq_zero_of_le_zero h, mul_zero] at this
    exact this rfl
  have hcop : p.Coprime m := by
    apply (hp.coprime_iff_not_dvd).2
    intro h
    exact (Nat.squarefree_iff_prime_squarefree.mp hn p hp) (hm ▸ mul_dvd_mul_left p h)
  simpa only [weight, hm] using prime_le_support p m hp hmpos hcop

private theorem cyclotomic_two_mul_comp_neg {m : Nat} (hm : 1 < m) (hood : Odd m) :
    cyclotomic (2*m) ℤ = (cyclotomic m ℤ).comp (-X) := by
  have hm0 : m ≠ 0 := by omega
  have hcop : (2 : Nat).Coprime m := by
    apply (Nat.prime_two.coprime_iff_not_dvd).2
    exact fun h => (Nat.not_even_iff_odd.mpr hood) (even_iff_two_dvd.mpr h)
  let F : ℂ[X] := cyclotomic m ℂ
  let G : ℂ[X] := cyclotomic (2*m) ℂ
  let Q : ℂ[X] := F.comp (-X)
  have hF : F.Monic := cyclotomic.monic _ _
  have hG : G.Monic := cyclotomic.monic _ _
  have hgt : 2 < m := by rcases hood with ⟨j,hj⟩; omega
  have heven : Even F.natDegree := by
    rw [show F.natDegree = m.totient from natDegree_cyclotomic _ _]
    exact Nat.totient_even hgt
  have hQ : Q.Monic := by
    simpa [Q, heven.neg_one_pow] using hF.neg_one_pow_natDegree_mul_comp_neg_X
  have : NeZero (m : ℂ) := ⟨by exact_mod_cast hm0⟩
  have hQroots : Q.roots.Nodup := by
    rw [show Q.roots = F.roots.map (fun x => -x) from roots_comp_neg_X F]
    exact (roots_cyclotomic_nodup (n := m) (R := ℂ)).map neg_injective
  have hdiv : Q ∣ G := by
    refine (IsAlgClosed.splits Q).dvd_of_roots_le_roots hQ.ne_zero
      ((Multiset.le_iff_subset hQroots).2 ?_)
    intro x hx
    rw [show Q.roots = F.roots.map (fun x => -x) from roots_comp_neg_X F,
      Multiset.mem_map] at hx
    obtain ⟨a, ha, rfl⟩ := hx
    have ha' := (isRoot_cyclotomic_iff).1 ((mem_roots hF.ne_zero).1 ha)
    have hneg : IsPrimitiveRoot (-a) (2*m) := by
      have hord : orderOf (-1 : ℂ) = 2 := by rw [orderOf_neg_one]; norm_num
      rw [IsPrimitiveRoot.iff_orderOf, ← neg_one_mul,
        (Commute.all (-1 : ℂ) a).orderOf_mul_eq_mul_orderOf_of_coprime (by
          rw [hord, ← ha'.eq_orderOf]
          exact hcop), hord, ← ha'.eq_orderOf]
    exact (mem_roots hG.ne_zero).2 (hneg.isRoot_cyclotomic (by omega))
  have hdeg : G.natDegree ≤ Q.natDegree := by
    have hQdeg : Q.natDegree = F.natDegree := by
      exact natDegree_eq_of_degree_eq (degree_comp_neg_X (p:=F))
    rw [hQdeg]
    change (cyclotomic (2*m) ℂ).natDegree ≤ (cyclotomic m ℂ).natDegree
    simp [natDegree_cyclotomic, Nat.totient_mul hcop]
  have hGQ : G = Q := eq_of_monic_of_dvd_of_natDegree_le hQ hG hdiv hdeg
  apply map_injective (Int.castRingHom ℂ) Int.cast_injective
  simpa only [Polynomial.map_comp, Polynomial.map_neg, Polynomial.map_X,
    map_cyclotomic_int] using hGQ

private theorem coeff_comp_negative_X (f : ℤ[X]) (i : Nat) :
    (f.comp (-X)).coeff i = f.coeff i * (-1)^i := by
  rw [comp_eq_sum_left]
  simp only [Polynomial.sum, finsetSum_coeff]
  have hterm (j : Nat) :
      (C (f.coeff j) * (-X)^j).coeff i =
        if i = j then f.coeff j * (-1)^j else 0 := by
    rw [← neg_one_mul (X : ℤ[X]), mul_pow, show (-1 : ℤ[X]) = C (-1 : ℤ) by simp,
      ← C_pow, ← mul_assoc, ← C_mul, coeff_C_mul_X_pow]
  simp_rw [hterm]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j hj hji
    simp [Ne.symm hji]
  · intro hi
    have hz : f.coeff i = 0 := by simpa [mem_support_iff] using hi
    simp [hz]

theorem weight_two_mul_odd (m : Nat) (hm : Odd m) : weight (2*m) = weight m := by
  by_cases h : m = 1
  · subst m
    unfold weight
    rw [mul_one, cyclotomic_two, cyclotomic_one]
    congr 1
    ext j
    by_cases h0 : j = 0
    · simp [h0, mem_support_iff, coeff_add, coeff_sub, coeff_X, coeff_one]
    · by_cases h1 : j = 1
      · simp [h1, mem_support_iff, coeff_add, coeff_sub, coeff_X, coeff_one]
      · simp [h0, Ne.symm h1, mem_support_iff, coeff_add, coeff_sub, coeff_X, coeff_one]
  · have hm1 : 1 < m := by rcases hm with ⟨a, ha⟩; omega
    unfold weight
    rw [cyclotomic_two_mul_comp_neg hm1 hm]
    congr 1
    ext i
    rw [mem_support_iff, mem_support_iff, coeff_comp_negative_X]
    constructor
    · intro hprod hz
      exact hprod (by simp [hz])
    · intro hz
      exact mul_ne_zero hz (pow_ne_zero _ (by norm_num))

theorem odd_squarefree_weight (n : Nat) (hn : 0 < n) :
    ∃ q, Odd q ∧ Squarefree q ∧ weight q = weight n := by
  obtain ⟨q,hq,hweight⟩ := squarefree_weight n hn
  by_cases hqodd : Odd q
  · exact ⟨q,hqodd,hq,hweight⟩
  · have h2 : (2 : Nat) ∣ q := even_iff_two_dvd.mp (Nat.not_odd_iff_even.mp hqodd)
    obtain ⟨m,hm⟩ := h2
    have hmnd : ¬ (2 : Nat) ∣ m := by
      intro h
      exact (Nat.squarefree_iff_prime_squarefree.mp hq 2 Nat.prime_two)
        (hm ▸ mul_dvd_mul_left _ h)
    have hmodd : Odd m := Nat.not_even_iff_odd.mp (fun h => hmnd (even_iff_two_dvd.mp h))
    have hmsq : Squarefree m := hq.squarefree_of_dvd (hm ▸ dvd_mul_left m 2)
    exact ⟨m,hmodd,hmsq,((weight_two_mul_odd m hmodd).symm.trans (hm ▸ hweight))⟩

end CyclotomicSupport

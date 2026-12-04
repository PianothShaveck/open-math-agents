import PackedProof
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Reverse

open Polynomial
open scoped BigOperators Polynomial

namespace CyclotomicIntegerCertificate

private theorem pieces (h : certified i = true) :
    rowArith i = true ∧ rowEquation i = true ∧ rowSupport i = true := by
  simp only [certified, Bool.and_eq_true, and_assoc] at h
  exact h

private theorem conv_eq_sum (a b : Array Int) (j : Nat) :
    convolution a b j = ∑ k ∈ Finset.range (j+1), a[k]! * b[j-k]! := by
  unfold convolution
  rw [← List.toFinset_range, List.sum_toFinset _ List.nodup_range]

private theorem rowBase (h : rowArith 0 = true) :
    rows[0]!.index = 1 ∧ rows[0]!.degree = 1 := by
  simpa only [rowArith, beq_self_eq_true, if_true, Bool.and_eq_true, beq_iff_eq] using h

private theorem rowStep {i : Nat} (hi : i ≠ 0) (h : rowArith i = true) :
    let f := rows[i]!
    let g := rows[f.parent]!
    f.parent < i ∧ f.prime ∈ primes ∧ f.index = g.index * f.prime ∧
      g.index % f.prime ≠ 0 ∧ f.degree = g.degree * (f.prime-1) ∧ f.degree % 2 = 0 := by
  simpa only [rowArith, beq_iff_eq, hi, if_false, Bool.and_eq_true, decide_eq_true_eq,
    List.contains_iff_mem, bne_iff_ne, and_assoc] using h

private theorem prime_of_mem_primes {p : Nat} (hp : p ∈ primes) : p.Prime := by
  simp only [primes, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

private theorem rowEqAt {i j : Nat} (hj : j ≤ 64) (h : rowEquation i = true)
    (hp : i ≠ 0 → 0 < rows[i]!.prime) :
    let f := rows[i]!
    let g := rows[f.parent]!
    if i = 0 then
      f.coefficients[j]! = (if j = 0 then -1 else if j = 1 then 1 else 0)
    else
      convolution f.coefficients g.coefficients j =
        (if j % f.prime = 0 then g.coefficients[j/f.prime]! else 0) := by
  by_cases hi : i = 0
  · subst i
    unfold rowEquation at h
    simp only [beq_self_eq_true, if_true] at h
    have hh := List.all_eq_true.mp h j (List.mem_range.mpr (by omega))
    simpa only [if_true, beq_iff_eq] using hh
  · unfold rowEquation at h
    simp only [beq_iff_eq, hi, if_false, Bool.and_eq_true, and_assoc] at h
    obtain ⟨ha, hb, heq⟩ := h
    simp only [hi, if_false]
    exact packed_convolution _ _ _ (hp hi) ha hb heq j hj

private theorem const_ne_zero (n : Nat) (hn : 0 < n) :
    (cyclotomic n ℤ).coeff 0 ≠ 0 := by
  rcases eq_or_lt_of_le (Nat.succ_le_iff.mpr hn) with h | h
  · subst n
    simp [cyclotomic_one]
  · simp [cyclotomic_coeff_zero ℤ h]

set_option maxRecDepth 2048 in
/-- Check the table against the cyclotomic expansion identity, inducting on
first the index row and then the coefficient degree. -/
private theorem degreeAndPrefix
    (hcert : ∀ j < 128, certified j = true) (i : Nat) (hi : i < 128) :
    let f := rows[i]!
    0 < f.index ∧ (cyclotomic f.index ℤ).natDegree = f.degree ∧
      ∀ j ≤ 64, (cyclotomic f.index ℤ).coeff j = f.coefficients[j]! := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    let f := rows[i]!
    obtain ⟨harith, hequation, _⟩ := pieces (hcert i hi)
    by_cases hz : i = 0
    · subst i
      obtain ⟨hindex, hdegree⟩ := rowBase harith
      change 0 < f.index ∧ (cyclotomic f.index ℤ).natDegree = f.degree ∧ _
      change f.index = 1 at hindex
      change f.degree = 1 at hdegree
      refine ⟨hindex ▸ Nat.zero_lt_one, ?_, ?_⟩
      · rw [hindex, hdegree, natDegree_cyclotomic, Nat.totient_one]
      · intro j hj
        have hrow := rowEqAt (i:=0) hj hequation (fun h => False.elim (h rfl))
        change f.coefficients[j]! = _ at hrow
        rw [hindex, hrow, cyclotomic_one, coeff_sub, coeff_X, coeff_one]
        split_ifs with h0 h1 <;> omega
    · let g := rows[f.parent]!
      have hstep := rowStep hz harith
      rcases hstep with ⟨hparent, hp, hn, hnd, hd, heven⟩
      have hpprime := prime_of_mem_primes hp
      obtain ⟨hgpos, hgdegree, hgcoeff⟩ :=
        ih f.parent hparent (hparent.trans hi)
      have hdvd : ¬ f.prime ∣ g.index := by
        intro h
        exact hnd (Nat.mod_eq_zero_of_dvd h)
      have hcop := (hpprime.coprime_iff_not_dvd).2 hdvd
      have hpos : 0 < f.index := hn ▸ Nat.mul_pos hgpos hpprime.pos
      refine ⟨hpos, ?_, ?_⟩
      · rw [natDegree_cyclotomic, hn, Nat.totient_mul hcop.symm,
          Nat.totient_prime hpprime, ← natDegree_cyclotomic g.index ℤ, hgdegree, hd]
      · intro j
        induction j using Nat.strong_induction_on with
        | h j ihj =>
          intro hj
          let P := cyclotomic f.index ℤ
          let Q := cyclotomic g.index ℤ
          have hidentity : expand ℤ f.prime Q = P * Q := by
            change expand ℤ f.prime (cyclotomic g.index ℤ) =
              cyclotomic f.index ℤ * cyclotomic g.index ℤ
            rw [hn]
            exact cyclotomic_expand_eq_cyclotomic_mul hpprime hdvd ℤ
          have hreal := congrArg (fun T : ℤ[X] => T.coeff j) hidentity
          rw [coeff_expand hpprime.pos, coeff_mul,
            Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun k l => P.coeff k * Q.coeff l) j,
            Finset.sum_range_succ] at hreal
          have htable := rowEqAt (i:=i) hj hequation (fun _ => hpprime.pos)
          simp only [hz, if_false] at htable
          change convolution f.coefficients g.coefficients j = _ at htable
          rw [conv_eq_sum, Finset.sum_range_succ] at htable
          have hrest :
              ∑ k ∈ Finset.range j, P.coeff k * Q.coeff (j-k) =
                ∑ k ∈ Finset.range j, f.coefficients[k]! * g.coefficients[j-k]! := by
            refine Finset.sum_congr rfl fun k hk => ?_
            have hk' := Finset.mem_range.mp hk
            rw [ihj k hk' (by omega), hgcoeff (j-k) (by omega)]
          have hright :
              (if f.prime ∣ j then Q.coeff (j/f.prime) else 0) =
                (if j % f.prime = 0 then g.coefficients[j/f.prime]! else 0) := by
            by_cases hh : j % f.prime = 0
            · simp only [Nat.dvd_iff_mod_eq_zero, hh, if_true]
              exact hgcoeff _ ((Nat.div_le_self _ _).trans hj)
            · simp [Nat.dvd_iff_mod_eq_zero, hh]
          rw [hright, hrest, Nat.sub_self, hgcoeff 0 (by decide)] at hreal
          rw [Nat.sub_self] at htable

          have hm : P.coeff j * g.coefficients[0]! = f.coefficients[j]! * g.coefficients[0]! :=
            add_left_cancel (hreal.symm.trans htable.symm)
          exact mul_right_cancel₀ (by rw [← hgcoeff 0 (by decide)]; exact const_ne_zero _ hgpos) hm

private theorem cyclotomic_reciprocal {n : Nat} (hn : 1 < n) :
    (cyclotomic n ℤ).reverse = cyclotomic n ℤ := by
  let F : ℤ[X] := cyclotomic n ℤ
  let mapInt := Int.castRingHom ℂ
  let P := cyclotomic n ℂ
  let Q := F.reverse.map mapInt
  have hn0 : n ≠ 0 := by omega
  have : NeZero (n : ℂ) := ⟨by exact_mod_cast hn0⟩
  have hF0 : F.coeff 0 = 1 := cyclotomic_coeff_zero ℤ hn
  have hFtr : F.natTrailingDegree = 0 := by
    rw [natTrailingDegree_eq_zero]
    exact Or.inr (by rw [hF0]; exact one_ne_zero)
  have hrev : F.reverse.Monic := by
    change F.reverse.leadingCoeff = 1
    rw [reverse_leadingCoeff, trailingCoeff, hFtr, hF0]
  have hQ : Q.Monic := hrev.map _
  have hP : P.Monic := cyclotomic.monic _ _
  have hdiv : P ∣ Q := by
    refine (IsAlgClosed.splits P).dvd_of_roots_le_roots hP.ne_zero ?_
    apply (Multiset.le_iff_subset (roots_cyclotomic_nodup (n := n) (R := ℂ))).2
    intro a ha
    have hprim : IsPrimitiveRoot a n := (isRoot_cyclotomic_iff).1
      ((mem_roots hP.ne_zero).1 ha)
    have ha0 : a ≠ 0 := hprim.ne_zero hn0
    have hb0 : a⁻¹ ≠ 0 := inv_ne_zero ha0
    let : Invertible a⁻¹ := invertibleOfNonzero hb0
    apply (mem_roots hQ.ne_zero).2
    rw [IsRoot.def]
    change (F.reverse.map mapInt).eval a = 0
    rw [← eval₂_eq_eval_map]
    have hb : (cyclotomic n ℂ).eval a⁻¹ = 0 :=
      hprim.inv.isRoot_cyclotomic (by omega)
    rw [← map_cyclotomic_int, ← eval₂_eq_eval_map] at hb
    have hx := (eval₂_reverse_eq_zero_iff mapInt a⁻¹ F).2 hb
    simpa [invOf_eq_inv] using hx
  have hdeg : Q.natDegree ≤ P.natDegree := by
    rw [show Q.natDegree = F.reverse.natDegree by
      exact natDegree_map_eq_of_injective Int.cast_injective _]
    rw [show P.natDegree = F.natDegree by
      simp only [P, F, natDegree_cyclotomic]]
    exact reverse_natDegree_le _
  have hQP : Q = P := eq_of_monic_of_dvd_of_natDegree_le hP hQ hdiv hdeg
  apply map_injective mapInt Int.cast_injective
  change Q = F.map mapInt
  rw [hQP, map_cyclotomic_int]

private theorem support_from_half (f : ℤ[X]) (hrev : f.reverse = f)
    {D B : Nat} (hD : f.natDegree = 2*D) (hB : B ≤ D) :
    let low := ((Finset.range (B+1)).filter (fun j => f.coeff j ≠ 0)).card
    if B = D then
      f.support.card = 2*low - (if f.coeff B ≠ 0 then 1 else 0)
    else 2*low ≤ f.support.card := by
  let L := (Finset.range (B+1)).filter (fun j => f.coeff j ≠ 0)
  let H := L.image (fun i => 2*D-i)
  have hsym (i : Nat) (hi : i ≤ 2*D) : f.coeff (2*D-i) = f.coeff i := by
    have h := congrArg (fun g : ℤ[X] => g.coeff i) hrev
    rw [coeff_reverse, hD, revAt_le hi] at h
    exact h
  have hL : L ⊆ f.support := fun i hi => by
    exact mem_support_iff.mpr (Finset.mem_filter.mp (show i ∈ L from hi)).2
  have hH : H ⊆ f.support := by
    intro i hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp (show i ∈ H from hi)
    have h := Finset.mem_range.mp (Finset.mem_filter.mp (show j ∈ L from hj)).1
    rw [mem_support_iff, hsym j (by omega)]
    exact mem_support_iff.mp (hL hj)
  have hHcard : H.card = L.card := by
    apply Finset.card_image_iff.mpr
    intro i hi j hj h
    have hi' := Finset.mem_range.mp (Finset.mem_filter.mp (show i ∈ L from hi)).1
    have hj' := Finset.mem_range.mp (Finset.mem_filter.mp (show j ∈ L from hj)).1
    change 2*D-i = 2*D-j at h
    omega
  change if B = D then f.support.card = 2*L.card - _ else 2*L.card ≤ f.support.card
  by_cases hBD : B = D
  · rw [if_pos hBD]
    have hunion : L ∪ H = f.support := by
      apply Finset.Subset.antisymm (Finset.union_subset hL hH)
      intro i hi
      have hid : i ≤ 2*D := by simpa [hD] using le_natDegree_of_mem_supp i hi
      by_cases hil : i ≤ B
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr (by omega), mem_support_iff.mp hi⟩))
      · apply Finset.mem_union.mpr
        right
        apply Finset.mem_image.mpr
        refine ⟨2*D-i, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩, by omega⟩
        rw [hsym i hid]
        exact mem_support_iff.mp hi
    have hinter : L ∩ H = (if f.coeff B ≠ 0 then {B} else ∅) := by
      ext i
      constructor
      · intro hi
        obtain ⟨hil, hih⟩ := Finset.mem_inter.mp hi
        obtain ⟨j, hj, hji⟩ := Finset.mem_image.mp (show i ∈ H from hih)
        have hi' := Finset.mem_range.mp (Finset.mem_filter.mp (show i ∈ L from hil)).1
        have hj' := Finset.mem_range.mp (Finset.mem_filter.mp (show j ∈ L from hj)).1
        change 2*D-j = i at hji
        have hie : i = B := by omega
        have hgood : f.coeff B ≠ 0 := by
          rw [← hie]
          exact mem_support_iff.mp (hL hil)
        rw [if_pos hgood]
        exact Finset.mem_singleton.mpr hie
      · intro hi
        by_cases hgood : f.coeff B ≠ 0
        · rw [if_pos hgood] at hi
          have hie := Finset.mem_singleton.mp hi
          subst i
          have hbl : B ∈ L := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hgood⟩
          exact Finset.mem_inter.mpr ⟨hbl, Finset.mem_image.mpr ⟨B,hbl,by omega⟩⟩
        · rw [if_neg hgood] at hi
          exact False.elim (Finset.notMem_empty _ hi)
    have hc := Finset.card_union_add_card_inter L H
    rw [hunion, hinter, hHcard] at hc
    by_cases hgood : f.coeff B ≠ 0 <;> simp [hgood] at hc ⊢ <;> omega
  · rw [if_neg hBD]
    have hdis : Disjoint L H := by
      refine Finset.disjoint_left.mpr fun i hi hh => ?_
      obtain ⟨j, hj, hji⟩ := Finset.mem_image.mp (show i ∈ H from hh)
      have hi' := Finset.mem_range.mp (Finset.mem_filter.mp (show i ∈ L from hi)).1
      have hj' := Finset.mem_range.mp (Finset.mem_filter.mp (show j ∈ L from hj)).1
      change 2*D-j = i at hji
      omega
    have hs := Finset.card_le_card (Finset.union_subset hL hH)
    rw [Finset.card_union_of_disjoint hdis, hHcard] at hs
    simpa only [two_mul] using hs

private theorem listCount_eq_card (a : Array Int) (B : Nat) :
    ((List.range (B+1)).filter (fun j => a[j]! != 0)).length =
      ((Finset.range (B+1)).filter (fun j => a[j]! ≠ 0)).card := by
  rw [← List.toFinset_card_of_nodup (List.nodup_range.filter _),
    List.toFinset_filter, List.toFinset_range]
  simp only [bne_iff_ne]

set_option maxRecDepth 4096 in
theorem support_ne_21_of_row
    (hcert : ∀ j < 128, certified j = true) {i : Nat} (hi : i < 128) :
    (cyclotomic rows[i]!.index ℤ).support.card ≠ 21 := by
  let f := rows[i]!
  let P := cyclotomic f.index ℤ
  obtain ⟨harith, _, hsupport⟩ := pieces (hcert i hi)
  obtain ⟨hpos, hdeg, hprefix⟩ := degreeAndPrefix hcert i hi
  by_cases hz : i = 0
  · subst i
    have hn := (rowBase harith).1
    rw [hn, cyclotomic_one]
    have hs : ((X : ℤ[X]) - 1).support ⊆ ({0, 1} : Finset Nat) := by
      intro j hj
      rw [mem_support_iff, coeff_sub, coeff_X, coeff_one] at hj
      by_cases h0 : j = 0
      · simp [h0]
      · by_cases h1 : j = 1
        · simp [h1]
        · simp [h0, Ne.symm h1] at hj
    have hc := Finset.card_le_card hs
    norm_num at hc
    omega
  · obtain ⟨_, hp, hn, _, _, heven⟩ := rowStep hz harith
    have hnat : 1 < f.index := by
      have cpp := (prime_of_mem_primes hp).one_lt
      have hparent := (degreeAndPrefix hcert f.parent ((rowStep hz harith).1.trans hi)).1
      rw [hn]
      exact cpp.trans_le (Nat.le_mul_of_pos_left _ hparent)
    let D := f.degree / 2
    let B := min 64 D
    have hB : B ≤ D := min_le_right _ _
    have hB64 : B ≤ 64 := min_le_left _ _
    have hD : P.natDegree = 2*D := by
      change f.degree % 2 = 0 at heven
      change P.natDegree = 2*(f.degree / 2)
      rw [hdeg]
      have h := Nat.div_add_mod f.degree 2
      rw [heven, add_zero] at h
      exact h.symm
    have hc :=
      support_from_half P (cyclotomic_reciprocal hnat) hD hB
    have hlist :
        ((List.range (B+1)).filter (fun j => f.coefficients[j]! != 0)).length =
          ((Finset.range (B+1)).filter (fun j => P.coeff j ≠ 0)).card := by
      rw [listCount_eq_card]
      apply congrArg Finset.card
      apply Finset.filter_congr
      intro j hj
      rw [show P.coeff j = f.coefficients[j]! from hprefix j
          ((Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)).trans hB64)]
    have hmid : P.coeff B = f.coefficients[B]! := hprefix B hB64
    simp only [rowSupport, beq_iff_eq, hz, if_false] at hsupport
    change (if B = D then
      (2 * ((List.range (B + 1)).filter (fun j => f.coefficients[j]! != 0)).length -
        (if f.coefficients[B]! != 0 then 1 else 0)) != 21
      else decide (21 < 2 * ((List.range (B + 1)).filter
        (fun j => f.coefficients[j]! != 0)).length)) = true at hsupport
    rw [hlist, ← hmid] at hsupport
    by_cases hfull : B = D
    · rw [if_pos hfull] at hsupport hc
      have hne := bne_iff_ne.mp hsupport
      have indicator :
          (if (P.coeff B != 0) = true then (1 : Nat) else 0) =
            (if P.coeff B ≠ 0 then 1 else 0) := by
        simp only [bne_iff_ne]
      rw [indicator] at hne
      exact fun he => hne (hc.symm.trans he)
    · rw [if_neg hfull] at hsupport hc
      exact ne_of_gt (lt_of_lt_of_le (of_decide_eq_true hsupport) hc)

end CyclotomicIntegerCertificate

import IntegerRows
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Int.Lemmas
import Mathlib.Tactic.NormNum

open Polynomial
open scoped BigOperators Polynomial

namespace CyclotomicIntegerCertificate

private noncomputable def entryPoly (a : Array Int) : ℤ[X] :=
  ∑ i ∈ Finset.range 65, monomial i a[i]!

private theorem coeff_entryPoly (a : Array Int) {i : Nat} (hi : i ≤ 64) :
    (entryPoly a).coeff i = a[i]! := by
  simp [entryPoly, finsetSum_coeff, coeff_monomial, show i < 65 by omega]

private theorem eval_entryPoly (a : Array Int) (scale : Nat) :
    (entryPoly a).eval (packedBase^scale) = packed a scale := by
  simp only [entryPoly, packed, eval_finsetSum, eval_monomial]
  rw [← List.toFinset_range, List.sum_toFinset _ List.nodup_range]
  congr 1
  apply List.map_congr_left
  intro i hi
  rw [← pow_mul, mul_comm scale i]

/-- If the packed value vanishes modulo a power of the packing base,
each of the bounded coefficients below that power vanishes. -/
private theorem bounded_coeff_of_packed
    (F : ℤ[X]) (k : Nat) (hdiv : packedBase^k ∣ F.eval packedBase)
    (hsmall : ∀ i < k, |F.coeff i| < packedBase) :
    ∀ i < k, F.coeff i = 0 := by
  induction k generalizing F with
  | zero =>
    intro i hi
    omega
  | succ k ih =>
    have hsplit := congrArg (fun P : ℤ[X] => P.eval packedBase) (X_mul_divX_add F)
    simp only [eval_add, eval_mul, eval_X, eval_C] at hsplit
    have hbase : packedBase ∣ F.eval packedBase :=
      (dvd_pow_self _ (by omega : k+1 ≠ 0)).trans hdiv
    have hconstDiv : packedBase ∣ F.coeff 0 := by
      have hd : packedBase ∣ F.eval packedBase - packedBase * F.divX.eval packedBase :=
        Int.dvd_sub hbase (dvd_mul_right _ _)
      rwa [← hsplit, add_sub_cancel_left] at hd
    have hzero : F.coeff 0 = 0 := by
      by_contra hne
      have habs := Int.natAbs_le_of_dvd_ne_zero hconstDiv hne
      have hlt := hsmall 0 (by omega)
      rw [Int.abs_eq_natAbs] at hlt
      change ((F.coeff 0).natAbs : Int) < (10000 : Int) at hlt
      change 10000 ≤ (F.coeff 0).natAbs at habs
      omega
    rw [hzero, add_zero] at hsplit
    have hnext : packedBase^k ∣ F.divX.eval packedBase := by
      obtain ⟨c,hc⟩ := hdiv
      refine ⟨c, mul_left_cancel₀ (by decide : packedBase ≠ 0) ?_⟩
      rw [hsplit, hc, pow_succ', mul_assoc]
    have hnextSmall (i : Nat) (hi : i < k) : |F.divX.coeff i| < packedBase := by
      rw [coeff_divX]
      exact hsmall _ (by omega)
    intro i hi
    cases i with
    | zero => exact hzero
    | succ i =>
      rw [← coeff_divX]
      exact ih _ hnext hnextSmall i (by omega)

private theorem small_abs (a : Array Int) (h : coefficientsSmall a = true) {i : Nat}
    (hi : i ≤ 64) : |(entryPoly a).coeff i| ≤ (8 : Int) := by
  rw [coeff_entryPoly a hi, Int.abs_eq_natAbs]
  have hh := List.all_eq_true.mp h i (List.mem_range.mpr (by omega))
  change decide (a[i]!.natAbs ≤ 8) = true at hh
  exact_mod_cast of_decide_eq_true hh

private theorem coeff_product_abs (a b : Array Int)
    (ha : coefficientsSmall a = true) (hb : coefficientsSmall b = true)
    {j : Nat} (hj : j ≤ 64) :
    |(entryPoly a * entryPoly b).coeff j| ≤ (4160 : Int) := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun k l => (entryPoly a).coeff k * (entryPoly b).coeff l) j]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ i ∈ Finset.range (j+1), (64 : Int) := by
      refine Finset.sum_le_sum fun i hi => ?_
      have hii := Finset.mem_range.mp hi
      have hleft := small_abs a ha (i:=i) (by omega)
      have hright := small_abs b hb (i:=j-i) (by omega)
      rw [abs_mul]
      exact mul_le_mul hleft hright (abs_nonneg _) (by decide)
    _ ≤ 4160 := by
      simp only [Finset.sum_const, nsmul_eq_mul, Finset.card_range]
      have h : (j : Int) ≤ 64 := by exact_mod_cast hj
      omega

theorem packed_convolution (a b : Array Int) (p : Nat) (hp : 0 < p)
    (ha : coefficientsSmall a = true) (hb : coefficientsSmall b = true)
    (heq : (packed a 1 * packed b 1 - packed b p) % packedBase^65 = 0)
    (j : Nat) (hj : j ≤ 64) :
    convolution a b j = (if j % p = 0 then b[j/p]! else 0) := by
  let F : ℤ[X] := entryPoly a * entryPoly b - expand ℤ p (entryPoly b)
  have heval : F.eval packedBase =
      packed a 1 * packed b 1 - packed b p := by
    simp only [F, eval_sub, eval_mul, expand_eval]
    rw [eval_entryPoly b p, ← pow_one packedBase, eval_entryPoly a 1,
      eval_entryPoly b 1]
  have hdiv : packedBase^65 ∣ F.eval packedBase := by
    rw [heval, Int.dvd_iff_emod_eq_zero]
    exact heq
  have hsmall (i : Nat) (hi : i < 65) : |F.coeff i| < packedBase := by
    have hprod := coeff_product_abs a b ha hb (j:=i) (by omega)
    have hexpand : |(expand ℤ p (entryPoly b)).coeff i| ≤ (8 : Int) := by
      rw [coeff_expand hp]
      split_ifs
      · exact small_abs _ hb ((Nat.div_le_self _ _).trans (by omega))
      · decide
    simp only [F, coeff_sub]
    have hbound := le_trans (abs_sub _ _) (add_le_add hprod hexpand)
    exact lt_of_le_of_lt hbound (by decide)
  have hzero := bounded_coeff_of_packed F 65 hdiv hsmall j (by omega)
  simp only [F, coeff_sub, sub_eq_zero] at hzero
  have hconv : (entryPoly a * entryPoly b).coeff j = convolution a b j := by
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i k => (entryPoly a).coeff i * (entryPoly b).coeff k) j]
    unfold convolution
    rw [← List.toFinset_range, List.sum_toFinset _ List.nodup_range]
    refine congrArg List.sum (List.map_congr_left fun i hi => ?_)
    have hii := List.mem_range.mp hi
    rw [coeff_entryPoly a (show i ≤ 64 by omega),
      coeff_entryPoly b (show j-i ≤ 64 by omega)]
  rw [hconv, coeff_expand hp] at hzero
  rw [hzero]
  simp only [Nat.dvd_iff_mod_eq_zero]
  split_ifs
  · exact coeff_entryPoly _ ((Nat.div_le_self _ _).trans hj)
  · rfl

end CyclotomicIntegerCertificate

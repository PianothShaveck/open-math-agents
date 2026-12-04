import IntegerProof
import Radical
import RowsChecks
import RowsIndices
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum.Prime

open Polynomial
open scoped BigOperators Polynomial

namespace CyclotomicIntegerCertificate

private theorem product_mem_possible (ps : List Nat) (s : Finset Nat)
    (hsub : s ⊆ ps.toFinset) : (∏ x ∈ s, x) ∈ possibleIndices ps := by
  induction ps generalizing s with
  | nil =>
    have hs : s = ∅ := Finset.subset_empty.mp (by simpa using hsub)
    simp [hs, possibleIndices]
  | cons p ps ih =>
    rw [possibleIndices, List.mem_append]
    by_cases hp : p ∈ s
    · right
      have hrest : s.erase p ⊆ ps.toFinset := by
        intro a ha
        obtain ⟨hne, hs⟩ := Finset.mem_erase.mp ha
        have hmem := List.mem_toFinset.mp (hsub hs)
        exact List.mem_toFinset.mpr ((List.mem_cons.mp hmem).resolve_left hne)
      exact List.mem_map.mpr ⟨∏ x ∈ s.erase p, x, ih _ hrest, Finset.mul_prod_erase s id hp⟩
    · left
      apply ih
      intro a ha
      have hne : a ≠ p := fun h => hp (h ▸ ha)
      have hmem := List.mem_toFinset.mp (hsub ha)
      exact List.mem_toFinset.mpr ((List.mem_cons.mp hmem).resolve_left hne)

private theorem listed_prime {p : Nat} (hp : p.Prime) (hle : p ≤ 21) (h2 : p ≠ 2) :
    p ∈ primes := by
  have hh := hp.two_le
  interval_cases p <;> norm_num [primes] at *

/-- Twenty-one never occurs as a cyclotomic support size. -/
theorem cyclotomic_support_ne_21 (n : Nat) :
    (cyclotomic n ℤ).support.card ≠ 21 := by
  intro hn
  by_cases hn0 : n = 0
  · subst n
    rw [cyclotomic_zero, ← C_1, support_C (show (1 : Int) ≠ 0 by decide), Finset.card_singleton] at hn
    omega
  obtain ⟨q,hqodd,hqsq,hqw⟩ := CyclotomicSupport.odd_squarefree_weight n (Nat.pos_of_ne_zero hn0)
  have hw : CyclotomicSupport.weight q = 21 := hqw.trans hn
  have hsubset : q.primeFactors ⊆ primes.toFinset := by
    intro p hp
    obtain ⟨hprime, hd, _⟩ := Nat.mem_primeFactors.mp hp
    have hle := CyclotomicSupport.prime_le_weight_of_squarefree hqsq hprime hd
    rw [hw] at hle
    have h2 : p ≠ 2 := by
      intro he
      subst p
      exact (Nat.not_even_iff_odd.mpr hqodd) (even_iff_two_dvd.mpr hd)
    exact List.mem_toFinset.mpr (listed_prime hprime hle h2)
  have hq := product_mem_possible primes.reverse q.primeFactors
    (by simpa only [List.toFinset_reverse] using hsubset)
  rw [Nat.prod_primeFactors_of_squarefree hqsq, ← indices_agree] at hq
  obtain ⟨f,hf,hfq⟩ := List.mem_map.mp hq
  obtain ⟨i,hi,hentry⟩ := List.mem_iff_getElem.mp hf
  have hsize : i < rows.size := by simpa only [Array.length_toList] using hi
  have hii : i < 128 := rows_size ▸ hsize
  have hie : rows[i]!.index = q := by
    have hr : rows[i]! = f := by
      rw [getElem!_pos rows i hsize]
      simpa only [Array.getElem_toList hi] using hentry
    rw [hr, hfq]
  have hcert (j : Nat) (hj : j < 128) : certified j = true :=
    List.all_eq_true.mp integer_rows_certificate j (List.mem_range.mpr hj)
  exact support_ne_21_of_row hcert hii (hie.symm ▸ hw)

#print axioms cyclotomic_support_ne_21

end CyclotomicIntegerCertificate


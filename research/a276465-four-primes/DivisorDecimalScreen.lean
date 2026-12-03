import OMAStatements.S_oeis_a276465

/-! A necessary congruence for the integrality conjecture in OEIS A276465. -/

namespace DivisorDecimalScreen

open OMA.S_oeis_a276465

/-- To check the last `t` digits after scaling to denominator `10^(k+1)`,
only divisors with more than `k+1-t` digits contribute. -/
theorem pow_ten_dvd_large_scaled_divisors {n k t : ℕ} (hn : n < 10 ^ (k + 1))
    (ht : t ≤ k + 1) (h : ∃ z : ℤ, S n = z) :
    10 ^ t ∣ ∑ d ∈ n.divisors.filter (fun d => 10 ^ (k + 1 - t) ≤ d),
      d * 10 ^ (k + 1 - (Nat.digits 10 d).length) := by
  obtain ⟨z, hz⟩ := h
  let L (d : ℕ) := (Nat.digits 10 d).length
  let w (d : ℕ) := d * 10 ^ (k + 1 - L d)
  have length_le (d : ℕ) (hd : d ∈ n.divisors) : L d ≤ k + 1 :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) d).2
      ((Nat.le_of_dvd (Nat.pos_of_ne_zero (Nat.mem_divisors.mp hd).2)
        (Nat.mem_divisors.mp hd).1).trans_lt hn)
  have scaled :
      (10 : ℚ) ^ (k + 1) * S n = (∑ d ∈ n.divisors, w d : ℕ) := by
    rw [S, Finset.mul_sum, Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro d hd
    rw [frac]
    change (10 : ℚ) ^ (k + 1) * ((d : ℚ) / 10 ^ L d) = ((w d : ℕ) : ℚ)
    have hsplit : (10 : ℚ) ^ (k + 1) = 10 ^ L d * 10 ^ (k + 1 - L d) := by
      rw [← pow_add, Nat.add_sub_of_le (length_le d hd)]
    rw [hsplit]
    push_cast [w]
    field_simp
  have int_sum : (10 : ℤ) ^ (k + 1) * z = (∑ d ∈ n.divisors, w d : ℕ) := by
    rw [hz] at scaled
    exact_mod_cast scaled
  have htotal : 10 ^ t ∣ ∑ d ∈ n.divisors, w d := by
    apply Int.ofNat_dvd.mp
    change (10 : ℤ) ^ t ∣ ((∑ d ∈ n.divisors, w d : ℕ) : ℤ)
    rw [← int_sum]
    exact dvd_mul_of_dvd_left (pow_dvd_pow _ ht) _
  have split : (∑ d ∈ n.divisors.filter (fun d => 10 ^ (k + 1 - t) ≤ d), w d) +
      (∑ d ∈ n.divisors.filter (fun d => ¬ 10 ^ (k + 1 - t) ≤ d), w d) =
      ∑ d ∈ n.divisors, w d := Finset.sum_filter_add_sum_filter_not _ _ _
  have hsmall : 10 ^ t ∣ ∑ d ∈ n.divisors.filter (fun d => ¬ 10 ^ (k + 1 - t) ≤ d), w d := by
    apply Finset.dvd_sum
    intro d hd
    have hl : L d ≤ k + 1 - t := (Nat.digits_length_le_iff (by decide : 1 < 10) d).2
      (Nat.lt_of_not_ge (Finset.mem_filter.mp hd).2)
    exact dvd_mul_of_dvd_right (pow_dvd_pow _ (show t ≤ k + 1 - L d by omega)) _
  rw [← split] at htotal
  exact (Nat.dvd_add_left hsmall).mp htotal

/-- At the units digit of the scaled numerator, the large divisors
contribute their unweighted sum. -/
theorem ten_dvd_sum_large_divisors {n k : ℕ} (hn : n < 10 ^ (k + 1))
    (h : ∃ z : ℤ, S n = z) :
    10 ∣ ∑ d ∈ n.divisors.filter (fun d => 10 ^ k ≤ d), d := by
  let L (d : ℕ) := (Nat.digits 10 d).length
  let w (d : ℕ) := d * 10 ^ (k + 1 - L d)
  have length_le (d : ℕ) (hd : d ∈ n.divisors) : L d ≤ k + 1 :=
    (Nat.digits_length_le_iff (by decide : 1 < 10) d).2
      ((Nat.le_of_dvd (Nat.pos_of_ne_zero (Nat.mem_divisors.mp hd).2)
        (Nat.mem_divisors.mp hd).1).trans_lt hn)
  have hlarge : 10 ∣ ∑ d ∈ n.divisors.filter (fun d => 10 ^ k ≤ d), w d := by
    simpa [w, L] using pow_ten_dvd_large_scaled_divisors (t := 1) hn (by omega) h
  convert hlarge using 1
  apply Finset.sum_congr rfl
  intro d hd
  obtain ⟨hd, hk⟩ := Finset.mem_filter.mp hd
  have hlt : k < L d := (Nat.lt_digits_length_iff (by decide : 1 < 10) d).2 hk
  have he : k + 1 - L d = 0 := by omega
  simp [w, he]

/-- If the leading decimal digit is one, integrality requires a trailing zero. -/
theorem ten_dvd_of_leading_one {n k : ℕ} (lo : 10 ^ k ≤ n) (hi : n < 2 * 10 ^ k)
    (h : ∃ z : ℤ, S n = z) : 10 ∣ n := by
  have hpos : 0 < n := (Nat.pow_pos (by decide : 0 < 10)).trans_le lo
  have H := ten_dvd_sum_large_divisors (k := k) (n := n) (by rw [pow_succ]; omega) h
  have elements : n.divisors.filter (fun d => 10 ^ k ≤ d) = {n} := by
    ext d
    rw [Finset.mem_filter, Finset.mem_singleton]
    constructor
    · rintro ⟨hd, hdl⟩
      obtain ⟨q, hq⟩ := (Nat.mem_divisors.mp hd).1
      have qpos : 0 < q := by
        by_contra! hq0
        rw [show q = 0 by omega, mul_zero] at hq
        omega
      have qone : q = 1 := by
        by_contra hq1
        have hmul := Nat.mul_le_mul hdl (show 2 ≤ q by omega)
        rw [← hq, Nat.mul_comm (10 ^ k)] at hmul
        omega
      simpa [qone] using hq.symm
    · rintro rfl
      exact ⟨Nat.mem_divisors.mpr ⟨dvd_rfl, hpos.ne'⟩, lo⟩
  simpa [elements] using H

/-- Among integers coprime to ten, an integral sum requires a leading nine
and divisibility by 63. -/
theorem leading_nine_and_dvd_63 {n k : ℕ} (lo : 10 ^ k ≤ n) (hi : n < 10 ^ (k+1))
    (cop : n.Coprime 10) (h : ∃ z : ℤ, S n = z) : 9 * 10 ^ k ≤ n ∧ 63 ∣ n := by
  let B := 10 ^ k
  change B ≤ n at lo
  have bpos : 0 < B := by dsimp [B]; positivity
  have hpos : 0 < n := bpos.trans_le lo
  have upper : n < 10 * B := by simpa [B, pow_succ, Nat.mul_comm] using hi
  let P (q : ℕ) := q ∣ n ∧ q * B ≤ n
  let Q : Finset ℕ := {1, 3, 7, 9}
  let D := n.divisors.filter (fun d => B ≤ d)
  let inv (q : ℕ) : ZMod 10 := if q = 3 then 7 else if q = 7 then 3 else q
  have local_inv (q : ℕ) (hq : q ∈ Q) : inv q * (q : ZMod 10) = 1 := by
    have qcases : q = 1 ∨ q = 3 ∨ q = 7 ∨ q = 9 := by simpa [Q] using hq
    rcases qcases with rfl | rfl | rfl | rfl <;> decide
  have quot_mem (d : ℕ) (hd : d ∈ D) : n / d ∈ Q.filter P := by
    obtain ⟨hd, hdl⟩ := Finset.mem_filter.mp hd
    have hdn := (Nat.mem_divisors.mp hd).1
    have hqd := Nat.div_dvd_of_dvd hdn
    have he := Nat.div_mul_cancel hdn
    have hmul := Nat.mul_le_mul_left (n/d) hdl
    rw [he] at hmul
    have qlt : n/d < 10 := by
      by_contra! hbad
      have hh := Nat.mul_le_mul_right B hbad
      omega
    have qpos : 0 < n/d := by
      apply Nat.pos_of_ne_zero
      intro hz
      rw [hz, zero_mul] at he
      omega
    have qunit := cop.of_dvd_left hqd
    have qw : ∀ i : Fin 10, 0 < i.val → i.val.Coprime 10 →
        i.val ∈ ({1, 3, 7, 9} : Finset ℕ) := by decide
    exact Finset.mem_filter.mpr ⟨qw ⟨n/d, qlt⟩ qpos qunit, hqd, hmul⟩
  have sum_map : (∑ d ∈ D, (d : ZMod 10)) =
      ∑ q ∈ Q.filter P, (n : ZMod 10) * inv q := by
    apply Finset.sum_bij (fun d _ => n/d) quot_mem
    · intro a ha b hb eq
      have ha' := (Nat.mem_divisors.mp (Finset.mem_filter.mp ha).1).1
      have hb' := (Nat.mem_divisors.mp (Finset.mem_filter.mp hb).1).1
      rw [← Nat.div_div_self ha' hpos.ne', ← Nat.div_div_self hb' hpos.ne', eq]
    · intro q hq
      obtain ⟨_, hq, hb⟩ := Finset.mem_filter.mp hq
      have he := Nat.div_mul_cancel hq
      have qpos : 0 < q := by
        by_contra! hz
        rw [show q=0 by omega, mul_zero] at he
        omega
      refine ⟨n/q, Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr
        ⟨Nat.div_dvd_of_dvd hq, hpos.ne'⟩, ?_⟩, Nat.div_div_self hq hpos.ne'⟩
      apply Nat.le_of_mul_le_mul_right _ qpos
      rwa [he, Nat.mul_comm]
    · intro d hd
      have hdn := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
      have eq := congrArg (fun x : ℕ => (x : ZMod 10)) (Nat.div_mul_cancel hdn)
      push_cast at eq
      have hqi := local_inv (n/d) (Finset.mem_filter.mp (quot_mem d hd)).1
      calc
        (d : ZMod 10) = (d : ZMod 10) * (inv (n/d) * (↑(n/d) : ZMod 10)) := by rw [hqi, mul_one]
        _ = (n : ZMod 10) * inv (n/d) := by linear_combination inv (n/d) * eq
  have hz : (∑ d ∈ D, (d : ZMod 10)) = 0 := by
    rw [← Nat.cast_sum]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr (ten_dvd_sum_large_divisors hi h)
  rw [sum_map, ← Finset.mul_sum] at hz
  have hnunit : IsUnit (n : ZMod 10) := (ZMod.isUnit_iff_coprime _ _).mpr cop
  have hs : (∑ q ∈ Q.filter P, inv q) = 0 := hnunit.mul_left_cancel (by simpa using hz)
  have hone : P 1 := ⟨one_dvd n, by simpa using lo⟩
  have nine_to_three (h9 : P 9) : P 3 :=
    ⟨(by decide : 3 ∣ 9).trans h9.1, by have := h9.2; omega⟩
  have hfull : P 7 ∧ P 9 := by
    simp [Q, Finset.sum_filter, hone, inv] at hs
    split_ifs at hs with h3 h7 h9 <;> try contradiction
    all_goals first | exact ⟨h7, h9⟩ | exact False.elim (h3 (nine_to_three (by assumption)))
  exact ⟨hfull.2.2, Nat.lcm_dvd hfull.1.1 hfull.2.1⟩

set_option maxHeartbeats 5000000 in
set_option maxRecDepth 100000 in
theorem sum_at_16450 : S 16450 = 9 := by
  decide +kernel

end DivisorDecimalScreen

#print axioms DivisorDecimalScreen.ten_dvd_of_leading_one
#print axioms DivisorDecimalScreen.sum_at_16450
#print axioms DivisorDecimalScreen.leading_nine_and_dvd_63

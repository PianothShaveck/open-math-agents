import DivisorDecimalScreen

namespace DivisorDecimalScreen

open OMA.S_oeis_a276465

private def smallCofactors : Finset ℕ :=
  {1, 3, 7, 9, 21, 27, 49, 63, 81, 147, 189, 243, 343, 441, 567, 729}

private def decimalWeight (q : ℕ) : ℕ :=
  if q < 10 then 1 else if q < 90 then 10 else 100

private def eligible (a b q : ℕ) : Prop :=
  q.factorization 3 ≤ a ∧ q.factorization 7 ≤ b

private instance (a b q : ℕ) : Decidable (eligible a b q) :=
  inferInstanceAs (Decidable (_ ∧ _))

private def residue (a b : ℕ) : ZMod 1000 :=
  ∑ q ∈ smallCofactors.filter (eligible a b),
    (decimalWeight q : ZMod 1000) * (q : ZMod 1000)⁻¹

set_option maxRecDepth 8192 in
private theorem residue_certificate :
    ∀ a : Fin 7, ∀ b : Fin 4, 2 ≤ a.val → 1 ≤ b.val → residue a b ≠ 0 := by
  decide +kernel

set_option maxRecDepth 8192 in
private theorem cofactor_certificate :
    ∀ q : Fin 1000, 0 < q.val →
      (q.val.primeFactors ⊆ ({3, 7} : Finset ℕ)) → q.val ∈ smallCofactors := by
  decide +kernel

private theorem cofactor_properties (q : ℕ) (hq : q ∈ smallCofactors) :
    0 < q ∧ (q < 10 ∨ (10 ≤ q ∧ q ≤ 90) ∨ (100 ≤ q ∧ q ≤ 900)) ∧
    q = 3 ^ q.factorization 3 * 7 ^ q.factorization 7 ∧
    q.factorization 3 ≤ 6 ∧ q.factorization 7 ≤ 3 ∧
    (q : ZMod 1000) * (q : ZMod 1000)⁻¹ = 1 := by
  simp only [smallCofactors, Finset.mem_insert, Finset.mem_singleton] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel

private theorem eligible_iff_dvd {n q : ℕ} (hn : n ≠ 0) (hq : q ∈ smallCofactors) :
    eligible (min (n.factorization 3) 6) (min (n.factorization 7) 3) q ↔ q ∣ n := by
  obtain ⟨_, _, hform, ha, hb, _⟩ := cofactor_properties q hq
  have h3 := Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_three hn (k := q.factorization 3)
  have h7 := Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_seven hn (k := q.factorization 7)
  have hc : (3 ^ q.factorization 3).Coprime (7 ^ q.factorization 7) :=
    (show Nat.Coprime 3 7 by decide).pow _ _
  have key : q ∣ n ↔ 3 ^ q.factorization 3 ∣ n ∧ 7 ^ q.factorization 7 ∣ n := by
    conv_lhs => rw [hform]
    exact ⟨fun h => ⟨(dvd_mul_right _ _).trans h, (dvd_mul_left _ _).trans h⟩,
      fun h => hc.mul_dvd_of_dvd_of_dvd h.1 h.2⟩
  rw [key, h3, h7]
  simp [eligible, ha, hb]

/-- An integral decimal divisor sum on an input coprime to ten requires,
besides 3 and 7, a prime divisor below 1000. -/
theorem third_prime_lt_1000 {n : ℕ} (hn : 0 < n) (cop : n.Coprime 10)
    (h : ∃ z : ℤ, S n = z) :
    ∃ q : ℕ, q.Prime ∧ q < 1000 ∧ q ∣ n ∧ q ≠ 3 ∧ q ≠ 7 := by
  by_contra! hsmall
  let l := Nat.log 10 n
  have hlo : 10 ^ l ≤ n := Nat.pow_log_le_self 10 hn.ne'
  have hhi : n < 10 ^ (l + 1) := Nat.lt_pow_succ_log_self (by decide) _
  obtain ⟨lead, dvd63⟩ := leading_nine_and_dvd_63 hlo hhi cop h
  have hl : 2 ≤ l := by
    by_contra! hs
    have hc : l = 0 ∨ l = 1 := by omega
    rcases hc with hc | hc <;> rw [hc] at lead hhi <;> norm_num at lead hhi
    · have h63 := Nat.le_of_dvd hn dvd63
      omega
    · obtain ⟨v, hv⟩ := dvd63
      omega
  let k := l - 2
  let B := 10 ^ k
  have hlk : l = k + 2 := by dsimp [k]; omega
  have Bpos : 0 < B := by dsimp [B]; positivity
  have lo : 900 * B ≤ n := by
    rw [hlk, pow_add] at lead
    change 900 * 10 ^ k ≤ n
    norm_num at lead
    omega
  have hi : n < 1000 * B := by
    rw [hlk, show k + 2 + 1 = k + 3 by omega, pow_add] at hhi
    change n < 1000 * 10 ^ k
    norm_num at hhi
    omega
  let D := n.divisors.filter (fun d => B ≤ d)
  let a := min (n.factorization 3) 6
  let b := min (n.factorization 7) 3
  have ha : 2 ≤ a := le_min
    ((Nat.prime_three.pow_dvd_iff_le_factorization hn.ne').mp ((by decide : 3^2 ∣ 63).trans dvd63))
    (by decide)
  have hb : 1 ≤ b := le_min
    ((Nat.prime_seven.pow_dvd_iff_le_factorization hn.ne').mp ((by decide : 7^1 ∣ 63).trans dvd63))
    (by decide)
  let weight (d : ℕ) := d * 10 ^ (l + 1 - (Nat.digits 10 d).length)
  have hdvd : 1000 ∣ ∑ d ∈ D, weight d := by
    have hh := pow_ten_dvd_large_scaled_divisors (t := 3) hhi (by omega) h
    have he : l + 1 - 3 = k := by dsimp [k]; omega
    simpa [D, B, weight, he] using hh
  have quot_mem (d : ℕ) (hd : d ∈ D) :
      n/d ∈ smallCofactors.filter (eligible a b) := by
    obtain ⟨hd, hdB⟩ := Finset.mem_filter.mp hd
    have hdn := (Nat.mem_divisors.mp hd).1
    have hqd := Nat.div_dvd_of_dvd hdn
    have eq := Nat.div_mul_cancel hdn
    have hpos : 0 < n / d := by
      by_contra! hz
      have he : n / d = 0 := Nat.eq_zero_of_le_zero hz
      rw [he, zero_mul] at eq
      omega
    have hlt : n / d < 1000 := by
      apply lt_of_not_ge
      intro hge
      have hh := Nat.mul_le_mul hge hdB
      omega
    have support : (n/d).primeFactors ⊆ ({3, 7} : Finset ℕ) := by
      intro p hp
      obtain ⟨pp, pd, _⟩ := Nat.mem_primeFactors.mp hp
      have hpl := (Nat.le_of_dvd hpos pd).trans_lt hlt
      have hh := hsmall p pp hpl (pd.trans hqd)
      by_cases h3 : p = 3
      · simp [h3]
      · simp [hh h3]
    have hq := cofactor_certificate ⟨n/d, hlt⟩ hpos support
    exact Finset.mem_filter.mpr ⟨hq, (eligible_iff_dvd hn.ne' hq).mpr hqd⟩
  have lengths (d q : ℕ) (hq : q ∈ smallCofactors) (eq : q * d = n) :
      10 ^ (l + 1 - (Nat.digits 10 d).length) = decimalWeight q := by
    obtain ⟨qpos, hqcases, _⟩ := cofactor_properties q hq
    have getLength (j : ℕ) (lower : 10 ^ j ≤ d) (upper : d < 10 ^ (j+1)) :
        (Nat.digits 10 d).length = j + 1 :=
      le_antisymm ((Nat.digits_length_le_iff (by decide : 1 < 10) d).mpr upper)
        (Nat.succ_le_of_lt ((Nat.lt_digits_length_iff (by decide : 1 < 10) d).mpr lower))
    have lowOf (X C : ℕ) (hx : X = C * B) (hC : q * C ≤ 900) : X ≤ d := by
      apply Nat.le_of_mul_le_mul_left _ qpos
      rw [eq, hx, ← mul_assoc]
      exact (Nat.mul_le_mul_right _ hC).trans lo
    have ltOf (X C : ℕ) (hx : X = C * B) (hC : 1000 ≤ q * C) : d < X := by
      apply lt_of_not_ge
      intro hdx
      have hh := Nat.mul_le_mul_left q hdx
      rw [eq, hx, ← mul_assoc] at hh
      exact (not_lt_of_ge ((Nat.mul_le_mul_right _ hC).trans hh)) hi
    have pow1 : 10 ^ (k+1) = 10 * B := by simp [B, pow_succ, Nat.mul_comm]
    have pow2 : 10 ^ (k+2) = 100 * B := by simp [B, pow_add, Nat.mul_comm]
    have pow3 : 10 ^ (k+3) = 1000 * B := by simp [B, pow_add, Nat.mul_comm]
    rcases hqcases with hq | ⟨hql, hqu⟩ | ⟨hql, hqu⟩
    · rw [getLength (k+2) (lowOf _ _ pow2 (by omega)) (ltOf _ _ pow3 (by omega))]
      simp [decimalWeight, hq, hlk]
    · rw [getLength (k+1) (lowOf _ _ pow1 (by omega)) (ltOf _ _ pow2 (by omega))]
      by_cases h90 : q < 90
      · simp [decimalWeight, h90, show ¬ q < 10 by omega, hlk]
      · have : q = 90 := by omega
        subst q
        exact False.elim ((by decide : 90 ∉ smallCofactors) hq)
    · rw [getLength k (lowOf _ 1 (by simp [B]) (by simpa using hqu)) (ltOf _ _ pow1 (by omega))]
      simp [decimalWeight, show ¬ q < 10 by omega, show ¬ q < 90 by omega, hlk]
  have sum_map : (∑ d ∈ D, (weight d : ZMod 1000)) =
      ∑ q ∈ smallCofactors.filter (eligible a b),
        (n : ZMod 1000) * ((decimalWeight q : ZMod 1000) * (q : ZMod 1000)⁻¹) := by
    apply Finset.sum_bij (fun d _ => n/d) quot_mem
    · intro d hd e he eq
      have hd' := (Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1
      have he' := (Nat.mem_divisors.mp (Finset.mem_filter.mp he).1).1
      rw [← Nat.div_div_self hd' hn.ne', ← Nat.div_div_self he' hn.ne', eq]
    · intro q hq
      obtain ⟨hq, hqgood⟩ := Finset.mem_filter.mp hq
      have hqd := (eligible_iff_dvd hn.ne' hq).mp hqgood
      have eq := Nat.div_mul_cancel hqd
      obtain ⟨hqpos, hcases, _⟩ := cofactor_properties q hq
      have bound : q ≤ 900 := by omega
      refine ⟨n/q, Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr
        ⟨Nat.div_dvd_of_dvd hqd, hn.ne'⟩, ?_⟩, Nat.div_div_self hqd hn.ne'⟩
      apply Nat.le_of_mul_le_mul_right _ hqpos
      rw [eq, Nat.mul_comm]
      exact (Nat.mul_le_mul_right _ bound).trans lo
    · intro d hd
      have hq := (Finset.mem_filter.mp (quot_mem d hd)).1
      have eq := Nat.div_mul_cancel ((Nat.mem_divisors.mp (Finset.mem_filter.mp hd).1).1)
      have hw := lengths d (n/d) hq eq
      change ((d * 10 ^ (l+1-(Nat.digits 10 d).length) : ℕ) : ZMod 1000) = _
      rw [hw, Nat.cast_mul]
      have hcast := congrArg (fun x : ℕ => (x : ZMod 1000)) eq
      push_cast at hcast
      rw [← hcast]
      obtain ⟨_, _, _, _, _, hunit⟩ := cofactor_properties _ hq
      calc
        _ = (d : ZMod 1000) * decimalWeight (n/d) *
              ((n/d : ℕ) : ZMod 1000) * (((n/d : ℕ) : ZMod 1000)⁻¹) := by
          rw [mul_assoc, hunit, mul_one]
        _ = _ := by ring
  have hz : (∑ d ∈ D, (weight d : ZMod 1000)) = 0 := by
    rw [← Nat.cast_sum]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr hdvd
  rw [sum_map, ← Finset.mul_sum] at hz
  have hcop : n.Coprime 1000 := by
    simpa using cop.pow_right 3
  have hunit := (ZMod.isUnit_iff_coprime _ _).mpr hcop
  have hz' : residue a b = 0 := hunit.mul_left_cancel (by simpa [residue] using hz)
  exact residue_certificate ⟨a, by dsimp [a]; omega⟩ ⟨b, by dsimp [b]; omega⟩ ha hb hz'

#print axioms third_prime_lt_1000

end DivisorDecimalScreen

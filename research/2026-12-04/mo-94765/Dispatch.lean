import EvenTheorem
namespace DecimalForward
open OMA.S_mo_94765 OMA.R_mo_94765_R1
theorem even_from_different (separated : H2) (a b : ℕ) (hab : a<b) (ha10 : a%10≠0) (hb10 : b%10≠0) (ea : a%2=0) (eb : b%2=0) : ∃n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := by
  -- Different lengths use the dispatch in AlfredMelson's original R1.
  have ha0 : 0 < a := by omega
  by_cases hs : digitSum a = digitSum b
  · let k := Nat.log 10 b
    let q := 10^k
    have hq : q ≤ b := Nat.pow_log_le_self _ (by omega)
    have hbq : b < q*10 := by
      simpa only [q, k, pow_succ] using Nat.lt_pow_succ_log_self (by decide : 1 < 10) b
    by_cases haq : q ≤ a
    · exact DecimalForward.equal_length_even k a b haq hab hbq ha10 hb10 ea eb
    · have haq' : a < q := by omega
      have hk : 0 < k := by
        by_contra! h
        have hk0 : k=0 := by omega
        have : q = 1 := by simp [q,hk0]
        omega
      have hdiv : 10 ∣ q := by
        obtain ⟨j,hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
        exact ⟨10^j,by simp only [q,hj,pow_succ,Nat.mul_comm]⟩
      have hq10 : q % 10 = 0 := Nat.mod_eq_zero_of_dvd hdiv
      have hq0 : 0 < q := by omega
      let d := b/q
      let r := b%q
      have hb : b = q*d+r := (Nat.div_add_mod b q).symm
      have hr : r < q := Nat.mod_lt _ hq0
      have hd : d < 10 := (Nat.div_lt_iff_lt_mul hq0).mpr (by simpa [Nat.mul_comm] using hbq)
      have hr0 : 0 < r := by
        by_contra! h
        have hz : r=0 := by omega
        have : 10 ∣ b := by rw [hb,hz,add_zero]; exact dvd_mul_of_dvd_left hdiv d
        exact hb10 (Nat.mod_eq_zero_of_dvd this)
      by_cases borrow : b%10 ≤ d
      · exact ⟨q-1,by omega,by omega,ds_minus_sep k a b d r ha0 haq' hb hr0 hr hd
          (by omega) borrow⟩
      by_cases carry : 10 ≤ b%10+d
      · have hnb : q+1 < b := by
          by_contra! h
          have he : b = q ∨ b = q+1 := by omega
          rcases he with he | he
          · exact hb10 (he ▸ hq10)
          · have hlt : b < q*2 := by omega
            have hdl : d < 2 := (Nat.div_lt_iff_lt_mul hq0).mpr (by simpa [Nat.mul_comm] using hlt)
            omega
        exact ⟨q+1,by omega,hnb,ds_plus_sep k a b d r haq' hb hr hd carry hs⟩
      · exact separated k a b haq' hq hbq hab ha10 hb10 hs
          (Nat.lt_of_not_ge borrow) (Nat.lt_of_not_ge carry)
  · exact ⟨1,by decide,by omega,by simpa only [one_mul] using hs⟩

#print axioms even_from_different
end DecimalForward

import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Tactic

namespace ZigzagPrimeIndex

/-- A prime-power divisor of the exponential factor at pm descends to the cofactor m. -/
theorem mersenne_power_descent {p m a : ℕ} (hp : p.Prime) (hodd : Odd p)
    (h : p^a ∣ 2^(p*m+1)-1) : p^a ∣ 2^(m+1)-1 := by
  cases a with
  | zero => simp
  | succ a =>
    let M := p^(a+1)
    let d := orderOf (2 : ZMod M)
    have h₀ : (1:ℕ) ≤ 2^(p*m+1) := Nat.succ_le_of_lt (by positivity)
    have h₁ : (2 : ZMod M)^(p*m+1) = 1 := by
      have hh := (Nat.modEq_iff_dvd' h₀).mpr h
      simpa [M] using ((ZMod.natCast_eq_natCast_iff _ _ _).mpr hh.symm)
    have hd₁ : d ∣ p*m+1 := orderOf_dvd_of_pow_eq_one h₁
    have hcop : Nat.Coprime 2 M := Nat.Coprime.pow_right _ (Nat.coprime_two_left.mpr hodd)
    have htot := Nat.ModEq.pow_totient hcop
    have h₂ : (2:ZMod M)^M.totient = 1 := by
      simpa using ((ZMod.natCast_eq_natCast_iff _ _ _).mpr htot)
    have hd₂ := orderOf_dvd_of_pow_eq_one h₂
    change d ∣ (p^(a+1)).totient at hd₂
    rw [Nat.totient_prime_pow_succ hp] at hd₂
    have hpc : Nat.Coprime d p := by
      apply Nat.Coprime.of_dvd_left hd₁
      apply Nat.Coprime.symm
      exact hp.coprime_iff_not_dvd.mpr (by simp [Nat.dvd_add_right (dvd_mul_right p m),hp.not_dvd_one])
    have hd₃ : d ∣ p-1 := (hpc.pow_right a).dvd_of_dvd_mul_left hd₂
    have hsub : d ∣ (p-1)*m := dvd_mul_of_dvd_left hd₃ m
    have he : p*m+1 = (p-1)*m+(m+1) := by
      have hpos := hp.pos
      cases p <;> simp_all [Nat.succ_mul]; omega
    rw [he] at hd₁
    have hd₄ : d ∣ m+1 := (Nat.dvd_add_right hsub).mp hd₁
    have h₃ : (2:ZMod M)^(m+1)=1 := orderOf_dvd_iff_pow_eq_one.mp hd₄
    have hh : Nat.ModEq M (2^(m+1)) 1 := by
      apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
      simpa using h₃
    exact hh.symm.dvd'

theorem mersenne_valuation_descent {p m : ℕ} (hp : p.Prime) (hodd : Odd p) :
    (2^(p*m+1)-1).factorization p ≤ (2^(m+1)-1).factorization p := by
  have hn : 2^(m+1)-1 ≠ 0 := by have : 1 < 2^(m+1) := one_lt_pow₀ (by decide) (by omega); omega
  apply (hp.pow_dvd_iff_le_factorization hn).mp
  apply mersenne_power_descent hp hodd
  exact Nat.ordProj_dvd _ _

theorem factorial_margin {p m : ℕ} (hp : p.Prime) (hm : 1 ≤ m) :
    m-1 ≤ ((p*m-1).factorial).factorization p := by
  let n := p*m-1
  change m-1 ≤ n.factorial.factorization p
  rw [Nat.factorization_factorial hp (b:=Nat.log p n + 2) (by omega)]
  have he : 1 ∈ Finset.Ico 1 (Nat.log p n + 2) := by simp
  have h := Finset.single_le_sum (f:=fun i => n / p^i) (fun _ _ => Nat.zero_le _) he
  simp only [pow_one] at h
  apply le_trans _ h
  apply (Nat.le_div_iff_mul_le hp.pos).mpr
  change (m-1)*p ≤ p*m-1
  cases m with
  | zero => omega
  | succ m => simp [Nat.mul_succ,Nat.mul_comm m p]; have := hp.pos; omega

/-- The factor 2^(pm+1)-1 leaves room for one more prime in the factorial. -/
theorem one_valuation_to_spare {p m : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (hm : 3 ≤ m) :
    (2^(p*m+1)-1).factorization p + 1 ≤ ((p*m-1).factorial).factorization p := by
  have ho : Odd p := hp.odd_of_ne_two (by omega)
  have he : 2^(m+1) ≤ p^(m-1) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    induction k with
    | zero => simp only [Nat.add_zero]; norm_num; nlinarith
    | succ k ih =>
      have h₁ : 3+(k+1)+1=(3+k+1)+1 := by omega
      have h₂ : 3+(k+1)-1=(3+k-1)+1 := by omega
      rw [h₁,h₂,pow_succ,pow_succ p]
      exact Nat.mul_le_mul (ih (by omega)) (by omega)
  have hf : (2^(m+1)-1).factorization p < m-1 := by
    by_contra! h
    have hz : 2^(m+1)-1 ≠ 0 := by
      have := one_lt_pow₀ (a:=(2:ℕ)) (n:=m+1) (by decide) (by omega)
      omega
    have hd := (hp.pow_dvd_iff_le_factorization hz).mpr h
    have hh := Nat.le_of_dvd (Nat.pos_of_ne_zero hz) hd
    omega
  have h₀ := mersenne_valuation_descent (m:=m) hp ho
  have h₁ := factorial_margin (m:=m) hp (by omega)
  omega

#print axioms one_valuation_to_spare
#print axioms mersenne_valuation_descent
#print axioms factorial_margin
end ZigzagPrimeIndex

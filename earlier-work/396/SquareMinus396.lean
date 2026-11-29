import Mathlib

open Finset

namespace SquareMinus396

theorem top_missing {n p i e : ℕ} (hp : 1 < p) (he : 0 < e) (hi : i+i < p)
    (hres : n % p^e = i) (hcap : n+n < p^(2*e+1))
    (htop : n % p^(2*e) + n % p^(2*e) < p^(2*e)) :
    ((Ico 1 (Nat.log p (n+n)+1)).filter fun a =>
      p^a ≤ n % p^a + n % p^a).card < e := by
  by_cases hzero : n = 0
  · simpa [hzero] using he
  have hlog : Nat.log p (n+n) < 2*e+1 := Nat.log_lt_of_lt_pow (by omega) hcap
  have hsub : (Ico 1 (Nat.log p (n+n)+1)).filter (fun a =>
      p^a ≤ n % p^a + n % p^a) ⊆ Ico (e+1) (2*e) := by
    intro a ha
    obtain ⟨ha, hc⟩ := mem_filter.mp ha
    obtain ⟨ha1, ha2⟩ := mem_Ico.mp ha
    apply mem_Ico.mpr
    constructor
    · by_contra! h
      have hd : p^a ∣ p^e := pow_dvd_pow p (by omega)
      have hbig : p ≤ p^a := by
        simpa using (Nat.pow_le_pow_right (by omega : 0 < p) ha1)
      rw [← Nat.mod_mod_of_dvd n hd, hres, Nat.mod_eq_of_lt (by omega)] at hc
      omega
    · by_contra! h
      have heq : a = 2*e := by omega
      subst a
      omega
  have hc := card_le_card hsub
  rw [Nat.card_Ico] at hc
  omega

theorem minus_square_obstruction {j p e k : ℕ} (hj : 0 < j) (hp : 1 < p) (he : 0 < e)
    (hi : (j-1)+(j-1) < p)
    (hsize : (2*j*(p^e*k)+(j-1))+(2*j*(p^e*k)+(j-1)) < p^(2*e))
    (hcap : let n := j*(p^e*k+1)^2-1; n+n < p^(2*e+1)) :
    let n := j*(p^e*k+1)^2-1
    ((Ico 1 (Nat.log p (n+n)+1)).filter fun a =>
      p^a ≤ n % p^a + n % p^a).card < e := by
  let n := j*(p^e*k+1)^2-1
  have hj' : j = (j-1)+1 := by omega
  have hn : n = p^(2*e)*(j*k^2) + (2*j*(p^e*k)+(j-1)) := by
    have hns : n+1 = j*(p^e*k+1)^2 := by
      dsimp [n]
      have hh : 0 < j*(p^e*k+1)^2 := by positivity
      omega
    have heq : j*(p^e*k+1)^2 =
        p^(2*e)*(j*k^2) + (2*j*(p^e*k)+(j-1)) + 1 := by
      rw [mul_comm 2 e, pow_mul]
      calc
        _ = (p^e)^2*(j*k^2) + (2*j*(p^e*k)+j) := by ring
        _ = _ := by omega
    omega
  have htop : n % p^(2*e) = 2*j*(p^e*k)+(j-1) := by
    rw [hn, Nat.mul_comm (p^(2*e)), Nat.mul_add_mod_self_right,
      Nat.mod_eq_of_lt (by omega)]
  have hres : n % p^e = j-1 := by
    have hle : p ≤ p^e := by
      simpa using (Nat.pow_le_pow_right (by omega : 0 < p) (by omega : 1 ≤ e))
    have hn' : n = p^e*(p^e*(j*k^2)+2*j*k)+(j-1) := by
      rw [hn, mul_comm 2 e, pow_mul]
      ring
    rw [hn', Nat.mul_comm (p^e), Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by omega)]
  change n+n < p^(2*e+1) at hcap
  apply top_missing hp he hi hres hcap
  rwa [htop]

theorem minus_square_factorization_fails {j p e k : ℕ} (hj : 0 < j) (hp : p.Prime)
    (he : 0 < e) (hk : 0 < k) (hi : (j-1)+(j-1) < p)
    (hsize : (2*j*(p^e*k)+(j-1))+(2*j*(p^e*k)+(j-1)) < p^(2*e))
    (hcap : let n := j*(p^e*k+1)^2-1; n+n < p^(2*e+1)) :
    let n := j*(p^e*k+1)^2-1
    let q := (p^e*k+1)^2-1
    ¬ q.factorization p ≤ ((Ico 1 (Nat.log p (n+n)+1)).filter fun a =>
      p^a ≤ n % p^a + n % p^a).card := by
  intro n q
  have hpw : 0 < p^e*k := Nat.mul_pos (pow_pos hp.pos _) hk
  have hq : q = p^e*(k*(p^e*k+2)) := by
    dsimp [q]
    rw [show (p^e*k+1)^2 = p^e*(k*(p^e*k+2))+1 by ring]
    omega
  have hq0 : q ≠ 0 := by rw [hq]; exact (Nat.mul_pos (pow_pos hp.pos _) (Nat.mul_pos hk (by omega))).ne'
  have hpd : p^e ∣ q := ⟨_, hq⟩
  have hval := (hp.pow_dvd_iff_le_factorization hq0).mp hpd
  have hfail := minus_square_obstruction hj hp.one_lt he hi hsize hcap
  exact fun hc => (Nat.not_lt_of_ge (hval.trans hc)) hfail

def modPower (m a e : ℕ) : ℕ :=
  if e = 0 then 1 else
    let b := modPower m ((a*a)%m) (e/2)
    (b * (if e%2=0 then 1 else a)) % m
termination_by e
decreasing_by omega

theorem cast_modPower (m a e : ℕ) : ((modPower m a e : ℕ) : ZMod m) = (a : ZMod m)^e := by
  rw [modPower]
  split
  · next hz => simp [hz]
  · next hz =>
    rw [ZMod.natCast_mod, Nat.cast_mul, cast_modPower]
    simp only [ZMod.natCast_mod, Nat.cast_mul]
    rw [show (a : ZMod m) * a = (a : ZMod m)^2 by rw [pow_two], ← pow_mul]
    split
    · next h =>
      rw [Nat.cast_one, mul_one, show 2*(e/2)=e by omega]
    · next h =>
      rw [← pow_succ, show 2*(e/2)+1=e by omega]
termination_by e
decreasing_by omega


set_option maxRecDepth 4096

private theorem sample_aux_prime : Nat.Prime 90109187731 := by
  apply lucas_primality 90109187731 ((((22 : ℕ))) : ZMod 90109187731)
  · rw [← cast_modPower]
    decide +kernel
  · intro q hq hd
    change q ∣ 2 * 3 * 3 * 5 * 29 * 1171 * 29483 at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    have hcases : q = 2 ∨ q = 3 ∨ q = 5 ∨ q = 29 ∨ q = 1171 ∨ q = 29483 := by
      rcases hd with h | h | h | h | h | h | h
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 2 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 5 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 29 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 1171 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 29483 by norm_num)).mp h
        tauto
    rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl <;>
      rw [← cast_modPower] <;> decide +kernel

private theorem sample_prime : Nat.Prime 100000000000000000000117 := by
  apply lucas_primality 100000000000000000000117 ((((2 : ℕ))) : ZMod 100000000000000000000117)
  · rw [← cast_modPower]
    decide +kernel
  · intro q hq hd
    change q ∣ 2 * 2 * 3 * 3 * 3 * 3 * 113 * 173 * 175211 * 90109187731 at hd
    simp only [hq.dvd_mul, or_assoc] at hd
    have hcases : q = 2 ∨ q = 3 ∨ q = 113 ∨ q = 173 ∨ q = 175211 ∨ q = 90109187731 := by
      rcases hd with h | h | h | h | h | h | h | h | h | h
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 2 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 2 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 3 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 113 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 173 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq (show Nat.Prime 175211 by norm_num)).mp h
        tauto
      · have heq := (Nat.prime_dvd_prime_iff_eq hq sample_aux_prime).mp h
        tauto
    rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl <;>
      rw [← cast_modPower] <;> decide +kernel

/-- A multiplicity-two rejection on the registered progression, even though
the necessary square bound passes. Row twelve is zero-based offset eleven. -/
theorem example_row_twelve :
    let M := 2431 * Nat.factorial 18
    let t := 4721248158592564372115607069800389213412954880352559292857747701321519174025576490009716159
    let n := M * (t+1)-1
    let q := M / 12 * (t+1)-1
    let p := 100000000000000000000117
    p ∈ q.primeFactors ∧ p^4 ≤ n+n ∧ q.factorization p = 2 ∧
      ((Ico 1 (Nat.log p (n+n)+1)).filter fun a =>
        p^a ≤ n % p^a + n % p^a).card = 0 ∧
      ¬ q.factorization p ≤ ((Ico 1 (Nat.log p (n+n)+1)).filter fun a =>
        p^a ≤ n % p^a + n % p^a).card := by
  let M := 2431 * Nat.factorial 18
  let t := 4721248158592564372115607069800389213412954880352559292857747701321519174025576490009716159
  let q := M / 12 * (t+1)-1
  have hq : q ≠ 0 := by decide +kernel
  have hval : q.factorization 100000000000000000000117 = 2 := by
    have hlo := (sample_prime.pow_dvd_iff_le_factorization hq).mp
      (show 100000000000000000000117^2 ∣ q by decide +kernel)
    have hhi := mt (sample_prime.pow_dvd_iff_le_factorization hq).mpr
      (show ¬ 100000000000000000000117^3 ∣ q by decide +kernel)
    omega
  refine ⟨Nat.mem_primeFactors.mpr ⟨sample_prime, by decide +kernel, hq⟩,
    by decide +kernel, hval, by decide +kernel, ?_⟩
  exact minus_square_factorization_fails (j := 12) (e := 2) (k := 247457591)
    (by decide +kernel) sample_prime (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

#print axioms minus_square_factorization_fails
#print axioms example_row_twelve

end SquareMinus396

import Mathlib

-- Credit: @ChristFollower873461 for exists_prime_mod3 and the support cap.
namespace EvenCoreSieve
private theorem exists_prime_mod3 : ∀ N : ℕ, N % 3 = 2 → ∃ p, p.Prime ∧ p ∣ N ∧ p % 3 = 2 := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro hN
    have hN1 : N ≠ 1 := by omega
    have hq := Nat.minFac_prime hN1
    have hqd := Nat.minFac_dvd N
    have h3 : N.minFac % 3 ≠ 0 := by
      intro h
      have : 3 ∣ N := (Nat.dvd_of_mod_eq_zero h).trans hqd
      omega
    by_cases h2 : N.minFac % 3 = 2
    · exact ⟨_, hq, hqd, h2⟩
    · have h1 : N.minFac % 3 = 1 := by omega
      obtain ⟨k, hk⟩ := hqd
      have hk2 : k % 3 = 2 := by
        have : (N.minFac * k) % 3 = 2 := by rw [← hk]; exact hN
        rw [Nat.mul_mod, h1] at this
        omega
      have hklt : k < N := by
        have := hq.two_le
        have hk0 : 0 < k := by omega
        calc k < N.minFac * k := by nlinarith
          _ = N := hk.symm
      obtain ⟨p, hp, hpd, hp2⟩ := ih k hklt hk2
      exact ⟨p, hp, hpd.trans (Dvd.intro_left _ hk.symm), hp2⟩

/-- The squarefree odd part of a core shift cannot contain a prime 2 mod 3
when its containing support has at most one such prime. -/
theorem core_shift_sieve {m : ℕ} {S : Finset ℕ}
    (hm : m % 3 = 1)
    (hsq : ∀ p : ℕ, p.Prime → ¬ p ^ 2 ∣ m)
    (hs : ∀ p : ℕ, p.Prime → p ∣ m → p ∈ S)
    (hcap : (S.filter (fun p => p % 3 = 2)).card ≤ 1)
    {r : ℕ} (hr : r.Prime) (hd : r ∣ m) : r % 3 ≠ 2 := by
  intro hres
  obtain ⟨k, hk⟩ := hd
  have hkres : k % 3 = 2 := by
    rw [hk, Nat.mul_mod, hres] at hm
    omega
  obtain ⟨p, hp, hpk, hpr⟩ := exists_prime_mod3 k hkres
  have hne : r ≠ p := by
    rintro rfl
    apply hsq r hr
    rw [hk, pow_two]
    exact Nat.mul_dvd_mul_left r hpk
  have hpdiv : p ∣ m := hk ▸ dvd_mul_of_dvd_right hpk r
  have sub : ({r,p} : Finset ℕ) ⊆ S.filter (fun x => x % 3 = 2) := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact Finset.mem_filter.mpr ⟨hs _ hr (hk ▸ dvd_mul_right _ _), hres⟩
    · exact Finset.mem_filter.mpr ⟨hs _ hp hpdiv, hpr⟩
  have card := Finset.card_le_card sub
  simp [hne] at card
  omega
/-- Apply the sieve to the core shift, using the support cap of the sibling reduction. -/
theorem even_core_shift {q e : ℕ} {S : Finset ℕ} (hq : q.Prime) (h3 : q ≠ 3)
    (he : Even e) (h4 : (1 + q ^ e) % 4 = 2)
    (hsq : ∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ q → ¬ r ^ 2 ∣ 1 + q ^ e)
    (hs : ∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ q → r ∣ 1 + q ^ e → r ∈ S)
    (hcap : (S.filter (fun p => p % 3 = 2)).card ≤ 1)
    {r : ℕ} (hr : r.Prime) (hr2 : r ≠ 2) (hd : r ∣ 1 + q ^ e) (hepos : 0 < e) :
    r % 3 ≠ 2 := by
  let m := (1 + q ^ e) / 2
  have eqn : 1 + q ^ e = 2 * m := by dsimp [m]; omega
  have hnd : ¬ q ∣ 1 + q ^ e := by
    have hp := dvd_pow_self q (Nat.ne_of_gt hepos)
    intro h
    have := (Nat.dvd_add_left hp).mp h
    exact hq.not_dvd_one this
  have hmdiv : m ∣ 1 + q ^ e := eqn ▸ dvd_mul_left _ _
  have exc {p : ℕ} (hp : p ∣ m) : p ≠ 2 ∧ p ≠ q := by
    constructor
    · rintro rfl
      omega
    · rintro rfl
      exact hnd (hp.trans hmdiv)
  have qmod : q % 3 ≠ 0 := by
    intro h
    exact h3 ((Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 3) hq).mp
      (Nat.dvd_of_mod_eq_zero h)).symm
  obtain ⟨k, hk⟩ := he
  have sq : q ^ 2 % 3 = 1 := by
    rw [pow_two, Nat.mul_mod]
    rcases (show q % 3 = 1 ∨ q % 3 = 2 by omega) with h | h <;> rw [h]
  have pw : q ^ e % 3 = 1 := by
    rw [show e = 2 * k by omega, pow_mul, Nat.pow_mod, sq, one_pow]
    decide
  exact core_shift_sieve (m := m) (by omega)
    (fun p hp bad => hsq p hp (exc ((dvd_pow_self p (by decide : 2 ≠ 0)).trans bad)).1
      (exc ((dvd_pow_self p (by decide : 2 ≠ 0)).trans bad)).2 (bad.trans hmdiv))
    (fun p hp h => hs p hp (exc h).1 (exc h).2 (h.trans hmdiv)) hcap hr
    ((hr.dvd_mul.mp (eqn ▸ hd)).resolve_left (fun h =>
      hr2 ((Nat.prime_dvd_prime_iff_eq hr (by decide)).mp h)))
end EvenCoreSieve
#print axioms EvenCoreSieve.core_shift_sieve
#print axioms EvenCoreSieve.even_core_shift

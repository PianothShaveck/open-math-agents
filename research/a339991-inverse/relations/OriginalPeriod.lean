import RootResult

namespace A339991.OriginalPeriod
open OMA.S_oeis_a339991 (f)
open Function
open A339991.Cycle (p q pPrime qPrime pSkip qSkip pEdge qEdge prefixSteps)

private theorem block {v b : ℕ} (h : ¬(v.Prime ∧ Odd v)) (hb : b.Prime ∧ Odd b) :
    let c := if v%2 = 0 then 1 else 2
    f^[c] v = v/2 ∧ ∀ t < c, f^[t] v ≠ b := by
  have hvb : v ≠ b := fun he => h (he ▸ hb)
  by_cases hv : v%2 = 0
  · simp only [if_pos hv, iterate_one]
    refine ⟨?_,?_⟩
    · rw [f, if_pos (Nat.even_iff.mpr hv)]
    · intro t ht
      have : t = 0 := by omega
      subst t; exact hvb
  · have ho : Odd v := Nat.odd_iff.mpr (by omega)
    have hn := Nat.not_even_iff_odd.mpr ho
    have hp : ¬v.Prime := fun hp => h ⟨hp,ho⟩
    have he : Even (v-1) := by obtain ⟨k,hk⟩ := ho; exact ⟨k,by omega⟩
    have hs : f v = v-1 := by rw [f, if_neg hn, if_neg hp]
    simp only [if_neg hv]
    refine ⟨?_,?_⟩
    · change f (f v) = v/2
      rw [hs, f, if_pos he]
      have := Nat.odd_iff.mp ho
      omega
    · intro t ht
      have : t = 0 ∨ t = 1 := by omega
      rcases this with rfl | rfl
      · exact hvb
      · change f v ≠ b
        rw [hs]
        exact fun eq => (Nat.not_even_iff_odd.mpr hb.2) (eq ▸ he)

private theorem leg (b v e : ℕ) (hb : b.Prime ∧ Odd b)
    (skip : ∀ i < e, ¬ ((v/2^i).Prime ∧ Odd (v/2^i))) :
    f^[prefixSteps v e] v = v/2^e ∧ ∀ t < prefixSteps v e, f^[t] v ≠ b := by
  induction e generalizing v with
  | zero => simp [prefixSteps]
  | succ e ih =>
    have hz : ¬(v.Prime ∧ Odd v) := by simpa using skip 0 (by omega)
    let c := if v%2 = 0 then 1 else 2
    obtain ⟨last,inside⟩ := block hz hb
    have shift (i : ℕ) (hi : i < e) : ¬(((v/2)/2^i).Prime ∧ Odd ((v/2)/2^i)) := by
      rw [Nat.div_div_eq_div_mul, ← pow_succ']; exact skip (i+1) (by omega)
    obtain ⟨finish,tail⟩ := ih (v/2) shift
    change (f^[prefixSteps (v/2) e+c]) v = _ ∧ ∀ t < prefixSteps (v/2) e+c, f^[t] v ≠ b
    constructor
    · rw [iterate_add_apply,last,finish,Nat.div_div_eq_div_mul,←pow_succ']
    · intro t ht
      by_cases small : t < c
      · exact inside t small
      · have he : t = (t-c)+c := by omega
        rw [he,iterate_add_apply,last]
        exact tail (t-c) (by omega)

private theorem excursion (x y b e : ℕ) (hx : x.Prime ∧ Odd x) (hb : b.Prime ∧ Odd b)
    (edge : (x^2-1)/2^e = y)
    (skip : ∀ i < e, ¬(((x^2-1)/2^i).Prime ∧ Odd ((x^2-1)/2^i))) :
    let l := prefixSteps (x^2-1) e + 1
    f^[l] x = y ∧ ∀ t, 0 < t → t < l → f^[t] x ≠ b := by
  have hs : f x = x^2-1 := by rw [f,if_neg (Nat.not_even_iff_odd.mpr hx.2),if_pos hx.1]
  obtain ⟨last,inside⟩ := leg b (x^2-1) e hb skip
  constructor
  · rw [iterate_succ_apply,hs,last,edge]
  · intro t ht hu
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ht.ne'
    rw [iterate_succ_apply,hs]
    exact inside j (by omega)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem first_return : f^[10308] p = p ∧ ∀ t, 0 < t → t < 10308 → f^[t] p ≠ p := by
  let a := prefixSteps (p^2-1) 2086 + 1
  let b := prefixSteps (q^2-1) 4815 + 1
  have cnt : b+a = 10308 := by decide +kernel
  have hpp : p.Prime ∧ Odd p := ⟨pPrime, by decide +kernel⟩
  have hqp : q.Prime ∧ Odd q := ⟨qPrime, by decide +kernel⟩
  obtain ⟨pq,no1⟩ := excursion p q p 2086 hpp hpp pEdge pSkip
  obtain ⟨qp,no2⟩ := excursion q p p 4815 hqp hpp qEdge qSkip
  change f^[a] p = q at pq
  change ∀ t, 0 < t → t < a → f^[t] p ≠ p at no1
  change ∀ t, 0 < t → t < b → f^[t] q ≠ p at no2
  constructor
  · rw [←cnt,iterate_add_apply,pq,qp]
  · intro t ht hu
    rcases lt_trichotomy t a with h | h | h
    · exact no1 t ht h
    · subst t; rw [pq]; decide +kernel
    · have he : t = (t-a)+a := by omega
      rw [he,iterate_add_apply,pq]
      exact no2 (t-a) (by omega) (by omega)

end A339991.OriginalPeriod
#print axioms A339991.OriginalPeriod.first_return

import TwoBands

open OMA.S_oeis_a326823
namespace SquareBands

private theorem previous_square (s : ℕ) (h : 0 < s) : (s-1)^2+2*s = s^2+1 := by
  cases s with
  | zero => omega
  | succ s => simp <;> ring

theorem pell_band_descent {s t n : ℕ} (hs : 6 ≤ s) (se : s%2=0) (to' : t%2=1)
    (pell : t^2=2*s^2+1) (lo : (s-1)^2 ≤ n) (hi : n < s^2) :
    ∃ k, 0 < f^[k] n ∧ f^[k] n < (s-1)^2 := by
  have st : s < t := by
    by_contra! h
    have := Nat.pow_le_pow_left h 2
    omega
  have es : s-1+1=s := by omega
  have es' : s-1+2=s+1 := by omega
  have et : t-1+1=t := by omega
  apply two_band_descent (s-1) (t-1) n lo (by rwa [es]) (by omega)
  · rw [es', pow_two, Nat.mul_mod, Nat.add_mod, se]
  · rw [et, pow_two, Nat.mul_mod, to']
  · rw [es]
    have ht := previous_square t (by omega)
    have hs' := previous_square s (by omega)
    omega
  · rw [es,et]; omega
  · rw [et,es',pell]; nlinarith
  · rw [es']
    rcases Nat.exists_eq_add_of_le hs with ⟨j,rfl⟩
    have eq : 6+j-1=5+j := by omega
    rw [eq]
    nlinarith [Nat.zero_le (j*j)]

/-- Multiply t+s√2 by 3+2√2, beginning at 17+12√2. -/
def pellPairs : ℕ → ℕ × ℕ
  | 0 => (12,17)
  | k+1 => let (s,t) := pellPairs k; (3*s+2*t,4*s+3*t)

theorem pellPairs_spec (k : ℕ) : let (s,t) := pellPairs k
    12+k ≤ s ∧ s%2=0 ∧ t%2=1 ∧ t^2=2*s^2+1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    cases h : pellPairs k with
    | mk s t =>
      simp only [pellPairs,h] at ih ⊢
      obtain ⟨bound,se,to',pell⟩ := ih
      exact ⟨by omega,by omega,by omega,by nlinarith⟩

#print axioms pell_band_descent
#print axioms pellPairs_spec
end SquareBands

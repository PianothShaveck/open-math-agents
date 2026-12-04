import TwoPrimes

namespace UnitarySigma
theorem ratio_strictMono (p : ℕ) (hp : 2≤p) : StrictMono (localRatio p) := by
  apply strictMono_nat_of_lt_succ
  intro e
  have h := identity p e (by omega)
  have eq : ((p:ℚ)-1)*(S p e:ℚ)+1 = p*(p:ℚ)^e := by
    rw [←Nat.cast_one (R:=ℚ), ←Nat.cast_sub (show 1≤p by omega)]
    exact_mod_cast h
  have pp : (2:ℚ)≤p := by exact_mod_cast hp
  have x : 0<(p:ℚ)^e := by positivity
  unfold localRatio
  rw [S, Nat.cast_add, Nat.cast_mul, Nat.cast_one, pow_succ]
  apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith only [eq,x, mul_pos (show (0:ℚ)<p by linarith) x]

private theorem ratio_pos (p e : ℕ) (hp : 2≤p) : 0<localRatio p e := by
  have h := (ratio_strictMono p hp).monotone (Nat.zero_le e)
  have z : 0<localRatio p 0 := by norm_num [localRatio,S]
  exact z.trans_le h

/-- With the prime support prescribed, each exact rational value has only
    finitely many exponent vectors, even when every exponent is unbounded. -/
theorem finite_fiber {ι : Type*} [Fintype ι] (p : ι → ℕ) (hp : ∀ i, 2≤p i) (c : ℚ) :
    {e : ι → ℕ | (∏ i, localRatio (p i) (e i))=c}.Finite := by
  classical
  apply WellQuasiOrderedLE.finite_of_isAntichain
  intro e he f hf ne le
  have diff : ∃ i, e i<f i := by
    by_contra! h
    exact ne (funext fun i => Nat.le_antisymm (le i) (h i))
  obtain ⟨i,hi⟩ := diff
  have lt : (∏ i, localRatio (p i) (e i)) < ∏ i, localRatio (p i) (f i) :=
    Finset.prod_lt_prod (fun j _ => ratio_pos _ _ (hp j))
      (fun j _ => (ratio_strictMono _ (hp j)).monotone (le j))
      ⟨i,Finset.mem_univ _,ratio_strictMono _ (hp i) hi⟩
  change (∏ i, localRatio (p i) (e i))=c at he
  change (∏ i, localRatio (p i) (f i))=c at hf
  linarith

#print axioms finite_fiber
end UnitarySigma
import Infinitude

/-! A missing plateau is a local twin-prime certificate, without any completeness assumption. -/
namespace SequenceBridge
open OMA.S_oeis_a175931 Finset

private theorem pair_at {j : ℕ} (hj : A129363 j ≠ 0) :
    ∃ p, p ≤ j ∧ IsTwinPrimeMember p ∧ IsTwinPrimeMember (2*j-p) := by
  classical
  let parts := (range (j+1)).filter fun p =>
    IsTwinPrimeMember p ∧ IsTwinPrimeMember (2*j-p)
  have eq : A129363 j = parts.card := by
    classical
    dsimp only [A129363,parts,IsTwinPrimeMember]
  obtain ⟨p,hp⟩ := card_pos.mp (show 0 < parts.card by omega)
  obtain ⟨b,h⟩ := mem_filter.mp hp
  exact ⟨p,by have := mem_range.mp b; omega,h⟩

/-- Every nonplateau n≥2 supplies a twin pair with lower prime p in [n-3,2n-1]. -/
theorem twin_near_nonplateau {n : ℕ} (large : 2 ≤ n) (missing : n ∉ S) :
    ∃ p : ℕ, n-3 ≤ p ∧ p ≤ 2*n-1 ∧ p.Prime ∧ (p+2).Prime := by
  have pos : ∃ j, n-1 ≤ j ∧ j ≤ n+1 ∧ A129363 j ≠ 0 := by
    by_contra! h
    exact missing ⟨large,(h (n-1) (by omega) (by omega)).trans (h n (by omega) (by omega)).symm,
      (h n (by omega) (by omega)).trans (h (n+1) (by omega) (by omega)).symm⟩
  obtain ⟨j,lo,hi,hj⟩ := pos
  obtain ⟨v,b,small,big⟩ := pair_at hj
  have v3 : 3 ≤ v := by
    obtain ⟨prime,mem⟩ := small
    have := prime.two_le
    by_contra! h
    have veq : v=2 := by omega
    subst v
    rcases mem with a | ⟨_,a⟩
    · exact (by decide : ¬ Nat.Prime (2+2)) a
    · exact (by decide : ¬ Nat.Prime (2-2)) a
  obtain ⟨hq,hp | ⟨ge,hp⟩⟩ := big
  · exact ⟨2*j-v,by omega,by omega,hq,hp⟩
  · exact ⟨2*j-v-2,by omega,by omega,hp,by rwa [Nat.sub_add_cancel ge]⟩

end SequenceBridge
#print axioms SequenceBridge.twin_near_nonplateau

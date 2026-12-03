import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

theorem certifiedRange_of_prime_list {lo hi : ℕ} {ps : List ℕ}
    (hl : (List.range' lo (hi-lo)).filter (fun p => Nat.minFac p == p) = ps)
    (h : ∀ p ∈ ps, StartCertified p) : CertifiedRange lo hi := by
  intro p h₁ h₂
  by_cases hp : (Nat.minFac p == p) = true
  · apply h p
    rw [← hl]
    exact List.mem_filter.mpr ⟨List.mem_range'_1.mpr ⟨h₁, by omega⟩,hp⟩
  · exact ⟨[], by simp [startPlan, hp], allSound_nil⟩

end DivisorDecimalScreen.FourPrimeInterval

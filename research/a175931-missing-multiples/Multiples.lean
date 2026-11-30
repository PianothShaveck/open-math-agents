import Infinitude

/-! A175931 on multiples of 15 is exactly a support test for strict sums or single centers. -/
namespace SequenceBridge
open OMA.S_oeis_a175931 Finset

theorem multiple_iff {k : ℕ} (hk : 0 < k) :
    15*k ∉ S ↔ Center (5*k) ∨ ∃ u v, Center u ∧ Center v ∧ u < v ∧ u+v=5*k := by
  have prev : ¬ Center (5*k-1) := by
    intro hc
    have := center_mod_five hc
    omega
  have hh := center_iff (5*k) (by omega)
  rw [show 3*(5*k)=15*k by omega] at hh
  simp only [indicator,if_neg prev] at hh
  constructor
  · intro hn
    by_cases hc : Center (5*k)
    · exact Or.inl hc
    · apply Or.inr
      apply strict_exists
      by_contra! hz
      exact hn (hh.mpr (by simp [hc]; omega))
  · rintro (hc | ⟨u,v,hu,hv,lt,eq⟩) hs
    · have h := hh.mp hs; simp [hc] at h; omega
    · have mem : u ∈ strict (5*k) := by
        simp only [strict,pairs,mem_filter,mem_range]
        exact ⟨⟨by omega,by omega,hu,by rwa [show 5*k-u=v by omega]⟩,by omega⟩
      have pos := card_pos.mpr ⟨u,mem⟩
      have z := (hh.mp hs).1
      change (strict (5*k)).card = 0 at z
      omega

theorem block_witness {u : ℕ} (large : 5 < u) (hu : Center u) :
    15*(u/5+1) ∉ S := by
  apply (multiple_iff (by omega)).2
  right
  obtain one|zero|two|three := center_mod_five hu
  · omega
  · exact ⟨5,u,by decide,hu,large,by omega⟩
  · exact ⟨3,u,by decide,hu,by omega,by omega⟩
  · exact ⟨2,u,by decide,hu,by omega,by omega⟩

theorem twin_in_multiple_window {k : ℕ} (hk : 0 < k) (hm : 15*k ∉ S) :
    ∃ p : ℕ, 15*k-1 ≤ p ∧ p ≤ 30*k-1 ∧ p.Prime ∧ (p+2).Prime := by
  have finish (v : ℕ) (hv : Center v) (lo : 5*k ≤ 2*v) (hi : v ≤ 5*k) :
      ∃ p : ℕ, 15*k-1 ≤ p ∧ p ≤ 30*k-1 ∧ p.Prime ∧ (p+2).Prime := by
    have := hv.1
    exact ⟨6*v-1,by omega,by omega,hv.2.1,by rw [show 6*v-1+2=6*v+1 by omega]; exact hv.2.2⟩
  rcases (multiple_iff hk).1 hm with single | ⟨u,v,_,hv,lt,eq⟩
  · exact finish _ single (by omega) (by omega)
  · exact finish v hv (by omega) (by omega)

/-- This equivalence has no hypothesis about the completeness of the OEIS list. -/
theorem twins_iff_missing_multiples :
    TwinInf ↔ ∀ B : ℕ, ∃ k : ℕ, B < k ∧ 15*k ∉ S := by
  constructor
  · intro twins B
    obtain ⟨u,hu,hc⟩ := centers_unbounded_iff_twins.mpr twins (5*B+5)
    exact ⟨u/5+1,by omega,block_witness (by omega) hc⟩
  · intro h
    apply twins_iff_infinitely_many_nonplateaus.mpr
    rw [Set.infinite_iff_exists_gt]
    intro B
    obtain ⟨k,lt,hm⟩ := h B
    exact ⟨15*k,hm,by omega⟩

end SequenceBridge
#print axioms SequenceBridge.twins_iff_missing_multiples
#print axioms SequenceBridge.twin_in_multiple_window

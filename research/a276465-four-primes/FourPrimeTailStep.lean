import FourPrimeObligation

namespace DivisorDecimalScreen.FourPrimeInterval

theorem Obligation.concrete_step {fuel w : ℕ} {row : Row} {next : List Row}
    (hshort : shortCheck row = true) (hnext : advance w row = next)
    (h : AllSound (next.map (concrete fuel (w+1)))) :
    (concrete (fuel+1) w row).Sound := by
  intro s hs hq
  rintro (⟨_,he⟩ | ⟨t,ht,hp,hz,he⟩)
  · exact shortCheck_sound hs hshort he
  · obtain ⟨child, hm, hc⟩ := advance_cover hs hq ht hp hz
    rw [hnext] at hm
    have hqt : t.q ≠ 0 := by
      intro he
      exact hq (by simpa [FourPrimeState.parent, FourPrimeState.visible, he]
        using (congrArg FourPrimeState.q hp).symm)
    exact h _ (List.mem_map_of_mem hm) t hc hqt he

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeObligation

namespace DivisorDecimalScreen.FourPrimeInterval

theorem Obligation.clustered_materialized {fuel w : ℕ} {row : Cluster} {next : List Row}
    (hnext : row.materialize = next) (h : AllSound (next.map (concrete fuel w))) :
    (clustered fuel w row).Sound := by
  intro s hs
  obtain ⟨child, hm, hc⟩ := Cluster.materialize_cover hs
  rw [hnext] at hm
  exact h _ (List.mem_map_of_mem hm) s hc hs.2.2.1.ne_zero

end DivisorDecimalScreen.FourPrimeInterval

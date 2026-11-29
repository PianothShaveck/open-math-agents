import OMAReductions.R_oeis_a379399_R1

/-! Count partitions by peeling off all copies of the first allowed part. -/

namespace CubeCount

private def bags : List ℕ → ℕ → ℕ → Finset (Multiset ℕ)
  | [], _, t => if t = 0 then {0} else ∅
  | v :: vs, d, t => (Finset.range (d + 1)).biUnion fun i =>
      if i * v ≤ t then
        (bags vs (d - i) (t - i * v)).image (Multiset.replicate i v + ·)
      else ∅

private theorem mem_bags (vs : List ℕ) (d t : ℕ) (m : Multiset ℕ) :
    m ∈ bags vs d t ↔ m.sum = t ∧ m.card ≤ d ∧ ∀ x ∈ m, x ∈ vs := by
  induction vs generalizing d t m with
  | nil =>
    by_cases hm : m = 0
    · subst m
      by_cases ht : t = 0 <;> simp [bags, ht] <;> omega
    · have hex : ∃ x, x ∈ m := by
        by_contra! hn
        exact hm (Multiset.eq_zero_of_forall_notMem hn)
      obtain ⟨x, hx⟩ := hex
      by_cases ht : t = 0 <;> simp [bags, ht, hm] <;> grind
  | cons v vs ih =>
    constructor
    · intro hm
      obtain ⟨i, hi, h⟩ := Finset.mem_biUnion.mp hm
      have hle : i ≤ d := by simpa using hi
      split at h
      next hprod =>
        obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp h
        obtain ⟨hs, hc, hv⟩ := (ih _ _ _).mp hr
        refine ⟨?_, ?_, ?_⟩
        · simp [Multiset.sum_add, hs, smul_eq_mul]; omega
        · simp; omega
        · intro x hx
          rcases Multiset.mem_add.mp hx with h | h
          · exact List.mem_cons.mpr (.inl (Multiset.eq_of_mem_replicate h))
          · exact List.mem_cons.mpr (.inr (hv x h))
      next => simp at h
    · rintro ⟨hs, hc, hv⟩
      let i := m.count v
      let r := m.filter (fun x => x ≠ v)
      have splitM : Multiset.replicate i v + r = m := by
        simpa only [Multiset.filter_eq'] using Multiset.filter_add_not (· = v) m
      have hsum : i * v + r.sum = t := by
        simpa [Multiset.sum_add, smul_eq_mul] using (congrArg Multiset.sum splitM).trans hs
      have hcard : i + r.card ≤ d := by
        simpa using (congrArg Multiset.card splitM).le.trans hc
      apply Finset.mem_biUnion.mpr
      refine ⟨i, Finset.mem_range.mpr (by omega), ?_⟩
      rw [if_pos (by omega)]
      apply Finset.mem_image.mpr
      refine ⟨r, (ih _ _ _).mpr ⟨by omega, by omega, ?_⟩, splitM⟩
      intro x hx
      obtain ⟨hm, hne⟩ := Multiset.mem_filter.mp hx
      exact (List.mem_cons.mp (hv x hm)).resolve_left hne

private def cubes : List ℕ := [1, 8, 27, 64, 125, 216, 343]

private theorem allowed {p : Nat.Partition 455} {x : ℕ} (hx : x ∈ p.parts) :
    x ∈ cubes ↔ ∃ k : ℕ, x = k ^ 3 := by
  constructor
  · intro h
    simp [cubes] at h
    rcases h with h|h|h|h|h|h|h <;> subst x
    all_goals first | exact ⟨1, rfl⟩ | exact ⟨2, rfl⟩ | exact ⟨3, rfl⟩ |
        exact ⟨4, rfl⟩ | exact ⟨5, rfl⟩ | exact ⟨6, rfl⟩ | exact ⟨7, rfl⟩
  · rintro ⟨k, rfl⟩
    have h := p.le_of_mem_parts hx
    have hpos := p.parts_pos hx
    have hk : k < 8 := by
      by_contra! hk
      have hbig : 8^3 ≤ k^3 := Nat.pow_le_pow_left hk 3
      omega
    interval_cases k <;> first | decide | contradiction

private theorem count : OMA.S_oeis_a379399.ways 455 = 4 := by
  let S := {p : Nat.Partition 455 | p.parts.card ≤ 9 ∧ ∀ x ∈ p.parts, ∃ k : ℕ, x = k ^ 3}
  have h : Nat.Partition.parts '' S = ↑(bags cubes 9 455) := by
    ext m
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact (mem_bags _ _ _ _).mpr ⟨p.parts_sum, hp.1, fun x hx => (allowed hx).mpr (hp.2 x hx)⟩
    · intro hm
      obtain ⟨hs, hc, hv⟩ := (mem_bags _ _ _ _).mp hm
      let p : Nat.Partition 455 := ⟨m, fun {x} hx => by
        have := hv x hx
        simp [cubes] at this
        omega, hs⟩
      exact ⟨p, ⟨hc, fun x hx => (allowed (p := p) hx).mp (hv x hx)⟩, rfl⟩
  change S.ncard = 4
  rw [← Set.ncard_image_of_injective S (f := Nat.Partition.parts) (fun _ _ h => Nat.Partition.ext h), h]
  rw [Set.ncard_coe_finset]
  decide +kernel

end CubeCount

theorem OMA.solution : OMA.R_oeis_a379399_R1.H1 := CubeCount.count

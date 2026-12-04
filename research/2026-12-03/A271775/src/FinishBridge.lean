import Cardinality
import Counts
import MultiplicityRanges
import Aggregate

namespace A271775MultiplicityBits

open OrderedFourSquares A271775.Multiplicity

private def certifiedRep {n : ℕ} (t : TupleCert) (h : t.Valid n) : Rep n :=
  ⟨t.y+t.d^2,t.y,t.z,t.w,t.d,h.1,rfl,h.2.1,h.2.2⟩

private theorem certificate_card {n : ℕ} {t : TwoCert} (h : t.Valid n) :
    2 ≤ Nat.card (Rep n) := by
  apply card_ge_two (a := certifiedRep t.a h.1) (b := certifiedRep t.b h.2.1)
  intro he
  apply h.2.2
  have hd : t.a.d = t.b.d := congrArg Rep.d he
  have hy : t.a.y = t.b.y := congrArg Rep.y he
  have hz : t.a.z = t.b.z := congrArg Rep.z he
  have hw : t.a.w = t.b.w := congrArg Rep.w he
  rcases t with ⟨⟨ad,ay,az,aw⟩,⟨bd,by_,bz,bw⟩⟩
  cases hd
  cases hy
  cases hz
  cases hw
  rfl

def Wanted (u : ℕ) : Prop :=
  (u ∉ oddSeeds → 2 ≤ Nat.card (Rep u)) ∧ 2 ≤ Nat.card (Rep (4*u))

theorem exception_wanted {i : ℕ} (h : i ∈ exceptionIndices) :
    Wanted (2*i+1) := by
  obtain ⟨c,hc,rfl⟩ := List.mem_map.mp h
  have hv := of_decide_eq_true (List.all_eq_true.mp exceptionChecks c hc)
  refine ⟨fun hnot => ?_,certificate_card hv.2⟩
  rcases hv.1 with hthree | heleven | hfortyseven | hodd
  · exact (hnot (by simp [oddSeeds,hthree])).elim
  · exact (hnot (by simp [oddSeeds,heleven])).elim
  · exact (hnot (by simp [oddSeeds,hfortyseven])).elim
  · exact certificate_card hodd

theorem index_wanted {step r k : ℕ} (h : GoodIndex step r k) :
    Wanted (2*(r+step*k)+1) := by
  rcases h with h | h
  · exact ⟨fun _ => (double_cards h).1,(double_cards h).2⟩
  · exact exception_wanted h

def exactCount (j step r : ℕ) : ℕ :=
  (⟨2*r+1, 2*step, oddCut j (2*r+1)⟩ : Progression).count

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem count81 :
    ∀ j : Fin 2, ∀ r : Fin 81, (2*r.val+1)%3 = 2 →
      exactCount (j.val+1) 81 r.val ≤ rowCount81 r.val := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem count231 :
    ∀ j : Fin 2, ∀ r : Fin 231, (2*r.val+1)%3 ≠ 2 →
      exactCount (j.val+1) 231 r.val ≤ rowCount231 r.val := by
  decide +kernel

private theorem wanted_of_progression {step j u : ℕ} (hu : Odd u) {keep : ℕ → Bool}
    {rows : ℕ → ℕ} (mode : ModeCovered step rows 0 step)
    (hcount : ∀ r < step, keep (2*r+1) = true → exactCount j step r ≤ rows r)
    (h : ∃ p ∈ dueProgressions (2*step) (oddCut j) keep, p.Contains u) :
    Wanted u := by
  obtain ⟨p,hp,k,hk,hu'⟩ := h
  obtain ⟨first,hfirst,rfl⟩ := List.mem_map.mp hp
  obtain ⟨hfirst,hkeep⟩ := List.mem_filter.mp hfirst
  have hfirstlt : first < 2*step := List.mem_range.mp hfirst
  change u = first+2*step*k at hu'
  rw [Nat.mul_assoc] at hu'
  have huodd : u%2 = 1 := by obtain ⟨t,ht⟩ := hu; omega
  let r := first/2
  have hr : r < step := by dsimp [r]; omega
  have hre : first = 2*r+1 := by dsimp [r]; omega
  change k < (⟨first,2*step,oddCut j first⟩ : Progression).count at hk
  rw [hre] at hk hkeep hu'
  have hlt : k < rows r := hk.trans_le (hcount r hr hkeep)
  have he : u = 2*(r+step*k)+1 := by omega
  rw [he]
  exact index_wanted (mode r (Nat.zero_le r) hr k (Nat.zero_le k) hlt)

theorem wanted_of_finite (m81 : ModeCovered 81 rowCount81 0 81)
    (m231 : ModeCovered 231 rowCount231 0 231)
    {j u : ℕ} (hj : j = 1 ∨ j = 2) (hu : Odd u) (h : ¬oddCovered j u) :
    Wanted u := by
  let a : Fin 2 := ⟨j-1,by omega⟩
  have ha : a.val+1 = j := by dsimp [a]; omega
  obtain ⟨p,hp,hpu⟩ := (odd_progressions_iff hu).2 h
  rw [oddProgressions,List.mem_append] at hp
  rcases hp with hp | hp
  · refine wanted_of_progression hu m231 ?_ ⟨p,hp,hpu⟩
    intro r hr hr'
    rw [Bool.and_eq_true] at hr'
    have hmode : (2*r+1)%3 ≠ 2 := bne_iff_ne.mp hr'.2
    exact ha ▸ count231 a ⟨r,hr⟩ hmode
  · refine wanted_of_progression hu m81 ?_ ⟨p,hp,hpu⟩
    intro r hr hr'
    rw [Bool.and_eq_true] at hr'
    have hmode : (2*r+1)%3 = 2 := beq_iff_eq.mp hr'.2
    exact ha ▸ count81 a ⟨r,hr⟩ hmode

theorem finite_from_mode_coverage (m81 : ModeCovered 81 rowCount81 0 81)
    (m231 : ModeCovered 231 rowCount231 0 231) : FiniteOddCoreNonseeds := by
  constructor
  · intro u hu hb hn
    exact (wanted_of_finite m81 m231 (Or.inl rfl) hu hb).1 hn
  · intro u hu hb
    exact (wanted_of_finite m81 m231 (Or.inr rfl) hu hb).2

end A271775MultiplicityBits

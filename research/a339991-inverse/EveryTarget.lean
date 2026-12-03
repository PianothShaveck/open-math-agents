import Complete
import Lifting

namespace A339991Basin
open OMA.S_oeis_a339991 (f)
open A339991Lifting

private theorem returns {b u : ℕ} (hb : 17 < b) (path : InversePath b u) :
    17 < u ∧ Reaches u b := by
  induction path with
  | here => exact ⟨hb,0,rfl⟩
  | @zeroBit u h ih =>
    exact ⟨by omega, (show Reaches (2*u) u from by simpa using zeros u 1).trans ih.2⟩
  | @oneBit u h test ih =>
    have hnp : ¬ (2*u+1).Prime := by
      intro hp
      have ex (p : ℕ) (hl : 1 < p) (hu : p ≤ 17) : (2*u+1)%p ≠ 0 := by
        intro hz
        rcases (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero hz) with h | h <;> omega
      simp [certifiedOdd, Bool.or_eq_true] at test
      rcases test with (((((h | h) | h) | h) | h) | h)
      all_goals exact (ex _ (by decide) (by decide)) h
    have he : ¬Even (2*u+1) := by rintro ⟨v,hv⟩; omega
    have hs : f (2*u+1) = 2*u := by simp [f, he, hnp]
    exact ⟨by omega,(show Reaches _ _ from ⟨1,hs⟩).trans
      ((show Reaches (2*u) u from by simpa using zeros u 1).trans ih.2)⟩

/-- Every fixed positive integer has a power-law lower bound on the size of its basin. -/
theorem many_predecessors (n : ℕ) (hn : 0 < n) :
    ∃ b : ℕ, ∀ k : ℕ, ∃ xs : List ℕ, xs.Nodup ∧ 152*4^k ≤ 255*xs.length ∧
      ∀ u ∈ xs, 8^k*b ≤ u ∧ u < 8^k*(b+1) ∧ Reaches u n := by
  let a := 2^20*n
  let v := (period-a%period)+183202
  have hv : v < 2^20 := by dsimp [v,period]; omega
  obtain ⟨b,_,hc,hr⟩ := lift_word period n (by decide) hn 20 v hv
  change b%period = (a+v)%period at hc
  have hu := Nat.mod_lt a (show 0 < period by decide)
  have hres : b%period = 183202 := by
    rw [hc]; dsimp [v,period] at hu ⊢; omega
  have hb : 17 < b := by have := Nat.mod_le b period; omega
  refine ⟨b,fun k => ⟨leaves (3*k) b, leaves_nodup _ _, ?_, ?_⟩⟩
  · rw [leaves_length,hres,Nat.mul_comm 152]
    simpa only [seed_weight] using growth weight_inequality k 183202 (by decide)
  · intro u hm
    obtain ⟨lo,hi⟩ := leaves_interval hm
    have hpow : 2^(3*k) = 8^k := by rw [pow_mul]; rfl
    rw [hpow] at lo hi
    exact ⟨lo,hi,(returns hb (leaves_path (.here b) hm)).2.trans hr⟩

end A339991Basin
#print axioms A339991Basin.many_predecessors

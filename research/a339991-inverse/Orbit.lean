import Basin
import RootResult

namespace A339991Basin
open OMA.S_oeis_a339991 (f)
open Function

def AvoidsOne (n : ℕ) := ∀ j : ℕ, f^[j] n ≠ 1

private theorem twice_returns (n : ℕ) : f (2*n) = n := by
  have he : Even (2*n) := ⟨n, by omega⟩
  simp [f, he]

private theorem composite_returns {n : ℕ} (hn : 17 < n)
    (h : certifiedOdd (2*n+1) = true) : f (2*n+1) = 2*n := by
  have hnp : ¬ (2*n+1).Prime := by
    intro hp
    have exclude (q : ℕ) (hl : 1 < q) (hu : q ≤ 17) : (2*n+1)%q ≠ 0 := by
      intro hz
      rcases (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero hz) with hq | hq <;> omega
    simp [certifiedOdd, Bool.or_eq_true] at h
    rcases h with (((((h | h) | h) | h) | h) | h)
    all_goals exact (exclude _ (by decide) (by decide)) h
  have hnodd : ¬ Even (2*n+1) := by rintro ⟨k,hk⟩; omega
  simp [f, hnodd, hnp]

private theorem pull_back {x y : ℕ} (hx : x ≠ 1) (he : f x = y)
    (hy : AvoidsOne y) : AvoidsOne x := by
  intro j
  cases j with
  | zero => exact hx
  | succ j => rw [iterate_succ_apply, he]; exact hy j

theorem avoids_of_path {p n : ℕ} (hp : 17 < p) (hbad : AvoidsOne p)
    (path : InversePath p n) : 17 < n ∧ AvoidsOne n := by
  induction path with
  | here => exact ⟨hp,hbad⟩
  | zeroBit _ ih =>
    obtain ⟨h,b⟩ := ih
    exact ⟨by omega, pull_back (by omega) (twice_returns _) b⟩
  | oneBit _ cert ih =>
    obtain ⟨h,b⟩ := ih
    exact ⟨by omega, pull_back (by omega) (composite_returns h cert)
      (pull_back (by omega) (twice_returns _) b)⟩

open A339991.Cycle (p)

theorem many_of_weight_certificate
    (hw : ∀ r < period, 4*weight r ≤ step (step (step weight)) r) (k : ℕ) :
    ∃ xs : List ℕ, xs.Nodup ∧ 152*4^k ≤ 255*xs.length ∧
      ∀ n ∈ xs, 8^k*p ≤ n ∧ n < 8^k*(p+1) ∧ AvoidsOne n := by
  have hseed : p%period = 183202 := by decide +kernel
  let depth := 3*k
  refine ⟨leaves depth p, leaves_nodup _ _, ?_, ?_⟩
  · rw [leaves_length, hseed, Nat.mul_comm 152]
    simpa only [seed_weight] using growth hw k 183202 (by decide)
  · intro n hn
    have block := leaves_interval hn
    have hpow : 2^depth = 8^k := by
      dsimp [depth]; rw [pow_mul]; rfl
    rw [hpow] at block
    have hbad : AvoidsOne p :=
      A339991.Cycle.never_hits_one (A339991.Cycle.period A339991.Cycle.pPrime
        A339991.Cycle.qPrime A339991.Cycle.pSkip A339991.Cycle.qSkip
        A339991.Cycle.pEdge A339991.Cycle.qEdge)
    exact ⟨block.1,block.2,(avoids_of_path (by decide +kernel : 17 < p) hbad
      (leaves_path (.here p) hn)).2⟩

end A339991Basin
#print axioms A339991Basin.many_of_weight_certificate

import DensePairData

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

private def sqE : ℕ := buildBucket 1 0 708 0 0
private def sqO : ℕ := buildBucket 1 0 707 1 0
private def denseSq (_ p : ℕ) : ℕ := if p=0 then sqE else sqO

private theorem sqE_sound : SquareBucketSound 1 0 0 sqE :=
  buildBucket_sound 1 0 0 708 0 0 rfl (by simp [SquareBucketSound])

private theorem sqO_sound : SquareBucketSound 1 0 1 sqO :=
  buildBucket_sound 1 0 1 707 1 0 rfl (by simp [SquareBucketSound])

private theorem denseSq_sound : ∀ a < 1, ∀ p < 2,
    SquareBucketSound 1 a p (denseSq a p) := by
  intro a ha p hp
  have ha0 : a = 0 := by omega
  subst a
  unfold denseSq
  split
  · rename_i h
    subst p
    exact sqE_sound
  · rename_i h
    have hp1 : p = 1 := by omega
    subst p
    exact sqO_sound

private def rawDensePairs : ℕ :=
  force (fun e => force (fun o => force (fun cap =>
    buildPairs 1 0 cap (fun _ p => if p=0 then e else o) 1001 0 0)
    (lowMask 1000000)) sqO) sqE

private theorem raw_eq_plain :
    rawDensePairs = buildPairs 1 0 (lowMask 1000000) denseSq 1001 0 0 := by
  unfold rawDensePairs denseSq
  simp only [force_eq]

private theorem raw_sound : PairBucketSound 1 0 rawDensePairs := by
  rw [raw_eq_plain]
  exact buildPairs_sound (step := 1) (r := 0) (maxBits := lowMask 1000000)
    (sq := denseSq) (by decide : 0 < 1) denseSq_sound 1001 0 0 (by simp [PairBucketSound])

private theorem densePairs_correct : densePairs = rawDensePairs := by decide +kernel

theorem denseTable_sound : ∀ a < 1, PairBucketSound 1 a densePairs := by
  intro a ha
  have he : a = 0 := by omega
  subst a
  rw [densePairs_correct]
  exact raw_sound

end A271775MultiplicityBits

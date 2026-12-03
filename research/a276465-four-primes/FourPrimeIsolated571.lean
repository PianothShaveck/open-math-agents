import FourPrimeIsolated571Batch00
import FourPrimeIsolated571Batch01
import FourPrimeIsolated571Batch02
import FourPrimeIsolated571Batch03
import FourPrimeIsolated571Batch04

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_571_1 : Obligation :=
  .clustered 8 5 ⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩

theorem task_571_1_sound : task_571_1.Sound :=
  (Obligation.clustered_split 24500
    (Obligation.clustered_split 20500
    (Obligation.clustered_split 16500
    leaf_571_1_0
    leaf_571_1_1)
    leaf_571_1_2)
    (Obligation.clustered_split 28500
    leaf_571_1_3
    leaf_571_1_4))

def task_571_2 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩

theorem task_571_2_sound : task_571_2.Sound :=
  (Obligation.clustered_split 7200
    (Obligation.clustered_split 5100
    leaf_571_2_0
    leaf_571_2_1)
    leaf_571_2_2)

def task_571_6 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,7⟩⟩

theorem task_571_6_sound : task_571_6.Sound :=
  (Obligation.clustered_split 7200
    (Obligation.clustered_split 5100
    leaf_571_6_0
    leaf_571_6_1)
    leaf_571_6_2)

private def plan_571 : List Obligation :=
  task_571_0 :: task_571_1 :: task_571_2 :: task_571_3 :: task_571_4 :: task_571_5 :: task_571_6 :: task_571_7 :: task_571_8 :: task_571_9 :: []

private theorem plan_571_eq : startPlan 571 = some plan_571 := by
  decide +kernel

theorem isolated_571 : StartCertified 571 :=
  ⟨plan_571, plan_571_eq,
    allSound_cons task_571_0_sound (
    allSound_cons task_571_1_sound (
    allSound_cons task_571_2_sound (
    allSound_cons task_571_3_sound (
    allSound_cons task_571_4_sound (
    allSound_cons task_571_5_sound (
    allSound_cons task_571_6_sound (
    allSound_cons task_571_7_sound (
    allSound_cons task_571_8_sound (
    allSound_cons task_571_9_sound (
    allSound_nil))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

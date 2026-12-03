import FourPrimeIsolated661Batch00
import FourPrimeIsolated661Batch01
import FourPrimeIsolated661Batch02
import FourPrimeIsolated661Batch03
import FourPrimeIsolated661Batch04

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_661_1 : Obligation :=
  .clustered 8 5 ⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩

theorem task_661_1_sound : task_661_1.Sound :=
  (Obligation.clustered_split 60000
    (Obligation.clustered_split 50000
    (Obligation.clustered_split 40000
    leaf_661_1_0
    leaf_661_1_1)
    leaf_661_1_2)
    (Obligation.clustered_split 80000
    (Obligation.clustered_split 70000
    leaf_661_1_3
    leaf_661_1_4)
    leaf_661_1_5))

def task_661_5 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩

theorem task_661_5_sound : task_661_5.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_661_5_0
    leaf_661_5_1)
    leaf_661_5_2)

def task_661_8 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩

theorem task_661_8_sound : task_661_8.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_661_8_0
    leaf_661_8_1)
    leaf_661_8_2)

private def plan_661 : List Obligation :=
  task_661_0 :: task_661_1 :: task_661_2 :: task_661_3 :: task_661_4 :: task_661_5 :: task_661_6 :: task_661_7 :: task_661_8 :: task_661_9 :: task_661_10 :: []

private theorem plan_661_eq : startPlan 661 = some plan_661 := by
  decide +kernel

theorem isolated_661 : StartCertified 661 :=
  ⟨plan_661, plan_661_eq,
    allSound_cons task_661_0_sound (
    allSound_cons task_661_1_sound (
    allSound_cons task_661_2_sound (
    allSound_cons task_661_3_sound (
    allSound_cons task_661_4_sound (
    allSound_cons task_661_5_sound (
    allSound_cons task_661_6_sound (
    allSound_cons task_661_7_sound (
    allSound_cons task_661_8_sound (
    allSound_cons task_661_9_sound (
    allSound_cons task_661_10_sound (
    allSound_nil)))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

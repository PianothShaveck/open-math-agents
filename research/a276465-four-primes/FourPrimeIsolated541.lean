import FourPrimeIsolated541Batch00
import FourPrimeIsolated541Batch01
import FourPrimeIsolated541Batch02
import FourPrimeIsolated541Batch03
import FourPrimeIsolated541Batch04
import FourPrimeIsolated541Batch05

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_541_2 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩

theorem task_541_2_sound : task_541_2.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_541_2_0
    leaf_541_2_1)
    leaf_541_2_2)

def task_541_4 : Obligation :=
  .clustered 8 5 ⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩

theorem task_541_4_sound : task_541_4.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 20000
    (Obligation.clustered_split 16500
    leaf_541_4_0
    leaf_541_4_1)
    leaf_541_4_2)
    (Obligation.clustered_split 27000
    leaf_541_4_3
    leaf_541_4_4))

def task_541_5 : Obligation :=
  .clustered 8 5 ⟨⟨541,0,3,5,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,4⟩⟩

theorem task_541_5_sound : task_541_5.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 20000
    (Obligation.clustered_split 16500
    leaf_541_5_0
    leaf_541_5_1)
    leaf_541_5_2)
    (Obligation.clustered_split 27000
    leaf_541_5_3
    leaf_541_5_4))

def task_541_8 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩

theorem task_541_8_sound : task_541_8.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_541_8_0
    leaf_541_8_1)
    leaf_541_8_2)

private def plan_541 : List Obligation :=
  task_541_0 :: task_541_1 :: task_541_2 :: task_541_3 :: task_541_4 :: task_541_5 :: task_541_6 :: task_541_7 :: task_541_8 :: task_541_9 :: task_541_10 :: []

private theorem plan_541_eq : startPlan 541 = some plan_541 := by
  decide +kernel

theorem isolated_541 : StartCertified 541 :=
  ⟨plan_541, plan_541_eq,
    allSound_cons task_541_0_sound (
    allSound_cons task_541_1_sound (
    allSound_cons task_541_2_sound (
    allSound_cons task_541_3_sound (
    allSound_cons task_541_4_sound (
    allSound_cons task_541_5_sound (
    allSound_cons task_541_6_sound (
    allSound_cons task_541_7_sound (
    allSound_cons task_541_8_sound (
    allSound_cons task_541_9_sound (
    allSound_cons task_541_10_sound (
    allSound_nil)))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

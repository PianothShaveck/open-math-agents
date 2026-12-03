import FourPrimeIsolated761Batch00
import FourPrimeIsolated761Batch01
import FourPrimeIsolated761Batch02
import FourPrimeIsolated761Batch03
import FourPrimeIsolated761Batch04

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_761_1 : Obligation :=
  .clustered 8 5 ⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩

theorem task_761_1_sound : task_761_1.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 20000
    (Obligation.clustered_split 16500
    leaf_761_1_0
    leaf_761_1_1)
    leaf_761_1_2)
    (Obligation.clustered_split 27000
    leaf_761_1_3
    leaf_761_1_4))

def task_761_4 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩

theorem task_761_4_sound : task_761_4.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_761_4_0
    leaf_761_4_1)
    leaf_761_4_2)

def task_761_7 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩

theorem task_761_7_sound : task_761_7.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_761_7_0
    leaf_761_7_1)
    leaf_761_7_2)

private def plan_761 : List Obligation :=
  task_761_0 :: task_761_1 :: task_761_2 :: task_761_3 :: task_761_4 :: task_761_5 :: task_761_6 :: task_761_7 :: task_761_8 :: task_761_9 :: []

private theorem plan_761_eq : startPlan 761 = some plan_761 := by
  decide +kernel

theorem isolated_761 : StartCertified 761 :=
  ⟨plan_761, plan_761_eq,
    allSound_cons task_761_0_sound (
    allSound_cons task_761_1_sound (
    allSound_cons task_761_2_sound (
    allSound_cons task_761_3_sound (
    allSound_cons task_761_4_sound (
    allSound_cons task_761_5_sound (
    allSound_cons task_761_6_sound (
    allSound_cons task_761_7_sound (
    allSound_cons task_761_8_sound (
    allSound_cons task_761_9_sound (
    allSound_nil))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

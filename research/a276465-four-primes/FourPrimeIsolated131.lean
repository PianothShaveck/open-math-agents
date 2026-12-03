import FourPrimeIsolated131Batch00
import FourPrimeIsolated131Batch01
import FourPrimeIsolated131Batch02
import FourPrimeIsolated131Batch03
import FourPrimeIsolated131Batch04

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_131_0 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨1,3⟩, ⟨3001,9170⟩, ⟨10,1⟩⟩

theorem task_131_0_sound : task_131_0.Sound :=
  (Obligation.clustered_split 6000
    (Obligation.clustered_split 4500
    leaf_131_0_0
    leaf_131_0_1)
    (Obligation.clustered_split 7500
    leaf_131_0_2
    leaf_131_0_3))

def task_131_7 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩

theorem task_131_7_sound : task_131_7.Sound :=
  (Obligation.clustered_split 6500
    (Obligation.clustered_split 4800
    leaf_131_7_0
    leaf_131_7_1)
    (Obligation.clustered_split 8200
    leaf_131_7_2
    leaf_131_7_3))

private def plan_131 : List Obligation :=
  task_131_0 :: task_131_1 :: task_131_2 :: task_131_3 :: task_131_4 :: task_131_5 :: task_131_6 :: task_131_7 :: task_131_8 :: task_131_9 :: task_131_10 :: []

private theorem plan_131_eq : startPlan 131 = some plan_131 := by
  decide +kernel

theorem isolated_131 : StartCertified 131 :=
  ⟨plan_131, plan_131_eq,
    allSound_cons task_131_0_sound (
    allSound_cons task_131_1_sound (
    allSound_cons task_131_2_sound (
    allSound_cons task_131_3_sound (
    allSound_cons task_131_4_sound (
    allSound_cons task_131_5_sound (
    allSound_cons task_131_6_sound (
    allSound_cons task_131_7_sound (
    allSound_cons task_131_8_sound (
    allSound_cons task_131_9_sound (
    allSound_cons task_131_10_sound (
    allSound_nil)))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

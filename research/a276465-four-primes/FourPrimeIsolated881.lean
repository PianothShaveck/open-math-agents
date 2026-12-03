import FourPrimeIsolated881Batch00
import FourPrimeIsolated881Batch01
import FourPrimeIsolated881Batch02

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_881_2 : Obligation :=
  .clustered 9 4 ⟨⟨881,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩

theorem task_881_2_sound : task_881_2.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_881_2_0
    leaf_881_2_1)
    leaf_881_2_2)

def task_881_5 : Obligation :=
  .clustered 9 4 ⟨⟨881,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,7⟩⟩

theorem task_881_5_sound : task_881_5.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_881_5_0
    leaf_881_5_1)
    leaf_881_5_2)

private def plan_881 : List Obligation :=
  task_881_0 :: task_881_1 :: task_881_2 :: task_881_3 :: task_881_4 :: task_881_5 :: task_881_6 :: task_881_7 :: []

private theorem plan_881_eq : startPlan 881 = some plan_881 := by
  decide +kernel

theorem isolated_881 : StartCertified 881 :=
  ⟨plan_881, plan_881_eq,
    allSound_cons task_881_0_sound (
    allSound_cons task_881_1_sound (
    allSound_cons task_881_2_sound (
    allSound_cons task_881_3_sound (
    allSound_cons task_881_4_sound (
    allSound_cons task_881_5_sound (
    allSound_cons task_881_6_sound (
    allSound_cons task_881_7_sound (
    allSound_nil))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

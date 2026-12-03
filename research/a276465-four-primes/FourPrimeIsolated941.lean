import FourPrimeIsolated941Batch00
import FourPrimeIsolated941Batch01
import FourPrimeIsolated941Batch02

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_941_1 : Obligation :=
  .clustered 9 4 ⟨⟨941,0,3,3,1,0,0⟩, ⟨9410,10000⟩, ⟨1,3⟩, ⟨3137,10000⟩, ⟨10,3⟩⟩

theorem task_941_1_sound : task_941_1.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_941_1_0
    leaf_941_1_1)
    leaf_941_1_2)

def task_941_3 : Obligation :=
  .clustered 9 4 ⟨⟨941,0,3,4,1,0,0⟩, ⟨9410,10000⟩, ⟨1,3⟩, ⟨3137,10000⟩, ⟨10,9⟩⟩

theorem task_941_3_sound : task_941_3.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_941_3_0
    leaf_941_3_1)
    leaf_941_3_2)

private def plan_941 : List Obligation :=
  task_941_0 :: task_941_1 :: task_941_2 :: task_941_3 :: task_941_4 :: task_941_5 :: []

private theorem plan_941_eq : startPlan 941 = some plan_941 := by
  decide +kernel

theorem isolated_941 : StartCertified 941 :=
  ⟨plan_941, plan_941_eq,
    allSound_cons task_941_0_sound (
    allSound_cons task_941_1_sound (
    allSound_cons task_941_2_sound (
    allSound_cons task_941_3_sound (
    allSound_cons task_941_4_sound (
    allSound_cons task_941_5_sound (
    allSound_nil))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

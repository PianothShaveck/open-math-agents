import FourPrimeIsolated631Batch00
import FourPrimeIsolated631Batch01
import FourPrimeIsolated631Batch02

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_631_1 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩

theorem task_631_1_sound : task_631_1.Sound :=
  (Obligation.clustered_split 7400
    (Obligation.clustered_split 5200
    leaf_631_1_0
    leaf_631_1_1)
    leaf_631_1_2)

def task_631_4 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,9⟩⟩

theorem task_631_4_sound : task_631_4.Sound :=
  (Obligation.clustered_split 7400
    (Obligation.clustered_split 5200
    leaf_631_4_0
    leaf_631_4_1)
    leaf_631_4_2)

private def plan_631 : List Obligation :=
  task_631_0 :: task_631_1 :: task_631_2 :: task_631_3 :: task_631_4 :: task_631_5 :: task_631_6 :: task_631_7 :: []

private theorem plan_631_eq : startPlan 631 = some plan_631 := by
  decide +kernel

theorem isolated_631 : StartCertified 631 :=
  ⟨plan_631, plan_631_eq,
    allSound_cons task_631_0_sound (
    allSound_cons task_631_1_sound (
    allSound_cons task_631_2_sound (
    allSound_cons task_631_3_sound (
    allSound_cons task_631_4_sound (
    allSound_cons task_631_5_sound (
    allSound_cons task_631_6_sound (
    allSound_cons task_631_7_sound (
    allSound_nil))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

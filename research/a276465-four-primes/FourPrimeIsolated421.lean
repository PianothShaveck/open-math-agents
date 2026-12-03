import FourPrimeIsolated421Batch00
import FourPrimeIsolated421Batch01

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_421_2 : Obligation :=
  .clustered 9 4 ⟨⟨421,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩

theorem task_421_2_sound : task_421_2.Sound :=
  (Obligation.clustered_split 7100
    (Obligation.clustered_split 5000
    leaf_421_2_0
    leaf_421_2_1)
    leaf_421_2_2)

private def plan_421 : List Obligation :=
  task_421_0 :: task_421_1 :: task_421_2 :: task_421_3 :: task_421_4 :: task_421_5 :: []

private theorem plan_421_eq : startPlan 421 = some plan_421 := by
  decide +kernel

theorem isolated_421 : StartCertified 421 :=
  ⟨plan_421, plan_421_eq,
    allSound_cons task_421_0_sound (
    allSound_cons task_421_1_sound (
    allSound_cons task_421_2_sound (
    allSound_cons task_421_3_sound (
    allSound_cons task_421_4_sound (
    allSound_cons task_421_5_sound (
    allSound_nil))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

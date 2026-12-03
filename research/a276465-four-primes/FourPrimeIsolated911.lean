import FourPrimeIsolated911Batch00
import FourPrimeIsolated911Batch01

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_911_2 : Obligation :=
  .clustered 9 4 ⟨⟨911,0,3,4,1,0,0⟩, ⟨9110,9261⟩, ⟨1,3⟩, ⟨3037,9261⟩, ⟨10,3⟩⟩

theorem task_911_2_sound : task_911_2.Sound :=
  (Obligation.clustered_split 7200
    (Obligation.clustered_split 5100
    leaf_911_2_0
    leaf_911_2_1)
    leaf_911_2_2)

private def plan_911 : List Obligation :=
  task_911_0 :: task_911_1 :: task_911_2 :: task_911_3 :: task_911_4 :: task_911_5 :: []

private theorem plan_911_eq : startPlan 911 = some plan_911 := by
  decide +kernel

theorem isolated_911 : StartCertified 911 :=
  ⟨plan_911, plan_911_eq,
    allSound_cons task_911_0_sound (
    allSound_cons task_911_1_sound (
    allSound_cons task_911_2_sound (
    allSound_cons task_911_3_sound (
    allSound_cons task_911_4_sound (
    allSound_cons task_911_5_sound (
    allSound_nil))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

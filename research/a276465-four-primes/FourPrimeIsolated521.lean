import FourPrimeIsolated521Batch00
import FourPrimeIsolated521Batch01
import FourPrimeIsolated521Batch02

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_521_3 : Obligation :=
  .clustered 9 4 ⟨⟨521,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩

theorem task_521_3_sound : task_521_3.Sound :=
  (Obligation.clustered_split 6600
    (Obligation.clustered_split 4900
    leaf_521_3_0
    leaf_521_3_1)
    (Obligation.clustered_split 8300
    leaf_521_3_2
    leaf_521_3_3))

private def plan_521 : List Obligation :=
  task_521_0 :: task_521_1 :: task_521_2 :: task_521_3 :: task_521_4 :: task_521_5 :: []

private theorem plan_521_eq : startPlan 521 = some plan_521 := by
  decide +kernel

theorem isolated_521 : StartCertified 521 :=
  ⟨plan_521, plan_521_eq,
    allSound_cons task_521_0_sound (
    allSound_cons task_521_1_sound (
    allSound_cons task_521_2_sound (
    allSound_cons task_521_3_sound (
    allSound_cons task_521_4_sound (
    allSound_cons task_521_5_sound (
    allSound_nil))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

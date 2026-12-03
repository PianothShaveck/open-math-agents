import FourPrimeIsolated821Batch00
import FourPrimeIsolated821Batch01
import FourPrimeIsolated821Batch02

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_821_3 : Obligation :=
  .clustered 9 4 ⟨⟨821,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩

theorem task_821_3_sound : task_821_3.Sound :=
  (Obligation.clustered_split 6600
    (Obligation.clustered_split 4900
    leaf_821_3_0
    leaf_821_3_1)
    (Obligation.clustered_split 8300
    leaf_821_3_2
    leaf_821_3_3))

private def plan_821 : List Obligation :=
  task_821_0 :: task_821_1 :: task_821_2 :: task_821_3 :: task_821_4 :: task_821_5 :: []

private theorem plan_821_eq : startPlan 821 = some plan_821 := by
  decide +kernel

theorem isolated_821 : StartCertified 821 :=
  ⟨plan_821, plan_821_eq,
    allSound_cons task_821_0_sound (
    allSound_cons task_821_1_sound (
    allSound_cons task_821_2_sound (
    allSound_cons task_821_3_sound (
    allSound_cons task_821_4_sound (
    allSound_cons task_821_5_sound (
    allSound_nil))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeIsolated431Batch00
import FourPrimeIsolated431Batch01
import FourPrimeIsolated431Batch02
import FourPrimeIsolated431Batch03

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_431_1 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,3,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,3⟩⟩

theorem task_431_1_sound : task_431_1.Sound :=
  (Obligation.clustered_split 7000
    (Obligation.clustered_split 5000
    leaf_431_1_0
    leaf_431_1_1)
    leaf_431_1_2)

def task_431_4 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,4,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,9⟩⟩

theorem task_431_4_sound : task_431_4.Sound :=
  (Obligation.clustered_split 7000
    (Obligation.clustered_split 5000
    leaf_431_4_0
    leaf_431_4_1)
    leaf_431_4_2)

def task_431_7 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩

theorem task_431_7_sound : task_431_7.Sound :=
  (Obligation.clustered_split 7700
    (Obligation.clustered_split 5400
    leaf_431_7_0
    leaf_431_7_1)
    leaf_431_7_2)

private def plan_431 : List Obligation :=
  task_431_0 :: task_431_1 :: task_431_2 :: task_431_3 :: task_431_4 :: task_431_5 :: task_431_6 :: task_431_7 :: task_431_8 :: task_431_9 :: []

private theorem plan_431_eq : startPlan 431 = some plan_431 := by
  decide +kernel

theorem isolated_431 : StartCertified 431 :=
  ⟨plan_431, plan_431_eq,
    allSound_cons task_431_0_sound (
    allSound_cons task_431_1_sound (
    allSound_cons task_431_2_sound (
    allSound_cons task_431_3_sound (
    allSound_cons task_431_4_sound (
    allSound_cons task_431_5_sound (
    allSound_cons task_431_6_sound (
    allSound_cons task_431_7_sound (
    allSound_cons task_431_8_sound (
    allSound_cons task_431_9_sound (
    allSound_nil))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

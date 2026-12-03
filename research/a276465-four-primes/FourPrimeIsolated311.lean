import FourPrimeIsolated311Batch00
import FourPrimeIsolated311Batch01
import FourPrimeIsolated311Batch02
import FourPrimeIsolated311Batch03
import FourPrimeIsolated311Batch04
import FourPrimeIsolated311Batch05

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_311_4 : Obligation :=
  .clustered 8 5 ⟨⟨311,0,3,3,1,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩

theorem task_311_4_sound : task_311_4.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 20000
    (Obligation.clustered_split 16500
    leaf_311_4_0
    leaf_311_4_1)
    leaf_311_4_2)
    (Obligation.clustered_split 27000
    leaf_311_4_3
    leaf_311_4_4))

def task_311_5 : Obligation :=
  .clustered 8 5 ⟨⟨311,0,3,3,2,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩

theorem task_311_5_sound : task_311_5.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 20000
    (Obligation.clustered_split 16500
    leaf_311_5_0
    leaf_311_5_1)
    leaf_311_5_2)
    (Obligation.clustered_split 27000
    leaf_311_5_3
    leaf_311_5_4))

private def plan_311 : List Obligation :=
  task_311_0 :: task_311_1 :: task_311_2 :: task_311_3 :: task_311_4 :: task_311_5 :: task_311_6 :: task_311_7 :: task_311_8 :: task_311_9 :: task_311_10 :: task_311_11 :: task_311_12 :: task_311_13 :: task_311_14 :: []

private theorem plan_311_eq : startPlan 311 = some plan_311 := by
  decide +kernel

theorem isolated_311 : StartCertified 311 :=
  ⟨plan_311, plan_311_eq,
    allSound_cons task_311_0_sound (
    allSound_cons task_311_1_sound (
    allSound_cons task_311_2_sound (
    allSound_cons task_311_3_sound (
    allSound_cons task_311_4_sound (
    allSound_cons task_311_5_sound (
    allSound_cons task_311_6_sound (
    allSound_cons task_311_7_sound (
    allSound_cons task_311_8_sound (
    allSound_cons task_311_9_sound (
    allSound_cons task_311_10_sound (
    allSound_cons task_311_11_sound (
    allSound_cons task_311_12_sound (
    allSound_cons task_311_13_sound (
    allSound_cons task_311_14_sound (
    allSound_nil)))))))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

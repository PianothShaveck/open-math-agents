import FourPrimeIsolated751Batch00
import FourPrimeIsolated751Batch01
import FourPrimeIsolated751Batch02
import FourPrimeIsolated751Batch03
import FourPrimeIsolated751Batch04
import FourPrimeIsolated751Batch05
import FourPrimeIsolated751Batch06

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_751_1 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,9⟩⟩

theorem task_751_1_sound : task_751_1.Sound :=
  (Obligation.clustered_split 7400
    (Obligation.clustered_split 5200
    leaf_751_1_0
    leaf_751_1_1)
    leaf_751_1_2)

def task_751_4 : Obligation :=
  .clustered 8 5 ⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩

theorem task_751_4_sound : task_751_4.Sound :=
  (Obligation.clustered_split 25770
    (Obligation.clustered_split 20500
    (Obligation.clustered_split 16500
    leaf_751_4_0
    leaf_751_4_1)
    (Obligation.clustered_split 24500
    leaf_751_4_2
    leaf_751_4_3))
    (Obligation.clustered_split 29000
    (Obligation.clustered_split 25800
    leaf_751_4_4
    leaf_751_4_5)
    leaf_751_4_6))

def task_751_5 : Obligation :=
  .clustered 8 5 ⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩

theorem task_751_5_sound : task_751_5.Sound :=
  (Obligation.clustered_split 24500
    (Obligation.clustered_split 20500
    (Obligation.clustered_split 16500
    leaf_751_5_0
    leaf_751_5_1)
    leaf_751_5_2)
    (Obligation.clustered_split 28500
    leaf_751_5_3
    leaf_751_5_4))

def task_751_6 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩

theorem task_751_6_sound : task_751_6.Sound :=
  (Obligation.clustered_split 7400
    (Obligation.clustered_split 5200
    leaf_751_6_0
    leaf_751_6_1)
    leaf_751_6_2)

private def plan_751 : List Obligation :=
  task_751_0 :: task_751_1 :: task_751_2 :: task_751_3 :: task_751_4 :: task_751_5 :: task_751_6 :: task_751_7 :: task_751_8 :: task_751_9 :: task_751_10 :: []

private theorem plan_751_eq : startPlan 751 = some plan_751 := by
  decide +kernel

theorem isolated_751 : StartCertified 751 :=
  ⟨plan_751, plan_751_eq,
    allSound_cons task_751_0_sound (
    allSound_cons task_751_1_sound (
    allSound_cons task_751_2_sound (
    allSound_cons task_751_3_sound (
    allSound_cons task_751_4_sound (
    allSound_cons task_751_5_sound (
    allSound_cons task_751_6_sound (
    allSound_cons task_751_7_sound (
    allSound_cons task_751_8_sound (
    allSound_cons task_751_9_sound (
    allSound_cons task_751_10_sound (
    allSound_nil)))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

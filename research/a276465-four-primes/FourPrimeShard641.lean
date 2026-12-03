import FourPrimeShard641Part00
import FourPrimeShard641Part01
import FourPrimeShard641Part02
import FourPrimeShard641Part03
import FourPrimeShard641Part04
import FourPrimeShard641Part05
import FourPrimeShard641Part06
import FourPrimeShard641Part07
import FourPrimeShard641Part08
import FourPrimeShard641Part09
import FourPrimeShard641Part10
import FourPrimeShard641Part11
import FourPrimeShard641Part12
import FourPrimeShard641Part13
import FourPrimeShard641Part14
import FourPrimeShard641Part15
import FourPrimeShard641Part16
import FourPrimeShard641Part17

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def plan_641 : List Obligation :=
  task_641_0 :: task_641_1 :: task_641_2 :: task_641_3 :: task_641_4 :: task_641_5 :: task_641_6 :: task_641_7 :: task_641_8 :: task_641_9 :: task_641_10 :: task_641_11 :: task_641_12 :: task_641_13 :: task_641_14 :: task_641_15 :: task_641_16 :: task_641_17 :: []

private theorem plan_641_eq : startPlan 641 = some plan_641 := by
  decide +kernel

theorem range_641 : CertifiedRange 641 642 :=
  certifiedRange_single ⟨plan_641, plan_641_eq,
    allSound_cons task_641_0_sound (
    allSound_cons task_641_1_sound (
    allSound_cons task_641_2_sound (
    allSound_cons task_641_3_sound (
    allSound_cons task_641_4_sound (
    allSound_cons task_641_5_sound (
    allSound_cons task_641_6_sound (
    allSound_cons task_641_7_sound (
    allSound_cons task_641_8_sound (
    allSound_cons task_641_9_sound (
    allSound_cons task_641_10_sound (
    allSound_cons task_641_11_sound (
    allSound_cons task_641_12_sound (
    allSound_cons task_641_13_sound (
    allSound_cons task_641_14_sound (
    allSound_cons task_641_15_sound (
    allSound_cons task_641_16_sound (
    allSound_cons task_641_17_sound (
    allSound_nil))))))))))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

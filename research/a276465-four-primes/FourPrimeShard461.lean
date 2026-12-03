import FourPrimeShard461Part00
import FourPrimeShard461Part01
import FourPrimeShard461Part02
import FourPrimeShard461Part03
import FourPrimeShard461Part04
import FourPrimeShard461Part05
import FourPrimeShard461Part06
import FourPrimeShard461Part07
import FourPrimeShard461Part08
import FourPrimeShard461Part09
import FourPrimeShard461Part10
import FourPrimeShard461Part11
import FourPrimeShard461Part12
import FourPrimeShard461Part13
import FourPrimeShard461Part14
import FourPrimeShard461Part15
import FourPrimeShard461Part16
import FourPrimeShard461Part17
import FourPrimeShard461Part18

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def plan_461 : List Obligation :=
  task_461_0 :: task_461_1 :: task_461_2 :: task_461_3 :: task_461_4 :: task_461_5 :: task_461_6 :: task_461_7 :: task_461_8 :: task_461_9 :: task_461_10 :: task_461_11 :: task_461_12 :: task_461_13 :: task_461_14 :: task_461_15 :: task_461_16 :: task_461_17 :: task_461_18 :: []

private theorem plan_461_eq : startPlan 461 = some plan_461 := by
  decide +kernel

theorem range_461 : CertifiedRange 461 462 :=
  certifiedRange_single ⟨plan_461, plan_461_eq,
    allSound_cons task_461_0_sound (
    allSound_cons task_461_1_sound (
    allSound_cons task_461_2_sound (
    allSound_cons task_461_3_sound (
    allSound_cons task_461_4_sound (
    allSound_cons task_461_5_sound (
    allSound_cons task_461_6_sound (
    allSound_cons task_461_7_sound (
    allSound_cons task_461_8_sound (
    allSound_cons task_461_9_sound (
    allSound_cons task_461_10_sound (
    allSound_cons task_461_11_sound (
    allSound_cons task_461_12_sound (
    allSound_cons task_461_13_sound (
    allSound_cons task_461_14_sound (
    allSound_cons task_461_15_sound (
    allSound_cons task_461_16_sound (
    allSound_cons task_461_17_sound (
    allSound_cons task_461_18_sound (
    allSound_nil)))))))))))))))))))⟩

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart
import FourPrimeShard19Trace19Part007
import FourPrimeShard19Trace22Part018

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_19_25 : SeedProof where
  key := ⟨19,0,6,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_19_18 : Obligation :=
  .concrete 10 3 ⟨⟨19,53,6,2,1,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_18_sound : task_19_18.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_26 : SeedProof where
  key := ⟨19,0,6,2,1,0,0⟩
  tasks := [task_19_18]
  plan := by decide +kernel
  sound := (allSound_cons task_19_18_sound allSound_nil)

private def task_19_19 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,6,2,2,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_19_sound : task_19_19.Sound :=
  row_19_19_7_sound

private def task_19_20 : Obligation :=
  .concrete 10 3 ⟨⟨19,53,6,2,2,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_20_sound : task_19_20.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_27 : SeedProof where
  key := ⟨19,0,6,2,2,0,0⟩
  tasks := [task_19_19, task_19_20]
  plan := by decide +kernel
  sound := (allSound_cons task_19_19_sound (allSound_cons task_19_20_sound allSound_nil))

private def task_19_21 : Obligation :=
  .concrete 10 3 ⟨⟨19,83,6,3,1,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_21_sound : task_19_21.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_28 : SeedProof where
  key := ⟨19,0,6,3,1,0,0⟩
  tasks := [task_19_21]
  plan := by decide +kernel
  sound := (allSound_cons task_19_21_sound allSound_nil)

private def task_19_22 : Obligation :=
  .concrete 10 3 ⟨⟨19,73,6,3,2,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_22_sound : task_19_22.Sound :=
  row_19_22_18_sound

private def task_19_23 : Obligation :=
  .concrete 10 3 ⟨⟨19,83,6,3,2,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_23_sound : task_19_23.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_29 : SeedProof where
  key := ⟨19,0,6,3,2,0,0⟩
  tasks := [task_19_22, task_19_23]
  plan := by decide +kernel
  sound := (allSound_cons task_19_22_sound (allSound_cons task_19_23_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

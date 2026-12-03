import FourPrimeStart
import FourPrimeShard23Trace05Part004

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_23_25 : SeedProof where
  key := ⟨23,0,6,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_26 : SeedProof where
  key := ⟨23,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_27 : SeedProof where
  key := ⟨23,0,6,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_28 : SeedProof where
  key := ⟨23,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_23_5 : Obligation :=
  .concrete 10 3 ⟨⟨23,37,6,3,2,1,0⟩, ⟨999,1000⟩⟩

private theorem task_23_5_sound : task_23_5.Sound :=
  row_23_5_4_sound

private def task_23_6 : Obligation :=
  .concrete 10 3 ⟨⟨23,67,6,3,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_23_6_sound : task_23_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_23_29 : SeedProof where
  key := ⟨23,0,6,3,2,0,0⟩
  tasks := [task_23_5, task_23_6]
  plan := by decide +kernel
  sound := (allSound_cons task_23_5_sound (allSound_cons task_23_6_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

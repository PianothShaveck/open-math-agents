import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_23_0 : SeedProof where
  key := ⟨23,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_1 : SeedProof where
  key := ⟨23,0,2,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_23_0 : Obligation :=
  .concrete 10 3 ⟨⟨23,43,2,2,1,1,0⟩, ⟨903,989⟩⟩

private theorem task_23_0_sound : task_23_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_23_2 : SeedProof where
  key := ⟨23,0,2,2,1,0,0⟩
  tasks := [task_23_0]
  plan := by decide +kernel
  sound := (allSound_cons task_23_0_sound allSound_nil)

def seed_23_3 : SeedProof where
  key := ⟨23,0,2,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_23_1 : Obligation :=
  .concrete 10 3 ⟨⟨23,43,2,3,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_23_1_sound : task_23_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_23_4 : SeedProof where
  key := ⟨23,0,2,3,1,0,0⟩
  tasks := [task_23_1]
  plan := by decide +kernel
  sound := (allSound_cons task_23_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

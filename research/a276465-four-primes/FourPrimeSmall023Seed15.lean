import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_23_3 : Obligation :=
  .concrete 10 3 ⟨⟨23,97,4,2,2,1,0⟩, ⟨970,1000⟩⟩

private theorem task_23_3_sound : task_23_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_23_15 : SeedProof where
  key := ⟨23,0,4,2,2,0,0⟩
  tasks := [task_23_3]
  plan := by decide +kernel
  sound := (allSound_cons task_23_3_sound allSound_nil)

def seed_23_16 : SeedProof where
  key := ⟨23,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_17 : SeedProof where
  key := ⟨23,0,4,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_18 : SeedProof where
  key := ⟨23,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_19 : SeedProof where
  key := ⟨23,0,5,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

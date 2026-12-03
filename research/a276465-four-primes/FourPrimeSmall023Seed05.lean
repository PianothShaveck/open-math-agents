import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_23_2 : Obligation :=
  .concrete 10 3 ⟨⟨23,53,2,3,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_23_2_sound : task_23_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_23_5 : SeedProof where
  key := ⟨23,0,2,3,2,0,0⟩
  tasks := [task_23_2]
  plan := by decide +kernel
  sound := (allSound_cons task_23_2_sound allSound_nil)

def seed_23_6 : SeedProof where
  key := ⟨23,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_7 : SeedProof where
  key := ⟨23,0,3,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_8 : SeedProof where
  key := ⟨23,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_9 : SeedProof where
  key := ⟨23,0,3,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

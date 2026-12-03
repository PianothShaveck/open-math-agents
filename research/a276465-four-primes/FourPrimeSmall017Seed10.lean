import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_17_10 : SeedProof where
  key := ⟨17,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_17_1 : Obligation :=
  .concrete 10 3 ⟨⟨17,23,3,3,2,2,0⟩, ⟨900,1000⟩⟩

private theorem task_17_1_sound : task_17_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_17_11 : SeedProof where
  key := ⟨17,0,3,3,2,0,0⟩
  tasks := [task_17_1]
  plan := by decide +kernel
  sound := (allSound_cons task_17_1_sound allSound_nil)

def seed_17_12 : SeedProof where
  key := ⟨17,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_13 : SeedProof where
  key := ⟨17,0,4,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_14 : SeedProof where
  key := ⟨17,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

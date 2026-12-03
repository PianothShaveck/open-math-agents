import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_41_1 : Obligation :=
  .concrete 10 3 ⟨⟨41,59,3,3,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_41_1_sound : task_41_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_41_5 : SeedProof where
  key := ⟨41,0,3,3,1,0,0⟩
  tasks := [task_41_1]
  plan := by decide +kernel
  sound := (allSound_cons task_41_1_sound allSound_nil)

def seed_41_6 : SeedProof where
  key := ⟨41,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_7 : SeedProof where
  key := ⟨41,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_8 : SeedProof where
  key := ⟨41,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_9 : SeedProof where
  key := ⟨41,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

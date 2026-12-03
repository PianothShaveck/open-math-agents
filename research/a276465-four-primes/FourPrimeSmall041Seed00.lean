import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_41_0 : SeedProof where
  key := ⟨41,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_1 : SeedProof where
  key := ⟨41,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_2 : SeedProof where
  key := ⟨41,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_41_3 : SeedProof where
  key := ⟨41,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_41_0 : Obligation :=
  .concrete 10 3 ⟨⟨41,89,3,2,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_41_0_sound : task_41_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_41_4 : SeedProof where
  key := ⟨41,0,3,2,1,0,0⟩
  tasks := [task_41_0]
  plan := by decide +kernel
  sound := (allSound_cons task_41_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

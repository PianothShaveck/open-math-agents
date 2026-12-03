import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_79_0 : SeedProof where
  key := ⟨79,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_79_1 : SeedProof where
  key := ⟨79,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_79_2 : SeedProof where
  key := ⟨79,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_79_0 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,3,1,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,2⟩⟩

private theorem task_79_0_sound : task_79_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_3 : SeedProof where
  key := ⟨79,0,3,1,1,0,0⟩
  tasks := [task_79_0]
  plan := by decide +kernel
  sound := (allSound_cons task_79_0_sound allSound_nil)

def seed_79_4 : SeedProof where
  key := ⟨79,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_17_0 : SeedProof where
  key := ⟨17,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_1 : SeedProof where
  key := ⟨17,0,2,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_2 : SeedProof where
  key := ⟨17,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_17_0 : Obligation :=
  .concrete 10 3 ⟨⟨17,59,2,2,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_17_0_sound : task_17_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_17_3 : SeedProof where
  key := ⟨17,0,2,2,2,0,0⟩
  tasks := [task_17_0]
  plan := by decide +kernel
  sound := (allSound_cons task_17_0_sound allSound_nil)

def seed_17_4 : SeedProof where
  key := ⟨17,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

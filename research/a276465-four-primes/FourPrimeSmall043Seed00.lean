import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_43_0 : SeedProof where
  key := ⟨43,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_1 : SeedProof where
  key := ⟨43,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_2 : SeedProof where
  key := ⟨43,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_3 : SeedProof where
  key := ⟨43,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_43_0 : Obligation :=
  .concrete 10 3 ⟨⟨43,67,3,2,1,1,0⟩, ⟨903,1000⟩⟩

private theorem task_43_0_sound : task_43_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_43_4 : SeedProof where
  key := ⟨43,0,3,2,1,0,0⟩
  tasks := [task_43_0]
  plan := by decide +kernel
  sound := (allSound_cons task_43_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

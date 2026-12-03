import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_43_10 : SeedProof where
  key := ⟨43,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_11 : SeedProof where
  key := ⟨43,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_43_3 : Obligation :=
  .concrete 10 3 ⟨⟨43,71,6,1,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_43_3_sound : task_43_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_43_12 : SeedProof where
  key := ⟨43,0,6,1,1,0,0⟩
  tasks := [task_43_3]
  plan := by decide +kernel
  sound := (allSound_cons task_43_3_sound allSound_nil)

def seed_43_13 : SeedProof where
  key := ⟨43,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_14 : SeedProof where
  key := ⟨43,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

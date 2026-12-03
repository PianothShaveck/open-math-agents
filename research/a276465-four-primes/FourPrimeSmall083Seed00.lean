import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_83_0 : SeedProof where
  key := ⟨83,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_1 : SeedProof where
  key := ⟨83,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_2 : SeedProof where
  key := ⟨83,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_3 : SeedProof where
  key := ⟨83,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_83_0 : Obligation :=
  .concrete 10 3 ⟨⟨83,97,3,2,1,1,0⟩, ⟨970,1000⟩⟩

private theorem task_83_0_sound : task_83_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_83_4 : SeedProof where
  key := ⟨83,0,3,2,1,0,0⟩
  tasks := [task_83_0]
  plan := by decide +kernel
  sound := (allSound_cons task_83_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

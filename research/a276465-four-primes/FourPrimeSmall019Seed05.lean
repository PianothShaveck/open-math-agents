import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_19_5 : SeedProof where
  key := ⟨19,0,2,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_6 : SeedProof where
  key := ⟨19,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_19_4 : Obligation :=
  .concrete 10 3 ⟨⟨19,53,3,1,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_19_4_sound : task_19_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_7 : SeedProof where
  key := ⟨19,0,3,1,2,0,0⟩
  tasks := [task_19_4]
  plan := by decide +kernel
  sound := (allSound_cons task_19_4_sound allSound_nil)

def seed_19_8 : SeedProof where
  key := ⟨19,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_9 : SeedProof where
  key := ⟨19,0,3,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

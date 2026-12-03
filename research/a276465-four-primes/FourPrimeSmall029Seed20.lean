import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_29_20 : SeedProof where
  key := ⟨29,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_21 : SeedProof where
  key := ⟨29,0,5,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_22 : SeedProof where
  key := ⟨29,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_29_7 : Obligation :=
  .concrete 10 3 ⟨⟨29,53,5,3,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_29_7_sound : task_29_7.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_23 : SeedProof where
  key := ⟨29,0,5,3,2,0,0⟩
  tasks := [task_29_7]
  plan := by decide +kernel
  sound := (allSound_cons task_29_7_sound allSound_nil)

def seed_29_24 : SeedProof where
  key := ⟨29,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

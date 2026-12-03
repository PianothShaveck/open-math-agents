import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_29_5 : SeedProof where
  key := ⟨29,0,2,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_29_4 : Obligation :=
  .concrete 10 3 ⟨⟨29,43,3,1,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_29_4_sound : task_29_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_6 : SeedProof where
  key := ⟨29,0,3,1,1,0,0⟩
  tasks := [task_29_4]
  plan := by decide +kernel
  sound := (allSound_cons task_29_4_sound allSound_nil)

def seed_29_7 : SeedProof where
  key := ⟨29,0,3,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_8 : SeedProof where
  key := ⟨29,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_9 : SeedProof where
  key := ⟨29,0,3,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

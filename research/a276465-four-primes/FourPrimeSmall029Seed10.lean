import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_29_5 : Obligation :=
  .concrete 10 3 ⟨⟨29,31,3,3,1,1,0⟩, ⟨930,1000⟩⟩

private theorem task_29_5_sound : task_29_5.Sound :=
  Obligation.sound (by decide +kernel)

private def task_29_6 : Obligation :=
  .concrete 10 3 ⟨⟨29,31,3,3,1,2,0⟩, ⟨930,961⟩⟩

private theorem task_29_6_sound : task_29_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_10 : SeedProof where
  key := ⟨29,0,3,3,1,0,0⟩
  tasks := [task_29_5, task_29_6]
  plan := by decide +kernel
  sound := (allSound_cons task_29_5_sound (allSound_cons task_29_6_sound allSound_nil))

def seed_29_11 : SeedProof where
  key := ⟨29,0,3,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_12 : SeedProof where
  key := ⟨29,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_13 : SeedProof where
  key := ⟨29,0,4,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_14 : SeedProof where
  key := ⟨29,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

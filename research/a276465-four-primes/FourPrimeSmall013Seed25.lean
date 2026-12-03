import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_13_26 : Obligation :=
  .concrete 10 3 ⟨⟨13,71,6,1,2,1,0⟩, ⟨923,1000⟩⟩

private theorem task_13_26_sound : task_13_26.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_25 : SeedProof where
  key := ⟨13,0,6,1,2,0,0⟩
  tasks := [task_13_26]
  plan := by decide +kernel
  sound := (allSound_cons task_13_26_sound allSound_nil)

def seed_13_26 : SeedProof where
  key := ⟨13,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_13_27 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,6,2,2,2,0⟩, ⟨931,1000⟩⟩

private theorem task_13_27_sound : task_13_27.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_28 : Obligation :=
  .concrete 10 3 ⟨⟨13,29,6,2,2,2,0⟩, ⟨910,1000⟩⟩

private theorem task_13_28_sound : task_13_28.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_27 : SeedProof where
  key := ⟨13,0,6,2,2,0,0⟩
  tasks := [task_13_27, task_13_28]
  plan := by decide +kernel
  sound := (allSound_cons task_13_27_sound (allSound_cons task_13_28_sound allSound_nil))

def seed_13_28 : SeedProof where
  key := ⟨13,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_13_29 : SeedProof where
  key := ⟨13,0,6,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

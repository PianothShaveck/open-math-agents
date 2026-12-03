import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_13_20 : Obligation :=
  .concrete 10 3 ⟨⟨13,37,5,2,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_20_sound : task_13_20.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_21 : Obligation :=
  .concrete 10 3 ⟨⟨13,67,5,2,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_21_sound : task_13_21.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_20 : SeedProof where
  key := ⟨13,0,5,2,1,0,0⟩
  tasks := [task_13_20, task_13_21]
  plan := by decide +kernel
  sound := (allSound_cons task_13_20_sound (allSound_cons task_13_21_sound allSound_nil))

private def task_13_22 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,5,2,2,1,0⟩, ⟨931,1000⟩⟩

private theorem task_13_22_sound : task_13_22.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_23 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,5,2,2,2,0⟩, ⟨910,931⟩⟩

private theorem task_13_23_sound : task_13_23.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_24 : Obligation :=
  .concrete 10 3 ⟨⟨13,29,5,2,2,1,0⟩, ⟨910,1000⟩⟩

private theorem task_13_24_sound : task_13_24.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_25 : Obligation :=
  .concrete 10 3 ⟨⟨13,47,5,2,2,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_25_sound : task_13_25.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_21 : SeedProof where
  key := ⟨13,0,5,2,2,0,0⟩
  tasks := [task_13_22, task_13_23, task_13_24, task_13_25]
  plan := by decide +kernel
  sound := (allSound_cons task_13_22_sound (allSound_cons task_13_23_sound (allSound_cons task_13_24_sound (allSound_cons task_13_25_sound allSound_nil))))

def seed_13_22 : SeedProof where
  key := ⟨13,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_13_23 : SeedProof where
  key := ⟨13,0,5,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_13_24 : SeedProof where
  key := ⟨13,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

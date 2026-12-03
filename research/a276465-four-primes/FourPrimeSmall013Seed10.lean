import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_13_7 : Obligation :=
  .concrete 10 3 ⟨⟨13,17,3,3,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_7_sound : task_13_7.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_10 : SeedProof where
  key := ⟨13,0,3,3,1,0,0⟩
  tasks := [task_13_7]
  plan := by decide +kernel
  sound := (allSound_cons task_13_7_sound allSound_nil)

def seed_13_11 : SeedProof where
  key := ⟨13,0,3,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_13_8 : Obligation :=
  .concrete 10 3 ⟨⟨13,29,4,1,1,2,0⟩, ⟨900,910⟩⟩

private theorem task_13_8_sound : task_13_8.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_9 : Obligation :=
  .concrete 10 3 ⟨⟨13,31,4,1,1,1,0⟩, ⟨910,930⟩⟩

private theorem task_13_9_sound : task_13_9.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_10 : Obligation :=
  .concrete 10 3 ⟨⟨13,31,4,1,1,2,0⟩, ⟨910,930⟩⟩

private theorem task_13_10_sound : task_13_10.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_12 : SeedProof where
  key := ⟨13,0,4,1,1,0,0⟩
  tasks := [task_13_8, task_13_9, task_13_10]
  plan := by decide +kernel
  sound := (allSound_cons task_13_8_sound (allSound_cons task_13_9_sound (allSound_cons task_13_10_sound allSound_nil)))

private def task_13_11 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,4,1,2,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_11_sound : task_13_11.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_13 : SeedProof where
  key := ⟨13,0,4,1,2,0,0⟩
  tasks := [task_13_11]
  plan := by decide +kernel
  sound := (allSound_cons task_13_11_sound allSound_nil)

private def task_13_12 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,4,2,1,1,0⟩, ⟨910,931⟩⟩

private theorem task_13_12_sound : task_13_12.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_14 : SeedProof where
  key := ⟨13,0,4,2,1,0,0⟩
  tasks := [task_13_12]
  plan := by decide +kernel
  sound := (allSound_cons task_13_12_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

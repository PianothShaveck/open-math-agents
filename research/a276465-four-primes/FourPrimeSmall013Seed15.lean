import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_13_15 : SeedProof where
  key := ⟨13,0,4,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_13_13 : Obligation :=
  .concrete 10 3 ⟨⟨13,37,4,3,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_13_sound : task_13_13.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_14 : Obligation :=
  .concrete 10 3 ⟨⟨13,67,4,3,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_14_sound : task_13_14.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_16 : SeedProof where
  key := ⟨13,0,4,3,1,0,0⟩
  tasks := [task_13_13, task_13_14]
  plan := by decide +kernel
  sound := (allSound_cons task_13_13_sound (allSound_cons task_13_14_sound allSound_nil))

private def task_13_15 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,4,3,2,1,0⟩, ⟨931,1000⟩⟩

private theorem task_13_15_sound : task_13_15.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_16 : Obligation :=
  .concrete 10 3 ⟨⟨13,19,4,3,2,2,0⟩, ⟨910,931⟩⟩

private theorem task_13_16_sound : task_13_16.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_17 : Obligation :=
  .concrete 10 3 ⟨⟨13,29,4,3,2,1,0⟩, ⟨910,1000⟩⟩

private theorem task_13_17_sound : task_13_17.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_18 : Obligation :=
  .concrete 10 3 ⟨⟨13,47,4,3,2,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_18_sound : task_13_18.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_17 : SeedProof where
  key := ⟨13,0,4,3,2,0,0⟩
  tasks := [task_13_15, task_13_16, task_13_17, task_13_18]
  plan := by decide +kernel
  sound := (allSound_cons task_13_15_sound (allSound_cons task_13_16_sound (allSound_cons task_13_17_sound (allSound_cons task_13_18_sound allSound_nil))))

private def task_13_19 : Obligation :=
  .concrete 10 3 ⟨⟨13,61,5,1,1,1,0⟩, ⟨910,1000⟩⟩

private theorem task_13_19_sound : task_13_19.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_18 : SeedProof where
  key := ⟨13,0,5,1,1,0,0⟩
  tasks := [task_13_19]
  plan := by decide +kernel
  sound := (allSound_cons task_13_19_sound allSound_nil)

def seed_13_19 : SeedProof where
  key := ⟨13,0,5,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

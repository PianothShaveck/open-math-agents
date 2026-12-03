import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_19_11 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,5,2,1,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_11_sound : task_19_11.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_12 : Obligation :=
  .concrete 10 3 ⟨⟨19,53,5,2,1,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_12_sound : task_19_12.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_20 : SeedProof where
  key := ⟨19,0,5,2,1,0,0⟩
  tasks := [task_19_11, task_19_12]
  plan := by decide +kernel
  sound := (allSound_cons task_19_11_sound (allSound_cons task_19_12_sound allSound_nil))

private def task_19_13 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,5,2,2,1,0⟩, ⟨903,931⟩⟩

private theorem task_19_13_sound : task_19_13.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_21 : SeedProof where
  key := ⟨19,0,5,2,2,0,0⟩
  tasks := [task_19_13]
  plan := by decide +kernel
  sound := (allSound_cons task_19_13_sound allSound_nil)

private def task_19_14 : Obligation :=
  .concrete 10 3 ⟨⟨19,73,5,3,1,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_14_sound : task_19_14.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_15 : Obligation :=
  .concrete 10 3 ⟨⟨19,83,5,3,1,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_15_sound : task_19_15.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_22 : SeedProof where
  key := ⟨19,0,5,3,1,0,0⟩
  tasks := [task_19_14, task_19_15]
  plan := by decide +kernel
  sound := (allSound_cons task_19_14_sound (allSound_cons task_19_15_sound allSound_nil))

private def task_19_16 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,5,3,2,1,0⟩, ⟨900,903⟩⟩

private theorem task_19_16_sound : task_19_16.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_17 : Obligation :=
  .concrete 10 3 ⟨⟨19,73,5,3,2,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_17_sound : task_19_17.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_23 : SeedProof where
  key := ⟨19,0,5,3,2,0,0⟩
  tasks := [task_19_16, task_19_17]
  plan := by decide +kernel
  sound := (allSound_cons task_19_16_sound (allSound_cons task_19_17_sound allSound_nil))

def seed_19_24 : SeedProof where
  key := ⟨19,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

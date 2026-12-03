import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_59_6 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,5,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,1⟩⟩

private theorem task_59_6_sound : task_59_6.Sound :=
  Obligation.sound (by decide +kernel)

private def task_59_7 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,5,2,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,1⟩⟩

private theorem task_59_7_sound : task_59_7.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_10 : SeedProof where
  key := ⟨59,0,5,2,1,0,0⟩
  tasks := [task_59_6, task_59_7]
  plan := by decide +kernel
  sound := (allSound_cons task_59_6_sound (allSound_cons task_59_7_sound allSound_nil))

private def task_59_8 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,5,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,2⟩⟩

private theorem task_59_8_sound : task_59_8.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_11 : SeedProof where
  key := ⟨59,0,5,3,1,0,0⟩
  tasks := [task_59_8]
  plan := by decide +kernel
  sound := (allSound_cons task_59_8_sound allSound_nil)

def seed_59_12 : SeedProof where
  key := ⟨59,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_59_9 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,6,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,4⟩⟩

private theorem task_59_9_sound : task_59_9.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_13 : SeedProof where
  key := ⟨59,0,6,2,1,0,0⟩
  tasks := [task_59_9]
  plan := by decide +kernel
  sound := (allSound_cons task_59_9_sound allSound_nil)

def seed_59_14 : SeedProof where
  key := ⟨59,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

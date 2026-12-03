import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_59_0 : Obligation :=
  .concrete 10 3 ⟨⟨59,67,2,1,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_59_0_sound : task_59_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_0 : SeedProof where
  key := ⟨59,0,2,1,1,0,0⟩
  tasks := [task_59_0]
  plan := by decide +kernel
  sound := (allSound_cons task_59_0_sound allSound_nil)

def seed_59_1 : SeedProof where
  key := ⟨59,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_59_2 : SeedProof where
  key := ⟨59,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_59_1 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,3,1,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,4⟩⟩

private theorem task_59_1_sound : task_59_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_3 : SeedProof where
  key := ⟨59,0,3,1,1,0,0⟩
  tasks := [task_59_1]
  plan := by decide +kernel
  sound := (allSound_cons task_59_1_sound allSound_nil)

private def task_59_2 : Obligation :=
  .concrete 10 3 ⟨⟨59,61,3,2,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_59_2_sound : task_59_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_4 : SeedProof where
  key := ⟨59,0,3,2,1,0,0⟩
  tasks := [task_59_2]
  plan := by decide +kernel
  sound := (allSound_cons task_59_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_19_0 : Obligation :=
  .clustered 10 3 ⟨⟨19,0,2,1,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩

private theorem task_19_0_sound : task_19_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_0 : SeedProof where
  key := ⟨19,0,2,1,1,0,0⟩
  tasks := [task_19_0]
  plan := by decide +kernel
  sound := (allSound_cons task_19_0_sound allSound_nil)

private def task_19_1 : Obligation :=
  .clustered 10 3 ⟨⟨19,0,2,1,2,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩

private theorem task_19_1_sound : task_19_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_2 : Obligation :=
  .clustered 10 3 ⟨⟨19,0,2,1,2,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,3⟩⟩

private theorem task_19_2_sound : task_19_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_1 : SeedProof where
  key := ⟨19,0,2,1,2,0,0⟩
  tasks := [task_19_1, task_19_2]
  plan := by decide +kernel
  sound := (allSound_cons task_19_1_sound (allSound_cons task_19_2_sound allSound_nil))

def seed_19_2 : SeedProof where
  key := ⟨19,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_3 : SeedProof where
  key := ⟨19,0,2,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_19_3 : Obligation :=
  .concrete 10 3 ⟨⟨19,71,2,3,1,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_3_sound : task_19_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_4 : SeedProof where
  key := ⟨19,0,2,3,1,0,0⟩
  tasks := [task_19_3]
  plan := by decide +kernel
  sound := (allSound_cons task_19_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

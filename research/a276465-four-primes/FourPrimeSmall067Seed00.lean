import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_67_0 : SeedProof where
  key := ⟨67,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_67_0 : Obligation :=
  .clustered 10 3 ⟨⟨67,0,2,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,3⟩⟩

private theorem task_67_0_sound : task_67_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_67_1 : SeedProof where
  key := ⟨67,0,2,2,1,0,0⟩
  tasks := [task_67_0]
  plan := by decide +kernel
  sound := (allSound_cons task_67_0_sound allSound_nil)

private def task_67_1 : Obligation :=
  .clustered 10 3 ⟨⟨67,0,2,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,9⟩⟩

private theorem task_67_1_sound : task_67_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_67_2 : Obligation :=
  .clustered 10 3 ⟨⟨67,0,2,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,9⟩⟩

private theorem task_67_2_sound : task_67_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_67_2 : SeedProof where
  key := ⟨67,0,2,3,1,0,0⟩
  tasks := [task_67_1, task_67_2]
  plan := by decide +kernel
  sound := (allSound_cons task_67_1_sound (allSound_cons task_67_2_sound allSound_nil))

def seed_67_3 : SeedProof where
  key := ⟨67,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_67_4 : SeedProof where
  key := ⟨67,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

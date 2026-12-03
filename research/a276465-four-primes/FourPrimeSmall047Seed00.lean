import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_47_0 : SeedProof where
  key := ⟨47,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_47_0 : Obligation :=
  .clustered 10 3 ⟨⟨47,0,2,2,1,0,0⟩, ⟨900,987⟩, ⟨3,7⟩, ⟨129,329⟩, ⟨5,1⟩⟩

private theorem task_47_0_sound : task_47_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_47_1 : SeedProof where
  key := ⟨47,0,2,2,1,0,0⟩
  tasks := [task_47_0]
  plan := by decide +kernel
  sound := (allSound_cons task_47_0_sound allSound_nil)

private def task_47_1 : Obligation :=
  .clustered 10 3 ⟨⟨47,0,2,3,1,0,0⟩, ⟨900,987⟩, ⟨1,3⟩, ⟨301,987⟩, ⟨10,1⟩⟩

private theorem task_47_1_sound : task_47_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_47_2 : Obligation :=
  .clustered 10 3 ⟨⟨47,0,2,3,1,0,0⟩, ⟨900,987⟩, ⟨7,9⟩, ⟨101,141⟩, ⟨10,1⟩⟩

private theorem task_47_2_sound : task_47_2.Sound :=
  Obligation.sound (by decide +kernel)

private def task_47_3 : Obligation :=
  .clustered 10 3 ⟨⟨47,0,2,3,1,0,0⟩, ⟨987,1000⟩, ⟨3,7⟩, ⟨142,334⟩, ⟨5,1⟩⟩

private theorem task_47_3_sound : task_47_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_47_2 : SeedProof where
  key := ⟨47,0,2,3,1,0,0⟩
  tasks := [task_47_1, task_47_2, task_47_3]
  plan := by decide +kernel
  sound := (allSound_cons task_47_1_sound (allSound_cons task_47_2_sound (allSound_cons task_47_3_sound allSound_nil)))

def seed_47_3 : SeedProof where
  key := ⟨47,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_47_4 : SeedProof where
  key := ⟨47,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

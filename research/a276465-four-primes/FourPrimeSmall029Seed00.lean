import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_29_0 : Obligation :=
  .clustered 10 3 ⟨⟨29,0,2,1,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,3⟩⟩

private theorem task_29_0_sound : task_29_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_0 : SeedProof where
  key := ⟨29,0,2,1,1,0,0⟩
  tasks := [task_29_0]
  plan := by decide +kernel
  sound := (allSound_cons task_29_0_sound allSound_nil)

def seed_29_1 : SeedProof where
  key := ⟨29,0,2,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_2 : SeedProof where
  key := ⟨29,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_29_1 : Obligation :=
  .concrete 10 3 ⟨⟨29,31,2,2,2,1,0⟩, ⟨900,930⟩⟩

private theorem task_29_1_sound : task_29_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_29_2 : Obligation :=
  .concrete 10 3 ⟨⟨29,31,2,2,2,2,0⟩, ⟨900,930⟩⟩

private theorem task_29_2_sound : task_29_2.Sound :=
  Obligation.sound (by decide +kernel)

private def task_29_3 : Obligation :=
  .concrete 10 3 ⟨⟨29,41,2,2,2,1,0⟩, ⟨900,1000⟩⟩

private theorem task_29_3_sound : task_29_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_3 : SeedProof where
  key := ⟨29,0,2,2,2,0,0⟩
  tasks := [task_29_1, task_29_2, task_29_3]
  plan := by decide +kernel
  sound := (allSound_cons task_29_1_sound (allSound_cons task_29_2_sound (allSound_cons task_29_3_sound allSound_nil)))

def seed_29_4 : SeedProof where
  key := ⟨29,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

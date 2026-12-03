import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_13_0 : SeedProof where
  key := ⟨13,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_13_1 : SeedProof where
  key := ⟨13,0,2,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_13_0 : Obligation :=
  .concrete 10 3 ⟨⟨13,73,2,2,1,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_0_sound : task_13_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_2 : SeedProof where
  key := ⟨13,0,2,2,1,0,0⟩
  tasks := [task_13_0]
  plan := by decide +kernel
  sound := (allSound_cons task_13_0_sound allSound_nil)

private def task_13_1 : Obligation :=
  .concrete 10 3 ⟨⟨13,23,2,2,2,1,0⟩, ⟨910,1000⟩⟩

private theorem task_13_1_sound : task_13_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_3 : SeedProof where
  key := ⟨13,0,2,2,2,0,0⟩
  tasks := [task_13_1]
  plan := by decide +kernel
  sound := (allSound_cons task_13_1_sound allSound_nil)

private def task_13_2 : Obligation :=
  .concrete 10 3 ⟨⟨13,43,2,3,1,1,0⟩, ⟨903,910⟩⟩

private theorem task_13_2_sound : task_13_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_4 : SeedProof where
  key := ⟨13,0,2,3,1,0,0⟩
  tasks := [task_13_2]
  plan := by decide +kernel
  sound := (allSound_cons task_13_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

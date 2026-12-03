import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_13_3 : Obligation :=
  .concrete 10 3 ⟨⟨13,83,2,3,2,1,0⟩, ⟨900,910⟩⟩

private theorem task_13_3_sound : task_13_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_5 : SeedProof where
  key := ⟨13,0,2,3,2,0,0⟩
  tasks := [task_13_3]
  plan := by decide +kernel
  sound := (allSound_cons task_13_3_sound allSound_nil)

def seed_13_6 : SeedProof where
  key := ⟨13,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_13_7 : SeedProof where
  key := ⟨13,0,3,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_13_4 : Obligation :=
  .concrete 10 3 ⟨⟨13,97,3,2,1,1,0⟩, ⟨970,1000⟩⟩

private theorem task_13_4_sound : task_13_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_8 : SeedProof where
  key := ⟨13,0,3,2,1,0,0⟩
  tasks := [task_13_4]
  plan := by decide +kernel
  sound := (allSound_cons task_13_4_sound allSound_nil)

private def task_13_5 : Obligation :=
  .concrete 10 3 ⟨⟨13,37,3,2,2,1,0⟩, ⟨910,999⟩⟩

private theorem task_13_5_sound : task_13_5.Sound :=
  Obligation.sound (by decide +kernel)

private def task_13_6 : Obligation :=
  .concrete 10 3 ⟨⟨13,67,3,2,2,1,0⟩, ⟨910,1000⟩⟩

private theorem task_13_6_sound : task_13_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_13_9 : SeedProof where
  key := ⟨13,0,3,2,2,0,0⟩
  tasks := [task_13_5, task_13_6]
  plan := by decide +kernel
  sound := (allSound_cons task_13_5_sound (allSound_cons task_13_6_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

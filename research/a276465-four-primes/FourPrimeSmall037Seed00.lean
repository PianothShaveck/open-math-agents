import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_37_0 : Obligation :=
  .concrete 10 3 ⟨⟨37,59,2,1,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_37_0_sound : task_37_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_37_0 : SeedProof where
  key := ⟨37,0,2,1,1,0,0⟩
  tasks := [task_37_0]
  plan := by decide +kernel
  sound := (allSound_cons task_37_0_sound allSound_nil)

private def task_37_1 : Obligation :=
  .clustered 10 3 ⟨⟨37,0,2,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,3⟩⟩

private theorem task_37_1_sound : task_37_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_37_1 : SeedProof where
  key := ⟨37,0,2,2,1,0,0⟩
  tasks := [task_37_1]
  plan := by decide +kernel
  sound := (allSound_cons task_37_1_sound allSound_nil)

private def task_37_2 : Obligation :=
  .clustered 10 3 ⟨⟨37,0,2,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,9⟩⟩

private theorem task_37_2_sound : task_37_2.Sound :=
  Obligation.sound (by decide +kernel)

private def task_37_3 : Obligation :=
  .clustered 10 3 ⟨⟨37,0,2,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,9⟩⟩

private theorem task_37_3_sound : task_37_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_37_2 : SeedProof where
  key := ⟨37,0,2,3,1,0,0⟩
  tasks := [task_37_2, task_37_3]
  plan := by decide +kernel
  sound := (allSound_cons task_37_2_sound (allSound_cons task_37_3_sound allSound_nil))

def seed_37_3 : SeedProof where
  key := ⟨37,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_37_4 : Obligation :=
  .concrete 10 3 ⟨⟨37,43,3,2,1,1,0⟩, ⟨903,999⟩⟩

private theorem task_37_4_sound : task_37_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_37_4 : SeedProof where
  key := ⟨37,0,3,2,1,0,0⟩
  tasks := [task_37_4]
  plan := by decide +kernel
  sound := (allSound_cons task_37_4_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

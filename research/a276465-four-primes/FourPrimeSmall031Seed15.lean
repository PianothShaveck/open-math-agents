import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_31_5 : Obligation :=
  .concrete 10 3 ⟨⟨31,61,4,2,2,1,0⟩, ⟨961,1000⟩⟩

private theorem task_31_5_sound : task_31_5.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_15 : SeedProof where
  key := ⟨31,0,4,2,2,0,0⟩
  tasks := [task_31_5]
  plan := by decide +kernel
  sound := (allSound_cons task_31_5_sound allSound_nil)

def seed_31_16 : SeedProof where
  key := ⟨31,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_31_6 : Obligation :=
  .concrete 10 3 ⟨⟨31,41,4,3,2,1,0⟩, ⟨961,1000⟩⟩

private theorem task_31_6_sound : task_31_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_17 : SeedProof where
  key := ⟨31,0,4,3,2,0,0⟩
  tasks := [task_31_6]
  plan := by decide +kernel
  sound := (allSound_cons task_31_6_sound allSound_nil)

private def task_31_7 : Obligation :=
  .concrete 10 3 ⟨⟨31,53,5,1,1,1,0⟩, ⟨900,930⟩⟩

private theorem task_31_7_sound : task_31_7.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_8 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,5,1,1,0,0⟩, ⟨930,1000⟩, ⟨3,7⟩, ⟨133,334⟩, ⟨5,3⟩⟩

private theorem task_31_8_sound : task_31_8.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_18 : SeedProof where
  key := ⟨31,0,5,1,1,0,0⟩
  tasks := [task_31_7, task_31_8]
  plan := by decide +kernel
  sound := (allSound_cons task_31_7_sound (allSound_cons task_31_8_sound allSound_nil))

private def task_31_9 : Obligation :=
  .concrete 10 3 ⟨⟨31,53,5,1,2,1,0⟩, ⟨900,930⟩⟩

private theorem task_31_9_sound : task_31_9.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_10 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,5,1,2,0,0⟩, ⟨930,961⟩, ⟨3,7⟩, ⟨133,321⟩, ⟨5,3⟩⟩

private theorem task_31_10_sound : task_31_10.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_19 : SeedProof where
  key := ⟨31,0,5,1,2,0,0⟩
  tasks := [task_31_9, task_31_10]
  plan := by decide +kernel
  sound := (allSound_cons task_31_9_sound (allSound_cons task_31_10_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

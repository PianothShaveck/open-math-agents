import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_31_10 : SeedProof where
  key := ⟨31,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_31_11 : SeedProof where
  key := ⟨31,0,3,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_31_0 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,4,1,1,0,0⟩, ⟨930,1000⟩, ⟨1,3⟩, ⟨311,1000⟩, ⟨10,7⟩⟩

private theorem task_31_0_sound : task_31_0.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_1 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,4,1,1,0,0⟩, ⟨930,1000⟩, ⟨7,9⟩, ⟨104,143⟩, ⟨10,7⟩⟩

private theorem task_31_1_sound : task_31_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_12 : SeedProof where
  key := ⟨31,0,4,1,1,0,0⟩
  tasks := [task_31_0, task_31_1]
  plan := by decide +kernel
  sound := (allSound_cons task_31_0_sound (allSound_cons task_31_1_sound allSound_nil))

private def task_31_2 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,4,1,2,0,0⟩, ⟨930,961⟩, ⟨1,3⟩, ⟨311,961⟩, ⟨10,7⟩⟩

private theorem task_31_2_sound : task_31_2.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_3 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,4,1,2,0,0⟩, ⟨930,961⟩, ⟨7,9⟩, ⟨104,138⟩, ⟨10,7⟩⟩

private theorem task_31_3_sound : task_31_3.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_4 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,4,1,2,0,0⟩, ⟨961,1000⟩, ⟨3,7⟩, ⟨138,334⟩, ⟨5,4⟩⟩

private theorem task_31_4_sound : task_31_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_13 : SeedProof where
  key := ⟨31,0,4,1,2,0,0⟩
  tasks := [task_31_2, task_31_3, task_31_4]
  plan := by decide +kernel
  sound := (allSound_cons task_31_2_sound (allSound_cons task_31_3_sound (allSound_cons task_31_4_sound allSound_nil)))

def seed_31_14 : SeedProof where
  key := ⟨31,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

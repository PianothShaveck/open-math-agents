import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_31_14 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,6,1,2,0,0⟩, ⟨930,961⟩, ⟨1,3⟩, ⟨311,961⟩, ⟨10,3⟩⟩

private theorem task_31_14_sound : task_31_14.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_15 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,6,1,2,0,0⟩, ⟨930,961⟩, ⟨7,9⟩, ⟨104,138⟩, ⟨10,3⟩⟩

private theorem task_31_15_sound : task_31_15.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_16 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,6,1,2,0,0⟩, ⟨961,1000⟩, ⟨3,7⟩, ⟨138,334⟩, ⟨5,3⟩⟩

private theorem task_31_16_sound : task_31_16.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_25 : SeedProof where
  key := ⟨31,0,6,1,2,0,0⟩
  tasks := [task_31_14, task_31_15, task_31_16]
  plan := by decide +kernel
  sound := (allSound_cons task_31_14_sound (allSound_cons task_31_15_sound (allSound_cons task_31_16_sound allSound_nil)))

def seed_31_26 : SeedProof where
  key := ⟨31,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_31_27 : SeedProof where
  key := ⟨31,0,6,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_31_28 : SeedProof where
  key := ⟨31,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_31_29 : SeedProof where
  key := ⟨31,0,6,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

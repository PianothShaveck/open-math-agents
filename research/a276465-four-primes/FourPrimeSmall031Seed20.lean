import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_31_20 : SeedProof where
  key := ⟨31,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_31_11 : Obligation :=
  .concrete 10 3 ⟨⟨31,41,5,2,2,1,0⟩, ⟨961,1000⟩⟩

private theorem task_31_11_sound : task_31_11.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_21 : SeedProof where
  key := ⟨31,0,5,2,2,0,0⟩
  tasks := [task_31_11]
  plan := by decide +kernel
  sound := (allSound_cons task_31_11_sound allSound_nil)

def seed_31_22 : SeedProof where
  key := ⟨31,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_31_23 : SeedProof where
  key := ⟨31,0,5,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_31_12 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,6,1,1,0,0⟩, ⟨930,1000⟩, ⟨1,3⟩, ⟨311,1000⟩, ⟨10,3⟩⟩

private theorem task_31_12_sound : task_31_12.Sound :=
  Obligation.sound (by decide +kernel)

private def task_31_13 : Obligation :=
  .clustered 10 3 ⟨⟨31,0,6,1,1,0,0⟩, ⟨930,1000⟩, ⟨7,9⟩, ⟨104,143⟩, ⟨10,3⟩⟩

private theorem task_31_13_sound : task_31_13.Sound :=
  Obligation.sound (by decide +kernel)

def seed_31_24 : SeedProof where
  key := ⟨31,0,6,1,1,0,0⟩
  tasks := [task_31_12, task_31_13]
  plan := by decide +kernel
  sound := (allSound_cons task_31_12_sound (allSound_cons task_31_13_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

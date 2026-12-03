import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_11_5 : Obligation :=
  .concrete 10 3 ⟨⟨11,29,2,3,2,2,0⟩, ⟨957,990⟩⟩

private theorem task_11_5_sound : task_11_5.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_5 : SeedProof where
  key := ⟨11,0,2,3,2,0,0⟩
  tasks := [task_11_5]
  plan := by decide +kernel
  sound := (allSound_cons task_11_5_sound allSound_nil)

def seed_11_6 : SeedProof where
  key := ⟨11,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_11_7 : SeedProof where
  key := ⟨11,0,3,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_6 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,2,1,0,0⟩, ⟨990,1000⟩, ⟨3,7⟩, ⟨142,334⟩, ⟨5,1⟩⟩

private theorem task_11_6_sound : task_11_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_8 : SeedProof where
  key := ⟨11,0,3,2,1,0,0⟩
  tasks := [task_11_6]
  plan := by decide +kernel
  sound := (allSound_cons task_11_6_sound allSound_nil)

private def task_11_7 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,2,2,0,0⟩, ⟨990,1000⟩, ⟨1,3⟩, ⟨331,1000⟩, ⟨10,3⟩⟩

private theorem task_11_7_sound : task_11_7.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_8 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,2,2,0,0⟩, ⟨990,1000⟩, ⟨7,9⟩, ⟨111,143⟩, ⟨10,3⟩⟩

private theorem task_11_8_sound : task_11_8.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_9 : SeedProof where
  key := ⟨11,0,3,2,2,0,0⟩
  tasks := [task_11_7, task_11_8]
  plan := by decide +kernel
  sound := (allSound_cons task_11_7_sound (allSound_cons task_11_8_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

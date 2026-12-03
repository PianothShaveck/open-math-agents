import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_11_30 : Obligation :=
  .concrete 10 3 ⟨⟨11,73,6,1,2,1,0⟩, ⟨900,990⟩⟩

private theorem task_11_30_sound : task_11_30.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_25 : SeedProof where
  key := ⟨11,0,6,1,2,0,0⟩
  tasks := [task_11_30]
  plan := by decide +kernel
  sound := (allSound_cons task_11_30_sound allSound_nil)

def seed_11_26 : SeedProof where
  key := ⟨11,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_11_27 : SeedProof where
  key := ⟨11,0,6,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_31 : Obligation :=
  .concrete 10 3 ⟨⟨11,31,6,3,1,1,0⟩, ⟨930,990⟩⟩

private theorem task_11_31_sound : task_11_31.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_32 : Obligation :=
  .concrete 10 3 ⟨⟨11,31,6,3,1,2,0⟩, ⟨930,961⟩⟩

private theorem task_11_32_sound : task_11_32.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_28 : SeedProof where
  key := ⟨11,0,6,3,1,0,0⟩
  tasks := [task_11_31, task_11_32]
  plan := by decide +kernel
  sound := (allSound_cons task_11_31_sound (allSound_cons task_11_32_sound allSound_nil))

def seed_11_29 : SeedProof where
  key := ⟨11,0,6,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

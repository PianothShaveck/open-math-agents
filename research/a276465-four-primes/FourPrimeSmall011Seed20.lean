import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_11_20 : SeedProof where
  key := ⟨11,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_28 : Obligation :=
  .concrete 10 3 ⟨⟨11,59,5,2,2,1,0⟩, ⟨990,1000⟩⟩

private theorem task_11_28_sound : task_11_28.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_21 : SeedProof where
  key := ⟨11,0,5,2,2,0,0⟩
  tasks := [task_11_28]
  plan := by decide +kernel
  sound := (allSound_cons task_11_28_sound allSound_nil)

def seed_11_22 : SeedProof where
  key := ⟨11,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_11_23 : SeedProof where
  key := ⟨11,0,5,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_29 : Obligation :=
  .concrete 10 3 ⟨⟨11,83,6,1,1,1,0⟩, ⟨913,990⟩⟩

private theorem task_11_29_sound : task_11_29.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_24 : SeedProof where
  key := ⟨11,0,6,1,1,0,0⟩
  tasks := [task_11_29]
  plan := by decide +kernel
  sound := (allSound_cons task_11_29_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

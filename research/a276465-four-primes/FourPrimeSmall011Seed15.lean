import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_11_24 : Obligation :=
  .concrete 10 3 ⟨⟨11,89,4,2,2,1,0⟩, ⟨990,1000⟩⟩

private theorem task_11_24_sound : task_11_24.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_15 : SeedProof where
  key := ⟨11,0,4,2,2,0,0⟩
  tasks := [task_11_24]
  plan := by decide +kernel
  sound := (allSound_cons task_11_24_sound allSound_nil)

def seed_11_16 : SeedProof where
  key := ⟨11,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_25 : Obligation :=
  .concrete 10 3 ⟨⟨11,59,4,3,2,1,0⟩, ⟨990,1000⟩⟩

private theorem task_11_25_sound : task_11_25.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_17 : SeedProof where
  key := ⟨11,0,4,3,2,0,0⟩
  tasks := [task_11_25]
  plan := by decide +kernel
  sound := (allSound_cons task_11_25_sound allSound_nil)

private def task_11_26 : Obligation :=
  .concrete 10 3 ⟨⟨11,73,5,1,1,1,0⟩, ⟨900,990⟩⟩

private theorem task_11_26_sound : task_11_26.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_18 : SeedProof where
  key := ⟨11,0,5,1,1,0,0⟩
  tasks := [task_11_26]
  plan := by decide +kernel
  sound := (allSound_cons task_11_26_sound allSound_nil)

private def task_11_27 : Obligation :=
  .concrete 10 3 ⟨⟨11,13,5,1,2,2,0⟩, ⟨910,990⟩⟩

private theorem task_11_27_sound : task_11_27.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_19 : SeedProof where
  key := ⟨11,0,5,1,2,0,0⟩
  tasks := [task_11_27]
  plan := by decide +kernel
  sound := (allSound_cons task_11_27_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

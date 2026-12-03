import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_19_5 : Obligation :=
  .concrete 10 3 ⟨⟨19,31,3,3,1,2,0⟩, ⟨961,1000⟩⟩

private theorem task_19_5_sound : task_19_5.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_10 : SeedProof where
  key := ⟨19,0,3,3,1,0,0⟩
  tasks := [task_19_5]
  plan := by decide +kernel
  sound := (allSound_cons task_19_5_sound allSound_nil)

private def task_19_6 : Obligation :=
  .concrete 10 3 ⟨⟨19,31,3,3,2,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_6_sound : task_19_6.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_7 : Obligation :=
  .concrete 10 3 ⟨⟨19,31,3,3,2,2,0⟩, ⟨931,961⟩⟩

private theorem task_19_7_sound : task_19_7.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_11 : SeedProof where
  key := ⟨19,0,3,3,2,0,0⟩
  tasks := [task_19_6, task_19_7]
  plan := by decide +kernel
  sound := (allSound_cons task_19_6_sound (allSound_cons task_19_7_sound allSound_nil))

def seed_19_12 : SeedProof where
  key := ⟨19,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_13 : SeedProof where
  key := ⟨19,0,4,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_14 : SeedProof where
  key := ⟨19,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

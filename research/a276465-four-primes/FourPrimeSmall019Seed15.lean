import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_19_15 : SeedProof where
  key := ⟨19,0,4,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_19_8 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,4,3,1,1,0⟩, ⟨931,1000⟩⟩

private theorem task_19_8_sound : task_19_8.Sound :=
  Obligation.sound (by decide +kernel)

private def task_19_9 : Obligation :=
  .concrete 10 3 ⟨⟨19,53,4,3,1,1,0⟩, ⟨900,931⟩⟩

private theorem task_19_9_sound : task_19_9.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_16 : SeedProof where
  key := ⟨19,0,4,3,1,0,0⟩
  tasks := [task_19_8, task_19_9]
  plan := by decide +kernel
  sound := (allSound_cons task_19_8_sound (allSound_cons task_19_9_sound allSound_nil))

private def task_19_10 : Obligation :=
  .concrete 10 3 ⟨⟨19,43,4,3,2,1,0⟩, ⟨903,931⟩⟩

private theorem task_19_10_sound : task_19_10.Sound :=
  Obligation.sound (by decide +kernel)

def seed_19_17 : SeedProof where
  key := ⟨19,0,4,3,2,0,0⟩
  tasks := [task_19_10]
  plan := by decide +kernel
  sound := (allSound_cons task_19_10_sound allSound_nil)

def seed_19_18 : SeedProof where
  key := ⟨19,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_19_19 : SeedProof where
  key := ⟨19,0,5,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

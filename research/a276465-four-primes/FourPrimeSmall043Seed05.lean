import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_43_1 : Obligation :=
  .concrete 10 3 ⟨⟨43,67,3,3,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_43_1_sound : task_43_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_43_2 : Obligation :=
  .concrete 10 3 ⟨⟨43,97,3,3,1,1,0⟩, ⟨970,1000⟩⟩

private theorem task_43_2_sound : task_43_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_43_5 : SeedProof where
  key := ⟨43,0,3,3,1,0,0⟩
  tasks := [task_43_1, task_43_2]
  plan := by decide +kernel
  sound := (allSound_cons task_43_1_sound (allSound_cons task_43_2_sound allSound_nil))

def seed_43_6 : SeedProof where
  key := ⟨43,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_7 : SeedProof where
  key := ⟨43,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_8 : SeedProof where
  key := ⟨43,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_43_9 : SeedProof where
  key := ⟨43,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

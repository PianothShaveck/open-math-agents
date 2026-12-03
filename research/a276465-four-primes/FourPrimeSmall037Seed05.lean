import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_37_5 : Obligation :=
  .concrete 10 3 ⟨⟨37,43,3,3,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_37_5_sound : task_37_5.Sound :=
  Obligation.sound (by decide +kernel)

private def task_37_6 : Obligation :=
  .concrete 10 3 ⟨⟨37,53,3,3,1,1,0⟩, ⟨999,1000⟩⟩

private theorem task_37_6_sound : task_37_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_37_5 : SeedProof where
  key := ⟨37,0,3,3,1,0,0⟩
  tasks := [task_37_5, task_37_6]
  plan := by decide +kernel
  sound := (allSound_cons task_37_5_sound (allSound_cons task_37_6_sound allSound_nil))

def seed_37_6 : SeedProof where
  key := ⟨37,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_37_7 : SeedProof where
  key := ⟨37,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_37_8 : SeedProof where
  key := ⟨37,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_37_9 : SeedProof where
  key := ⟨37,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

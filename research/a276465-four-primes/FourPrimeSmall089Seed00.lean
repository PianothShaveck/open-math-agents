import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_89_0 : Obligation :=
  .concrete 10 3 ⟨⟨89,97,2,1,1,1,0⟩, ⟨970,1000⟩⟩

private theorem task_89_0_sound : task_89_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_89_0 : SeedProof where
  key := ⟨89,0,2,1,1,0,0⟩
  tasks := [task_89_0]
  plan := by decide +kernel
  sound := (allSound_cons task_89_0_sound allSound_nil)

def seed_89_1 : SeedProof where
  key := ⟨89,0,2,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_89_2 : SeedProof where
  key := ⟨89,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_89_3 : SeedProof where
  key := ⟨89,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_89_4 : SeedProof where
  key := ⟨89,0,3,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart
import FourPrimeShard23Trace04Part005

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_23_20 : SeedProof where
  key := ⟨23,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_21 : SeedProof where
  key := ⟨23,0,5,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_23_4 : Obligation :=
  .concrete 10 3 ⟨⟨23,47,5,3,1,1,0⟩, ⟨900,987⟩⟩

private theorem task_23_4_sound : task_23_4.Sound :=
  row_23_4_5_sound

def seed_23_22 : SeedProof where
  key := ⟨23,0,5,3,1,0,0⟩
  tasks := [task_23_4]
  plan := by decide +kernel
  sound := (allSound_cons task_23_4_sound allSound_nil)

def seed_23_23 : SeedProof where
  key := ⟨23,0,5,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_23_24 : SeedProof where
  key := ⟨23,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

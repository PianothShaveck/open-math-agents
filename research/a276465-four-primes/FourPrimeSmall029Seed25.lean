import FourPrimeStart
import FourPrimeShard29Trace08Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_29_25 : SeedProof where
  key := ⟨29,0,6,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_29_8 : Obligation :=
  .concrete 10 3 ⟨⟨29,43,6,2,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_29_8_sound : task_29_8.Sound :=
  row_29_8_2_sound

def seed_29_26 : SeedProof where
  key := ⟨29,0,6,2,1,0,0⟩
  tasks := [task_29_8]
  plan := by decide +kernel
  sound := (allSound_cons task_29_8_sound allSound_nil)

def seed_29_27 : SeedProof where
  key := ⟨29,0,6,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_29_9 : Obligation :=
  .concrete 10 3 ⟨⟨29,73,6,3,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_29_9_sound : task_29_9.Sound :=
  Obligation.sound (by decide +kernel)

def seed_29_28 : SeedProof where
  key := ⟨29,0,6,3,1,0,0⟩
  tasks := [task_29_9]
  plan := by decide +kernel
  sound := (allSound_cons task_29_9_sound allSound_nil)

def seed_29_29 : SeedProof where
  key := ⟨29,0,6,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

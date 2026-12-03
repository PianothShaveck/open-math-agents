import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_89_5 : SeedProof where
  key := ⟨89,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_89_6 : SeedProof where
  key := ⟨89,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_89_1 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,4,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,1⟩⟩

private theorem task_89_1_sound : task_89_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_89_2 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,4,2,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,1⟩⟩

private theorem task_89_2_sound : task_89_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_89_7 : SeedProof where
  key := ⟨89,0,4,2,1,0,0⟩
  tasks := [task_89_1, task_89_2]
  plan := by decide +kernel
  sound := (allSound_cons task_89_1_sound (allSound_cons task_89_2_sound allSound_nil))

private def task_89_3 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,2⟩⟩

private theorem task_89_3_sound : task_89_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_89_8 : SeedProof where
  key := ⟨89,0,4,3,1,0,0⟩
  tasks := [task_89_3]
  plan := by decide +kernel
  sound := (allSound_cons task_89_3_sound allSound_nil)

def seed_89_9 : SeedProof where
  key := ⟨89,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

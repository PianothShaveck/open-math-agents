import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_11_0 : SeedProof where
  key := ⟨11,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_0 : Obligation :=
  .concrete 10 3 ⟨⟨11,61,2,1,2,1,0⟩, ⟨900,990⟩⟩

private theorem task_11_0_sound : task_11_0.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_1 : SeedProof where
  key := ⟨11,0,2,1,2,0,0⟩
  tasks := [task_11_0]
  plan := by decide +kernel
  sound := (allSound_cons task_11_0_sound allSound_nil)

private def task_11_1 : Obligation :=
  .concrete 10 3 ⟨⟨11,19,2,2,1,1,0⟩, ⟨931,990⟩⟩

private theorem task_11_1_sound : task_11_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_2 : Obligation :=
  .concrete 10 3 ⟨⟨11,19,2,2,1,2,0⟩, ⟨900,931⟩⟩

private theorem task_11_2_sound : task_11_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_2 : SeedProof where
  key := ⟨11,0,2,2,1,0,0⟩
  tasks := [task_11_1, task_11_2]
  plan := by decide +kernel
  sound := (allSound_cons task_11_1_sound (allSound_cons task_11_2_sound allSound_nil))

private def task_11_3 : Obligation :=
  .concrete 10 3 ⟨⟨11,19,2,2,2,1,0⟩, ⟨900,931⟩⟩

private theorem task_11_3_sound : task_11_3.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_4 : Obligation :=
  .concrete 10 3 ⟨⟨11,29,2,2,2,2,0⟩, ⟨900,957⟩⟩

private theorem task_11_4_sound : task_11_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_3 : SeedProof where
  key := ⟨11,0,2,2,2,0,0⟩
  tasks := [task_11_3, task_11_4]
  plan := by decide +kernel
  sound := (allSound_cons task_11_3_sound (allSound_cons task_11_4_sound allSound_nil))

def seed_11_4 : SeedProof where
  key := ⟨11,0,2,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

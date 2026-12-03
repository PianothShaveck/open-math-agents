import FourPrimeStart
import FourPrimeShard97Leaf00Part00
import FourPrimeShard97Leaf00Part01
import FourPrimeShard97Leaf00Part02
import FourPrimeShard97Leaf00Part03

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_97_0 : SeedProof where
  key := ⟨97,0,2,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_97_0 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,2,2,1,0,0⟩, ⟨970,1000⟩, ⟨1,3⟩, ⟨324,1000⟩, ⟨10,7⟩⟩

private theorem task_97_0_sound : task_97_0.Sound :=
  (Obligation.clustered_split 680
    (Obligation.clustered_split 510
    leaf_97_0_0
    leaf_97_0_1)
    (Obligation.clustered_split 850
    leaf_97_0_2
    leaf_97_0_3))

private def task_97_1 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,2,2,1,0,0⟩, ⟨970,1000⟩, ⟨7,9⟩, ⟨108,143⟩, ⟨10,7⟩⟩

private theorem task_97_1_sound : task_97_1.Sound :=
  Obligation.sound (by decide +kernel)

def seed_97_1 : SeedProof where
  key := ⟨97,0,2,2,1,0,0⟩
  tasks := [task_97_0, task_97_1]
  plan := by decide +kernel
  sound := (allSound_cons task_97_0_sound (allSound_cons task_97_1_sound allSound_nil))

private def task_97_2 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,2,3,1,0,0⟩, ⟨970,1000⟩, ⟨3,7⟩, ⟨139,334⟩, ⟨5,3⟩⟩

private theorem task_97_2_sound : task_97_2.Sound :=
  Obligation.sound (by decide +kernel)

def seed_97_2 : SeedProof where
  key := ⟨97,0,2,3,1,0,0⟩
  tasks := [task_97_2]
  plan := by decide +kernel
  sound := (allSound_cons task_97_2_sound allSound_nil)

def seed_97_3 : SeedProof where
  key := ⟨97,0,3,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_97_3 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,3,2,1,0,0⟩, ⟨900,970⟩, ⟨3,7⟩, ⟨129,324⟩, ⟨5,1⟩⟩

private theorem task_97_3_sound : task_97_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_97_4 : SeedProof where
  key := ⟨97,0,3,2,1,0,0⟩
  tasks := [task_97_3]
  plan := by decide +kernel
  sound := (allSound_cons task_97_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart
import FourPrimeShard59Leaf04Part00
import FourPrimeShard59Leaf04Part01
import FourPrimeShard59Leaf04Part02
import FourPrimeShard59Leaf04Part03
import FourPrimeShard59Leaf04Part04

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_59_5 : SeedProof where
  key := ⟨59,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_59_6 : SeedProof where
  key := ⟨59,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_59_3 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,4,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩

private theorem task_59_3_sound : task_59_3.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_7 : SeedProof where
  key := ⟨59,0,4,2,1,0,0⟩
  tasks := [task_59_3]
  plan := by decide +kernel
  sound := (allSound_cons task_59_3_sound allSound_nil)

private def task_59_4 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,1⟩⟩

private theorem task_59_4_sound : task_59_4.Sound :=
  (Obligation.clustered_split 750
    (Obligation.clustered_split 600
    (Obligation.clustered_split 450
    leaf_59_4_0
    leaf_59_4_1)
    leaf_59_4_2)
    (Obligation.clustered_split 900
    leaf_59_4_3
    leaf_59_4_4))

private def task_59_5 : Obligation :=
  .clustered 10 3 ⟨⟨59,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,1⟩⟩

private theorem task_59_5_sound : task_59_5.Sound :=
  Obligation.sound (by decide +kernel)

def seed_59_8 : SeedProof where
  key := ⟨59,0,4,3,1,0,0⟩
  tasks := [task_59_4, task_59_5]
  plan := by decide +kernel
  sound := (allSound_cons task_59_4_sound (allSound_cons task_59_5_sound allSound_nil))

def seed_59_9 : SeedProof where
  key := ⟨59,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

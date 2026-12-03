import FourPrimeStart
import FourPrimeShard97Leaf04Part00
import FourPrimeShard97Leaf04Part01
import FourPrimeShard97Leaf04Part02
import FourPrimeShard97Leaf04Part03
import FourPrimeShard97Leaf04Part04
import FourPrimeShard97Leaf04Part05
import FourPrimeShard97Leaf04Part06

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_97_4 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,3,3,1,0,0⟩, ⟨900,970⟩, ⟨1,3⟩, ⟨301,970⟩, ⟨10,1⟩⟩

private theorem task_97_4_sound : task_97_4.Sound :=
  (Obligation.clustered_split 650
    (Obligation.clustered_split 550
    (Obligation.clustered_split 460
    leaf_97_4_0
    leaf_97_4_1)
    (Obligation.clustered_split 630
    leaf_97_4_2
    leaf_97_4_3))
    (Obligation.clustered_split 850
    (Obligation.clustered_split 740
    leaf_97_4_4
    leaf_97_4_5)
    leaf_97_4_6))

private def task_97_5 : Obligation :=
  .clustered 10 3 ⟨⟨97,0,3,3,1,0,0⟩, ⟨900,970⟩, ⟨7,9⟩, ⟨101,139⟩, ⟨10,1⟩⟩

private theorem task_97_5_sound : task_97_5.Sound :=
  Obligation.sound (by decide +kernel)

def seed_97_5 : SeedProof where
  key := ⟨97,0,3,3,1,0,0⟩
  tasks := [task_97_4, task_97_5]
  plan := by decide +kernel
  sound := (allSound_cons task_97_4_sound (allSound_cons task_97_5_sound allSound_nil))

def seed_97_6 : SeedProof where
  key := ⟨97,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_97_7 : SeedProof where
  key := ⟨97,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_97_8 : SeedProof where
  key := ⟨97,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_97_9 : SeedProof where
  key := ⟨97,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

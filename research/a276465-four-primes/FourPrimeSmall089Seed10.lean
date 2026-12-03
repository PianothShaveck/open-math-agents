import FourPrimeStart
import FourPrimeShard89Leaf07Part00
import FourPrimeShard89Leaf07Part01
import FourPrimeShard89Leaf07Part02
import FourPrimeShard89Leaf07Part03
import FourPrimeShard89Leaf07Part04
import FourPrimeShard89Leaf07Part05
import FourPrimeShard89Leaf07Part06
import FourPrimeShard89Leaf07Part07
import FourPrimeShard89Leaf07Part08
import FourPrimeShard89Leaf07Part09

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_89_4 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,5,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,2⟩⟩

private theorem task_89_4_sound : task_89_4.Sound :=
  Obligation.sound (by decide +kernel)

def seed_89_10 : SeedProof where
  key := ⟨89,0,5,2,1,0,0⟩
  tasks := [task_89_4]
  plan := by decide +kernel
  sound := (allSound_cons task_89_4_sound allSound_nil)

private def task_89_5 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,5,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩

private theorem task_89_5_sound : task_89_5.Sound :=
  Obligation.sound (by decide +kernel)

private def task_89_6 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,5,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,3⟩⟩

private theorem task_89_6_sound : task_89_6.Sound :=
  Obligation.sound (by decide +kernel)

def seed_89_11 : SeedProof where
  key := ⟨89,0,5,3,1,0,0⟩
  tasks := [task_89_5, task_89_6]
  plan := by decide +kernel
  sound := (allSound_cons task_89_5_sound (allSound_cons task_89_6_sound allSound_nil))

def seed_89_12 : SeedProof where
  key := ⟨89,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_89_13 : SeedProof where
  key := ⟨89,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_89_7 : Obligation :=
  .clustered 10 3 ⟨⟨89,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩

private theorem task_89_7_sound : task_89_7.Sound :=
  (Obligation.clustered_split 220
    (Obligation.clustered_split 200
    (Obligation.clustered_split 190
    (Obligation.clustered_split 160
    leaf_89_7_0
    leaf_89_7_1)
    leaf_89_7_2)
    (Obligation.clustered_split 210
    leaf_89_7_3
    leaf_89_7_4))
    (Obligation.clustered_split 310
    (Obligation.clustered_split 280
    (Obligation.clustered_split 250
    leaf_89_7_5
    leaf_89_7_6)
    leaf_89_7_7)
    (Obligation.clustered_split 320
    leaf_89_7_8
    leaf_89_7_9)))

def seed_89_14 : SeedProof where
  key := ⟨89,0,6,3,1,0,0⟩
  tasks := [task_89_7]
  plan := by decide +kernel
  sound := (allSound_cons task_89_7_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart
import FourPrimeShard79Leaf12Part00
import FourPrimeShard79Leaf12Part01
import FourPrimeShard79Leaf12Part02
import FourPrimeShard79Leaf12Part03
import FourPrimeShard79Leaf16Part00
import FourPrimeShard79Leaf16Part01
import FourPrimeShard79Leaf16Part02
import FourPrimeShard79Leaf16Part03
import FourPrimeShard79Leaf16Part04
import FourPrimeShard79Leaf16Part05
import FourPrimeShard79Leaf16Part06
import FourPrimeShard79Leaf16Part07
import FourPrimeShard79Leaf16Part08
import FourPrimeShard79Leaf16Part09
import FourPrimeShard79Leaf16Part10
import FourPrimeShard79Leaf16Part11
import FourPrimeShard79Leaf16Part12
import FourPrimeShard79Leaf16Part13
import FourPrimeShard79Leaf16Part14

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_79_12 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,5,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,7⟩⟩

private theorem task_79_12_sound : task_79_12.Sound :=
  (Obligation.clustered_split 650
    (Obligation.clustered_split 475
    leaf_79_12_0
    leaf_79_12_1)
    (Obligation.clustered_split 825
    leaf_79_12_2
    leaf_79_12_3))

private def task_79_13 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,5,2,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,7⟩⟩

private theorem task_79_13_sound : task_79_13.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_10 : SeedProof where
  key := ⟨79,0,5,2,1,0,0⟩
  tasks := [task_79_12, task_79_13]
  plan := by decide +kernel
  sound := (allSound_cons task_79_12_sound (allSound_cons task_79_13_sound allSound_nil))

private def task_79_14 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,5,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,3⟩⟩

private theorem task_79_14_sound : task_79_14.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_11 : SeedProof where
  key := ⟨79,0,5,3,1,0,0⟩
  tasks := [task_79_14]
  plan := by decide +kernel
  sound := (allSound_cons task_79_14_sound allSound_nil)

def seed_79_12 : SeedProof where
  key := ⟨79,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_79_15 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,6,2,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,2⟩⟩

private theorem task_79_15_sound : task_79_15.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_13 : SeedProof where
  key := ⟨79,0,6,2,1,0,0⟩
  tasks := [task_79_15]
  plan := by decide +kernel
  sound := (allSound_cons task_79_15_sound allSound_nil)

private def task_79_16 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩

private theorem task_79_16_sound : task_79_16.Sound :=
  (Obligation.clustered_split 610
    (Obligation.clustered_split 440
    (Obligation.clustered_split 375
    (Obligation.clustered_split 317
    leaf_79_16_0
    leaf_79_16_1)
    (Obligation.clustered_split 429
    leaf_79_16_2
    leaf_79_16_3))
    (Obligation.clustered_split 520
    (Obligation.clustered_split 475
    leaf_79_16_4
    leaf_79_16_5)
    (Obligation.clustered_split 570
    leaf_79_16_6
    leaf_79_16_7)))
    (Obligation.clustered_split 825
    (Obligation.clustered_split 710
    (Obligation.clustered_split 650
    leaf_79_16_8
    leaf_79_16_9)
    (Obligation.clustered_split 770
    leaf_79_16_10
    leaf_79_16_11))
    (Obligation.clustered_split 945
    (Obligation.clustered_split 885
    leaf_79_16_12
    leaf_79_16_13)
    leaf_79_16_14)))

private def task_79_17 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,3⟩⟩

private theorem task_79_17_sound : task_79_17.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_14 : SeedProof where
  key := ⟨79,0,6,3,1,0,0⟩
  tasks := [task_79_16, task_79_17]
  plan := by decide +kernel
  sound := (allSound_cons task_79_16_sound (allSound_cons task_79_17_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

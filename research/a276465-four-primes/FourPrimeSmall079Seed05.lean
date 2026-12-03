import FourPrimeStart
import FourPrimeShard79Leaf09Part00
import FourPrimeShard79Leaf09Part01
import FourPrimeShard79Leaf09Part02
import FourPrimeShard79Leaf09Part03

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_79_5 : SeedProof where
  key := ⟨79,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_79_6 : SeedProof where
  key := ⟨79,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_79_1 : Obligation :=
  .clustered 9 4 ⟨⟨79,0,4,2,1,0,0⟩, ⟨9000,10000⟩, ⟨1,3⟩, ⟨3001,10000⟩, ⟨10,1⟩⟩

private theorem task_79_1_sound : task_79_1.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_2 : Obligation :=
  .clustered 9 4 ⟨⟨79,0,4,2,1,0,0⟩, ⟨9000,10000⟩, ⟨7,9⟩, ⟨1001,1429⟩, ⟨10,1⟩⟩

private theorem task_79_2_sound : task_79_2.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_3 : Obligation :=
  .clustered 8 5 ⟨⟨79,0,4,2,2,0,0⟩, ⟨90000,100000⟩, ⟨3,7⟩, ⟨12858,33334⟩, ⟨5,4⟩⟩

private theorem task_79_3_sound : task_79_3.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_4 : Obligation :=
  .clustered 9 4 ⟨⟨79,0,4,2,2,0,0⟩, ⟨9000,10000⟩, ⟨0,1⟩, ⟨9001,10000⟩, ⟨1,0⟩⟩

private theorem task_79_4_sound : task_79_4.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_5 : Obligation :=
  .clustered 9 4 ⟨⟨79,0,4,2,2,0,0⟩, ⟨9000,10000⟩, ⟨9,10⟩, ⟨1000,1112⟩, ⟨1,0⟩⟩

private theorem task_79_5_sound : task_79_5.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_6 : Obligation :=
  .concrete 10 3 ⟨⟨79,97,4,2,1,1,0⟩, ⟨900,970⟩⟩

private theorem task_79_6_sound : task_79_6.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_7 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,4,2,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

private theorem task_79_7_sound : task_79_7.Sound :=
  Obligation.sound (by decide +kernel)

private def task_79_8 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,4,2,1,0,0⟩, ⟨900,1000⟩, ⟨9,10⟩, ⟨100,112⟩, ⟨1,0⟩⟩

private theorem task_79_8_sound : task_79_8.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_7 : SeedProof where
  key := ⟨79,0,4,2,1,0,0⟩
  tasks := [task_79_1, task_79_2, task_79_3, task_79_4, task_79_5, task_79_6, task_79_7, task_79_8]
  plan := by decide +kernel
  sound := (allSound_cons task_79_1_sound (allSound_cons task_79_2_sound (allSound_cons task_79_3_sound (allSound_cons task_79_4_sound (allSound_cons task_79_5_sound (allSound_cons task_79_6_sound (allSound_cons task_79_7_sound (allSound_cons task_79_8_sound allSound_nil))))))))

private def task_79_9 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,7⟩⟩

private theorem task_79_9_sound : task_79_9.Sound :=
  (Obligation.clustered_split 650
    (Obligation.clustered_split 475
    leaf_79_9_0
    leaf_79_9_1)
    (Obligation.clustered_split 825
    leaf_79_9_2
    leaf_79_9_3))

private def task_79_10 : Obligation :=
  .clustered 10 3 ⟨⟨79,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨7,9⟩, ⟨101,143⟩, ⟨10,7⟩⟩

private theorem task_79_10_sound : task_79_10.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_8 : SeedProof where
  key := ⟨79,0,4,3,1,0,0⟩
  tasks := [task_79_9, task_79_10]
  plan := by decide +kernel
  sound := (allSound_cons task_79_9_sound (allSound_cons task_79_10_sound allSound_nil))

private def task_79_11 : Obligation :=
  .concrete 10 3 ⟨⟨79,89,5,1,1,1,0⟩, ⟨900,1000⟩⟩

private theorem task_79_11_sound : task_79_11.Sound :=
  Obligation.sound (by decide +kernel)

def seed_79_9 : SeedProof where
  key := ⟨79,0,5,1,1,0,0⟩
  tasks := [task_79_11]
  plan := by decide +kernel
  sound := (allSound_cons task_79_11_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

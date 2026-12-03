import FourPrimeStart
import FourPrimeShard11Leaf14Part00
import FourPrimeShard11Leaf14Part01
import FourPrimeShard11Leaf14Part02
import FourPrimeShard11Leaf14Part03

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private def task_11_9 : Obligation :=
  .concrete 10 3 ⟨⟨11,79,3,3,1,1,0⟩, ⟨900,990⟩⟩

private theorem task_11_9_sound : task_11_9.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_10 : Obligation :=
  .concrete 10 3 ⟨⟨11,89,3,3,1,1,0⟩, ⟨900,979⟩⟩

private theorem task_11_10_sound : task_11_10.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_11 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,3,1,0,0⟩, ⟨990,1000⟩, ⟨1,3⟩, ⟨331,1000⟩, ⟨10,1⟩⟩

private theorem task_11_11_sound : task_11_11.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_12 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,3,1,0,0⟩, ⟨990,1000⟩, ⟨7,9⟩, ⟨111,143⟩, ⟨10,1⟩⟩

private theorem task_11_12_sound : task_11_12.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_10 : SeedProof where
  key := ⟨11,0,3,3,1,0,0⟩
  tasks := [task_11_9, task_11_10, task_11_11, task_11_12]
  plan := by decide +kernel
  sound := (allSound_cons task_11_9_sound (allSound_cons task_11_10_sound (allSound_cons task_11_11_sound (allSound_cons task_11_12_sound allSound_nil))))

private def task_11_13 : Obligation :=
  .clustered 9 4 ⟨⟨11,0,3,3,3,0,0⟩, ⟨9900,10000⟩, ⟨3,7⟩, ⟨1415,3334⟩, ⟨5,2⟩⟩

private theorem task_11_13_sound : task_11_13.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_14 : Obligation :=
  .clustered 9 4 ⟨⟨11,0,3,4,2,0,0⟩, ⟨9900,10000⟩, ⟨1,3⟩, ⟨3301,10000⟩, ⟨10,3⟩⟩

private theorem task_11_14_sound : task_11_14.Sound :=
  (Obligation.clustered_split 7000
    (Obligation.clustered_split 5000
    leaf_11_14_0
    leaf_11_14_1)
    (Obligation.clustered_split 8500
    leaf_11_14_2
    leaf_11_14_3))

private def task_11_15 : Obligation :=
  .clustered 9 4 ⟨⟨11,0,3,4,2,0,0⟩, ⟨9900,10000⟩, ⟨7,9⟩, ⟨1101,1429⟩, ⟨10,3⟩⟩

private theorem task_11_15_sound : task_11_15.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_16 : Obligation :=
  .clustered 9 4 ⟨⟨11,0,3,4,3,0,0⟩, ⟨9900,10000⟩, ⟨3,7⟩, ⟨1415,3334⟩, ⟨5,3⟩⟩

private theorem task_11_16_sound : task_11_16.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_17 : Obligation :=
  .concrete 10 3 ⟨⟨11,89,3,3,2,1,0⟩, ⟨979,990⟩⟩

private theorem task_11_17_sound : task_11_17.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_18 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,3,2,0,0⟩, ⟨990,1000⟩, ⟨0,1⟩, ⟨991,1000⟩, ⟨1,0⟩⟩

private theorem task_11_18_sound : task_11_18.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_19 : Obligation :=
  .clustered 10 3 ⟨⟨11,0,3,3,2,0,0⟩, ⟨990,1000⟩, ⟨9,10⟩, ⟨100,112⟩, ⟨1,0⟩⟩

private theorem task_11_19_sound : task_11_19.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_11 : SeedProof where
  key := ⟨11,0,3,3,2,0,0⟩
  tasks := [task_11_13, task_11_14, task_11_15, task_11_16, task_11_17, task_11_18, task_11_19]
  plan := by decide +kernel
  sound := (allSound_cons task_11_13_sound (allSound_cons task_11_14_sound (allSound_cons task_11_15_sound (allSound_cons task_11_16_sound (allSound_cons task_11_17_sound (allSound_cons task_11_18_sound (allSound_cons task_11_19_sound allSound_nil)))))))

private def task_11_20 : Obligation :=
  .concrete 10 3 ⟨⟨11,13,4,1,1,1,0⟩, ⟨910,990⟩⟩

private theorem task_11_20_sound : task_11_20.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_21 : Obligation :=
  .concrete 10 3 ⟨⟨11,31,4,1,1,1,0⟩, ⟨990,1000⟩⟩

private theorem task_11_21_sound : task_11_21.Sound :=
  Obligation.sound (by decide +kernel)

private def task_11_22 : Obligation :=
  .concrete 10 3 ⟨⟨11,43,4,1,1,1,0⟩, ⟨900,903⟩⟩

private theorem task_11_22_sound : task_11_22.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_12 : SeedProof where
  key := ⟨11,0,4,1,1,0,0⟩
  tasks := [task_11_20, task_11_21, task_11_22]
  plan := by decide +kernel
  sound := (allSound_cons task_11_20_sound (allSound_cons task_11_21_sound (allSound_cons task_11_22_sound allSound_nil)))

def seed_11_13 : SeedProof where
  key := ⟨11,0,4,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

private def task_11_23 : Obligation :=
  .concrete 10 3 ⟨⟨11,79,4,2,1,1,0⟩, ⟨990,1000⟩⟩

private theorem task_11_23_sound : task_11_23.Sound :=
  Obligation.sound (by decide +kernel)

def seed_11_14 : SeedProof where
  key := ⟨11,0,4,2,1,0,0⟩
  tasks := [task_11_23]
  plan := by decide +kernel
  sound := (allSound_cons task_11_23_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

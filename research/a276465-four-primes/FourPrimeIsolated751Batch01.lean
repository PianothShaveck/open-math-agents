import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_751_2 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,9⟩⟩

theorem task_751_2_sound : task_751_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_751_3 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,1⟩⟩

theorem task_751_3_sound : task_751_3.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_4_0 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).below 25770).below 20500).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_4_1 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).below 25770).below 20500).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

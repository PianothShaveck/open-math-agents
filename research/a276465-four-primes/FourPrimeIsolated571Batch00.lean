import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_571_0 : Obligation :=
  .clustered 10 3 ⟨⟨571,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨572,1000⟩, ⟨10,3⟩⟩

theorem task_571_0_sound : task_571_0.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_1_0 :
    (Obligation.clustered 8 5 ((((⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩ : Cluster).below 24500).below 20500).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_1_1 :
    (Obligation.clustered 8 5 ((((⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩ : Cluster).below 24500).below 20500).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_1_2 :
    (Obligation.clustered 8 5 (((⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩ : Cluster).below 24500).from 20500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

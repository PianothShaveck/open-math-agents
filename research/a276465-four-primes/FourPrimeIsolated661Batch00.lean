import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_661_0 : Obligation :=
  .clustered 10 3 ⟨⟨661,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨662,1000⟩, ⟨10,3⟩⟩

theorem task_661_0_sound : task_661_0.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_1_0 :
    (Obligation.clustered 8 5 ((((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).below 60000).below 50000).below 40000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_1_1 :
    (Obligation.clustered 8 5 ((((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).below 60000).below 50000).from 40000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_1_2 :
    (Obligation.clustered 8 5 (((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).below 60000).from 50000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

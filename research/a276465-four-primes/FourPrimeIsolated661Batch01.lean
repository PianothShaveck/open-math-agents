import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_661_1_3 :
    (Obligation.clustered 8 5 ((((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).from 60000).below 80000).below 70000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_1_4 :
    (Obligation.clustered 8 5 ((((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).from 60000).below 80000).from 70000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_1_5 :
    (Obligation.clustered 8 5 (((⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨1,3⟩, ⟨30001,92610⟩, ⟨10,3⟩⟩ : Cluster).from 60000).from 80000)).Sound :=
  Obligation.sound (by decide +kernel)

def task_661_2 : Obligation :=
  .clustered 8 5 ⟨⟨661,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨7,9⟩, ⟨10001,13230⟩, ⟨10,3⟩⟩

theorem task_661_2_sound : task_661_2.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

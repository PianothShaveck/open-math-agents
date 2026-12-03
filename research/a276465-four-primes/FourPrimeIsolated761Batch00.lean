import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_761_0 : Obligation :=
  .clustered 10 3 ⟨⟨761,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨762,1000⟩, ⟨10,3⟩⟩

theorem task_761_0_sound : task_761_0.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_1_0 :
    (Obligation.clustered 8 5 ((((⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩ : Cluster).below 23500).below 20000).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_1_1 :
    (Obligation.clustered 8 5 ((((⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩ : Cluster).below 23500).below 20000).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_1_2 :
    (Obligation.clustered 8 5 (((⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩ : Cluster).below 23500).from 20000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

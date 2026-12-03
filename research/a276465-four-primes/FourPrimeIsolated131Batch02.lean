import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_131_5 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,3,1,0,0⟩, ⟨9170,9261⟩, ⟨3,7⟩, ⟨1311,3087⟩, ⟨5,3⟩⟩

theorem task_131_5_sound : task_131_5.Sound :=
  Obligation.sound (by decide +kernel)

def task_131_6 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,4,1,0,0⟩, ⟨9170,9261⟩, ⟨3,7⟩, ⟨1311,3087⟩, ⟨5,1⟩⟩

theorem task_131_6_sound : task_131_6.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_7_0 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 6500).below 4800)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_7_1 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 6500).from 4800)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

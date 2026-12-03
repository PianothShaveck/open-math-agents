import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_131_0_0 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨1,3⟩, ⟨3001,9170⟩, ⟨10,1⟩⟩ : Cluster).below 6000).below 4500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_0_1 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨1,3⟩, ⟨3001,9170⟩, ⟨10,1⟩⟩ : Cluster).below 6000).from 4500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_0_2 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨1,3⟩, ⟨3001,9170⟩, ⟨10,1⟩⟩ : Cluster).from 6000).below 7500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_0_3 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨1,3⟩, ⟨3001,9170⟩, ⟨10,1⟩⟩ : Cluster).from 6000).from 7500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

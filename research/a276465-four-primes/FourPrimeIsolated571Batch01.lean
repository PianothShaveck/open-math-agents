import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_571_1_3 :
    (Obligation.clustered 8 5 (((⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩ : Cluster).from 24500).below 28500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_1_4 :
    (Obligation.clustered 8 5 (((⟨⟨571,0,3,3,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,3⟩⟩ : Cluster).from 24500).from 28500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_2_0 :
    (Obligation.clustered 9 4 (((⟨⟨571,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).below 7200).below 5100)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_2_1 :
    (Obligation.clustered 9 4 (((⟨⟨571,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).below 7200).from 5100)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

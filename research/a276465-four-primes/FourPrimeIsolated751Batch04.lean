import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_751_5_3 :
    (Obligation.clustered 8 5 (((⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩ : Cluster).from 24500).below 28500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_5_4 :
    (Obligation.clustered 8 5 (((⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩ : Cluster).from 24500).from 28500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_6_0 :
    (Obligation.clustered 9 4 (((⟨⟨751,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).below 7400).below 5200)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_6_1 :
    (Obligation.clustered 9 4 (((⟨⟨751,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).below 7400).from 5200)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

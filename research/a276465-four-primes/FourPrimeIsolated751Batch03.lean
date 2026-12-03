import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_751_4_6 :
    (Obligation.clustered 8 5 (((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).from 25770).from 29000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_5_0 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩ : Cluster).below 24500).below 20500).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_5_1 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩ : Cluster).below 24500).below 20500).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_5_2 :
    (Obligation.clustered 8 5 (((⟨⟨751,0,3,5,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,2⟩⟩ : Cluster).below 24500).from 20500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

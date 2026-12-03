import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_751_4_2 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).below 25770).from 20500).below 24500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_4_3 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).below 25770).from 20500).from 24500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_4_4 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).from 25770).below 29000).below 25800)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_751_4_5 :
    (Obligation.clustered 8 5 ((((⟨⟨751,0,3,4,1,0,0⟩, ⟨92610,100000⟩, ⟨3,7⟩, ⟨13231,33334⟩, ⟨5,1⟩⟩ : Cluster).from 25770).below 29000).from 25800)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

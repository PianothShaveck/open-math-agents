import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_311_4_0 :
    (Obligation.clustered 8 5 ((((⟨⟨311,0,3,3,1,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).below 23500).below 20000).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_311_4_1 :
    (Obligation.clustered 8 5 ((((⟨⟨311,0,3,3,1,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).below 23500).below 20000).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_311_4_2 :
    (Obligation.clustered 8 5 (((⟨⟨311,0,3,3,1,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).below 23500).from 20000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_311_4_3 :
    (Obligation.clustered 8 5 (((⟨⟨311,0,3,3,1,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).from 23500).below 27000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

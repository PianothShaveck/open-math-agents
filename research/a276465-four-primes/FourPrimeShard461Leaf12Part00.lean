import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_461_12_0 :
    (Obligation.clustered 8 5 ((((⟨⟨461,0,3,5,1,0,0⟩, ⟨96810,100000⟩, ⟨3,7⟩, ⟨13831,33334⟩, ⟨5,3⟩⟩ : Cluster).below 23500).below 18500).below 16000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

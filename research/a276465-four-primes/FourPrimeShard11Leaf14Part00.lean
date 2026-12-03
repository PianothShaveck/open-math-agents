import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_11_14_0 :
    (Obligation.clustered 9 4 (((⟨⟨11,0,3,4,2,0,0⟩, ⟨9900,10000⟩, ⟨1,3⟩, ⟨3301,10000⟩, ⟨10,3⟩⟩ : Cluster).below 7000).below 5000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

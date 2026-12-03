import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_97_0_0 :
    (Obligation.clustered 10 3 (((⟨⟨97,0,2,2,1,0,0⟩, ⟨970,1000⟩, ⟨1,3⟩, ⟨324,1000⟩, ⟨10,7⟩⟩ : Cluster).below 680).below 510)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

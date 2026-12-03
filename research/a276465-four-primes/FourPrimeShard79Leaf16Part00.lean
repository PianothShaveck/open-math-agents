import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_79_16_0 :
    (Obligation.clustered 10 3 (((((⟨⟨79,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩ : Cluster).below 610).below 440).below 375).below 317)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

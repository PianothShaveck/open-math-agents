import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_59_4_2 :
    (Obligation.clustered 10 3 (((⟨⟨59,0,4,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,1⟩⟩ : Cluster).below 750).from 600)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

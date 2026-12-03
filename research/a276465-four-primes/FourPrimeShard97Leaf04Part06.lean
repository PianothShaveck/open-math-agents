import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_97_4_6 :
    (Obligation.clustered 10 3 (((⟨⟨97,0,3,3,1,0,0⟩, ⟨900,970⟩, ⟨1,3⟩, ⟨301,970⟩, ⟨10,1⟩⟩ : Cluster).from 650).from 850)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_89_7_9 :
    (Obligation.clustered 10 3 ((((⟨⟨89,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩ : Cluster).from 220).from 310).from 320)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeClusterStep
import FourPrimeShard89Trace07M310Part010

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_89_7_8 :
    (Obligation.clustered 10 3 ((((⟨⟨89,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩ : Cluster).from 220).from 310).below 320)).Sound :=
  Obligation.clustered_materialized (next := [row_89_07M310_10])
    (by decide +kernel) (allSound_cons row_89_07M310_10_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

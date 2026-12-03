import FourPrimeClusterStep
import FourPrimeShard89Trace07M210Part015

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_89_7_4 :
    (Obligation.clustered 10 3 ((((⟨⟨89,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩ : Cluster).below 220).from 200).from 210)).Sound :=
  Obligation.clustered_materialized (next := [row_89_07M210_15])
    (by decide +kernel) (allSound_cons row_89_07M210_15_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeClusterStep
import FourPrimeShard89Trace07M190Part005

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_89_7_2 :
    (Obligation.clustered 10 3 ((((⟨⟨89,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨3,7⟩, ⟨129,334⟩, ⟨5,1⟩⟩ : Cluster).below 220).below 200).from 190)).Sound :=
  Obligation.clustered_materialized (next := [row_89_07M190_5])
    (by decide +kernel) (allSound_cons row_89_07M190_5_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

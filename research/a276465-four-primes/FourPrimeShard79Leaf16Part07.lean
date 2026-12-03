import FourPrimeClusterStep
import FourPrimeShard79Trace16M570Part023

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_79_16_7 :
    (Obligation.clustered 10 3 (((((⟨⟨79,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩ : Cluster).below 610).from 440).from 520).from 570)).Sound :=
  Obligation.clustered_materialized (next := [row_79_16M570_23])
    (by decide +kernel) (allSound_cons row_79_16M570_23_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval

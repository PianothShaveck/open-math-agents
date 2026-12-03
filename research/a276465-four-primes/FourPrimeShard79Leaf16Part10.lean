import FourPrimeClusterStep
import FourPrimeShard79Trace16M710Part004
import FourPrimeShard79Trace16M710Part007

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_79_16_10 :
    (Obligation.clustered 10 3 (((((⟨⟨79,0,6,3,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨301,1000⟩, ⟨10,3⟩⟩ : Cluster).from 610).below 825).from 710).below 770)).Sound :=
  Obligation.clustered_materialized (next := [row_79_16M710_4, row_79_16M710_7])
    (by decide +kernel) (allSound_cons row_79_16M710_4_sound (allSound_cons row_79_16M710_7_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

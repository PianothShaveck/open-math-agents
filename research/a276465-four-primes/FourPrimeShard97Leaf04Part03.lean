import FourPrimeClusterStep
import FourPrimeShard97Trace04M630Part000
import FourPrimeShard97Trace04M630Part011

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_97_4_3 :
    (Obligation.clustered 10 3 ((((⟨⟨97,0,3,3,1,0,0⟩, ⟨900,970⟩, ⟨1,3⟩, ⟨301,970⟩, ⟨10,1⟩⟩ : Cluster).below 650).from 550).from 630)).Sound :=
  Obligation.clustered_materialized (next := [row_97_04M630_0, row_97_04M630_11])
    (by decide +kernel) (allSound_cons row_97_04M630_0_sound (allSound_cons row_97_04M630_11_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval

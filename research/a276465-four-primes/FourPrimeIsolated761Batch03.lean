import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_761_6 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,4⟩⟩

theorem task_761_6_sound : task_761_6.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_7_0 :
    (Obligation.clustered 9 4 (((⟨⟨761,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_7_1 :
    (Obligation.clustered 9 4 (((⟨⟨761,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_7_2 :
    (Obligation.clustered 9 4 ((⟨⟨761,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

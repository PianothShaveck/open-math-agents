import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_311_5_3 :
    (Obligation.clustered 8 5 (((⟨⟨311,0,3,3,2,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).from 23500).below 27000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_311_5_4 :
    (Obligation.clustered 8 5 (((⟨⟨311,0,3,3,2,0,0⟩, ⟨92610,93300⟩, ⟨3,7⟩, ⟨13231,31100⟩, ⟨5,4⟩⟩ : Cluster).from 23500).from 27000)).Sound :=
  Obligation.sound (by decide +kernel)

def task_311_6 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩

theorem task_311_6_sound : task_311_6.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_7 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,1⟩⟩

theorem task_311_7_sound : task_311_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

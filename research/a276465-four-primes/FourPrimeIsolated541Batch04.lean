import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_541_6 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨0,1⟩, ⟨9001,10000⟩, ⟨1,0⟩⟩

theorem task_541_6_sound : task_541_6.Sound :=
  Obligation.sound (by decide +kernel)

def task_541_7 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨9,10⟩, ⟨1000,1029⟩, ⟨1,0⟩⟩

theorem task_541_7_sound : task_541_7.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_8_0 :
    (Obligation.clustered 9 4 (((⟨⟨541,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_8_1 :
    (Obligation.clustered 9 4 (((⟨⟨541,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

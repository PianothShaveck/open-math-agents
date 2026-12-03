import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_661_3 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨0,1⟩, ⟨9001,10000⟩, ⟨1,0⟩⟩

theorem task_661_3_sound : task_661_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_661_4 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨9,10⟩, ⟨1000,1029⟩, ⟨1,0⟩⟩

theorem task_661_4_sound : task_661_4.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_5_0 :
    (Obligation.clustered 9 4 (((⟨⟨661,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_5_1 :
    (Obligation.clustered 9 4 (((⟨⟨661,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

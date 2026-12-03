import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_911_0 : Obligation :=
  .clustered 10 3 ⟨⟨911,0,3,2,1,0,0⟩, ⟨911,1000⟩, ⟨1,3⟩, ⟨912,1000⟩, ⟨10,3⟩⟩

theorem task_911_0_sound : task_911_0.Sound :=
  Obligation.sound (by decide +kernel)

def task_911_1 : Obligation :=
  .clustered 9 4 ⟨⟨911,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,2⟩⟩

theorem task_911_1_sound : task_911_1.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_911_2_0 :
    (Obligation.clustered 9 4 (((⟨⟨911,0,3,4,1,0,0⟩, ⟨9110,9261⟩, ⟨1,3⟩, ⟨3037,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7200).below 5100)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_911_2_1 :
    (Obligation.clustered 9 4 (((⟨⟨911,0,3,4,1,0,0⟩, ⟨9110,9261⟩, ⟨1,3⟩, ⟨3037,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7200).from 5100)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

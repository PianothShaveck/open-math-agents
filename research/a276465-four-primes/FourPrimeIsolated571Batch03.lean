import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_571_6_0 :
    (Obligation.clustered 9 4 (((⟨⟨571,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,7⟩⟩ : Cluster).below 7200).below 5100)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_6_1 :
    (Obligation.clustered 9 4 (((⟨⟨571,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,7⟩⟩ : Cluster).below 7200).from 5100)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_571_6_2 :
    (Obligation.clustered 9 4 ((⟨⟨571,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,7⟩⟩ : Cluster).from 7200)).Sound :=
  Obligation.sound (by decide +kernel)

def task_571_7 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,7⟩⟩

theorem task_571_7_sound : task_571_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

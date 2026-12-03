import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_911_2_2 :
    (Obligation.clustered 9 4 ((⟨⟨911,0,3,4,1,0,0⟩, ⟨9110,9261⟩, ⟨1,3⟩, ⟨3037,9261⟩, ⟨10,3⟩⟩ : Cluster).from 7200)).Sound :=
  Obligation.sound (by decide +kernel)

def task_911_3 : Obligation :=
  .clustered 9 4 ⟨⟨911,0,3,4,1,0,0⟩, ⟨9110,9261⟩, ⟨7,9⟩, ⟨1013,1323⟩, ⟨10,3⟩⟩

theorem task_911_3_sound : task_911_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_911_4 : Obligation :=
  .clustered 9 4 ⟨⟨911,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,3⟩⟩

theorem task_911_4_sound : task_911_4.Sound :=
  Obligation.sound (by decide +kernel)

def task_911_5 : Obligation :=
  .clustered 10 3 ⟨⟨911,0,3,3,1,0,0⟩, ⟨911,1000⟩, ⟨0,1⟩, ⟨912,1000⟩, ⟨1,0⟩⟩

theorem task_911_5_sound : task_911_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

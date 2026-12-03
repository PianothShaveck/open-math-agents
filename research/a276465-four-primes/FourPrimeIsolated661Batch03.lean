import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_661_5_2 :
    (Obligation.clustered 9 4 ((⟨⟨661,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_661_6 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,9⟩⟩

theorem task_661_6_sound : task_661_6.Sound :=
  Obligation.sound (by decide +kernel)

def task_661_7 : Obligation :=
  .clustered 9 4 ⟨⟨661,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,4⟩⟩

theorem task_661_7_sound : task_661_7.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_661_8_0 :
    (Obligation.clustered 9 4 (((⟨⟨661,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_751_6_2 :
    (Obligation.clustered 9 4 ((⟨⟨751,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).from 7400)).Sound :=
  Obligation.sound (by decide +kernel)

def task_751_7 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,1⟩⟩

theorem task_751_7_sound : task_751_7.Sound :=
  Obligation.sound (by decide +kernel)

def task_751_8 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨0,1⟩, ⟨9262,10000⟩, ⟨1,0⟩⟩

theorem task_751_8_sound : task_751_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_751_9 : Obligation :=
  .clustered 9 4 ⟨⟨751,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨9,10⟩, ⟨1000,1112⟩, ⟨1,0⟩⟩

theorem task_751_9_sound : task_751_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

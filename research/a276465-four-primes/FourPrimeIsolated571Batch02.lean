import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_571_2_2 :
    (Obligation.clustered 9 4 ((⟨⟨571,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,1⟩⟩ : Cluster).from 7200)).Sound :=
  Obligation.sound (by decide +kernel)

def task_571_3 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,1⟩⟩

theorem task_571_3_sound : task_571_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_571_4 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨0,1⟩, ⟨9262,10000⟩, ⟨1,0⟩⟩

theorem task_571_4_sound : task_571_4.Sound :=
  Obligation.sound (by decide +kernel)

def task_571_5 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨9,10⟩, ⟨1000,1112⟩, ⟨1,0⟩⟩

theorem task_571_5_sound : task_571_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

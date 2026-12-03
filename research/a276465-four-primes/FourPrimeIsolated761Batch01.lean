import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_761_1_3 :
    (Obligation.clustered 8 5 (((⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩ : Cluster).from 23500).below 27000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_1_4 :
    (Obligation.clustered 8 5 (((⟨⟨761,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,1⟩⟩ : Cluster).from 23500).from 27000)).Sound :=
  Obligation.sound (by decide +kernel)

def task_761_2 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨0,1⟩, ⟨9001,10000⟩, ⟨1,0⟩⟩

theorem task_761_2_sound : task_761_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_761_3 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨9,10⟩, ⟨1000,1029⟩, ⟨1,0⟩⟩

theorem task_761_3_sound : task_761_3.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

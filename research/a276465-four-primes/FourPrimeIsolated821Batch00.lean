import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_821_0 : Obligation :=
  .clustered 10 3 ⟨⟨821,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨822,1000⟩, ⟨10,3⟩⟩

theorem task_821_0_sound : task_821_0.Sound :=
  Obligation.sound (by decide +kernel)

def task_821_1 : Obligation :=
  .clustered 9 4 ⟨⟨821,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,3⟩⟩

theorem task_821_1_sound : task_821_1.Sound :=
  Obligation.sound (by decide +kernel)

def task_821_2 : Obligation :=
  .clustered 9 4 ⟨⟨821,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,1⟩⟩

theorem task_821_2_sound : task_821_2.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_821_3_0 :
    (Obligation.clustered 9 4 (((⟨⟨821,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 6600).below 4900)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

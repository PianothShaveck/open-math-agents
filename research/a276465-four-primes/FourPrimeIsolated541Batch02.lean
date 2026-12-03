import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_541_4_2 :
    (Obligation.clustered 8 5 (((⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩ : Cluster).below 23500).from 20000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_4_3 :
    (Obligation.clustered 8 5 (((⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩ : Cluster).from 23500).below 27000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_4_4 :
    (Obligation.clustered 8 5 (((⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩ : Cluster).from 23500).from 27000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_5_0 :
    (Obligation.clustered 8 5 ((((⟨⟨541,0,3,5,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,4⟩⟩ : Cluster).below 23500).below 20000).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval

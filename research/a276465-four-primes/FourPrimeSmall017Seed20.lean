import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_17_20 : SeedProof where
  key := ⟨17,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_21 : SeedProof where
  key := ⟨17,0,5,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_22 : SeedProof where
  key := ⟨17,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_23 : SeedProof where
  key := ⟨17,0,5,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_24 : SeedProof where
  key := ⟨17,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

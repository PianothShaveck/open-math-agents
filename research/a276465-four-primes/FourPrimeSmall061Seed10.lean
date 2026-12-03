import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_61_10 : SeedProof where
  key := ⟨61,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_61_11 : SeedProof where
  key := ⟨61,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_61_12 : SeedProof where
  key := ⟨61,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_61_13 : SeedProof where
  key := ⟨61,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_61_14 : SeedProof where
  key := ⟨61,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

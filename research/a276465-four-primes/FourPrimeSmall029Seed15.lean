import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_29_15 : SeedProof where
  key := ⟨29,0,4,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_16 : SeedProof where
  key := ⟨29,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_17 : SeedProof where
  key := ⟨29,0,4,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_18 : SeedProof where
  key := ⟨29,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_29_19 : SeedProof where
  key := ⟨29,0,5,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

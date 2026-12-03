import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_17_25 : SeedProof where
  key := ⟨17,0,6,1,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_26 : SeedProof where
  key := ⟨17,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_27 : SeedProof where
  key := ⟨17,0,6,2,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_28 : SeedProof where
  key := ⟨17,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_17_29 : SeedProof where
  key := ⟨17,0,6,3,2,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

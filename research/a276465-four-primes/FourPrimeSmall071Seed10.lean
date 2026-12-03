import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_71_10 : SeedProof where
  key := ⟨71,0,5,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_71_11 : SeedProof where
  key := ⟨71,0,5,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_71_12 : SeedProof where
  key := ⟨71,0,6,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_71_13 : SeedProof where
  key := ⟨71,0,6,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_71_14 : SeedProof where
  key := ⟨71,0,6,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

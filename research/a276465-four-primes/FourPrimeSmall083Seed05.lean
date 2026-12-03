import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def seed_83_5 : SeedProof where
  key := ⟨83,0,3,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_6 : SeedProof where
  key := ⟨83,0,4,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_7 : SeedProof where
  key := ⟨83,0,4,2,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_8 : SeedProof where
  key := ⟨83,0,4,3,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

def seed_83_9 : SeedProof where
  key := ⟨83,0,5,1,1,0,0⟩
  tasks := []
  plan := by decide +kernel
  sound := allSound_nil

end DivisorDecimalScreen.FourPrimeInterval

import FourPrimeExtensionStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def scan_79_16M570_21_20 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,7,2,1,0⟩
  rows := [⟨⟨79,593,11,7,2,1,0⟩, ⟨983787,1000000⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_21 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,7,2,2,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_22 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,7,3,1,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_23 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,7,3,2,0⟩
  rows := []
  checked := by decide +kernel

end DivisorDecimalScreen.FourPrimeInterval

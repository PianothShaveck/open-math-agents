import FourPrimeExtensionStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def scan_79_16M570_21_12 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,5,2,1,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_13 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,5,2,2,0⟩
  rows := [⟨⟨79,593,11,5,2,2,0⟩, ⟨983787,1000000⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_14 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,5,3,1,0⟩
  rows := [⟨⟨79,593,11,5,3,1,0⟩, ⟨983787,1000000⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_15 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,5,3,2,0⟩
  rows := []
  checked := by decide +kernel

end DivisorDecimalScreen.FourPrimeInterval

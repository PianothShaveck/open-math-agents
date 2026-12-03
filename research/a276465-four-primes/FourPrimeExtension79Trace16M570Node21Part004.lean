import FourPrimeExtensionStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def scan_79_16M570_21_4 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,10,6,2,1,0⟩
  rows := [⟨⟨79,593,10,6,2,1,0⟩, ⟨983787,1000000⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_5 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,10,6,2,2,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_6 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,10,6,3,1,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_7 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,10,6,3,2,0⟩
  rows := []
  checked := by decide +kernel

end DivisorDecimalScreen.FourPrimeInterval

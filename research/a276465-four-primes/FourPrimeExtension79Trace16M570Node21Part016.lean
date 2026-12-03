import FourPrimeExtensionStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def scan_79_16M570_21_16 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,6,2,1,0⟩
  rows := [⟨⟨79,593,11,6,2,1,0⟩, ⟨926100,940653⟩⟩, ⟨⟨79,593,11,6,2,1,0⟩, ⟨964467,983787⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_17 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,6,2,2,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_18 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,6,3,1,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_19 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,11,6,3,2,0⟩
  rows := []
  checked := by decide +kernel

end DivisorDecimalScreen.FourPrimeInterval

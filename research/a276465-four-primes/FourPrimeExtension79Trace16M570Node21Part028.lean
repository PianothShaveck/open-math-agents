import FourPrimeExtensionStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def scan_79_16M570_21_28 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,12,6,2,1,0⟩
  rows := []
  checked := by decide +kernel

def scan_79_16M570_21_29 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,12,6,2,2,0⟩
  rows := [⟨⟨79,593,12,6,2,2,0⟩, ⟨926100,940653⟩⟩, ⟨⟨79,593,12,6,2,2,0⟩, ⟨964467,983787⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_30 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,12,6,3,1,0⟩
  rows := [⟨⟨79,593,12,6,3,1,0⟩, ⟨926100,940653⟩⟩, ⟨⟨79,593,12,6,3,1,0⟩, ⟨964467,983787⟩⟩]
  checked := by decide +kernel

def scan_79_16M570_21_31 : ExtensionCertificate 5 ⟨92610,100000⟩ where
  key := ⟨79,593,12,6,3,2,0⟩
  rows := []
  checked := by decide +kernel

end DivisorDecimalScreen.FourPrimeInterval

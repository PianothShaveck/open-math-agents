import FourPrimeShard461Leaf12Part00
import FourPrimeShard461Leaf12Part01
import FourPrimeShard461Leaf12Part02
import FourPrimeShard461Leaf12Part03
import FourPrimeShard461Leaf12Part04
import FourPrimeShard461Leaf12Part05
import FourPrimeShard461Leaf12Part06
import FourPrimeShard461Leaf12Part07

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_12 : Obligation :=
  .clustered 8 5 ⟨⟨461,0,3,5,1,0,0⟩, ⟨96810,100000⟩, ⟨3,7⟩, ⟨13831,33334⟩, ⟨5,3⟩⟩

theorem task_461_12_sound : task_461_12.Sound :=
  (Obligation.clustered_split 23500
    (Obligation.clustered_split 18500
    (Obligation.clustered_split 16000
    leaf_461_12_0
    leaf_461_12_1)
    (Obligation.clustered_split 21000
    leaf_461_12_2
    leaf_461_12_3))
    (Obligation.clustered_split 28500
    (Obligation.clustered_split 26000
    leaf_461_12_4
    leaf_461_12_5)
    (Obligation.clustered_split 31000
    leaf_461_12_6
    leaf_461_12_7)))

end DivisorDecimalScreen.FourPrimeInterval

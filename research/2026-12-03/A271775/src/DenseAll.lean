import DenseCoverage
import DenseProof00
import DenseProof01
import DenseProof02
import DenseProof03
import DenseProof04
import DenseProof05
import DenseProof06
import DenseProof07
import DenseProof08
import DenseProof09
import DenseProof10
import DenseProof11
import DenseProof12
import DenseProof13
import DenseProof14
import DenseProof15

namespace A271775MultiplicityBits

theorem dense_all : IntervalCovered 1 0 0 16000000 :=
  (joinCoverage (joinCoverage (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt0) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt262144) (denseFastChecked_sound denseTable_sound denseAt524288))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt786432) (denseFastChecked_sound denseTable_sound denseAt1048576)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt1310720) (denseFastChecked_sound denseTable_sound denseAt1572864)))) (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt1835008) (denseFastChecked_sound denseTable_sound denseAt2097152)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt2359296) (denseFastChecked_sound denseTable_sound denseAt2621440))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt2883584) (denseFastChecked_sound denseTable_sound denseAt3145728)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt3407872) (denseFastChecked_sound denseTable_sound denseAt3670016))))) (joinCoverage (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt3932160) (denseFastChecked_sound denseTable_sound denseAt4194304)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt4456448) (denseFastChecked_sound denseTable_sound denseAt4718592))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt4980736) (denseFastChecked_sound denseTable_sound denseAt5242880)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt5505024) (denseFastChecked_sound denseTable_sound denseAt5767168)))) (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt6029312) (denseFastChecked_sound denseTable_sound denseAt6291456)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt6553600) (denseFastChecked_sound denseTable_sound denseAt6815744))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt7077888) (denseFastChecked_sound denseTable_sound denseAt7340032)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt7602176) (denseFastChecked_sound denseTable_sound denseAt7864320)))))) (joinCoverage (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt8126464) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt8388608) (denseFastChecked_sound denseTable_sound denseAt8650752))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt8912896) (denseFastChecked_sound denseTable_sound denseAt9175040)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt9437184) (denseFastChecked_sound denseTable_sound denseAt9699328)))) (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt9961472) (denseFastChecked_sound denseTable_sound denseAt10223616)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt10485760) (denseFastChecked_sound denseTable_sound denseAt10747904))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt11010048) (denseFastChecked_sound denseTable_sound denseAt11272192)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt11534336) (denseFastChecked_sound denseTable_sound denseAt11796480))))) (joinCoverage (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt12058624) (denseFastChecked_sound denseTable_sound denseAt12320768)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt12582912) (denseFastChecked_sound denseTable_sound denseAt12845056))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt13107200) (denseFastChecked_sound denseTable_sound denseAt13369344)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt13631488) (denseFastChecked_sound denseTable_sound denseAt13893632)))) (joinCoverage (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt14155776) (denseFastChecked_sound denseTable_sound denseAt14417920)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt14680064) (denseFastChecked_sound denseTable_sound denseAt14942208))) (joinCoverage (joinCoverage (denseFastChecked_sound denseTable_sound denseAt15204352) (denseFastChecked_sound denseTable_sound denseAt15466496)) (joinCoverage (denseFastChecked_sound denseTable_sound denseAt15728640) (denseFastChecked_sound denseTable_sound denseAt15990784)))))))

theorem dense_projection {s r n : ℕ} (hr : r < s) (hcap : r+s*n ≤ 16000000) :
    IntervalCovered s r 0 n := by
  intro k _ hlt
  have hl := Nat.mul_lt_mul_of_pos_left hlt (by omega : 0 < s)
  have hi : r+s*k < 16000000 := by omega
  simpa only [GoodIndex,Nat.one_mul,Nat.zero_add] using dense_all (r+s*k) (Nat.zero_le _) hi

end A271775MultiplicityBits

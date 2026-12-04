import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At078 : PairInterval 81 pairsInput81 78 79 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 78) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At079 : PairInterval 81 pairsInput81 79 80 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 79) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At080 : PairInterval 81 pairsInput81 80 81 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 80) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

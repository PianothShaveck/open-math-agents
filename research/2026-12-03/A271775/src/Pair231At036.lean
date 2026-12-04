import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At036 : PairInterval 231 pairsInput231 36 37 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 36) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At037 : PairInterval 231 pairsInput231 37 38 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 37) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At038 : PairInterval 231 pairsInput231 38 39 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 38) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At039 : PairInterval 231 pairsInput231 39 40 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 39) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At040 : PairInterval 231 pairsInput231 40 41 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 40) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At041 : PairInterval 231 pairsInput231 41 42 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 41) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

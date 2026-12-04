import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At078 : PairInterval 231 pairsInput231 78 79 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 78) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At079 : PairInterval 231 pairsInput231 79 80 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 79) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At080 : PairInterval 231 pairsInput231 80 81 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 80) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At081 : PairInterval 231 pairsInput231 81 82 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 81) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At082 : PairInterval 231 pairsInput231 82 83 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 82) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At083 : PairInterval 231 pairsInput231 83 84 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 83) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

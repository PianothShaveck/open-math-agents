import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At048 : PairInterval 231 pairsInput231 48 49 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 48) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At049 : PairInterval 231 pairsInput231 49 50 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 49) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At050 : PairInterval 231 pairsInput231 50 51 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 50) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At051 : PairInterval 231 pairsInput231 51 52 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 51) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At052 : PairInterval 231 pairsInput231 52 53 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 52) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At053 : PairInterval 231 pairsInput231 53 54 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 53) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

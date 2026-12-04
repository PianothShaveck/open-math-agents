import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At000 : PairInterval 231 pairsInput231 0 1 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 0) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At001 : PairInterval 231 pairsInput231 1 2 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 1) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At002 : PairInterval 231 pairsInput231 2 3 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 2) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At003 : PairInterval 231 pairsInput231 3 4 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 3) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At004 : PairInterval 231 pairsInput231 4 5 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 4) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At005 : PairInterval 231 pairsInput231 5 6 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 5) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At108 : PairInterval 231 pairsInput231 108 109 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 108) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At109 : PairInterval 231 pairsInput231 109 110 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 109) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At110 : PairInterval 231 pairsInput231 110 111 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 110) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At111 : PairInterval 231 pairsInput231 111 112 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 111) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At112 : PairInterval 231 pairsInput231 112 113 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 112) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At113 : PairInterval 231 pairsInput231 113 114 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 113) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

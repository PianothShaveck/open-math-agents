import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At060 : PairInterval 231 pairsInput231 60 61 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 60) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At061 : PairInterval 231 pairsInput231 61 62 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 61) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At062 : PairInterval 231 pairsInput231 62 63 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 62) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At063 : PairInterval 231 pairsInput231 63 64 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 63) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At064 : PairInterval 231 pairsInput231 64 65 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 64) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At065 : PairInterval 231 pairsInput231 65 66 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 65) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

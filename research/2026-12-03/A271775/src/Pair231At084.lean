import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At084 : PairInterval 231 pairsInput231 84 85 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 84) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At085 : PairInterval 231 pairsInput231 85 86 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 85) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At086 : PairInterval 231 pairsInput231 86 87 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 86) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At087 : PairInterval 231 pairsInput231 87 88 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 87) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At088 : PairInterval 231 pairsInput231 88 89 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 88) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At089 : PairInterval 231 pairsInput231 89 90 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 89) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

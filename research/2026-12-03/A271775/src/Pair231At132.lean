import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At132 : PairInterval 231 pairsInput231 132 133 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 132) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At133 : PairInterval 231 pairsInput231 133 134 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 133) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At134 : PairInterval 231 pairsInput231 134 135 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 134) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At135 : PairInterval 231 pairsInput231 135 136 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 135) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At136 : PairInterval 231 pairsInput231 136 137 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 136) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At137 : PairInterval 231 pairsInput231 137 138 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 137) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

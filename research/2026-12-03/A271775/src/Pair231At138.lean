import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At138 : PairInterval 231 pairsInput231 138 139 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 138) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At139 : PairInterval 231 pairsInput231 139 140 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 139) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At140 : PairInterval 231 pairsInput231 140 141 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 140) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At141 : PairInterval 231 pairsInput231 141 142 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 141) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At142 : PairInterval 231 pairsInput231 142 143 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 142) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At143 : PairInterval 231 pairsInput231 143 144 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 143) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

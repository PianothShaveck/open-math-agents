import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At120 : PairInterval 231 pairsInput231 120 121 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 120) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At121 : PairInterval 231 pairsInput231 121 122 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 121) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At122 : PairInterval 231 pairsInput231 122 123 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 122) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At123 : PairInterval 231 pairsInput231 123 124 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 123) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At124 : PairInterval 231 pairsInput231 124 125 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 124) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At125 : PairInterval 231 pairsInput231 125 126 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 125) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

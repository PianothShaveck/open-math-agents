import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At072 : PairInterval 231 pairsInput231 72 73 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 72) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At073 : PairInterval 231 pairsInput231 73 74 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 73) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At074 : PairInterval 231 pairsInput231 74 75 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 74) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At075 : PairInterval 231 pairsInput231 75 76 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 75) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At076 : PairInterval 231 pairsInput231 76 77 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 76) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At077 : PairInterval 231 pairsInput231 77 78 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 77) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

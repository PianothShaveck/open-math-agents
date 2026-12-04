import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At114 : PairInterval 231 pairsInput231 114 115 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 114) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At115 : PairInterval 231 pairsInput231 115 116 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 115) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At116 : PairInterval 231 pairsInput231 116 117 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 116) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At117 : PairInterval 231 pairsInput231 117 118 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 117) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At118 : PairInterval 231 pairsInput231 118 119 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 118) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At119 : PairInterval 231 pairsInput231 119 120 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 119) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

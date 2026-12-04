import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At126 : PairInterval 231 pairsInput231 126 127 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 126) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At127 : PairInterval 231 pairsInput231 127 128 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 127) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At128 : PairInterval 231 pairsInput231 128 129 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 128) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At129 : PairInterval 231 pairsInput231 129 130 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 129) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At130 : PairInterval 231 pairsInput231 130 131 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 130) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At131 : PairInterval 231 pairsInput231 131 132 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 131) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At066 : PairInterval 231 pairsInput231 66 67 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 66) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At067 : PairInterval 231 pairsInput231 67 68 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 67) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At068 : PairInterval 231 pairsInput231 68 69 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 68) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At069 : PairInterval 231 pairsInput231 69 70 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 69) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At070 : PairInterval 231 pairsInput231 70 71 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 70) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At071 : PairInterval 231 pairsInput231 71 72 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 71) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

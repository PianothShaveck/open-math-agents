import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At102 : PairInterval 231 pairsInput231 102 103 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 102) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At103 : PairInterval 231 pairsInput231 103 104 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 103) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At104 : PairInterval 231 pairsInput231 104 105 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 104) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At105 : PairInterval 231 pairsInput231 105 106 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 105) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At106 : PairInterval 231 pairsInput231 106 107 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 106) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At107 : PairInterval 231 pairsInput231 107 108 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 107) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

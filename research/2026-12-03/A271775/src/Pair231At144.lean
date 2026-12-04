import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At144 : PairInterval 231 pairsInput231 144 145 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 144) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At145 : PairInterval 231 pairsInput231 145 146 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 145) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At146 : PairInterval 231 pairsInput231 146 147 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 146) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At147 : PairInterval 231 pairsInput231 147 148 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 147) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At148 : PairInterval 231 pairsInput231 148 149 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 148) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At149 : PairInterval 231 pairsInput231 149 150 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 149) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

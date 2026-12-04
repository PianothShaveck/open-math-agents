import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At162 : PairInterval 231 pairsInput231 162 163 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 162) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At163 : PairInterval 231 pairsInput231 163 164 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 163) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At164 : PairInterval 231 pairsInput231 164 165 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 164) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At165 : PairInterval 231 pairsInput231 165 166 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 165) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At166 : PairInterval 231 pairsInput231 166 167 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 166) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At167 : PairInterval 231 pairsInput231 167 168 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 167) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

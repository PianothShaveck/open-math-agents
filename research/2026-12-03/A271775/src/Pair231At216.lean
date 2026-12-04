import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At216 : PairInterval 231 pairsInput231 216 217 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 216) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At217 : PairInterval 231 pairsInput231 217 218 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 217) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At218 : PairInterval 231 pairsInput231 218 219 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 218) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At219 : PairInterval 231 pairsInput231 219 220 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 219) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At220 : PairInterval 231 pairsInput231 220 221 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 220) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At221 : PairInterval 231 pairsInput231 221 222 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 221) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

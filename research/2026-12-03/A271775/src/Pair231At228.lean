import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At228 : PairInterval 231 pairsInput231 228 229 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 228) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At229 : PairInterval 231 pairsInput231 229 230 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 229) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At230 : PairInterval 231 pairsInput231 230 231 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 230) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At222 : PairInterval 231 pairsInput231 222 223 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 222) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At223 : PairInterval 231 pairsInput231 223 224 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 223) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At224 : PairInterval 231 pairsInput231 224 225 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 224) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At225 : PairInterval 231 pairsInput231 225 226 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 225) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At226 : PairInterval 231 pairsInput231 226 227 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 226) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At227 : PairInterval 231 pairsInput231 227 228 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 227) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

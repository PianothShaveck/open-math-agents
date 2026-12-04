import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At096 : PairInterval 231 pairsInput231 96 97 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 96) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At097 : PairInterval 231 pairsInput231 97 98 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 97) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At098 : PairInterval 231 pairsInput231 98 99 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 98) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At099 : PairInterval 231 pairsInput231 99 100 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 99) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At100 : PairInterval 231 pairsInput231 100 101 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 100) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At101 : PairInterval 231 pairsInput231 101 102 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 101) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

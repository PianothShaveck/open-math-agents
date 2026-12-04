import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At018 : PairInterval 231 pairsInput231 18 19 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 18) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At019 : PairInterval 231 pairsInput231 19 20 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 19) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At020 : PairInterval 231 pairsInput231 20 21 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 20) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At021 : PairInterval 231 pairsInput231 21 22 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 21) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At022 : PairInterval 231 pairsInput231 22 23 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 22) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At023 : PairInterval 231 pairsInput231 23 24 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 23) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

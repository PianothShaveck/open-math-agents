import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At012 : PairInterval 231 pairsInput231 12 13 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 12) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At013 : PairInterval 231 pairsInput231 13 14 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 13) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At014 : PairInterval 231 pairsInput231 14 15 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 14) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At015 : PairInterval 231 pairsInput231 15 16 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 15) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At016 : PairInterval 231 pairsInput231 16 17 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 16) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At017 : PairInterval 231 pairsInput231 17 18 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 17) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

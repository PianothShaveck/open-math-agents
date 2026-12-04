import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At030 : PairInterval 231 pairsInput231 30 31 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 30) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At031 : PairInterval 231 pairsInput231 31 32 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 31) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At032 : PairInterval 231 pairsInput231 32 33 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 32) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At033 : PairInterval 231 pairsInput231 33 34 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 33) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At034 : PairInterval 231 pairsInput231 34 35 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 34) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At035 : PairInterval 231 pairsInput231 35 36 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 35) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

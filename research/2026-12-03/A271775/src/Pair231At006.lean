import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At006 : PairInterval 231 pairsInput231 6 7 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 6) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At007 : PairInterval 231 pairsInput231 7 8 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 7) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At008 : PairInterval 231 pairsInput231 8 9 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 8) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At009 : PairInterval 231 pairsInput231 9 10 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 9) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At010 : PairInterval 231 pairsInput231 10 11 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 10) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At011 : PairInterval 231 pairsInput231 11 12 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 11) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

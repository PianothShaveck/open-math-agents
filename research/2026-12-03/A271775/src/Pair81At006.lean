import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At006 : PairInterval 81 pairsInput81 6 7 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 6) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At007 : PairInterval 81 pairsInput81 7 8 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 7) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At008 : PairInterval 81 pairsInput81 8 9 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 8) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At009 : PairInterval 81 pairsInput81 9 10 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 9) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At010 : PairInterval 81 pairsInput81 10 11 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 10) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At011 : PairInterval 81 pairsInput81 11 12 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 11) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

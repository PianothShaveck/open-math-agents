import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At000 : PairInterval 81 pairsInput81 0 1 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 0) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At001 : PairInterval 81 pairsInput81 1 2 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 1) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At002 : PairInterval 81 pairsInput81 2 3 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 2) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At003 : PairInterval 81 pairsInput81 3 4 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 3) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At004 : PairInterval 81 pairsInput81 4 5 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 4) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At005 : PairInterval 81 pairsInput81 5 6 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 5) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

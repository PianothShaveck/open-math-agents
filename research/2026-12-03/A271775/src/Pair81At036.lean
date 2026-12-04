import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At036 : PairInterval 81 pairsInput81 36 37 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 36) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At037 : PairInterval 81 pairsInput81 37 38 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 37) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At038 : PairInterval 81 pairsInput81 38 39 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 38) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At039 : PairInterval 81 pairsInput81 39 40 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 39) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At040 : PairInterval 81 pairsInput81 40 41 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 40) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At041 : PairInterval 81 pairsInput81 41 42 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 41) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

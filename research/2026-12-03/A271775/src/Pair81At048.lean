import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At048 : PairInterval 81 pairsInput81 48 49 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 48) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At049 : PairInterval 81 pairsInput81 49 50 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 49) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At050 : PairInterval 81 pairsInput81 50 51 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 50) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At051 : PairInterval 81 pairsInput81 51 52 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 51) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At052 : PairInterval 81 pairsInput81 52 53 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 52) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At053 : PairInterval 81 pairsInput81 53 54 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 53) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

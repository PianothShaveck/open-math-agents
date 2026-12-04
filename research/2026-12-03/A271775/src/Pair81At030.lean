import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At030 : PairInterval 81 pairsInput81 30 31 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 30) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At031 : PairInterval 81 pairsInput81 31 32 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 31) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At032 : PairInterval 81 pairsInput81 32 33 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 32) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At033 : PairInterval 81 pairsInput81 33 34 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 33) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At034 : PairInterval 81 pairsInput81 34 35 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 34) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At035 : PairInterval 81 pairsInput81 35 36 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 35) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

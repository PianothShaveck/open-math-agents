import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At012 : PairInterval 81 pairsInput81 12 13 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 12) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At013 : PairInterval 81 pairsInput81 13 14 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 13) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At014 : PairInterval 81 pairsInput81 14 15 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 14) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At015 : PairInterval 81 pairsInput81 15 16 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 15) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At016 : PairInterval 81 pairsInput81 16 17 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 16) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At017 : PairInterval 81 pairsInput81 17 18 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 17) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

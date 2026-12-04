import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At018 : PairInterval 81 pairsInput81 18 19 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 18) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At019 : PairInterval 81 pairsInput81 19 20 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 19) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At020 : PairInterval 81 pairsInput81 20 21 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 20) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At021 : PairInterval 81 pairsInput81 21 22 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 21) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At022 : PairInterval 81 pairsInput81 22 23 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 22) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At023 : PairInterval 81 pairsInput81 23 24 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 23) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

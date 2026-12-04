import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At072 : PairInterval 81 pairsInput81 72 73 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 72) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At073 : PairInterval 81 pairsInput81 73 74 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 73) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At074 : PairInterval 81 pairsInput81 74 75 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 74) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At075 : PairInterval 81 pairsInput81 75 76 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 75) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At076 : PairInterval 81 pairsInput81 76 77 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 76) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At077 : PairInterval 81 pairsInput81 77 78 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 77) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

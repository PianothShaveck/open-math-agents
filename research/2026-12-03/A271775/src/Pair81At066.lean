import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At066 : PairInterval 81 pairsInput81 66 67 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 66) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At067 : PairInterval 81 pairsInput81 67 68 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 67) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At068 : PairInterval 81 pairsInput81 68 69 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 68) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At069 : PairInterval 81 pairsInput81 69 70 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 69) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At070 : PairInterval 81 pairsInput81 70 71 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 70) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At071 : PairInterval 81 pairsInput81 71 72 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 71) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

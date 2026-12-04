import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At060 : PairInterval 81 pairsInput81 60 61 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 60) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At061 : PairInterval 81 pairsInput81 61 62 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 61) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At062 : PairInterval 81 pairsInput81 62 63 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 62) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At063 : PairInterval 81 pairsInput81 63 64 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 63) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At064 : PairInterval 81 pairsInput81 64 65 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 64) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At065 : PairInterval 81 pairsInput81 65 66 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 65) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At054 : PairInterval 81 pairsInput81 54 55 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 54) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At055 : PairInterval 81 pairsInput81 55 56 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 55) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At056 : PairInterval 81 pairsInput81 56 57 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 56) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At057 : PairInterval 81 pairsInput81 57 58 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 57) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At058 : PairInterval 81 pairsInput81 58 59 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 58) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At059 : PairInterval 81 pairsInput81 59 60 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 59) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

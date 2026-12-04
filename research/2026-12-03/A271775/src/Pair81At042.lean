import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At042 : PairInterval 81 pairsInput81 42 43 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 42) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At043 : PairInterval 81 pairsInput81 43 44 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 43) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At044 : PairInterval 81 pairsInput81 44 45 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 44) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At045 : PairInterval 81 pairsInput81 45 46 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 45) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At046 : PairInterval 81 pairsInput81 46 47 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 46) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At047 : PairInterval 81 pairsInput81 47 48 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 47) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

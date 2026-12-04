import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair81At024 : PairInterval 81 pairsInput81 24 25 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 24) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At025 : PairInterval 81 pairsInput81 25 26 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 25) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At026 : PairInterval 81 pairsInput81 26 27 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 26) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At027 : PairInterval 81 pairsInput81 27 28 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 27) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At028 : PairInterval 81 pairsInput81 28 29 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 28) (len := 1) squareRows81
    (by decide +kernel)

theorem verifyPair81At029 : PairInterval 81 pairsInput81 29 30 :=
  pairInterval_of_check (step := 81) (sq := squareInput81)
    (pairs := pairsInput81) (lo := 29) (len := 1) squareRows81
    (by decide +kernel)


end A271775MultiplicityBits

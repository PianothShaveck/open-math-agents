import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At042 : PairInterval 231 pairsInput231 42 43 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 42) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At043 : PairInterval 231 pairsInput231 43 44 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 43) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At044 : PairInterval 231 pairsInput231 44 45 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 44) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At045 : PairInterval 231 pairsInput231 45 46 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 45) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At046 : PairInterval 231 pairsInput231 46 47 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 46) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At047 : PairInterval 231 pairsInput231 47 48 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 47) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

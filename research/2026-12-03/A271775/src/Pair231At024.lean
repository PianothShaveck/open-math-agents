import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At024 : PairInterval 231 pairsInput231 24 25 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 24) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At025 : PairInterval 231 pairsInput231 25 26 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 25) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At026 : PairInterval 231 pairsInput231 26 27 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 26) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At027 : PairInterval 231 pairsInput231 27 28 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 27) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At028 : PairInterval 231 pairsInput231 28 29 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 28) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At029 : PairInterval 231 pairsInput231 29 30 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 29) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At054 : PairInterval 231 pairsInput231 54 55 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 54) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At055 : PairInterval 231 pairsInput231 55 56 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 55) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At056 : PairInterval 231 pairsInput231 56 57 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 56) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At057 : PairInterval 231 pairsInput231 57 58 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 57) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At058 : PairInterval 231 pairsInput231 58 59 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 58) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At059 : PairInterval 231 pairsInput231 59 60 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 59) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

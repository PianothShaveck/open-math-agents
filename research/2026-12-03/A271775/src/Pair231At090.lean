import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At090 : PairInterval 231 pairsInput231 90 91 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 90) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At091 : PairInterval 231 pairsInput231 91 92 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 91) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At092 : PairInterval 231 pairsInput231 92 93 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 92) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At093 : PairInterval 231 pairsInput231 93 94 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 93) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At094 : PairInterval 231 pairsInput231 94 95 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 94) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At095 : PairInterval 231 pairsInput231 95 96 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 95) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

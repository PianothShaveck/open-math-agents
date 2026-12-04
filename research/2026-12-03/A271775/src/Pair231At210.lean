import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At210 : PairInterval 231 pairsInput231 210 211 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 210) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At211 : PairInterval 231 pairsInput231 211 212 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 211) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At212 : PairInterval 231 pairsInput231 212 213 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 212) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At213 : PairInterval 231 pairsInput231 213 214 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 213) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At214 : PairInterval 231 pairsInput231 214 215 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 214) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At215 : PairInterval 231 pairsInput231 215 216 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 215) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

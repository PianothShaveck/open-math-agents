import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At198 : PairInterval 231 pairsInput231 198 199 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 198) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At199 : PairInterval 231 pairsInput231 199 200 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 199) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At200 : PairInterval 231 pairsInput231 200 201 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 200) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At201 : PairInterval 231 pairsInput231 201 202 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 201) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At202 : PairInterval 231 pairsInput231 202 203 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 202) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At203 : PairInterval 231 pairsInput231 203 204 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 203) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

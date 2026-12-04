import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At180 : PairInterval 231 pairsInput231 180 181 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 180) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At181 : PairInterval 231 pairsInput231 181 182 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 181) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At182 : PairInterval 231 pairsInput231 182 183 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 182) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At183 : PairInterval 231 pairsInput231 183 184 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 183) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At184 : PairInterval 231 pairsInput231 184 185 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 184) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At185 : PairInterval 231 pairsInput231 185 186 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 185) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

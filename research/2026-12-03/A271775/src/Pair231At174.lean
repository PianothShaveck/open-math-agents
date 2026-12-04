import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At174 : PairInterval 231 pairsInput231 174 175 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 174) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At175 : PairInterval 231 pairsInput231 175 176 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 175) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At176 : PairInterval 231 pairsInput231 176 177 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 176) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At177 : PairInterval 231 pairsInput231 177 178 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 177) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At178 : PairInterval 231 pairsInput231 178 179 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 178) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At179 : PairInterval 231 pairsInput231 179 180 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 179) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At156 : PairInterval 231 pairsInput231 156 157 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 156) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At157 : PairInterval 231 pairsInput231 157 158 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 157) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At158 : PairInterval 231 pairsInput231 158 159 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 158) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At159 : PairInterval 231 pairsInput231 159 160 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 159) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At160 : PairInterval 231 pairsInput231 160 161 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 160) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At161 : PairInterval 231 pairsInput231 161 162 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 161) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

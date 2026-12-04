import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At150 : PairInterval 231 pairsInput231 150 151 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 150) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At151 : PairInterval 231 pairsInput231 151 152 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 151) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At152 : PairInterval 231 pairsInput231 152 153 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 152) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At153 : PairInterval 231 pairsInput231 153 154 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 153) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At154 : PairInterval 231 pairsInput231 154 155 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 154) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At155 : PairInterval 231 pairsInput231 155 156 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 155) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

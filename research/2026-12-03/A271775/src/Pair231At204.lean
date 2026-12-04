import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At204 : PairInterval 231 pairsInput231 204 205 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 204) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At205 : PairInterval 231 pairsInput231 205 206 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 205) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At206 : PairInterval 231 pairsInput231 206 207 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 206) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At207 : PairInterval 231 pairsInput231 207 208 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 207) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At208 : PairInterval 231 pairsInput231 208 209 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 208) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At209 : PairInterval 231 pairsInput231 209 210 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 209) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

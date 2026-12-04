import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At192 : PairInterval 231 pairsInput231 192 193 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 192) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At193 : PairInterval 231 pairsInput231 193 194 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 193) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At194 : PairInterval 231 pairsInput231 194 195 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 194) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At195 : PairInterval 231 pairsInput231 195 196 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 195) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At196 : PairInterval 231 pairsInput231 196 197 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 196) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At197 : PairInterval 231 pairsInput231 197 198 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 197) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

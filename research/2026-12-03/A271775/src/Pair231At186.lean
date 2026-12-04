import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At186 : PairInterval 231 pairsInput231 186 187 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 186) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At187 : PairInterval 231 pairsInput231 187 188 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 187) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At188 : PairInterval 231 pairsInput231 188 189 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 188) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At189 : PairInterval 231 pairsInput231 189 190 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 189) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At190 : PairInterval 231 pairsInput231 190 191 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 190) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At191 : PairInterval 231 pairsInput231 191 192 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 191) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

import Aggregate

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem verifyPair231At168 : PairInterval 231 pairsInput231 168 169 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 168) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At169 : PairInterval 231 pairsInput231 169 170 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 169) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At170 : PairInterval 231 pairsInput231 170 171 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 170) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At171 : PairInterval 231 pairsInput231 171 172 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 171) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At172 : PairInterval 231 pairsInput231 172 173 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 172) (len := 1) squareRows231
    (by decide +kernel)

theorem verifyPair231At173 : PairInterval 231 pairsInput231 173 174 :=
  pairInterval_of_check (step := 231) (sq := squareInput231)
    (pairs := pairsInput231) (lo := 173) (len := 1) squareRows231
    (by decide +kernel)


end A271775MultiplicityBits

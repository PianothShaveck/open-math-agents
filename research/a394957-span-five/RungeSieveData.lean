import RungeSieve
import RungeSieveData.Batch00
import RungeSieveData.Batch01
import RungeSieveData.Batch02
import RungeSieveData.Batch03
import RungeSieveData.Batch04
import RungeSieveData.Batch05
import RungeSieveData.Batch06
import RungeSieveData.Batch07
import RungeSieveData.Batch08
import RungeSieveData.Batch09
import RungeSieveData.Batch10
import RungeSieveData.Batch11
import RungeSieveData.Batch12
import RungeSieveData.Batch13
import RungeSieveData.Batch14
import RungeSieveData.Batch15
import RungeSieveData.Batch16
import RungeSieveData.Batch17
import RungeSieveData.Batch18
import RungeSieveData.Batch19
import RungeSieveData.Batch20
import RungeSieveData.Batch21

namespace PascalSpanFive
namespace Sieve

private def batches : List (Batch parameters) := [batch00, batch01, batch02, batch03, batch04, batch05, batch06, batch07, batch08, batch09, batch10, batch11, batch12, batch13, batch14, batch15, batch16, batch17, batch18, batch19, batch20, batch21]

private def rows : List Row := batches.flatMap Batch.rows

set_option maxRecDepth 10000 in
private theorem cover : partition start cutoff rows = true := by
  decide +kernel

theorem reject_bounded {h m : ℤ} (hlo : start ≤ h) (hhi : h ≤ cutoff)
    (ha : parameters.Close h m) : curve h m ≠ 0 := by
  obtain ⟨s, hs, left, right⟩ := partition_covers cover hlo hhi
  have ⟨valid, checked⟩ := Batch.row_certificate hs
  exact reject (by decide : 0 < parameters.denominator) valid checked left right ha

end Sieve
end PascalSpanFive

#print axioms PascalSpanFive.Sieve.reject_bounded

import RungeSieveData.Parameters

namespace PascalSpanFive
namespace Sieve

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
def batch00 : Batch parameters where
  rows :=
    [⟨1000, 1999, 12949, 938, 41, -566, 12982, 13048⟩,
     ⟨2000, 3999, 12949, 938, 41, -566, 12998, 13032⟩,
     ⟨4000, 7999, 51230, 3711, 938, -12949, 51457, 51522⟩,
     ⟨8000, 15999, 51230, 3711, 938, -12949, 51473, 51506⟩,
     ⟨16000, 31999, 51230, 3711, 938, -12949, 51480, 51499⟩]
  checked := by decide +kernel

end Sieve
end PascalSpanFive

import RungeSieveData.Parameters

namespace PascalSpanFive
namespace Sieve

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
def batch01 : Batch parameters where
  rows :=
    [⟨32000, 63999, 243201, 17617, 3711, -51230, 244414, 244453⟩,
     ⟨64000, 127999, 243201, 17617, 3711, -51230, 244423, 244444⟩,
     ⟨128000, 255999, 1753637, 127030, 109413, -1510436, 1762489, 1762558⟩,
     ⟨256000, 511999, 1753637, 127030, 109413, -1510436, 1762506, 1762540⟩,
     ⟨512000, 1023999, 1753637, 127030, 109413, -1510436, 1762514, 1762532⟩]
  checked := by decide +kernel

end Sieve
end PascalSpanFive

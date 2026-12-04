import Pair81At000
import Pair81At006
import Pair81At012
import Pair81At018
import Pair81At024
import Pair81At030
import Pair81At036
import Pair81At042
import Pair81At048
import Pair81At054
import Pair81At060
import Pair81At066
import Pair81At072
import Pair81At078
import Pair231At000
import Pair231At006
import Pair231At012
import Pair231At018
import Pair231At024
import Pair231At030
import Pair231At036
import Pair231At042
import Pair231At048
import Pair231At054
import Pair231At060
import Pair231At066
import Pair231At072
import Pair231At078
import Pair231At084
import Pair231At090
import Pair231At096
import Pair231At102
import Pair231At108
import Pair231At114
import Pair231At120
import Pair231At126
import Pair231At132
import Pair231At138
import Pair231At144
import Pair231At150
import Pair231At156
import Pair231At162
import Pair231At168
import Pair231At174
import Pair231At180
import Pair231At186
import Pair231At192
import Pair231At198
import Pair231At204
import Pair231At210
import Pair231At216
import Pair231At222
import Pair231At228

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem pairSound81 : ∀ r < 81, PairBucketSound 81 r (pairsInput81 r) := by
  intro r hr
  exact ((joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At000 verifyPair81At001) (joinPairInterval verifyPair81At002 (joinPairInterval verifyPair81At003 verifyPair81At004))) (joinPairInterval (joinPairInterval verifyPair81At005 verifyPair81At006) (joinPairInterval verifyPair81At007 (joinPairInterval verifyPair81At008 verifyPair81At009)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At010 verifyPair81At011) (joinPairInterval verifyPair81At012 (joinPairInterval verifyPair81At013 verifyPair81At014))) (joinPairInterval (joinPairInterval verifyPair81At015 verifyPair81At016) (joinPairInterval verifyPair81At017 (joinPairInterval verifyPair81At018 verifyPair81At019))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At020 verifyPair81At021) (joinPairInterval verifyPair81At022 (joinPairInterval verifyPair81At023 verifyPair81At024))) (joinPairInterval (joinPairInterval verifyPair81At025 verifyPair81At026) (joinPairInterval verifyPair81At027 (joinPairInterval verifyPair81At028 verifyPair81At029)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At030 verifyPair81At031) (joinPairInterval verifyPair81At032 (joinPairInterval verifyPair81At033 verifyPair81At034))) (joinPairInterval (joinPairInterval verifyPair81At035 verifyPair81At036) (joinPairInterval verifyPair81At037 (joinPairInterval verifyPair81At038 verifyPair81At039)))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At040 verifyPair81At041) (joinPairInterval verifyPair81At042 (joinPairInterval verifyPair81At043 verifyPair81At044))) (joinPairInterval (joinPairInterval verifyPair81At045 verifyPair81At046) (joinPairInterval verifyPair81At047 (joinPairInterval verifyPair81At048 verifyPair81At049)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At050 verifyPair81At051) (joinPairInterval verifyPair81At052 (joinPairInterval verifyPair81At053 verifyPair81At054))) (joinPairInterval (joinPairInterval verifyPair81At055 verifyPair81At056) (joinPairInterval verifyPair81At057 (joinPairInterval verifyPair81At058 verifyPair81At059))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At060 verifyPair81At061) (joinPairInterval verifyPair81At062 (joinPairInterval verifyPair81At063 verifyPair81At064))) (joinPairInterval (joinPairInterval verifyPair81At065 verifyPair81At066) (joinPairInterval verifyPair81At067 (joinPairInterval verifyPair81At068 verifyPair81At069)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair81At070 verifyPair81At071) (joinPairInterval verifyPair81At072 (joinPairInterval verifyPair81At073 verifyPair81At074))) (joinPairInterval (joinPairInterval verifyPair81At075 (joinPairInterval verifyPair81At076 verifyPair81At077)) (joinPairInterval verifyPair81At078 (joinPairInterval verifyPair81At079 verifyPair81At080)))))))) r (Nat.zero_le r) hr hr

theorem pairSound231 : ∀ r < 231, PairBucketSound 231 r (pairsInput231 r) := by
  intro r hr
  exact ((joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At000 (joinPairInterval verifyPair231At001 verifyPair231At002)) (joinPairInterval (joinPairInterval verifyPair231At003 verifyPair231At004) (joinPairInterval verifyPair231At005 verifyPair231At006))) (joinPairInterval (joinPairInterval verifyPair231At007 (joinPairInterval verifyPair231At008 verifyPair231At009)) (joinPairInterval (joinPairInterval verifyPair231At010 verifyPair231At011) (joinPairInterval verifyPair231At012 verifyPair231At013)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At014 (joinPairInterval verifyPair231At015 verifyPair231At016)) (joinPairInterval (joinPairInterval verifyPair231At017 verifyPair231At018) (joinPairInterval verifyPair231At019 verifyPair231At020))) (joinPairInterval (joinPairInterval verifyPair231At021 (joinPairInterval verifyPair231At022 verifyPair231At023)) (joinPairInterval (joinPairInterval verifyPair231At024 verifyPair231At025) (joinPairInterval verifyPair231At026 verifyPair231At027))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At028 (joinPairInterval verifyPair231At029 verifyPair231At030)) (joinPairInterval (joinPairInterval verifyPair231At031 verifyPair231At032) (joinPairInterval verifyPair231At033 verifyPair231At034))) (joinPairInterval (joinPairInterval verifyPair231At035 (joinPairInterval verifyPair231At036 verifyPair231At037)) (joinPairInterval (joinPairInterval verifyPair231At038 verifyPair231At039) (joinPairInterval verifyPair231At040 verifyPair231At041)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At042 (joinPairInterval verifyPair231At043 verifyPair231At044)) (joinPairInterval (joinPairInterval verifyPair231At045 verifyPair231At046) (joinPairInterval verifyPair231At047 verifyPair231At048))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At049 verifyPair231At050) (joinPairInterval verifyPair231At051 verifyPair231At052)) (joinPairInterval (joinPairInterval verifyPair231At053 verifyPair231At054) (joinPairInterval verifyPair231At055 verifyPair231At056)))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At057 (joinPairInterval verifyPair231At058 verifyPair231At059)) (joinPairInterval (joinPairInterval verifyPair231At060 verifyPair231At061) (joinPairInterval verifyPair231At062 verifyPair231At063))) (joinPairInterval (joinPairInterval verifyPair231At064 (joinPairInterval verifyPair231At065 verifyPair231At066)) (joinPairInterval (joinPairInterval verifyPair231At067 verifyPair231At068) (joinPairInterval verifyPair231At069 verifyPair231At070)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At071 (joinPairInterval verifyPair231At072 verifyPair231At073)) (joinPairInterval (joinPairInterval verifyPair231At074 verifyPair231At075) (joinPairInterval verifyPair231At076 verifyPair231At077))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At078 verifyPair231At079) (joinPairInterval verifyPair231At080 verifyPair231At081)) (joinPairInterval (joinPairInterval verifyPair231At082 verifyPair231At083) (joinPairInterval verifyPair231At084 verifyPair231At085))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At086 (joinPairInterval verifyPair231At087 verifyPair231At088)) (joinPairInterval (joinPairInterval verifyPair231At089 verifyPair231At090) (joinPairInterval verifyPair231At091 verifyPair231At092))) (joinPairInterval (joinPairInterval verifyPair231At093 (joinPairInterval verifyPair231At094 verifyPair231At095)) (joinPairInterval (joinPairInterval verifyPair231At096 verifyPair231At097) (joinPairInterval verifyPair231At098 verifyPair231At099)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At100 (joinPairInterval verifyPair231At101 verifyPair231At102)) (joinPairInterval (joinPairInterval verifyPair231At103 verifyPair231At104) (joinPairInterval verifyPair231At105 verifyPair231At106))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At107 verifyPair231At108) (joinPairInterval verifyPair231At109 verifyPair231At110)) (joinPairInterval (joinPairInterval verifyPair231At111 verifyPair231At112) (joinPairInterval verifyPair231At113 verifyPair231At114))))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At115 (joinPairInterval verifyPair231At116 verifyPair231At117)) (joinPairInterval (joinPairInterval verifyPair231At118 verifyPair231At119) (joinPairInterval verifyPair231At120 verifyPair231At121))) (joinPairInterval (joinPairInterval verifyPair231At122 (joinPairInterval verifyPair231At123 verifyPair231At124)) (joinPairInterval (joinPairInterval verifyPair231At125 verifyPair231At126) (joinPairInterval verifyPair231At127 verifyPair231At128)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At129 (joinPairInterval verifyPair231At130 verifyPair231At131)) (joinPairInterval (joinPairInterval verifyPair231At132 verifyPair231At133) (joinPairInterval verifyPair231At134 verifyPair231At135))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At136 verifyPair231At137) (joinPairInterval verifyPair231At138 verifyPair231At139)) (joinPairInterval (joinPairInterval verifyPair231At140 verifyPair231At141) (joinPairInterval verifyPair231At142 verifyPair231At143))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At144 (joinPairInterval verifyPair231At145 verifyPair231At146)) (joinPairInterval (joinPairInterval verifyPair231At147 verifyPair231At148) (joinPairInterval verifyPair231At149 verifyPair231At150))) (joinPairInterval (joinPairInterval verifyPair231At151 (joinPairInterval verifyPair231At152 verifyPair231At153)) (joinPairInterval (joinPairInterval verifyPair231At154 verifyPair231At155) (joinPairInterval verifyPair231At156 verifyPair231At157)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At158 (joinPairInterval verifyPair231At159 verifyPair231At160)) (joinPairInterval (joinPairInterval verifyPair231At161 verifyPair231At162) (joinPairInterval verifyPair231At163 verifyPair231At164))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At165 verifyPair231At166) (joinPairInterval verifyPair231At167 verifyPair231At168)) (joinPairInterval (joinPairInterval verifyPair231At169 verifyPair231At170) (joinPairInterval verifyPair231At171 verifyPair231At172)))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At173 (joinPairInterval verifyPair231At174 verifyPair231At175)) (joinPairInterval (joinPairInterval verifyPair231At176 verifyPair231At177) (joinPairInterval verifyPair231At178 verifyPair231At179))) (joinPairInterval (joinPairInterval verifyPair231At180 (joinPairInterval verifyPair231At181 verifyPair231At182)) (joinPairInterval (joinPairInterval verifyPair231At183 verifyPair231At184) (joinPairInterval verifyPair231At185 verifyPair231At186)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At187 (joinPairInterval verifyPair231At188 verifyPair231At189)) (joinPairInterval (joinPairInterval verifyPair231At190 verifyPair231At191) (joinPairInterval verifyPair231At192 verifyPair231At193))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At194 verifyPair231At195) (joinPairInterval verifyPair231At196 verifyPair231At197)) (joinPairInterval (joinPairInterval verifyPair231At198 verifyPair231At199) (joinPairInterval verifyPair231At200 verifyPair231At201))))) (joinPairInterval (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At202 (joinPairInterval verifyPair231At203 verifyPair231At204)) (joinPairInterval (joinPairInterval verifyPair231At205 verifyPair231At206) (joinPairInterval verifyPair231At207 verifyPair231At208))) (joinPairInterval (joinPairInterval verifyPair231At209 (joinPairInterval verifyPair231At210 verifyPair231At211)) (joinPairInterval (joinPairInterval verifyPair231At212 verifyPair231At213) (joinPairInterval verifyPair231At214 verifyPair231At215)))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At216 (joinPairInterval verifyPair231At217 verifyPair231At218)) (joinPairInterval (joinPairInterval verifyPair231At219 verifyPair231At220) (joinPairInterval verifyPair231At221 verifyPair231At222))) (joinPairInterval (joinPairInterval (joinPairInterval verifyPair231At223 verifyPair231At224) (joinPairInterval verifyPair231At225 verifyPair231At226)) (joinPairInterval (joinPairInterval verifyPair231At227 verifyPair231At228) (joinPairInterval verifyPair231At229 verifyPair231At230))))))))) r (Nat.zero_le r) hr hr


end A271775MultiplicityBits

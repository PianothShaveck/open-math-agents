module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48Data2

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(324, false), (414, false), (436, true)] else
  bif i == 1 then [(324, false), (415, false), (437, true)] else
  bif i == 2 then [(324, false), (416, false), (438, true)] else
  bif i == 3 then [(324, false), (417, false), (439, true)] else
  bif i == 4 then [(324, false), (418, false), (440, true)] else
  bif i == 5 then [(324, false), (419, false), (441, true)] else
  bif i == 6 then [(324, false), (420, false), (442, true)] else
  bif i == 7 then [(324, false), (421, false), (443, true)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 8 then [(324, false), (422, false), (444, true)] else
  bif i == 9 then [(325, false), (426, true)] else
  bif i == 10 then [(325, false), (404, false), (427, true)] else
  bif i == 11 then [(325, false), (405, false), (428, true)] else
  bif i == 12 then [(325, false), (406, false), (429, true)] else
  bif i == 13 then [(325, false), (407, false), (430, true)] else
  bif i == 14 then [(325, false), (408, false), (431, true)] else
  bif i == 15 then [(325, false), (409, false), (432, true)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 8 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 16 then [(325, false), (410, false), (433, true)] else
  bif i == 17 then [(325, false), (411, false), (434, true)] else
  bif i == 18 then [(325, false), (412, false), (435, true)] else
  bif i == 19 then [(325, false), (413, false), (436, true)] else
  bif i == 20 then [(325, false), (414, false), (437, true)] else
  bif i == 21 then [(325, false), (415, false), (438, true)] else
  bif i == 22 then [(325, false), (416, false), (439, true)] else
  bif i == 23 then [(325, false), (417, false), (440, true)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 24 then [(325, false), (418, false), (441, true)] else
  bif i == 25 then [(325, false), (419, false), (442, true)] else
  bif i == 26 then [(325, false), (420, false), (443, true)] else
  bif i == 27 then [(325, false), (421, false), (444, true)] else
  bif i == 28 then [(325, false), (422, false), (445, true)] else
  bif i == 29 then [(326, false), (427, true)] else
  bif i == 30 then [(326, false), (404, false), (428, true)] else
  bif i == 31 then [(326, false), (405, false), (429, true)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 24 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 32 then [(326, false), (406, false), (430, true)] else
  bif i == 33 then [(326, false), (407, false), (431, true)] else
  bif i == 34 then [(326, false), (408, false), (432, true)] else
  bif i == 35 then [(326, false), (409, false), (433, true)] else
  bif i == 36 then [(326, false), (410, false), (434, true)] else
  bif i == 37 then [(326, false), (411, false), (435, true)] else
  bif i == 38 then [(326, false), (412, false), (436, true)] else
  bif i == 39 then [(326, false), (413, false), (437, true)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 40 then [(326, false), (414, false), (438, true)] else
  bif i == 41 then [(326, false), (415, false), (439, true)] else
  bif i == 42 then [(326, false), (416, false), (440, true)] else
  bif i == 43 then [(326, false), (417, false), (441, true)] else
  bif i == 44 then [(326, false), (418, false), (442, true)] else
  bif i == 45 then [(326, false), (419, false), (443, true)] else
  bif i == 46 then [(326, false), (420, false), (444, true)] else
  bif i == 47 then [(326, false), (421, false), (445, true)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 48 then [(326, false), (422, false), (446, true)] else
  bif i == 49 then [(327, false), (428, true)] else
  bif i == 50 then [(327, false), (404, false), (429, true)] else
  bif i == 51 then [(327, false), (405, false), (430, true)] else
  bif i == 52 then [(327, false), (406, false), (431, true)] else
  bif i == 53 then [(327, false), (407, false), (432, true)] else
  bif i == 54 then [(327, false), (408, false), (433, true)] else
  bif i == 55 then [(327, false), (409, false), (434, true)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 56 then [(327, false), (410, false), (435, true)] else
  bif i == 57 then [(327, false), (411, false), (436, true)] else
  bif i == 58 then [(327, false), (412, false), (437, true)] else
  bif i == 59 then [(327, false), (413, false), (438, true)] else
  bif i == 60 then [(327, false), (414, false), (439, true)] else
  bif i == 61 then [(327, false), (415, false), (440, true)] else
  bif i == 62 then [(327, false), (416, false), (441, true)] else
  bif i == 63 then [(327, false), (417, false), (442, true)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 48 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 32 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 64 then [(327, false), (418, false), (443, true)] else
  bif i == 65 then [(327, false), (419, false), (444, true)] else
  bif i == 66 then [(327, false), (420, false), (445, true)] else
  bif i == 67 then [(327, false), (421, false), (446, true)] else
  bif i == 68 then [(327, false), (422, false), (447, true)] else
  bif i == 69 then [(328, false), (429, true)] else
  bif i == 70 then [(328, false), (404, false), (430, true)] else
  bif i == 71 then [(328, false), (405, false), (431, true)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 72 then [(328, false), (406, false), (432, true)] else
  bif i == 73 then [(328, false), (407, false), (433, true)] else
  bif i == 74 then [(328, false), (408, false), (434, true)] else
  bif i == 75 then [(328, false), (409, false), (435, true)] else
  bif i == 76 then [(328, false), (410, false), (436, true)] else
  bif i == 77 then [(328, false), (411, false), (437, true)] else
  bif i == 78 then [(328, false), (412, false), (438, true)] else
  bif i == 79 then [(328, false), (413, false), (439, true)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 80 then [(328, false), (414, false), (440, true)] else
  bif i == 81 then [(328, false), (415, false), (441, true)] else
  bif i == 82 then [(328, false), (416, false), (442, true)] else
  bif i == 83 then [(328, false), (417, false), (443, true)] else
  bif i == 84 then [(328, false), (418, false), (444, true)] else
  bif i == 85 then [(328, false), (419, false), (445, true)] else
  bif i == 86 then [(328, false), (420, false), (446, true)] else
  bif i == 87 then [(328, false), (421, false), (447, true)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 88 then [(328, false), (422, false), (448, true)] else
  bif i == 89 then [(329, false), (430, true)] else
  bif i == 90 then [(329, false), (404, false), (431, true)] else
  bif i == 91 then [(329, false), (405, false), (432, true)] else
  bif i == 92 then [(329, false), (406, false), (433, true)] else
  bif i == 93 then [(329, false), (407, false), (434, true)] else
  bif i == 94 then [(329, false), (408, false), (435, true)] else
  bif i == 95 then [(329, false), (409, false), (436, true)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 80 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 96 then [(329, false), (410, false), (437, true)] else
  bif i == 97 then [(329, false), (411, false), (438, true)] else
  bif i == 98 then [(329, false), (412, false), (439, true)] else
  bif i == 99 then [(329, false), (413, false), (440, true)] else
  bif i == 100 then [(329, false), (414, false), (441, true)] else
  bif i == 101 then [(329, false), (415, false), (442, true)] else
  bif i == 102 then [(329, false), (416, false), (443, true)] else
  bif i == 103 then [(329, false), (417, false), (444, true)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 104 then [(329, false), (418, false), (445, true)] else
  bif i == 105 then [(329, false), (419, false), (446, true)] else
  bif i == 106 then [(329, false), (420, false), (447, true)] else
  bif i == 107 then [(329, false), (421, false), (448, true)] else
  bif i == 108 then [(329, false), (422, false)] else
  bif i == 109 then [(330, false), (431, true)] else
  bif i == 110 then [(330, false), (404, false), (432, true)] else
  bif i == 111 then [(330, false), (405, false), (433, true)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 104 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 112 then [(330, false), (406, false), (434, true)] else
  bif i == 113 then [(330, false), (407, false), (435, true)] else
  bif i == 114 then [(330, false), (408, false), (436, true)] else
  bif i == 115 then [(330, false), (409, false), (437, true)] else
  bif i == 116 then [(330, false), (410, false), (438, true)] else
  bif i == 117 then [(330, false), (411, false), (439, true)] else
  bif i == 118 then [(330, false), (412, false), (440, true)] else
  bif i == 119 then [(330, false), (413, false), (441, true)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 120 then [(330, false), (414, false), (442, true)] else
  bif i == 121 then [(330, false), (415, false), (443, true)] else
  bif i == 122 then [(330, false), (416, false), (444, true)] else
  bif i == 123 then [(330, false), (417, false), (445, true)] else
  bif i == 124 then [(330, false), (418, false), (446, true)] else
  bif i == 125 then [(330, false), (419, false), (447, true)] else
  bif i == 126 then [(330, false), (420, false), (448, true)] else
  bif i == 127 then [(330, false), (421, false)] else
  []

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  bif i.blt 120 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  bif i.blt 112 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  bif i.blt 96 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  bif i.blt 64 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  bif i == 128 then [(331, false), (432, true)] else
  bif i == 129 then [(331, false), (404, false), (433, true)] else
  bif i == 130 then [(331, false), (405, false), (434, true)] else
  bif i == 131 then [(331, false), (406, false), (435, true)] else
  bif i == 132 then [(331, false), (407, false), (436, true)] else
  bif i == 133 then [(331, false), (408, false), (437, true)] else
  bif i == 134 then [(331, false), (409, false), (438, true)] else
  bif i == 135 then [(331, false), (410, false), (439, true)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 136 then [(331, false), (411, false), (440, true)] else
  bif i == 137 then [(331, false), (412, false), (441, true)] else
  bif i == 138 then [(331, false), (413, false), (442, true)] else
  bif i == 139 then [(331, false), (414, false), (443, true)] else
  bif i == 140 then [(331, false), (415, false), (444, true)] else
  bif i == 141 then [(331, false), (416, false), (445, true)] else
  bif i == 142 then [(331, false), (417, false), (446, true)] else
  bif i == 143 then [(331, false), (418, false), (447, true)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 144 then [(331, false), (419, false), (448, true)] else
  bif i == 145 then [(331, false), (420, false)] else
  bif i == 146 then [(332, false), (433, true)] else
  bif i == 147 then [(332, false), (404, false), (434, true)] else
  bif i == 148 then [(332, false), (405, false), (435, true)] else
  bif i == 149 then [(332, false), (406, false), (436, true)] else
  bif i == 150 then [(332, false), (407, false), (437, true)] else
  bif i == 151 then [(332, false), (408, false), (438, true)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 152 then [(332, false), (409, false), (439, true)] else
  bif i == 153 then [(332, false), (410, false), (440, true)] else
  bif i == 154 then [(332, false), (411, false), (441, true)] else
  bif i == 155 then [(332, false), (412, false), (442, true)] else
  bif i == 156 then [(332, false), (413, false), (443, true)] else
  bif i == 157 then [(332, false), (414, false), (444, true)] else
  bif i == 158 then [(332, false), (415, false), (445, true)] else
  bif i == 159 then [(332, false), (416, false), (446, true)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 152 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 144 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 160 then [(332, false), (417, false), (447, true)] else
  bif i == 161 then [(332, false), (418, false), (448, true)] else
  bif i == 162 then [(332, false), (419, false)] else
  bif i == 163 then [(333, false), (434, true)] else
  bif i == 164 then [(333, false), (404, false), (435, true)] else
  bif i == 165 then [(333, false), (405, false), (436, true)] else
  bif i == 166 then [(333, false), (406, false), (437, true)] else
  bif i == 167 then [(333, false), (407, false), (438, true)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 168 then [(333, false), (408, false), (439, true)] else
  bif i == 169 then [(333, false), (409, false), (440, true)] else
  bif i == 170 then [(333, false), (410, false), (441, true)] else
  bif i == 171 then [(333, false), (411, false), (442, true)] else
  bif i == 172 then [(333, false), (412, false), (443, true)] else
  bif i == 173 then [(333, false), (413, false), (444, true)] else
  bif i == 174 then [(333, false), (414, false), (445, true)] else
  bif i == 175 then [(333, false), (415, false), (446, true)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 176 then [(333, false), (416, false), (447, true)] else
  bif i == 177 then [(333, false), (417, false), (448, true)] else
  bif i == 178 then [(333, false), (418, false)] else
  bif i == 179 then [(334, false), (435, true)] else
  bif i == 180 then [(334, false), (404, false), (436, true)] else
  bif i == 181 then [(334, false), (405, false), (437, true)] else
  bif i == 182 then [(334, false), (406, false), (438, true)] else
  bif i == 183 then [(334, false), (407, false), (439, true)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 184 then [(334, false), (408, false), (440, true)] else
  bif i == 185 then [(334, false), (409, false), (441, true)] else
  bif i == 186 then [(334, false), (410, false), (442, true)] else
  bif i == 187 then [(334, false), (411, false), (443, true)] else
  bif i == 188 then [(334, false), (412, false), (444, true)] else
  bif i == 189 then [(334, false), (413, false), (445, true)] else
  bif i == 190 then [(334, false), (414, false), (446, true)] else
  bif i == 191 then [(334, false), (415, false), (447, true)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 192 then [(334, false), (416, false), (448, true)] else
  bif i == 193 then [(334, false), (417, false)] else
  bif i == 194 then [(335, false), (436, true)] else
  bif i == 195 then [(335, false), (404, false), (437, true)] else
  bif i == 196 then [(335, false), (405, false), (438, true)] else
  bif i == 197 then [(335, false), (406, false), (439, true)] else
  bif i == 198 then [(335, false), (407, false), (440, true)] else
  bif i == 199 then [(335, false), (408, false), (441, true)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 200 then [(335, false), (409, false), (442, true)] else
  bif i == 201 then [(335, false), (410, false), (443, true)] else
  bif i == 202 then [(335, false), (411, false), (444, true)] else
  bif i == 203 then [(335, false), (412, false), (445, true)] else
  bif i == 204 then [(335, false), (413, false), (446, true)] else
  bif i == 205 then [(335, false), (414, false), (447, true)] else
  bif i == 206 then [(335, false), (415, false), (448, true)] else
  bif i == 207 then [(335, false), (416, false)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 208 then [(336, false), (437, true)] else
  bif i == 209 then [(336, false), (404, false), (438, true)] else
  bif i == 210 then [(336, false), (405, false), (439, true)] else
  bif i == 211 then [(336, false), (406, false), (440, true)] else
  bif i == 212 then [(336, false), (407, false), (441, true)] else
  bif i == 213 then [(336, false), (408, false), (442, true)] else
  bif i == 214 then [(336, false), (409, false), (443, true)] else
  bif i == 215 then [(336, false), (410, false), (444, true)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 216 then [(336, false), (411, false), (445, true)] else
  bif i == 217 then [(336, false), (412, false), (446, true)] else
  bif i == 218 then [(336, false), (413, false), (447, true)] else
  bif i == 219 then [(336, false), (414, false), (448, true)] else
  bif i == 220 then [(336, false), (415, false)] else
  bif i == 221 then [(337, false), (438, true)] else
  bif i == 222 then [(337, false), (404, false), (439, true)] else
  bif i == 223 then [(337, false), (405, false), (440, true)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 216 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 208 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 224 then [(337, false), (406, false), (441, true)] else
  bif i == 225 then [(337, false), (407, false), (442, true)] else
  bif i == 226 then [(337, false), (408, false), (443, true)] else
  bif i == 227 then [(337, false), (409, false), (444, true)] else
  bif i == 228 then [(337, false), (410, false), (445, true)] else
  bif i == 229 then [(337, false), (411, false), (446, true)] else
  bif i == 230 then [(337, false), (412, false), (447, true)] else
  bif i == 231 then [(337, false), (413, false), (448, true)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 232 then [(337, false), (414, false)] else
  bif i == 233 then [(338, false), (439, true)] else
  bif i == 234 then [(338, false), (404, false), (440, true)] else
  bif i == 235 then [(338, false), (405, false), (441, true)] else
  bif i == 236 then [(338, false), (406, false), (442, true)] else
  bif i == 237 then [(338, false), (407, false), (443, true)] else
  bif i == 238 then [(338, false), (408, false), (444, true)] else
  bif i == 239 then [(338, false), (409, false), (445, true)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 240 then [(338, false), (410, false), (446, true)] else
  bif i == 241 then [(338, false), (411, false), (447, true)] else
  bif i == 242 then [(338, false), (412, false), (448, true)] else
  bif i == 243 then [(338, false), (413, false)] else
  bif i == 244 then [(339, false), (440, true)] else
  bif i == 245 then [(339, false), (404, false), (441, true)] else
  bif i == 246 then [(339, false), (405, false), (442, true)] else
  bif i == 247 then [(339, false), (406, false), (443, true)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 248 then [(339, false), (407, false), (444, true)] else
  bif i == 249 then [(339, false), (408, false), (445, true)] else
  bif i == 250 then [(339, false), (409, false), (446, true)] else
  bif i == 251 then [(339, false), (410, false), (447, true)] else
  bif i == 252 then [(339, false), (411, false), (448, true)] else
  bif i == 253 then [(339, false), (412, false)] else
  bif i == 254 then [(340, false), (441, true)] else
  bif i == 255 then [(340, false), (404, false), (442, true)] else
  []

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  bif i.blt 248 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  bif i.blt 240 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  bif i.blt 224 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  bif i.blt 192 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i.blt 128 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  bif i == 256 then [(340, false), (405, false), (443, true)] else
  bif i == 257 then [(340, false), (406, false), (444, true)] else
  bif i == 258 then [(340, false), (407, false), (445, true)] else
  bif i == 259 then [(340, false), (408, false), (446, true)] else
  bif i == 260 then [(340, false), (409, false), (447, true)] else
  bif i == 261 then [(340, false), (410, false), (448, true)] else
  bif i == 262 then [(340, false), (411, false)] else
  bif i == 263 then [(423, false), (449, true)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 264 then [(424, false), (450, true)] else
  bif i == 265 then [(425, false), (451, true)] else
  bif i == 266 then [(426, false), (452, true)] else
  bif i == 267 then [(427, false), (453, true)] else
  bif i == 268 then [(428, false), (454, true)] else
  bif i == 269 then [(429, false), (455, true)] else
  bif i == 270 then [(430, false), (456, true)] else
  bif i == 271 then [(431, false), (457, true)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 272 then [(432, false), (458, true)] else
  bif i == 273 then [(433, false), (459, true)] else
  bif i == 274 then [(434, false), (460, true)] else
  bif i == 275 then [(435, false), (461, true)] else
  bif i == 276 then [(436, false), (462, true)] else
  bif i == 277 then [(437, false), (463, true)] else
  bif i == 278 then [(438, false), (464, true)] else
  bif i == 279 then [(439, false), (465, true)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 280 then [(440, false), (466, true)] else
  bif i == 281 then [(441, false), (467, true)] else
  bif i == 282 then [(442, false), (468, true)] else
  bif i == 283 then [(443, false), (469, true)] else
  bif i == 284 then [(444, false), (470, true)] else
  bif i == 285 then [(445, false), (471, true)] else
  bif i == 286 then [(446, false), (472, true)] else
  bif i == 287 then [(447, false), (473, true)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 272 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 288 then [(448, false), (474, true)] else
  bif i == 289 then [(233, false), (449, true)] else
  bif i == 290 then [(233, false), (423, false), (450, true)] else
  bif i == 291 then [(233, false), (424, false), (451, true)] else
  bif i == 292 then [(233, false), (425, false), (452, true)] else
  bif i == 293 then [(233, false), (426, false), (453, true)] else
  bif i == 294 then [(233, false), (427, false), (454, true)] else
  bif i == 295 then [(233, false), (428, false), (455, true)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 296 then [(233, false), (429, false), (456, true)] else
  bif i == 297 then [(233, false), (430, false), (457, true)] else
  bif i == 298 then [(233, false), (431, false), (458, true)] else
  bif i == 299 then [(233, false), (432, false), (459, true)] else
  bif i == 300 then [(233, false), (433, false), (460, true)] else
  bif i == 301 then [(233, false), (434, false), (461, true)] else
  bif i == 302 then [(233, false), (435, false), (462, true)] else
  bif i == 303 then [(233, false), (436, false), (463, true)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 304 then [(233, false), (437, false), (464, true)] else
  bif i == 305 then [(233, false), (438, false), (465, true)] else
  bif i == 306 then [(233, false), (439, false), (466, true)] else
  bif i == 307 then [(233, false), (440, false), (467, true)] else
  bif i == 308 then [(233, false), (441, false), (468, true)] else
  bif i == 309 then [(233, false), (442, false), (469, true)] else
  bif i == 310 then [(233, false), (443, false), (470, true)] else
  bif i == 311 then [(233, false), (444, false), (471, true)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 312 then [(233, false), (445, false), (472, true)] else
  bif i == 313 then [(233, false), (446, false), (473, true)] else
  bif i == 314 then [(233, false), (447, false), (474, true)] else
  bif i == 315 then [(233, false), (448, false)] else
  bif i == 316 then [(234, false), (450, true)] else
  bif i == 317 then [(234, false), (423, false), (451, true)] else
  bif i == 318 then [(234, false), (424, false), (452, true)] else
  bif i == 319 then [(234, false), (425, false), (453, true)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 304 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 288 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 320 then [(234, false), (426, false), (454, true)] else
  bif i == 321 then [(234, false), (427, false), (455, true)] else
  bif i == 322 then [(234, false), (428, false), (456, true)] else
  bif i == 323 then [(234, false), (429, false), (457, true)] else
  bif i == 324 then [(234, false), (430, false), (458, true)] else
  bif i == 325 then [(234, false), (431, false), (459, true)] else
  bif i == 326 then [(234, false), (432, false), (460, true)] else
  bif i == 327 then [(234, false), (433, false), (461, true)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 328 then [(234, false), (434, false), (462, true)] else
  bif i == 329 then [(234, false), (435, false), (463, true)] else
  bif i == 330 then [(234, false), (436, false), (464, true)] else
  bif i == 331 then [(234, false), (437, false), (465, true)] else
  bif i == 332 then [(234, false), (438, false), (466, true)] else
  bif i == 333 then [(234, false), (439, false), (467, true)] else
  bif i == 334 then [(234, false), (440, false), (468, true)] else
  bif i == 335 then [(234, false), (441, false), (469, true)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 328 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 336 then [(234, false), (442, false), (470, true)] else
  bif i == 337 then [(234, false), (443, false), (471, true)] else
  bif i == 338 then [(234, false), (444, false), (472, true)] else
  bif i == 339 then [(234, false), (445, false), (473, true)] else
  bif i == 340 then [(234, false), (446, false), (474, true)] else
  bif i == 341 then [(234, false), (447, false)] else
  bif i == 342 then [(235, false), (451, true)] else
  bif i == 343 then [(235, false), (423, false), (452, true)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 344 then [(235, false), (424, false), (453, true)] else
  bif i == 345 then [(235, false), (425, false), (454, true)] else
  bif i == 346 then [(235, false), (426, false), (455, true)] else
  bif i == 347 then [(235, false), (427, false), (456, true)] else
  bif i == 348 then [(235, false), (428, false), (457, true)] else
  bif i == 349 then [(235, false), (429, false), (458, true)] else
  bif i == 350 then [(235, false), (430, false), (459, true)] else
  bif i == 351 then [(235, false), (431, false), (460, true)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 344 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 352 then [(235, false), (432, false), (461, true)] else
  bif i == 353 then [(235, false), (433, false), (462, true)] else
  bif i == 354 then [(235, false), (434, false), (463, true)] else
  bif i == 355 then [(235, false), (435, false), (464, true)] else
  bif i == 356 then [(235, false), (436, false), (465, true)] else
  bif i == 357 then [(235, false), (437, false), (466, true)] else
  bif i == 358 then [(235, false), (438, false), (467, true)] else
  bif i == 359 then [(235, false), (439, false), (468, true)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 360 then [(235, false), (440, false), (469, true)] else
  bif i == 361 then [(235, false), (441, false), (470, true)] else
  bif i == 362 then [(235, false), (442, false), (471, true)] else
  bif i == 363 then [(235, false), (443, false), (472, true)] else
  bif i == 364 then [(235, false), (444, false), (473, true)] else
  bif i == 365 then [(235, false), (445, false), (474, true)] else
  bif i == 366 then [(235, false), (446, false)] else
  bif i == 367 then [(236, false), (452, true)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 360 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 368 then [(236, false), (423, false), (453, true)] else
  bif i == 369 then [(236, false), (424, false), (454, true)] else
  bif i == 370 then [(236, false), (425, false), (455, true)] else
  bif i == 371 then [(236, false), (426, false), (456, true)] else
  bif i == 372 then [(236, false), (427, false), (457, true)] else
  bif i == 373 then [(236, false), (428, false), (458, true)] else
  bif i == 374 then [(236, false), (429, false), (459, true)] else
  bif i == 375 then [(236, false), (430, false), (460, true)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 376 then [(236, false), (431, false), (461, true)] else
  bif i == 377 then [(236, false), (432, false), (462, true)] else
  bif i == 378 then [(236, false), (433, false), (463, true)] else
  bif i == 379 then [(236, false), (434, false), (464, true)] else
  bif i == 380 then [(236, false), (435, false), (465, true)] else
  bif i == 381 then [(236, false), (436, false), (466, true)] else
  bif i == 382 then [(236, false), (437, false), (467, true)] else
  bif i == 383 then [(236, false), (438, false), (468, true)] else
  []

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  bif i.blt 376 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  bif i.blt 368 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  bif i.blt 352 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  bif i.blt 320 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  bif i == 384 then [(236, false), (439, false), (469, true)] else
  bif i == 385 then [(236, false), (440, false), (470, true)] else
  bif i == 386 then [(236, false), (441, false), (471, true)] else
  bif i == 387 then [(236, false), (442, false), (472, true)] else
  bif i == 388 then [(236, false), (443, false), (473, true)] else
  bif i == 389 then [(236, false), (444, false), (474, true)] else
  bif i == 390 then [(236, false), (445, false)] else
  bif i == 391 then [(237, false), (453, true)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 392 then [(237, false), (423, false), (454, true)] else
  bif i == 393 then [(237, false), (424, false), (455, true)] else
  bif i == 394 then [(237, false), (425, false), (456, true)] else
  bif i == 395 then [(237, false), (426, false), (457, true)] else
  bif i == 396 then [(237, false), (427, false), (458, true)] else
  bif i == 397 then [(237, false), (428, false), (459, true)] else
  bif i == 398 then [(237, false), (429, false), (460, true)] else
  bif i == 399 then [(237, false), (430, false), (461, true)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 400 then [(237, false), (431, false), (462, true)] else
  bif i == 401 then [(237, false), (432, false), (463, true)] else
  bif i == 402 then [(237, false), (433, false), (464, true)] else
  bif i == 403 then [(237, false), (434, false), (465, true)] else
  bif i == 404 then [(237, false), (435, false), (466, true)] else
  bif i == 405 then [(237, false), (436, false), (467, true)] else
  bif i == 406 then [(237, false), (437, false), (468, true)] else
  bif i == 407 then [(237, false), (438, false), (469, true)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 408 then [(237, false), (439, false), (470, true)] else
  bif i == 409 then [(237, false), (440, false), (471, true)] else
  bif i == 410 then [(237, false), (441, false), (472, true)] else
  bif i == 411 then [(237, false), (442, false), (473, true)] else
  bif i == 412 then [(237, false), (443, false), (474, true)] else
  bif i == 413 then [(237, false), (444, false)] else
  bif i == 414 then [(238, false), (454, true)] else
  bif i == 415 then [(238, false), (423, false), (455, true)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 400 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 416 then [(238, false), (424, false), (456, true)] else
  bif i == 417 then [(238, false), (425, false), (457, true)] else
  bif i == 418 then [(238, false), (426, false), (458, true)] else
  bif i == 419 then [(238, false), (427, false), (459, true)] else
  bif i == 420 then [(238, false), (428, false), (460, true)] else
  bif i == 421 then [(238, false), (429, false), (461, true)] else
  bif i == 422 then [(238, false), (430, false), (462, true)] else
  bif i == 423 then [(238, false), (431, false), (463, true)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 424 then [(238, false), (432, false), (464, true)] else
  bif i == 425 then [(238, false), (433, false), (465, true)] else
  bif i == 426 then [(238, false), (434, false), (466, true)] else
  bif i == 427 then [(238, false), (435, false), (467, true)] else
  bif i == 428 then [(238, false), (436, false), (468, true)] else
  bif i == 429 then [(238, false), (437, false), (469, true)] else
  bif i == 430 then [(238, false), (438, false), (470, true)] else
  bif i == 431 then [(238, false), (439, false), (471, true)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 424 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 432 then [(238, false), (440, false), (472, true)] else
  bif i == 433 then [(238, false), (441, false), (473, true)] else
  bif i == 434 then [(238, false), (442, false), (474, true)] else
  bif i == 435 then [(238, false), (443, false)] else
  bif i == 436 then [(239, false), (455, true)] else
  bif i == 437 then [(239, false), (423, false), (456, true)] else
  bif i == 438 then [(239, false), (424, false), (457, true)] else
  bif i == 439 then [(239, false), (425, false), (458, true)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 440 then [(239, false), (426, false), (459, true)] else
  bif i == 441 then [(239, false), (427, false), (460, true)] else
  bif i == 442 then [(239, false), (428, false), (461, true)] else
  bif i == 443 then [(239, false), (429, false), (462, true)] else
  bif i == 444 then [(239, false), (430, false), (463, true)] else
  bif i == 445 then [(239, false), (431, false), (464, true)] else
  bif i == 446 then [(239, false), (432, false), (465, true)] else
  bif i == 447 then [(239, false), (433, false), (466, true)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 440 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 416 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 448 then [(239, false), (434, false), (467, true)] else
  bif i == 449 then [(239, false), (435, false), (468, true)] else
  bif i == 450 then [(239, false), (436, false), (469, true)] else
  bif i == 451 then [(239, false), (437, false), (470, true)] else
  bif i == 452 then [(239, false), (438, false), (471, true)] else
  bif i == 453 then [(239, false), (439, false), (472, true)] else
  bif i == 454 then [(239, false), (440, false), (473, true)] else
  bif i == 455 then [(239, false), (441, false), (474, true)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 456 then [(239, false), (442, false)] else
  bif i == 457 then [(240, false), (456, true)] else
  bif i == 458 then [(240, false), (423, false), (457, true)] else
  bif i == 459 then [(240, false), (424, false), (458, true)] else
  bif i == 460 then [(240, false), (425, false), (459, true)] else
  bif i == 461 then [(240, false), (426, false), (460, true)] else
  bif i == 462 then [(240, false), (427, false), (461, true)] else
  bif i == 463 then [(240, false), (428, false), (462, true)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 456 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 464 then [(240, false), (429, false), (463, true)] else
  bif i == 465 then [(240, false), (430, false), (464, true)] else
  bif i == 466 then [(240, false), (431, false), (465, true)] else
  bif i == 467 then [(240, false), (432, false), (466, true)] else
  bif i == 468 then [(240, false), (433, false), (467, true)] else
  bif i == 469 then [(240, false), (434, false), (468, true)] else
  bif i == 470 then [(240, false), (435, false), (469, true)] else
  bif i == 471 then [(240, false), (436, false), (470, true)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 472 then [(240, false), (437, false), (471, true)] else
  bif i == 473 then [(240, false), (438, false), (472, true)] else
  bif i == 474 then [(240, false), (439, false), (473, true)] else
  bif i == 475 then [(240, false), (440, false), (474, true)] else
  bif i == 476 then [(240, false), (441, false)] else
  bif i == 477 then [(241, false), (457, true)] else
  bif i == 478 then [(241, false), (423, false), (458, true)] else
  bif i == 479 then [(241, false), (424, false), (459, true)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 480 then [(241, false), (425, false), (460, true)] else
  bif i == 481 then [(241, false), (426, false), (461, true)] else
  bif i == 482 then [(241, false), (427, false), (462, true)] else
  bif i == 483 then [(241, false), (428, false), (463, true)] else
  bif i == 484 then [(241, false), (429, false), (464, true)] else
  bif i == 485 then [(241, false), (430, false), (465, true)] else
  bif i == 486 then [(241, false), (431, false), (466, true)] else
  bif i == 487 then [(241, false), (432, false), (467, true)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 488 then [(241, false), (433, false), (468, true)] else
  bif i == 489 then [(241, false), (434, false), (469, true)] else
  bif i == 490 then [(241, false), (435, false), (470, true)] else
  bif i == 491 then [(241, false), (436, false), (471, true)] else
  bif i == 492 then [(241, false), (437, false), (472, true)] else
  bif i == 493 then [(241, false), (438, false), (473, true)] else
  bif i == 494 then [(241, false), (439, false), (474, true)] else
  bif i == 495 then [(241, false), (440, false)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 496 then [(242, false), (458, true)] else
  bif i == 497 then [(242, false), (423, false), (459, true)] else
  bif i == 498 then [(242, false), (424, false), (460, true)] else
  bif i == 499 then [(242, false), (425, false), (461, true)] else
  bif i == 500 then [(242, false), (426, false), (462, true)] else
  bif i == 501 then [(242, false), (427, false), (463, true)] else
  bif i == 502 then [(242, false), (428, false), (464, true)] else
  bif i == 503 then [(242, false), (429, false), (465, true)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 504 then [(242, false), (430, false), (466, true)] else
  bif i == 505 then [(242, false), (431, false), (467, true)] else
  bif i == 506 then [(242, false), (432, false), (468, true)] else
  bif i == 507 then [(242, false), (433, false), (469, true)] else
  bif i == 508 then [(242, false), (434, false), (470, true)] else
  bif i == 509 then [(242, false), (435, false), (471, true)] else
  bif i == 510 then [(242, false), (436, false), (472, true)] else
  bif i == 511 then [(242, false), (437, false), (473, true)] else
  []

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  bif i.blt 504 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  bif i.blt 496 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  bif i.blt 480 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  bif i.blt 448 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i.blt 384 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 256 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  bif i == 512 then [(242, false), (438, false), (474, true)] else
  bif i == 513 then [(242, false), (439, false)] else
  bif i == 514 then [(243, false), (459, true)] else
  bif i == 515 then [(243, false), (423, false), (460, true)] else
  bif i == 516 then [(243, false), (424, false), (461, true)] else
  bif i == 517 then [(243, false), (425, false), (462, true)] else
  bif i == 518 then [(243, false), (426, false), (463, true)] else
  bif i == 519 then [(243, false), (427, false), (464, true)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 520 then [(243, false), (428, false), (465, true)] else
  bif i == 521 then [(243, false), (429, false), (466, true)] else
  bif i == 522 then [(243, false), (430, false), (467, true)] else
  bif i == 523 then [(243, false), (431, false), (468, true)] else
  bif i == 524 then [(243, false), (432, false), (469, true)] else
  bif i == 525 then [(243, false), (433, false), (470, true)] else
  bif i == 526 then [(243, false), (434, false), (471, true)] else
  bif i == 527 then [(243, false), (435, false), (472, true)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 528 then [(243, false), (436, false), (473, true)] else
  bif i == 529 then [(243, false), (437, false), (474, true)] else
  bif i == 530 then [(243, false), (438, false)] else
  bif i == 531 then [(244, false), (460, true)] else
  bif i == 532 then [(244, false), (423, false), (461, true)] else
  bif i == 533 then [(244, false), (424, false), (462, true)] else
  bif i == 534 then [(244, false), (425, false), (463, true)] else
  bif i == 535 then [(244, false), (426, false), (464, true)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 536 then [(244, false), (427, false), (465, true)] else
  bif i == 537 then [(244, false), (428, false), (466, true)] else
  bif i == 538 then [(244, false), (429, false), (467, true)] else
  bif i == 539 then [(244, false), (430, false), (468, true)] else
  bif i == 540 then [(244, false), (431, false), (469, true)] else
  bif i == 541 then [(244, false), (432, false), (470, true)] else
  bif i == 542 then [(244, false), (433, false), (471, true)] else
  bif i == 543 then [(244, false), (434, false), (472, true)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 536 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 544 then [(244, false), (435, false), (473, true)] else
  bif i == 545 then [(244, false), (436, false), (474, true)] else
  bif i == 546 then [(244, false), (437, false)] else
  bif i == 547 then [(245, false), (461, true)] else
  bif i == 548 then [(245, false), (423, false), (462, true)] else
  bif i == 549 then [(245, false), (424, false), (463, true)] else
  bif i == 550 then [(245, false), (425, false), (464, true)] else
  bif i == 551 then [(245, false), (426, false), (465, true)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 552 then [(245, false), (427, false), (466, true)] else
  bif i == 553 then [(245, false), (428, false), (467, true)] else
  bif i == 554 then [(245, false), (429, false), (468, true)] else
  bif i == 555 then [(245, false), (430, false), (469, true)] else
  bif i == 556 then [(245, false), (431, false), (470, true)] else
  bif i == 557 then [(245, false), (432, false), (471, true)] else
  bif i == 558 then [(245, false), (433, false), (472, true)] else
  bif i == 559 then [(245, false), (434, false), (473, true)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 552 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 560 then [(245, false), (435, false), (474, true)] else
  bif i == 561 then [(245, false), (436, false)] else
  bif i == 562 then [(246, false), (462, true)] else
  bif i == 563 then [(246, false), (423, false), (463, true)] else
  bif i == 564 then [(246, false), (424, false), (464, true)] else
  bif i == 565 then [(246, false), (425, false), (465, true)] else
  bif i == 566 then [(246, false), (426, false), (466, true)] else
  bif i == 567 then [(246, false), (427, false), (467, true)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 568 then [(246, false), (428, false), (468, true)] else
  bif i == 569 then [(246, false), (429, false), (469, true)] else
  bif i == 570 then [(246, false), (430, false), (470, true)] else
  bif i == 571 then [(246, false), (431, false), (471, true)] else
  bif i == 572 then [(246, false), (432, false), (472, true)] else
  bif i == 573 then [(246, false), (433, false), (473, true)] else
  bif i == 574 then [(246, false), (434, false), (474, true)] else
  bif i == 575 then [(246, false), (435, false)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 576 then [(247, false), (463, true)] else
  bif i == 577 then [(247, false), (423, false), (464, true)] else
  bif i == 578 then [(247, false), (424, false), (465, true)] else
  bif i == 579 then [(247, false), (425, false), (466, true)] else
  bif i == 580 then [(247, false), (426, false), (467, true)] else
  bif i == 581 then [(247, false), (427, false), (468, true)] else
  bif i == 582 then [(247, false), (428, false), (469, true)] else
  bif i == 583 then [(247, false), (429, false), (470, true)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 584 then [(247, false), (430, false), (471, true)] else
  bif i == 585 then [(247, false), (431, false), (472, true)] else
  bif i == 586 then [(247, false), (432, false), (473, true)] else
  bif i == 587 then [(247, false), (433, false), (474, true)] else
  bif i == 588 then [(247, false), (434, false)] else
  bif i == 589 then [(248, false), (464, true)] else
  bif i == 590 then [(248, false), (423, false), (465, true)] else
  bif i == 591 then [(248, false), (424, false), (466, true)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 584 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 592 then [(248, false), (425, false), (467, true)] else
  bif i == 593 then [(248, false), (426, false), (468, true)] else
  bif i == 594 then [(248, false), (427, false), (469, true)] else
  bif i == 595 then [(248, false), (428, false), (470, true)] else
  bif i == 596 then [(248, false), (429, false), (471, true)] else
  bif i == 597 then [(248, false), (430, false), (472, true)] else
  bif i == 598 then [(248, false), (431, false), (473, true)] else
  bif i == 599 then [(248, false), (432, false), (474, true)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 600 then [(248, false), (433, false)] else
  bif i == 601 then [(249, false), (465, true)] else
  bif i == 602 then [(249, false), (423, false), (466, true)] else
  bif i == 603 then [(249, false), (424, false), (467, true)] else
  bif i == 604 then [(249, false), (425, false), (468, true)] else
  bif i == 605 then [(249, false), (426, false), (469, true)] else
  bif i == 606 then [(249, false), (427, false), (470, true)] else
  bif i == 607 then [(249, false), (428, false), (471, true)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 600 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 592 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 608 then [(249, false), (429, false), (472, true)] else
  bif i == 609 then [(249, false), (430, false), (473, true)] else
  bif i == 610 then [(249, false), (431, false), (474, true)] else
  bif i == 611 then [(249, false), (432, false)] else
  bif i == 612 then [(250, false), (466, true)] else
  bif i == 613 then [(250, false), (423, false), (467, true)] else
  bif i == 614 then [(250, false), (424, false), (468, true)] else
  bif i == 615 then [(250, false), (425, false), (469, true)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 616 then [(250, false), (426, false), (470, true)] else
  bif i == 617 then [(250, false), (427, false), (471, true)] else
  bif i == 618 then [(250, false), (428, false), (472, true)] else
  bif i == 619 then [(250, false), (429, false), (473, true)] else
  bif i == 620 then [(250, false), (430, false), (474, true)] else
  bif i == 621 then [(250, false), (431, false)] else
  bif i == 622 then [(251, false), (467, true)] else
  bif i == 623 then [(251, false), (423, false), (468, true)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 624 then [(251, false), (424, false), (469, true)] else
  bif i == 625 then [(251, false), (425, false), (470, true)] else
  bif i == 626 then [(251, false), (426, false), (471, true)] else
  bif i == 627 then [(251, false), (427, false), (472, true)] else
  bif i == 628 then [(251, false), (428, false), (473, true)] else
  bif i == 629 then [(251, false), (429, false), (474, true)] else
  bif i == 630 then [(251, false), (430, false)] else
  bif i == 631 then [(252, false), (468, true)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 632 then [(252, false), (423, false), (469, true)] else
  bif i == 633 then [(252, false), (424, false), (470, true)] else
  bif i == 634 then [(252, false), (425, false), (471, true)] else
  bif i == 635 then [(252, false), (426, false), (472, true)] else
  bif i == 636 then [(252, false), (427, false), (473, true)] else
  bif i == 637 then [(252, false), (428, false), (474, true)] else
  bif i == 638 then [(252, false), (429, false)] else
  bif i == 639 then [(253, false), (469, true)] else
  []

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  bif i.blt 632 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  bif i.blt 624 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  bif i.blt 608 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  bif i.blt 576 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  bif i == 640 then [(253, false), (423, false), (470, true)] else
  bif i == 641 then [(253, false), (424, false), (471, true)] else
  bif i == 642 then [(253, false), (425, false), (472, true)] else
  bif i == 643 then [(253, false), (426, false), (473, true)] else
  bif i == 644 then [(253, false), (427, false), (474, true)] else
  bif i == 645 then [(253, false), (428, false)] else
  bif i == 646 then [(254, false), (470, true)] else
  bif i == 647 then [(254, false), (423, false), (471, true)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 648 then [(254, false), (424, false), (472, true)] else
  bif i == 649 then [(254, false), (425, false), (473, true)] else
  bif i == 650 then [(254, false), (426, false), (474, true)] else
  bif i == 651 then [(254, false), (427, false)] else
  bif i == 652 then [(255, false), (471, true)] else
  bif i == 653 then [(255, false), (423, false), (472, true)] else
  bif i == 654 then [(255, false), (424, false), (473, true)] else
  bif i == 655 then [(255, false), (425, false), (474, true)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 648 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 656 then [(255, false), (426, false)] else
  bif i == 657 then [(256, false), (472, true)] else
  bif i == 658 then [(256, false), (423, false), (473, true)] else
  bif i == 659 then [(256, false), (424, false), (474, true)] else
  bif i == 660 then [(256, false), (425, false)] else
  bif i == 661 then [(257, false), (473, true)] else
  bif i == 662 then [(257, false), (423, false), (474, true)] else
  bif i == 663 then [(257, false), (424, false)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 664 then [(258, false), (474, true)] else
  bif i == 665 then [(258, false), (423, false)] else
  bif i == 666 then [(199, true)] else
  bif i == 667 then [(204, true)] else
  bif i == 668 then [(187, true)] else
  bif i == 669 then [(205, true)] else
  bif i == 670 then [(279, true)] else
  bif i == 671 then [(295, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 664 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 656 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 672 then [(292, true), (300, true)] else
  bif i == 673 then [(290, true), (53, false), (300, true)] else
  bif i == 674 then [(263, true), (49, false), (46, false), (275, true)] else
  bif i == 675 then [(274, true)] else
  bif i == 676 then [(32, true), (305, true), (49, false), (48, false), (280, true), (201, true)] else
  bif i == 677 then [(296, true), (280, true), (309, true), (201, true)] else
  bif i == 678 then [(302, true), (290, true), (280, true), (198, true)] else
  bif i == 679 then [(290, true), (308, true), (280, true), (198, true)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 680 then [(304, false), (290, false), (308, true), (288, false), (45, false), (42, false), (39, false), (315, true)] else
  bif i == 681 then [(300, true), (304, true)] else
  bif i == 682 then [(280, true), (315, true), (201, true)] else
  bif i == 683 then [(312, true)] else
  bif i == 684 then [(45, false), (39, false), (46, false), (47, false), (48, false), (291, true), (276, true), (54, false), (55, false), (301, true)] else
  bif i == 685 then [(42, true), (45, true), (39, false), (46, false), (47, false), (291, true), (281, true), (55, false), (53, false), (301, true)] else
  bif i == 686 then [(43, true), (42, false), (45, true), (46, false), (48, false), (281, true)] else
  bif i == 687 then [(39, false), (46, false), (47, false), (48, false), (291, true), (281, true), (54, false), (55, false), (53, false), (301, true)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 680 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 688 then [(45, true), (275, true), (40, false), (46, false), (48, false)] else
  bif i == 689 then [(304, true), (290, false), (314, true), (326, true)] else
  bif i == 690 then [(42, true), (271, false), (39, false), (281, true)] else
  bif i == 691 then [(52, false), (46, false), (48, false), (49, false), (50, false), (308, true)] else
  bif i == 692 then [(52, true), (46, true), (48, false), (49, false), (50, false), (314, true)] else
  bif i == 693 then [(45, true), (40, false), (275, true), (42, false)] else
  bif i == 694 then [(119, true)] else
  bif i == 695 then [(124, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 696 then [(133, true)] else
  bif i == 697 then [(95, true)] else
  bif i == 698 then [(134, true)] else
  bif i == 699 then [(90, true)] else
  bif i == 700 then [(96, true), (8, true)] else
  bif i == 701 then [(361, true)] else
  bif i == 702 then [(404, true)] else
  bif i == 703 then [(389, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 696 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 688 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 672 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 704 then [(394, true)] else
  bif i == 705 then [(405, true)] else
  bif i == 706 then [(377, true)] else
  bif i == 707 then [(395, true)] else
  bif i == 708 then [(406, true)] else
  bif i == 709 then [(370, true), (374, true)] else
  bif i == 710 then [(108, true), (13, false)] else
  bif i == 711 then [(166, true), (27, false)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 712 then [(172, true), (27, false), (151, true)] else
  bif i == 713 then [(125, true), (18, false)] else
  bif i == 714 then [(24, true), (22, true), (32, false), (185, true), (168, true), (35, false), (27, false), (19, false)] else
  bif i == 715 then [(161, true), (24, false), (22, true), (188, true), (173, true), (27, false), (18, false)] else
  bif i == 716 then [(22, true), (32, false), (188, true), (173, true), (35, false), (27, false), (151, true)] else
  bif i == 717 then [(307, true)] else
  bif i == 718 then [(313, true)] else
  bif i == 719 then [(324, true)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 712 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 720 then [(344, false), (356, false), (66, true), (53, false), (410, true), (56, true), (49, false), (61, false)] else
  bif i == 721 then [(396, true), (370, false), (55, false), (72, true), (49, false), (61, false)] else
  bif i == 722 then [(382, true), (374, true)] else
  bif i == 723 then [(70, false), (363, true), (55, false), (63, true), (67, false), (65, false), (50, false), (61, false)] else
  bif i == 724 then [(58, true), (363, true), (351, false), (68, false), (65, false)] else
  bif i == 725 then [(172, true), (27, false)] else
  bif i == 726 then [(57, true), (64, false), (58, false), (363, true), (353, false), (62, false)] else
  bif i == 727 then [(387, false), (58, false), (397, true), (74, false), (62, false)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 728 then [(136, true), (18, false), (19, false)] else
  bif i == 729 then [(117, false), (13, true), (138, true), (112, false), (11, true), (106, false), (108, false)] else
  bif i == 730 then [(23, true), (30, false), (28, false), (167, true)] else
  bif i == 731 then [(33, true), (30, false), (28, false), (200, true)] else
  bif i == 732 then [(92, true), (9, false), (1, false), (3, false), (4, true), (8, true)] else
  bif i == 733 then [(314, true), (292, false), (39, false), (43, false), (54, true), (304, false)] else
  bif i == 734 then [(349, false), (365, true), (64, true), (341, false), (59, true), (43, false), (48, false), (53, false)] else
  bif i == 735 then [(125, true), (97, true), (23, false), (31, false), (29, false), (24, false)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 728 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 720 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 736 then [(136, true), (23, false), (31, false), (29, false), (32, false), (24, false)] else
  bif i == 737 then [(362, true), (61, true)] else
  bif i == 738 then [(345, true), (55, false), (59, false)] else
  bif i == 739 then [(288, true), (269, true), (43, false)] else
  bif i == 740 then [(363, true), (353, false), (341, false), (53, false), (57, false), (55, false)] else
  bif i == 741 then [(382, true), (58, false), (378, true), (62, false), (54, false)] else
  bif i == 742 then [(372, false), (378, true), (351, true)] else
  bif i == 743 then [(370, true), (353, true)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 744 then [(136, true), (75, false), (15, false)] else
  bif i == 745 then [(97, true), (85, false), (9, false), (12, false), (75, false), (15, false)] else
  bif i == 746 then [(50, true), (40, false), (296, true), (43, false), (37, false)] else
  bif i == 747 then [(155, true), (117, true), (10, false), (5, false), (0, false), (18, false)] else
  bif i == 748 then [(396, true), (370, false), (386, false)] else
  bif i == 749 then [(136, true), (10, true), (83, false), (125, false)] else
  bif i == 750 then [(27, true), (32, false), (188, true), (181, true)] else
  bif i == 751 then [(96, true), (87, false)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 744 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 752 then [(118, false), (138, true), (104, false)] else
  bif i == 753 then [(167, true), (27, false), (22, true)] else
  bif i == 754 then [(21, true), (156, true), (16, false), (12, false), (14, false)] else
  bif i == 755 then [(96, true), (23, false), (18, false), (13, false)] else
  bif i == 756 then [(356, true)] else
  bif i == 757 then [(263, true), (41, false)] else
  bif i == 758 then [(172, true), (151, false)] else
  bif i == 759 then [(166, true), (21, false)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 760 then [(83, true), (1, false), (77, true)] else
  bif i == 761 then [(23, true), (168, true), (25, true), (20, false), (18, false)] else
  bif i == 762 then [(79, false), (96, true)] else
  bif i == 763 then [(80, false), (97, true)] else
  bif i == 764 then [(81, false), (98, true)] else
  bif i == 765 then [(82, false), (99, true)] else
  bif i == 766 then [(108, false), (125, true)] else
  bif i == 767 then [(109, false), (126, true)] else
  []

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  bif i.blt 760 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  bif i.blt 752 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  bif i.blt 736 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  bif i.blt 704 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i.blt 640 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  bif i == 768 then [(110, false), (127, true)] else
  bif i == 769 then [(111, false), (128, true)] else
  bif i == 770 then [(125, false), (135, true)] else
  bif i == 771 then [(126, false), (136, true)] else
  bif i == 772 then [(127, false), (137, true)] else
  bif i == 773 then [(128, false), (138, true)] else
  bif i == 774 then [(129, false), (139, true)] else
  bif i == 775 then [(130, false), (140, true)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 776 then [(131, false), (141, true)] else
  bif i == 777 then [(96, false), (135, true)] else
  bif i == 778 then [(97, false), (136, true)] else
  bif i == 779 then [(137, true), (98, false)] else
  bif i == 780 then [(99, false), (138, true)] else
  bif i == 781 then [(100, false), (139, true)] else
  bif i == 782 then [(101, false), (140, true)] else
  bif i == 783 then [(200, false), (206, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 776 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 784 then [(201, false), (207, true)] else
  bif i == 785 then [(202, false), (208, true)] else
  bif i == 786 then [(203, false), (209, true)] else
  bif i == 787 then [(206, true), (188, false)] else
  bif i == 788 then [(189, false), (207, true)] else
  bif i == 789 then [(190, false), (208, true)] else
  bif i == 790 then [(191, false), (209, true)] else
  bif i == 791 then [(216, true), (171, false)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 792 then [(217, true), (172, false)] else
  bif i == 793 then [(218, true), (173, false)] else
  bif i == 794 then [(219, true), (174, false)] else
  bif i == 795 then [(219, true), (175, false)] else
  bif i == 796 then [(220, true), (175, false)] else
  bif i == 797 then [(220, true), (176, false)] else
  bif i == 798 then [(221, true), (176, false)] else
  bif i == 799 then [(221, true), (177, false)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 792 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 800 then [(222, true), (177, false)] else
  bif i == 801 then [(178, false), (223, true)] else
  bif i == 802 then [(179, false), (224, true)] else
  bif i == 803 then [(222, false), (242, true)] else
  bif i == 804 then [(221, false), (242, true)] else
  bif i == 805 then [(222, false), (243, true)] else
  bif i == 806 then [(223, false), (244, true)] else
  bif i == 807 then [(224, false), (245, true)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 808 then [(227, false), (248, true)] else
  bif i == 809 then [(263, false), (280, true)] else
  bif i == 810 then [(281, true), (264, false)] else
  bif i == 811 then [(282, true), (265, false)] else
  bif i == 812 then [(266, false), (283, true)] else
  bif i == 813 then [(308, false), (314, true)] else
  bif i == 814 then [(309, false), (315, true)] else
  bif i == 815 then [(310, false), (316, true)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 808 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 816 then [(311, false), (317, true)] else
  bif i == 817 then [(314, true), (296, false)] else
  bif i == 818 then [(315, true), (297, false)] else
  bif i == 819 then [(316, true), (298, false)] else
  bif i == 820 then [(299, false), (317, true)] else
  bif i == 821 then [(314, false), (325, true)] else
  bif i == 822 then [(315, false), (326, true)] else
  bif i == 823 then [(316, false), (327, true)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 824 then [(317, false), (328, true)] else
  bif i == 825 then [(318, false), (329, true)] else
  bif i == 826 then [(319, false), (330, true)] else
  bif i == 827 then [(320, false), (331, true)] else
  bif i == 828 then [(321, false), (332, true)] else
  bif i == 829 then [(325, true), (280, false)] else
  bif i == 830 then [(326, true), (281, false)] else
  bif i == 831 then [(282, false), (326, true)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 824 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 800 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 832 then [(327, true), (282, false)] else
  bif i == 833 then [(283, false), (327, true)] else
  bif i == 834 then [(283, false), (328, true)] else
  bif i == 835 then [(284, false), (329, true)] else
  bif i == 836 then [(285, false), (330, true)] else
  bif i == 837 then [(286, false), (331, true)] else
  bif i == 838 then [(287, false), (332, true)] else
  bif i == 839 then [(362, true), (345, false)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 840 then [(363, true), (346, false)] else
  bif i == 841 then [(364, true), (347, false)] else
  bif i == 842 then [(348, false), (365, true)] else
  bif i == 843 then [(390, false), (396, true)] else
  bif i == 844 then [(391, false), (397, true)] else
  bif i == 845 then [(392, false), (398, true)] else
  bif i == 846 then [(393, false), (399, true)] else
  bif i == 847 then [(378, false), (396, true)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 848 then [(379, false), (397, true)] else
  bif i == 849 then [(380, false), (398, true)] else
  bif i == 850 then [(381, false), (399, true)] else
  bif i == 851 then [(396, false), (407, true)] else
  bif i == 852 then [(397, false), (408, true)] else
  bif i == 853 then [(398, false), (409, true)] else
  bif i == 854 then [(399, false), (410, true)] else
  bif i == 855 then [(400, false), (411, true)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 856 then [(362, false), (407, true)] else
  bif i == 857 then [(363, false), (407, true)] else
  bif i == 858 then [(363, false), (408, true)] else
  bif i == 859 then [(364, false), (408, true)] else
  bif i == 860 then [(364, false), (409, true)] else
  bif i == 861 then [(365, false), (409, true)] else
  bif i == 862 then [(365, false), (410, true)] else
  bif i == 863 then [(366, false), (410, true)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 856 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 848 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 864 then [(366, false), (411, true)] else
  bif i == 865 then [(367, false), (412, true)] else
  bif i == 866 then [(368, false), (413, true)] else
  bif i == 867 then [(410, false), (432, true)] else
  bif i == 868 then [(411, false), (433, true)] else
  bif i == 869 then [(412, false), (434, true)] else
  bif i == 870 then [(413, false), (435, true)] else
  bif i == 871 then [(432, true), (328, false)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 872 then [(433, true), (329, false)] else
  bif i == 873 then [(432, true), (330, false)] else
  bif i == 874 then [(434, true), (330, false)] else
  bif i == 875 then [(331, false), (434, true)] else
  bif i == 876 then [(331, false), (435, true)] else
  bif i == 877 then [(332, false), (434, true)] else
  bif i == 878 then [(332, false), (435, true)] else
  bif i == 879 then [(332, false), (436, true)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 880 then [(333, false), (435, true)] else
  bif i == 881 then [(333, false), (436, true)] else
  bif i == 882 then [(333, false), (437, true)] else
  bif i == 883 then [(334, false), (438, true)] else
  bif i == 884 then [(335, false), (439, true)] else
  bif i == 885 then [(344, false), (66, true), (61, false), (53, false), (56, true), (410, true), (49, false)] else
  bif i == 886 then [(345, true), (55, false)] else
  bif i == 887 then [(346, true), (59, true), (302, true)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 888 then [(108, true), (15, false), (137, true), (20, false), (116, false)] else
  bif i == 889 then [(12, false), (10, false), (9, false), (15, false), (85, false), (97, true), (20, false)] else
  bif i == 890 then [(75, true), (77, true), (9, false), (8, true), (92, true)] else
  bif i == 891 then [(77, true), (9, false), (8, true), (97, true)] else
  bif i == 892 then [(43, true), (38, false), (277, true), (42, true), (35, false), (32, false), (45, true)] else
  bif i == 893 then [(60, true), (357, true), (52, false), (58, false), (55, false)] else
  bif i == 894 then [(59, false), (47, false), (51, false), (357, true), (60, false), (58, false), (55, false)] else
  bif i == 895 then [(68, true), (397, true), (59, false), (54, false), (48, false), (67, true), (351, true), (60, false)] else
  []

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  bif i.blt 888 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  bif i.blt 880 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  bif i.blt 864 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  bif i.blt 832 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  bif i == 896 then [(308, true), (51, true), (56, false), (55, false)] else
  bif i == 897 then [(156, true), (18, true), (151, false), (159, true)] else
  bif i == 898 then [(328, true), (269, true), (265, false), (267, false), (292, false)] else
  bif i == 899 then [(397, true), (371, false), (386, false)] else
  bif i == 900 then [(328, true), (265, false), (267, false), (292, false)] else
  bif i == 901 then [(408, true), (74, false), (72, false), (71, false), (61, true), (345, false)] else
  bif i == 902 then [(164, true), (18, false), (20, false), (25, true), (22, false)] else
  bif i == 903 then [(97, true), (0, true), (87, false)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 904 then [(7, true), (12, false), (4, false), (88, true), (10, false)] else
  bif i == 905 then [(16, true), (1, false), (9, false), (120, true), (5, false)] else
  bif i == 906 then [(34, true), (200, true), (30, false), (27, false), (39, false)] else
  bif i == 907 then [(121, true), (23, false), (11, false), (16, true), (20, false), (13, true)] else
  bif i == 908 then [(15, true), (23, false), (122, true), (11, false), (16, true), (20, false), (13, true)] else
  bif i == 909 then [(98, true), (88, false), (77, false), (15, false), (10, false), (20, false)] else
  bif i == 910 then [(314, true), (304, false), (288, false)] else
  bif i == 911 then [(349, false), (372, false), (62, true), (409, true), (345, false)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 904 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 912 then [(346, true), (61, false), (268, true), (57, true), (54, false), (51, false), (46, false), (50, false)] else
  bif i == 913 then [(346, false), (62, true), (344, true), (409, true), (304, true), (292, true)] else
  bif i == 914 then [(62, true), (268, true), (409, true), (51, false), (304, true), (46, false), (292, true)] else
  bif i == 915 then [(347, true), (58, true), (62, false), (57, true), (53, false), (50, false)] else
  bif i == 916 then [(351, true), (378, true), (59, false), (54, false), (49, false)] else
  bif i == 917 then [(410, true), (59, false), (347, false), (62, false), (54, false), (49, false)] else
  bif i == 918 then [(378, true), (64, false), (69, true)] else
  bif i == 919 then [(121, true), (109, true), (13, true), (32, false), (15, true), (24, false), (19, false), (22, false), (29, false), (27, false)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 920 then [(121, false), (127, true), (138, true), (42, false), (32, false), (19, false), (35, false), (22, false), (27, false)] else
  bif i == 921 then [(13, true), (121, true), (127, true), (32, false), (15, true), (24, false), (19, false), (22, false), (29, false), (27, false)] else
  bif i == 922 then [(25, true), (32, false), (35, false), (29, false), (167, true)] else
  bif i == 923 then [(91, true), (7, true), (0, false), (2, false)] else
  bif i == 924 then [(304, true), (341, true)] else
  bif i == 925 then [(173, true), (25, false), (20, true), (163, false), (22, false), (24, false)] else
  bif i == 926 then [(13, false), (117, true), (9, false), (11, false), (19, false), (25, false), (22, false)] else
  bif i == 927 then [(1, false), (98, true), (5, true), (7, true), (15, false), (29, false), (22, false)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 920 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 912 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(98, true), (5, true), (7, true), (15, false), (10, false), (29, false), (22, false)] else
  bif i == 929 then [(264, true), (39, true), (42, false), (44, false), (36, false)] else
  bif i == 930 then [(362, true), (314, true), (41, false)] else
  bif i == 931 then [(288, false), (314, true), (44, false), (267, true)] else
  bif i == 932 then [(172, true), (50, false), (34, false), (24, false), (42, false)] else
  bif i == 933 then [(364, true), (346, false), (343, false), (351, false), (52, false), (47, false), (56, true), (42, false)] else
  bif i == 934 then [(188, true), (32, false), (31, true), (34, false), (36, false)] else
  bif i == 935 then [(125, true), (14, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 936 then [(185, false), (190, true), (220, true), (22, true), (155, false), (28, true)] else
  bif i == 937 then [(118, false), (128, true), (14, true)] else
  bif i == 938 then [(116, false), (126, true), (14, true)] else
  bif i == 939 then [(136, true), (55, false), (14, true), (29, false), (42, false)] else
  bif i == 940 then [(396, true), (59, false), (72, true), (52, false), (45, false)] else
  bif i == 941 then [(396, true), (62, false), (72, true), (61, false), (55, false), (49, false)] else
  bif i == 942 then [(189, true), (27, true), (32, false), (31, true), (34, false), (36, false)] else
  bif i == 943 then [(159, false), (153, false), (42, false), (173, true), (34, false), (50, false)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(26, true), (22, false), (20, true), (173, true)] else
  bif i == 945 then [(20, true), (42, false), (173, true), (34, false), (50, false)] else
  bif i == 946 then [(18, true), (159, true), (156, true)] else
  bif i == 947 then [(18, true), (163, false), (173, true)] else
  bif i == 948 then [(378, true), (358, true), (372, false), (62, true), (50, false), (45, false), (55, false)] else
  bif i == 949 then [(6, true), (7, true), (12, false), (85, false), (0, false), (92, true), (16, false)] else
  bif i == 950 then [(276, false), (332, true), (407, true), (39, true)] else
  bif i == 951 then [(196, true), (259, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 952 then [(171, true)] else
  bif i == 953 then [(216, true)] else
  bif i == 954 then [(21, true), (23, true), (173, true), (24, false), (18, false)] else
  bif i == 955 then [(25, true), (23, true), (173, true), (18, false)] else
  bif i == 956 then [(136, true), (2, true)] else
  bif i == 957 then [(173, true), (20, true), (151, false)] else
  bif i == 958 then [(188, true), (30, true), (25, false), (23, false)] else
  bif i == 959 then [(125, true), (6, true), (98, true), (77, false), (20, false)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 960 then [(6, true), (137, true), (2, true), (20, false)] else
  bif i == 961 then [(116, true), (1, false), (3, false), (6, false), (109, true), (21, false)] else
  bif i == 962 then [(108, true), (0, false), (3, false), (6, false)] else
  bif i == 963 then [(9, false), (13, false), (117, true), (0, false), (1, false), (3, false), (6, false), (107, true), (21, false)] else
  bif i == 964 then [(80, true), (6, false), (126, true), (2, true), (21, false)] else
  bif i == 965 then [(10, false), (91, true), (13, false), (15, false), (75, true), (20, false)] else
  bif i == 966 then [(114, false), (91, true), (110, true), (11, true), (16, false), (75, true), (120, true), (20, false)] else
  bif i == 967 then [(12, false), (14, false), (15, false), (105, true), (91, true), (3, false), (0, false), (6, false), (20, false)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 968 then [(75, false), (120, false), (6, false), (138, true), (2, true), (21, false)] else
  bif i == 969 then [(12, false), (117, true), (14, false), (3, false), (91, true), (0, false), (1, false), (109, true), (6, false), (153, true)] else
  bif i == 970 then [(13, true), (121, true), (3, false), (91, true), (0, false), (1, false), (109, true), (6, false), (153, true)] else
  bif i == 971 then [(11, true), (3, false), (0, false), (109, true), (6, false)] else
  bif i == 972 then [(8, true), (3, false), (91, true), (6, false)] else
  bif i == 973 then [(109, true), (0, false), (17, true), (14, false), (118, true), (9, true), (8, false), (5, false), (20, false)] else
  bif i == 974 then [(0, false), (14, false), (118, true), (9, true), (8, false), (5, false), (11, false), (127, true), (20, false)] else
  bif i == 975 then [(14, false), (76, true), (9, true), (7, false), (8, false), (4, false), (5, false), (11, false), (87, false), (127, true), (138, true), (20, false)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 968 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 976 then [(126, true), (14, true), (9, true), (7, false), (4, false)] else
  bif i == 977 then [(120, true), (1, false), (0, false), (14, true), (9, true), (7, false), (8, false), (4, false), (110, true)] else
  bif i == 978 then [(91, true), (3, false), (11, false), (6, true), (138, true), (77, false), (20, false)] else
  bif i == 979 then [(108, true), (8, false), (11, false)] else
  bif i == 980 then [(8, true), (106, false), (6, true), (138, true), (2, true)] else
  bif i == 981 then [(88, false), (8, false), (11, true), (138, true), (77, false)] else
  bif i == 982 then [(91, false), (7, false), (8, false), (84, true), (11, true), (138, true), (2, true)] else
  bif i == 983 then [(0, false), (126, true), (3, false), (5, false), (138, true), (2, true), (20, false), (11, true)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 984 then [(75, false), (5, false), (98, true), (138, true), (2, true), (20, false), (11, true)] else
  bif i == 985 then [(3, false), (109, true), (0, false), (1, false), (5, false), (138, true), (2, true), (11, true)] else
  bif i == 986 then [(109, true), (5, false), (138, true), (2, true), (20, false), (11, true), (18, false)] else
  bif i == 987 then [(16, false), (91, true), (120, true), (75, true), (110, true), (20, false), (11, true), (151, true)] else
  bif i == 988 then [(5, false), (138, true), (2, true), (20, false), (11, true), (151, true)] else
  bif i == 989 then [(109, false), (138, true), (2, true), (20, false), (11, true), (151, true)] else
  bif i == 990 then [(97, true), (109, true), (83, false), (2, true), (11, true)] else
  bif i == 991 then [(91, true), (10, false), (12, false), (5, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 984 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 976 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 992 then [(6, true), (91, false), (88, true), (92, true), (138, true), (2, true), (11, true)] else
  bif i == 993 then [(138, true), (2, true), (20, false), (11, true), (151, true)] else
  bif i == 994 then [(188, true), (30, true), (23, false), (19, false), (35, false)] else
  bif i == 995 then [(116, true), (23, false), (21, false), (19, false)] else
  bif i == 996 then [(108, true), (113, true), (12, false), (16, false), (18, false)] else
  bif i == 997 then [(126, true), (9, true), (12, false), (16, false), (116, false), (18, false)] else
  bif i == 998 then [(121, true), (12, false), (115, false), (11, false)] else
  bif i == 999 then [(12, false), (115, false), (127, true), (21, false), (11, false), (18, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 1000 then [(2, true), (97, true), (137, true), (21, false), (17, false), (11, false)] else
  bif i == 1001 then [(188, true), (26, false), (182, false), (25, false)] else
  bif i == 1002 then [(159, true), (24, false), (20, false), (21, false)] else
  bif i == 1003 then [(104, false), (15, false), (126, true), (116, false)] else
  bif i == 1004 then [(5, true), (91, true), (2, false), (10, false)] else
  bif i == 1005 then [(127, true), (116, false), (12, true), (8, false), (5, false), (2, false), (104, false)] else
  bif i == 1006 then [(174, true), (164, false), (18, true)] else
  bif i == 1007 then [(283, true), (261, false), (267, false), (43, true), (16, false), (38, true), (30, false), (23, false)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 1008 then [(50, true), (45, false), (296, true)] else
  bif i == 1009 then [(408, true), (374, false), (349, false), (345, false), (362, false)] else
  bif i == 1010 then [(126, true), (104, false), (114, false), (108, false)] else
  bif i == 1011 then [(363, true), (349, false), (47, false), (51, false), (302, true)] else
  bif i == 1012 then [(221, true), (184, false), (157, false), (173, false), (201, false)] else
  bif i == 1013 then [(163, true), (159, true)] else
  bif i == 1014 then [(51, true), (46, false), (48, false), (50, false), (308, true)] else
  bif i == 1015 then [(96, true), (11, false), (10, false), (14, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 1016 then [(217, true), (206, false)] else
  bif i == 1017 then [(218, true), (207, false)] else
  bif i == 1018 then [(208, false), (219, true)] else
  bif i == 1019 then [(209, false), (220, true)] else
  bif i == 1020 then [(210, false), (221, true)] else
  bif i == 1021 then [(211, false), (222, true)] else
  bif i == 1022 then [(212, false), (223, true)] else
  bif i == 1023 then [(213, false), (224, true)] else
  []

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  bif i.blt 1016 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  bif i.blt 1008 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  bif i.blt 992 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  bif i.blt 960 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i.blt 896 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 768 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 512 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  bif i == 1024 then [(241, true), (138, false)] else
  bif i == 1025 then [(242, true), (139, false)] else
  bif i == 1026 then [(140, false), (243, true)] else
  bif i == 1027 then [(141, false), (244, true)] else
  bif i == 1028 then [(142, false), (245, true)] else
  bif i == 1029 then [(96, true), (11, false), (3, false), (14, false)] else
  bif i == 1030 then [(55, true), (46, false), (48, false), (50, false), (308, true)] else
  bif i == 1031 then [(288, false), (37, false), (41, false), (45, false), (314, true)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 1032 then [(53, true), (48, false), (46, false), (50, false), (308, true)] else
  bif i == 1033 then [(96, true), (9, false)] else
  bif i == 1034 then [(326, true), (290, false), (304, true), (280, false)] else
  bif i == 1035 then [(62, false), (347, true), (51, false), (50, false), (46, false), (304, true)] else
  bif i == 1036 then [(396, true), (382, false), (64, false), (59, false), (54, false)] else
  bif i == 1037 then [(282, true), (44, true), (41, false), (267, false), (40, true), (47, false)] else
  bif i == 1038 then [(8, true), (9, false), (11, false), (97, true), (138, true), (20, false), (3, false)] else
  bif i == 1039 then [(14, true), (11, false), (113, true), (17, false), (126, true), (9, false)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 1040 then [(151, true), (114, true), (20, false)] else
  bif i == 1041 then [(120, true), (18, false), (13, true), (114, true)] else
  bif i == 1042 then [(0, true), (97, true), (9, false), (10, false)] else
  bif i == 1043 then [(88, false), (97, true)] else
  bif i == 1044 then [(85, false), (5, true), (97, true), (9, false), (10, false)] else
  bif i == 1045 then [(11, true), (8, false), (126, true), (13, true), (10, false), (16, false)] else
  bif i == 1046 then [(89, false), (77, true), (98, true)] else
  bif i == 1047 then [(75, true), (2, false), (84, true), (15, false), (20, false), (3, false), (10, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 1048 then [(86, false), (98, true), (15, false), (20, false), (3, false), (10, false)] else
  bif i == 1049 then [(271, true), (288, true)] else
  bif i == 1050 then [(176, true), (185, true), (164, false), (24, false), (18, true), (22, true), (9, false), (16, false), (14, false), (2, false), (153, false)] else
  bif i == 1051 then [(162, false), (185, true), (176, true), (18, true), (22, true), (9, false), (16, false), (14, false), (2, false), (153, false)] else
  bif i == 1052 then [(157, true), (26, false), (185, true), (169, true), (161, false), (18, true), (22, true), (11, false), (9, false), (16, false), (14, false), (2, false), (20, true)] else
  bif i == 1053 then [(326, true), (288, true), (41, true)] else
  bif i == 1054 then [(296, true), (53, false), (272, true), (50, true), (63, false), (58, false)] else
  bif i == 1055 then [(25, true), (185, true), (31, false), (176, true), (18, true), (22, true), (11, false), (9, false), (16, false), (14, false), (2, false), (20, true)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1040 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 1056 then [(185, true), (25, true), (176, true), (18, true), (22, true), (11, false), (9, false), (16, false), (14, false), (2, false), (20, true)] else
  bif i == 1057 then [(407, true), (311, true)] else
  bif i == 1058 then [(44, true), (50, true), (53, false), (63, false), (272, true), (57, false), (58, false), (61, false), (294, true)] else
  bif i == 1059 then [(306, false), (316, true), (288, false)] else
  bif i == 1060 then [(280, true), (302, true), (49, false), (50, false), (364, true), (267, false)] else
  bif i == 1061 then [(160, false), (24, true), (31, false), (177, true), (25, true), (151, false), (11, false), (16, false), (20, true)] else
  bif i == 1062 then [(304, true), (346, true), (44, false), (38, false), (39, false), (43, false), (293, true)] else
  bif i == 1063 then [(290, false), (304, false), (45, false), (39, false), (42, false), (288, false), (315, true)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 1064 then [(304, true), (43, false), (363, true), (353, false), (47, false), (308, true)] else
  bif i == 1065 then [(363, true), (351, false), (50, false), (341, false), (53, false), (302, true)] else
  bif i == 1066 then [(288, true), (48, false), (269, true)] else
  bif i == 1067 then [(50, false), (303, true), (300, true), (346, true), (47, false), (53, false), (44, false)] else
  bif i == 1068 then [(308, false), (47, true), (296, false), (292, false), (269, true), (327, true), (41, true)] else
  bif i == 1069 then [(280, true), (51, false), (48, false), (45, false), (41, true)] else
  bif i == 1070 then [(315, true), (288, false), (305, false)] else
  bif i == 1071 then [(275, false), (305, false), (44, false), (281, true), (327, true)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 1072 then [(296, true), (290, false), (269, true)] else
  bif i == 1073 then [(64, true), (59, false), (357, true)] else
  bif i == 1074 then [(408, true), (302, true)] else
  bif i == 1075 then [(46, true), (292, false), (304, false), (37, false), (315, true), (42, false), (32, false)] else
  bif i == 1076 then [(45, false), (48, false), (304, false), (37, false), (39, false), (40, false), (315, true), (42, false), (43, false), (32, false)] else
  bif i == 1077 then [(108, true), (8, false)] else
  bif i == 1078 then [(87, false), (4, false), (83, false), (97, true)] else
  bif i == 1079 then [(79, true), (4, false)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 1080 then [(14, true), (120, true), (11, false), (7, false), (9, false)] else
  bif i == 1081 then [(166, true)] else
  bif i == 1082 then [(315, true), (296, false), (46, true), (304, false), (37, false), (42, false), (32, false)] else
  bif i == 1083 then [(73, true), (68, false), (390, true), (66, false)] else
  bif i == 1084 then [(409, true), (346, false), (59, false), (49, false), (54, false)] else
  bif i == 1085 then [(296, true), (48, true), (292, false), (42, false), (58, false), (54, false)] else
  bif i == 1086 then [(365, true), (344, false), (60, true), (57, true), (51, false), (46, false), (41, false)] else
  bif i == 1087 then [(120, false), (136, true)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1056 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 1088 then [(161, false), (176, true), (136, true), (96, true)] else
  bif i == 1089 then [(200, true), (32, true), (37, false)] else
  bif i == 1090 then [(188, true), (32, true), (27, true), (37, false), (46, false), (151, false), (20, true), (22, true), (16, false), (17, false), (11, false), (10, false), (223, true), (96, true)] else
  bif i == 1091 then [(34, true), (36, true), (188, false), (192, false), (46, false), (157, false), (159, false), (13, false), (223, true), (2, false)] else
  bif i == 1092 then [(176, true), (34, false), (167, false), (136, true), (96, true)] else
  bif i == 1093 then [(34, false), (192, false), (188, false), (32, false), (27, true), (37, false), (46, false), (223, true), (136, true), (96, true)] else
  bif i == 1094 then [(192, false), (188, false), (32, false), (27, true), (37, false), (46, false), (223, true), (136, true), (96, true)] else
  bif i == 1095 then [(164, false), (177, true), (136, true), (96, true)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 1096 then [(176, true), (163, false), (136, true), (96, true)] else
  bif i == 1097 then [(188, false), (32, false), (27, true), (37, false), (46, false), (223, true), (136, true), (96, true)] else
  bif i == 1098 then [(32, false), (27, true), (96, true), (37, false), (46, false), (223, true), (136, true)] else
  bif i == 1099 then [(37, false), (288, true), (223, true), (136, true), (96, true)] else
  bif i == 1100 then [(24, false), (188, false), (192, false), (46, false), (223, true), (136, true), (96, true)] else
  bif i == 1101 then [(188, false), (192, false), (46, false), (223, true), (136, true), (96, true)] else
  bif i == 1102 then [(302, true), (42, true), (28, false), (39, true), (273, false), (33, false), (26, false), (259, false), (47, false), (15, false), (437, true), (2, false)] else
  bif i == 1103 then [(28, true), (35, false), (33, false), (188, true)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1096 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 1104 then [(184, true), (27, false), (28, false)] else
  bif i == 1105 then [(378, true), (351, true), (61, false), (66, true)] else
  bif i == 1106 then [(314, true), (48, true), (52, true), (55, false), (47, false)] else
  bif i == 1107 then [(30, true), (35, false), (33, false), (188, true)] else
  bif i == 1108 then [(409, true), (372, false), (61, true), (62, true)] else
  bif i == 1109 then [(153, false), (23, true), (173, true), (219, true), (28, false)] else
  bif i == 1110 then [(167, true), (20, false), (23, true), (28, false)] else
  bif i == 1111 then [(192, false), (194, false), (14, false), (207, true), (180, false), (24, false), (19, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 1112 then [(138, true), (121, false), (106, false)] else
  bif i == 1113 then [(96, true), (14, false), (20, false), (26, false)] else
  bif i == 1114 then [(57, true), (353, false), (44, false), (52, false), (48, false), (363, true)] else
  bif i == 1115 then [(341, false), (54, false), (408, true)] else
  bif i == 1116 then [(59, false), (345, false), (378, true), (54, false), (408, true)] else
  bif i == 1117 then [(382, true), (345, false), (378, true), (54, false), (408, true)] else
  bif i == 1118 then [(374, false), (345, false), (378, true), (54, false), (408, true)] else
  bif i == 1119 then [(60, false), (68, false), (72, false), (58, false), (354, true), (56, false), (54, false)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1112 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 1120 then [(118, false), (127, true)] else
  bif i == 1121 then [(75, false), (2, true), (138, true), (108, false), (23, false), (33, false), (116, false), (43, false)] else
  bif i == 1122 then [(136, true), (125, false), (176, true), (163, false)] else
  bif i == 1123 then [(127, true), (117, false), (120, false), (10, true), (104, false), (97, true), (4, true), (0, false), (77, true)] else
  bif i == 1124 then [(117, false), (120, false), (10, true), (138, true), (104, false), (97, true), (4, true), (0, false), (77, true)] else
  bif i == 1125 then [(21, true), (114, true), (156, true)] else
  bif i == 1126 then [(396, true), (69, true), (73, true)] else
  bif i == 1127 then [(218, true), (14, false), (28, true), (18, true)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 1128 then [(36, true), (19, false), (197, true), (207, true), (24, false), (14, false), (180, false)] else
  bif i == 1129 then [(189, true), (31, true), (184, false), (33, false), (36, false), (24, false), (28, true)] else
  bif i == 1130 then [(275, true), (41, true), (46, false)] else
  bif i == 1131 then [(346, true), (56, true), (61, false), (60, false)] else
  bif i == 1132 then [(343, true), (57, false), (61, false), (60, false)] else
  bif i == 1133 then [(53, false), (68, true), (57, false), (379, true), (46, false), (74, false), (61, false), (60, false)] else
  bif i == 1134 then [(109, true), (8, false), (9, true), (16, false), (14, false)] else
  bif i == 1135 then [(188, true), (32, false), (27, true)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1128 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 1136 then [(89, false), (98, true)] else
  bif i == 1137 then [(280, true), (271, false)] else
  bif i == 1138 then [(408, true), (44, false), (50, false), (349, false), (343, false)] else
  bif i == 1139 then [(261, true), (41, false), (42, false), (43, false)] else
  bif i == 1140 then [(363, true), (56, false), (48, false), (59, true), (53, false), (43, false)] else
  bif i == 1141 then [(137, true), (108, false), (12, false), (117, false)] else
  bif i == 1142 then [(155, true), (20, false), (23, false), (22, false)] else
  bif i == 1143 then [(99, true), (7, true), (75, false), (6, true), (83, false), (23, false), (18, false), (13, false)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 1144 then [(127, true), (15, true), (27, false), (11, true), (32, false), (16, true), (22, false)] else
  bif i == 1145 then [(282, false), (53, true), (329, true), (434, true), (314, false), (288, false)] else
  bif i == 1146 then [(282, true), (271, false), (41, true), (261, false), (27, false), (32, false), (22, false)] else
  bif i == 1147 then [(75, false), (98, true), (6, true), (83, false), (13, false), (18, false), (23, false)] else
  bif i == 1148 then [(98, true), (6, true), (83, false), (13, false), (18, false), (25, false), (19, false), (23, false)] else
  bif i == 1149 then [(114, true), (19, false), (20, false), (18, false)] else
  bif i == 1150 then [(16, false), (11, true), (2, false), (110, true), (24, false), (23, false), (30, false), (28, false), (20, false)] else
  bif i == 1151 then [(282, false), (329, true), (53, true), (296, false), (434, true)] else
  []

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  bif i.blt 1144 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  bif i.blt 1136 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  bif i.blt 1120 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  bif i.blt 1088 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  bif i == 1152 then [(281, true), (45, true), (263, false), (261, true)] else
  bif i == 1153 then [(396, true), (51, false), (58, false), (66, true), (44, false)] else
  bif i == 1154 then [(61, true), (56, false), (357, true), (58, false), (54, false)] else
  bif i == 1155 then [(378, true), (61, false), (352, true), (58, false), (66, true), (55, false)] else
  bif i == 1156 then [(357, true), (351, false), (56, false), (58, false), (54, false)] else
  bif i == 1157 then [(292, true), (47, false), (49, false), (51, false)] else
  bif i == 1158 then [(308, true), (54, true), (49, false), (61, false), (58, false)] else
  bif i == 1159 then [(296, true), (49, false), (46, true), (51, false)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 1160 then [(53, true), (61, false), (58, false), (308, true), (305, true), (49, false)] else
  bif i == 1161 then [(136, true), (112, false), (28, false), (41, false), (54, false)] else
  bif i == 1162 then [(9, false), (15, false), (106, false), (137, true), (2, false), (20, false), (25, false)] else
  bif i == 1163 then [(15, false), (106, false), (137, true), (2, false), (20, false), (25, false)] else
  bif i == 1164 then [(109, false), (116, false), (137, true), (20, false), (26, false)] else
  bif i == 1165 then [(96, true), (15, true), (11, false), (12, false), (24, false), (23, false), (18, false), (20, false), (128, true)] else
  bif i == 1166 then [(106, true), (172, true), (21, false), (20, false), (138, true)] else
  bif i == 1167 then [(12, false), (121, true), (24, false), (17, true), (114, false), (18, false), (21, false), (20, false)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 1168 then [(96, true), (105, true), (116, false), (127, true), (18, false), (19, false), (25, false)] else
  bif i == 1169 then [(112, false), (114, false), (137, true), (18, false), (19, false), (21, false), (25, false)] else
  bif i == 1170 then [(126, true), (13, false), (114, false), (88, true), (18, false), (19, false), (21, false), (25, false), (26, false)] else
  bif i == 1171 then [(114, false), (137, true), (18, false), (19, false), (21, false), (25, false), (26, false)] else
  bif i == 1172 then [(104, false), (19, false), (16, true), (25, false), (137, true), (23, false), (20, false), (114, false), (18, false)] else
  bif i == 1173 then [(175, true), (158, false)] else
  bif i == 1174 then [(173, true), (156, false)] else
  bif i == 1175 then [(174, true), (157, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 1176 then [(172, true), (155, false)] else
  bif i == 1177 then [(114, false), (136, true)] else
  bif i == 1178 then [(284, false), (297, false), (300, false), (332, true), (437, true)] else
  bif i == 1179 then [(39, false), (273, false), (48, true), (263, false), (42, true), (33, false), (28, false), (437, true), (288, false), (25, false), (26, false), (15, false), (13, false), (17, false), (96, true)] else
  bif i == 1180 then [(300, false), (39, true), (273, false), (48, true), (259, false), (42, true), (33, false), (28, false), (437, true), (46, true), (25, false), (26, false), (15, false), (17, false), (2, false)] else
  bif i == 1181 then [(290, true), (300, true), (264, false), (332, true), (314, false), (273, false), (42, true), (33, false), (437, true), (288, false), (25, false), (17, false)] else
  bif i == 1182 then [(136, true), (15, false), (13, false), (12, false), (10, false), (16, false), (17, false), (11, false), (96, true), (125, false), (223, true), (207, false)] else
  bif i == 1183 then [(24, false), (332, true), (297, false), (52, false), (136, false), (15, false), (13, false), (12, false), (10, false), (16, false), (17, false), (11, false), (96, true), (223, true), (207, false)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1176 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 1184 then [(163, false), (154, false), (19, true), (13, false), (22, true), (96, true), (176, true)] else
  bif i == 1185 then [(300, true), (136, false), (15, false), (13, false), (12, false), (10, false), (16, false), (17, false), (11, false), (96, true), (223, true), (207, false)] else
  bif i == 1186 then [(126, true), (96, true), (104, false), (223, true), (207, false)] else
  bif i == 1187 then [(304, true), (364, true), (58, true), (44, false), (34, false), (24, false)] else
  bif i == 1188 then [(283, false), (330, true), (435, true), (296, false), (300, false)] else
  bif i == 1189 then [(259, true), (39, false), (194, true)] else
  bif i == 1190 then [(435, true), (283, false), (407, false), (296, false), (300, false)] else
  bif i == 1191 then [(263, true), (194, true)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 1192 then [(297, false), (316, true), (283, false), (436, true), (300, false)] else
  bif i == 1193 then [(59, true), (49, false), (363, true), (42, false), (35, false)] else
  bif i == 1194 then [(349, true), (57, false), (343, true)] else
  bif i == 1195 then [(349, false), (345, false), (58, false), (53, false), (408, true)] else
  bif i == 1196 then [(353, true), (60, false), (56, false), (58, false)] else
  bif i == 1197 then [(351, true), (60, false), (61, false), (378, true), (57, false)] else
  bif i == 1198 then [(37, true), (41, false), (264, true), (42, false)] else
  bif i == 1199 then [(315, true), (37, false), (57, false), (42, false), (46, true), (48, true), (288, false), (300, false)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1192 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 1200 then [(346, false), (343, true), (409, true), (349, false), (305, true)] else
  bif i == 1201 then [(343, true), (56, false), (63, true), (49, false), (409, true), (345, false), (54, false), (349, true)] else
  bif i == 1202 then [(59, true), (344, true), (60, true), (302, true), (409, true), (50, false)] else
  bif i == 1203 then [(342, false), (349, false), (409, true), (305, true)] else
  bif i == 1204 then [(341, false), (349, false), (408, true), (53, false)] else
  bif i == 1205 then [(349, false), (408, true), (53, false), (47, false), (50, false)] else
  bif i == 1206 then [(60, false), (396, true), (54, false), (55, false), (48, false), (50, false), (42, false)] else
  bif i == 1207 then [(56, true), (345, false), (52, false), (47, false), (342, true), (53, false), (349, false), (48, false), (409, true), (42, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 1208 then [(57, false), (60, true), (396, true), (56, false), (55, false), (52, false), (47, false), (53, false), (349, false), (48, false), (409, true), (49, false), (40, false), (42, false)] else
  bif i == 1209 then [(60, true), (396, true), (59, true), (56, false), (55, false), (52, false), (47, false), (53, false), (349, false), (48, false), (409, true), (49, false), (40, false), (42, false)] else
  bif i == 1210 then [(396, true), (59, true), (56, false), (55, false), (52, false), (47, false), (53, false), (349, false), (48, false), (409, true), (49, false), (39, false), (40, false), (42, false)] else
  bif i == 1211 then [(59, false), (54, false), (408, true), (53, false), (349, false), (50, false), (49, false)] else
  bif i == 1212 then [(59, true), (408, true), (53, false), (349, false)] else
  bif i == 1213 then [(345, false), (52, false), (47, false), (408, true), (349, false), (48, false), (40, false), (42, false)] else
  bif i == 1214 then [(345, true), (349, true)] else
  bif i == 1215 then [(56, false), (344, true), (52, false), (47, false), (53, false), (303, true), (61, false), (48, false), (50, false), (49, false)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1208 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1184 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 1216 then [(343, true), (346, false), (52, false), (303, true), (61, false), (409, true), (49, false)] else
  bif i == 1217 then [(56, true), (52, false), (47, false), (303, true), (60, false), (61, false), (409, true), (49, false), (42, false)] else
  bif i == 1218 then [(60, false), (292, true), (341, false), (409, true), (53, false), (302, true), (49, false), (42, false)] else
  bif i == 1219 then [(372, false), (58, false), (59, false), (60, true), (50, false), (342, true), (409, true), (53, false), (349, false), (345, false), (54, false), (49, false)] else
  bif i == 1220 then [(59, true), (344, true), (353, false), (52, false), (60, true), (302, true), (49, false), (365, true)] else
  bif i == 1221 then [(53, true), (305, true), (284, false), (288, false), (436, true)] else
  bif i == 1222 then [(349, true), (56, true), (52, false), (49, false), (344, true), (54, false), (55, false), (409, true)] else
  bif i == 1223 then [(346, false), (57, false), (349, false), (52, false), (47, false), (292, true), (304, true), (409, true)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 1224 then [(378, true), (58, false), (59, false), (57, false), (354, true), (52, false), (49, false), (50, false), (47, false), (54, false)] else
  bif i == 1225 then [(302, true), (305, true), (284, false), (46, true), (436, true)] else
  bif i == 1226 then [(284, false), (331, true), (46, true), (436, true), (300, false)] else
  bif i == 1227 then [(47, false), (52, false), (303, true), (56, true), (349, true), (49, false), (409, true), (268, true)] else
  bif i == 1228 then [(52, false), (315, true), (56, true), (349, true), (49, false), (409, true), (268, true), (46, true), (300, false)] else
  bif i == 1229 then [(57, false), (48, false), (51, false), (53, false), (303, true), (60, false), (49, false)] else
  bif i == 1230 then [(55, false), (47, false), (408, true), (61, false), (52, false), (349, false), (49, false)] else
  bif i == 1231 then [(357, true), (56, false), (61, true), (48, false), (52, false), (349, false)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1224 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 1232 then [(351, true), (58, false), (378, true), (53, false), (48, false)] else
  bif i == 1233 then [(62, false), (375, true), (55, false), (57, false), (47, false), (48, false), (52, false), (268, true)] else
  bif i == 1234 then [(55, false), (341, true), (47, false), (61, true), (48, false), (52, false), (349, false), (409, true), (268, true)] else
  bif i == 1235 then [(62, true), (378, true), (53, false), (354, true), (341, false), (48, false), (349, false), (364, true)] else
  bif i == 1236 then [(56, false), (50, false), (53, false), (341, false), (47, false), (61, true), (48, false), (52, false), (349, false), (364, true)] else
  bif i == 1237 then [(378, true), (57, false), (53, false), (341, false), (55, false), (47, false), (48, false), (52, false), (349, false), (364, true), (268, true)] else
  bif i == 1238 then [(363, true), (341, false), (53, false), (57, false), (54, false), (47, false), (397, true), (61, true), (48, false), (52, false), (349, false)] else
  bif i == 1239 then [(353, true), (57, false), (48, false), (47, false), (379, true), (55, false), (52, false), (268, true)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 1240 then [(57, false), (48, false), (47, false), (302, true), (52, false), (349, false), (49, false), (409, true), (268, true)] else
  bif i == 1241 then [(59, false), (378, true), (50, false), (57, false), (341, false), (47, false), (354, true), (54, false), (52, false), (49, false), (409, true)] else
  bif i == 1242 then [(308, true), (57, false), (55, false), (52, true), (49, false), (300, false)] else
  bif i == 1243 then [(304, false), (315, true), (52, true), (49, false), (46, true), (300, false)] else
  bif i == 1244 then [(57, true), (408, true), (349, false), (306, true)] else
  bif i == 1245 then [(341, false), (56, false), (408, true), (349, false), (306, true)] else
  bif i == 1246 then [(305, false), (52, true), (49, false), (316, true), (46, true), (300, false)] else
  bif i == 1247 then [(64, false), (58, false), (54, false), (56, false), (53, false), (408, true), (48, false), (349, false), (49, false)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1232 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 1248 then [(58, false), (54, false), (56, false), (53, false), (408, true), (48, false), (349, false), (49, false)] else
  bif i == 1249 then [(54, false), (56, false), (53, false), (408, true), (48, false), (349, false), (49, false)] else
  bif i == 1250 then [(56, false), (53, false), (303, true), (57, false), (408, true), (48, false), (349, false), (49, false)] else
  bif i == 1251 then [(53, false), (49, false), (303, true), (57, false), (408, true), (48, false), (349, false)] else
  bif i == 1252 then [(51, false), (57, false), (304, true), (53, false), (48, false), (50, false), (409, true)] else
  bif i == 1253 then [(57, false), (304, true), (301, true), (349, false), (53, false), (47, false), (48, false), (50, false), (409, true), (268, true)] else
  bif i == 1254 then [(59, true), (57, true), (344, true), (302, true), (53, false), (48, false), (409, true)] else
  bif i == 1255 then [(57, true), (344, true), (301, true), (302, true), (60, false), (61, false), (53, false), (47, false), (48, false), (50, false), (409, true)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 1256 then [(349, true), (57, false), (56, true), (52, false), (49, false), (54, false), (55, false), (48, false), (341, false), (53, false), (410, true)] else
  bif i == 1257 then [(59, true), (351, true), (342, false), (48, false), (53, false), (410, true)] else
  bif i == 1258 then [(364, true), (353, false), (342, false), (52, false), (49, false), (55, false)] else
  bif i == 1259 then [(409, true), (58, false), (305, true), (342, false), (351, false)] else
  bif i == 1260 then [(47, false), (49, false), (62, false), (55, false), (53, false), (268, true), (308, true), (375, true), (342, true), (48, false)] else
  bif i == 1261 then [(50, false), (62, false), (347, true), (304, true), (308, true), (48, false), (46, false)] else
  bif i == 1262 then [(308, true), (409, true), (364, true), (58, true), (342, true), (353, false), (46, false), (300, false)] else
  bif i == 1263 then [(59, false), (53, false), (291, true), (54, false), (55, false), (61, false), (62, false), (409, true), (347, true), (58, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 1264 then [(53, false), (291, true), (58, true), (54, false), (55, false), (61, false), (62, false), (409, true), (347, true)] else
  bif i == 1265 then [(341, true), (64, false), (301, true), (54, false), (60, false), (48, false)] else
  bif i == 1266 then [(54, false), (396, true), (64, false), (59, false)] else
  bif i == 1267 then [(66, true), (378, true), (363, true), (58, true), (351, false)] else
  bif i == 1268 then [(305, true), (54, true), (57, false), (59, false), (302, false), (61, false)] else
  bif i == 1269 then [(305, false), (52, true), (56, false), (363, true), (61, false), (58, true), (351, false), (46, false), (283, false), (436, true), (300, false)] else
  bif i == 1270 then [(52, false), (55, false), (53, false), (268, true), (296, true), (396, true), (57, false), (61, false), (62, false), (48, false)] else
  bif i == 1271 then [(364, true), (354, false), (56, true), (61, false), (345, false)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 1272 then [(68, true), (63, false), (378, true), (61, false)] else
  bif i == 1273 then [(50, true), (53, false), (51, false), (296, true), (55, false)] else
  bif i == 1274 then [(296, true), (53, false), (301, true), (50, true), (55, false), (58, false), (46, false)] else
  bif i == 1275 then [(363, true), (349, true), (54, false), (58, false), (351, false)] else
  bif i == 1276 then [(63, false), (53, false), (378, true), (61, false), (58, false), (48, false)] else
  bif i == 1277 then [(62, false), (341, false), (50, false), (63, true), (53, false), (56, false), (364, true), (58, false), (353, false)] else
  bif i == 1278 then [(56, false), (308, true), (66, false), (55, false), (61, false), (46, false)] else
  bif i == 1279 then [(56, true), (55, false), (347, true), (58, true), (342, true), (61, false), (63, false)] else
  []

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  bif i.blt 1272 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  bif i.blt 1264 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  bif i.blt 1248 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  bif i.blt 1216 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i.blt 1152 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  bif i == 1280 then [(57, false), (51, true), (55, false), (378, true), (409, true), (304, false), (58, true), (61, false), (351, true), (283, false), (436, true)] else
  bif i == 1281 then [(409, true), (54, false), (342, false), (64, false)] else
  bif i == 1282 then [(396, true), (344, true), (53, false), (54, false), (351, true), (48, false)] else
  bif i == 1283 then [(350, false), (58, true), (55, false), (53, false), (301, true), (396, true), (364, true)] else
  bif i == 1284 then [(346, true), (60, false), (58, true), (55, false), (53, false), (301, true), (68, false), (64, false)] else
  bif i == 1285 then [(309, false), (60, true), (54, true), (48, true), (306, true), (283, false), (436, true)] else
  bif i == 1286 then [(408, true), (61, false), (305, true), (349, false), (54, true), (302, false), (306, true)] else
  bif i == 1287 then [(61, false), (351, true), (301, true), (305, true), (349, false), (54, true), (308, false), (302, false), (48, true), (306, true), (283, false), (436, true)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 1288 then [(351, true), (305, true), (60, true), (54, true), (308, false), (302, false), (48, true), (306, true), (283, false), (436, true)] else
  bif i == 1289 then [(60, true), (54, true), (302, false), (48, true), (46, false), (283, false), (436, true), (300, false)] else
  bif i == 1290 then [(346, true), (58, true), (61, false), (55, false), (53, false)] else
  bif i == 1291 then [(58, true), (351, false), (301, true), (61, false), (55, false), (53, false), (308, false), (48, true), (283, false), (436, true)] else
  bif i == 1292 then [(396, true), (62, false), (352, true), (58, false), (61, false), (55, false), (53, false), (60, false)] else
  bif i == 1293 then [(296, true), (58, false), (301, true), (55, false), (53, false), (48, true), (46, false)] else
  bif i == 1294 then [(351, false), (301, true), (61, false), (55, false), (53, false), (60, false), (308, false), (48, true), (46, false), (283, false), (436, true)] else
  bif i == 1295 then [(58, false), (301, true), (61, false), (55, false), (53, false), (60, false), (308, false), (48, true), (46, false), (283, false), (436, true)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 1296 then [(301, true), (61, false), (55, false), (53, false), (60, false), (308, false), (48, true), (46, false), (283, false), (436, true)] else
  bif i == 1297 then [(61, false), (55, false), (53, false), (60, false), (308, false), (304, false), (48, true), (46, false), (283, false), (436, true)] else
  bif i == 1298 then [(58, false), (349, false), (55, false), (53, false), (308, false), (304, false), (48, true), (46, false), (283, false), (436, true)] else
  bif i == 1299 then [(346, true), (50, false), (47, false), (58, true), (53, false)] else
  bif i == 1300 then [(296, true), (301, true), (58, true), (349, false), (55, false), (53, false), (409, true), (48, true)] else
  bif i == 1301 then [(301, true), (58, true), (349, false), (55, false), (53, false), (60, false), (308, false), (48, true), (283, false), (436, true)] else
  bif i == 1302 then [(305, true), (60, false), (54, true), (308, false), (302, false), (48, true), (46, false), (283, false), (436, true)] else
  bif i == 1303 then [(53, false), (49, false), (50, false), (47, false), (408, true), (60, false)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 1304 then [(58, false), (378, true), (357, true), (55, false), (346, true), (49, false), (47, false), (301, true), (60, false), (46, false)] else
  bif i == 1305 then [(61, false), (58, true), (55, false), (49, false), (305, false), (60, false), (46, false), (283, false), (436, true), (300, false)] else
  bif i == 1306 then [(54, true), (302, false), (48, true), (46, false), (283, false), (436, true), (300, false)] else
  bif i == 1307 then [(350, false), (378, true), (49, false), (58, true), (54, false), (364, true)] else
  bif i == 1308 then [(349, false), (341, false), (49, false), (62, true), (358, true), (378, true), (54, false), (364, true)] else
  bif i == 1309 then [(50, true), (58, false), (315, true), (55, false), (48, true), (297, true), (46, false), (300, false)] else
  bif i == 1310 then [(49, false), (53, false), (301, true), (47, false), (58, false), (55, false), (46, false)] else
  bif i == 1311 then [(349, false), (341, false), (409, true), (49, false), (62, true), (302, true)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1304 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 1312 then [(341, false), (49, false), (409, true), (58, true), (54, false)] else
  bif i == 1313 then [(346, false), (60, false), (61, false), (57, false), (409, true), (62, true)] else
  bif i == 1314 then [(59, false), (61, false), (57, false), (409, true), (62, true), (302, true)] else
  bif i == 1315 then [(61, false), (57, false), (409, true), (62, true), (302, true)] else
  bif i == 1316 then [(409, true), (62, true), (58, true), (315, true), (302, true), (48, true), (46, false), (300, false)] else
  bif i == 1317 then [(349, false), (59, false), (346, false), (62, true), (54, false), (410, true)] else
  bif i == 1318 then [(59, false), (52, false), (49, false), (346, false), (53, false), (62, true), (343, false), (54, false), (55, false), (410, true)] else
  bif i == 1319 then [(67, true), (69, true), (59, false), (379, true), (56, false), (62, false)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 1320 then [(363, true), (59, false), (49, false), (50, false), (397, true), (47, false), (301, true), (56, false), (57, false), (62, false), (302, true), (46, false)] else
  bif i == 1321 then [(66, true), (378, true), (59, false), (56, false), (62, false)] else
  bif i == 1322 then [(370, false), (396, true), (50, false), (56, false), (62, false)] else
  bif i == 1323 then [(59, false), (49, false), (50, false), (47, false), (409, true), (301, true), (56, false), (57, false), (62, false), (302, true), (46, false)] else
  bif i == 1324 then [(364, true), (53, false), (49, false), (50, false), (346, false), (353, false), (65, false), (58, true), (62, false)] else
  bif i == 1325 then [(45, true), (276, true), (42, true), (47, false), (53, false), (50, false)] else
  bif i == 1326 then [(268, false), (282, true), (59, false), (49, false), (54, false), (259, false)] else
  bif i == 1327 then [(42, true), (45, false), (268, true), (276, true), (47, false), (53, false), (290, true)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1320 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 1328 then [(396, true), (358, true), (60, true), (66, true), (59, false), (370, false), (49, false), (54, false)] else
  bif i == 1329 then [(281, true), (45, true), (259, false)] else
  bif i == 1330 then [(151, false), (174, true), (24, false), (164, false)] else
  bif i == 1331 then [(275, true), (45, true), (47, false), (53, false), (50, false)] else
  bif i == 1332 then [(269, false), (39, false), (40, false), (275, true), (281, true)] else
  bif i == 1333 then [(281, true), (60, false), (50, false), (55, false), (259, false)] else
  bif i == 1334 then [(396, true), (358, true), (60, false), (65, true), (49, false), (62, false), (55, false)] else
  bif i == 1335 then [(364, true), (353, false), (304, true), (50, false), (58, true), (62, false), (55, false)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 1336 then [(281, true), (271, false), (57, false), (53, false), (49, false), (259, false)] else
  bif i == 1337 then [(357, false), (64, false), (410, true), (341, false), (58, true), (54, false)] else
  bif i == 1338 then [(23, false), (88, true), (74, false), (68, false), (40, false), (38, false), (57, false), (53, false)] else
  bif i == 1339 then [(271, true), (47, false), (46, false)] else
  bif i == 1340 then [(350, false), (410, true), (341, false), (58, true), (54, false)] else
  bif i == 1341 then [(282, true), (268, false), (43, true), (49, false), (59, false), (54, false)] else
  bif i == 1342 then [(371, false), (61, false), (397, true), (49, false), (55, false)] else
  bif i == 1343 then [(97, true), (2, true), (8, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1336 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1328 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 1344 then [(200, true), (36, true), (31, false)] else
  bif i == 1345 then [(107, false), (122, false), (140, true)] else
  bif i == 1346 then [(207, true), (36, true), (25, false), (26, false), (24, false), (23, false), (114, false), (11, true), (20, false), (18, false), (19, false), (27, true), (140, true), (200, false)] else
  bif i == 1347 then [(113, false), (117, false), (15, true), (12, false), (139, true), (24, false), (108, false), (17, true), (20, false)] else
  bif i == 1348 then [(122, false), (139, true), (106, false)] else
  bif i == 1349 then [(96, true), (113, true), (172, true)] else
  bif i == 1350 then [(12, false), (139, true), (106, false), (172, true), (31, false)] else
  bif i == 1351 then [(5, true), (87, false), (97, true)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 1352 then [(120, true), (18, false), (13, true)] else
  bif i == 1353 then [(138, true), (116, false), (110, false), (25, false), (19, false), (31, false)] else
  bif i == 1354 then [(106, false), (12, false), (138, true), (96, true), (110, true), (116, false), (13, true)] else
  bif i == 1355 then [(8, true), (11, false), (97, true), (188, true), (167, true), (17, false), (12, false), (160, true)] else
  bif i == 1356 then [(22, true), (18, false), (6, false), (188, true), (167, true), (12, false), (160, true), (25, false)] else
  bif i == 1357 then [(127, true), (21, true), (11, false), (12, false), (97, true), (156, true), (15, false), (13, true), (120, false), (108, false)] else
  bif i == 1358 then [(18, false), (121, true), (20, false), (21, false), (12, false), (13, true), (19, false)] else
  bif i == 1359 then [(163, true), (17, false), (14, false), (21, true), (20, false), (18, false), (173, true)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1352 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 1360 then [(121, false), (138, true), (15, false), (19, false), (108, false)] else
  bif i == 1361 then [(114, true), (18, false), (15, false), (19, false)] else
  bif i == 1362 then [(11, true), (116, false), (138, true), (13, true), (120, false), (107, true), (104, false)] else
  bif i == 1363 then [(3, true), (97, true), (7, true)] else
  bif i == 1364 then [(97, true), (14, false), (17, false), (11, false), (7, true)] else
  bif i == 1365 then [(138, true), (14, false), (126, false), (12, false), (106, false), (7, true)] else
  bif i == 1366 then [(137, true), (14, false), (126, false), (106, false), (11, false)] else
  bif i == 1367 then [(120, true), (14, true), (17, false), (11, false), (19, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 1368 then [(173, true), (21, true), (25, true)] else
  bif i == 1369 then [(96, true), (14, false), (11, false)] else
  bif i == 1370 then [(110, false), (17, false), (138, true), (11, false), (19, false)] else
  bif i == 1371 then [(29, true), (26, false), (22, false), (24, false), (188, true)] else
  bif i == 1372 then [(188, true), (27, true), (22, false), (26, false), (24, false)] else
  bif i == 1373 then [(7, true), (16, false), (24, false), (157, true), (97, true), (12, false), (21, true)] else
  bif i == 1374 then [(14, true), (16, false), (116, false), (138, true), (109, false), (106, false), (19, false)] else
  bif i == 1375 then [(13, true), (116, false), (138, true), (11, true), (104, false)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1368 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1360 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 1376 then [(16, false), (13, false), (116, false), (12, false), (138, true), (15, false), (109, false), (106, false), (19, false)] else
  bif i == 1377 then [(117, false), (12, false), (138, true), (109, false), (106, false)] else
  bif i == 1378 then [(96, true), (105, true), (14, false), (12, false)] else
  bif i == 1379 then [(87, true), (10, false), (14, false), (12, false)] else
  bif i == 1380 then [(137, true), (14, true), (109, false), (106, false), (19, false)] else
  bif i == 1381 then [(18, false), (2, false), (10, false), (6, false), (120, true), (15, false), (19, false)] else
  bif i == 1382 then [(138, true), (116, false), (23, false), (18, false), (127, false), (11, true), (104, false)] else
  bif i == 1383 then [(173, true), (164, false), (18, false), (25, true)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 1384 then [(137, true), (12, false), (109, false), (106, false), (19, false)] else
  bif i == 1385 then [(116, false), (16, false), (138, true), (12, false), (15, false), (11, true), (19, false), (104, false)] else
  bif i == 1386 then [(116, false), (138, true), (12, false), (21, false), (15, false), (11, true), (19, false), (104, false)] else
  bif i == 1387 then [(22, false), (188, true), (26, false), (24, false), (7, false), (17, false), (12, false)] else
  bif i == 1388 then [(155, true), (114, true)] else
  bif i == 1389 then [(8, true), (21, false), (10, true), (17, false), (97, true), (138, true), (13, false), (106, false)] else
  bif i == 1390 then [(25, true), (18, false), (167, true), (20, false)] else
  bif i == 1391 then [(161, false), (21, false), (167, true), (20, false)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1384 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 1392 then [(201, true), (195, false), (30, false), (31, false)] else
  bif i == 1393 then [(28, false), (33, false), (20, false), (18, false), (167, true), (13, false)] else
  bif i == 1394 then [(117, false), (138, true), (11, true), (104, false)] else
  bif i == 1395 then [(110, false), (138, true), (11, false), (116, false)] else
  bif i == 1396 then [(23, true), (18, false), (20, false), (167, true)] else
  bif i == 1397 then [(7, true), (13, false), (23, false), (18, false), (97, true)] else
  bif i == 1398 then [(13, false), (9, false), (15, false), (23, false), (18, false), (97, true), (11, false)] else
  bif i == 1399 then [(13, true), (14, false), (23, false), (18, false), (20, false), (127, true), (11, false), (104, false)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 1400 then [(137, true), (9, true), (15, false), (109, false), (106, false), (20, false), (18, false)] else
  bif i == 1401 then [(110, false), (23, false), (138, true), (18, false)] else
  bif i == 1402 then [(136, true), (17, false), (176, true), (125, false), (31, false)] else
  bif i == 1403 then [(2, true), (80, true), (21, false), (126, true), (137, true), (20, false)] else
  bif i == 1404 then [(6, true), (0, false), (97, true), (126, true), (137, true), (20, false), (12, false), (10, false)] else
  bif i == 1405 then [(126, true), (117, false)] else
  bif i == 1406 then [(21, true), (188, true), (173, true), (20, false), (163, false), (31, false)] else
  bif i == 1407 then [(7, true), (0, false), (97, true), (12, false), (9, false)] else
  []

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  bif i.blt 1400 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  bif i.blt 1392 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  bif i.blt 1376 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  bif i.blt 1344 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  bif i == 1408 then [(302, false), (290, true), (308, true)] else
  bif i == 1409 then [(409, true), (346, false), (62, true), (304, true), (292, true), (341, false)] else
  bif i == 1410 then [(155, true), (159, true)] else
  bif i == 1411 then [(2, true), (97, true), (12, false), (16, false), (87, false)] else
  bif i == 1412 then [(341, false), (53, false), (408, true)] else
  bif i == 1413 then [(59, false), (62, false), (378, true), (357, true), (60, false), (56, false), (53, false)] else
  bif i == 1414 then [(349, true), (53, false), (408, true)] else
  bif i == 1415 then [(60, false), (62, false), (53, false), (408, true)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 1416 then [(357, true), (71, false), (52, true), (66, false), (396, true), (60, true), (310, true), (53, false), (408, true)] else
  bif i == 1417 then [(396, true), (317, true), (62, false), (55, true), (53, false), (408, true), (46, true), (36, false), (25, false)] else
  bif i == 1418 then [(64, true), (53, false), (408, true)] else
  bif i == 1419 then [(396, true), (301, true), (62, false), (317, true), (53, false), (408, true), (46, true), (36, false), (25, false)] else
  bif i == 1420 then [(378, true), (58, false), (351, true), (290, false), (298, true), (64, false), (53, false), (46, true), (36, false), (25, false)] else
  bif i == 1421 then [(289, false), (58, false), (61, false), (50, true), (316, true), (53, false), (408, true)] else
  bif i == 1422 then [(62, false), (316, true), (317, true), (53, false), (408, true), (46, true), (36, false), (25, false)] else
  bif i == 1423 then [(282, false), (53, false), (408, true), (46, true), (435, true), (36, false), (25, false)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1416 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 1424 then [(62, true), (58, false), (53, false), (408, true)] else
  bif i == 1425 then [(281, true), (272, false)] else
  bif i == 1426 then [(263, true), (36, false)] else
  bif i == 1427 then [(289, false), (316, true), (305, false)] else
  bif i == 1428 then [(52, true), (316, true), (305, false), (46, true)] else
  bif i == 1429 then [(54, false), (45, false), (48, false), (51, false), (408, true)] else
  bif i == 1430 then [(282, false), (316, false), (435, true)] else
  bif i == 1431 then [(264, true), (261, false), (41, false), (42, false), (29, false), (200, true), (25, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 1432 then [(314, true), (55, false), (56, false), (46, true)] else
  bif i == 1433 then [(49, false), (52, false), (302, true), (48, false), (409, true), (268, true), (305, true), (56, true), (47, false)] else
  bif i == 1434 then [(315, true), (304, false), (289, false)] else
  bif i == 1435 then [(435, true), (329, false), (282, false), (296, false), (56, true)] else
  bif i == 1436 then [(283, true), (272, false), (39, true), (34, false), (37, true), (36, false)] else
  bif i == 1437 then [(408, true), (305, true), (282, false), (435, true), (46, true), (36, false), (25, false)] else
  bif i == 1438 then [(353, false), (59, true), (365, true), (60, true), (49, false), (52, false), (304, true)] else
  bif i == 1439 then [(410, true), (64, true), (60, true), (58, true), (43, false), (55, false), (341, false), (53, false), (54, false), (48, false), (57, false)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1432 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1424 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 1440 then [(221, true), (185, false), (202, false)] else
  bif i == 1441 then [(19, true), (27, false), (173, true), (29, false)] else
  bif i == 1442 then [(127, true), (14, true), (117, false)] else
  bif i == 1443 then [(308, true), (53, false), (42, false), (315, true), (39, false), (45, false), (55, true)] else
  bif i == 1444 then [(96, true), (32, false), (16, false), (24, false)] else
  bif i == 1445 then [(61, true), (306, true), (408, true), (60, true)] else
  bif i == 1446 then [(87, true), (9, false), (10, false)] else
  bif i == 1447 then [(288, true), (341, false), (54, true), (314, false), (432, true)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 1448 then [(326, true), (314, false), (201, true)] else
  bif i == 1449 then [(408, true), (314, true)] else
  bif i == 1450 then [(280, true), (34, true), (28, false), (23, false), (201, true)] else
  bif i == 1451 then [(288, true), (48, false), (49, false), (50, false)] else
  bif i == 1452 then [(46, false), (292, true), (304, true), (48, false), (302, true), (49, false), (50, false), (308, true), (409, true), (282, true)] else
  bif i == 1453 then [(48, false), (290, true), (408, true), (315, true)] else
  bif i == 1454 then [(53, false), (47, false), (50, false), (408, true)] else
  bif i == 1455 then [(54, false), (56, false), (52, false), (50, false), (408, true)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1448 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 1456 then [(55, false), (349, false), (52, false), (46, false), (49, false), (50, false), (272, true), (408, true)] else
  bif i == 1457 then [(54, false), (52, false), (50, false), (408, true)] else
  bif i == 1458 then [(290, true), (408, true), (315, true), (432, true)] else
  bif i == 1459 then [(288, true), (57, false), (55, false), (52, false), (50, false), (290, false), (276, true), (408, true), (315, true)] else
  bif i == 1460 then [(303, false), (50, false), (408, true), (315, true)] else
  bif i == 1461 then [(288, true), (57, false), (55, false), (50, false), (290, false), (276, true), (408, true), (315, true)] else
  bif i == 1462 then [(315, true), (37, false), (64, false), (305, false), (53, true), (28, false), (54, true)] else
  bif i == 1463 then [(372, false), (341, false), (408, true)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 1464 then [(306, true), (349, false), (50, false), (341, false), (54, true), (408, true)] else
  bif i == 1465 then [(135, true)] else
  bif i == 1466 then [(433, true), (328, false), (280, false)] else
  bif i == 1467 then [(349, true), (64, false), (378, true), (354, true), (58, false), (341, true)] else
  bif i == 1468 then [(51, false), (55, false), (59, false), (357, true), (58, false), (47, false)] else
  bif i == 1469 then [(349, true), (390, true), (378, true), (68, false), (51, false), (346, true), (64, false), (58, false), (55, false), (352, true)] else
  bif i == 1470 then [(408, true), (341, false), (51, false), (346, true), (59, false), (58, false), (55, false), (357, true)] else
  bif i == 1471 then [(173, true), (22, true), (188, true), (35, false), (32, false)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1464 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 1456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 1472 then [(276, true), (43, true), (35, false), (32, false), (38, false), (42, true)] else
  bif i == 1473 then [(136, true), (164, false), (177, true), (49, false), (27, false), (38, false)] else
  bif i == 1474 then [(31, true), (36, false), (27, false), (24, false), (206, true)] else
  bif i == 1475 then [(18, false), (91, false), (14, false), (137, true), (104, true)] else
  bif i == 1476 then [(125, true), (116, false)] else
  bif i == 1477 then [(7, false), (83, false), (1, false), (9, false), (97, true), (5, false)] else
  bif i == 1478 then [(55, true), (50, false), (46, false), (314, true)] else
  bif i == 1479 then [(45, false), (35, false), (40, false), (30, false), (296, true)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 1480 then [(136, true), (58, false), (30, false), (44, false)] else
  bif i == 1481 then [(96, true), (10, true), (11, false), (127, true), (58, false), (30, false), (44, false)] else
  bif i == 1482 then [(104, false), (10, false), (114, false), (137, true), (106, false), (108, false)] else
  bif i == 1483 then [(10, false), (16, true), (137, true), (97, true), (106, false), (22, false), (108, false)] else
  bif i == 1484 then [(16, true), (137, true), (97, true), (106, false), (22, false), (108, false)] else
  bif i == 1485 then [(108, true), (97, true), (22, false), (137, true), (23, false), (30, false)] else
  bif i == 1486 then [(156, true), (108, false), (40, false), (50, false), (126, true), (21, true), (30, false)] else
  bif i == 1487 then [(409, true), (353, true), (60, false), (372, false), (71, false), (396, false), (55, false)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 1488 then [(296, true), (47, true), (42, false), (44, false), (50, false)] else
  bif i == 1489 then [(125, true), (18, true), (20, true), (38, false), (176, true), (185, true), (86, true), (16, false), (17, false), (2, false), (64, false), (51, false)] else
  bif i == 1490 then [(96, true), (38, false), (176, true), (136, true), (64, false), (51, false)] else
  bif i == 1491 then [(38, false), (176, true), (185, true), (136, true), (64, false), (29, false), (51, false)] else
  bif i == 1492 then [(160, false), (176, true), (4, false), (154, false), (9, false), (14, false), (18, true)] else
  bif i == 1493 then [(176, true), (125, true), (222, true), (136, true)] else
  bif i == 1494 then [(189, true), (32, false), (29, true), (27, true), (26, false), (24, false)] else
  bif i == 1495 then [(284, false), (48, true), (46, true), (331, true), (436, true)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(396, false), (60, false), (66, true), (50, false), (349, false), (49, false), (409, true), (302, true)] else
  bif i == 1497 then [(60, false), (66, true), (50, false), (62, false), (349, false), (49, false), (409, true), (302, true)] else
  bif i == 1498 then [(50, false), (349, false), (341, false), (49, false), (409, true), (302, true)] else
  bif i == 1499 then [(363, true), (375, true), (60, true), (58, false), (49, false), (302, true)] else
  bif i == 1500 then [(370, false), (60, true), (58, false), (409, true), (49, false), (302, true)] else
  bif i == 1501 then [(60, true), (409, true), (341, false), (49, false), (302, true)] else
  bif i == 1502 then [(172, true), (163, false)] else
  bif i == 1503 then [(433, true), (407, false), (289, false), (281, false)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 1504 then [(288, false), (302, true), (314, true), (326, true), (409, true), (46, false), (282, true)] else
  bif i == 1505 then [(290, true), (341, false), (42, false), (54, false), (409, true), (46, false)] else
  bif i == 1506 then [(308, true), (37, false), (42, false), (408, true), (47, false)] else
  bif i == 1507 then [(37, false), (42, false), (57, false), (290, false), (408, true), (315, true), (47, false)] else
  bif i == 1508 then [(315, true), (290, false), (57, false), (408, true), (288, false), (46, false)] else
  bif i == 1509 then [(280, true), (46, false)] else
  bif i == 1510 then [(408, true), (288, false), (46, false), (432, true)] else
  bif i == 1511 then [(288, false), (326, true), (409, true), (46, false), (282, true)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 1512 then [(56, true), (408, true), (42, false), (37, false), (47, false), (46, true), (316, true)] else
  bif i == 1513 then [(288, false), (46, false), (432, true)] else
  bif i == 1514 then [(290, true), (48, false), (46, false), (47, false)] else
  bif i == 1515 then [(43, false), (37, false), (261, true), (296, true), (308, true), (48, false), (55, false), (46, false), (47, false)] else
  bif i == 1516 then [(261, false), (48, true), (327, true), (54, false), (41, true), (271, false), (46, false)] else
  bif i == 1517 then [(314, true), (48, true), (54, false), (55, false), (53, false), (409, true), (46, false), (47, false)] else
  bif i == 1518 then [(408, true), (55, false), (53, false)] else
  bif i == 1519 then [(270, false), (49, false), (282, true), (52, false), (267, false), (46, false)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 1520 then [(59, false), (44, false), (49, false), (54, false), (282, true), (52, false), (48, false), (41, true), (46, false)] else
  bif i == 1521 then [(272, false), (44, false), (282, true), (48, false), (41, true), (46, false)] else
  bif i == 1522 then [(55, true), (282, true), (52, false), (314, true), (48, false), (41, true), (53, false), (409, true), (46, false), (47, false)] else
  bif i == 1523 then [(43, false), (55, false), (264, true), (282, true), (51, false), (52, false), (48, false), (41, true), (53, false), (347, true), (271, false), (47, false)] else
  bif i == 1524 then [(314, true), (48, false), (304, false), (41, true), (53, false), (409, true), (46, false), (47, false), (433, true)] else
  bif i == 1525 then [(272, false), (57, false), (408, true), (282, true), (290, false), (315, true), (41, true), (47, false)] else
  bif i == 1526 then [(38, false), (43, false), (408, true), (48, false), (53, false), (8, false), (23, false)] else
  bif i == 1527 then [(282, false), (328, true), (433, true)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 1528 then [(138, true), (104, false), (6, true), (14, false), (12, true), (18, false), (23, false), (17, false)] else
  bif i == 1529 then [(314, true), (53, true), (38, false), (30, false), (22, false)] else
  bif i == 1530 then [(433, true), (327, false), (264, false), (305, false), (308, false), (47, false), (46, false), (280, false), (53, false)] else
  bif i == 1531 then [(106, false), (137, true), (10, true)] else
  bif i == 1532 then [(106, true), (17, true), (137, true), (154, true), (13, false)] else
  bif i == 1533 then [(17, true), (156, true), (137, true), (154, true), (13, false), (22, false)] else
  bif i == 1534 then [(114, false), (14, true), (106, false), (137, true), (108, false)] else
  bif i == 1535 then [(52, false), (281, true), (288, true), (64, false), (57, false), (58, false)] else
  []

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  bif i.blt 1528 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  bif i.blt 1520 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  bif i.blt 1504 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  bif i.blt 1472 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i.blt 1408 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 1280 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  bif i == 1536 then [(45, true), (30, false), (51, false), (281, true), (58, false)] else
  bif i == 1537 then [(281, true), (41, true), (46, false), (45, true)] else
  bif i == 1538 then [(207, true), (184, false), (27, true), (23, false), (13, false), (18, false), (30, false)] else
  bif i == 1539 then [(206, true), (27, true), (23, false), (13, false), (18, false)] else
  bif i == 1540 then [(172, true), (16, false), (11, false), (31, false)] else
  bif i == 1541 then [(206, true), (27, true), (23, false), (18, false), (38, false)] else
  bif i == 1542 then [(184, false), (207, true), (27, true), (23, false), (18, false), (30, false), (38, false)] else
  bif i == 1543 then [(192, true), (29, false), (182, true)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1544 then [(85, true), (11, false), (104, true)] else
  bif i == 1545 then [(126, true), (120, false), (16, false), (10, false), (18, false), (116, false)] else
  bif i == 1546 then [(153, true), (19, false), (22, false), (18, false)] else
  bif i == 1547 then [(283, false), (329, true), (434, true)] else
  bif i == 1548 then [(3, true), (78, true), (98, true), (15, false), (20, false), (8, true), (10, false), (17, false), (12, false), (22, false)] else
  bif i == 1549 then [(3, false), (98, true), (15, false), (20, false), (8, true), (9, false), (10, false), (17, false), (12, false), (22, false)] else
  bif i == 1550 then [(98, true), (15, false), (20, false), (8, true), (9, false), (10, false), (17, false), (12, false), (22, false)] else
  bif i == 1551 then [(271, true), (315, true), (55, true), (34, false), (24, false), (14, false)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1544 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1552 then [(408, true), (54, false), (53, false), (315, true), (304, false), (45, false)] else
  bif i == 1553 then [(314, true), (55, true), (45, false)] else
  bif i == 1554 then [(300, true), (50, false), (54, false), (53, false)] else
  bif i == 1555 then [(40, true), (44, true), (271, false), (47, false), (282, true), (42, true)] else
  bif i == 1556 then [(136, true), (125, false), (223, true), (37, false), (288, true)] else
  bif i == 1557 then [(194, true), (188, true), (33, false), (27, false), (39, false)] else
  bif i == 1558 then [(34, true), (207, true), (32, true), (24, false), (27, false)] else
  bif i == 1559 then [(161, true), (24, false), (180, true)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1560 then [(182, true), (200, true), (180, true), (39, false)] else
  bif i == 1561 then [(3, true), (18, false), (24, false), (126, true), (9, true), (97, true), (14, true)] else
  bif i == 1562 then [(6, true), (20, false), (12, false), (10, false), (126, true), (97, true), (137, true)] else
  bif i == 1563 then [(163, true), (180, true)] else
  bif i == 1564 then [(206, true), (33, false), (34, true), (27, false), (39, false)] else
  bif i == 1565 then [(24, false), (34, true), (207, true), (96, true), (16, false), (27, false)] else
  bif i == 1566 then [(206, true), (34, true), (27, false), (39, false)] else
  bif i == 1567 then [(120, false), (106, false), (137, true)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1560 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1568 then [(206, true), (29, true), (180, true), (39, false)] else
  bif i == 1569 then [(11, true), (22, false), (138, true), (107, true), (15, true), (7, false), (2, false), (104, false)] else
  bif i == 1570 then [(174, true), (153, false), (19, true), (96, true), (13, false), (163, false)] else
  bif i == 1571 then [(22, false), (138, true), (21, false), (15, true), (7, false), (1, false), (2, false), (104, false), (6, false), (112, false)] else
  bif i == 1572 then [(138, true), (109, false), (11, true), (19, false), (15, true), (104, false), (14, true)] else
  bif i == 1573 then [(207, true), (34, true), (29, true), (31, true), (27, false), (39, false)] else
  bif i == 1574 then [(164, false), (168, true), (174, true), (96, true), (13, false)] else
  bif i == 1575 then [(206, true), (35, true), (31, true), (27, false), (39, false)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1576 then [(154, false), (164, false), (175, true), (96, true), (13, false)] else
  bif i == 1577 then [(153, false), (22, true), (164, false), (175, true), (96, true), (13, false)] else
  bif i == 1578 then [(174, true), (164, false), (24, false), (96, true), (13, false)] else
  bif i == 1579 then [(18, false), (26, false), (110, true), (34, false), (24, false), (96, true)] else
  bif i == 1580 then [(46, true), (315, true), (297, true), (23, false), (48, true), (31, false), (39, false)] else
  bif i == 1581 then [(175, true), (138, true), (20, true), (164, false), (15, true), (96, true), (13, false), (112, false)] else
  bif i == 1582 then [(19, true), (175, true), (153, false), (164, false), (96, true), (13, false)] else
  bif i == 1583 then [(164, false), (19, false), (174, true), (96, true), (13, false)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1576 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1584 then [(97, true), (8, true), (75, false)] else
  bif i == 1585 then [(151, false), (173, true), (20, false), (161, false)] else
  bif i == 1586 then [(138, true), (6, true), (15, false), (120, false), (126, false), (20, false), (96, false), (13, false)] else
  bif i == 1587 then [(201, true), (33, true), (24, false), (28, false), (34, true), (20, false)] else
  bif i == 1588 then [(6, false), (22, false), (15, false), (110, true), (11, true), (14, false), (18, false)] else
  bif i == 1589 then [(206, true), (27, true), (196, false)] else
  bif i == 1590 then [(173, true), (17, false), (23, false), (20, true), (15, false)] else
  bif i == 1591 then [(206, true), (34, true), (0, false), (9, false), (18, false)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1592 then [(296, false), (433, true), (300, false), (54, true), (280, false)] else
  bif i == 1593 then [(309, true), (43, false), (54, true), (46, false), (49, false), (51, true)] else
  bif i == 1594 then [(305, true), (408, true), (54, true)] else
  bif i == 1595 then [(43, false), (54, true), (42, false), (46, false), (47, false), (49, false), (45, true), (280, false), (51, true), (433, true)] else
  bif i == 1596 then [(54, true), (42, false), (46, false), (47, false), (48, false), (49, false), (45, true), (280, false), (51, true), (433, true)] else
  bif i == 1597 then [(408, true), (305, true), (54, false), (48, false), (49, false)] else
  bif i == 1598 then [(302, false), (305, true), (42, false), (46, false), (47, false), (48, false), (49, false), (45, true), (280, false), (51, true), (433, true)] else
  bif i == 1599 then [(43, false), (341, false), (53, false), (55, false), (327, true), (54, false), (46, false), (48, false), (49, false), (45, true), (290, false), (280, false), (51, true), (433, true)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1584 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1600 then [(341, false), (53, false), (305, true), (42, false), (50, true), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1601 then [(53, false), (305, true), (42, false), (50, true), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1602 then [(305, true), (42, false), (50, true), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1603 then [(42, false), (50, true), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1604 then [(281, true), (275, false), (46, false), (45, true)] else
  bif i == 1605 then [(54, false), (305, true), (281, false), (46, false), (47, false), (48, false), (49, false), (300, false), (433, true)] else
  bif i == 1606 then [(305, true), (281, false), (433, true), (46, false), (47, false), (48, false), (49, false), (300, false)] else
  bif i == 1607 then [(50, true), (296, true), (280, false), (51, true), (433, true)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1608 then [(48, false), (49, false), (315, true), (281, false), (46, false), (50, false), (296, true), (51, true), (433, true)] else
  bif i == 1609 then [(408, true), (47, false), (305, true), (50, false)] else
  bif i == 1610 then [(49, false), (315, true), (281, false), (46, false), (50, false), (296, true), (51, true), (433, true)] else
  bif i == 1611 then [(281, false), (46, false), (50, false), (296, true), (328, true), (51, true), (433, true)] else
  bif i == 1612 then [(341, false), (55, false), (52, false), (408, true), (50, false), (306, true)] else
  bif i == 1613 then [(48, false), (56, false), (57, false), (378, true), (357, true), (55, false), (52, false), (358, true), (379, true), (268, true), (47, false), (270, true), (46, false), (50, false)] else
  bif i == 1614 then [(408, true), (288, true), (281, true), (46, false), (50, false), (293, true), (310, true), (51, true)] else
  bif i == 1615 then [(341, true), (409, true), (54, true), (309, true), (288, true), (281, true), (46, false), (50, false), (293, true), (51, true)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1608 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1616 then [(357, false), (341, false), (409, true), (52, false), (301, true), (53, false), (55, false), (268, true), (47, false), (46, false), (50, false), (296, true)] else
  bif i == 1617 then [(57, false), (48, false), (357, true), (341, false), (409, true), (52, false), (53, false), (55, false), (268, true), (47, false), (296, true)] else
  bif i == 1618 then [(60, false), (371, true), (45, false), (43, false), (48, false), (344, true), (52, false), (53, false), (55, false), (281, true), (50, false)] else
  bif i == 1619 then [(378, true), (57, true), (45, false), (43, false), (48, false), (357, true), (341, false), (364, true), (52, false), (53, false), (55, false), (281, true), (50, false)] else
  bif i == 1620 then [(48, false), (357, true), (341, false), (409, true), (52, false), (53, false), (55, false), (288, true), (281, true), (46, false), (50, false), (296, true)] else
  bif i == 1621 then [(54, true), (288, true), (46, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1622 then [(52, false), (55, false), (341, false), (54, false), (288, true), (272, true), (46, false), (50, false), (293, true), (280, false), (300, false), (433, true)] else
  bif i == 1623 then [(42, true), (271, false), (281, true)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1624 then [(301, false), (341, false), (58, true), (54, false), (309, true), (47, false), (50, false), (280, false), (433, true)] else
  bif i == 1625 then [(288, true), (46, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1626 then [(38, true), (43, false), (49, false), (264, true), (46, false)] else
  bif i == 1627 then [(42, false), (46, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1628 then [(54, true), (305, true), (43, false), (49, false), (46, false), (280, false), (51, true), (433, true)] else
  bif i == 1629 then [(46, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1630 then [(301, false), (43, false), (54, false), (49, false), (48, false), (47, false), (50, false), (280, false), (433, true)] else
  bif i == 1631 then [(38, true), (281, true), (56, true), (52, false), (43, false), (54, false), (49, false), (47, false), (50, false), (280, false), (433, true)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1624 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1616 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1632 then [(259, false), (350, true), (58, true), (55, false), (53, false), (281, true), (56, true), (54, false), (49, false), (50, false), (348, true)] else
  bif i == 1633 then [(269, true), (60, false), (37, false), (58, true), (55, false), (281, true), (56, true), (52, false), (43, false), (54, false), (49, false), (47, false), (50, false), (348, true)] else
  bif i == 1634 then [(314, true), (38, false), (281, true), (52, false), (43, false), (54, false), (48, false), (290, true), (47, false), (288, false), (50, false), (410, true)] else
  bif i == 1635 then [(281, true), (52, false), (43, false), (54, false), (48, false), (290, true), (47, false), (288, false), (50, false), (280, false), (433, true)] else
  bif i == 1636 then [(43, false), (54, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1637 then [(281, false), (54, false), (48, false), (290, true), (46, true), (50, false), (328, true), (433, true)] else
  bif i == 1638 then [(314, true), (52, false), (55, false), (44, false), (45, false), (281, true), (271, false), (54, false), (49, false), (48, false), (47, false), (288, false), (50, false), (410, true)] else
  bif i == 1639 then [(52, false), (55, false), (44, false), (45, false), (281, true), (271, false), (54, false), (49, false), (48, false), (47, false), (46, true), (50, false), (280, false), (300, false), (433, true)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1640 then [(52, true), (42, false), (292, true), (47, false), (46, true), (50, false), (280, false), (300, false), (433, true)] else
  bif i == 1641 then [(54, false), (296, true), (280, false), (51, true), (433, true)] else
  bif i == 1642 then [(303, false), (47, false), (288, false), (50, false), (306, true), (280, false), (433, true)] else
  bif i == 1643 then [(56, true), (268, true), (42, false), (52, false), (305, true), (53, false), (345, false), (303, true), (409, true), (49, false), (48, false), (47, false)] else
  bif i == 1644 then [(271, false), (42, false), (52, false), (305, true), (53, false), (281, true), (55, false), (303, true), (409, true), (49, false), (48, false), (47, false), (50, false)] else
  bif i == 1645 then [(42, false), (52, false), (305, true), (53, false), (281, true), (55, false), (303, true), (409, true), (49, false), (48, false), (47, false), (50, false)] else
  bif i == 1646 then [(53, false), (281, true), (55, false), (304, false), (48, false), (290, true), (47, false), (46, true), (50, false), (280, false), (300, false), (433, true)] else
  bif i == 1647 then [(60, true), (408, true), (52, false), (55, false), (49, false), (47, false), (306, true)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1640 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1648 then [(281, true), (55, false), (302, false), (48, false), (290, true), (47, false), (46, true), (50, false), (280, false), (300, false), (433, true)] else
  bif i == 1649 then [(296, true), (280, false), (51, true), (433, true)] else
  bif i == 1650 then [(49, false), (50, false), (341, false), (302, true), (52, false), (56, true), (55, false), (409, true), (54, false)] else
  bif i == 1651 then [(349, false), (50, false), (52, false), (56, true), (304, true), (301, true), (293, true), (281, true), (48, false), (47, false), (55, false), (409, true), (305, true), (54, false), (410, true)] else
  bif i == 1652 then [(50, false), (52, false), (56, true), (304, true), (301, true), (293, true), (281, true), (48, false), (47, false), (55, false), (409, true), (305, true), (54, false), (410, true)] else
  bif i == 1653 then [(327, true), (48, false), (47, false), (288, false), (55, false), (409, true), (305, true), (54, false), (296, false), (410, true), (280, false), (51, true)] else
  bif i == 1654 then [(408, true), (55, false), (305, true)] else
  bif i == 1655 then [(290, true), (341, false), (302, true), (52, false), (56, true), (55, false), (409, true), (54, false)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1656 then [(46, true), (327, true), (55, false), (409, true), (305, true), (54, false), (296, false), (410, true), (280, false), (51, true)] else
  bif i == 1657 then [(49, false), (46, false), (341, false), (52, false), (55, false), (409, true), (54, false)] else
  bif i == 1658 then [(58, false), (43, false), (42, false), (47, false), (48, false), (53, false), (52, false), (260, true), (56, true), (409, true), (305, true)] else
  bif i == 1659 then [(48, false), (49, true), (46, false), (308, true), (297, true), (281, true), (55, false), (409, true), (305, true), (51, true)] else
  bif i == 1660 then [(55, false), (280, false), (51, true), (433, true)] else
  bif i == 1661 then [(280, false), (51, true), (433, true)] else
  bif i == 1662 then [(47, true), (48, true), (52, false), (54, false), (308, false), (280, true), (433, true)] else
  bif i == 1663 then [(48, true), (52, false), (54, false), (53, false), (305, true), (308, false), (280, true), (433, true)] else
  []

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  bif i.blt 1656 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  bif i.blt 1648 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  bif i.blt 1632 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  bif i.blt 1600 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  bif i == 1664 then [(342, false), (58, true), (54, false), (410, true)] else
  bif i == 1665 then [(52, false), (54, false), (53, false), (305, true), (410, true), (308, false), (304, false), (280, true), (433, true)] else
  bif i == 1666 then [(341, false), (58, true), (309, false), (54, false), (53, false), (269, true), (433, true)] else
  bif i == 1667 then [(296, true), (56, false), (53, false), (280, true)] else
  bif i == 1668 then [(58, true), (309, false), (54, false), (53, false), (280, true), (433, true)] else
  bif i == 1669 then [(305, true), (55, true), (51, true), (433, true)] else
  bif i == 1670 then [(56, false), (53, false), (305, false), (51, true), (433, true)] else
  bif i == 1671 then [(53, false), (305, false), (51, true), (433, true)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1672 then [(316, true), (56, true), (53, true), (347, true), (309, false), (305, false), (55, true), (280, true)] else
  bif i == 1673 then [(56, true), (55, true), (51, true), (433, true)] else
  bif i == 1674 then [(52, false), (408, true), (55, true), (51, true), (433, true)] else
  bif i == 1675 then [(296, true), (54, false), (408, true), (280, true)] else
  bif i == 1676 then [(296, false), (310, false), (433, true)] else
  bif i == 1677 then [(408, true), (55, true), (51, true), (433, true)] else
  bif i == 1678 then [(55, true), (51, true), (433, true)] else
  bif i == 1679 then [(305, false), (357, false), (48, false), (47, false), (316, true), (280, true), (433, true)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1672 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1680 then [(59, true), (342, false), (357, false), (48, false), (280, true), (433, true)] else
  bif i == 1681 then [(342, false), (305, true), (357, false), (48, false), (49, false), (280, true), (433, true)] else
  bif i == 1682 then [(302, false), (52, true), (305, true), (48, false), (49, false), (47, false), (50, false), (51, true), (433, true)] else
  bif i == 1683 then [(56, true), (305, true), (48, false), (49, false), (47, false), (50, false), (51, true), (433, true)] else
  bif i == 1684 then [(296, true), (316, true), (51, true), (433, true)] else
  bif i == 1685 then [(53, true), (290, true), (316, true), (51, true), (433, true)] else
  bif i == 1686 then [(304, false), (290, true), (48, false), (316, true), (51, true), (433, true)] else
  bif i == 1687 then [(290, true), (48, false), (316, true), (51, true), (433, true)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1688 then [(49, false), (304, true), (292, false), (48, false), (296, false), (51, true), (433, true)] else
  bif i == 1689 then [(293, false), (342, true), (316, true), (55, false), (42, false), (37, false), (288, false), (46, true), (51, true)] else
  bif i == 1690 then [(57, false), (69, true), (60, true), (58, true), (54, false), (341, false), (53, false), (48, false), (410, true), (55, false), (43, false)] else
  bif i == 1691 then [(304, true), (48, false), (327, true), (51, true), (433, true)] else
  bif i == 1692 then [(48, false), (327, true), (51, true), (433, true)] else
  bif i == 1693 then [(304, false), (56, true), (342, false), (327, true), (51, true), (433, true)] else
  bif i == 1694 then [(308, false), (302, true), (48, true), (296, false), (316, true), (280, true), (433, true)] else
  bif i == 1695 then [(290, true), (52, false), (58, false), (54, false), (342, false), (365, true), (55, false), (44, false), (45, false), (39, false), (40, false)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1680 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1696 then [(302, true), (342, false), (327, true), (51, true), (433, true)] else
  bif i == 1697 then [(342, false), (327, true), (51, true), (433, true)] else
  bif i == 1698 then [(302, false), (53, false), (290, true), (342, true), (292, false), (296, false), (327, true), (42, false), (37, false), (269, true), (41, true), (51, true)] else
  bif i == 1699 then [(327, true), (51, true), (433, true)] else
  bif i == 1700 then [(48, true), (408, true), (317, true), (55, false), (45, false), (37, false), (40, false), (288, false), (43, false), (300, false)] else
  bif i == 1701 then [(290, true), (350, true), (55, false), (45, false), (37, false), (40, false), (43, false)] else
  bif i == 1702 then [(51, true), (433, true)] else
  bif i == 1703 then [(408, true), (280, false), (48, false), (47, true), (271, true), (55, false), (296, false), (44, false), (45, false), (433, true)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1704 then [(48, false), (357, true), (39, false), (40, false), (38, false), (271, true), (55, false), (37, false), (296, false), (269, true), (292, false), (433, true)] else
  bif i == 1705 then [(327, true), (315, false), (293, false), (47, true)] else
  bif i == 1706 then [(293, false), (47, true), (288, false), (55, false), (328, true), (433, true)] else
  bif i == 1707 then [(39, false), (40, false), (38, false), (271, true), (55, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1708 then [(46, false), (291, true), (305, true), (308, true), (48, false), (409, true), (40, false), (38, false), (43, false), (55, false), (37, false), (269, true), (51, false)] else
  bif i == 1709 then [(327, true), (48, false), (263, false), (40, false), (38, false), (271, true), (55, false), (37, false), (296, false), (269, true), (292, false), (433, true)] else
  bif i == 1710 then [(48, false), (263, false), (40, false), (38, false), (271, true), (55, false), (37, false), (296, false), (269, true), (292, false), (433, true)] else
  bif i == 1711 then [(40, false), (38, false), (271, true), (55, false), (37, false), (269, true), (290, false), (433, true)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1704 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1712 then [(297, false), (316, true), (280, false), (55, false), (433, true)] else
  bif i == 1713 then [(408, true), (48, false), (40, true), (271, true), (55, false), (296, false), (44, false), (45, false), (433, true)] else
  bif i == 1714 then [(40, true), (271, true), (55, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1715 then [(281, true), (48, false), (259, false), (43, false), (37, false), (45, false), (51, false)] else
  bif i == 1716 then [(271, true), (55, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1717 then [(48, false), (262, true), (42, false), (52, false), (408, true), (289, true), (316, true), (37, false), (269, true), (51, false)] else
  bif i == 1718 then [(408, true), (297, true), (271, false), (55, false), (37, false), (328, true), (269, true), (290, false), (51, false)] else
  bif i == 1719 then [(343, true), (300, true), (291, true), (46, false), (47, false), (305, true), (42, false), (364, true), (55, false), (44, false), (51, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1720 then [(50, false), (396, true), (357, true), (56, false), (344, true), (288, true), (305, true), (42, false), (44, false)] else
  bif i == 1721 then [(300, true), (291, true), (288, true), (305, true), (42, false), (409, true), (55, false), (37, false), (269, true), (51, false)] else
  bif i == 1722 then [(288, true), (42, false), (315, true), (280, false), (55, false), (37, false), (296, false), (269, true), (433, true)] else
  bif i == 1723 then [(55, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1724 then [(305, true), (288, false), (47, false), (42, false), (316, true), (55, true), (45, false), (290, false), (51, false)] else
  bif i == 1725 then [(288, false), (47, false), (262, true), (42, false), (280, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1726 then [(305, false), (47, false), (42, false), (280, false), (55, true), (37, false), (296, false), (433, true)] else
  bif i == 1727 then [(308, false), (49, true), (305, true), (48, true), (47, false), (280, false), (296, false), (433, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1720 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1712 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1696 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1728 then [(47, false), (262, true), (42, false), (280, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1729 then [(305, true), (47, true), (42, false), (316, true), (55, true), (269, true), (290, false), (433, true)] else
  bif i == 1730 then [(281, true), (271, false), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1731 then [(281, false), (302, false), (296, false), (45, false), (433, true)] else
  bif i == 1732 then [(408, true), (300, true), (54, false), (53, false), (288, false), (37, false), (328, true), (44, false), (45, false), (51, false)] else
  bif i == 1733 then [(280, true), (42, true)] else
  bif i == 1734 then [(47, true), (300, true), (305, true), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1735 then [(300, true), (305, true), (37, false), (269, true), (290, false), (433, true)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1736 then [(280, false), (49, true), (47, false), (308, false), (54, false), (305, true), (296, false), (45, false), (433, true)] else
  bif i == 1737 then [(47, false), (305, true), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1738 then [(280, true), (47, true), (298, true), (54, false), (45, false), (290, false), (51, false)] else
  bif i == 1739 then [(305, true), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1740 then [(280, false), (47, true), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1741 then [(47, true), (37, false), (269, true), (290, false), (433, true)] else
  bif i == 1742 then [(48, true), (49, true), (47, false), (305, false), (288, false), (55, true), (317, true), (290, false), (433, true)] else
  bif i == 1743 then [(280, true), (48, false), (45, false), (51, false)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1744 then [(37, false), (269, true), (290, false), (433, true)] else
  bif i == 1745 then [(281, true), (48, false), (47, false), (259, false), (45, false), (51, false)] else
  bif i == 1746 then [(281, false), (296, false), (45, false), (433, true)] else
  bif i == 1747 then [(43, false), (47, false), (269, true), (290, false), (433, true)] else
  bif i == 1748 then [(271, false), (281, true), (37, true)] else
  bif i == 1749 then [(48, true), (269, true), (290, false), (433, true)] else
  bif i == 1750 then [(297, false), (48, false), (316, true), (280, false), (45, false), (433, true)] else
  bif i == 1751 then [(408, true), (305, true), (48, false), (45, false), (51, false)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1752 then [(54, true), (303, true), (291, true), (46, false), (48, false), (43, false), (280, false), (296, false), (44, false), (433, true)] else
  bif i == 1753 then [(50, false), (57, true), (54, false), (308, true), (46, false), (48, false), (43, false), (38, false), (409, true), (410, true), (44, false)] else
  bif i == 1754 then [(305, true), (291, true), (46, false), (48, false), (43, false), (40, false), (38, false), (280, false), (296, false), (44, false), (45, false), (433, true)] else
  bif i == 1755 then [(269, true), (290, false), (433, true)] else
  bif i == 1756 then [(293, false), (46, false), (47, true), (48, false), (280, false), (433, true)] else
  bif i == 1757 then [(281, true), (45, true), (50, false), (46, false), (48, false), (271, false)] else
  bif i == 1758 then [(281, false), (50, false), (46, false), (296, false), (288, false), (48, false), (328, true), (433, true)] else
  bif i == 1759 then [(55, false), (408, true), (41, false), (52, false), (40, false), (45, false), (50, false), (46, false), (306, true), (51, false)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1752 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1760 then [(408, true), (41, false), (52, false), (40, false), (54, true), (45, false), (50, false), (46, false), (306, true), (48, false), (51, false)] else
  bif i == 1761 then [(341, true), (349, false), (58, true), (55, false), (53, false), (41, false), (52, false), (46, false), (364, true), (48, false), (51, false)] else
  bif i == 1762 then [(50, false), (46, false), (296, false), (288, false), (43, false), (48, false), (271, false), (433, true)] else
  bif i == 1763 then [(55, false), (49, false), (46, false), (296, false), (43, false), (48, false), (271, false), (433, true)] else
  bif i == 1764 then [(300, false), (304, false), (49, false), (296, false), (48, false), (280, false), (433, true)] else
  bif i == 1765 then [(408, true), (341, false), (55, true), (306, true)] else
  bif i == 1766 then [(341, false), (55, true), (49, false), (46, false), (314, false), (288, false), (43, false), (48, false), (280, false), (433, true)] else
  bif i == 1767 then [(327, true), (56, false), (57, false), (52, false), (55, true), (49, false), (46, false), (364, true), (314, false), (288, false), (43, false), (48, false), (280, false), (51, false)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1768 then [(46, false), (47, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1769 then [(289, false), (48, false), (290, false), (433, true)] else
  bif i == 1770 then [(297, false), (47, false), (408, true), (328, true), (271, false)] else
  bif i == 1771 then [(46, true), (408, true), (49, true), (289, true), (271, false), (433, true)] else
  bif i == 1772 then [(52, false), (41, false), (40, false), (42, false), (37, false), (47, false), (46, false), (408, true), (48, false), (51, false)] else
  bif i == 1773 then [(50, false), (281, true), (47, false), (46, false), (408, true), (43, false), (48, false), (310, true), (271, false), (51, false)] else
  bif i == 1774 then [(300, false), (296, false), (308, false), (281, true), (47, false), (46, false), (408, true), (49, true), (48, false), (280, false), (433, true)] else
  bif i == 1775 then [(281, true), (47, false), (46, false), (408, true), (49, true), (43, false), (48, false), (271, false), (433, true)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1768 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1776 then [(341, false), (306, true), (47, false), (408, true), (43, false), (51, false)] else
  bif i == 1777 then [(50, false), (55, true), (52, false), (315, true), (408, true)] else
  bif i == 1778 then [(305, true), (408, true), (43, false), (48, false)] else
  bif i == 1779 then [(55, false), (50, false), (288, true), (315, true), (47, false), (408, true), (43, false), (282, true), (290, false), (51, false)] else
  bif i == 1780 then [(408, true), (49, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1781 then [(314, true), (55, true), (49, true)] else
  bif i == 1782 then [(293, false), (364, true), (42, false), (37, false), (281, true), (55, true), (47, false), (315, true), (43, false), (48, false), (280, false), (433, true)] else
  bif i == 1783 then [(45, false), (50, false), (347, true), (42, false), (37, false), (281, true), (55, true), (47, false), (309, true), (43, false), (48, false), (51, false)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1784 then [(55, true), (47, false), (49, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1785 then [(288, false), (54, true), (38, false), (42, false), (37, false), (59, true), (47, false), (315, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1786 then [(53, false), (364, true), (60, true), (50, false), (46, false), (41, false), (38, false), (59, true), (47, false), (43, false), (48, false), (51, false)] else
  bif i == 1787 then [(364, true), (60, true), (50, false), (46, false), (302, false), (41, false), (38, false), (42, false), (37, false), (55, false), (47, false), (309, true), (43, false), (48, false), (365, true), (51, false)] else
  bif i == 1788 then [(50, false), (46, false), (45, false), (41, false), (38, false), (40, false), (42, false), (37, false), (55, false), (47, false), (309, true), (43, false), (48, false), (280, false), (433, true)] else
  bif i == 1789 then [(281, true), (55, false), (47, false), (315, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1790 then [(58, true), (52, false), (41, false), (53, false), (46, false), (364, true), (59, true), (55, false), (48, false), (51, false)] else
  bif i == 1791 then [(304, false), (45, false), (50, false), (46, false), (409, true), (314, true), (55, false), (47, false), (43, false), (48, false), (265, true), (433, true)] else
  []

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  bif i.blt 1784 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  bif i.blt 1776 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  bif i.blt 1760 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  bif i.blt 1728 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i.blt 1664 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  bif i == 1792 then [(304, true), (53, false), (50, false), (409, true), (59, true), (48, false), (51, false)] else
  bif i == 1793 then [(47, false), (49, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1794 then [(47, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1795 then [(327, true), (55, false), (314, false), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1796 then [(55, false), (46, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1797 then [(408, true), (52, false), (288, false), (47, false), (43, false), (48, false), (328, true), (271, false), (51, false)] else
  bif i == 1798 then [(46, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1799 then [(305, true), (409, true), (38, false), (341, false), (55, true), (49, false), (43, false), (48, false)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(343, false), (364, true), (41, false), (57, true), (341, false), (52, false), (46, false), (48, false), (51, false)] else
  bif i == 1801 then [(343, true), (44, false), (39, false), (38, false), (55, true), (306, true), (49, false), (43, false), (48, false)] else
  bif i == 1802 then [(281, true), (57, true), (341, false), (300, true), (306, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1803 then [(57, true), (341, false), (300, true), (327, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1804 then [(38, true), (57, false), (52, false), (46, false), (49, false), (47, false), (43, false), (282, true), (271, false)] else
  bif i == 1805 then [(281, true), (57, false), (52, false), (47, false), (271, false)] else
  bif i == 1806 then [(341, false), (300, true), (327, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1807 then [(300, true), (327, true), (43, false), (48, false), (290, false), (433, true)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1808 then [(327, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1809 then [(300, false), (341, true), (408, true), (46, false), (49, false), (47, false), (43, false), (48, false), (328, true), (271, false), (51, false)] else
  bif i == 1810 then [(53, false), (341, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1811 then [(341, true), (43, false), (48, false), (290, false), (433, true)] else
  bif i == 1812 then [(43, false), (48, false), (290, false), (433, true)] else
  bif i == 1813 then [(350, false), (303, true), (47, false), (341, false), (409, true), (51, false)] else
  bif i == 1814 then [(300, false), (291, true), (308, true), (56, false), (46, false), (47, false), (57, true), (344, true), (281, false), (48, false), (433, true)] else
  bif i == 1815 then [(342, false), (47, false), (281, false), (433, true)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1816 then [(305, false), (59, false), (56, false), (341, false), (309, true), (281, false), (433, true)] else
  bif i == 1817 then [(408, true), (305, true), (341, false), (306, true)] else
  bif i == 1818 then [(55, true), (304, false), (52, false), (314, true), (305, true), (46, false), (56, false), (47, false), (341, false), (409, true), (48, false), (433, true)] else
  bif i == 1819 then [(60, true), (351, false), (350, true), (59, false), (46, false), (56, false), (345, false), (409, true), (51, false)] else
  bif i == 1820 then [(59, false), (46, false), (47, false), (57, true), (341, false), (309, true), (281, false), (48, false), (433, true)] else
  bif i == 1821 then [(46, false), (47, false), (57, true), (341, false), (309, true), (281, false), (48, false), (433, true)] else
  bif i == 1822 then [(288, false), (341, false), (315, true), (281, false), (292, false), (433, true)] else
  bif i == 1823 then [(55, true), (396, true), (357, true), (305, true), (57, false), (344, true), (48, false), (51, false)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1816 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1824 then [(53, false), (55, false), (59, true), (314, true), (57, false), (47, false), (341, false), (409, true), (268, true), (48, false), (51, false)] else
  bif i == 1825 then [(59, true), (314, true), (305, true), (57, false), (46, false), (47, false), (341, false), (409, true), (268, true), (48, false), (51, false)] else
  bif i == 1826 then [(55, false), (59, false), (291, true), (308, true), (305, true), (57, false), (46, false), (341, false), (409, true), (48, false), (51, false)] else
  bif i == 1827 then [(305, true), (57, false), (46, false), (47, false), (341, false), (306, true), (272, false), (48, false), (282, true), (433, true)] else
  bif i == 1828 then [(341, false), (48, false), (290, false), (433, true)] else
  bif i == 1829 then [(305, false), (46, false), (48, false), (290, false), (433, true)] else
  bif i == 1830 then [(408, true), (60, true), (47, false), (46, false), (56, false), (57, false), (315, true), (272, false), (282, true), (290, false), (51, false)] else
  bif i == 1831 then [(55, true), (47, false), (46, false), (48, false), (290, false), (433, true)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1832 then [(61, false), (314, true), (47, false), (305, true), (46, false), (304, false), (56, false), (57, false), (409, true), (268, true), (48, false), (433, true)] else
  bif i == 1833 then [(47, false), (46, false), (48, false), (290, false), (433, true)] else
  bif i == 1834 then [(46, false), (48, false), (290, false), (433, true)] else
  bif i == 1835 then [(48, false), (290, false), (433, true)] else
  bif i == 1836 then [(46, true), (290, false), (433, true)] else
  bif i == 1837 then [(288, false), (270, true), (408, true), (290, false), (433, true)] else
  bif i == 1838 then [(281, true), (408, true), (290, false), (433, true)] else
  bif i == 1839 then [(408, true), (290, false), (433, true)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1832 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1840 then [(341, true), (47, false), (308, true), (281, true), (271, false)] else
  bif i == 1841 then [(57, false), (290, false), (433, true)] else
  bif i == 1842 then [(300, false), (290, false), (433, true)] else
  bif i == 1843 then [(50, false), (54, false), (300, true), (344, true), (47, false), (43, false), (305, true), (42, false), (46, false), (51, false)] else
  bif i == 1844 then [(54, false), (300, true), (57, true), (341, false), (47, false), (291, true), (43, false), (305, true), (42, false), (37, false), (281, true), (46, false), (409, true), (51, false)] else
  bif i == 1845 then [(290, false), (433, true)] else
  bif i == 1846 then [(281, true), (259, false), (344, false), (46, false), (52, false), (47, false), (55, false), (433, true)] else
  bif i == 1847 then [(42, false), (344, false), (46, false), (346, false), (52, false), (47, false), (302, true), (433, true)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1848 then [(61, true), (57, false), (357, true), (54, false), (51, false)] else
  bif i == 1849 then [(46, false), (59, true), (52, false), (47, false), (302, true), (433, true)] else
  bif i == 1850 then [(271, true), (47, false), (433, true)] else
  bif i == 1851 then [(314, false), (47, false), (308, true), (433, true)] else
  bif i == 1852 then [(341, false), (46, false), (288, true), (52, false), (47, false), (302, true), (433, true)] else
  bif i == 1853 then [(47, false), (308, true), (433, true)] else
  bif i == 1854 then [(271, false), (341, true), (308, true), (433, true)] else
  bif i == 1855 then [(341, true), (308, true), (433, true)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1848 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1840 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1856 then [(52, false), (43, false), (308, true), (433, true)] else
  bif i == 1857 then [(409, true), (271, true), (308, true), (433, true)] else
  bif i == 1858 then [(61, false), (56, false), (46, false), (281, true), (43, false), (55, false), (433, true)] else
  bif i == 1859 then [(46, false), (271, true), (308, true), (433, true)] else
  bif i == 1860 then [(271, true), (308, true), (433, true)] else
  bif i == 1861 then [(46, true), (308, true), (433, true)] else
  bif i == 1862 then [(304, true), (409, true), (49, false), (282, true), (292, true), (308, true), (46, false), (302, true), (50, false)] else
  bif i == 1863 then [(409, true), (308, true), (433, true)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(308, true), (433, true)] else
  bif i == 1865 then [(42, false), (302, true), (46, false), (433, true)] else
  bif i == 1866 then [(302, true), (46, false), (433, true)] else
  bif i == 1867 then [(341, false), (54, false), (38, false), (271, true), (46, false), (433, true)] else
  bif i == 1868 then [(54, false), (38, false), (271, true), (46, false), (433, true)] else
  bif i == 1869 then [(300, true), (54, true), (306, true), (43, false), (46, false), (290, true)] else
  bif i == 1870 then [(53, true), (56, false), (281, true), (271, true), (46, false), (433, true)] else
  bif i == 1871 then [(341, true), (281, true), (271, true), (46, false), (433, true)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1872 then [(53, false), (55, false), (341, false), (48, false), (281, true), (43, false), (46, false), (433, true)] else
  bif i == 1873 then [(281, true), (271, true), (46, false), (433, true)] else
  bif i == 1874 then [(271, true), (46, false), (433, true)] else
  bif i == 1875 then [(281, false), (53, false), (328, true), (433, true)] else
  bif i == 1876 then [(54, false), (281, true), (53, false), (271, false), (409, true), (46, false), (290, true)] else
  bif i == 1877 then [(341, true), (54, true), (53, false), (280, false), (433, true)] else
  bif i == 1878 then [(53, false), (46, false), (433, true)] else
  bif i == 1879 then [(327, true), (341, false), (54, true), (281, true), (46, false), (433, true)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1880 then [(341, false), (54, true), (281, true), (46, false), (433, true)] else
  bif i == 1881 then [(300, true), (408, true), (54, true), (281, true), (46, false), (433, true)] else
  bif i == 1882 then [(48, false), (281, true), (46, false), (433, true)] else
  bif i == 1883 then [(43, false), (47, false), (55, false), (281, true), (46, false), (433, true)] else
  bif i == 1884 then [(39, true), (44, false), (42, false), (264, true), (46, false)] else
  bif i == 1885 then [(408, true), (54, true), (281, true), (46, false), (433, true)] else
  bif i == 1886 then [(54, true), (281, true), (46, false), (433, true)] else
  bif i == 1887 then [(281, true), (46, false), (433, true)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1880 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1888 then [(46, false), (433, true)] else
  bif i == 1889 then [(47, false), (57, false), (433, true)] else
  bif i == 1890 then [(280, true), (354, true), (56, false), (57, false), (433, true)] else
  bif i == 1891 then [(280, false), (289, false), (433, true)] else
  bif i == 1892 then [(354, false), (363, true)] else
  bif i == 1893 then [(57, false), (433, true)] else
  bif i == 1894 then [(280, true), (433, true)] else
  bif i == 1895 then [(433, true)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1896 then [(248, false)] else
  bif i == 1897 then [(227, false)] else
  bif i == 1898 then [(226, false)] else
  bif i == 1899 then [(349, true), (51, false), (64, false), (58, false), (59, false), (56, false), (390, true), (378, true), (68, false), (354, true)] else
  bif i == 1900 then [(353, true), (50, false), (56, false), (396, true)] else
  bif i == 1901 then [(37, false), (31, false), (28, false), (200, true), (40, false), (39, false)] else
  bif i == 1902 then [(208, true), (37, false), (200, false), (192, false), (43, false), (30, true), (40, false), (29, true), (39, false)] else
  bif i == 1903 then [(136, true), (176, true), (185, false), (223, true), (125, false)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1896 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1904 then [(31, false), (36, true), (27, false), (201, true), (43, false), (30, false), (39, false)] else
  bif i == 1905 then [(206, true), (29, true), (39, false)] else
  bif i == 1906 then [(35, true), (173, true), (197, true), (73, false), (60, false), (47, false), (58, false), (69, false)] else
  bif i == 1907 then [(21, true), (23, true), (25, true), (174, true), (18, false)] else
  bif i == 1908 then [(173, true), (36, false), (31, false), (41, false), (25, true), (18, false)] else
  bif i == 1909 then [(341, true), (60, false), (59, false), (58, false)] else
  bif i == 1910 then [(36, false), (48, false), (34, false), (264, true), (45, false), (42, false)] else
  bif i == 1911 then [(397, true), (374, false), (47, false), (382, false), (66, true), (38, false), (56, false)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1912 then [(288, false), (315, true), (55, true), (50, false), (52, false), (56, false)] else
  bif i == 1913 then [(48, true), (293, true), (297, true), (41, false), (45, false), (43, false), (46, true)] else
  bif i == 1914 then [(411, true), (347, false), (53, false), (62, true), (60, true), (55, false), (45, false), (37, false), (50, false)] else
  bif i == 1915 then [(434, true), (283, false), (407, false)] else
  bif i == 1916 then [(92, true), (9, false), (8, true), (6, true), (13, false), (11, false)] else
  bif i == 1917 then [(200, false), (157, false), (32, false), (221, true), (12, false), (17, false)] else
  bif i == 1918 then [(27, false), (167, true), (32, false), (12, false), (17, false)] else
  bif i == 1919 then [(282, false), (329, true), (434, true), (54, true), (288, false)] else
  []

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  bif i.blt 1912 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  bif i.blt 1904 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  bif i.blt 1888 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  bif i.blt 1856 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  bif i == 1920 then [(341, false), (60, false), (56, false), (408, true), (52, false)] else
  bif i == 1921 then [(57, false), (357, true), (343, true), (51, false), (39, false), (45, false)] else
  bif i == 1922 then [(206, true), (34, true), (39, false)] else
  bif i == 1923 then [(224, false), (137, false)] else
  bif i == 1924 then [(212, false), (175, false)] else
  bif i == 1925 then [(211, false), (175, false)] else
  bif i == 1926 then [(178, false), (208, false)] else
  bif i == 1927 then [(245, true), (223, false)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1928 then [(223, false), (138, false)] else
  bif i == 1929 then [(212, false), (174, false)] else
  bif i == 1930 then [(225, false), (136, false)] else
  bif i == 1931 then [(244, true), (222, false)] else
  bif i == 1932 then [(222, false), (139, false)] else
  bif i == 1933 then [(213, false), (173, false)] else
  bif i == 1934 then [(243, true), (221, false)] else
  bif i == 1935 then [(140, false), (221, false)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1928 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1936 then [(241, true), (219, false)] else
  bif i == 1937 then [(242, true), (220, false)] else
  bif i == 1938 then [(141, false), (220, false)] else
  bif i == 1939 then [(246, true), (224, false)] else
  bif i == 1940 then [(177, false), (209, false)] else
  bif i == 1941 then [(211, false), (176, false)] else
  bif i == 1942 then [(210, false), (176, false)] else
  bif i == 1943 then [(247, true), (225, false)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1944 then [(115, false), (20, false), (138, true), (14, true)] else
  bif i == 1945 then [(284, false), (330, true), (435, true)] else
  bif i == 1946 then [(62, true), (61, true), (57, false), (349, false), (55, false), (409, true), (63, false), (341, false), (58, false), (53, false)] else
  bif i == 1947 then [(396, true), (351, true), (58, false), (53, false)] else
  bif i == 1948 then [(190, false), (221, true), (196, false), (32, true), (72, false), (59, false), (46, false)] else
  bif i == 1949 then [(136, true), (222, true), (176, true), (185, false), (223, true)] else
  bif i == 1950 then [(200, false), (155, false), (25, true), (209, true), (221, true), (28, true), (29, true), (31, true)] else
  bif i == 1951 then [(386, false), (74, false), (62, false), (396, true), (58, false)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1944 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1936 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1952 then [(6, true), (137, true), (12, true)] else
  bif i == 1953 then [(14, true), (11, false), (126, true), (106, false), (137, true)] else
  bif i == 1954 then [(408, true), (305, true), (48, false), (49, false)] else
  bif i == 1955 then [(434, true), (329, false), (296, false), (280, false)] else
  bif i == 1956 then [(345, false), (374, false), (62, false), (56, false), (46, false), (51, false), (50, false), (408, true)] else
  bif i == 1957 then [(341, false), (51, false), (36, false), (43, false), (50, false), (408, true)] else
  bif i == 1958 then [(59, false), (396, true), (38, false), (40, false), (45, false), (56, false), (48, false), (354, true), (52, false)] else
  bif i == 1959 then [(175, true), (106, true), (164, false), (23, true), (13, false), (117, true), (137, true), (7, false), (2, false)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1960 then [(362, true), (353, false)] else
  bif i == 1961 then [(57, true), (364, true), (343, false), (41, false), (48, false), (300, true), (46, false)] else
  bif i == 1962 then [(364, true), (353, false), (60, true), (343, false), (345, false), (41, false), (51, false), (46, false)] else
  bif i == 1963 then [(396, true), (58, false), (382, false), (56, false), (47, false), (42, false), (50, false), (38, false)] else
  bif i == 1964 then [(196, true), (37, false), (38, false)] else
  bif i == 1965 then [(364, true), (61, false), (349, false), (58, true), (55, false), (56, true)] else
  bif i == 1966 then [(293, false), (327, true), (47, true)] else
  bif i == 1967 then [(155, true), (19, false), (17, false)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1960 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1968 then [(112, true), (15, false), (106, true)] else
  bif i == 1969 then [(349, false), (306, true), (357, true), (396, true), (408, true), (54, true), (50, false)] else
  bif i == 1970 then [(310, true), (52, true), (46, false), (345, false), (408, true), (54, true), (300, false), (50, false), (41, false)] else
  bif i == 1971 then [(282, true), (46, false), (48, false), (259, false), (39, true), (45, true)] else
  bif i == 1972 then [(18, false), (159, true), (28, false), (15, false), (106, true), (137, true), (13, false)] else
  bif i == 1973 then [(6, true), (2, false), (116, false), (97, true), (11, false), (137, true)] else
  bif i == 1974 then [(21, false), (24, false), (18, false), (16, false), (17, false), (116, false), (97, true), (106, true), (137, true)] else
  bif i == 1975 then [(6, true), (16, false), (116, false), (97, true), (106, true), (137, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1976 then [(407, true), (292, false), (319, true), (46, true), (32, false), (17, false), (2, false)] else
  bif i == 1977 then [(408, true), (68, true), (345, false), (43, false), (30, false), (17, false)] else
  bif i == 1978 then [(98, true), (10, false), (4, true), (87, false), (77, false), (20, false), (15, false)] else
  bif i == 1979 then [(87, false), (40, false), (139, true), (106, false), (120, false), (30, false), (9, true), (20, false)] else
  bif i == 1980 then [(358, true), (54, false), (62, true), (61, true), (57, false), (51, false)] else
  bif i == 1981 then [(60, false), (64, true), (410, true), (65, true), (59, false), (62, true), (349, false), (341, true)] else
  bif i == 1982 then [(64, true), (410, true), (65, true), (59, false), (53, false), (62, true), (61, true), (341, true)] else
  bif i == 1983 then [(137, true), (2, true), (21, false), (12, true)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1952 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1984 then [(126, true), (97, true), (2, true), (21, false), (12, true)] else
  bif i == 1985 then [(98, true), (0, true), (16, true), (9, false), (120, true), (77, false), (87, false)] else
  bif i == 1986 then [(436, true), (300, false), (407, false), (297, false), (283, false)] else
  bif i == 1987 then [(116, true), (18, false), (19, false)] else
  bif i == 1988 then [(138, true), (12, true), (16, false), (155, true), (14, true), (151, true)] else
  bif i == 1989 then [(11, false), (88, true), (16, false), (172, true), (23, false), (15, false), (19, false)] else
  bif i == 1990 then [(396, true), (61, false), (56, false), (58, false), (386, false), (51, false), (44, false)] else
  bif i == 1991 then [(410, true), (58, true), (354, false), (386, false), (54, false), (51, false), (57, true)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1992 then [(122, false), (16, false), (139, true), (21, true), (7, true), (157, true), (24, false)] else
  bif i == 1993 then [(207, true), (172, true), (196, false), (188, false), (24, false), (20, false)] else
  bif i == 1994 then [(7, true), (97, true), (32, false), (16, false), (24, false)] else
  bif i == 1995 then [(127, true), (29, false), (106, false), (120, false), (116, false), (19, false), (13, true), (24, false)] else
  bif i == 1996 then [(96, true), (11, false), (19, false), (15, false)] else
  bif i == 1997 then [(104, true), (97, true), (11, false), (15, false), (20, false)] else
  bif i == 1998 then [(96, true), (105, true), (15, false), (20, false)] else
  bif i == 1999 then [(97, true), (10, false), (9, false), (15, false), (20, false)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1992 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 2000 then [(109, true), (97, true), (12, true), (15, false), (20, false)] else
  bif i == 2001 then [(96, true), (128, true), (12, true), (13, true), (15, false), (20, false)] else
  bif i == 2002 then [(106, false), (109, true), (137, true), (15, false), (20, false)] else
  bif i == 2003 then [(97, true), (11, false), (8, true), (16, false), (21, false)] else
  bif i == 2004 then [(137, true), (120, false), (116, false), (15, false), (20, false)] else
  bif i == 2005 then [(30, true), (25, false), (33, false), (189, true), (28, true)] else
  bif i == 2006 then [(164, false), (168, true), (174, true), (16, false), (24, false), (20, false)] else
  bif i == 2007 then [(184, true), (192, true)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 2008 then [(125, true), (23, false), (11, false), (20, false)] else
  bif i == 2009 then [(173, true), (23, true), (21, true), (24, false)] else
  bif i == 2010 then [(138, true), (11, true), (116, false), (13, true), (15, false), (20, false)] else
  bif i == 2011 then [(138, true), (23, false), (16, true), (13, true), (15, false), (20, false)] else
  bif i == 2012 then [(180, true), (21, false), (173, true), (24, false), (15, false)] else
  bif i == 2013 then [(151, true), (17, false), (21, false), (20, false)] else
  bif i == 2014 then [(18, false), (21, false), (138, true), (13, true), (24, false), (15, false), (20, false)] else
  bif i == 2015 then [(408, true), (341, false), (305, true)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2008 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2000 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 2016 then [(284, false), (435, true), (407, false)] else
  bif i == 2017 then [(407, true), (372, false)] else
  bif i == 2018 then [(407, true), (66, true)] else
  bif i == 2019 then [(407, true), (53, false)] else
  bif i == 2020 then [(407, true), (50, false)] else
  bif i == 2021 then [(407, true), (386, false)] else
  bif i == 2022 then [(407, true), (374, false)] else
  bif i == 2023 then [(407, true), (54, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 2024 then [(407, true), (70, false)] else
  bif i == 2025 then [(407, true), (52, false)] else
  bif i == 2026 then [(407, true), (303, true)] else
  bif i == 2027 then [(407, true), (71, true)] else
  bif i == 2028 then [(407, true), (306, true)] else
  bif i == 2029 then [(407, true), (51, false)] else
  bif i == 2030 then [(407, true), (310, true)] else
  bif i == 2031 then [(217, true), (196, false)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 2032 then [(217, true), (182, false)] else
  bif i == 2033 then [(217, true), (184, false)] else
  bif i == 2034 then [(217, true), (12, false)] else
  bif i == 2035 then [(172, true), (23, true)] else
  bif i == 2036 then [(172, true), (17, false)] else
  bif i == 2037 then [(172, true), (137, true)] else
  bif i == 2038 then [(217, true), (16, false)] else
  bif i == 2039 then [(217, true), (15, false)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 2040 then [(217, true), (14, false)] else
  bif i == 2041 then [(217, true), (115, true)] else
  bif i == 2042 then [(217, true), (118, true)] else
  bif i == 2043 then [(217, true), (138, true)] else
  bif i == 2044 then [(213, false), (225, true)] else
  bif i == 2045 then [(96, true), (5, true)] else
  bif i == 2046 then [(292, true), (288, true)] else
  bif i == 2047 then [(217, true), (122, true)] else
  []

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  bif i.blt 2040 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  bif i.blt 2032 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  bif i.blt 2016 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  bif i.blt 1984 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i.blt 1920 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 1792 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 1536 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 1024 then databaseL i else databaseR i

end Erdos142Kernel.Wave4R75B48Data2

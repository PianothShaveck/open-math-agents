module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.R24Certificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  if i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  if i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  if i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  if i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  if i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  if i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  if i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  if i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  []

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  if i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  if i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  if i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  if i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  if i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  if i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  if i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  if i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  []

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  if i < 8 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  if i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  if i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  if i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  if i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  if i == 20 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  if i == 21 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  if i == 22 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  if i == 23 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  []

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  if i == 24 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  if i == 25 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  if i == 26 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  if i == 27 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  if i == 28 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  if i == 29 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  if i == 30 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  if i == 31 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  []

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  if i < 24 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  if i < 16 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  if i == 32 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  if i == 33 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  if i == 34 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  if i == 35 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  if i == 36 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  if i == 37 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  if i == 38 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  if i == 39 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  []

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  if i == 40 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  if i == 41 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  if i == 42 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  if i == 43 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  if i == 44 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  if i == 45 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  if i == 46 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  if i == 47 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  []

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  if i < 40 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  if i == 48 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  if i == 49 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  if i == 50 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  if i == 51 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  if i == 52 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  if i == 53 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  if i == 54 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  if i == 55 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  if i == 56 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  if i == 57 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  if i == 58 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  if i == 59 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  []

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  if i == 60 then [(2, true), (24, true)] else
  if i == 61 then [(1, true), (24, true)] else
  if i == 62 then [(1, true), (2, true), (25, true)] else
  if i == 63 then [(24, false), (26, true)] else
  if i == 64 then [(25, false), (27, true)] else
  []

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  if i < 60 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  if i < 56 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  if i < 48 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  if i < 32 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  if i == 65 then [(0, true), (26, true)] else
  if i == 66 then [(0, true), (24, false), (27, true)] else
  if i == 67 then [(0, true), (25, false), (28, true)] else
  if i == 68 then [(5, true), (29, true)] else
  if i == 69 then [(4, true), (29, true)] else
  if i == 70 then [(4, true), (5, true), (30, true)] else
  if i == 71 then [(29, false), (31, true)] else
  if i == 72 then [(30, false), (32, true)] else
  []

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  if i == 73 then [(3, true), (31, true)] else
  if i == 74 then [(3, true), (29, false), (32, true)] else
  if i == 75 then [(3, true), (30, false), (33, true)] else
  if i == 76 then [(31, false), (34, true)] else
  if i == 77 then [(32, false), (35, true)] else
  if i == 78 then [(33, false), (36, true)] else
  if i == 79 then [(26, false), (34, true)] else
  if i == 80 then [(26, false), (31, false), (35, true)] else
  []

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  if i < 73 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  if i == 81 then [(26, false), (32, false), (36, true)] else
  if i == 82 then [(26, false), (33, false), (37, true)] else
  if i == 83 then [(27, false), (35, true)] else
  if i == 84 then [(27, false), (31, false), (36, true)] else
  if i == 85 then [(27, false), (32, false), (37, true)] else
  if i == 86 then [(27, false), (33, false), (38, true)] else
  if i == 87 then [(28, false), (36, true)] else
  if i == 88 then [(28, false), (31, false), (37, true)] else
  []

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  if i == 89 then [(28, false), (32, false), (38, true)] else
  if i == 90 then [(28, false), (33, false), (39, true)] else
  if i == 91 then [(8, true), (40, true)] else
  if i == 92 then [(7, true), (40, true)] else
  if i == 93 then [(7, true), (8, true), (41, true)] else
  if i == 94 then [(40, false), (42, true)] else
  if i == 95 then [(41, false), (43, true)] else
  if i == 96 then [(6, true), (42, true)] else
  []

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  if i < 89 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  if i < 81 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  if i == 97 then [(6, true), (40, false), (43, true)] else
  if i == 98 then [(6, true), (41, false), (44, true)] else
  if i == 99 then [(11, true), (45, true)] else
  if i == 100 then [(10, true), (45, true)] else
  if i == 101 then [(10, true), (11, true), (46, true)] else
  if i == 102 then [(45, false), (47, true)] else
  if i == 103 then [(46, false), (48, true)] else
  if i == 104 then [(9, true), (47, true)] else
  []

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  if i == 105 then [(9, true), (45, false), (48, true)] else
  if i == 106 then [(9, true), (46, false), (49, true)] else
  if i == 107 then [(47, false), (50, true)] else
  if i == 108 then [(48, false), (51, true)] else
  if i == 109 then [(49, false), (52, true)] else
  if i == 110 then [(42, false), (50, true)] else
  if i == 111 then [(42, false), (47, false), (51, true)] else
  if i == 112 then [(42, false), (48, false), (52, true)] else
  []

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  if i < 105 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  if i == 113 then [(42, false), (49, false), (53, true)] else
  if i == 114 then [(43, false), (51, true)] else
  if i == 115 then [(43, false), (47, false), (52, true)] else
  if i == 116 then [(43, false), (48, false), (53, true)] else
  if i == 117 then [(43, false), (49, false), (54, true)] else
  if i == 118 then [(44, false), (52, true)] else
  if i == 119 then [(44, false), (47, false), (53, true)] else
  if i == 120 then [(44, false), (48, false), (54, true)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  if i == 121 then [(44, false), (49, false), (55, true)] else
  if i == 122 then [(50, false), (56, true)] else
  if i == 123 then [(51, false), (57, true)] else
  if i == 124 then [(52, false), (58, true)] else
  []

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  if i == 125 then [(53, false), (59, true)] else
  if i == 126 then [(54, false), (60, true)] else
  if i == 127 then [(55, false), (61, true)] else
  if i == 128 then [(34, false), (56, true)] else
  if i == 129 then [(34, false), (50, false), (57, true)] else
  []

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  if i < 125 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  if i < 121 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  if i < 113 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  if i < 97 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  if i < 65 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  if i == 130 then [(34, false), (51, false), (58, true)] else
  if i == 131 then [(34, false), (52, false), (59, true)] else
  if i == 132 then [(34, false), (53, false), (60, true)] else
  if i == 133 then [(34, false), (54, false), (61, true)] else
  if i == 134 then [(34, false), (55, false)] else
  if i == 135 then [(35, false), (57, true)] else
  if i == 136 then [(35, false), (50, false), (58, true)] else
  if i == 137 then [(35, false), (51, false), (59, true)] else
  []

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  if i == 138 then [(35, false), (52, false), (60, true)] else
  if i == 139 then [(35, false), (53, false), (61, true)] else
  if i == 140 then [(35, false), (54, false)] else
  if i == 141 then [(36, false), (58, true)] else
  if i == 142 then [(36, false), (50, false), (59, true)] else
  if i == 143 then [(36, false), (51, false), (60, true)] else
  if i == 144 then [(36, false), (52, false), (61, true)] else
  if i == 145 then [(36, false), (53, false)] else
  []

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  if i < 138 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  if i == 146 then [(37, false), (59, true)] else
  if i == 147 then [(37, false), (50, false), (60, true)] else
  if i == 148 then [(37, false), (51, false), (61, true)] else
  if i == 149 then [(37, false), (52, false)] else
  if i == 150 then [(38, false), (60, true)] else
  if i == 151 then [(38, false), (50, false), (61, true)] else
  if i == 152 then [(38, false), (51, false)] else
  if i == 153 then [(39, false), (61, true)] else
  []

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  if i == 154 then [(39, false), (50, false)] else
  if i == 155 then [(14, true), (62, true)] else
  if i == 156 then [(13, true), (62, true)] else
  if i == 157 then [(13, true), (14, true), (63, true)] else
  if i == 158 then [(62, false), (64, true)] else
  if i == 159 then [(63, false), (65, true)] else
  if i == 160 then [(12, true), (64, true)] else
  if i == 161 then [(12, true), (62, false), (65, true)] else
  []

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  if i < 154 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  if i < 146 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  if i == 162 then [(12, true), (63, false), (66, true)] else
  if i == 163 then [(17, true), (67, true)] else
  if i == 164 then [(16, true), (67, true)] else
  if i == 165 then [(16, true), (17, true), (68, true)] else
  if i == 166 then [(67, false), (69, true)] else
  if i == 167 then [(68, false), (70, true)] else
  if i == 168 then [(15, true), (69, true)] else
  if i == 169 then [(15, true), (67, false), (70, true)] else
  []

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  if i == 170 then [(15, true), (68, false), (71, true)] else
  if i == 171 then [(69, false), (72, true)] else
  if i == 172 then [(70, false), (73, true)] else
  if i == 173 then [(71, false), (74, true)] else
  if i == 174 then [(64, false), (72, true)] else
  if i == 175 then [(64, false), (69, false), (73, true)] else
  if i == 176 then [(64, false), (70, false), (74, true)] else
  if i == 177 then [(64, false), (71, false), (75, true)] else
  []

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  if i < 170 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  if i == 178 then [(65, false), (73, true)] else
  if i == 179 then [(65, false), (69, false), (74, true)] else
  if i == 180 then [(65, false), (70, false), (75, true)] else
  if i == 181 then [(65, false), (71, false), (76, true)] else
  if i == 182 then [(66, false), (74, true)] else
  if i == 183 then [(66, false), (69, false), (75, true)] else
  if i == 184 then [(66, false), (70, false), (76, true)] else
  if i == 185 then [(66, false), (71, false), (77, true)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  if i == 186 then [(20, true), (78, true)] else
  if i == 187 then [(19, true), (78, true)] else
  if i == 188 then [(19, true), (20, true), (79, true)] else
  if i == 189 then [(78, false), (80, true)] else
  []

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  if i == 190 then [(79, false), (81, true)] else
  if i == 191 then [(18, true), (80, true)] else
  if i == 192 then [(18, true), (78, false), (81, true)] else
  if i == 193 then [(18, true), (79, false), (82, true)] else
  if i == 194 then [(23, true), (83, true)] else
  []

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  if i < 190 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  if i < 186 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  if i < 178 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  if i < 162 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  if i == 195 then [(22, true), (83, true)] else
  if i == 196 then [(22, true), (23, true), (84, true)] else
  if i == 197 then [(83, false), (85, true)] else
  if i == 198 then [(84, false), (86, true)] else
  if i == 199 then [(21, true), (85, true)] else
  if i == 200 then [(21, true), (83, false), (86, true)] else
  if i == 201 then [(21, true), (84, false), (87, true)] else
  if i == 202 then [(85, false), (88, true)] else
  []

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  if i == 203 then [(86, false), (89, true)] else
  if i == 204 then [(87, false), (90, true)] else
  if i == 205 then [(80, false), (88, true)] else
  if i == 206 then [(80, false), (85, false), (89, true)] else
  if i == 207 then [(80, false), (86, false), (90, true)] else
  if i == 208 then [(80, false), (87, false), (91, true)] else
  if i == 209 then [(81, false), (89, true)] else
  if i == 210 then [(81, false), (85, false), (90, true)] else
  []

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  if i < 203 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  if i == 211 then [(81, false), (86, false), (91, true)] else
  if i == 212 then [(81, false), (87, false), (92, true)] else
  if i == 213 then [(82, false), (90, true)] else
  if i == 214 then [(82, false), (85, false), (91, true)] else
  if i == 215 then [(82, false), (86, false), (92, true)] else
  if i == 216 then [(82, false), (87, false), (93, true)] else
  if i == 217 then [(88, false), (94, true)] else
  if i == 218 then [(89, false), (95, true)] else
  []

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  if i == 219 then [(90, false), (96, true)] else
  if i == 220 then [(91, false), (97, true)] else
  if i == 221 then [(92, false), (98, true)] else
  if i == 222 then [(93, false), (99, true)] else
  if i == 223 then [(72, false), (94, true)] else
  if i == 224 then [(72, false), (88, false), (95, true)] else
  if i == 225 then [(72, false), (89, false), (96, true)] else
  if i == 226 then [(72, false), (90, false), (97, true)] else
  []

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  if i < 219 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  if i < 211 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  if i == 227 then [(72, false), (91, false), (98, true)] else
  if i == 228 then [(72, false), (92, false), (99, true)] else
  if i == 229 then [(72, false), (93, false)] else
  if i == 230 then [(73, false), (95, true)] else
  if i == 231 then [(73, false), (88, false), (96, true)] else
  if i == 232 then [(73, false), (89, false), (97, true)] else
  if i == 233 then [(73, false), (90, false), (98, true)] else
  if i == 234 then [(73, false), (91, false), (99, true)] else
  []

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  if i == 235 then [(73, false), (92, false)] else
  if i == 236 then [(74, false), (96, true)] else
  if i == 237 then [(74, false), (88, false), (97, true)] else
  if i == 238 then [(74, false), (89, false), (98, true)] else
  if i == 239 then [(74, false), (90, false), (99, true)] else
  if i == 240 then [(74, false), (91, false)] else
  if i == 241 then [(75, false), (97, true)] else
  if i == 242 then [(75, false), (88, false), (98, true)] else
  []

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  if i < 235 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  if i == 243 then [(75, false), (89, false), (99, true)] else
  if i == 244 then [(75, false), (90, false)] else
  if i == 245 then [(76, false), (98, true)] else
  if i == 246 then [(76, false), (88, false), (99, true)] else
  if i == 247 then [(76, false), (89, false)] else
  if i == 248 then [(77, false), (99, true)] else
  if i == 249 then [(77, false), (88, false)] else
  if i == 250 then [(94, false), (100, true)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  if i == 251 then [(95, false), (101, true)] else
  if i == 252 then [(96, false), (102, true)] else
  if i == 253 then [(97, false), (103, true)] else
  if i == 254 then [(98, false), (104, true)] else
  []

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  if i == 255 then [(99, false), (105, true)] else
  if i == 256 then [(56, false), (100, true)] else
  if i == 257 then [(56, false), (94, false), (101, true)] else
  if i == 258 then [(56, false), (95, false), (102, true)] else
  if i == 259 then [(56, false), (96, false), (103, true)] else
  []

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  if i < 255 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  if i < 251 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  if i < 243 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  if i < 227 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  if i < 195 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  if i < 130 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  if i == 260 then [(56, false), (97, false), (104, true)] else
  if i == 261 then [(56, false), (98, false), (105, true)] else
  if i == 262 then [(56, false), (99, false)] else
  if i == 263 then [(57, false), (101, true)] else
  if i == 264 then [(57, false), (94, false), (102, true)] else
  if i == 265 then [(57, false), (95, false), (103, true)] else
  if i == 266 then [(57, false), (96, false), (104, true)] else
  if i == 267 then [(57, false), (97, false), (105, true)] else
  []

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  if i == 268 then [(57, false), (98, false)] else
  if i == 269 then [(58, false), (102, true)] else
  if i == 270 then [(58, false), (94, false), (103, true)] else
  if i == 271 then [(58, false), (95, false), (104, true)] else
  if i == 272 then [(58, false), (96, false), (105, true)] else
  if i == 273 then [(58, false), (97, false)] else
  if i == 274 then [(59, false), (103, true)] else
  if i == 275 then [(59, false), (94, false), (104, true)] else
  []

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  if i < 268 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  if i == 276 then [(59, false), (95, false), (105, true)] else
  if i == 277 then [(59, false), (96, false)] else
  if i == 278 then [(60, false), (104, true)] else
  if i == 279 then [(60, false), (94, false), (105, true)] else
  if i == 280 then [(60, false), (95, false)] else
  if i == 281 then [(61, false), (105, true)] else
  if i == 282 then [(61, false), (94, false)] else
  if i == 283 then [(50, true)] else
  []

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  if i == 284 then [(34, true)] else
  if i == 285 then [(57, true)] else
  if i == 286 then [(98, false)] else
  if i == 287 then [(76, false)] else
  if i == 288 then [(72, true)] else
  if i == 289 then [(91, false)] else
  if i == 290 then [(69, true), (80, true)] else
  if i == 291 then [(80, true), (73, true), (51, true)] else
  []

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  if i < 284 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  if i < 276 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  if i == 292 then [(11, true), (64, true), (51, true)] else
  if i == 293 then [(64, true), (70, true), (58, true)] else
  if i == 294 then [(9, false), (42, true), (73, true), (58, true)] else
  if i == 295 then [(13, true), (10, false), (8, false), (16, false), (65, true)] else
  if i == 296 then [(42, true), (73, true), (58, true)] else
  if i == 297 then [(73, true), (58, true)] else
  if i == 298 then [(15, false), (18, true), (16, false), (40, false), (12, false), (45, true), (58, true)] else
  if i == 299 then [(24, true), (15, true), (86, true), (80, false), (16, false), (6, false), (7, false), (12, false), (64, false), (11, false)] else
  []

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  if i == 300 then [(24, false), (9, false), (6, false), (12, false), (35, true)] else
  if i == 301 then [(16, false), (18, true), (8, true), (12, false), (64, false), (45, true), (58, true)] else
  if i == 302 then [(15, true), (16, true), (80, false), (2, false), (7, false), (12, false), (64, false)] else
  if i == 303 then [(18, true), (8, true), (12, false), (64, false), (45, true), (58, true)] else
  if i == 304 then [(16, true), (86, true), (68, true), (15, true), (18, false), (2, false), (7, false), (12, false), (64, false)] else
  if i == 305 then [(8, true), (12, false), (13, true), (45, true), (58, true)] else
  if i == 306 then [(15, true), (21, true), (2, false), (65, false), (7, false), (12, false)] else
  if i == 307 then [(21, true), (2, false), (0, false), (3, false), (65, false), (5, false), (7, false), (12, false), (45, true), (90, true)] else
  []

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  if i < 300 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  if i == 308 then [(15, false), (79, true), (0, false), (3, false), (5, false), (7, false), (45, true)] else
  if i == 309 then [(12, false), (13, true), (45, true), (58, true)] else
  if i == 310 then [(26, true), (6, false), (8, false), (15, true), (12, true), (13, true), (11, false), (30, true)] else
  if i == 311 then [(8, false), (7, false), (15, true), (13, true), (45, true), (58, true)] else
  if i == 312 then [(31, true), (6, false), (7, false)] else
  if i == 313 then [(21, true), (6, false), (69, false), (12, true), (13, true), (10, false)] else
  if i == 314 then [(7, false), (15, true), (13, true), (45, true), (58, true)] else
  if i == 315 then [(15, true), (13, true), (45, true), (58, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  if i == 316 then [(66, false), (21, false), (16, true), (15, false)] else
  if i == 317 then [(88, true), (14, false), (6, false), (10, false)] else
  if i == 318 then [(80, true), (17, false), (21, false)] else
  if i == 319 then [(16, true), (6, false), (15, false), (12, true), (13, true), (45, true)] else
  []

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  if i == 320 then [(1, true), (6, false), (35, true)] else
  if i == 321 then [(80, false), (17, false), (21, true), (16, false), (15, false), (12, true), (13, true), (11, false), (90, true)] else
  if i == 322 then [(6, false), (13, true), (45, true), (58, true)] else
  if i == 323 then [(6, true), (45, true), (51, true)] else
  if i == 324 then [(16, false), (3, false), (7, false), (8, false), (13, false), (1, false), (6, false), (10, false), (11, false), (90, true)] else
  []

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  if i < 320 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  if i < 316 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  if i < 308 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  if i < 292 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  if i == 325 then [(85, false), (16, true), (62, false), (2, false), (3, false), (0, false), (5, false), (7, false), (45, true), (90, true)] else
  if i == 326 then [(40, true), (45, true), (58, true)] else
  if i == 327 then [(7, false), (9, false), (13, false), (1, false), (10, false), (11, false), (30, true)] else
  if i == 328 then [(5, true), (8, false), (6, false), (10, false), (35, true)] else
  if i == 329 then [(80, false), (68, false), (3, false), (0, false), (5, false), (8, false), (64, false), (13, false), (10, false)] else
  if i == 330 then [(68, false), (3, false), (0, false), (5, false), (8, false), (64, false), (13, false), (10, false)] else
  if i == 331 then [(80, true), (84, true), (16, false), (3, false), (8, false), (13, false), (10, false)] else
  if i == 332 then [(24, false), (45, true), (58, true)] else
  []

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  if i == 333 then [(45, true), (58, true)] else
  if i == 334 then [(58, true)] else
  if i == 335 then [(97, false)] else
  if i == 336 then [(90, false)] else
  if i == 337 then [(87, false)] else
  if i == 338 then [(82, false)] else
  if i == 339 then [(73, true), (67, false), (16, false), (13, false)] else
  if i == 340 then [(89, true), (3, false), (80, false), (13, false), (8, false)] else
  []

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  if i < 333 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  if i == 341 then [(78, true), (83, true), (21, false)] else
  if i == 342 then [(35, true), (5, true), (31, false), (8, false), (6, false)] else
  if i == 343 then [(51, true), (64, true), (21, false), (27, true), (3, false), (16, false), (45, false), (6, false)] else
  if i == 344 then [(35, true), (21, false), (89, false), (16, false), (13, false), (31, false), (8, false), (10, true), (6, false)] else
  if i == 345 then [(21, false), (89, false), (3, false), (16, false), (13, false), (31, false), (8, false), (10, true), (45, false), (6, false)] else
  if i == 346 then [(48, true), (20, false), (23, false), (17, false), (73, true), (13, false), (10, true), (45, false)] else
  if i == 347 then [(3, false), (80, false), (16, false), (13, false), (31, false), (8, false), (10, true), (45, false), (6, false)] else
  if i == 348 then [(10, true), (17, false), (35, true), (52, true), (73, true), (13, false), (9, true), (11, false)] else
  []

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  if i == 349 then [(42, true), (10, false), (17, false), (35, true), (73, true), (13, false), (11, false)] else
  if i == 350 then [(64, true), (10, false), (13, false), (11, false)] else
  if i == 351 then [(7, false), (22, false), (6, false), (12, false), (17, false), (35, true)] else
  if i == 352 then [(6, false), (12, false), (78, false), (86, true), (16, false), (10, false), (17, false), (41, true), (35, true), (13, false), (11, false)] else
  if i == 353 then [(17, false), (35, true), (52, true), (73, true), (13, false), (9, true), (11, false)] else
  if i == 354 then [(89, false), (13, false), (9, true), (51, false), (11, false)] else
  if i == 355 then [(73, true), (13, false), (17, true)] else
  if i == 356 then [(88, true)] else
  []

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  if i < 349 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  if i < 341 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  if i == 357 then [(95, true)] else
  if i == 358 then [(74, false)] else
  if i == 359 then [(60, false)] else
  if i == 360 then [(71, false)] else
  if i == 361 then [(53, false)] else
  if i == 362 then [(37, false)] else
  if i == 363 then [(9, true), (11, true), (14, false), (12, false), (52, true)] else
  if i == 364 then [(18, true), (89, true)] else
  []

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  if i == 365 then [(68, false), (59, true), (89, true), (13, false)] else
  if i == 366 then [(15, false), (6, true), (12, false), (9, false), (16, false), (52, true), (89, true), (13, false)] else
  if i == 367 then [(6, true), (12, false), (9, false), (16, false), (59, true), (89, true), (13, false), (67, false)] else
  if i == 368 then [(1, true), (23, false), (47, false), (6, false), (9, false), (18, false), (59, true), (13, false)] else
  if i == 369 then [(12, false), (9, false), (16, false), (59, true), (89, true), (13, false), (67, false)] else
  if i == 370 then [(48, false), (6, false), (9, false), (59, true)] else
  if i == 371 then [(40, true), (46, true), (6, false), (15, false), (9, false), (13, false)] else
  if i == 372 then [(7, false), (6, false), (15, false), (14, false), (9, false), (18, false), (59, true), (13, false)] else
  []

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  if i < 365 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  if i == 373 then [(11, true), (7, true), (42, false), (46, true), (6, false), (14, false), (18, false), (84, true), (59, true), (13, false)] else
  if i == 374 then [(10, false), (11, false), (6, false), (15, false), (14, false), (16, false), (36, true), (89, true)] else
  if i == 375 then [(21, true), (14, false), (16, false), (89, true)] else
  if i == 376 then [(6, false), (15, false), (14, false), (9, false), (16, false), (59, true), (89, true), (13, false)] else
  if i == 377 then [(3, false), (10, false), (8, false), (16, false), (89, true), (13, false)] else
  if i == 378 then [(11, false), (15, false), (14, false), (9, false), (16, false), (59, true), (89, true), (13, false)] else
  if i == 379 then [(9, false), (16, false), (59, true), (89, true), (13, false), (67, false)] else
  if i == 380 then [(10, false), (8, false), (7, false), (9, true), (16, false), (59, true), (89, true), (13, false)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  if i == 381 then [(8, false), (7, false), (9, true), (16, false), (59, true), (89, true), (13, false)] else
  if i == 382 then [(7, false), (16, false), (59, true), (89, true), (13, false), (67, false)] else
  if i == 383 then [(13, false), (17, true)] else
  if i == 384 then [(17, true)] else
  []

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  if i == 385 then [(66, false)] else
  if i == 386 then [(6, false), (35, true), (11, false), (13, true), (16, false), (86, true), (8, false), (7, false)] else
  if i == 387 then [(21, true), (13, true), (16, false), (89, true)] else
  if i == 388 then [(63, false), (9, false), (21, false), (18, false)] else
  if i == 389 then [(35, true), (11, false), (45, false), (13, true), (52, true), (16, false), (89, true), (8, false), (7, false)] else
  []

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  if i < 385 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  if i < 381 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  if i < 373 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  if i < 357 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  if i < 325 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  if i == 390 then [(11, false), (45, false), (13, true), (59, true), (16, false), (89, true), (8, false), (7, false)] else
  if i == 391 then [(46, false), (59, true)] else
  if i == 392 then [(10, true), (13, true), (59, true), (16, false), (89, true), (8, false), (7, false)] else
  if i == 393 then [(13, true), (59, true), (16, false), (89, true), (8, false), (7, false)] else
  if i == 394 then [(10, false), (59, true), (16, false), (89, true), (8, false), (7, false)] else
  if i == 395 then [(32, false), (5, true), (47, false), (11, false), (13, false), (59, true), (16, false), (89, true), (8, false)] else
  if i == 396 then [(59, true), (16, false), (89, true), (8, false), (7, false)] else
  if i == 397 then [(9, false), (11, false), (32, true), (13, false), (16, false), (89, true), (8, false), (7, false)] else
  []

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  if i == 398 then [(3, false), (13, false), (89, true), (8, false)] else
  if i == 399 then [(11, false), (32, true), (13, false), (16, false), (89, true), (8, false), (7, false)] else
  if i == 400 then [(32, true), (13, false), (16, false), (89, true), (8, false), (7, false)] else
  if i == 401 then [(5, false), (9, false), (47, false), (32, false), (13, false), (8, false), (7, false)] else
  if i == 402 then [(42, false), (5, true), (11, true), (52, true), (3, true), (13, false), (16, false), (7, false)] else
  if i == 403 then [(9, false), (11, true), (32, false), (3, true), (13, false), (16, false), (8, false), (7, false)] else
  if i == 404 then [(11, true), (13, false), (16, false), (89, true), (8, false), (7, false)] else
  if i == 405 then [(62, false), (47, false), (11, false), (32, false), (73, true), (16, false), (89, true), (7, false)] else
  []

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  if i < 398 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  if i == 406 then [(9, true), (13, false), (16, false), (89, true), (8, false), (7, false)] else
  if i == 407 then [(13, false), (16, false), (89, true), (8, false), (7, false)] else
  if i == 408 then [(16, false), (89, true), (8, false), (7, false)] else
  if i == 409 then [(83, false), (89, true)] else
  if i == 410 then [(21, false), (52, true), (14, false), (12, false), (15, false), (8, false), (89, true)] else
  if i == 411 then [(7, false), (47, false), (9, false), (10, false), (20, false), (59, true), (12, false), (15, false), (8, false), (22, false)] else
  if i == 412 then [(67, false), (8, false), (13, true), (89, true)] else
  if i == 413 then [(67, false), (13, true), (64, false), (8, false)] else
  []

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  if i == 414 then [(11, false), (12, false), (15, false), (64, false), (14, false), (8, false)] else
  if i == 415 then [(14, false), (16, false), (11, true), (9, true), (15, false), (62, false)] else
  if i == 416 then [(73, false), (16, false), (48, false), (8, false)] else
  if i == 417 then [(52, true), (84, true), (13, false), (12, false), (16, false), (11, true), (9, true), (8, false)] else
  if i == 418 then [(16, false), (11, true), (9, true), (15, false), (62, false), (8, false)] else
  if i == 419 then [(11, true), (9, true), (15, false), (62, false), (8, false)] else
  if i == 420 then [(48, false), (3, true), (8, false), (59, true), (52, true)] else
  if i == 421 then [(35, true), (20, false), (15, false), (10, false), (3, true)] else
  []

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  if i < 414 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  if i < 406 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  if i == 422 then [(8, false), (89, true), (59, true), (52, true), (67, false), (9, true)] else
  if i == 423 then [(89, true), (59, true), (52, true), (67, false), (9, true)] else
  if i == 424 then [(73, true), (52, true), (67, false), (9, true)] else
  if i == 425 then [(52, true), (67, false), (9, true)] else
  if i == 426 then [(8, true), (43, true), (12, false), (22, false), (35, true)] else
  if i == 427 then [(67, false), (9, true)] else
  if i == 428 then [(62, true), (12, false), (52, false), (9, true)] else
  if i == 429 then [(8, false), (20, false), (13, false), (12, false), (52, false), (16, false)] else
  []

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  if i == 430 then [(29, true), (3, false), (10, false), (8, true), (20, false), (13, false), (15, false), (27, true), (9, true)] else
  if i == 431 then [(12, false), (52, false), (9, true)] else
  if i == 432 then [(52, false), (9, true)] else
  if i == 433 then [(15, false), (14, false), (12, true), (16, false)] else
  if i == 434 then [(14, false), (12, true), (9, true)] else
  if i == 435 then [(40, false), (65, false), (9, true)] else
  if i == 436 then [(65, false), (9, true)] else
  if i == 437 then [(12, true), (9, true)] else
  []

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  if i < 430 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  if i == 438 then [(62, true), (9, true)] else
  if i == 439 then [(8, false), (14, false), (9, true)] else
  if i == 440 then [(14, false), (9, true)] else
  if i == 441 then [(8, true), (9, true)] else
  if i == 442 then [(40, false), (45, true), (9, true)] else
  if i == 443 then [(1, false), (45, true), (9, true)] else
  if i == 444 then [(45, true), (9, true)] else
  if i == 445 then [(9, true)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  if i == 446 then [(5, true), (36, true), (24, false), (8, false), (16, false), (12, false)] else
  if i == 447 then [(89, false), (24, false), (11, false), (8, false), (16, false), (12, false)] else
  if i == 448 then [(59, true), (40, false), (24, false), (47, false), (12, false)] else
  if i == 449 then [(24, false), (11, false), (47, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  if i == 450 then [(5, false), (63, true), (1, false), (11, false), (8, false)] else
  if i == 451 then [(14, true), (73, true), (11, false)] else
  if i == 452 then [(96, true), (1, false), (11, false), (47, false), (8, false), (16, false)] else
  if i == 453 then [(40, false), (5, true), (59, true), (47, false), (8, false)] else
  if i == 454 then [(14, false), (11, false), (47, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  if i < 450 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  if i < 446 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  if i < 438 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  if i < 422 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  if i == 455 then [(11, false), (47, false), (12, false), (8, false), (16, false)] else
  if i == 456 then [(40, false), (59, true), (5, false), (47, false), (8, false), (16, false), (12, false)] else
  if i == 457 then [(59, true), (5, false), (64, false), (47, false), (8, false), (16, false), (12, false)] else
  if i == 458 then [(96, true), (64, false), (12, false)] else
  if i == 459 then [(64, false), (47, false), (8, false), (16, false), (12, false)] else
  if i == 460 then [(47, false), (8, false), (12, false), (16, false)] else
  if i == 461 then [(8, false), (16, false), (12, false)] else
  if i == 462 then [(89, true), (45, true), (16, false), (12, false)] else
  []

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  if i == 463 then [(41, false), (21, false), (59, true), (11, false), (16, false)] else
  if i == 464 then [(6, false), (29, false), (21, false), (45, true), (16, false), (12, false)] else
  if i == 465 then [(5, true), (21, false), (45, true), (16, false), (12, false)] else
  if i == 466 then [(35, true), (3, true), (7, false), (21, false), (84, true), (79, true), (15, false), (10, false), (12, false)] else
  if i == 467 then [(21, false), (45, true), (16, false), (12, false)] else
  if i == 468 then [(45, true), (16, false), (12, false)] else
  if i == 469 then [(13, true), (21, true), (16, false), (12, false)] else
  if i == 470 then [(59, true), (22, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  if i < 463 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  if i == 471 then [(59, true), (13, false), (16, false), (12, false)] else
  if i == 472 then [(21, true), (16, false), (12, false)] else
  if i == 473 then [(35, true), (5, true)] else
  if i == 474 then [(96, true), (16, false), (12, false)] else
  if i == 475 then [(16, false), (12, false)] else
  if i == 476 then [(64, false), (21, false), (12, false)] else
  if i == 477 then [(89, true), (21, false), (12, false)] else
  if i == 478 then [(21, false), (12, false)] else
  []

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  if i == 479 then [(89, false), (12, false)] else
  if i == 480 then [(35, true), (41, true), (13, false), (12, false)] else
  if i == 481 then [(73, true), (64, true), (12, false)] else
  if i == 482 then [(64, true), (12, false)] else
  if i == 483 then [(13, false), (12, false)] else
  if i == 484 then [(12, false)] else
  if i == 485 then [(64, true)] else
  if i == 486 then [(63, false)] else
  []

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  if i < 479 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  if i < 471 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  if i == 487 then [(70, false)] else
  if i == 488 then [(13, true)] else
  if i == 489 then [(59, true), (47, false), (35, false)] else
  if i == 490 then [(96, true)] else
  if i == 491 then [(59, false)] else
  if i == 492 then [(46, false)] else
  if i == 493 then [(35, false)] else
  if i == 494 then [(52, false)] else
  []

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  if i == 495 then [(5, true)] else
  if i == 496 then [(44, false)] else
  if i == 497 then [(1, false)] else
  if i == 498 then [(24, true)] else
  if i == 499 then [(6, false)] else
  if i == 500 then [(26, true)] else
  if i == 501 then [(41, false)] else
  if i == 502 then [(31, false)] else
  []

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  if i < 495 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  if i == 503 then [(29, false)] else
  if i == 504 then [(3, true)] else
  if i == 505 then [(4, true)] else
  if i == 506 then [(11, false)] else
  if i == 507 then [(45, true)] else
  if i == 508 then [(10, true)] else
  if i == 509 then [(47, true)] else
  if i == 510 then [(43, false)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  if i == 511 then [(40, false)] else
  if i == 512 then [(8, true)] else
  if i == 513 then [(7, true)] else
  if i == 514 then [(89, true)] else
  []

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  if i == 515 then [(16, false)] else
  if i == 516 then [(73, false)] else
  if i == 517 then [(67, true)] else
  if i == 518 then [(69, false)] else
  if i == 519 then [] else
  []

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  if i < 515 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  if i < 511 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  if i < 503 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  if i < 487 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  if i < 455 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  if i < 390 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  if i < 260 then databaseL i else databaseR i

private theorem input_count (cnf : CNF Nat) (h : cnf.clauses.size = 283)
    (matching : Rup.inputsMatch database cnf) (env : Nat → Bool)
    (sat : cnf.eval env = true) : PrefixSat database env 283 := by
  rw [← h]
  exact Rup.inputs_of_cnf matching sat

private theorem block283 {env : Nat → Bool}
    (prior : PrefixSat database env 283) : PrefixSat database env 291 :=
  Rup.checkBlock_sound prior
    [
      [107, 110, 102, 104, 94, 99, 100, 91, 92, 7],
      [76, 79, 71, 73, 63, 68, 69, 60, 61, 1],
      [284, 283, 129],
      [285, 268],
      [286, 245],
      [171, 174, 166, 168, 158, 160, 164, 155, 156, 12],
      [288, 286, 227],
      [189, 187, 191, 166, 168, 163, 164, 15]
    ] (by decide +kernel)

private theorem block291 {env : Nat → Bool}
    (prior : PrefixSat database env 291) : PrefixSat database env 299 :=
  Rup.checkBlock_sound prior
    [
      [172, 167, 108, 189, 191, 186, 187, 290, 175, 158, 160, 155, 156, 32, 164, 165, 169, 31, 99, 102, 105, 111, 42, 96],
      [158, 155, 160, 108, 103, 99, 101, 102, 111, 94, 96, 91, 26],
      [284, 283, 136, 77, 72, 130, 158, 160, 155, 156, 292, 11, 10, 169, 100, 163, 164, 102, 111, 94, 91, 41, 68, 70, 71, 48, 80, 65],
      [283, 284, 94, 92, 91, 96, 172, 293, 175, 168, 178, 130, 108, 103, 136, 77, 5, 6, 68, 101, 74, 27, 39, 156, 161],
      [159, 156, 157, 161, 28],
      [284, 283, 289, 172, 293, 175, 166, 164, 163, 168, 178, 136, 77, 72, 130, 108, 94, 96, 91, 92, 294, 105, 99, 100, 295, 13, 31, 40, 155, 69, 70, 161, 71, 80, 63, 65, 60, 61, 56, 58, 57, 188, 195, 190, 200, 211],
      [283, 284, 289, 130, 114, 95, 136, 77, 172, 178, 159, 293, 175, 166, 168, 163, 164, 296, 111, 102, 104, 99, 100, 29, 156, 157, 295, 161, 14, 91, 93, 97, 39, 73, 74, 80, 68, 63, 65, 60, 61, 56, 58, 57, 186, 195, 192, 200, 211],
      [283, 286, 284, 130, 94, 111, 104, 114, 97, 100, 99, 297, 233, 136, 77, 39, 73, 74, 80, 68, 63, 65, 61, 56, 57, 186, 199, 192, 210]
    ] (by decide +kernel)

private theorem block299 {env : Nat → Bool}
    (prior : PrefixSat database env 299) : PrefixSat database env 307 :=
  Rup.checkBlock_sound prior
    [
      [286, 60, 61, 57, 199, 200, 206, 195, 238, 58, 176, 163, 169],
      [83, 63, 66, 80, 36, 73],
      [284, 283, 286, 297, 233, 191, 207, 136, 130, 114, 91, 97, 94, 111, 104, 300, 95, 93, 99, 298, 299],
      [286, 164, 205, 242, 177, 170, 169, 165, 176, 58, 238, 195, 206, 197],
      [286, 284, 283, 136, 130, 114, 91, 97, 94, 111, 104, 300, 60, 95, 93, 100, 99, 297, 233, 213, 77, 191, 193, 301, 302, 39, 73, 74, 80, 68, 65, 56, 186, 188, 192, 55, 210, 194, 197],
      [302, 165, 189, 58, 186, 187, 195, 17, 200],
      [283, 284, 287, 286, 156, 158, 100, 99, 130, 114, 95, 136, 91, 93, 94, 97, 111, 104, 300, 60, 61, 303, 42, 50, 168, 157, 159, 181, 179, 170, 238, 203, 304, 57, 199, 200, 202, 195, 242, 58, 180, 163, 169],
      [286, 199, 202, 242, 180, 168, 169, 179, 163, 238, 58, 203, 195, 200]
    ] (by decide +kernel)

private theorem block307 {env : Nat → Bool}
    (prior : PrefixSat database env 307) : PrefixSat database env 315 :=
  Rup.checkBlock_sound prior
    [
      [100, 99, 199, 210, 190, 306, 51, 56, 188],
      [100, 99, 51, 56, 188],
      [284, 283, 287, 286, 156, 158, 100, 99, 297, 233, 136, 77, 72, 130, 305, 8, 104, 111, 94, 96, 92, 26, 24, 157, 69, 70, 159, 71, 74, 181, 80, 63, 65, 60, 61, 307, 57, 164, 166, 179, 238, 203, 209, 190, 308, 170, 302, 304, 191],
      [287, 286, 168, 63, 65, 60, 61, 20, 70, 38, 157, 162, 183, 184, 242, 169, 202, 164, 199, 57],
      [284, 283, 309, 100, 99, 136, 77, 72, 130, 7, 104, 111, 96, 310, 80, 71, 73, 68, 69, 3],
      [71, 73, 68, 69, 3],
      [286, 156, 161, 179, 238, 203, 199, 200, 202, 206, 195, 242, 191, 54, 183, 157, 162],
      [283, 284, 287, 286, 168, 156, 309, 161, 100, 99, 130, 114, 136, 311, 91, 97, 312, 80, 63, 60, 61, 313, 57, 164, 169, 180, 184, 242, 162, 205, 157, 191, 50]
    ] (by decide +kernel)

private theorem block315 {env : Nat → Bool}
    (prior : PrefixSat database env 315) : PrefixSat database env 323 :=
  Rup.checkBlock_sound prior
    [
      [284, 283, 287, 156, 309, 161, 181, 100, 99, 136, 83, 64, 77, 72, 130, 114, 95, 168, 170, 314, 92, 93, 97, 310, 313, 80, 71, 73, 68, 69, 2, 62, 57, 164, 165, 169, 41, 184, 157, 162],
      [287, 286, 164, 166, 183, 184, 242, 167, 202, 205, 165, 197, 189, 194, 187, 35],
      [202, 205, 197, 191, 195, 54],
      [189, 191, 186, 187, 17],
      [286, 156, 161, 100, 99, 164, 166, 179, 313, 238, 209, 190, 316, 162, 157, 317, 242, 180, 167, 165, 318, 206, 197, 194, 35, 47, 188],
      [83, 64, 61, 62, 63, 80, 71, 73, 68, 69, 2],
      [286, 199, 210, 207, 200, 206, 194, 238, 182, 162, 157, 14, 47, 192, 186],
      [283, 286, 315, 309, 100, 99, 297, 233, 136, 319, 320, 57, 313, 166, 163, 321, 290]
    ] (by decide +kernel)

private theorem block323 {env : Nat → Bool}
    (prior : PrefixSat database env 323) : PrefixSat database env 331 :=
  Rup.checkBlock_sound prior
    [
      [100, 99, 114, 96, 97, 111, 91, 92, 104, 7],
      [57, 43, 199, 187, 210, 189, 192, 207, 59, 200, 194],
      [286, 164, 158, 202, 210, 242, 190, 177, 308, 170, 169, 176, 180, 238, 161, 203, 206, 304, 191],
      [283, 284, 286, 130, 323, 322, 136, 320, 100, 99, 297, 233, 213, 77, 72, 91, 92, 312, 37, 80, 69, 70, 63, 65, 74, 60, 38, 155, 158, 324, 164, 325, 197, 194, 59, 191, 193, 205, 308, 242, 169, 302, 180, 161],
      [37, 25, 70],
      [77, 72, 68, 70, 71, 22, 80, 60, 63],
      [286, 167, 176, 238, 209, 205, 206, 242, 197, 177, 194, 170, 59, 56, 192, 186],
      [286, 167, 176, 238, 203, 198, 329, 189, 191, 186, 187, 59, 194, 196, 200, 18]
    ] (by decide +kernel)

private theorem block331 {env : Nat → Bool}
    (prior : PrefixSat database env 331) : PrefixSat database env 339 :=
  Rup.checkBlock_sound prior
    [
      [189, 191, 187, 59, 46, 196],
      [286, 284, 283, 136, 130, 323, 320, 322, 326, 94, 111, 104, 100, 114, 95, 77, 72, 99, 327, 93, 328, 49, 9, 160, 297, 233, 204, 83, 63, 66, 80, 73, 330, 165, 57, 199, 201, 210, 331, 207, 200, 194, 195, 59, 46, 192, 187],
      [284, 283, 286, 136, 77, 72, 130, 114, 95, 99, 100, 323, 320, 322, 326, 94, 111, 104, 9, 160, 327, 93, 328, 49, 163, 166, 332, 60, 38, 22, 155, 69, 161, 71, 74, 179, 80, 238, 65, 203, 330, 198, 165, 331, 57, 206, 199],
      [284, 283, 130, 136, 108, 77, 72, 333, 102, 105, 111, 94, 96, 91, 92, 312, 5, 80, 70, 63, 65, 60, 20],
      [334, 273],
      [335, 288, 226],
      [336, 204],
      [336, 213]
    ] (by decide +kernel)

private theorem block339 {env : Nat → Bool}
    (prior : PrefixSat database env 339) : PrefixSat database env 347 :=
  Rup.checkBlock_sound prior
    [
      [166, 172, 175, 169, 158, 160, 155, 12],
      [209, 206, 197, 199, 194, 195, 59, 192, 186, 187, 19],
      [195, 194, 186, 187, 19],
      [77, 80, 72, 63, 65, 70, 60, 20],
      [160, 108, 292, 105, 57, 36, 61, 66],
      [335, 288, 284, 225, 277, 131, 109, 232, 339, 163, 320, 342, 57, 49, 101, 106],
      [335, 288, 283, 225, 277, 142, 84, 232, 339, 163, 344, 137, 108, 343, 103, 105, 175, 101, 29, 168],
      [103, 105, 101, 29, 47, 168, 155, 175, 158]
    ] (by decide +kernel)

private theorem block347 {env : Nat → Bool}
    (prior : PrefixSat database env 347) : PrefixSat database env 355 :=
  Rup.checkBlock_sound prior
    [
      [288, 335, 284, 336, 207, 340, 225, 232, 277, 178, 339, 131, 163, 109, 345, 199, 200, 210, 194, 195, 59, 192, 186, 346, 108, 112, 137, 94, 320, 80, 342, 92, 63, 49, 60, 106, 58, 101, 161, 47, 155],
      [77, 100, 105, 112, 94, 96, 91, 92, 312, 342, 41, 4, 155, 69, 158, 74, 175, 166, 290, 164, 347],
      [336, 77, 94, 96, 91, 92, 320, 328, 37, 41, 69, 155, 74, 158, 324, 175, 164, 166],
      [158, 160, 155, 10],
      [312, 58, 80, 60, 63],
      [336, 77, 320, 57, 199, 200, 210, 194, 195, 192, 351, 93, 24, 59, 69, 74],
      [336, 338, 77, 72, 104, 115, 95, 178, 348, 349, 112, 105, 350, 175, 166, 168, 290, 164, 31, 13, 207, 187, 155, 198, 161, 352, 97, 91, 92, 40, 69, 70, 71, 74, 80, 63, 65, 60, 308, 58, 193, 196, 59],
      [288, 335, 284, 225, 232, 277, 172, 131, 137, 167, 353, 163, 165, 339]
    ] (by decide +kernel)

private theorem block355 {env : Nat → Bool}
    (prior : PrefixSat database env 355) : PrefixSat database env 363 :=
  Rup.checkBlock_sound prior
    [
      [163, 172, 339, 167, 165],
      [202, 205, 197, 199, 189, 341],
      [356, 288, 224],
      [356, 335, 237],
      [357, 280],
      [358, 173],
      [359, 284, 132],
      [359, 283, 147]
    ] (by decide +kernel)

private theorem block363 {env : Nat → Bool}
    (prior : PrefixSat database env 363) : PrefixSat database env 371 :=
  Rup.checkBlock_sound prior
    [
      [99, 109, 106, 105, 101, 112, 94, 96, 91, 26],
      [209, 191, 192, 206, 197, 199, 341],
      [284, 360, 358, 364, 131, 203, 167, 170, 176, 158, 160, 155, 11, 99, 292, 102, 137, 115, 77, 363, 42, 45, 96, 97, 199, 200, 112, 91, 206, 194, 103, 189, 59, 101, 186, 73, 74, 80, 68, 65, 56],
      [96, 112, 103, 364, 203, 45, 199, 200, 206, 195, 189, 187, 46, 100, 101, 102, 27, 115, 92, 97],
      [284, 358, 364, 131, 96, 112, 103, 366, 169, 176, 158, 155, 30, 32, 100, 101, 186, 102, 189, 115, 111, 206, 97, 137, 197, 91, 92, 77, 194, 59, 25, 74, 68],
      [283, 142, 61, 320, 63, 137, 81, 111, 94, 91, 92, 59, 5, 74, 68],
      [284, 358, 364, 131, 367, 42, 169, 176, 158, 155, 30, 32, 100, 186, 102, 189, 206, 197, 199, 194, 368, 57, 292, 101, 137, 103, 112, 94, 91, 92, 312, 5, 342],
      [284, 131, 108, 112, 137, 94, 91, 92, 312, 5, 342]
    ] (by decide +kernel)

private theorem block371 {env : Nat → Bool}
    (prior : PrefixSat database env 371) : PrefixSat database env 379 :=
  Rup.checkBlock_sound prior
    [
      [91, 92, 6, 27, 101],
      [370, 103, 371, 94, 312, 27, 99, 101, 102, 50, 111, 60, 137, 63, 80],
      [284, 131, 99, 101, 102, 50, 54, 115, 111, 60, 196, 95, 137, 63, 93, 80, 59, 73],
      [364, 87, 203, 50, 54, 195, 197, 200, 206, 57, 189, 62, 186, 64, 67, 84, 56, 71, 68],
      [364, 203, 199, 200, 206, 195, 189, 34, 186],
      [283, 375, 364, 142, 203, 198, 370, 372, 103, 92, 94, 373, 374, 57, 100, 320, 102, 137, 111],
      [203, 198, 340, 331],
      [284, 131, 118, 376, 98, 27, 92, 93, 97, 114, 115, 137, 102, 77, 100, 377, 73, 74, 80, 68, 63, 38, 60]
    ] (by decide +kernel)

private theorem block379 {env : Nat → Bool}
    (prior : PrefixSat database env 379) : PrefixSat database env 387 :=
  Rup.checkBlock_sound prior
    [
      [284, 358, 131, 166, 179, 369, 160, 161, 176, 155, 169, 376, 96, 112, 103, 378, 99, 101, 102, 115, 111, 97, 137, 91, 92, 77, 377, 40, 74, 69],
      [283, 104, 142, 43, 40, 377, 187, 69, 189, 74, 206, 77, 81, 199, 137, 63, 108, 111, 61, 105, 96, 57, 99],
      [284, 131, 109, 106, 364, 203, 380, 100, 101, 105, 108, 112, 137, 96, 77, 320, 312, 342, 57, 4, 200, 69, 194, 74, 59],
      [284, 358, 131, 379, 104, 115, 209, 190, 381, 91, 94, 97, 112, 111, 312, 105, 137, 80, 99, 100, 77, 65, 350, 43, 40, 72, 176, 188, 70, 169, 56],
      [358, 335, 356, 284, 163, 166, 179, 355, 232, 231, 277, 131, 365, 165, 379, 104, 115, 95, 382, 92, 93, 94, 97, 112, 111, 105, 137, 99, 100, 77, 320, 377, 57, 74, 375, 69, 155, 24, 161],
      [358, 335, 356, 284, 163, 166, 179, 159, 383, 156, 157, 158, 161, 175, 176, 232, 231, 167, 169, 364, 277, 165, 30, 131, 375, 100, 45, 105, 363, 108, 112, 137, 96, 320, 57],
      [358, 182],
      [385, 384, 312, 320, 342, 57, 41, 200, 157, 195, 162, 351]
    ] (by decide +kernel)

private theorem block387 {env : Nat → Bool}
    (prior : PrefixSat database env 387) : PrefixSat database env 395 :=
  Rup.checkBlock_sound prior
    [
      [358, 199, 375, 206, 157, 290, 159, 179],
      [385, 358, 159, 162, 179, 45, 168],
      [384, 358, 387, 156, 364, 203, 77, 72, 386, 96, 112, 105, 388, 157, 14, 41, 168, 68, 70, 179, 71, 161, 80, 48, 65],
      [284, 283, 358, 384, 102, 387, 318, 206, 197, 195, 156, 142, 131, 364, 389, 137, 108, 111, 105, 96, 388, 312, 57, 157, 84, 14, 64, 168, 62, 179, 58, 161],
      [284, 131, 109, 103, 106, 112, 370, 96],
      [391, 100, 101, 390],
      [283, 358, 385, 384, 142, 209, 190, 364, 387, 318, 206, 197, 195, 392, 295, 179, 168, 15, 14, 188, 157, 162, 58, 52, 60, 69, 63, 71, 81, 84, 72, 66, 70, 56],
      [393, 381, 40, 377, 7, 6, 69, 74, 99, 96, 77, 102, 111, 137]
    ] (by decide +kernel)

private theorem block395 {env : Nat → Bool}
    (prior : PrefixSat database env 395) : PrefixSat database env 403 :=
  Rup.checkBlock_sound prior
    [
      [283, 142, 78, 364, 203, 77, 81, 137, 63, 65, 111, 60, 61, 96, 20, 57, 70, 200, 75, 194, 59],
      [384, 364, 203, 391, 393, 381, 394, 100, 101, 102, 25, 68, 395, 74, 340, 59, 318, 194, 200],
      [356, 384, 396, 277, 231, 29, 25, 168, 68, 175, 74, 158, 340, 155, 318, 375],
      [384, 364, 203, 340, 59, 318, 194, 200],
      [356, 384, 359, 398, 74, 68, 69, 4, 96, 40, 100, 73, 396, 277, 231, 178, 397, 41, 155, 161, 105, 112, 48, 138, 65, 80],
      [361, 384, 359, 398, 73, 74, 68, 69, 40, 4, 96, 113, 399, 101, 103, 106, 112, 49, 138, 61, 80, 63],
      [384, 359, 5, 49, 96, 61, 111, 63, 143, 81],
      [359, 99, 102, 111, 112, 143, 103, 78, 101, 75, 40, 70]
    ] (by decide +kernel)

private theorem block403 {env : Nat → Bool}
    (prior : PrefixSat database env 403) : PrefixSat database env 411 :=
  Rup.checkBlock_sound prior
    [
      [359, 99, 102, 77, 138, 401, 402, 96, 6, 101, 103, 108, 143, 78, 81, 75, 63, 65, 70, 60, 20],
      [356, 359, 400, 77, 138, 109, 398, 396, 277, 231, 209, 190, 364, 99, 403, 105, 106, 108, 112, 101, 143, 96, 43, 40, 78, 81, 188, 75, 63, 65, 70, 60, 56, 50, 168, 155, 175, 158],
      [362, 384, 359, 85, 64, 178, 158, 161, 175, 290, 206, 197, 199, 195, 58, 60, 62, 63, 57, 81, 96, 143, 111],
      [356, 359, 362, 384, 404, 400, 85, 64, 77, 138, 396, 277, 231, 209, 190, 104, 405, 155, 13, 375, 44, 168, 318, 188, 175, 206, 43, 160, 197, 100, 195, 105, 58, 112, 62, 96, 57],
      [356, 384, 362, 396, 277, 231, 398, 400, 85, 404, 406, 29, 25, 168, 175, 158, 160, 155, 375, 318, 206, 197, 195, 58, 60, 63, 66, 82, 48, 75, 70],
      [356, 384, 364, 396, 277, 231, 178, 159, 407, 156, 157, 158, 14, 175, 168],
      [384, 203, 197, 200, 206, 318],
      [384, 409, 194, 209, 190, 364, 45, 35, 363, 188, 44]
    ] (by decide +kernel)

private theorem block411 {env : Nat → Bool}
    (prior : PrefixSat database env 411) : PrefixSat database env 419 :=
  Rup.checkBlock_sound prior
    [
      [384, 58, 60, 63, 6, 96, 111, 137, 83, 80, 66, 71, 56, 68],
      [358, 356, 284, 384, 156, 158, 176, 409, 195, 194, 166, 169, 179, 175, 159, 161, 231, 157, 277, 131, 391, 410, 199, 206, 189, 186, 47, 99, 101, 363, 102, 115, 411, 26, 92, 97],
      [335, 166, 412, 175, 232],
      [338, 336, 384, 44, 11, 186, 413, 164, 14, 193, 192, 188, 210, 197, 199, 194, 35],
      [384, 288, 335, 284, 14, 364, 225, 232, 277, 178, 131, 161, 363],
      [335, 356, 284, 232, 231, 408, 277, 92, 131, 94, 112],
      [288, 384, 336, 99, 105, 108, 109, 112, 106, 94, 96, 101, 92, 24, 408, 43, 69, 225, 187, 277, 137, 77, 351, 74, 195, 196, 197, 59, 210, 192],
      [336, 284, 359, 288, 384, 99, 105, 158, 415, 416, 178, 175, 159, 161, 290, 157, 207, 198, 417, 131, 138, 277, 77, 225, 209, 364, 340, 190, 15, 74, 188, 69, 52]
    ] (by decide +kernel)

private theorem block419 {env : Nat → Bool}
    (prior : PrefixSat database env 419) : PrefixSat database env 427 :=
  Rup.checkBlock_sound prior
    [
      [358, 335, 356, 284, 384, 158, 99, 105, 108, 418, 164, 166, 179, 175, 161, 232, 231, 409, 277, 195, 131, 137, 112, 94, 96, 92, 351],
      [73, 108, 112, 137, 94, 96, 77, 92, 342, 74, 4, 69],
      [73, 77, 80, 74, 65, 68, 56],
      [283, 358, 384, 409, 194, 209, 190, 142, 78, 166, 179, 412, 398, 75, 420, 105, 99, 100, 350, 176, 169, 31, 188, 47, 155, 161, 421, 137, 323, 24, 69, 70, 74, 56, 81, 65],
      [358, 384, 104, 115, 95, 166, 179, 364, 409, 195, 422, 91, 93, 94, 97, 112, 111, 105, 137, 100, 351, 54, 161, 155],
      [166, 172, 175, 169, 158, 160, 155, 156, 363, 11],
      [356, 335, 424, 232, 231, 423, 277],
      [384, 95, 91, 93, 97, 351]
    ] (by decide +kernel)

private theorem block427 {env : Nat → Bool}
    (prior : PrefixSat database env 427) : PrefixSat database env 435 :=
  Rup.checkBlock_sound prior
    [
      [284, 359, 288, 356, 361, 384, 166, 425, 131, 138, 277, 77, 225, 231, 409, 172, 175, 195, 169, 158, 160, 155, 156, 11, 99, 105, 116, 426, 398, 73, 74, 80, 69, 63, 65, 60, 20, 58, 97, 92],
      [359, 284, 288, 361, 131, 277, 225, 409, 195, 364, 138, 77, 427, 164, 155, 156, 30, 100, 105, 116, 426, 398, 73, 74, 80, 69, 65, 48],
      [359, 284, 288, 131, 277, 225, 138, 77, 398, 52, 74, 69],
      [361, 427, 164, 104, 119, 68, 69, 56, 40, 66, 93, 60, 98, 2],
      [359, 288, 284, 356, 384, 361, 131, 277, 231, 178, 159, 225, 409, 195, 209, 190, 364, 138, 77, 72, 83, 427, 164, 428, 158, 175, 168, 14, 15, 157, 188, 429, 426, 116, 105, 100, 421, 430, 71, 80, 63, 65, 60, 61, 56, 0, 70],
      [284, 288, 356, 384, 427, 164, 131, 277, 225, 231, 364, 178, 431, 160, 161, 175, 155, 168, 14],
      [384, 335, 14, 13, 364, 156, 232, 161, 178],
      [358, 335, 160, 432, 427, 164, 433, 168, 179, 175, 161, 232, 156, 209, 364, 409, 190, 195, 34, 188, 46, 100, 105, 112, 416, 94, 91]
    ] (by decide +kernel)

private theorem block435 {env : Nat → Bool}
    (prior : PrefixSat database env 435) : PrefixSat database env 443 :=
  Rup.checkBlock_sound prior
    [
      [356, 358, 335, 178, 232, 179, 290, 206, 199, 231, 277, 104, 432, 115, 427, 164, 94, 97, 112, 111, 105, 137, 99, 320, 57],
      [335, 427, 164, 178, 232, 435, 91, 92, 408],
      [436, 434, 161, 155],
      [437, 432, 427, 164, 155, 156, 363, 10, 100, 105, 108, 112, 354, 94, 91, 92, 408],
      [432, 437, 363, 438, 158, 427, 164, 28, 414, 100, 168, 105, 175, 416],
      [336, 288, 437, 104, 432, 115, 427, 164, 363, 439, 91, 94, 97, 112, 111, 105, 100, 30, 191, 364, 207, 225, 277, 137, 320, 426, 57, 195, 200],
      [359, 384, 436, 159, 440, 157, 437, 104, 432, 115, 95, 427, 164, 91, 93, 94, 97, 112, 111, 312, 105, 143, 84, 99, 100, 64, 354, 43, 409, 187, 195, 189, 58, 206, 62, 199, 57],
      [359, 100, 99, 441, 436, 159, 440, 157, 437, 104, 432, 115, 427, 164, 94, 97, 111, 24, 143, 354, 69, 409, 398, 195, 74, 46, 81, 187, 63, 189, 61, 206, 57, 199]
    ] (by decide +kernel)

private theorem block443 {env : Nat → Bool}
    (prior : PrefixSat database env 443) : PrefixSat database env 451 :=
  Rup.checkBlock_sound prior
    [
      [288, 283, 335, 336, 384, 441, 427, 164, 442, 92, 408, 232, 436, 159, 440, 157, 99, 354, 291, 207, 225, 277, 142, 323, 100, 40, 69, 437, 324, 57, 74, 200, 81, 195, 63, 58, 60],
      [288, 335, 283, 336, 384, 338, 441, 436, 159, 440, 157, 438, 158, 437, 427, 164, 99, 100, 442, 92, 408, 40, 225, 232, 354, 69, 277, 175, 291, 71, 142, 168, 207, 84, 198, 64, 443, 61, 62, 63, 66, 58, 81, 196, 72, 74, 70, 59, 308, 193],
      [427, 164, 432, 436, 159, 438, 158, 440, 157, 441, 444, 105, 108, 112, 416, 94, 175, 92, 168, 408, 419, 354],
      [63, 81, 72, 68, 70, 71, 48, 84, 66],
      [288, 335, 283, 384, 445, 225, 232, 277, 178, 142, 159, 446, 41, 155, 157, 158, 29, 175, 168],
      [284, 445, 94, 111, 131, 137, 115, 300, 97],
      [359, 356, 384, 445, 447, 408, 92, 94, 111, 143, 446, 41, 155, 158, 448, 277, 231, 178, 175, 159, 168, 157, 29],
      [445, 384, 49, 41, 157]
    ] (by decide +kernel)

private theorem block451 {env : Nat → Bool}
    (prior : PrefixSat database env 451) : PrefixSat database env 459 :=
  Rup.checkBlock_sound prior
    [
      [384, 445, 178, 159, 155, 157, 158, 29, 175, 168],
      [288, 356, 384, 359, 225, 231, 364, 408, 178, 92, 159, 450, 68, 451, 375, 14, 57, 168, 97, 175, 115, 158, 138, 156, 77, 398, 74],
      [284, 68, 71, 131, 115, 94, 97, 111, 342, 137],
      [336, 384, 449, 61, 452, 277, 60, 41, 44, 68, 186, 71, 189, 207, 453, 92, 58, 195, 200, 57, 96, 111, 137, 77, 80, 72, 65, 70, 48],
      [384, 445, 335, 284, 449, 61, 452, 277, 131, 115, 454, 451, 232, 408, 92, 97, 453, 57, 49, 387],
      [284, 384, 358, 445, 455, 391, 101, 131, 115, 94, 448, 97, 111, 60, 61, 22, 137, 49, 69, 77, 295, 74, 179, 39, 168],
      [335, 445, 336, 384, 455, 391, 101, 456, 92, 408, 6, 232, 96, 178, 175, 111, 295, 290, 137, 53, 49, 207, 83, 200, 64, 195, 62, 58],
      [288, 356, 445, 225, 231, 364, 175, 168, 290, 45, 206, 199]
    ] (by decide +kernel)

private theorem block459 {env : Nat → Bool}
    (prior : PrefixSat database env 459) : PrefixSat database env 467 :=
  Rup.checkBlock_sound prior
    [
      [445, 335, 455, 458, 277, 391, 457, 101, 453, 92, 408, 6, 232, 96, 178, 111, 295, 137, 40, 77, 70, 72],
      [359, 445, 384, 288, 361, 455, 459, 158, 155, 156, 28, 101, 103, 391, 116, 277, 225, 408, 375, 398, 92, 53, 73, 94, 97, 112, 342, 138],
      [445, 460, 102, 99, 100, 8],
      [445, 99, 100, 9, 364, 387, 30, 388, 157],
      [284, 131, 118, 95, 98, 114, 57, 137, 320],
      [283, 335, 445, 99, 100, 9, 156, 158, 462, 232, 175, 168, 458, 277, 142, 57, 39, 61, 74, 63, 81],
      [445, 99, 100, 9, 156, 158, 458, 277, 68, 71, 464, 323, 137, 77, 80, 72, 74, 63, 65, 70, 60, 61, 0],
      [384, 73, 80, 421, 63, 188, 60, 35, 58, 196]
    ] (by decide +kernel)

private theorem block467 {env : Nat → Bool}
    (prior : PrefixSat database env 467) : PrefixSat database env 475 :=
  Rup.checkBlock_sound prior
    [
      [283, 338, 335, 336, 445, 384, 99, 100, 9, 156, 158, 462, 232, 175, 290, 207, 198, 451, 30, 193, 168, 458, 277, 142, 461, 463, 93, 465, 23, 73, 84, 64, 466, 137, 323, 57, 61, 62, 66, 58, 56, 196, 188, 55],
      [445, 335, 336, 384, 99, 100, 9, 156, 158, 462, 232, 451, 175, 30, 290, 207, 467, 199, 200, 210, 194, 192, 47, 186],
      [288, 335, 284, 336, 461, 91, 94, 468, 102, 111, 156, 387, 158, 225, 232, 277, 175, 131, 137, 290, 115, 207, 426, 200, 195],
      [284, 461, 91, 94, 468, 102, 111, 131, 137, 115, 426],
      [284, 445, 384, 461, 91, 94, 468, 102, 111, 131, 448, 137, 115, 60, 61, 77, 95, 97, 49, 72, 93, 312, 68, 70, 80, 74, 0, 65],
      [288, 469, 471, 277, 225, 458, 375, 158, 155],
      [68, 71, 77, 80, 72, 74, 63, 65, 70, 60, 61, 0],
      [288, 445, 359, 384, 472, 461, 91, 94, 468, 102, 111, 143, 225, 458, 364, 409, 158, 195, 155, 156, 30, 53, 68, 71, 84, 64, 473, 138, 115, 112, 95, 97, 103, 93, 101, 58, 57, 62]
    ] (by decide +kernel)

private theorem block475 {env : Nat → Bool}
    (prior : PrefixSat database env 475) : PrefixSat database env 483 :=
  Rup.checkBlock_sound prior
    [
      [445, 335, 336, 284, 384, 461, 91, 94, 468, 102, 111, 472, 318, 207, 198, 474, 277, 131, 391, 448, 137, 470, 471, 115, 61, 473, 195, 156, 95, 97, 57, 197, 409, 158, 93, 101, 210, 232, 21, 190, 175, 466, 168],
      [358, 335, 445, 475, 164, 166, 176, 175, 169, 232, 45, 364],
      [356, 283, 445, 384, 476, 158, 156, 53, 473, 68, 475, 164, 364, 409, 45, 195, 169, 172, 231, 277, 142, 137, 292, 9, 100, 102, 111, 94, 91, 92, 398, 58, 74, 60, 81, 63],
      [384, 445, 288, 335, 475, 164, 476, 158, 155, 156, 53, 473, 477, 225, 232, 277, 172, 137, 169, 292, 11],
      [337, 336, 288, 335, 445, 384, 478, 199, 210, 201, 475, 164, 166, 225, 232, 277, 172, 175, 391, 169, 158, 155, 156, 11, 99, 101, 292, 102, 137, 83, 473, 64, 49, 61, 62, 63, 448, 66, 80, 91, 92, 56, 73, 58, 186, 196, 192, 59],
      [445, 384, 479, 409, 195, 83, 473, 64, 49, 61, 62, 63, 58, 80, 93, 73, 398],
      [361, 445, 359, 384, 478, 199, 479, 206, 189, 186, 409, 194, 158, 155, 47, 99, 102, 119, 292, 143, 156, 195, 364, 475, 164, 172, 169, 42, 96, 98, 480, 138, 115, 112, 97, 346, 91, 92, 398, 58, 73, 60, 84, 63, 66, 81, 56, 74, 68],
      [384, 356, 284, 478, 199, 479, 206, 189, 186, 409, 194, 158, 155, 156, 47, 99, 292, 102, 481, 231, 277, 131, 137, 115, 480, 95]
    ] (by decide +kernel)

private theorem block483 {env : Nat → Bool}
    (prior : PrefixSat database env 483) : PrefixSat database env 491 :=
  Rup.checkBlock_sound prior
    [
      [284, 358, 384, 445, 479, 364, 475, 164, 482, 176, 169, 42, 458, 277, 131, 118, 98, 96, 29, 480, 99, 137, 102, 111],
      [358, 445, 284, 384, 475, 164, 166, 179, 159, 478, 199, 479, 364, 409, 206, 194, 189, 186, 482, 176, 458, 169, 277, 42, 131, 483, 157, 412, 47, 91, 99, 97, 102, 115],
      [484, 160],
      [484, 385, 162],
      [485, 358, 176],
      [486, 484, 358, 335, 384, 156, 157, 161, 178, 179, 232, 166, 168, 364, 164, 14],
      [488, 445, 487, 485, 335, 391, 137, 111, 94, 96, 91, 92, 371, 168, 169, 175, 164, 232, 408],
      [288, 356, 485, 484, 384, 225, 231, 364, 178, 175, 161, 166, 168, 155, 164, 14]
    ] (by decide +kernel)

private theorem block491 {env : Nat → Bool}
    (prior : PrefixSat database env 491) : PrefixSat database env 499 :=
  Rup.checkBlock_sound prior
    [
      [490, 277],
      [491, 391],
      [491, 384, 445, 488, 358, 485, 484, 335, 137, 489, 102, 99, 100, 323, 29, 168, 179, 175, 161, 232, 155, 364, 409, 54, 195],
      [491, 284, 131],
      [493, 473],
      [494, 118],
      [495, 384, 488, 445, 49],
      [497, 61]
    ] (by decide +kernel)

private theorem block499 {env : Nat → Bool}
    (prior : PrefixSat database env 499) : PrefixSat database env 507 :=
  Rup.checkBlock_sound prior
    [
      [497, 493, 320],
      [498, 63],
      [499, 496, 98],
      [500, 493, 80],
      [502, 71],
      [502, 73],
      [503, 69],
      [384, 495, 445, 501, 485, 488, 504, 335, 29, 25, 168, 93, 175, 398, 232]
    ] (by decide +kernel)

private theorem block507 {env : Nat → Bool}
    (prior : PrefixSat database env 507) : PrefixSat database env 515 :=
  Rup.checkBlock_sound prior
    [
      [506, 99],
      [506, 492, 101],
      [507, 102],
      [509, 494, 115],
      [510, 499, 97],
      [511, 91],
      [511, 92],
      [512, 504, 488, 398]
    ] (by decide +kernel)

private theorem block515 {env : Nat → Bool}
    (prior : PrefixSat database env 515) : PrefixSat database env 520 :=
  Rup.checkBlock_sound prior
    [
      [513, 505, 488, 508, 40],
      [514, 335, 232],
      [515, 164],
      [516, 485, 175],
      [517, 518, 166]
    ] (by decide +kernel)

private theorem blocks283 {env : Nat → Bool}
    (prior : PrefixSat database env 283) : PrefixSat database env 520 :=
  block515 (block507 (block499 (block491 (block483 (block475 (block467 (block459 (block451 (block443 (block435 (block427 (block419 (block411 (block403 (block395 (block387 (block379 (block371 (block363 (block355 (block347 (block339 (block331 (block323 (block315 (block307 (block299 (block291 (block283 (prior))))))))))))))))))))))))))))))

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 283)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 519) (by decide +kernel)
  intro env sat
  have pref := input_count cnf h matching env sat
  have pref1 := blocks283 pref
  exact pref1

end Erdos142Kernel.R24Certificate

#print axioms Erdos142Kernel.R24Certificate.unsat

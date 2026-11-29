module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.R23Certificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  if i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  if i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  if i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  if i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  if i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  if i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  if i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  if i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  if i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  if i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  []

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  if i < 5 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  if i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  if i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  if i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  if i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  if i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  if i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  if i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  if i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  if i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  if i == 19 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  []

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  if i < 15 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  if i < 10 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  if i == 20 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  if i == 21 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  if i == 22 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  if i == 23 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  if i == 24 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  if i == 25 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  if i == 26 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  if i == 27 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  if i == 28 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  if i == 29 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  []

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  if i < 25 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  if i == 30 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  if i == 31 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  if i == 32 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  if i == 33 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  if i == 34 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  []

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  if i == 35 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  if i == 36 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  if i == 37 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  if i == 38 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  if i == 39 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  []

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  if i < 35 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  if i < 30 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  if i < 20 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  if i == 40 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  if i == 41 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  if i == 42 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  if i == 43 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  if i == 44 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  if i == 45 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  if i == 46 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  if i == 47 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  if i == 48 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  if i == 49 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  []

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  if i < 45 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  if i == 50 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  if i == 51 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  if i == 52 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  if i == 53 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  if i == 54 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  if i == 55 then [(1, true), (23, true)] else
  if i == 56 then [(0, true), (23, true)] else
  if i == 57 then [(0, true), (1, true), (24, true)] else
  if i == 58 then [(4, true), (25, true)] else
  if i == 59 then [(3, true), (25, true)] else
  []

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  if i < 55 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  if i < 50 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  if i == 60 then [(3, true), (4, true), (26, true)] else
  if i == 61 then [(25, false), (27, true)] else
  if i == 62 then [(26, false), (28, true)] else
  if i == 63 then [(2, true), (27, true)] else
  if i == 64 then [(2, true), (25, false), (28, true)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  if i == 65 then [(2, true), (26, false), (29, true)] else
  if i == 66 then [(27, false), (30, true)] else
  if i == 67 then [(28, false), (31, true)] else
  if i == 68 then [(29, false), (32, true)] else
  if i == 69 then [(23, false), (30, true)] else
  []

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  if i < 65 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  if i == 70 then [(23, false), (27, false), (31, true)] else
  if i == 71 then [(23, false), (28, false), (32, true)] else
  if i == 72 then [(23, false), (29, false), (33, true)] else
  if i == 73 then [(24, false), (31, true)] else
  if i == 74 then [(24, false), (27, false), (32, true)] else
  []

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  if i == 75 then [(24, false), (28, false), (33, true)] else
  if i == 76 then [(24, false), (29, false), (34, true)] else
  if i == 77 then [(7, true), (35, true)] else
  if i == 78 then [(6, true), (35, true)] else
  if i == 79 then [(6, true), (7, true), (36, true)] else
  []

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  if i < 75 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  if i < 70 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  if i < 60 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  if i < 40 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  if i == 80 then [(35, false), (37, true)] else
  if i == 81 then [(36, false), (38, true)] else
  if i == 82 then [(5, true), (37, true)] else
  if i == 83 then [(5, true), (35, false), (38, true)] else
  if i == 84 then [(5, true), (36, false), (39, true)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  if i == 85 then [(10, true), (40, true)] else
  if i == 86 then [(9, true), (40, true)] else
  if i == 87 then [(9, true), (10, true), (41, true)] else
  if i == 88 then [(40, false), (42, true)] else
  if i == 89 then [(41, false), (43, true)] else
  []

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  if i < 85 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  if i == 90 then [(8, true), (42, true)] else
  if i == 91 then [(8, true), (40, false), (43, true)] else
  if i == 92 then [(8, true), (41, false), (44, true)] else
  if i == 93 then [(42, false), (45, true)] else
  if i == 94 then [(43, false), (46, true)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  if i == 95 then [(44, false), (47, true)] else
  if i == 96 then [(37, false), (45, true)] else
  if i == 97 then [(37, false), (42, false), (46, true)] else
  if i == 98 then [(37, false), (43, false), (47, true)] else
  if i == 99 then [(37, false), (44, false), (48, true)] else
  []

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  if i < 95 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  if i < 90 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  if i == 100 then [(38, false), (46, true)] else
  if i == 101 then [(38, false), (42, false), (47, true)] else
  if i == 102 then [(38, false), (43, false), (48, true)] else
  if i == 103 then [(38, false), (44, false), (49, true)] else
  if i == 104 then [(39, false), (47, true)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  if i == 105 then [(39, false), (42, false), (48, true)] else
  if i == 106 then [(39, false), (43, false), (49, true)] else
  if i == 107 then [(39, false), (44, false), (50, true)] else
  if i == 108 then [(45, false), (51, true)] else
  if i == 109 then [(46, false), (52, true)] else
  []

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  if i < 105 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  if i == 110 then [(47, false), (53, true)] else
  if i == 111 then [(48, false), (54, true)] else
  if i == 112 then [(49, false), (55, true)] else
  if i == 113 then [(50, false), (56, true)] else
  if i == 114 then [(30, false), (51, true)] else
  []

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  if i == 115 then [(30, false), (45, false), (52, true)] else
  if i == 116 then [(30, false), (46, false), (53, true)] else
  if i == 117 then [(30, false), (47, false), (54, true)] else
  if i == 118 then [(30, false), (48, false), (55, true)] else
  if i == 119 then [(30, false), (49, false), (56, true)] else
  []

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  if i < 115 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  if i < 110 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  if i < 100 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  if i == 120 then [(30, false), (50, false)] else
  if i == 121 then [(31, false), (52, true)] else
  if i == 122 then [(31, false), (45, false), (53, true)] else
  if i == 123 then [(31, false), (46, false), (54, true)] else
  if i == 124 then [(31, false), (47, false), (55, true)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  if i == 125 then [(31, false), (48, false), (56, true)] else
  if i == 126 then [(31, false), (49, false)] else
  if i == 127 then [(32, false), (53, true)] else
  if i == 128 then [(32, false), (45, false), (54, true)] else
  if i == 129 then [(32, false), (46, false), (55, true)] else
  []

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  if i < 125 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  if i == 130 then [(32, false), (47, false), (56, true)] else
  if i == 131 then [(32, false), (48, false)] else
  if i == 132 then [(33, false), (54, true)] else
  if i == 133 then [(33, false), (45, false), (55, true)] else
  if i == 134 then [(33, false), (46, false), (56, true)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  if i == 135 then [(33, false), (47, false)] else
  if i == 136 then [(34, false), (55, true)] else
  if i == 137 then [(34, false), (45, false), (56, true)] else
  if i == 138 then [(34, false), (46, false)] else
  if i == 139 then [(13, true), (57, true)] else
  []

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  if i < 135 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  if i < 130 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  if i == 140 then [(12, true), (57, true)] else
  if i == 141 then [(12, true), (13, true), (58, true)] else
  if i == 142 then [(57, false), (59, true)] else
  if i == 143 then [(58, false), (60, true)] else
  if i == 144 then [(11, true), (59, true)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  if i == 145 then [(11, true), (57, false), (60, true)] else
  if i == 146 then [(11, true), (58, false), (61, true)] else
  if i == 147 then [(16, true), (62, true)] else
  if i == 148 then [(15, true), (62, true)] else
  if i == 149 then [(15, true), (16, true), (63, true)] else
  []

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  if i < 145 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  if i == 150 then [(62, false), (64, true)] else
  if i == 151 then [(63, false), (65, true)] else
  if i == 152 then [(14, true), (64, true)] else
  if i == 153 then [(14, true), (62, false), (65, true)] else
  if i == 154 then [(14, true), (63, false), (66, true)] else
  []

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  if i == 155 then [(64, false), (67, true)] else
  if i == 156 then [(65, false), (68, true)] else
  if i == 157 then [(66, false), (69, true)] else
  if i == 158 then [(59, false), (67, true)] else
  if i == 159 then [(59, false), (64, false), (68, true)] else
  []

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  if i < 155 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  if i < 150 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  if i < 140 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  if i < 120 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  if i < 80 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  if i == 160 then [(59, false), (65, false), (69, true)] else
  if i == 161 then [(59, false), (66, false), (70, true)] else
  if i == 162 then [(60, false), (68, true)] else
  if i == 163 then [(60, false), (64, false), (69, true)] else
  if i == 164 then [(60, false), (65, false), (70, true)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  if i == 165 then [(60, false), (66, false), (71, true)] else
  if i == 166 then [(61, false), (69, true)] else
  if i == 167 then [(61, false), (64, false), (70, true)] else
  if i == 168 then [(61, false), (65, false), (71, true)] else
  if i == 169 then [(61, false), (66, false), (72, true)] else
  []

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  if i < 165 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  if i == 170 then [(19, true), (73, true)] else
  if i == 171 then [(18, true), (73, true)] else
  if i == 172 then [(18, true), (19, true), (74, true)] else
  if i == 173 then [(73, false), (75, true)] else
  if i == 174 then [(74, false), (76, true)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  if i == 175 then [(17, true), (75, true)] else
  if i == 176 then [(17, true), (73, false), (76, true)] else
  if i == 177 then [(17, true), (74, false), (77, true)] else
  if i == 178 then [(22, true), (78, true)] else
  if i == 179 then [(21, true), (78, true)] else
  []

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  if i < 175 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  if i < 170 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  if i == 180 then [(21, true), (22, true), (79, true)] else
  if i == 181 then [(78, false), (80, true)] else
  if i == 182 then [(79, false), (81, true)] else
  if i == 183 then [(20, true), (80, true)] else
  if i == 184 then [(20, true), (78, false), (81, true)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  if i == 185 then [(20, true), (79, false), (82, true)] else
  if i == 186 then [(80, false), (83, true)] else
  if i == 187 then [(81, false), (84, true)] else
  if i == 188 then [(82, false), (85, true)] else
  if i == 189 then [(75, false), (83, true)] else
  []

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  if i < 185 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  if i == 190 then [(75, false), (80, false), (84, true)] else
  if i == 191 then [(75, false), (81, false), (85, true)] else
  if i == 192 then [(75, false), (82, false), (86, true)] else
  if i == 193 then [(76, false), (84, true)] else
  if i == 194 then [(76, false), (80, false), (85, true)] else
  []

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  if i == 195 then [(76, false), (81, false), (86, true)] else
  if i == 196 then [(76, false), (82, false), (87, true)] else
  if i == 197 then [(77, false), (85, true)] else
  if i == 198 then [(77, false), (80, false), (86, true)] else
  if i == 199 then [(77, false), (81, false), (87, true)] else
  []

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  if i < 195 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  if i < 190 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  if i < 180 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  if i == 200 then [(77, false), (82, false), (88, true)] else
  if i == 201 then [(83, false), (89, true)] else
  if i == 202 then [(84, false), (90, true)] else
  if i == 203 then [(85, false), (91, true)] else
  if i == 204 then [(86, false), (92, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  if i == 205 then [(87, false), (93, true)] else
  if i == 206 then [(88, false), (94, true)] else
  if i == 207 then [(67, false), (89, true)] else
  if i == 208 then [(67, false), (83, false), (90, true)] else
  if i == 209 then [(67, false), (84, false), (91, true)] else
  []

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  if i < 205 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  if i == 210 then [(67, false), (85, false), (92, true)] else
  if i == 211 then [(67, false), (86, false), (93, true)] else
  if i == 212 then [(67, false), (87, false), (94, true)] else
  if i == 213 then [(67, false), (88, false)] else
  if i == 214 then [(68, false), (90, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  if i == 215 then [(68, false), (83, false), (91, true)] else
  if i == 216 then [(68, false), (84, false), (92, true)] else
  if i == 217 then [(68, false), (85, false), (93, true)] else
  if i == 218 then [(68, false), (86, false), (94, true)] else
  if i == 219 then [(68, false), (87, false)] else
  []

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  if i < 215 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  if i < 210 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  if i == 220 then [(69, false), (91, true)] else
  if i == 221 then [(69, false), (83, false), (92, true)] else
  if i == 222 then [(69, false), (84, false), (93, true)] else
  if i == 223 then [(69, false), (85, false), (94, true)] else
  if i == 224 then [(69, false), (86, false)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  if i == 225 then [(70, false), (92, true)] else
  if i == 226 then [(70, false), (83, false), (93, true)] else
  if i == 227 then [(70, false), (84, false), (94, true)] else
  if i == 228 then [(70, false), (85, false)] else
  if i == 229 then [(71, false), (93, true)] else
  []

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  if i < 225 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  if i == 230 then [(71, false), (83, false), (94, true)] else
  if i == 231 then [(71, false), (84, false)] else
  if i == 232 then [(72, false), (94, true)] else
  if i == 233 then [(72, false), (83, false)] else
  if i == 234 then [(89, false), (95, true)] else
  []

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  if i == 235 then [(90, false), (96, true)] else
  if i == 236 then [(91, false), (97, true)] else
  if i == 237 then [(92, false), (98, true)] else
  if i == 238 then [(93, false), (99, true)] else
  if i == 239 then [(94, false), (100, true)] else
  []

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  if i < 235 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  if i < 230 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  if i < 220 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  if i < 200 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  if i == 240 then [(51, false), (95, true)] else
  if i == 241 then [(51, false), (89, false), (96, true)] else
  if i == 242 then [(51, false), (90, false), (97, true)] else
  if i == 243 then [(51, false), (91, false), (98, true)] else
  if i == 244 then [(51, false), (92, false), (99, true)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  if i == 245 then [(51, false), (93, false), (100, true)] else
  if i == 246 then [(51, false), (94, false)] else
  if i == 247 then [(52, false), (96, true)] else
  if i == 248 then [(52, false), (89, false), (97, true)] else
  if i == 249 then [(52, false), (90, false), (98, true)] else
  []

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  if i < 245 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  if i == 250 then [(52, false), (91, false), (99, true)] else
  if i == 251 then [(52, false), (92, false), (100, true)] else
  if i == 252 then [(52, false), (93, false)] else
  if i == 253 then [(53, false), (97, true)] else
  if i == 254 then [(53, false), (89, false), (98, true)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  if i == 255 then [(53, false), (90, false), (99, true)] else
  if i == 256 then [(53, false), (91, false), (100, true)] else
  if i == 257 then [(53, false), (92, false)] else
  if i == 258 then [(54, false), (98, true)] else
  if i == 259 then [(54, false), (89, false), (99, true)] else
  []

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  if i < 255 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  if i < 250 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  if i == 260 then [(54, false), (90, false), (100, true)] else
  if i == 261 then [(54, false), (91, false)] else
  if i == 262 then [(55, false), (99, true)] else
  if i == 263 then [(55, false), (89, false), (100, true)] else
  if i == 264 then [(55, false), (90, false)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  if i == 265 then [(56, false), (100, true)] else
  if i == 266 then [(56, false), (89, false)] else
  if i == 267 then [(67, true)] else
  if i == 268 then [(30, true)] else
  if i == 269 then [(45, true)] else
  []

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  if i < 265 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  if i == 270 then [(52, true)] else
  if i == 271 then [(93, false)] else
  if i == 272 then [(86, false)] else
  if i == 273 then [(42, true), (12, false), (64, true)] else
  if i == 274 then [(8, false), (42, false), (12, false), (11, false), (19, false), (15, false), (14, false), (17, false), (75, false)] else
  []

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  if i == 275 then [(54, true), (5, true), (79, true), (46, false), (42, false), (12, false), (11, false), (19, false), (15, false), (16, false), (17, false)] else
  if i == 276 then [(35, true), (78, true), (32, true), (12, false), (11, false), (19, false), (15, false), (16, false), (17, false)] else
  if i == 277 then [(25, false), (31, true), (21, false), (22, false), (36, true), (12, false), (11, false), (16, false), (17, false)] else
  if i == 278 then [(5, true), (46, false), (8, true), (42, false), (12, false), (11, false), (19, false), (15, false), (16, false), (17, false), (75, false)] else
  if i == 279 then [(38, false), (25, true), (5, false), (8, true), (42, false), (15, false), (75, false)] else
  []

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  if i < 275 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  if i < 270 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  if i < 260 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  if i == 280 then [(25, true), (5, false), (37, false), (8, true), (42, false), (12, false), (11, false), (19, false), (15, false), (75, false)] else
  if i == 281 then [(47, false), (25, false), (5, false), (8, true), (12, false), (11, false), (62, true), (17, false), (75, false)] else
  if i == 282 then [(31, true), (10, false), (36, true), (25, false), (5, false), (81, true), (12, false), (11, false), (62, true), (17, false)] else
  if i == 283 then [(37, false), (8, true), (42, false), (12, false), (11, false), (19, false), (62, true), (17, false), (75, false)] else
  if i == 284 then [(46, false), (31, false), (35, true), (12, false), (11, false), (19, false), (15, false), (16, false), (17, false), (75, false)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  if i == 285 then [(78, false), (10, false), (81, true), (25, false), (6, false), (7, false), (5, false), (12, false), (11, false), (62, true), (17, false), (75, false)] else
  if i == 286 then [(31, false), (5, false), (35, true), (8, true), (12, false), (11, false), (19, false), (62, true), (17, false), (75, false)] else
  if i == 287 then [(60, true), (19, false), (64, true), (17, false), (75, false)] else
  if i == 288 then [(78, false), (27, false), (37, true), (68, false), (15, false), (75, false)] else
  if i == 289 then [(28, false), (37, true), (68, false), (15, false), (75, false)] else
  []

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  if i < 285 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  if i == 290 then [(25, false), (37, true), (12, false), (68, false), (15, false), (17, false), (75, false)] else
  if i == 291 then [(37, true), (12, false), (68, false), (15, false), (17, false), (75, false)] else
  if i == 292 then [(25, true), (20, false), (24, true), (43, true), (38, true), (12, false), (62, true)] else
  if i == 293 then [(12, false), (68, false), (64, true), (17, false), (75, false)] else
  if i == 294 then [(31, false), (5, false), (37, false), (58, false), (54, true), (14, false), (83, false), (17, false)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  if i == 295 then [(8, true), (0, false), (5, false), (37, false), (68, false), (15, false), (75, false)] else
  if i == 296 then [(5, false), (27, false), (37, false), (58, false), (68, false), (15, false), (14, false), (17, false), (75, false)] else
  if i == 297 then [(38, false), (58, false), (68, false), (14, false), (17, false), (75, false)] else
  if i == 298 then [(40, true), (8, false), (35, true)] else
  if i == 299 then [(8, false), (35, true), (37, false), (58, false), (68, false), (14, false), (17, false), (75, false)] else
  []

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  if i < 295 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  if i < 290 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  if i == 300 then [(27, false), (37, false), (58, false), (68, false), (15, false), (16, false), (14, false), (17, false), (75, false)] else
  if i == 301 then [(35, true), (3, false), (37, false), (58, false), (68, false), (19, false), (15, false), (14, false), (17, false), (75, false)] else
  if i == 302 then [(37, false), (58, false), (68, false), (19, false), (15, false), (16, false), (14, false), (17, false), (75, false)] else
  if i == 303 then [(42, true), (35, true)] else
  if i == 304 then [(0, true), (31, true), (9, false), (37, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  if i == 305 then [(31, true), (40, true), (37, true), (58, false), (81, true), (19, false), (15, false), (16, false), (75, false)] else
  if i == 306 then [(40, true), (37, true), (58, false), (68, false), (19, false), (15, false), (16, false), (75, false)] else
  if i == 307 then [(92, true), (58, false), (68, false), (19, false), (15, false), (16, false), (14, false), (17, false), (75, false)] else
  if i == 308 then [(58, false), (68, false), (75, false), (19, false), (15, false), (16, false), (14, false), (17, false)] else
  if i == 309 then [(64, true), (17, false), (75, false), (74, true)] else
  []

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  if i < 305 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  if i == 310 then [(58, false), (14, false), (64, false), (17, false), (75, false)] else
  if i == 311 then [(40, true), (19, false), (22, false), (31, true), (46, true), (16, false), (58, true), (14, false), (17, false)] else
  if i == 312 then [(69, false), (16, false), (14, false), (17, false), (75, false), (74, true)] else
  if i == 313 then [(46, true), (40, false), (60, true), (16, false), (14, false), (17, false)] else
  if i == 314 then [(8, false), (7, false), (22, false), (20, false), (28, true), (60, true), (16, false), (14, false), (17, false)] else
  []

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  if i == 315 then [(25, true), (6, false), (5, false), (7, false)] else
  if i == 316 then [(6, false), (5, false), (7, false), (21, false), (22, false), (31, true), (60, true), (16, false), (17, false)] else
  if i == 317 then [(7, false), (21, false), (22, false), (20, false), (31, true), (40, false), (60, true), (16, false), (14, false), (47, true), (17, false)] else
  if i == 318 then [(40, false), (16, false), (14, false), (68, false), (17, false), (75, false), (74, true)] else
  if i == 319 then [(78, true), (31, true), (5, false), (7, true), (9, false), (10, false), (60, true), (16, false), (58, true), (14, false), (47, true), (17, false)] else
  if i == 320 then [(78, false), (37, false), (10, false), (60, true), (16, false), (14, false), (68, false), (17, false), (75, false)] else
  []

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  if i < 315 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  if i < 310 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  if i < 300 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  if i < 280 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  if i < 240 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  if i < 160 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  if i == 321 then [(5, false), (78, true), (7, true), (9, false), (10, false), (60, true), (16, false), (58, true), (14, false), (54, true), (17, false)] else
  if i == 322 then [(7, true), (16, false), (14, false), (68, false), (17, false), (75, false), (74, true)] else
  if i == 323 then [(8, false), (7, false), (9, false), (10, false), (60, true), (16, false), (14, false)] else
  if i == 324 then [(5, true), (16, false), (14, false), (68, false), (17, false), (75, false), (74, true)] else
  if i == 325 then [(78, true), (25, false), (11, false), (12, false), (42, false), (7, false), (16, false), (54, true), (17, false)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  if i == 326 then [(12, false), (16, false), (14, false), (68, false), (17, false), (75, false), (74, true)] else
  if i == 327 then [(16, false), (14, false), (68, false), (17, false), (75, false), (74, true)] else
  if i == 328 then [(12, true), (7, false), (65, false), (58, true), (14, false), (17, false), (75, false)] else
  if i == 329 then [(69, false), (11, false), (12, false), (7, false), (14, false), (17, false), (75, false)] else
  if i == 330 then [(5, false), (10, true), (13, false), (11, false), (7, false), (14, false), (44, true), (17, false)] else
  []

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  if i < 326 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  if i == 331 then [(11, false), (12, false), (7, false), (65, false), (14, false), (68, false), (17, false), (75, false)] else
  if i == 332 then [(7, false), (65, false), (58, true), (14, false), (68, false), (17, false), (75, false)] else
  if i == 333 then [(5, true), (47, true), (12, false), (14, false), (7, true)] else
  if i == 334 then [(92, true), (9, false), (5, false), (64, false), (75, false), (11, true), (17, false)] else
  if i == 335 then [(46, true), (10, false), (12, false), (14, false), (7, true)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  if i == 336 then [(10, false), (64, false), (75, false), (11, true), (12, false), (14, false), (17, false), (7, true)] else
  if i == 337 then [(64, false), (75, false), (11, true), (12, false), (14, false), (17, false), (7, true)] else
  if i == 338 then [(75, false), (11, true), (7, true), (12, false), (14, false), (17, false)] else
  if i == 339 then [(62, true), (73, true), (17, false)] else
  if i == 340 then [(16, false), (11, true), (12, false), (14, false), (17, false), (7, true)] else
  []

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  if i < 336 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  if i < 331 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  if i == 341 then [(47, true), (5, false), (10, true), (92, true), (13, false), (16, true), (18, false), (59, false), (12, false), (17, false), (7, true)] else
  if i == 342 then [(80, true), (73, true)] else
  if i == 343 then [(92, true), (13, false), (11, true), (12, false), (14, false), (17, false), (7, true)] else
  if i == 344 then [(46, true), (12, false), (14, false), (7, true)] else
  if i == 345 then [(11, true), (12, false), (14, false), (17, false), (7, true)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  if i == 346 then [(73, true), (59, false), (17, false), (83, false), (12, false), (14, false), (7, true)] else
  if i == 347 then [(80, false), (75, false), (59, false), (17, false), (92, true)] else
  if i == 348 then [(68, false), (59, false), (17, false), (83, false), (12, false), (14, false), (7, true)] else
  if i == 349 then [(59, false), (17, false), (83, false), (12, false), (14, false), (7, true)] else
  if i == 350 then [(14, false), (7, true), (21, false), (47, true), (11, false), (57, true), (17, false)] else
  []

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  if i < 346 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  if i == 351 then [(2, true), (9, false), (31, true), (6, false), (12, false)] else
  if i == 352 then [(54, true), (14, false), (7, false), (11, false), (57, true), (17, false)] else
  if i == 353 then [(22, true), (84, true), (17, false)] else
  if i == 354 then [(78, false), (91, true), (57, true), (17, false)] else
  if i == 355 then [(80, false), (38, false), (40, false), (0, false), (4, false), (91, true), (57, true), (17, false)] else
  []

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  if i == 356 then [(38, false), (40, false), (0, false), (4, false), (9, false), (91, true), (57, true), (17, false)] else
  if i == 357 then [(31, true), (4, false), (9, false), (91, true), (7, false), (57, true), (17, false)] else
  if i == 358 then [(83, true)] else
  if i == 359 then [(90, true)] else
  if i == 360 then [(70, false)] else
  []

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  if i < 356 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  if i < 351 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  if i < 341 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  if i == 361 then [(55, false)] else
  if i == 362 then [(48, false)] else
  if i == 363 then [(33, false)] else
  if i == 364 then [(16, true), (13, false), (68, true), (12, false)] else
  if i == 365 then [(0, false), (10, true), (44, true), (6, false), (25, true), (16, false), (12, false)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  if i == 366 then [(64, true), (16, false), (13, false), (12, false)] else
  if i == 367 then [(35, true), (25, true), (80, false), (4, false), (15, false), (11, false), (16, false), (13, false)] else
  if i == 368 then [(43, false), (35, false), (3, false), (4, false), (0, true)] else
  if i == 369 then [(10, true), (41, true), (37, false), (20, true), (15, false), (11, false), (13, false), (12, false)] else
  if i == 370 then [(25, true), (8, false), (4, false), (0, true), (15, false), (68, true), (13, false), (12, false)] else
  []

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  if i < 366 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  if i == 371 then [(10, false), (12, false), (43, true), (11, false), (4, false), (15, false), (16, false), (13, false)] else
  if i == 372 then [(27, true), (6, false), (8, false), (10, false)] else
  if i == 373 then [(38, true), (75, false), (7, true), (20, false), (46, false), (35, false), (8, false), (10, false), (11, false), (15, false), (16, false)] else
  if i == 374 then [(80, true), (43, true), (47, false), (39, true), (20, false), (11, false), (15, false), (16, false), (13, false), (10, false)] else
  if i == 375 then [(75, true), (15, false), (16, false)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  if i == 376 then [(47, false), (43, true), (39, true), (20, false), (11, false), (15, false), (16, false), (13, false), (10, false)] else
  if i == 377 then [(42, false), (20, false), (11, false), (15, false), (16, false), (13, false), (7, true), (8, false), (10, false)] else
  if i == 378 then [(80, true), (92, true), (59, false), (17, true), (20, false), (13, false), (16, false), (10, false)] else
  if i == 379 then [(23, true), (21, false), (39, true), (7, true), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  if i == 380 then [(46, false), (39, true), (42, true), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  []

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  if i < 376 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  if i < 371 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  if i == 381 then [(38, true), (42, true), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  if i == 382 then [(42, true), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  if i == 383 then [(92, true), (59, false), (17, true), (80, false), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  if i == 384 then [(53, true), (42, false), (20, false), (15, false), (10, false)] else
  if i == 385 then [(17, true), (80, false), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  if i == 386 then [(80, false), (7, true), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  if i == 387 then [(43, false), (21, false), (7, true), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  if i == 388 then [(7, true), (20, false), (11, false), (13, false), (15, false), (16, false), (10, false)] else
  if i == 389 then [(54, true), (27, false), (43, false), (20, false), (15, false), (10, false)] else
  if i == 390 then [(13, false), (22, false), (21, false), (43, false), (7, false), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  []

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  if i < 386 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  if i == 391 then [(37, true), (21, false), (32, true), (7, false), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  if i == 392 then [(21, false), (43, false), (7, false), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  if i == 393 then [(43, false), (7, false), (20, false), (11, false), (15, false), (16, false), (10, false)] else
  if i == 394 then [(8, false), (2, false), (26, true), (76, true), (68, true), (22, false), (11, false), (37, true), (15, false)] else
  if i == 395 then [(21, true), (43, true), (11, false), (75, false), (85, true), (23, false), (37, true), (15, false)] else
  []

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  if i == 396 then [(11, false), (16, false), (37, true), (20, false), (15, false), (10, false)] else
  if i == 397 then [(10, true), (43, true), (37, true)] else
  if i == 398 then [(75, true), (59, false), (92, true), (10, false), (6, false)] else
  if i == 399 then [(57, true), (68, true), (19, false), (10, false), (7, false)] else
  if i == 400 then [(68, true), (73, true), (10, false), (7, false)] else
  []

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  if i < 396 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  if i < 391 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  if i < 381 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  if i < 361 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  if i == 401 then [(62, true), (1, false), (68, false), (75, false), (11, false), (37, true)] else
  if i == 402 then [(73, true), (75, false), (11, false), (10, false), (37, true)] else
  if i == 403 then [(80, false), (15, false), (65, false), (68, false), (73, false), (37, true)] else
  if i == 404 then [(15, false), (65, false), (68, false), (10, false), (73, false), (37, true)] else
  if i == 405 then [(66, false), (73, false), (37, true)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  if i == 406 then [(68, false), (78, true), (17, false), (59, true), (63, true), (75, false), (37, true)] else
  if i == 407 then [(84, true), (59, true), (14, true), (73, false), (37, true)] else
  if i == 408 then [(31, false), (78, false), (62, true), (17, false), (54, true), (12, false), (11, false), (75, false), (37, true)] else
  if i == 409 then [(68, true), (17, false), (54, true), (12, false), (13, false), (11, false), (14, true), (75, false), (37, true)] else
  if i == 410 then [(17, false), (84, false), (12, false), (13, false), (11, false), (63, true), (14, true), (75, false), (37, true)] else
  []

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  if i < 406 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  if i == 411 then [(53, true), (16, false), (76, false), (17, true), (13, false), (11, false), (14, true), (37, true)] else
  if i == 412 then [(16, false), (76, false), (17, true), (84, false), (13, false), (11, false), (14, true), (37, true)] else
  if i == 413 then [(59, true), (14, true), (73, false), (37, true)] else
  if i == 414 then [(76, false), (59, false), (14, true), (37, true)] else
  if i == 415 then [(15, true), (17, false), (59, false), (63, true), (14, true), (75, false), (37, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  if i == 416 then [(53, true), (14, true), (73, false), (37, true)] else
  if i == 417 then [(14, true), (73, false), (37, true)] else
  if i == 418 then [(68, false), (92, true), (17, false), (73, false), (37, true)] else
  if i == 419 then [(59, true), (15, false), (14, false)] else
  if i == 420 then [(15, false), (92, true), (17, false), (73, false), (37, true)] else
  []

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  if i < 416 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  if i < 411 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  if i == 421 then [(92, true), (17, false), (73, false), (37, true)] else
  if i == 422 then [(15, true), (68, true), (46, true), (17, false), (14, false), (37, true)] else
  if i == 423 then [(68, true), (17, false), (73, false), (37, true)] else
  if i == 424 then [(15, false), (17, false), (73, false), (37, true)] else
  if i == 425 then [(17, false), (73, false), (37, true)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  if i == 426 then [(16, false), (60, true), (19, false), (1, false), (10, false), (21, false), (35, true)] else
  if i == 427 then [(68, false), (73, false), (37, true)] else
  if i == 428 then [(59, true), (73, false), (37, true)] else
  if i == 429 then [(10, true), (13, false), (73, false), (37, true)] else
  if i == 430 then [(13, false), (73, false), (37, true)] else
  []

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  if i < 426 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  if i == 431 then [(20, true), (73, false), (37, true)] else
  if i == 432 then [(73, false), (37, true)] else
  if i == 433 then [(23, false), (22, false), (11, false), (10, true), (37, true)] else
  if i == 434 then [(68, true), (16, true)] else
  if i == 435 then [(78, true), (11, false), (10, true), (37, true)] else
  []

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  if i == 436 then [(68, false), (11, false), (10, true), (37, true)] else
  if i == 437 then [(62, false), (68, true), (78, false), (11, false), (85, true), (37, true)] else
  if i == 438 then [(22, false), (11, false), (10, true), (37, true)] else
  if i == 439 then [(11, false), (10, true), (37, true)] else
  if i == 440 then [(68, true), (11, true)] else
  []

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  if i < 436 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  if i < 431 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  if i < 421 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  if i == 441 then [(10, true), (37, true)] else
  if i == 442 then [(60, false), (64, false), (37, true)] else
  if i == 443 then [(22, false), (57, true), (59, false), (37, true)] else
  if i == 444 then [(84, true), (22, true), (80, false)] else
  if i == 445 then [(57, true), (59, false), (37, true)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  if i == 446 then [(64, true), (37, true)] else
  if i == 447 then [(62, true), (78, false), (37, true)] else
  if i == 448 then [(22, true), (37, true)] else
  if i == 449 then [(57, true), (15, false), (17, false), (37, true)] else
  if i == 450 then [(15, false), (75, true), (37, true)] else
  []

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  if i < 446 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  if i == 451 then [(75, true), (16, true), (37, true)] else
  if i == 452 then [(11, true), (37, true)] else
  if i == 453 then [(37, true)] else
  if i == 454 then [(44, false)] else
  if i == 455 then [(31, false), (10, false), (11, false), (59, false), (75, true)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  if i == 456 then [(65, true), (22, false), (15, true), (58, true), (10, false), (75, true)] else
  if i == 457 then [(22, false), (15, true), (58, true), (10, false), (11, false), (59, false), (75, true)] else
  if i == 458 then [(84, false), (11, false), (59, false), (75, true)] else
  if i == 459 then [(7, false), (12, false), (15, false), (28, true), (22, false), (11, false), (75, true)] else
  if i == 460 then [(58, true), (10, false), (11, false), (59, false), (75, true)] else
  []

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  if i < 456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  if i < 451 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  if i == 461 then [(10, false), (11, false), (59, false), (75, true)] else
  if i == 462 then [(15, false), (21, false), (58, true), (9, false), (11, false), (75, true)] else
  if i == 463 then [(11, false), (59, false), (75, true)] else
  if i == 464 then [(21, false), (57, false), (75, true)] else
  if i == 465 then [(57, false), (75, true)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  if i == 466 then [(69, false), (7, false), (23, false), (75, true)] else
  if i == 467 then [(31, true), (7, false), (10, false), (1, true), (5, false), (15, false), (75, true)] else
  if i == 468 then [(7, false), (10, false), (1, true), (5, false), (15, false), (75, true)] else
  if i == 469 then [(7, true), (6, true), (59, false), (75, true)] else
  if i == 470 then [(5, false), (9, false), (15, false), (75, true)] else
  []

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  if i < 466 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  if i == 471 then [(9, false), (15, false), (75, true)] else
  if i == 472 then [(15, false), (75, true)] else
  if i == 473 then [(10, false), (7, false), (69, true), (75, true)] else
  if i == 474 then [(41, false), (7, false), (75, true)] else
  if i == 475 then [(31, true), (91, true), (36, true), (11, false), (16, false), (9, false), (7, false), (75, true)] else
  []

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  if i == 476 then [(68, true), (10, true), (7, false), (75, true)] else
  if i == 477 then [(7, false), (92, true), (75, true)] else
  if i == 478 then [(54, true), (10, true), (7, true), (75, true)] else
  if i == 479 then [(36, true), (10, true), (7, true), (75, true)] else
  if i == 480 then [(10, true), (7, true), (75, true)] else
  if i == 481 then [(59, false), (92, true), (75, true)] else
  []

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  if i < 476 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  if i < 471 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  if i < 461 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  if i < 441 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  if i < 401 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  if i == 482 then [(92, true), (75, true)] else
  if i == 483 then [(75, true)] else
  if i == 484 then [(82, false)] else
  if i == 485 then [(65, false), (46, true), (11, true)] else
  if i == 486 then [(4, true), (53, true), (7, false)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  if i == 487 then [(14, true), (53, true), (11, true), (10, false), (7, false)] else
  if i == 488 then [(16, false), (13, true), (14, false), (8, false), (11, true), (10, false)] else
  if i == 489 then [(13, true), (53, true), (11, true), (10, false), (7, false)] else
  if i == 490 then [(53, true), (11, true), (10, false), (7, false)] else
  if i == 491 then [(16, true), (27, false), (12, false), (13, false), (17, false), (21, false), (22, false), (20, false), (74, true), (65, true), (54, true), (10, false)] else
  []

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  if i < 487 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  if i == 492 then [(11, true), (10, false), (7, false)] else
  if i == 493 then [(17, false), (42, false), (14, true), (12, false), (80, true), (25, false), (16, false), (10, false), (7, false)] else
  if i == 494 then [(12, false), (80, true), (16, false), (13, false), (10, false), (7, false)] else
  if i == 495 then [(15, false), (80, true), (16, false), (13, false), (10, false), (7, false)] else
  if i == 496 then [(80, true), (16, false), (13, false), (10, false), (7, false)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  if i == 497 then [(16, false), (13, false), (10, false), (7, false)] else
  if i == 498 then [(42, true), (10, false), (7, false)] else
  if i == 499 then [(9, false), (13, false), (10, false), (7, false)] else
  if i == 500 then [(13, false), (10, false), (7, false)] else
  if i == 501 then [(16, true), (40, false), (65, true), (92, true), (11, false)] else
  []

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  if i < 497 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  if i < 492 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  if i == 502 then [(68, true), (8, false), (16, false), (13, true), (10, false)] else
  if i == 503 then [(91, true), (10, false), (7, false)] else
  if i == 504 then [(76, true), (64, true), (73, false)] else
  if i == 505 then [(68, true), (10, false), (7, false)] else
  if i == 506 then [(10, false), (7, false)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  if i == 507 then [(11, false), (65, true), (68, false), (7, false)] else
  if i == 508 then [(11, true), (68, false), (7, false)] else
  if i == 509 then [(68, false), (7, false)] else
  if i == 510 then [(57, true), (31, true), (9, false), (38, true), (12, false), (17, false), (7, false)] else
  if i == 511 then [(31, true), (9, false), (38, true), (12, false), (17, false), (7, false)] else
  []

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  if i < 507 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  if i == 512 then [(9, false), (38, true), (12, false), (17, false), (7, false)] else
  if i == 513 then [(41, false), (12, false), (17, false), (7, false)] else
  if i == 514 then [(12, false), (17, false), (7, false)] else
  if i == 515 then [(17, false), (7, false)] else
  if i == 516 then [(12, true), (7, false)] else
  []

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  if i == 517 then [(84, true), (64, true)] else
  if i == 518 then [(20, false), (64, true), (7, false)] else
  if i == 519 then [(64, true), (7, false)] else
  if i == 520 then [(80, false), (7, false)] else
  if i == 521 then [(7, false)] else
  []

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  if i < 517 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  if i < 512 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  if i < 502 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  if i == 522 then [(35, true)] else
  if i == 523 then [(40, false), (9, false), (84, false), (54, true), (62, false), (12, false)] else
  if i == 524 then [(11, false), (10, false), (9, false), (84, false), (64, false), (12, false)] else
  if i == 525 then [(11, true), (84, false), (62, false), (12, false)] else
  if i == 526 then [(9, false), (84, false), (54, true), (62, false), (12, false)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  if i == 527 then [(84, false), (54, true), (62, false), (12, false)] else
  if i == 528 then [(9, true), (17, false), (54, true), (15, true), (12, false), (78, true)] else
  if i == 529 then [(59, false), (69, true), (17, false), (62, false), (12, false)] else
  if i == 530 then [(59, true), (10, false), (9, false), (12, false)] else
  if i == 531 then [(10, false), (9, false), (17, false), (62, false), (12, false)] else
  []

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  if i < 527 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  if i == 532 then [(54, true), (15, true), (12, false), (80, true)] else
  if i == 533 then [(15, true), (12, false), (80, true)] else
  if i == 534 then [(59, true), (17, false), (62, false), (15, false), (20, false)] else
  if i == 535 then [(17, false), (62, false), (15, false), (12, false), (20, false)] else
  if i == 536 then [(62, false), (12, false), (80, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  if i == 537 then [(11, false), (10, false), (9, false), (84, false), (12, false), (80, true)] else
  if i == 538 then [(10, false), (9, false), (17, true), (12, false), (80, true)] else
  if i == 539 then [(9, false), (17, true), (12, false), (80, true)] else
  if i == 540 then [(17, true), (12, false), (80, true)] else
  if i == 541 then [(54, true), (10, false), (42, false), (62, true), (15, false), (12, false), (20, false)] else
  []

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  if i < 537 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  if i < 532 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  if i == 542 then [(10, false), (42, false), (62, true), (15, false), (12, false), (20, false)] else
  if i == 543 then [(41, false), (12, false), (80, true)] else
  if i == 544 then [(91, true), (9, false), (17, false), (15, false)] else
  if i == 545 then [(10, true), (41, true), (17, false), (16, false), (15, false), (12, false), (20, false)] else
  if i == 546 then [(5, false), (27, false), (11, true), (9, false), (64, false), (10, false), (17, false), (15, false), (20, false)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  if i == 547 then [(12, false), (80, true)] else
  if i == 548 then [(11, true), (92, true), (57, false)] else
  if i == 549 then [(38, false), (16, false), (47, true), (15, false), (17, false), (10, false), (80, true)] else
  if i == 550 then [(24, false), (6, false), (54, true), (10, false)] else
  if i == 551 then [(61, false)] else
  []

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  if i < 547 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  if i == 552 then [(6, true), (36, true)] else
  if i == 553 then [(5, true), (38, true)] else
  if i == 554 then [(46, true), (42, false)] else
  if i == 555 then [(47, true), (43, false)] else
  if i == 556 then [(46, false), (53, true)] else
  []

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  if i == 557 then [(47, false), (54, true)] else
  if i == 558 then [(53, true), (31, false)] else
  if i == 559 then [(11, true), (58, false)] else
  if i == 560 then [(66, false), (59, false)] else
  if i == 561 then [(60, false), (65, false)] else
  []

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  if i < 557 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  if i < 552 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  if i < 542 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  if i < 522 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  if i == 562 then [(79, false), (20, true)] else
  if i == 563 then [(84, true), (80, false)] else
  if i == 564 then [(81, false), (85, true)] else
  if i == 565 then [(76, false), (81, false)] else
  if i == 566 then [(84, false), (91, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  if i == 567 then [(85, false), (92, true)] else
  if i == 568 then [(68, false), (91, true)] else
  if i == 569 then [(68, false), (85, false)] else
  if i == 570 then [(69, false), (92, true)] else
  if i == 571 then [(69, false), (84, false)] else
  []

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  if i < 567 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  if i == 572 then [(0, false), (5, false), (68, false), (8, true), (15, false)] else
  if i == 573 then [(74, true), (14, false), (17, false), (68, false), (16, false)] else
  if i == 574 then [(80, false), (59, false), (92, true), (17, false)] else
  if i == 575 then [(13, false), (11, false), (10, false), (20, false), (15, false), (16, false)] else
  if i == 576 then [(27, true), (38, true)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  if i == 577 then [(62, true), (11, false), (0, false), (1, false), (6, false), (5, false), (81, true), (10, false)] else
  if i == 578 then [(12, true), (54, true), (8, true), (10, false)] else
  if i == 579 then [(54, true), (8, true), (10, false)] else
  if i == 580 then [(91, true)] else
  if i == 581 then [(54, false)] else
  []

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  if i < 577 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  if i < 572 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  if i == 582 then [(47, false)] else
  if i == 583 then [(39, false)] else
  if i == 584 then [(43, false)] else
  if i == 585 then [(41, false)] else
  if i == 586 then [(59, false), (62, false), (92, true), (11, false), (5, false), (8, false)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  if i == 587 then [(62, false), (92, true), (8, false), (11, false), (5, false)] else
  if i == 588 then [(92, true), (11, false), (1, false), (0, false), (5, false), (6, false), (10, false)] else
  if i == 589 then [(80, false), (62, false), (11, false), (1, false), (0, false), (5, false), (6, false), (10, false)] else
  if i == 590 then [(80, true), (11, false), (1, false), (0, false), (5, false), (6, false), (10, false)] else
  if i == 591 then [(11, false), (1, false), (0, false), (5, false), (6, false), (10, false)] else
  []

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  if i < 587 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  if i == 592 then [(73, true), (9, false), (22, false), (15, false), (16, false), (58, true), (6, false), (10, false)] else
  if i == 593 then [(62, true), (11, true), (0, false), (5, false), (6, false), (10, false)] else
  if i == 594 then [(84, false), (62, false), (11, true)] else
  if i == 595 then [(11, true), (0, false), (5, false), (6, false), (10, false)] else
  if i == 596 then [(0, false), (5, false), (6, false), (10, false)] else
  []

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  if i == 597 then [(11, false), (5, false), (6, false), (10, false)] else
  if i == 598 then [(5, false), (6, false), (10, false)] else
  if i == 599 then [(11, true), (92, true)] else
  if i == 600 then [(80, true), (65, true), (1, false), (92, true), (6, false), (8, false)] else
  if i == 601 then [(6, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  if i < 597 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  if i < 592 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  if i < 582 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  if i == 602 then [(80, false), (10, false)] else
  if i == 603 then [(10, false), (8, false)] else
  if i == 604 then [(10, false)] else
  if i == 605 then [(40, true)] else
  if i == 606 then [(9, true)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  if i == 607 then [(42, true)] else
  if i == 608 then [(8, true)] else
  if i == 609 then [(46, true)] else
  if i == 610 then [(38, false)] else
  if i == 611 then [(53, true)] else
  []

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  if i < 607 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  if i == 612 then [(31, false)] else
  if i == 613 then [(36, false)] else
  if i == 614 then [(5, true)] else
  if i == 615 then [(27, true)] else
  if i == 616 then [(92, false)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  if i == 617 then [(6, true)] else
  if i == 618 then [(23, false)] else
  if i == 619 then [(85, false)] else
  if i == 620 then [(11, true)] else
  if i == 621 then [(1, true)] else
  []

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  if i < 617 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  if i < 612 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  if i == 622 then [(81, false)] else
  if i == 623 then [(62, false)] else
  if i == 624 then [(79, false)] else
  if i == 625 then [(16, true)] else
  if i == 626 then [(15, true)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  if i == 627 then [(21, false)] else
  if i == 628 then [(78, true)] else
  if i == 629 then [(22, true)] else
  if i == 630 then [(80, true)] else
  if i == 631 then [(20, true)] else
  []

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  if i < 627 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  if i == 632 then [(84, true)] else
  if i == 633 then [(76, false)] else
  if i == 634 then [(68, false)] else
  if i == 635 then [(73, false)] else
  if i == 636 then [(18, true)] else
  []

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  if i == 637 then [(14, false)] else
  if i == 638 then [(12, false)] else
  if i == 639 then [(64, true)] else
  if i == 640 then [(57, true)] else
  if i == 641 then [(59, false)] else
  if i == 642 then [] else
  []

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  if i < 637 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  if i < 632 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  if i < 622 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  if i < 602 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  if i < 562 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  if i < 482 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  if i < 321 then databaseL i else databaseR i

private theorem input_count (cnf : CNF Nat) (h : cnf.clauses.size = 267)
    (matching : Rup.inputsMatch database cnf) (env : Nat → Bool)
    (sat : cnf.eval env = true) : PrefixSat database env 267 := by
  rw [← h]
  exact Rup.inputs_of_cnf matching sat

private theorem block267 {env : Nat → Bool}
    (prior : PrefixSat database env 267) : PrefixSat database env 275 :=
  Rup.checkBlock_sound prior
    [
      [155, 158, 150, 152, 142, 147, 148, 139, 140, 12],
      [66, 69, 61, 63, 55, 56, 58, 59, 0],
      [93, 96, 88, 90, 80, 85, 86, 77, 78, 6],
      [269, 268, 115],
      [270, 252],
      [271, 267, 211],
      [150, 147, 152, 88, 90, 85, 27],
      [268, 267, 42, 39, 183, 82, 190, 97, 209, 116, 261, 257, 117, 123, 210, 101, 67, 191, 83, 184, 77, 178, 48, 54, 59, 64]
    ] (by decide +kernel)

private theorem block275 {env : Nat → Bool}
    (prior : PrefixSat database env 275) : PrefixSat database env 283 :=
  Rup.checkBlock_sound prior
    [
      [268, 117, 123, 101, 67, 83, 77, 78, 48, 59, 61, 64, 70, 54, 55, 180, 53],
      [179, 178, 77, 78, 48, 54, 53, 59, 55, 64, 71],
      [67, 61, 64, 70, 54, 55, 79, 53],
      [268, 267, 116, 257, 210, 191, 182, 189, 208, 264, 129, 118, 105, 84, 275, 261, 209, 190, 181, 178, 179, 276, 83, 101, 102, 124, 91, 86, 277, 59, 48, 37, 79],
      [268, 267, 59, 58, 189, 208, 264, 118, 101, 102, 117, 124, 91, 261, 73, 85, 209, 190, 183, 52, 56, 57, 70, 1, 63],
      [268, 267, 189, 208, 264, 118, 99, 92, 58, 59, 48, 279, 81, 79, 37, 2, 86, 87, 63, 91, 98, 124, 117, 70, 261, 56, 209, 52, 190, 183],
      [268, 267, 61, 148, 147, 189, 208, 264, 118, 117, 124, 261, 70, 209, 56, 190, 181, 183, 178, 179, 52, 277, 85, 81, 91, 102],
      [61, 148, 147, 70, 56, 52, 184, 178, 179, 277]
    ] (by decide +kernel)

private theorem block283 {env : Nat → Bool}
    (prior : PrefixSat database env 283) : PrefixSat database env 291 :=
  Rup.checkBlock_sound prior
    [
      [268, 267, 148, 147, 189, 208, 264, 97, 116, 129, 257, 210, 191, 278, 280, 61, 74, 281, 101, 98, 81, 91, 85, 282, 123, 261, 209, 190, 181, 183, 178, 179, 52, 56, 57, 71, 53, 64, 79, 54],
      [267, 189, 208, 264, 129, 123, 276, 261, 181, 209, 190],
      [267, 269, 182, 61, 148, 147, 181, 184, 190, 52, 209, 56, 261, 128, 74, 71, 57, 64, 53, 54, 180],
      [269, 267, 148, 77, 48, 59, 78, 147, 189, 208, 264, 133, 122, 257, 210, 191, 284, 94, 91, 85, 285, 178, 179, 276, 54, 53, 128, 64, 261, 75, 209, 57, 190, 52, 183],
      [272, 267, 268, 150, 147, 148, 152, 13, 139, 192, 143, 145, 141, 273, 274, 283, 80, 82, 77, 78, 48, 59, 61, 286, 67, 70, 64, 55, 56, 54, 53, 180, 182, 185, 191, 52, 210, 85, 257, 91, 116, 94],
      [271, 268, 269, 80, 78, 77, 82, 217, 191, 181, 184, 190, 216, 257, 116, 122, 94, 70, 89, 56, 52, 85, 87, 91, 5],
      [269, 80, 78, 77, 82, 189, 215, 261, 128, 67, 71, 122, 123, 56, 257, 94, 216, 89, 190, 183, 52, 85, 87, 91, 5],
      [289, 80, 77, 61, 64, 288, 54, 178]
    ] (by decide +kernel)

private theorem block291 {env : Nat → Bool}
    (prior : PrefixSat database env 291) : PrefixSat database env 299 :=
  Rup.checkBlock_sound prior
    [
      [80, 82, 77, 78, 290, 58, 59, 3],
      [81, 148, 147, 58, 59, 49, 91, 85, 86, 37, 78, 79, 83, 20, 52, 57],
      [268, 189, 215, 261, 117, 150, 148, 147, 273, 101, 81, 291, 97, 98, 116, 123, 89, 257, 67, 73, 216, 62, 190, 181, 183, 178, 292, 61, 64, 70, 54, 56, 77, 79, 83, 52, 85, 87, 91, 37, 49, 60],
      [269, 122, 123, 257, 97, 221, 90, 166, 39, 146],
      [268, 189, 215, 261, 117, 98, 90, 91, 97, 85, 116, 52, 257, 183, 216, 190],
      [271, 268, 189, 215, 261, 294, 70, 56, 295, 39, 146, 166, 221, 222, 257, 190, 116, 183, 97, 52, 88, 85],
      [268, 189, 215, 261, 117, 100, 101, 116, 90, 257, 221, 216, 166, 190, 146, 183, 42],
      [78, 77, 85, 86, 6]
    ] (by decide +kernel)

private theorem block299 {env : Nat → Bool}
    (prior : PrefixSat database env 299) : PrefixSat database env 307 :=
  Rup.checkBlock_sound prior
    [
      [268, 189, 298, 88, 97, 116, 257, 221, 216, 166, 190, 146, 183, 42],
      [268, 297, 189, 215, 261, 296, 83, 78, 299, 90, 97, 116, 123, 257, 70, 221, 216, 55, 166, 190, 146, 181, 53, 179],
      [268, 189, 77, 299, 48, 90, 146, 97, 166, 116, 221, 257],
      [271, 268, 297, 81, 189, 215, 261, 300, 61, 63, 58, 59, 301, 83, 294, 2, 1, 73, 79, 57, 48, 146, 166, 221, 222, 257, 190, 116, 183, 97, 52, 88, 85],
      [88, 90, 298],
      [73, 80, 77, 82, 56, 57, 70, 20, 61, 59],
      [271, 86, 85, 80, 78, 77, 82, 304, 52, 183, 184, 190, 179, 222, 166, 146, 53, 48, 55, 59, 70, 61],
      [271, 269, 80, 78, 77, 82, 189, 215, 261, 128, 217, 191, 85, 305, 122, 257, 221, 216, 166, 190, 146, 181, 183, 48, 179, 52, 59, 53, 61, 57, 74]
    ] (by decide +kernel)

private theorem block307 {env : Nat → Bool}
    (prior : PrefixSat database env 307) : PrefixSat database env 315 :=
  Rup.checkBlock_sound prior
    [
      [302, 306, 80, 78, 77, 82, 189, 215, 261, 221, 216, 166, 190, 146, 181, 39, 48, 179, 91, 59, 53, 94, 61, 55, 123, 70],
      [271, 269, 268, 302, 80, 82, 77, 78, 306, 307, 257, 116, 122, 94, 89, 91, 39, 5, 4, 146, 87, 58, 166, 61, 222, 70, 190, 56, 183, 52],
      [150, 152, 147, 148, 13, 14, 172, 287, 162, 293, 141, 308],
      [271, 268, 269, 189, 226, 167, 143, 146, 164, 163, 151, 221, 222, 257, 190, 116, 122, 181, 183, 94, 179, 42, 90, 91, 97, 85, 86, 80, 82, 304, 77, 78, 52, 22, 149, 59, 53, 61, 55, 70],
      [67, 85, 86, 44, 141, 27, 90, 97, 80, 304, 77, 78, 54, 34, 64, 59],
      [271, 268, 269, 309, 310, 189, 221, 222, 257, 190, 116, 122, 181, 183, 94, 178, 33, 89, 172, 311, 88, 91, 97, 80, 82, 77, 78, 5, 87, 44, 27, 141],
      [88, 94, 97, 89, 91, 80, 82, 77, 78, 39, 5, 145, 87, 140, 27],
      [42, 145, 140, 49, 54, 58, 64]
    ] (by decide +kernel)

private theorem block315 {env : Nat → Bool}
    (prior : PrefixSat database env 315) : PrefixSat database env 323 :=
  Rup.checkBlock_sound prior
    [
      [58, 59, 3],
      [67, 315, 61, 64, 70, 54, 55, 140, 53, 145],
      [67, 314, 91, 98, 80, 82, 316, 78],
      [268, 309, 312, 163, 189, 215, 261, 117, 88, 101, 313, 116, 123, 257, 216, 190, 181, 183, 178, 179, 33, 172, 317, 77, 80, 83, 98, 89, 91, 42, 145, 139, 44, 50, 87],
      [73, 178, 179, 50, 139, 141, 145, 27, 90, 101, 81, 79, 277, 53, 59, 57, 34],
      [271, 268, 217, 191, 181, 184, 190, 216, 257, 116, 97, 90, 42, 27, 145, 140],
      [268, 179, 77, 80, 117, 319, 50, 123, 141, 97, 27, 90],
      [268, 318, 86, 85, 309, 312, 163, 310, 189, 215, 261, 117, 104, 77, 80, 320, 178, 321, 84, 83, 79, 101, 51, 90, 172, 27, 44, 141]
    ] (by decide +kernel)

private theorem block323 {env : Nat → Bool}
    (prior : PrefixSat database env 323) : PrefixSat database env 331 :=
  Rup.checkBlock_sound prior
    [
      [27, 7, 140, 145],
      [268, 189, 215, 261, 117, 309, 312, 163, 318, 85, 86, 322, 323, 90, 101, 310, 82, 320, 178, 179, 97, 83, 123, 78, 51, 172, 44, 139, 141, 145, 54, 53, 63, 55, 70],
      [269, 268, 117, 101, 81, 128, 178, 179, 54, 277, 64, 123, 71, 97, 55, 80, 53, 78],
      [271, 268, 269, 324, 309, 312, 163, 318, 85, 86, 322, 323, 90, 310, 217, 191, 182, 189, 215, 261, 29, 172, 41, 139, 145, 22, 59, 61, 325, 181, 320, 190, 80, 216, 78, 257, 116, 122, 311, 70, 180, 55, 53],
      [309, 310, 312, 163, 318, 86, 322, 324, 326, 140, 141, 145, 24],
      [271, 268, 189, 226, 164, 140, 141, 142, 145, 160, 221, 222, 257, 190, 116, 183, 94, 42, 90, 91, 97, 86, 82, 24],
      [271, 268, 269, 189, 221, 222, 257, 190, 116, 122, 181, 183, 94, 67, 178, 42, 54, 90, 91, 63, 64, 97, 86, 70, 59, 82, 55, 20],
      [24, 39, 87, 92]
    ] (by decide +kernel)

private theorem block331 {env : Nat → Bool}
    (prior : PrefixSat database env 331) : PrefixSat database env 339 :=
  Rup.checkBlock_sound prior
    [
      [268, 189, 215, 261, 117, 95, 329, 160, 142, 139, 10, 85, 88, 330, 82, 98, 97, 91, 116, 42, 257, 183, 216, 190],
      [271, 268, 269, 189, 226, 164, 328, 331, 144, 145, 160, 139, 221, 222, 257, 190, 116, 122, 181, 94, 67, 178, 89, 54, 63, 64, 70, 58, 55, 35, 85, 87, 88, 46, 97, 82],
      [104, 77, 84, 83, 79, 101, 88, 90, 85, 25],
      [144, 159, 189, 221, 216, 163, 190, 145, 181, 139, 179, 50],
      [77, 80, 100, 97, 81, 90, 79, 25],
      [268, 189, 144, 159, 215, 261, 117, 333, 77, 80, 98, 335, 116, 257, 334, 86, 88, 91, 101, 25, 81, 79],
      [268, 189, 144, 77, 80, 159, 215, 261, 117, 98, 89, 333, 336, 85, 87, 88, 334, 97, 257, 116],
      [337, 150, 293, 147, 148, 162, 13, 145, 139]
    ] (by decide +kernel)

private theorem block339 {env : Nat → Bool}
    (prior : PrefixSat database env 339) : PrefixSat database env 347 :=
  Rup.checkBlock_sound prior
    [
      [171, 170, 147, 148, 15],
      [268, 144, 338, 173, 339, 150, 159, 171, 170, 77, 80, 16, 29, 183, 85, 186, 88, 215, 97, 261, 116, 117, 257, 98, 333, 221, 216, 89, 163, 187, 87, 145, 184, 139, 179, 50],
      [85, 88, 77, 80, 98, 101, 89, 81, 87, 79, 50, 40, 179, 149, 181, 151, 186, 160, 221],
      [171, 170, 181, 183, 178, 179, 18],
      [268, 144, 338, 173, 339, 150, 159, 342, 186, 215, 261, 117, 333, 340, 171, 170, 216, 187, 182, 221, 160, 151, 341, 149, 335, 32, 123, 179, 180, 73, 184, 51, 52, 79, 57, 81, 46, 101, 86, 88],
      [77, 80, 97, 335, 88, 85],
      [268, 344, 116, 257, 338, 173, 339, 150, 342, 186, 343, 221, 139, 163, 145],
      [268, 344, 116, 257, 221, 160, 151, 345, 77, 80, 171, 339, 150, 159, 215, 261, 117, 98, 333, 39, 90, 91, 101, 85, 86, 81, 29, 79, 149, 40]
    ] (by decide +kernel)

private theorem block347 {env : Nat → Bool}
    (prior : PrefixSat database env 347) : PrefixSat database env 355 :=
  Rup.checkBlock_sound prior
    [
      [267, 210, 194, 174, 190, 309, 216, 159],
      [268, 345, 344, 116, 257, 346, 173, 347, 183, 42, 90, 221, 160, 151, 77, 80, 216, 215, 193, 261, 174, 117, 123, 327, 98, 333, 101, 149, 91, 81, 295, 86, 79, 56, 37, 70, 59, 61],
      [267, 268, 345, 344, 116, 257, 210, 77, 80, 346, 173, 191, 347, 183, 42, 90, 348, 159, 150, 309, 174, 193, 209, 261, 117, 123, 98, 333, 101, 73, 91, 81, 292, 85, 282],
      [77, 80, 98, 89, 140, 139, 10, 333, 87, 50],
      [67, 63, 64, 70, 59, 56, 34],
      [268, 267, 140, 139, 10, 85, 88, 11, 117, 95, 101, 330, 83, 82, 78, 98, 97, 89, 91, 116, 123, 87, 42, 257, 73, 210, 188, 185, 351, 54, 178, 180, 184, 187, 216, 156, 151, 149, 53, 55, 57, 70, 45, 61, 58],
      [187, 182, 178, 180, 181, 184, 190, 173, 170, 171, 17],
      [267, 209, 187, 140, 139, 181, 184, 186, 190, 215, 173, 156, 170, 171, 339, 151, 16, 150, 153, 149, 159, 11, 144]
    ] (by decide +kernel)

private theorem block355 {env : Nat → Bool}
    (prior : PrefixSat database env 355) : PrefixSat database env 363 :=
  Rup.checkBlock_sound prior
    [
      [267, 268, 354, 179, 209, 140, 139, 186, 190, 208, 215, 173, 264, 156, 170, 118, 151, 32, 102, 149, 91, 45],
      [267, 268, 209, 193, 174, 140, 139, 355, 183, 342, 173, 189, 309, 208, 215, 159, 264, 156, 144, 118, 151, 28, 102, 149, 91, 49],
      [267, 140, 209, 353, 54, 63, 139, 70, 55, 56, 35, 46, 85, 356, 351, 83, 78],
      [186, 189, 342, 173],
      [358, 267, 208],
      [358, 271, 226],
      [359, 264],
      [361, 268, 118]
    ] (by decide +kernel)

private theorem block363 {env : Nat → Bool}
    (prior : PrefixSat database env 363) : PrefixSat database env 371 :=
  Rup.checkBlock_sound prior
    [
      [361, 269, 133],
      [156, 151, 147, 149, 150, 153, 11, 159, 144],
      [59, 58, 34, 45, 92, 87],
      [150, 152, 148, 12],
      [268, 267, 59, 77, 78, 38, 26, 48, 315, 87, 170, 82, 89, 173, 98, 190, 117, 209, 261],
      [362, 361, 80, 56, 98, 102, 124, 83, 73, 70, 57, 63, 1],
      [268, 267, 183, 85, 88, 97, 116, 257, 210, 194, 87, 28, 175, 176, 191, 171, 184, 43, 179],
      [362, 361, 364, 49, 183, 56, 366, 159, 144, 59, 367, 80, 368, 89, 369, 9, 38, 23, 86, 79, 88, 81, 105, 101, 84, 124, 73, 70, 57, 63, 1]
    ] (by decide +kernel)

private theorem block371 {env : Nat → Bool}
    (prior : PrefixSat database env 371) : PrefixSat database env 379 :=
  Rup.checkBlock_sound prior
    [
      [268, 361, 358, 9, 38, 86, 88, 91, 45, 23, 56, 79, 81, 101, 117, 124, 261, 70, 215, 61, 370],
      [61, 63, 58, 21],
      [361, 267, 129, 81, 83, 79, 52, 56, 372, 70, 74, 123, 57, 261, 53, 209, 179, 190, 181],
      [361, 358, 268, 267, 117, 261, 209, 193, 174, 215, 124, 181, 342, 178, 179, 173, 176, 309, 159, 142, 140, 371, 58, 61, 277, 70, 84, 56, 52],
      [173, 175, 170, 171, 15],
      [268, 267, 375, 117, 261, 209, 190, 374],
      [362, 375, 77, 80, 105, 97, 373, 102, 376, 101],
      [267, 210, 197, 177, 181, 342, 178, 176, 44, 193, 172, 216, 33, 159, 152]
    ] (by decide +kernel)

private theorem block379 {env : Nat → Bool}
    (prior : PrefixSat database env 379) : PrefixSat database env 387 :=
  Rup.checkBlock_sound prior
    [
      [55, 56, 53, 52, 79, 84],
      [268, 267, 88, 86, 9, 140, 142, 26, 28, 90, 375, 116, 257, 210, 191, 182, 378, 194, 190, 176, 209, 216, 170, 261, 159, 44, 123, 152, 180, 379, 70, 63, 372, 36, 79, 84],
      [267, 269, 88, 86, 9, 140, 142, 26, 28, 303, 90, 375, 81, 83, 79, 52, 372, 56, 70, 122, 257, 210, 378, 191, 194, 190, 182, 176, 209, 170, 261, 44, 128, 180, 74, 53, 57],
      [268, 267, 375, 88, 86, 28, 9, 140, 142, 381, 100, 116, 380, 257, 104, 378, 117, 190, 261, 209],
      [269, 268, 267, 382, 375, 190, 209, 261, 117, 101, 81, 128, 210, 216, 191, 194, 159, 182, 176, 152, 170, 171, 44, 41, 180, 77, 79, 53, 83, 47, 52, 63, 57, 74],
      [268, 269, 116, 122, 97, 80, 82, 77, 78, 52, 315, 56, 61, 70],
      [268, 267, 382, 384, 257, 210, 194, 375, 190, 209, 261, 117, 383, 142, 176, 140, 170, 9, 41, 86, 77, 377, 80, 91, 98],
      [267, 268, 77, 80, 382, 377, 375, 190, 385, 209, 28, 261, 86, 117, 91, 98]
    ] (by decide +kernel)

private theorem block387 {env : Nat → Bool}
    (prior : PrefixSat database env 387) : PrefixSat database env 395 :=
  Rup.checkBlock_sound prior
    [
      [362, 361, 77, 80, 98, 102, 124, 81, 83, 73, 79, 52, 53, 57],
      [382, 384, 257, 377, 386, 181, 179, 387, 91, 86, 28, 9, 378, 140, 142],
      [268, 94, 117, 123, 98, 70, 82, 56, 52],
      [362, 267, 358, 361, 102, 81, 94, 129, 375, 38, 41, 58, 170, 61, 389, 261, 209, 215, 193, 174, 176, 309, 159, 142, 140, 277, 54, 124, 64, 98, 71, 82, 56, 52],
      [80, 82, 78, 52, 315, 53, 61, 57, 74],
      [361, 268, 267, 358, 94, 129, 375, 391, 98, 117, 261, 209, 215, 193, 190, 174, 342, 176, 353, 309, 390, 159, 139, 142],
      [267, 268, 375, 392, 179, 181, 190, 209, 261, 117, 389, 98, 61, 80, 82, 315, 78],
      [80, 78, 77, 82, 4, 36, 60, 152, 48, 159, 170, 142, 176, 140, 54]
    ] (by decide +kernel)

private theorem block395 {env : Nat → Bool}
    (prior : PrefixSat database env 395) : PrefixSat database env 403 :=
  Rup.checkBlock_sound prior
    [
      [267, 269, 191, 182, 82, 80, 77, 78, 315, 61, 179, 180, 181, 288, 190, 194, 162, 209, 143, 261, 128, 71, 62, 64, 394, 91, 86, 26, 141, 40, 54, 171, 176],
      [269, 363, 267, 358, 375, 80, 303, 384, 257, 210, 82, 52, 56, 77, 78, 315, 393, 395, 391, 53, 128, 57, 261, 75, 209, 215, 64, 193, 190, 174, 181, 342, 178, 176, 309, 54, 159, 140, 142],
      [89, 80, 78, 77, 82, 85, 87, 91, 5],
      [358, 221, 160, 173, 175, 171, 339, 150, 153, 159, 51, 216, 353],
      [139, 140, 41, 364],
      [171, 170, 162, 143, 399, 142, 159, 150, 152, 147, 41, 29, 141],
      [82, 80, 77, 78, 315, 61, 147, 148, 53, 288, 179],
      [271, 269, 82, 80, 77, 78, 315, 61, 170, 171, 342, 190, 222, 157, 400, 216, 257, 122, 67, 70, 62, 64, 55, 47, 154, 401, 153, 160, 142, 139, 41, 35, 149, 60, 48]
    ] (by decide +kernel)

private theorem block403 {env : Nat → Bool}
    (prior : PrefixSat database env 403) : PrefixSat database env 411 :=
  Rup.checkBlock_sound prior
    [
      [271, 217, 173, 190, 194, 222, 176, 160, 291, 142, 140],
      [358, 173, 80, 303, 403, 183, 384, 257, 221, 216, 160, 193, 142, 176, 140, 291],
      [360, 358, 271, 269, 82, 80, 77, 78, 315, 157, 161, 221, 222, 142, 257, 193, 140, 122, 176, 67, 353, 64, 54],
      [358, 142, 140, 144, 82, 80, 77, 78, 315, 303, 215, 291, 261, 149, 325],
      [361, 142, 140, 139, 144, 405, 154, 173, 82, 80, 77, 78, 315, 193, 190, 176, 181, 183, 353, 179, 54, 64, 406, 156, 364, 153, 53, 148, 55, 396, 71, 397, 129, 94],
      [269, 267, 82, 80, 77, 78, 315, 122, 123, 257, 94, 210, 397, 191, 285],
      [272, 267, 268, 192, 82, 80, 77, 78, 315, 61, 303, 156, 364, 153, 325, 148, 408, 67, 70, 64, 55, 54, 53, 180, 182, 185, 191, 396, 210, 397, 257, 94, 116],
      [267, 271, 269, 209, 261, 82, 80, 77, 78, 315, 61, 409, 217, 291, 216, 191, 149, 257, 182, 122, 67, 70, 64, 55, 54, 53, 180]
    ] (by decide +kernel)

private theorem block411 {env : Nat → Bool}
    (prior : PrefixSat database env 411) : PrefixSat database env 419 :=
  Rup.checkBlock_sound prior
    [
      [272, 268, 269, 271, 195, 82, 80, 77, 78, 315, 61, 116, 122, 94, 70, 397, 55, 53, 179, 181, 184, 194, 385, 217, 148, 156, 153],
      [267, 209, 261, 82, 80, 77, 78, 315, 61, 411, 257, 210, 216, 194, 156, 181, 183, 153, 179, 148, 53, 396, 55, 397, 70, 94, 123],
      [268, 405, 154, 173, 142, 144, 139, 140, 407, 410, 176, 412, 147, 364, 149, 153, 216, 404, 257, 397, 116, 94],
      [271, 268, 152, 159, 217, 80, 303, 193, 194, 222, 216, 183, 160, 257, 153, 116, 148, 94, 384, 397],
      [360, 358, 271, 269, 80, 78, 77, 82, 148, 149, 153, 164, 160, 221, 222, 257, 190, 353, 122, 181, 316, 179],
      [268, 269, 271, 173, 152, 413, 159, 82, 80, 77, 78, 315, 61, 405, 154, 414, 176, 415, 288, 179, 178, 303, 116, 122, 94, 397, 384, 404, 183, 153, 190, 147, 222, 316, 163],
      [358, 405, 173, 82, 80, 77, 78, 315, 61, 152, 154, 413, 159, 215, 261, 414, 176, 415, 288, 291, 178, 179, 140, 416, 257, 221, 347, 163, 160, 183, 145, 153, 147, 316, 396, 123, 397, 94],
      [358, 268, 221, 417, 173, 80, 78, 77, 82, 215, 216, 261, 193, 353, 117, 174, 95, 309, 327, 310, 163, 332, 151, 149, 291, 140, 141, 145, 330, 30, 51, 172]
    ] (by decide +kernel)

private theorem block419 {env : Nat → Bool}
    (prior : PrefixSat database env 419) : PrefixSat database env 427 :=
  Rup.checkBlock_sound prior
    [
      [142, 144, 139, 140, 11],
      [267, 418, 162, 143, 417, 173, 82, 80, 77, 78, 315, 303, 419, 159, 347, 150, 309, 181, 147, 174, 13, 193, 139, 141, 209, 145, 261, 325],
      [267, 361, 417, 80, 78, 77, 82, 418, 156, 162, 151, 420, 148, 149, 150, 159, 142, 144, 139, 140, 352, 10, 261, 330, 209, 354, 95, 353, 179, 124, 316],
      [156, 151, 162, 80, 77, 82, 148, 149, 150, 313, 159, 86, 142, 144, 24, 139],
      [269, 268, 272, 421, 257, 116, 94, 397, 80, 303, 110, 101, 81, 122, 417, 173, 82, 77, 78, 315, 162, 143, 422, 419, 159, 150, 309, 147, 174, 13, 195, 139, 141, 145, 282],
      [268, 269, 271, 423, 217, 417, 82, 80, 77, 78, 315, 421, 257, 122, 67, 64, 116, 94, 397, 47, 173, 61, 303, 288, 291, 384, 179, 183, 194, 174, 309, 172, 310, 32, 141],
      [269, 271, 417, 173, 80, 78, 77, 82, 421, 257, 122, 423, 217, 424, 148, 150, 310, 332, 151, 149, 327, 174, 193, 194, 222, 181, 163, 178, 179, 316],
      [78, 77, 53, 41, 145, 139]
    ] (by decide +kernel)

private theorem block427 {env : Nat → Bool}
    (prior : PrefixSat database env 427) : PrefixSat database env 435 :=
  Rup.checkBlock_sound prior
    [
      [271, 268, 269, 425, 176, 193, 222, 417, 82, 80, 77, 78, 315, 61, 303, 217, 216, 197, 194, 257, 177, 181, 183, 116, 122, 179, 94, 67, 70, 397, 64, 55, 47, 384, 172, 148, 150, 163, 426, 149, 151, 160, 142, 144, 139, 140, 10],
      [267, 268, 425, 176, 193, 209, 261, 117, 95, 417, 82, 80, 77, 78, 315, 142, 144, 139, 140, 24, 10, 87, 397, 92, 94, 36, 123, 64, 67],
      [267, 268, 82, 80, 77, 427, 162, 428, 159, 150, 147, 366, 140, 145, 24, 425, 176, 193, 209, 261, 117, 95, 417, 78, 315, 87, 397, 92, 94, 36, 123, 64, 67],
      [272, 427, 428, 159, 150, 148, 147, 162, 425, 176, 195, 417, 80, 78, 77, 366, 140, 145, 429, 41, 396, 183, 184, 198, 178, 177, 51, 172],
      [272, 267, 269, 427, 162, 430, 139, 145, 428, 159, 150, 147, 425, 176, 195, 82, 80, 77, 78, 315, 61, 183, 184, 194, 179, 210, 53, 257, 55, 122, 70],
      [268, 267, 82, 80, 77, 78, 315, 61, 425, 176, 193, 209, 261, 427, 162, 428, 159, 150, 147, 148, 430, 139, 145, 431, 396, 397, 94, 116, 123, 257, 70, 210, 55, 194, 53, 181, 179],
      [361, 267, 358, 397, 94, 129, 432, 342, 82, 80, 77, 78, 315, 61, 70, 71, 124, 123, 64, 95, 261, 209, 215, 190, 156, 162, 175, 143, 339, 54, 153, 141, 330],
      [147, 150, 156, 159, 151, 153, 419, 149]
    ] (by decide +kernel)

private theorem block435 {env : Nat → Bool}
    (prior : PrefixSat database env 435) : PrefixSat database env 443 :=
  Rup.checkBlock_sound prior
    [
      [358, 268, 397, 94, 116, 257, 221, 157, 432, 342, 170, 82, 80, 77, 78, 315, 178, 179, 433, 55, 53, 147, 150, 163, 143, 434, 215, 216, 261, 190, 117, 123, 175, 95, 67, 64, 54, 141, 30, 330, 149, 154],
      [358, 268, 397, 94, 116, 257, 221, 432, 342, 82, 80, 77, 78, 315, 215, 216, 261, 190, 117, 123, 175, 95, 67, 339, 353, 64, 150, 54, 163, 140, 143, 142, 141, 160, 330, 153],
      [267, 434, 156, 432, 171, 80, 77, 150, 153, 159, 142, 140, 31, 184, 187, 191, 209, 175, 261, 352],
      [268, 267, 82, 80, 77, 78, 315, 397, 94, 432, 342, 436, 434, 116, 257, 210, 435, 437, 148, 375, 190, 209, 261, 123, 67, 64, 62, 117, 95, 191, 184, 194, 171, 33, 152, 159, 394, 142, 92, 139, 87, 24],
      [268, 267, 397, 94, 116, 257, 210, 432, 342, 82, 80, 77, 78, 315, 61, 435, 436, 434, 437, 148, 375, 190, 191, 209, 182, 261, 123, 438, 70, 180, 55, 53],
      [144, 162, 434, 159, 145, 139, 140, 366],
      [268, 358, 432, 342, 82, 80, 77, 78, 315, 397, 94, 116, 257, 221, 439, 440, 215, 216, 261, 190, 123, 175, 67, 339, 353, 64, 150, 54, 163, 140, 145],
      [360, 271, 441, 432, 342, 171, 80, 78, 164, 163, 222, 190, 175, 339, 353, 153, 51]
    ] (by decide +kernel)

private theorem block443 {env : Nat → Bool}
    (prior : PrefixSat database env 443) : PrefixSat database env 451 :=
  Rup.checkBlock_sound prior
    [
      [358, 271, 269, 441, 80, 77, 432, 170, 139, 41, 147, 140, 342, 171, 82, 78, 315, 51, 153, 160, 221, 222, 257, 190, 122, 175, 67, 54, 64],
      [190, 353, 175],
      [271, 269, 80, 77, 432, 441, 400, 342, 171, 170, 82, 78, 315, 139, 41, 147, 443, 444, 222, 216, 160, 257, 153, 122, 47, 67, 64],
      [80, 77, 432, 441, 400, 171, 82, 78, 315, 61, 150, 152, 147, 148, 51, 375, 178, 288],
      [80, 77, 432, 441, 400, 82, 78, 315, 61, 147, 148, 375, 288],
      [271, 269, 80, 77, 432, 441, 400, 342, 171, 170, 82, 78, 315, 178, 444, 222, 216, 157, 257, 122, 67, 64, 47, 154, 447, 153, 160, 142, 144, 139, 402, 41, 175, 149, 30],
      [432, 170, 139, 445, 30, 144],
      [269, 175, 448, 446, 442, 143, 441, 432, 170, 82, 80, 77, 78, 315, 449, 142, 145, 398, 30, 257, 141, 122, 54, 67, 64]
    ] (by decide +kernel)

private theorem block451 {env : Nat → Bool}
    (prior : PrefixSat database env 451) : PrefixSat database env 459 :=
  Rup.checkBlock_sound prior
    [
      [360, 358, 269, 432, 171, 80, 78, 441, 448, 51, 82, 77, 315, 175, 450, 149, 154, 157, 161, 221, 142, 257, 140, 122, 54, 67, 64],
      [446, 442, 144, 145, 445],
      [269, 80, 82, 77, 78, 315, 432, 170, 441, 446, 442, 143, 448, 452, 402, 175, 451, 44, 139, 141, 142, 54, 398, 64, 257, 67, 122],
      [453, 362, 99],
      [358, 269, 453, 173, 175, 339, 150, 159, 215, 261, 122, 123, 257, 100, 97, 398, 81, 88, 90, 79, 86, 7],
      [173, 175, 339, 171, 170, 151, 153, 149, 29, 44, 141],
      [360, 358, 268, 453, 161, 173, 170, 175, 456, 160, 221, 257, 116, 100, 97, 88, 90, 303, 86, 83, 8, 39, 141, 154, 44, 149],
      [271, 268, 453, 173, 175, 339, 150, 159, 222, 216, 160, 257, 153, 116, 100, 97, 90, 303, 39, 83]
    ] (by decide +kernel)

private theorem block459 {env : Nat → Bool}
    (prior : PrefixSat database env 459) : PrefixSat database env 467 :=
  Rup.checkBlock_sound prior
    [
      [173, 170, 175, 48, 54, 59, 64],
      [358, 268, 453, 455, 67, 175, 458, 353, 173, 339, 170, 457, 30, 141, 459, 349, 153, 160, 221, 257, 116, 97, 88, 90, 86, 8],
      [360, 358, 268, 453, 175, 458, 353, 173, 339, 150, 171, 460, 143, 164, 163, 153, 221, 51, 257, 78, 116, 100, 97, 83, 90, 39],
      [173, 171, 170, 175, 30, 43, 141],
      [453, 268, 358, 173, 175, 339, 150, 159, 215, 261, 117, 98, 89, 458, 187, 461, 85, 87, 88, 91, 97, 101, 116, 123, 257, 73, 221, 163, 160, 143, 151, 153, 42, 39, 184, 83, 179, 78, 462, 149, 53, 55, 57, 70, 61, 63, 58, 19],
      [358, 268, 453, 271, 360, 142, 463, 145, 164, 173, 175, 339, 150, 167, 146, 163, 222, 353, 221, 257, 116, 97, 88, 85, 456, 100, 303, 83, 86, 171, 50, 43, 141],
      [360, 358, 271, 268, 269, 453, 173, 175, 339, 150, 167, 171, 142, 463, 146, 145, 164, 163, 153, 221, 222, 257, 187, 353, 116, 122, 100, 97, 73, 81, 88, 303, 85, 86, 83, 456, 51, 79, 464, 179, 184, 52, 56, 57, 70, 20, 61, 59],
      [358, 271, 269, 465, 140, 175, 221, 222, 257, 353, 122, 54, 70, 63]
    ] (by decide +kernel)

private theorem block467 {env : Nat → Bool}
    (prior : PrefixSat database env 467) : PrefixSat database env 475 :=
  Rup.checkBlock_sound prior
    [
      [271, 55, 173, 171, 170, 175, 15, 434, 217, 188, 465, 139, 32, 140, 73, 70, 57, 63, 52, 54, 185, 180],
      [358, 269, 173, 171, 170, 175, 15, 434, 215, 261, 128, 465, 139, 32, 179, 140, 467, 122, 257, 216, 187, 353, 184, 54, 52, 63, 57, 74],
      [358, 268, 465, 140, 173, 175, 339, 349, 79, 153, 81, 160, 100, 221, 116, 257],
      [358, 453, 268, 465, 139, 175, 173, 170, 30, 144, 140, 171, 40, 469, 15, 434, 215, 261, 46, 55, 468, 85, 88, 97, 116, 123, 257, 70, 216, 63, 353, 54],
      [358, 268, 173, 171, 170, 175, 15, 434, 215, 261, 117, 465, 139, 30, 144, 140, 40, 78, 469, 470, 83, 100, 101, 116, 123, 88, 257, 67, 85, 216, 353, 54, 63, 64, 70, 58, 55, 35],
      [358, 453, 268, 465, 140, 139, 173, 171, 170, 175, 15, 30, 32, 434, 144, 179, 215, 261, 117, 98, 89, 471, 86, 87, 88, 97, 101, 116, 123, 257, 216, 398, 187, 353, 78, 469, 184, 54, 83, 52, 63, 56, 70],
      [358, 157, 472, 465, 139, 173, 170, 175, 400, 41, 215, 149, 261, 151, 154, 160, 352, 144],
      [454, 362, 453, 268, 361, 267, 358, 465, 140, 175, 89, 92, 102, 98, 81, 117, 124, 261, 209, 215, 354, 353, 434, 440, 179, 54, 277, 63, 58, 70, 45, 56]
    ] (by decide +kernel)

private theorem block475 {env : Nat → Bool}
    (prior : PrefixSat database env 475) : PrefixSat database env 483 :=
  Rup.checkBlock_sound prior
    [
      [267, 175, 465, 354, 179, 209, 353, 140, 357, 277, 58],
      [362, 453, 267, 361, 454, 85, 88, 97, 129, 105, 474, 87, 465, 140, 139, 173, 175, 339, 156, 434, 440, 153, 24, 352, 84, 261, 209, 354, 353, 179, 54, 63, 74, 475, 124, 101, 83, 78, 53, 55, 57, 71, 365, 64],
      [453, 358, 268, 221, 465, 140, 175, 473, 474, 85, 87, 88, 97, 476, 215, 216, 261, 353, 117, 123, 54, 101, 67, 351, 63, 64, 78, 70, 59, 83, 55, 20],
      [268, 453, 85, 88, 97, 77, 465, 140, 139, 175, 117, 123, 98, 101, 67, 73, 89, 91, 81, 83, 62, 87, 79, 46, 351, 57, 19, 34, 60],
      [267, 358, 361, 454, 175, 465, 478, 261, 354, 179, 215, 440, 173, 339, 156, 153, 350, 124, 73, 434, 209, 353, 140, 79, 277, 53, 365, 57],
      [358, 362, 173, 175, 339, 85, 88, 105, 478, 261, 215, 156, 440, 153, 479, 81, 84, 102, 39, 91],
      [477, 480, 398, 469],
      [358, 472, 465, 140, 139, 173, 175, 339, 170, 221, 157, 477, 480, 481, 144, 10, 153, 154, 156, 149, 216, 44, 353]
    ] (by decide +kernel)

private theorem block483 {env : Nat → Bool}
    (prior : PrefixSat database env 483) : PrefixSat database env 491 :=
  Rup.checkBlock_sound prior
    [
      [268, 269, 453, 175, 465, 139, 140, 482, 257, 116, 122, 100, 97, 88, 90, 303, 85, 86, 83, 9, 46, 144, 55, 70, 372, 469, 473, 466],
      [483, 272, 192],
      [453, 360, 271, 483, 100, 97, 303, 83, 88, 86, 144, 164, 160, 145, 222, 139, 193, 190, 181, 342, 179, 176, 50],
      [269, 453, 268, 116, 100, 97, 303, 83, 88, 86, 122, 67, 62, 58, 60, 61, 20, 70, 55],
      [453, 268, 360, 271, 483, 486, 116, 485, 97, 90, 152, 167, 146, 153, 147, 38, 139, 141, 145, 49, 163, 183, 222, 190],
      [271, 483, 440, 27, 141, 146, 166, 222, 193, 190, 174, 342, 327, 176],
      [269, 453, 268, 360, 271, 483, 116, 485, 151, 487, 100, 97, 303, 83, 90, 122, 139, 145, 488, 147, 149, 150, 167, 163, 146, 222, 141, 193, 190, 181, 183, 342, 178, 52, 176, 54, 56, 63, 70],
      [268, 269, 453, 483, 271, 440, 217, 191, 116, 122, 100, 97, 73, 88, 303, 86, 83, 485, 486, 151, 489, 38, 35, 147, 149, 57, 150, 52, 183, 184, 190, 194, 179, 222, 50, 163, 176, 145, 171, 140, 43]
    ] (by decide +kernel)

private theorem block491 {env : Nat → Bool}
    (prior : PrefixSat database env 491) : PrefixSat database env 499 :=
  Rup.checkBlock_sound prior
    [
      [268, 453, 151, 117, 147, 149, 153, 32, 172, 43, 51, 86, 78, 88, 97, 101, 123, 83, 70, 52, 56],
      [358, 483, 453, 144, 440, 215, 261, 490, 257, 221, 216, 160, 193, 190, 174, 181, 183, 342, 178, 179, 176, 309, 163, 145, 139, 140, 54, 63, 491, 38, 41, 327, 58, 172, 153, 64, 148, 67, 43, 123, 86, 97, 88],
      [453, 358, 361, 97, 129, 181, 179, 178, 183, 492, 54, 325, 64, 261, 67, 71, 215, 124, 55, 56, 156, 101, 53, 153, 78, 148, 83, 52],
      [453, 267, 268, 181, 179, 183, 38, 486, 257, 58, 61, 41, 170, 492, 9, 10, 86, 88, 97, 493, 176, 193, 209, 216, 261, 156, 117, 123, 153, 101, 70, 148, 55, 56, 52, 53, 83, 78],
      [362, 453, 358, 183, 38, 486, 257, 494, 140, 142, 378, 181, 179, 58, 61, 492, 13, 393, 382, 152, 105, 97, 159, 376, 215, 101, 261, 123, 70, 55, 56, 53, 52, 78, 83],
      [358, 483, 38, 486, 257, 221, 183, 494, 140, 142, 160, 378, 495, 148, 150, 153, 159, 327, 216, 174, 193],
      [267, 483, 268, 453, 492, 38, 41, 58, 486, 170, 61, 257, 210, 191, 182, 496, 190, 194, 209, 216, 176, 261, 156, 347, 117, 142, 140, 352, 9, 153, 86, 88, 97, 101, 123, 81, 67, 70, 282, 64, 55, 83, 54, 78, 180, 53],
      [492, 88, 90, 86, 7]
    ] (by decide +kernel)

private theorem block499 {env : Nat → Bool}
    (prior : PrefixSat database env 499) : PrefixSat database env 507 :=
  Rup.checkBlock_sound prior
    [
      [453, 268, 358, 497, 498, 97, 116, 257, 221, 492, 9, 26, 140, 149, 142, 151, 160],
      [358, 268, 453, 483, 498, 97, 116, 257, 221, 492, 497, 147, 434, 215, 261, 117, 98, 123, 67, 216, 193, 190, 181, 183, 342, 178, 176, 499, 86, 91, 42, 153, 160, 142, 140, 54, 63, 64, 70, 58, 55, 35],
      [358, 483, 268, 453, 147, 434, 153, 215, 216, 261, 193, 190, 117, 183, 342, 98, 176, 91, 42],
      [139, 142, 162, 159, 143, 152, 141, 27],
      [267, 358, 483, 500, 139, 142, 209, 215, 193, 400, 159, 174, 176, 309],
      [483, 174, 176, 309],
      [267, 268, 453, 498, 97, 503, 261, 123, 73, 117, 101, 98, 500, 139, 142, 116, 257, 210, 197, 492, 162, 400, 434, 159, 143, 150, 152, 141, 148, 29, 504, 194, 181, 183, 179, 292, 61, 325, 70, 177, 55, 56, 172, 52, 426, 83],
      [483, 453, 268, 358, 492, 498, 97, 116, 257, 221, 500, 139, 142, 160, 151, 503, 261, 117, 123, 98, 101, 67, 73, 505, 216, 193, 190, 174, 181, 183, 342, 178, 179, 176, 504, 163, 143, 141, 54, 64, 59, 292, 153, 42, 327, 91, 149, 86, 48, 43, 172]
    ] (by decide +kernel)

private theorem block507 {env : Nat → Bool}
    (prior : PrefixSat database env 507) : PrefixSat database env 515 :=
  Rup.checkBlock_sound prior
    [
      [483, 453, 268, 358, 506, 85, 88, 97, 116, 257, 221, 216, 193, 190, 342, 504, 163, 143, 215, 261, 117, 98, 89, 87, 91, 176, 123, 73, 101, 183, 181, 42, 501, 153, 148, 26, 141, 325, 292],
      [358, 268, 453, 483, 506, 215, 261, 117, 98, 89, 87, 85, 88, 97, 116, 257, 221, 216, 193, 190, 342, 504, 163, 176, 181, 178, 101, 123, 145, 334, 140, 83, 54, 78, 351],
      [358, 483, 268, 453, 506, 85, 88, 97, 116, 257, 221, 215, 216, 261, 193, 190, 117, 123, 181, 342, 98, 101, 178, 179, 176, 89, 87, 508, 507, 160, 142, 139, 140, 50, 54, 83, 351, 78],
      [509, 440, 156, 139, 28, 24, 148, 83, 153, 78, 352, 351, 261, 54, 354, 178],
      [453, 483, 267, 268, 509, 434, 162, 506, 85, 88, 97, 116, 257, 510, 142, 159, 347, 152, 309, 181, 183, 174, 178, 179, 193, 317, 209, 117, 261],
      [361, 453, 267, 483, 509, 440, 156, 506, 85, 88, 97, 511, 124, 123, 98, 261, 91, 209, 193, 190, 174, 183, 309, 42, 159, 153, 142, 148, 139, 26],
      [454, 453, 268, 361, 267, 483, 509, 434, 89, 92, 98, 117, 124, 261, 67, 209, 190, 353, 183, 54, 49, 64, 58],
      [362, 268, 361, 267, 483, 509, 434, 506, 85, 88, 513, 87, 512, 102, 101, 91, 117, 124, 261, 67, 209, 190, 353, 183, 54, 49, 64, 58]
    ] (by decide +kernel)

private theorem block515 {env : Nat → Bool}
    (prior : PrefixSat database env 515) : PrefixSat database env 523 :=
  Rup.checkBlock_sound prior
    [
      [509, 162, 143, 434, 514, 140, 141, 142, 159, 150, 152, 148, 13],
      [453, 268, 267, 483, 509, 162, 143, 440, 506, 140, 141, 142, 159, 150, 148, 26, 87, 89, 98, 117, 261, 209, 193, 190, 504, 342],
      [483, 193, 190, 504, 342],
      [268, 267, 453, 506, 85, 88, 97, 517, 209, 261, 123, 67, 62, 117, 98, 91, 150, 148, 152, 516, 116, 257, 210, 197, 515, 177, 509, 440, 434, 31, 49, 172, 60, 48],
      [483, 267, 268, 453, 516, 506, 85, 88, 97, 116, 257, 210, 191, 150, 148, 517, 209, 261, 117, 98, 89, 87, 518, 183, 184, 194, 179, 504, 43, 171],
      [483, 267, 268, 453, 454, 509, 519, 159, 142, 139, 516, 515, 440, 434, 156, 506, 85, 88, 97, 116, 257, 210, 191, 190, 194, 209, 176, 261, 171, 117, 123, 98, 101, 73, 89, 87, 26, 24, 148, 83, 153, 78, 31, 184, 179, 53, 55, 57, 70, 365, 61],
      [267, 268, 453, 506, 85, 88, 97, 509, 434, 440, 515, 516, 519, 159, 142, 139, 520, 183, 342, 176, 193, 209, 261, 117, 123, 98, 101, 67, 89, 91, 62, 87, 49, 24, 58, 60, 83, 61, 78, 70, 34, 56],
      [521, 77]
    ] (by decide +kernel)

private theorem block523 {env : Nat → Bool}
    (prior : PrefixSat database env 523) : PrefixSat database env 531 :=
  Rup.checkBlock_sound prior
    [
      [453, 268, 522, 521, 117, 98, 88, 91, 97, 101, 116, 123, 81, 83, 257, 79, 216, 351, 156, 440, 153, 36],
      [453, 268, 8, 9, 90, 139, 97, 142, 116, 159, 257, 216],
      [271, 521, 268, 222, 144, 440, 160, 216, 153, 257, 344, 116],
      [525, 150, 523, 524, 85],
      [453, 268, 521, 117, 98, 89, 526, 86, 87, 88, 91, 97, 101, 116, 81, 257, 79, 216, 25, 156, 153],
      [453, 268, 521, 358, 117, 98, 89, 148, 179, 178, 86, 87, 88, 91, 97, 101, 116, 123, 81, 257, 79, 221, 25, 23, 157, 154, 153, 58, 149, 160, 277, 144],
      [521, 358, 160, 349, 153],
      [142, 144, 139, 9]
    ] (by decide +kernel)

private theorem block531 {env : Nat → Bool}
    (prior : PrefixSat database env 531) : PrefixSat database env 539 :=
  Rup.checkBlock_sound prior
    [
      [521, 358, 268, 453, 530, 349, 529, 153, 221, 257, 116, 97, 485, 90, 8],
      [453, 268, 522, 358, 148, 181, 179, 342, 117, 527, 193, 176, 528, 531, 85, 88, 97, 101, 116, 83, 257, 50, 221, 139, 529, 142],
      [267, 358, 454, 362, 522, 181, 179, 342, 183, 148, 150, 532, 261, 209, 215, 193, 156, 440, 159, 176, 153, 142, 42, 139, 92, 10, 85, 87, 91, 50, 102, 83],
      [358, 268, 453, 522, 521, 142, 144, 419, 139, 153, 28, 156, 86, 215, 88, 261, 97, 117, 123, 98, 101, 89, 91, 81, 83, 87, 79, 52, 372, 56, 70],
      [521, 358, 268, 453, 534, 349, 529, 153, 221, 257, 116, 97, 485, 88, 90, 85, 86, 8],
      [267, 533, 342, 183, 535, 176, 193, 209, 527, 261],
      [267, 268, 453, 521, 209, 261, 117, 98, 104, 536, 147, 533, 181, 179, 183, 379, 524, 152, 273, 344, 101, 123, 73, 70, 292, 61],
      [271, 181, 179, 533, 43, 342, 176, 193, 222, 536, 147, 178, 183, 537, 440, 217, 216, 197, 257, 177, 384, 172, 273, 44, 163, 139, 145]
    ] (by decide +kernel)

private theorem block539 {env : Nat → Bool}
    (prior : PrefixSat database env 539) : PrefixSat database env 547 :=
  Rup.checkBlock_sound prior
    [
      [267, 268, 453, 521, 342, 176, 193, 209, 261, 117, 98, 536, 147, 533, 183, 538, 85, 88, 91, 97, 101, 49, 123, 81, 67, 79, 62, 37, 60],
      [267, 268, 453, 522, 483, 521, 536, 147, 533, 342, 183, 176, 193, 209, 261, 117, 98, 89, 539, 86, 87, 88, 91, 97, 384, 101, 257, 373, 216, 440],
      [268, 453, 522, 97, 117, 123, 98, 101, 73, 83, 292, 52, 61, 56, 70],
      [267, 358, 521, 147, 541, 261, 209, 215, 517, 440, 159, 388, 142, 139],
      [454, 362, 453, 268, 361, 358, 540, 536, 147, 181, 179, 178, 183, 89, 92, 102, 98, 49, 81, 117, 124, 58, 261, 277, 215, 440],
      [267, 358, 209, 215, 517, 440, 159, 28, 142, 139],
      [268, 453, 521, 85, 87, 88, 97, 544, 261, 117, 123, 98, 101, 67, 91, 81, 62, 49, 79, 60, 37],
      [483, 269, 52, 334, 56, 257, 70, 122]
    ] (by decide +kernel)

private theorem block547 {env : Nat → Bool}
    (prior : PrefixSat database env 547) : PrefixSat database env 555 :=
  Rup.checkBlock_sound prior
    [
      [268, 522, 521, 183, 533, 536, 147, 540, 543, 545, 542, 88, 90, 273, 86, 8, 49, 544, 58, 261, 61, 117, 104, 546, 84, 83, 79, 100, 37, 123, 60, 67, 62],
      [358, 221, 440, 145, 216, 163, 517],
      [268, 358, 521, 547, 140, 183, 100, 101, 116, 90, 257, 221, 548, 388, 42, 141, 152, 143, 163],
      [269, 453, 128, 73, 74, 123, 372, 97, 90],
      [360, 271, 166, 167, 222, 517],
      [521, 79],
      [522, 83],
      [453, 97]
    ] (by decide +kernel)

private theorem block555 {env : Nat → Bool}
    (prior : PrefixSat database env 555) : PrefixSat database env 563 :=
  Rup.checkBlock_sound prior
    [
      [453, 98],
      [268, 116],
      [268, 117],
      [269, 122],
      [551, 146],
      [360, 161],
      [360, 164],
      [484, 185]
    ] (by decide +kernel)

private theorem block563 {env : Nat → Bool}
    (prior : PrefixSat database env 563) : PrefixSat database env 571 :=
  Rup.checkBlock_sound prior
    [
      [483, 190],
      [483, 191],
      [272, 195],
      [267, 209],
      [267, 210],
      [358, 215],
      [271, 217],
      [358, 221]
    ] (by decide +kernel)

private theorem block571 {env : Nat → Bool}
    (prior : PrefixSat database env 571) : PrefixSat database env 579 :=
  Rup.checkBlock_sound prior
    [
      [271, 222],
      [453, 483, 295],
      [483, 327],
      [483, 347],
      [521, 388],
      [81, 552, 553, 61, 63, 58, 59, 2],
      [147, 148, 53, 52, 179, 184],
      [90, 554, 123, 557, 101, 576, 70, 56, 55, 81, 552, 555, 91, 86, 553, 556, 257, 567, 564, 570, 140, 142, 548, 160, 151, 577, 150, 159, 163, 216, 572, 143, 563, 149, 141, 183, 378, 46]
    ] (by decide +kernel)

private theorem block579 {env : Nat → Bool}
    (prior : PrefixSat database env 579) : PrefixSat database env 587 :=
  Rup.checkBlock_sound prior
    [
      [90, 554, 556, 257, 567, 564, 557, 123, 101, 81, 553, 552, 576, 70, 55, 56, 578, 547, 563, 527, 216, 577, 440],
      [566, 568, 563, 517, 547, 159, 140, 142],
      [580, 261],
      [581, 557],
      [582, 104],
      [582, 555],
      [584, 89],
      [150, 570, 160, 159, 153, 216, 39, 193, 563, 176, 342]
    ] (by decide +kernel)

private theorem block587 {env : Nat → Bool}
    (prior : PrefixSat database env 587) : PrefixSat database env 595 :=
  Rup.checkBlock_sound prior
    [
      [581, 586, 142, 140, 547, 527, 563],
      [581, 579, 567, 564, 577, 587],
      [581, 579, 588, 257, 556, 554, 88, 86, 8, 140, 142, 150, 159, 569, 564, 182, 563, 194, 571, 160, 151, 153, 39, 176, 171, 51, 178, 180, 184, 53, 52, 149],
      [581, 579, 588, 257, 556, 554, 88, 86, 8, 140, 142, 560, 181, 183, 342, 179, 52, 53, 149, 151, 154, 160, 39, 571, 176, 193],
      [581, 579, 588, 257, 556, 554, 88, 86, 8, 140, 142, 590, 589, 147, 148, 577, 53, 52, 564, 565, 562, 569, 180, 502, 159, 44, 504, 170],
      [170, 171, 44, 40, 141],
      [440, 569, 564, 559, 147, 148, 52, 183, 184, 563, 194, 178, 179, 571, 216, 257, 556, 554, 88, 86, 592, 504, 176, 163, 50, 145, 139],
      [581, 150, 571, 527, 163, 140, 145]
    ] (by decide +kernel)

private theorem block595 {env : Nat → Bool}
    (prior : PrefixSat database env 595) : PrefixSat database env 603 :=
  Rup.checkBlock_sound prior
    [
      [440, 593, 594, 193, 563, 174, 183, 547, 52, 140, 145, 561, 151, 153, 342, 149, 176, 573],
      [581, 579, 372, 595, 591, 55, 70, 558, 123, 257, 554, 567, 587, 88, 564, 147, 148, 86, 52, 8, 183, 184, 140, 563, 194, 178, 142, 216, 574, 502, 176, 44, 170],
      [581, 579, 372, 596, 56, 70, 558, 257, 567, 564, 550, 57, 587, 147, 148, 53, 179, 181, 184, 563, 575, 216, 502],
      [581, 579, 372, 596, 56, 70, 558, 257, 597, 440, 548, 216, 140, 563, 547],
      [440, 548, 216, 140, 563, 547],
      [599, 181, 183, 342, 179, 53, 147, 434, 153, 216, 42, 193, 176],
      [581, 582, 372, 598, 553, 100, 101, 556, 123, 88, 257, 70, 86, 567, 570, 55, 564, 182, 599, 8, 140, 142, 160, 600, 563, 194, 574, 216, 176, 434, 502, 170, 53, 44, 180],
      [583, 582, 581, 579, 601, 552, 81, 101, 88, 86, 100, 556, 257, 599, 8, 140, 142, 84, 587, 148, 147, 567, 564, 563, 194, 574, 216, 176, 502, 170, 575, 44, 184, 178]
    ] (by decide +kernel)

private theorem block603 {env : Nat → Bool}
    (prior : PrefixSat database env 603) : PrefixSat database env 611 :=
  Rup.checkBlock_sound prior
    [
      [582, 583, 601, 552, 81, 84, 100, 101, 556, 88, 257, 86, 599, 587, 8, 147, 148, 140, 142, 602, 183, 342, 549, 378, 176, 502, 193, 216],
      [581, 579, 603],
      [604, 85],
      [604, 585, 87],
      [605, 88],
      [605, 584, 91],
      [607, 554],
      [607, 582, 101]
    ] (by decide +kernel)

private theorem block611 {env : Nat → Bool}
    (prior : PrefixSat database env 611) : PrefixSat database env 619 :=
  Rup.checkBlock_sound prior
    [
      [609, 556],
      [609, 581, 123],
      [610, 81],
      [610, 553],
      [610, 576],
      [611, 257],
      [613, 552],
      [615, 612, 70]
    ] (by decide +kernel)

private theorem block619 {env : Nat → Bool}
    (prior : PrefixSat database env 619) : PrefixSat database env 627 :=
  Rup.checkBlock_sound prior
    [
      [616, 567],
      [616, 599],
      [618, 55],
      [619, 564],
      [620, 608, 616, 614, 587],
      [622, 182],
      [623, 147],
      [623, 148]
    ] (by decide +kernel)

private theorem block627 {env : Nat → Bool}
    (prior : PrefixSat database env 627) : PrefixSat database env 635 :=
  Rup.checkBlock_sound prior
    [
      [625, 617, 621, 620, 53],
      [627, 179],
      [627, 624, 180],
      [628, 181],
      [628, 622, 184],
      [630, 563],
      [630, 619, 194],
      [632, 616, 216]
    ] (by decide +kernel)

private theorem block635 {env : Nat → Bool}
    (prior : PrefixSat database env 635) : PrefixSat database env 643 :=
  Rup.checkBlock_sound prior
    [
      [633, 634, 606, 614, 621, 504, 176, 159, 46, 142, 139],
      [635, 171],
      [636, 625, 629, 631, 33],
      [636, 626, 606, 617, 40],
      [637, 152],
      [638, 140],
      [639, 634, 159],
      [640, 641, 142]
    ] (by decide +kernel)

private theorem blocks267 {env : Nat → Bool}
    (prior : PrefixSat database env 267) : PrefixSat database env 523 :=
  block515 (block507 (block499 (block491 (block483 (block475 (block467 (block459 (block451 (block443 (block435 (block427 (block419 (block411 (block403 (block395 (block387 (block379 (block371 (block363 (block355 (block347 (block339 (block331 (block323 (block315 (block307 (block299 (block291 (block283 (block275 (block267 (prior))))))))))))))))))))))))))))))))

private theorem blocks523 {env : Nat → Bool}
    (prior : PrefixSat database env 523) : PrefixSat database env 643 :=
  block635 (block627 (block619 (block611 (block603 (block595 (block587 (block579 (block571 (block563 (block555 (block547 (block539 (block531 (block523 (prior)))))))))))))))

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 267)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 642) (by decide +kernel)
  intro env sat
  have pref := input_count cnf h matching env sat
  have pref1 := blocks267 pref
  have pref2 := blocks523 pref1
  exact pref2

end Erdos142Kernel.R23Certificate

#print axioms Erdos142Kernel.R23Certificate.unsat

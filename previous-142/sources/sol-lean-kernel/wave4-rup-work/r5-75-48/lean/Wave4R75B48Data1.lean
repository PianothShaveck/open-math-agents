module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48Data1

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  bif i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  bif i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  bif i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  bif i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  bif i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  bif i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  bif i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  bif i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  bif i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 8 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  bif i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  bif i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  bif i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  bif i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  bif i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  bif i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  bif i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  bif i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  bif i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  bif i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  bif i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  bif i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  bif i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  bif i == 31 then [(31, false), (32, false), (33, false), (34, false), (35, false)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 24 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 32 then [(32, false), (33, false), (34, false), (35, false), (36, false)] else
  bif i == 33 then [(33, false), (34, false), (35, false), (36, false), (37, false)] else
  bif i == 34 then [(34, false), (35, false), (36, false), (37, false), (38, false)] else
  bif i == 35 then [(35, false), (36, false), (37, false), (38, false), (39, false)] else
  bif i == 36 then [(36, false), (37, false), (38, false), (39, false), (40, false)] else
  bif i == 37 then [(37, false), (38, false), (39, false), (40, false), (41, false)] else
  bif i == 38 then [(38, false), (39, false), (40, false), (41, false), (42, false)] else
  bif i == 39 then [(39, false), (40, false), (41, false), (42, false), (43, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 40 then [(40, false), (41, false), (42, false), (43, false), (44, false)] else
  bif i == 41 then [(41, false), (42, false), (43, false), (44, false), (45, false)] else
  bif i == 42 then [(42, false), (43, false), (44, false), (45, false), (46, false)] else
  bif i == 43 then [(43, false), (44, false), (45, false), (46, false), (47, false)] else
  bif i == 44 then [(44, false), (45, false), (46, false), (47, false), (48, false)] else
  bif i == 45 then [(45, false), (46, false), (47, false), (48, false), (49, false)] else
  bif i == 46 then [(46, false), (47, false), (48, false), (49, false), (50, false)] else
  bif i == 47 then [(47, false), (48, false), (49, false), (50, false), (51, false)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 48 then [(48, false), (49, false), (50, false), (51, false), (52, false)] else
  bif i == 49 then [(49, false), (50, false), (51, false), (52, false), (53, false)] else
  bif i == 50 then [(50, false), (51, false), (52, false), (53, false), (54, false)] else
  bif i == 51 then [(51, false), (52, false), (53, false), (54, false), (55, false)] else
  bif i == 52 then [(52, false), (53, false), (54, false), (55, false), (56, false)] else
  bif i == 53 then [(53, false), (54, false), (55, false), (56, false), (57, false)] else
  bif i == 54 then [(54, false), (55, false), (56, false), (57, false), (58, false)] else
  bif i == 55 then [(55, false), (56, false), (57, false), (58, false), (59, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 56 then [(56, false), (57, false), (58, false), (59, false), (60, false)] else
  bif i == 57 then [(57, false), (58, false), (59, false), (60, false), (61, false)] else
  bif i == 58 then [(58, false), (59, false), (60, false), (61, false), (62, false)] else
  bif i == 59 then [(59, false), (60, false), (61, false), (62, false), (63, false)] else
  bif i == 60 then [(60, false), (61, false), (62, false), (63, false), (64, false)] else
  bif i == 61 then [(61, false), (62, false), (63, false), (64, false), (65, false)] else
  bif i == 62 then [(62, false), (63, false), (64, false), (65, false), (66, false)] else
  bif i == 63 then [(63, false), (64, false), (65, false), (66, false), (67, false)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 48 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 32 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 64 then [(64, false), (65, false), (66, false), (67, false), (68, false)] else
  bif i == 65 then [(65, false), (66, false), (67, false), (68, false), (69, false)] else
  bif i == 66 then [(66, false), (67, false), (68, false), (69, false), (70, false)] else
  bif i == 67 then [(67, false), (68, false), (69, false), (70, false), (71, false)] else
  bif i == 68 then [(68, false), (69, false), (70, false), (71, false), (72, false)] else
  bif i == 69 then [(69, false), (70, false), (71, false), (72, false), (73, false)] else
  bif i == 70 then [(70, false), (71, false), (72, false), (73, false), (74, false)] else
  bif i == 71 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 72 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  bif i == 73 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  bif i == 74 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  bif i == 75 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  bif i == 76 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  bif i == 77 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  bif i == 78 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  bif i == 79 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 80 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  bif i == 81 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  bif i == 82 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  bif i == 83 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  bif i == 84 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  bif i == 85 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  bif i == 86 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  bif i == 87 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 88 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  bif i == 89 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  bif i == 90 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  bif i == 91 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  bif i == 92 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  bif i == 93 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  bif i == 94 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  bif i == 95 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 80 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 96 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  bif i == 97 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  bif i == 98 then [(27, false), (29, false), (31, false), (33, false), (35, false)] else
  bif i == 99 then [(28, false), (30, false), (32, false), (34, false), (36, false)] else
  bif i == 100 then [(29, false), (31, false), (33, false), (35, false), (37, false)] else
  bif i == 101 then [(30, false), (32, false), (34, false), (36, false), (38, false)] else
  bif i == 102 then [(31, false), (33, false), (35, false), (37, false), (39, false)] else
  bif i == 103 then [(32, false), (34, false), (36, false), (38, false), (40, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 104 then [(33, false), (35, false), (37, false), (39, false), (41, false)] else
  bif i == 105 then [(34, false), (36, false), (38, false), (40, false), (42, false)] else
  bif i == 106 then [(35, false), (37, false), (39, false), (41, false), (43, false)] else
  bif i == 107 then [(36, false), (38, false), (40, false), (42, false), (44, false)] else
  bif i == 108 then [(37, false), (39, false), (41, false), (43, false), (45, false)] else
  bif i == 109 then [(38, false), (40, false), (42, false), (44, false), (46, false)] else
  bif i == 110 then [(39, false), (41, false), (43, false), (45, false), (47, false)] else
  bif i == 111 then [(40, false), (42, false), (44, false), (46, false), (48, false)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 104 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 112 then [(41, false), (43, false), (45, false), (47, false), (49, false)] else
  bif i == 113 then [(42, false), (44, false), (46, false), (48, false), (50, false)] else
  bif i == 114 then [(43, false), (45, false), (47, false), (49, false), (51, false)] else
  bif i == 115 then [(44, false), (46, false), (48, false), (50, false), (52, false)] else
  bif i == 116 then [(45, false), (47, false), (49, false), (51, false), (53, false)] else
  bif i == 117 then [(46, false), (48, false), (50, false), (52, false), (54, false)] else
  bif i == 118 then [(47, false), (49, false), (51, false), (53, false), (55, false)] else
  bif i == 119 then [(48, false), (50, false), (52, false), (54, false), (56, false)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 120 then [(49, false), (51, false), (53, false), (55, false), (57, false)] else
  bif i == 121 then [(50, false), (52, false), (54, false), (56, false), (58, false)] else
  bif i == 122 then [(51, false), (53, false), (55, false), (57, false), (59, false)] else
  bif i == 123 then [(52, false), (54, false), (56, false), (58, false), (60, false)] else
  bif i == 124 then [(53, false), (55, false), (57, false), (59, false), (61, false)] else
  bif i == 125 then [(54, false), (56, false), (58, false), (60, false), (62, false)] else
  bif i == 126 then [(55, false), (57, false), (59, false), (61, false), (63, false)] else
  bif i == 127 then [(56, false), (58, false), (60, false), (62, false), (64, false)] else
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
  bif i == 128 then [(57, false), (59, false), (61, false), (63, false), (65, false)] else
  bif i == 129 then [(58, false), (60, false), (62, false), (64, false), (66, false)] else
  bif i == 130 then [(59, false), (61, false), (63, false), (65, false), (67, false)] else
  bif i == 131 then [(60, false), (62, false), (64, false), (66, false), (68, false)] else
  bif i == 132 then [(61, false), (63, false), (65, false), (67, false), (69, false)] else
  bif i == 133 then [(62, false), (64, false), (66, false), (68, false), (70, false)] else
  bif i == 134 then [(63, false), (65, false), (67, false), (69, false), (71, false)] else
  bif i == 135 then [(64, false), (66, false), (68, false), (70, false), (72, false)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 136 then [(65, false), (67, false), (69, false), (71, false), (73, false)] else
  bif i == 137 then [(66, false), (68, false), (70, false), (72, false), (74, false)] else
  bif i == 138 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  bif i == 139 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  bif i == 140 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  bif i == 141 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  bif i == 142 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  bif i == 143 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 144 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  bif i == 145 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  bif i == 146 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  bif i == 147 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  bif i == 148 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  bif i == 149 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  bif i == 150 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  bif i == 151 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 152 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  bif i == 153 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  bif i == 154 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  bif i == 155 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  bif i == 156 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  bif i == 157 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  bif i == 158 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  bif i == 159 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 152 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 144 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 160 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  bif i == 161 then [(23, false), (26, false), (29, false), (32, false), (35, false)] else
  bif i == 162 then [(24, false), (27, false), (30, false), (33, false), (36, false)] else
  bif i == 163 then [(25, false), (28, false), (31, false), (34, false), (37, false)] else
  bif i == 164 then [(26, false), (29, false), (32, false), (35, false), (38, false)] else
  bif i == 165 then [(27, false), (30, false), (33, false), (36, false), (39, false)] else
  bif i == 166 then [(28, false), (31, false), (34, false), (37, false), (40, false)] else
  bif i == 167 then [(29, false), (32, false), (35, false), (38, false), (41, false)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 168 then [(30, false), (33, false), (36, false), (39, false), (42, false)] else
  bif i == 169 then [(31, false), (34, false), (37, false), (40, false), (43, false)] else
  bif i == 170 then [(32, false), (35, false), (38, false), (41, false), (44, false)] else
  bif i == 171 then [(33, false), (36, false), (39, false), (42, false), (45, false)] else
  bif i == 172 then [(34, false), (37, false), (40, false), (43, false), (46, false)] else
  bif i == 173 then [(35, false), (38, false), (41, false), (44, false), (47, false)] else
  bif i == 174 then [(36, false), (39, false), (42, false), (45, false), (48, false)] else
  bif i == 175 then [(37, false), (40, false), (43, false), (46, false), (49, false)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 176 then [(38, false), (41, false), (44, false), (47, false), (50, false)] else
  bif i == 177 then [(39, false), (42, false), (45, false), (48, false), (51, false)] else
  bif i == 178 then [(40, false), (43, false), (46, false), (49, false), (52, false)] else
  bif i == 179 then [(41, false), (44, false), (47, false), (50, false), (53, false)] else
  bif i == 180 then [(42, false), (45, false), (48, false), (51, false), (54, false)] else
  bif i == 181 then [(43, false), (46, false), (49, false), (52, false), (55, false)] else
  bif i == 182 then [(44, false), (47, false), (50, false), (53, false), (56, false)] else
  bif i == 183 then [(45, false), (48, false), (51, false), (54, false), (57, false)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 184 then [(46, false), (49, false), (52, false), (55, false), (58, false)] else
  bif i == 185 then [(47, false), (50, false), (53, false), (56, false), (59, false)] else
  bif i == 186 then [(48, false), (51, false), (54, false), (57, false), (60, false)] else
  bif i == 187 then [(49, false), (52, false), (55, false), (58, false), (61, false)] else
  bif i == 188 then [(50, false), (53, false), (56, false), (59, false), (62, false)] else
  bif i == 189 then [(51, false), (54, false), (57, false), (60, false), (63, false)] else
  bif i == 190 then [(52, false), (55, false), (58, false), (61, false), (64, false)] else
  bif i == 191 then [(53, false), (56, false), (59, false), (62, false), (65, false)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 192 then [(54, false), (57, false), (60, false), (63, false), (66, false)] else
  bif i == 193 then [(55, false), (58, false), (61, false), (64, false), (67, false)] else
  bif i == 194 then [(56, false), (59, false), (62, false), (65, false), (68, false)] else
  bif i == 195 then [(57, false), (60, false), (63, false), (66, false), (69, false)] else
  bif i == 196 then [(58, false), (61, false), (64, false), (67, false), (70, false)] else
  bif i == 197 then [(59, false), (62, false), (65, false), (68, false), (71, false)] else
  bif i == 198 then [(60, false), (63, false), (66, false), (69, false), (72, false)] else
  bif i == 199 then [(61, false), (64, false), (67, false), (70, false), (73, false)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 200 then [(62, false), (65, false), (68, false), (71, false), (74, false)] else
  bif i == 201 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  bif i == 202 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  bif i == 203 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  bif i == 204 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  bif i == 205 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  bif i == 206 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  bif i == 207 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 208 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  bif i == 209 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  bif i == 210 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  bif i == 211 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  bif i == 212 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  bif i == 213 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  bif i == 214 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  bif i == 215 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 216 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  bif i == 217 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  bif i == 218 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  bif i == 219 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  bif i == 220 then [(19, false), (23, false), (27, false), (31, false), (35, false)] else
  bif i == 221 then [(20, false), (24, false), (28, false), (32, false), (36, false)] else
  bif i == 222 then [(21, false), (25, false), (29, false), (33, false), (37, false)] else
  bif i == 223 then [(22, false), (26, false), (30, false), (34, false), (38, false)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 216 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 208 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 224 then [(23, false), (27, false), (31, false), (35, false), (39, false)] else
  bif i == 225 then [(24, false), (28, false), (32, false), (36, false), (40, false)] else
  bif i == 226 then [(25, false), (29, false), (33, false), (37, false), (41, false)] else
  bif i == 227 then [(26, false), (30, false), (34, false), (38, false), (42, false)] else
  bif i == 228 then [(27, false), (31, false), (35, false), (39, false), (43, false)] else
  bif i == 229 then [(28, false), (32, false), (36, false), (40, false), (44, false)] else
  bif i == 230 then [(29, false), (33, false), (37, false), (41, false), (45, false)] else
  bif i == 231 then [(30, false), (34, false), (38, false), (42, false), (46, false)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 232 then [(31, false), (35, false), (39, false), (43, false), (47, false)] else
  bif i == 233 then [(32, false), (36, false), (40, false), (44, false), (48, false)] else
  bif i == 234 then [(33, false), (37, false), (41, false), (45, false), (49, false)] else
  bif i == 235 then [(34, false), (38, false), (42, false), (46, false), (50, false)] else
  bif i == 236 then [(35, false), (39, false), (43, false), (47, false), (51, false)] else
  bif i == 237 then [(36, false), (40, false), (44, false), (48, false), (52, false)] else
  bif i == 238 then [(37, false), (41, false), (45, false), (49, false), (53, false)] else
  bif i == 239 then [(38, false), (42, false), (46, false), (50, false), (54, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 240 then [(39, false), (43, false), (47, false), (51, false), (55, false)] else
  bif i == 241 then [(40, false), (44, false), (48, false), (52, false), (56, false)] else
  bif i == 242 then [(41, false), (45, false), (49, false), (53, false), (57, false)] else
  bif i == 243 then [(42, false), (46, false), (50, false), (54, false), (58, false)] else
  bif i == 244 then [(43, false), (47, false), (51, false), (55, false), (59, false)] else
  bif i == 245 then [(44, false), (48, false), (52, false), (56, false), (60, false)] else
  bif i == 246 then [(45, false), (49, false), (53, false), (57, false), (61, false)] else
  bif i == 247 then [(46, false), (50, false), (54, false), (58, false), (62, false)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 248 then [(47, false), (51, false), (55, false), (59, false), (63, false)] else
  bif i == 249 then [(48, false), (52, false), (56, false), (60, false), (64, false)] else
  bif i == 250 then [(49, false), (53, false), (57, false), (61, false), (65, false)] else
  bif i == 251 then [(50, false), (54, false), (58, false), (62, false), (66, false)] else
  bif i == 252 then [(51, false), (55, false), (59, false), (63, false), (67, false)] else
  bif i == 253 then [(52, false), (56, false), (60, false), (64, false), (68, false)] else
  bif i == 254 then [(53, false), (57, false), (61, false), (65, false), (69, false)] else
  bif i == 255 then [(54, false), (58, false), (62, false), (66, false), (70, false)] else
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
  bif i == 256 then [(55, false), (59, false), (63, false), (67, false), (71, false)] else
  bif i == 257 then [(56, false), (60, false), (64, false), (68, false), (72, false)] else
  bif i == 258 then [(57, false), (61, false), (65, false), (69, false), (73, false)] else
  bif i == 259 then [(58, false), (62, false), (66, false), (70, false), (74, false)] else
  bif i == 260 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  bif i == 261 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  bif i == 262 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  bif i == 263 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 264 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  bif i == 265 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  bif i == 266 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  bif i == 267 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  bif i == 268 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  bif i == 269 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  bif i == 270 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  bif i == 271 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 272 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  bif i == 273 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  bif i == 274 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  bif i == 275 then [(15, false), (20, false), (25, false), (30, false), (35, false)] else
  bif i == 276 then [(16, false), (21, false), (26, false), (31, false), (36, false)] else
  bif i == 277 then [(17, false), (22, false), (27, false), (32, false), (37, false)] else
  bif i == 278 then [(18, false), (23, false), (28, false), (33, false), (38, false)] else
  bif i == 279 then [(19, false), (24, false), (29, false), (34, false), (39, false)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 280 then [(20, false), (25, false), (30, false), (35, false), (40, false)] else
  bif i == 281 then [(21, false), (26, false), (31, false), (36, false), (41, false)] else
  bif i == 282 then [(22, false), (27, false), (32, false), (37, false), (42, false)] else
  bif i == 283 then [(23, false), (28, false), (33, false), (38, false), (43, false)] else
  bif i == 284 then [(24, false), (29, false), (34, false), (39, false), (44, false)] else
  bif i == 285 then [(25, false), (30, false), (35, false), (40, false), (45, false)] else
  bif i == 286 then [(26, false), (31, false), (36, false), (41, false), (46, false)] else
  bif i == 287 then [(27, false), (32, false), (37, false), (42, false), (47, false)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 272 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 288 then [(28, false), (33, false), (38, false), (43, false), (48, false)] else
  bif i == 289 then [(29, false), (34, false), (39, false), (44, false), (49, false)] else
  bif i == 290 then [(30, false), (35, false), (40, false), (45, false), (50, false)] else
  bif i == 291 then [(31, false), (36, false), (41, false), (46, false), (51, false)] else
  bif i == 292 then [(32, false), (37, false), (42, false), (47, false), (52, false)] else
  bif i == 293 then [(33, false), (38, false), (43, false), (48, false), (53, false)] else
  bif i == 294 then [(34, false), (39, false), (44, false), (49, false), (54, false)] else
  bif i == 295 then [(35, false), (40, false), (45, false), (50, false), (55, false)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 296 then [(36, false), (41, false), (46, false), (51, false), (56, false)] else
  bif i == 297 then [(37, false), (42, false), (47, false), (52, false), (57, false)] else
  bif i == 298 then [(38, false), (43, false), (48, false), (53, false), (58, false)] else
  bif i == 299 then [(39, false), (44, false), (49, false), (54, false), (59, false)] else
  bif i == 300 then [(40, false), (45, false), (50, false), (55, false), (60, false)] else
  bif i == 301 then [(41, false), (46, false), (51, false), (56, false), (61, false)] else
  bif i == 302 then [(42, false), (47, false), (52, false), (57, false), (62, false)] else
  bif i == 303 then [(43, false), (48, false), (53, false), (58, false), (63, false)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 304 then [(44, false), (49, false), (54, false), (59, false), (64, false)] else
  bif i == 305 then [(45, false), (50, false), (55, false), (60, false), (65, false)] else
  bif i == 306 then [(46, false), (51, false), (56, false), (61, false), (66, false)] else
  bif i == 307 then [(47, false), (52, false), (57, false), (62, false), (67, false)] else
  bif i == 308 then [(48, false), (53, false), (58, false), (63, false), (68, false)] else
  bif i == 309 then [(49, false), (54, false), (59, false), (64, false), (69, false)] else
  bif i == 310 then [(50, false), (55, false), (60, false), (65, false), (70, false)] else
  bif i == 311 then [(51, false), (56, false), (61, false), (66, false), (71, false)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 312 then [(52, false), (57, false), (62, false), (67, false), (72, false)] else
  bif i == 313 then [(53, false), (58, false), (63, false), (68, false), (73, false)] else
  bif i == 314 then [(54, false), (59, false), (64, false), (69, false), (74, false)] else
  bif i == 315 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  bif i == 316 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  bif i == 317 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  bif i == 318 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  bif i == 319 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 304 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 288 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 320 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  bif i == 321 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  bif i == 322 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  bif i == 323 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  bif i == 324 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  bif i == 325 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  bif i == 326 then [(11, false), (17, false), (23, false), (29, false), (35, false)] else
  bif i == 327 then [(12, false), (18, false), (24, false), (30, false), (36, false)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 328 then [(13, false), (19, false), (25, false), (31, false), (37, false)] else
  bif i == 329 then [(14, false), (20, false), (26, false), (32, false), (38, false)] else
  bif i == 330 then [(15, false), (21, false), (27, false), (33, false), (39, false)] else
  bif i == 331 then [(16, false), (22, false), (28, false), (34, false), (40, false)] else
  bif i == 332 then [(17, false), (23, false), (29, false), (35, false), (41, false)] else
  bif i == 333 then [(18, false), (24, false), (30, false), (36, false), (42, false)] else
  bif i == 334 then [(19, false), (25, false), (31, false), (37, false), (43, false)] else
  bif i == 335 then [(20, false), (26, false), (32, false), (38, false), (44, false)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 328 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 336 then [(21, false), (27, false), (33, false), (39, false), (45, false)] else
  bif i == 337 then [(22, false), (28, false), (34, false), (40, false), (46, false)] else
  bif i == 338 then [(23, false), (29, false), (35, false), (41, false), (47, false)] else
  bif i == 339 then [(24, false), (30, false), (36, false), (42, false), (48, false)] else
  bif i == 340 then [(25, false), (31, false), (37, false), (43, false), (49, false)] else
  bif i == 341 then [(26, false), (32, false), (38, false), (44, false), (50, false)] else
  bif i == 342 then [(27, false), (33, false), (39, false), (45, false), (51, false)] else
  bif i == 343 then [(28, false), (34, false), (40, false), (46, false), (52, false)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 344 then [(29, false), (35, false), (41, false), (47, false), (53, false)] else
  bif i == 345 then [(30, false), (36, false), (42, false), (48, false), (54, false)] else
  bif i == 346 then [(31, false), (37, false), (43, false), (49, false), (55, false)] else
  bif i == 347 then [(32, false), (38, false), (44, false), (50, false), (56, false)] else
  bif i == 348 then [(33, false), (39, false), (45, false), (51, false), (57, false)] else
  bif i == 349 then [(34, false), (40, false), (46, false), (52, false), (58, false)] else
  bif i == 350 then [(35, false), (41, false), (47, false), (53, false), (59, false)] else
  bif i == 351 then [(36, false), (42, false), (48, false), (54, false), (60, false)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 344 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 352 then [(37, false), (43, false), (49, false), (55, false), (61, false)] else
  bif i == 353 then [(38, false), (44, false), (50, false), (56, false), (62, false)] else
  bif i == 354 then [(39, false), (45, false), (51, false), (57, false), (63, false)] else
  bif i == 355 then [(40, false), (46, false), (52, false), (58, false), (64, false)] else
  bif i == 356 then [(41, false), (47, false), (53, false), (59, false), (65, false)] else
  bif i == 357 then [(42, false), (48, false), (54, false), (60, false), (66, false)] else
  bif i == 358 then [(43, false), (49, false), (55, false), (61, false), (67, false)] else
  bif i == 359 then [(44, false), (50, false), (56, false), (62, false), (68, false)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 360 then [(45, false), (51, false), (57, false), (63, false), (69, false)] else
  bif i == 361 then [(46, false), (52, false), (58, false), (64, false), (70, false)] else
  bif i == 362 then [(47, false), (53, false), (59, false), (65, false), (71, false)] else
  bif i == 363 then [(48, false), (54, false), (60, false), (66, false), (72, false)] else
  bif i == 364 then [(49, false), (55, false), (61, false), (67, false), (73, false)] else
  bif i == 365 then [(50, false), (56, false), (62, false), (68, false), (74, false)] else
  bif i == 366 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  bif i == 367 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 360 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 368 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  bif i == 369 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  bif i == 370 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  bif i == 371 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  bif i == 372 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  bif i == 373 then [(7, false), (14, false), (21, false), (28, false), (35, false)] else
  bif i == 374 then [(8, false), (15, false), (22, false), (29, false), (36, false)] else
  bif i == 375 then [(9, false), (16, false), (23, false), (30, false), (37, false)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 376 then [(10, false), (17, false), (24, false), (31, false), (38, false)] else
  bif i == 377 then [(11, false), (18, false), (25, false), (32, false), (39, false)] else
  bif i == 378 then [(12, false), (19, false), (26, false), (33, false), (40, false)] else
  bif i == 379 then [(13, false), (20, false), (27, false), (34, false), (41, false)] else
  bif i == 380 then [(14, false), (21, false), (28, false), (35, false), (42, false)] else
  bif i == 381 then [(15, false), (22, false), (29, false), (36, false), (43, false)] else
  bif i == 382 then [(16, false), (23, false), (30, false), (37, false), (44, false)] else
  bif i == 383 then [(17, false), (24, false), (31, false), (38, false), (45, false)] else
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
  bif i == 384 then [(18, false), (25, false), (32, false), (39, false), (46, false)] else
  bif i == 385 then [(19, false), (26, false), (33, false), (40, false), (47, false)] else
  bif i == 386 then [(20, false), (27, false), (34, false), (41, false), (48, false)] else
  bif i == 387 then [(21, false), (28, false), (35, false), (42, false), (49, false)] else
  bif i == 388 then [(22, false), (29, false), (36, false), (43, false), (50, false)] else
  bif i == 389 then [(23, false), (30, false), (37, false), (44, false), (51, false)] else
  bif i == 390 then [(24, false), (31, false), (38, false), (45, false), (52, false)] else
  bif i == 391 then [(25, false), (32, false), (39, false), (46, false), (53, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 392 then [(26, false), (33, false), (40, false), (47, false), (54, false)] else
  bif i == 393 then [(27, false), (34, false), (41, false), (48, false), (55, false)] else
  bif i == 394 then [(28, false), (35, false), (42, false), (49, false), (56, false)] else
  bif i == 395 then [(29, false), (36, false), (43, false), (50, false), (57, false)] else
  bif i == 396 then [(30, false), (37, false), (44, false), (51, false), (58, false)] else
  bif i == 397 then [(31, false), (38, false), (45, false), (52, false), (59, false)] else
  bif i == 398 then [(32, false), (39, false), (46, false), (53, false), (60, false)] else
  bif i == 399 then [(33, false), (40, false), (47, false), (54, false), (61, false)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 400 then [(34, false), (41, false), (48, false), (55, false), (62, false)] else
  bif i == 401 then [(35, false), (42, false), (49, false), (56, false), (63, false)] else
  bif i == 402 then [(36, false), (43, false), (50, false), (57, false), (64, false)] else
  bif i == 403 then [(37, false), (44, false), (51, false), (58, false), (65, false)] else
  bif i == 404 then [(38, false), (45, false), (52, false), (59, false), (66, false)] else
  bif i == 405 then [(39, false), (46, false), (53, false), (60, false), (67, false)] else
  bif i == 406 then [(40, false), (47, false), (54, false), (61, false), (68, false)] else
  bif i == 407 then [(41, false), (48, false), (55, false), (62, false), (69, false)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 408 then [(42, false), (49, false), (56, false), (63, false), (70, false)] else
  bif i == 409 then [(43, false), (50, false), (57, false), (64, false), (71, false)] else
  bif i == 410 then [(44, false), (51, false), (58, false), (65, false), (72, false)] else
  bif i == 411 then [(45, false), (52, false), (59, false), (66, false), (73, false)] else
  bif i == 412 then [(46, false), (53, false), (60, false), (67, false), (74, false)] else
  bif i == 413 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  bif i == 414 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  bif i == 415 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 400 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 416 then [(3, false), (11, false), (19, false), (27, false), (35, false)] else
  bif i == 417 then [(4, false), (12, false), (20, false), (28, false), (36, false)] else
  bif i == 418 then [(5, false), (13, false), (21, false), (29, false), (37, false)] else
  bif i == 419 then [(6, false), (14, false), (22, false), (30, false), (38, false)] else
  bif i == 420 then [(7, false), (15, false), (23, false), (31, false), (39, false)] else
  bif i == 421 then [(8, false), (16, false), (24, false), (32, false), (40, false)] else
  bif i == 422 then [(9, false), (17, false), (25, false), (33, false), (41, false)] else
  bif i == 423 then [(10, false), (18, false), (26, false), (34, false), (42, false)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 424 then [(11, false), (19, false), (27, false), (35, false), (43, false)] else
  bif i == 425 then [(12, false), (20, false), (28, false), (36, false), (44, false)] else
  bif i == 426 then [(13, false), (21, false), (29, false), (37, false), (45, false)] else
  bif i == 427 then [(14, false), (22, false), (30, false), (38, false), (46, false)] else
  bif i == 428 then [(15, false), (23, false), (31, false), (39, false), (47, false)] else
  bif i == 429 then [(16, false), (24, false), (32, false), (40, false), (48, false)] else
  bif i == 430 then [(17, false), (25, false), (33, false), (41, false), (49, false)] else
  bif i == 431 then [(18, false), (26, false), (34, false), (42, false), (50, false)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 424 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 432 then [(19, false), (27, false), (35, false), (43, false), (51, false)] else
  bif i == 433 then [(20, false), (28, false), (36, false), (44, false), (52, false)] else
  bif i == 434 then [(21, false), (29, false), (37, false), (45, false), (53, false)] else
  bif i == 435 then [(22, false), (30, false), (38, false), (46, false), (54, false)] else
  bif i == 436 then [(23, false), (31, false), (39, false), (47, false), (55, false)] else
  bif i == 437 then [(24, false), (32, false), (40, false), (48, false), (56, false)] else
  bif i == 438 then [(25, false), (33, false), (41, false), (49, false), (57, false)] else
  bif i == 439 then [(26, false), (34, false), (42, false), (50, false), (58, false)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 440 then [(27, false), (35, false), (43, false), (51, false), (59, false)] else
  bif i == 441 then [(28, false), (36, false), (44, false), (52, false), (60, false)] else
  bif i == 442 then [(29, false), (37, false), (45, false), (53, false), (61, false)] else
  bif i == 443 then [(30, false), (38, false), (46, false), (54, false), (62, false)] else
  bif i == 444 then [(31, false), (39, false), (47, false), (55, false), (63, false)] else
  bif i == 445 then [(32, false), (40, false), (48, false), (56, false), (64, false)] else
  bif i == 446 then [(33, false), (41, false), (49, false), (57, false), (65, false)] else
  bif i == 447 then [(34, false), (42, false), (50, false), (58, false), (66, false)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 440 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 416 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 448 then [(35, false), (43, false), (51, false), (59, false), (67, false)] else
  bif i == 449 then [(36, false), (44, false), (52, false), (60, false), (68, false)] else
  bif i == 450 then [(37, false), (45, false), (53, false), (61, false), (69, false)] else
  bif i == 451 then [(38, false), (46, false), (54, false), (62, false), (70, false)] else
  bif i == 452 then [(39, false), (47, false), (55, false), (63, false), (71, false)] else
  bif i == 453 then [(40, false), (48, false), (56, false), (64, false), (72, false)] else
  bif i == 454 then [(41, false), (49, false), (57, false), (65, false), (73, false)] else
  bif i == 455 then [(42, false), (50, false), (58, false), (66, false), (74, false)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 456 then [(0, false), (9, false), (18, false), (27, false), (36, false)] else
  bif i == 457 then [(1, false), (10, false), (19, false), (28, false), (37, false)] else
  bif i == 458 then [(2, false), (11, false), (20, false), (29, false), (38, false)] else
  bif i == 459 then [(3, false), (12, false), (21, false), (30, false), (39, false)] else
  bif i == 460 then [(4, false), (13, false), (22, false), (31, false), (40, false)] else
  bif i == 461 then [(5, false), (14, false), (23, false), (32, false), (41, false)] else
  bif i == 462 then [(6, false), (15, false), (24, false), (33, false), (42, false)] else
  bif i == 463 then [(7, false), (16, false), (25, false), (34, false), (43, false)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 456 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 464 then [(8, false), (17, false), (26, false), (35, false), (44, false)] else
  bif i == 465 then [(9, false), (18, false), (27, false), (36, false), (45, false)] else
  bif i == 466 then [(10, false), (19, false), (28, false), (37, false), (46, false)] else
  bif i == 467 then [(11, false), (20, false), (29, false), (38, false), (47, false)] else
  bif i == 468 then [(12, false), (21, false), (30, false), (39, false), (48, false)] else
  bif i == 469 then [(13, false), (22, false), (31, false), (40, false), (49, false)] else
  bif i == 470 then [(14, false), (23, false), (32, false), (41, false), (50, false)] else
  bif i == 471 then [(15, false), (24, false), (33, false), (42, false), (51, false)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 472 then [(16, false), (25, false), (34, false), (43, false), (52, false)] else
  bif i == 473 then [(17, false), (26, false), (35, false), (44, false), (53, false)] else
  bif i == 474 then [(18, false), (27, false), (36, false), (45, false), (54, false)] else
  bif i == 475 then [(19, false), (28, false), (37, false), (46, false), (55, false)] else
  bif i == 476 then [(20, false), (29, false), (38, false), (47, false), (56, false)] else
  bif i == 477 then [(21, false), (30, false), (39, false), (48, false), (57, false)] else
  bif i == 478 then [(22, false), (31, false), (40, false), (49, false), (58, false)] else
  bif i == 479 then [(23, false), (32, false), (41, false), (50, false), (59, false)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 480 then [(24, false), (33, false), (42, false), (51, false), (60, false)] else
  bif i == 481 then [(25, false), (34, false), (43, false), (52, false), (61, false)] else
  bif i == 482 then [(26, false), (35, false), (44, false), (53, false), (62, false)] else
  bif i == 483 then [(27, false), (36, false), (45, false), (54, false), (63, false)] else
  bif i == 484 then [(28, false), (37, false), (46, false), (55, false), (64, false)] else
  bif i == 485 then [(29, false), (38, false), (47, false), (56, false), (65, false)] else
  bif i == 486 then [(30, false), (39, false), (48, false), (57, false), (66, false)] else
  bif i == 487 then [(31, false), (40, false), (49, false), (58, false), (67, false)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 488 then [(32, false), (41, false), (50, false), (59, false), (68, false)] else
  bif i == 489 then [(33, false), (42, false), (51, false), (60, false), (69, false)] else
  bif i == 490 then [(34, false), (43, false), (52, false), (61, false), (70, false)] else
  bif i == 491 then [(35, false), (44, false), (53, false), (62, false), (71, false)] else
  bif i == 492 then [(36, false), (45, false), (54, false), (63, false), (72, false)] else
  bif i == 493 then [(37, false), (46, false), (55, false), (64, false), (73, false)] else
  bif i == 494 then [(38, false), (47, false), (56, false), (65, false), (74, false)] else
  bif i == 495 then [(0, false), (10, false), (20, false), (30, false), (40, false)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 496 then [(1, false), (11, false), (21, false), (31, false), (41, false)] else
  bif i == 497 then [(2, false), (12, false), (22, false), (32, false), (42, false)] else
  bif i == 498 then [(3, false), (13, false), (23, false), (33, false), (43, false)] else
  bif i == 499 then [(4, false), (14, false), (24, false), (34, false), (44, false)] else
  bif i == 500 then [(5, false), (15, false), (25, false), (35, false), (45, false)] else
  bif i == 501 then [(6, false), (16, false), (26, false), (36, false), (46, false)] else
  bif i == 502 then [(7, false), (17, false), (27, false), (37, false), (47, false)] else
  bif i == 503 then [(8, false), (18, false), (28, false), (38, false), (48, false)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 504 then [(9, false), (19, false), (29, false), (39, false), (49, false)] else
  bif i == 505 then [(10, false), (20, false), (30, false), (40, false), (50, false)] else
  bif i == 506 then [(11, false), (21, false), (31, false), (41, false), (51, false)] else
  bif i == 507 then [(12, false), (22, false), (32, false), (42, false), (52, false)] else
  bif i == 508 then [(13, false), (23, false), (33, false), (43, false), (53, false)] else
  bif i == 509 then [(14, false), (24, false), (34, false), (44, false), (54, false)] else
  bif i == 510 then [(15, false), (25, false), (35, false), (45, false), (55, false)] else
  bif i == 511 then [(16, false), (26, false), (36, false), (46, false), (56, false)] else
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
  bif i == 512 then [(17, false), (27, false), (37, false), (47, false), (57, false)] else
  bif i == 513 then [(18, false), (28, false), (38, false), (48, false), (58, false)] else
  bif i == 514 then [(19, false), (29, false), (39, false), (49, false), (59, false)] else
  bif i == 515 then [(20, false), (30, false), (40, false), (50, false), (60, false)] else
  bif i == 516 then [(21, false), (31, false), (41, false), (51, false), (61, false)] else
  bif i == 517 then [(22, false), (32, false), (42, false), (52, false), (62, false)] else
  bif i == 518 then [(23, false), (33, false), (43, false), (53, false), (63, false)] else
  bif i == 519 then [(24, false), (34, false), (44, false), (54, false), (64, false)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 520 then [(25, false), (35, false), (45, false), (55, false), (65, false)] else
  bif i == 521 then [(26, false), (36, false), (46, false), (56, false), (66, false)] else
  bif i == 522 then [(27, false), (37, false), (47, false), (57, false), (67, false)] else
  bif i == 523 then [(28, false), (38, false), (48, false), (58, false), (68, false)] else
  bif i == 524 then [(29, false), (39, false), (49, false), (59, false), (69, false)] else
  bif i == 525 then [(30, false), (40, false), (50, false), (60, false), (70, false)] else
  bif i == 526 then [(31, false), (41, false), (51, false), (61, false), (71, false)] else
  bif i == 527 then [(32, false), (42, false), (52, false), (62, false), (72, false)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 528 then [(33, false), (43, false), (53, false), (63, false), (73, false)] else
  bif i == 529 then [(34, false), (44, false), (54, false), (64, false), (74, false)] else
  bif i == 530 then [(0, false), (11, false), (22, false), (33, false), (44, false)] else
  bif i == 531 then [(1, false), (12, false), (23, false), (34, false), (45, false)] else
  bif i == 532 then [(2, false), (13, false), (24, false), (35, false), (46, false)] else
  bif i == 533 then [(3, false), (14, false), (25, false), (36, false), (47, false)] else
  bif i == 534 then [(4, false), (15, false), (26, false), (37, false), (48, false)] else
  bif i == 535 then [(5, false), (16, false), (27, false), (38, false), (49, false)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 536 then [(6, false), (17, false), (28, false), (39, false), (50, false)] else
  bif i == 537 then [(7, false), (18, false), (29, false), (40, false), (51, false)] else
  bif i == 538 then [(8, false), (19, false), (30, false), (41, false), (52, false)] else
  bif i == 539 then [(9, false), (20, false), (31, false), (42, false), (53, false)] else
  bif i == 540 then [(10, false), (21, false), (32, false), (43, false), (54, false)] else
  bif i == 541 then [(11, false), (22, false), (33, false), (44, false), (55, false)] else
  bif i == 542 then [(12, false), (23, false), (34, false), (45, false), (56, false)] else
  bif i == 543 then [(13, false), (24, false), (35, false), (46, false), (57, false)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 536 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 544 then [(14, false), (25, false), (36, false), (47, false), (58, false)] else
  bif i == 545 then [(15, false), (26, false), (37, false), (48, false), (59, false)] else
  bif i == 546 then [(16, false), (27, false), (38, false), (49, false), (60, false)] else
  bif i == 547 then [(17, false), (28, false), (39, false), (50, false), (61, false)] else
  bif i == 548 then [(18, false), (29, false), (40, false), (51, false), (62, false)] else
  bif i == 549 then [(19, false), (30, false), (41, false), (52, false), (63, false)] else
  bif i == 550 then [(20, false), (31, false), (42, false), (53, false), (64, false)] else
  bif i == 551 then [(21, false), (32, false), (43, false), (54, false), (65, false)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 552 then [(22, false), (33, false), (44, false), (55, false), (66, false)] else
  bif i == 553 then [(23, false), (34, false), (45, false), (56, false), (67, false)] else
  bif i == 554 then [(24, false), (35, false), (46, false), (57, false), (68, false)] else
  bif i == 555 then [(25, false), (36, false), (47, false), (58, false), (69, false)] else
  bif i == 556 then [(26, false), (37, false), (48, false), (59, false), (70, false)] else
  bif i == 557 then [(27, false), (38, false), (49, false), (60, false), (71, false)] else
  bif i == 558 then [(28, false), (39, false), (50, false), (61, false), (72, false)] else
  bif i == 559 then [(29, false), (40, false), (51, false), (62, false), (73, false)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 552 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 560 then [(30, false), (41, false), (52, false), (63, false), (74, false)] else
  bif i == 561 then [(0, false), (12, false), (24, false), (36, false), (48, false)] else
  bif i == 562 then [(1, false), (13, false), (25, false), (37, false), (49, false)] else
  bif i == 563 then [(2, false), (14, false), (26, false), (38, false), (50, false)] else
  bif i == 564 then [(3, false), (15, false), (27, false), (39, false), (51, false)] else
  bif i == 565 then [(4, false), (16, false), (28, false), (40, false), (52, false)] else
  bif i == 566 then [(5, false), (17, false), (29, false), (41, false), (53, false)] else
  bif i == 567 then [(6, false), (18, false), (30, false), (42, false), (54, false)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 568 then [(7, false), (19, false), (31, false), (43, false), (55, false)] else
  bif i == 569 then [(8, false), (20, false), (32, false), (44, false), (56, false)] else
  bif i == 570 then [(9, false), (21, false), (33, false), (45, false), (57, false)] else
  bif i == 571 then [(10, false), (22, false), (34, false), (46, false), (58, false)] else
  bif i == 572 then [(11, false), (23, false), (35, false), (47, false), (59, false)] else
  bif i == 573 then [(12, false), (24, false), (36, false), (48, false), (60, false)] else
  bif i == 574 then [(13, false), (25, false), (37, false), (49, false), (61, false)] else
  bif i == 575 then [(14, false), (26, false), (38, false), (50, false), (62, false)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 576 then [(15, false), (27, false), (39, false), (51, false), (63, false)] else
  bif i == 577 then [(16, false), (28, false), (40, false), (52, false), (64, false)] else
  bif i == 578 then [(17, false), (29, false), (41, false), (53, false), (65, false)] else
  bif i == 579 then [(18, false), (30, false), (42, false), (54, false), (66, false)] else
  bif i == 580 then [(19, false), (31, false), (43, false), (55, false), (67, false)] else
  bif i == 581 then [(20, false), (32, false), (44, false), (56, false), (68, false)] else
  bif i == 582 then [(21, false), (33, false), (45, false), (57, false), (69, false)] else
  bif i == 583 then [(22, false), (34, false), (46, false), (58, false), (70, false)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 584 then [(23, false), (35, false), (47, false), (59, false), (71, false)] else
  bif i == 585 then [(24, false), (36, false), (48, false), (60, false), (72, false)] else
  bif i == 586 then [(25, false), (37, false), (49, false), (61, false), (73, false)] else
  bif i == 587 then [(26, false), (38, false), (50, false), (62, false), (74, false)] else
  bif i == 588 then [(0, false), (13, false), (26, false), (39, false), (52, false)] else
  bif i == 589 then [(1, false), (14, false), (27, false), (40, false), (53, false)] else
  bif i == 590 then [(2, false), (15, false), (28, false), (41, false), (54, false)] else
  bif i == 591 then [(3, false), (16, false), (29, false), (42, false), (55, false)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 584 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 592 then [(4, false), (17, false), (30, false), (43, false), (56, false)] else
  bif i == 593 then [(5, false), (18, false), (31, false), (44, false), (57, false)] else
  bif i == 594 then [(6, false), (19, false), (32, false), (45, false), (58, false)] else
  bif i == 595 then [(7, false), (20, false), (33, false), (46, false), (59, false)] else
  bif i == 596 then [(8, false), (21, false), (34, false), (47, false), (60, false)] else
  bif i == 597 then [(9, false), (22, false), (35, false), (48, false), (61, false)] else
  bif i == 598 then [(10, false), (23, false), (36, false), (49, false), (62, false)] else
  bif i == 599 then [(11, false), (24, false), (37, false), (50, false), (63, false)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 600 then [(12, false), (25, false), (38, false), (51, false), (64, false)] else
  bif i == 601 then [(13, false), (26, false), (39, false), (52, false), (65, false)] else
  bif i == 602 then [(14, false), (27, false), (40, false), (53, false), (66, false)] else
  bif i == 603 then [(15, false), (28, false), (41, false), (54, false), (67, false)] else
  bif i == 604 then [(16, false), (29, false), (42, false), (55, false), (68, false)] else
  bif i == 605 then [(17, false), (30, false), (43, false), (56, false), (69, false)] else
  bif i == 606 then [(18, false), (31, false), (44, false), (57, false), (70, false)] else
  bif i == 607 then [(19, false), (32, false), (45, false), (58, false), (71, false)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 600 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 592 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 608 then [(20, false), (33, false), (46, false), (59, false), (72, false)] else
  bif i == 609 then [(21, false), (34, false), (47, false), (60, false), (73, false)] else
  bif i == 610 then [(22, false), (35, false), (48, false), (61, false), (74, false)] else
  bif i == 611 then [(0, false), (14, false), (28, false), (42, false), (56, false)] else
  bif i == 612 then [(1, false), (15, false), (29, false), (43, false), (57, false)] else
  bif i == 613 then [(2, false), (16, false), (30, false), (44, false), (58, false)] else
  bif i == 614 then [(3, false), (17, false), (31, false), (45, false), (59, false)] else
  bif i == 615 then [(4, false), (18, false), (32, false), (46, false), (60, false)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 616 then [(5, false), (19, false), (33, false), (47, false), (61, false)] else
  bif i == 617 then [(6, false), (20, false), (34, false), (48, false), (62, false)] else
  bif i == 618 then [(7, false), (21, false), (35, false), (49, false), (63, false)] else
  bif i == 619 then [(8, false), (22, false), (36, false), (50, false), (64, false)] else
  bif i == 620 then [(9, false), (23, false), (37, false), (51, false), (65, false)] else
  bif i == 621 then [(10, false), (24, false), (38, false), (52, false), (66, false)] else
  bif i == 622 then [(11, false), (25, false), (39, false), (53, false), (67, false)] else
  bif i == 623 then [(12, false), (26, false), (40, false), (54, false), (68, false)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 624 then [(13, false), (27, false), (41, false), (55, false), (69, false)] else
  bif i == 625 then [(14, false), (28, false), (42, false), (56, false), (70, false)] else
  bif i == 626 then [(15, false), (29, false), (43, false), (57, false), (71, false)] else
  bif i == 627 then [(16, false), (30, false), (44, false), (58, false), (72, false)] else
  bif i == 628 then [(17, false), (31, false), (45, false), (59, false), (73, false)] else
  bif i == 629 then [(18, false), (32, false), (46, false), (60, false), (74, false)] else
  bif i == 630 then [(0, false), (15, false), (30, false), (45, false), (60, false)] else
  bif i == 631 then [(1, false), (16, false), (31, false), (46, false), (61, false)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 632 then [(2, false), (17, false), (32, false), (47, false), (62, false)] else
  bif i == 633 then [(3, false), (18, false), (33, false), (48, false), (63, false)] else
  bif i == 634 then [(4, false), (19, false), (34, false), (49, false), (64, false)] else
  bif i == 635 then [(5, false), (20, false), (35, false), (50, false), (65, false)] else
  bif i == 636 then [(6, false), (21, false), (36, false), (51, false), (66, false)] else
  bif i == 637 then [(7, false), (22, false), (37, false), (52, false), (67, false)] else
  bif i == 638 then [(8, false), (23, false), (38, false), (53, false), (68, false)] else
  bif i == 639 then [(9, false), (24, false), (39, false), (54, false), (69, false)] else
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
  bif i == 640 then [(10, false), (25, false), (40, false), (55, false), (70, false)] else
  bif i == 641 then [(11, false), (26, false), (41, false), (56, false), (71, false)] else
  bif i == 642 then [(12, false), (27, false), (42, false), (57, false), (72, false)] else
  bif i == 643 then [(13, false), (28, false), (43, false), (58, false), (73, false)] else
  bif i == 644 then [(14, false), (29, false), (44, false), (59, false), (74, false)] else
  bif i == 645 then [(0, false), (16, false), (32, false), (48, false), (64, false)] else
  bif i == 646 then [(1, false), (17, false), (33, false), (49, false), (65, false)] else
  bif i == 647 then [(2, false), (18, false), (34, false), (50, false), (66, false)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 648 then [(3, false), (19, false), (35, false), (51, false), (67, false)] else
  bif i == 649 then [(4, false), (20, false), (36, false), (52, false), (68, false)] else
  bif i == 650 then [(5, false), (21, false), (37, false), (53, false), (69, false)] else
  bif i == 651 then [(6, false), (22, false), (38, false), (54, false), (70, false)] else
  bif i == 652 then [(7, false), (23, false), (39, false), (55, false), (71, false)] else
  bif i == 653 then [(8, false), (24, false), (40, false), (56, false), (72, false)] else
  bif i == 654 then [(9, false), (25, false), (41, false), (57, false), (73, false)] else
  bif i == 655 then [(10, false), (26, false), (42, false), (58, false), (74, false)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 648 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 656 then [(0, false), (17, false), (34, false), (51, false), (68, false)] else
  bif i == 657 then [(1, false), (18, false), (35, false), (52, false), (69, false)] else
  bif i == 658 then [(2, false), (19, false), (36, false), (53, false), (70, false)] else
  bif i == 659 then [(3, false), (20, false), (37, false), (54, false), (71, false)] else
  bif i == 660 then [(4, false), (21, false), (38, false), (55, false), (72, false)] else
  bif i == 661 then [(5, false), (22, false), (39, false), (56, false), (73, false)] else
  bif i == 662 then [(6, false), (23, false), (40, false), (57, false), (74, false)] else
  bif i == 663 then [(0, false), (18, false), (36, false), (54, false), (72, false)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 664 then [(1, false), (19, false), (37, false), (55, false), (73, false)] else
  bif i == 665 then [(2, false), (20, false), (38, false), (56, false), (74, false)] else
  bif i == 666 then [(1, true), (75, true)] else
  bif i == 667 then [(0, true), (75, true)] else
  bif i == 668 then [(0, true), (1, true), (76, true)] else
  bif i == 669 then [(3, true), (77, true)] else
  bif i == 670 then [(2, true), (77, true)] else
  bif i == 671 then [(2, true), (3, true), (78, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 664 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 656 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 672 then [(77, false), (79, true)] else
  bif i == 673 then [(78, false), (80, true)] else
  bif i == 674 then [(75, false), (79, true)] else
  bif i == 675 then [(75, false), (77, false), (80, true)] else
  bif i == 676 then [(75, false), (78, false), (81, true)] else
  bif i == 677 then [(76, false), (80, true)] else
  bif i == 678 then [(76, false), (77, false), (81, true)] else
  bif i == 679 then [(76, false), (78, false), (82, true)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 680 then [(5, true), (83, true)] else
  bif i == 681 then [(4, true), (83, true)] else
  bif i == 682 then [(4, true), (5, true), (84, true)] else
  bif i == 683 then [(8, true), (85, true)] else
  bif i == 684 then [(7, true), (85, true)] else
  bif i == 685 then [(7, true), (8, true), (86, true)] else
  bif i == 686 then [(85, false), (87, true)] else
  bif i == 687 then [(86, false), (88, true)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 680 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 688 then [(6, true), (87, true)] else
  bif i == 689 then [(6, true), (85, false), (88, true)] else
  bif i == 690 then [(6, true), (86, false), (89, true)] else
  bif i == 691 then [(87, false), (90, true)] else
  bif i == 692 then [(88, false), (91, true)] else
  bif i == 693 then [(89, false), (92, true)] else
  bif i == 694 then [(83, false), (90, true)] else
  bif i == 695 then [(83, false), (87, false), (91, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 696 then [(83, false), (88, false), (92, true)] else
  bif i == 697 then [(83, false), (89, false), (93, true)] else
  bif i == 698 then [(84, false), (91, true)] else
  bif i == 699 then [(84, false), (87, false), (92, true)] else
  bif i == 700 then [(84, false), (88, false), (93, true)] else
  bif i == 701 then [(84, false), (89, false), (94, true)] else
  bif i == 702 then [(90, false), (95, true)] else
  bif i == 703 then [(91, false), (96, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 696 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 688 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 672 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 704 then [(92, false), (97, true)] else
  bif i == 705 then [(93, false), (98, true)] else
  bif i == 706 then [(94, false), (99, true)] else
  bif i == 707 then [(79, false), (95, true)] else
  bif i == 708 then [(79, false), (90, false), (96, true)] else
  bif i == 709 then [(79, false), (91, false), (97, true)] else
  bif i == 710 then [(79, false), (92, false), (98, true)] else
  bif i == 711 then [(79, false), (93, false), (99, true)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 712 then [(79, false), (94, false), (100, true)] else
  bif i == 713 then [(80, false), (96, true)] else
  bif i == 714 then [(80, false), (90, false), (97, true)] else
  bif i == 715 then [(80, false), (91, false), (98, true)] else
  bif i == 716 then [(80, false), (92, false), (99, true)] else
  bif i == 717 then [(80, false), (93, false), (100, true)] else
  bif i == 718 then [(80, false), (94, false), (101, true)] else
  bif i == 719 then [(81, false), (97, true)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 712 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 720 then [(81, false), (90, false), (98, true)] else
  bif i == 721 then [(81, false), (91, false), (99, true)] else
  bif i == 722 then [(81, false), (92, false), (100, true)] else
  bif i == 723 then [(81, false), (93, false), (101, true)] else
  bif i == 724 then [(81, false), (94, false), (102, true)] else
  bif i == 725 then [(82, false), (98, true)] else
  bif i == 726 then [(82, false), (90, false), (99, true)] else
  bif i == 727 then [(82, false), (91, false), (100, true)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 728 then [(82, false), (92, false), (101, true)] else
  bif i == 729 then [(82, false), (93, false), (102, true)] else
  bif i == 730 then [(82, false), (94, false), (103, true)] else
  bif i == 731 then [(10, true), (104, true)] else
  bif i == 732 then [(9, true), (104, true)] else
  bif i == 733 then [(9, true), (10, true), (105, true)] else
  bif i == 734 then [(12, true), (106, true)] else
  bif i == 735 then [(11, true), (106, true)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 728 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 720 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 736 then [(11, true), (12, true), (107, true)] else
  bif i == 737 then [(106, false), (108, true)] else
  bif i == 738 then [(107, false), (109, true)] else
  bif i == 739 then [(104, false), (108, true)] else
  bif i == 740 then [(104, false), (106, false), (109, true)] else
  bif i == 741 then [(104, false), (107, false), (110, true)] else
  bif i == 742 then [(105, false), (109, true)] else
  bif i == 743 then [(105, false), (106, false), (110, true)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 744 then [(105, false), (107, false), (111, true)] else
  bif i == 745 then [(14, true), (112, true)] else
  bif i == 746 then [(13, true), (112, true)] else
  bif i == 747 then [(13, true), (14, true), (113, true)] else
  bif i == 748 then [(17, true), (114, true)] else
  bif i == 749 then [(16, true), (114, true)] else
  bif i == 750 then [(16, true), (17, true), (115, true)] else
  bif i == 751 then [(114, false), (116, true)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 744 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 752 then [(115, false), (117, true)] else
  bif i == 753 then [(15, true), (116, true)] else
  bif i == 754 then [(15, true), (114, false), (117, true)] else
  bif i == 755 then [(15, true), (115, false), (118, true)] else
  bif i == 756 then [(116, false), (119, true)] else
  bif i == 757 then [(117, false), (120, true)] else
  bif i == 758 then [(118, false), (121, true)] else
  bif i == 759 then [(112, false), (119, true)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 760 then [(112, false), (116, false), (120, true)] else
  bif i == 761 then [(112, false), (117, false), (121, true)] else
  bif i == 762 then [(112, false), (118, false), (122, true)] else
  bif i == 763 then [(113, false), (120, true)] else
  bif i == 764 then [(113, false), (116, false), (121, true)] else
  bif i == 765 then [(113, false), (117, false), (122, true)] else
  bif i == 766 then [(113, false), (118, false), (123, true)] else
  bif i == 767 then [(119, false), (124, true)] else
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
  bif i == 768 then [(120, false), (125, true)] else
  bif i == 769 then [(121, false), (126, true)] else
  bif i == 770 then [(122, false), (127, true)] else
  bif i == 771 then [(123, false), (128, true)] else
  bif i == 772 then [(108, false), (124, true)] else
  bif i == 773 then [(108, false), (119, false), (125, true)] else
  bif i == 774 then [(108, false), (120, false), (126, true)] else
  bif i == 775 then [(108, false), (121, false), (127, true)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 776 then [(108, false), (122, false), (128, true)] else
  bif i == 777 then [(108, false), (123, false), (129, true)] else
  bif i == 778 then [(109, false), (125, true)] else
  bif i == 779 then [(109, false), (119, false), (126, true)] else
  bif i == 780 then [(109, false), (120, false), (127, true)] else
  bif i == 781 then [(109, false), (121, false), (128, true)] else
  bif i == 782 then [(109, false), (122, false), (129, true)] else
  bif i == 783 then [(109, false), (123, false), (130, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 776 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 784 then [(110, false), (126, true)] else
  bif i == 785 then [(110, false), (119, false), (127, true)] else
  bif i == 786 then [(110, false), (120, false), (128, true)] else
  bif i == 787 then [(110, false), (121, false), (129, true)] else
  bif i == 788 then [(110, false), (122, false), (130, true)] else
  bif i == 789 then [(110, false), (123, false), (131, true)] else
  bif i == 790 then [(111, false), (127, true)] else
  bif i == 791 then [(111, false), (119, false), (128, true)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 792 then [(111, false), (120, false), (129, true)] else
  bif i == 793 then [(111, false), (121, false), (130, true)] else
  bif i == 794 then [(111, false), (122, false), (131, true)] else
  bif i == 795 then [(111, false), (123, false), (132, true)] else
  bif i == 796 then [(124, false), (133, true)] else
  bif i == 797 then [(125, false), (134, true)] else
  bif i == 798 then [(126, false), (135, true)] else
  bif i == 799 then [(127, false), (136, true)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 792 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 800 then [(128, false), (137, true)] else
  bif i == 801 then [(129, false), (138, true)] else
  bif i == 802 then [(130, false), (139, true)] else
  bif i == 803 then [(131, false), (140, true)] else
  bif i == 804 then [(132, false), (141, true)] else
  bif i == 805 then [(95, false), (133, true)] else
  bif i == 806 then [(95, false), (124, false), (134, true)] else
  bif i == 807 then [(95, false), (125, false), (135, true)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 808 then [(95, false), (126, false), (136, true)] else
  bif i == 809 then [(95, false), (127, false), (137, true)] else
  bif i == 810 then [(95, false), (128, false), (138, true)] else
  bif i == 811 then [(95, false), (129, false), (139, true)] else
  bif i == 812 then [(95, false), (130, false), (140, true)] else
  bif i == 813 then [(95, false), (131, false), (141, true)] else
  bif i == 814 then [(95, false), (132, false), (142, true)] else
  bif i == 815 then [(96, false), (134, true)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 808 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 816 then [(96, false), (124, false), (135, true)] else
  bif i == 817 then [(96, false), (125, false), (136, true)] else
  bif i == 818 then [(96, false), (126, false), (137, true)] else
  bif i == 819 then [(96, false), (127, false), (138, true)] else
  bif i == 820 then [(96, false), (128, false), (139, true)] else
  bif i == 821 then [(96, false), (129, false), (140, true)] else
  bif i == 822 then [(96, false), (130, false), (141, true)] else
  bif i == 823 then [(96, false), (131, false), (142, true)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 824 then [(96, false), (132, false), (143, true)] else
  bif i == 825 then [(97, false), (135, true)] else
  bif i == 826 then [(97, false), (124, false), (136, true)] else
  bif i == 827 then [(97, false), (125, false), (137, true)] else
  bif i == 828 then [(97, false), (126, false), (138, true)] else
  bif i == 829 then [(97, false), (127, false), (139, true)] else
  bif i == 830 then [(97, false), (128, false), (140, true)] else
  bif i == 831 then [(97, false), (129, false), (141, true)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 824 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 800 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 832 then [(97, false), (130, false), (142, true)] else
  bif i == 833 then [(97, false), (131, false), (143, true)] else
  bif i == 834 then [(97, false), (132, false), (144, true)] else
  bif i == 835 then [(98, false), (136, true)] else
  bif i == 836 then [(98, false), (124, false), (137, true)] else
  bif i == 837 then [(98, false), (125, false), (138, true)] else
  bif i == 838 then [(98, false), (126, false), (139, true)] else
  bif i == 839 then [(98, false), (127, false), (140, true)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 840 then [(98, false), (128, false), (141, true)] else
  bif i == 841 then [(98, false), (129, false), (142, true)] else
  bif i == 842 then [(98, false), (130, false), (143, true)] else
  bif i == 843 then [(98, false), (131, false), (144, true)] else
  bif i == 844 then [(98, false), (132, false), (145, true)] else
  bif i == 845 then [(99, false), (137, true)] else
  bif i == 846 then [(99, false), (124, false), (138, true)] else
  bif i == 847 then [(99, false), (125, false), (139, true)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 848 then [(99, false), (126, false), (140, true)] else
  bif i == 849 then [(99, false), (127, false), (141, true)] else
  bif i == 850 then [(99, false), (128, false), (142, true)] else
  bif i == 851 then [(99, false), (129, false), (143, true)] else
  bif i == 852 then [(99, false), (130, false), (144, true)] else
  bif i == 853 then [(99, false), (131, false), (145, true)] else
  bif i == 854 then [(99, false), (132, false), (146, true)] else
  bif i == 855 then [(100, false), (138, true)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 856 then [(100, false), (124, false), (139, true)] else
  bif i == 857 then [(100, false), (125, false), (140, true)] else
  bif i == 858 then [(100, false), (126, false), (141, true)] else
  bif i == 859 then [(100, false), (127, false), (142, true)] else
  bif i == 860 then [(100, false), (128, false), (143, true)] else
  bif i == 861 then [(100, false), (129, false), (144, true)] else
  bif i == 862 then [(100, false), (130, false), (145, true)] else
  bif i == 863 then [(100, false), (131, false), (146, true)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 856 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 848 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 864 then [(100, false), (132, false), (147, true)] else
  bif i == 865 then [(101, false), (139, true)] else
  bif i == 866 then [(101, false), (124, false), (140, true)] else
  bif i == 867 then [(101, false), (125, false), (141, true)] else
  bif i == 868 then [(101, false), (126, false), (142, true)] else
  bif i == 869 then [(101, false), (127, false), (143, true)] else
  bif i == 870 then [(101, false), (128, false), (144, true)] else
  bif i == 871 then [(101, false), (129, false), (145, true)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 872 then [(101, false), (130, false), (146, true)] else
  bif i == 873 then [(101, false), (131, false), (147, true)] else
  bif i == 874 then [(101, false), (132, false), (148, true)] else
  bif i == 875 then [(102, false), (140, true)] else
  bif i == 876 then [(102, false), (124, false), (141, true)] else
  bif i == 877 then [(102, false), (125, false), (142, true)] else
  bif i == 878 then [(102, false), (126, false), (143, true)] else
  bif i == 879 then [(102, false), (127, false), (144, true)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 880 then [(102, false), (128, false), (145, true)] else
  bif i == 881 then [(102, false), (129, false), (146, true)] else
  bif i == 882 then [(102, false), (130, false), (147, true)] else
  bif i == 883 then [(102, false), (131, false), (148, true)] else
  bif i == 884 then [(102, false), (132, false), (149, true)] else
  bif i == 885 then [(103, false), (141, true)] else
  bif i == 886 then [(103, false), (124, false), (142, true)] else
  bif i == 887 then [(103, false), (125, false), (143, true)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 888 then [(103, false), (126, false), (144, true)] else
  bif i == 889 then [(103, false), (127, false), (145, true)] else
  bif i == 890 then [(103, false), (128, false), (146, true)] else
  bif i == 891 then [(103, false), (129, false), (147, true)] else
  bif i == 892 then [(103, false), (130, false), (148, true)] else
  bif i == 893 then [(103, false), (131, false), (149, true)] else
  bif i == 894 then [(103, false), (132, false), (150, true)] else
  bif i == 895 then [(19, true), (151, true)] else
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
  bif i == 896 then [(18, true), (151, true)] else
  bif i == 897 then [(18, true), (19, true), (152, true)] else
  bif i == 898 then [(21, true), (153, true)] else
  bif i == 899 then [(20, true), (153, true)] else
  bif i == 900 then [(20, true), (21, true), (154, true)] else
  bif i == 901 then [(153, false), (155, true)] else
  bif i == 902 then [(154, false), (156, true)] else
  bif i == 903 then [(151, false), (155, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 904 then [(151, false), (153, false), (156, true)] else
  bif i == 905 then [(151, false), (154, false), (157, true)] else
  bif i == 906 then [(152, false), (156, true)] else
  bif i == 907 then [(152, false), (153, false), (157, true)] else
  bif i == 908 then [(152, false), (154, false), (158, true)] else
  bif i == 909 then [(23, true), (159, true)] else
  bif i == 910 then [(22, true), (159, true)] else
  bif i == 911 then [(22, true), (23, true), (160, true)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 904 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 912 then [(26, true), (161, true)] else
  bif i == 913 then [(25, true), (161, true)] else
  bif i == 914 then [(25, true), (26, true), (162, true)] else
  bif i == 915 then [(161, false), (163, true)] else
  bif i == 916 then [(162, false), (164, true)] else
  bif i == 917 then [(24, true), (163, true)] else
  bif i == 918 then [(24, true), (161, false), (164, true)] else
  bif i == 919 then [(24, true), (162, false), (165, true)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 920 then [(163, false), (166, true)] else
  bif i == 921 then [(164, false), (167, true)] else
  bif i == 922 then [(165, false), (168, true)] else
  bif i == 923 then [(159, false), (166, true)] else
  bif i == 924 then [(159, false), (163, false), (167, true)] else
  bif i == 925 then [(159, false), (164, false), (168, true)] else
  bif i == 926 then [(159, false), (165, false), (169, true)] else
  bif i == 927 then [(160, false), (167, true)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 920 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 912 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(160, false), (163, false), (168, true)] else
  bif i == 929 then [(160, false), (164, false), (169, true)] else
  bif i == 930 then [(160, false), (165, false), (170, true)] else
  bif i == 931 then [(166, false), (171, true)] else
  bif i == 932 then [(167, false), (172, true)] else
  bif i == 933 then [(168, false), (173, true)] else
  bif i == 934 then [(169, false), (174, true)] else
  bif i == 935 then [(170, false), (175, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 936 then [(155, false), (171, true)] else
  bif i == 937 then [(155, false), (166, false), (172, true)] else
  bif i == 938 then [(155, false), (167, false), (173, true)] else
  bif i == 939 then [(155, false), (168, false), (174, true)] else
  bif i == 940 then [(155, false), (169, false), (175, true)] else
  bif i == 941 then [(155, false), (170, false), (176, true)] else
  bif i == 942 then [(156, false), (172, true)] else
  bif i == 943 then [(156, false), (166, false), (173, true)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(156, false), (167, false), (174, true)] else
  bif i == 945 then [(156, false), (168, false), (175, true)] else
  bif i == 946 then [(156, false), (169, false), (176, true)] else
  bif i == 947 then [(156, false), (170, false), (177, true)] else
  bif i == 948 then [(157, false), (173, true)] else
  bif i == 949 then [(157, false), (166, false), (174, true)] else
  bif i == 950 then [(157, false), (167, false), (175, true)] else
  bif i == 951 then [(157, false), (168, false), (176, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 952 then [(157, false), (169, false), (177, true)] else
  bif i == 953 then [(157, false), (170, false), (178, true)] else
  bif i == 954 then [(158, false), (174, true)] else
  bif i == 955 then [(158, false), (166, false), (175, true)] else
  bif i == 956 then [(158, false), (167, false), (176, true)] else
  bif i == 957 then [(158, false), (168, false), (177, true)] else
  bif i == 958 then [(158, false), (169, false), (178, true)] else
  bif i == 959 then [(158, false), (170, false), (179, true)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 960 then [(28, true), (180, true)] else
  bif i == 961 then [(27, true), (180, true)] else
  bif i == 962 then [(27, true), (28, true), (181, true)] else
  bif i == 963 then [(31, true), (182, true)] else
  bif i == 964 then [(30, true), (182, true)] else
  bif i == 965 then [(30, true), (31, true), (183, true)] else
  bif i == 966 then [(182, false), (184, true)] else
  bif i == 967 then [(183, false), (185, true)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 968 then [(29, true), (184, true)] else
  bif i == 969 then [(29, true), (182, false), (185, true)] else
  bif i == 970 then [(29, true), (183, false), (186, true)] else
  bif i == 971 then [(184, false), (187, true)] else
  bif i == 972 then [(185, false), (188, true)] else
  bif i == 973 then [(186, false), (189, true)] else
  bif i == 974 then [(180, false), (187, true)] else
  bif i == 975 then [(180, false), (184, false), (188, true)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 968 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 976 then [(180, false), (185, false), (189, true)] else
  bif i == 977 then [(180, false), (186, false), (190, true)] else
  bif i == 978 then [(181, false), (188, true)] else
  bif i == 979 then [(181, false), (184, false), (189, true)] else
  bif i == 980 then [(181, false), (185, false), (190, true)] else
  bif i == 981 then [(181, false), (186, false), (191, true)] else
  bif i == 982 then [(33, true), (192, true)] else
  bif i == 983 then [(32, true), (192, true)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 984 then [(32, true), (33, true), (193, true)] else
  bif i == 985 then [(36, true), (194, true)] else
  bif i == 986 then [(35, true), (194, true)] else
  bif i == 987 then [(35, true), (36, true), (195, true)] else
  bif i == 988 then [(194, false), (196, true)] else
  bif i == 989 then [(195, false), (197, true)] else
  bif i == 990 then [(34, true), (196, true)] else
  bif i == 991 then [(34, true), (194, false), (197, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 984 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 976 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 992 then [(34, true), (195, false), (198, true)] else
  bif i == 993 then [(196, false), (199, true)] else
  bif i == 994 then [(197, false), (200, true)] else
  bif i == 995 then [(198, false), (201, true)] else
  bif i == 996 then [(192, false), (199, true)] else
  bif i == 997 then [(192, false), (196, false), (200, true)] else
  bif i == 998 then [(192, false), (197, false), (201, true)] else
  bif i == 999 then [(192, false), (198, false), (202, true)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 1000 then [(193, false), (200, true)] else
  bif i == 1001 then [(193, false), (196, false), (201, true)] else
  bif i == 1002 then [(193, false), (197, false), (202, true)] else
  bif i == 1003 then [(193, false), (198, false), (203, true)] else
  bif i == 1004 then [(199, false), (204, true)] else
  bif i == 1005 then [(200, false), (205, true)] else
  bif i == 1006 then [(201, false), (206, true)] else
  bif i == 1007 then [(202, false), (207, true)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 1008 then [(203, false), (208, true)] else
  bif i == 1009 then [(187, false), (204, true)] else
  bif i == 1010 then [(187, false), (199, false), (205, true)] else
  bif i == 1011 then [(187, false), (200, false), (206, true)] else
  bif i == 1012 then [(187, false), (201, false), (207, true)] else
  bif i == 1013 then [(187, false), (202, false), (208, true)] else
  bif i == 1014 then [(187, false), (203, false), (209, true)] else
  bif i == 1015 then [(188, false), (205, true)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 1016 then [(188, false), (199, false), (206, true)] else
  bif i == 1017 then [(188, false), (200, false), (207, true)] else
  bif i == 1018 then [(188, false), (201, false), (208, true)] else
  bif i == 1019 then [(188, false), (202, false), (209, true)] else
  bif i == 1020 then [(188, false), (203, false), (210, true)] else
  bif i == 1021 then [(189, false), (206, true)] else
  bif i == 1022 then [(189, false), (199, false), (207, true)] else
  bif i == 1023 then [(189, false), (200, false), (208, true)] else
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
  bif i == 1024 then [(189, false), (201, false), (209, true)] else
  bif i == 1025 then [(189, false), (202, false), (210, true)] else
  bif i == 1026 then [(189, false), (203, false), (211, true)] else
  bif i == 1027 then [(190, false), (207, true)] else
  bif i == 1028 then [(190, false), (199, false), (208, true)] else
  bif i == 1029 then [(190, false), (200, false), (209, true)] else
  bif i == 1030 then [(190, false), (201, false), (210, true)] else
  bif i == 1031 then [(190, false), (202, false), (211, true)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 1032 then [(190, false), (203, false), (212, true)] else
  bif i == 1033 then [(191, false), (208, true)] else
  bif i == 1034 then [(191, false), (199, false), (209, true)] else
  bif i == 1035 then [(191, false), (200, false), (210, true)] else
  bif i == 1036 then [(191, false), (201, false), (211, true)] else
  bif i == 1037 then [(191, false), (202, false), (212, true)] else
  bif i == 1038 then [(191, false), (203, false), (213, true)] else
  bif i == 1039 then [(204, false), (214, true)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 1040 then [(205, false), (215, true)] else
  bif i == 1041 then [(206, false), (216, true)] else
  bif i == 1042 then [(207, false), (217, true)] else
  bif i == 1043 then [(208, false), (218, true)] else
  bif i == 1044 then [(209, false), (219, true)] else
  bif i == 1045 then [(210, false), (220, true)] else
  bif i == 1046 then [(211, false), (221, true)] else
  bif i == 1047 then [(212, false), (222, true)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 1048 then [(213, false), (223, true)] else
  bif i == 1049 then [(171, false), (214, true)] else
  bif i == 1050 then [(171, false), (204, false), (215, true)] else
  bif i == 1051 then [(171, false), (205, false), (216, true)] else
  bif i == 1052 then [(171, false), (206, false), (217, true)] else
  bif i == 1053 then [(171, false), (207, false), (218, true)] else
  bif i == 1054 then [(171, false), (208, false), (219, true)] else
  bif i == 1055 then [(171, false), (209, false), (220, true)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1040 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 1056 then [(171, false), (210, false), (221, true)] else
  bif i == 1057 then [(171, false), (211, false), (222, true)] else
  bif i == 1058 then [(171, false), (212, false), (223, true)] else
  bif i == 1059 then [(171, false), (213, false), (224, true)] else
  bif i == 1060 then [(172, false), (215, true)] else
  bif i == 1061 then [(172, false), (204, false), (216, true)] else
  bif i == 1062 then [(172, false), (205, false), (217, true)] else
  bif i == 1063 then [(172, false), (206, false), (218, true)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 1064 then [(172, false), (207, false), (219, true)] else
  bif i == 1065 then [(172, false), (208, false), (220, true)] else
  bif i == 1066 then [(172, false), (209, false), (221, true)] else
  bif i == 1067 then [(172, false), (210, false), (222, true)] else
  bif i == 1068 then [(172, false), (211, false), (223, true)] else
  bif i == 1069 then [(172, false), (212, false), (224, true)] else
  bif i == 1070 then [(172, false), (213, false), (225, true)] else
  bif i == 1071 then [(173, false), (216, true)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 1072 then [(173, false), (204, false), (217, true)] else
  bif i == 1073 then [(173, false), (205, false), (218, true)] else
  bif i == 1074 then [(173, false), (206, false), (219, true)] else
  bif i == 1075 then [(173, false), (207, false), (220, true)] else
  bif i == 1076 then [(173, false), (208, false), (221, true)] else
  bif i == 1077 then [(173, false), (209, false), (222, true)] else
  bif i == 1078 then [(173, false), (210, false), (223, true)] else
  bif i == 1079 then [(173, false), (211, false), (224, true)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 1080 then [(173, false), (212, false), (225, true)] else
  bif i == 1081 then [(173, false), (213, false), (226, true)] else
  bif i == 1082 then [(174, false), (217, true)] else
  bif i == 1083 then [(174, false), (204, false), (218, true)] else
  bif i == 1084 then [(174, false), (205, false), (219, true)] else
  bif i == 1085 then [(174, false), (206, false), (220, true)] else
  bif i == 1086 then [(174, false), (207, false), (221, true)] else
  bif i == 1087 then [(174, false), (208, false), (222, true)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1056 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 1088 then [(174, false), (209, false), (223, true)] else
  bif i == 1089 then [(174, false), (210, false), (224, true)] else
  bif i == 1090 then [(174, false), (211, false), (225, true)] else
  bif i == 1091 then [(174, false), (212, false), (226, true)] else
  bif i == 1092 then [(174, false), (213, false), (227, true)] else
  bif i == 1093 then [(175, false), (218, true)] else
  bif i == 1094 then [(175, false), (204, false), (219, true)] else
  bif i == 1095 then [(175, false), (205, false), (220, true)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 1096 then [(175, false), (206, false), (221, true)] else
  bif i == 1097 then [(175, false), (207, false), (222, true)] else
  bif i == 1098 then [(175, false), (208, false), (223, true)] else
  bif i == 1099 then [(175, false), (209, false), (224, true)] else
  bif i == 1100 then [(175, false), (210, false), (225, true)] else
  bif i == 1101 then [(175, false), (211, false), (226, true)] else
  bif i == 1102 then [(175, false), (212, false), (227, true)] else
  bif i == 1103 then [(175, false), (213, false), (228, true)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1096 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 1104 then [(176, false), (219, true)] else
  bif i == 1105 then [(176, false), (204, false), (220, true)] else
  bif i == 1106 then [(176, false), (205, false), (221, true)] else
  bif i == 1107 then [(176, false), (206, false), (222, true)] else
  bif i == 1108 then [(176, false), (207, false), (223, true)] else
  bif i == 1109 then [(176, false), (208, false), (224, true)] else
  bif i == 1110 then [(176, false), (209, false), (225, true)] else
  bif i == 1111 then [(176, false), (210, false), (226, true)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 1112 then [(176, false), (211, false), (227, true)] else
  bif i == 1113 then [(176, false), (212, false), (228, true)] else
  bif i == 1114 then [(176, false), (213, false), (229, true)] else
  bif i == 1115 then [(177, false), (220, true)] else
  bif i == 1116 then [(177, false), (204, false), (221, true)] else
  bif i == 1117 then [(177, false), (205, false), (222, true)] else
  bif i == 1118 then [(177, false), (206, false), (223, true)] else
  bif i == 1119 then [(177, false), (207, false), (224, true)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1112 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 1120 then [(177, false), (208, false), (225, true)] else
  bif i == 1121 then [(177, false), (209, false), (226, true)] else
  bif i == 1122 then [(177, false), (210, false), (227, true)] else
  bif i == 1123 then [(177, false), (211, false), (228, true)] else
  bif i == 1124 then [(177, false), (212, false), (229, true)] else
  bif i == 1125 then [(177, false), (213, false), (230, true)] else
  bif i == 1126 then [(178, false), (221, true)] else
  bif i == 1127 then [(178, false), (204, false), (222, true)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 1128 then [(178, false), (205, false), (223, true)] else
  bif i == 1129 then [(178, false), (206, false), (224, true)] else
  bif i == 1130 then [(178, false), (207, false), (225, true)] else
  bif i == 1131 then [(178, false), (208, false), (226, true)] else
  bif i == 1132 then [(178, false), (209, false), (227, true)] else
  bif i == 1133 then [(178, false), (210, false), (228, true)] else
  bif i == 1134 then [(178, false), (211, false), (229, true)] else
  bif i == 1135 then [(178, false), (212, false), (230, true)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1128 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 1136 then [(178, false), (213, false), (231, true)] else
  bif i == 1137 then [(179, false), (222, true)] else
  bif i == 1138 then [(179, false), (204, false), (223, true)] else
  bif i == 1139 then [(179, false), (205, false), (224, true)] else
  bif i == 1140 then [(179, false), (206, false), (225, true)] else
  bif i == 1141 then [(179, false), (207, false), (226, true)] else
  bif i == 1142 then [(179, false), (208, false), (227, true)] else
  bif i == 1143 then [(179, false), (209, false), (228, true)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 1144 then [(179, false), (210, false), (229, true)] else
  bif i == 1145 then [(179, false), (211, false), (230, true)] else
  bif i == 1146 then [(179, false), (212, false), (231, true)] else
  bif i == 1147 then [(179, false), (213, false), (232, true)] else
  bif i == 1148 then [(214, false), (233, true)] else
  bif i == 1149 then [(215, false), (234, true)] else
  bif i == 1150 then [(216, false), (235, true)] else
  bif i == 1151 then [(217, false), (236, true)] else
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
  bif i == 1152 then [(218, false), (237, true)] else
  bif i == 1153 then [(219, false), (238, true)] else
  bif i == 1154 then [(220, false), (239, true)] else
  bif i == 1155 then [(221, false), (240, true)] else
  bif i == 1156 then [(222, false), (241, true)] else
  bif i == 1157 then [(223, false), (242, true)] else
  bif i == 1158 then [(224, false), (243, true)] else
  bif i == 1159 then [(225, false), (244, true)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 1160 then [(226, false), (245, true)] else
  bif i == 1161 then [(227, false), (246, true)] else
  bif i == 1162 then [(228, false), (247, true)] else
  bif i == 1163 then [(229, false), (248, true)] else
  bif i == 1164 then [(230, false), (249, true)] else
  bif i == 1165 then [(231, false), (250, true)] else
  bif i == 1166 then [(232, false), (251, true)] else
  bif i == 1167 then [(133, false), (233, true)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 1168 then [(133, false), (214, false), (234, true)] else
  bif i == 1169 then [(133, false), (215, false), (235, true)] else
  bif i == 1170 then [(133, false), (216, false), (236, true)] else
  bif i == 1171 then [(133, false), (217, false), (237, true)] else
  bif i == 1172 then [(133, false), (218, false), (238, true)] else
  bif i == 1173 then [(133, false), (219, false), (239, true)] else
  bif i == 1174 then [(133, false), (220, false), (240, true)] else
  bif i == 1175 then [(133, false), (221, false), (241, true)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 1176 then [(133, false), (222, false), (242, true)] else
  bif i == 1177 then [(133, false), (223, false), (243, true)] else
  bif i == 1178 then [(133, false), (224, false), (244, true)] else
  bif i == 1179 then [(133, false), (225, false), (245, true)] else
  bif i == 1180 then [(133, false), (226, false), (246, true)] else
  bif i == 1181 then [(133, false), (227, false), (247, true)] else
  bif i == 1182 then [(133, false), (228, false), (248, true)] else
  bif i == 1183 then [(133, false), (229, false), (249, true)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1176 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 1184 then [(133, false), (230, false), (250, true)] else
  bif i == 1185 then [(133, false), (231, false), (251, true)] else
  bif i == 1186 then [(133, false), (232, false), (252, true)] else
  bif i == 1187 then [(134, false), (234, true)] else
  bif i == 1188 then [(134, false), (214, false), (235, true)] else
  bif i == 1189 then [(134, false), (215, false), (236, true)] else
  bif i == 1190 then [(134, false), (216, false), (237, true)] else
  bif i == 1191 then [(134, false), (217, false), (238, true)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 1192 then [(134, false), (218, false), (239, true)] else
  bif i == 1193 then [(134, false), (219, false), (240, true)] else
  bif i == 1194 then [(134, false), (220, false), (241, true)] else
  bif i == 1195 then [(134, false), (221, false), (242, true)] else
  bif i == 1196 then [(134, false), (222, false), (243, true)] else
  bif i == 1197 then [(134, false), (223, false), (244, true)] else
  bif i == 1198 then [(134, false), (224, false), (245, true)] else
  bif i == 1199 then [(134, false), (225, false), (246, true)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1192 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 1200 then [(134, false), (226, false), (247, true)] else
  bif i == 1201 then [(134, false), (227, false), (248, true)] else
  bif i == 1202 then [(134, false), (228, false), (249, true)] else
  bif i == 1203 then [(134, false), (229, false), (250, true)] else
  bif i == 1204 then [(134, false), (230, false), (251, true)] else
  bif i == 1205 then [(134, false), (231, false), (252, true)] else
  bif i == 1206 then [(134, false), (232, false), (253, true)] else
  bif i == 1207 then [(135, false), (235, true)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 1208 then [(135, false), (214, false), (236, true)] else
  bif i == 1209 then [(135, false), (215, false), (237, true)] else
  bif i == 1210 then [(135, false), (216, false), (238, true)] else
  bif i == 1211 then [(135, false), (217, false), (239, true)] else
  bif i == 1212 then [(135, false), (218, false), (240, true)] else
  bif i == 1213 then [(135, false), (219, false), (241, true)] else
  bif i == 1214 then [(135, false), (220, false), (242, true)] else
  bif i == 1215 then [(135, false), (221, false), (243, true)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1208 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1184 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 1216 then [(135, false), (222, false), (244, true)] else
  bif i == 1217 then [(135, false), (223, false), (245, true)] else
  bif i == 1218 then [(135, false), (224, false), (246, true)] else
  bif i == 1219 then [(135, false), (225, false), (247, true)] else
  bif i == 1220 then [(135, false), (226, false), (248, true)] else
  bif i == 1221 then [(135, false), (227, false), (249, true)] else
  bif i == 1222 then [(135, false), (228, false), (250, true)] else
  bif i == 1223 then [(135, false), (229, false), (251, true)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 1224 then [(135, false), (230, false), (252, true)] else
  bif i == 1225 then [(135, false), (231, false), (253, true)] else
  bif i == 1226 then [(135, false), (232, false), (254, true)] else
  bif i == 1227 then [(136, false), (236, true)] else
  bif i == 1228 then [(136, false), (214, false), (237, true)] else
  bif i == 1229 then [(136, false), (215, false), (238, true)] else
  bif i == 1230 then [(136, false), (216, false), (239, true)] else
  bif i == 1231 then [(136, false), (217, false), (240, true)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1224 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 1232 then [(136, false), (218, false), (241, true)] else
  bif i == 1233 then [(136, false), (219, false), (242, true)] else
  bif i == 1234 then [(136, false), (220, false), (243, true)] else
  bif i == 1235 then [(136, false), (221, false), (244, true)] else
  bif i == 1236 then [(136, false), (222, false), (245, true)] else
  bif i == 1237 then [(136, false), (223, false), (246, true)] else
  bif i == 1238 then [(136, false), (224, false), (247, true)] else
  bif i == 1239 then [(136, false), (225, false), (248, true)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 1240 then [(136, false), (226, false), (249, true)] else
  bif i == 1241 then [(136, false), (227, false), (250, true)] else
  bif i == 1242 then [(136, false), (228, false), (251, true)] else
  bif i == 1243 then [(136, false), (229, false), (252, true)] else
  bif i == 1244 then [(136, false), (230, false), (253, true)] else
  bif i == 1245 then [(136, false), (231, false), (254, true)] else
  bif i == 1246 then [(136, false), (232, false), (255, true)] else
  bif i == 1247 then [(137, false), (237, true)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1232 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 1248 then [(137, false), (214, false), (238, true)] else
  bif i == 1249 then [(137, false), (215, false), (239, true)] else
  bif i == 1250 then [(137, false), (216, false), (240, true)] else
  bif i == 1251 then [(137, false), (217, false), (241, true)] else
  bif i == 1252 then [(137, false), (218, false), (242, true)] else
  bif i == 1253 then [(137, false), (219, false), (243, true)] else
  bif i == 1254 then [(137, false), (220, false), (244, true)] else
  bif i == 1255 then [(137, false), (221, false), (245, true)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 1256 then [(137, false), (222, false), (246, true)] else
  bif i == 1257 then [(137, false), (223, false), (247, true)] else
  bif i == 1258 then [(137, false), (224, false), (248, true)] else
  bif i == 1259 then [(137, false), (225, false), (249, true)] else
  bif i == 1260 then [(137, false), (226, false), (250, true)] else
  bif i == 1261 then [(137, false), (227, false), (251, true)] else
  bif i == 1262 then [(137, false), (228, false), (252, true)] else
  bif i == 1263 then [(137, false), (229, false), (253, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 1264 then [(137, false), (230, false), (254, true)] else
  bif i == 1265 then [(137, false), (231, false), (255, true)] else
  bif i == 1266 then [(137, false), (232, false), (256, true)] else
  bif i == 1267 then [(138, false), (238, true)] else
  bif i == 1268 then [(138, false), (214, false), (239, true)] else
  bif i == 1269 then [(138, false), (215, false), (240, true)] else
  bif i == 1270 then [(138, false), (216, false), (241, true)] else
  bif i == 1271 then [(138, false), (217, false), (242, true)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 1272 then [(138, false), (218, false), (243, true)] else
  bif i == 1273 then [(138, false), (219, false), (244, true)] else
  bif i == 1274 then [(138, false), (220, false), (245, true)] else
  bif i == 1275 then [(138, false), (221, false), (246, true)] else
  bif i == 1276 then [(138, false), (222, false), (247, true)] else
  bif i == 1277 then [(138, false), (223, false), (248, true)] else
  bif i == 1278 then [(138, false), (224, false), (249, true)] else
  bif i == 1279 then [(138, false), (225, false), (250, true)] else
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
  bif i == 1280 then [(138, false), (226, false), (251, true)] else
  bif i == 1281 then [(138, false), (227, false), (252, true)] else
  bif i == 1282 then [(138, false), (228, false), (253, true)] else
  bif i == 1283 then [(138, false), (229, false), (254, true)] else
  bif i == 1284 then [(138, false), (230, false), (255, true)] else
  bif i == 1285 then [(138, false), (231, false), (256, true)] else
  bif i == 1286 then [(138, false), (232, false), (257, true)] else
  bif i == 1287 then [(139, false), (239, true)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 1288 then [(139, false), (214, false), (240, true)] else
  bif i == 1289 then [(139, false), (215, false), (241, true)] else
  bif i == 1290 then [(139, false), (216, false), (242, true)] else
  bif i == 1291 then [(139, false), (217, false), (243, true)] else
  bif i == 1292 then [(139, false), (218, false), (244, true)] else
  bif i == 1293 then [(139, false), (219, false), (245, true)] else
  bif i == 1294 then [(139, false), (220, false), (246, true)] else
  bif i == 1295 then [(139, false), (221, false), (247, true)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 1296 then [(139, false), (222, false), (248, true)] else
  bif i == 1297 then [(139, false), (223, false), (249, true)] else
  bif i == 1298 then [(139, false), (224, false), (250, true)] else
  bif i == 1299 then [(139, false), (225, false), (251, true)] else
  bif i == 1300 then [(139, false), (226, false), (252, true)] else
  bif i == 1301 then [(139, false), (227, false), (253, true)] else
  bif i == 1302 then [(139, false), (228, false), (254, true)] else
  bif i == 1303 then [(139, false), (229, false), (255, true)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 1304 then [(139, false), (230, false), (256, true)] else
  bif i == 1305 then [(139, false), (231, false), (257, true)] else
  bif i == 1306 then [(139, false), (232, false), (258, true)] else
  bif i == 1307 then [(140, false), (240, true)] else
  bif i == 1308 then [(140, false), (214, false), (241, true)] else
  bif i == 1309 then [(140, false), (215, false), (242, true)] else
  bif i == 1310 then [(140, false), (216, false), (243, true)] else
  bif i == 1311 then [(140, false), (217, false), (244, true)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1304 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 1312 then [(140, false), (218, false), (245, true)] else
  bif i == 1313 then [(140, false), (219, false), (246, true)] else
  bif i == 1314 then [(140, false), (220, false), (247, true)] else
  bif i == 1315 then [(140, false), (221, false), (248, true)] else
  bif i == 1316 then [(140, false), (222, false), (249, true)] else
  bif i == 1317 then [(140, false), (223, false), (250, true)] else
  bif i == 1318 then [(140, false), (224, false), (251, true)] else
  bif i == 1319 then [(140, false), (225, false), (252, true)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 1320 then [(140, false), (226, false), (253, true)] else
  bif i == 1321 then [(140, false), (227, false), (254, true)] else
  bif i == 1322 then [(140, false), (228, false), (255, true)] else
  bif i == 1323 then [(140, false), (229, false), (256, true)] else
  bif i == 1324 then [(140, false), (230, false), (257, true)] else
  bif i == 1325 then [(140, false), (231, false), (258, true)] else
  bif i == 1326 then [(140, false), (232, false)] else
  bif i == 1327 then [(141, false), (241, true)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1320 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 1328 then [(141, false), (214, false), (242, true)] else
  bif i == 1329 then [(141, false), (215, false), (243, true)] else
  bif i == 1330 then [(141, false), (216, false), (244, true)] else
  bif i == 1331 then [(141, false), (217, false), (245, true)] else
  bif i == 1332 then [(141, false), (218, false), (246, true)] else
  bif i == 1333 then [(141, false), (219, false), (247, true)] else
  bif i == 1334 then [(141, false), (220, false), (248, true)] else
  bif i == 1335 then [(141, false), (221, false), (249, true)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 1336 then [(141, false), (222, false), (250, true)] else
  bif i == 1337 then [(141, false), (223, false), (251, true)] else
  bif i == 1338 then [(141, false), (224, false), (252, true)] else
  bif i == 1339 then [(141, false), (225, false), (253, true)] else
  bif i == 1340 then [(141, false), (226, false), (254, true)] else
  bif i == 1341 then [(141, false), (227, false), (255, true)] else
  bif i == 1342 then [(141, false), (228, false), (256, true)] else
  bif i == 1343 then [(141, false), (229, false), (257, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1336 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1328 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 1344 then [(141, false), (230, false), (258, true)] else
  bif i == 1345 then [(141, false), (231, false)] else
  bif i == 1346 then [(142, false), (242, true)] else
  bif i == 1347 then [(142, false), (214, false), (243, true)] else
  bif i == 1348 then [(142, false), (215, false), (244, true)] else
  bif i == 1349 then [(142, false), (216, false), (245, true)] else
  bif i == 1350 then [(142, false), (217, false), (246, true)] else
  bif i == 1351 then [(142, false), (218, false), (247, true)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 1352 then [(142, false), (219, false), (248, true)] else
  bif i == 1353 then [(142, false), (220, false), (249, true)] else
  bif i == 1354 then [(142, false), (221, false), (250, true)] else
  bif i == 1355 then [(142, false), (222, false), (251, true)] else
  bif i == 1356 then [(142, false), (223, false), (252, true)] else
  bif i == 1357 then [(142, false), (224, false), (253, true)] else
  bif i == 1358 then [(142, false), (225, false), (254, true)] else
  bif i == 1359 then [(142, false), (226, false), (255, true)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1352 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 1360 then [(142, false), (227, false), (256, true)] else
  bif i == 1361 then [(142, false), (228, false), (257, true)] else
  bif i == 1362 then [(142, false), (229, false), (258, true)] else
  bif i == 1363 then [(142, false), (230, false)] else
  bif i == 1364 then [(143, false), (243, true)] else
  bif i == 1365 then [(143, false), (214, false), (244, true)] else
  bif i == 1366 then [(143, false), (215, false), (245, true)] else
  bif i == 1367 then [(143, false), (216, false), (246, true)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 1368 then [(143, false), (217, false), (247, true)] else
  bif i == 1369 then [(143, false), (218, false), (248, true)] else
  bif i == 1370 then [(143, false), (219, false), (249, true)] else
  bif i == 1371 then [(143, false), (220, false), (250, true)] else
  bif i == 1372 then [(143, false), (221, false), (251, true)] else
  bif i == 1373 then [(143, false), (222, false), (252, true)] else
  bif i == 1374 then [(143, false), (223, false), (253, true)] else
  bif i == 1375 then [(143, false), (224, false), (254, true)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1368 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1360 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 1376 then [(143, false), (225, false), (255, true)] else
  bif i == 1377 then [(143, false), (226, false), (256, true)] else
  bif i == 1378 then [(143, false), (227, false), (257, true)] else
  bif i == 1379 then [(143, false), (228, false), (258, true)] else
  bif i == 1380 then [(143, false), (229, false)] else
  bif i == 1381 then [(144, false), (244, true)] else
  bif i == 1382 then [(144, false), (214, false), (245, true)] else
  bif i == 1383 then [(144, false), (215, false), (246, true)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 1384 then [(144, false), (216, false), (247, true)] else
  bif i == 1385 then [(144, false), (217, false), (248, true)] else
  bif i == 1386 then [(144, false), (218, false), (249, true)] else
  bif i == 1387 then [(144, false), (219, false), (250, true)] else
  bif i == 1388 then [(144, false), (220, false), (251, true)] else
  bif i == 1389 then [(144, false), (221, false), (252, true)] else
  bif i == 1390 then [(144, false), (222, false), (253, true)] else
  bif i == 1391 then [(144, false), (223, false), (254, true)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1384 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 1392 then [(144, false), (224, false), (255, true)] else
  bif i == 1393 then [(144, false), (225, false), (256, true)] else
  bif i == 1394 then [(144, false), (226, false), (257, true)] else
  bif i == 1395 then [(144, false), (227, false), (258, true)] else
  bif i == 1396 then [(144, false), (228, false)] else
  bif i == 1397 then [(145, false), (245, true)] else
  bif i == 1398 then [(145, false), (214, false), (246, true)] else
  bif i == 1399 then [(145, false), (215, false), (247, true)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 1400 then [(145, false), (216, false), (248, true)] else
  bif i == 1401 then [(145, false), (217, false), (249, true)] else
  bif i == 1402 then [(145, false), (218, false), (250, true)] else
  bif i == 1403 then [(145, false), (219, false), (251, true)] else
  bif i == 1404 then [(145, false), (220, false), (252, true)] else
  bif i == 1405 then [(145, false), (221, false), (253, true)] else
  bif i == 1406 then [(145, false), (222, false), (254, true)] else
  bif i == 1407 then [(145, false), (223, false), (255, true)] else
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
  bif i == 1408 then [(145, false), (224, false), (256, true)] else
  bif i == 1409 then [(145, false), (225, false), (257, true)] else
  bif i == 1410 then [(145, false), (226, false), (258, true)] else
  bif i == 1411 then [(145, false), (227, false)] else
  bif i == 1412 then [(146, false), (246, true)] else
  bif i == 1413 then [(146, false), (214, false), (247, true)] else
  bif i == 1414 then [(146, false), (215, false), (248, true)] else
  bif i == 1415 then [(146, false), (216, false), (249, true)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 1416 then [(146, false), (217, false), (250, true)] else
  bif i == 1417 then [(146, false), (218, false), (251, true)] else
  bif i == 1418 then [(146, false), (219, false), (252, true)] else
  bif i == 1419 then [(146, false), (220, false), (253, true)] else
  bif i == 1420 then [(146, false), (221, false), (254, true)] else
  bif i == 1421 then [(146, false), (222, false), (255, true)] else
  bif i == 1422 then [(146, false), (223, false), (256, true)] else
  bif i == 1423 then [(146, false), (224, false), (257, true)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1416 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 1424 then [(146, false), (225, false), (258, true)] else
  bif i == 1425 then [(146, false), (226, false)] else
  bif i == 1426 then [(147, false), (247, true)] else
  bif i == 1427 then [(147, false), (214, false), (248, true)] else
  bif i == 1428 then [(147, false), (215, false), (249, true)] else
  bif i == 1429 then [(147, false), (216, false), (250, true)] else
  bif i == 1430 then [(147, false), (217, false), (251, true)] else
  bif i == 1431 then [(147, false), (218, false), (252, true)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 1432 then [(147, false), (219, false), (253, true)] else
  bif i == 1433 then [(147, false), (220, false), (254, true)] else
  bif i == 1434 then [(147, false), (221, false), (255, true)] else
  bif i == 1435 then [(147, false), (222, false), (256, true)] else
  bif i == 1436 then [(147, false), (223, false), (257, true)] else
  bif i == 1437 then [(147, false), (224, false), (258, true)] else
  bif i == 1438 then [(147, false), (225, false)] else
  bif i == 1439 then [(148, false), (248, true)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1432 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1424 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 1440 then [(148, false), (214, false), (249, true)] else
  bif i == 1441 then [(148, false), (215, false), (250, true)] else
  bif i == 1442 then [(148, false), (216, false), (251, true)] else
  bif i == 1443 then [(148, false), (217, false), (252, true)] else
  bif i == 1444 then [(148, false), (218, false), (253, true)] else
  bif i == 1445 then [(148, false), (219, false), (254, true)] else
  bif i == 1446 then [(148, false), (220, false), (255, true)] else
  bif i == 1447 then [(148, false), (221, false), (256, true)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 1448 then [(148, false), (222, false), (257, true)] else
  bif i == 1449 then [(148, false), (223, false), (258, true)] else
  bif i == 1450 then [(148, false), (224, false)] else
  bif i == 1451 then [(149, false), (249, true)] else
  bif i == 1452 then [(149, false), (214, false), (250, true)] else
  bif i == 1453 then [(149, false), (215, false), (251, true)] else
  bif i == 1454 then [(149, false), (216, false), (252, true)] else
  bif i == 1455 then [(149, false), (217, false), (253, true)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1448 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 1456 then [(149, false), (218, false), (254, true)] else
  bif i == 1457 then [(149, false), (219, false), (255, true)] else
  bif i == 1458 then [(149, false), (220, false), (256, true)] else
  bif i == 1459 then [(149, false), (221, false), (257, true)] else
  bif i == 1460 then [(149, false), (222, false), (258, true)] else
  bif i == 1461 then [(149, false), (223, false)] else
  bif i == 1462 then [(150, false), (250, true)] else
  bif i == 1463 then [(150, false), (214, false), (251, true)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 1464 then [(150, false), (215, false), (252, true)] else
  bif i == 1465 then [(150, false), (216, false), (253, true)] else
  bif i == 1466 then [(150, false), (217, false), (254, true)] else
  bif i == 1467 then [(150, false), (218, false), (255, true)] else
  bif i == 1468 then [(150, false), (219, false), (256, true)] else
  bif i == 1469 then [(150, false), (220, false), (257, true)] else
  bif i == 1470 then [(150, false), (221, false), (258, true)] else
  bif i == 1471 then [(150, false), (222, false)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1464 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 1456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 1472 then [(38, true), (259, true)] else
  bif i == 1473 then [(37, true), (259, true)] else
  bif i == 1474 then [(37, true), (38, true), (260, true)] else
  bif i == 1475 then [(40, true), (261, true)] else
  bif i == 1476 then [(39, true), (261, true)] else
  bif i == 1477 then [(39, true), (40, true), (262, true)] else
  bif i == 1478 then [(261, false), (263, true)] else
  bif i == 1479 then [(262, false), (264, true)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 1480 then [(259, false), (263, true)] else
  bif i == 1481 then [(259, false), (261, false), (264, true)] else
  bif i == 1482 then [(259, false), (262, false), (265, true)] else
  bif i == 1483 then [(260, false), (264, true)] else
  bif i == 1484 then [(260, false), (261, false), (265, true)] else
  bif i == 1485 then [(260, false), (262, false), (266, true)] else
  bif i == 1486 then [(42, true), (267, true)] else
  bif i == 1487 then [(41, true), (267, true)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 1488 then [(41, true), (42, true), (268, true)] else
  bif i == 1489 then [(45, true), (269, true)] else
  bif i == 1490 then [(44, true), (269, true)] else
  bif i == 1491 then [(44, true), (45, true), (270, true)] else
  bif i == 1492 then [(269, false), (271, true)] else
  bif i == 1493 then [(270, false), (272, true)] else
  bif i == 1494 then [(43, true), (271, true)] else
  bif i == 1495 then [(43, true), (269, false), (272, true)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(43, true), (270, false), (273, true)] else
  bif i == 1497 then [(271, false), (274, true)] else
  bif i == 1498 then [(272, false), (275, true)] else
  bif i == 1499 then [(273, false), (276, true)] else
  bif i == 1500 then [(267, false), (274, true)] else
  bif i == 1501 then [(267, false), (271, false), (275, true)] else
  bif i == 1502 then [(267, false), (272, false), (276, true)] else
  bif i == 1503 then [(267, false), (273, false), (277, true)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 1504 then [(268, false), (275, true)] else
  bif i == 1505 then [(268, false), (271, false), (276, true)] else
  bif i == 1506 then [(268, false), (272, false), (277, true)] else
  bif i == 1507 then [(268, false), (273, false), (278, true)] else
  bif i == 1508 then [(274, false), (279, true)] else
  bif i == 1509 then [(275, false), (280, true)] else
  bif i == 1510 then [(276, false), (281, true)] else
  bif i == 1511 then [(277, false), (282, true)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 1512 then [(278, false), (283, true)] else
  bif i == 1513 then [(263, false), (279, true)] else
  bif i == 1514 then [(263, false), (274, false), (280, true)] else
  bif i == 1515 then [(263, false), (275, false), (281, true)] else
  bif i == 1516 then [(263, false), (276, false), (282, true)] else
  bif i == 1517 then [(263, false), (277, false), (283, true)] else
  bif i == 1518 then [(263, false), (278, false), (284, true)] else
  bif i == 1519 then [(264, false), (280, true)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 1520 then [(264, false), (274, false), (281, true)] else
  bif i == 1521 then [(264, false), (275, false), (282, true)] else
  bif i == 1522 then [(264, false), (276, false), (283, true)] else
  bif i == 1523 then [(264, false), (277, false), (284, true)] else
  bif i == 1524 then [(264, false), (278, false), (285, true)] else
  bif i == 1525 then [(265, false), (281, true)] else
  bif i == 1526 then [(265, false), (274, false), (282, true)] else
  bif i == 1527 then [(265, false), (275, false), (283, true)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 1528 then [(265, false), (276, false), (284, true)] else
  bif i == 1529 then [(265, false), (277, false), (285, true)] else
  bif i == 1530 then [(265, false), (278, false), (286, true)] else
  bif i == 1531 then [(266, false), (282, true)] else
  bif i == 1532 then [(266, false), (274, false), (283, true)] else
  bif i == 1533 then [(266, false), (275, false), (284, true)] else
  bif i == 1534 then [(266, false), (276, false), (285, true)] else
  bif i == 1535 then [(266, false), (277, false), (286, true)] else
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
  bif i == 1536 then [(266, false), (278, false), (287, true)] else
  bif i == 1537 then [(47, true), (288, true)] else
  bif i == 1538 then [(46, true), (288, true)] else
  bif i == 1539 then [(46, true), (47, true), (289, true)] else
  bif i == 1540 then [(50, true), (290, true)] else
  bif i == 1541 then [(49, true), (290, true)] else
  bif i == 1542 then [(49, true), (50, true), (291, true)] else
  bif i == 1543 then [(290, false), (292, true)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1544 then [(291, false), (293, true)] else
  bif i == 1545 then [(48, true), (292, true)] else
  bif i == 1546 then [(48, true), (290, false), (293, true)] else
  bif i == 1547 then [(48, true), (291, false), (294, true)] else
  bif i == 1548 then [(292, false), (295, true)] else
  bif i == 1549 then [(293, false), (296, true)] else
  bif i == 1550 then [(294, false), (297, true)] else
  bif i == 1551 then [(288, false), (295, true)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1544 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1552 then [(288, false), (292, false), (296, true)] else
  bif i == 1553 then [(288, false), (293, false), (297, true)] else
  bif i == 1554 then [(288, false), (294, false), (298, true)] else
  bif i == 1555 then [(289, false), (296, true)] else
  bif i == 1556 then [(289, false), (292, false), (297, true)] else
  bif i == 1557 then [(289, false), (293, false), (298, true)] else
  bif i == 1558 then [(289, false), (294, false), (299, true)] else
  bif i == 1559 then [(52, true), (300, true)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1560 then [(51, true), (300, true)] else
  bif i == 1561 then [(51, true), (52, true), (301, true)] else
  bif i == 1562 then [(55, true), (302, true)] else
  bif i == 1563 then [(54, true), (302, true)] else
  bif i == 1564 then [(54, true), (55, true), (303, true)] else
  bif i == 1565 then [(302, false), (304, true)] else
  bif i == 1566 then [(303, false), (305, true)] else
  bif i == 1567 then [(53, true), (304, true)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1560 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1568 then [(53, true), (302, false), (305, true)] else
  bif i == 1569 then [(53, true), (303, false), (306, true)] else
  bif i == 1570 then [(304, false), (307, true)] else
  bif i == 1571 then [(305, false), (308, true)] else
  bif i == 1572 then [(306, false), (309, true)] else
  bif i == 1573 then [(300, false), (307, true)] else
  bif i == 1574 then [(300, false), (304, false), (308, true)] else
  bif i == 1575 then [(300, false), (305, false), (309, true)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1576 then [(300, false), (306, false), (310, true)] else
  bif i == 1577 then [(301, false), (308, true)] else
  bif i == 1578 then [(301, false), (304, false), (309, true)] else
  bif i == 1579 then [(301, false), (305, false), (310, true)] else
  bif i == 1580 then [(301, false), (306, false), (311, true)] else
  bif i == 1581 then [(307, false), (312, true)] else
  bif i == 1582 then [(308, false), (313, true)] else
  bif i == 1583 then [(309, false), (314, true)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1576 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1584 then [(310, false), (315, true)] else
  bif i == 1585 then [(311, false), (316, true)] else
  bif i == 1586 then [(295, false), (312, true)] else
  bif i == 1587 then [(295, false), (307, false), (313, true)] else
  bif i == 1588 then [(295, false), (308, false), (314, true)] else
  bif i == 1589 then [(295, false), (309, false), (315, true)] else
  bif i == 1590 then [(295, false), (310, false), (316, true)] else
  bif i == 1591 then [(295, false), (311, false), (317, true)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1592 then [(296, false), (313, true)] else
  bif i == 1593 then [(296, false), (307, false), (314, true)] else
  bif i == 1594 then [(296, false), (308, false), (315, true)] else
  bif i == 1595 then [(296, false), (309, false), (316, true)] else
  bif i == 1596 then [(296, false), (310, false), (317, true)] else
  bif i == 1597 then [(296, false), (311, false), (318, true)] else
  bif i == 1598 then [(297, false), (314, true)] else
  bif i == 1599 then [(297, false), (307, false), (315, true)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1584 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1600 then [(297, false), (308, false), (316, true)] else
  bif i == 1601 then [(297, false), (309, false), (317, true)] else
  bif i == 1602 then [(297, false), (310, false), (318, true)] else
  bif i == 1603 then [(297, false), (311, false), (319, true)] else
  bif i == 1604 then [(298, false), (315, true)] else
  bif i == 1605 then [(298, false), (307, false), (316, true)] else
  bif i == 1606 then [(298, false), (308, false), (317, true)] else
  bif i == 1607 then [(298, false), (309, false), (318, true)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1608 then [(298, false), (310, false), (319, true)] else
  bif i == 1609 then [(298, false), (311, false), (320, true)] else
  bif i == 1610 then [(299, false), (316, true)] else
  bif i == 1611 then [(299, false), (307, false), (317, true)] else
  bif i == 1612 then [(299, false), (308, false), (318, true)] else
  bif i == 1613 then [(299, false), (309, false), (319, true)] else
  bif i == 1614 then [(299, false), (310, false), (320, true)] else
  bif i == 1615 then [(299, false), (311, false), (321, true)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1608 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1616 then [(312, false), (322, true)] else
  bif i == 1617 then [(313, false), (323, true)] else
  bif i == 1618 then [(314, false), (324, true)] else
  bif i == 1619 then [(315, false), (325, true)] else
  bif i == 1620 then [(316, false), (326, true)] else
  bif i == 1621 then [(317, false), (327, true)] else
  bif i == 1622 then [(318, false), (328, true)] else
  bif i == 1623 then [(319, false), (329, true)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1624 then [(320, false), (330, true)] else
  bif i == 1625 then [(321, false), (331, true)] else
  bif i == 1626 then [(279, false), (322, true)] else
  bif i == 1627 then [(279, false), (312, false), (323, true)] else
  bif i == 1628 then [(279, false), (313, false), (324, true)] else
  bif i == 1629 then [(279, false), (314, false), (325, true)] else
  bif i == 1630 then [(279, false), (315, false), (326, true)] else
  bif i == 1631 then [(279, false), (316, false), (327, true)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1624 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1616 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1632 then [(279, false), (317, false), (328, true)] else
  bif i == 1633 then [(279, false), (318, false), (329, true)] else
  bif i == 1634 then [(279, false), (319, false), (330, true)] else
  bif i == 1635 then [(279, false), (320, false), (331, true)] else
  bif i == 1636 then [(279, false), (321, false), (332, true)] else
  bif i == 1637 then [(280, false), (323, true)] else
  bif i == 1638 then [(280, false), (312, false), (324, true)] else
  bif i == 1639 then [(280, false), (313, false), (325, true)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1640 then [(280, false), (314, false), (326, true)] else
  bif i == 1641 then [(280, false), (315, false), (327, true)] else
  bif i == 1642 then [(280, false), (316, false), (328, true)] else
  bif i == 1643 then [(280, false), (317, false), (329, true)] else
  bif i == 1644 then [(280, false), (318, false), (330, true)] else
  bif i == 1645 then [(280, false), (319, false), (331, true)] else
  bif i == 1646 then [(280, false), (320, false), (332, true)] else
  bif i == 1647 then [(280, false), (321, false), (333, true)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1640 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1648 then [(281, false), (324, true)] else
  bif i == 1649 then [(281, false), (312, false), (325, true)] else
  bif i == 1650 then [(281, false), (313, false), (326, true)] else
  bif i == 1651 then [(281, false), (314, false), (327, true)] else
  bif i == 1652 then [(281, false), (315, false), (328, true)] else
  bif i == 1653 then [(281, false), (316, false), (329, true)] else
  bif i == 1654 then [(281, false), (317, false), (330, true)] else
  bif i == 1655 then [(281, false), (318, false), (331, true)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1656 then [(281, false), (319, false), (332, true)] else
  bif i == 1657 then [(281, false), (320, false), (333, true)] else
  bif i == 1658 then [(281, false), (321, false), (334, true)] else
  bif i == 1659 then [(282, false), (325, true)] else
  bif i == 1660 then [(282, false), (312, false), (326, true)] else
  bif i == 1661 then [(282, false), (313, false), (327, true)] else
  bif i == 1662 then [(282, false), (314, false), (328, true)] else
  bif i == 1663 then [(282, false), (315, false), (329, true)] else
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
  bif i == 1664 then [(282, false), (316, false), (330, true)] else
  bif i == 1665 then [(282, false), (317, false), (331, true)] else
  bif i == 1666 then [(282, false), (318, false), (332, true)] else
  bif i == 1667 then [(282, false), (319, false), (333, true)] else
  bif i == 1668 then [(282, false), (320, false), (334, true)] else
  bif i == 1669 then [(282, false), (321, false), (335, true)] else
  bif i == 1670 then [(283, false), (326, true)] else
  bif i == 1671 then [(283, false), (312, false), (327, true)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1672 then [(283, false), (313, false), (328, true)] else
  bif i == 1673 then [(283, false), (314, false), (329, true)] else
  bif i == 1674 then [(283, false), (315, false), (330, true)] else
  bif i == 1675 then [(283, false), (316, false), (331, true)] else
  bif i == 1676 then [(283, false), (317, false), (332, true)] else
  bif i == 1677 then [(283, false), (318, false), (333, true)] else
  bif i == 1678 then [(283, false), (319, false), (334, true)] else
  bif i == 1679 then [(283, false), (320, false), (335, true)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1672 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1680 then [(283, false), (321, false), (336, true)] else
  bif i == 1681 then [(284, false), (327, true)] else
  bif i == 1682 then [(284, false), (312, false), (328, true)] else
  bif i == 1683 then [(284, false), (313, false), (329, true)] else
  bif i == 1684 then [(284, false), (314, false), (330, true)] else
  bif i == 1685 then [(284, false), (315, false), (331, true)] else
  bif i == 1686 then [(284, false), (316, false), (332, true)] else
  bif i == 1687 then [(284, false), (317, false), (333, true)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1688 then [(284, false), (318, false), (334, true)] else
  bif i == 1689 then [(284, false), (319, false), (335, true)] else
  bif i == 1690 then [(284, false), (320, false), (336, true)] else
  bif i == 1691 then [(284, false), (321, false), (337, true)] else
  bif i == 1692 then [(285, false), (328, true)] else
  bif i == 1693 then [(285, false), (312, false), (329, true)] else
  bif i == 1694 then [(285, false), (313, false), (330, true)] else
  bif i == 1695 then [(285, false), (314, false), (331, true)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1680 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1696 then [(285, false), (315, false), (332, true)] else
  bif i == 1697 then [(285, false), (316, false), (333, true)] else
  bif i == 1698 then [(285, false), (317, false), (334, true)] else
  bif i == 1699 then [(285, false), (318, false), (335, true)] else
  bif i == 1700 then [(285, false), (319, false), (336, true)] else
  bif i == 1701 then [(285, false), (320, false), (337, true)] else
  bif i == 1702 then [(285, false), (321, false), (338, true)] else
  bif i == 1703 then [(286, false), (329, true)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1704 then [(286, false), (312, false), (330, true)] else
  bif i == 1705 then [(286, false), (313, false), (331, true)] else
  bif i == 1706 then [(286, false), (314, false), (332, true)] else
  bif i == 1707 then [(286, false), (315, false), (333, true)] else
  bif i == 1708 then [(286, false), (316, false), (334, true)] else
  bif i == 1709 then [(286, false), (317, false), (335, true)] else
  bif i == 1710 then [(286, false), (318, false), (336, true)] else
  bif i == 1711 then [(286, false), (319, false), (337, true)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1704 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1712 then [(286, false), (320, false), (338, true)] else
  bif i == 1713 then [(286, false), (321, false), (339, true)] else
  bif i == 1714 then [(287, false), (330, true)] else
  bif i == 1715 then [(287, false), (312, false), (331, true)] else
  bif i == 1716 then [(287, false), (313, false), (332, true)] else
  bif i == 1717 then [(287, false), (314, false), (333, true)] else
  bif i == 1718 then [(287, false), (315, false), (334, true)] else
  bif i == 1719 then [(287, false), (316, false), (335, true)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1720 then [(287, false), (317, false), (336, true)] else
  bif i == 1721 then [(287, false), (318, false), (337, true)] else
  bif i == 1722 then [(287, false), (319, false), (338, true)] else
  bif i == 1723 then [(287, false), (320, false), (339, true)] else
  bif i == 1724 then [(287, false), (321, false), (340, true)] else
  bif i == 1725 then [(57, true), (341, true)] else
  bif i == 1726 then [(56, true), (341, true)] else
  bif i == 1727 then [(56, true), (57, true), (342, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1720 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1712 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1696 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1728 then [(59, true), (343, true)] else
  bif i == 1729 then [(58, true), (343, true)] else
  bif i == 1730 then [(58, true), (59, true), (344, true)] else
  bif i == 1731 then [(343, false), (345, true)] else
  bif i == 1732 then [(344, false), (346, true)] else
  bif i == 1733 then [(341, false), (345, true)] else
  bif i == 1734 then [(341, false), (343, false), (346, true)] else
  bif i == 1735 then [(341, false), (344, false), (347, true)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1736 then [(342, false), (346, true)] else
  bif i == 1737 then [(342, false), (343, false), (347, true)] else
  bif i == 1738 then [(342, false), (344, false), (348, true)] else
  bif i == 1739 then [(61, true), (349, true)] else
  bif i == 1740 then [(60, true), (349, true)] else
  bif i == 1741 then [(60, true), (61, true), (350, true)] else
  bif i == 1742 then [(64, true), (351, true)] else
  bif i == 1743 then [(63, true), (351, true)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1744 then [(63, true), (64, true), (352, true)] else
  bif i == 1745 then [(351, false), (353, true)] else
  bif i == 1746 then [(352, false), (354, true)] else
  bif i == 1747 then [(62, true), (353, true)] else
  bif i == 1748 then [(62, true), (351, false), (354, true)] else
  bif i == 1749 then [(62, true), (352, false), (355, true)] else
  bif i == 1750 then [(353, false), (356, true)] else
  bif i == 1751 then [(354, false), (357, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1752 then [(355, false), (358, true)] else
  bif i == 1753 then [(349, false), (356, true)] else
  bif i == 1754 then [(349, false), (353, false), (357, true)] else
  bif i == 1755 then [(349, false), (354, false), (358, true)] else
  bif i == 1756 then [(349, false), (355, false), (359, true)] else
  bif i == 1757 then [(350, false), (357, true)] else
  bif i == 1758 then [(350, false), (353, false), (358, true)] else
  bif i == 1759 then [(350, false), (354, false), (359, true)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1752 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1760 then [(350, false), (355, false), (360, true)] else
  bif i == 1761 then [(356, false), (361, true)] else
  bif i == 1762 then [(357, false), (362, true)] else
  bif i == 1763 then [(358, false), (363, true)] else
  bif i == 1764 then [(359, false), (364, true)] else
  bif i == 1765 then [(360, false), (365, true)] else
  bif i == 1766 then [(345, false), (361, true)] else
  bif i == 1767 then [(345, false), (356, false), (362, true)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1768 then [(345, false), (357, false), (363, true)] else
  bif i == 1769 then [(345, false), (358, false), (364, true)] else
  bif i == 1770 then [(345, false), (359, false), (365, true)] else
  bif i == 1771 then [(345, false), (360, false), (366, true)] else
  bif i == 1772 then [(346, false), (362, true)] else
  bif i == 1773 then [(346, false), (356, false), (363, true)] else
  bif i == 1774 then [(346, false), (357, false), (364, true)] else
  bif i == 1775 then [(346, false), (358, false), (365, true)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1768 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1776 then [(346, false), (359, false), (366, true)] else
  bif i == 1777 then [(346, false), (360, false), (367, true)] else
  bif i == 1778 then [(347, false), (363, true)] else
  bif i == 1779 then [(347, false), (356, false), (364, true)] else
  bif i == 1780 then [(347, false), (357, false), (365, true)] else
  bif i == 1781 then [(347, false), (358, false), (366, true)] else
  bif i == 1782 then [(347, false), (359, false), (367, true)] else
  bif i == 1783 then [(347, false), (360, false), (368, true)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1784 then [(348, false), (364, true)] else
  bif i == 1785 then [(348, false), (356, false), (365, true)] else
  bif i == 1786 then [(348, false), (357, false), (366, true)] else
  bif i == 1787 then [(348, false), (358, false), (367, true)] else
  bif i == 1788 then [(348, false), (359, false), (368, true)] else
  bif i == 1789 then [(348, false), (360, false), (369, true)] else
  bif i == 1790 then [(66, true), (370, true)] else
  bif i == 1791 then [(65, true), (370, true)] else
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
  bif i == 1792 then [(65, true), (66, true), (371, true)] else
  bif i == 1793 then [(69, true), (372, true)] else
  bif i == 1794 then [(68, true), (372, true)] else
  bif i == 1795 then [(68, true), (69, true), (373, true)] else
  bif i == 1796 then [(372, false), (374, true)] else
  bif i == 1797 then [(373, false), (375, true)] else
  bif i == 1798 then [(67, true), (374, true)] else
  bif i == 1799 then [(67, true), (372, false), (375, true)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(67, true), (373, false), (376, true)] else
  bif i == 1801 then [(374, false), (377, true)] else
  bif i == 1802 then [(375, false), (378, true)] else
  bif i == 1803 then [(376, false), (379, true)] else
  bif i == 1804 then [(370, false), (377, true)] else
  bif i == 1805 then [(370, false), (374, false), (378, true)] else
  bif i == 1806 then [(370, false), (375, false), (379, true)] else
  bif i == 1807 then [(370, false), (376, false), (380, true)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1808 then [(371, false), (378, true)] else
  bif i == 1809 then [(371, false), (374, false), (379, true)] else
  bif i == 1810 then [(371, false), (375, false), (380, true)] else
  bif i == 1811 then [(371, false), (376, false), (381, true)] else
  bif i == 1812 then [(71, true), (382, true)] else
  bif i == 1813 then [(70, true), (382, true)] else
  bif i == 1814 then [(70, true), (71, true), (383, true)] else
  bif i == 1815 then [(74, true), (384, true)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1816 then [(73, true), (384, true)] else
  bif i == 1817 then [(73, true), (74, true), (385, true)] else
  bif i == 1818 then [(384, false), (386, true)] else
  bif i == 1819 then [(385, false), (387, true)] else
  bif i == 1820 then [(72, true), (386, true)] else
  bif i == 1821 then [(72, true), (384, false), (387, true)] else
  bif i == 1822 then [(72, true), (385, false), (388, true)] else
  bif i == 1823 then [(386, false), (389, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1816 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1824 then [(387, false), (390, true)] else
  bif i == 1825 then [(388, false), (391, true)] else
  bif i == 1826 then [(382, false), (389, true)] else
  bif i == 1827 then [(382, false), (386, false), (390, true)] else
  bif i == 1828 then [(382, false), (387, false), (391, true)] else
  bif i == 1829 then [(382, false), (388, false), (392, true)] else
  bif i == 1830 then [(383, false), (390, true)] else
  bif i == 1831 then [(383, false), (386, false), (391, true)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1832 then [(383, false), (387, false), (392, true)] else
  bif i == 1833 then [(383, false), (388, false), (393, true)] else
  bif i == 1834 then [(389, false), (394, true)] else
  bif i == 1835 then [(390, false), (395, true)] else
  bif i == 1836 then [(391, false), (396, true)] else
  bif i == 1837 then [(392, false), (397, true)] else
  bif i == 1838 then [(393, false), (398, true)] else
  bif i == 1839 then [(377, false), (394, true)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1832 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1840 then [(377, false), (389, false), (395, true)] else
  bif i == 1841 then [(377, false), (390, false), (396, true)] else
  bif i == 1842 then [(377, false), (391, false), (397, true)] else
  bif i == 1843 then [(377, false), (392, false), (398, true)] else
  bif i == 1844 then [(377, false), (393, false), (399, true)] else
  bif i == 1845 then [(378, false), (395, true)] else
  bif i == 1846 then [(378, false), (389, false), (396, true)] else
  bif i == 1847 then [(378, false), (390, false), (397, true)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1848 then [(378, false), (391, false), (398, true)] else
  bif i == 1849 then [(378, false), (392, false), (399, true)] else
  bif i == 1850 then [(378, false), (393, false), (400, true)] else
  bif i == 1851 then [(379, false), (396, true)] else
  bif i == 1852 then [(379, false), (389, false), (397, true)] else
  bif i == 1853 then [(379, false), (390, false), (398, true)] else
  bif i == 1854 then [(379, false), (391, false), (399, true)] else
  bif i == 1855 then [(379, false), (392, false), (400, true)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1848 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1840 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1856 then [(379, false), (393, false), (401, true)] else
  bif i == 1857 then [(380, false), (397, true)] else
  bif i == 1858 then [(380, false), (389, false), (398, true)] else
  bif i == 1859 then [(380, false), (390, false), (399, true)] else
  bif i == 1860 then [(380, false), (391, false), (400, true)] else
  bif i == 1861 then [(380, false), (392, false), (401, true)] else
  bif i == 1862 then [(380, false), (393, false), (402, true)] else
  bif i == 1863 then [(381, false), (398, true)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(381, false), (389, false), (399, true)] else
  bif i == 1865 then [(381, false), (390, false), (400, true)] else
  bif i == 1866 then [(381, false), (391, false), (401, true)] else
  bif i == 1867 then [(381, false), (392, false), (402, true)] else
  bif i == 1868 then [(381, false), (393, false), (403, true)] else
  bif i == 1869 then [(394, false), (404, true)] else
  bif i == 1870 then [(395, false), (405, true)] else
  bif i == 1871 then [(396, false), (406, true)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1872 then [(397, false), (407, true)] else
  bif i == 1873 then [(398, false), (408, true)] else
  bif i == 1874 then [(399, false), (409, true)] else
  bif i == 1875 then [(400, false), (410, true)] else
  bif i == 1876 then [(401, false), (411, true)] else
  bif i == 1877 then [(402, false), (412, true)] else
  bif i == 1878 then [(403, false), (413, true)] else
  bif i == 1879 then [(361, false), (404, true)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1880 then [(361, false), (394, false), (405, true)] else
  bif i == 1881 then [(361, false), (395, false), (406, true)] else
  bif i == 1882 then [(361, false), (396, false), (407, true)] else
  bif i == 1883 then [(361, false), (397, false), (408, true)] else
  bif i == 1884 then [(361, false), (398, false), (409, true)] else
  bif i == 1885 then [(361, false), (399, false), (410, true)] else
  bif i == 1886 then [(361, false), (400, false), (411, true)] else
  bif i == 1887 then [(361, false), (401, false), (412, true)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1880 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1888 then [(361, false), (402, false), (413, true)] else
  bif i == 1889 then [(361, false), (403, false), (414, true)] else
  bif i == 1890 then [(362, false), (405, true)] else
  bif i == 1891 then [(362, false), (394, false), (406, true)] else
  bif i == 1892 then [(362, false), (395, false), (407, true)] else
  bif i == 1893 then [(362, false), (396, false), (408, true)] else
  bif i == 1894 then [(362, false), (397, false), (409, true)] else
  bif i == 1895 then [(362, false), (398, false), (410, true)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1896 then [(362, false), (399, false), (411, true)] else
  bif i == 1897 then [(362, false), (400, false), (412, true)] else
  bif i == 1898 then [(362, false), (401, false), (413, true)] else
  bif i == 1899 then [(362, false), (402, false), (414, true)] else
  bif i == 1900 then [(362, false), (403, false), (415, true)] else
  bif i == 1901 then [(363, false), (406, true)] else
  bif i == 1902 then [(363, false), (394, false), (407, true)] else
  bif i == 1903 then [(363, false), (395, false), (408, true)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1896 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1904 then [(363, false), (396, false), (409, true)] else
  bif i == 1905 then [(363, false), (397, false), (410, true)] else
  bif i == 1906 then [(363, false), (398, false), (411, true)] else
  bif i == 1907 then [(363, false), (399, false), (412, true)] else
  bif i == 1908 then [(363, false), (400, false), (413, true)] else
  bif i == 1909 then [(363, false), (401, false), (414, true)] else
  bif i == 1910 then [(363, false), (402, false), (415, true)] else
  bif i == 1911 then [(363, false), (403, false), (416, true)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1912 then [(364, false), (407, true)] else
  bif i == 1913 then [(364, false), (394, false), (408, true)] else
  bif i == 1914 then [(364, false), (395, false), (409, true)] else
  bif i == 1915 then [(364, false), (396, false), (410, true)] else
  bif i == 1916 then [(364, false), (397, false), (411, true)] else
  bif i == 1917 then [(364, false), (398, false), (412, true)] else
  bif i == 1918 then [(364, false), (399, false), (413, true)] else
  bif i == 1919 then [(364, false), (400, false), (414, true)] else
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
  bif i == 1920 then [(364, false), (401, false), (415, true)] else
  bif i == 1921 then [(364, false), (402, false), (416, true)] else
  bif i == 1922 then [(364, false), (403, false), (417, true)] else
  bif i == 1923 then [(365, false), (408, true)] else
  bif i == 1924 then [(365, false), (394, false), (409, true)] else
  bif i == 1925 then [(365, false), (395, false), (410, true)] else
  bif i == 1926 then [(365, false), (396, false), (411, true)] else
  bif i == 1927 then [(365, false), (397, false), (412, true)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1928 then [(365, false), (398, false), (413, true)] else
  bif i == 1929 then [(365, false), (399, false), (414, true)] else
  bif i == 1930 then [(365, false), (400, false), (415, true)] else
  bif i == 1931 then [(365, false), (401, false), (416, true)] else
  bif i == 1932 then [(365, false), (402, false), (417, true)] else
  bif i == 1933 then [(365, false), (403, false), (418, true)] else
  bif i == 1934 then [(366, false), (409, true)] else
  bif i == 1935 then [(366, false), (394, false), (410, true)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1928 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1936 then [(366, false), (395, false), (411, true)] else
  bif i == 1937 then [(366, false), (396, false), (412, true)] else
  bif i == 1938 then [(366, false), (397, false), (413, true)] else
  bif i == 1939 then [(366, false), (398, false), (414, true)] else
  bif i == 1940 then [(366, false), (399, false), (415, true)] else
  bif i == 1941 then [(366, false), (400, false), (416, true)] else
  bif i == 1942 then [(366, false), (401, false), (417, true)] else
  bif i == 1943 then [(366, false), (402, false), (418, true)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1944 then [(366, false), (403, false), (419, true)] else
  bif i == 1945 then [(367, false), (410, true)] else
  bif i == 1946 then [(367, false), (394, false), (411, true)] else
  bif i == 1947 then [(367, false), (395, false), (412, true)] else
  bif i == 1948 then [(367, false), (396, false), (413, true)] else
  bif i == 1949 then [(367, false), (397, false), (414, true)] else
  bif i == 1950 then [(367, false), (398, false), (415, true)] else
  bif i == 1951 then [(367, false), (399, false), (416, true)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1944 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1936 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1952 then [(367, false), (400, false), (417, true)] else
  bif i == 1953 then [(367, false), (401, false), (418, true)] else
  bif i == 1954 then [(367, false), (402, false), (419, true)] else
  bif i == 1955 then [(367, false), (403, false), (420, true)] else
  bif i == 1956 then [(368, false), (411, true)] else
  bif i == 1957 then [(368, false), (394, false), (412, true)] else
  bif i == 1958 then [(368, false), (395, false), (413, true)] else
  bif i == 1959 then [(368, false), (396, false), (414, true)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1960 then [(368, false), (397, false), (415, true)] else
  bif i == 1961 then [(368, false), (398, false), (416, true)] else
  bif i == 1962 then [(368, false), (399, false), (417, true)] else
  bif i == 1963 then [(368, false), (400, false), (418, true)] else
  bif i == 1964 then [(368, false), (401, false), (419, true)] else
  bif i == 1965 then [(368, false), (402, false), (420, true)] else
  bif i == 1966 then [(368, false), (403, false), (421, true)] else
  bif i == 1967 then [(369, false), (412, true)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1960 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1968 then [(369, false), (394, false), (413, true)] else
  bif i == 1969 then [(369, false), (395, false), (414, true)] else
  bif i == 1970 then [(369, false), (396, false), (415, true)] else
  bif i == 1971 then [(369, false), (397, false), (416, true)] else
  bif i == 1972 then [(369, false), (398, false), (417, true)] else
  bif i == 1973 then [(369, false), (399, false), (418, true)] else
  bif i == 1974 then [(369, false), (400, false), (419, true)] else
  bif i == 1975 then [(369, false), (401, false), (420, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1976 then [(369, false), (402, false), (421, true)] else
  bif i == 1977 then [(369, false), (403, false), (422, true)] else
  bif i == 1978 then [(404, false), (423, true)] else
  bif i == 1979 then [(405, false), (424, true)] else
  bif i == 1980 then [(406, false), (425, true)] else
  bif i == 1981 then [(407, false), (426, true)] else
  bif i == 1982 then [(408, false), (427, true)] else
  bif i == 1983 then [(409, false), (428, true)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1952 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1984 then [(410, false), (429, true)] else
  bif i == 1985 then [(411, false), (430, true)] else
  bif i == 1986 then [(412, false), (431, true)] else
  bif i == 1987 then [(413, false), (432, true)] else
  bif i == 1988 then [(414, false), (433, true)] else
  bif i == 1989 then [(415, false), (434, true)] else
  bif i == 1990 then [(416, false), (435, true)] else
  bif i == 1991 then [(417, false), (436, true)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1992 then [(418, false), (437, true)] else
  bif i == 1993 then [(419, false), (438, true)] else
  bif i == 1994 then [(420, false), (439, true)] else
  bif i == 1995 then [(421, false), (440, true)] else
  bif i == 1996 then [(422, false), (441, true)] else
  bif i == 1997 then [(322, false), (423, true)] else
  bif i == 1998 then [(322, false), (404, false), (424, true)] else
  bif i == 1999 then [(322, false), (405, false), (425, true)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1992 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 2000 then [(322, false), (406, false), (426, true)] else
  bif i == 2001 then [(322, false), (407, false), (427, true)] else
  bif i == 2002 then [(322, false), (408, false), (428, true)] else
  bif i == 2003 then [(322, false), (409, false), (429, true)] else
  bif i == 2004 then [(322, false), (410, false), (430, true)] else
  bif i == 2005 then [(322, false), (411, false), (431, true)] else
  bif i == 2006 then [(322, false), (412, false), (432, true)] else
  bif i == 2007 then [(322, false), (413, false), (433, true)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 2008 then [(322, false), (414, false), (434, true)] else
  bif i == 2009 then [(322, false), (415, false), (435, true)] else
  bif i == 2010 then [(322, false), (416, false), (436, true)] else
  bif i == 2011 then [(322, false), (417, false), (437, true)] else
  bif i == 2012 then [(322, false), (418, false), (438, true)] else
  bif i == 2013 then [(322, false), (419, false), (439, true)] else
  bif i == 2014 then [(322, false), (420, false), (440, true)] else
  bif i == 2015 then [(322, false), (421, false), (441, true)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2008 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2000 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 2016 then [(322, false), (422, false), (442, true)] else
  bif i == 2017 then [(323, false), (424, true)] else
  bif i == 2018 then [(323, false), (404, false), (425, true)] else
  bif i == 2019 then [(323, false), (405, false), (426, true)] else
  bif i == 2020 then [(323, false), (406, false), (427, true)] else
  bif i == 2021 then [(323, false), (407, false), (428, true)] else
  bif i == 2022 then [(323, false), (408, false), (429, true)] else
  bif i == 2023 then [(323, false), (409, false), (430, true)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 2024 then [(323, false), (410, false), (431, true)] else
  bif i == 2025 then [(323, false), (411, false), (432, true)] else
  bif i == 2026 then [(323, false), (412, false), (433, true)] else
  bif i == 2027 then [(323, false), (413, false), (434, true)] else
  bif i == 2028 then [(323, false), (414, false), (435, true)] else
  bif i == 2029 then [(323, false), (415, false), (436, true)] else
  bif i == 2030 then [(323, false), (416, false), (437, true)] else
  bif i == 2031 then [(323, false), (417, false), (438, true)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 2032 then [(323, false), (418, false), (439, true)] else
  bif i == 2033 then [(323, false), (419, false), (440, true)] else
  bif i == 2034 then [(323, false), (420, false), (441, true)] else
  bif i == 2035 then [(323, false), (421, false), (442, true)] else
  bif i == 2036 then [(323, false), (422, false), (443, true)] else
  bif i == 2037 then [(324, false), (425, true)] else
  bif i == 2038 then [(324, false), (404, false), (426, true)] else
  bif i == 2039 then [(324, false), (405, false), (427, true)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 2040 then [(324, false), (406, false), (428, true)] else
  bif i == 2041 then [(324, false), (407, false), (429, true)] else
  bif i == 2042 then [(324, false), (408, false), (430, true)] else
  bif i == 2043 then [(324, false), (409, false), (431, true)] else
  bif i == 2044 then [(324, false), (410, false), (432, true)] else
  bif i == 2045 then [(324, false), (411, false), (433, true)] else
  bif i == 2046 then [(324, false), (412, false), (434, true)] else
  bif i == 2047 then [(324, false), (413, false), (435, true)] else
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

end Erdos142Kernel.Wave4R75B48Data1

module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave3R35Certificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  []

noncomputable def databaseLLLLLLLLR (i : Nat) : Clause :=
  bif i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  bif i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  bif i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  bif i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  bif i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  bif i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  bif i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  []

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i.blt 6 then databaseLLLLLLLLL i else databaseLLLLLLLLR i

noncomputable def databaseLLLLLLLRL (i : Nat) : Clause :=
  bif i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  bif i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  bif i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  bif i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  bif i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  bif i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  bif i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  []

noncomputable def databaseLLLLLLLRR (i : Nat) : Clause :=
  bif i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  bif i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  bif i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  bif i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  bif i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  bif i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  bif i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i.blt 20 then databaseLLLLLLLRL i else databaseLLLLLLLRR i

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 13 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRLL (i : Nat) : Clause :=
  bif i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  bif i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  bif i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  bif i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  bif i == 31 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  bif i == 32 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  []

noncomputable def databaseLLLLLLRLR (i : Nat) : Clause :=
  bif i == 33 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  bif i == 34 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  bif i == 35 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  bif i == 36 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  bif i == 37 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  bif i == 38 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  bif i == 39 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  []

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i.blt 33 then databaseLLLLLLRLL i else databaseLLLLLLRLR i

noncomputable def databaseLLLLLLRRL (i : Nat) : Clause :=
  bif i == 40 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  bif i == 41 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  bif i == 42 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  bif i == 43 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  bif i == 44 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  bif i == 45 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  bif i == 46 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  []

noncomputable def databaseLLLLLLRRR (i : Nat) : Clause :=
  bif i == 47 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  bif i == 48 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  bif i == 49 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  bif i == 50 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  bif i == 51 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  bif i == 52 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  bif i == 53 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i.blt 47 then databaseLLLLLLRRL i else databaseLLLLLLRRR i

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 27 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLLL (i : Nat) : Clause :=
  bif i == 54 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  bif i == 55 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  bif i == 56 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  bif i == 57 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  bif i == 58 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  bif i == 59 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  []

noncomputable def databaseLLLLLRLLR (i : Nat) : Clause :=
  bif i == 60 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  bif i == 61 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  bif i == 62 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  bif i == 63 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  bif i == 64 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  bif i == 65 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  bif i == 66 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  []

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i.blt 60 then databaseLLLLLRLLL i else databaseLLLLLRLLR i

noncomputable def databaseLLLLLRLRL (i : Nat) : Clause :=
  bif i == 67 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  bif i == 68 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  bif i == 69 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  bif i == 70 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  bif i == 71 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  bif i == 72 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  bif i == 73 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  []

noncomputable def databaseLLLLLRLRR (i : Nat) : Clause :=
  bif i == 74 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  bif i == 75 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  bif i == 76 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  bif i == 77 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  bif i == 78 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  bif i == 79 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  bif i == 80 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i.blt 74 then databaseLLLLLRLRL i else databaseLLLLLRLRR i

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 67 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRLL (i : Nat) : Clause :=
  bif i == 81 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  bif i == 82 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  bif i == 83 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  bif i == 84 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  bif i == 85 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  bif i == 86 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  bif i == 87 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  []

noncomputable def databaseLLLLLRRLR (i : Nat) : Clause :=
  bif i == 88 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  bif i == 89 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  bif i == 90 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  bif i == 91 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  bif i == 92 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  bif i == 93 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  bif i == 94 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  []

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLLRRLL i else databaseLLLLLRRLR i

noncomputable def databaseLLLLLRRRL (i : Nat) : Clause :=
  bif i == 95 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  bif i == 96 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  bif i == 97 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  bif i == 98 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  bif i == 99 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  bif i == 100 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  bif i == 101 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  []

noncomputable def databaseLLLLLRRRR (i : Nat) : Clause :=
  bif i == 102 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  bif i == 103 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  bif i == 104 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  bif i == 105 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  bif i == 106 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  bif i == 107 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  bif i == 108 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i.blt 102 then databaseLLLLLRRRL i else databaseLLLLLRRRR i

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 95 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 81 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 54 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLLL (i : Nat) : Clause :=
  bif i == 109 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  bif i == 110 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  bif i == 111 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  bif i == 112 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  bif i == 113 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  bif i == 114 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  []

noncomputable def databaseLLLLRLLLR (i : Nat) : Clause :=
  bif i == 115 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  bif i == 116 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  bif i == 117 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  bif i == 118 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  bif i == 119 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  bif i == 120 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  bif i == 121 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  []

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i.blt 115 then databaseLLLLRLLLL i else databaseLLLLRLLLR i

noncomputable def databaseLLLLRLLRL (i : Nat) : Clause :=
  bif i == 122 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  bif i == 123 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  bif i == 124 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  bif i == 125 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  bif i == 126 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  bif i == 127 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  bif i == 128 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  []

noncomputable def databaseLLLLRLLRR (i : Nat) : Clause :=
  bif i == 129 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  bif i == 130 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  bif i == 131 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  bif i == 132 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  bif i == 133 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  bif i == 134 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  bif i == 135 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i.blt 129 then databaseLLLLRLLRL i else databaseLLLLRLLRR i

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 122 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRLL (i : Nat) : Clause :=
  bif i == 136 then [(1, true), (35, true)] else
  bif i == 137 then [(0, true), (35, true)] else
  bif i == 138 then [(0, true), (1, true), (36, true)] else
  bif i == 139 then [(3, true), (37, true)] else
  bif i == 140 then [(2, true), (37, true)] else
  bif i == 141 then [(2, true), (3, true), (38, true)] else
  bif i == 142 then [(37, false), (39, true)] else
  []

noncomputable def databaseLLLLRLRLR (i : Nat) : Clause :=
  bif i == 143 then [(38, false), (40, true)] else
  bif i == 144 then [(35, false), (39, true)] else
  bif i == 145 then [(35, false), (37, false), (40, true)] else
  bif i == 146 then [(35, false), (38, false), (41, true)] else
  bif i == 147 then [(36, false), (40, true)] else
  bif i == 148 then [(36, false), (37, false), (41, true)] else
  bif i == 149 then [(36, false), (38, false), (42, true)] else
  []

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i.blt 143 then databaseLLLLRLRLL i else databaseLLLLRLRLR i

noncomputable def databaseLLLLRLRRL (i : Nat) : Clause :=
  bif i == 150 then [(5, true), (43, true)] else
  bif i == 151 then [(4, true), (43, true)] else
  bif i == 152 then [(4, true), (5, true), (44, true)] else
  bif i == 153 then [(7, true), (45, true)] else
  bif i == 154 then [(6, true), (45, true)] else
  bif i == 155 then [(6, true), (7, true), (46, true)] else
  bif i == 156 then [(45, false), (47, true)] else
  []

noncomputable def databaseLLLLRLRRR (i : Nat) : Clause :=
  bif i == 157 then [(46, false), (48, true)] else
  bif i == 158 then [(43, false), (47, true)] else
  bif i == 159 then [(43, false), (45, false), (48, true)] else
  bif i == 160 then [(43, false), (46, false), (49, true)] else
  bif i == 161 then [(44, false), (48, true)] else
  bif i == 162 then [(44, false), (45, false), (49, true)] else
  bif i == 163 then [(44, false), (46, false), (50, true)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i.blt 157 then databaseLLLLRLRRL i else databaseLLLLRLRRR i

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 150 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLLL (i : Nat) : Clause :=
  bif i == 164 then [(47, false), (51, true)] else
  bif i == 165 then [(48, false), (52, true)] else
  bif i == 166 then [(49, false), (53, true)] else
  bif i == 167 then [(50, false), (54, true)] else
  bif i == 168 then [(39, false), (51, true)] else
  bif i == 169 then [(39, false), (47, false), (52, true)] else
  []

noncomputable def databaseLLLLRRLLR (i : Nat) : Clause :=
  bif i == 170 then [(39, false), (48, false), (53, true)] else
  bif i == 171 then [(39, false), (49, false), (54, true)] else
  bif i == 172 then [(39, false), (50, false), (55, true)] else
  bif i == 173 then [(40, false), (52, true)] else
  bif i == 174 then [(40, false), (47, false), (53, true)] else
  bif i == 175 then [(40, false), (48, false), (54, true)] else
  bif i == 176 then [(40, false), (49, false), (55, true)] else
  []

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i.blt 170 then databaseLLLLRRLLL i else databaseLLLLRRLLR i

noncomputable def databaseLLLLRRLRL (i : Nat) : Clause :=
  bif i == 177 then [(40, false), (50, false), (56, true)] else
  bif i == 178 then [(41, false), (53, true)] else
  bif i == 179 then [(41, false), (47, false), (54, true)] else
  bif i == 180 then [(41, false), (48, false), (55, true)] else
  bif i == 181 then [(41, false), (49, false), (56, true)] else
  bif i == 182 then [(41, false), (50, false), (57, true)] else
  bif i == 183 then [(42, false), (54, true)] else
  []

noncomputable def databaseLLLLRRLRR (i : Nat) : Clause :=
  bif i == 184 then [(42, false), (47, false), (55, true)] else
  bif i == 185 then [(42, false), (48, false), (56, true)] else
  bif i == 186 then [(42, false), (49, false), (57, true)] else
  bif i == 187 then [(42, false), (50, false), (58, true)] else
  bif i == 188 then [(9, true), (59, true)] else
  bif i == 189 then [(8, true), (59, true)] else
  bif i == 190 then [(8, true), (9, true), (60, true)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLLRRLRL i else databaseLLLLRRLRR i

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 177 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRLL (i : Nat) : Clause :=
  bif i == 191 then [(11, true), (61, true)] else
  bif i == 192 then [(10, true), (61, true)] else
  bif i == 193 then [(10, true), (11, true), (62, true)] else
  bif i == 194 then [(61, false), (63, true)] else
  bif i == 195 then [(62, false), (64, true)] else
  bif i == 196 then [(59, false), (63, true)] else
  bif i == 197 then [(59, false), (61, false), (64, true)] else
  []

noncomputable def databaseLLLLRRRLR (i : Nat) : Clause :=
  bif i == 198 then [(59, false), (62, false), (65, true)] else
  bif i == 199 then [(60, false), (64, true)] else
  bif i == 200 then [(60, false), (61, false), (65, true)] else
  bif i == 201 then [(60, false), (62, false), (66, true)] else
  bif i == 202 then [(13, true), (67, true)] else
  bif i == 203 then [(12, true), (67, true)] else
  bif i == 204 then [(12, true), (13, true), (68, true)] else
  []

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i.blt 198 then databaseLLLLRRRLL i else databaseLLLLRRRLR i

noncomputable def databaseLLLLRRRRL (i : Nat) : Clause :=
  bif i == 205 then [(16, true), (69, true)] else
  bif i == 206 then [(15, true), (69, true)] else
  bif i == 207 then [(15, true), (16, true), (70, true)] else
  bif i == 208 then [(69, false), (71, true)] else
  bif i == 209 then [(70, false), (72, true)] else
  bif i == 210 then [(14, true), (71, true)] else
  bif i == 211 then [(14, true), (69, false), (72, true)] else
  []

noncomputable def databaseLLLLRRRRR (i : Nat) : Clause :=
  bif i == 212 then [(14, true), (70, false), (73, true)] else
  bif i == 213 then [(71, false), (74, true)] else
  bif i == 214 then [(72, false), (75, true)] else
  bif i == 215 then [(73, false), (76, true)] else
  bif i == 216 then [(67, false), (74, true)] else
  bif i == 217 then [(67, false), (71, false), (75, true)] else
  bif i == 218 then [(67, false), (72, false), (76, true)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i.blt 212 then databaseLLLLRRRRL i else databaseLLLLRRRRR i

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  bif i.blt 205 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  bif i.blt 191 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  bif i.blt 164 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  bif i.blt 109 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLLL (i : Nat) : Clause :=
  bif i == 219 then [(67, false), (73, false), (77, true)] else
  bif i == 220 then [(68, false), (75, true)] else
  bif i == 221 then [(68, false), (71, false), (76, true)] else
  bif i == 222 then [(68, false), (72, false), (77, true)] else
  bif i == 223 then [(68, false), (73, false), (78, true)] else
  bif i == 224 then [(74, false), (79, true)] else
  []

noncomputable def databaseLLLRLLLLR (i : Nat) : Clause :=
  bif i == 225 then [(75, false), (80, true)] else
  bif i == 226 then [(76, false), (81, true)] else
  bif i == 227 then [(77, false), (82, true)] else
  bif i == 228 then [(78, false), (83, true)] else
  bif i == 229 then [(63, false), (79, true)] else
  bif i == 230 then [(63, false), (74, false), (80, true)] else
  bif i == 231 then [(63, false), (75, false), (81, true)] else
  []

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  bif i.blt 225 then databaseLLLRLLLLL i else databaseLLLRLLLLR i

noncomputable def databaseLLLRLLLRL (i : Nat) : Clause :=
  bif i == 232 then [(63, false), (76, false), (82, true)] else
  bif i == 233 then [(63, false), (77, false), (83, true)] else
  bif i == 234 then [(63, false), (78, false), (84, true)] else
  bif i == 235 then [(64, false), (80, true)] else
  bif i == 236 then [(64, false), (74, false), (81, true)] else
  bif i == 237 then [(64, false), (75, false), (82, true)] else
  bif i == 238 then [(64, false), (76, false), (83, true)] else
  []

noncomputable def databaseLLLRLLLRR (i : Nat) : Clause :=
  bif i == 239 then [(64, false), (77, false), (84, true)] else
  bif i == 240 then [(64, false), (78, false), (85, true)] else
  bif i == 241 then [(65, false), (81, true)] else
  bif i == 242 then [(65, false), (74, false), (82, true)] else
  bif i == 243 then [(65, false), (75, false), (83, true)] else
  bif i == 244 then [(65, false), (76, false), (84, true)] else
  bif i == 245 then [(65, false), (77, false), (85, true)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i.blt 239 then databaseLLLRLLLRL i else databaseLLLRLLLRR i

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRLL (i : Nat) : Clause :=
  bif i == 246 then [(65, false), (78, false), (86, true)] else
  bif i == 247 then [(66, false), (82, true)] else
  bif i == 248 then [(66, false), (74, false), (83, true)] else
  bif i == 249 then [(66, false), (75, false), (84, true)] else
  bif i == 250 then [(66, false), (76, false), (85, true)] else
  bif i == 251 then [(66, false), (77, false), (86, true)] else
  bif i == 252 then [(66, false), (78, false), (87, true)] else
  []

noncomputable def databaseLLLRLLRLR (i : Nat) : Clause :=
  bif i == 253 then [(79, false), (88, true)] else
  bif i == 254 then [(80, false), (89, true)] else
  bif i == 255 then [(81, false), (90, true)] else
  bif i == 256 then [(82, false), (91, true)] else
  bif i == 257 then [(83, false), (92, true)] else
  bif i == 258 then [(84, false), (93, true)] else
  bif i == 259 then [(85, false), (94, true)] else
  []

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i.blt 253 then databaseLLLRLLRLL i else databaseLLLRLLRLR i

noncomputable def databaseLLLRLLRRL (i : Nat) : Clause :=
  bif i == 260 then [(86, false), (95, true)] else
  bif i == 261 then [(87, false), (96, true)] else
  bif i == 262 then [(51, false), (88, true)] else
  bif i == 263 then [(51, false), (79, false), (89, true)] else
  bif i == 264 then [(51, false), (80, false), (90, true)] else
  bif i == 265 then [(51, false), (81, false), (91, true)] else
  bif i == 266 then [(51, false), (82, false), (92, true)] else
  []

noncomputable def databaseLLLRLLRRR (i : Nat) : Clause :=
  bif i == 267 then [(51, false), (83, false), (93, true)] else
  bif i == 268 then [(51, false), (84, false), (94, true)] else
  bif i == 269 then [(51, false), (85, false), (95, true)] else
  bif i == 270 then [(51, false), (86, false), (96, true)] else
  bif i == 271 then [(51, false), (87, false), (97, true)] else
  bif i == 272 then [(52, false), (89, true)] else
  bif i == 273 then [(52, false), (79, false), (90, true)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i.blt 267 then databaseLLLRLLRRL i else databaseLLLRLLRRR i

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 260 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 246 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLLL (i : Nat) : Clause :=
  bif i == 274 then [(52, false), (80, false), (91, true)] else
  bif i == 275 then [(52, false), (81, false), (92, true)] else
  bif i == 276 then [(52, false), (82, false), (93, true)] else
  bif i == 277 then [(52, false), (83, false), (94, true)] else
  bif i == 278 then [(52, false), (84, false), (95, true)] else
  bif i == 279 then [(52, false), (85, false), (96, true)] else
  []

noncomputable def databaseLLLRLRLLR (i : Nat) : Clause :=
  bif i == 280 then [(52, false), (86, false), (97, true)] else
  bif i == 281 then [(52, false), (87, false)] else
  bif i == 282 then [(53, false), (90, true)] else
  bif i == 283 then [(53, false), (79, false), (91, true)] else
  bif i == 284 then [(53, false), (80, false), (92, true)] else
  bif i == 285 then [(53, false), (81, false), (93, true)] else
  bif i == 286 then [(53, false), (82, false), (94, true)] else
  []

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLLRLRLLL i else databaseLLLRLRLLR i

noncomputable def databaseLLLRLRLRL (i : Nat) : Clause :=
  bif i == 287 then [(53, false), (83, false), (95, true)] else
  bif i == 288 then [(53, false), (84, false), (96, true)] else
  bif i == 289 then [(53, false), (85, false), (97, true)] else
  bif i == 290 then [(53, false), (86, false)] else
  bif i == 291 then [(54, false), (91, true)] else
  bif i == 292 then [(54, false), (79, false), (92, true)] else
  bif i == 293 then [(54, false), (80, false), (93, true)] else
  []

noncomputable def databaseLLLRLRLRR (i : Nat) : Clause :=
  bif i == 294 then [(54, false), (81, false), (94, true)] else
  bif i == 295 then [(54, false), (82, false), (95, true)] else
  bif i == 296 then [(54, false), (83, false), (96, true)] else
  bif i == 297 then [(54, false), (84, false), (97, true)] else
  bif i == 298 then [(54, false), (85, false)] else
  bif i == 299 then [(55, false), (92, true)] else
  bif i == 300 then [(55, false), (79, false), (93, true)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i.blt 294 then databaseLLLRLRLRL i else databaseLLLRLRLRR i

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 287 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRLL (i : Nat) : Clause :=
  bif i == 301 then [(55, false), (80, false), (94, true)] else
  bif i == 302 then [(55, false), (81, false), (95, true)] else
  bif i == 303 then [(55, false), (82, false), (96, true)] else
  bif i == 304 then [(55, false), (83, false), (97, true)] else
  bif i == 305 then [(55, false), (84, false)] else
  bif i == 306 then [(56, false), (93, true)] else
  bif i == 307 then [(56, false), (79, false), (94, true)] else
  []

noncomputable def databaseLLLRLRRLR (i : Nat) : Clause :=
  bif i == 308 then [(56, false), (80, false), (95, true)] else
  bif i == 309 then [(56, false), (81, false), (96, true)] else
  bif i == 310 then [(56, false), (82, false), (97, true)] else
  bif i == 311 then [(56, false), (83, false)] else
  bif i == 312 then [(57, false), (94, true)] else
  bif i == 313 then [(57, false), (79, false), (95, true)] else
  bif i == 314 then [(57, false), (80, false), (96, true)] else
  []

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i.blt 308 then databaseLLLRLRRLL i else databaseLLLRLRRLR i

noncomputable def databaseLLLRLRRRL (i : Nat) : Clause :=
  bif i == 315 then [(57, false), (81, false), (97, true)] else
  bif i == 316 then [(57, false), (82, false)] else
  bif i == 317 then [(58, false), (95, true)] else
  bif i == 318 then [(58, false), (79, false), (96, true)] else
  bif i == 319 then [(58, false), (80, false), (97, true)] else
  bif i == 320 then [(58, false), (81, false)] else
  bif i == 321 then [(18, true), (98, true)] else
  []

noncomputable def databaseLLLRLRRRR (i : Nat) : Clause :=
  bif i == 322 then [(17, true), (98, true)] else
  bif i == 323 then [(17, true), (18, true), (99, true)] else
  bif i == 324 then [(20, true), (100, true)] else
  bif i == 325 then [(19, true), (100, true)] else
  bif i == 326 then [(19, true), (20, true), (101, true)] else
  bif i == 327 then [(100, false), (102, true)] else
  bif i == 328 then [(101, false), (103, true)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i.blt 322 then databaseLLLRLRRRL i else databaseLLLRLRRRR i

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 315 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 301 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 274 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLLL (i : Nat) : Clause :=
  bif i == 329 then [(98, false), (102, true)] else
  bif i == 330 then [(98, false), (100, false), (103, true)] else
  bif i == 331 then [(98, false), (101, false), (104, true)] else
  bif i == 332 then [(99, false), (103, true)] else
  bif i == 333 then [(99, false), (100, false), (104, true)] else
  bif i == 334 then [(99, false), (101, false), (105, true)] else
  []

noncomputable def databaseLLLRRLLLR (i : Nat) : Clause :=
  bif i == 335 then [(22, true), (106, true)] else
  bif i == 336 then [(21, true), (106, true)] else
  bif i == 337 then [(21, true), (22, true), (107, true)] else
  bif i == 338 then [(25, true), (108, true)] else
  bif i == 339 then [(24, true), (108, true)] else
  bif i == 340 then [(24, true), (25, true), (109, true)] else
  bif i == 341 then [(108, false), (110, true)] else
  []

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i.blt 335 then databaseLLLRRLLLL i else databaseLLLRRLLLR i

noncomputable def databaseLLLRRLLRL (i : Nat) : Clause :=
  bif i == 342 then [(109, false), (111, true)] else
  bif i == 343 then [(23, true), (110, true)] else
  bif i == 344 then [(23, true), (108, false), (111, true)] else
  bif i == 345 then [(23, true), (109, false), (112, true)] else
  bif i == 346 then [(110, false), (113, true)] else
  bif i == 347 then [(111, false), (114, true)] else
  bif i == 348 then [(112, false), (115, true)] else
  []

noncomputable def databaseLLLRRLLRR (i : Nat) : Clause :=
  bif i == 349 then [(106, false), (113, true)] else
  bif i == 350 then [(106, false), (110, false), (114, true)] else
  bif i == 351 then [(106, false), (111, false), (115, true)] else
  bif i == 352 then [(106, false), (112, false), (116, true)] else
  bif i == 353 then [(107, false), (114, true)] else
  bif i == 354 then [(107, false), (110, false), (115, true)] else
  bif i == 355 then [(107, false), (111, false), (116, true)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i.blt 349 then databaseLLLRRLLRL i else databaseLLLRRLLRR i

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 342 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRLL (i : Nat) : Clause :=
  bif i == 356 then [(107, false), (112, false), (117, true)] else
  bif i == 357 then [(113, false), (118, true)] else
  bif i == 358 then [(114, false), (119, true)] else
  bif i == 359 then [(115, false), (120, true)] else
  bif i == 360 then [(116, false), (121, true)] else
  bif i == 361 then [(117, false), (122, true)] else
  bif i == 362 then [(102, false), (118, true)] else
  []

noncomputable def databaseLLLRRLRLR (i : Nat) : Clause :=
  bif i == 363 then [(102, false), (113, false), (119, true)] else
  bif i == 364 then [(102, false), (114, false), (120, true)] else
  bif i == 365 then [(102, false), (115, false), (121, true)] else
  bif i == 366 then [(102, false), (116, false), (122, true)] else
  bif i == 367 then [(102, false), (117, false), (123, true)] else
  bif i == 368 then [(103, false), (119, true)] else
  bif i == 369 then [(103, false), (113, false), (120, true)] else
  []

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i.blt 363 then databaseLLLRRLRLL i else databaseLLLRRLRLR i

noncomputable def databaseLLLRRLRRL (i : Nat) : Clause :=
  bif i == 370 then [(103, false), (114, false), (121, true)] else
  bif i == 371 then [(103, false), (115, false), (122, true)] else
  bif i == 372 then [(103, false), (116, false), (123, true)] else
  bif i == 373 then [(103, false), (117, false), (124, true)] else
  bif i == 374 then [(104, false), (120, true)] else
  bif i == 375 then [(104, false), (113, false), (121, true)] else
  bif i == 376 then [(104, false), (114, false), (122, true)] else
  []

noncomputable def databaseLLLRRLRRR (i : Nat) : Clause :=
  bif i == 377 then [(104, false), (115, false), (123, true)] else
  bif i == 378 then [(104, false), (116, false), (124, true)] else
  bif i == 379 then [(104, false), (117, false), (125, true)] else
  bif i == 380 then [(105, false), (121, true)] else
  bif i == 381 then [(105, false), (113, false), (122, true)] else
  bif i == 382 then [(105, false), (114, false), (123, true)] else
  bif i == 383 then [(105, false), (115, false), (124, true)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i.blt 377 then databaseLLLRRLRRL i else databaseLLLRRLRRR i

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 370 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 356 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLLL (i : Nat) : Clause :=
  bif i == 384 then [(105, false), (116, false), (125, true)] else
  bif i == 385 then [(105, false), (117, false), (126, true)] else
  bif i == 386 then [(27, true), (127, true)] else
  bif i == 387 then [(26, true), (127, true)] else
  bif i == 388 then [(26, true), (27, true), (128, true)] else
  bif i == 389 then [(29, true), (129, true)] else
  []

noncomputable def databaseLLLRRRLLR (i : Nat) : Clause :=
  bif i == 390 then [(28, true), (129, true)] else
  bif i == 391 then [(28, true), (29, true), (130, true)] else
  bif i == 392 then [(129, false), (131, true)] else
  bif i == 393 then [(130, false), (132, true)] else
  bif i == 394 then [(127, false), (131, true)] else
  bif i == 395 then [(127, false), (129, false), (132, true)] else
  bif i == 396 then [(127, false), (130, false), (133, true)] else
  []

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i.blt 390 then databaseLLLRRRLLL i else databaseLLLRRRLLR i

noncomputable def databaseLLLRRRLRL (i : Nat) : Clause :=
  bif i == 397 then [(128, false), (132, true)] else
  bif i == 398 then [(128, false), (129, false), (133, true)] else
  bif i == 399 then [(128, false), (130, false), (134, true)] else
  bif i == 400 then [(31, true), (135, true)] else
  bif i == 401 then [(30, true), (135, true)] else
  bif i == 402 then [(30, true), (31, true), (136, true)] else
  bif i == 403 then [(34, true), (137, true)] else
  []

noncomputable def databaseLLLRRRLRR (i : Nat) : Clause :=
  bif i == 404 then [(33, true), (137, true)] else
  bif i == 405 then [(33, true), (34, true), (138, true)] else
  bif i == 406 then [(137, false), (139, true)] else
  bif i == 407 then [(138, false), (140, true)] else
  bif i == 408 then [(32, true), (139, true)] else
  bif i == 409 then [(32, true), (137, false), (140, true)] else
  bif i == 410 then [(32, true), (138, false), (141, true)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i.blt 404 then databaseLLLRRRLRL i else databaseLLLRRRLRR i

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 397 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRLL (i : Nat) : Clause :=
  bif i == 411 then [(139, false), (142, true)] else
  bif i == 412 then [(140, false), (143, true)] else
  bif i == 413 then [(141, false), (144, true)] else
  bif i == 414 then [(135, false), (142, true)] else
  bif i == 415 then [(135, false), (139, false), (143, true)] else
  bif i == 416 then [(135, false), (140, false), (144, true)] else
  bif i == 417 then [(135, false), (141, false), (145, true)] else
  []

noncomputable def databaseLLLRRRRLR (i : Nat) : Clause :=
  bif i == 418 then [(136, false), (143, true)] else
  bif i == 419 then [(136, false), (139, false), (144, true)] else
  bif i == 420 then [(136, false), (140, false), (145, true)] else
  bif i == 421 then [(136, false), (141, false), (146, true)] else
  bif i == 422 then [(142, false), (147, true)] else
  bif i == 423 then [(143, false), (148, true)] else
  bif i == 424 then [(144, false), (149, true)] else
  []

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i.blt 418 then databaseLLLRRRRLL i else databaseLLLRRRRLR i

noncomputable def databaseLLLRRRRRL (i : Nat) : Clause :=
  bif i == 425 then [(145, false), (150, true)] else
  bif i == 426 then [(146, false), (151, true)] else
  bif i == 427 then [(131, false), (147, true)] else
  bif i == 428 then [(131, false), (142, false), (148, true)] else
  bif i == 429 then [(131, false), (143, false), (149, true)] else
  bif i == 430 then [(131, false), (144, false), (150, true)] else
  bif i == 431 then [(131, false), (145, false), (151, true)] else
  []

noncomputable def databaseLLLRRRRRR (i : Nat) : Clause :=
  bif i == 432 then [(131, false), (146, false), (152, true)] else
  bif i == 433 then [(132, false), (148, true)] else
  bif i == 434 then [(132, false), (142, false), (149, true)] else
  bif i == 435 then [(132, false), (143, false), (150, true)] else
  bif i == 436 then [(132, false), (144, false), (151, true)] else
  bif i == 437 then [(132, false), (145, false), (152, true)] else
  bif i == 438 then [(132, false), (146, false), (153, true)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLLRRRRRL i else databaseLLLRRRRRR i

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  bif i.blt 425 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  bif i.blt 411 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  bif i.blt 384 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  bif i.blt 329 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i.blt 219 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLLL (i : Nat) : Clause :=
  bif i == 439 then [(133, false), (149, true)] else
  bif i == 440 then [(133, false), (142, false), (150, true)] else
  bif i == 441 then [(133, false), (143, false), (151, true)] else
  bif i == 442 then [(133, false), (144, false), (152, true)] else
  bif i == 443 then [(133, false), (145, false), (153, true)] else
  bif i == 444 then [(133, false), (146, false), (154, true)] else
  []

noncomputable def databaseLLRLLLLLR (i : Nat) : Clause :=
  bif i == 445 then [(134, false), (150, true)] else
  bif i == 446 then [(134, false), (142, false), (151, true)] else
  bif i == 447 then [(134, false), (143, false), (152, true)] else
  bif i == 448 then [(134, false), (144, false), (153, true)] else
  bif i == 449 then [(134, false), (145, false), (154, true)] else
  bif i == 450 then [(134, false), (146, false), (155, true)] else
  bif i == 451 then [(147, false), (156, true)] else
  []

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  bif i.blt 445 then databaseLLRLLLLLL i else databaseLLRLLLLLR i

noncomputable def databaseLLRLLLLRL (i : Nat) : Clause :=
  bif i == 452 then [(148, false), (157, true)] else
  bif i == 453 then [(149, false), (158, true)] else
  bif i == 454 then [(150, false), (159, true)] else
  bif i == 455 then [(151, false), (160, true)] else
  bif i == 456 then [(152, false), (161, true)] else
  bif i == 457 then [(153, false), (162, true)] else
  bif i == 458 then [(154, false), (163, true)] else
  []

noncomputable def databaseLLRLLLLRR (i : Nat) : Clause :=
  bif i == 459 then [(155, false), (164, true)] else
  bif i == 460 then [(118, false), (156, true)] else
  bif i == 461 then [(118, false), (147, false), (157, true)] else
  bif i == 462 then [(118, false), (148, false), (158, true)] else
  bif i == 463 then [(118, false), (149, false), (159, true)] else
  bif i == 464 then [(118, false), (150, false), (160, true)] else
  bif i == 465 then [(118, false), (151, false), (161, true)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i.blt 459 then databaseLLRLLLLRL i else databaseLLRLLLLRR i

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 452 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRLL (i : Nat) : Clause :=
  bif i == 466 then [(118, false), (152, false), (162, true)] else
  bif i == 467 then [(118, false), (153, false), (163, true)] else
  bif i == 468 then [(118, false), (154, false), (164, true)] else
  bif i == 469 then [(118, false), (155, false), (165, true)] else
  bif i == 470 then [(119, false), (157, true)] else
  bif i == 471 then [(119, false), (147, false), (158, true)] else
  []

noncomputable def databaseLLRLLLRLR (i : Nat) : Clause :=
  bif i == 472 then [(119, false), (148, false), (159, true)] else
  bif i == 473 then [(119, false), (149, false), (160, true)] else
  bif i == 474 then [(119, false), (150, false), (161, true)] else
  bif i == 475 then [(119, false), (151, false), (162, true)] else
  bif i == 476 then [(119, false), (152, false), (163, true)] else
  bif i == 477 then [(119, false), (153, false), (164, true)] else
  bif i == 478 then [(119, false), (154, false), (165, true)] else
  []

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRLLLRLL i else databaseLLRLLLRLR i

noncomputable def databaseLLRLLLRRL (i : Nat) : Clause :=
  bif i == 479 then [(119, false), (155, false)] else
  bif i == 480 then [(120, false), (158, true)] else
  bif i == 481 then [(120, false), (147, false), (159, true)] else
  bif i == 482 then [(120, false), (148, false), (160, true)] else
  bif i == 483 then [(120, false), (149, false), (161, true)] else
  bif i == 484 then [(120, false), (150, false), (162, true)] else
  bif i == 485 then [(120, false), (151, false), (163, true)] else
  []

noncomputable def databaseLLRLLLRRR (i : Nat) : Clause :=
  bif i == 486 then [(120, false), (152, false), (164, true)] else
  bif i == 487 then [(120, false), (153, false), (165, true)] else
  bif i == 488 then [(120, false), (154, false)] else
  bif i == 489 then [(121, false), (159, true)] else
  bif i == 490 then [(121, false), (147, false), (160, true)] else
  bif i == 491 then [(121, false), (148, false), (161, true)] else
  bif i == 492 then [(121, false), (149, false), (162, true)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i.blt 486 then databaseLLRLLLRRL i else databaseLLRLLLRRR i

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 479 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 466 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLLL (i : Nat) : Clause :=
  bif i == 493 then [(121, false), (150, false), (163, true)] else
  bif i == 494 then [(121, false), (151, false), (164, true)] else
  bif i == 495 then [(121, false), (152, false), (165, true)] else
  bif i == 496 then [(121, false), (153, false)] else
  bif i == 497 then [(122, false), (160, true)] else
  bif i == 498 then [(122, false), (147, false), (161, true)] else
  []

noncomputable def databaseLLRLLRLLR (i : Nat) : Clause :=
  bif i == 499 then [(122, false), (148, false), (162, true)] else
  bif i == 500 then [(122, false), (149, false), (163, true)] else
  bif i == 501 then [(122, false), (150, false), (164, true)] else
  bif i == 502 then [(122, false), (151, false), (165, true)] else
  bif i == 503 then [(122, false), (152, false)] else
  bif i == 504 then [(123, false), (161, true)] else
  bif i == 505 then [(123, false), (147, false), (162, true)] else
  []

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i.blt 499 then databaseLLRLLRLLL i else databaseLLRLLRLLR i

noncomputable def databaseLLRLLRLRL (i : Nat) : Clause :=
  bif i == 506 then [(123, false), (148, false), (163, true)] else
  bif i == 507 then [(123, false), (149, false), (164, true)] else
  bif i == 508 then [(123, false), (150, false), (165, true)] else
  bif i == 509 then [(123, false), (151, false)] else
  bif i == 510 then [(124, false), (162, true)] else
  bif i == 511 then [(124, false), (147, false), (163, true)] else
  bif i == 512 then [(124, false), (148, false), (164, true)] else
  []

noncomputable def databaseLLRLLRLRR (i : Nat) : Clause :=
  bif i == 513 then [(124, false), (149, false), (165, true)] else
  bif i == 514 then [(124, false), (150, false)] else
  bif i == 515 then [(125, false), (163, true)] else
  bif i == 516 then [(125, false), (147, false), (164, true)] else
  bif i == 517 then [(125, false), (148, false), (165, true)] else
  bif i == 518 then [(125, false), (149, false)] else
  bif i == 519 then [(126, false), (164, true)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i.blt 513 then databaseLLRLLRLRL i else databaseLLRLLRLRR i

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 506 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRLL (i : Nat) : Clause :=
  bif i == 520 then [(126, false), (147, false), (165, true)] else
  bif i == 521 then [(126, false), (148, false)] else
  bif i == 522 then [(156, false), (166, true)] else
  bif i == 523 then [(157, false), (167, true)] else
  bif i == 524 then [(158, false), (168, true)] else
  bif i == 525 then [(159, false), (169, true)] else
  bif i == 526 then [(160, false), (170, true)] else
  []

noncomputable def databaseLLRLLRRLR (i : Nat) : Clause :=
  bif i == 527 then [(161, false), (171, true)] else
  bif i == 528 then [(162, false), (172, true)] else
  bif i == 529 then [(163, false), (173, true)] else
  bif i == 530 then [(164, false), (174, true)] else
  bif i == 531 then [(165, false), (175, true)] else
  bif i == 532 then [(88, false), (166, true)] else
  bif i == 533 then [(88, false), (156, false), (167, true)] else
  []

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i.blt 527 then databaseLLRLLRRLL i else databaseLLRLLRRLR i

noncomputable def databaseLLRLLRRRL (i : Nat) : Clause :=
  bif i == 534 then [(88, false), (157, false), (168, true)] else
  bif i == 535 then [(88, false), (158, false), (169, true)] else
  bif i == 536 then [(88, false), (159, false), (170, true)] else
  bif i == 537 then [(88, false), (160, false), (171, true)] else
  bif i == 538 then [(88, false), (161, false), (172, true)] else
  bif i == 539 then [(88, false), (162, false), (173, true)] else
  bif i == 540 then [(88, false), (163, false), (174, true)] else
  []

noncomputable def databaseLLRLLRRRR (i : Nat) : Clause :=
  bif i == 541 then [(88, false), (164, false), (175, true)] else
  bif i == 542 then [(88, false), (165, false)] else
  bif i == 543 then [(89, false), (167, true)] else
  bif i == 544 then [(89, false), (156, false), (168, true)] else
  bif i == 545 then [(89, false), (157, false), (169, true)] else
  bif i == 546 then [(89, false), (158, false), (170, true)] else
  bif i == 547 then [(89, false), (159, false), (171, true)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i.blt 541 then databaseLLRLLRRRL i else databaseLLRLLRRRR i

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 534 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 520 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 493 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLLL (i : Nat) : Clause :=
  bif i == 548 then [(89, false), (160, false), (172, true)] else
  bif i == 549 then [(89, false), (161, false), (173, true)] else
  bif i == 550 then [(89, false), (162, false), (174, true)] else
  bif i == 551 then [(89, false), (163, false), (175, true)] else
  bif i == 552 then [(89, false), (164, false)] else
  bif i == 553 then [(90, false), (168, true)] else
  []

noncomputable def databaseLLRLRLLLR (i : Nat) : Clause :=
  bif i == 554 then [(90, false), (156, false), (169, true)] else
  bif i == 555 then [(90, false), (157, false), (170, true)] else
  bif i == 556 then [(90, false), (158, false), (171, true)] else
  bif i == 557 then [(90, false), (159, false), (172, true)] else
  bif i == 558 then [(90, false), (160, false), (173, true)] else
  bif i == 559 then [(90, false), (161, false), (174, true)] else
  bif i == 560 then [(90, false), (162, false), (175, true)] else
  []

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i.blt 554 then databaseLLRLRLLLL i else databaseLLRLRLLLR i

noncomputable def databaseLLRLRLLRL (i : Nat) : Clause :=
  bif i == 561 then [(90, false), (163, false)] else
  bif i == 562 then [(91, false), (169, true)] else
  bif i == 563 then [(91, false), (156, false), (170, true)] else
  bif i == 564 then [(91, false), (157, false), (171, true)] else
  bif i == 565 then [(91, false), (158, false), (172, true)] else
  bif i == 566 then [(91, false), (159, false), (173, true)] else
  bif i == 567 then [(91, false), (160, false), (174, true)] else
  []

noncomputable def databaseLLRLRLLRR (i : Nat) : Clause :=
  bif i == 568 then [(91, false), (161, false), (175, true)] else
  bif i == 569 then [(91, false), (162, false)] else
  bif i == 570 then [(92, false), (170, true)] else
  bif i == 571 then [(92, false), (156, false), (171, true)] else
  bif i == 572 then [(92, false), (157, false), (172, true)] else
  bif i == 573 then [(92, false), (158, false), (173, true)] else
  bif i == 574 then [(92, false), (159, false), (174, true)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLLRLRLLRL i else databaseLLRLRLLRR i

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 561 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRLL (i : Nat) : Clause :=
  bif i == 575 then [(92, false), (160, false), (175, true)] else
  bif i == 576 then [(92, false), (161, false)] else
  bif i == 577 then [(93, false), (171, true)] else
  bif i == 578 then [(93, false), (156, false), (172, true)] else
  bif i == 579 then [(93, false), (157, false), (173, true)] else
  bif i == 580 then [(93, false), (158, false), (174, true)] else
  bif i == 581 then [(93, false), (159, false), (175, true)] else
  []

noncomputable def databaseLLRLRLRLR (i : Nat) : Clause :=
  bif i == 582 then [(93, false), (160, false)] else
  bif i == 583 then [(94, false), (172, true)] else
  bif i == 584 then [(94, false), (156, false), (173, true)] else
  bif i == 585 then [(94, false), (157, false), (174, true)] else
  bif i == 586 then [(94, false), (158, false), (175, true)] else
  bif i == 587 then [(94, false), (159, false)] else
  bif i == 588 then [(95, false), (173, true)] else
  []

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i.blt 582 then databaseLLRLRLRLL i else databaseLLRLRLRLR i

noncomputable def databaseLLRLRLRRL (i : Nat) : Clause :=
  bif i == 589 then [(95, false), (156, false), (174, true)] else
  bif i == 590 then [(95, false), (157, false), (175, true)] else
  bif i == 591 then [(95, false), (158, false)] else
  bif i == 592 then [(96, false), (174, true)] else
  bif i == 593 then [(96, false), (156, false), (175, true)] else
  bif i == 594 then [(96, false), (157, false)] else
  bif i == 595 then [(97, false), (175, true)] else
  []

noncomputable def databaseLLRLRLRRR (i : Nat) : Clause :=
  bif i == 596 then [(97, false), (156, false)] else
  bif i == 597 then [(113, true)] else
  bif i == 598 then [(118, true)] else
  bif i == 599 then [(119, true), (80, true)] else
  bif i == 600 then [(74, true)] else
  bif i == 601 then [(79, true)] else
  bif i == 602 then [(18, false), (38, true), (134, true), (29, true), (27, true), (20, false), (23, false), (80, true)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i.blt 596 then databaseLLRLRLRRL i else databaseLLRLRLRRR i

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 589 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 575 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLLL (i : Nat) : Clause :=
  bif i == 603 then [(100, true), (110, true), (80, true)] else
  bif i == 604 then [(19, false), (20, false), (110, true), (80, true)] else
  bif i == 605 then [(40, true), (150, true), (129, false), (3, true), (135, false), (20, false), (24, false), (80, true)] else
  bif i == 606 then [(18, false), (20, false), (110, true), (80, true)] else
  bif i == 607 then [(148, true), (30, true), (110, true)] else
  bif i == 608 then [(127, true), (129, true), (25, false)] else
  []

noncomputable def databaseLLRLRRLLR (i : Nat) : Clause :=
  bif i == 609 then [(129, true), (20, false), (110, true), (80, true)] else
  bif i == 610 then [(132, false), (121, false), (48, false), (135, false), (24, false), (80, true)] else
  bif i == 611 then [(127, true), (110, true)] else
  bif i == 612 then [(104, true), (19, true), (110, true), (80, true)] else
  bif i == 613 then [(20, false), (121, false), (132, false), (108, true), (80, true)] else
  bif i == 614 then [(135, false), (143, true), (121, false), (132, false), (24, false), (80, true)] else
  bif i == 615 then [(139, true), (135, true)] else
  []

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i.blt 609 then databaseLLRLRRLLL i else databaseLLRLRRLLR i

noncomputable def databaseLLRLRRLRL (i : Nat) : Clause :=
  bif i == 616 then [(135, false), (121, false), (132, false), (24, false), (80, true)] else
  bif i == 617 then [(121, false), (132, false), (110, true), (80, true)] else
  bif i == 618 then [(142, true)] else
  bif i == 619 then [(147, true)] else
  bif i == 620 then [(20, true), (162, true), (127, false), (24, false), (121, true), (80, true)] else
  bif i == 621 then [(19, false), (23, false), (107, true), (110, false), (162, true), (129, false), (31, false), (80, true)] else
  bif i == 622 then [(100, false), (110, false), (20, false), (121, true), (80, true)] else
  []

noncomputable def databaseLLRLRRLRR (i : Nat) : Clause :=
  bif i == 623 then [(162, true), (127, false), (129, false), (135, true), (24, false), (121, true), (80, true)] else
  bif i == 624 then [(37, false), (53, true), (24, false), (101, true), (80, true)] else
  bif i == 625 then [(53, true), (24, false), (101, true), (80, true)] else
  bif i == 626 then [(127, true), (31, false), (121, true), (80, true)] else
  bif i == 627 then [(135, true), (24, false), (121, true), (80, true)] else
  bif i == 628 then [(20, false), (110, false), (132, false), (24, false), (121, true), (80, true)] else
  bif i == 629 then [(110, false), (132, false), (24, false), (121, true), (80, true)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i.blt 623 then databaseLLRLRRLRL i else databaseLLRLRRLRR i

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRLL (i : Nat) : Clause :=
  bif i == 630 then [(110, true), (24, false), (121, true), (80, true)] else
  bif i == 631 then [(127, false), (24, false), (121, true), (80, true)] else
  bif i == 632 then [(19, false), (26, false), (27, false), (130, true), (24, false), (115, true), (80, true)] else
  bif i == 633 then [(24, false), (121, true), (80, true)] else
  bif i == 634 then [(19, true), (121, true), (80, true)] else
  bif i == 635 then [(121, true), (80, true)] else
  bif i == 636 then [(5, true), (53, true), (63, true)] else
  []

noncomputable def databaseLLRLRRRLR (i : Nat) : Clause :=
  bif i == 637 then [(53, true), (20, false), (80, true)] else
  bif i == 638 then [(109, false), (28, false), (122, true), (106, false), (80, true)] else
  bif i == 639 then [(127, false), (24, true), (20, false), (106, false), (80, true)] else
  bif i == 640 then [(25, false), (127, true), (20, false), (80, true)] else
  bif i == 641 then [(24, true), (20, false), (19, false), (80, true)] else
  bif i == 642 then [(20, false), (19, false), (80, true)] else
  bif i == 643 then [(148, false), (111, false), (19, false), (80, true)] else
  []

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i.blt 637 then databaseLLRLRRRLL i else databaseLLRLRRRLR i

noncomputable def databaseLLRLRRRRL (i : Nat) : Clause :=
  bif i == 644 then [(109, false), (19, false), (80, true)] else
  bif i == 645 then [(90, true), (80, true)] else
  bif i == 646 then [(52, true), (63, true)] else
  bif i == 647 then [(131, true), (19, false), (80, true)] else
  bif i == 648 then [(115, false), (19, false), (80, true)] else
  bif i == 649 then [(53, true), (37, false), (21, false), (80, true)] else
  bif i == 650 then [(162, true), (23, false), (114, false), (19, false), (80, true)] else
  []

noncomputable def databaseLLRLRRRRR (i : Nat) : Clause :=
  bif i == 651 then [(53, true), (21, false), (80, true)] else
  bif i == 652 then [(110, false), (19, false), (80, true)] else
  bif i == 653 then [(19, false), (80, true)] else
  bif i == 654 then [(110, true), (80, true)] else
  bif i == 655 then [(53, true), (29, false), (123, true), (24, false), (80, true)] else
  bif i == 656 then [(22, false), (140, true), (28, false), (29, false), (54, true), (24, false), (80, true)] else
  bif i == 657 then [(129, true), (131, false), (108, true), (80, true)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i.blt 651 then databaseLLRLRRRRL i else databaseLLRLRRRRR i

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  bif i.blt 644 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  bif i.blt 630 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  bif i.blt 603 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  bif i.blt 548 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLLL (i : Nat) : Clause :=
  bif i == 658 then [(132, false), (108, true), (80, true)] else
  bif i == 659 then [(129, false), (108, true), (80, true)] else
  bif i == 660 then [(108, true), (80, true)] else
  bif i == 661 then [(101, false), (122, true), (28, false), (80, true)] else
  bif i == 662 then [(162, true), (25, false), (131, false), (129, true), (80, true)] else
  bif i == 663 then [(53, true), (123, true), (29, false), (80, true)] else
  []

noncomputable def databaseLLRRLLLLR (i : Nat) : Clause :=
  bif i == 664 then [(114, true), (131, false), (129, true), (80, true)] else
  bif i == 665 then [(131, false), (129, true), (80, true)] else
  bif i == 666 then [(104, true), (129, true), (80, true)] else
  bif i == 667 then [(111, false), (22, true), (104, false), (80, true)] else
  bif i == 668 then [(162, true), (22, true), (129, true), (80, true)] else
  bif i == 669 then [(22, true), (129, true), (80, true)] else
  bif i == 670 then [(129, true), (80, true)] else
  []

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  bif i.blt 664 then databaseLLRRLLLLL i else databaseLLRRLLLLR i

noncomputable def databaseLLRRLLLRL (i : Nat) : Clause :=
  bif i == 671 then [(162, true), (22, false), (80, true)] else
  bif i == 672 then [(53, true), (80, true)] else
  bif i == 673 then [(80, true)] else
  bif i == 674 then [(157, true)] else
  bif i == 675 then [(96, false)] else
  bif i == 676 then [(148, true), (23, false), (20, false)] else
  bif i == 677 then [(76, false), (82, true), (92, true)] else
  []

noncomputable def databaseLLRRLLLRR (i : Nat) : Clause :=
  bif i == 678 then [(76, true), (13, true), (15, true), (18, false), (14, false), (20, false)] else
  bif i == 679 then [(51, true), (28, false), (21, false), (14, false)] else
  bif i == 680 then [(47, true), (28, false), (92, true), (18, false), (21, false), (14, false)] else
  bif i == 681 then [(35, false), (26, false), (47, false), (92, true), (18, false), (14, false), (20, false)] else
  bif i == 682 then [(13, true), (68, true), (9, false), (76, true), (18, false), (21, false), (14, false), (20, false)] else
  bif i == 683 then [(8, true), (81, true), (32, true), (26, false), (76, true), (28, false), (144, true), (18, false), (23, false), (21, false), (14, false), (20, false)] else
  bif i == 684 then [(81, true), (0, false), (32, true), (26, false), (76, true), (28, false), (53, true), (144, true), (18, false), (23, false), (21, false), (14, false), (20, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i.blt 678 then databaseLLRRLLLRL i else databaseLLRRLLLRR i

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 671 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRLL (i : Nat) : Clause :=
  bif i == 685 then [(26, false), (129, true), (92, true), (144, true), (18, false), (23, false), (21, false), (14, false), (20, false)] else
  bif i == 686 then [(52, true), (7, true), (47, false)] else
  bif i == 687 then [(114, true), (23, true), (20, false), (18, false), (110, false), (26, false)] else
  bif i == 688 then [(108, true), (27, false), (26, false), (28, false)] else
  bif i == 689 then [(51, true)] else
  bif i == 690 then [(90, true)] else
  bif i == 691 then [(163, false)] else
  []

noncomputable def databaseLLRRLLRLR (i : Nat) : Clause :=
  bif i == 692 then [(124, false)] else
  bif i == 693 then [(15, false), (64, true), (14, true), (13, true), (30, false), (31, false), (25, false), (83, true), (18, false), (20, false), (21, false), (26, false)] else
  bif i == 694 then [(10, true), (15, true), (62, true), (14, true), (67, false), (31, false), (83, true), (21, false), (26, false)] else
  bif i == 695 then [(63, false), (39, false), (72, false), (13, true), (33, false), (93, true), (19, false), (26, false)] else
  bif i == 696 then [(64, true), (53, true), (14, true), (13, true), (33, false), (34, false), (30, false), (31, false), (25, false), (93, true), (19, false), (18, false), (20, false), (21, false), (26, false)] else
  bif i == 697 then [(64, false), (14, true), (13, true), (33, false), (31, false), (93, true), (19, false), (18, false), (20, false), (21, false), (26, false)] else
  bif i == 698 then [(14, true), (13, true), (33, false), (34, false), (30, false), (31, false), (25, false), (93, true), (19, false), (18, false), (20, false), (21, false), (26, false)] else
  []

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i.blt 692 then databaseLLRRLLRLL i else databaseLLRRLLRLR i

noncomputable def databaseLLRRLLRRL (i : Nat) : Clause :=
  bif i == 699 then [(77, false), (93, true)] else
  bif i == 700 then [(5, true), (52, true)] else
  bif i == 701 then [(121, true), (110, false), (21, true), (7, false), (2, false), (100, false), (12, false)] else
  bif i == 702 then [(18, true), (122, true), (27, false), (110, false), (21, true), (12, false), (100, false), (7, false)] else
  bif i == 703 then [(122, true), (148, true), (110, false), (21, true), (12, false), (19, true), (100, false), (6, false), (0, false), (7, false)] else
  bif i == 704 then [(10, true), (82, true), (67, false), (9, true), (2, false), (5, false)] else
  bif i == 705 then [(47, true), (37, true), (5, false)] else
  []

noncomputable def databaseLLRRLLRRR (i : Nat) : Clause :=
  bif i == 706 then [(101, false), (122, true), (21, true), (18, true), (12, false), (7, false), (2, false)] else
  bif i == 707 then [(107, false), (20, false), (103, false), (161, true)] else
  bif i == 708 then [(19, true), (161, true), (21, true), (18, true), (12, false), (7, false), (2, false)] else
  bif i == 709 then [(45, true), (68, true), (34, false), (30, false), (27, false), (99, true), (24, false), (22, false), (20, false)] else
  bif i == 710 then [(67, false), (7, false), (3, false), (14, true), (30, false), (16, true), (77, true), (83, true), (25, false), (20, false), (19, false)] else
  bif i == 711 then [(63, true), (12, false)] else
  bif i == 712 then [(100, false), (121, true), (8, false), (9, false), (17, true), (15, false), (12, false), (3, false), (13, false)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i.blt 706 then databaseLLRRLLRRL i else databaseLLRRLLRRR i

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 699 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 685 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLLL (i : Nat) : Clause :=
  bif i == 713 then [(131, true), (25, false)] else
  bif i == 714 then [(127, true), (120, true), (22, false), (20, false), (15, false), (3, false), (8, false), (9, false), (13, false)] else
  bif i == 715 then [(52, true), (10, false), (15, false), (20, false)] else
  bif i == 716 then [(9, false), (12, false), (11, false), (46, true), (3, false), (13, false), (15, false)] else
  bif i == 717 then [(45, false), (16, false), (8, false), (12, false), (52, true)] else
  bif i == 718 then [(18, false), (111, true), (0, false), (6, false), (8, false), (12, false), (3, false), (13, false)] else
  []

noncomputable def databaseLLRRLRLLR (i : Nat) : Clause :=
  bif i == 719 then [(122, true), (21, true), (0, false), (2, false), (103, false), (19, true), (6, false), (7, false), (16, false), (8, false), (12, false), (3, false), (13, false)] else
  bif i == 720 then [(16, false), (162, true), (8, false), (12, false), (11, false), (52, true), (98, false), (3, false), (13, false), (15, false)] else
  bif i == 721 then [(19, true), (160, true), (98, false)] else
  bif i == 722 then [(7, true), (52, true)] else
  bif i == 723 then [(47, true), (52, true), (8, false)] else
  bif i == 724 then [(52, true), (98, false), (11, false), (15, false), (69, false), (3, false), (8, false), (59, false), (67, false)] else
  bif i == 725 then [(101, false), (22, true), (110, false), (27, false), (29, false), (25, true), (98, false), (11, false), (15, false), (5, false), (123, true)] else
  []

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i.blt 719 then databaseLLRRLRLLL i else databaseLLRRLRLLR i

noncomputable def databaseLLRRLRLRL (i : Nat) : Clause :=
  bif i == 726 then [(148, true), (98, false), (19, true), (11, false), (15, false), (59, false), (5, false), (35, true), (8, false), (52, false)] else
  bif i == 727 then [(131, true), (115, true), (122, true), (100, false), (11, false), (15, false), (5, false), (1, false), (8, false)] else
  bif i == 728 then [(122, true), (23, true), (25, true), (27, false), (22, true), (100, false), (15, false)] else
  bif i == 729 then [(103, true), (91, true), (19, true), (11, false), (15, false), (5, false)] else
  bif i == 730 then [(59, true), (52, true), (11, false), (5, false)] else
  bif i == 731 then [(107, false), (132, true), (12, false), (13, false), (6, false), (0, false), (3, false), (8, false), (101, false), (116, true), (123, true), (11, false), (5, false)] else
  bif i == 732 then [(8, false), (91, true), (52, true), (123, true), (19, true), (11, false), (15, false), (5, false)] else
  []

noncomputable def databaseLLRRLRLRR (i : Nat) : Clause :=
  bif i == 733 then [(40, false), (16, false), (7, true), (54, true), (103, false), (127, true), (11, false), (148, false)] else
  bif i == 734 then [(28, false), (29, false), (101, true), (111, true), (127, true), (22, false), (11, false), (15, false)] else
  bif i == 735 then [(30, true), (143, true), (25, false), (29, false), (27, false)] else
  bif i == 736 then [(104, true), (76, true), (18, true), (22, false), (11, false), (139, true), (20, true), (15, false), (24, false), (29, false), (27, false)] else
  bif i == 737 then [(18, true), (104, true), (137, true), (22, true), (11, false), (20, true), (15, false), (108, true), (29, false), (110, false)] else
  bif i == 738 then [(18, false), (139, true), (22, true), (61, true), (20, true), (15, false), (108, true), (127, true)] else
  bif i == 739 then [(139, true), (22, true), (61, true), (20, true), (15, false), (108, true), (29, false), (127, true)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i.blt 733 then databaseLLRRLRLRL i else databaseLLRRLRLRR i

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 726 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRLL (i : Nat) : Clause :=
  bif i == 740 then [(13, true), (34, false), (75, true), (104, true), (10, false), (20, true), (24, false), (29, false)] else
  bif i == 741 then [(122, false), (104, true), (139, false), (61, true), (20, true), (15, false), (108, true), (29, false), (27, false)] else
  bif i == 742 then [(101, false), (122, true), (104, true), (22, true), (15, false), (24, false), (127, true)] else
  bif i == 743 then [(17, true), (121, true), (22, true), (15, false), (24, false), (127, true)] else
  bif i == 744 then [(149, false), (11, false), (115, false), (19, true), (15, false)] else
  bif i == 745 then [(91, true), (11, false), (115, false), (19, true), (22, true), (15, false), (108, true), (127, true)] else
  bif i == 746 then [(71, true), (17, false), (18, false), (15, false)] else
  []

noncomputable def databaseLLRRLRRLR (i : Nat) : Clause :=
  bif i == 747 then [(75, false), (61, false), (11, false), (92, true)] else
  bif i == 748 then [(11, false), (115, false), (19, true), (22, true), (15, false), (108, true), (127, true)] else
  bif i == 749 then [(92, true), (62, false)] else
  bif i == 750 then [(52, true), (8, false), (9, false)] else
  bif i == 751 then [(24, true), (23, true), (107, false), (161, true)] else
  bif i == 752 then [(67, false), (5, false), (11, true), (82, true), (20, false), (16, true), (25, false)] else
  bif i == 753 then [(26, false), (12, false), (5, false), (140, true), (20, false), (19, false), (14, false), (8, false)] else
  []

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i.blt 747 then databaseLLRRLRRLL i else databaseLLRRLRRLR i

noncomputable def databaseLLRRLRRRL (i : Nat) : Clause :=
  bif i == 754 then [(46, false), (54, true), (5, true)] else
  bif i == 755 then [(160, true), (28, true), (25, false), (127, false), (17, false), (110, false), (13, false)] else
  bif i == 756 then [(109, false), (115, true), (20, false), (19, false), (22, false)] else
  bif i == 757 then [(114, true), (22, false), (20, false), (19, false), (108, false)] else
  bif i == 758 then [(53, true), (5, false), (46, false)] else
  bif i == 759 then [(102, false), (159, true), (20, false)] else
  bif i == 760 then [(83, true), (68, false), (14, true), (27, false), (23, false), (16, true), (19, false)] else
  []

noncomputable def databaseLLRRLRRRR (i : Nat) : Clause :=
  bif i == 761 then [(11, false), (44, true), (32, false), (29, false), (23, false), (25, false), (98, true)] else
  bif i == 762 then [(78, false), (95, true), (61, false)] else
  bif i == 763 then [(114, true), (108, false), (19, false), (20, false)] else
  bif i == 764 then [(128, false), (150, true), (139, false), (22, false), (25, false), (19, false)] else
  bif i == 765 then [(67, false), (82, true), (16, true), (13, false), (17, false), (14, true), (77, true), (19, false)] else
  bif i == 766 then [(149, false), (52, false), (63, false), (67, false), (17, true), (14, true), (22, false), (100, true)] else
  bif i == 767 then [(103, false), (110, false), (26, false), (30, false), (31, false), (52, false), (63, false), (67, false), (14, true), (25, false), (20, false)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i.blt 761 then databaseLLRRLRRRL i else databaseLLRRLRRRR i

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 754 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 740 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 713 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLLL (i : Nat) : Clause :=
  bif i == 768 then [(137, false), (52, false), (63, false), (67, false), (17, true), (14, true), (25, false), (22, false), (100, true)] else
  bif i == 769 then [(17, true), (22, false), (26, false), (30, false), (25, false), (99, true), (52, false), (63, false), (67, false), (14, true), (100, true)] else
  bif i == 770 then [(18, false), (32, true), (17, false), (22, false), (127, true), (30, false), (131, false), (52, false), (63, false), (67, false), (14, true), (100, true)] else
  bif i == 771 then [(149, false), (102, false), (127, true), (135, true), (25, false), (52, false), (63, false), (67, false), (14, true), (20, false)] else
  bif i == 772 then [(22, false), (127, true), (135, true), (25, false), (99, true), (52, false), (12, false), (67, false), (14, true), (100, true)] else
  bif i == 773 then [(102, false), (22, true), (110, false), (26, false), (135, true), (25, false), (52, false), (63, false), (67, false), (14, true), (20, false)] else
  []

noncomputable def databaseLLRRRLLLR (i : Nat) : Clause :=
  bif i == 774 then [(127, true), (135, true), (25, false), (52, false), (12, false), (67, false), (14, true), (100, true)] else
  bif i == 775 then [(107, false), (115, true), (160, true), (17, false), (26, false), (127, false), (20, false)] else
  bif i == 776 then [(98, true), (26, false), (127, false), (31, false), (25, false), (52, false), (63, false), (67, false), (14, true), (100, true)] else
  bif i == 777 then [(22, false), (26, false), (127, false), (30, false), (31, false), (25, false), (67, false), (52, false), (63, false), (14, true), (100, true)] else
  bif i == 778 then [(82, true), (24, false), (30, false), (25, false), (67, false), (12, false), (14, true), (20, false)] else
  bif i == 779 then [(26, false), (135, true), (25, false), (67, false), (52, false), (12, false), (14, true), (100, true)] else
  bif i == 780 then [(21, false), (106, false), (24, false), (15, false), (120, true), (25, false), (12, false), (19, false)] else
  []

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i.blt 774 then databaseLLRRRLLLL i else databaseLLRRRLLLR i

noncomputable def databaseLLRRRLLRL (i : Nat) : Clause :=
  bif i == 781 then [(22, true), (24, false), (107, true), (15, false), (120, true), (25, false), (12, false), (19, false)] else
  bif i == 782 then [(22, false), (150, true), (135, true), (25, false), (67, false), (52, false), (12, false), (14, true), (100, true)] else
  bif i == 783 then [(159, true), (22, true), (148, false), (100, true)] else
  bif i == 784 then [(132, true), (26, true), (127, false), (30, false), (31, false)] else
  bif i == 785 then [(102, false), (149, false), (30, false), (67, false), (52, false), (14, true), (25, false), (12, false), (100, true)] else
  bif i == 786 then [(149, false), (30, false), (67, false), (52, false), (14, true), (25, false), (12, false), (100, true)] else
  bif i == 787 then [(114, true), (11, false), (15, false), (98, true), (128, true), (100, true)] else
  []

noncomputable def databaseLLRRRLLRR (i : Nat) : Clause :=
  bif i == 788 then [(81, true), (64, false)] else
  bif i == 789 then [(65, false), (82, true)] else
  bif i == 790 then [(66, false), (83, true)] else
  bif i == 791 then [(81, false), (91, true)] else
  bif i == 792 then [(82, false), (92, true)] else
  bif i == 793 then [(83, false), (93, true)] else
  bif i == 794 then [(84, false), (94, true)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i.blt 788 then databaseLLRRRLLRL i else databaseLLRRRLLRR i

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 781 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRLL (i : Nat) : Clause :=
  bif i == 795 then [(85, false), (95, true)] else
  bif i == 796 then [(91, true), (52, false)] else
  bif i == 797 then [(85, false), (52, false)] else
  bif i == 798 then [(92, true), (53, false)] else
  bif i == 799 then [(54, false), (92, true)] else
  bif i == 800 then [(54, false), (93, true)] else
  bif i == 801 then [(55, false), (94, true)] else
  []

noncomputable def databaseLLRRRLRLR (i : Nat) : Clause :=
  bif i == 802 then [(119, true), (102, false)] else
  bif i == 803 then [(103, false), (120, true)] else
  bif i == 804 then [(104, false), (121, true)] else
  bif i == 805 then [(104, false), (116, false)] else
  bif i == 806 then [(105, false), (122, true)] else
  bif i == 807 then [(105, false), (115, false)] else
  bif i == 808 then [(148, true), (131, false)] else
  []

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i.blt 802 then databaseLLRRRLRLL i else databaseLLRRRLRLR i

noncomputable def databaseLLRRRLRRL (i : Nat) : Clause :=
  bif i == 809 then [(149, true), (132, false)] else
  bif i == 810 then [(150, true), (133, false)] else
  bif i == 811 then [(134, false), (151, true)] else
  bif i == 812 then [(148, false), (158, true)] else
  bif i == 813 then [(149, false), (159, true)] else
  bif i == 814 then [(150, false), (160, true)] else
  bif i == 815 then [(151, false), (161, true)] else
  []

noncomputable def databaseLLRRRLRRR (i : Nat) : Clause :=
  bif i == 816 then [(158, true), (119, false)] else
  bif i == 817 then [(159, true), (120, false)] else
  bif i == 818 then [(121, false), (160, true)] else
  bif i == 819 then [(122, false), (161, true)] else
  bif i == 820 then [(122, false), (149, false)] else
  bif i == 821 then [(123, false), (162, true)] else
  bif i == 822 then [(123, false), (148, false)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLLRRRLRRL i else databaseLLRRRLRRR i

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 809 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 795 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLLL (i : Nat) : Clause :=
  bif i == 823 then [(46, false), (53, true), (54, true)] else
  bif i == 824 then [(94, true), (98, true), (30, false), (67, false), (52, false), (14, true), (25, false), (12, false), (100, true)] else
  bif i == 825 then [(98, true), (30, false), (67, false), (52, false), (14, true), (25, false), (12, false), (100, true)] else
  bif i == 826 then [(45, false), (52, true)] else
  bif i == 827 then [(30, false), (67, false), (6, false), (7, false), (14, true), (111, true), (25, false), (12, false), (16, true), (18, false), (102, false), (100, true)] else
  bif i == 828 then [(149, true), (30, true), (12, false), (5, false), (25, false), (19, false)] else
  []

noncomputable def databaseLLRRRRLLR (i : Nat) : Clause :=
  bif i == 829 then [(35, false), (52, true)] else
  bif i == 830 then [(106, true), (18, false), (100, true)] else
  bif i == 831 then [(61, false), (148, false), (72, false), (83, true), (102, false), (12, true), (52, false), (106, false), (18, false)] else
  bif i == 832 then [(160, true), (8, false), (13, false), (148, false), (102, false), (106, false), (18, false)] else
  bif i == 833 then [(59, true), (13, false), (15, false), (10, false), (11, false), (148, false), (76, false), (102, false), (52, false), (106, false), (18, false), (20, false)] else
  bif i == 834 then [(13, false), (15, false), (10, false), (11, false), (148, false), (76, false), (102, false), (52, false), (18, false), (100, true)] else
  bif i == 835 then [(15, false), (148, false), (72, false), (102, false), (12, true), (52, false), (18, false), (100, true)] else
  []

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i.blt 829 then databaseLLRRRRLLL i else databaseLLRRRRLLR i

noncomputable def databaseLLRRRRLRL (i : Nat) : Clause :=
  bif i == 836 then [(148, false), (14, true), (16, true), (102, false), (12, true), (52, false), (18, false), (100, true)] else
  bif i == 837 then [(14, true), (16, true), (102, false), (12, true), (52, false), (18, false), (100, true)] else
  bif i == 838 then [(72, false), (82, true), (93, true), (34, false), (27, false), (12, true), (20, false)] else
  bif i == 839 then [(63, true), (52, false), (148, true), (102, false), (12, true), (18, false), (100, true)] else
  bif i == 840 then [(107, false), (71, false), (148, false), (102, false), (18, false), (8, false), (63, false), (52, false), (12, true)] else
  bif i == 841 then [(30, false), (132, true), (26, true), (31, false)] else
  bif i == 842 then [(161, true), (23, true), (102, false), (106, false), (30, true), (29, false), (131, false), (27, false)] else
  []

noncomputable def databaseLLRRRRLRR (i : Nat) : Clause :=
  bif i == 843 then [(24, true), (162, true), (27, false), (23, true), (30, true), (29, false), (131, false), (102, false), (106, false)] else
  bif i == 844 then [(14, false), (24, false), (140, true), (81, true), (67, false), (129, true), (100, true)] else
  bif i == 845 then [(16, true), (14, true), (92, true), (20, false)] else
  bif i == 846 then [(64, true), (10, true), (52, true)] else
  bif i == 847 then [(122, true), (106, false), (11, false), (109, false), (18, true), (14, false), (20, false)] else
  bif i == 848 then [(148, true), (109, false), (98, false), (12, false), (123, true), (106, false), (14, false), (61, false), (20, false)] else
  bif i == 849 then [(115, false), (22, false), (7, false), (18, true), (161, true), (12, false)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i.blt 843 then databaseLLRRRRLRL i else databaseLLRRRRLRR i

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 836 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRLL (i : Nat) : Clause :=
  bif i == 850 then [(131, true), (109, true), (16, false), (12, false), (20, false)] else
  bif i == 851 then [(8, true), (15, false), (13, false), (64, true), (17, false)] else
  bif i == 852 then [(53, true), (10, false), (15, false), (4, true), (45, false), (20, false)] else
  bif i == 853 then [(64, false), (4, true), (62, true), (93, true), (21, false), (14, true), (7, true), (16, false), (20, false)] else
  bif i == 854 then [(64, true), (76, true), (21, false), (14, true), (18, false), (8, true), (12, false)] else
  bif i == 855 then [(102, true), (18, false), (16, false), (20, false)] else
  bif i == 856 then [(107, false), (115, true), (161, true), (102, false), (16, false), (12, false), (20, false)] else
  []

noncomputable def databaseLLRRRRRLR (i : Nat) : Clause :=
  bif i == 857 then [(22, false), (13, false), (109, true), (19, false), (18, false), (16, false), (20, false)] else
  bif i == 858 then [(160, true), (106, false), (19, false), (148, false), (102, false), (16, false), (12, false), (20, false)] else
  bif i == 859 then [(150, true), (127, false), (23, false), (25, false), (21, false), (93, true), (24, false), (19, false), (18, false), (16, false), (12, false), (20, false)] else
  bif i == 860 then [(114, true), (24, false), (100, true), (18, false), (16, false), (12, false), (20, false)] else
  bif i == 861 then [(72, false), (92, true), (8, true), (63, false)] else
  bif i == 862 then [(64, true), (15, false), (92, true), (8, true), (71, false), (12, false), (20, false)] else
  bif i == 863 then [(52, true), (24, false), (18, false), (12, false)] else
  []

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i.blt 857 then databaseLLRRRRRLL i else databaseLLRRRRRLR i

noncomputable def databaseLLRRRRRRL (i : Nat) : Clause :=
  bif i == 864 then [(16, false), (20, false), (6, false), (18, false), (81, true), (24, false), (12, false)] else
  bif i == 865 then [(16, true), (6, false), (18, false), (81, true), (12, false)] else
  bif i == 866 then [(107, false), (23, true), (103, false), (162, true)] else
  bif i == 867 then [(7, false), (24, false), (13, false), (8, false), (9, false), (11, false), (14, false), (16, false), (6, false), (18, false), (162, true), (53, true), (12, false)] else
  bif i == 868 then [(24, false), (13, false), (8, false), (9, false), (11, false), (14, false), (16, false), (6, false), (18, false), (162, true), (53, true), (12, false)] else
  bif i == 869 then [(35, false), (45, false), (11, false), (14, false), (8, false), (53, true)] else
  bif i == 870 then [(45, false), (9, false), (11, false), (14, false), (16, false), (6, false), (8, false), (53, true), (12, false)] else
  []

noncomputable def databaseLLRRRRRRR (i : Nat) : Clause :=
  bif i == 871 then [(0, false), (5, true), (9, false), (16, false), (6, false), (8, false), (53, true), (12, false)] else
  bif i == 872 then [(98, false), (23, true), (106, false), (1, false), (7, false), (24, true), (20, true), (123, true), (13, false)] else
  bif i == 873 then [(14, false), (16, false), (6, false), (64, true), (162, true), (13, false), (8, false), (18, false), (92, true), (12, false)] else
  bif i == 874 then [(25, false), (115, false), (19, true), (5, false), (10, false), (15, false), (162, true)] else
  bif i == 875 then [(112, false), (100, false), (7, false), (2, false), (21, true), (123, true), (12, false)] else
  bif i == 876 then [(20, false), (109, true), (5, false), (15, false), (6, false), (81, true), (18, false), (12, false)] else
  bif i == 877 then [(0, true), (15, false), (6, false), (81, true), (162, true), (13, false), (8, false), (18, false), (53, true), (12, false)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i.blt 871 then databaseLLRRRRRRL i else databaseLLRRRRRRR i

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  bif i.blt 864 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  bif i.blt 850 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  bif i.blt 823 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  bif i.blt 768 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i.blt 658 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 439 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLLL (i : Nat) : Clause :=
  bif i == 878 then [(101, false), (25, false), (111, false), (11, false), (16, false), (6, false), (162, true), (13, false)] else
  bif i == 879 then [(25, false), (111, false), (19, true), (0, false), (10, false), (11, false), (15, false), (16, false), (6, false), (162, true), (13, false), (8, false), (53, true), (12, false)] else
  bif i == 880 then [(20, false), (112, false), (100, false), (0, false), (4, true), (10, false), (11, false), (15, false), (16, false), (6, false), (123, true), (53, true), (12, false)] else
  bif i == 881 then [(112, false), (19, true), (0, false), (4, true), (10, false), (11, false), (15, false), (16, false), (6, false), (162, true), (53, true), (12, false)] else
  bif i == 882 then [(23, true), (19, true), (24, true), (0, false), (10, false), (11, false), (15, false), (16, false), (6, false), (162, true), (13, false), (8, false), (53, true), (12, false)] else
  bif i == 883 then [(19, true), (0, false), (10, false), (11, false), (15, false), (16, false), (6, false), (162, true), (13, false), (8, false), (18, false), (53, true), (12, false)] else
  []

noncomputable def databaseLRLLLLLLR (i : Nat) : Clause :=
  bif i == 884 then [(6, false), (81, true), (162, true), (13, false), (8, false), (18, false), (92, true), (12, false)] else
  bif i == 885 then [(21, true), (107, true), (2, false), (35, true), (101, false), (15, false), (5, false), (59, false), (19, true), (11, false), (110, false), (52, false), (7, false), (162, true), (8, false), (12, false)] else
  bif i == 886 then [(98, false), (114, false), (35, true), (101, false), (15, false), (5, false), (59, false), (19, true), (11, false), (52, false), (162, true), (8, false)] else
  bif i == 887 then [(10, false), (11, false), (23, true), (16, false), (7, false), (45, false), (72, true), (162, true), (13, false), (8, false), (18, false), (53, true), (12, false)] else
  bif i == 888 then [(11, false), (23, true), (16, false), (7, false), (45, false), (72, true), (64, true), (162, true), (13, false), (8, false), (18, false), (53, true), (12, false)] else
  bif i == 889 then [(11, true), (16, false), (7, false), (45, false), (64, true), (13, false), (92, true)] else
  bif i == 890 then [(16, false), (81, true), (162, true), (13, false), (8, false), (18, false), (92, true), (12, false)] else
  []

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  bif i.blt 884 then databaseLRLLLLLLL i else databaseLRLLLLLLR i

noncomputable def databaseLRLLLLLRL (i : Nat) : Clause :=
  bif i == 891 then [(5, false), (2, false), (21, true), (9, false), (10, false), (15, false), (121, true), (12, false), (35, true), (7, false), (13, false)] else
  bif i == 892 then [(2, false), (9, false), (10, false), (15, false), (148, false), (39, false), (18, false), (12, false), (35, true), (45, false), (7, false), (4, true), (8, false), (13, false)] else
  bif i == 893 then [(64, true), (15, false), (14, false), (18, false), (23, false), (12, false), (35, true), (45, false), (7, false), (4, true), (8, false), (13, false), (11, true)] else
  bif i == 894 then [(111, false), (102, false), (21, true), (15, false), (161, true), (8, false), (1, false)] else
  bif i == 895 then [(72, true), (10, false), (15, true), (18, false), (12, false)] else
  bif i == 896 then [(45, false), (4, true), (53, true), (7, false), (9, false), (1, false)] else
  bif i == 897 then [(53, true), (54, true), (48, false), (7, true), (9, false), (12, false), (0, false)] else
  []

noncomputable def databaseLRLLLLLRR (i : Nat) : Clause :=
  bif i == 898 then [(14, false), (16, false), (2, false), (5, false), (62, true), (8, false), (12, false)] else
  bif i == 899 then [(45, false), (53, true), (16, false), (37, false), (8, false), (12, false)] else
  bif i == 900 then [(45, true), (5, false), (59, true)] else
  bif i == 901 then [(13, false), (19, false), (18, true), (1, false), (7, false), (121, true), (5, false), (9, false)] else
  bif i == 902 then [(61, true), (7, false), (59, true)] else
  bif i == 903 then [(14, true), (16, true), (73, true), (68, false), (102, false), (1, false), (63, false), (59, true)] else
  bif i == 904 then [(159, true), (120, true), (14, false), (102, false), (9, false)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i.blt 898 then databaseLRLLLLLRL i else databaseLRLLLLLRR i

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 891 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRLL (i : Nat) : Clause :=
  bif i == 905 then [(131, true), (15, false), (114, true), (1, false), (8, false)] else
  bif i == 906 then [(29, false), (15, false), (17, false), (101, true), (114, true), (128, true), (14, false), (1, false), (8, false)] else
  bif i == 907 then [(120, true), (14, false), (16, true), (68, false), (100, false), (1, false), (63, false), (59, true)] else
  bif i == 908 then [(16, true), (73, true), (68, false), (100, false), (1, false), (63, false), (59, true)] else
  bif i == 909 then [(28, false), (137, false), (27, false), (26, false), (114, false), (22, true), (15, false), (29, false), (144, true), (161, true), (100, false)] else
  bif i == 910 then [(98, true), (14, false), (15, false), (16, false)] else
  []

noncomputable def databaseLRLLLLRLR (i : Nat) : Clause :=
  bif i == 911 then [(103, false), (110, false), (22, true), (15, false), (29, false), (144, true), (161, true), (100, false), (9, false)] else
  bif i == 912 then [(103, true), (106, false), (15, false), (120, false), (16, false), (68, false), (100, false), (63, false), (52, false)] else
  bif i == 913 then [(15, false), (29, false), (120, false), (16, false), (68, false), (100, false), (35, true), (63, false), (59, true)] else
  bif i == 914 then [(29, false), (120, false), (16, false), (68, false), (100, false), (35, true), (63, false), (59, true)] else
  bif i == 915 then [(120, false), (16, false), (68, false), (100, false), (35, true), (63, false), (59, true)] else
  bif i == 916 then [(29, true), (138, true), (136, true), (132, true), (20, false), (15, false), (18, false), (114, true), (16, false), (9, false)] else
  bif i == 917 then [(15, false), (17, false), (18, false), (101, true), (114, true), (16, false), (68, false), (119, false), (1, false), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i.blt 911 then databaseLRLLLLRLL i else databaseLRLLLLRLR i

noncomputable def databaseLRLLLLRRL (i : Nat) : Clause :=
  bif i == 918 then [(22, true), (29, false), (128, true), (17, false), (101, true), (114, true)] else
  bif i == 919 then [(110, true), (22, false), (132, true), (18, false), (101, true), (16, false)] else
  bif i == 920 then [(25, false), (22, false), (149, true), (17, false), (18, false), (1, false), (9, false)] else
  bif i == 921 then [(29, false), (17, false), (18, false), (101, true), (114, true), (16, false), (68, false), (119, false), (35, true), (63, false), (59, true)] else
  bif i == 922 then [(68, false), (78, true), (100, false), (35, true), (63, false), (59, true)] else
  bif i == 923 then [(149, true), (24, false), (17, false), (22, false), (29, true), (12, false)] else
  bif i == 924 then [(25, true), (114, true), (98, true), (22, false), (29, true), (12, false), (119, false), (67, false), (35, true), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLLRRR (i : Nat) : Clause :=
  bif i == 925 then [(53, true), (4, true), (45, false), (54, true), (12, false), (35, true), (9, false)] else
  bif i == 926 then [(71, true), (98, true)] else
  bif i == 927 then [(24, false), (101, true), (53, true), (72, true), (54, true), (128, true), (17, false), (18, false), (22, false), (12, false), (35, true), (59, true)] else
  bif i == 928 then [(114, true), (98, true), (22, false), (29, true), (12, false), (119, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 929 then [(98, true), (22, false), (29, true), (12, false), (102, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 930 then [(53, true), (16, false), (54, true), (12, false), (35, true), (59, true)] else
  bif i == 931 then [(16, false), (17, false), (103, false), (98, false), (22, false), (29, true), (12, false), (67, false), (35, true), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i.blt 925 then databaseLRLLLLRRL i else databaseLRLLLLRRR i

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 918 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 905 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLLL (i : Nat) : Clause :=
  bif i == 932 then [(17, false), (103, false), (98, false), (22, false), (29, true), (12, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 933 then [(16, true), (17, true), (103, false), (129, false), (12, false), (100, false), (67, false), (63, false), (59, true)] else
  bif i == 934 then [(22, false), (29, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 935 then [(17, true), (29, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 936 then [(120, false), (16, false), (29, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 937 then [(16, false), (29, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLRLLR (i : Nat) : Clause :=
  bif i == 938 then [(120, true), (16, true), (22, true), (129, false), (12, false), (100, false), (67, false), (63, false), (59, true)] else
  bif i == 939 then [(29, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 940 then [(21, false), (106, false), (18, false), (120, false), (16, true), (12, false), (102, false), (67, false), (0, false), (63, false), (59, true)] else
  bif i == 941 then [(107, false), (110, false), (101, true), (69, false), (29, false), (102, false), (67, false), (63, false), (59, true)] else
  bif i == 942 then [(110, true), (17, false), (149, true), (29, false), (1, false), (9, false)] else
  bif i == 943 then [(22, true), (107, true), (18, false), (120, false), (16, true), (12, false), (102, false), (67, false), (0, false), (63, false), (59, true)] else
  bif i == 944 then [(103, true), (120, false), (16, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i.blt 938 then databaseLRLLLRLLL i else databaseLRLLLRLLR i

noncomputable def databaseLRLLLRLRL (i : Nat) : Clause :=
  bif i == 945 then [(70, false), (98, false), (103, false), (120, false), (29, false), (67, false), (63, false), (59, true)] else
  bif i == 946 then [(15, false), (107, true), (120, false), (16, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 947 then [(107, true), (120, false), (16, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 948 then [(120, false), (16, true), (12, false), (100, false), (67, false), (35, true), (63, false), (59, true)] else
  bif i == 949 then [(148, true), (17, false), (101, true), (114, true), (29, false), (12, false)] else
  bif i == 950 then [(131, true), (16, true), (73, true), (17, false), (101, true), (114, true), (29, false), (1, false), (59, true)] else
  bif i == 951 then [(127, true), (131, false), (16, true), (73, true), (17, false), (18, false), (114, true), (119, false), (29, false), (1, false), (12, false), (67, false), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLRLRR (i : Nat) : Clause :=
  bif i == 952 then [(70, false), (127, false), (120, true), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 953 then [(15, false), (18, false), (107, true), (29, false), (1, false), (12, false), (59, true)] else
  bif i == 954 then [(16, true), (15, true), (120, true), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 955 then [(120, true), (107, true), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 956 then [(120, false), (18, false), (15, true), (16, false), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 957 then [(120, true), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 958 then [(15, true), (16, false), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRLLLRLRL i else databaseLRLLLRLRR i

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 945 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRLL (i : Nat) : Clause :=
  bif i == 959 then [(114, true), (18, true), (15, false), (16, false), (120, false), (29, false), (100, false), (35, true), (12, false), (59, true)] else
  bif i == 960 then [(18, true), (15, false), (16, false), (120, false), (29, false), (100, false), (35, true), (12, false), (59, true)] else
  bif i == 961 then [(93, true), (16, false), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 962 then [(16, false), (100, false), (35, true), (12, false), (67, false), (63, false), (59, true)] else
  bif i == 963 then [(100, false), (35, true), (59, true), (12, false), (67, false), (63, false)] else
  bif i == 964 then [(160, true), (107, false), (120, false), (20, false)] else
  bif i == 965 then [(3, false), (18, true), (110, false), (27, false), (121, true), (15, false), (46, true), (12, false), (9, false)] else
  []

noncomputable def databaseLRLLLRRLR (i : Nat) : Clause :=
  bif i == 966 then [(47, true), (59, true)] else
  bif i == 967 then [(73, false), (98, false), (1, false), (7, false), (20, false), (148, false), (63, false), (52, false)] else
  bif i == 968 then [(18, true), (70, false), (1, false), (10, true), (7, false), (2, false), (20, false), (129, false), (63, false), (59, true)] else
  bif i == 969 then [(82, true), (120, true), (18, false), (70, false), (10, true), (3, false), (20, false), (63, false), (8, false)] else
  bif i == 970 then [(14, false), (160, true), (4, false), (2, false), (20, false), (129, false), (59, true)] else
  bif i == 971 then [(100, true), (22, true), (17, false), (73, false), (115, true), (18, false), (3, false), (20, false), (148, false), (63, false), (59, true)] else
  bif i == 972 then [(120, true), (70, false), (1, false), (4, false), (10, true), (7, false), (37, true), (16, true), (20, false), (129, false), (12, false), (59, true)] else
  []

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i.blt 966 then databaseLRLLLRRLL i else databaseLRLLLRRLR i

noncomputable def databaseLRLLLRRRL (i : Nat) : Clause :=
  bif i == 973 then [(45, true), (37, true), (36, true), (44, true), (16, true), (20, false), (129, false), (12, false), (59, true)] else
  bif i == 974 then [(82, true), (14, true), (11, true), (0, false), (5, false), (16, true), (20, false), (63, false)] else
  bif i == 975 then [(127, true), (13, false), (15, false), (120, true), (3, false), (20, false), (59, true)] else
  bif i == 976 then [(119, true), (7, false), (2, false), (20, false), (12, false)] else
  bif i == 977 then [(22, true), (110, false), (27, false), (120, true), (14, true), (3, false), (16, true), (20, false), (148, false), (63, false), (59, true)] else
  bif i == 978 then [(14, true), (119, false), (7, false), (0, false), (5, false), (3, false), (16, true), (20, false), (29, true), (12, false), (59, true)] else
  bif i == 979 then [(19, false), (114, true), (14, false), (4, false), (20, false), (9, false)] else
  []

noncomputable def databaseLRLLLRRRR (i : Nat) : Clause :=
  bif i == 980 then [(100, false), (17, true), (127, false), (14, false), (7, false), (0, false), (2, false), (3, false), (16, true), (29, true), (12, false), (59, true)] else
  bif i == 981 then [(22, false), (7, false), (0, false), (4, false), (5, false), (2, false), (3, false), (16, true), (20, false), (29, true), (12, false), (59, true)] else
  bif i == 982 then [(102, false), (110, false), (114, false), (22, true), (127, false), (14, false), (7, false), (0, false), (29, true), (162, true)] else
  bif i == 983 then [(19, false), (22, true), (82, true), (127, false), (14, false), (7, false), (0, false), (4, false), (5, false), (3, false), (16, true), (20, false), (29, true), (59, true)] else
  bif i == 984 then [(110, true), (18, false), (82, true), (11, true), (5, false), (3, false), (16, true), (20, false), (8, false)] else
  bif i == 985 then [(110, false), (102, false), (22, true), (127, false), (14, false), (7, false), (0, false), (29, true), (162, true)] else
  bif i == 986 then [(53, true), (16, true), (35, false), (20, false), (29, true), (12, false), (59, true)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i.blt 980 then databaseLRLLLRRRL i else databaseLRLLLRRRR i

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 973 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 959 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 932 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLLL (i : Nat) : Clause :=
  bif i == 987 then [(120, true), (82, true), (102, false), (100, true), (110, false), (11, true), (5, false), (16, true), (20, false), (9, false)] else
  bif i == 988 then [(149, true), (19, false), (5, false), (14, false), (20, false), (129, false), (12, false), (8, false)] else
  bif i == 989 then [(102, false), (110, false), (18, false), (76, true), (82, true), (120, true), (11, true), (5, false), (14, false), (16, true), (20, false), (9, false)] else
  bif i == 990 then [(102, true), (15, false), (13, false), (11, false)] else
  bif i == 991 then [(17, false), (15, false), (13, false), (121, true), (161, true), (11, false), (8, false), (127, true), (7, false), (12, false)] else
  bif i == 992 then [(114, true), (18, false), (27, false), (23, true), (15, false)] else
  []

noncomputable def databaseLRLLRLLLR (i : Nat) : Clause :=
  bif i == 993 then [(52, true), (8, false), (39, false)] else
  bif i == 994 then [(121, true), (27, false), (23, true), (100, false), (15, false), (17, true)] else
  bif i == 995 then [(52, false), (121, false), (26, false), (27, false), (23, true), (103, false), (100, false), (81, false), (63, false), (15, false), (11, false)] else
  bif i == 996 then [(127, true), (39, false), (23, true), (7, false), (100, false), (75, false), (63, false), (13, false), (15, false), (17, true), (11, false)] else
  bif i == 997 then [(12, false), (81, true), (15, false), (11, false), (69, false)] else
  bif i == 998 then [(81, true), (68, true), (7, false), (15, false), (11, false), (69, false)] else
  bif i == 999 then [(61, false), (8, true), (92, true), (7, false), (15, false), (11, false), (71, false)] else
  []

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i.blt 993 then databaseLRLLRLLLL i else databaseLRLLRLLLR i

noncomputable def databaseLRLLRLLRL (i : Nat) : Clause :=
  bif i == 1000 then [(100, false), (103, true), (121, true), (23, true), (12, false), (2, false), (52, true)] else
  bif i == 1001 then [(18, false), (100, true), (148, false), (23, true), (12, false), (8, true), (52, true), (75, false), (15, false)] else
  bif i == 1002 then [(103, false), (121, true), (19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1003 then [(18, true), (121, true), (19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1004 then [(121, true), (19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1005 then [(92, true), (71, false), (64, false), (39, false), (52, true), (15, false), (11, false)] else
  bif i == 1006 then [(148, true), (19, false), (12, false), (5, false)] else
  []

noncomputable def databaseLRLLRLLRR (i : Nat) : Clause :=
  bif i == 1007 then [(18, false), (19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1008 then [(162, true), (100, false), (21, true), (18, true), (148, false), (2, false), (23, true), (12, false), (7, false)] else
  bif i == 1009 then [(100, false), (21, true), (14, false), (18, true), (148, false), (4, false), (8, true), (2, false), (23, true), (19, false), (12, false), (7, false)] else
  bif i == 1010 then [(71, true), (19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1011 then [(19, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1012 then [(16, true), (99, false), (148, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1013 then [(99, false), (23, true), (148, false), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1007 then databaseLRLLRLLRL i else databaseLRLLRLLRR i

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRLL (i : Nat) : Clause :=
  bif i == 1014 then [(21, true), (22, true), (23, true), (148, false), (18, true), (2, false), (19, true), (12, false), (52, true), (15, false)] else
  bif i == 1015 then [(23, true), (148, false), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1016 then [(20, false), (16, true), (17, false), (23, false), (148, false), (98, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1017 then [(16, true), (106, false), (17, false), (23, false), (148, false), (98, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1018 then [(101, false), (107, false), (21, true), (129, false), (123, true), (18, true), (2, false), (12, false), (7, false)] else
  bif i == 1019 then [(17, false), (148, false), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1020 then [(20, false), (106, false), (16, false), (104, false), (148, false), (12, false), (52, true), (15, false)] else
  []

noncomputable def databaseLRLLRLRLR (i : Nat) : Clause :=
  bif i == 1021 then [(148, false), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1022 then [(107, false), (101, false), (108, false), (110, false), (29, false), (18, true), (5, false), (11, false)] else
  bif i == 1023 then [(101, false), (21, true), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1024 then [(21, true), (18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1025 then [(20, false), (72, false), (34, false), (27, false), (83, true), (52, true), (15, false)] else
  bif i == 1026 then [(18, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1027 then [(83, true), (115, true), (64, false), (61, false), (127, true), (72, false), (27, false), (18, false), (12, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1021 then databaseLRLLRLRLL i else databaseLRLLRLRLR i

noncomputable def databaseLRLLRLRRL (i : Nat) : Clause :=
  bif i == 1028 then [(160, true), (103, false), (110, false), (2, false), (19, true), (12, false), (7, false)] else
  bif i == 1029 then [(127, true), (72, false), (27, false), (34, false), (103, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1030 then [(17, false), (127, false), (162, true), (103, false), (108, false), (2, false), (12, false), (52, true), (11, false)] else
  bif i == 1031 then [(72, false), (27, false), (34, false), (162, true), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1032 then [(14, false), (71, false), (83, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1033 then [(127, false), (69, false), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1034 then [(98, false), (8, false), (69, false), (101, false), (18, false), (12, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRLRRR (i : Nat) : Clause :=
  bif i == 1035 then [(148, true), (34, true)] else
  bif i == 1036 then [(8, false), (69, false), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1037 then [(121, true), (101, false), (110, false), (2, false), (12, false), (7, false)] else
  bif i == 1038 then [(72, false), (148, false), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1039 then [(91, true), (123, true), (9, true), (19, true), (52, true), (15, false), (11, false)] else
  bif i == 1040 then [(21, true), (122, true), (101, false), (110, false), (2, false), (12, false), (7, false)] else
  bif i == 1041 then [(148, false), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1035 then databaseLRLLRLRRL i else databaseLRLLRLRRR i

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 1028 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 1014 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLLL (i : Nat) : Clause :=
  bif i == 1042 then [(69, false), (101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1043 then [(101, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1044 then [(148, true), (112, true), (16, false), (20, false), (12, false)] else
  bif i == 1045 then [(16, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1046 then [(121, false), (148, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1047 then [(14, false), (121, true), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRLLR (i : Nat) : Clause :=
  bif i == 1048 then [(160, true), (148, false), (110, false), (2, false), (19, true), (12, false), (7, false)] else
  bif i == 1049 then [(148, false), (2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1050 then [(2, false), (12, false), (52, true), (15, false), (11, false)] else
  bif i == 1051 then [(2, true), (52, true)] else
  bif i == 1052 then [(61, false), (23, true), (65, true), (75, false), (131, true), (100, false), (9, true), (1, false), (15, false), (11, false)] else
  bif i == 1053 then [(23, true), (65, true), (75, false), (148, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1054 then [(14, true), (83, true), (148, true), (3, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1048 then databaseLRLLRRLLL i else databaseLRLLRRLLR i

noncomputable def databaseLRLLRRLRL (i : Nat) : Clause :=
  bif i == 1055 then [(23, false), (14, false), (148, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1056 then [(10, true), (115, false), (60, false), (83, true), (100, false), (9, true), (67, false), (2, false), (5, false)] else
  bif i == 1057 then [(83, true), (148, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1058 then [(148, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1059 then [(23, true), (20, false), (128, true), (18, false), (114, true), (15, false)] else
  bif i == 1060 then [(13, false), (138, true), (27, false), (28, false), (23, false), (20, false), (18, false), (6, false)] else
  bif i == 1061 then [(160, true), (3, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRLRR (i : Nat) : Clause :=
  bif i == 1062 then [(10, true), (23, false), (98, true), (83, true), (9, true), (3, false), (12, true), (52, true)] else
  bif i == 1063 then [(68, false), (103, false), (14, true), (129, false), (71, false), (77, true), (148, false), (52, true), (11, false)] else
  bif i == 1064 then [(23, false), (98, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1065 then [(16, false), (10, false), (13, false), (98, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1066 then [(10, false), (13, false), (98, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1067 then [(10, true), (98, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1068 then [(98, true), (3, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1062 then databaseLRLLRRLRL i else databaseLRLLRRLRR i

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 1055 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRLL (i : Nat) : Clause :=
  bif i == 1069 then [(92, true), (68, false), (9, true), (52, true), (11, false)] else
  bif i == 1070 then [(68, false), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1071 then [(8, false), (64, false), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1072 then [(161, true), (17, true), (21, true), (16, false), (98, false), (148, false), (100, false)] else
  bif i == 1073 then [(71, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1074 then [(82, true), (3, false), (52, true), (15, false), (11, false)] else
  bif i == 1075 then [(3, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRRLR (i : Nat) : Clause :=
  bif i == 1076 then [(121, true), (18, true), (106, false), (14, false), (103, false), (20, false), (100, false), (11, false)] else
  bif i == 1077 then [(71, true), (103, false), (20, false), (100, false), (101, true), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1078 then [(19, true), (101, true), (98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1079 then [(13, false), (103, false), (100, false), (75, false), (20, false), (19, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1080 then [(100, false), (71, false), (20, false), (19, false), (98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1081 then [(160, true), (103, false), (20, false), (19, false)] else
  bif i == 1082 then [(83, true), (71, false), (10, true), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1076 then databaseLRLLRRRLL i else databaseLRLLRRRLR i

noncomputable def databaseLRLLRRRRL (i : Nat) : Clause :=
  bif i == 1083 then [(13, false), (99, true), (115, true), (100, true), (19, false), (52, true), (15, false), (11, false)] else
  bif i == 1084 then [(108, false), (72, true), (160, true), (20, false), (23, true), (19, false), (102, false), (52, true), (11, false)] else
  bif i == 1085 then [(71, false), (20, false), (19, false), (98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1086 then [(108, true), (75, false), (120, false), (14, false), (61, false), (19, false), (4, false), (8, true)] else
  bif i == 1087 then [(68, false), (106, false), (14, false), (77, true), (61, false), (20, false), (23, true), (19, false), (102, false), (161, true), (4, false), (8, true), (52, true), (11, false)] else
  bif i == 1088 then [(20, false), (19, false), (98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1089 then [(13, false), (103, false), (100, false), (19, false), (161, true), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRRRR (i : Nat) : Clause :=
  bif i == 1090 then [(111, false), (68, false), (109, true), (103, false), (19, false), (161, true), (52, true), (11, false)] else
  bif i == 1091 then [(19, false), (98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1092 then [(98, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1093 then [(129, false), (25, true), (110, false), (103, false), (18, false), (161, true), (15, false)] else
  bif i == 1094 then [(25, true), (108, false), (103, false), (17, false), (18, false), (161, true), (5, false), (15, false), (11, false)] else
  bif i == 1095 then [(108, false), (103, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1096 then [(103, false), (161, true), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i.blt 1090 then databaseLRLLRRRRL i else databaseLRLLRRRRR i

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  bif i.blt 1083 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  bif i.blt 1069 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  bif i.blt 1042 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  bif i.blt 987 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLLL (i : Nat) : Clause :=
  bif i == 1097 then [(114, true), (22, true), (132, true), (101, true), (17, false)] else
  bif i == 1098 then [(143, true), (34, false), (132, true), (25, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1099 then [(119, true), (128, true), (98, true), (15, false), (11, false)] else
  bif i == 1100 then [(34, false), (132, true), (25, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1101 then [(132, true), (25, false), (161, true), (52, true), (15, false), (11, false)] else
  bif i == 1102 then [(93, true), (161, true), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLLLR (i : Nat) : Clause :=
  bif i == 1103 then [(119, true), (18, false), (7, false), (15, false), (11, false)] else
  bif i == 1104 then [(100, true), (23, true), (19, false), (25, true), (160, true), (17, false), (18, false)] else
  bif i == 1105 then [(19, false), (25, true), (160, true), (17, false), (18, false), (7, false), (15, false), (11, false)] else
  bif i == 1106 then [(23, true), (115, true), (20, false), (25, true), (128, true), (18, false), (15, false)] else
  bif i == 1107 then [(161, true), (52, true), (15, false), (11, false)] else
  bif i == 1108 then [(98, true), (52, true), (15, false), (11, false)] else
  bif i == 1109 then [(71, false), (52, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1103 then databaseLRLRLLLLL i else databaseLRLRLLLLR i

noncomputable def databaseLRLRLLLRL (i : Nat) : Clause :=
  bif i == 1110 then [(10, true), (52, true), (15, false), (11, false)] else
  bif i == 1111 then [(105, false), (162, true), (106, false)] else
  bif i == 1112 then [(99, false), (52, true), (15, false), (11, false)] else
  bif i == 1113 then [(19, false), (52, true), (15, false), (11, false)] else
  bif i == 1114 then [(23, true), (104, false), (162, true), (106, false)] else
  bif i == 1115 then [(52, true), (15, false), (11, false)] else
  bif i == 1116 then [(17, false), (14, false), (7, false), (32, false), (27, false), (29, false), (81, true), (53, true), (22, false), (23, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLLRR (i : Nat) : Clause :=
  bif i == 1117 then [(14, false), (7, false), (33, false), (32, false), (26, false), (27, false), (28, false), (29, false), (92, true), (22, false), (23, false), (99, true), (15, false), (11, false)] else
  bif i == 1118 then [(7, false), (33, false), (32, false), (26, false), (27, false), (28, false), (29, false), (76, true), (34, false), (92, true), (22, false), (23, false), (99, true), (15, false), (11, false)] else
  bif i == 1119 then [(13, true), (68, true), (71, false), (81, true)] else
  bif i == 1120 then [(71, false), (33, false), (32, false), (27, false), (28, false), (29, false), (76, true), (81, true), (53, true), (22, false), (23, false), (99, true), (11, false)] else
  bif i == 1121 then [(110, false), (21, true), (104, false), (23, false), (99, true), (106, false), (15, false), (11, false)] else
  bif i == 1122 then [(21, true), (104, false), (23, false), (99, true), (106, false), (15, false), (11, false)] else
  bif i == 1123 then [(127, false), (16, false), (21, false), (104, false), (23, false), (106, false), (162, true), (11, false)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1117 then databaseLRLRLLLRL i else databaseLRLRLLLRR i

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 1110 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRLL (i : Nat) : Clause :=
  bif i == 1124 then [(16, false), (21, false), (104, false), (23, false), (106, false), (162, true), (11, false)] else
  bif i == 1125 then [(53, true), (47, false), (63, true), (14, false), (13, false), (23, false), (99, true), (11, false)] else
  bif i == 1126 then [(81, true), (69, false), (121, false), (23, false), (99, true), (15, false), (11, false)] else
  bif i == 1127 then [(104, false), (23, false), (99, true), (106, false), (15, false), (11, false)] else
  bif i == 1128 then [(148, true), (81, false), (23, false), (106, false), (101, false), (15, false), (11, false)] else
  bif i == 1129 then [(12, false), (29, false), (143, true), (24, false), (25, false), (46, true), (107, true), (128, true), (17, false), (18, false), (23, false), (15, false)] else
  bif i == 1130 then [(81, false), (23, false), (106, false), (101, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLRLR (i : Nat) : Clause :=
  bif i == 1131 then [(12, true), (81, true), (71, false), (17, false), (15, false), (11, false)] else
  bif i == 1132 then [(23, false), (106, false), (101, false), (15, false), (11, false)] else
  bif i == 1133 then [(161, true), (23, true), (106, false), (103, false)] else
  bif i == 1134 then [(12, false), (8, false), (13, false), (92, true), (18, false), (15, false), (11, false)] else
  bif i == 1135 then [(13, false), (12, false), (92, true), (17, false), (18, false), (15, false), (11, false)] else
  bif i == 1136 then [(106, false), (101, false), (15, false), (11, false)] else
  bif i == 1137 then [(127, true), (17, false), (16, false), (12, false), (46, true), (106, true), (11, false)] else
  []

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1131 then databaseLRLRLLRLL i else databaseLRLRLLRLR i

noncomputable def databaseLRLRLLRRL (i : Nat) : Clause :=
  bif i == 1138 then [(25, false), (28, false), (29, false), (143, true), (17, false), (106, true)] else
  bif i == 1139 then [(135, true), (132, true), (16, false), (21, false), (11, false)] else
  bif i == 1140 then [(17, false), (104, false), (16, false), (12, false), (46, true), (106, true), (162, true), (11, false)] else
  bif i == 1141 then [(26, false), (30, false), (139, true), (17, true), (22, false), (101, false), (162, true)] else
  bif i == 1142 then [(26, true), (137, true), (132, true), (16, false), (64, true), (106, true), (15, false)] else
  bif i == 1143 then [(143, true), (17, true), (132, true), (16, false), (64, true), (101, false), (15, false), (11, false)] else
  bif i == 1144 then [(12, false), (67, false), (92, true), (101, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLRRR (i : Nat) : Clause :=
  bif i == 1145 then [(68, false), (81, true), (92, true), (21, false), (11, false)] else
  bif i == 1146 then [(71, true), (13, false), (16, false), (64, true), (101, false), (15, false), (11, false)] else
  bif i == 1147 then [(12, true), (16, false), (92, true), (101, false), (15, false), (11, false)] else
  bif i == 1148 then [(18, false), (14, true), (13, false), (12, false), (16, false), (81, true), (92, true), (21, false), (162, true)] else
  bif i == 1149 then [(16, false), (92, true), (101, false), (15, false), (11, false)] else
  bif i == 1150 then [(92, true), (101, false), (15, false), (11, false)] else
  bif i == 1151 then [(81, true), (69, false), (101, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1145 then databaseLRLRLLRRL i else databaseLRLRLLRRR i

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 1138 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 1124 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLLL (i : Nat) : Clause :=
  bif i == 1152 then [(17, true), (161, true), (21, false), (101, false), (15, false)] else
  bif i == 1153 then [(104, false), (75, false), (81, false), (101, false), (15, false), (11, false)] else
  bif i == 1154 then [(121, false), (12, true), (69, false), (101, false), (15, false), (11, false)] else
  bif i == 1155 then [(13, false), (64, true), (28, false), (23, false), (18, false), (17, false), (15, false)] else
  bif i == 1156 then [(27, false), (114, true), (18, false), (12, true), (69, false), (17, false), (132, true), (21, false), (22, false), (120, false), (52, false), (15, false)] else
  bif i == 1157 then [(12, true), (69, false), (101, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLRLLR (i : Nat) : Clause :=
  bif i == 1158 then [(127, false), (12, false), (161, true), (106, true), (101, false), (15, false)] else
  bif i == 1159 then [(28, false), (29, false), (139, false), (26, false), (27, false), (12, false), (161, true), (21, false), (101, false), (15, false)] else
  bif i == 1160 then [(131, false), (32, true), (26, false), (161, true), (22, false), (101, false)] else
  bif i == 1161 then [(12, false), (161, true), (106, true), (101, false), (15, false)] else
  bif i == 1162 then [(139, false), (31, true), (26, false), (27, false), (135, false), (149, true)] else
  bif i == 1163 then [(129, true), (59, false), (34, false), (31, true), (26, false), (27, false), (16, false), (67, false), (161, true), (22, false), (101, false), (52, false)] else
  bif i == 1164 then [(26, false), (27, false), (101, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1158 then databaseLRLRLRLLL i else databaseLRLRLRLLR i

noncomputable def databaseLRLRLRLRL (i : Nat) : Clause :=
  bif i == 1165 then [(26, true), (135, false), (16, false), (161, true), (106, true), (101, false), (52, false), (15, false)] else
  bif i == 1166 then [(101, false), (15, false), (11, false)] else
  bif i == 1167 then [(18, true), (28, true), (33, false), (21, false), (161, true), (127, false)] else
  bif i == 1168 then [(98, false), (106, false), (28, true), (32, false), (26, false), (161, true), (127, false)] else
  bif i == 1169 then [(16, false), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1170 then [(130, false), (98, true), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1171 then [(100, true), (98, true), (21, false)] else
  []

noncomputable def databaseLRLRLRLRR (i : Nat) : Clause :=
  bif i == 1172 then [(98, true), (28, true), (22, true), (120, true), (21, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1173 then [(28, true), (34, false), (22, true), (120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1174 then [(98, false), (33, false), (28, false), (34, false), (22, true), (30, false), (120, true), (16, true), (21, false), (127, false), (52, false), (15, false)] else
  bif i == 1175 then [(34, false), (22, true), (30, false), (120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1176 then [(102, true), (21, false)] else
  bif i == 1177 then [(22, true), (30, false), (120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1178 then [(34, true), (23, false), (25, false), (28, false), (22, false), (30, false), (103, true), (69, false), (143, true), (21, false), (26, false), (127, false), (101, true), (52, false), (15, false)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1172 then databaseLRLRLRLRL i else databaseLRLRLRLRR i

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 1165 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRLL (i : Nat) : Clause :=
  bif i == 1179 then [(23, false), (25, false), (15, false), (28, false), (22, false), (30, false), (103, true), (69, false), (143, true), (21, false), (26, false), (127, false), (101, true), (52, false)] else
  bif i == 1180 then [(28, false), (22, false), (30, false), (120, true), (69, false), (143, true), (21, false), (26, false), (127, false), (101, true), (52, false), (15, false)] else
  bif i == 1181 then [(18, true), (23, false), (103, true), (21, false), (15, false)] else
  bif i == 1182 then [(23, false), (25, false), (29, false), (22, false), (30, false), (120, true), (138, true), (21, false), (26, false), (15, false)] else
  bif i == 1183 then [(34, true), (29, false), (30, false), (143, true)] else
  bif i == 1184 then [(25, false), (135, true), (34, false), (77, true), (29, false), (22, false), (30, false), (120, true), (69, false), (138, true), (150, true), (21, false), (26, false), (52, false), (15, false)] else
  bif i == 1185 then [(30, false), (120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLRRLR (i : Nat) : Clause :=
  bif i == 1186 then [(100, true), (18, false), (22, false), (21, false)] else
  bif i == 1187 then [(28, true), (120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1188 then [(22, false), (28, false), (34, false), (31, false), (111, true), (103, true), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1189 then [(17, false), (68, false), (22, true), (114, true), (69, false), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1190 then [(120, true), (143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1191 then [(14, false), (13, true), (30, false), (18, false), (20, false), (19, false), (109, true), (34, false), (29, false), (82, true), (71, false), (21, false), (15, false)] else
  bif i == 1192 then [(23, false), (100, true), (103, true), (20, false), (19, false), (109, true), (34, false), (28, false), (29, false), (93, true), (16, true), (143, true), (21, false), (26, false), (52, false), (15, false)] else
  []

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1186 then databaseLRLRLRRLL i else databaseLRLRLRRLR i

noncomputable def databaseLRLRLRRRL (i : Nat) : Clause :=
  bif i == 1193 then [(13, true), (68, true), (72, false), (82, true)] else
  bif i == 1194 then [(100, true), (103, true), (20, false), (19, false), (111, true), (34, false), (28, false), (29, false), (93, true), (16, true), (143, true), (21, false), (26, false), (15, false), (11, false)] else
  bif i == 1195 then [(98, true), (20, false), (19, false), (21, false)] else
  bif i == 1196 then [(103, true), (20, false), (19, false), (111, true), (34, false), (28, false), (29, false), (93, true), (16, true), (143, true), (21, false), (26, false), (15, false), (11, false)] else
  bif i == 1197 then [(20, false), (19, false), (106, false), (34, false), (28, false), (29, false), (93, true), (16, true), (143, true), (21, false), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  bif i == 1198 then [(103, false), (99, true), (19, false), (22, true), (34, false), (28, false), (29, false), (128, true), (82, true), (77, true), (69, false), (21, false), (121, true), (161, true), (101, true), (15, false)] else
  bif i == 1199 then [(19, false), (22, true), (34, false), (28, false), (29, false), (128, true), (93, true), (16, true), (143, true), (21, false), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLRRRR (i : Nat) : Clause :=
  bif i == 1200 then [(137, false), (34, false), (28, false), (143, true), (26, false)] else
  bif i == 1201 then [(23, true), (100, false), (111, true), (106, false), (33, false), (29, false), (21, false), (161, true)] else
  bif i == 1202 then [(22, true), (34, false), (28, false), (29, false), (128, true), (93, true), (16, true), (143, true), (21, false), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  bif i == 1203 then [(135, true), (22, false), (34, false), (28, false), (21, false), (26, false), (121, true), (15, false)] else
  bif i == 1204 then [(111, true), (25, true), (32, false), (33, false), (34, false), (28, false), (29, false), (82, true), (77, true), (69, false), (21, false), (26, false), (104, true), (101, true), (15, false)] else
  bif i == 1205 then [(23, false), (103, true), (32, false), (29, false), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1206 then [(34, false), (28, false), (29, false), (128, true), (93, true), (16, true), (143, true), (21, false), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseLRLRLRRRL i else databaseLRLRLRRRR i

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 1193 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 1179 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 1152 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLLL (i : Nat) : Clause :=
  bif i == 1207 then [(28, false), (29, false), (11, false), (128, true), (93, true), (16, true), (143, true), (21, false), (26, false), (121, true), (161, true), (15, false)] else
  bif i == 1208 then [(143, true), (21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1209 then [(30, true), (137, false), (136, true), (28, false), (29, false), (114, true), (103, true), (144, true), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1210 then [(32, false), (30, false), (111, true), (28, false), (29, false), (103, true), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1211 then [(23, true), (30, false), (28, false), (114, true), (26, false)] else
  bif i == 1212 then [(24, false), (13, true), (30, false), (71, false), (82, true), (28, false), (29, false), (114, true), (103, true), (128, true), (21, false), (26, false), (101, true), (15, false)] else
  []

noncomputable def databaseLRLRRLLLR (i : Nat) : Clause :=
  bif i == 1213 then [(34, true), (136, true), (71, false), (82, true), (28, false), (29, false), (128, true), (120, true), (144, true), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1214 then [(30, false), (34, false), (16, true), (28, false), (29, false), (114, true), (103, true), (128, true), (21, false), (26, false), (101, true), (52, false), (15, false)] else
  bif i == 1215 then [(136, true), (16, true), (82, true), (28, false), (29, false), (128, true), (120, true), (144, true), (21, false), (26, false), (101, true), (52, false), (15, false)] else
  bif i == 1216 then [(16, true), (82, true), (77, true), (28, false), (29, false), (128, true), (120, true), (144, true), (21, false), (26, false), (104, true), (101, true), (52, false), (15, false)] else
  bif i == 1217 then [(32, false), (16, false), (28, false), (29, false), (114, true), (103, true), (21, false), (26, false), (101, true), (15, false)] else
  bif i == 1218 then [(21, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1219 then [(114, true), (21, true), (26, false)] else
  []

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1213 then databaseLRLRRLLLL i else databaseLRLRRLLLR i

noncomputable def databaseLRLRRLLRL (i : Nat) : Clause :=
  bif i == 1220 then [(120, true), (28, false), (29, false), (21, true), (26, false)] else
  bif i == 1221 then [(22, false), (25, false), (24, false), (136, true), (28, false), (26, false), (101, true)] else
  bif i == 1222 then [(72, false), (13, true), (82, true), (77, true)] else
  bif i == 1223 then [(102, true), (24, false), (93, true), (29, false), (15, false), (11, false)] else
  bif i == 1224 then [(24, false), (23, true), (110, false), (136, true), (93, true), (28, false), (29, false), (21, true), (26, false), (121, true), (15, false), (11, false)] else
  bif i == 1225 then [(23, true), (110, false), (143, true), (93, true), (28, false), (29, false), (21, true), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  bif i == 1226 then [(102, true), (23, false), (29, false), (26, false)] else
  []

noncomputable def databaseLRLRRLLRR (i : Nat) : Clause :=
  bif i == 1227 then [(100, true), (22, false), (109, true), (23, false), (143, true), (28, false), (29, false), (26, false)] else
  bif i == 1228 then [(110, false), (143, true), (93, true), (28, false), (29, false), (21, true), (26, false), (121, true), (161, true), (15, false), (11, false)] else
  bif i == 1229 then [(34, true), (143, true), (29, false)] else
  bif i == 1230 then [(98, true), (14, true), (19, false), (33, false), (23, false), (82, true), (77, true), (28, false), (15, false)] else
  bif i == 1231 then [(19, false), (24, false), (25, false), (23, false), (82, true), (77, true), (143, true), (28, false), (29, false), (103, true), (26, false), (52, false), (15, false)] else
  bif i == 1232 then [(28, false), (29, false), (21, true), (26, false), (161, true), (131, false), (15, false), (11, false)] else
  bif i == 1233 then [(29, false), (26, false), (161, true), (127, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1227 then databaseLRLRRLLRL i else databaseLRLRRLLRR i

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 1220 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRLL (i : Nat) : Clause :=
  bif i == 1234 then [(26, false), (161, true), (127, false), (15, false), (11, false)] else
  bif i == 1235 then [(150, false), (161, true), (15, false), (11, false)] else
  bif i == 1236 then [(100, true), (33, false), (32, false), (24, false), (23, false), (93, true), (34, false), (28, false), (29, false), (99, true), (15, false), (11, false)] else
  bif i == 1237 then [(20, false), (72, true), (17, false), (32, false), (24, false), (23, false), (28, false), (11, false)] else
  bif i == 1238 then [(114, true), (21, true), (23, false), (93, true), (28, false), (29, false), (143, true), (103, true), (15, false), (11, false)] else
  bif i == 1239 then [(102, true), (23, false), (93, true), (15, false), (11, false)] else
  bif i == 1240 then [(24, true), (17, false), (114, true), (28, false), (29, false), (143, true)] else
  []

noncomputable def databaseLRLRRLRLR (i : Nat) : Clause :=
  bif i == 1241 then [(17, false), (18, false), (21, false), (114, true), (23, false), (93, true), (28, false), (29, false), (143, true), (15, false), (11, false)] else
  bif i == 1242 then [(23, false), (93, true), (28, false), (29, false), (143, true), (120, true), (15, false), (11, false)] else
  bif i == 1243 then [(17, true), (110, false), (120, true)] else
  bif i == 1244 then [(114, true), (17, false), (23, true), (28, false), (29, false), (143, true)] else
  bif i == 1245 then [(93, true), (28, false), (29, false), (143, true), (120, true), (15, false), (11, false)] else
  bif i == 1246 then [(161, true), (27, true), (15, false), (11, false)] else
  bif i == 1247 then [(102, true), (68, true), (81, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1241 then databaseLRLRRLRLL i else databaseLRLRRLRLR i

noncomputable def databaseLRLRRLRRL (i : Nat) : Clause :=
  bif i == 1248 then [(132, true), (108, true), (23, false), (114, true), (17, false), (27, true), (101, true)] else
  bif i == 1249 then [(98, true), (68, true), (28, false), (23, false), (17, false), (81, true), (15, false)] else
  bif i == 1250 then [(68, false), (17, false), (76, true), (81, true), (53, true), (11, false)] else
  bif i == 1251 then [(71, true), (23, false), (103, true), (17, false), (11, false)] else
  bif i == 1252 then [(71, false), (103, true), (17, false), (92, true), (15, false), (11, false)] else
  bif i == 1253 then [(103, true), (114, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1254 then [(100, true), (12, false), (16, false), (14, false), (24, false), (130, true), (17, false), (60, true), (11, false)] else
  []

noncomputable def databaseLRLRRLRRR (i : Nat) : Clause :=
  bif i == 1255 then [(19, false), (71, true), (22, false), (24, false), (25, false), (150, true), (127, false)] else
  bif i == 1256 then [(71, true), (21, false), (22, false), (24, false), (25, false), (150, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1257 then [(23, true), (114, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1258 then [(71, false), (114, true), (17, false), (92, true), (15, false), (11, false)] else
  bif i == 1259 then [(114, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1260 then [(24, false), (19, false), (12, false), (16, false), (98, false), (14, false), (130, true), (114, false), (17, false), (60, true), (127, false), (162, true), (11, false)] else
  bif i == 1261 then [(111, true), (28, false), (107, true), (24, true), (19, false), (16, false), (17, false), (15, false)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1255 then databaseLRLRRLRRL i else databaseLRLRRLRRR i

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 1248 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 1234 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLLL (i : Nat) : Clause :=
  bif i == 1262 then [(103, false), (24, true), (19, false), (16, false), (114, false), (17, false), (127, false), (162, true), (15, false)] else
  bif i == 1263 then [(22, false), (129, true), (10, false), (20, false), (24, true), (19, false), (16, false), (102, false), (131, false), (162, true)] else
  bif i == 1264 then [(129, true), (10, false), (20, false), (111, false), (24, true), (19, false), (71, true), (102, false), (17, false), (131, false), (15, false), (11, false)] else
  bif i == 1265 then [(19, false), (71, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1266 then [(71, true), (17, false), (27, true), (15, false), (11, false)] else
  bif i == 1267 then [(17, false), (27, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRRLLR (i : Nat) : Clause :=
  bif i == 1268 then [(12, false), (16, false), (18, false), (20, false), (81, true), (92, true), (162, true), (15, false)] else
  bif i == 1269 then [(71, false), (67, false), (33, false), (28, false), (128, true), (18, false), (115, true), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1270 then [(16, false), (33, false), (26, false), (129, true), (128, true), (18, false), (108, false), (144, true), (115, true), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1271 then [(114, false), (108, false), (19, true), (27, true), (15, false), (11, false)] else
  bif i == 1272 then [(75, false), (25, false), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1273 then [(71, true), (21, false), (22, false), (23, false), (20, false), (100, false), (17, true), (27, true), (162, true), (11, false)] else
  bif i == 1274 then [(24, true), (19, true), (27, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1268 then databaseLRLRRRLLL i else databaseLRLRRRLLR i

noncomputable def databaseLRLRRRLRL (i : Nat) : Clause :=
  bif i == 1275 then [(12, false), (71, false), (24, false), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1276 then [(75, false), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1277 then [(71, false), (24, false), (20, false), (92, true), (15, false), (11, false)] else
  bif i == 1278 then [(67, true), (14, false), (15, false), (11, false)] else
  bif i == 1279 then [(12, false), (16, false), (14, false), (24, false), (20, false), (100, false), (17, true), (127, false), (162, true)] else
  bif i == 1280 then [(104, false), (16, false), (24, false), (20, false), (27, true), (162, true), (11, false)] else
  bif i == 1281 then [(143, true), (132, true), (32, true), (28, false), (22, true), (18, false), (13, false), (16, false), (103, false), (162, true), (11, false)] else
  []

noncomputable def databaseLRLRRRLRR (i : Nat) : Clause :=
  bif i == 1282 then [(132, true), (129, true), (19, true), (27, true), (15, false), (11, false)] else
  bif i == 1283 then [(129, true), (19, true), (27, true), (15, false), (11, false)] else
  bif i == 1284 then [(19, true), (27, true), (15, false), (11, false)] else
  bif i == 1285 then [(103, false), (22, true), (129, false), (16, false), (27, true), (15, false), (11, false)] else
  bif i == 1286 then [(114, true), (18, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1287 then [(28, false), (110, true), (13, false), (18, false), (140, true), (16, false), (20, false)] else
  bif i == 1288 then [(110, true), (130, true), (14, false), (13, false), (18, false), (143, true), (16, false), (20, false), (19, false)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1282 then databaseLRLRRRLRL i else databaseLRLRRRLRR i

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 1275 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRLL (i : Nat) : Clause :=
  bif i == 1289 then [(18, false), (143, true), (129, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1290 then [(103, false), (129, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1291 then [(129, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1292 then [(24, false), (143, false), (14, false), (13, false), (67, false), (18, false), (100, true), (120, false), (129, true), (16, false), (27, true), (15, false), (11, false)] else
  bif i == 1293 then [(143, false), (103, true), (120, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1294 then [(132, true), (108, false), (34, false), (143, true), (22, true), (13, false), (18, false), (28, false), (16, false), (116, true), (27, true), (11, false)] else
  bif i == 1295 then [(103, true), (120, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRRRLR (i : Nat) : Clause :=
  bif i == 1296 then [(18, false), (114, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1297 then [(24, false), (34, false), (29, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1298 then [(23, true), (24, true), (115, true), (28, false), (16, false), (19, false)] else
  bif i == 1299 then [(114, false), (16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1300 then [(16, false), (20, false), (27, true), (15, false), (11, false)] else
  bif i == 1301 then [(20, false), (27, true), (15, false), (11, false)] else
  bif i == 1302 then [(106, false), (69, false), (27, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseLRLRRRRLL i else databaseLRLRRRRLR i

noncomputable def databaseLRLRRRRRL (i : Nat) : Clause :=
  bif i == 1303 then [(69, false), (27, true), (15, false), (11, false)] else
  bif i == 1304 then [(104, false), (22, false), (16, false), (19, false), (27, true), (162, true), (11, false)] else
  bif i == 1305 then [(149, true), (22, false), (27, true), (15, false), (11, false)] else
  bif i == 1306 then [(132, true), (22, false), (27, true), (15, false), (11, false)] else
  bif i == 1307 then [(129, true), (143, true), (111, true), (18, false), (22, false), (16, false), (19, false), (81, true), (92, true), (11, false)] else
  bif i == 1308 then [(22, false), (27, true), (15, false), (11, false)] else
  bif i == 1309 then [(132, false), (27, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRLRRRRRR (i : Nat) : Clause :=
  bif i == 1310 then [(114, true), (27, true), (15, false), (11, false)] else
  bif i == 1311 then [(21, false), (34, false), (143, true), (26, false), (132, true), (28, false), (16, false), (11, false)] else
  bif i == 1312 then [(27, true), (15, false), (11, false)] else
  bif i == 1313 then [(23, false), (32, false), (29, false), (26, false), (15, false), (11, false)] else
  bif i == 1314 then [(19, true), (23, true), (32, false), (25, true), (28, false), (16, false), (106, false), (15, false), (11, false)] else
  bif i == 1315 then [(20, false), (92, true), (32, false), (29, false), (28, false), (34, false), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1316 then [(98, true), (19, false), (16, false), (15, false)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i.blt 1310 then databaseLRLRRRRRL i else databaseLRLRRRRRR i

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  bif i.blt 1303 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  bif i.blt 1289 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  bif i.blt 1262 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  bif i.blt 1207 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i.blt 1097 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLLL (i : Nat) : Clause :=
  bif i == 1317 then [(103, false), (139, true), (29, false), (28, false), (34, false), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1318 then [(29, false), (28, false), (34, false), (143, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1319 then [(102, true), (16, false), (15, false)] else
  bif i == 1320 then [(19, false), (22, false), (109, true), (103, true), (28, false), (26, false), (16, false), (15, false)] else
  bif i == 1321 then [(23, true), (148, false), (28, false), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1322 then [(98, true), (23, false), (148, false), (33, false), (28, false), (34, false), (136, true), (26, false), (102, false), (21, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLLLR (i : Nat) : Clause :=
  bif i == 1323 then [(28, false), (149, true), (34, false), (143, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1324 then [(23, false), (98, false), (122, true), (110, false), (29, false), (34, false), (143, true), (26, false), (21, true), (15, false), (11, false)] else
  bif i == 1325 then [(100, false), (61, false), (20, false), (18, true), (24, false), (23, true), (98, false), (104, true), (114, false), (26, false), (106, false), (15, false), (11, false)] else
  bif i == 1326 then [(20, false), (30, false), (24, false), (25, false), (22, false), (23, true), (98, false), (82, true), (104, true), (29, false), (34, false), (114, false), (26, false), (16, false), (106, false), (15, false), (11, false)] else
  bif i == 1327 then [(115, true), (23, true), (98, false), (82, true), (104, true), (110, false), (29, false), (34, false), (143, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1328 then [(17, false), (22, false), (68, true), (92, true), (19, false), (103, true), (109, true), (29, false), (34, false), (143, true), (15, false), (11, false)] else
  bif i == 1329 then [(22, false), (92, true), (19, false), (20, false), (103, true), (23, true), (131, false), (29, false), (34, false), (143, true), (26, false), (16, false), (106, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1323 then databaseLRRLLLLLL i else databaseLRRLLLLLR i

noncomputable def databaseLRRLLLLRL (i : Nat) : Clause :=
  bif i == 1330 then [(98, false), (110, false), (131, false), (29, false), (34, false), (143, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1331 then [(22, true), (23, true), (19, true), (116, true), (127, true), (21, true), (15, false), (11, false)] else
  bif i == 1332 then [(28, true), (34, false), (143, true), (132, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1333 then [(34, false), (143, true), (132, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1334 then [(103, false), (20, false), (24, true), (110, false), (30, false), (31, false), (23, false), (32, false), (148, false), (114, false), (26, false), (16, false), (106, false), (52, false), (15, false)] else
  bif i == 1335 then [(143, true), (132, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1336 then [(98, true), (23, false), (143, false), (120, false), (114, false), (26, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLLRR (i : Nat) : Clause :=
  bif i == 1337 then [(103, false), (143, false), (114, false), (21, true), (15, false), (11, false)] else
  bif i == 1338 then [(100, true), (132, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1339 then [(132, true), (26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1340 then [(98, true), (92, true), (103, true), (15, false), (11, false)] else
  bif i == 1341 then [(26, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1342 then [(17, false), (92, true), (103, true), (98, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1343 then [(92, true), (103, true), (98, false), (16, false), (21, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1337 then databaseLRRLLLLRL i else databaseLRRLLLLRR i

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 1330 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRLL (i : Nat) : Clause :=
  bif i == 1344 then [(103, true), (98, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1345 then [(161, true), (103, false), (127, false), (16, false), (106, false), (15, false), (11, false)] else
  bif i == 1346 then [(121, true), (14, false), (24, false), (20, false), (100, false), (103, false), (16, false), (21, true), (11, false)] else
  bif i == 1347 then [(108, true), (23, false), (103, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1348 then [(23, false), (103, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1349 then [(103, false), (16, false), (21, true), (15, false), (11, false)] else
  bif i == 1350 then [(107, false), (161, true), (20, false), (100, false), (71, false), (17, false), (18, false), (103, true), (127, false), (16, false), (106, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLRLR (i : Nat) : Clause :=
  bif i == 1351 then [(16, false), (21, true), (15, false), (11, false)] else
  bif i == 1352 then [(93, true), (28, false), (72, false), (23, false), (98, true), (52, false), (15, false)] else
  bif i == 1353 then [(143, true), (135, false), (25, false), (22, false), (29, false), (102, false), (72, false), (148, false), (20, false), (98, true), (106, false), (27, false), (52, false), (15, false)] else
  bif i == 1354 then [(132, true), (127, false), (102, false), (72, false), (23, false), (20, false), (98, true), (106, false), (27, false), (101, true), (52, false), (15, false)] else
  bif i == 1355 then [(127, false), (23, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1356 then [(23, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1357 then [(29, true), (132, true), (72, false), (23, true), (161, true), (106, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1351 then databaseLRRLLLRLL i else databaseLRRLLLRLR i

noncomputable def databaseLRRLLLRRL (i : Nat) : Clause :=
  bif i == 1358 then [(93, true), (13, true), (72, false), (52, false)] else
  bif i == 1359 then [(102, true), (148, false), (149, true), (29, false), (72, false), (23, true), (20, false), (98, true), (106, false), (15, false), (11, false)] else
  bif i == 1360 then [(148, false), (149, true), (132, true), (72, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1361 then [(116, true), (131, true), (23, true), (20, false), (18, false), (21, true)] else
  bif i == 1362 then [(116, false), (72, false), (122, true), (15, false), (11, false)] else
  bif i == 1363 then [(149, false), (72, false), (114, false), (161, true), (15, false), (11, false)] else
  bif i == 1364 then [(72, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLRRR (i : Nat) : Clause :=
  bif i == 1365 then [(93, true), (19, false), (13, true), (54, true), (75, false), (8, true), (14, false), (23, true), (20, false), (161, true), (98, true), (71, false), (21, true), (27, false), (52, false), (15, false)] else
  bif i == 1366 then [(102, true), (143, true), (132, true), (148, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1367 then [(102, false), (121, true), (148, false), (75, false), (8, true), (114, false), (110, false), (98, true), (71, false), (21, true), (27, false), (52, false), (15, false)] else
  bif i == 1368 then [(148, false), (20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1369 then [(20, false), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1370 then [(8, true), (93, true), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1371 then [(6, true), (53, true), (46, true), (43, false), (19, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1365 then databaseLRRLLLRRL i else databaseLRRLLLRRR i

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 1358 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 1344 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLLL (i : Nat) : Clause :=
  bif i == 1372 then [(53, true), (46, true), (5, true), (8, false), (14, false), (82, true), (13, true), (19, false), (18, false), (71, false), (15, false), (11, false)] else
  bif i == 1373 then [(81, true), (17, false), (69, false), (15, false), (11, false)] else
  bif i == 1374 then [(93, true), (161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1375 then [(161, true), (98, true), (21, true), (15, false), (11, false)] else
  bif i == 1376 then [(98, true), (21, true), (15, false), (11, false)] else
  bif i == 1377 then [(92, true), (21, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLRLLR (i : Nat) : Clause :=
  bif i == 1378 then [(23, true), (14, false), (63, true), (7, true), (17, true), (12, true), (161, true), (98, false), (21, true), (52, false), (15, false)] else
  bif i == 1379 then [(81, true), (21, true), (15, false), (11, false)] else
  bif i == 1380 then [(19, true), (17, true), (21, true), (15, false), (11, false)] else
  bif i == 1381 then [(17, true), (21, true), (15, false), (11, false)] else
  bif i == 1382 then [(148, false), (20, false), (13, true), (23, true), (19, false), (17, false), (161, true), (102, false), (69, false), (21, true), (52, false), (11, false)] else
  bif i == 1383 then [(19, false), (21, true), (15, false), (11, false)] else
  bif i == 1384 then [(21, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1378 then databaseLRRLLRLLL i else databaseLRRLLRLLR i

noncomputable def databaseLRRLLRLRL (i : Nat) : Clause :=
  bif i == 1385 then [(69, false), (13, false), (22, false), (14, true), (93, true), (20, false), (17, false), (15, false), (11, false)] else
  bif i == 1386 then [(16, false), (26, false), (28, false), (143, true), (132, true), (21, false), (11, false)] else
  bif i == 1387 then [(23, false), (93, true), (103, false), (20, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1388 then [(131, false), (26, false), (69, false), (23, true), (93, true), (103, false), (20, false), (17, false), (161, true), (21, false), (27, false), (52, false), (15, false)] else
  bif i == 1389 then [(26, false), (69, false), (23, true), (93, true), (103, false), (20, false), (17, false), (161, true), (21, false), (27, false), (52, false), (15, false)] else
  bif i == 1390 then [(127, false), (23, true), (103, false), (17, false), (161, true)] else
  bif i == 1391 then [(131, false), (33, false), (31, true), (23, true), (103, false), (161, true), (21, false), (27, false)] else
  []

noncomputable def databaseLRRLLRLRR (i : Nat) : Clause :=
  bif i == 1392 then [(19, true), (17, false), (161, true), (98, false), (15, false), (11, false)] else
  bif i == 1393 then [(148, true), (72, true), (82, true), (20, false), (132, true), (26, false), (28, false), (67, false), (17, false), (15, false), (11, false)] else
  bif i == 1394 then [(115, true), (20, false), (131, true), (23, true)] else
  bif i == 1395 then [(20, false), (131, true), (13, true), (23, true), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1396 then [(131, true), (17, false), (161, true), (98, false), (15, false), (11, false)] else
  bif i == 1397 then [(103, false), (26, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1398 then [(16, false), (33, true), (25, false), (24, false), (29, false), (132, true), (82, true), (100, true), (26, false), (144, true), (13, true), (19, false), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1392 then databaseLRRLLRLRL i else databaseLRRLLRLRR i

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 1385 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRLL (i : Nat) : Clause :=
  bif i == 1399 then [(69, false), (24, false), (29, false), (72, true), (82, true), (20, false), (67, false), (19, false), (17, false), (11, false)] else
  bif i == 1400 then [(34, true), (138, true), (31, true), (24, false), (144, true), (21, false), (27, false)] else
  bif i == 1401 then [(9, true), (71, false), (16, false), (24, false), (82, true), (20, false), (13, true)] else
  bif i == 1402 then [(24, false), (29, false), (132, true), (93, true), (100, true), (26, false), (144, true), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1403 then [(132, true), (93, true), (28, true), (100, true), (26, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1404 then [(69, false), (22, false), (140, true), (72, true), (82, true), (20, false), (13, true), (17, false), (15, false), (11, false)] else
  bif i == 1405 then [(93, true), (28, true), (100, true), (26, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLRRLR (i : Nat) : Clause :=
  bif i == 1406 then [(28, true), (100, true), (26, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1407 then [(26, false), (17, false), (161, true), (98, false), (15, false), (11, false)] else
  bif i == 1408 then [(108, true), (44, true), (10, false), (9, false), (14, false), (20, false), (19, false), (15, false)] else
  bif i == 1409 then [(93, true), (69, false), (20, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1410 then [(160, true), (20, false), (127, false), (131, false), (110, false), (19, false), (17, false), (102, false)] else
  bif i == 1411 then [(132, true), (143, true), (24, false), (16, false), (20, false), (127, false), (21, false), (11, false)] else
  bif i == 1412 then [(143, true), (108, true), (16, false), (82, true), (100, true), (127, false), (13, true), (19, false), (161, true), (15, false), (11, false)] else
  []

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1406 then databaseLRRLLRRLL i else databaseLRRLLRRLR i

noncomputable def databaseLRRLLRRRL (i : Nat) : Clause :=
  bif i == 1413 then [(108, true), (100, true), (127, false), (131, false), (19, false), (17, false), (161, true), (15, false), (11, false)] else
  bif i == 1414 then [(17, false), (161, true), (98, false), (15, false), (11, false)] else
  bif i == 1415 then [(121, true), (114, false), (111, false), (100, true), (17, true), (102, false)] else
  bif i == 1416 then [(131, true), (23, true), (100, true), (17, true), (122, true), (21, false), (27, false), (15, false)] else
  bif i == 1417 then [(15, false), (11, false), (10, false), (7, false), (5, false), (3, false), (0, false)] else
  bif i == 1418 then [(17, false), (161, true), (101, false), (13, false), (12, false), (11, false), (8, false), (7, false), (5, false), (3, false), (2, false)] else
  bif i == 1419 then [(161, true), (101, false), (13, false), (12, false), (11, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  []

noncomputable def databaseLRRLLRRRR (i : Nat) : Clause :=
  bif i == 1420 then [(101, false), (19, true), (13, false), (12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1421 then [(103, false), (22, true), (161, true), (20, false), (101, true), (100, false), (13, false), (8, false), (3, false)] else
  bif i == 1422 then [(22, true), (161, true), (20, false), (101, true), (100, false), (13, false), (12, false), (8, false), (6, false), (3, false), (0, false)] else
  bif i == 1423 then [(121, true), (17, true), (100, false), (13, false), (12, false), (8, false), (6, false), (3, false), (0, false)] else
  bif i == 1424 then [(161, true), (20, false), (101, true), (100, false), (13, false), (12, false), (8, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1425 then [(19, true), (13, false), (12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1426 then [(17, true), (114, false), (100, true), (121, true), (13, false), (12, false), (8, false), (6, false), (3, false), (0, false)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i.blt 1420 then databaseLRRLLRRRL i else databaseLRRLLRRRR i

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 1413 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 1399 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 1372 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLLL (i : Nat) : Clause :=
  bif i == 1427 then [(18, false), (22, true), (17, false), (20, false), (161, true), (19, false), (13, false), (12, false), (8, false), (6, false), (3, false), (0, false)] else
  bif i == 1428 then [(20, false), (161, true), (25, true), (19, false), (13, false), (12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1429 then [(13, false), (12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1430 then [(17, true), (20, false), (19, true), (161, true), (67, false), (12, false), (15, true), (14, true), (11, false), (6, false), (1, false)] else
  bif i == 1431 then [(110, false), (121, true), (148, false), (19, true), (67, false), (12, false), (15, true), (14, true), (11, false), (7, false), (6, false), (2, false), (1, false)] else
  bif i == 1432 then [(110, true), (17, false), (100, false), (161, true), (12, false), (11, false), (6, false), (5, false), (0, false)] else
  []

noncomputable def databaseLRRLRLLLR (i : Nat) : Clause :=
  bif i == 1433 then [(148, false), (110, false), (19, true), (161, true), (67, false), (12, false), (15, true), (14, true), (11, false), (7, false), (6, false), (2, false), (1, false)] else
  bif i == 1434 then [(20, false), (19, true), (161, true), (67, false), (12, false), (15, true), (14, true), (11, false), (10, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1435 then [(148, false), (101, false), (19, true), (161, true), (67, false), (12, false), (15, true), (14, true), (11, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1436 then [(19, true), (161, true), (67, false), (12, false), (15, true), (14, true), (11, false), (10, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1437 then [(100, false), (17, true), (20, false), (121, true), (19, false), (12, false), (6, false), (0, false)] else
  bif i == 1438 then [(18, false), (17, true), (20, false), (19, false), (161, true), (67, false), (12, false), (162, true), (14, true), (11, false), (10, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1439 then [(103, false), (20, false), (19, false), (161, true), (67, false), (12, false), (14, true), (8, false), (7, false), (5, false), (3, false)] else
  []

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1433 then databaseLRRLRLLLL i else databaseLRRLRLLLR i

noncomputable def databaseLRRLRLLRL (i : Nat) : Clause :=
  bif i == 1440 then [(17, true), (99, true), (20, false), (19, false), (161, true), (67, false), (12, false), (162, true), (14, true), (11, false), (10, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1441 then [(18, false), (22, true), (17, false), (20, false), (148, false), (19, false), (67, false), (12, false), (15, true), (14, true), (6, false), (0, false)] else
  bif i == 1442 then [(108, false), (115, true), (102, false), (22, true), (20, false), (148, false), (19, false), (67, false), (15, true), (14, true), (11, false), (6, false), (1, false)] else
  bif i == 1443 then [(20, false), (12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1444 then [(17, true), (100, false), (121, true), (148, false), (67, false), (12, false), (15, true), (14, true), (11, false), (7, false), (6, false), (2, false), (1, false), (0, false)] else
  bif i == 1445 then [(12, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1446 then [(17, true), (20, false), (19, true), (161, true), (67, false), (15, true), (14, true), (11, false), (6, false), (1, false)] else
  []

noncomputable def databaseLRRLRLLRR (i : Nat) : Clause :=
  bif i == 1447 then [(160, true), (23, true), (18, false), (148, false), (13, false), (17, false), (20, false), (102, false), (8, false)] else
  bif i == 1448 then [(18, false), (115, true), (148, false), (13, false), (17, false), (20, false), (102, false), (67, false), (15, true), (14, true), (11, false), (8, false), (6, false), (3, false), (1, false)] else
  bif i == 1449 then [(148, false), (13, false), (20, false), (19, true), (161, true), (67, false), (15, true), (14, true), (11, false), (8, false), (6, false), (5, false), (3, false), (1, false)] else
  bif i == 1450 then [(13, false), (20, false), (1, false), (19, true), (161, true), (67, false), (15, true), (14, true), (11, false), (8, false), (6, false), (5, false), (3, false)] else
  bif i == 1451 then [(120, true), (18, false), (132, true), (106, false), (16, false), (17, false), (102, false)] else
  bif i == 1452 then [(20, false), (19, true), (12, true), (15, true), (14, true), (11, false), (8, false), (63, false), (6, false), (5, false), (3, false), (1, false)] else
  bif i == 1453 then [(148, false), (101, false), (161, true), (12, true), (15, true), (14, true), (11, false), (8, false), (6, false), (3, false), (1, false)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1447 then databaseLRRLRLLRL i else databaseLRRLRLLRR i

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRLL (i : Nat) : Clause :=
  bif i == 1454 then [(101, false), (161, true), (12, true), (15, true), (11, false), (10, false), (8, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1455 then [(19, true), (101, true), (12, true), (15, true), (14, true), (11, false), (8, false), (63, false), (6, false), (5, false), (3, false), (1, false)] else
  bif i == 1456 then [(18, false), (68, false), (17, false), (148, false), (20, false), (19, false), (15, true), (14, true), (11, false), (63, false), (5, false)] else
  bif i == 1457 then [(68, false), (17, false), (148, false), (20, false), (19, false), (15, true), (14, true), (11, false), (10, false), (8, false), (63, false), (5, false), (3, false), (0, false)] else
  bif i == 1458 then [(17, false), (148, false), (20, false), (19, false), (12, true), (14, true), (11, false), (10, false), (8, false), (7, false), (5, false), (3, false), (1, false), (0, false)] else
  bif i == 1459 then [(68, false), (78, true), (17, true), (148, false), (20, false), (19, false), (101, true), (15, true), (14, true), (11, false), (6, false), (1, false)] else
  bif i == 1460 then [(148, false), (20, false), (101, true), (12, true), (14, true), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRLRLRLR (i : Nat) : Clause :=
  bif i == 1461 then [(20, false), (11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1462 then [(68, false), (78, true), (148, false), (100, false), (101, true), (15, true), (14, true), (11, false), (6, false), (1, false)] else
  bif i == 1463 then [(148, false), (100, false), (19, false), (101, true), (12, true), (15, true), (14, true), (11, false), (10, false), (8, false), (63, false), (7, false), (6, false), (3, false), (1, false)] else
  bif i == 1464 then [(16, false), (107, true), (28, false), (34, false), (11, false), (10, false), (6, false), (1, false)] else
  bif i == 1465 then [(11, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1466 then [(19, true), (148, false), (72, false), (20, false), (12, true), (64, false), (8, false), (3, false)] else
  bif i == 1467 then [(68, false), (78, true), (15, true), (20, false), (14, true), (64, false)] else
  []

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1461 then databaseLRRLRLRLL i else databaseLRRLRLRLR i

noncomputable def databaseLRRLRLRRL (i : Nat) : Clause :=
  bif i == 1468 then [(148, false), (15, true), (20, false), (14, true), (12, true), (64, false), (61, false), (10, false), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1469 then [(20, false), (14, true), (12, true), (61, false), (10, false), (8, false), (7, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1470 then [(148, false), (15, true), (20, true), (14, true), (12, true), (64, false), (10, false), (7, false)] else
  bif i == 1471 then [(15, true), (20, true), (14, true), (12, true), (64, false), (10, false), (7, false), (3, false), (2, false)] else
  bif i == 1472 then [(101, false), (148, false), (15, false), (71, false), (12, true), (64, false), (8, false), (3, false)] else
  bif i == 1473 then [(68, false), (19, false), (148, false), (15, false), (100, false), (14, true), (64, false)] else
  bif i == 1474 then [(148, false), (15, false), (20, true), (14, true), (12, true), (64, false), (10, false), (8, false), (7, false), (3, false), (1, false)] else
  []

noncomputable def databaseLRRLRLRRR (i : Nat) : Clause :=
  bif i == 1475 then [(14, true), (12, true), (61, false), (10, false), (8, false), (7, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1476 then [(19, true), (71, false), (26, true), (20, false), (98, false), (12, true), (64, false), (6, false)] else
  bif i == 1477 then [(68, false), (19, false), (101, true), (127, false), (15, true), (20, false), (18, true), (64, false)] else
  bif i == 1478 then [(20, false), (14, false), (12, true), (64, false), (10, false), (8, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1479 then [(148, false), (15, true), (20, true), (98, false), (12, true), (64, false), (10, false), (7, false)] else
  bif i == 1480 then [(15, true), (20, true), (98, false), (14, false), (12, true), (64, false), (10, false), (7, false), (0, false)] else
  bif i == 1481 then [(101, false), (148, false), (15, false), (18, true), (14, false), (12, true), (64, false), (8, false), (3, false)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1475 then databaseLRRLRLRRL i else databaseLRRLRLRRR i

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 1468 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 1454 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLLL (i : Nat) : Clause :=
  bif i == 1482 then [(161, true), (101, true), (148, false), (15, false), (100, false), (18, true), (14, false), (8, false), (7, false), (1, false), (0, false)] else
  bif i == 1483 then [(148, false), (20, true), (18, true), (14, false), (12, true), (64, false), (10, false), (8, false), (7, false), (3, false), (1, false), (0, false)] else
  bif i == 1484 then [(12, true), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1485 then [(110, false), (19, true), (148, false), (72, false), (20, false), (12, false), (64, false), (8, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1486 then [(19, true), (148, false), (15, true), (20, false), (14, true), (12, false), (64, false), (8, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1487 then [(67, false), (110, false), (18, false), (19, false), (77, true), (148, false), (15, true), (20, false), (14, true), (64, false)] else
  []

noncomputable def databaseLRRLRRLLR (i : Nat) : Clause :=
  bif i == 1488 then [(18, false), (148, false), (15, true), (20, false), (14, true), (12, false), (64, false), (8, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1489 then [(67, false), (18, true), (19, false), (148, false), (15, true), (20, false), (14, true), (12, false), (64, false), (8, false), (7, false), (5, false), (3, false), (2, false)] else
  bif i == 1490 then [(148, false), (20, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1491 then [(20, false), (10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1492 then [(101, false), (121, true), (12, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1493 then [(160, true), (110, false), (101, true), (148, false), (102, false), (12, false), (7, false), (2, false)] else
  bif i == 1494 then [(76, true), (19, false), (15, true), (14, true), (10, false), (7, false)] else
  []

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseLRRLRRLLL i else databaseLRRLRRLLR i

noncomputable def databaseLRRLRRLRL (i : Nat) : Clause :=
  bif i == 1495 then [(148, false), (15, true), (20, true), (14, true), (12, false), (64, false), (10, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1496 then [(15, true), (20, true), (14, true), (12, false), (64, false), (10, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1497 then [(111, false), (101, false), (122, true), (12, false), (7, false), (2, false)] else
  bif i == 1498 then [(19, true), (148, false), (20, true), (14, true), (12, false), (64, false), (8, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1499 then [(17, false), (21, false), (115, true), (108, false), (19, false), (15, false), (12, false), (7, false), (2, false)] else
  bif i == 1500 then [(161, true), (76, true), (24, true), (19, false), (148, false), (15, false), (100, false), (14, true), (12, false), (8, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1501 then [(75, true), (19, false), (14, true), (10, false), (7, false)] else
  []

noncomputable def databaseLRRLRRLRR (i : Nat) : Clause :=
  bif i == 1502 then [(24, true), (161, true), (19, false), (148, false), (15, false), (100, false), (14, true), (12, false), (64, false), (8, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1503 then [(148, false), (15, false), (20, true), (12, false), (64, false), (10, false), (8, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1504 then [(10, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1505 then [(11, false), (69, true), (6, false), (1, false)] else
  bif i == 1506 then [(18, false), (17, false), (13, false), (160, true), (102, false), (148, false), (20, false), (8, false), (3, false)] else
  bif i == 1507 then [(14, true), (19, true), (148, false), (20, false), (12, true), (10, true), (8, false), (59, false), (6, false), (3, false), (1, false)] else
  bif i == 1508 then [(15, true), (18, false), (65, false), (14, false), (70, true), (102, false), (148, false), (20, false), (67, false), (8, false)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1502 then databaseLRRLRRLRL i else databaseLRRLRRLRR i

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 1495 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRLL (i : Nat) : Clause :=
  bif i == 1509 then [(98, true), (18, false), (65, false), (102, false), (148, false), (20, false), (12, true), (8, false), (3, false)] else
  bif i == 1510 then [(18, false), (65, false), (26, true), (14, false), (19, true), (148, false), (20, false), (161, true), (12, true), (64, false), (8, false), (7, false), (6, false), (3, false), (0, false)] else
  bif i == 1511 then [(19, true), (148, false), (20, false), (12, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1512 then [(15, true), (18, false), (14, true), (19, false), (78, true), (148, false), (20, false), (12, true), (64, false), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1513 then [(98, true), (65, false), (15, false), (18, false), (14, true), (19, false), (148, false), (20, false), (12, true), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1514 then [(18, false), (14, true), (19, false), (148, false), (20, false), (12, true), (10, true), (8, false), (59, false), (7, false), (3, false), (1, false)] else
  bif i == 1515 then [(15, true), (102, false), (14, true), (19, false), (78, true), (148, false), (20, false), (12, true), (64, false), (7, false), (1, false)] else
  []

noncomputable def databaseLRRLRRRLR (i : Nat) : Clause :=
  bif i == 1516 then [(14, true), (19, false), (148, false), (20, false), (12, true), (10, true), (8, false), (59, false), (7, false), (3, false), (1, false)] else
  bif i == 1517 then [(98, true), (15, true), (18, false), (65, false), (19, false), (148, false), (20, false), (12, true), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1518 then [(15, true), (18, false), (65, false), (14, false), (19, false), (148, false), (20, false), (12, true), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1519 then [(159, true), (100, true), (15, false), (127, false), (148, false), (8, false), (1, false)] else
  bif i == 1520 then [(98, true), (15, false), (18, false), (65, false), (127, false), (19, false), (148, false), (20, false), (12, true), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1521 then [(68, false), (102, false), (18, false), (65, false), (127, false), (14, false), (148, false), (20, false), (7, false), (0, false)] else
  bif i == 1522 then [(18, false), (65, false), (127, false), (14, false), (19, false), (148, false), (20, false), (161, true), (12, true), (8, false), (7, false), (3, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1516 then databaseLRRLRRRLL i else databaseLRRLRRRLR i

noncomputable def databaseLRRLRRRRL (i : Nat) : Clause :=
  bif i == 1523 then [(15, true), (101, true), (18, true), (65, false), (127, false), (19, false), (148, false), (20, false), (12, true), (64, false), (7, false), (1, false)] else
  bif i == 1524 then [(160, true), (15, false), (101, true), (18, true), (127, false), (14, false), (19, false), (148, false), (20, false), (8, false), (1, false)] else
  bif i == 1525 then [(148, false), (20, false), (12, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1526 then [(20, false), (12, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1527 then [(101, false), (104, true), (148, false), (12, true), (10, true), (8, false), (59, false), (5, false), (3, false), (2, false)] else
  bif i == 1528 then [(15, true), (14, true), (19, false), (148, false), (102, false), (12, true), (10, true), (59, false), (7, false), (6, false), (1, false)] else
  bif i == 1529 then [(14, true), (19, false), (148, false), (100, false), (12, true), (10, true), (59, false), (7, false), (6, false), (3, false), (1, false)] else
  []

noncomputable def databaseLRRLRRRRR (i : Nat) : Clause :=
  bif i == 1530 then [(71, false), (65, false), (19, false), (148, false), (100, false), (12, true), (8, false), (7, false), (3, false), (1, false)] else
  bif i == 1531 then [(148, false), (12, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1532 then [(14, true), (15, true), (103, false), (32, false), (25, true), (67, false), (64, false), (8, false), (0, false)] else
  bif i == 1533 then [(15, true), (103, false), (32, false), (26, false), (28, false), (25, true), (67, false), (10, true), (8, false), (59, false), (7, false), (5, false), (2, false), (0, false)] else
  bif i == 1534 then [(101, false), (32, false), (131, true), (122, true), (67, false), (10, true), (8, false), (59, false), (7, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1535 then [(23, true), (14, true), (17, false), (15, true), (32, false), (28, false), (29, false), (25, true), (143, true), (102, false), (67, false), (64, false), (8, false), (0, false)] else
  bif i == 1536 then [(14, true), (17, false), (18, false), (15, true), (32, false), (33, false), (28, false), (29, false), (25, true), (143, true), (102, false), (12, true), (10, true), (8, false), (59, false), (5, false), (0, false)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i.blt 1530 then databaseLRRLRRRRL i else databaseLRRLRRRRR i

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  bif i.blt 1523 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  bif i.blt 1509 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  bif i.blt 1482 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  bif i.blt 1427 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLLL (i : Nat) : Clause :=
  bif i == 1537 then [(15, true), (19, false), (32, false), (26, false), (28, false), (29, false), (25, true), (34, false), (143, true), (100, false), (12, true), (10, true), (8, false), (59, false), (7, false), (5, false), (2, false), (0, false)] else
  bif i == 1538 then [(12, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1539 then [(75, false), (83, true), (13, false), (101, false), (12, false), (10, true), (8, false), (59, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1540 then [(101, false), (15, true), (148, true), (12, false), (10, true), (8, false), (59, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1541 then [(15, true), (148, true), (12, false), (10, true), (8, false), (59, false), (7, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1542 then [(101, false), (22, true), (114, false), (15, false), (25, true), (127, true), (12, false), (10, true), (7, false), (2, false)] else
  []

noncomputable def databaseLRRRLLLLR (i : Nat) : Clause :=
  bif i == 1543 then [(148, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1544 then [(67, false), (14, true), (100, false), (15, true), (148, false), (12, false), (10, true), (59, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1545 then [(14, true), (19, false), (100, false), (15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1546 then [(160, true), (101, true), (100, false), (148, false), (12, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1547 then [(19, false), (100, false), (15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1548 then [(20, true), (15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1549 then [(14, true), (19, false), (15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1543 then databaseLRRRLLLLL i else databaseLRRRLLLLR i

noncomputable def databaseLRRRLLLRL (i : Nat) : Clause :=
  bif i == 1550 then [(67, false), (101, true), (65, false), (14, false), (20, false), (15, true), (148, false), (12, false), (8, false), (7, false), (2, false)] else
  bif i == 1551 then [(19, false), (15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1552 then [(15, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1553 then [(14, true), (75, true), (76, true), (161, true), (19, false), (100, false), (15, false), (148, false), (12, false), (8, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1554 then [(19, false), (100, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1555 then [(101, false), (15, false), (148, false), (12, false), (10, true), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1556 then [(20, true), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLLLRR (i : Nat) : Clause :=
  bif i == 1557 then [(67, false), (14, true), (65, false), (20, false), (101, true), (15, false), (148, false), (12, false), (8, false), (7, false), (2, false)] else
  bif i == 1558 then [(13, false), (121, true), (161, true), (100, true), (19, false), (20, false), (15, false), (12, false), (8, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1559 then [(108, false), (115, true), (102, false), (14, false), (161, true), (19, false), (20, false), (15, false), (12, false), (8, false), (7, false), (5, false), (1, false), (0, false)] else
  bif i == 1560 then [(24, false), (127, false), (14, false), (67, false), (65, false), (19, false), (20, false), (101, true), (15, false), (148, false), (12, false), (8, false), (6, false), (1, false), (0, false)] else
  bif i == 1561 then [(102, false), (108, false), (14, false), (121, true), (161, true), (19, false), (20, false), (15, false), (12, false), (8, false), (7, false), (5, false), (1, false), (0, false)] else
  bif i == 1562 then [(19, false), (8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1563 then [(67, false), (14, true), (93, true), (20, false), (101, true), (15, false), (148, false), (12, false), (10, true), (8, false), (9, true), (7, false), (5, false), (3, false), (2, false)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1557 then databaseLRRRLLLRL i else databaseLRRRLLLRR i

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 1550 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRLL (i : Nat) : Clause :=
  bif i == 1564 then [(92, true), (15, false), (81, false), (10, true), (3, false)] else
  bif i == 1565 then [(8, false), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1566 then [(14, true), (10, true), (131, true), (15, true), (67, false), (85, true), (60, false), (6, false), (1, false)] else
  bif i == 1567 then [(10, true), (19, false), (148, true), (15, true), (67, false), (102, false), (60, false), (7, false), (6, false), (1, false), (0, false)] else
  bif i == 1568 then [(10, false), (148, true), (15, true), (12, true), (20, true), (64, false), (7, false), (3, false), (2, false), (0, false)] else
  bif i == 1569 then [(148, true), (15, true), (12, true), (20, true), (60, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1570 then [(10, true), (148, false), (15, true), (67, false), (100, false), (60, false), (6, false), (1, false)] else
  []

noncomputable def databaseLRRRLLRLR (i : Nat) : Clause :=
  bif i == 1571 then [(15, true), (12, true), (20, true), (60, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1572 then [(23, true), (121, true), (131, true), (15, false), (100, false)] else
  bif i == 1573 then [(71, false), (10, true), (148, true), (15, false), (12, true), (100, false), (60, false)] else
  bif i == 1574 then [(10, true), (148, true), (15, false), (12, true), (20, true), (60, false), (7, false), (3, false), (0, false)] else
  bif i == 1575 then [(14, true), (76, true), (65, false), (98, false), (10, false), (12, true), (7, false)] else
  bif i == 1576 then [(148, true), (15, false), (12, true), (20, true), (60, false), (7, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1577 then [(14, true), (10, true), (84, true), (67, false), (60, false), (6, false), (1, false)] else
  []

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1571 then databaseLRRRLLRLL i else databaseLRRRLLRLR i

noncomputable def databaseLRRRLLRRL (i : Nat) : Clause :=
  bif i == 1578 then [(66, false), (148, false), (67, false), (100, false)] else
  bif i == 1579 then [(11, false), (15, false), (20, true), (7, false), (3, false)] else
  bif i == 1580 then [(14, true), (65, false), (10, false), (148, false), (15, false), (12, true), (20, true), (7, false)] else
  bif i == 1581 then [(12, true), (20, true), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1582 then [(148, true), (65, false), (69, false), (12, false), (20, true), (7, false), (5, false), (2, false), (0, false)] else
  bif i == 1583 then [(10, true), (15, true), (12, false), (20, true), (60, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1584 then [(148, true), (18, true), (14, false), (69, false), (12, false), (20, true), (60, false), (7, false), (5, false), (2, false), (0, false)] else
  []

noncomputable def databaseLRRRLLRRR (i : Nat) : Clause :=
  bif i == 1585 then [(11, false), (148, false), (14, false), (10, false), (15, true), (12, false), (100, false), (64, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1586 then [(15, true), (20, true), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1587 then [(160, true), (12, false), (20, true), (7, false), (6, false), (5, false), (2, false), (0, false)] else
  bif i == 1588 then [(148, true), (10, false), (161, true), (15, false), (12, false), (20, true), (7, false), (5, false), (3, false), (2, false)] else
  bif i == 1589 then [(20, true), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1590 then [(15, true), (78, true), (32, false), (84, true), (68, false), (28, false), (23, true), (34, false), (20, false), (60, false), (7, false), (0, false)] else
  bif i == 1591 then [(148, true), (12, true), (20, false), (60, false), (7, false), (6, false), (5, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1585 then databaseLRRRLLRRL i else databaseLRRRLLRRR i

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 1578 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 1564 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLLL (i : Nat) : Clause :=
  bif i == 1592 then [(14, true), (73, true), (19, false), (15, true), (148, false), (12, true), (20, false), (64, false), (7, false), (1, false)] else
  bif i == 1593 then [(66, false), (100, true), (71, false), (148, false), (12, true), (20, false), (7, false), (1, false)] else
  bif i == 1594 then [(98, true), (11, false), (14, false), (160, true), (77, true), (100, true), (15, true), (12, true), (20, false), (7, false), (1, false)] else
  bif i == 1595 then [(102, false), (120, true), (19, false), (65, false), (71, false), (12, true), (20, false), (7, false), (1, false)] else
  bif i == 1596 then [(10, true), (15, true), (148, false), (12, true), (20, false), (60, false), (7, false), (6, false), (1, false)] else
  bif i == 1597 then [(14, true), (19, false), (15, true), (148, false), (12, true), (20, false), (64, false), (7, false), (1, false)] else
  []

noncomputable def databaseLRRRLRLLR (i : Nat) : Clause :=
  bif i == 1598 then [(103, false), (19, false), (121, true), (71, false), (12, true), (20, false), (64, false), (7, false), (1, false)] else
  bif i == 1599 then [(65, false), (102, false), (19, false), (71, false), (148, false), (12, true), (20, false), (7, false), (1, false)] else
  bif i == 1600 then [(160, true), (144, true), (131, false), (110, false), (17, false), (102, false), (14, false), (19, false), (10, false), (148, false), (20, false), (3, false)] else
  bif i == 1601 then [(76, true), (19, false), (10, false), (15, true), (12, true), (7, false)] else
  bif i == 1602 then [(19, false), (15, true), (148, false), (12, true), (20, false), (60, false), (7, false), (6, false), (3, false), (2, false), (1, false)] else
  bif i == 1603 then [(14, true), (19, true), (15, true), (148, false), (67, false), (20, false), (60, false), (6, false), (1, false)] else
  bif i == 1604 then [(15, true), (148, false), (12, true), (20, false), (60, false), (7, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1598 then databaseLRRRLRLLL i else databaseLRRRLRLLR i

noncomputable def databaseLRRRLRLRL (i : Nat) : Clause :=
  bif i == 1605 then [(19, false), (10, true), (15, false), (148, false), (12, true), (20, false), (60, false), (7, false), (3, false), (1, false)] else
  bif i == 1606 then [(12, true), (7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1607 then [(148, true), (12, false), (20, false), (60, false), (9, true), (7, false), (6, false), (5, false), (2, false), (0, false)] else
  bif i == 1608 then [(14, true), (101, true), (10, true), (19, false), (15, true), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (2, false), (1, false)] else
  bif i == 1609 then [(67, false), (14, false), (10, true), (19, false), (15, true), (84, true), (148, false), (12, false), (20, false), (60, false), (6, false), (1, false)] else
  bif i == 1610 then [(160, true), (110, false), (101, true), (148, false), (12, false), (7, false), (2, false)] else
  bif i == 1611 then [(10, true), (19, false), (15, true), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLRLRR (i : Nat) : Clause :=
  bif i == 1612 then [(83, false), (19, false), (148, false), (12, false), (20, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1613 then [(67, false), (18, true), (83, true), (19, false), (15, true), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (2, false), (1, false)] else
  bif i == 1614 then [(19, false), (15, true), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (2, false), (1, false), (0, false)] else
  bif i == 1615 then [(10, true), (15, true), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (2, false), (1, false), (0, false)] else
  bif i == 1616 then [(83, false), (100, false), (148, false), (12, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1617 then [(160, true), (100, false), (148, false), (12, false), (7, false), (6, false), (2, false), (0, false)] else
  bif i == 1618 then [(14, true), (19, true), (15, true), (148, false), (12, false), (60, false), (8, true), (63, false), (7, false), (6, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1612 then databaseLRRRLRLRL i else databaseLRRRLRLRR i

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 1605 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRLL (i : Nat) : Clause :=
  bif i == 1619 then [(15, true), (148, false), (12, false), (20, false), (60, false), (8, true), (63, false), (7, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1620 then [(19, false), (10, true), (15, false), (148, false), (12, false), (20, false), (60, false), (7, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1621 then [(7, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1622 then [(120, true), (10, true), (8, false), (59, false), (19, false), (15, true), (148, true), (100, false), (12, true), (5, false), (0, false)] else
  bif i == 1623 then [(10, true), (8, false), (59, false), (19, false), (15, true), (148, true), (100, false), (12, true), (52, false), (5, false), (2, false), (0, false)] else
  bif i == 1624 then [(14, true), (73, true), (107, true), (103, false), (10, false), (8, false), (59, false), (15, true), (148, true), (67, false), (6, false), (1, false), (0, false)] else
  bif i == 1625 then [(9, true), (19, false), (15, true), (60, true), (148, true), (100, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRLRRLR (i : Nat) : Clause :=
  bif i == 1626 then [(83, false), (78, true), (63, false), (59, true), (9, false), (131, true), (100, false), (12, true), (48, false), (52, false), (5, false)] else
  bif i == 1627 then [(14, true), (83, true), (10, true), (9, false), (15, true), (148, true), (100, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1628 then [(10, true), (8, false), (9, false), (19, false), (15, true), (148, true), (100, false), (12, true), (48, false), (52, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1629 then [(73, false), (78, true), (18, true), (9, false), (100, false), (12, true), (5, false), (1, false)] else
  bif i == 1630 then [(14, true), (73, true), (103, false), (10, false), (8, false), (15, true), (148, true), (67, false), (52, false), (0, false)] else
  bif i == 1631 then [(8, false), (9, false), (19, false), (15, true), (148, true), (100, false), (12, true), (48, false), (52, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1632 then [(159, true), (77, true), (9, false), (69, false), (110, false), (102, false), (12, true), (5, false), (1, false)] else
  []

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1626 then databaseLRRRLRRLL i else databaseLRRRLRRLR i

noncomputable def databaseLRRRLRRRL (i : Nat) : Clause :=
  bif i == 1633 then [(10, true), (59, false), (9, false), (19, false), (15, true), (148, true), (100, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1634 then [(14, true), (83, true), (107, true), (73, true), (10, false), (59, false), (15, true), (148, true), (67, false), (6, false), (1, false)] else
  bif i == 1635 then [(19, false), (15, true), (60, true), (148, true), (100, false), (12, true), (48, false), (52, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1636 then [(10, true), (62, true), (8, false), (59, false), (103, false), (15, true), (148, true), (67, false), (5, false), (2, false), (0, false)] else
  bif i == 1637 then [(9, true), (101, false), (15, true), (60, true), (148, true), (67, false), (52, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1638 then [(64, false), (9, false), (83, true), (19, true), (71, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1639 then [(10, true), (8, false), (62, true), (9, false), (83, true), (15, true), (148, true), (100, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRLRRRR (i : Nat) : Clause :=
  bif i == 1640 then [(8, false), (64, true), (9, false), (101, false), (15, true), (148, true), (100, false), (12, true), (52, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1641 then [(15, true), (60, true), (148, true), (20, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1642 then [(9, true), (82, true), (23, true), (15, false), (60, true), (148, true), (100, false), (67, false), (162, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1643 then [(62, false), (21, true), (65, true), (111, false), (15, false), (102, false), (1, false)] else
  bif i == 1644 then [(23, true), (15, false), (60, true), (148, true), (100, false), (67, false), (52, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1645 then [(9, true), (61, false), (101, false), (15, false), (60, true), (131, true), (52, false), (1, false)] else
  bif i == 1646 then [(62, false), (65, true), (144, true), (9, false), (103, false), (15, false), (131, true), (100, false), (1, false)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i.blt 1640 then databaseLRRRLRRRL i else databaseLRRRLRRRR i

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 1633 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 1619 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 1592 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLLL (i : Nat) : Clause :=
  bif i == 1647 then [(60, true), (148, true), (20, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1648 then [(10, true), (19, false), (75, false), (60, false), (29, false), (25, true), (34, false), (102, false), (67, false), (52, false), (6, false), (1, false)] else
  bif i == 1649 then [(10, false), (121, true), (148, true), (100, false), (3, false), (2, false)] else
  bif i == 1650 then [(75, false), (60, false), (148, true), (20, true), (67, false), (52, false), (6, false), (3, false), (2, false), (1, false)] else
  bif i == 1651 then [(148, true), (20, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1652 then [(9, true), (10, true), (69, false), (60, true), (83, true), (67, false), (5, false), (2, false)] else
  []

noncomputable def databaseLRRRRLLLR (i : Nat) : Clause :=
  bif i == 1653 then [(11, false), (8, false), (9, false), (161, true), (73, true), (15, true), (78, true), (148, false), (100, false), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1654 then [(64, false), (9, false), (71, false), (148, false), (100, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1655 then [(10, true), (15, true), (60, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1656 then [(11, false), (63, false), (8, false), (10, false), (15, true), (19, false), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1657 then [(64, false), (10, false), (69, false), (148, false), (100, false), (67, false), (52, false), (6, false), (2, false)] else
  bif i == 1658 then [(9, true), (15, true), (19, false), (60, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1659 then [(8, false), (11, false), (9, false), (15, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1653 then databaseLRRRRLLLL i else databaseLRRRRLLLR i

noncomputable def databaseLRRRRLLRL (i : Nat) : Clause :=
  bif i == 1660 then [(103, true), (11, false), (9, false), (10, false), (15, true), (78, true), (148, false), (100, false), (12, true), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1661 then [(11, false), (9, false), (10, false), (15, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1662 then [(98, true), (77, true), (9, false), (10, false), (69, false), (12, true), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1663 then [(15, true), (19, false), (60, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1664 then [(10, true), (9, true), (15, false), (19, false), (60, true), (148, false), (100, false), (67, false), (52, false), (5, false), (2, false)] else
  bif i == 1665 then [(11, false), (63, false), (8, false), (15, false), (19, false), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1666 then [(9, true), (15, false), (19, false), (60, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRRLLRR (i : Nat) : Clause :=
  bif i == 1667 then [(11, false), (9, false), (15, false), (3, false)] else
  bif i == 1668 then [(62, false), (9, false), (15, false), (148, false), (100, false), (12, true), (52, false), (5, false), (3, false), (1, false)] else
  bif i == 1669 then [(69, false), (63, false), (10, false), (9, false), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1670 then [(71, false), (103, false), (16, false), (10, false), (61, false), (9, false), (19, false), (148, false), (100, false), (12, true), (52, false), (5, false), (3, false), (1, false)] else
  bif i == 1671 then [(68, false), (82, true), (93, true), (120, false), (16, false), (61, false), (100, false), (48, false)] else
  bif i == 1672 then [(8, false), (24, false), (135, false), (149, true), (114, true), (16, false), (15, false), (1, false), (0, false)] else
  bif i == 1673 then [(19, false), (60, true), (148, false), (100, false), (12, true), (48, false), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1667 then databaseLRRRRLLRL i else databaseLRRRRLLRR i

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 1660 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRLL (i : Nat) : Clause :=
  bif i == 1674 then [(9, true), (64, true), (69, false), (82, true), (60, true), (67, false), (5, false), (2, false)] else
  bif i == 1675 then [(15, true), (82, true), (60, true), (148, false), (100, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1676 then [(9, true), (15, false), (82, true), (101, false), (60, true), (148, false), (12, true), (6, false), (5, false), (3, false), (2, false)] else
  bif i == 1677 then [(60, true), (148, false), (20, true), (12, true), (48, false), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1678 then [(15, true), (60, false), (148, false), (100, false), (67, false), (52, false), (6, false), (2, false), (1, false)] else
  bif i == 1679 then [(10, true), (62, true), (60, false), (83, true), (67, false), (6, false), (1, false)] else
  bif i == 1680 then [(20, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRRLRLR (i : Nat) : Clause :=
  bif i == 1681 then [(61, false), (69, false), (83, true), (68, false), (26, false), (20, false), (2, false)] else
  bif i == 1682 then [(15, true), (68, false), (31, false), (13, true), (26, false), (28, false), (115, false), (23, true), (34, false), (20, false), (52, false), (6, false), (3, false), (2, false), (1, false)] else
  bif i == 1683 then [(148, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1684 then [(9, true), (60, true), (10, true), (15, true), (148, false), (20, false), (12, true), (52, false), (5, false), (3, false), (2, false)] else
  bif i == 1685 then [(17, true), (160, true), (9, false), (100, true), (61, false), (69, false), (148, false), (20, false), (12, true), (52, false)] else
  bif i == 1686 then [(18, false), (68, false), (17, false), (11, false), (19, false), (61, false), (15, true), (84, true), (148, false), (20, false), (5, false), (2, false)] else
  bif i == 1687 then [(17, false), (11, false), (9, false), (19, false), (61, false), (15, true), (148, false), (20, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1681 then databaseLRRRRLRLL i else databaseLRRRRLRLR i

noncomputable def databaseLRRRRLRRL (i : Nat) : Clause :=
  bif i == 1688 then [(11, false), (9, false), (100, true), (61, false), (15, true), (148, false), (20, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  bif i == 1689 then [(60, true), (10, true), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1690 then [(10, true), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1691 then [(61, false), (100, false), (10, false), (69, false), (148, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1692 then [(100, false), (60, true), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1693 then [(14, true), (64, false), (78, true), (100, true), (10, false), (15, true), (148, false), (20, false), (12, true), (52, false)] else
  bif i == 1694 then [(9, true), (61, false), (100, true), (60, true), (10, false), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (2, false)] else
  []

noncomputable def databaseLRRRRLRRR (i : Nat) : Clause :=
  bif i == 1695 then [(13, false), (9, false), (61, false), (100, true), (10, false), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1696 then [(14, true), (17, false), (73, true), (68, false), (63, false), (19, false), (15, true), (20, false), (52, false)] else
  bif i == 1697 then [(61, false), (100, true), (60, true), (10, false), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1698 then [(18, false), (13, false), (160, true), (14, true), (63, false), (8, false), (100, true), (15, true), (148, false), (20, false), (67, false), (52, false), (3, false)] else
  bif i == 1699 then [(13, false), (160, true), (101, true), (14, true), (63, false), (8, false), (100, true), (10, false), (15, true), (148, false), (20, false), (67, false), (52, false), (3, false)] else
  bif i == 1700 then [(9, true), (60, true), (15, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1701 then [(160, true), (17, true), (13, false), (11, false), (100, true), (10, false), (148, false), (20, false), (12, true), (52, false), (6, false), (2, false), (1, false)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1695 then databaseLRRRRLRRL i else databaseLRRRRLRRR i

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 1674 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLLL (i : Nat) : Clause :=
  bif i == 1702 then [(14, true), (73, true), (82, true), (17, true), (13, false), (11, false), (19, false), (10, false), (15, true), (148, false), (20, false), (67, false), (6, false), (3, false), (1, false)] else
  bif i == 1703 then [(13, false), (9, false), (11, false), (100, true), (15, true), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1704 then [(17, false), (18, false), (14, true), (68, false), (9, false), (100, true), (15, true), (148, false), (20, false), (52, false), (1, false)] else
  bif i == 1705 then [(17, true), (101, true), (14, true), (68, false), (11, false), (19, false), (15, true), (148, false), (20, false), (52, false), (6, false), (1, false)] else
  bif i == 1706 then [(14, true), (68, false), (13, true), (9, false), (11, false), (100, true), (10, false), (15, true), (148, false), (20, false), (52, false), (6, false), (3, false), (1, false)] else
  bif i == 1707 then [(60, true), (15, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRRRLLR (i : Nat) : Clause :=
  bif i == 1708 then [(15, true), (12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1709 then [(9, true), (83, true), (19, true), (60, true), (10, true), (15, false), (148, false), (20, false), (12, true), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1710 then [(100, false), (60, true), (10, true), (15, false), (148, false), (20, false), (12, true), (48, false), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1711 then [(11, false), (120, true), (161, true), (19, false), (15, false), (20, false)] else
  bif i == 1712 then [(14, true), (72, true), (65, false), (15, false), (20, false), (67, false), (52, false)] else
  bif i == 1713 then [(9, true), (100, true), (60, true), (10, true), (15, false), (148, false), (20, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  bif i == 1714 then [(69, false), (160, true), (14, true), (77, true), (9, false), (100, true), (61, false), (148, false), (20, false), (12, true), (52, false), (5, false), (1, false)] else
  []

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1708 then databaseLRRRRRLLL i else databaseLRRRRRLLR i

noncomputable def databaseLRRRRRLRL (i : Nat) : Clause :=
  bif i == 1715 then [(14, true), (62, false), (9, false), (100, true), (61, false), (15, false), (148, false), (20, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1716 then [(76, false), (14, false), (62, false), (100, true), (15, false), (148, false), (20, false), (52, false), (2, false), (1, false)] else
  bif i == 1717 then [(69, false), (160, true), (76, true), (9, false), (100, true), (61, false), (148, false), (20, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1718 then [(160, true), (76, true), (14, false), (121, true), (9, false), (100, true), (61, false), (15, false), (148, false), (20, false), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1719 then [(18, false), (115, true), (16, false), (17, true), (26, true), (13, false), (8, false), (14, false), (161, true), (100, true), (15, false), (20, false), (3, false)] else
  bif i == 1720 then [(60, true), (10, true), (15, false), (148, false), (20, false), (12, true), (48, false), (52, false), (6, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1721 then [(100, false), (60, false), (10, true), (148, false), (20, false), (67, false), (52, false), (6, false), (1, false)] else
  []

noncomputable def databaseLRRRRRLRR (i : Nat) : Clause :=
  bif i == 1722 then [(12, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1723 then [(14, true), (8, false), (64, false), (32, false), (103, false), (25, true), (15, true), (52, false), (0, false)] else
  bif i == 1724 then [(60, true), (10, true), (101, false), (148, true), (15, true), (100, false), (12, false), (52, false), (6, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1725 then [(10, true), (101, false), (148, true), (15, true), (100, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1726 then [(8, false), (73, true), (107, true), (10, false), (32, false), (103, false), (28, false), (25, true), (34, false), (15, true), (59, false), (12, false), (52, false), (6, false), (1, false), (0, false)] else
  bif i == 1727 then [(148, true), (15, true), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1728 then [(11, false), (17, false), (8, false), (64, false), (148, false), (15, true), (100, false), (12, false), (52, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i.blt 1722 then databaseLRRRRRLRL i else databaseLRRRRRLRR i

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1715 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRLL (i : Nat) : Clause :=
  bif i == 1729 then [(60, true), (10, true), (148, false), (15, true), (100, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1730 then [(10, true), (148, false), (15, true), (100, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1731 then [(120, true), (11, false), (161, true), (20, true), (12, false), (6, false), (5, false), (0, false)] else
  bif i == 1732 then [(11, false), (8, false), (10, false), (148, false), (15, true), (20, true), (12, false), (52, false), (6, false), (5, false), (3, false), (1, false), (0, false)] else
  bif i == 1733 then [(8, false), (15, true), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1734 then [(11, false), (13, false), (64, false), (10, false), (148, false), (69, false), (20, true), (12, false), (52, false), (6, false), (5, false), (0, false)] else
  bif i == 1735 then [(15, true), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRRRRLR (i : Nat) : Clause :=
  bif i == 1736 then [(148, true), (15, false), (20, true), (9, true), (12, false), (52, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1737 then [(11, false), (60, true), (121, true), (10, true), (83, true), (15, false), (20, true), (9, true), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1738 then [(60, true), (10, true), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1739 then [(10, true), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1740 then [(11, false), (14, true), (148, false), (15, false), (20, true), (12, false), (52, false), (6, false), (5, false), (1, false), (0, false)] else
  bif i == 1741 then [(120, true), (64, false), (8, false), (10, false), (148, false), (15, false), (20, true), (12, false), (52, false), (6, false), (3, false), (2, false), (0, false)] else
  bif i == 1742 then [(19, false), (17, false), (16, false), (13, false), (121, true), (10, false), (15, false), (100, false)] else
  []

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseLRRRRRRLL i else databaseLRRRRRRLR i

noncomputable def databaseLRRRRRRRL (i : Nat) : Clause :=
  bif i == 1743 then [(8, false), (20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1744 then [(11, false), (64, false), (10, false), (148, false), (15, false), (20, true), (12, false), (52, false), (6, false), (5, false), (2, false), (1, false), (0, false)] else
  bif i == 1745 then [(20, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1746 then [(148, true), (8, false), (69, false), (20, false), (12, false), (52, false), (6, false), (5, false), (2, false)] else
  bif i == 1747 then [(18, false), (13, false), (115, true), (100, true), (8, false), (12, false), (6, false), (3, false), (0, false)] else
  bif i == 1748 then [(102, false), (120, true), (14, true), (19, false), (8, false), (64, false), (15, true), (20, false), (12, false), (52, false)] else
  bif i == 1749 then [(14, true), (100, true), (148, false), (8, false), (64, false), (15, true), (20, false), (12, false), (52, false), (6, false), (3, false), (0, false)] else
  []

noncomputable def databaseLRRRRRRRR (i : Nat) : Clause :=
  bif i == 1750 then [(18, true), (120, true), (160, true), (127, false), (14, false), (19, false), (20, false), (12, false)] else
  bif i == 1751 then [(8, false), (10, true), (15, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1752 then [(148, true), (121, true), (20, false), (12, false), (5, false)] else
  bif i == 1753 then [(106, false), (16, false), (20, false), (148, false), (19, false), (12, false), (160, true)] else
  bif i == 1754 then [(16, false), (11, false), (19, false), (148, false), (160, true), (20, false), (12, false), (6, false), (1, false)] else
  bif i == 1755 then [(159, true), (19, false), (148, false), (20, false), (12, false), (6, false), (0, false)] else
  bif i == 1756 then [(10, true), (15, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i.blt 1750 then databaseLRRRRRRRL i else databaseLRRRRRRRR i

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  bif i.blt 1743 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  bif i.blt 1729 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  bif i.blt 1702 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  bif i.blt 1647 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i.blt 1537 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 1317 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 878 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLLL (i : Nat) : Clause :=
  bif i == 1757 then [(148, true), (69, false), (20, false), (9, true), (12, false), (52, false), (6, false), (5, false), (2, false)] else
  bif i == 1758 then [(67, false), (21, false), (14, true), (77, true), (100, false), (148, false), (10, false), (15, true), (59, false), (52, false), (6, false), (2, false), (1, false)] else
  bif i == 1759 then [(160, true), (100, false), (148, false), (10, false), (15, true), (20, false), (59, false), (12, false), (52, false), (6, false), (2, false), (1, false), (0, false)] else
  bif i == 1760 then [(8, false), (93, true), (100, false), (148, false), (10, false), (15, true), (20, false), (12, false), (52, false), (6, false), (3, false), (1, false), (0, false)] else
  bif i == 1761 then [(100, false), (148, false), (10, false), (15, true), (20, false), (12, false), (52, false), (6, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1762 then [(8, false), (160, true), (100, true), (148, false), (10, false), (15, true), (20, false), (12, false), (52, false), (6, false), (5, false), (3, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLLLLLR (i : Nat) : Clause :=
  bif i == 1763 then [(11, false), (76, true), (160, true), (19, false), (148, false), (10, false), (15, true), (20, false), (12, false), (6, false), (1, false)] else
  bif i == 1764 then [(160, true), (100, true), (148, false), (10, false), (15, true), (20, false), (12, false), (52, false), (6, false), (5, false), (3, false), (1, false), (0, false)] else
  bif i == 1765 then [(8, false), (93, true), (100, true), (148, false), (10, false), (15, true), (20, false), (12, false), (52, false), (6, false), (3, false), (1, false), (0, false)] else
  bif i == 1766 then [(15, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1767 then [(148, true), (10, true), (15, false), (20, false), (9, true), (12, false), (52, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1768 then [(60, true), (71, false), (18, false), (111, true), (83, true), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1769 then [(60, false), (100, false), (148, false), (10, true), (15, false), (20, false), (52, false), (6, false), (1, false)] else
  []

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  bif i.blt 1763 then databaseRLLLLLLLL i else databaseRLLLLLLLR i

noncomputable def databaseRLLLLLLRL (i : Nat) : Clause :=
  bif i == 1770 then [(120, true), (100, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1771 then [(82, true), (10, true), (15, false), (9, true), (12, false), (6, false), (5, false), (2, false), (1, false)] else
  bif i == 1772 then [(69, false), (6, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1773 then [(6, false), (5, false), (0, false), (3, false), (2, false), (1, false)] else
  bif i == 1774 then [(60, true), (9, true), (148, true), (10, true), (15, true), (20, true), (12, true), (52, false), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1775 then [(60, false), (148, true), (10, true), (15, true), (84, true), (67, false), (52, false)] else
  bif i == 1776 then [(148, true), (10, true), (15, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLLLLRR (i : Nat) : Clause :=
  bif i == 1777 then [(10, true), (15, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1778 then [(81, true), (69, false), (67, false), (5, false), (2, false)] else
  bif i == 1779 then [(121, false), (69, false), (67, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1780 then [(14, true), (22, false), (19, false), (77, true), (10, false), (15, true), (12, true)] else
  bif i == 1781 then [(160, true), (77, true), (148, false), (10, false), (15, true), (20, true), (12, true)] else
  bif i == 1782 then [(82, true), (9, true), (69, false), (2, false), (67, false), (64, true), (5, false)] else
  bif i == 1783 then [(9, true), (148, false), (10, false), (15, true), (20, true), (12, true), (52, false), (5, false), (2, false)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i.blt 1777 then databaseRLLLLLLRL i else databaseRLLLLLLRR i

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1770 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRLL (i : Nat) : Clause :=
  bif i == 1784 then [(15, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1785 then [(148, true), (160, true), (9, true), (10, true), (15, false), (20, true), (12, true), (52, false), (1, false)] else
  bif i == 1786 then [(9, true), (10, true), (15, false), (20, true), (12, true), (6, true), (5, false), (43, false), (2, false), (1, false)] else
  bif i == 1787 then [(10, true), (15, false), (20, true), (12, true), (6, true), (5, false), (43, false), (3, false), (2, false), (1, false)] else
  bif i == 1788 then [(60, true), (148, true), (9, true), (15, false), (20, true), (67, false), (52, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1789 then [(148, true), (9, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLLLRLR (i : Nat) : Clause :=
  bif i == 1790 then [(160, true), (8, false), (148, false), (15, false), (20, true), (1, false)] else
  bif i == 1791 then [(69, false), (82, true), (9, true), (67, false), (5, false), (2, false)] else
  bif i == 1792 then [(11, false), (93, true), (8, false), (63, false), (10, false), (15, false), (67, false), (6, true), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1793 then [(8, false), (9, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1794 then [(103, true), (60, false), (83, true), (15, false), (20, true), (12, true)] else
  bif i == 1795 then [(9, true), (20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1796 then [(148, true), (9, false), (10, false), (15, false), (100, false), (67, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i.blt 1790 then databaseRLLLLLRLL i else databaseRLLLLLRLR i

noncomputable def databaseRLLLLLRRL (i : Nat) : Clause :=
  bif i == 1797 then [(160, true), (148, false), (61, false), (9, false), (15, false), (20, true), (12, true), (52, false), (5, false), (1, false)] else
  bif i == 1798 then [(20, true), (12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1799 then [(148, true), (121, true), (20, false)] else
  bif i == 1800 then [(16, false), (102, true), (20, false)] else
  bif i == 1801 then [(65, false), (84, true), (15, true), (20, false), (67, false), (52, false)] else
  bif i == 1802 then [(10, true), (9, true), (148, false), (15, true), (20, false), (12, true), (52, false), (5, false), (3, false), (2, false)] else
  bif i == 1803 then [(100, false), (8, false), (160, true), (63, false), (148, false), (15, true), (20, false), (12, true), (52, false), (3, false)] else
  []

noncomputable def databaseRLLLLLRRR (i : Nat) : Clause :=
  bif i == 1804 then [(11, false), (98, true), (8, false), (9, true), (148, false), (15, true), (20, false), (12, true), (52, false), (5, false), (3, false), (2, false)] else
  bif i == 1805 then [(98, true), (8, false), (9, true), (15, true), (20, false), (12, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1806 then [(8, false), (9, true), (15, true), (20, false), (12, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1807 then [(100, false), (64, false), (120, true), (160, true), (15, true), (20, false), (67, false), (52, false)] else
  bif i == 1808 then [(98, true), (14, false), (100, true), (11, false), (64, false), (160, true), (95, true), (15, true), (20, false), (12, true), (6, true), (5, false), (1, false)] else
  bif i == 1809 then [(9, true), (15, true), (20, false), (12, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1810 then [(100, false), (120, true), (160, true), (53, false), (9, false), (15, true), (20, false), (12, true), (5, false), (1, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i.blt 1804 then databaseRLLLLLRRL i else databaseRLLLLLRRR i

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1797 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1784 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLLL (i : Nat) : Clause :=
  bif i == 1811 then [(10, true), (100, true), (160, true), (83, true), (9, false), (148, false), (15, true), (20, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  bif i == 1812 then [(98, true), (100, true), (83, true), (9, false), (148, false), (15, true), (20, false), (12, true), (52, false), (5, false), (2, false), (1, false)] else
  bif i == 1813 then [(8, false), (11, false), (82, true), (102, false), (10, false), (19, false), (160, true), (148, false), (15, true), (12, true), (5, false), (2, false)] else
  bif i == 1814 then [(76, true), (140, true), (130, true), (24, false), (19, false), (120, true), (9, false), (15, true), (20, false), (12, true), (5, false), (1, false)] else
  bif i == 1815 then [(15, true), (20, false), (12, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1816 then [(148, true), (10, true), (15, false), (20, false), (67, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLLLLRLLR (i : Nat) : Clause :=
  bif i == 1817 then [(100, false), (120, true), (160, true), (9, true), (61, false), (15, false), (20, false), (12, true), (52, false), (3, false)] else
  bif i == 1818 then [(9, true), (10, true), (20, false), (12, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1819 then [(12, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1820 then [(67, false), (9, true), (101, false), (148, true), (15, true), (100, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1821 then [(160, true), (13, false), (33, false), (103, false), (28, false), (29, false), (19, true), (143, true)] else
  bif i == 1822 then [(10, true), (65, true), (9, true), (32, false), (103, false), (25, true), (15, true), (52, false), (5, false), (2, false), (0, false)] else
  bif i == 1823 then [(11, false), (107, true), (10, false), (73, true), (13, false), (148, true), (15, true), (12, false)] else
  []

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i.blt 1817 then databaseRLLLLRLLL i else databaseRLLLLRLLR i

noncomputable def databaseRLLLLRLRL (i : Nat) : Clause :=
  bif i == 1824 then [(9, true), (101, false), (148, true), (15, true), (100, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1825 then [(67, false), (76, true), (82, true), (103, false), (148, true), (15, true), (100, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1826 then [(148, true), (15, true), (20, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1827 then [(67, false), (9, true), (148, false), (69, false), (100, false), (12, false), (6, true), (5, false), (2, false)] else
  bif i == 1828 then [(10, true), (82, true), (9, true), (69, false), (5, false), (2, false)] else
  bif i == 1829 then [(160, true), (9, true), (148, false), (15, true), (20, true), (12, false), (6, true), (5, false), (2, false)] else
  bif i == 1830 then [(11, false), (9, true), (148, false), (15, true), (20, true), (12, false), (6, true), (5, false), (3, false), (2, false)] else
  []

noncomputable def databaseRLLLLRLRR (i : Nat) : Clause :=
  bif i == 1831 then [(9, true), (148, false), (15, true), (20, true), (12, false), (6, true), (5, false), (3, false), (2, false)] else
  bif i == 1832 then [(67, false), (61, false), (82, true), (49, false), (94, true), (69, false), (100, false), (12, false), (5, false), (2, false)] else
  bif i == 1833 then [(10, true), (53, false), (49, false), (9, false), (148, false), (69, false), (100, false), (12, false), (5, false), (2, false), (1, false)] else
  bif i == 1834 then [(67, false), (10, false), (53, false), (148, false), (15, true), (100, false), (12, false), (5, false), (2, false)] else
  bif i == 1835 then [(15, true), (20, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1836 then [(148, true), (15, false), (20, true), (12, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1837 then [(82, false), (10, true), (9, true), (148, false), (15, false), (20, true), (6, true), (3, false), (1, false)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i.blt 1831 then databaseRLLLLRLRL i else databaseRLLLLRLRR i

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRLL (i : Nat) : Clause :=
  bif i == 1838 then [(10, true), (9, true), (148, false), (15, false), (20, true), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1839 then [(103, true), (16, false), (15, false), (20, true)] else
  bif i == 1840 then [(61, false), (82, true), (16, false), (67, false), (9, true), (12, false), (5, false), (2, false)] else
  bif i == 1841 then [(67, false), (10, false), (9, true), (148, false), (15, false), (20, true), (12, false), (6, true), (5, false), (3, false), (2, false), (0, false)] else
  bif i == 1842 then [(160, true), (13, false), (9, true), (148, false), (15, false), (20, true), (12, false), (6, true), (5, false), (2, false), (1, false)] else
  bif i == 1843 then [(11, false), (13, false), (10, false), (148, false), (15, false), (20, true), (6, true), (5, false), (3, false), (0, false)] else
  bif i == 1844 then [(25, true), (14, false), (7, false), (161, true), (8, false), (13, false), (148, false), (15, false), (100, false), (12, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLLRRLR (i : Nat) : Clause :=
  bif i == 1845 then [(101, false), (7, false), (121, true), (8, false), (13, false), (12, false), (3, false), (2, false)] else
  bif i == 1846 then [(9, true), (20, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1847 then [(67, false), (53, false), (49, false), (61, false), (148, false), (15, false), (20, true), (12, false), (5, false), (2, false)] else
  bif i == 1848 then [(20, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1849 then [(10, false), (32, false), (31, false), (99, true), (26, false), (27, false), (100, false), (25, true), (23, true), (34, false), (12, false), (123, true), (3, false), (2, false)] else
  bif i == 1850 then [(148, true), (69, false), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1851 then [(82, false), (94, true), (100, false), (148, false), (12, false), (6, true), (2, false)] else
  []

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i.blt 1845 then databaseRLLLLRRLL i else databaseRLLLLRRLR i

noncomputable def databaseRLLLLRRRL (i : Nat) : Clause :=
  bif i == 1852 then [(160, true), (7, false), (100, false), (148, false), (12, false), (2, false)] else
  bif i == 1853 then [(98, true), (7, false), (82, true), (13, false), (102, false), (9, true), (148, false), (15, true), (20, false), (12, false), (52, false), (5, false), (3, false), (2, false)] else
  bif i == 1854 then [(14, true), (103, false), (7, false), (82, true), (13, false), (100, false), (9, true), (148, false), (15, true), (20, false), (12, false), (52, false), (3, false), (2, false)] else
  bif i == 1855 then [(14, false), (82, true), (13, false), (9, true), (15, true), (12, false), (5, false), (2, false)] else
  bif i == 1856 then [(7, false), (82, true), (13, false), (100, false), (9, true), (148, false), (15, true), (20, false), (12, false), (52, false), (5, false), (3, false), (2, false)] else
  bif i == 1857 then [(100, false), (9, true), (148, false), (15, true), (20, false), (12, false), (6, true), (5, false), (3, false), (2, false)] else
  bif i == 1858 then [(7, false), (160, true), (67, false), (19, false), (148, false), (20, false), (12, false), (52, false), (5, false), (3, false), (2, false)] else
  []

noncomputable def databaseRLLLLRRRR (i : Nat) : Clause :=
  bif i == 1859 then [(67, false), (9, true), (148, false), (15, true), (20, false), (12, false), (6, true), (5, false), (3, false), (2, false)] else
  bif i == 1860 then [(82, false), (110, false), (7, false), (148, false), (12, false), (52, false), (2, false)] else
  bif i == 1861 then [(7, false), (13, false), (19, false), (9, true), (148, false), (15, true), (12, false), (52, false), (5, false), (2, false), (1, false)] else
  bif i == 1862 then [(159, true), (100, true), (148, false), (20, false), (12, false)] else
  bif i == 1863 then [(9, true), (148, false), (15, true), (20, false), (12, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1864 then [(100, false), (53, false), (49, false), (9, false), (148, false), (15, true), (12, false), (5, false), (2, false), (1, false)] else
  bif i == 1865 then [(67, false), (82, true), (19, false), (53, false), (148, false), (15, true), (20, false), (12, false), (5, false), (2, false)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i.blt 1859 then databaseRLLLLRRRL i else databaseRLLLLRRRR i

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1852 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1838 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1811 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLLL (i : Nat) : Clause :=
  bif i == 1866 then [(160, true), (17, true), (73, true), (100, true), (9, false), (148, false), (15, true), (20, false), (12, false)] else
  bif i == 1867 then [(15, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1868 then [(9, true), (65, true), (31, false), (107, true), (26, false), (29, false), (16, false), (10, true), (15, false), (1, false)] else
  bif i == 1869 then [(148, true), (5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1870 then [(17, false), (7, false), (108, false), (11, false), (8, false), (13, false), (115, true), (161, true), (15, false), (12, false), (3, false), (2, false)] else
  bif i == 1871 then [(17, true), (27, false), (8, false), (13, false), (100, false), (121, true), (15, false), (3, false)] else
  []

noncomputable def databaseRLLLRLLLR (i : Nat) : Clause :=
  bif i == 1872 then [(100, false), (9, true), (148, false), (10, true), (15, false), (20, false), (12, false), (6, true), (5, false), (4, true), (3, false), (2, false)] else
  bif i == 1873 then [(82, false), (100, true), (148, false), (20, false), (12, false), (6, true), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1874 then [(9, true), (148, false), (10, true), (15, false), (20, false), (12, false), (6, true), (5, false), (4, true), (3, false), (2, false), (1, false)] else
  bif i == 1875 then [(100, false), (160, true), (53, false), (49, false), (9, false), (148, false), (10, true), (15, false), (12, false), (5, false), (2, false), (1, false)] else
  bif i == 1876 then [(69, false), (8, false), (75, true), (82, true), (19, false), (160, true), (9, false), (148, false), (15, false), (20, false), (12, false), (5, false), (3, false), (2, false), (1, false)] else
  bif i == 1877 then [(5, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1878 then [(70, false), (7, false), (73, true), (64, false), (131, true), (67, false), (52, false), (0, false)] else
  []

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRLLLRLLLL i else databaseRLLLRLLLR i

noncomputable def databaseRLLLRLLRL (i : Nat) : Clause :=
  bif i == 1879 then [(7, false), (64, false), (121, true), (8, false), (100, false), (148, true), (12, true), (15, true), (52, false), (3, false), (0, false)] else
  bif i == 1880 then [(82, false), (8, false), (100, false), (59, false), (148, true), (12, true), (15, true), (44, false), (52, false), (3, false), (2, false), (0, false)] else
  bif i == 1881 then [(6, false), (20, true), (9, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1882 then [(20, true), (9, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1883 then [(9, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1884 then [(21, true), (13, false), (8, false), (121, true), (100, false), (131, true), (3, false)] else
  bif i == 1885 then [(13, false), (62, true), (8, false), (7, false), (10, true), (121, true), (100, false), (148, true), (67, false), (15, true), (52, false), (3, false), (0, false)] else
  []

noncomputable def databaseRLLLRLLRR (i : Nat) : Clause :=
  bif i == 1886 then [(8, false), (16, true), (7, false), (82, false), (100, false), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1887 then [(16, true), (7, false), (82, false), (100, false), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1888 then [(8, false), (16, false), (7, false), (10, true), (121, true), (100, false), (148, true), (12, true), (15, true), (52, false), (3, false), (0, false)] else
  bif i == 1889 then [(21, true), (13, false), (121, true), (100, false), (148, true)] else
  bif i == 1890 then [(21, false), (59, false), (16, false), (7, false), (10, true), (6, false), (84, true), (28, false), (67, false), (69, false), (1, false), (0, false)] else
  bif i == 1891 then [(7, false), (82, false), (6, false), (100, false), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1892 then [(82, false), (6, false), (100, false), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i.blt 1886 then databaseRLLLRLLRL i else databaseRLLLRLLRR i

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1879 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRLL (i : Nat) : Clause :=
  bif i == 1893 then [(10, true), (7, false), (82, true), (100, false), (148, true), (12, true), (15, true), (0, false)] else
  bif i == 1894 then [(7, false), (82, true), (6, false), (20, true), (9, false), (148, true), (12, true), (15, true), (52, false), (2, false), (0, false)] else
  bif i == 1895 then [(10, true), (53, false), (82, true), (100, false), (148, true), (12, true), (15, true)] else
  bif i == 1896 then [(6, false), (20, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1897 then [(82, false), (20, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1898 then [(20, true), (148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1899 then [(148, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRLRLR (i : Nat) : Clause :=
  bif i == 1900 then [(70, false), (109, true), (18, false), (19, false), (61, false), (130, true), (7, false), (77, true), (102, false), (148, false), (12, true), (52, false), (1, false), (0, false)] else
  bif i == 1901 then [(82, false), (20, true), (148, false), (12, true), (15, true), (44, false), (5, true), (3, false), (1, false), (0, false)] else
  bif i == 1902 then [(120, true), (7, false), (13, false), (8, false), (20, true), (3, false), (1, false)] else
  bif i == 1903 then [(98, true), (111, true), (21, true), (149, true), (13, false), (8, false), (9, false), (63, false), (102, false), (148, false), (12, true), (71, false), (52, false), (3, false), (1, false)] else
  bif i == 1904 then [(7, false), (16, false), (13, false), (8, false), (9, false), (161, true), (63, false), (11, false), (20, true), (148, false), (12, true), (71, false), (52, false), (4, true), (3, false), (1, false)] else
  bif i == 1905 then [(10, true), (82, true), (20, true), (148, false), (12, true), (15, true), (5, true), (4, true), (3, false), (1, false)] else
  bif i == 1906 then [(59, true), (7, false), (93, true), (10, false), (75, false), (4, true), (1, false)] else
  []

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i.blt 1900 then databaseRLLLRLRLL i else databaseRLLLRLRLR i

noncomputable def databaseRLLLRLRRL (i : Nat) : Clause :=
  bif i == 1907 then [(7, false), (10, false), (82, true), (20, true), (148, false), (12, true), (15, true), (44, false), (52, false), (4, true), (2, false), (1, false)] else
  bif i == 1908 then [(20, true), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1909 then [(160, true), (100, false), (61, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false)] else
  bif i == 1910 then [(100, false), (10, true), (20, false), (148, false), (12, true), (15, true), (44, false), (52, false), (3, false), (1, false)] else
  bif i == 1911 then [(14, true), (70, false), (8, false), (160, true), (100, true), (78, true), (63, false), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false), (1, false)] else
  bif i == 1912 then [(70, false), (59, true), (160, true), (100, true), (10, true), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false), (1, false)] else
  bif i == 1913 then [(59, true), (160, true), (100, true), (10, true), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRLRRR (i : Nat) : Clause :=
  bif i == 1914 then [(160, true), (100, true), (10, true), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 1915 then [(10, true), (7, false), (20, false), (148, false), (12, true), (15, true), (44, false), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 1916 then [(82, false), (100, false), (10, false), (20, false), (148, false), (12, true), (15, true), (44, false), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 1917 then [(160, true), (82, true), (100, false), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false)] else
  bif i == 1918 then [(100, false), (10, false), (7, false), (20, false), (148, false), (12, true), (15, true), (5, true), (4, true), (3, false), (2, false), (1, false)] else
  bif i == 1919 then [(59, true), (82, false), (100, true), (10, false), (7, false), (20, false), (148, false), (12, true), (69, false), (52, false), (4, true), (1, false)] else
  bif i == 1920 then [(64, false), (78, true), (76, false), (100, true), (10, false), (20, false), (148, false), (12, true), (15, true), (44, false), (52, false), (2, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i.blt 1914 then databaseRLLLRLRRL i else databaseRLLLRLRRR i

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1907 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1893 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLLL (i : Nat) : Clause :=
  bif i == 1921 then [(14, false), (6, false), (11, false), (160, true), (19, false), (10, false), (20, false), (148, false), (3, false), (2, false)] else
  bif i == 1922 then [(73, false), (63, false), (19, false), (7, false), (20, false), (148, false), (12, true), (52, false), (1, false)] else
  bif i == 1923 then [(6, false), (11, false), (63, false), (160, true), (19, false), (10, false), (7, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false), (2, false), (1, false)] else
  bif i == 1924 then [(82, false), (100, true), (10, false), (7, false), (20, false), (148, false), (12, true), (15, true), (44, false), (52, false), (4, true), (3, false), (2, false), (1, false)] else
  bif i == 1925 then [(7, false), (12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1926 then [(159, true), (77, true), (60, true), (100, true), (20, false), (148, false), (12, true), (15, true), (3, false), (1, false)] else
  []

noncomputable def databaseRLLLRRLLR (i : Nat) : Clause :=
  bif i == 1927 then [(10, true), (53, false), (20, false), (148, false), (12, true), (15, true), (44, false), (52, false), (3, false), (1, false)] else
  bif i == 1928 then [(61, false), (100, false), (53, false), (20, false), (148, false), (12, true), (15, true), (52, false), (3, false)] else
  bif i == 1929 then [(160, true), (8, false), (11, false), (82, true), (100, false), (20, false), (148, false), (69, false), (3, false)] else
  bif i == 1930 then [(8, false), (11, false), (82, true), (100, false), (10, false), (53, false), (7, true), (20, false), (148, false), (67, false), (69, false), (5, true), (3, false), (2, false)] else
  bif i == 1931 then [(100, false), (7, true), (20, false), (148, false), (12, true), (15, true), (44, false), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 1932 then [(82, false), (100, true), (10, false), (53, false), (7, true), (20, false), (148, false), (12, true), (15, true), (5, true), (2, false), (1, false)] else
  bif i == 1933 then [(61, false), (9, false), (82, true), (100, true), (10, false), (53, false), (20, false), (148, false), (12, true), (15, true), (52, false)] else
  []

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i.blt 1927 then databaseRLLLRRLLL i else databaseRLLLRRLLR i

noncomputable def databaseRLLLRRLRL (i : Nat) : Clause :=
  bif i == 1934 then [(63, false), (160, true), (11, false), (94, true), (82, true), (19, false), (10, false), (7, true), (20, false), (148, false), (67, false), (69, false), (5, true), (3, false), (2, false)] else
  bif i == 1935 then [(14, false), (160, true), (11, false), (8, false), (94, true), (19, false), (10, false), (7, true), (20, false), (148, false), (15, true), (5, true), (3, false), (2, false)] else
  bif i == 1936 then [(160, true), (11, false), (8, false), (94, true), (82, true), (19, false), (10, false), (7, true), (20, false), (148, false), (12, true), (15, true), (5, true), (3, false), (2, false)] else
  bif i == 1937 then [(59, true), (100, true), (10, false), (53, false), (7, true), (20, false), (148, false), (12, true), (15, true), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 1938 then [(12, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1939 then [(59, true), (46, true), (82, false), (20, true), (12, false), (44, false), (4, true), (3, false), (1, false), (0, false)] else
  bif i == 1940 then [(73, false), (9, true), (7, false), (64, false), (61, false), (20, true), (52, false), (3, false), (1, false)] else
  []

noncomputable def databaseRLLLRRLRR (i : Nat) : Clause :=
  bif i == 1941 then [(6, false), (21, false), (7, false), (59, false), (10, true), (20, true), (28, false), (12, false), (15, true), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 1942 then [(7, false), (82, false), (10, true), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1943 then [(120, true), (102, false), (148, true), (12, false)] else
  bif i == 1944 then [(82, false), (10, true), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1945 then [(21, false), (7, false), (73, true), (82, true), (10, true), (148, true), (15, true), (0, false)] else
  bif i == 1946 then [(59, true), (21, true), (7, false), (68, true), (20, true), (131, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1947 then [(7, false), (10, true), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i.blt 1941 then databaseRLLLRRLRL i else databaseRLLLRRLRR i

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1934 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRLL (i : Nat) : Clause :=
  bif i == 1948 then [(54, false), (68, true), (10, true), (94, true), (100, false), (148, true), (63, false), (15, true)] else
  bif i == 1949 then [(10, true), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1950 then [(59, true), (7, false), (93, true), (10, false), (20, true), (131, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1951 then [(61, false), (9, true), (6, false), (59, false), (65, true), (103, false), (10, false), (148, true), (12, false), (15, true), (52, false), (0, false)] else
  bif i == 1952 then [(14, false), (11, false), (9, true), (6, false), (10, false), (20, true), (148, true), (12, false), (71, false), (52, false), (3, false), (2, false), (1, false)] else
  bif i == 1953 then [(6, false), (7, false), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1954 then [(7, false), (20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRRRLR (i : Nat) : Clause :=
  bif i == 1955 then [(20, true), (148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1956 then [(70, false), (61, false), (73, true), (82, true), (20, false), (26, false), (2, false)] else
  bif i == 1957 then [(7, false), (10, true), (20, false), (148, true), (12, false), (15, true), (52, false), (2, false), (0, false)] else
  bif i == 1958 then [(7, true), (68, true), (46, true), (93, true), (20, false), (27, false), (34, false), (71, false), (44, false)] else
  bif i == 1959 then [(100, false), (10, false), (104, true), (23, true), (32, false), (31, false), (26, false), (27, false), (25, true), (34, false), (12, false), (123, true), (3, false), (2, false)] else
  bif i == 1960 then [(14, false), (19, false), (18, true), (7, false), (23, true), (28, false), (29, false), (25, true), (34, false), (12, false), (123, true), (2, false), (0, false)] else
  bif i == 1961 then [(148, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i.blt 1955 then databaseRLLLRRRLL i else databaseRLLLRRRLR i

noncomputable def databaseRLLLRRRRL (i : Nat) : Clause :=
  bif i == 1962 then [(59, true), (14, false), (7, false), (10, true), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1963 then [(59, false), (7, false), (10, true), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1964 then [(7, false), (10, true), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1965 then [(9, false), (22, false), (109, true), (17, false), (18, false), (19, false), (149, true), (14, false), (12, false), (1, false)] else
  bif i == 1966 then [(160, true), (14, false), (82, true), (7, true), (61, false), (20, true), (148, false), (12, false), (71, false), (5, true), (3, false), (1, false), (0, false)] else
  bif i == 1967 then [(93, true), (53, false), (7, true), (61, false), (12, false), (5, true), (3, false), (0, false)] else
  bif i == 1968 then [(10, true), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLLRRRRR (i : Nat) : Clause :=
  bif i == 1969 then [(59, true), (14, false), (93, true), (7, false), (10, false), (12, false), (15, true), (4, true), (1, false)] else
  bif i == 1970 then [(6, false), (14, false), (65, true), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1971 then [(14, false), (7, false), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1972 then [(7, false), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1973 then [(14, false), (20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1974 then [(20, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1975 then [(160, true), (14, false), (119, false), (7, false), (148, false), (12, false), (2, false)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i.blt 1969 then databaseRLLLRRRRL i else databaseRLLLRRRRR i

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  bif i.blt 1962 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  bif i.blt 1948 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  bif i.blt 1921 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  bif i.blt 1866 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLLL (i : Nat) : Clause :=
  bif i == 1976 then [(6, false), (100, false), (82, true), (14, false), (10, true), (20, false), (148, false), (12, false), (71, false), (52, false), (3, false), (0, false)] else
  bif i == 1977 then [(100, false), (93, true), (14, false), (10, true), (20, false), (148, false), (12, false), (15, true), (44, false), (52, false), (3, false), (0, false)] else
  bif i == 1978 then [(6, false), (100, true), (82, true), (14, false), (7, false), (10, true), (20, false), (148, false), (12, false), (71, false), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 1979 then [(14, false), (7, false), (10, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1980 then [(160, true), (14, true), (77, true), (7, false), (20, false), (148, false), (12, false), (15, true), (2, false), (1, false)] else
  bif i == 1981 then [(7, false), (10, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLLLLR (i : Nat) : Clause :=
  bif i == 1982 then [(100, false), (14, false), (120, true), (53, false), (10, true), (20, false), (12, false), (15, true), (3, false)] else
  bif i == 1983 then [(59, true), (73, true), (100, true), (14, false), (160, true), (7, true), (10, true), (20, false), (148, false), (12, false), (15, true), (5, true), (3, false), (0, false)] else
  bif i == 1984 then [(14, false), (53, false), (7, true), (10, true), (20, false), (148, false), (12, false), (15, true), (5, true), (3, false), (1, false), (0, false)] else
  bif i == 1985 then [(100, false), (72, false), (160, true), (77, true), (53, false), (61, false), (20, false), (148, false), (3, false)] else
  bif i == 1986 then [(10, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1987 then [(7, false), (160, true), (14, false), (20, false), (148, false), (12, false), (2, false)] else
  bif i == 1988 then [(100, false), (7, true), (103, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  bif i.blt 1982 then databaseRLLRLLLLL i else databaseRLLRLLLLR i

noncomputable def databaseRLLRLLLRL (i : Nat) : Clause :=
  bif i == 1989 then [(59, true), (94, true), (7, true), (14, false), (10, false), (12, false), (15, true), (5, true), (3, false), (0, false)] else
  bif i == 1990 then [(75, false), (59, false), (82, true), (94, true), (19, false), (7, true), (160, true), (10, false), (20, false), (148, false), (12, false), (15, true), (5, true), (1, false)] else
  bif i == 1991 then [(160, true), (14, false), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1992 then [(81, true), (59, false), (68, true), (14, false), (10, false), (12, false), (71, false)] else
  bif i == 1993 then [(7, false), (14, false), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1994 then [(14, false), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1995 then [(7, false), (160, true), (14, true), (20, false), (148, false), (12, false), (15, true), (52, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLLRLLLRR (i : Nat) : Clause :=
  bif i == 1996 then [(160, true), (15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1997 then [(15, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 1998 then [(148, true), (20, true), (160, true), (12, true), (15, false), (52, false), (3, false), (2, false), (1, false)] else
  bif i == 1999 then [(20, true), (160, true), (12, true), (15, false), (52, false), (3, false), (2, false), (1, false)] else
  bif i == 2000 then [(100, false), (10, true), (20, false), (160, true), (12, true), (15, false), (52, false), (3, false)] else
  bif i == 2001 then [(13, false), (111, true), (18, false), (8, false), (7, false), (19, false), (3, false), (1, false)] else
  bif i == 2002 then [(59, true), (76, true), (7, false), (100, true), (160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i.blt 1996 then databaseRLLRLLLRL i else databaseRLLRLLLRR i

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1989 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRLL (i : Nat) : Clause :=
  bif i == 2003 then [(159, true), (76, true), (7, false), (100, true), (148, false), (20, false), (12, true), (1, false)] else
  bif i == 2004 then [(7, false), (10, true), (160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2005 then [(8, false), (64, false), (53, false), (100, true), (20, false), (160, true), (14, false), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2006 then [(10, true), (160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2007 then [(100, false), (10, false), (20, false), (160, true), (14, false), (67, false), (15, false), (4, true), (2, false), (1, false)] else
  bif i == 2008 then [(59, true), (7, false), (160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2009 then [(18, true), (19, false), (10, false), (20, false), (160, true), (15, false), (3, false)] else
  []

noncomputable def databaseRLLRLLRLR (i : Nat) : Clause :=
  bif i == 2010 then [(7, false), (160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2011 then [(8, false), (63, false), (54, false), (18, false), (100, true), (20, false), (160, true), (14, false), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2012 then [(160, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2013 then [(7, false), (148, true), (10, true), (20, true), (65, true), (14, false), (15, false), (3, false), (1, false), (0, false)] else
  bif i == 2014 then [(7, true), (10, true), (46, true), (93, true), (67, false), (44, false), (1, false)] else
  bif i == 2015 then [(10, true), (20, true), (46, true), (82, true), (93, true), (14, false), (12, true), (15, false), (44, false), (3, false), (1, false), (0, false)] else
  bif i == 2016 then [(59, true), (7, false), (103, false), (144, true), (110, false), (29, false), (10, false), (100, false), (15, false), (4, true), (1, false)] else
  []

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i.blt 2010 then databaseRLLRLLRLL i else databaseRLLRLLRLR i

noncomputable def databaseRLLRLLRRL (i : Nat) : Clause :=
  bif i == 2017 then [(7, false), (98, false), (31, false), (144, true), (110, false), (26, false), (27, false), (28, false), (29, false), (10, false), (20, true), (14, false), (15, false), (52, false), (4, true), (3, false), (1, false), (0, false)] else
  bif i == 2018 then [(59, true), (161, true), (103, false), (144, true), (110, false), (29, false), (100, false), (15, false), (1, false)] else
  bif i == 2019 then [(148, true), (10, false), (20, true), (93, true), (14, false), (67, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2020 then [(59, true), (7, false), (148, false), (10, false), (20, true), (93, true), (14, false), (12, true), (15, false), (4, true), (1, false)] else
  bif i == 2021 then [(7, false), (148, false), (10, false), (20, true), (93, true), (14, false), (12, true), (15, false), (52, false), (4, true), (3, false), (1, false)] else
  bif i == 2022 then [(20, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2023 then [(59, true), (100, false), (10, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLLRRR (i : Nat) : Clause :=
  bif i == 2024 then [(59, false), (10, true), (82, true), (93, true), (67, false), (44, false), (1, false)] else
  bif i == 2025 then [(10, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2026 then [(7, false), (26, true), (59, true), (100, false), (10, false), (20, false), (93, true), (14, false), (12, true), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2027 then [(59, true), (100, false), (10, false), (20, false), (46, true), (93, true), (14, false), (12, true), (15, false), (44, false), (4, true), (3, false), (2, false), (1, false)] else
  bif i == 2028 then [(148, true), (7, false), (100, false), (10, false), (20, false), (14, false), (123, true), (3, false), (2, false), (0, false)] else
  bif i == 2029 then [(75, false), (7, false), (59, false), (100, false), (10, false), (20, false), (93, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2030 then [(11, false), (17, true), (69, true), (13, false), (148, false), (100, false), (10, false), (20, false), (93, true), (15, false), (4, true), (3, false), (1, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRLLRLLRRL i else databaseRLLRLLRRR i

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 2017 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 2003 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLLL (i : Nat) : Clause :=
  bif i == 2031 then [(7, false), (100, false), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2032 then [(100, false), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2033 then [(75, true), (7, false), (19, false), (10, false), (12, true)] else
  bif i == 2034 then [(7, false), (19, false), (10, false), (82, true), (93, true), (12, true), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2035 then [(59, true), (14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2036 then [(14, false), (12, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLRLLR (i : Nat) : Clause :=
  bif i == 2037 then [(20, true), (10, true), (75, false), (12, true), (15, false), (44, false), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 2038 then [(72, false), (59, true), (64, false), (120, true), (148, false), (100, true), (20, false), (12, true), (15, false), (52, false), (3, false), (1, false)] else
  bif i == 2039 then [(102, false), (7, false), (64, false), (120, true), (19, false), (20, false), (71, false), (12, true), (52, false), (1, false)] else
  bif i == 2040 then [(72, false), (62, false), (120, true), (148, false), (100, true), (20, false), (12, true), (15, false), (52, false), (3, false), (1, false)] else
  bif i == 2041 then [(160, true), (20, false), (10, true), (14, true), (12, true), (15, false), (44, false), (52, false), (3, false), (1, false)] else
  bif i == 2042 then [(10, true), (14, true), (12, true), (15, false), (44, false), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 2043 then [(11, false), (93, true), (20, true), (75, false), (15, false), (44, false), (3, false)] else
  []

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i.blt 2037 then databaseRLLRLRLLL i else databaseRLLRLRLLR i

noncomputable def databaseRLLRLRLRL (i : Nat) : Clause :=
  bif i == 2044 then [(20, true), (10, false), (75, false), (12, true), (15, false), (44, false), (52, false), (4, true), (3, false), (2, false), (1, false)] else
  bif i == 2045 then [(11, false), (160, true), (20, false), (10, false), (75, false), (15, false)] else
  bif i == 2046 then [(100, false), (53, false), (59, true), (61, false), (160, true), (20, false), (14, true), (12, true), (15, false), (3, false), (1, false)] else
  bif i == 2047 then [(7, false), (59, true), (160, true), (20, false), (10, false), (14, true), (12, true), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2048 then [(72, false), (100, true), (53, false), (59, true), (63, false), (120, true), (148, false), (20, false), (12, true), (15, false), (3, false), (1, false)] else
  bif i == 2049 then [(59, true), (160, true), (20, false), (10, false), (14, true), (12, true), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2050 then [(100, false), (64, false), (61, false), (160, true), (20, false), (14, true), (12, true), (15, false), (52, false), (3, false), (1, false)] else
  []

noncomputable def databaseRLLRLRLRR (i : Nat) : Clause :=
  bif i == 2051 then [(7, false), (19, false), (64, false), (120, true), (148, false), (20, false), (14, true), (12, true), (15, false), (52, false), (1, false)] else
  bif i == 2052 then [(160, true), (20, false), (10, false), (14, true), (12, true), (15, false), (52, false), (4, true), (3, false), (1, false)] else
  bif i == 2053 then [(59, true), (93, true), (20, false), (10, false), (75, false), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2054 then [(12, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2055 then [(59, true), (160, true), (75, false), (20, true), (10, true), (12, false), (15, false), (44, false), (3, false), (1, false), (0, false)] else
  bif i == 2056 then [(11, false), (82, false), (121, true), (20, true), (15, false), (44, false), (3, false)] else
  bif i == 2057 then [(159, true), (102, false), (12, false)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i.blt 2051 then databaseRLLRLRLRL i else databaseRLLRLRLRR i

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 2044 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRLL (i : Nat) : Clause :=
  bif i == 2058 then [(160, true), (65, true), (75, false), (20, true), (10, true), (12, false), (15, false), (44, false), (3, false), (1, false), (0, false)] else
  bif i == 2059 then [(75, false), (20, true), (10, true), (12, false), (15, false), (44, false), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 2060 then [(59, true), (160, true), (20, true), (15, false), (3, false), (1, false)] else
  bif i == 2061 then [(11, false), (46, true), (75, true), (20, true), (14, false), (15, false), (3, false), (1, false)] else
  bif i == 2062 then [(160, true), (20, true), (10, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2063 then [(20, true), (10, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2064 then [(64, true), (10, true), (15, false), (3, false)] else
  []

noncomputable def databaseRLLRLRRLR (i : Nat) : Clause :=
  bif i == 2065 then [(159, true), (148, false), (20, false), (12, false)] else
  bif i == 2066 then [(160, true), (20, false), (10, true), (14, false), (12, false), (15, false), (44, false), (5, true), (3, false), (2, false), (0, false)] else
  bif i == 2067 then [(10, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2068 then [(160, true), (20, true), (10, false), (14, false), (12, false), (15, false), (5, true), (3, false), (2, false), (1, false)] else
  bif i == 2069 then [(75, false), (82, true), (93, true), (20, true), (10, false), (63, false), (15, false), (44, false), (4, true), (3, false), (1, false)] else
  bif i == 2070 then [(148, true), (122, true), (7, false), (100, false), (10, false), (14, false), (12, false), (2, false), (0, false)] else
  bif i == 2071 then [(59, true), (20, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i.blt 2065 then databaseRLLRLRRLL i else databaseRLLRLRRLR i

noncomputable def databaseRLLRLRRRL (i : Nat) : Clause :=
  bif i == 2072 then [(20, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2073 then [(100, false), (13, false), (8, false), (9, false), (160, true), (20, false), (12, false), (15, false), (3, false)] else
  bif i == 2074 then [(59, true), (76, true), (7, true), (160, true), (20, false), (10, false), (14, false), (12, false), (15, false), (5, true), (3, false), (1, false), (0, false)] else
  bif i == 2075 then [(75, false), (59, false), (82, true), (160, true), (20, false), (10, false), (15, false)] else
  bif i == 2076 then [(11, false), (161, true), (160, true), (20, false), (10, false), (14, false), (15, false), (4, true), (2, false), (1, false)] else
  bif i == 2077 then [(160, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2078 then [(100, false), (59, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLRRRR (i : Nat) : Clause :=
  bif i == 2079 then [(149, true), (19, false), (13, false), (64, true), (161, true), (35, true), (7, false), (45, false), (26, true), (59, true), (46, true), (14, false), (12, false), (15, false), (4, true), (3, false), (1, false)] else
  bif i == 2080 then [(59, true), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2081 then [(11, false), (7, false), (14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2082 then [(61, false), (59, false), (65, true), (93, true), (20, false), (10, false), (14, false), (12, false), (15, false), (4, true), (3, false), (0, false)] else
  bif i == 2083 then [(14, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2084 then [(10, true), (160, true), (20, true), (14, true), (12, false), (15, false), (44, false), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 2085 then [(160, true), (20, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i.blt 2079 then databaseRLLRLRRRL i else databaseRLLRLRRRR i

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 2072 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 2058 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 2031 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLLL (i : Nat) : Clause :=
  bif i == 2086 then [(10, true), (93, true), (20, true), (14, true), (12, false), (15, false), (44, false), (52, false), (3, false), (1, false), (0, false)] else
  bif i == 2087 then [(59, true), (20, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2088 then [(7, false), (20, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2089 then [(20, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2090 then [(7, false), (76, true), (160, true), (20, false), (14, true), (12, false), (2, false), (1, false)] else
  bif i == 2091 then [(160, true), (10, true), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRLLLR (i : Nat) : Clause :=
  bif i == 2092 then [(10, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2093 then [(7, false), (160, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2094 then [(59, true), (68, true), (7, true), (160, true), (10, false), (20, false), (14, true), (12, false), (15, false), (5, true), (3, false), (0, false)] else
  bif i == 2095 then [(18, true), (160, true), (10, false), (20, false), (15, false), (3, false)] else
  bif i == 2096 then [(6, false), (8, true), (69, true), (65, true), (12, false), (3, false), (1, false), (0, false)] else
  bif i == 2097 then [(160, true), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2098 then [(75, false), (6, false), (7, false), (3, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i.blt 2092 then databaseRLLRRLLLL i else databaseRLLRRLLLR i

noncomputable def databaseRLLRRLLRL (i : Nat) : Clause :=
  bif i == 2099 then [(6, false), (7, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2100 then [(148, true), (9, false), (16, false), (100, false), (7, false), (20, false), (12, false), (15, false), (123, true), (3, false), (2, false)] else
  bif i == 2101 then [(59, true), (16, false), (100, false), (13, false), (161, true), (7, false), (20, false), (12, false), (15, false), (123, true), (3, false), (2, false)] else
  bif i == 2102 then [(148, true), (8, false), (27, false), (100, false), (122, true), (20, false), (15, false), (1, false)] else
  bif i == 2103 then [(7, false), (3, false), (2, false), (1, false), (0, false)] else
  bif i == 2104 then [(3, false), (2, false), (1, false), (0, false)] else
  bif i == 2105 then [(5, true), (8, false), (48, true), (2, false), (0, false)] else
  []

noncomputable def databaseRLLRRLLRR (i : Nat) : Clause :=
  bif i == 2106 then [(59, true), (53, true), (160, true), (7, false), (14, false), (61, false), (12, true), (100, false), (2, false), (1, false), (0, false)] else
  bif i == 2107 then [(4, true), (11, false), (9, false), (64, false), (44, true), (7, false), (12, true), (100, false), (69, false), (39, false), (1, false)] else
  bif i == 2108 then [(131, true), (4, false), (9, false), (121, true), (7, false), (14, false), (20, true), (0, false)] else
  bif i == 2109 then [(4, false), (9, false), (160, true), (7, false), (14, false), (20, true), (1, false), (0, false)] else
  bif i == 2110 then [(9, false), (59, false), (44, true), (160, true), (7, false), (14, false), (10, true), (12, true), (20, true), (15, true), (39, false), (1, false), (0, false)] else
  bif i == 2111 then [(148, true), (121, true), (7, false), (14, false), (20, true), (0, false)] else
  bif i == 2112 then [(6, false), (4, false), (9, true), (148, false), (10, true), (67, false), (100, false), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i.blt 2106 then databaseRLLRRLLRL i else databaseRLLRRLLRR i

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 2099 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRLL (i : Nat) : Clause :=
  bif i == 2113 then [(45, false), (9, true), (48, true), (94, true), (10, true), (67, false), (69, false), (2, false)] else
  bif i == 2114 then [(53, true), (160, true), (7, false), (14, false), (10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2115 then [(160, true), (7, false), (14, false), (10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2116 then [(59, true), (48, true), (93, true), (14, false), (10, true), (75, false), (2, false), (0, false)] else
  bif i == 2117 then [(7, false), (14, false), (10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2118 then [(48, true), (8, false), (7, true), (2, false), (0, false)] else
  bif i == 2119 then [(159, true), (9, false), (14, false), (102, false)] else
  []

noncomputable def databaseRLLRRLRLR (i : Nat) : Clause :=
  bif i == 2120 then [(59, true), (7, true), (14, false), (10, true), (75, false), (102, false), (39, false), (2, false), (0, false)] else
  bif i == 2121 then [(9, false), (5, false), (59, false), (52, false), (14, false), (10, true), (12, true), (100, false), (15, true), (1, false)] else
  bif i == 2122 then [(53, true), (7, true), (14, false), (10, true), (12, true), (100, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2123 then [(14, false), (10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2124 then [(53, true), (59, true), (7, false), (76, false), (10, true), (12, true), (100, false), (2, false), (1, false), (0, false)] else
  bif i == 2125 then [(59, true), (7, false), (72, false), (10, true), (12, true), (100, false), (2, false), (1, false), (0, false)] else
  bif i == 2126 then [(52, false), (148, true), (132, true), (59, false), (14, true), (10, true), (67, false), (95, true), (15, true)] else
  []

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i.blt 2120 then databaseRLLRRLRLL i else databaseRLLRRLRLR i

noncomputable def databaseRLLRRLRRL (i : Nat) : Clause :=
  bif i == 2127 then [(11, false), (6, false), (5, false), (26, false), (28, false), (29, false), (9, false), (64, false), (7, false), (14, true), (78, true), (12, true), (15, true), (1, false)] else
  bif i == 2128 then [(148, true), (9, false), (59, false), (7, false), (14, true), (10, true), (12, true), (102, false), (15, true), (1, false)] else
  bif i == 2129 then [(148, false), (59, false), (7, false), (14, true), (10, true), (12, true), (20, true), (15, true), (1, false)] else
  bif i == 2130 then [(7, false), (10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2131 then [(59, true), (7, true), (14, true), (10, true), (12, true), (100, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2132 then [(10, true), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2133 then [(93, true), (59, true), (7, false), (10, false), (12, true), (71, false), (1, false)] else
  []

noncomputable def databaseRLLRRLRRR (i : Nat) : Clause :=
  bif i == 2134 then [(59, true), (7, false), (14, false), (10, false), (12, true), (20, true), (15, true), (1, false), (0, false)] else
  bif i == 2135 then [(148, true), (52, false), (63, false), (7, false), (14, false), (10, false), (12, true), (20, true), (15, true), (2, false), (0, false)] else
  bif i == 2136 then [(52, false), (9, false), (7, false), (14, false), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2137 then [(148, true), (30, true), (115, true), (16, false), (11, false), (6, false), (10, false), (1, false)] else
  bif i == 2138 then [(9, false), (7, false), (14, false), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2139 then [(52, false), (9, true), (63, false), (7, false), (14, false), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2140 then [(9, true), (63, false), (0, false), (7, false), (14, false), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i.blt 2134 then databaseRLLRRLRRL i else databaseRLLRRLRRR i

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 2127 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 2113 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLLL (i : Nat) : Clause :=
  bif i == 2141 then [(7, false), (14, false), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2142 then [(160, true), (18, true), (28, false), (29, false), (34, false), (143, true), (14, false), (100, false)] else
  bif i == 2143 then [(93, true), (53, false), (8, false), (7, true), (10, false), (67, false), (69, false), (39, false), (2, false)] else
  bif i == 2144 then [(59, true), (7, true), (14, false), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2145 then [(148, true), (54, true), (59, false), (7, true), (14, false), (10, false), (67, false), (100, false), (15, true), (2, false), (1, false)] else
  bif i == 2146 then [(9, false), (59, false), (7, true), (14, false), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLLRRRLLR (i : Nat) : Clause :=
  bif i == 2147 then [(148, true), (59, false), (7, true), (14, false), (10, false), (67, false), (100, false), (15, true), (2, false), (1, false)] else
  bif i == 2148 then [(14, false), (12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2149 then [(148, true), (132, true), (121, true), (63, false), (59, true), (10, false), (67, false), (100, false), (15, true), (2, false)] else
  bif i == 2150 then [(59, true), (7, false), (10, false), (12, true), (20, true), (15, true), (2, false), (1, false)] else
  bif i == 2151 then [(160, true), (18, true), (108, false), (29, false), (132, true), (59, false), (14, true), (10, false), (12, true), (100, false), (15, true)] else
  bif i == 2152 then [(148, true), (59, false), (14, true), (10, false), (12, true), (100, false), (15, true), (2, false), (1, false)] else
  bif i == 2153 then [(160, true), (11, false), (60, true), (148, false), (63, false), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i.blt 2147 then databaseRLLRRRLLL i else databaseRLLRRRLLR i

noncomputable def databaseRLLRRRLRL (i : Nat) : Clause :=
  bif i == 2154 then [(7, false), (14, true), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2155 then [(148, true), (53, false), (8, false), (52, false), (14, true), (10, false), (67, false), (100, false), (15, true), (2, false), (0, false)] else
  bif i == 2156 then [(8, false), (7, true), (14, true), (10, false), (12, true), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2157 then [(12, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2158 then [(75, false), (93, true), (14, false), (59, true), (10, true), (63, false), (39, false), (2, false), (0, false)] else
  bif i == 2159 then [(148, true), (14, false), (7, false), (59, true), (10, true), (12, false), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2160 then [(53, true), (16, false), (54, true), (59, true), (12, false), (37, false)] else
  []

noncomputable def databaseRLLRRRLRR (i : Nat) : Clause :=
  bif i == 2161 then [(14, false), (7, false), (59, true), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2162 then [(160, true), (7, false), (8, false), (10, true), (12, false), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2163 then [(7, false), (59, true), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2164 then [(148, true), (43, false), (13, false), (14, false), (160, true), (68, true), (7, true), (8, false), (10, true), (12, false), (100, false), (15, true), (39, false), (0, false)] else
  bif i == 2165 then [(14, false), (160, true), (59, true), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2166 then [(160, true), (59, true), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2167 then [(59, true), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i.blt 2161 then databaseRLLRRRLRL i else databaseRLLRRRLRR i

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 2154 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRLL (i : Nat) : Clause :=
  bif i == 2168 then [(160, true), (7, false), (59, false), (10, true), (12, false), (20, true), (15, true), (2, false), (0, false)] else
  bif i == 2169 then [(8, false), (148, true), (14, false), (48, true), (7, false), (59, false), (10, true), (12, false), (20, true), (69, false), (2, false), (0, false)] else
  bif i == 2170 then [(52, false), (8, true), (33, false), (21, true), (110, false), (27, false), (28, false), (29, false), (25, true), (14, false), (93, true), (7, false), (64, false), (61, false), (12, false), (20, true), (71, false), (2, false)] else
  bif i == 2171 then [(148, true), (14, false), (48, true), (93, true), (7, false), (59, false), (10, true), (12, false), (20, true), (69, false), (2, false), (0, false)] else
  bif i == 2172 then [(8, false), (14, false), (93, true), (59, false), (10, true), (39, false), (2, false), (0, false)] else
  bif i == 2173 then [(52, false), (14, false), (7, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2174 then [(67, false), (14, false), (7, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRRRLR (i : Nat) : Clause :=
  bif i == 2175 then [(14, false), (7, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2176 then [(7, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2177 then [(5, true), (112, true), (18, false), (148, true), (7, true), (64, false), (94, true), (12, false), (71, false), (39, false), (0, false)] else
  bif i == 2178 then [(160, true), (148, true), (14, false), (7, true), (64, false), (12, false), (20, true), (71, false), (39, false), (0, false)] else
  bif i == 2179 then [(148, true), (14, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2180 then [(8, false), (9, true), (7, true), (54, true), (10, true), (94, true), (69, false), (39, false), (2, false), (0, false)] else
  bif i == 2181 then [(160, true), (148, false), (14, false), (161, true), (7, true), (54, true), (10, true), (12, false), (20, true), (69, false), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i.blt 2175 then databaseRLLRRRRLL i else databaseRLLRRRRLR i

noncomputable def databaseRLLRRRRRL (i : Nat) : Clause :=
  bif i == 2182 then [(14, false), (10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2183 then [(10, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2184 then [(59, true), (14, false), (7, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2185 then [(160, true), (14, false), (7, false), (10, false), (12, false), (100, false), (2, false), (0, false)] else
  bif i == 2186 then [(148, true), (59, false), (14, false), (7, false), (10, false), (12, false), (20, true), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2187 then [(82, false), (148, false), (14, false), (7, false), (10, false), (12, false), (100, false), (2, false), (0, false)] else
  bif i == 2188 then [(5, true), (48, true), (81, false), (148, false), (93, true), (59, false), (14, false), (7, false), (10, false), (12, false), (100, false), (15, true), (2, false), (1, false)] else
  []

noncomputable def databaseRLLRRRRRR (i : Nat) : Clause :=
  bif i == 2189 then [(18, true), (121, true), (161, true), (7, false), (12, false), (100, false), (2, false)] else
  bif i == 2190 then [(52, false), (48, true), (81, false), (148, false), (93, true), (14, false), (7, false), (10, false), (12, false), (100, false), (15, true), (2, false), (1, false)] else
  bif i == 2191 then [(14, false), (7, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2192 then [(93, true), (59, true), (72, false), (7, false), (10, false), (1, false)] else
  bif i == 2193 then [(59, true), (72, false), (7, false), (10, false), (12, false), (100, false), (2, false), (1, false)] else
  bif i == 2194 then [(121, true), (18, true), (148, true), (7, false), (12, false), (100, false), (2, false)] else
  bif i == 2195 then [(52, false), (93, true), (103, false), (148, true), (59, false), (72, false), (10, false), (12, false), (15, true)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i.blt 2189 then databaseRLLRRRRRL i else databaseRLLRRRRRR i

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  bif i.blt 2182 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  bif i.blt 2168 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  bif i.blt 2141 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  bif i.blt 2086 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLLL (i : Nat) : Clause :=
  bif i == 2196 then [(148, true), (14, true), (7, false), (10, false), (12, false), (20, true), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2197 then [(52, false), (7, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2198 then [(7, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2199 then [(8, false), (93, true), (14, false), (7, true), (10, false), (12, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2200 then [(148, true), (14, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2201 then [(59, true), (14, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLLLLR (i : Nat) : Clause :=
  bif i == 2202 then [(18, false), (59, false), (148, false), (14, false), (77, true), (10, false), (12, false), (100, false), (15, true), (2, false)] else
  bif i == 2203 then [(13, false), (17, false), (5, false), (82, true), (14, false), (12, false), (15, true), (2, false), (1, false)] else
  bif i == 2204 then [(14, false), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2205 then [(59, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2206 then [(148, true), (59, false), (72, false), (52, false), (10, false), (12, false), (100, false), (15, true), (2, false)] else
  bif i == 2207 then [(13, false), (22, false), (19, false), (59, false), (14, true), (7, true), (10, false), (94, true), (12, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2208 then [(160, true), (20, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  bif i.blt 2202 then databaseRLRLLLLLL i else databaseRLRLLLLLR i

noncomputable def databaseRLRLLLLRL (i : Nat) : Clause :=
  bif i == 2209 then [(20, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2210 then [(100, false), (160, true), (52, false), (8, false), (10, true), (14, false), (67, false), (20, false), (15, true)] else
  bif i == 2211 then [(59, true), (7, false), (10, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2212 then [(100, false), (160, true), (64, false), (7, false), (10, true), (14, false), (12, true), (20, false), (15, true), (39, false), (1, false)] else
  bif i == 2213 then [(52, false), (100, true), (160, true), (59, false), (7, false), (10, true), (14, false), (12, true), (20, false), (15, true), (1, false)] else
  bif i == 2214 then [(160, true), (59, false), (7, false), (10, true), (14, false), (12, true), (20, false), (15, true), (39, false), (1, false)] else
  bif i == 2215 then [(7, false), (10, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLLLRR (i : Nat) : Clause :=
  bif i == 2216 then [(59, true), (7, true), (10, true), (14, false), (67, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2217 then [(48, true), (11, false), (100, true), (148, false), (7, true), (61, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2218 then [(10, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2219 then [(100, false), (7, false), (59, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2220 then [(7, false), (59, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2221 then [(100, false), (160, true), (53, false), (7, true), (8, false), (9, false), (10, false), (14, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2222 then [(61, false), (13, false), (100, true), (160, true), (53, false), (7, true), (148, false), (52, false), (9, false), (10, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i.blt 2216 then databaseRLRLLLLRL i else databaseRLRLLLLRR i

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 2209 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRLL (i : Nat) : Clause :=
  bif i == 2223 then [(13, false), (160, true), (53, false), (7, true), (8, false), (9, false), (10, false), (14, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2224 then [(77, false), (100, true), (53, false), (7, true), (8, false), (10, false), (14, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2225 then [(59, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2226 then [(100, false), (160, true), (59, false), (10, false), (14, false), (67, false), (20, false), (15, true), (2, false)] else
  bif i == 2227 then [(13, false), (82, false), (19, false), (120, true), (148, false), (7, false), (10, false), (14, false), (20, false), (39, false), (2, false), (1, false)] else
  bif i == 2228 then [(64, false), (84, true), (52, false), (68, false), (19, false), (120, true), (7, false), (12, true), (20, false), (15, true), (1, false)] else
  []

noncomputable def databaseRLRLLLRLR (i : Nat) : Clause :=
  bif i == 2229 then [(8, false), (11, false), (82, false), (14, false), (20, false), (39, false), (2, false), (0, false)] else
  bif i == 2230 then [(102, false), (9, false), (19, false), (160, true), (7, false), (14, false), (20, false), (0, false)] else
  bif i == 2231 then [(64, true), (160, true), (7, false), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2232 then [(52, false), (64, false), (68, false), (19, false), (95, true), (120, true), (7, false), (12, true), (20, false), (15, true), (1, false)] else
  bif i == 2233 then [(160, true), (7, false), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2234 then [(148, true), (100, false), (7, false), (162, true), (10, false), (14, false), (20, false), (2, false), (0, false)] else
  bif i == 2235 then [(4, true), (148, false), (100, false), (93, true), (63, false), (10, false), (12, true), (69, false), (39, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i.blt 2229 then databaseRLRLLLRLL i else databaseRLRLLLRLR i

noncomputable def databaseRLRLLLRRL (i : Nat) : Clause :=
  bif i == 2236 then [(100, false), (7, false), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2237 then [(7, false), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2238 then [(100, false), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2239 then [(8, false), (82, false), (95, true), (7, true), (59, false), (14, false), (67, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2240 then [(102, false), (9, false), (82, false), (120, true), (19, false), (45, false), (14, false), (20, false), (39, false)] else
  bif i == 2241 then [(9, false), (13, false), (54, true), (82, false), (120, true), (19, false), (7, true), (10, false), (14, false), (20, false), (39, false), (2, false), (1, false)] else
  bif i == 2242 then [(102, false), (11, false), (64, false), (13, false), (82, false), (160, true), (100, true), (7, true), (10, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  []

noncomputable def databaseRLRLLLRRR (i : Nat) : Clause :=
  bif i == 2243 then [(13, false), (8, true), (82, false), (160, true), (100, true), (7, true), (10, false), (14, false), (12, true), (20, false), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2244 then [(102, true), (68, false), (54, true), (95, true), (7, true), (63, false), (10, false), (14, false), (20, false), (15, true), (2, false)] else
  bif i == 2245 then [(82, false), (160, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2246 then [(160, true), (14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2247 then [(14, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2248 then [(100, true), (7, false), (59, true), (14, true), (12, true), (20, false), (15, true), (1, false)] else
  bif i == 2249 then [(7, false), (59, true), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i.blt 2243 then databaseRLRLLLRRL i else databaseRLRLLLRRR i

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 2236 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 2223 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLLL (i : Nat) : Clause :=
  bif i == 2250 then [(63, false), (53, false), (14, true), (67, false), (20, false), (15, true)] else
  bif i == 2251 then [(100, false), (10, false), (53, false), (7, true), (8, false), (9, false), (81, false), (12, true), (20, false), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2252 then [(82, false), (100, true), (10, false), (148, false), (53, false), (7, true), (52, false), (9, false), (12, true), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2253 then [(59, true), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2254 then [(10, true), (7, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2255 then [(8, false), (160, true), (148, false), (100, false), (48, true), (59, false), (72, false), (12, true), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRLLRLLR (i : Nat) : Clause :=
  bif i == 2256 then [(61, false), (8, true), (120, true), (160, true), (100, false), (59, false), (14, true), (12, true), (20, false), (15, true), (1, false)] else
  bif i == 2257 then [(13, false), (11, false), (8, true), (148, false), (100, false), (10, false), (7, false), (48, true), (67, false), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2258 then [(160, true), (100, false), (7, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2259 then [(100, false), (7, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2260 then [(13, false), (148, false), (19, false), (10, false), (7, false), (63, false), (14, true), (12, true), (20, false), (15, true), (39, false), (1, false)] else
  bif i == 2261 then [(52, false), (68, false), (148, false), (19, false), (7, false), (63, false), (14, true), (12, true), (20, false), (15, true), (1, false)] else
  bif i == 2262 then [(102, false), (9, false), (6, false), (68, false), (11, false), (160, true), (19, false), (63, false), (14, true), (20, false), (15, true), (1, false)] else
  []

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i.blt 2256 then databaseRLRLLRLLL i else databaseRLRLLRLLR i

noncomputable def databaseRLRLLRLRL (i : Nat) : Clause :=
  bif i == 2263 then [(160, true), (19, false), (10, false), (7, false), (59, false), (14, true), (12, true), (20, false), (15, true), (39, false), (1, false)] else
  bif i == 2264 then [(7, false), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2265 then [(10, true), (12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2266 then [(100, false), (10, false), (148, false), (5, false), (6, false), (8, true), (52, false), (63, false), (12, true), (15, true), (2, false), (1, false)] else
  bif i == 2267 then [(13, false), (11, false), (9, false), (100, true), (10, false), (160, true), (5, false), (6, false), (52, false), (12, true), (20, false), (2, false), (1, false)] else
  bif i == 2268 then [(12, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2269 then [(14, false), (100, false), (7, false), (59, true), (10, true), (12, false), (20, false), (15, true), (37, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRLLRLRR (i : Nat) : Clause :=
  bif i == 2270 then [(100, false), (7, false), (59, true), (10, true), (12, false), (20, false), (15, true), (37, false), (2, false), (0, false)] else
  bif i == 2271 then [(14, false), (7, false), (59, true), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2272 then [(7, false), (59, true), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2273 then [(14, false), (100, false), (7, true), (59, true), (10, true), (12, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2274 then [(100, false), (59, true), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2275 then [(160, true), (82, true), (127, false), (14, false), (100, true), (8, false), (9, false), (10, true), (12, false), (20, false), (15, true)] else
  bif i == 2276 then [(14, false), (100, true), (53, false), (45, false), (59, true), (10, true), (12, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i.blt 2270 then databaseRLRLLRLRL i else databaseRLRLLRLRR i

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 2263 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRLL (i : Nat) : Clause :=
  bif i == 2277 then [(59, true), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2278 then [(148, true), (14, false), (100, false), (7, false), (64, false), (10, true), (12, false), (20, false), (15, true), (2, false), (0, false)] else
  bif i == 2279 then [(72, false), (8, true), (93, true), (7, false), (59, false), (10, true)] else
  bif i == 2280 then [(161, true), (18, true), (148, false), (100, false), (7, false), (12, false), (2, false)] else
  bif i == 2281 then [(92, true), (7, false), (64, false), (10, true), (69, false), (2, false)] else
  bif i == 2282 then [(148, true), (100, false), (7, false), (59, false), (10, true), (12, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2283 then [(14, false), (100, false), (7, false), (59, false), (10, true), (12, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRLLRRLR (i : Nat) : Clause :=
  bif i == 2284 then [(100, false), (7, false), (59, false), (10, true), (12, false), (20, false), (15, true), (39, false), (2, false), (0, false)] else
  bif i == 2285 then [(148, true), (19, false), (7, false), (10, true), (12, false), (20, false), (15, true), (2, false), (0, false)] else
  bif i == 2286 then [(82, true), (18, true), (16, false), (48, true), (8, true), (14, false), (19, false), (122, true), (7, false), (59, false), (10, true), (20, false), (71, false), (1, false)] else
  bif i == 2287 then [(14, false), (7, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2288 then [(7, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2289 then [(148, true), (14, false), (73, true), (100, false), (122, true), (52, false), (61, false), (12, false), (20, false), (15, true), (2, false)] else
  bif i == 2290 then [(120, true), (148, false), (14, false), (83, true), (100, false), (59, false), (10, true), (12, false), (20, false), (15, true), (2, false), (0, false)] else
  []

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i.blt 2284 then databaseRLRLLRRLL i else databaseRLRLLRRLR i

noncomputable def databaseRLRLLRRRL (i : Nat) : Clause :=
  bif i == 2291 then [(14, false), (100, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2292 then [(100, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2293 then [(148, true), (19, false), (45, false), (81, false), (12, false), (20, false), (39, false)] else
  bif i == 2294 then [(72, false), (160, true), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2295 then [(160, true), (14, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2296 then [(14, false), (10, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2297 then [(10, true), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLRRRR (i : Nat) : Clause :=
  bif i == 2298 then [(7, false), (160, true), (52, false), (12, false), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2299 then [(17, true), (73, true), (160, true), (9, false), (12, false), (20, false), (15, true)] else
  bif i == 2300 then [(14, false), (17, false), (82, true), (7, true), (77, true), (94, true), (8, false), (10, false), (12, false), (15, true), (2, false), (1, false)] else
  bif i == 2301 then [(160, true), (59, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2302 then [(14, false), (59, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2303 then [(59, true), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2304 then [(53, true), (54, true), (160, true), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i.blt 2298 then databaseRLRLLRRRL i else databaseRLRLLRRRR i

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 2291 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 2277 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 2250 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLLL (i : Nat) : Clause :=
  bif i == 2305 then [(72, false), (160, true), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2306 then [(160, true), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2307 then [(148, true), (72, false), (14, false), (10, false), (12, false), (20, false), (39, false), (2, false), (0, false)] else
  bif i == 2308 then [(82, false), (7, false), (72, false), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2309 then [(82, true), (72, false), (77, true), (14, false), (59, false), (10, false), (12, false)] else
  bif i == 2310 then [(72, false), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRLLLR (i : Nat) : Clause :=
  bif i == 2311 then [(148, true), (7, false), (16, false), (14, false), (59, false), (10, false), (12, false), (20, false), (71, false), (0, false)] else
  bif i == 2312 then [(82, false), (7, false), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2313 then [(17, false), (11, false), (9, false), (107, true), (115, true), (19, false), (53, true), (7, false), (16, false), (14, false), (12, false), (20, false), (2, false), (1, false)] else
  bif i == 2314 then [(52, false), (48, true), (82, true), (148, false), (7, false), (16, false), (18, true), (93, true), (14, false), (59, false), (10, false), (12, false), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2315 then [(100, false), (21, true), (11, false), (162, true), (148, false), (7, false), (16, false), (18, true), (14, false), (12, false), (20, false), (2, false)] else
  bif i == 2316 then [(17, false), (108, false), (21, true), (11, false), (116, true), (7, false), (14, false), (12, false), (20, false), (2, false)] else
  bif i == 2317 then [(7, false), (14, false), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i.blt 2311 then databaseRLRLRLLLL i else databaseRLRLRLLLR i

noncomputable def databaseRLRLRLLRL (i : Nat) : Clause :=
  bif i == 2318 then [(148, true), (122, true), (81, false), (45, false), (98, false), (12, false), (20, false), (39, false)] else
  bif i == 2319 then [(100, false), (148, false), (4, false), (5, false), (6, false), (46, true), (82, true), (52, false), (16, false), (18, true), (14, false), (59, false), (10, false), (12, false), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2320 then [(17, false), (19, false), (148, false), (5, false), (6, false), (161, true), (82, true), (52, false), (16, false), (14, false), (59, false), (12, false), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2321 then [(14, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2322 then [(100, false), (115, false), (148, true), (72, false), (59, false), (10, false), (12, false), (15, true), (39, false), (2, false)] else
  bif i == 2323 then [(148, true), (7, false), (72, false), (59, false), (10, false), (12, false), (20, false), (15, true), (39, false), (2, false), (1, false)] else
  bif i == 2324 then [(52, false), (100, false), (7, false), (15, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRLLRR (i : Nat) : Clause :=
  bif i == 2325 then [(100, false), (7, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2326 then [(52, false), (82, false), (7, false), (12, false), (20, false), (15, true), (2, false), (1, false)] else
  bif i == 2327 then [(7, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2328 then [(148, true), (52, false), (45, false), (72, false), (59, false), (10, false), (12, false), (20, false), (15, true), (39, false), (2, false)] else
  bif i == 2329 then [(82, false), (100, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2330 then [(100, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2331 then [(73, false), (8, true), (83, true), (59, false), (10, false), (12, false)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i.blt 2325 then databaseRLRLRLLRL i else databaseRLRLRLLRR i

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 2318 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRLL (i : Nat) : Clause :=
  bif i == 2332 then [(82, false), (15, true), (2, false), (1, false), (0, false)] else
  bif i == 2333 then [(15, true), (2, false), (1, false), (0, false)] else
  bif i == 2334 then [(148, true), (7, false), (59, true), (14, false), (10, true), (67, false), (2, false), (1, false), (0, false)] else
  bif i == 2335 then [(20, true), (7, false), (59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2336 then [(160, true), (102, false), (127, false), (20, false), (148, false), (7, false), (59, true), (14, false), (15, false), (1, false), (0, false)] else
  bif i == 2337 then [(100, false), (7, false), (59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2338 then [(160, true), (7, false), (59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRLRLR (i : Nat) : Clause :=
  bif i == 2339 then [(7, false), (59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2340 then [(148, true), (122, true), (8, false), (9, false), (14, false), (15, false), (2, false), (1, false)] else
  bif i == 2341 then [(20, true), (59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2342 then [(100, false), (20, false), (104, true), (7, true), (59, true), (14, false), (10, true), (12, true), (15, false), (39, false), (2, false), (0, false)] else
  bif i == 2343 then [(160, true), (100, true), (20, false), (148, false), (53, false), (8, false), (14, false), (10, true), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2344 then [(59, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2345 then [(7, false), (20, true), (148, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i.blt 2339 then databaseRLRLRLRLL i else databaseRLRLRLRLR i

noncomputable def databaseRLRLRLRRL (i : Nat) : Clause :=
  bif i == 2346 then [(160, true), (52, false), (20, true), (148, true), (10, true), (12, true), (15, false), (1, false)] else
  bif i == 2347 then [(20, true), (148, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2348 then [(65, false), (93, true), (20, false), (27, false), (34, false), (12, true)] else
  bif i == 2349 then [(148, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2350 then [(11, false), (18, false), (19, false), (114, true), (15, false)] else
  bif i == 2351 then [(160, true), (20, true), (148, false), (59, false), (10, true), (12, true), (15, false), (1, false)] else
  bif i == 2352 then [(11, false), (93, true), (20, true), (148, false), (64, false), (67, false), (15, false)] else
  []

noncomputable def databaseRLRLRLRRR (i : Nat) : Clause :=
  bif i == 2353 then [(20, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2354 then [(100, false), (160, true), (20, false), (148, false), (59, false), (14, false), (10, true), (12, true), (15, false), (1, false)] else
  bif i == 2355 then [(11, false), (19, false), (120, true), (20, false), (81, false), (15, false)] else
  bif i == 2356 then [(75, true), (7, false), (19, false), (120, true), (20, false), (12, true), (1, false)] else
  bif i == 2357 then [(52, false), (83, false), (7, false), (62, false), (100, true), (20, false), (148, false), (14, false), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2358 then [(13, false), (8, true), (5, false), (7, false), (62, false), (100, true), (120, true), (20, false), (148, false), (12, true), (1, false)] else
  bif i == 2359 then [(9, false), (68, false), (4, false), (7, false), (65, false), (19, false), (160, true), (20, false), (148, false), (14, false), (0, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i.blt 2353 then databaseRLRLRLRRL i else databaseRLRLRLRRR i

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 2346 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 2332 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLLL (i : Nat) : Clause :=
  bif i == 2360 then [(7, false), (65, false), (62, false), (100, true), (160, true), (20, false), (148, false), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2361 then [(8, false), (7, true), (100, true), (160, true), (20, false), (64, false), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2362 then [(9, false), (76, true), (52, false), (45, false), (65, false), (100, true), (160, true), (20, false), (148, false), (14, false), (61, false), (12, true), (15, false), (39, false), (1, false)] else
  bif i == 2363 then [(160, true), (14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2364 then [(11, false), (7, false), (8, true), (93, true), (64, false), (61, false), (12, true), (15, false)] else
  bif i == 2365 then [(7, false), (100, false), (8, true), (93, true), (20, false), (148, false), (59, false), (14, false), (10, true), (12, true), (15, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRRLLR (i : Nat) : Clause :=
  bif i == 2366 then [(7, true), (93, true), (59, false), (10, true), (67, false), (1, false)] else
  bif i == 2367 then [(14, false), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2368 then [(148, true), (59, true), (75, false), (10, true), (12, true), (15, false), (1, false)] else
  bif i == 2369 then [(93, true), (59, true), (71, false), (10, true), (12, true), (15, false), (39, false), (2, false), (0, false)] else
  bif i == 2370 then [(11, false), (20, false), (120, true), (160, true), (78, true), (59, true), (14, true), (63, false), (12, true), (15, false), (1, false)] else
  bif i == 2371 then [(100, false), (64, false), (20, false), (148, false), (8, false), (9, false), (71, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2372 then [(59, true), (10, true), (12, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i.blt 2366 then databaseRLRLRRLLL i else databaseRLRLRRLLR i

noncomputable def databaseRLRLRRLRL (i : Nat) : Clause :=
  bif i == 2373 then [(160, true), (60, true), (20, true), (148, true), (10, true), (12, true), (15, false), (39, false), (1, false)] else
  bif i == 2374 then [(93, true), (59, false), (75, false), (10, true), (15, false)] else
  bif i == 2375 then [(148, true), (160, true), (71, false), (10, true), (12, true), (15, false), (39, false), (1, false)] else
  bif i == 2376 then [(11, false), (20, false), (120, true), (160, true), (64, false), (71, false), (61, false), (12, true), (15, false), (1, false)] else
  bif i == 2377 then [(52, false), (65, false), (95, true), (20, false), (14, true), (67, false), (15, false)] else
  bif i == 2378 then [(100, false), (8, true), (5, false), (65, false), (62, false), (103, true), (20, false), (148, false), (71, false), (12, true), (1, false)] else
  bif i == 2379 then [(10, true), (12, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRLRRLRR (i : Nat) : Clause :=
  bif i == 2380 then [(59, true), (20, true), (33, false), (98, false), (31, false), (110, false), (27, false), (29, false), (15, false), (1, false)] else
  bif i == 2381 then [(11, false), (52, false), (63, false), (103, false), (100, false), (148, true), (67, false), (15, false)] else
  bif i == 2382 then [(52, false), (59, false), (100, false), (18, true), (148, true), (14, false), (10, false), (12, true), (15, false)] else
  bif i == 2383 then [(20, true), (148, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2384 then [(11, false), (76, true), (46, true), (20, false), (26, false), (27, false), (28, false), (34, false), (132, true), (143, true), (14, false), (12, true), (15, false), (0, false)] else
  bif i == 2385 then [(148, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2386 then [(11, false), (49, true), (54, true), (8, false), (9, false), (14, false), (10, false), (2, false)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i.blt 2380 then databaseRLRLRRLRL i else databaseRLRLRRLRR i

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 2373 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRLL (i : Nat) : Clause :=
  bif i == 2387 then [(71, false), (63, false), (93, true), (59, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2388 then [(53, true), (59, true), (20, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2389 then [(59, true), (20, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2390 then [(120, true), (19, false), (11, false), (100, false), (15, false)] else
  bif i == 2391 then [(53, false), (19, false), (11, false), (63, false), (100, false), (148, false), (12, true), (15, false)] else
  bif i == 2392 then [(8, false), (48, true), (11, false), (14, false), (2, false), (0, false)] else
  bif i == 2393 then [(161, true), (76, true), (19, false), (11, false), (100, false), (148, false), (12, true), (15, false)] else
  []

noncomputable def databaseRLRLRRRLR (i : Nat) : Clause :=
  bif i == 2394 then [(11, false), (63, false), (20, true), (148, false), (10, false), (12, true), (15, false), (1, false)] else
  bif i == 2395 then [(160, true), (20, true), (148, false), (14, false), (10, false), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2396 then [(8, false), (93, true), (64, false), (20, true), (148, false), (10, false), (12, true), (39, false), (2, false), (0, false)] else
  bif i == 2397 then [(52, false), (93, true), (64, false), (20, true), (148, false), (14, false), (10, false), (12, true), (15, false), (2, false)] else
  bif i == 2398 then [(20, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2399 then [(160, true), (98, false), (11, false), (161, true), (20, false), (148, false), (15, false)] else
  bif i == 2400 then [(11, false), (161, true), (8, false), (9, false), (20, false), (148, false), (14, false), (10, false), (15, false), (39, false), (2, false)] else
  []

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i.blt 2394 then databaseRLRLRRRLL i else databaseRLRLRRRLR i

noncomputable def databaseRLRLRRRRL (i : Nat) : Clause :=
  bif i == 2401 then [(100, false), (120, true), (160, true), (73, true), (63, false), (59, true), (20, false), (14, false), (10, false), (12, true), (15, false), (2, false), (1, false)] else
  bif i == 2402 then [(160, true), (59, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2403 then [(6, true), (13, false), (46, true), (49, true), (5, true), (10, false), (1, false)] else
  bif i == 2404 then [(59, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2405 then [(11, false), (120, true), (160, true), (20, false), (14, false), (10, false), (12, true), (15, false)] else
  bif i == 2406 then [(8, false), (160, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2407 then [(100, false), (64, false), (103, true), (43, false), (20, false), (14, false), (10, false), (67, false), (39, false), (2, false)] else
  []

noncomputable def databaseRLRLRRRRR (i : Nat) : Clause :=
  bif i == 2408 then [(98, true), (54, true), (64, false), (5, true), (95, true), (14, false), (10, false), (12, true), (39, false), (2, false), (1, false)] else
  bif i == 2409 then [(75, false), (8, true), (64, false), (61, false), (120, true), (5, true), (20, false), (95, true), (14, false), (10, false), (12, true), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2410 then [(160, true), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2411 then [(75, false), (11, false), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2412 then [(11, false), (14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2413 then [(14, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2414 then [(160, true), (120, false), (23, true), (100, false), (15, false)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i.blt 2408 then databaseRLRLRRRRL i else databaseRLRLRRRRR i

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  bif i.blt 2401 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  bif i.blt 2387 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  bif i.blt 2360 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  bif i.blt 2305 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLLL (i : Nat) : Clause :=
  bif i == 2415 then [(148, true), (11, false), (20, true), (10, false), (67, false), (15, false), (2, false), (1, false)] else
  bif i == 2416 then [(11, false), (20, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2417 then [(160, true), (98, false), (31, false), (27, false), (100, false), (15, false)] else
  bif i == 2418 then [(148, true), (61, false), (20, true), (71, false), (10, false), (12, true), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2419 then [(160, true), (148, false), (61, false), (20, true), (14, true), (12, true), (15, false), (1, false)] else
  bif i == 2420 then [(20, true), (12, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRLLLLR (i : Nat) : Clause :=
  bif i == 2421 then [(59, true), (11, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2422 then [(11, false), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2423 then [(100, false), (59, true), (160, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2424 then [(98, true), (13, false), (100, true), (77, true), (53, false), (8, false), (148, false), (14, true), (67, false), (15, false), (1, false)] else
  bif i == 2425 then [(13, false), (100, true), (77, true), (53, false), (8, false), (160, true), (81, false), (5, true), (20, false), (14, true), (10, false), (67, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2426 then [(59, true), (160, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2427 then [(94, true), (82, false), (64, false), (52, false), (5, true), (71, false), (10, false), (12, true), (39, false), (1, false)] else
  []

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  bif i.blt 2421 then databaseRLRRLLLLL i else databaseRLRRLLLLR i

noncomputable def databaseRLRRLLLRL (i : Nat) : Clause :=
  bif i == 2428 then [(160, true), (12, true), (2, false), (1, false), (0, false)] else
  bif i == 2429 then [(12, true), (2, false), (1, false), (0, false)] else
  bif i == 2430 then [(59, true), (14, false), (160, true), (20, true), (15, false), (2, false), (1, false)] else
  bif i == 2431 then [(148, true), (64, false), (14, false), (160, true), (20, true), (12, false), (15, false), (39, false), (0, false)] else
  bif i == 2432 then [(14, false), (10, true), (160, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2433 then [(59, true), (160, true), (20, true), (12, false), (15, false), (1, false)] else
  bif i == 2434 then [(148, true), (160, true), (20, true), (12, false), (15, false)] else
  []

noncomputable def databaseRLRRLLLRR (i : Nat) : Clause :=
  bif i == 2435 then [(10, true), (160, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2436 then [(14, false), (61, false), (10, false), (22, false), (109, true), (17, false), (18, false), (19, false), (8, true), (148, false), (149, true), (100, false), (12, false), (2, false), (1, false)] else
  bif i == 2437 then [(160, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2438 then [(92, true), (10, true), (8, false), (14, false), (39, false), (2, false), (0, false)] else
  bif i == 2439 then [(11, false), (59, true), (14, false), (54, true), (100, false), (12, false), (15, false), (37, false), (2, false), (0, false)] else
  bif i == 2440 then [(10, true), (59, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2441 then [(148, true), (10, false), (59, true), (20, true), (15, false), (2, false), (1, false)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i.blt 2435 then databaseRLRRLLLRL i else databaseRLRRLLLRR i

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 2428 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRLL (i : Nat) : Clause :=
  bif i == 2442 then [(53, true), (17, false), (59, true), (100, false), (2, false), (1, false), (0, false)] else
  bif i == 2443 then [(17, false), (71, false), (68, true), (6, true), (10, false), (59, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2444 then [(75, false), (10, false), (59, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2445 then [(53, true), (13, false), (45, false), (10, false), (8, false), (9, false), (2, false), (1, false), (0, false)] else
  bif i == 2446 then [(59, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2447 then [(98, true), (148, true), (75, true), (10, true), (14, false), (100, false), (12, false), (15, false)] else
  bif i == 2448 then [(13, false), (148, true), (48, true), (10, true), (59, false), (14, false), (93, true), (20, true), (12, false), (15, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRRLLRLR (i : Nat) : Clause :=
  bif i == 2449 then [(148, true), (10, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2450 then [(98, true), (148, false), (8, true), (75, true), (10, true), (59, false), (14, false), (66, true), (100, false), (12, false), (15, false), (2, false)] else
  bif i == 2451 then [(11, false), (148, false), (64, false), (14, false), (93, true), (20, true), (15, false)] else
  bif i == 2452 then [(10, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2453 then [(11, false), (148, true), (10, false), (14, false), (20, true), (15, false), (2, false), (1, false)] else
  bif i == 2454 then [(8, false), (48, true), (81, false), (18, true), (148, true), (14, false), (12, false), (39, false), (2, false), (0, false)] else
  bif i == 2455 then [(82, false), (148, true), (10, false), (14, false), (93, true), (100, false), (12, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i.blt 2449 then databaseRLRRLLRLL i else databaseRLRRLLRLR i

noncomputable def databaseRLRRLLRRL (i : Nat) : Clause :=
  bif i == 2456 then [(107, false), (162, true), (31, false), (98, false), (110, false), (27, false), (20, true), (15, false)] else
  bif i == 2457 then [(148, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2458 then [(8, false), (11, false), (10, false), (14, false), (93, true), (12, false), (15, false), (39, false), (2, false), (0, false)] else
  bif i == 2459 then [(161, true), (98, false), (23, true), (11, false), (148, false), (100, false), (15, false)] else
  bif i == 2460 then [(53, true), (6, true), (9, false), (122, true), (23, true), (19, false), (21, false), (14, false), (54, true), (100, false), (12, false), (15, false), (2, false), (1, false)] else
  bif i == 2461 then [(11, false), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2462 then [(8, false), (64, false), (10, false), (14, false), (93, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRLLRRR (i : Nat) : Clause :=
  bif i == 2463 then [(98, true), (46, true), (48, true), (64, false), (148, false), (10, false), (14, false), (100, false), (12, false), (2, false), (1, false)] else
  bif i == 2464 then [(21, true), (107, true), (110, false), (7, false), (18, true), (122, true), (100, false), (12, false), (2, false)] else
  bif i == 2465 then [(19, false), (4, false), (9, false), (7, false), (18, true), (115, true), (122, true), (162, true), (14, false), (100, false), (12, false), (15, false), (2, false), (0, false)] else
  bif i == 2466 then [(7, false), (18, true), (98, false), (8, true), (81, false), (61, false), (148, false), (10, false), (14, false), (20, true), (12, false), (15, false), (39, false), (2, false), (0, false)] else
  bif i == 2467 then [(18, true), (14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2468 then [(14, false), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2469 then [(59, true), (148, true), (10, true), (20, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i.blt 2463 then databaseRLRRLLRRL i else databaseRLRRLLRRR i

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2456 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 2442 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLLL (i : Nat) : Clause :=
  bif i == 2470 then [(11, false), (16, false), (26, false), (28, false), (132, true), (143, true), (15, false)] else
  bif i == 2471 then [(148, true), (10, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2472 then [(59, true), (23, true), (11, false), (148, false), (54, true), (100, false), (12, false), (15, false), (37, false)] else
  bif i == 2473 then [(11, false), (148, false), (10, true), (71, false), (93, true), (20, true), (12, false), (15, false), (37, false)] else
  bif i == 2474 then [(59, true), (64, false), (14, true), (93, true), (12, false), (37, false)] else
  bif i == 2475 then [(10, true), (20, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRLRLLR (i : Nat) : Clause :=
  bif i == 2476 then [(11, false), (103, false), (34, false), (131, true), (132, true), (143, true), (100, false), (12, false), (15, false)] else
  bif i == 2477 then [(52, false), (64, false), (61, false), (103, false), (31, false), (120, false), (34, false), (131, true), (10, false), (14, true), (93, true), (20, true), (15, false), (1, false)] else
  bif i == 2478 then [(148, true), (10, false), (14, true), (93, true), (20, true), (12, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2479 then [(92, true), (19, false), (11, false), (10, false), (14, true), (54, true), (12, false), (15, false), (1, false)] else
  bif i == 2480 then [(11, false), (148, false), (10, false), (14, true), (93, true), (20, true), (12, false), (15, false), (1, false)] else
  bif i == 2481 then [(98, true), (59, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2482 then [(59, true), (20, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i.blt 2476 then databaseRLRRLRLLL i else databaseRLRRLRLLR i

noncomputable def databaseRLRRLRLRL (i : Nat) : Clause :=
  bif i == 2483 then [(9, false), (18, false), (46, true), (53, true), (64, false), (148, false), (10, false), (71, false), (100, false), (12, false), (15, false), (2, false), (1, false)] else
  bif i == 2484 then [(52, false), (9, true), (64, false), (61, false), (148, false), (10, false), (14, true), (93, true), (20, true), (12, false), (37, false), (2, false), (0, false)] else
  bif i == 2485 then [(9, true), (20, true), (2, false), (1, false), (0, false)] else
  bif i == 2486 then [(52, false), (18, true), (9, false), (48, true), (64, false), (148, false), (71, false), (93, true), (100, false), (12, false), (2, false), (1, false)] else
  bif i == 2487 then [(20, true), (2, false), (1, false), (0, false)] else
  bif i == 2488 then [(100, false), (75, true), (115, false), (148, true), (14, false), (10, true), (12, false), (15, false)] else
  bif i == 2489 then [(148, true), (14, false), (10, true), (20, false), (12, false), (15, false), (39, false), (2, false), (0, false)] else
  []

noncomputable def databaseRLRRLRLRR (i : Nat) : Clause :=
  bif i == 2490 then [(100, false), (160, true), (148, false), (14, false), (10, true), (20, false), (12, false), (15, false), (2, false), (1, false)] else
  bif i == 2491 then [(59, true), (160, true), (14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2492 then [(160, true), (14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2493 then [(59, true), (100, false), (14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2494 then [(11, false), (59, false), (100, false), (93, true), (148, false), (14, false), (10, true), (20, false), (12, false), (15, false), (2, false), (1, false)] else
  bif i == 2495 then [(100, false), (14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2496 then [(11, false), (131, false), (161, true), (75, true), (9, false), (19, false), (14, false), (20, false), (15, false)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i.blt 2490 then databaseRLRRLRLRL i else databaseRLRRLRLRR i

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2483 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRLL (i : Nat) : Clause :=
  bif i == 2497 then [(59, true), (14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2498 then [(11, false), (122, true), (81, false), (8, true), (75, true), (100, true), (93, true), (14, false), (61, false), (20, false), (15, false)] else
  bif i == 2499 then [(14, false), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2500 then [(59, true), (22, false), (109, true), (107, true), (149, true), (17, false), (18, false), (12, false), (15, false), (1, false)] else
  bif i == 2501 then [(11, false), (23, false), (22, false), (111, true), (149, true), (17, false), (18, false), (103, true), (12, false), (15, false)] else
  bif i == 2502 then [(100, false), (160, true), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2503 then [(11, false), (9, false), (19, false), (120, true), (71, false), (20, false), (12, false), (15, false)] else
  []

noncomputable def databaseRLRRLRRLR (i : Nat) : Clause :=
  bif i == 2504 then [(59, true), (160, true), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2505 then [(160, true), (10, true), (2, false), (1, false), (0, false)] else
  bif i == 2506 then [(148, true), (103, false), (100, false), (11, false), (12, false), (15, false)] else
  bif i == 2507 then [(7, false), (100, false), (68, true), (11, false), (52, false), (9, false), (71, false), (12, false), (15, false), (2, false)] else
  bif i == 2508 then [(100, false), (68, true), (11, false), (8, false), (9, false), (71, false), (12, false), (15, false), (39, false), (2, false), (0, false)] else
  bif i == 2509 then [(148, true), (137, false)] else
  bif i == 2510 then [(13, true), (59, true), (93, true), (14, true), (12, false), (37, false)] else
  []

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i.blt 2504 then databaseRLRRLRRLL i else databaseRLRRLRRLR i

noncomputable def databaseRLRRLRRRL (i : Nat) : Clause :=
  bif i == 2511 then [(59, true), (93, true), (14, true), (10, true), (20, false), (12, false), (15, false), (37, false), (2, false), (0, false)] else
  bif i == 2512 then [(11, false), (53, true), (13, false), (69, true), (93, true), (61, false), (12, false), (15, false), (37, false), (1, false)] else
  bif i == 2513 then [(10, true), (2, false), (1, false), (0, false)] else
  bif i == 2514 then [(92, true), (11, false), (43, false), (52, false), (12, false), (15, false), (39, false), (1, false)] else
  bif i == 2515 then [(9, false), (161, true), (11, false), (10, false), (20, false), (12, false), (15, false)] else
  bif i == 2516 then [(148, true), (13, true), (161, true), (11, false), (20, false), (15, false)] else
  bif i == 2517 then [(160, true), (148, false), (67, false), (161, true), (11, false), (10, false), (20, false), (15, false)] else
  []

noncomputable def databaseRLRRLRRRR (i : Nat) : Clause :=
  bif i == 2518 then [(14, false), (11, false), (2, false), (1, false), (0, false)] else
  bif i == 2519 then [(148, true), (161, true), (11, false), (10, false), (20, false), (15, false), (2, false)] else
  bif i == 2520 then [(160, true), (148, false), (161, true), (11, false), (20, false), (12, false), (15, false)] else
  bif i == 2521 then [(18, true), (99, true), (161, true), (11, false), (15, false)] else
  bif i == 2522 then [(106, false), (24, true), (18, false), (115, true), (161, true), (21, false), (27, false), (10, false), (20, false), (15, false), (2, false)] else
  bif i == 2523 then [(7, true), (46, true), (93, true), (11, false), (43, false), (12, false), (15, false), (39, false), (1, false)] else
  bif i == 2524 then [(100, false), (7, false), (161, true), (11, false), (10, false), (20, false), (12, false), (15, false), (2, false)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i.blt 2518 then databaseRLRRLRRRL i else databaseRLRRLRRRR i

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 2511 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 2497 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 2470 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLLL (i : Nat) : Clause :=
  bif i == 2525 then [(11, false), (2, false), (1, false), (0, false)] else
  bif i == 2526 then [(122, true), (60, true), (18, true), (148, true), (52, false), (20, false), (12, false), (15, false), (2, false)] else
  bif i == 2527 then [(92, true), (61, false), (52, false), (5, true), (39, false), (2, false), (0, false)] else
  bif i == 2528 then [(148, true), (122, true), (61, false), (10, false), (20, false), (12, false), (15, false), (2, false)] else
  bif i == 2529 then [(100, false), (160, true), (94, true), (148, false), (61, false), (5, true), (10, false), (12, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2530 then [(18, true), (19, false), (120, true), (160, true), (10, false), (20, false), (12, false), (15, false)] else
  []

noncomputable def databaseRLRRRLLLR (i : Nat) : Clause :=
  bif i == 2531 then [(14, false), (68, true), (9, false), (98, true), (71, false), (111, true), (19, false), (160, true), (50, true), (148, false), (5, true), (10, false), (20, false), (12, false), (15, false), (2, false)] else
  bif i == 2532 then [(9, false), (98, true), (69, false), (111, true), (19, false), (160, true), (148, false), (5, true), (10, false), (20, false), (12, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2533 then [(14, false), (46, true), (18, false), (160, true), (148, false), (10, false), (20, false), (12, false), (2, false)] else
  bif i == 2534 then [(59, false), (160, true), (148, false), (61, false), (5, true), (10, false), (20, false), (12, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2535 then [(160, true), (148, false), (61, false), (5, true), (10, false), (20, false), (12, false), (15, false), (39, false), (2, false), (1, false)] else
  bif i == 2536 then [(7, true), (93, true), (61, false), (5, true), (10, false), (12, false), (39, false)] else
  bif i == 2537 then [(48, true), (9, false), (18, true), (2, false), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i.blt 2531 then databaseRLRRRLLLL i else databaseRLRRRLLLR i

noncomputable def databaseRLRRRLLRL (i : Nat) : Clause :=
  bif i == 2538 then [(81, true), (19, false), (7, false), (46, true), (49, true), (61, false), (5, true), (10, false), (12, false), (1, false)] else
  bif i == 2539 then [(18, true), (2, false), (1, false), (0, false)] else
  bif i == 2540 then [(48, true), (18, false), (60, true), (5, true), (12, false), (15, false), (2, false), (0, false)] else
  bif i == 2541 then [(2, false), (1, false), (0, false)] else
  bif i == 2542 then [(18, true), (148, true), (11, false), (160, true), (100, false), (10, true), (15, true), (67, false), (52, false)] else
  bif i == 2543 then [(40, true), (59, true), (7, false), (148, true), (121, true), (100, false), (10, true), (15, true), (12, true), (2, true), (0, false)] else
  bif i == 2544 then [(7, false), (47, false), (148, true), (160, true), (20, true), (10, true), (15, true), (12, true), (2, true), (0, false)] else
  []

noncomputable def databaseRLRRRLLRR (i : Nat) : Clause :=
  bif i == 2545 then [(53, false), (148, true), (11, false), (132, true), (20, true), (10, true), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2546 then [(7, false), (148, true), (160, true), (20, true), (10, true), (15, true), (12, true), (2, true), (0, false)] else
  bif i == 2547 then [(59, true), (35, true), (5, false), (148, true), (11, false), (160, true), (78, true), (100, false), (63, false), (15, true), (12, true), (1, false)] else
  bif i == 2548 then [(148, true), (11, false), (160, true), (20, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2549 then [(40, true), (23, false), (59, true), (18, false), (78, true), (100, false), (63, false), (12, true), (2, true)] else
  bif i == 2550 then [(59, true), (22, false), (17, false), (18, false), (19, false), (111, true), (94, true), (11, false), (149, true), (78, true), (100, false), (63, false), (69, false), (12, true), (2, true), (1, false)] else
  bif i == 2551 then [(11, false), (160, true), (20, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i.blt 2545 then databaseRLRRRLLRL i else databaseRLRRRLLRR i

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 2538 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRLL (i : Nat) : Clause :=
  bif i == 2552 then [(53, true), (59, true), (45, false), (148, true), (64, false), (99, true), (115, true), (100, false), (10, true), (15, true), (12, true), (52, false), (37, false), (1, false)] else
  bif i == 2553 then [(59, true), (45, false), (148, true), (64, false), (99, true), (115, true), (100, false), (10, true), (15, true), (12, true), (52, false), (37, false), (1, false)] else
  bif i == 2554 then [(148, true), (160, true), (20, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2555 then [(160, true), (20, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2556 then [(148, true), (40, true), (46, true), (48, true), (82, true), (100, false), (10, true), (15, true), (12, true), (2, true), (0, false)] else
  bif i == 2557 then [(18, true), (121, true), (8, false), (9, false), (11, false), (13, false), (14, false), (48, true), (20, true), (1, false)] else
  bif i == 2558 then [(7, false), (23, true), (148, false), (3, false), (16, false), (8, false), (9, false), (11, false), (13, false), (48, true), (20, true), (63, false), (71, false), (12, true), (52, false), (1, false)] else
  []

noncomputable def databaseRLRRRLRLR (i : Nat) : Clause :=
  bif i == 2559 then [(20, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2560 then [(148, true), (20, false), (61, false), (69, false), (12, true), (52, false)] else
  bif i == 2561 then [(100, false), (59, true), (160, true), (20, false), (10, true), (15, true), (12, true), (2, true)] else
  bif i == 2562 then [(53, true), (64, false), (59, true), (160, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2563 then [(64, false), (59, true), (160, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2564 then [(59, true), (160, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2565 then [(14, false), (53, true), (59, false), (160, true), (20, false), (10, true), (15, true), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i.blt 2559 then databaseRLRRRLRLL i else databaseRLRRRLRLR i

noncomputable def databaseRLRRRLRRL (i : Nat) : Clause :=
  bif i == 2566 then [(14, true), (73, true), (64, false), (20, false), (15, true), (67, false), (52, false)] else
  bif i == 2567 then [(160, true), (10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2568 then [(100, false), (3, false), (17, true), (16, false), (8, false), (13, false), (14, false), (104, true), (20, false), (161, true)] else
  bif i == 2569 then [(4, true), (59, true), (48, true)] else
  bif i == 2570 then [(10, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2571 then [(106, false), (148, true), (3, false), (121, true), (100, false), (10, false)] else
  bif i == 2572 then [(14, false), (22, false), (26, false), (28, false), (29, false), (34, false), (143, true), (160, true), (100, false), (10, false)] else
  []

noncomputable def databaseRLRRRLRRR (i : Nat) : Clause :=
  bif i == 2573 then [(120, true), (148, true), (3, false), (102, false), (10, false)] else
  bif i == 2574 then [(148, true), (3, false), (4, false), (53, true), (160, true), (59, true), (100, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2575 then [(53, true), (160, true), (59, true), (20, true), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2576 then [(14, false), (148, true), (160, true), (9, false), (20, true), (10, false)] else
  bif i == 2577 then [(103, false), (14, true), (148, true), (53, false), (8, false), (10, false), (15, true), (67, false), (52, false), (0, false)] else
  bif i == 2578 then [(63, false), (17, false), (19, false), (101, true), (14, true), (29, false), (53, false), (128, true), (102, false), (10, false), (15, true), (12, true)] else
  bif i == 2579 then [(82, true), (11, false), (17, false), (19, false), (72, false), (14, true), (148, true), (160, true), (100, false), (67, false)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i.blt 2573 then databaseRLRRRLRRL i else databaseRLRRRLRRR i

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 2566 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 2552 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLLL (i : Nat) : Clause :=
  bif i == 2580 then [(148, true), (53, false), (160, true), (59, true), (20, true), (10, false), (15, true), (12, true), (52, false), (0, false)] else
  bif i == 2581 then [(160, true), (59, true), (20, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2582 then [(63, false), (5, false), (35, true), (148, true), (78, true), (82, true), (59, true), (100, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2583 then [(99, false), (11, false), (6, false), (4, false), (14, false), (148, true), (82, true), (9, false), (20, true), (10, false), (15, true), (67, false), (123, true), (1, false)] else
  bif i == 2584 then [(72, false), (106, false), (99, true), (103, false), (63, true), (53, true), (14, false), (93, true), (47, false), (67, false), (52, false)] else
  bif i == 2585 then [(53, true), (14, false), (148, true), (59, true), (20, true), (15, true), (12, true), (1, false), (0, false)] else
  []

noncomputable def databaseRLRRRRLLR (i : Nat) : Clause :=
  bif i == 2586 then [(53, false), (148, true), (93, true), (8, false), (102, false), (10, false), (15, true), (67, false), (0, false)] else
  bif i == 2587 then [(148, true), (59, true), (20, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2588 then [(72, false), (63, true), (11, false), (103, false), (14, false), (6, false), (48, true), (53, true), (148, false), (93, true), (47, false), (8, false), (9, false), (20, true), (10, false), (67, false), (52, false), (1, false)] else
  bif i == 2589 then [(18, false), (13, false), (21, true), (103, false), (14, false), (3, false), (6, false), (8, false), (10, false), (162, true)] else
  bif i == 2590 then [(16, false), (11, false), (17, true), (14, false), (3, false), (6, false), (148, false), (82, true), (8, false), (20, true), (10, false), (71, false), (12, true), (162, true), (1, false)] else
  bif i == 2591 then [(11, false), (17, true), (14, false), (3, false), (6, false), (48, true), (53, true), (148, false), (93, true), (47, false), (8, false), (9, false), (20, true), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2592 then [(17, true), (14, false), (3, false), (5, false), (6, false), (48, true), (53, true), (148, false), (93, true), (47, false), (8, false), (9, false), (20, true), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  []

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i.blt 2586 then databaseRLRRRRLLL i else databaseRLRRRRLLR i

noncomputable def databaseRLRRRRLRL (i : Nat) : Clause :=
  bif i == 2593 then [(14, false), (3, false), (35, true), (48, true), (53, true), (148, false), (93, true), (59, true), (20, true), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2594 then [(53, true), (148, false), (93, true), (59, true), (20, true), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2595 then [(17, true), (16, false), (11, false), (13, false), (161, true), (148, false), (7, true), (54, true), (8, false), (20, true), (10, false), (2, true), (1, false)] else
  bif i == 2596 then [(103, false), (21, true), (17, false), (121, true), (161, true), (9, false), (1, false)] else
  bif i == 2597 then [(59, true), (20, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2598 then [(148, true), (16, false), (13, false), (11, false), (122, true), (100, false), (10, false)] else
  bif i == 2599 then [(17, true), (11, false), (46, true), (76, true), (161, true), (20, true), (10, false), (15, true), (12, true), (1, false)] else
  []

noncomputable def databaseRLRRRRLRR (i : Nat) : Clause :=
  bif i == 2600 then [(101, true), (132, true), (114, true), (17, false), (16, false), (13, false), (20, true), (10, false)] else
  bif i == 2601 then [(5, true), (13, false), (48, true), (10, false), (1, false)] else
  bif i == 2602 then [(93, true), (59, false), (20, true), (10, false), (15, true), (12, true), (39, false), (52, false), (1, false)] else
  bif i == 2603 then [(17, true), (148, true), (160, true), (63, false), (100, false), (10, false), (15, true), (12, true), (52, false)] else
  bif i == 2604 then [(14, false), (17, false), (148, true), (11, false), (48, true), (160, true), (161, true), (20, true), (10, false), (0, false)] else
  bif i == 2605 then [(103, false), (18, false), (72, false), (17, false), (28, false), (29, false), (33, false), (143, true), (121, true), (63, false), (12, true), (52, false)] else
  bif i == 2606 then [(13, false), (18, false), (14, true), (17, false), (148, true), (11, false), (63, false), (100, false), (10, false), (15, true), (67, false), (52, false)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i.blt 2600 then databaseRLRRRRLRL i else databaseRLRRRRLRR i

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 2593 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRLL (i : Nat) : Clause :=
  bif i == 2607 then [(148, true), (11, false), (48, true), (160, true), (59, false), (20, true), (10, false), (15, true), (12, true), (52, false), (0, false)] else
  bif i == 2608 then [(148, false), (160, true), (63, false), (20, true), (10, false), (15, true), (12, true), (52, false)] else
  bif i == 2609 then [(14, false), (53, true), (148, true), (160, true), (20, true), (10, false), (2, true), (0, false)] else
  bif i == 2610 then [(53, true), (160, true), (59, false), (20, true), (10, false), (15, true), (12, true), (2, true), (0, false)] else
  bif i == 2611 then [(14, false), (110, false), (26, false), (28, false), (29, false), (25, true), (34, false), (143, true), (160, true), (20, true), (10, false)] else
  bif i == 2612 then [(20, true), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2613 then [(148, true), (82, true), (93, true), (8, false), (20, false), (69, false), (12, true)] else
  []

noncomputable def databaseRLRRRRRLR (i : Nat) : Clause :=
  bif i == 2614 then [(72, false), (17, true), (100, false), (3, false), (6, false), (14, false), (148, false), (93, true), (8, false), (20, false), (10, false), (67, false), (52, false)] else
  bif i == 2615 then [(11, false), (100, false), (3, false), (6, false), (4, false), (14, false), (93, true), (8, false), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2616 then [(100, false), (3, false), (5, false), (6, false), (35, true), (4, false), (14, false), (93, true), (59, true), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2617 then [(72, false), (63, true), (17, true), (11, false), (108, false), (114, false), (100, true), (53, true), (14, false), (148, false), (93, true), (47, false), (67, false), (52, false)] else
  bif i == 2618 then [(13, false), (21, true), (16, false), (63, true), (116, true), (11, false), (108, false), (19, false), (53, true), (14, false), (122, true), (47, false), (10, false)] else
  bif i == 2619 then [(63, true), (17, true), (11, false), (108, false), (114, false), (100, true), (6, false), (53, true), (14, false), (148, false), (93, true), (47, false), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2620 then [(11, false), (108, false), (114, false), (100, true), (53, true), (14, false), (93, true), (59, true), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  []

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i.blt 2614 then databaseRLRRRRRLL i else databaseRLRRRRRLR i

noncomputable def databaseRLRRRRRRL (i : Nat) : Clause :=
  bif i == 2621 then [(53, true), (14, false), (93, true), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2622 then [(100, false), (16, false), (11, false), (13, false), (161, true), (14, false), (148, false), (7, true), (54, true), (8, false), (20, false), (2, true), (1, false)] else
  bif i == 2623 then [(103, false), (22, true), (19, false), (16, false), (11, false), (121, true), (161, true), (14, false), (49, true), (7, true), (9, false), (20, false), (1, false)] else
  bif i == 2624 then [(110, true), (18, false), (19, false), (133, true), (13, false), (14, false), (59, true)] else
  bif i == 2625 then [(14, false), (93, true), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2626 then [(93, true), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2627 then [(98, false), (4, false), (14, false), (160, true), (9, false), (20, false)] else
  []

noncomputable def databaseRLRRRRRRR (i : Nat) : Clause :=
  bif i == 2628 then [(53, true), (14, false), (160, true), (59, true), (20, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2629 then [(17, true), (14, false), (120, true), (160, true), (9, false)] else
  bif i == 2630 then [(100, false), (14, false), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2631 then [(14, false), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2632 then [(100, false), (6, false), (11, false), (3, false), (14, true), (160, true), (8, false), (20, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2633 then [(17, true), (19, false), (6, false), (11, false), (3, false), (14, true), (120, true), (148, false), (8, false), (20, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2634 then [(11, false), (3, false), (48, true), (14, true), (160, true), (8, false), (9, false), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i.blt 2628 then databaseRLRRRRRRL i else databaseRLRRRRRRR i

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  bif i.blt 2621 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  bif i.blt 2607 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  bif i.blt 2580 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  bif i.blt 2525 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i.blt 2415 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 2196 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLLL (i : Nat) : Clause :=
  bif i == 2635 then [(53, true), (59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2636 then [(100, false), (45, false), (11, false), (53, false), (81, false), (160, true), (8, false), (9, false), (20, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2637 then [(17, true), (100, true), (11, false), (14, true), (160, true), (20, false), (12, true), (52, false)] else
  bif i == 2638 then [(18, false), (3, false), (13, false), (17, false), (100, true), (160, true), (8, false), (9, false), (20, false), (1, false)] else
  bif i == 2639 then [(102, false), (17, false), (19, false), (53, false), (14, true), (160, true), (20, false), (10, false), (15, true), (12, true)] else
  bif i == 2640 then [(59, true), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLLLLR (i : Nat) : Clause :=
  bif i == 2641 then [(93, true), (8, false), (53, true), (100, false), (11, false), (14, false), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2642 then [(8, false), (53, true), (100, false), (11, false), (14, false), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2643 then [(82, true), (8, true), (46, true), (48, true), (100, false), (11, false), (161, true), (63, false), (10, false), (15, true), (12, true), (1, false)] else
  bif i == 2644 then [(53, true), (100, false), (11, false), (14, false), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2645 then [(100, false), (11, false), (14, false), (20, false), (10, false), (15, true), (12, true), (2, true), (1, false)] else
  bif i == 2646 then [(8, false), (18, false), (107, false), (102, false), (93, true), (63, false), (20, false), (69, false), (12, true), (52, false)] else
  bif i == 2647 then [(24, true), (107, false), (102, false), (161, true), (20, false)] else
  []

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  bif i.blt 2641 then databaseRRLLLLLLL i else databaseRRLLLLLLR i

noncomputable def databaseRRLLLLLRL (i : Nat) : Clause :=
  bif i == 2648 then [(93, true), (48, true), (19, false), (11, false), (14, false), (63, false), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2649 then [(17, true), (120, true), (160, true), (19, false), (14, false)] else
  bif i == 2650 then [(13, false), (9, false), (17, false), (48, true), (10, false), (1, false)] else
  bif i == 2651 then [(102, false), (82, false), (9, false), (160, true), (19, false), (14, false), (20, false), (39, false), (0, false)] else
  bif i == 2652 then [(9, false), (23, true), (160, true), (48, true), (100, true), (14, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2653 then [(102, false), (13, false), (131, false), (110, false), (17, false), (160, true), (19, false), (20, false)] else
  bif i == 2654 then [(13, false), (64, false), (160, true), (48, true), (100, true), (11, false), (14, false), (20, false), (10, false), (15, true), (12, true), (1, false)] else
  []

noncomputable def databaseRRLLLLLRR (i : Nat) : Clause :=
  bif i == 2655 then [(48, true), (11, false), (14, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2656 then [(102, true), (9, false), (107, true), (23, true), (17, false), (160, true), (100, true), (1, false)] else
  bif i == 2657 then [(9, false), (11, false), (14, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2658 then [(11, false), (14, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2659 then [(102, false), (17, false), (120, true), (64, false), (20, false), (10, false), (15, true), (12, true), (52, false)] else
  bif i == 2660 then [(14, false), (15, true), (12, true), (1, false), (0, false)] else
  bif i == 2661 then [(17, true), (14, true), (59, false), (20, false), (10, false), (15, true), (12, true), (52, false)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i.blt 2655 then databaseRRLLLLLRL i else databaseRRLLLLLRR i

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 2648 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRLL (i : Nat) : Clause :=
  bif i == 2662 then [(100, false), (17, false), (48, true), (14, true), (63, false), (20, false), (10, false), (15, true), (12, true), (52, false), (1, false)] else
  bif i == 2663 then [(102, false), (19, false), (17, false), (14, true), (63, false), (20, false), (10, false), (15, true), (12, true), (52, false)] else
  bif i == 2664 then [(13, false), (18, false), (3, false), (60, true), (100, true), (17, false), (48, true), (14, true), (63, false), (20, false), (10, false), (15, true), (67, false), (52, false), (1, false)] else
  bif i == 2665 then [(15, true), (12, true), (1, false), (0, false)] else
  bif i == 2666 then [(148, true), (11, false), (103, false), (100, false), (15, false), (67, false), (52, false)] else
  bif i == 2667 then [(11, false), (98, false), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLLRLR (i : Nat) : Clause :=
  bif i == 2668 then [(148, true), (82, true), (61, false), (98, false), (14, false), (10, false), (20, true), (15, false), (12, true), (52, false), (1, false)] else
  bif i == 2669 then [(18, false), (6, false), (108, false), (40, true), (59, true), (115, true), (63, false), (78, true), (14, false), (10, false), (100, false), (12, true), (2, true)] else
  bif i == 2670 then [(53, true), (59, true), (19, false), (122, true), (54, true), (63, false), (17, true), (14, false), (10, false), (100, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2671 then [(59, true), (19, false), (148, false), (93, true), (63, false), (17, true), (14, false), (10, false), (100, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2672 then [(19, false), (148, false), (93, true), (61, false), (17, true), (14, false), (10, false), (100, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2673 then [(93, true), (17, true), (14, false), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2674 then [(17, true), (14, false), (10, false), (20, true), (12, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i.blt 2668 then databaseRRLLLLRLL i else databaseRRLLLLRLR i

noncomputable def databaseRRLLLLRRL (i : Nat) : Clause :=
  bif i == 2675 then [(11, false), (148, true), (14, false), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2676 then [(148, true), (17, false), (14, false), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2677 then [(11, false), (17, false), (14, false), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2678 then [(59, true), (53, true), (63, false), (78, true), (17, false), (10, false), (100, false), (12, true), (37, false), (1, false)] else
  bif i == 2679 then [(75, true), (17, false), (14, false), (15, false), (12, true)] else
  bif i == 2680 then [(93, true), (75, false), (61, false), (78, true), (17, false), (10, false), (100, false), (12, true), (52, false), (37, false), (1, false)] else
  bif i == 2681 then [(14, false), (10, false), (20, true), (12, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLLLRRR (i : Nat) : Clause :=
  bif i == 2682 then [(148, true), (161, true), (61, false), (98, false), (14, true), (10, false), (20, true), (15, false), (52, false), (1, false)] else
  bif i == 2683 then [(98, false), (14, true), (10, false), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2684 then [(11, false), (98, true), (14, true), (20, true), (15, false), (52, false)] else
  bif i == 2685 then [(10, false), (20, true), (12, true), (1, false), (0, false)] else
  bif i == 2686 then [(11, false), (103, false), (10, true), (20, true), (15, false), (12, true), (2, true)] else
  bif i == 2687 then [(93, true), (62, false), (17, true), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2688 then [(17, true), (10, true), (20, true), (15, false), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i.blt 2682 then databaseRRLLLLRRL i else databaseRRLLLLRRR i

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 2675 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 2662 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLLL (i : Nat) : Clause :=
  bif i == 2689 then [(11, false), (161, true), (17, false), (63, false), (20, true), (15, false), (12, true), (52, false)] else
  bif i == 2690 then [(160, true), (20, true), (15, false), (1, false), (10, true), (52, false), (12, true)] else
  bif i == 2691 then [(11, false), (17, false), (10, true), (20, true), (15, false), (12, true), (2, true)] else
  bif i == 2692 then [(20, true), (12, true), (1, false), (0, false)] else
  bif i == 2693 then [(59, true), (54, true), (11, false), (43, false), (10, false), (15, false), (2, true)] else
  bif i == 2694 then [(13, false), (63, false), (93, true), (11, false), (5, true), (10, false), (67, false), (39, false), (1, false)] else
  []

noncomputable def databaseRRLLLRLLR (i : Nat) : Clause :=
  bif i == 2695 then [(11, false), (103, false), (100, false), (5, true), (10, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2696 then [(148, true), (61, false), (100, false), (17, true), (10, false), (20, false), (15, false), (12, true), (52, false)] else
  bif i == 2697 then [(13, false), (14, false), (8, false), (93, true), (148, false), (63, false), (100, false), (17, true), (5, true), (10, false), (20, false), (67, false), (2, true), (1, false)] else
  bif i == 2698 then [(68, false), (59, true), (93, true), (63, false), (100, false), (78, true), (47, false), (37, false)] else
  bif i == 2699 then [(59, true), (93, true), (148, false), (63, false), (100, false), (17, true), (5, true), (10, false), (20, false), (12, true), (2, true), (1, false)] else
  bif i == 2700 then [(93, true), (148, false), (61, false), (100, false), (17, true), (5, true), (10, false), (20, false), (12, true), (2, true), (1, false)] else
  bif i == 2701 then [(100, false), (17, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i.blt 2695 then databaseRRLLLRLLL i else databaseRRLLLRLLR i

noncomputable def databaseRRLLLRLRL (i : Nat) : Clause :=
  bif i == 2702 then [(93, true), (11, false), (19, false), (5, true), (10, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2703 then [(11, false), (17, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2704 then [(148, true), (61, false), (102, false), (10, false), (20, false), (15, false), (12, true), (52, false)] else
  bif i == 2705 then [(13, false), (59, true), (93, true), (148, false), (63, false), (100, true), (17, true), (5, true), (10, false), (20, false), (15, false), (67, false), (2, true), (1, false)] else
  bif i == 2706 then [(59, true), (93, true), (17, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2707 then [(93, true), (17, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2708 then [(17, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLRLRR (i : Nat) : Clause :=
  bif i == 2709 then [(93, true), (11, false), (5, true), (10, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2710 then [(75, true), (17, false), (15, false), (12, true)] else
  bif i == 2711 then [(11, false), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2712 then [(93, true), (61, false), (75, false), (43, false), (10, false), (2, true)] else
  bif i == 2713 then [(59, true), (23, false), (54, true), (94, true), (71, false), (18, false), (100, false), (78, true), (63, false), (17, false), (5, true), (10, false), (12, true), (2, true), (1, false)] else
  bif i == 2714 then [(100, false), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2715 then [(102, false), (21, true), (9, false), (120, true), (160, true), (17, false), (1, false)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i.blt 2709 then databaseRRLLLRLRL i else databaseRRLLLRLRR i

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 2702 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRLL (i : Nat) : Clause :=
  bif i == 2716 then [(13, false), (59, true), (100, true), (55, true), (160, true), (63, false), (17, false), (5, true), (10, false), (20, false), (15, false), (67, false), (2, true), (1, false)] else
  bif i == 2717 then [(102, false), (59, true), (19, false), (160, true), (17, false), (10, false), (20, false), (15, false), (1, false)] else
  bif i == 2718 then [(45, true), (59, true), (10, false)] else
  bif i == 2719 then [(59, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2720 then [(94, true), (5, true), (10, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2721 then [(10, false), (12, true), (1, false), (0, false)] else
  bif i == 2722 then [(11, false), (13, false), (47, false), (9, false), (93, true), (63, false), (15, false), (67, false), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLRRLR (i : Nat) : Clause :=
  bif i == 2723 then [(59, true), (103, false), (100, false), (5, false), (93, true), (78, true), (10, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2724 then [(100, false), (5, false), (93, true), (17, true), (10, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2725 then [(11, false), (59, true), (93, true), (63, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2726 then [(148, true), (6, false), (13, false), (20, false)] else
  bif i == 2727 then [(59, true), (5, false), (93, true), (17, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2728 then [(5, false), (93, true), (17, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2729 then [(59, true), (93, true), (17, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  []

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i.blt 2723 then databaseRRLLLRRLL i else databaseRRLLLRRLR i

noncomputable def databaseRRLLLRRRL (i : Nat) : Clause :=
  bif i == 2730 then [(93, true), (17, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2731 then [(17, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2732 then [(93, true), (75, false), (10, true), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2733 then [(11, false), (160, true), (161, true), (17, false), (61, false), (20, false), (15, false), (12, true), (1, false)] else
  bif i == 2734 then [(100, false), (5, false), (9, false), (64, false), (103, true), (148, false), (12, true), (52, false), (1, false)] else
  bif i == 2735 then [(5, false), (59, true), (62, false), (160, true), (61, false), (20, false), (15, false), (12, true), (39, false), (52, false), (1, false)] else
  bif i == 2736 then [(100, false), (47, false), (82, false), (160, true), (10, true), (20, false), (15, false), (12, true), (2, true)] else
  []

noncomputable def databaseRRLLLRRRR (i : Nat) : Clause :=
  bif i == 2737 then [(53, true), (100, true), (43, false), (59, true), (64, false), (160, true), (17, false), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2738 then [(59, true), (10, true), (20, false), (15, false), (12, true), (2, true), (1, false)] else
  bif i == 2739 then [(12, true), (1, false), (0, false)] else
  bif i == 2740 then [(75, false), (59, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2741 then [(59, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2742 then [(148, true), (5, false), (105, true), (17, true), (20, true), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false)] else
  bif i == 2743 then [(104, true), (75, false), (17, true), (20, true), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i.blt 2737 then databaseRRLLLRRRL i else databaseRRLLLRRRR i

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 2730 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 2716 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 2689 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLLL (i : Nat) : Clause :=
  bif i == 2744 then [(75, false), (17, true), (20, true), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false)] else
  bif i == 2745 then [(17, true), (20, true), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false), (1, false)] else
  bif i == 2746 then [(5, false), (148, true), (11, false), (161, true), (17, false), (20, true), (12, false)] else
  bif i == 2747 then [(148, true), (11, false), (48, true), (161, true), (17, false), (20, true), (82, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2748 then [(14, false), (5, false), (121, true), (11, false), (46, true), (161, true), (60, true), (53, true), (17, false), (100, false), (59, false), (82, true), (77, true), (15, true), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2749 then [(5, false), (75, false), (20, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRLLLR (i : Nat) : Clause :=
  bif i == 2750 then [(75, false), (20, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2751 then [(20, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2752 then [(148, true), (5, false), (122, true), (98, false), (20, false), (12, false)] else
  bif i == 2753 then [(100, false), (148, false), (75, false), (17, true), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false), (1, false)] else
  bif i == 2754 then [(14, false), (19, false), (121, true), (161, true), (60, true), (17, true), (20, false), (59, false), (82, true), (77, true), (15, true), (10, false), (12, false)] else
  bif i == 2755 then [(148, false), (75, false), (17, true), (20, false), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false), (1, false)] else
  bif i == 2756 then [(75, false), (17, true), (20, false), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false), (1, false)] else
  []

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i.blt 2750 then databaseRRLLRLLLL i else databaseRRLLRLLLR i

noncomputable def databaseRRLLRLLRL (i : Nat) : Clause :=
  bif i == 2757 then [(17, true), (20, false), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false), (1, false)] else
  bif i == 2758 then [(5, false), (122, true), (11, false), (148, true), (20, false), (93, true), (15, true), (10, false), (12, false), (52, false)] else
  bif i == 2759 then [(75, false), (148, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2760 then [(148, true), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2761 then [(100, false), (5, false), (75, false), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2762 then [(72, false), (19, false), (75, false), (59, false), (93, true), (15, true), (10, false), (12, false), (52, false), (37, false)] else
  bif i == 2763 then [(5, false), (75, false), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRLLRR (i : Nat) : Clause :=
  bif i == 2764 then [(75, false), (93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2765 then [(93, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2766 then [(98, false), (54, true), (59, true), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2767 then [(13, true), (68, true), (72, false), (59, true), (100, false), (12, false), (37, false)] else
  bif i == 2768 then [(54, true), (59, true), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2769 then [(59, true), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2770 then [(17, true), (100, false), (15, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i.blt 2764 then databaseRRLLRLLRL i else databaseRRLLRLLRR i

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 2757 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRLL (i : Nat) : Clause :=
  bif i == 2771 then [(148, true), (13, false), (5, false), (20, true), (160, true), (12, false)] else
  bif i == 2772 then [(14, false), (46, true), (18, false), (22, false), (17, false), (128, true), (10, false), (12, false)] else
  bif i == 2773 then [(53, true), (70, false), (22, false), (120, true), (13, false), (5, false), (81, false), (17, false), (59, false), (128, true), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2774 then [(13, false), (72, false), (5, false), (81, false), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2775 then [(72, false), (5, false), (81, false), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2776 then [(5, false), (81, false), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2777 then [(13, false), (75, false), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRLRLR (i : Nat) : Clause :=
  bif i == 2778 then [(148, true), (13, true), (43, false), (59, false), (77, true), (83, true), (94, true), (20, true), (160, true), (15, true), (10, false), (39, false), (1, false)] else
  bif i == 2779 then [(75, false), (20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2780 then [(20, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2781 then [(59, true), (13, false), (5, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2782 then [(17, true), (59, false), (13, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2783 then [(14, false), (22, false), (128, true), (72, false), (18, false), (17, false), (59, false), (54, true), (77, true), (94, true), (10, false), (12, false)] else
  bif i == 2784 then [(73, false), (100, false), (17, false), (59, false), (13, false), (5, false), (83, true), (20, false), (160, true), (10, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i.blt 2778 then databaseRRLLRLRLL i else databaseRRLLRLRLR i

noncomputable def databaseRRLLRLRRL (i : Nat) : Clause :=
  bif i == 2785 then [(100, false), (17, false), (59, false), (13, false), (5, false), (54, true), (83, true), (20, false), (160, true), (15, true), (10, false), (12, false)] else
  bif i == 2786 then [(14, false), (9, true), (59, false), (13, false), (65, true), (75, false), (94, true), (10, false), (12, false), (39, false), (1, false)] else
  bif i == 2787 then [(6, false), (8, false), (53, true), (100, true), (5, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2788 then [(6, true), (46, true), (48, true), (13, false), (10, false), (1, false)] else
  bif i == 2789 then [(53, true), (13, false), (5, false), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2790 then [(13, false), (5, false), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2791 then [(100, false), (41, true), (59, true), (67, false), (20, false), (160, true), (15, true), (10, false), (12, false), (2, true)] else
  []

noncomputable def databaseRRLLRLRRR (i : Nat) : Clause :=
  bif i == 2792 then [(53, true), (100, true), (47, false), (8, false), (9, false), (5, false), (54, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2793 then [(59, true), (13, true), (5, false), (54, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2794 then [(100, false), (13, true), (5, false), (54, true), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2795 then [(72, false), (14, false), (100, true), (59, false), (13, true), (20, false), (160, true), (1, false), (0, false)] else
  bif i == 2796 then [(14, false), (100, true), (59, false), (13, true), (5, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2797 then [(5, false), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2798 then [(13, false), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i.blt 2792 then databaseRRLLRLRRL i else databaseRRLLRLRRR i

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 2785 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 2771 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLLL (i : Nat) : Clause :=
  bif i == 2799 then [(59, true), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2800 then [(100, false), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2801 then [(53, true), (75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2802 then [(75, false), (15, true), (10, false), (1, false), (0, false)] else
  bif i == 2803 then [(15, true), (10, false), (1, false), (0, false)] else
  bif i == 2804 then [(59, true), (6, false), (48, true), (10, false), (12, false)] else
  []

noncomputable def databaseRRLLRRLLR (i : Nat) : Clause :=
  bif i == 2805 then [(75, false), (82, true), (93, true), (13, false), (20, true), (15, false), (10, false), (12, false), (39, false), (1, false)] else
  bif i == 2806 then [(53, true), (59, true), (54, true), (13, false), (10, false), (12, false), (39, false), (1, false)] else
  bif i == 2807 then [(148, true), (98, false), (5, false), (122, true), (8, false), (20, true), (15, false), (12, false), (1, false)] else
  bif i == 2808 then [(5, false), (59, true), (54, true), (13, false), (20, true), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2809 then [(59, true), (93, true), (13, false), (20, true), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2810 then [(148, true), (6, false), (5, false), (65, true), (13, false), (20, true), (15, false), (12, false), (52, false), (1, false)] else
  bif i == 2811 then [(11, false), (148, false), (93, true), (13, false), (20, true), (15, false), (10, false), (12, false), (1, false)] else
  []

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i.blt 2805 then databaseRRLLRRLLL i else databaseRRLLRRLLR i

noncomputable def databaseRRLLRRLRL (i : Nat) : Clause :=
  bif i == 2812 then [(17, true), (121, true), (60, true), (6, false), (48, true), (13, false), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2813 then [(53, true), (5, false), (93, true), (13, false), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2814 then [(5, false), (93, true), (13, false), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2815 then [(93, true), (13, false), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2816 then [(13, false), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2817 then [(59, true), (93, true), (13, true), (100, false), (10, false), (12, false), (37, false)] else
  bif i == 2818 then [(148, true), (59, false), (82, true), (5, false), (67, false), (20, true), (15, false), (12, false), (52, false), (1, false)] else
  []

noncomputable def databaseRRLLRRLRR (i : Nat) : Clause :=
  bif i == 2819 then [(81, true), (14, false), (11, false), (46, true), (53, true), (20, true), (15, false), (12, false), (2, true), (1, false)] else
  bif i == 2820 then [(11, false), (53, true), (148, false), (93, true), (5, false), (67, false), (20, true), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2821 then [(61, false), (148, false), (59, false), (82, true), (67, false), (20, true), (15, false), (10, false), (12, false), (52, false), (1, false)] else
  bif i == 2822 then [(93, true), (5, false), (13, true), (20, true), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2823 then [(160, true), (67, false), (83, true), (20, true), (15, false), (12, false), (1, false)] else
  bif i == 2824 then [(53, true), (20, true), (10, false), (1, false), (0, false)] else
  bif i == 2825 then [(20, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i.blt 2819 then databaseRRLLRRLRL i else databaseRRLLRRLRR i

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 2812 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRLL (i : Nat) : Clause :=
  bif i == 2826 then [(93, true), (13, false), (10, false), (1, false), (0, false)] else
  bif i == 2827 then [(100, false), (9, false), (120, true), (160, true), (15, false), (12, false), (1, false)] else
  bif i == 2828 then [(59, true), (160, true), (13, false), (5, true), (20, false), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2829 then [(13, false), (10, false), (1, false), (0, false)] else
  bif i == 2830 then [(59, true), (93, true), (13, true), (5, true), (15, false), (10, false), (12, false), (2, true), (1, false)] else
  bif i == 2831 then [(53, true), (82, true), (10, false), (1, false), (0, false)] else
  bif i == 2832 then [(93, true), (10, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRRRLR (i : Nat) : Clause :=
  bif i == 2833 then [(59, true), (77, true), (160, true), (13, true), (5, true), (20, false), (15, false), (10, false), (12, false), (39, false), (1, false)] else
  bif i == 2834 then [(53, true), (10, false), (1, false), (0, false)] else
  bif i == 2835 then [(10, false), (1, false), (0, false)] else
  bif i == 2836 then [(53, true), (59, true), (5, false), (1, false), (0, false)] else
  bif i == 2837 then [(59, true), (13, false), (5, false), (93, true), (15, true), (1, false), (0, false)] else
  bif i == 2838 then [(9, false), (53, true), (11, false), (13, false), (5, false), (1, false), (0, false)] else
  bif i == 2839 then [(13, false), (5, false), (93, true), (15, true), (100, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i.blt 2833 then databaseRRLLRRRLL i else databaseRRLLRRRLR i

noncomputable def databaseRRLLRRRRL (i : Nat) : Clause :=
  bif i == 2840 then [(5, false), (93, true), (15, true), (100, false), (1, false), (0, false)] else
  bif i == 2841 then [(53, true), (9, false), (43, false), (1, false), (0, false)] else
  bif i == 2842 then [(59, true), (5, true), (93, true), (15, true), (1, false), (0, false)] else
  bif i == 2843 then [(93, true), (15, true), (100, false), (1, false), (0, false)] else
  bif i == 2844 then [(13, false), (9, false), (5, false), (160, true), (20, true), (12, false), (1, false)] else
  bif i == 2845 then [(59, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2846 then [(11, false), (8, false), (120, true), (53, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRRRRR (i : Nat) : Clause :=
  bif i == 2847 then [(8, false), (13, false), (53, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2848 then [(13, false), (53, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2849 then [(7, true), (53, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2850 then [(53, true), (5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2851 then [(5, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2852 then [(8, false), (13, false), (53, true), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2853 then [(13, false), (53, true), (15, true), (20, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i.blt 2847 then databaseRRLLRRRRL i else databaseRRLLRRRRR i

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  bif i.blt 2840 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  bif i.blt 2826 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  bif i.blt 2799 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  bif i.blt 2744 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLLL (i : Nat) : Clause :=
  bif i == 2854 then [(53, true), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2855 then [(148, true), (8, false), (13, false), (82, true), (5, true), (15, true), (100, false), (1, false), (0, false)] else
  bif i == 2856 then [(59, true), (13, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2857 then [(8, false), (13, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2858 then [(148, true), (64, false), (15, true), (20, true), (1, false), (0, false)] else
  bif i == 2859 then [(13, false), (15, true), (20, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLLLR (i : Nat) : Clause :=
  bif i == 2860 then [(15, true), (20, true), (1, false), (0, false)] else
  bif i == 2861 then [(5, false), (59, true), (93, true), (13, false), (20, true), (1, false), (0, false)] else
  bif i == 2862 then [(59, true), (93, true), (13, false), (20, true), (1, false), (0, false)] else
  bif i == 2863 then [(93, true), (13, false), (20, true), (1, false), (0, false)] else
  bif i == 2864 then [(160, true), (15, false), (66, true), (20, true), (10, true), (12, false), (1, false)] else
  bif i == 2865 then [(59, true), (67, false), (93, true), (15, false), (100, false), (10, true), (12, false), (2, true)] else
  bif i == 2866 then [(20, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  bif i.blt 2860 then databaseRRLRLLLLL i else databaseRRLRLLLLR i

noncomputable def databaseRRLRLLLRL (i : Nat) : Clause :=
  bif i == 2867 then [(59, true), (93, true), (0, false), (13, false), (15, true), (1, false)] else
  bif i == 2868 then [(5, false), (16, false), (14, false), (161, true), (53, true), (11, false), (60, true), (19, false), (13, false), (1, false), (0, false)] else
  bif i == 2869 then [(93, true), (13, false), (15, true), (1, false), (0, false)] else
  bif i == 2870 then [(53, true), (59, true), (1, false), (0, false)] else
  bif i == 2871 then [(100, false), (17, false), (8, false), (9, false), (160, true), (13, false), (20, false), (1, false)] else
  bif i == 2872 then [(16, false), (19, false), (8, false), (120, true), (20, false), (12, false)] else
  bif i == 2873 then [(59, true), (13, false), (15, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLLRR (i : Nat) : Clause :=
  bif i == 2874 then [(9, false), (53, true), (13, false), (15, true), (1, false), (0, false)] else
  bif i == 2875 then [(100, false), (8, false), (160, true), (13, false), (20, false)] else
  bif i == 2876 then [(8, false), (59, false), (83, true), (160, true), (13, false), (15, true), (20, false), (10, true), (12, false)] else
  bif i == 2877 then [(53, true), (13, false), (15, true), (1, false), (0, false)] else
  bif i == 2878 then [(13, false), (15, true), (1, false), (0, false)] else
  bif i == 2879 then [(93, true), (75, false), (1, false), (0, false)] else
  bif i == 2880 then [(59, true), (15, true), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i.blt 2874 then databaseRRLRLLLRL i else databaseRRLRLLLRR i

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 2867 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRLL (i : Nat) : Clause :=
  bif i == 2881 then [(15, true), (1, false), (0, false)] else
  bif i == 2882 then [(59, true), (13, false), (93, true), (1, false), (0, false)] else
  bif i == 2883 then [(13, false), (93, true), (1, false), (0, false)] else
  bif i == 2884 then [(59, true), (93, true), (1, false), (0, false)] else
  bif i == 2885 then [(93, true), (1, false), (0, false)] else
  bif i == 2886 then [(59, true), (13, false), (1, false), (0, false)] else
  bif i == 2887 then [(9, false), (17, false), (13, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLRLR (i : Nat) : Clause :=
  bif i == 2888 then [(6, false), (4, false), (18, false), (5, false), (8, false), (13, false), (1, false), (0, false)] else
  bif i == 2889 then [(6, true), (18, false), (111, true), (19, false), (8, false), (46, true), (53, true), (13, false), (2, true), (1, false)] else
  bif i == 2890 then [(18, false), (5, false), (8, false), (13, false), (1, false), (0, false)] else
  bif i == 2891 then [(18, true), (21, true), (14, false), (19, false), (160, true), (20, false), (12, false)] else
  bif i == 2892 then [(8, false), (13, false), (1, false), (0, false)] else
  bif i == 2893 then [(13, false), (1, false), (0, false)] else
  bif i == 2894 then [(59, false), (1, false), (0, false)] else
  []

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i.blt 2888 then databaseRRLRLLRLL i else databaseRRLRLLRLR i

noncomputable def databaseRRLRLLRRL (i : Nat) : Clause :=
  bif i == 2895 then [(1, false), (0, false)] else
  bif i == 2896 then [(59, true), (8, false), (53, true), (15, true), (67, false), (13, false), (82, true), (0, false)] else
  bif i == 2897 then [(8, false), (53, true), (15, true), (67, false), (13, false), (82, true), (0, false)] else
  bif i == 2898 then [(7, true), (46, true), (53, true), (35, false)] else
  bif i == 2899 then [(53, true), (15, true), (67, false), (13, false), (93, true), (0, false)] else
  bif i == 2900 then [(100, false), (15, true), (67, false), (13, false), (93, true), (0, false)] else
  bif i == 2901 then [(15, true), (67, false), (13, false), (93, true), (0, false)] else
  []

noncomputable def databaseRRLRLLRRR (i : Nat) : Clause :=
  bif i == 2902 then [(148, true), (24, true), (19, false), (116, true), (9, false), (15, false)] else
  bif i == 2903 then [(17, true), (121, true), (108, false), (3, false), (100, false), (8, false), (13, false)] else
  bif i == 2904 then [(19, false), (161, true), (14, false), (3, false), (4, false), (9, false), (100, false), (8, false), (15, false), (13, false)] else
  bif i == 2905 then [(148, true), (101, false), (122, true), (2, false), (9, false), (10, false), (15, false)] else
  bif i == 2906 then [(59, true), (20, true), (10, false), (8, false), (7, false), (53, true), (15, false), (67, false), (13, false), (82, true), (35, false)] else
  bif i == 2907 then [(19, false), (59, false), (20, true), (10, false), (8, false), (7, false), (38, true), (48, true), (15, false), (12, true), (13, false), (82, true), (0, false)] else
  bif i == 2908 then [(20, true), (10, false), (8, false), (7, false), (53, true), (15, false), (12, true), (13, false), (82, true), (0, false)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i.blt 2902 then databaseRRLRLLRRL i else databaseRRLRLLRRR i

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 2895 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 2881 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLLL (i : Nat) : Clause :=
  bif i == 2909 then [(5, true), (8, false), (53, true), (0, false)] else
  bif i == 2910 then [(59, true), (20, true), (8, false), (53, true), (12, true), (13, false), (93, true), (0, false)] else
  bif i == 2911 then [(20, true), (8, false), (53, true), (12, true), (13, false), (93, true), (0, false)] else
  bif i == 2912 then [(59, true), (8, false), (53, true), (12, true), (13, false), (93, true), (0, false)] else
  bif i == 2913 then [(8, false), (53, true), (12, true), (13, false), (93, true), (0, false)] else
  bif i == 2914 then [(11, false), (10, false), (20, true), (8, true), (7, false), (15, false), (12, true), (13, false), (82, true)] else
  []

noncomputable def databaseRRLRLRLLR (i : Nat) : Clause :=
  bif i == 2915 then [(10, false), (20, true), (8, true), (7, false), (15, false), (12, true), (13, false), (82, true), (52, false)] else
  bif i == 2916 then [(10, true), (62, true), (8, true), (7, false), (15, false), (12, true), (93, true)] else
  bif i == 2917 then [(53, true), (12, true), (13, false), (93, true), (0, false)] else
  bif i == 2918 then [(11, false), (9, false), (20, true), (76, true), (161, true), (15, false), (12, true)] else
  bif i == 2919 then [(148, true), (19, false), (14, false), (9, false), (116, true), (15, false)] else
  bif i == 2920 then [(19, false), (16, false), (14, false), (17, true), (59, true), (10, false), (100, false), (161, true), (15, false), (13, false)] else
  bif i == 2921 then [(59, true), (10, false), (20, true), (8, false), (161, true), (81, true), (15, false), (12, true), (13, false), (54, true), (35, false)] else
  []

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i.blt 2915 then databaseRRLRLRLLL i else databaseRRLRLRLLR i

noncomputable def databaseRRLRLRLRL (i : Nat) : Clause :=
  bif i == 2922 then [(59, false), (20, true), (161, true), (81, true), (15, false), (12, true), (52, false)] else
  bif i == 2923 then [(20, true), (8, false), (161, true), (81, true), (15, false), (12, true), (13, false), (54, true), (35, false)] else
  bif i == 2924 then [(10, false), (59, true), (20, false), (8, false), (81, true), (15, false), (67, false), (13, false), (54, true), (0, false)] else
  bif i == 2925 then [(59, true), (20, false), (8, false), (81, true), (15, false), (67, false), (13, false), (54, true), (0, false)] else
  bif i == 2926 then [(9, false), (38, true), (14, false), (10, false), (11, false), (8, false), (15, false), (49, true), (54, true)] else
  bif i == 2927 then [(7, true), (5, true), (10, false), (8, false), (54, true), (35, false)] else
  bif i == 2928 then [(8, false), (161, true), (81, true), (15, false), (12, true), (13, false), (54, true), (0, false)] else
  []

noncomputable def databaseRRLRLRLRR (i : Nat) : Clause :=
  bif i == 2929 then [(12, true), (13, false), (93, true), (0, false)] else
  bif i == 2930 then [(53, true), (10, false), (20, true), (59, true), (15, true), (73, true), (12, false), (13, false), (54, true), (0, false)] else
  bif i == 2931 then [(10, false), (20, true), (59, true), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2932 then [(53, true), (10, true), (59, true), (15, true), (12, false), (93, true), (0, false)] else
  bif i == 2933 then [(10, true), (59, true), (15, true), (12, false), (93, true), (0, false)] else
  bif i == 2934 then [(100, false), (108, false), (19, false), (161, true), (148, false), (2, false), (3, false), (7, false), (20, false), (8, false), (12, false), (13, false)] else
  bif i == 2935 then [(17, true), (100, true), (108, false), (114, false), (121, true), (3, false), (8, false), (13, false)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i.blt 2929 then databaseRRLRLRLRL i else databaseRRLRLRLRR i

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 2922 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRLL (i : Nat) : Clause :=
  bif i == 2936 then [(19, false), (161, true), (148, false), (14, false), (2, false), (3, false), (7, false), (4, false), (5, false), (20, false), (8, false), (9, false), (12, false), (13, false)] else
  bif i == 2937 then [(53, true), (59, true), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2938 then [(59, true), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2939 then [(9, false), (7, false), (5, false), (48, true), (10, false), (8, false), (59, false), (15, true), (12, false), (82, true), (0, false)] else
  bif i == 2940 then [(75, false), (20, true), (7, false), (53, true), (10, false), (8, false), (59, false), (15, true), (12, false), (13, false), (82, true), (0, false)] else
  bif i == 2941 then [(72, true), (10, false), (8, false), (15, true), (12, false)] else
  bif i == 2942 then [(53, true), (10, false), (8, false), (15, true), (13, false), (93, true), (0, false)] else
  []

noncomputable def databaseRRLRLRRLR (i : Nat) : Clause :=
  bif i == 2943 then [(10, false), (8, false), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2944 then [(8, false), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2945 then [(64, true), (10, false), (8, true), (59, false), (12, false), (13, false)] else
  bif i == 2946 then [(53, true), (9, false), (16, false), (10, false), (12, false), (13, false), (54, true), (0, false)] else
  bif i == 2947 then [(10, false), (15, true), (13, false), (93, true), (0, false)] else
  bif i == 2948 then [(15, true), (13, false), (93, true), (0, false)] else
  bif i == 2949 then [(161, true), (2, false), (3, false), (9, false), (20, true), (7, false), (5, false), (10, false), (8, false), (15, false), (12, false), (13, false)] else
  []

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i.blt 2943 then databaseRRLRLRRLL i else databaseRRLRLRRLR i

noncomputable def databaseRRLRLRRRL (i : Nat) : Clause :=
  bif i == 2950 then [(148, true), (14, false), (2, false), (7, false), (5, false), (10, false), (15, false), (12, false), (0, false)] else
  bif i == 2951 then [(18, false), (108, false), (122, true), (2, false), (3, false), (9, false), (100, false), (7, false), (8, false), (15, false), (12, false), (13, false)] else
  bif i == 2952 then [(19, false), (122, true), (14, false), (2, false), (3, false), (4, false), (9, false), (100, false), (7, false), (8, false), (15, false), (12, false), (13, false), (0, false)] else
  bif i == 2953 then [(18, false), (101, false), (122, true), (2, false), (3, false), (9, false), (7, false), (8, false), (15, false), (12, false), (13, false)] else
  bif i == 2954 then [(59, true), (53, true), (10, false), (8, false), (15, false), (12, false), (13, false), (54, true), (0, false)] else
  bif i == 2955 then [(37, true), (59, false), (20, true), (7, false), (5, false), (10, false), (8, false), (15, false), (12, false), (13, false), (52, false)] else
  bif i == 2956 then [(47, true), (10, false), (8, false), (12, false)] else
  []

noncomputable def databaseRRLRLRRRR (i : Nat) : Clause :=
  bif i == 2957 then [(53, true), (10, false), (8, false), (15, false), (12, false), (13, false), (54, true), (0, false)] else
  bif i == 2958 then [(101, false), (37, true), (9, false), (161, true), (10, false), (8, false), (15, false), (12, false), (13, false)] else
  bif i == 2959 then [(4, false), (19, false), (100, false), (3, false), (9, false), (72, true), (161, true), (8, false), (15, false), (12, false), (13, false), (0, false)] else
  bif i == 2960 then [(20, true), (37, true), (59, true), (72, true), (161, true), (10, false), (8, false), (15, false), (12, false), (13, false), (49, true), (0, false)] else
  bif i == 2961 then [(19, false), (7, false), (20, false), (2, false), (3, false), (44, true), (9, false), (72, true), (161, true), (10, false), (8, false), (15, false), (12, false), (13, false), (0, false)] else
  bif i == 2962 then [(37, true), (59, true), (10, false), (8, false), (13, false), (93, true), (0, false)] else
  bif i == 2963 then [(3, false), (20, true), (4, false), (9, false), (72, true), (161, true), (8, false), (15, false), (12, false), (13, false), (0, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i.blt 2957 then databaseRRLRLRRRL i else databaseRRLRLRRRR i

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 2950 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 2936 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 2909 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLLL (i : Nat) : Clause :=
  bif i == 2964 then [(59, true), (10, false), (8, false), (13, false), (93, true), (0, false)] else
  bif i == 2965 then [(20, true), (16, false), (14, true), (11, false), (161, true), (10, false), (15, false), (13, false), (52, false)] else
  bif i == 2966 then [(10, false), (8, false), (13, false), (93, true), (0, false)] else
  bif i == 2967 then [(59, true), (7, false), (53, true), (10, true), (8, false), (15, false), (12, false), (13, false), (82, true), (0, false)] else
  bif i == 2968 then [(53, true), (8, false), (13, false), (93, true), (0, false)] else
  bif i == 2969 then [(8, false), (13, false), (93, true), (0, false)] else
  []

noncomputable def databaseRRLRRLLLR (i : Nat) : Clause :=
  bif i == 2970 then [(37, true), (20, true), (10, false), (13, false), (93, true), (0, false)] else
  bif i == 2971 then [(20, true), (10, false), (13, false), (93, true), (0, false)] else
  bif i == 2972 then [(10, false), (13, false), (93, true), (0, false)] else
  bif i == 2973 then [(13, false), (93, true), (0, false)] else
  bif i == 2974 then [(76, false), (93, true), (35, false)] else
  bif i == 2975 then [(2, false), (100, false), (7, false), (161, true), (18, true), (12, false), (14, false), (10, false), (0, false)] else
  bif i == 2976 then [(2, true), (11, false), (7, false), (9, false), (53, true), (35, false)] else
  []

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i.blt 2970 then databaseRRLRRLLLL i else databaseRRLRRLLLR i

noncomputable def databaseRRLRRLLRL (i : Nat) : Clause :=
  bif i == 2977 then [(15, true), (10, false), (93, true), (0, false)] else
  bif i == 2978 then [(106, true), (132, true), (3, false), (4, false), (9, false), (16, false), (15, false), (10, false)] else
  bif i == 2979 then [(19, false), (106, false), (161, true), (4, false), (9, false), (116, true), (103, false), (14, false), (15, false)] else
  bif i == 2980 then [(59, true), (20, true), (16, false), (98, false), (14, false), (75, false), (7, false), (53, true), (15, false), (10, false), (35, false)] else
  bif i == 2981 then [(8, false), (16, false), (98, false), (14, false), (64, true), (75, false), (7, false), (53, true), (15, false), (10, false), (0, false)] else
  bif i == 2982 then [(12, true), (53, true), (10, false), (93, true), (0, false)] else
  bif i == 2983 then [(59, true), (53, true), (10, false), (93, true), (0, false)] else
  []

noncomputable def databaseRRLRRLLRR (i : Nat) : Clause :=
  bif i == 2984 then [(8, false), (53, true), (10, false), (93, true), (0, false)] else
  bif i == 2985 then [(69, false), (47, true), (100, false), (53, true), (10, false), (93, true), (0, false)] else
  bif i == 2986 then [(14, false), (103, false), (2, false), (4, false), (5, false), (6, false), (20, true), (8, true), (59, false), (12, false), (7, false), (15, false), (10, false), (0, false)] else
  bif i == 2987 then [(47, true), (20, true), (53, true), (10, false), (93, true), (0, false)] else
  bif i == 2988 then [(20, true), (53, true), (10, false), (93, true), (0, false)] else
  bif i == 2989 then [(53, true), (10, false), (93, true), (0, false)] else
  bif i == 2990 then [(12, true), (10, false), (93, true), (0, false)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2984 then databaseRRLRRLLRL i else databaseRRLRRLLRR i

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 2977 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRLL (i : Nat) : Clause :=
  bif i == 2991 then [(10, false), (93, true), (0, false)] else
  bif i == 2992 then [(15, true), (93, true), (0, false)] else
  bif i == 2993 then [(68, false), (93, true), (0, false)] else
  bif i == 2994 then [(53, true), (59, true), (93, true), (0, false)] else
  bif i == 2995 then [(59, true), (93, true), (0, false)] else
  bif i == 2996 then [(93, true), (0, false)] else
  bif i == 2997 then [(20, true), (63, false), (2, false), (3, false), (12, true), (15, true), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRLRLR (i : Nat) : Clause :=
  bif i == 2998 then [(14, false), (82, false), (19, false), (148, false), (20, false), (63, false), (3, false), (4, false), (59, true), (12, true), (15, true), (0, false)] else
  bif i == 2999 then [(53, true), (59, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3000 then [(20, true), (59, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3001 then [(100, false), (63, false), (20, false), (53, false), (8, false), (12, true), (71, false), (160, true)] else
  bif i == 3002 then [(14, false), (7, true), (59, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3003 then [(100, false), (72, false), (20, false), (53, false), (8, false), (12, true), (160, true)] else
  bif i == 3004 then [(14, true), (59, true), (12, true), (15, true), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2998 then databaseRRLRRLRLL i else databaseRRLRRLRLR i

noncomputable def databaseRRLRRLRRL (i : Nat) : Clause :=
  bif i == 3005 then [(59, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3006 then [(20, true), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3007 then [(100, false), (8, false), (14, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3008 then [(8, false), (14, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3009 then [(100, false), (14, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3010 then [(13, false), (11, false), (100, true), (14, false), (20, false), (7, false), (48, true), (10, false), (160, true)] else
  bif i == 3011 then [(2, true), (23, true), (19, false), (14, false), (20, false), (53, true), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRLRRR (i : Nat) : Clause :=
  bif i == 3012 then [(3, false), (2, false), (68, false), (11, false), (19, false), (8, true), (14, false), (84, true), (20, false), (7, false), (48, true), (15, true), (10, false), (160, true)] else
  bif i == 3013 then [(11, false), (14, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3014 then [(14, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3015 then [(100, false), (53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3016 then [(53, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3017 then [(20, true), (12, true), (15, true), (10, false), (0, false)] else
  bif i == 3018 then [(100, false), (20, false), (53, false), (63, false), (67, false), (15, true), (160, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i.blt 3012 then databaseRRLRRLRRL i else databaseRRLRRLRRR i

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 3005 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 2991 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLLL (i : Nat) : Clause :=
  bif i == 3019 then [(102, false), (23, true), (17, false), (19, false), (20, false), (53, false), (63, false), (12, true), (71, false), (160, true)] else
  bif i == 3020 then [(23, true), (20, false), (53, false), (63, false), (12, true), (15, true), (160, true)] else
  bif i == 3021 then [(12, true), (15, true), (10, false), (0, false)] else
  bif i == 3022 then [(37, true), (100, false), (7, false), (12, false), (10, false), (160, true)] else
  bif i == 3023 then [(20, true), (53, true), (12, false), (10, false), (0, false)] else
  bif i == 3024 then [(100, false), (53, true), (12, false), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRRLLR (i : Nat) : Clause :=
  bif i == 3025 then [(2, true), (53, true), (35, false)] else
  bif i == 3026 then [(53, true), (15, true), (10, false), (0, false)] else
  bif i == 3027 then [(148, true), (14, false), (20, true), (10, false), (160, true)] else
  bif i == 3028 then [(14, false), (77, true), (82, true), (20, true), (12, false), (15, true), (10, false), (160, true)] else
  bif i == 3029 then [(148, true), (49, true), (64, true), (16, false), (13, false), (20, true), (12, false), (10, false), (0, false)] else
  bif i == 3030 then [(20, true), (15, true), (10, false), (0, false)] else
  bif i == 3031 then [(100, false), (14, false), (20, false), (53, false), (12, false), (15, true), (10, false), (160, true)] else
  []

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i.blt 3025 then databaseRRLRRRLLL i else databaseRRLRRRLLR i

noncomputable def databaseRRLRRRLRL (i : Nat) : Clause :=
  bif i == 3032 then [(7, true), (59, true), (14, false), (15, true), (10, false), (0, false)] else
  bif i == 3033 then [(59, true), (14, false), (15, true), (10, false), (0, false)] else
  bif i == 3034 then [(14, false), (15, true), (10, false), (0, false)] else
  bif i == 3035 then [(8, true), (64, true), (13, false), (12, false), (10, false)] else
  bif i == 3036 then [(15, true), (10, false), (0, false)] else
  bif i == 3037 then [(14, false), (20, true), (10, false), (160, true)] else
  bif i == 3038 then [(148, true), (2, false), (100, false), (15, false), (10, false), (160, true)] else
  []

noncomputable def databaseRRLRRRLRR (i : Nat) : Clause :=
  bif i == 3039 then [(148, false), (14, true), (20, true), (12, true), (15, false), (0, false)] else
  bif i == 3040 then [(20, true), (12, true), (10, false), (0, false)] else
  bif i == 3041 then [(53, false), (100, false), (20, false), (12, true), (15, false), (10, false), (160, true)] else
  bif i == 3042 then [(100, false), (12, true), (10, false), (0, false)] else
  bif i == 3043 then [(16, true), (64, false), (14, true), (18, false), (100, true), (148, false), (20, false), (12, true), (15, false), (10, false), (52, false)] else
  bif i == 3044 then [(53, true), (12, true), (10, false), (0, false)] else
  bif i == 3045 then [(102, false), (59, true), (14, false), (12, true), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i.blt 3039 then databaseRRLRRRLRL i else databaseRRLRRRLRR i

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 3032 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRLL (i : Nat) : Clause :=
  bif i == 3046 then [(13, false), (18, false), (59, true), (17, false), (14, false), (19, false), (115, true), (15, false), (10, false), (160, true)] else
  bif i == 3047 then [(59, true), (14, false), (12, true), (10, false), (0, false)] else
  bif i == 3048 then [(159, true), (100, true), (148, false), (20, false), (15, false), (10, false)] else
  bif i == 3049 then [(14, false), (12, true), (10, false), (0, false)] else
  bif i == 3050 then [(12, true), (10, false), (0, false)] else
  bif i == 3051 then [(20, true), (10, false), (0, false)] else
  bif i == 3052 then [(14, false), (23, false), (22, false), (68, true), (132, true), (98, true), (94, true), (5, true), (12, false), (15, false), (10, false)] else
  []

noncomputable def databaseRRLRRRRLR (i : Nat) : Clause :=
  bif i == 3053 then [(108, true), (23, false), (149, true), (17, false), (114, true), (101, true), (20, false), (12, false), (15, false), (10, false)] else
  bif i == 3054 then [(100, false), (10, false), (0, false)] else
  bif i == 3055 then [(53, true), (14, false), (10, false), (0, false)] else
  bif i == 3056 then [(102, false), (17, false), (106, false), (19, false), (20, false), (12, false), (15, false), (10, false), (160, true)] else
  bif i == 3057 then [(59, true), (14, false), (10, false), (0, false)] else
  bif i == 3058 then [(14, false), (10, false), (0, false)] else
  bif i == 3059 then [(53, true), (10, false), (0, false)] else
  []

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i.blt 3053 then databaseRRLRRRRLL i else databaseRRLRRRRLR i

noncomputable def databaseRRLRRRRRL (i : Nat) : Clause :=
  bif i == 3060 then [(10, false), (0, false)] else
  bif i == 3061 then [(53, true), (7, true), (35, false)] else
  bif i == 3062 then [(14, false), (148, true), (15, true), (20, true), (12, true), (0, false)] else
  bif i == 3063 then [(53, true), (47, false), (8, false), (9, false), (148, true), (15, true), (100, false), (12, true), (0, false)] else
  bif i == 3064 then [(148, true), (15, true), (20, true), (12, true), (0, false)] else
  bif i == 3065 then [(24, true), (17, false), (19, false), (114, true)] else
  bif i == 3066 then [(59, true), (48, true), (14, false), (24, false), (19, false)] else
  []

noncomputable def databaseRRLRRRRRR (i : Nat) : Clause :=
  bif i == 3067 then [(53, true), (14, false), (24, false), (19, false), (83, true), (71, false), (12, true), (0, false)] else
  bif i == 3068 then [(14, false), (24, false), (22, false), (18, false), (19, false), (111, true), (94, true), (15, true), (130, true), (12, true), (0, false)] else
  bif i == 3069 then [(15, true), (20, true), (12, true), (0, false)] else
  bif i == 3070 then [(53, true), (14, false), (20, true), (12, true), (0, false)] else
  bif i == 3071 then [(148, true), (14, false), (20, true), (12, true), (0, false)] else
  bif i == 3072 then [(14, false), (20, true), (12, true), (0, false)] else
  bif i == 3073 then [(20, true), (12, true), (0, false)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i.blt 3067 then databaseRRLRRRRRL i else databaseRRLRRRRRR i

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  bif i.blt 3060 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  bif i.blt 3046 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  bif i.blt 3019 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  bif i.blt 2964 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i.blt 2854 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLLL (i : Nat) : Clause :=
  bif i == 3074 then [(100, false), (15, true), (14, false), (12, true), (0, false)] else
  bif i == 3075 then [(59, true), (53, true), (15, true), (14, false), (12, true), (0, false)] else
  bif i == 3076 then [(53, true), (15, true), (14, false), (12, true), (0, false)] else
  bif i == 3077 then [(15, true), (14, false), (12, true), (0, false)] else
  bif i == 3078 then [(100, false), (19, false), (53, true), (14, false), (12, true), (0, false)] else
  bif i == 3079 then [(59, true), (19, false), (53, true), (14, false), (12, true), (0, false)] else
  []

noncomputable def databaseRRRLLLLLR (i : Nat) : Clause :=
  bif i == 3080 then [(19, false), (53, true), (14, false), (12, true), (0, false)] else
  bif i == 3081 then [(53, true), (14, false), (12, true), (0, false)] else
  bif i == 3082 then [(19, false), (14, false), (12, true), (0, false)] else
  bif i == 3083 then [(14, false), (12, true), (0, false)] else
  bif i == 3084 then [(73, false), (53, true), (12, true), (0, false)] else
  bif i == 3085 then [(15, true), (12, true), (0, false)] else
  bif i == 3086 then [(17, true), (100, true), (8, false), (64, false), (12, true), (0, false)] else
  []

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  bif i.blt 3080 then databaseRRRLLLLLL i else databaseRRRLLLLLR i

noncomputable def databaseRRRLLLLRL (i : Nat) : Clause :=
  bif i == 3087 then [(102, false), (17, false), (19, false), (12, true), (0, false)] else
  bif i == 3088 then [(19, false), (53, true), (12, true), (0, false)] else
  bif i == 3089 then [(53, true), (12, true), (0, false)] else
  bif i == 3090 then [(8, false), (12, true), (0, false)] else
  bif i == 3091 then [(12, true), (0, false)] else
  bif i == 3092 then [(53, true), (8, false), (15, true), (20, true), (0, false)] else
  bif i == 3093 then [(17, true), (19, false), (9, false), (14, false), (100, false), (160, true)] else
  []

noncomputable def databaseRRRLLLLRR (i : Nat) : Clause :=
  bif i == 3094 then [(148, true), (19, false), (59, true), (14, false), (15, true), (20, true), (0, false)] else
  bif i == 3095 then [(19, false), (59, true), (14, false), (15, true), (20, true), (0, false)] else
  bif i == 3096 then [(59, true), (14, false), (15, true), (20, true), (0, false)] else
  bif i == 3097 then [(53, true), (59, false), (15, true), (20, true), (0, false)] else
  bif i == 3098 then [(148, true), (64, false), (14, false), (71, false), (20, true), (0, false)] else
  bif i == 3099 then [(19, false), (18, false), (114, true), (120, true), (16, false), (11, false), (60, true), (49, true), (14, false), (149, true), (0, false)] else
  bif i == 3100 then [(14, false), (15, true), (20, true), (0, false)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i.blt 3094 then databaseRRRLLLLRL i else databaseRRRLLLLRR i

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 3087 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRLL (i : Nat) : Clause :=
  bif i == 3101 then [(59, true), (15, true), (20, true), (0, false)] else
  bif i == 3102 then [(15, true), (20, true), (0, false)] else
  bif i == 3103 then [(20, true), (0, false)] else
  bif i == 3104 then [(53, true), (14, false), (0, false)] else
  bif i == 3105 then [(59, true), (14, false), (15, true), (0, false)] else
  bif i == 3106 then [(14, false), (15, true), (0, false)] else
  bif i == 3107 then [(73, false), (59, true), (0, false)] else
  []

noncomputable def databaseRRRLLLRLR (i : Nat) : Clause :=
  bif i == 3108 then [(59, true), (15, true), (0, false)] else
  bif i == 3109 then [(15, true), (0, false)] else
  bif i == 3110 then [(46, false), (19, false), (14, false), (0, false)] else
  bif i == 3111 then [(19, false), (14, false), (0, false)] else
  bif i == 3112 then [(14, false), (0, false)] else
  bif i == 3113 then [(19, false), (59, true), (0, false)] else
  bif i == 3114 then [(59, true), (0, false)] else
  []

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i.blt 3108 then databaseRRRLLLRLL i else databaseRRRLLLRLR i

noncomputable def databaseRRRLLLRRL (i : Nat) : Clause :=
  bif i == 3115 then [(0, false)] else
  bif i == 3116 then [(35, true)] else
  bif i == 3117 then [(39, true)] else
  bif i == 3118 then [(52, true)] else
  bif i == 3119 then [(91, true)] else
  bif i == 3120 then [(162, false)] else
  bif i == 3121 then [(123, false)] else
  []

noncomputable def databaseRRRLLLRRR (i : Nat) : Clause :=
  bif i == 3122 then [(10, false), (19, false), (41, true), (93, true), (8, false), (12, true), (14, false), (15, true), (20, true)] else
  bif i == 3123 then [(19, false), (93, true), (59, true), (12, true), (14, false), (15, true), (20, true)] else
  bif i == 3124 then [(53, true), (10, false), (16, false), (13, false), (59, true)] else
  bif i == 3125 then [(10, false), (16, false), (13, false), (93, true), (59, true), (75, false), (14, false), (20, true)] else
  bif i == 3126 then [(93, true), (59, true), (12, true), (14, false), (15, true), (20, true)] else
  bif i == 3127 then [(19, false), (53, true), (10, true), (160, true), (59, true), (12, true), (14, false), (71, false), (100, false)] else
  bif i == 3128 then [(53, true), (160, true), (59, true), (12, true), (14, false), (71, false), (20, true)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i.blt 3122 then databaseRRRLLLRRL i else databaseRRRLLLRRR i

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 3115 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 3101 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLLL (i : Nat) : Clause :=
  bif i == 3129 then [(59, true), (12, true), (14, false), (15, true), (20, true)] else
  bif i == 3130 then [(93, true), (59, false), (12, true), (15, true), (20, true)] else
  bif i == 3131 then [(159, true), (19, false), (160, true), (14, false), (102, false)] else
  bif i == 3132 then [(148, true), (16, false), (13, false), (11, false), (19, false), (10, true), (160, true), (67, false), (14, false), (15, true), (100, false)] else
  bif i == 3133 then [(8, false), (23, false), (21, false), (18, false), (16, false), (13, false), (11, false), (53, true), (132, true), (14, false)] else
  bif i == 3134 then [(19, false), (53, true), (10, true), (160, true), (59, false), (12, true), (14, false), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLLRLLR (i : Nat) : Clause :=
  bif i == 3135 then [(19, true), (64, false), (160, true), (12, true), (71, false), (20, true)] else
  bif i == 3136 then [(12, true), (14, false), (15, true), (20, true)] else
  bif i == 3137 then [(10, false), (93, true), (59, true), (12, false), (15, true)] else
  bif i == 3138 then [(17, true), (122, true), (109, false), (13, false), (3, false), (8, false), (100, false)] else
  bif i == 3139 then [(122, true), (148, true), (109, false), (13, false), (3, false), (7, false), (2, false), (8, false), (12, false), (100, false)] else
  bif i == 3140 then [(148, true), (109, false), (13, false), (3, false), (53, true), (10, true), (76, true), (8, false), (12, false), (15, true), (100, false)] else
  bif i == 3141 then [(13, false), (24, true), (19, false), (3, false), (1, false), (53, true), (10, true), (76, true), (8, false), (12, false), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i.blt 3135 then databaseRRRLLRLLL i else databaseRRRLLRLLR i

noncomputable def databaseRRRLLRLRL (i : Nat) : Clause :=
  bif i == 3142 then [(19, false), (53, true), (93, true), (59, true), (12, false), (14, false), (15, true), (100, false)] else
  bif i == 3143 then [(122, true), (17, true), (108, false), (13, false), (101, false), (3, false), (7, false), (2, false), (8, false), (12, false)] else
  bif i == 3144 then [(17, true), (108, false), (13, false), (101, false), (6, false), (3, false), (1, false), (7, false), (2, false), (10, true), (8, false), (12, false), (15, true)] else
  bif i == 3145 then [(18, false), (106, false), (13, false), (103, false), (6, false), (3, false), (8, false), (12, false)] else
  bif i == 3146 then [(148, true), (13, false), (101, false), (6, false), (3, false), (1, false), (7, false), (2, false), (10, true), (8, false), (12, false), (15, true)] else
  bif i == 3147 then [(13, false), (101, false), (6, false), (3, false), (1, false), (7, false), (2, false), (10, true), (8, false), (12, false), (15, true)] else
  bif i == 3148 then [(53, true), (93, true), (59, true), (14, false), (15, true), (20, true)] else
  []

noncomputable def databaseRRRLLRLRR (i : Nat) : Clause :=
  bif i == 3149 then [(148, true), (115, true), (18, false), (19, false), (16, false), (13, false), (8, false), (14, false)] else
  bif i == 3150 then [(17, true), (18, false), (19, false), (16, false), (13, false), (161, true), (59, true), (14, false), (100, false)] else
  bif i == 3151 then [(148, true), (17, false), (18, false), (46, true), (19, false), (16, false), (11, false), (116, true), (13, false), (8, false), (12, false), (14, false)] else
  bif i == 3152 then [(103, false), (23, true), (17, false), (46, true), (16, false), (11, false), (161, true), (12, false)] else
  bif i == 3153 then [(22, false), (109, true), (17, false), (7, false), (19, false), (16, false), (13, false), (54, true), (59, true), (12, false), (14, false)] else
  bif i == 3154 then [(23, true), (107, true), (115, true), (17, false), (7, false), (19, false), (16, false), (13, false), (54, true), (59, true), (12, false), (14, false)] else
  bif i == 3155 then [(18, false), (7, false), (19, false), (16, false), (11, false), (13, false), (161, true), (54, true), (59, true), (12, false), (14, false), (100, false)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i.blt 3149 then databaseRRRLLRLRL i else databaseRRRLLRLRR i

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 3142 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRLL (i : Nat) : Clause :=
  bif i == 3156 then [(104, false), (19, false), (161, true), (9, false), (14, false)] else
  bif i == 3157 then [(148, true), (132, true), (18, true), (7, false), (16, false), (11, false), (122, true), (12, false), (100, false)] else
  bif i == 3158 then [(7, false), (19, false), (16, false), (11, false), (13, false), (161, true), (54, true), (59, true), (12, false), (14, false), (100, false)] else
  bif i == 3159 then [(18, false), (19, false), (16, false), (11, false), (13, false), (161, true), (54, true), (59, true), (12, false), (14, false), (100, false)] else
  bif i == 3160 then [(19, false), (16, false), (11, false), (13, false), (161, true), (54, true), (59, true), (12, false), (14, false), (100, false)] else
  bif i == 3161 then [(104, false), (132, true), (16, false), (11, false), (161, true)] else
  bif i == 3162 then [(18, false), (23, false), (101, false), (16, false), (11, false), (13, false), (161, true), (38, true), (54, true), (8, false), (12, false)] else
  []

noncomputable def databaseRRRLLRRLR (i : Nat) : Clause :=
  bif i == 3163 then [(93, true), (59, true), (14, false), (15, true), (20, true)] else
  bif i == 3164 then [(53, true), (19, false), (160, true), (59, true), (12, false), (14, false), (100, false)] else
  bif i == 3165 then [(148, true), (18, false), (13, false), (19, false), (112, true), (8, false), (14, false)] else
  bif i == 3166 then [(18, false), (13, false), (17, false), (19, false), (160, true), (8, false), (9, false), (12, false), (14, false), (102, false)] else
  bif i == 3167 then [(98, false), (17, false), (19, false), (160, true), (12, false), (100, false)] else
  bif i == 3168 then [(148, true), (46, true), (11, false), (16, false), (17, false), (19, false), (115, true), (12, false), (14, false)] else
  bif i == 3169 then [(19, false), (10, true), (160, true), (59, true), (12, false), (14, false), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i.blt 3163 then databaseRRRLLRRLL i else databaseRRRLLRRLR i

noncomputable def databaseRRRLLRRRL (i : Nat) : Clause :=
  bif i == 3170 then [(59, true), (14, false), (15, true), (20, true)] else
  bif i == 3171 then [(18, false), (13, false), (103, false), (109, false), (26, false), (28, false), (33, false), (59, false), (14, false)] else
  bif i == 3172 then [(81, true), (68, true), (59, false), (12, false), (14, false), (71, false)] else
  bif i == 3173 then [(17, true), (109, false), (26, false), (28, false), (33, false), (34, false), (59, false), (12, false), (14, false), (71, false), (100, false)] else
  bif i == 3174 then [(148, true), (19, false), (59, false), (12, false), (14, false), (71, false), (100, false)] else
  bif i == 3175 then [(24, true), (16, false), (13, false), (114, true), (19, false)] else
  bif i == 3176 then [(23, true), (16, false), (13, false), (111, true), (161, true), (103, false), (19, false)] else
  []

noncomputable def databaseRRRLLRRRR (i : Nat) : Clause :=
  bif i == 3177 then [(17, true), (19, false), (59, false), (12, false), (14, false), (15, true), (100, false)] else
  bif i == 3178 then [(103, false), (22, true), (121, true), (161, true), (17, false), (19, false)] else
  bif i == 3179 then [(24, true), (121, true), (7, false), (2, false), (17, false), (19, false), (12, false), (100, false)] else
  bif i == 3180 then [(9, false), (24, false), (11, false), (44, true), (7, false), (13, false), (19, false), (14, false)] else
  bif i == 3181 then [(93, true), (13, false), (19, false), (59, false), (12, false), (14, false), (15, true), (100, false)] else
  bif i == 3182 then [(13, false), (19, false), (59, false), (12, false), (14, false), (15, true), (100, false)] else
  bif i == 3183 then [(93, true), (19, false), (59, false), (12, false), (14, false), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i.blt 3177 then databaseRRRLLRRRL i else databaseRRRLLRRRR i

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 3170 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 3156 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 3129 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLLL (i : Nat) : Clause :=
  bif i == 3184 then [(19, false), (14, false), (15, true), (20, true)] else
  bif i == 3185 then [(13, false), (148, true), (101, false), (19, true), (59, false), (12, false), (14, false), (71, false)] else
  bif i == 3186 then [(93, true), (13, true), (31, false), (110, false), (26, false), (101, false), (59, false), (12, false), (15, true)] else
  bif i == 3187 then [(148, true), (101, false), (19, true), (59, false), (12, false), (14, false), (15, true)] else
  bif i == 3188 then [(14, false), (15, true), (20, true)] else
  bif i == 3189 then [(93, true), (13, false), (148, true), (12, false), (59, true), (19, false), (14, true), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLRLLLR (i : Nat) : Clause :=
  bif i == 3190 then [(17, true), (121, true), (13, false), (148, true), (100, false)] else
  bif i == 3191 then [(13, false), (148, true), (12, false), (59, true), (19, false), (14, true), (15, true), (100, false)] else
  bif i == 3192 then [(148, true), (12, false), (59, true), (19, false), (14, true), (15, true), (100, false)] else
  bif i == 3193 then [(53, true), (13, false), (148, false), (161, true), (12, false), (59, true), (19, false), (100, false)] else
  bif i == 3194 then [(13, false), (12, false), (59, true), (19, false), (15, true), (20, true)] else
  bif i == 3195 then [(12, false), (59, true), (19, false), (15, true), (20, true)] else
  bif i == 3196 then [(53, true), (13, false), (148, true), (67, false), (59, true), (15, true), (20, true)] else
  []

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i.blt 3190 then databaseRRRLRLLLL i else databaseRRRLRLLLR i

noncomputable def databaseRRRLRLLRL (i : Nat) : Clause :=
  bif i == 3197 then [(18, false), (38, true), (10, false), (17, false), (13, false), (148, true), (112, true), (8, false)] else
  bif i == 3198 then [(13, false), (148, true), (59, true), (19, false), (15, true), (20, true)] else
  bif i == 3199 then [(53, true), (77, false), (68, false), (148, true), (132, true), (121, true), (67, false), (59, true), (15, true), (100, false)] else
  bif i == 3200 then [(148, true), (59, true), (19, false), (15, true), (20, true)] else
  bif i == 3201 then [(13, false), (24, false), (17, false), (18, false), (41, true), (148, false), (67, false), (8, false), (9, false), (14, true), (15, true), (102, false)] else
  bif i == 3202 then [(59, true), (19, false), (15, true), (20, true)] else
  bif i == 3203 then [(10, true), (13, false), (83, true), (148, true), (59, false), (14, true), (15, true), (100, false)] else
  []

noncomputable def databaseRRRLRLLRR (i : Nat) : Clause :=
  bif i == 3204 then [(13, false), (5, true), (12, false), (148, true), (59, false), (14, true), (15, true), (100, false)] else
  bif i == 3205 then [(12, false), (148, true), (59, false), (19, false), (14, true), (15, true), (100, false)] else
  bif i == 3206 then [(148, true), (19, false), (15, true), (20, true)] else
  bif i == 3207 then [(53, true), (12, false), (148, false), (59, false), (19, false), (14, true), (15, true), (100, false)] else
  bif i == 3208 then [(53, false), (19, false), (15, true), (20, true)] else
  bif i == 3209 then [(19, false), (15, true), (20, true)] else
  bif i == 3210 then [(93, true), (12, false), (59, true), (148, true), (101, false), (14, true), (15, true)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i.blt 3204 then databaseRRRLRLLRL i else databaseRRRLRLLRR i

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 3197 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRLL (i : Nat) : Clause :=
  bif i == 3211 then [(12, false), (59, true), (148, true), (101, false), (19, true), (14, true), (15, true)] else
  bif i == 3212 then [(59, true), (148, true), (101, false), (19, true), (14, true), (15, true)] else
  bif i == 3213 then [(13, false), (12, false), (59, false), (148, true), (103, false), (19, true), (14, true), (15, true), (100, false)] else
  bif i == 3214 then [(12, false), (59, false), (148, true), (103, false), (19, true), (14, true), (15, true), (100, false)] else
  bif i == 3215 then [(148, true), (15, true), (20, true)] else
  bif i == 3216 then [(15, true), (20, true)] else
  bif i == 3217 then [(9, false), (19, false), (12, false), (148, true), (14, false), (20, true)] else
  []

noncomputable def databaseRRRLRLRLR (i : Nat) : Clause :=
  bif i == 3218 then [(19, false), (12, false), (148, true), (14, false), (20, true)] else
  bif i == 3219 then [(62, false), (144, true), (47, false), (9, false), (103, false), (93, true), (131, true), (20, true)] else
  bif i == 3220 then [(53, true), (13, false), (10, false), (59, true), (54, true), (12, false)] else
  bif i == 3221 then [(13, false), (10, false), (144, true), (59, true), (101, false), (54, true), (12, false), (131, true), (20, true)] else
  bif i == 3222 then [(59, true), (12, false), (148, true), (14, false), (20, true)] else
  bif i == 3223 then [(12, false), (148, true), (14, false), (20, true)] else
  bif i == 3224 then [(19, false), (9, false), (148, true), (14, false), (20, true)] else
  []

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i.blt 3218 then databaseRRRLRLRLL i else databaseRRRLRLRLR i

noncomputable def databaseRRRLRLRRL (i : Nat) : Clause :=
  bif i == 3225 then [(53, true), (13, false), (10, false), (82, true), (59, true), (67, false), (20, true)] else
  bif i == 3226 then [(13, false), (10, false), (93, true), (59, true), (12, true), (20, true)] else
  bif i == 3227 then [(59, true), (148, true), (14, false), (20, true)] else
  bif i == 3228 then [(19, false), (10, true), (148, true), (14, false), (20, true)] else
  bif i == 3229 then [(10, true), (148, true), (14, false), (20, true)] else
  bif i == 3230 then [(148, true), (14, false), (20, true)] else
  bif i == 3231 then [(53, true), (12, false), (59, true), (15, false)] else
  []

noncomputable def databaseRRRLRLRRR (i : Nat) : Clause :=
  bif i == 3232 then [(11, false), (99, true), (161, true), (12, false), (9, false), (15, false)] else
  bif i == 3233 then [(81, false), (12, false), (59, true), (14, false), (20, true)] else
  bif i == 3234 then [(21, false), (19, false), (13, false), (99, true), (12, false), (9, false), (15, false)] else
  bif i == 3235 then [(103, false), (21, true), (19, false), (121, true), (161, true), (9, false), (14, false)] else
  bif i == 3236 then [(19, false), (12, false), (59, true), (14, false), (20, true)] else
  bif i == 3237 then [(12, false), (59, true), (14, false), (20, true)] else
  bif i == 3238 then [(53, true), (13, false), (10, true), (19, false), (59, true), (14, false), (20, true)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i.blt 3232 then databaseRRRLRLRRL i else databaseRRRLRLRRR i

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 3225 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 3211 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLLL (i : Nat) : Clause :=
  bif i == 3239 then [(13, false), (93, true), (10, true), (19, false), (59, true), (14, false), (20, true)] else
  bif i == 3240 then [(93, true), (10, true), (19, false), (59, true), (14, false), (20, true)] else
  bif i == 3241 then [(10, true), (19, false), (59, true), (14, false), (20, true)] else
  bif i == 3242 then [(10, false), (59, true), (14, false), (20, true)] else
  bif i == 3243 then [(59, true), (14, false), (20, true)] else
  bif i == 3244 then [(93, true), (10, true), (14, false), (20, true)] else
  []

noncomputable def databaseRRRLRRLLR (i : Nat) : Clause :=
  bif i == 3245 then [(160, true), (19, false), (12, false), (14, false), (20, true)] else
  bif i == 3246 then [(13, false), (93, true), (12, false), (14, false), (20, true)] else
  bif i == 3247 then [(11, false), (53, true), (93, true), (12, false), (14, false), (20, true)] else
  bif i == 3248 then [(53, true), (93, true), (12, false), (14, false), (20, true)] else
  bif i == 3249 then [(19, false), (12, false), (14, false), (20, true)] else
  bif i == 3250 then [(12, false), (14, false), (20, true)] else
  bif i == 3251 then [(53, true), (93, true), (19, false), (14, false), (20, true)] else
  []

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i.blt 3245 then databaseRRRLRRLLL i else databaseRRRLRRLLR i

noncomputable def databaseRRRLRRLRL (i : Nat) : Clause :=
  bif i == 3252 then [(93, true), (19, false), (14, false), (20, true)] else
  bif i == 3253 then [(19, false), (14, false), (20, true)] else
  bif i == 3254 then [(14, false), (20, true)] else
  bif i == 3255 then [(148, true), (62, true), (75, true), (54, true), (19, false), (12, false), (8, false), (20, true)] else
  bif i == 3256 then [(93, true), (19, false), (12, false), (59, true), (20, true)] else
  bif i == 3257 then [(160, true), (12, false), (59, true), (20, true)] else
  bif i == 3258 then [(12, false), (59, true), (20, true)] else
  []

noncomputable def databaseRRRLRRLRR (i : Nat) : Clause :=
  bif i == 3259 then [(93, true), (19, false), (59, true), (20, true)] else
  bif i == 3260 then [(148, true), (121, true), (19, false), (20, true)] else
  bif i == 3261 then [(19, false), (59, true), (20, true)] else
  bif i == 3262 then [(93, true), (59, true), (20, true)] else
  bif i == 3263 then [(59, true), (20, true)] else
  bif i == 3264 then [(11, false), (148, true), (12, false), (20, true)] else
  bif i == 3265 then [(92, true), (19, false), (20, true)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i.blt 3259 then databaseRRRLRRLRL i else databaseRRRLRRLRR i

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 3252 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRLL (i : Nat) : Clause :=
  bif i == 3266 then [(11, false), (148, false), (19, false), (20, true)] else
  bif i == 3267 then [(11, true), (19, false), (93, true), (20, true)] else
  bif i == 3268 then [(19, false), (93, true), (20, true)] else
  bif i == 3269 then [(93, true), (20, true)] else
  bif i == 3270 then [(19, false), (20, true)] else
  bif i == 3271 then [(20, true)] else
  bif i == 3272 then [(148, true), (14, false), (12, false), (15, true), (19, false)] else
  []

noncomputable def databaseRRRLRRRLR (i : Nat) : Clause :=
  bif i == 3273 then [(100, false), (11, false), (93, true), (59, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3274 then [(53, true), (11, false), (93, true), (59, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3275 then [(11, false), (93, true), (59, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3276 then [(93, true), (59, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3277 then [(53, true), (160, true), (148, false), (14, false), (12, false)] else
  bif i == 3278 then [(37, false), (10, false), (13, false), (41, true), (54, true), (17, false), (9, false)] else
  bif i == 3279 then [(59, true), (14, false), (12, false), (15, true), (19, false)] else
  []

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i.blt 3273 then databaseRRRLRRRLL i else databaseRRRLRRRLR i

noncomputable def databaseRRRLRRRRL (i : Nat) : Clause :=
  bif i == 3280 then [(36, false), (53, true)] else
  bif i == 3281 then [(10, true), (11, false), (93, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3282 then [(10, false), (93, true), (59, false), (148, false), (14, false), (12, false), (15, true)] else
  bif i == 3283 then [(93, true), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3284 then [(75, true), (131, false), (110, false), (17, false), (160, true), (15, true), (19, false)] else
  bif i == 3285 then [(11, false), (14, false), (12, false), (15, true), (19, false)] else
  bif i == 3286 then [(14, false), (12, false), (15, true), (19, false)] else
  []

noncomputable def databaseRRRLRRRRR (i : Nat) : Clause :=
  bif i == 3287 then [(93, true), (59, true), (14, true), (12, false), (15, true)] else
  bif i == 3288 then [(59, true), (12, false), (15, true), (19, false)] else
  bif i == 3289 then [(93, true), (12, false), (15, true), (19, false)] else
  bif i == 3290 then [(53, true), (160, true), (14, true), (12, false), (15, true)] else
  bif i == 3291 then [(12, false), (15, true), (19, false)] else
  bif i == 3292 then [(53, true), (16, false), (13, false), (62, true), (148, false), (59, true), (14, false), (75, false), (19, false)] else
  bif i == 3293 then [(93, true), (59, true), (14, false), (15, true), (19, false)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i.blt 3287 then databaseRRRLRRRRL i else databaseRRRLRRRRR i

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  bif i.blt 3280 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  bif i.blt 3266 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  bif i.blt 3239 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  bif i.blt 3184 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLLL (i : Nat) : Clause :=
  bif i == 3294 then [(53, true), (59, true), (14, false), (15, true), (19, false)] else
  bif i == 3295 then [(64, false), (83, true), (53, false), (67, false), (15, true)] else
  bif i == 3296 then [(59, true), (14, false), (15, true), (19, false)] else
  bif i == 3297 then [(93, true), (59, false), (15, true), (19, false)] else
  bif i == 3298 then [(53, true), (14, false), (15, true), (19, false)] else
  bif i == 3299 then [(14, false), (15, true), (19, false)] else
  []

noncomputable def databaseRRRRLLLLR (i : Nat) : Clause :=
  bif i == 3300 then [(53, true), (59, true), (14, true), (12, true), (15, true)] else
  bif i == 3301 then [(59, true), (15, true), (19, false)] else
  bif i == 3302 then [(15, true), (19, false)] else
  bif i == 3303 then [(148, true), (8, false), (14, false)] else
  bif i == 3304 then [(11, false), (75, true), (161, true), (8, false), (9, false), (14, false), (19, false)] else
  bif i == 3305 then [(100, false), (7, false), (21, true), (103, true), (13, false), (110, false), (10, false), (41, true), (54, true), (121, true), (9, false), (12, false)] else
  bif i == 3306 then [(37, false), (13, false), (6, true), (10, false), (41, true), (54, true)] else
  []

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  bif i.blt 3300 then databaseRRRRLLLLL i else databaseRRRRLLLLR i

noncomputable def databaseRRRRLLLRL (i : Nat) : Clause :=
  bif i == 3307 then [(100, false), (93, true), (59, true), (14, false), (12, false), (19, false)] else
  bif i == 3308 then [(107, false), (3, false), (13, false), (108, false), (121, true), (8, false)] else
  bif i == 3309 then [(93, true), (59, true), (14, false), (12, false), (19, false)] else
  bif i == 3310 then [(64, false), (59, true), (14, false), (12, false), (19, false)] else
  bif i == 3311 then [(59, true), (14, false), (12, false), (19, false)] else
  bif i == 3312 then [(10, true), (93, true), (53, true), (59, false), (14, false), (19, false)] else
  bif i == 3313 then [(148, true), (65, true), (53, true), (14, false), (12, false), (19, false)] else
  []

noncomputable def databaseRRRRLLLRR (i : Nat) : Clause :=
  bif i == 3314 then [(11, false), (93, true), (53, true), (14, false), (12, false), (19, false)] else
  bif i == 3315 then [(8, false), (75, true), (10, false), (53, true), (14, false), (12, false)] else
  bif i == 3316 then [(13, false), (9, false), (121, true), (10, false), (53, true), (14, false), (19, false)] else
  bif i == 3317 then [(93, true), (53, true), (14, false), (12, false), (19, false)] else
  bif i == 3318 then [(53, true), (14, false), (19, false), (12, false)] else
  bif i == 3319 then [(81, true), (161, true), (59, false), (14, false), (12, false), (15, false)] else
  bif i == 3320 then [(8, false), (14, false), (12, false), (19, false)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i.blt 3314 then databaseRRRRLLLRL i else databaseRRRRLLLRR i

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 3307 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRLL (i : Nat) : Clause :=
  bif i == 3321 then [(14, false), (12, false), (19, false)] else
  bif i == 3322 then [(93, true), (59, true), (12, false), (19, false)] else
  bif i == 3323 then [(59, true), (12, false), (19, false)] else
  bif i == 3324 then [(10, true), (93, true), (53, true), (12, false), (19, false)] else
  bif i == 3325 then [(93, true), (53, true), (12, false), (19, false)] else
  bif i == 3326 then [(53, true), (12, false), (19, false)] else
  bif i == 3327 then [(93, true), (12, false), (19, false)] else
  []

noncomputable def databaseRRRRLLRLR (i : Nat) : Clause :=
  bif i == 3328 then [(12, false), (19, false)] else
  bif i == 3329 then [(75, true), (121, true), (3, false), (114, false), (108, false), (8, false), (19, false)] else
  bif i == 3330 then [(53, true), (59, true), (14, false), (19, false)] else
  bif i == 3331 then [(10, true), (81, true), (59, true), (14, false), (19, false)] else
  bif i == 3332 then [(93, true), (59, true), (14, false), (19, false)] else
  bif i == 3333 then [(159, true), (59, true), (14, false), (19, false)] else
  bif i == 3334 then [(59, true), (14, false), (19, false)] else
  []

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i.blt 3328 then databaseRRRRLLRLL i else databaseRRRRLLRLR i

noncomputable def databaseRRRRLLRRL (i : Nat) : Clause :=
  bif i == 3335 then [(93, true), (53, true), (14, false), (19, false)] else
  bif i == 3336 then [(10, true), (53, true), (14, false), (19, false)] else
  bif i == 3337 then [(71, false), (68, false), (10, false), (64, false), (120, true), (148, false), (1, false), (7, false), (19, false)] else
  bif i == 3338 then [(53, true), (14, false), (19, false)] else
  bif i == 3339 then [(10, true), (14, false), (19, false)] else
  bif i == 3340 then [(81, true), (14, false), (19, false)] else
  bif i == 3341 then [(14, false), (19, false)] else
  []

noncomputable def databaseRRRRLLRRR (i : Nat) : Clause :=
  bif i == 3342 then [(53, true), (59, true), (19, false)] else
  bif i == 3343 then [(10, true), (53, false), (19, false)] else
  bif i == 3344 then [(93, true), (59, true), (19, false)] else
  bif i == 3345 then [(59, true), (19, false)] else
  bif i == 3346 then [(10, true), (53, true), (19, false)] else
  bif i == 3347 then [(93, true), (53, true), (19, false)] else
  bif i == 3348 then [(53, true), (19, false)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i.blt 3342 then databaseRRRRLLRRL i else databaseRRRRLLRRR i

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 3335 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 3321 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLLL (i : Nat) : Clause :=
  bif i == 3349 then [(19, false)] else
  bif i == 3350 then [(100, true)] else
  bif i == 3351 then [(102, true)] else
  bif i == 3352 then [(119, true)] else
  bif i == 3353 then [(159, true)] else
  bif i == 3354 then [(158, true)] else
  []

noncomputable def databaseRRRRLRLLR (i : Nat) : Clause :=
  bif i == 3355 then [(94, false)] else
  bif i == 3356 then [(95, false)] else
  bif i == 3357 then [(83, false)] else
  bif i == 3358 then [(12, false), (93, true), (53, true), (59, true), (14, false)] else
  bif i == 3359 then [(15, true), (12, true), (76, true), (82, true), (10, true), (3, false), (63, false), (8, false), (14, false)] else
  bif i == 3360 then [(93, true), (53, true), (59, true), (14, false)] else
  bif i == 3361 then [(53, true), (59, true), (14, false)] else
  []

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i.blt 3355 then databaseRRRRLRLLL i else databaseRRRRLRLLR i

noncomputable def databaseRRRRLRLRL (i : Nat) : Clause :=
  bif i == 3362 then [(12, false), (70, true), (11, false), (59, true), (14, false)] else
  bif i == 3363 then [(93, true), (10, true), (59, true), (14, false)] else
  bif i == 3364 then [(10, true), (59, true), (14, false)] else
  bif i == 3365 then [(7, false), (101, true), (2, false), (3, false), (13, false), (15, false), (12, false), (41, true), (54, true), (10, false), (161, true), (148, false), (8, false), (9, false)] else
  bif i == 3366 then [(12, false), (93, true), (59, true), (14, false)] else
  bif i == 3367 then [(15, true), (93, true), (59, true), (14, false)] else
  bif i == 3368 then [(93, true), (59, true), (14, false)] else
  []

noncomputable def databaseRRRRLRLRR (i : Nat) : Clause :=
  bif i == 3369 then [(59, true), (14, false)] else
  bif i == 3370 then [(15, true), (93, true), (61, false), (14, false)] else
  bif i == 3371 then [(93, true), (10, true), (14, false)] else
  bif i == 3372 then [(15, true), (10, true), (14, false)] else
  bif i == 3373 then [(10, true), (14, false)] else
  bif i == 3374 then [(93, true), (12, false), (15, true), (14, false)] else
  bif i == 3375 then [(12, false), (15, true), (14, false)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i.blt 3369 then databaseRRRRLRLRL i else databaseRRRRLRLRR i

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 3362 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRLL (i : Nat) : Clause :=
  bif i == 3376 then [(93, true), (15, true), (14, false)] else
  bif i == 3377 then [(15, true), (14, false)] else
  bif i == 3378 then [(75, false), (53, true), (82, true), (12, false), (14, false)] else
  bif i == 3379 then [(11, false), (75, true), (53, true), (12, false), (14, false)] else
  bif i == 3380 then [(53, true), (93, true), (12, false), (14, false)] else
  bif i == 3381 then [(93, true), (12, false), (14, false)] else
  bif i == 3382 then [(12, false), (14, false)] else
  []

noncomputable def databaseRRRRLRRLR (i : Nat) : Clause :=
  bif i == 3383 then [(75, false), (53, true), (93, true), (14, false)] else
  bif i == 3384 then [(53, true), (93, true), (14, false)] else
  bif i == 3385 then [(93, true), (14, false)] else
  bif i == 3386 then [(14, false)] else
  bif i == 3387 then [(71, true)] else
  bif i == 3388 then [(114, false), (120, true)] else
  bif i == 3389 then [(115, false), (121, true)] else
  []

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i.blt 3383 then databaseRRRRLRRLL i else databaseRRRRLRRLR i

noncomputable def databaseRRRRLRRRL (i : Nat) : Clause :=
  bif i == 3390 then [(23, true), (128, true), (114, true), (18, false), (15, false)] else
  bif i == 3391 then [(25, false), (5, false), (15, false), (10, false)] else
  bif i == 3392 then [(92, true), (11, false), (15, false), (75, false)] else
  bif i == 3393 then [(92, true), (81, false)] else
  bif i == 3394 then [(68, false), (76, true)] else
  bif i == 3395 then [(68, true), (81, true), (13, true)] else
  bif i == 3396 then [(75, true), (67, false)] else
  []

noncomputable def databaseRRRRLRRRR (i : Nat) : Clause :=
  bif i == 3397 then [(72, true), (69, false)] else
  bif i == 3398 then [(92, true), (16, true)] else
  bif i == 3399 then [(70, false), (73, true)] else
  bif i == 3400 then [(1, true), (36, true)] else
  bif i == 3401 then [(40, true), (37, false)] else
  bif i == 3402 then [(77, false), (63, false)] else
  bif i == 3403 then [(4, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i.blt 3397 then databaseRRRRLRRRL i else databaseRRRRLRRRR i

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 3390 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 3376 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 3349 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLLL (i : Nat) : Clause :=
  bif i == 3404 then [(49, false), (54, true)] else
  bif i == 3405 then [(53, true), (48, false)] else
  bif i == 3406 then [(82, false), (93, true)] else
  bif i == 3407 then [(21, true), (110, false), (12, false), (121, true), (2, false), (7, false)] else
  bif i == 3408 then [(98, false), (160, true)] else
  bif i == 3409 then [(24, false), (21, false), (23, false), (22, false)] else
  []

noncomputable def databaseRRRRRLLLR (i : Nat) : Clause :=
  bif i == 3410 then [(24, false), (8, false), (16, false), (12, false)] else
  bif i == 3411 then [(54, false), (81, false)] else
  bif i == 3412 then [(76, false), (64, false)] else
  bif i == 3413 then [(82, false), (53, false)] else
  bif i == 3414 then [(149, false), (160, true)] else
  bif i == 3415 then [(148, false), (7, false), (12, false), (2, false), (160, true)] else
  bif i == 3416 then [(106, false), (17, false), (18, false), (120, true), (132, true), (16, false)] else
  []

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i.blt 3410 then databaseRRRRRLLLL i else databaseRRRRRLLLR i

noncomputable def databaseRRRRRLLRL (i : Nat) : Clause :=
  bif i == 3417 then [(13, false), (3, false), (7, false), (161, true), (59, true), (16, false), (15, false), (12, false), (2, false)] else
  bif i == 3418 then [(1, false), (7, false), (59, true), (10, false), (93, true), (12, true)] else
  bif i == 3419 then [(11, false), (75, false), (15, false), (10, false), (160, true)] else
  bif i == 3420 then [(148, true), (121, true)] else
  bif i == 3421 then [(13, true), (72, false), (93, true)] else
  bif i == 3422 then [(18, true), (148, false), (7, false), (12, false), (2, false), (161, true)] else
  bif i == 3423 then [(148, true), (72, false), (7, false), (59, false), (10, false), (12, false), (15, true), (1, false), (2, false)] else
  []

noncomputable def databaseRRRRRLLRR (i : Nat) : Clause :=
  bif i == 3424 then [(65, false), (67, false), (15, false)] else
  bif i == 3425 then [(9, false), (11, false), (68, true), (15, false), (2, false), (12, false), (7, false)] else
  bif i == 3426 then [(1, false), (46, true), (93, true), (11, false), (7, true), (12, false), (15, false), (43, false)] else
  bif i == 3427 then [(161, true), (11, false), (15, false), (12, false), (7, false), (2, false), (10, false)] else
  bif i == 3428 then [(18, true), (148, true), (2, false), (122, true), (12, false), (15, false), (60, true)] else
  bif i == 3429 then [(148, true), (61, false), (2, false), (122, true), (12, false), (15, false), (10, false)] else
  bif i == 3430 then [(15, true), (17, false), (10, false), (48, true), (1, false), (63, false), (12, true)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i.blt 3424 then databaseRRRRRLLRL i else databaseRRRRRLLRR i

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 3417 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRLL (i : Nat) : Clause :=
  bif i == 3431 then [(21, true), (9, false), (17, false), (1, false), (160, true), (120, true)] else
  bif i == 3432 then [(6, false), (148, true), (13, false)] else
  bif i == 3433 then [(161, true), (61, false), (12, true), (160, true), (1, false), (11, false), (17, false), (15, false)] else
  bif i == 3434 then [(8, false), (13, false), (160, true)] else
  bif i == 3435 then [(76, false), (93, true)] else
  bif i == 3436 then [(8, false), (53, false), (12, true), (160, true), (63, false)] else
  bif i == 3437 then [(72, false), (8, false), (12, true), (160, true), (53, false)] else
  []

noncomputable def databaseRRRRRLRLR (i : Nat) : Clause :=
  bif i == 3438 then [(67, false), (53, false), (15, true), (63, false), (160, true)] else
  bif i == 3439 then [(2, true), (53, true)] else
  bif i == 3440 then [(53, false), (160, true), (15, false), (10, false), (12, true)] else
  bif i == 3441 then [(53, true), (7, true)] else
  bif i == 3442 then [(93, true), (15, true), (12, false), (59, true)] else
  bif i == 3443 then [(160, true), (15, true), (12, false), (53, true)] else
  bif i == 3444 then [(53, true), (15, true), (12, true), (59, true)] else
  []

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i.blt 3438 then databaseRRRRRLRLL i else databaseRRRRRLRLR i

noncomputable def databaseRRRRRLRRL (i : Nat) : Clause :=
  bif i == 3445 then [(93, true), (12, false), (15, true)] else
  bif i == 3446 then [(12, false), (15, true)] else
  bif i == 3447 then [(53, true), (15, true)] else
  bif i == 3448 then [(15, true)] else
  bif i == 3449 then [(93, true), (11, false), (53, true), (12, true)] else
  bif i == 3450 then [(11, false), (53, true), (12, true)] else
  bif i == 3451 then [(9, false), (160, true), (1, false)] else
  []

noncomputable def databaseRRRRRLRRR (i : Nat) : Clause :=
  bif i == 3452 then [(160, true), (53, true), (12, true)] else
  bif i == 3453 then [(53, true), (12, true)] else
  bif i == 3454 then [(93, true), (12, true)] else
  bif i == 3455 then [(12, true)] else
  bif i == 3456 then [(63, true)] else
  bif i == 3457 then [(77, false)] else
  bif i == 3458 then [(59, true), (160, true)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i.blt 3452 then databaseRRRRRLRRL i else databaseRRRRRLRRR i

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 3445 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 3431 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLLL (i : Nat) : Clause :=
  bif i == 3459 then [(82, true), (160, true)] else
  bif i == 3460 then [(160, true)] else
  bif i == 3461 then [(93, false)] else
  bif i == 3462 then [(54, false)] else
  bif i == 3463 then [(82, false)] else
  bif i == 3464 then [(76, false)] else
  []

noncomputable def databaseRRRRRRLLR (i : Nat) : Clause :=
  bif i == 3465 then [(49, false)] else
  bif i == 3466 then [(65, false)] else
  bif i == 3467 then [(68, false)] else
  bif i == 3468 then [(9, false), (53, true)] else
  bif i == 3469 then [(61, false), (18, true), (53, true)] else
  bif i == 3470 then [(61, true), (13, false), (53, true)] else
  bif i == 3471 then [(13, false), (53, true)] else
  []

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i.blt 3465 then databaseRRRRRRLLL i else databaseRRRRRRLLR i

noncomputable def databaseRRRRRRLRL (i : Nat) : Clause :=
  bif i == 3472 then [(53, true)] else
  bif i == 3473 then [(92, true)] else
  bif i == 3474 then [(81, false)] else
  bif i == 3475 then [(161, false)] else
  bif i == 3476 then [(64, false)] else
  bif i == 3477 then [(75, false)] else
  bif i == 3478 then [(13, true)] else
  []

noncomputable def databaseRRRRRRLRR (i : Nat) : Clause :=
  bif i == 3479 then [(72, false)] else
  bif i == 3480 then [(69, false)] else
  bif i == 3481 then [(16, true)] else
  bif i == 3482 then [(61, false), (59, false)] else
  bif i == 3483 then [(41, false), (47, false)] else
  bif i == 3484 then [(6, false), (3, false), (9, false)] else
  bif i == 3485 then [(4, false), (8, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i.blt 3479 then databaseRRRRRRLRL i else databaseRRRRRRLRR i

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 3472 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRLL (i : Nat) : Clause :=
  bif i == 3486 then [(43, false), (46, false)] else
  bif i == 3487 then [(48, false), (40, false)] else
  bif i == 3488 then [(3, false), (59, true), (7, false), (2, false)] else
  bif i == 3489 then [(6, false), (11, false), (1, false)] else
  bif i == 3490 then [(3, false), (10, true)] else
  bif i == 3491 then [(10, false), (11, false), (2, false), (7, false)] else
  bif i == 3492 then [(8, true), (10, false)] else
  []

noncomputable def databaseRRRRRRRLR (i : Nat) : Clause :=
  bif i == 3493 then [(1, false), (46, true), (11, false), (7, true), (43, false)] else
  bif i == 3494 then [(37, false), (6, true), (41, true), (10, false)] else
  bif i == 3495 then [(47, true), (8, false), (10, false)] else
  bif i == 3496 then [(7, true), (61, true)] else
  bif i == 3497 then [(61, true)] else
  bif i == 3498 then [(59, false)] else
  bif i == 3499 then [(9, true)] else
  []

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i.blt 3493 then databaseRRRRRRRLL i else databaseRRRRRRRLR i

noncomputable def databaseRRRRRRRRL (i : Nat) : Clause :=
  bif i == 3500 then [(8, true)] else
  bif i == 3501 then [(47, true)] else
  bif i == 3502 then [(4, false)] else
  bif i == 3503 then [(41, false)] else
  bif i == 3504 then [(43, true)] else
  bif i == 3505 then [(48, true)] else
  bif i == 3506 then [(46, false)] else
  []

noncomputable def databaseRRRRRRRRR (i : Nat) : Clause :=
  bif i == 3507 then [(40, false)] else
  bif i == 3508 then [(10, false), (6, true)] else
  bif i == 3509 then [(37, false)] else
  bif i == 3510 then [(3, true)] else
  bif i == 3511 then [(10, true)] else
  bif i == 3512 then [(6, false)] else
  bif i == 3513 then [] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i.blt 3507 then databaseRRRRRRRRL i else databaseRRRRRRRRR i

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  bif i.blt 3500 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  bif i.blt 3486 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  bif i.blt 3459 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  bif i.blt 3404 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i.blt 3294 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 3074 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 2635 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 1757 then databaseL i else databaseR i

private theorem block597 {env : Nat → Bool}
    (prior : PrefixSat database env 597) : PrefixSat database env 605 :=
  Rup.checkBlock_sound prior
    [
      [346, 349, 341, 343, 335, 336, 338, 339, 21],
      [597, 357],
      [597, 225, 214, 358, 363, 327, 329, 324, 325, 321, 322, 16, 17, 205, 336, 208, 211, 350, 213, 343, 230, 69, 194, 191],
      [213, 216, 208, 210, 202, 203, 205, 206, 12],
      [600, 224],
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 220, 204, 108, 103, 391, 141, 399, 117, 388],
      [600, 601, 597, 341, 339, 338, 343, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 7, 153, 599, 324, 325, 105, 110, 104, 92, 109, 401, 152, 386, 389, 414, 162, 395, 166, 434, 283, 473, 569, 582, 475, 300, 446, 176, 143, 602, 323, 332, 369, 484, 440, 435, 396, 415, 391, 408, 97],
      [600, 601, 597, 230, 194, 192, 341, 338, 225, 196, 188, 191, 189, 8, 203, 217, 208, 206, 110, 401, 414, 220, 204, 205, 210, 13, 322, 603, 330, 369, 7, 153, 105, 150, 159, 165, 273, 561, 485, 446, 339, 343, 104, 92, 109, 152, 386, 389, 162, 394, 395, 166, 428, 434, 283, 482, 569, 582, 492, 300, 375, 176, 333, 143, 323, 602]
    ] (by decide +kernel)

private theorem block605 {env : Nat → Bool}
    (prior : PrefixSat database env 605) : PrefixSat database env 613 :=
  Rup.checkBlock_sound prior
    [
      [600, 139, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 210, 143, 145, 141, 137, 117, 133, 387, 408, 395, 415, 435],
      [597, 600, 601, 230, 194, 192, 341, 338, 225, 196, 188, 191, 189, 8, 203, 217, 208, 206, 110, 401, 414, 7, 153, 105, 150, 159, 220, 204, 205, 210, 13, 322, 603, 330, 369, 339, 343, 108, 103, 390, 139, 392, 142, 428, 170, 482, 283, 582, 569, 300, 484, 605, 176, 175, 162, 292, 152, 576, 130, 483, 408, 429, 415],
      [401, 414, 341, 338, 343, 423, 428, 418, 392, 394, 402, 389, 386, 54],
      [390, 389, 386, 387, 25],
      [597, 600, 601, 230, 194, 191, 192, 196, 188, 189, 7, 153, 341, 338, 225, 8, 203, 217, 208, 206, 105, 150, 159, 165, 273, 561, 603, 220, 204, 205, 210, 13, 606, 323, 333, 375, 493, 110, 401, 339, 343, 389, 390, 97, 408, 415, 435, 397, 608, 394, 430, 429, 416, 419, 500, 409, 402, 376, 403, 54, 353, 80, 388, 337, 111],
      [600, 601, 165, 273, 561, 493, 414, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 434, 435, 492, 415, 569, 408, 283, 133, 170, 137, 144],
      [341, 339, 338, 343, 386, 387, 23],
      [600, 603, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 331, 333, 326, 323, 606]
    ] (by decide +kernel)

private theorem block613 {env : Nat → Bool}
    (prior : PrefixSat database env 613) : PrefixSat database env 621 :=
  Rup.checkBlock_sound prior
    [
      [600, 339, 338, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 7, 153, 105, 110, 150, 401, 159, 610],
      [600, 601, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 210, 7, 153, 156, 414, 415, 610, 434, 408, 159, 492, 133, 150, 569, 137, 60, 283, 140, 174, 145],
      [401, 400, 406, 408, 403, 404, 30],
      [600, 601, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 7, 153, 156, 610, 614, 159, 435, 150, 493, 60, 561, 140, 273, 142, 169],
      [600, 601, 597, 341, 339, 343, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 7, 153, 156, 613, 616, 401, 615, 128, 411, 140, 434, 142, 492, 169, 569, 273, 283, 561, 170, 174, 500, 159, 143, 381, 151, 141, 104, 103, 326, 323, 334],
      [411, 414, 615],
      [618, 422],
      [600, 597, 618, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 324, 326, 330, 333, 68, 109, 369, 370, 323, 335, 484, 350, 440, 343, 396, 108, 391]
    ] (by decide +kernel)

private theorem block621 {env : Nat → Bool}
    (prior : PrefixSat database env 621) : PrefixSat database env 629 :=
  Rup.checkBlock_sound prior
    [
      [600, 618, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 68, 92, 335, 337, 350, 111, 364, 388, 484, 398, 440],
      [600, 597, 375, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 330, 333, 370, 323, 350, 45, 335],
      [600, 401, 400, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 365, 620, 110, 338, 341, 354, 622, 325, 68, 621, 335, 344, 351],
      [600, 230, 194, 191, 192, 196, 188, 189, 7, 153, 156, 174, 225, 8, 203, 217, 208, 206, 210, 142, 170, 159, 145, 150, 151, 137, 104, 100, 326],
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 7, 153, 624, 166, 140, 162, 60, 150, 152, 160, 33, 155],
      [600, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 365, 387, 611, 111, 354, 336, 337, 350, 91, 370, 323, 332],
      [597, 600, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 625, 283, 569, 400, 626, 623, 620, 389, 609, 622, 109, 325],
      [597, 601, 600, 618, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 365, 354, 627, 375, 331, 625, 283, 569, 622, 325, 68, 109, 335, 337, 389, 350, 364, 370, 484, 332, 435, 440, 323, 415, 398, 73, 408, 388, 123]
    ] (by decide +kernel)

private theorem block629 {env : Nat → Bool}
    (prior : PrefixSat database env 629) : PrefixSat database env 637 :=
  Rup.checkBlock_sound prior
    [
      [597, 600, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 625, 283, 569, 329, 365, 354, 628, 324, 326, 620, 333, 68, 386, 323, 337, 73],
      [597, 600, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 625, 283, 569, 611, 612, 620, 604],
      [597, 600, 601, 630, 629, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 625, 283, 569, 620, 395, 622, 389, 325, 109],
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 205, 210, 220, 204, 68, 109, 92, 335, 391, 351, 24, 344, 338],
      [597, 600, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 329, 365, 630, 629, 393, 631, 386, 387, 632, 325, 326, 622],
      [597, 600, 633, 339, 341, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 375, 331, 325, 326, 622],
      [600, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 7, 153, 365, 633, 339, 341, 354, 634, 68, 335, 350, 351, 364, 370, 342, 344, 332, 330, 340, 92, 323, 324, 110, 105, 386, 103, 108, 150, 139, 390, 159, 142, 395, 170, 283, 569, 484, 621, 435, 402, 418],
      [194, 191, 192, 196, 188, 189, 7, 153, 166, 162, 150, 152, 159, 160, 170, 155, 142, 33, 140]
    ] (by decide +kernel)

private theorem block637 {env : Nat → Bool}
    (prior : PrefixSat database env 637) : PrefixSat database env 645 :=
  Rup.checkBlock_sound prior
    [
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 210, 7, 153, 156, 174, 636, 60, 100, 140, 137, 145],
      [600, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 366, 352, 342, 345, 351, 108, 371, 323, 332],
      [600, 601, 618, 635, 637, 283, 569, 492, 434, 397, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 210, 394, 428, 499, 429, 395, 418, 389, 390, 638, 340, 110, 401, 402, 415, 406, 408, 404, 123, 388, 56],
      [601, 600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 387, 123, 408, 635, 637, 283, 569, 492, 208, 206, 110, 608, 401, 392, 415, 429],
      [601, 619, 600, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 329, 637, 283, 569, 505, 367, 68, 335, 639, 386, 387, 92, 123, 408, 640, 340, 345, 352, 356, 366, 337, 499, 111, 423, 400, 415],
      [600, 601, 618, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 220, 204, 68, 635, 206, 210, 13, 322, 329, 637, 283, 569, 492, 434, 393, 641, 109, 389, 391, 392, 395, 97, 428, 429, 386, 387, 640, 408, 499, 415, 92, 338, 366, 400, 344, 355, 111, 337],
      [600, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 642, 324, 330, 68, 335, 351, 371, 7, 153, 156, 499, 569, 283, 174, 636, 60, 140, 142, 145, 169, 170, 136, 273, 157, 561, 155, 506, 101, 372, 337, 355],
      [600, 618, 619, 601, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 642, 324, 330, 68, 335, 7, 153, 156, 342, 643, 423, 428, 418, 392, 394, 389, 390, 386, 387, 92, 26, 345, 402, 352, 111, 372, 337, 505, 356, 569, 373, 283, 511, 636, 561, 60, 273, 140, 169, 142]
    ] (by decide +kernel)

private theorem block645 {env : Nat → Bool}
    (prior : PrefixSat database env 645) : PrefixSat database env 653 :=
  Rup.checkBlock_sound prior
    [
      [600, 601, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 7, 153, 156, 282, 273, 636, 169, 60, 142, 140],
      [194, 191, 192, 196, 188, 189, 7, 153, 156, 165, 169, 157, 159, 142, 155, 151, 140, 33],
      [600, 644, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 392, 394, 389, 608, 109, 340],
      [600, 618, 601, 645, 561, 647, 428, 506, 643, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 642, 324, 330, 7, 153, 156, 371, 499, 569, 377, 283, 331, 333, 174, 636, 625, 323, 143, 60, 339, 141, 344, 103],
      [600, 142, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 7, 153, 156, 174, 170, 145, 157, 136, 155, 101],
      [600, 618, 230, 194, 191, 225, 196, 188, 192, 189, 8, 203, 217, 208, 206, 92, 386, 647, 428, 642, 324, 635, 220, 204, 205, 210, 13, 492, 499, 434, 376, 395, 333, 390, 323, 108],
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 636, 649, 60, 140],
      [600, 601, 618, 648, 647, 428, 643, 642, 324, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 220, 204, 68, 335, 635, 206, 210, 13, 350, 354, 337, 651, 283, 569, 492, 499, 650, 434, 376, 344, 333, 339, 323, 109, 73, 389, 386, 395]
    ] (by decide +kernel)

private theorem block653 {env : Nat → Bool}
    (prior : PrefixSat database env 653) : PrefixSat database env 661 :=
  Rup.checkBlock_sound prior
    [
      [600, 635, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 210, 652, 341, 611, 617, 339, 395, 109, 389],
      [600, 618, 597, 601, 653, 645, 561, 635, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 7, 153, 156, 343, 611, 617, 394, 395, 428, 389, 390, 609, 506, 108, 326, 323, 334, 381, 382, 499, 353, 569, 283, 174, 636, 651, 60, 337, 140, 127, 145, 136],
      [600, 654, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 7, 153, 156, 174, 636, 651, 625, 60, 331, 140, 377, 145, 354, 136, 337, 127],
      [600, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 205, 7, 153, 119, 127, 125, 151, 403, 159, 409, 175, 133, 147, 138],
      [600, 618, 601, 635, 428, 491, 576, 292, 645, 561, 506, 339, 338, 654, 653, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 389, 390, 655, 283, 569, 492, 499, 429, 412, 656, 335, 350, 376, 331, 326, 110, 97, 401, 408, 415],
      [600, 618, 601, 654, 653, 645, 561, 635, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 434, 613, 492, 500, 326, 569, 331, 283, 376, 651, 350, 336],
      [600, 618, 601, 597, 658, 393, 339, 338, 654, 653, 645, 561, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 392, 395, 428, 386, 387, 640, 506, 24, 326, 391, 331, 655, 283, 569, 499, 381, 376, 334, 350, 323, 336, 73],
      [338, 659, 608, 657, 394]
    ] (by decide +kernel)

private theorem block661 {env : Nat → Bool}
    (prior : PrefixSat database env 661) : PrefixSat database env 669 :=
  Rup.checkBlock_sound prior
    [
      [600, 597, 381, 660, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 331, 334, 376, 323, 347, 108, 344],
      [600, 618, 428, 390, 389, 653, 635, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 210, 492, 499, 434, 429, 397, 418, 661, 326, 110, 401, 402, 415, 406, 408, 404, 123, 56, 388],
      [600, 654, 653, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 7, 153, 156, 174, 636, 637, 651, 60, 326, 140, 331, 145, 377, 136, 354, 127, 337],
      [618, 601, 635, 389, 645, 561, 428, 506, 663, 283, 569, 492, 429, 412, 662, 491, 576, 292, 390, 654, 347, 350, 342, 335, 340, 656],
      [600, 618, 601, 390, 389, 660, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 653, 325, 330, 645, 561, 428, 506, 663, 283, 569, 499, 371, 661, 326, 664, 376, 333, 323, 108, 45, 344, 335, 351],
      [600, 601, 390, 665, 394, 387, 389, 386, 26, 401, 660, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 653, 325, 330, 331, 333, 326, 323, 637, 123, 108, 45, 283, 408, 344, 335, 569, 415, 351, 423, 371, 499],
      [619, 601, 335, 645, 561, 511, 378, 355, 351, 337, 377, 651, 505, 283, 569],
      [600, 619, 666, 654, 335, 350, 376, 390, 665, 394, 387, 389, 386, 26, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 205, 505, 499, 377, 423, 354, 418, 337, 402, 111]
    ] (by decide +kernel)

private theorem block669 {env : Nat → Bool}
    (prior : PrefixSat database env 669) : PrefixSat database env 677 :=
  Rup.checkBlock_sound prior
    [
      [600, 619, 601, 666, 665, 394, 608, 390, 660, 654, 645, 561, 511, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 667, 342, 344, 340, 108, 323, 668, 569, 283, 651, 625, 337, 334, 354, 383],
      [600, 601, 653, 635, 225, 230, 196, 188, 194, 191, 192, 189, 8, 203, 217, 208, 206, 205, 210, 7, 153, 389, 390, 665, 394, 386, 387, 26, 401, 669, 119, 127, 125, 151, 136, 403, 159, 144, 406, 170, 415, 283, 423, 569, 492, 499, 424, 661, 416, 326, 409, 123],
      [600, 618, 597, 670, 392, 428, 660, 654, 653, 325, 635, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 492, 499, 434, 381, 395, 387, 91, 323, 333, 334, 376, 326, 347, 350, 640, 342, 344, 336, 340, 20],
      [600, 618, 645, 561, 670, 392, 428, 506, 660, 654, 653, 225, 220, 230, 196, 188, 194, 191, 192, 189, 8, 204, 203, 217, 208, 205, 206, 210, 13, 322, 7, 153, 156, 174, 636, 637, 651, 143, 60, 326, 336, 141, 331, 350, 377, 382, 351, 334, 344, 323, 103],
      [600, 601, 618, 225, 230, 220, 194, 196, 191, 192, 188, 189, 8, 203, 204, 217, 208, 210, 205, 206, 13, 322, 635, 653, 325, 330, 654, 670, 392, 428, 672, 283, 569, 492, 499, 671, 434, 429, 371, 395, 354, 386, 387, 337, 111, 124, 400, 404, 415, 406],
      [619, 598, 461],
      [674, 594],
      [618, 423, 428, 392, 394, 389, 390, 386, 387, 26, 78, 401, 408, 415]
    ] (by decide +kernel)

private theorem block677 {env : Nat → Bool}
    (prior : PrefixSat database env 677) : PrefixSat database env 685 :=
  Rup.checkBlock_sound prior
    [
      [226, 232, 275, 646],
      [202, 206, 208, 221, 218, 204, 209, 43, 207],
      [164, 168, 156, 144, 153, 137, 126],
      [673, 600, 284, 178, 156, 158, 153, 154, 150, 151, 126, 3, 4, 137, 139, 189, 146, 145, 141, 173, 83, 275, 192, 236, 197],
      [673, 600, 284, 174, 144, 145, 170, 169, 139, 140, 157, 275, 117, 236, 189, 199, 197, 190, 191, 192, 83, 154, 155, 159, 34, 150],
      [678, 204, 67],
      [600, 236, 199, 189, 190, 196, 197, 231, 191, 192, 220, 682, 9, 113, 203, 404, 217, 409, 208, 416, 205, 400, 111],
      [600, 126, 153, 236, 683, 108, 117, 678, 140, 142, 170, 159, 150, 100, 192, 194, 197, 231, 188, 220, 682]
    ] (by decide +kernel)

private theorem block685 {env : Nat → Bool}
    (prior : PrefixSat database env 685) : PrefixSat database env 693 :=
  Rup.checkBlock_sound prior
    [
      [673, 390, 680, 679, 266, 677, 389, 284, 78, 681, 137, 126, 153, 684, 275, 165, 169, 157, 159, 142, 155, 150, 151, 139, 140, 2],
      [153, 165, 169, 157, 159, 142, 155, 150, 151, 139, 140, 2],
      [347, 350, 344, 335, 339, 49],
      [338, 339, 24],
      [164, 168, 156, 158, 142, 154, 150, 151, 139, 140, 2],
      [689, 673, 264],
      [690, 561],
      [691, 619, 511]
    ] (by decide +kernel)

private theorem block693 {env : Nat → Bool}
    (prior : PrefixSat database env 693) : PrefixSat database env 701 :=
  Rup.checkBlock_sound prior
    [
      [195, 110, 192, 193, 194, 197, 111, 233, 188, 205, 67, 211, 204, 222],
      [192, 193, 194, 111, 233, 207, 219, 212],
      [689, 202, 218, 267, 233, 232, 222, 276, 204, 169, 131, 158, 150],
      [689, 202, 267, 195, 693, 206, 211, 694, 135, 140, 142, 695, 646, 636, 276, 131, 227, 204, 222],
      [689, 267, 202, 210, 217, 243, 238, 237, 221, 218, 276, 204, 211, 165, 131, 205, 206, 161, 152, 111, 67, 85, 191, 190, 200],
      [689, 202, 267, 697, 693, 696, 206, 285, 211, 226, 218],
      [689, 267, 227, 233, 276, 646],
      [165, 161, 150, 152, 158, 169, 142, 144, 139, 140, 136, 137, 0]
    ] (by decide +kernel)

private theorem block701 {env : Nat → Bool}
    (prior : PrefixSat database env 701) : PrefixSat database env 709 :=
  Rup.checkBlock_sound prior
    [
      [336, 350, 327, 365, 370, 354, 330, 337, 322, 102],
      [336, 350, 376, 333, 321, 323, 330, 107, 371, 337, 354],
      [618, 428, 392, 394, 608, 386, 336, 327, 366, 352, 702, 115, 340, 342, 345, 351, 676, 371, 326, 328],
      [600, 188, 242, 198, 192, 193, 197, 200, 237, 190, 217, 60, 210],
      [140, 139, 156, 158, 154, 151, 2],
      [597, 381, 321, 331, 334, 376, 323, 353, 102, 337],
      [619, 498, 371, 353, 354, 370, 343, 491, 676],
      [619, 597, 498, 706, 336, 321, 325, 330, 326, 707, 337, 102, 323, 333, 375, 376, 491, 350, 676, 343]
    ] (by decide +kernel)

private theorem block709 {env : Nat → Bool}
    (prior : PrefixSat database env 709) : PrefixSat database env 717 :=
  Rup.checkBlock_sound prior
    [
      [153, 154, 132, 204, 107, 121, 323],
      [205, 211, 219, 218, 212, 238, 207, 195, 110, 84, 193],
      [194, 196, 191, 192, 188, 189, 8],
      [597, 375, 322, 333, 323, 67, 330, 103, 336, 370, 343, 350],
      [392, 394, 608],
      [359, 386, 387, 611, 118, 336, 351, 350, 364, 329, 321, 103, 49, 344, 339],
      [173, 700, 100, 137, 144, 145, 169, 705],
      [38, 61, 155]
    ] (by decide +kernel)

private theorem block717 {env : Nat → Bool}
    (prior : PrefixSat database env 717) : PrefixSat database env 725 :=
  Rup.checkBlock_sound prior
    [
      [165, 156, 159, 169, 151, 144, 81, 137],
      [103, 115, 344, 339],
      [336, 325, 371, 351, 718, 706, 326, 89, 339, 341, 350, 354, 376, 337, 333, 102, 323],
      [619, 618, 505, 700, 717, 153, 154, 4, 84, 151, 325, 158, 330, 169, 372, 142, 144, 140, 136, 137, 101, 719, 499, 423, 428, 392, 394, 713, 389, 390, 386, 387, 127, 26, 337, 401, 355, 415, 342, 408, 340, 133],
      [619, 597, 618, 490, 375, 331, 325, 326, 330, 369, 370, 482, 347, 428, 676, 713, 344, 338],
      [153, 686, 156],
      [722, 700, 156, 158, 154, 151, 4],
      [689, 619, 597, 618, 196, 700, 722, 84, 721, 582, 267, 723, 169, 142, 144, 140, 136, 60, 211, 218, 238, 232, 197, 266, 192, 576, 715, 498, 326, 331, 375, 376, 491, 428, 392, 394, 389, 611, 127, 350, 335]
    ] (by decide +kernel)

private theorem block725 {env : Nat → Bool}
    (prior : PrefixSat database env 725) : PrefixSat database env 733 :=
  Rup.checkBlock_sound prior
    [
      [335, 350, 382, 338, 331, 334, 377, 354, 351, 337, 342, 344, 340, 120, 73, 323],
      [673, 618, 600, 619, 325, 330, 137, 136, 274, 569, 505, 428, 392, 394, 713, 389, 386, 611, 338, 127, 335, 725, 326, 100, 676, 192, 344, 197, 351, 236, 371, 275, 498, 576],
      [392, 394, 713, 389, 386, 611, 338, 127, 354, 335, 337, 350, 351, 376, 342, 344, 333, 340, 120, 73, 323],
      [335, 338, 344, 351, 327, 366, 371, 352, 355, 330, 345, 337, 321, 340, 73],
      [600, 689, 673, 274, 646, 265, 231, 236, 325, 328, 330, 326, 322, 715, 192, 197, 188, 189, 40, 63, 202, 210, 217],
      [722, 188, 189, 34, 723, 139, 169, 142],
      [353, 355, 382, 718, 334, 321, 323, 331, 377, 354, 343, 611, 120, 395, 389],
      [689, 600, 691, 618, 265, 236, 730, 197, 192, 715, 326, 646, 231, 214, 729, 372, 722, 165, 723, 169, 142, 144, 139, 140, 136, 137, 0, 60, 151, 210, 211, 159, 217, 205, 154, 202, 203, 101, 336, 719, 500, 434, 731, 337, 102, 127, 322, 389, 331, 395, 377, 611, 351, 350, 718, 382, 323, 334]
    ] (by decide +kernel)

private theorem block733 {env : Nat → Bool}
    (prior : PrefixSat database env 733) : PrefixSat database env 741 :=
  Rup.checkBlock_sound prior
    [
      [673, 153, 156, 611, 387, 175, 174, 157, 284, 155, 576, 106, 491, 336, 370, 350],
      [342, 387, 386, 688, 25, 344, 340, 92, 51, 326],
      [418, 401, 402, 415, 56, 406, 404],
      [321, 406, 403, 408, 324, 333, 331, 323, 326, 112, 42, 114, 204, 210, 221],
      [618, 689, 324, 333, 404, 403, 335, 350, 338, 713, 428, 339, 321, 323, 330, 331, 98, 370, 326, 337, 491, 114, 42, 354, 576, 210, 202, 371, 266, 677, 221, 217, 499, 204, 569, 711, 265, 231],
      [618, 673, 406, 403, 408, 192, 191, 324, 327, 338, 713, 428, 339, 611, 387, 386, 73, 135, 130, 337, 140, 151, 354, 142, 158, 365, 169, 491, 274, 576, 569, 284, 499, 170, 174, 371, 159, 143, 328, 153, 141, 326, 84],
      [618, 691, 611, 335, 350, 191, 338, 713, 428, 506, 339, 386, 406, 404, 738, 737, 377, 376, 354, 500, 337, 429, 79, 735],
      [220, 202, 204, 217, 208, 210, 205, 114, 41, 326, 321, 331]
    ] (by decide +kernel)

private theorem block741 {env : Nat → Bool}
    (prior : PrefixSat database env 741) : PrefixSat database env 749 :=
  Rup.checkBlock_sound prior
    [
      [618, 691, 673, 689, 600, 192, 191, 338, 713, 428, 506, 339, 500, 499, 429, 569, 412, 415, 274, 265, 407, 400, 646, 700, 722, 236, 56, 231, 199, 405, 740, 36, 122, 190, 732],
      [611, 386, 328, 331, 371, 321, 354, 73, 337],
      [611, 335, 350, 370, 332, 386, 322, 323, 329, 73, 365, 337, 354],
      [691, 673, 325, 327, 365, 500, 492, 371, 569, 274, 729, 700],
      [691, 618, 673, 689, 600, 386, 387, 688, 744, 434, 393, 391, 338, 713, 428, 506, 377, 274, 265, 700, 730, 236, 729, 197, 371, 192, 715, 739, 741],
      [208, 210, 205, 14],
      [689, 194, 266, 237, 231, 197, 275, 700, 730],
      [691, 689, 600, 618, 338, 713, 428, 325, 327, 365, 491, 576, 266, 242, 506, 377, 386, 387, 688, 339, 744, 434, 429, 393, 391, 735, 745, 569, 499, 742, 371, 326, 330, 110, 321, 192, 200, 747, 322, 746, 214, 217, 202, 203, 40, 11, 190, 211, 89, 205]
    ] (by decide +kernel)

private theorem block749 {env : Nat → Bool}
    (prior : PrefixSat database env 749) : PrefixSat database env 757 :=
  Rup.checkBlock_sound prior
    [
      [689, 600, 195, 236, 266, 275, 242, 165, 700, 722, 198, 188, 189, 5, 723, 154, 169, 159, 142, 144, 151, 139, 140, 136, 1],
      [700, 722, 723, 169, 142, 144, 139, 136, 32],
      [619, 618, 498, 361, 356, 345, 339, 340, 344, 713, 355, 428, 360, 491],
      [191, 194, 232, 205, 208, 218, 217, 209, 237, 207, 195, 105, 193],
      [131, 123, 404, 409],
      [167, 150, 163, 160, 152, 171, 142, 144, 139, 140, 136, 137, 0],
      [598, 618, 390, 395, 434, 464, 473, 440, 358, 396, 350, 391, 336, 94],
      [348, 342, 345, 351, 19, 336]
    ] (by decide +kernel)

private theorem block757 {env : Nat → Bool}
    (prior : PrefixSat database env 757) : PrefixSat database env 765 :=
  Rup.checkBlock_sound prior
    [
      [341, 347, 350, 344, 336, 19],
      [157, 166, 170, 160, 142, 144, 151, 139, 140, 136, 1],
      [619, 597, 618, 481, 363, 364, 472, 347, 428, 676, 344, 713, 338],
      [205, 211, 222, 228, 233, 223, 194, 212, 191, 207, 92],
      [322, 321, 120, 130, 152],
      [689, 269, 194, 234, 240, 278, 197, 188, 189, 750],
      [341, 757, 350, 335],
      [618, 440, 397, 398, 435, 390, 415, 77, 400]
    ] (by decide +kernel)

private theorem block765 {env : Nat → Bool}
    (prior : PrefixSat database env 765) : PrefixSat database env 773 :=
  Rup.checkBlock_sound prior
    [
      [205, 211, 218, 219, 232, 212, 194, 207, 191, 42],
      [597, 210, 217, 231, 275, 576, 322, 329, 363, 325, 324, 473, 483, 582, 369, 364, 276, 332, 763, 232, 323, 339, 218, 47, 211, 205],
      [618, 597, 713, 428, 210, 217, 231, 275, 576, 491, 369, 370, 482, 350, 582, 336, 276, 232, 237, 218, 195, 211, 205, 206, 111, 110, 193],
      [618, 713, 766, 429, 412, 407, 434, 393, 325, 324, 406, 415, 409, 400, 401, 77, 390, 391, 395, 387, 611, 767, 29, 332, 405, 323, 99],
      [768, 323, 403, 99],
      [611, 387, 325, 324, 17, 16, 99, 336, 205, 403, 350, 211, 409, 358, 218, 412, 232, 429, 276, 473, 582],
      [597, 363, 611, 387, 401, 400, 210, 217, 231, 275, 576, 473, 483, 582, 364, 276, 350, 232, 237, 336, 218, 195, 211, 205, 206, 111, 110, 193],
      [618, 387, 386, 401, 400, 713, 711, 325, 324, 77, 769, 112, 770, 321, 329, 771, 434, 429, 393, 412, 391, 409, 56, 404]
    ] (by decide +kernel)

private theorem block773 {env : Nat → Bool}
    (prior : PrefixSat database env 773) : PrefixSat database env 781 :=
  Rup.checkBlock_sound prior
    [
      [618, 335, 350, 401, 400, 210, 217, 231, 275, 576, 713, 428, 491, 365, 364, 354, 482, 337, 582, 276, 232, 237, 218, 195, 211, 205, 206, 111, 110, 193],
      [618, 401, 400, 713, 428, 711, 325, 324, 387, 611, 767, 332, 772, 773, 329, 321, 322, 16, 17, 205, 337, 211, 354, 218, 359, 232, 482, 276, 582],
      [618, 353, 354, 358, 343, 473, 75, 434, 389, 395],
      [598, 618, 713, 428, 325, 324, 321, 322, 16, 17, 205, 336, 211, 218, 232, 276, 582, 464, 482, 440, 359, 396, 351, 775, 337, 77, 49, 391, 339, 75, 344],
      [597, 618, 210, 217, 231, 275, 576, 776, 329, 363, 474, 440, 396, 325, 324, 77, 390, 391, 395, 434, 473, 483, 766, 582, 364, 75, 276, 343, 232, 237, 350, 218, 195, 336, 211, 205, 206, 111, 110, 193],
      [210, 217, 711, 232, 237, 218, 211, 205, 206, 89, 110, 189, 192, 197],
      [597, 618, 774, 401, 400, 713, 428, 711, 325, 324, 776, 329, 363, 759, 587, 277, 233, 219, 212, 777, 773, 341, 343, 339, 778, 276, 582, 482, 473, 369, 364, 434, 332, 353, 395, 337, 390, 48, 93, 323, 207, 70],
      [597, 369, 332, 70, 321, 323, 329, 48, 364, 343, 350]
    ] (by decide +kernel)

private theorem block781 {env : Nat → Bool}
    (prior : PrefixSat database env 781) : PrefixSat database env 789 :=
  Rup.checkBlock_sound prior
    [
      [335, 337, 780],
      [618, 774, 440, 396, 779, 615, 400, 711, 325, 77, 764, 390, 391, 388, 395, 56, 434, 435, 404, 766, 412, 409, 112],
      [325, 324, 472, 759, 358, 329, 353, 321, 322, 337, 17],
      [397, 395, 388, 389, 390, 27],
      [597, 711, 210, 217, 231, 275, 576, 483, 325, 324, 363, 364, 473, 763, 582, 339, 276, 778],
      [598, 711, 210, 217, 231, 325, 324, 463, 785, 587, 329, 277, 294, 321, 322, 233, 16, 17, 219, 205, 336, 212, 211, 207, 218, 110, 232, 238, 192, 276, 286, 195, 197, 582, 193, 188, 473, 64, 358, 350, 343, 88, 155, 754, 758],
      [321, 324, 325, 322, 17, 336, 353, 763, 350, 337, 339, 343, 49, 92, 388],
      [600, 236]
    ] (by decide +kernel)

private theorem block789 {env : Nat → Bool}
    (prior : PrefixSat database env 789) : PrefixSat database env 797 :=
  Rup.checkBlock_sound prior
    [
      [600, 242],
      [600, 248],
      [689, 265],
      [689, 266],
      [689, 267],
      [689, 268],
      [689, 269],
      [673, 274]
    ] (by decide +kernel)

private theorem block797 {env : Nat → Bool}
    (prior : PrefixSat database env 797) : PrefixSat database env 805 :=
  Rup.checkBlock_sound prior
    [
      [675, 279],
      [673, 284],
      [601, 292],
      [673, 293],
      [673, 301],
      [597, 363],
      [597, 369],
      [597, 375]
    ] (by decide +kernel)

private theorem block805 {env : Nat → Bool}
    (prior : PrefixSat database env 805) : PrefixSat database env 813 :=
  Rup.checkBlock_sound prior
    [
      [692, 378],
      [597, 381],
      [692, 383],
      [618, 428],
      [618, 434],
      [618, 440],
      [618, 446],
      [598, 462]
    ] (by decide +kernel)

private theorem block813 {env : Nat → Bool}
    (prior : PrefixSat database env 813) : PrefixSat database env 821 :=
  Rup.checkBlock_sound prior
    [
      [598, 463],
      [598, 464],
      [598, 465],
      [619, 471],
      [619, 481],
      [619, 490],
      [619, 498],
      [691, 500]
    ] (by decide +kernel)

private theorem block821 {env : Nat → Bool}
    (prior : PrefixSat database env 821) : PrefixSat database env 829 :=
  Rup.checkBlock_sound prior
    [
      [619, 505],
      [691, 506],
      [754, 758],
      [713, 808, 711, 324, 325, 322, 321, 16, 205, 211, 218, 232, 276, 582, 482, 359, 812, 591, 295, 17, 277, 286, 233, 238, 219, 195, 212, 207, 110, 192, 193, 197, 188, 64, 154, 156, 174, 143, 823, 155, 710, 88, 141, 343, 102, 354, 337],
      [786, 809, 397, 713, 429, 808, 711, 325, 324, 321, 322, 16, 205, 211, 218, 232, 276, 582, 814, 824, 587, 472, 783, 358, 782, 763, 415, 339, 408, 49, 112, 388],
      [700, 165, 156, 159, 169, 151, 142, 144, 139, 140, 136, 1],
      [205, 211, 218, 713, 808, 325, 324, 121, 339, 763, 344, 364, 482, 582, 793, 699, 238, 219, 195, 212, 207, 110, 88, 193],
      [401, 713, 809, 429, 397, 415, 406, 404, 131, 387, 388, 395, 735, 389]
    ] (by decide +kernel)

private theorem block829 {env : Nat → Bool}
    (prior : PrefixSat database env 829) : PrefixSat database env 837 :=
  Rup.checkBlock_sound prior
    [
      [700, 173, 144, 145, 169, 705],
      [325, 324, 335, 336, 18],
      [203, 218, 238, 802, 194, 197, 233, 232, 189, 222, 276, 204, 582, 482, 473, 364, 809, 350, 343, 611, 108, 395, 390],
      [802, 482, 473, 364, 809, 350, 343, 611, 108, 395, 390],
      [226, 275, 576, 491, 365, 351, 188, 189, 7, 153, 156, 832, 582, 285, 276, 174, 232, 636, 105, 100, 338, 137, 344, 145, 103, 139],
      [324, 759, 587, 277, 238, 199, 802, 830, 325, 833, 196, 232, 286, 276, 166, 582, 482, 473, 832, 364, 190, 763, 38, 338, 153, 713, 110, 105, 162, 429, 401, 152, 415, 130, 408],
      [830, 324, 759, 587, 277, 831, 192, 191, 203, 218, 325, 834, 204, 222, 227, 699, 233, 286, 582, 636, 482, 105, 364, 338, 763],
      [205, 211, 324, 759, 587, 277, 228, 203, 830, 835, 207, 212, 219, 223, 699, 233, 204, 582, 196, 832, 189]
    ] (by decide +kernel)

private theorem block837 {env : Nat → Bool}
    (prior : PrefixSat database env 837) : PrefixSat database env 845 :=
  Rup.checkBlock_sound prior
    [
      [205, 203, 830, 324, 211, 218, 226, 275, 576, 819, 366, 352, 836, 808, 676, 394, 713, 345, 386, 387, 338, 340, 49, 344, 355, 351, 337, 365, 73, 818, 207, 582, 212, 699, 219],
      [699, 800, 203, 218, 222, 226, 232, 204, 285, 194, 196, 636, 132, 823, 191, 188, 36, 155],
      [796, 569, 821, 367, 423, 808, 394, 386, 387, 392, 389, 390, 26, 401, 415, 406, 403, 408, 418, 402, 713, 324, 676, 194, 196, 191, 192, 189, 123, 837, 111, 97, 125, 337, 340, 356, 345],
      [203, 217, 231, 275, 576, 491, 365, 353, 354, 364, 343, 611, 482, 483, 582, 809, 276, 395, 232, 390, 221, 108, 204],
      [784, 387],
      [343, 350, 364, 808, 491, 483, 365, 429, 351, 735, 344, 338],
      [808, 499, 366, 352, 345, 339, 340, 344, 735, 351, 429, 365, 492],
      [390, 389, 325, 324, 109, 114, 188, 403, 196, 409, 231, 97, 217, 205, 208]
    ] (by decide +kernel)

private theorem block845 {env : Nat → Bool}
    (prior : PrefixSat database env 845) : PrefixSat database env 853 :=
  Rup.checkBlock_sound prior
    [
      [792, 677, 215, 212, 749, 205, 207, 211, 214, 218, 203, 711, 231, 275, 715, 192, 193, 747],
      [192, 700, 195, 197, 193, 730],
      [342, 351, 321, 329, 366, 371, 352, 332, 345, 323, 69],
      [329, 423, 808, 676, 392, 394, 345, 389, 390, 386, 387, 352, 26, 366, 372, 401, 819, 330, 415, 576, 325, 406, 408, 404, 123, 131, 189, 700, 197, 275, 788],
      [321, 329, 819, 365, 371, 491, 332, 808, 323, 394, 107, 386],
      [392, 713, 390, 340, 93],
      [199, 189, 190, 197, 40, 191],
      [151, 159, 166, 170, 162, 144, 152, 137, 100]
    ] (by decide +kernel)

private theorem block853 {env : Nat → Bool}
    (prior : PrefixSat database env 853) : PrefixSat database env 861 :=
  Rup.checkBlock_sound prior
    [
      [153, 151, 159, 722, 276, 800, 788, 237, 285, 214, 823, 170, 211, 155, 144, 206, 136, 852, 101, 193],
      [189, 199, 197, 190, 191, 192, 67, 9, 206, 202, 211, 218],
      [327, 329, 325, 322, 16],
      [353, 354, 364, 341, 611, 483, 339, 809, 93, 395, 390],
      [47, 71, 340],
      [802, 482, 473, 364, 809, 763, 350, 339, 611, 93, 395, 390],
      [800, 711, 43, 70, 206, 211, 214, 231, 285, 823, 89, 189, 793, 243, 198, 93, 390, 395, 50, 810, 435, 398, 396, 412, 388, 391, 78, 408, 409, 415, 403, 404, 400, 401, 111, 121, 698, 193, 155, 65],
      [855, 830, 325, 93, 390, 392, 808, 858, 582, 47, 89, 802, 43, 353, 763, 350, 337, 338, 343, 611, 70, 206, 211, 214, 859, 474, 576, 792, 677, 237, 854]
    ] (by decide +kernel)

private theorem block861 {env : Nat → Bool}
    (prior : PrefixSat database env 861) : PrefixSat database env 869 :=
  Rup.checkBlock_sound prior
    [
      [792, 677, 189, 214, 218, 231, 237, 202, 275, 199, 197, 700, 722, 190, 191, 36],
      [189, 711, 199, 197, 190, 191, 192, 9, 715, 202, 275, 217, 231],
      [826, 829, 154, 137, 115],
      [711, 231, 214, 788, 199, 89, 43, 190, 211, 64, 206],
      [711, 231, 214, 209, 788, 199, 205, 207, 211, 64, 188, 190, 197, 37, 192],
      [343, 821, 372, 355, 354, 344, 371, 338, 499, 713, 808],
      [115, 137, 144, 170, 161, 43, 821, 5, 150, 152, 158, 104, 174, 326, 147, 145, 328, 138, 139, 140, 101, 103, 336, 343, 350, 866, 337, 102, 322, 331, 377, 376, 351, 499, 344, 808, 338, 713],
      [115, 137, 144, 170, 867, 153, 156, 159, 174, 150, 145, 60, 140]
    ] (by decide +kernel)

private theorem block869 {env : Nat → Bool}
    (prior : PrefixSat database env 869) : PrefixSat database env 877 :=
  Rup.checkBlock_sound prior
    [
      [156, 174, 144, 145, 170, 140, 159, 60, 150],
      [166, 156, 162, 174, 143, 869, 137, 58, 81, 141, 152, 60],
      [58, 81, 139, 152, 142, 161, 170],
      [339, 344, 351, 377, 324, 330, 331, 372, 326, 352, 116, 345, 340],
      [821, 749, 798, 43, 41, 324, 192, 193, 327, 197, 367, 188, 868, 870, 153, 5, 150, 158, 174, 147, 871, 137, 138, 145, 101, 139, 140, 336, 103, 872, 322, 102, 337, 356, 866, 345, 328, 340, 326, 116],
      [713, 105, 808, 326, 499, 328, 371],
      [327, 367, 336, 352, 356, 372, 337, 330, 102, 322],
      [788, 64, 188, 197, 192, 865, 864, 105, 340]
    ] (by decide +kernel)

private theorem block877 {env : Nat → Bool}
    (prior : PrefixSat database env 877) : PrefixSat database env 885 :=
  Rup.checkBlock_sound prior
    [
      [788, 64, 188, 197, 192, 35, 151, 158, 174, 147, 191, 865, 821, 137, 138, 144, 145, 101, 170, 139, 140, 336, 161, 159, 103, 152, 153, 343, 65, 350, 325, 875, 345, 876, 326, 328, 866, 337, 127, 102, 389, 322, 392, 331, 808, 376, 499],
      [347, 713, 808, 499, 376, 328, 331, 370, 371, 322, 492, 351, 809, 336, 106, 94, 387, 389, 395],
      [325, 327, 35, 713, 808, 499, 366, 355, 878, 326, 852, 105, 153, 152, 161, 170, 142, 144, 139, 140, 136, 101, 337, 719, 102, 330, 322],
      [852, 100, 153, 152, 161, 170, 142, 144, 140, 136, 875, 101],
      [325, 821, 348, 880, 326, 328, 372, 371, 352, 499, 336, 808, 106, 394, 387],
      [35, 881, 339, 344, 345, 879, 340],
      [115, 339, 341, 35, 151, 158, 174, 143, 325, 882, 103, 108, 139, 141, 390, 142, 145, 392, 170, 136, 808, 161, 159, 101, 499, 152, 153, 336, 701, 100, 350, 492, 326, 376, 809, 331, 393, 322, 391, 120],
      [711, 231, 214, 788, 798, 865, 873, 211, 206, 64, 188, 197, 191, 192, 35, 151, 877, 883, 65, 15, 68, 153, 322, 852, 159, 324, 170, 330, 142, 144, 139, 136, 103, 101, 866, 337]
    ] (by decide +kernel)

private theorem block885 {env : Nat → Bool}
    (prior : PrefixSat database env 885) : PrefixSat database env 893 :=
  Rup.checkBlock_sound prior
    [
      [336, 337, 350, 102, 322, 331, 726, 376, 499],
      [331, 726, 376, 499],
      [343, 166, 162, 826, 821, 41, 8, 65, 62, 211, 188, 151, 152, 206, 159, 852, 170, 326, 142, 144, 328, 140, 372, 866, 885, 70, 339, 344, 347, 886, 322, 102, 335, 352, 351, 345, 874, 340],
      [166, 162, 887, 192, 197, 188, 38, 36, 206, 152, 211, 81, 869, 137],
      [798, 166, 162, 749, 191, 193, 197, 62, 188, 151, 152, 159, 170, 142, 144, 139, 136, 32],
      [798, 884, 154, 156, 174, 799, 823, 155, 711, 231, 214, 788, 889, 888, 103, 139, 142, 145, 170, 137, 159, 81, 151],
      [804, 137, 136, 82, 100, 322, 324, 331, 701, 326, 341, 116, 338],
      [67, 336, 151, 159, 170, 798, 576, 491, 136, 891, 152, 162, 171, 800, 582, 482, 832, 359, 327, 329, 325, 322, 116, 102, 338, 337, 341, 354]
    ] (by decide +kernel)

private theorem block893 {env : Nat → Bool}
    (prior : PrefixSat database env 893) : PrefixSat database env 901 :=
  Rup.checkBlock_sound prior
    [
      [108, 390, 392, 808, 103, 139, 142, 136, 151, 159, 191, 195, 197, 193, 188, 67, 336, 892, 141, 143, 175, 800, 582, 814, 482, 832, 810, 359, 327, 329, 351, 324, 325, 322, 342, 116, 72, 340, 387, 109, 396, 391],
      [819, 366, 336, 355, 351, 337, 365, 127, 491, 389, 808, 392],
      [206, 209, 211, 207, 41],
      [151, 166, 159, 162, 170, 152, 142, 32, 139],
      [823, 170, 155, 142, 58, 139],
      [39, 60, 193],
      [142, 170, 156, 159, 174, 151, 145, 81, 137],
      [189, 188, 153, 154, 5]
    ] (by decide +kernel)

private theorem block901 {env : Nat → Bool}
    (prior : PrefixSat database env 901) : PrefixSat database env 909 :=
  Rup.checkBlock_sound prior
    [
      [804, 82, 116, 323, 338, 332, 333, 370, 324, 763],
      [189, 188, 191, 192, 7],
      [205, 802, 189, 188, 750, 211, 222, 233, 277, 212, 587, 207, 817, 472, 364, 808, 392, 394, 389, 611, 127, 350, 335],
      [364, 347, 342, 803, 328, 802, 472, 759, 808, 326, 392, 713, 389, 340, 109],
      [392, 394, 389, 611, 127, 350, 335],
      [353, 127, 335, 337, 350, 341, 343, 338, 46, 52, 326, 388, 72],
      [327, 802, 189, 188, 750, 205, 208, 221, 232, 276, 582, 473, 809, 397, 393, 803, 364, 328, 330, 347, 322, 904, 587, 277, 233, 222, 209, 207, 906, 389, 391, 395, 386, 387, 611, 688, 350, 344, 336, 46, 72, 326],
      [327, 189, 188, 750, 205, 903, 208, 221, 232, 276, 582, 818, 365, 907, 817, 482, 587, 423, 808, 277, 392, 394, 233, 389, 390, 386, 387, 611, 222, 26, 354, 209, 401, 207, 415, 127, 406, 337, 404, 124]
    ] (by decide +kernel)

private theorem block909 {env : Nat → Bool}
    (prior : PrefixSat database env 909) : PrefixSat database env 917 :=
  Rup.checkBlock_sound prior
    [
      [406, 419, 819, 25, 26, 728, 401, 402, 96, 416, 415, 409, 423, 78, 491, 326, 370, 328],
      [321, 322, 14],
      [335, 350, 819, 371, 370, 354, 491, 337, 808, 392, 394, 390, 386, 124, 404, 387, 909],
      [327, 328, 330, 321, 322, 15, 746, 326, 221, 232, 276, 582, 818, 482, 365, 808, 676, 351, 713, 344, 338],
      [189, 188, 750, 220, 231, 275, 576, 483, 809, 424, 137, 136, 127, 335, 912, 911, 341, 611, 338, 339, 394, 133, 808, 429, 408, 491, 482, 412, 415, 804, 370, 582, 409, 400, 401, 353, 276, 404, 841, 337, 232, 237, 98, 111, 221, 195, 322, 193, 210, 331, 110, 109, 326],
      [189, 188, 750, 817, 587, 277, 327, 137, 913, 206, 208, 221, 232, 238, 276, 195, 582, 818, 482, 365, 423, 808, 418, 392, 394, 713, 390, 386, 387, 26, 401, 402, 415, 406, 408, 403, 133, 340, 342, 351, 335, 336, 125, 111, 193],
      [189, 188, 750, 220, 231, 275, 576, 137, 817, 483, 587, 809, 294, 393, 914, 389, 391, 392, 395, 808, 429, 386, 387, 611, 491, 482, 412, 582, 407, 276, 285, 232, 237, 823, 221, 195, 208, 210, 206, 910, 330, 370, 350, 335, 336, 126, 124, 155, 405, 106, 125, 193],
      [393, 347, 342, 389, 391, 395, 386, 387, 611, 350, 335, 336, 47, 124, 340, 405, 80, 99, 402]
    ] (by decide +kernel)

private theorem block917 {env : Nat → Bool}
    (prior : PrefixSat database env 917) : PrefixSat database env 925 :=
  Rup.checkBlock_sound prior
    [
      [353, 189, 188, 750, 905, 15, 746, 326, 221, 232, 276, 582, 473, 809, 429, 397, 412, 418, 407, 916, 127, 335, 337, 350, 341, 343, 338, 75, 52, 388],
      [353, 335, 337, 350, 341, 343, 338, 52, 48, 388, 326, 75],
      [341, 611, 338, 339, 395, 47, 390, 326, 74],
      [809, 713, 134, 429, 404, 412, 406, 407, 415, 405, 400, 401, 841, 99],
      [189, 188, 750, 136, 917, 206, 208, 221, 232, 276, 582, 473, 809, 397, 347, 342, 137, 918, 920, 340, 133, 47, 408, 326, 109, 211, 222, 233, 277, 587, 472, 423, 808, 415, 392, 394, 401, 390, 386, 387, 26],
      [327, 802, 137, 136, 189, 188, 750, 223, 908, 915, 803, 364, 328, 330, 347, 321, 322, 342, 917, 206, 208, 221, 232, 276, 582, 473, 809, 393, 921, 389, 391, 392, 395, 429, 387, 611, 350, 335, 920, 340, 133, 53, 408, 401, 415],
      [389, 392, 809, 429, 393, 395, 391, 386, 387, 53, 112, 401, 408, 415],
      [347, 342, 322, 321, 389, 392, 808, 472, 587, 137, 136, 189, 188, 750, 338, 340, 341, 115, 350, 154, 336, 70, 206, 208, 217, 231, 294, 923, 473, 582, 276, 285, 232, 823, 218, 155, 209, 896, 207, 81]
    ] (by decide +kernel)

private theorem block925 {env : Nat → Bool}
    (prior : PrefixSat database env 925) : PrefixSat database env 933 :=
  Rup.checkBlock_sound prior
    [
      [151, 159, 137, 136, 896, 897],
      [322, 321, 208, 746, 206],
      [823, 137, 189, 188, 115, 154, 925, 155, 81, 107, 205, 388, 211, 49, 104, 326],
      [389, 189, 188, 750, 926, 217, 231, 275, 576, 474, 810, 398, 322, 321, 136, 347, 924, 920, 473, 582, 800, 276, 232, 218, 209, 285, 483, 803, 328, 927, 339, 341, 344, 350, 336, 67, 48, 206, 207, 326, 211, 43],
      [802, 389, 392, 808, 472, 587, 137, 189, 188, 750, 321, 322, 926, 217, 231, 275, 576, 928, 294, 364, 483, 482, 809, 582, 395, 276, 285, 386, 232, 823, 107, 218, 153, 155, 209, 925, 64, 81, 207],
      [137, 189, 81, 188, 925, 154, 900, 871],
      [389, 392, 808, 803, 482, 582, 800, 930, 798, 285, 576, 231, 491, 483, 217, 804, 370, 809, 923, 210, 331, 347, 393, 395, 339, 342, 391, 387, 344, 340, 74, 72, 326],
      [803, 389, 392, 808, 136, 189, 188, 750, 931, 205, 208, 217, 231, 275, 576, 491, 483, 370, 809, 429, 923, 347, 395, 412, 342, 386, 340, 112, 134, 409, 404]
    ] (by decide +kernel)

private theorem block933 {env : Nat → Bool}
    (prior : PrefixSat database env 933) : PrefixSat database env 941 :=
  Rup.checkBlock_sound prior
    [
      [189, 188, 750, 392, 808, 803, 482, 582, 276, 232, 218, 209, 205, 207, 208, 217, 231, 275, 576, 491, 483, 804, 370, 809, 333, 395, 323, 611, 67, 350, 336],
      [389, 392, 808, 327, 188, 929, 330, 803, 482, 582, 800, 932, 933, 930, 798, 285, 576, 231, 491, 483, 217, 804, 370, 809, 208, 333, 395, 206, 323, 611, 67, 350, 336],
      [934, 335, 389, 392, 808, 322, 330, 803, 933, 482, 582, 800, 930, 798, 576, 491, 483, 370, 809, 350, 395, 611],
      [934, 335, 389, 392, 808, 482, 582, 800, 930, 798, 285, 576, 231, 491, 483, 217, 809, 926, 395, 330, 611, 370, 350],
      [935, 934, 335, 327, 189, 936, 803, 364, 328, 353, 350, 337, 341, 343, 338, 339, 48, 89, 326],
      [335, 327, 802, 189, 188, 750, 803, 364, 330, 353, 350, 321, 337, 611, 67, 395, 207, 809, 209, 473, 218, 582, 232, 276],
      [327, 189, 188, 750, 389, 392, 808, 934, 335, 935, 937, 205, 208, 217, 231, 275, 576, 491, 365, 351, 938, 482, 483, 582, 809, 276, 393, 395, 232, 391, 386, 387, 611, 218, 688, 354, 350, 209, 211, 344, 337, 370, 207, 72, 46, 328, 326],
      [189, 188, 750, 817, 587, 277, 233, 219, 205, 208, 217, 231, 294, 67, 207, 209, 212, 218, 232, 276, 286, 582, 823, 818, 482, 365, 808, 351, 392, 713, 342, 390, 340, 126, 115, 155]
    ] (by decide +kernel)

private theorem block941 {env : Nat → Bool}
    (prior : PrefixSat database env 941) : PrefixSat database env 949 :=
  Rup.checkBlock_sound prior
    [
      [189, 188, 750, 208, 217, 231, 275, 576, 819, 366, 355, 354, 342, 365, 818, 491, 582, 808, 276, 713, 232, 338, 340, 218, 344, 211, 676, 109, 326],
      [809, 341, 611, 338, 394, 395, 134, 429, 390, 404, 412, 406, 409, 415, 400, 401, 28],
      [335, 337, 940],
      [189, 188, 750, 205, 208, 217, 231, 275, 576, 483, 939, 327, 137, 136, 328, 330, 321, 322, 942, 941, 943, 127, 207, 209, 218, 232, 276, 582, 482, 423, 808, 392, 394, 390, 386, 387, 26, 112, 401, 408, 415],
      [189, 188, 750, 817, 587, 277, 233, 219, 209, 212, 218, 232, 276, 582, 818, 482, 721, 370, 808, 109, 347, 713, 340, 342],
      [944, 189, 188, 750, 205, 208, 217, 231, 275, 576, 483, 424, 939, 327, 137, 136, 127, 911, 943, 611, 942, 394, 323, 808, 333, 491, 804],
      [944, 189, 188, 750, 817, 587, 277, 233, 219, 205, 208, 217, 231, 294, 275, 576, 483, 939, 327, 137, 136, 946, 207, 209, 212, 945, 218, 321, 322, 232, 943, 920, 942, 276, 286, 582, 823, 818, 482, 370, 808, 347, 350, 392, 342, 336, 390, 340, 126, 115, 155],
      [189, 188, 750, 205, 208, 217, 231, 275, 576, 819, 944, 371, 947, 353, 354, 370, 611, 491, 394, 808]
    ] (by decide +kernel)

private theorem block949 {env : Nat → Bool}
    (prior : PrefixSat database env 949) : PrefixSat database env 957 :=
  Rup.checkBlock_sound prior
    [
      [423, 433, 808, 397, 392, 394, 918, 390, 386, 387, 26, 112, 401, 408, 415],
      [347, 342, 189, 188, 394, 713, 905, 387, 338, 340, 207, 344, 212, 75, 109, 326],
      [189, 188, 750, 386, 387, 611, 350, 335, 127, 112, 207, 408, 209, 212, 218, 95, 232, 401, 276, 415, 582, 429, 473],
      [189, 188, 750, 327, 802, 939, 364, 803, 328, 330, 322, 949, 472, 587, 277, 233, 219, 926, 217, 231, 294, 347, 342, 321, 137, 136, 209, 212, 218, 232, 276, 286, 582, 823, 473, 809, 942, 397, 395, 350, 918, 390, 336, 920, 126, 340, 155, 115],
      [189, 188, 127, 67, 337],
      [189, 188, 750, 327, 802, 939, 364, 803, 328, 330, 322, 949, 472, 587, 277, 233, 219, 321, 136, 950, 207, 951, 952],
      [327, 802, 939, 136, 188, 803, 364, 328, 330, 347, 321, 322, 926, 342, 217, 231, 949, 472, 587, 294, 953, 206, 954, 930, 285, 286, 582, 232, 473, 218, 809, 211, 397, 918, 920, 340, 43, 109, 326],
      [206, 208, 217, 231, 939, 327, 137, 189, 817, 587, 294, 930, 285, 286, 582, 232, 237, 818, 482, 218, 195, 365, 423, 808, 895, 418, 392, 394, 713, 193, 390, 386, 387, 26, 401, 402, 415, 111, 408, 336, 133, 351, 340, 342]
    ] (by decide +kernel)

private theorem block957 {env : Nat → Bool}
    (prior : PrefixSat database env 957) : PrefixSat database env 965 :=
  Rup.checkBlock_sound prior
    [
      [327, 364, 955, 353],
      [957, 817, 587, 939, 206, 956, 208, 321, 217, 330, 231, 294, 930, 285, 582, 818, 482, 804, 370, 333, 331, 323, 949],
      [189, 136, 127, 335, 188, 905, 350, 808, 482, 582, 800, 930, 798, 576, 483, 491, 942, 804, 323, 333],
      [189, 136, 127, 188, 750, 796, 569, 321, 330, 959, 370, 818, 492, 582, 424, 800, 930, 798, 576, 491, 911, 808, 611, 394],
      [136, 939, 958, 957, 960, 953, 353, 189, 127, 188, 800, 930, 798, 285, 576, 231, 819, 483, 217, 376, 424, 210, 926, 331, 43, 330, 326, 911, 109, 341, 339],
      [957, 939, 327, 136, 958, 960, 953, 961, 582, 818, 482, 365, 808, 354, 394, 611],
      [957, 962, 948],
      [818, 482, 360, 808, 676, 355, 713, 344, 338]
    ] (by decide +kernel)

private theorem block965 {env : Nat → Bool}
    (prior : PrefixSat database env 965) : PrefixSat database env 973 :=
  Rup.checkBlock_sound prior
    [
      [321, 329, 365, 354, 61, 118, 155, 336, 337, 350, 107, 370, 323, 332],
      [156, 158, 900, 150],
      [329, 759, 587, 277, 233, 215, 219, 232, 202, 276, 582, 482, 721, 364, 116, 763, 338],
      [189, 188, 750, 209, 214, 231, 275, 576, 392, 808, 321, 329, 802, 967, 212, 117, 387, 395, 809, 473, 483, 582, 803, 276, 332, 237, 323, 195, 66, 193],
      [803, 209, 214, 232, 237, 215, 218, 195, 212, 202, 193, 103, 66, 343, 322, 329, 330, 364, 830, 350],
      [189, 188, 117, 387, 395, 809, 473, 358, 802, 327, 325, 104, 763, 339],
      [189, 188, 750, 325, 783, 17, 587, 337, 277, 354, 233, 343, 219, 103, 202],
      [711, 140, 968, 139, 392, 808, 189, 188, 750, 359, 969, 276, 582, 970, 212, 967, 322, 102, 335, 971, 327, 938, 832, 202]
    ] (by decide +kernel)

private theorem block973 {env : Nat → Bool}
    (prior : PrefixSat database env 973) : PrefixSat database env 981 :=
  Rup.checkBlock_sound prior
    [
      [140, 139, 392, 808, 711, 189, 188, 750, 153, 154, 900, 58, 6, 61, 152, 138, 207, 209, 214, 231, 275, 576, 972, 482, 483, 582, 809, 276, 395, 232, 387, 215, 117, 212],
      [205, 211, 214, 232, 237, 215, 195, 212, 193, 207, 100],
      [359, 189, 188, 386, 611, 714, 118, 354, 337],
      [358, 802, 353, 327, 329, 325, 321, 322, 17, 102, 337],
      [359, 354, 188, 335, 337, 350, 118, 364, 207, 327, 329, 212, 321, 322, 971],
      [188, 34, 389, 392, 808, 711, 189, 750, 974, 276, 582, 482, 473, 809, 393, 395, 391, 386, 387, 611, 688, 977, 107, 322, 329, 721, 364, 763],
      [104, 763, 339],
      [322, 189, 188, 750, 796, 569, 389, 395, 809, 492, 804, 711, 330, 333, 803, 933, 323, 484, 202, 810, 103, 396, 343, 391, 701, 126]
    ] (by decide +kernel)

private theorem block981 {env : Nat → Bool}
    (prior : PrefixSat database env 981) : PrefixSat database env 989 :=
  Rup.checkBlock_sound prior
    [
      [189, 188, 750, 796, 569, 389, 976, 978, 117, 387, 395, 809, 492, 970, 582, 276, 34, 102, 322, 329, 365, 980, 325, 104, 756, 979, 339, 340, 370, 752, 332, 202, 323, 103, 830, 344, 351],
      [389, 395, 809, 492, 365, 364, 354, 484, 337, 810, 126, 396, 391],
      [189, 188, 750, 796, 569, 389, 395, 809, 492, 360, 34, 104, 979, 339, 341, 982, 329, 321, 322, 17, 337, 355, 342, 344, 340, 103, 752, 202],
      [341, 343, 338, 103, 752, 202],
      [335, 350, 982],
      [144, 389, 966, 189, 188, 750, 796, 569, 170, 157, 161, 174, 147, 145, 139, 140, 973, 159, 150, 151, 1, 2, 138, 155, 34, 976, 978, 117, 970, 387, 582, 395, 276, 809, 492, 981, 983, 325, 327, 980, 985, 341, 984, 338, 321, 752, 330, 202, 370, 86, 353, 337],
      [325, 803, 364, 332, 350, 763, 336, 830, 338, 323, 752, 90, 202],
      [392, 809, 429, 395, 412, 387, 753]
    ] (by decide +kernel)

private theorem block989 {env : Nat → Bool}
    (prior : PrefixSat database env 989) : PrefixSat database env 997 :=
  Rup.checkBlock_sound prior
    [
      [205, 208, 221, 803, 364, 987, 350, 330, 336, 322, 682, 86],
      [327, 329, 325, 322, 42],
      [611, 990, 365, 354, 386, 107, 42, 335, 337, 325, 350, 351, 364, 370, 342, 483, 330, 809, 321, 393, 73, 339, 340, 344, 52, 108, 391],
      [343, 347, 350, 344, 336, 339, 73],
      [723, 169],
      [322, 330, 804, 370, 333, 992, 323],
      [818, 582, 275, 576, 819, 491, 371, 423, 808, 348, 276, 392, 713, 345, 232, 389, 390, 338, 728, 340, 26, 344, 51, 401, 347, 351, 415, 376, 336, 736, 73],
      [38, 322, 330, 231, 386, 387, 994, 818, 582, 995, 793, 829, 169, 993, 243, 136, 158, 190, 151, 200, 59, 192]
    ] (by decide +kernel)

private theorem block997 {env : Nat → Bool}
    (prior : PrefixSat database env 997) : PrefixSat database env 1005 :=
  Rup.checkBlock_sound prior
    [
      [208, 711, 231, 214, 217, 211, 202, 11],
      [208, 997, 203, 204, 217, 38, 231, 188, 196],
      [792, 789, 200, 747, 190, 217, 38, 202],
      [829, 137, 826, 154, 722, 327, 330, 365, 321, 322, 115, 102, 339, 335, 344, 351],
      [324, 715, 192, 829, 137, 826, 154, 830, 115, 64, 339, 190, 344, 200, 351, 243, 359, 793, 482, 582],
      [804, 722, 84, 139, 142, 169, 158, 151, 993, 88, 343, 173, 143, 141, 829, 136, 826, 154, 803, 370, 347, 350, 344, 335, 336, 338, 339, 102, 101, 713, 116, 863, 205, 808, 202, 323, 208, 482, 333, 217, 582, 324, 793, 715, 243, 192, 846, 200, 238, 190, 218, 104, 211],
      [173, 143, 722, 84, 141, 88, 1002, 1000, 324, 715, 846, 192, 332, 139, 142, 169, 158, 151, 993, 343, 829, 136, 826, 154, 321, 323, 329, 42, 102, 365, 202, 335, 354, 351, 350, 337, 344, 364, 101, 338, 339, 205, 713, 208, 808, 217, 482, 582, 793, 243, 238, 200, 218, 190, 211, 104],
      [722, 84, 139, 142, 993, 173, 143, 141, 88, 829, 137, 136, 826, 154, 360, 1002, 1000, 1003, 830, 115, 352, 339, 345, 344, 340, 351, 713, 116, 365, 808, 202, 329, 1001, 926, 217]
    ] (by decide +kernel)

private theorem block1005 {env : Nat → Bool}
    (prior : PrefixSat database env 1005) : PrefixSat database env 1013 :=
  Rup.checkBlock_sound prior
    [
      [169, 158, 151, 993, 829, 136, 722, 792, 999, 237, 192, 217, 59, 202],
      [423, 808, 392, 394, 389, 390, 386, 387, 131, 26, 404, 401, 406, 415],
      [1004, 700, 1006, 491, 576, 792, 789, 722, 84, 139, 142, 993, 173, 143, 141, 826, 154, 64, 190, 199, 1005, 210, 200, 83, 192],
      [321, 330, 343, 336, 350, 499, 866, 376, 337, 333, 102, 323],
      [336, 321, 822, 330, 372, 1008, 569, 791, 788, 199, 190, 104, 339, 344, 351, 355, 377, 337, 333, 102, 323],
      [1007, 321, 329, 1004, 700, 1006, 491, 576, 792, 722, 84, 139, 142, 169, 158, 151, 993, 173, 143, 141, 88, 829, 136, 826, 154, 208, 210, 205, 11, 101, 202, 336, 1009, 324, 715, 846, 704, 788, 104, 791, 339, 569, 344, 499, 351, 366, 371, 355, 332, 337, 323, 102],
      [829, 136, 826, 154, 173, 143, 722, 700, 646, 84, 88, 139, 141, 142, 169, 993, 158, 151, 1004, 1006, 491, 576, 861, 1007, 321, 1010, 1005, 199, 846, 862, 190, 59, 324, 202, 330, 217, 231, 791, 569, 499, 1008, 371, 101, 205, 211, 104, 339, 344, 347, 351, 376, 335, 333, 102, 323],
      [1011, 325, 333, 804, 491, 576, 722, 700, 205, 208, 997, 791, 569, 499, 806, 334, 326, 715, 845, 192, 60, 999]
    ] (by decide +kernel)

private theorem block1013 {env : Nat → Bool}
    (prior : PrefixSat database env 1013) : PrefixSat database env 1021 :=
  Rup.checkBlock_sound prior
    [
      [343, 822, 1011, 325, 829, 136, 826, 154, 722, 1012, 101, 336, 1008, 350, 569, 382, 791, 334, 788, 326, 846, 715],
      [343, 822, 321, 325, 722, 1008, 337, 569, 354, 791, 377, 788, 331, 846, 326, 715],
      [1011, 325, 321, 330, 829, 136, 826, 154, 722, 343, 1013, 323, 102, 335, 350, 370, 491, 576, 1014, 101, 205, 208, 997, 791, 569, 499, 376, 331, 326, 715, 845, 192, 66, 999],
      [205, 700, 120, 389, 1011, 721, 582, 793, 325, 330, 803, 722, 715, 69, 192, 846, 211, 845, 238, 214, 218, 576, 243, 202, 491, 483, 200, 38, 809, 190, 395, 991],
      [700, 120, 389, 1011, 205, 997, 791, 569, 499, 1016, 326, 331, 804, 376, 492, 350, 809, 611, 395],
      [321, 706, 331, 820, 377, 809, 354, 395, 611],
      [1015, 822, 321, 1011, 829, 136, 826, 154, 722, 700, 120, 102, 389, 335, 1017, 101, 708, 337, 576, 1018, 326, 715, 69, 192, 846, 210, 999, 747, 1005, 732, 217, 142, 569, 202, 139, 720],
      [804, 715, 846, 788, 791, 569, 499, 492, 376, 809, 350, 341, 611, 339, 395, 93, 390]
    ] (by decide +kernel)

private theorem block1021 {env : Nat → Bool}
    (prior : PrefixSat database env 1021) : PrefixSat database env 1029 :=
  Rup.checkBlock_sound prior
    [
      [1011, 325, 829, 136, 826, 154, 722, 700, 822, 1015, 1019, 323, 333, 1012, 101, 336, 1020, 326, 706, 334, 820, 499, 382, 809, 569, 353, 350, 397, 791, 732, 337, 341, 611, 788, 338, 339, 394, 395, 199, 22, 429, 389, 190, 388, 128, 735],
      [321, 331, 805, 355, 354, 344, 807, 120, 334, 323],
      [1021, 808, 394, 611, 336, 350, 423, 392, 389, 390, 386, 387, 26, 401, 415, 406, 403, 713, 338, 722, 700, 1022, 337, 102, 323, 334, 382, 821, 569, 791, 788, 997, 846, 205, 125],
      [1021, 423, 808, 392, 389, 390, 394, 386, 387, 26, 401, 415, 406, 403, 321, 1011, 826, 154, 722, 336, 708, 576, 1023, 326, 715, 132, 192, 846, 202, 747, 788, 217, 791, 208, 210, 569, 205, 821, 850, 848],
      [826, 154, 715, 132, 846, 202, 238, 218],
      [1011, 829, 137, 136, 826, 154, 722, 700, 646, 321, 721, 582, 793, 1021, 423, 808, 392, 394, 713, 389, 390, 386, 387, 611, 26, 401, 415, 406, 403, 1024, 101, 126, 205, 997, 211, 791, 569, 821, 1025, 326, 725, 102, 127, 323, 861, 334, 576, 806, 819],
      [214, 747, 576, 819, 826, 154, 64, 1011, 325, 829, 136, 722, 700, 243, 238, 200, 218, 190, 202, 993, 727, 142, 808, 139, 491, 103, 994, 991],
      [818, 721, 370, 322, 350, 102, 335]
    ] (by decide +kernel)

private theorem block1029 {env : Nat → Bool}
    (prior : PrefixSat database env 1029) : PrefixSat database env 1037 :=
  Rup.checkBlock_sound prior
    [
      [214, 722, 1011, 826, 154, 829, 137, 1026, 115, 339, 341, 1028, 582, 793, 387, 135, 192, 846, 747, 1027, 576, 371, 819],
      [394, 808, 499, 371, 341, 722, 700, 102, 335, 350, 370, 492, 809, 395, 389, 120, 344, 351],
      [328, 826, 154, 829, 137, 1026, 115, 339, 341, 136, 646, 1029, 394, 808, 499, 1030, 322, 331, 804, 376, 492, 491, 350, 809, 576, 335, 395, 861, 127, 389],
      [826, 154, 1026, 64, 700, 11, 60, 83, 202, 190, 192, 217, 200, 243],
      [722, 1011, 826, 154, 829, 137, 1026, 115, 339, 341, 328, 1028, 582, 793, 208, 1032, 211, 997, 791, 569, 136, 646, 394, 1030, 808, 322, 499, 331, 804, 376, 492, 491, 350, 809, 576, 335, 395, 861, 127, 389],
      [993, 142, 139, 997, 791, 569, 821, 826, 154, 829, 137, 115, 700, 730, 331, 724, 377, 202, 348, 718, 103, 347, 345, 376, 340, 499, 713, 808],
      [403, 406, 423, 808, 412, 415, 392, 407, 409, 400, 401, 389, 405, 29],
      [328, 997, 791, 569, 722, 1011, 826, 154, 829, 137, 1026, 115, 339, 341, 1028, 582, 793, 208, 1032, 211, 1033, 386, 1031, 1035, 499, 371, 993, 142, 139, 1034, 322, 102, 335, 350, 370, 491, 576, 351, 792, 718, 677, 202, 218]
    ] (by decide +kernel)

private theorem block1037 {env : Nat → Bool}
    (prior : PrefixSat database env 1037) : PrefixSat database env 1045 :=
  Rup.checkBlock_sound prior
    [
      [328, 804, 370, 331, 350, 322, 335, 102],
      [722, 826, 154, 829, 137, 1026, 115, 339, 341, 1037, 491, 576, 792, 677, 798, 822, 1011, 700, 646, 214, 861, 218, 747, 732, 1036, 202, 192, 569, 205, 883],
      [700, 791, 732, 788, 190, 199],
      [328, 371, 354, 336, 337, 350, 102, 376, 322, 331],
      [722, 1011, 826, 154, 829, 137, 1026, 115, 339, 341, 328, 1028, 582, 793, 64, 136, 822, 1038, 1039, 569, 499, 1040, 101, 205, 208, 211, 1032],
      [328, 1041, 808, 394, 1035, 386, 1029, 722, 1011, 826, 154, 829, 137, 1026, 115, 339, 341, 1028, 582, 793, 208, 211, 1032],
      [826, 154, 829, 137, 1026, 115, 136, 722, 328, 1041, 808, 1035, 394, 713, 387, 340, 135, 342, 846, 788, 791, 569, 821, 372, 355, 1042, 205, 101, 336, 337, 351, 102, 377, 322, 331],
      [808, 676, 850, 345]
    ] (by decide +kernel)

private theorem block1045 {env : Nat → Bool}
    (prior : PrefixSat database env 1045) : PrefixSat database env 1053 :=
  Rup.checkBlock_sound prior
    [
      [1011, 1043, 326, 715, 846, 788, 791, 569, 821, 192, 826, 154, 829, 137, 1026, 115, 339, 341, 64, 325, 327, 136, 722, 700, 101, 43, 701, 875, 210, 1044, 491, 499, 576, 366, 792, 999, 1005, 704, 142, 202, 139, 720, 718, 322, 355, 102, 337],
      [1045, 205, 208, 1011, 1043, 326, 818, 491, 582, 576, 793, 845, 1032],
      [1045, 205, 208, 1011, 1043, 326, 826, 154, 829, 137, 1026, 115, 339, 341, 325, 722, 1032, 793, 582, 721, 1028, 322, 1000, 69],
      [325, 327, 482, 721, 364, 322, 350, 102, 335],
      [1045, 205, 1011, 1043, 326, 715, 846, 192, 826, 154, 829, 137, 1026, 115, 339, 341, 64, 325, 722, 1046, 1047, 211, 214, 1048, 582, 793, 238, 243, 218, 200, 202, 190, 993, 142, 139, 103, 718, 1000, 347, 370],
      [1011, 325, 327, 829, 137, 826, 154, 722, 1026, 115, 1043, 326, 715, 846, 788, 791, 569, 821, 1045, 205, 1049, 808, 1035, 676, 392, 394, 713, 390, 386, 340, 345, 348, 875, 365, 126, 818, 211, 582, 1025, 793],
      [826, 154, 173, 143, 722, 700, 140, 141, 142, 3, 169, 151, 158],
      [394, 386, 392, 389, 713, 747, 200, 576, 190, 819, 127, 728]
    ] (by decide +kernel)

private theorem block1053 {env : Nat → Bool}
    (prior : PrefixSat database env 1053) : PrefixSat database env 1061 :=
  Rup.checkBlock_sound prior
    [
      [646, 231, 791, 569, 821, 423, 418, 808, 392, 389, 394, 387, 386, 390, 26, 402, 713, 338, 1035, 722, 84, 325, 700, 34, 1051, 829, 136, 344, 347, 382, 1052, 192, 715, 135, 326, 321, 334, 331, 323, 377, 129, 348, 340, 345],
      [808, 394, 611, 386, 392, 390, 389, 713, 1035, 700, 722, 34, 84, 1051, 1050, 203, 829, 136, 646, 210, 217, 231, 243, 791, 569, 821, 1053, 676, 120, 326, 322, 725, 127, 190, 199, 200, 238, 192, 218, 125, 211, 205],
      [808, 394, 611, 392, 390, 829, 137, 722, 126, 336, 350, 700, 34, 1051, 60, 190, 199, 788, 791, 569, 821, 382, 386, 389, 713, 84, 1050, 203, 826, 154, 676, 120, 326, 322, 334, 331, 725, 323, 376, 87, 819, 704, 576, 792],
      [192, 704, 200, 792, 243, 576, 217, 819, 926, 371, 330],
      [808, 713, 338, 392, 390, 722, 84, 325, 700, 34, 1051, 1050, 203, 829, 137, 826, 154, 1054, 60, 126, 190, 336, 199, 788, 791, 569, 821, 1055, 344, 351, 377, 1056, 715, 83, 326, 321, 331],
      [722, 84, 325, 327, 700, 808, 392, 394, 713, 389, 386, 338, 1057, 793, 582, 818, 721, 365, 321, 322, 348, 120, 345, 344, 340, 351, 73, 336],
      [343, 992, 687, 388],
      [132, 113, 405]
    ] (by decide +kernel)

private theorem block1061 {env : Nat → Bool}
    (prior : PrefixSat database env 1061) : PrefixSat database env 1069 :=
  Rup.checkBlock_sound prior
    [
      [722, 84, 325, 327, 802, 1058, 472, 587, 794, 1051, 1050, 829, 136, 826, 154, 700, 482, 473, 721, 803, 364, 809, 321, 322, 328, 393, 397, 326, 715, 846, 239, 1059, 120, 69, 389, 391, 392, 395, 429, 386, 412, 407, 1060, 611, 204, 350, 222, 336, 211, 101, 205],
      [203, 926, 217, 243, 321, 192, 846, 200, 238, 190, 221, 103, 204],
      [803, 829, 136, 826, 154, 646, 221, 222, 232, 211, 792, 205, 576, 101, 491, 483, 336, 370, 809, 350, 395, 611],
      [1051, 1050, 203, 926, 217, 322, 321, 1061, 582, 699, 793, 1058, 700, 722, 34, 84, 829, 136, 826, 154, 120, 389, 1062, 715, 83, 326, 328, 803, 1063, 204, 103, 851, 238, 237, 218, 792, 211, 576, 205, 491, 483, 101, 370, 809, 336, 395, 350, 611],
      [1058, 722, 84, 700, 34, 822, 1039, 569, 499, 715, 326, 328, 371, 1064, 343, 1051, 1050, 203, 926, 217, 322, 829, 137, 136, 826, 154, 101, 336, 350, 351, 370, 344, 492, 491, 338, 339, 576, 713, 129, 792, 429, 400, 237, 415, 851, 408, 133],
      [1064, 343, 322, 321, 1061, 582, 793, 1058, 722, 84, 1051, 1050, 203, 829, 136, 826, 154, 646, 715, 83, 326, 328, 803, 1065, 205, 211, 218, 232, 238, 792, 851, 576, 491, 483, 370, 809, 992, 350, 386, 335, 395, 127, 389],
      [1064, 343, 1061, 582, 793, 1051, 1050, 203, 926, 217, 243, 322, 321, 1058, 722, 84, 325, 327, 700, 34, 829, 136, 826, 154, 192, 846, 747, 200, 238, 576, 190, 218, 491, 63, 211, 365, 205, 354, 101, 336, 337, 894, 350, 344, 370, 339, 328, 47, 326],
      [1061, 582, 699, 793, 722, 84, 700, 34, 1058, 822, 1039, 569, 1051, 1050, 829, 136, 826, 154, 321, 926, 1064, 1067, 715, 83, 1066, 326, 204, 328, 221, 222, 866, 1063, 238, 211, 389, 199, 205, 190, 101, 127, 337]
    ] (by decide +kernel)

private theorem block1069 {env : Nat → Bool}
    (prior : PrefixSat database env 1069) : PrefixSat database env 1077 :=
  Rup.checkBlock_sound prior
    [
      [220, 1051, 700, 792, 677, 237, 221, 199, 210, 190, 60],
      [1068, 1061, 582, 793, 1058, 700, 722, 34, 84, 1051, 220, 243, 1069, 576, 491, 804, 331, 326, 715, 192, 846, 200, 238, 190, 221, 60, 210],
      [722, 84, 325, 1068, 330, 803, 1058, 1051, 1050, 203, 829, 136, 826, 154, 700, 730, 60, 724, 210, 205, 217, 101, 237, 336, 792, 576, 491, 483, 370, 809, 353, 350, 337, 611, 127, 395, 389],
      [336, 330, 803, 491, 483, 804, 370, 809, 333, 331, 353, 350, 323, 337, 919],
      [1051, 1050, 1070, 204, 1068, 1058, 722, 84, 700, 34, 822, 1039, 569, 499, 806, 325, 203, 829, 136, 826, 154, 208, 210, 205, 101, 13, 1072, 576, 792, 704, 715, 83, 326, 323, 334],
      [1051, 1050, 203, 1073, 217, 1068, 1058, 722, 84, 700, 34, 822, 1039, 569, 499, 829, 136, 826, 154, 730, 704, 237, 715, 199, 326, 190, 331, 724, 804, 376, 205, 492, 353, 101, 809, 337, 336, 127, 350, 389, 611, 395],
      [1051, 1050, 203, 722, 700, 84, 34, 1058, 1061, 582, 793, 1068, 1073, 217, 243, 1074, 792, 576, 491, 804, 331, 326, 715, 192, 846, 200, 1071, 190],
      [804, 370, 333, 350, 323, 343, 69]
    ] (by decide +kernel)

private theorem block1077 {env : Nat → Bool}
    (prior : PrefixSat database env 1077) : PrefixSat database env 1085 :=
  Rup.checkBlock_sound prior
    [
      [819, 371, 707, 829, 136, 826, 154, 208, 210, 205, 101, 336, 337, 351, 45, 1076, 491, 808, 392, 394, 389, 390, 734],
      [1075, 139, 142, 993, 1051, 1050, 203, 722, 325, 721, 326, 330, 582, 715, 793, 192, 846, 238, 1077, 217, 221, 243, 204, 200, 38, 190],
      [722, 88, 1075, 139, 142, 829, 136, 646, 42, 116, 996, 338, 394, 763, 808, 370, 491],
      [1051, 1050, 203, 217, 715, 846, 330, 803, 1079, 204, 221, 238, 793, 582, 818, 482, 370, 808, 763, 713, 338],
      [803, 818, 482, 370, 808, 763, 713, 338],
      [1051, 1050, 203, 217, 846, 192, 1075, 139, 142, 993, 722, 238, 243, 221, 200, 204, 190, 38],
      [722, 88, 829, 136, 42, 116, 323, 338, 830, 344, 351],
      [818, 365, 829, 137, 136, 826, 154, 722, 763, 344, 364, 351, 482, 336, 808, 101, 392, 205, 390, 211, 126]
    ] (by decide +kernel)

private theorem block1085 {env : Nat → Bool}
    (prior : PrefixSat database env 1085) : PrefixSat database env 1093 :=
  Rup.checkBlock_sound prior
    [
      [715, 846, 329, 759, 587, 794, 239, 192, 722, 88, 343, 1075, 139, 142, 169, 158, 151, 993, 1051, 1050, 829, 136, 826, 154, 1080, 1082, 793, 582, 818, 1081, 365, 332, 1083, 204, 222, 221, 244, 200, 190, 1084, 338, 339, 713, 104, 808, 211, 482, 205, 364, 101, 350, 336],
      [338, 339, 713, 104, 808, 190, 482, 200, 582, 243, 793],
      [343, 350, 364, 819, 366, 352, 345, 220, 222, 1086, 344, 1084, 351, 582, 365, 793, 491, 243, 808, 200, 392, 713, 190, 389, 340, 109],
      [722, 88, 819, 329, 366, 1075, 139, 142, 169, 158, 151, 993, 1051, 1050, 829, 136, 826, 154, 715, 759, 192, 846, 587, 794, 239, 1085, 208, 210, 205, 101, 336, 1087, 204, 42, 116, 338, 344, 351, 355, 371, 337, 332, 45, 323],
      [722, 88, 819, 371, 348, 345, 829, 136, 42, 116, 338, 340, 344, 347, 351, 376, 370, 336, 333, 491, 323, 808, 73, 394, 386],
      [819, 371, 829, 136, 826, 154, 347, 351, 370, 336, 818, 491, 101, 582, 808, 1035, 205, 699, 392, 713, 222, 389, 340, 211, 114],
      [819, 1075, 139, 142, 169, 158, 151, 993, 1051, 1050, 829, 136, 826, 154, 722, 88, 343, 1088, 324, 330, 803, 371, 348, 345, 1089, 204, 1090, 344, 338, 339, 713, 808, 491, 482, 370, 582, 350, 793, 699, 336, 222, 101, 205, 208, 211, 221, 104, 238, 190, 199],
      [819, 806, 700, 1091, 1078, 334, 331, 804, 376, 491, 347, 808, 342, 392, 394, 713, 389, 386, 611, 338, 340, 350, 344, 336, 120, 73, 323]
    ] (by decide +kernel)

private theorem block1093 {env : Nat → Bool}
    (prior : PrefixSat database env 1093) : PrefixSat database env 1101 :=
  Rup.checkBlock_sound prior
    [
      [803, 483, 809, 392, 395, 808, 386, 491, 370, 347, 350, 342, 336, 340, 73],
      [341, 819, 371, 348, 1093, 389, 120, 345, 344, 340, 347, 351, 370, 336, 491, 73, 808, 386, 394],
      [803, 483, 809, 1092, 322, 321, 1075, 139, 142, 169, 158, 151, 700, 341, 1094, 713, 130, 808, 429, 408, 491, 412, 415, 370, 409, 400, 401, 350, 403, 841, 335, 99],
      [1092, 926, 321, 1075, 139, 142, 169, 158, 151, 1051, 803, 483, 809, 1095, 338, 713, 130, 808, 429, 408, 482, 412, 415, 582, 409, 400, 401, 793, 403, 841, 1082, 135],
      [335, 397, 918, 350, 389, 611, 395],
      [1092, 321, 1075, 139, 142, 169, 158, 151, 130, 408, 713, 808, 1096, 328, 926, 322, 993, 1051, 1050, 829, 136, 412, 415, 409, 400, 401, 404, 841, 99, 134, 135, 190, 192, 1082, 200, 793, 582, 482, 1097, 358, 364, 472, 990, 587, 204, 794, 221, 244],
      [358, 802, 787, 327],
      [1092, 397, 1099, 713, 1096, 328, 926, 321, 1051, 722, 1098, 429, 483, 473, 582, 793, 1082, 715, 135, 324, 326, 388, 327, 88, 364, 992]
    ] (by decide +kernel)

private theorem block1101 {env : Nat → Bool}
    (prior : PrefixSat database env 1101) : PrefixSat database env 1109 :=
  Rup.checkBlock_sound prior
    [
      [1092, 321, 1075, 139, 142, 169, 158, 151, 130, 713, 926, 322, 993, 1051, 1050, 829, 136, 722, 397, 1099, 474, 430, 413, 410, 1100, 403, 405, 409, 134, 412, 190, 429, 199, 473, 582, 793, 1082, 238, 59, 221, 204],
      [1096, 328, 1092, 926, 322, 321, 1075, 139, 142, 169, 158, 151, 1051, 1050, 829, 136, 826, 154, 722, 793, 699, 1082, 715, 59, 83, 326, 204, 15, 222, 205, 211],
      [358, 802, 327, 325, 830, 88, 350, 343],
      [818, 360, 338, 344, 355, 324, 830, 17, 352, 351, 337, 345, 359, 340, 482, 49, 808, 387, 394],
      [338, 818, 88, 344, 347, 1104, 327, 365, 364, 348, 351, 482, 345, 336, 808, 340, 73, 394, 386],
      [348, 338, 344, 345, 351, 340, 335, 336, 49, 73, 388],
      [722, 700, 1092, 321, 322, 1096, 328, 1102, 582, 1103, 818, 473, 809, 393, 397, 1101, 1105, 325, 326, 327, 365, 1106, 120, 676, 389, 391, 482, 395, 364, 387, 347, 1097, 51, 342, 340],
      [1107, 576, 792, 677, 1075, 139, 142, 993, 1051, 1050, 322, 926, 1005, 221, 851, 204]
    ] (by decide +kernel)

private theorem block1109 {env : Nat → Bool}
    (prior : PrefixSat database env 1109) : PrefixSat database env 1117 :=
  Rup.checkBlock_sound prior
    [
      [1107, 576, 792, 677, 257, 1075, 139, 142, 169, 158, 151, 1051, 1050, 829, 136, 722, 1082, 221, 59, 204],
      [1107, 576, 792, 1051, 1050, 203, 722, 700, 192, 704, 747, 38, 220, 204],
      [821, 806, 382, 499, 350, 808, 611, 394],
      [829, 136, 826, 154, 1109, 208, 205, 101, 336, 646, 1051, 1050, 722, 1075, 139, 142, 169, 158, 151, 1110, 59, 204, 220, 231, 791, 569, 1111, 821, 1107, 576, 1069, 715, 324, 210, 333, 377, 351, 334, 326, 88, 104, 344, 339],
      [829, 136, 826, 154, 1109, 208, 205, 101, 336, 1108, 1110, 715, 324, 330, 646, 1051, 1050, 722, 1075, 139, 142, 169, 158, 151, 59, 204, 220, 231, 791, 569, 821, 372, 352, 1107, 576, 1069, 210, 88, 104, 345, 339, 340, 344, 713, 351, 808, 371, 499],
      [821, 377, 351, 343, 344, 350, 338, 376, 713, 499, 808],
      [646, 700, 722, 826, 829, 154, 136, 1051, 1050, 1075, 139, 142, 169, 158, 151, 1108, 1109, 208, 210, 205, 101, 336, 1110, 715, 59, 83, 204, 220, 231, 791, 569, 821, 1112, 323, 1113, 326, 331, 804, 377, 492, 809, 393, 1114, 120, 389, 391, 395, 119, 611, 337, 354],
      [112, 120, 636, 231, 220, 204, 998, 13, 205]
    ] (by decide +kernel)

private theorem block1117 {env : Nat → Bool}
    (prior : PrefixSat database env 1117) : PrefixSat database env 1125 :=
  Rup.checkBlock_sound prior
    [
      [1115, 275, 788, 798, 1116, 323, 91, 113, 192, 197, 747, 188, 189, 220, 127, 204, 136, 64, 869, 154],
      [1115, 275, 788, 1117, 210, 221, 998, 205, 125, 192, 197, 747, 188, 217, 38, 202],
      [202, 204, 217, 711, 231],
      [221, 1119, 113, 323, 112, 120, 203, 636, 217, 231],
      [1115, 804, 818, 582, 276, 796, 569, 821, 377, 350, 354, 376, 337, 819, 499, 576, 423, 808, 1035, 798, 275, 677, 392, 394, 788, 389, 390, 386, 387, 26, 401, 415, 406, 408, 404, 1118, 153, 1120, 208, 210, 205, 125, 192, 197, 189, 127, 869, 136],
      [1115, 796, 569, 804, 492, 809, 397, 818, 582, 276, 1121, 341, 611, 338, 339, 394, 395, 808, 429, 389, 390, 491, 499, 576, 376, 798, 275, 677, 353, 788, 337, 22, 388, 54, 400, 415, 406, 408, 403, 404, 1120, 208, 205, 125, 192, 197, 189, 966, 127, 133, 174, 138, 147],
      [804, 492, 809, 397, 394, 395, 808, 429, 389, 390, 499, 418, 376, 350, 341, 338, 339, 52, 388, 111, 400, 402, 415, 55, 408],
      [821, 377, 351, 342, 1123, 387, 611, 111, 350, 400, 376, 499, 423, 808, 418, 415, 392, 713, 402, 408, 390, 340, 55]
    ] (by decide +kernel)

private theorem block1125 {env : Nat → Bool}
    (prior : PrefixSat database env 1125) : PrefixSat database env 1133 :=
  Rup.checkBlock_sound prior
    [
      [196, 189, 636, 174, 63, 60, 143, 323, 141, 103],
      [208, 226, 997, 221, 203, 204, 998, 218, 217, 153, 211, 231, 156, 196, 188, 189, 1125, 40, 798, 323, 576, 108, 491, 390, 808, 392],
      [1115, 796, 569, 804, 1122, 1124, 205, 1126, 275, 576, 819, 491, 376, 808, 350, 394, 611],
      [328, 1115, 275, 576, 819, 371, 351, 342, 796, 569, 1111, 334, 1127, 331, 926, 322, 321, 423, 808, 392, 394, 713, 389, 390, 386, 387, 611, 340, 120, 26, 350, 742, 401, 370, 415, 818, 406, 408, 582, 404, 112, 276, 285, 113, 636, 204, 232, 221],
      [70, 337, 22, 388, 735, 107, 121, 155],
      [1115, 796, 569, 1111, 334, 1127, 331, 926, 322, 321, 328, 803, 817, 587, 275, 294, 576, 483, 809, 397, 1128, 491, 482, 370, 582, 353, 350, 276, 285, 341, 611, 823, 338, 339, 394, 395, 429, 389, 390, 120, 636, 232, 221, 1129, 203, 204, 217, 108, 237, 851],
      [226, 221, 203, 204, 217, 40, 231, 188, 196],
      [1115, 796, 569, 1111, 334, 328, 803, 1127, 331, 321, 322, 926, 1130, 226, 788, 221, 1131, 1119, 997, 851, 205, 108, 890, 390, 576, 392, 483, 808, 809, 491, 395, 370, 611, 350]
    ] (by decide +kernel)

private theorem block1133 {env : Nat → Bool}
    (prior : PrefixSat database env 1133) : PrefixSat database env 1141 :=
  Rup.checkBlock_sound prior
    [
      [343, 350, 370, 819, 491, 371, 808, 351, 713, 344, 338],
      [1115, 275, 796, 569, 997, 205, 890],
      [1115, 275, 788, 851, 1134],
      [328, 1115, 796, 569, 1132, 343, 1114, 350, 331, 370, 321, 322, 926, 818, 582, 276, 1133, 576, 275, 1131, 677, 1135, 221, 1119],
      [336, 335, 386, 387, 107, 106, 155],
      [412, 407, 336, 335, 98, 404, 405, 406, 80, 415, 400],
      [400, 401, 111, 841],
      [336, 804, 492, 809, 1139, 397, 335, 1137, 394, 395, 808, 429, 389, 390, 499, 418, 376, 347, 1138, 342, 340, 415, 408, 112, 388, 111, 53, 402]
    ] (by decide +kernel)

private theorem block1141 {env : Nat → Bool}
    (prior : PrefixSat database env 1141) : PrefixSat database env 1149 :=
  Rup.checkBlock_sound prior
    [
      [406, 403, 408, 99, 57, 323, 390, 334, 392, 806, 808, 499],
      [404, 403, 397, 336, 335, 387, 388, 395, 124, 390, 188, 125, 197, 192],
      [1136, 336, 1139, 335, 1115, 796, 569, 418, 415, 406, 1142, 111, 1141, 402],
      [1115, 275, 788, 799, 798, 823, 1136, 336, 796, 569, 711, 997, 231, 205, 217, 926, 331, 804, 492, 809, 1140, 1143, 423, 429, 499, 713, 806, 376, 334, 347, 323, 342, 70, 340],
      [799, 798, 823, 792, 677, 220, 221, 231, 747, 208, 210, 196, 636, 205, 189, 902, 900, 155, 869, 101, 136],
      [1136, 336, 1115, 796, 569, 210, 926, 13, 331, 804, 492, 809, 1143, 423, 429, 499, 394, 713, 806, 376, 386, 334, 347, 323, 342, 73, 340],
      [1136, 336, 1115, 275, 1145, 788, 799, 798, 823, 796, 569, 203, 204, 1146, 1131, 217, 322, 231, 747, 331, 196, 804, 902, 492, 155, 809, 106, 1143, 387, 429, 394],
      [788, 792, 677, 890, 854]
    ] (by decide +kernel)

private theorem block1149 {env : Nat → Bool}
    (prior : PrefixSat database env 1149) : PrefixSat database env 1157 :=
  Rup.checkBlock_sound prior
    [
      [1115, 275, 788, 799, 798, 823, 1136, 336, 796, 569, 1147, 1144, 202, 12, 1148, 321, 331, 804, 1140, 492, 323, 809, 334, 1143, 806, 423, 499],
      [1136, 336, 335, 1115, 796, 569, 798, 792, 275, 677, 1145, 1149, 205, 208, 997, 998, 1131, 203, 153, 322, 218, 217, 156, 331, 211, 231, 174, 804, 196, 636, 143, 492, 188, 189, 60, 809, 869, 141, 136, 118, 127, 386, 389, 395],
      [208, 328, 803, 1150, 576, 483, 809, 397, 819, 806, 334, 1136, 335, 226, 997, 203, 1131, 218, 217, 322, 323, 211, 231, 331, 194, 804, 376, 192, 1126, 91, 992, 388],
      [819, 806, 334, 322, 323, 331, 804, 376, 491, 347, 808, 342, 394, 713, 340, 386, 73],
      [1136, 336, 1150, 576, 1152, 819, 335, 1115, 804, 376, 818, 491, 347, 582, 423, 808, 342, 276, 285, 418, 392, 394, 713, 340, 237, 389, 390, 386, 387, 338, 53, 199, 344, 401, 402, 120, 415, 150, 406, 158, 404, 174, 124, 188, 190, 197, 905, 192, 136, 129, 145, 139],
      [1151, 208, 203, 217, 1153, 331, 321, 1136, 336, 1150, 576, 1152, 328, 819, 371, 348, 1115, 818, 491, 582, 423, 808, 276, 285, 392, 394, 713, 389, 390, 386, 387, 338, 26, 73, 1094, 401, 340, 636, 415, 345, 232, 406, 221, 404, 204, 113],
      [851, 108],
      [347, 342, 208, 203, 217, 393, 73, 992, 340, 713, 52, 808, 389, 391, 482, 395, 582, 387, 699, 276, 237, 1155, 204, 221, 222, 232, 211, 194, 91, 192]
    ] (by decide +kernel)

private theorem block1157 {env : Nat → Bool}
    (prior : PrefixSat database env 1157) : PrefixSat database env 1165 :=
  Rup.checkBlock_sound prior
    [
      [1151, 208, 1136, 336, 1150, 576, 1152, 328, 803, 483, 809, 335, 1115, 203, 217, 1153, 331, 321, 1154, 370, 347, 1156, 386, 394, 395, 808, 429, 389, 390, 482, 1138, 582, 338, 276, 285, 1094, 344, 237, 636, 1155, 232, 204, 221],
      [336, 1152, 328, 803, 483, 809, 394, 395, 808, 429, 389, 390, 491, 1138, 804, 370, 331, 347, 321, 342, 70, 340],
      [328, 25, 26, 401, 415, 423, 491, 804, 370, 331, 347, 321, 342, 70, 340],
      [408, 328, 803, 483, 808, 429, 491, 412, 415, 804, 409, 401, 331, 403, 321, 99],
      [336, 1152, 335, 1158, 386, 387, 112, 408, 1160, 392, 389, 390, 1159],
      [424, 419, 415, 402, 429, 392, 389, 390, 26],
      [328, 803, 389, 390, 125, 26, 192, 402, 197, 418, 423, 491, 482, 804, 582, 331, 276, 926, 237, 217],
      [1136, 336, 328, 803, 1150, 576, 483, 809, 1161, 1157, 205, 1139, 203, 335, 1115, 111, 1162, 406, 403, 404, 124, 188, 1163, 392, 808, 429, 491, 418, 804, 402, 331, 99, 321]
    ] (by decide +kernel)

private theorem block1165 {env : Nat → Bool}
    (prior : PrefixSat database env 1165) : PrefixSat database env 1173 :=
  Rup.checkBlock_sound prior
    [
      [1161, 203, 328, 803, 483, 809, 387, 394, 808, 429, 491, 482, 415, 804, 582, 406, 331, 276, 1142, 926, 237, 217],
      [1115, 328, 803, 1136, 335, 336, 1150, 576, 483, 809, 1161, 1157, 205, 1139, 1165, 111, 1164, 386, 394, 395, 429, 1160, 390, 418, 415, 402, 406, 57, 403],
      [390, 395, 809, 483, 803, 332, 321, 323, 329, 330, 802, 364, 324, 325, 474, 763, 810, 338, 396, 98, 391],
      [390, 395, 809, 483, 803, 329, 330, 802, 364, 324, 474, 350, 810, 343, 396, 78, 391],
      [418, 1166, 111, 400, 402, 415, 406, 408, 403, 404, 57, 390, 395, 809, 483, 1167, 99, 335, 1168, 322, 15, 325, 326, 327, 802, 364, 474, 350, 810, 343, 396, 75, 391],
      [815, 811, 396, 399, 810, 1099, 474],
      [322, 321, 324, 325, 17],
      [390, 1166, 322, 1170, 391, 1171, 327, 802, 364, 474, 918, 810, 398]
    ] (by decide +kernel)

private theorem block1173 {env : Nat → Bool}
    (prior : PrefixSat database env 1173) : PrefixSat database env 1181 :=
  Rup.checkBlock_sound prior
    [
      [335, 803, 1169, 412, 1115, 1172, 329, 330, 1168, 802, 364, 324, 325, 409, 474, 353, 763, 404, 810, 338, 339, 1167, 396, 781, 391, 837, 114],
      [335, 803, 332, 205, 208, 329, 330, 802, 364, 324, 325, 353, 350, 763, 343, 338, 339, 46, 110, 781, 323, 192, 837, 113, 194, 114, 204, 389, 221, 395, 232, 809, 276, 473, 582],
      [335, 1169, 205, 208, 412, 394, 808, 1166, 1115, 1173, 57, 408, 409, 415, 404, 400, 1174, 321, 322, 1171, 327, 802, 364, 472, 350, 587, 341, 343, 277, 338, 339, 46, 113, 70, 326, 204, 72, 221, 693, 238],
      [327, 329, 1171],
      [1176, 364, 412, 407, 802, 474, 810, 396, 335, 1175, 403, 405, 406, 409, 415, 400, 29, 350, 341, 339, 391, 55],
      [412, 407, 394, 808, 1176, 802, 472, 587, 277, 403, 405, 406, 409, 415, 400, 29, 77, 389, 325, 326, 395, 330, 809, 321, 473, 95, 113, 582, 693, 211, 276, 237, 214],
      [1178, 57, 80, 408, 400, 415],
      [1176, 364, 347, 342, 803, 53, 339, 340, 344, 1179]
    ] (by decide +kernel)

private theorem block1181 {env : Nat → Bool}
    (prior : PrefixSat database env 1181) : PrefixSat database env 1189 :=
  Rup.checkBlock_sound prior
    [
      [332, 321, 323, 330, 46, 325],
      [1176, 364, 803, 21, 339, 341, 350, 1181, 99, 830, 405, 330, 98, 322],
      [412, 407, 403, 405, 406, 409, 29, 415, 400],
      [803, 99, 321, 330, 325, 332, 323, 1176, 364, 347, 1182, 344, 339, 94, 202, 114, 782, 211, 204, 222],
      [1176, 364, 803, 1169, 205, 412, 407, 802, 474, 810, 396, 1166, 1115, 1177, 1180, 390, 391, 395, 809, 473, 582, 699, 1183, 99, 321, 1167, 330, 404, 324, 325, 406, 415, 1184, 763, 338],
      [324, 325, 18],
      [1185, 401, 415, 406, 404, 403, 1176, 364, 347, 342, 803, 802, 474, 810, 396, 1166, 1173, 391, 1167, 1186, 330, 322, 98, 338, 340, 344, 20, 46, 326],
      [342, 80, 338, 340, 344, 51, 324, 326, 330, 46, 322]
    ] (by decide +kernel)

private theorem block1189 {env : Nat → Bool}
    (prior : PrefixSat database env 1189) : PrefixSat database env 1197 :=
  Rup.checkBlock_sound prior
    [
      [335, 350, 343, 1176, 802, 1097, 46, 809, 326, 473, 72, 582, 211, 699, 222],
      [1169, 205, 208, 418, 1115, 394, 808, 1176, 802, 472, 587, 277, 1166, 803, 364, 347, 1185, 401, 402, 415, 406, 408, 403, 404, 1187, 1188, 335, 350, 341, 343, 338, 339, 1181, 113, 130, 70, 204, 221, 238, 1189, 322, 330, 324, 325, 837, 88, 123, 153, 189, 196, 197, 232, 192, 286, 852],
      [202, 217, 237, 114, 340, 110, 192, 194, 197, 232, 188, 221, 682],
      [276, 205, 208, 412, 1176, 1181, 78, 408, 409, 415, 404, 400, 401, 113, 1191, 698, 837, 340, 70],
      [202, 204, 218, 711, 232],
      [332, 342, 1115, 276, 699, 205, 1176, 1192, 344, 339, 114, 211, 222, 1193, 42, 323, 70, 837],
      [321, 322, 17],
      [1195, 1194, 330]
    ] (by decide +kernel)

private theorem block1197 {env : Nat → Bool}
    (prior : PrefixSat database env 1197) : PrefixSat database env 1205 :=
  Rup.checkBlock_sound prior
    [
      [1176, 365, 351, 1115, 276, 699, 800, 205, 412, 1196, 370, 1133, 763, 78, 88, 338, 339, 408, 409, 153, 114, 415, 404, 211, 401, 214, 222, 110, 237, 1193, 192, 194, 197, 232, 231, 188, 218, 285, 203, 823, 131, 716, 150, 139, 159, 142, 170],
      [335, 370, 1133, 918, 350, 323, 341, 339, 114, 70, 211, 203, 222, 218, 1193, 232, 108, 196, 189],
      [1176, 365, 335, 351, 1115, 276, 699, 205, 804, 1166, 1197, 324, 333, 1198, 330, 321, 322, 46, 42, 344, 339, 114, 70, 211, 204, 222],
      [412, 406, 409, 415, 57, 401],
      [1133, 344, 330, 338, 322, 98],
      [1200, 404, 1115, 276, 205, 208, 1176, 365, 804, 1166, 335, 351, 1199, 325, 326, 333, 1201, 78, 75, 408, 322, 323, 415, 330, 113, 401, 370, 350, 341, 338, 339, 110, 70, 192, 204, 194, 221, 232],
      [1176, 365, 348, 400, 401, 80, 99, 53, 340, 342, 345, 347, 1181, 370],
      [338, 342, 344, 340, 78, 324, 326, 333, 46, 114, 323, 211, 113, 222, 1193]
    ] (by decide +kernel)

private theorem block1205 {env : Nat → Bool}
    (prior : PrefixSat database env 1205) : PrefixSat database env 1213 :=
  Rup.checkBlock_sound prior
    [
      [78, 324, 326, 330, 46, 322],
      [1115, 276, 699, 205, 418, 1176, 365, 348, 804, 1166, 1200, 404, 1202, 1203, 415, 408, 57, 402, 80, 1204, 347, 370, 1205, 345, 340, 51, 324, 326, 330, 114, 322, 211, 42, 222, 1193],
      [1206, 403, 1183, 406, 401, 415],
      [394, 808, 491, 1169, 1190, 482, 483, 582, 809, 397, 395, 389, 390, 1207],
      [347, 401, 402, 416, 409, 1205, 343, 344, 350, 338, 339, 335, 77, 51, 326],
      [55, 1205, 339, 344],
      [347, 343, 344, 350, 339, 335, 53],
      [1211, 1181, 53, 70, 335, 918, 204, 350, 322, 221, 341, 330, 232, 338, 324, 194, 110, 192]
    ] (by decide +kernel)

private theorem block1213 {env : Nat → Bool}
    (prior : PrefixSat database env 1213) : PrefixSat database env 1221 :=
  Rup.checkBlock_sound prior
    [
      [1176, 364, 347, 342, 803, 413, 403, 1209, 1210, 410, 405, 1211, 1181, 113, 1212, 339, 340, 341, 1182, 350, 335],
      [1176, 1211, 1181, 99, 335, 918, 350, 322, 341, 330, 339, 325, 70, 114, 837],
      [205, 208, 1176, 364, 347, 803, 332, 1213, 1214, 402, 1188, 335, 918, 350, 322, 323, 341, 330, 339, 325, 70, 114, 837],
      [1176, 364, 347, 803, 332, 205, 1215, 419, 406, 408, 403, 404, 1205, 1204, 343, 98, 350, 322, 323, 830, 330],
      [347, 1205, 343, 344, 350, 338, 339, 335, 74, 97, 326],
      [394, 808, 491, 804, 1166, 1115, 1176, 802, 474, 430, 1208, 429, 435, 483, 473, 397, 395, 803, 364, 582, 389, 390, 699, 276, 1216, 111, 1139, 416, 1217, 408, 409, 419, 403, 404, 402, 1211, 1181, 99, 113, 335, 918, 350, 322, 341, 330, 339, 325, 1212, 114, 210],
      [336, 353, 350, 337, 341, 343, 338, 339, 22],
      [1219, 336, 359, 351, 364, 327, 329, 324, 322, 75, 343, 344, 354, 339, 337, 51]
    ] (by decide +kernel)

private theorem block1221 {env : Nat → Bool}
    (prior : PrefixSat database env 1221) : PrefixSat database env 1229 :=
  Rup.checkBlock_sound prior
    [
      [51, 53, 326, 402, 77],
      [222, 1193],
      [1115, 276, 699, 327, 329, 990, 324, 325, 321, 322, 926, 202, 855, 217, 205, 237, 199, 1222, 211, 66, 109, 190],
      [336, 1166, 1223, 365, 351, 354, 344, 337, 338, 1221],
      [418, 360, 336, 352, 345, 1224, 339, 340, 751, 344, 337, 351, 365, 327, 329, 325, 321, 77, 402, 1183, 99],
      [327, 329, 324, 322, 75],
      [324, 325, 51, 78, 340, 408, 77, 415, 400],
      [418, 1115, 276, 699, 1219, 370, 336, 1166, 1225, 1226, 365, 351, 354, 342, 337, 1227, 330, 321, 322, 926, 75, 326, 15, 42, 205, 202, 1222, 211, 217, 91, 95, 237, 192, 402, 197, 77, 188, 340, 109]
    ] (by decide +kernel)

private theorem block1229 {env : Nat → Bool}
    (prior : PrefixSat database env 1229) : PrefixSat database env 1237 :=
  Rup.checkBlock_sound prior
    [
      [403, 1183, 406, 401, 415],
      [321, 322, 113, 15, 1222, 205, 211],
      [1229, 1200, 404, 332, 114, 210, 1230, 330, 324, 75, 78, 323, 408, 113, 415, 202, 401, 779, 110, 204, 192, 221, 194, 232],
      [808, 491, 1219, 370, 1166, 1115, 1220, 482, 483, 582, 429, 699, 276, 1228, 341, 343, 338, 339, 1231, 325, 326, 330, 75, 322],
      [1218, 1219, 358, 336, 394, 1232, 390, 395, 809, 483, 473, 359, 364, 582, 351, 1223, 1226, 344, 339],
      [1115, 1218, 336, 1219, 358, 474, 810, 396, 1233, 389, 391, 395, 809, 483, 473, 359, 364, 582, 351, 327, 329, 990, 699, 276, 324, 321, 322, 1222, 855, 205, 211, 69, 343, 344, 354, 339, 337, 51],
      [1115, 814, 474, 582, 358, 802, 699, 276, 327, 329, 990, 1176, 324, 321, 322, 1222, 336, 855, 350, 205, 343, 211, 69],
      [1115, 276, 699, 324, 325, 97, 114, 205, 211, 1222, 42, 113, 323]
    ] (by decide +kernel)

private theorem block1237 {env : Nat → Bool}
    (prior : PrefixSat database env 1237) : PrefixSat database env 1245 :=
  Rup.checkBlock_sound prior
    [
      [97, 69, 205, 211],
      [336, 1115, 276, 699, 1229, 332, 1166, 353, 350, 337, 341, 338, 339, 80, 400, 415, 406, 408, 404, 1236, 330, 321, 322, 113, 1222, 1237, 326, 114, 1230],
      [1115, 276, 699, 327, 329, 990, 324, 321, 322, 1222, 855, 69, 205, 211],
      [347, 342, 339, 340, 341, 1138, 350],
      [1115, 276, 1166, 746, 46, 120, 326, 1240, 20, 70, 335, 1131, 350, 285, 341, 636, 232, 338, 221, 94, 204],
      [1115, 276, 1229, 412, 803, 1239, 364, 1238, 1181, 1241, 322, 330, 324, 325, 830, 763, 338, 339, 780, 114, 837, 210, 97, 408, 409, 415, 404, 401, 113, 110, 204, 192, 221, 194, 232],
      [803, 332, 322, 323, 329, 330, 364, 830, 350],
      [343, 347, 350, 344, 1138, 338]
    ] (by decide +kernel)

private theorem block1245 {env : Nat → Bool}
    (prior : PrefixSat database env 1245) : PrefixSat database env 1253 :=
  Rup.checkBlock_sound prior
    [
      [359, 1242, 343, 1243, 1244, 364, 1176, 1223, 336, 339, 351, 344],
      [386, 1115, 1234, 388, 397, 809, 813, 483, 587, 277, 1235, 810, 435, 398, 418, 389, 390, 1245, 582, 473, 358, 802, 353, 327, 329, 990, 1176, 324, 325, 321, 322, 202, 337, 855, 763, 1244, 205, 338, 69, 77, 211, 402, 110, 825, 192, 204, 194, 222, 233],
      [329, 990, 926, 1119],
      [339, 338, 397, 1097, 388, 22],
      [788, 321, 926, 1155, 1119],
      [220, 221, 231, 210, 196, 636, 189, 63],
      [210, 926, 69, 330, 324],
      [798, 1115, 275, 792, 677, 1250, 1131, 1119, 42, 1135, 325, 321, 330]
    ] (by decide +kernel)

private theorem block1253 {env : Nat → Bool}
    (prior : PrefixSat database env 1253) : PrefixSat database env 1261 :=
  Rup.checkBlock_sound prior
    [
      [347, 1115, 796, 569, 1246, 576, 275, 798, 792, 677, 1250, 1247, 802, 475, 811, 788, 199, 1252, 208, 210, 926, 1251, 205, 13, 330, 343, 344, 204, 324, 325, 350, 339, 66, 336, 93, 189, 190, 197, 104, 109, 192, 391, 852, 399, 154, 388, 106],
      [324, 325, 66, 93, 190, 391, 109],
      [208, 205, 210, 810, 396, 74, 390, 391, 395, 114, 435, 1229],
      [810, 1246, 576, 798, 1115, 275, 792, 677, 1250, 788, 386, 1166, 208, 210, 205, 13, 204, 1255, 326, 66, 93, 189, 390, 197, 395, 398, 192, 435, 388, 110, 418, 111, 402],
      [1115, 796, 569, 1253, 803, 484, 347, 1246, 576, 798, 275, 792, 677, 1250, 788, 1166, 343, 344, 350, 338, 339, 335, 336, 1256, 1131, 1119, 997, 42, 851, 205, 326, 89],
      [347, 342, 798, 1115, 275, 792, 677, 1250, 788, 1166, 1131, 1119, 997, 42, 851, 40, 205, 326, 85, 188, 89, 197, 339, 340, 192, 341, 105, 852, 350, 152, 154, 336, 161, 101, 170, 136, 144],
      [1246, 576, 386, 1166, 1115, 796, 569, 353, 1253, 803, 484, 1257, 1258, 210, 69, 326, 46, 336, 337, 350, 341, 338, 339, 1255],
      [394, 1254, 330, 370, 492, 809, 429, 395, 389, 114, 1229]
    ] (by decide +kernel)

private theorem block1261 {env : Nat → Bool}
    (prior : PrefixSat database env 1261) : PrefixSat database env 1269 :=
  Rup.checkBlock_sound prior
    [
      [339, 342, 344, 340, 46, 74, 337],
      [339, 341, 394, 808, 499, 371, 370, 348, 354, 492, 809, 429, 395, 389, 390, 1261, 351, 336, 1138, 46, 340, 345],
      [390, 389, 74, 125, 340, 1229, 756, 429, 365, 492],
      [1115, 796, 569, 808, 499, 366, 355, 208, 205, 746, 210, 389, 1263, 335, 337, 351, 847, 365, 340, 492, 98, 110, 429, 404, 401, 406, 415],
      [1246, 576, 798, 1115, 275, 792, 677, 1250, 208, 205, 210, 13, 204, 926, 386, 796, 569, 1247, 1259, 364, 484, 810, 396, 788, 199, 394, 1260, 339, 1262, 1251, 330, 344, 324, 66, 189, 197, 192, 1264, 395, 398, 809, 435, 388, 492, 418, 365, 348, 351, 345, 336, 340, 111, 110, 402],
      [1259, 1246, 576, 798, 1115, 275, 792, 677, 1250, 788, 796, 569, 386, 394, 808, 499, 1166, 208, 210, 926, 205, 13, 204, 1265, 325, 326, 330, 69, 66, 371, 370, 866, 189, 348, 492, 197, 345, 809, 429, 192, 397, 395, 388, 389, 390, 1229, 93, 1200, 125, 340, 404, 337, 98],
      [1115, 1246, 576, 275, 788, 792, 677, 798, 796, 569, 386, 394, 808, 499, 1166, 1250, 1259, 1266, 1131, 1119, 1252, 997, 42, 851, 40, 371, 370, 205, 326, 85, 188, 492, 89, 197, 809, 429, 339, 192, 397, 395, 341, 852, 388, 389, 390, 354, 154, 1229, 106, 125, 337],
      [788, 711, 43, 231, 210, 220, 1119, 862, 890]
    ] (by decide +kernel)

private theorem block1269 {env : Nat → Bool}
    (prior : PrefixSat database env 1269) : PrefixSat database env 1277 :=
  Rup.checkBlock_sound prior
    [
      [792, 677, 1115, 275, 798, 221, 1119, 217, 113, 747, 231, 1106, 192, 636, 105],
      [390, 341, 354, 1115, 275, 796, 569, 1268, 203, 1269, 210, 45, 335, 337, 351, 685, 344],
      [386, 394, 1115, 796, 569, 1267, 322, 325, 330, 803, 484, 430, 808, 499, 371, 1166, 326, 1246, 576, 275, 376, 370, 333, 492, 323, 809, 429, 397, 395, 388, 389, 390, 1229, 1200, 404, 1270, 205, 208, 997, 1269, 203],
      [1115, 275, 798, 747, 231, 192, 636, 105],
      [386, 394, 208, 210, 205, 45, 323, 333, 804, 492, 809, 429, 397, 395, 1139, 388, 389, 415, 78, 408],
      [1166, 326, 325, 1267, 1115, 1246, 576, 275, 788, 386, 394, 796, 569, 339, 341, 1271, 347, 350, 342, 344, 335, 336, 340, 1145, 1272, 1273, 1119, 217, 203, 997, 862, 205, 1134, 323, 333, 804, 492, 809, 429, 397, 395, 1139, 388, 389, 415, 78, 408],
      [1115, 275, 788, 997, 862, 205, 89],
      [799, 798, 823, 1115, 275, 747, 231, 192, 196, 636, 189, 966, 902, 900, 100, 174, 155, 852, 137, 33, 145, 140]
    ] (by decide +kernel)

private theorem block1277 {env : Nat → Bool}
    (prior : PrefixSat database env 1277) : PrefixSat database env 1285 :=
  Rup.checkBlock_sound prior
    [
      [1276, 1275, 217, 203],
      [202, 203, 11],
      [43, 93, 323, 390, 333, 395, 804, 809, 492],
      [386, 394, 808, 499, 804, 376, 492, 809, 429, 397, 395, 388, 390, 1219, 97, 1139, 408, 415],
      [408, 412, 415, 409, 1139, 404, 337, 113, 866],
      [1166, 326, 1246, 576, 1274, 1277, 208, 205, 390, 97, 1267, 325, 1115, 796, 569, 1280, 333, 323, 47, 1276, 220, 386, 210, 1279, 204, 394, 322, 330, 803, 484, 430, 397, 388, 1281, 429, 492, 370, 1059, 1219, 685],
      [1166, 326, 1246, 576, 1274, 1277, 208, 205, 1267, 325, 1115, 796, 569, 1280, 333, 323, 47, 335, 1276, 220, 386, 210, 1279, 204, 322, 330, 803, 484, 390, 97, 1282, 809, 435, 492, 412, 370, 409, 350, 404, 343, 113],
      [1267, 322, 1115, 1246, 576, 275, 788, 799, 798, 823, 386, 1166, 796, 569, 325, 326, 330, 803, 484, 810, 1274, 1276, 220, 1277, 208, 210, 205, 1279, 204, 1280, 333, 323, 47, 335, 1283, 395, 398, 809, 435, 388, 492, 418, 370, 350, 1219, 341, 106, 111, 338, 155, 402, 110, 38, 192, 188, 197]
    ] (by decide +kernel)

private theorem block1285 {env : Nat → Bool}
    (prior : PrefixSat database env 1285) : PrefixSat database env 1293 :=
  Rup.checkBlock_sound prior
    [
      [335, 1115, 796, 569, 386, 395, 809, 492, 1284, 1246, 576, 799, 798, 823, 803, 370, 484, 353, 350, 810, 337, 343, 398, 88, 388, 155, 106],
      [1246, 576, 1276, 1115, 796, 569, 275, 1268, 203, 217, 210, 45, 335, 1284, 788, 199, 799, 798, 823, 353, 350, 337, 343, 88, 153, 155, 101, 136, 144, 869, 170, 190, 159, 979, 151],
      [341, 339, 343, 97, 113, 409, 404],
      [412, 341, 339, 1287, 391, 114, 1229],
      [1267, 322, 329, 1115, 796, 569, 386, 395, 809, 492, 365, 1246, 576, 1276, 220, 1284, 275, 788, 799, 798, 823, 1268, 203, 204, 217, 210, 45, 1286, 364, 484, 810, 396, 398, 388, 1288, 354, 337, 106, 155, 38, 65, 188, 192, 197],
      [1115, 796, 569, 386, 395, 809, 492, 1284, 1246, 576, 803, 370, 1285, 484, 763, 338, 339, 1255, 1277],
      [1267, 322, 329, 386, 1115, 796, 569, 395, 1290, 332, 323, 1286, 1289, 364, 435, 484],
      [1115, 796, 569, 484, 435, 397, 388, 386, 394, 429, 492, 808, 482, 582, 430, 390, 389, 1284, 1267, 322, 329, 802, 475, 431, 1246, 576, 275, 788, 199, 844, 109, 420, 416, 190, 1139, 108, 343, 1224]
    ] (by decide +kernel)

private theorem block1293 {env : Nat → Bool}
    (prior : PrefixSat database env 1293) : PrefixSat database env 1301 :=
  Rup.checkBlock_sound prior
    [
      [1267, 332, 323, 1246, 576, 1276, 1115, 796, 569, 275, 1268, 203, 217, 210, 45, 220, 204, 322, 330, 830, 386, 394, 484, 430, 1291, 329, 429, 435, 492, 397, 365, 388, 351, 1292, 339, 341, 344, 354, 685, 337],
      [418, 397, 388, 1200, 404, 113, 344, 355, 337, 1139, 111, 415, 402, 408, 57],
      [1291, 390, 389, 1246, 576, 1276, 220, 1284, 1115, 796, 569, 386, 394, 808, 499, 1267, 322, 329, 366, 275, 788, 798, 332, 330, 323, 830, 1268, 203, 204, 217, 210, 45, 1293, 412, 1229, 844, 339, 1294, 809, 492, 365, 351, 342, 344, 340, 88, 113, 108, 153, 404, 189, 409, 197, 130, 192, 852],
      [1291, 389, 386, 394, 1115, 796, 569, 1267, 322, 329, 364, 1295, 370, 492, 429, 1229, 390, 809, 397, 388, 1200, 404, 808, 499, 371, 484, 430, 1246, 576, 1276, 1284, 275, 1268, 1270, 203, 339, 217, 114, 210],
      [1284, 1246, 576, 1277, 114, 210],
      [339, 348, 345, 344, 340, 351, 74, 335],
      [1291, 390, 389, 1284, 1267, 322, 329, 1246, 576, 799, 798, 823, 1115, 796, 569, 386, 394, 808, 499, 376, 364, 1295, 371, 370, 492, 809, 429, 397, 1229, 388, 1296, 323, 333, 1297, 339, 341, 354, 1298, 88, 155, 106, 337, 756, 1227],
      [1284, 1267, 1115, 1246, 576, 275, 386, 394, 796, 569, 1291, 389, 390, 1299, 353, 763, 1286, 338, 339, 323, 74, 1277, 1280, 93, 1297, 332, 333, 337, 210, 203, 1229, 803, 844, 484, 430, 435, 416, 1139]
    ] (by decide +kernel)

private theorem block1301 {env : Nat → Bool}
    (prior : PrefixSat database env 1301) : PrefixSat database env 1309 :=
  Rup.checkBlock_sound prior
    [
      [1246, 576, 1276, 1300, 205, 845, 208, 1278, 217],
      [1246, 576, 792, 677, 1115, 275, 997, 203, 218, 211, 1284, 208, 217, 231, 196, 188, 221, 998, 153, 798, 189, 636, 60, 140, 142, 170, 159, 151, 104, 339, 341, 796, 569, 386, 394, 808, 499, 1267, 322, 1301, 324, 330, 371, 350, 351, 376, 370, 344, 333, 1126],
      [1301, 324, 1267, 1246, 576, 799, 798, 823, 792, 677, 1115, 275, 386, 796, 569, 208, 997, 221, 203, 998, 218, 217, 153, 155, 211, 747, 231, 192, 196, 189, 869, 136, 1302, 335, 87, 127, 323, 389, 333, 395, 804, 809, 492],
      [386, 394, 808, 499, 804, 376, 492, 347, 809, 429, 342, 397, 395, 418, 388, 390, 1219, 111, 74, 402, 340, 53],
      [1267, 1301, 324, 1115, 796, 569, 1284, 1303, 205, 1304, 333, 323, 386, 394, 808, 499, 322, 330, 371, 1246, 576, 275, 788, 798, 809, 429, 397, 395, 418, 388, 389, 390, 1229, 74, 125, 99, 192, 401, 402, 197, 415, 111, 189, 966, 408, 336, 127, 174, 351, 147, 342, 138, 340, 133],
      [1267, 322, 1301, 324, 330, 1115, 796, 569, 1305, 492, 370, 347, 1303, 205, 1284, 1246, 576, 799, 798, 823, 386, 397, 395, 388, 390, 1219, 74, 106, 338, 155, 344, 88],
      [342, 788, 389, 390, 1229, 74, 125, 338, 340, 192, 344, 114, 747, 197, 210, 220, 189, 1119, 108],
      [1303, 205, 1115, 796, 569, 1267, 322, 1301, 324, 330, 803, 484, 810, 1284, 1246, 576, 275, 1304, 333, 323, 1305, 492, 370, 347, 1306, 435, 418, 1307, 398, 388, 1219, 111, 400, 402, 415, 99, 406, 403]
    ] (by decide +kernel)

private theorem block1309 {env : Nat → Bool}
    (prior : PrefixSat database env 1309) : PrefixSat database env 1317 :=
  Rup.checkBlock_sound prior
    [
      [1303, 205, 1267, 322, 1301, 324, 330, 1308, 1285, 390, 389, 335, 1115, 796, 569, 803, 484, 1284, 1246, 576, 275, 809, 435, 492, 1229, 804, 370, 333, 353, 350, 323, 337, 341, 343, 1145, 339, 114, 70, 210, 203, 204, 217, 108, 231, 189, 196],
      [1309, 397, 388, 1308, 335, 1303, 205, 1284, 1246, 576, 799, 798, 823, 350, 1219, 343, 106, 88, 155],
      [418, 1139, 111, 415, 402, 408, 57],
      [1115, 796, 569, 386, 394, 808, 499, 1246, 576, 792, 275, 677, 1267, 322, 1284, 1301, 324, 330, 371, 1303, 205, 1308, 1285, 389, 390, 1309, 397, 388, 1310, 376, 370, 333, 492, 323, 429, 1229, 1200, 404, 1311, 337, 354, 866, 341, 113, 339, 114, 210, 221, 1119],
      [1312, 1166, 92, 78, 326],
      [1166, 1115, 796, 569, 821, 325, 326, 327, 97, 340, 345, 352, 366, 372, 819, 330, 576, 322, 926, 1252],
      [1115, 275, 788, 799, 798, 823, 1313, 1312, 25, 796, 569, 821, 97, 1276, 340, 220, 345, 1247, 367, 356, 337, 125, 192, 197, 188, 189, 966, 127, 123, 174, 136, 210, 145, 1119, 217, 139, 203, 716],
      [321, 322, 15]
    ] (by decide +kernel)

private theorem block1317 {env : Nat → Bool}
    (prior : PrefixSat database env 1317) : PrefixSat database env 1325 :=
  Rup.checkBlock_sound prior
    [
      [1115, 336, 1312, 688, 408, 1313, 344, 351, 25, 1314, 1316, 329, 365, 818, 582, 276, 796, 569, 1114, 821, 372, 866, 1133, 352, 337, 576, 345, 125, 275, 677, 1315, 340, 192, 788, 114, 736, 747, 197, 210, 220, 189, 1119, 217, 1134, 203],
      [336, 1312, 25, 26, 401, 415, 408, 1313, 1314, 1316, 329, 1317, 330, 324, 97, 1315, 340, 576, 345, 819, 352, 366],
      [327, 329, 325, 1316],
      [1316, 74, 330, 340, 324, 51],
      [336, 1115, 796, 569, 499, 1319, 366, 352, 1312, 688, 344, 351, 371, 365, 491, 355, 576, 345, 337, 1320, 325, 330, 322, 926, 1252],
      [1166, 1312, 92, 326, 688, 341, 336, 321, 926, 113, 202, 217, 1276, 576, 491, 365, 351, 354, 342, 337, 51, 99, 340, 402, 80],
      [418, 1319, 336, 1312, 1166, 1115, 796, 569, 688, 1200, 341, 404, 1318, 389, 392, 808, 499, 1321, 92, 325, 326, 1322, 330, 371, 351, 354, 342, 337, 51, 340, 80, 400, 1162, 402, 408, 57],
      [1219, 376, 1312, 1166, 92, 1313, 325, 326, 408, 333, 330, 75, 415, 371, 323, 401, 354, 99, 337]
    ] (by decide +kernel)

private theorem block1325 {env : Nat → Bool}
    (prior : PrefixSat database env 1325) : PrefixSat database env 1333 :=
  Rup.checkBlock_sound prior
    [
      [194, 1312, 1115, 333, 330, 323, 370, 1133, 995, 576, 788, 1277, 197, 210, 189, 66],
      [99, 110, 192, 194, 232, 1325, 325, 71, 114, 202, 210, 778, 221, 204],
      [1219, 336, 1312, 1166, 1115, 351, 354, 344, 337, 338, 339, 735, 99, 1326, 324, 326, 333, 330, 71, 114, 323, 1133, 210, 576, 798, 275, 677, 1250, 1119],
      [412, 1312, 42, 1252, 204, 210, 112, 114, 408, 409, 340, 415, 404, 400, 56],
      [1276, 220, 332, 1319, 1115, 796, 569, 808, 499, 366, 352, 345, 1312, 1328, 323, 47, 99, 843],
      [1115, 1219, 1319, 364, 808, 482, 582, 276, 796, 569, 499, 366, 376, 336, 1324, 1327, 371, 365, 330, 491, 324, 325, 576, 1329, 337, 355, 344, 339, 114, 1277, 210],
      [611, 337, 355, 354, 344, 748],
      [393, 1319, 336, 1312, 1166, 1115, 796, 569, 390, 391, 392, 395, 808, 611, 499, 366, 1330, 321, 322, 1316, 326, 75, 1331, 47, 99, 843]
    ] (by decide +kernel)

private theorem block1333 {env : Nat → Bool}
    (prior : PrefixSat database env 1333) : PrefixSat database env 1341 :=
  Rup.checkBlock_sound prior
    [
      [418, 1219, 1319, 1312, 1115, 796, 569, 1332, 1200, 1318, 1323, 404, 389, 492, 392, 370, 808, 1321, 92, 1322, 325, 330],
      [1319, 364, 482, 582, 800, 796, 569, 499, 371, 370, 351, 491, 342, 576, 340, 798, 275, 110, 788, 192, 194, 197, 188, 189, 966, 128, 123, 174, 140, 767, 145, 203, 930],
      [393, 1219, 1319, 364, 336, 1312, 1166, 1115, 412, 407, 1333, 403, 1035, 1229, 405, 406, 409, 389, 391, 415, 395, 1321, 400, 401, 611, 92, 55, 325, 326, 1334, 330, 321, 322, 926, 113, 1252, 576, 491, 365, 351, 354, 342, 337, 340, 112, 110, 204, 192, 912, 194],
      [1166, 1312, 92, 326, 1115, 796, 569, 322, 926, 75, 389, 392, 429, 492, 483, 370, 576, 1252],
      [1115, 796, 569, 423, 499, 336, 1166, 371, 370, 351, 492, 429, 392, 394, 389, 390, 611, 734, 354, 337],
      [1219, 1335, 1337, 332, 423, 393, 1319, 364, 336, 1312, 1115, 796, 569, 324, 325, 92, 343, 1321, 390, 392, 429, 492, 483, 365, 576, 351, 354, 275, 1276, 344, 337, 788, 220, 338, 339, 199, 71, 49, 1277, 204, 323, 210, 1254],
      [1219, 1319, 364, 1335, 423, 1337, 1338, 330, 322, 926, 1336, 1252, 1321, 576, 390, 483, 392, 429],
      [322, 926, 1252]
    ] (by decide +kernel)

private theorem block1341 {env : Nat → Bool}
    (prior : PrefixSat database env 1341) : PrefixSat database env 1349 :=
  Rup.checkBlock_sound prior
    [
      [1319, 336, 1312, 1115, 796, 569, 1219, 364, 1339, 809, 492, 483, 365, 370, 576, 351, 332, 798, 275, 788, 199, 1340, 330, 324, 325, 1276, 92, 220, 343, 344, 354, 338, 339, 337, 71, 1277, 47, 204, 210, 323, 107, 89, 153, 189, 190, 197, 104, 192, 852],
      [1115, 275, 788, 199, 330, 324, 1276, 220, 1341, 387, 796, 569, 1319, 336, 1312, 325, 92, 343, 350, 364, 484, 810, 396, 394, 808, 499, 366, 352, 345, 42, 1252, 204, 210, 66, 1260, 189, 339, 340, 197, 344, 192, 355, 110, 337, 843, 74, 391],
      [336, 1319, 1115, 796, 569, 1341, 387, 394, 808, 499, 366, 352, 1312, 330, 325, 92, 345, 343, 324, 332, 275, 1276, 220, 1342, 323, 1268, 203, 204, 217, 857, 210, 337, 355, 354, 344, 365, 339, 492, 809, 429, 395, 412, 844],
      [1341, 387, 394, 808, 1319, 336, 1312, 330, 325, 92, 343, 350, 364, 1343, 576, 491, 483, 365, 809, 351, 354, 395, 344, 337, 390, 338, 74],
      [803, 394, 808, 1312, 1166, 491, 1133, 483, 370, 92, 809, 429, 350, 326, 395, 341, 389, 390, 338, 339, 97, 54, 408, 400, 415],
      [336, 370, 1076, 353, 47, 337],
      [1166, 1312, 92, 326, 325, 336, 1341, 387, 1345, 576, 394, 1115, 796, 569, 338, 339, 1277, 210, 1346, 492, 809, 429, 395, 389, 390, 54, 97, 400, 408, 415],
      [1115, 336, 1341, 387, 1345, 576, 275, 788, 798, 796, 569, 394, 808, 499, 371, 351, 342, 1312, 1166, 92, 326, 1347, 341, 350, 354, 370, 1337, 337, 492, 809, 395, 389, 390, 1229, 125, 192, 197, 188, 189, 966, 127, 174, 136, 145, 140, 128, 401, 735, 415, 340, 408, 97]
    ] (by decide +kernel)

private theorem block1349 {env : Nat → Bool}
    (prior : PrefixSat database env 1349) : PrefixSat database env 1357 :=
  Rup.checkBlock_sound prior
    [
      [1115, 796, 569, 1341, 387, 394, 808, 499, 336, 1166, 371, 351, 1348, 343, 866, 344, 350, 337, 338, 339, 370, 1337, 492, 809, 395, 389, 390, 1229, 74, 80, 326, 400, 97, 415, 408],
      [1319, 394, 808, 491, 365, 1115, 353, 354, 856, 364, 343, 203, 1131, 482, 483, 217, 582, 809, 276, 285, 395, 237, 389, 390, 1155, 120, 204, 636, 912],
      [336, 1312, 1166, 1115, 1319, 1341, 387, 394, 808, 1349, 1344, 321, 322, 926, 1316, 1340, 325, 326, 576, 491, 365, 351, 342, 1350, 337, 47, 339, 340, 341, 344, 350, 364, 483, 809, 429, 395, 389, 390, 1229, 54, 125, 400, 192, 415, 194, 406, 408, 912, 404, 112, 204, 113],
      [214, 322, 321, 699, 276, 1222, 237, 1155],
      [759, 587, 277, 322, 321, 735, 110, 192, 415, 831, 408, 112],
      [394, 802, 676, 322, 395, 389, 390, 1352, 582, 482, 364, 350, 1097, 341, 338, 54, 400, 1353, 473, 429],
      [1312, 92, 325, 327, 802, 1351, 205, 322, 69, 211, 676, 1235, 336, 1166, 1115, 1170, 1354, 809, 435, 483, 473, 364, 582, 353, 350, 1352, 337, 341, 391, 338, 54, 1353, 400],
      [322, 1351, 205, 1312, 1115, 92, 69, 676, 325, 211, 327, 1355, 387, 1219, 75, 364, 482, 483, 582, 809, 1352, 393, 391]
    ] (by decide +kernel)

private theorem block1357 {env : Nat → Bool}
    (prior : PrefixSat database env 1357) : PrefixSat database env 1365 :=
  Rup.checkBlock_sound prior
    [
      [393, 1312, 1115, 389, 391, 392, 395, 808, 387, 491, 688, 344, 351, 359, 365, 482, 990, 582, 699, 276, 1222],
      [699, 276, 1222],
      [1115, 1312, 321, 992, 358, 472, 587, 277, 322, 327, 990, 325, 202, 1358, 582, 482, 1104, 359, 713, 351, 429, 344, 1229, 735, 339, 114, 110, 825, 192, 204, 194, 222, 233],
      [336, 1356, 1357, 397, 343, 321, 1312, 1115, 491, 1359, 365, 351, 354, 1106, 344, 337, 713, 339, 429, 842, 49, 1353, 841, 400],
      [713, 338, 344, 394, 387, 336, 352, 355, 345, 337, 340, 49],
      [1115, 360, 366, 818, 990, 582, 1358],
      [358, 1115, 483, 473, 364, 582, 990, 1358],
      [1312, 321, 1356, 992, 819, 1362, 1361, 808, 1363, 809, 1360]
    ] (by decide +kernel)

private theorem block1365 {env : Nat → Bool}
    (prior : PrefixSat database env 1365) : PrefixSat database env 1373 :=
  Rup.checkBlock_sound prior
    [
      [189, 196, 231, 322, 321, 276, 285, 237, 232, 823, 199, 197, 221, 190, 192, 204, 64, 154, 155, 852, 107, 104, 337, 751],
      [1351, 205, 208, 1364, 211, 1278, 217, 322, 66, 189, 196, 231, 1312, 321, 1356, 992, 358, 472, 587, 294, 343, 336, 1115, 327, 990, 325, 1365, 582, 482, 359, 351, 354, 344, 337, 339, 49, 387, 395, 389, 1229, 114],
      [189, 196, 231, 358, 472, 587, 294, 322, 321, 364, 365, 482, 354, 582, 337, 276, 285, 237, 232, 823, 199, 851, 221, 190, 204, 64, 107, 155],
      [1351, 205, 208, 1364, 211, 1278, 217, 322, 66, 189, 196, 231, 1312, 321, 1356, 992, 358, 343, 1115, 491, 472, 360, 587, 1361, 294, 1367, 327, 990, 325, 1365, 582, 473, 809, 429, 1366],
      [819, 322, 321, 1351, 205, 208, 1312, 1115, 1356, 1364, 211, 66, 1278, 189, 217, 196, 231, 1368, 808, 1361, 360, 366, 489, 818, 327, 990, 587, 582, 325, 294, 1365],
      [1351, 205, 208, 322, 1166, 1369, 326, 42, 202, 217, 1115, 276, 237, 199, 1358, 211, 800, 1312, 92, 321, 189, 190, 196, 231, 232, 285, 221, 823, 204, 64, 154, 155, 156, 107, 84, 174, 337, 139, 751, 145, 104, 925],
      [154, 155, 159, 84, 170, 139, 142],
      [150, 202, 217, 237, 636, 232, 221, 204, 1371, 64, 37, 188, 192, 197]
    ] (by decide +kernel)

private theorem block1373 {env : Nat → Bool}
    (prior : PrefixSat database env 1373) : PrefixSat database env 1381 :=
  Rup.checkBlock_sound prior
    [
      [208, 1131, 997],
      [1369, 324, 327, 1312, 321, 1166, 326, 92, 992, 364, 817, 587, 1351, 205, 322, 1373, 294, 42, 208, 1115, 276, 1358, 1370, 285, 211, 63, 823, 1372],
      [321, 336, 1312, 1166, 1369, 324, 326, 327, 92, 992, 364, 1374, 582, 818, 482, 365, 808, 351, 713, 344, 338],
      [1351, 205, 1115, 322, 1373, 1375, 275, 576],
      [1376, 1351, 205, 208, 336, 1312, 1166, 1115, 796, 569, 798, 799, 792, 275, 677, 823, 997, 1373, 221, 203, 998, 217, 218, 155, 1276, 747, 211, 324, 326, 192, 330, 92, 1114, 866, 333, 337, 323, 87],
      [194, 192, 329, 336, 343, 1133, 1243, 332, 330, 483, 323, 324, 809, 839, 397, 491, 482, 365, 582, 354, 1106, 800, 337, 105, 87, 754, 155],
      [1377, 576, 1376, 1351, 205, 208, 336, 1312, 1166, 1115, 226, 997, 1373, 221, 203, 1119, 998, 217, 218, 231, 211, 196, 189, 1378, 92, 325, 326, 330, 676, 803, 491, 483, 370, 1076, 809, 350, 108, 611, 390, 395],
      [1379, 1377, 576, 1376, 1351, 205, 208, 336, 1312, 1166, 1115, 325, 326, 721, 330, 707, 582, 803, 1133, 337, 276, 285, 483, 676, 809, 491, 804, 370, 333, 350, 323, 341, 611, 338, 339, 394, 395, 429, 389, 390, 1229, 735, 54, 110, 400, 192, 415, 194, 406, 408, 232, 404, 130, 221, 113, 151, 709, 202, 204, 159, 217, 170, 237, 144, 197, 963]
    ] (by decide +kernel)

private theorem block1381 {env : Nat → Bool}
    (prior : PrefixSat database env 1381) : PrefixSat database env 1389 :=
  Rup.checkBlock_sound prior
    [
      [1379, 1376, 329, 1377, 576, 819, 366, 1351, 336, 1312, 1115, 1380, 92, 343, 1133, 1243, 332, 330, 817, 483, 323, 324, 587, 809, 1361, 294, 397, 808, 429, 491, 482, 365, 582, 351, 354, 1106, 285, 344, 337, 823, 339, 49, 387, 395, 389, 390, 1229, 735, 114, 77, 837, 400, 121, 415, 1371, 408, 151, 130],
      [336, 343, 350, 364, 483, 208, 202, 217, 491, 482, 365, 582, 351, 354, 276, 1358, 344, 337, 237, 211, 339, 199, 66, 189, 190, 196, 109, 232, 923, 221, 204],
      [1381, 336, 1376, 329, 1377, 576, 819, 366, 352, 1351, 205, 1312, 1115, 92, 42, 1133, 345, 330, 324, 1382, 808, 392, 394, 713, 390, 387, 338, 340, 51, 344, 337, 355],
      [1312, 1166, 1115, 336, 1351, 205, 1376, 1377, 576, 1381, 1383, 325, 326, 721, 330, 582, 803, 1133, 276, 483, 69, 676, 809, 211, 491, 214, 1358, 370, 237, 40, 350, 188, 341, 611, 197, 338, 394, 395, 192, 429, 389, 110, 735],
      [1115, 276, 40, 188, 196, 232, 800, 1312, 1373, 211, 285, 214, 218, 823, 237, 203, 851, 197, 107, 192, 153, 155, 35, 852],
      [1139, 1311, 415, 403, 406],
      [803, 483, 809, 393, 1384, 1312, 1166, 1115, 69, 676, 491, 370, 347, 1097, 342, 20, 340, 713, 52, 429, 389, 391, 395, 387, 1386, 205, 211, 1385, 1358],
      [208, 803, 483, 809, 393, 276, 808, 429, 491, 412, 370, 347, 344, 338, 688, 391, 735, 98, 94, 110, 404, 202, 1358, 192, 409, 217, 211, 123, 237, 189, 197]
    ] (by decide +kernel)

private theorem block1389 {env : Nat → Bool}
    (prior : PrefixSat database env 1389) : PrefixSat database env 1397 :=
  Rup.checkBlock_sound prior
    [
      [1133, 335, 819, 371, 348, 345, 1388, 392, 713, 390, 340, 51],
      [803, 483, 809, 394, 395, 808, 429, 389, 390, 491, 1244, 370],
      [803, 483, 808, 429, 491, 418, 370, 402, 347, 79, 344, 339],
      [819, 1384, 1312, 1166, 1115, 325, 326, 721, 330, 582, 803, 371, 483, 348, 809, 1387, 1133, 345, 335, 1390, 387, 1389, 205, 1139, 111, 1162, 406, 404, 1391, 392, 713, 390, 340, 51],
      [1384, 1312, 423, 1035, 1386, 1200, 205, 404, 208, 211, 124, 217, 66, 237, 190, 199],
      [713, 338, 344, 394, 387, 392, 390, 348, 351, 345, 335, 340, 51],
      [1384, 1176, 713, 338, 344, 347, 364, 483, 809, 394, 387, 392, 390, 202, 1115, 1394, 365, 818, 491, 582, 276, 1358, 1393],
      [1392, 42, 1312, 92, 819, 1384, 1176, 1115, 392, 394, 713, 389, 390, 387, 338, 344, 347, 364, 483, 809, 1395, 324, 330, 371, 370, 348, 818, 491, 345, 582, 423, 1035, 340, 1358, 1386, 114, 205, 211]
    ] (by decide +kernel)

private theorem block1397 {env : Nat → Bool}
    (prior : PrefixSat database env 1397) : PrefixSat database env 1405 :=
  Rup.checkBlock_sound prior
    [
      [808, 491, 42, 1312, 92, 1384, 1115, 803, 370, 483, 482, 347, 809, 429, 582, 344, 393, 1358, 338, 339, 688, 391, 98, 1229, 114, 404, 211, 406, 205, 415, 1139],
      [404, 406, 419, 324, 202, 1384, 1312, 1115, 1139, 111, 416, 1162, 402, 407, 110, 405, 192, 114, 194, 210, 786, 232, 204, 221],
      [208, 211, 217, 66, 109, 237, 190, 199],
      [403, 405, 406, 79, 419, 402],
      [202, 217, 237, 199, 188, 190, 196, 89, 232, 204, 221],
      [1115, 42, 1358, 276, 324, 202, 1384, 1176, 1312, 1399, 205, 1139, 111, 416, 407, 1400, 114, 210, 1401, 124, 404, 1398, 406, 338, 1162, 763, 483, 364],
      [1115, 276, 324, 1312, 92, 1384, 1176, 808, 491, 365, 348, 345, 1235, 430, 42, 393, 391, 1402, 339, 340, 344, 763, 98, 351, 364, 404, 335, 483, 406, 429, 412, 735, 415, 409, 110, 1139, 112, 192, 205, 204, 194, 208, 221, 232],
      [202, 1384, 1312, 208, 211, 217, 66, 237, 189, 199, 196, 190, 232, 124, 221, 404, 204, 409, 112]
    ] (by decide +kernel)

private theorem block1405 {env : Nat → Bool}
    (prior : PrefixSat database env 1405) : PrefixSat database env 1413 :=
  Rup.checkBlock_sound prior
    [
      [324, 1312, 92, 343, 42, 1235, 1384, 1176, 1115, 276, 1358, 1403, 809, 435, 483, 412, 418, 364, 763, 350, 339, 335, 1404, 205, 111, 400, 402, 415, 79, 406, 404],
      [324, 1115, 1384, 1176, 802, 808, 472, 587, 277, 1235, 1312, 1166, 1405, 582, 482, 473, 364, 809, 429, 763, 1097, 393, 412, 338, 391, 407, 1229, 98, 735, 404, 110, 406, 192, 415, 194, 1139, 233, 205, 1184],
      [1312, 1392, 92, 1384, 1176, 1396, 808, 491, 365, 348, 345, 42, 1115, 1397, 330, 324, 1406, 688, 344, 763, 351, 364, 335, 483, 482, 1320, 429, 582, 205, 412, 276, 1358, 1404],
      [338, 339, 105, 104, 152],
      [42, 202, 208, 217, 1373, 1384, 1176, 808, 491, 365, 1312, 92, 1115, 276, 1358, 285, 237, 211, 199, 66, 190, 189, 118, 197, 139, 192, 142, 170, 161, 1408, 344, 763, 351, 364, 335, 483, 1404, 429, 412],
      [808, 802, 482, 473, 364, 809, 429, 763, 350, 395, 338, 389, 390, 1138],
      [395, 1139, 390, 415, 97, 408],
      [339, 338, 324, 1235, 810, 396, 202, 1312, 92, 343, 1384, 1176, 1115, 1411, 809, 483, 364, 350, 335, 74, 1255, 391, 1401, 735, 109, 110, 786, 192, 204, 194, 221, 232]
    ] (by decide +kernel)

private theorem block1413 {env : Nat → Bool}
    (prior : PrefixSat database env 1413) : PrefixSat database env 1421 :=
  Rup.checkBlock_sound prior
    [
      [324, 1384, 1176, 1312, 92, 343, 1410, 582, 1409, 205, 1115, 276, 42, 1235, 1166, 338, 1412, 435, 429, 397, 395, 483, 389, 390, 364, 918, 74],
      [1384, 1176, 1312, 1392, 92, 343, 1396, 808, 491, 365, 1407, 387, 1390, 330, 324, 1410, 582, 1409, 205, 1413, 763, 364, 483, 809, 429, 395, 1411, 390, 1298],
      [365, 370, 351, 332, 830, 323],
      [324, 1176, 366, 713, 1394, 371, 332, 323, 73, 830, 340, 352, 345],
      [1166, 100, 84, 326],
      [328, 102, 335, 1133, 120, 103, 389, 321, 392, 331, 808, 804, 491],
      [819, 806, 334, 1418, 322, 323, 331, 718, 376, 347],
      [32, 188, 196, 60, 1417, 206, 211, 214, 231, 791, 569, 821, 328, 372, 1419, 576, 792, 232, 215, 212, 207, 101, 719, 820, 499, 809, 808, 1035, 731, 392, 337, 390, 125]
    ] (by decide +kernel)

private theorem block1421 {env : Nat → Bool}
    (prior : PrefixSat database env 1421) : PrefixSat database env 1429 :=
  Rup.checkBlock_sound prior
    [
      [335, 803, 1133, 483, 676, 103, 809, 491, 804, 370, 333, 1097, 323],
      [327, 819, 366, 335, 352, 1421, 330, 321, 103, 115, 718, 345, 340, 351, 713, 365, 808, 491],
      [322, 330, 804, 370, 333, 347, 323, 718],
      [819, 1422, 102, 322, 330, 371, 1423, 491, 808, 676, 1394],
      [32, 188, 196, 60, 1417, 206, 211, 214, 231, 791, 569, 821, 325, 327, 1420, 326, 1424, 576, 845, 101, 875, 1044, 499, 366, 719, 330, 321, 322, 718, 102, 355, 337],
      [370, 332, 322, 323, 329, 718, 1415],
      [17, 103, 115, 337, 751],
      [1006, 491, 1419, 338, 341, 1424, 763, 1426, 102, 335, 1427, 321, 329, 365, 364, 351, 354, 483, 342, 344, 337, 424, 809, 340, 120, 129, 389, 400, 395, 416, 386, 407, 132, 1400]
    ] (by decide +kernel)

private theorem block1429 {env : Nat → Bool}
    (prior : PrefixSat database env 1429) : PrefixSat database env 1437 :=
  Rup.checkBlock_sound prior
    [
      [1417, 60, 32, 188, 196, 1425, 65, 1006, 116, 207, 338, 212, 341, 215, 232, 792, 576, 491, 1428, 324, 327, 1423, 365, 102, 335, 350, 351, 370, 718, 330, 321],
      [325, 819, 322, 721, 330, 582, 371, 699, 348, 219, 212, 207, 101, 1044, 1072],
      [325, 1048, 701, 582, 101, 699, 207, 219, 212],
      [341, 343, 611, 339, 120, 115, 389, 321, 395, 330, 809, 803, 483],
      [491, 1431],
      [325, 1430, 102, 335, 1432, 1433, 808, 1035, 676, 394, 1133, 387, 330, 135, 321],
      [325, 491, 1433, 804, 1432, 331, 322],
      [819, 806, 1434, 326, 334, 1435, 423, 808, 1035, 392, 394, 389, 390, 387, 135, 321, 323, 331, 120, 1244, 376]
    ] (by decide +kernel)

private theorem block1437 {env : Nat → Bool}
    (prior : PrefixSat database env 1437) : PrefixSat database env 1445 :=
  Rup.checkBlock_sound prior
    [
      [322, 804, 333, 330, 323, 370, 115, 763, 339],
      [1006, 491, 1437, 322, 329, 365, 830, 115, 351, 339, 342, 341, 340, 1243, 354, 713, 483, 429, 809, 828, 393, 827, 101, 337, 1263, 74, 395, 391, 387, 1229, 135],
      [1006, 491, 803, 1081, 370, 483, 582, 763, 793, 699, 338, 339, 828, 89, 710],
      [1438, 323],
      [17, 16, 115, 337, 207, 339, 212, 341, 219, 354, 699, 359, 582, 482],
      [341, 763, 354, 364, 337, 482, 101, 582, 207, 699, 212, 219],
      [32, 188, 196, 60, 1417, 206, 211, 1429, 202, 218, 232, 792, 576, 1436, 1006, 491, 214, 231, 791, 569, 976, 1439, 328, 332, 1440, 102, 1441, 321, 329, 365, 1442, 339, 89, 207, 212, 219, 699, 582, 482, 473, 364, 809, 1097],
      [804, 333, 322, 323, 330, 115, 803, 339, 482, 341, 582, 701, 699, 101, 219, 207, 212]
    ] (by decide +kernel)

private theorem block1445 {env : Nat → Bool}
    (prior : PrefixSat database env 1445) : PrefixSat database env 1453 :=
  Rup.checkBlock_sound prior
    [
      [60, 1417, 206, 211, 32, 188, 196, 1429, 202, 218, 232, 792, 576, 1436, 1006, 491, 1443, 324, 327, 1444, 102, 1432, 335, 701, 350, 101, 364, 207, 482, 212, 582, 219, 699],
      [325, 322, 721, 330, 582, 699, 219, 212, 207, 101, 336, 1072, 1133, 676],
      [343, 802, 482, 473, 832, 364, 809, 336, 347, 687, 344, 387, 338, 395, 94, 389],
      [103, 343, 354, 1447, 582, 699, 219, 212, 207, 101, 336, 351, 344, 337, 339, 47],
      [1446, 325, 327, 491, 365, 1448, 321, 721, 330, 582, 803, 370, 699, 483, 219, 809, 212, 207, 101, 336, 1219, 1133, 387, 120, 395, 389],
      [1449, 808, 1035, 394, 132, 386],
      [803, 364, 328, 1097, 350, 919],
      [325, 327, 802, 206, 211, 203, 218, 232, 792, 576, 759, 587, 794, 234, 1446, 1450, 204, 223, 222, 212, 699, 207, 582, 101, 818, 473, 721, 336, 365, 809, 321, 1451, 482, 808, 676, 1394]
    ] (by decide +kernel)

private theorem block1453 {env : Nat → Bool}
    (prior : PrefixSat database env 1453) : PrefixSat database env 1461 :=
  Rup.checkBlock_sound prior
    [
      [328, 803, 203, 206, 211, 491, 482, 804, 582, 331, 699, 321, 222, 219, 204, 212, 103, 207, 1133, 101, 336],
      [819, 806, 60, 334, 1453, 423, 808, 1035, 392, 394, 389, 390, 387, 135, 321, 331, 323, 376, 120, 1244],
      [1452, 326],
      [17, 16, 336, 207, 212, 223, 234, 794, 587, 813, 472, 809, 358, 1219, 350, 387, 343, 395, 120, 389],
      [206, 211, 222, 699, 582, 482, 1456, 321, 329, 802, 759, 364, 473, 587, 763, 794, 338, 339, 234, 713, 129, 223, 429, 400, 212, 415, 207, 408, 133],
      [203, 1417, 32, 188, 196, 1457, 204, 65, 116, 207, 338, 212, 763, 219, 699, 582, 482, 364, 327, 329, 321, 103, 1104],
      [322, 329, 802, 206, 211, 222, 223, 699, 212, 582, 207, 1081, 482, 473, 101, 332, 1243, 364, 809, 323, 919, 353, 337],
      [32, 188, 196, 1417, 1455, 203, 1458, 322, 329, 759, 587, 794, 234, 1459, 204, 65, 116, 207, 338, 212, 341, 219, 1243, 699, 482, 582]
    ] (by decide +kernel)

private theorem block1461 {env : Nat → Bool}
    (prior : PrefixSat database env 1461) : PrefixSat database env 1469 :=
  Rup.checkBlock_sound prior
    [
      [1417, 1445, 32, 188, 196, 60, 206, 211, 203, 218, 232, 792, 576, 1454, 1460, 808, 1035, 676, 394, 1394, 386, 387, 132, 135, 204, 321, 222, 329, 699, 365, 582, 818],
      [327, 802, 206, 211, 222, 223, 699, 212, 582, 207, 482, 473, 101, 803, 364, 809, 336, 330, 353, 350, 321, 337, 919],
      [327, 802, 203, 472, 587, 794, 234, 1462, 204, 65, 116, 207, 338, 212, 219, 699, 582, 482, 803, 364, 330, 347, 321, 344, 103],
      [101, 125, 337],
      [32, 188, 196, 60, 1417, 206, 211, 1445, 203, 218, 232, 792, 576, 819, 1454, 1455, 1461, 324, 1463, 808, 1035, 392, 394, 713, 389, 390, 387, 611, 338, 135, 321, 330, 371, 354, 1464, 207, 212, 219, 699, 582, 818, 804, 370, 333, 347, 323, 344, 120],
      [203, 218, 238, 793, 582, 325, 721, 327, 321, 322, 759, 587, 794, 239, 222, 204, 103, 1447],
      [206, 211, 222, 223, 239, 212, 794, 207, 587, 759, 329, 855, 321],
      [206, 211, 203, 812, 591, 762, 1466, 1467, 204, 65, 116, 207, 338, 212, 763, 219, 358, 239, 472, 794, 587]
    ] (by decide +kernel)

private theorem block1469 {env : Nat → Bool}
    (prior : PrefixSat database env 1469) : PrefixSat database env 1477 :=
  Rup.checkBlock_sound prior
    [
      [203, 32, 188, 197, 100, 206, 211, 218, 238, 793, 582, 818, 1468, 808, 1035, 676, 394, 1394, 387, 365, 135, 329, 321],
      [203, 206, 211, 218, 238, 793, 582, 324, 327, 802, 482, 472, 803, 587, 328, 794, 326, 239, 222, 219, 204, 212, 65, 207],
      [324, 203, 206, 211, 218, 238, 793, 582, 818, 804, 333, 1470, 423, 808, 1035, 418, 392, 394, 389, 390, 386, 387, 135, 26, 321, 323, 402, 330, 129, 370, 1240],
      [203, 217, 237, 792, 576, 491, 804, 328, 331, 803, 370, 321, 322, 482, 582, 793, 238, 221, 204, 103, 1390, 992, 386],
      [327, 802, 472, 587, 794, 239, 210, 221, 222, 238, 211, 793, 205, 582, 1316, 482, 330, 803],
      [324, 327, 210, 203, 1472, 326, 1473, 204, 65, 116, 205, 338, 211, 341, 218, 238, 793, 582, 482, 364, 1243, 350, 44, 336],
      [203, 32, 188, 197, 210, 217, 237, 792, 576, 819, 1469, 324, 1471, 1474, 423, 808, 1035, 418, 392, 394, 713, 905, 389, 390, 386, 387, 376, 127, 135, 26, 728, 321, 402, 331, 96, 326],
      [203, 217, 237, 792, 576, 387, 394, 325, 721, 330, 582, 803, 793, 483, 238, 809, 429, 221, 397, 395, 204, 388, 389, 132, 1229]
    ] (by decide +kernel)

private theorem block1477 {env : Nat → Bool}
    (prior : PrefixSat database env 1477) : PrefixSat database env 1485 :=
  Rup.checkBlock_sound prior
    [
      [321, 329, 759, 587, 794, 239, 394, 808, 206, 208, 802, 221, 222, 238, 209, 793, 207, 582, 473, 482, 1081, 809, 364, 332, 395, 763, 323, 390, 338, 1097, 74],
      [83, 321, 329, 203, 100, 117, 206, 387, 208, 394, 217, 808, 237, 792, 576, 491, 804, 331, 1476, 1477, 204, 65, 116, 207, 338, 209, 763, 218, 364, 238, 482, 793, 582],
      [203, 206, 208, 217, 237, 792, 576, 324, 330, 803, 482, 491, 582, 804, 793, 331, 238, 326, 218, 221, 209, 204, 207, 65],
      [324, 330, 203, 206, 208, 217, 237, 792, 576, 819, 371, 1479, 808, 1035, 392, 394, 713, 389, 390, 387, 126, 336, 1219, 351, 376, 342, 331, 340, 326, 114],
      [788, 791, 569, 499, 806, 321, 334, 331, 1472, 323, 804, 208, 491, 205, 576, 13, 792, 204, 237, 220],
      [321, 330, 803, 483, 491, 809, 804, 370, 393, 397, 333, 323, 906, 389, 391, 395, 126, 387, 1219],
      [321, 1480, 324, 203, 1481, 326, 1482, 576, 792, 237, 220, 217, 204, 208, 65, 205],
      [32, 188, 1465, 191, 197, 788, 791, 569, 821, 1475, 83, 321, 1478, 324, 330, 1480, 1483, 423, 808, 418, 392, 394, 389, 390, 386, 387, 611, 127, 126, 26, 337, 402, 866, 354, 96, 377, 326, 331]
    ] (by decide +kernel)

private theorem block1485 {env : Nat → Bool}
    (prior : PrefixSat database env 1485) : PrefixSat database env 1493 :=
  Rup.checkBlock_sound prior
    [
      [325, 214, 237, 792, 576, 491, 1037, 1048, 1424, 582, 202, 793, 218, 238],
      [976, 472, 587, 794, 239, 206, 211, 214, 237, 792, 576, 491, 804, 325, 1485, 341, 339, 115, 89, 321, 207, 331, 212, 1424, 219, 202],
      [206, 211, 218, 219, 238, 212, 793, 207, 582, 16, 482, 1243],
      [1486, 976, 472, 587, 794, 239, 206, 211, 214, 237, 792, 576, 491, 115, 339, 341, 763, 1037, 1487, 202, 1424, 1426, 102, 1427],
      [321, 329, 976, 472, 587, 794, 239, 206, 211, 214, 237, 792, 576, 218, 219, 1439, 238, 212, 332, 793, 207, 323, 582, 858, 102, 335],
      [100, 1484, 37, 32, 188, 1465, 191, 197, 1486, 1488, 321, 329, 1489, 202, 65, 116, 207, 338, 212, 763, 215, 364, 238, 482, 793, 582],
      [1484, 37, 32, 188, 1465, 191, 197, 100, 206, 211, 214, 237, 792, 576, 819, 1490, 808, 1035, 676, 1006, 394, 1394, 325, 387, 371, 135, 330, 321],
      [804, 1037, 331, 341, 321, 339, 115]
    ] (by decide +kernel)

private theorem block1493 {env : Nat → Bool}
    (prior : PrefixSat database env 1493) : PrefixSat database env 1501 :=
  Rup.checkBlock_sound prior
    [
      [802, 473, 482, 809, 364, 1243, 1097, 102],
      [206, 211, 215, 218, 212, 202, 207, 65],
      [206, 211, 214, 237, 792, 576, 324, 327, 491, 1492, 326, 1494, 238, 793, 582, 482, 1493, 803, 341, 330, 339, 321, 115],
      [206, 211, 214, 237, 792, 576, 819, 806, 1495, 423, 808, 1035, 1006, 418, 392, 394, 326, 389, 390, 386, 387, 334, 135, 26, 321, 323, 402, 331, 129, 376, 1240],
      [328, 371, 347, 351, 376, 335, 331, 102, 322],
      [788, 791, 569, 499, 806, 210, 326, 328, 334, 1492, 492, 491, 809, 576, 792, 237, 214, 217, 211, 202, 205, 719, 1497, 718, 321, 323, 331, 102, 376, 335, 350, 341, 611, 338, 395, 94, 389],
      [102, 46, 335, 344, 351],
      [339, 341, 327, 491, 365, 701, 1499, 322, 1423, 1243, 330, 202, 483, 370, 218, 809, 347, 350, 211, 393, 342, 335, 205, 340, 127, 74, 391]
    ] (by decide +kernel)

private theorem block1501 {env : Nat → Bool}
    (prior : PrefixSat database env 1501) : PrefixSat database env 1509 :=
  Rup.checkBlock_sound prior
    [
      [210, 214, 217, 211, 202, 205, 65],
      [491, 1492, 327, 339, 341, 1500, 238, 1493, 793, 582],
      [324, 37, 1498, 1501, 237, 792, 576, 491, 804, 1492, 333, 1502, 115, 321, 323, 330, 102, 803, 370, 1097, 483, 809],
      [32, 188, 1465, 191, 197, 788, 791, 569, 821, 1484, 37, 1491, 1496, 1503, 423, 808, 1035, 1006, 418, 392, 394, 713, 905, 326, 389, 390, 386, 387, 382, 334, 127, 135, 26, 335, 321, 323, 402, 331, 129, 377, 340, 351, 342],
      [206, 205, 1351, 101],
      [103, 1447],
      [325, 327, 759, 587, 794, 192, 197, 1466, 203, 210, 211, 217, 1505, 193, 198, 243, 244, 793, 221, 582, 204, 721, 322, 1506, 321],
      [759, 587, 794, 244, 206, 207, 678, 208, 45, 217, 335, 243, 832, 793, 582]
    ] (by decide +kernel)

private theorem block1509 {env : Nat → Bool}
    (prior : PrefixSat database env 1509) : PrefixSat database env 1517 :=
  Rup.checkBlock_sound prior
    [
      [759, 587, 794, 244, 203, 322, 926, 217, 221, 243, 204, 793, 1506, 582],
      [387, 1466, 209, 325, 327, 203, 1508, 1509, 1476, 330, 208, 746, 803, 205, 1072, 483, 126, 809, 390, 395],
      [32, 1504, 203, 704, 792, 576, 491, 804, 188, 192, 197, 325, 1507, 60, 117, 193, 198, 1510, 321, 331, 1476, 1482, 208, 206],
      [203, 1467, 204, 116, 103, 338, 343, 763, 1487, 358, 239, 472, 794, 587],
      [203, 210, 217, 243, 793, 582, 812, 591, 795, 245, 322, 1316, 1509, 205, 327, 211, 222, 204, 116, 103, 1104],
      [203, 210, 217, 192, 812, 591, 762, 197, 1512, 84, 193, 198, 243, 793, 582, 1081, 1513, 329, 330, 759, 830, 587, 832, 794, 204, 244, 221],
      [203, 206, 1467, 211, 204, 218, 116, 238, 338, 793, 763, 582, 364, 482],
      [192, 812, 591, 762, 203, 197, 210, 217, 1514, 321, 329, 759, 587, 794, 1515, 84, 193, 198, 243, 244, 793, 221, 582, 204, 482, 116, 364, 338, 763]
    ] (by decide +kernel)

private theorem block1517 {env : Nat → Bool}
    (prior : PrefixSat database env 1517) : PrefixSat database env 1525 :=
  Rup.checkBlock_sound prior
    [
      [203, 206, 208, 217, 243, 793, 582, 812, 591, 795, 245, 322, 1509, 16, 327, 207, 209, 222, 204, 116, 103, 1104],
      [812, 591, 795, 245, 203, 206, 208, 217, 243, 793, 582, 1081, 1517, 329, 330, 1508, 830, 209, 832, 222, 204],
      [813, 783, 809, 127, 395, 389],
      [203, 322, 926, 1509, 217, 327, 243, 793, 582, 1519, 587, 794, 244, 221, 204, 116, 103, 1104],
      [759, 587, 794, 244, 802, 220, 221, 243, 208, 793, 205, 582, 45, 482, 473, 364, 809, 353, 395, 337, 390, 126],
      [491, 1518, 1520, 329, 365, 1521, 204, 116, 103, 338, 1106, 763, 397, 364, 809, 483],
      [321, 329, 203, 206, 1477, 208, 204, 217, 116, 243, 338, 793, 763, 582, 364, 482],
      [321, 329, 802, 482, 1081, 473, 364, 332, 809, 323, 397, 395, 906, 389]
    ] (by decide +kernel)

private theorem block1525 {env : Nat → Bool}
    (prior : PrefixSat database env 1525) : PrefixSat database env 1533 :=
  Rup.checkBlock_sound prior
    [
      [32, 1504, 203, 704, 792, 576, 188, 192, 197, 491, 804, 1511, 1516, 60, 117, 193, 387, 198, 1522, 321, 331, 1523, 1524, 582, 793, 243, 220, 217, 204, 208, 116, 205, 338, 13, 763, 323, 370, 332],
      [32, 188, 1504, 192, 197, 1525, 808, 1035, 676, 394, 1394, 386, 387, 359, 132, 117, 480, 817, 204, 210, 591, 587, 221, 762, 794, 238, 1467, 244, 277, 198, 1075, 193],
      [203, 192, 197, 328, 331, 803, 926, 482, 217, 1472, 582, 206, 793, 238, 243, 218, 198, 211, 193, 60],
      [203, 192, 197, 802, 472, 587, 794, 239, 219, 212, 206, 207, 211, 222, 218, 204, 238, 244, 116, 793, 198, 338, 582, 193, 341, 482, 101, 364, 336, 350],
      [327, 802, 472, 587, 794, 203, 210, 217, 1528, 84, 193, 198, 243, 244, 793, 218, 582, 211, 482, 205, 803, 1316, 330],
      [327, 802, 472, 587, 794, 244, 203, 217, 221, 243, 204, 793, 116, 582, 338, 482, 803, 364, 330, 347, 321, 344, 103],
      [1526, 324, 32, 1504, 203, 704, 792, 576, 188, 491, 804, 1527, 326, 1529, 60, 193, 198, 1530, 208, 926, 205, 206, 330, 1482, 803, 370, 15, 483, 1072, 809, 126, 393, 390, 391, 395, 127, 611, 335, 350],
      [206, 803, 817, 587, 794, 239, 219, 212, 211, 207, 218, 133, 238, 340, 793, 342, 582, 347, 818, 370]
    ] (by decide +kernel)

private theorem block1533 {env : Nat → Bool}
    (prior : PrefixSat database env 1533) : PrefixSat database env 1541 :=
  Rup.checkBlock_sound prior
    [
      [192, 197, 206, 208, 217, 1532, 60, 126, 193, 1219, 198, 370, 243, 818, 793, 582],
      [394, 387, 392, 390, 389, 713, 328, 371, 1533, 905, 127, 376, 335, 742, 351, 340, 342],
      [206, 211, 218, 238, 793, 582, 818, 365, 348, 345, 1244, 340, 364, 133, 817, 207, 587, 212, 794, 219, 239],
      [206, 802, 816, 591, 795, 203, 192, 197, 211, 1535, 120, 113, 193, 204, 198, 222, 245],
      [1200, 404, 327, 203, 206, 1533, 208, 330, 217, 321, 322, 1536, 60, 126, 114, 193, 336, 340, 198, 342, 243, 351, 793, 365, 582, 818],
      [1504, 32, 188, 203, 704, 792, 576, 819, 1526, 324, 1531, 423, 808, 1035, 418, 392, 394, 713, 389, 390, 386, 387, 26, 401, 402, 415, 408, 1534, 326, 1537, 127, 96, 728],
      [192, 197, 237, 243, 792, 198, 576, 193, 1419],
      [206, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 611, 713, 1006, 328, 1028, 1533, 582, 202, 793, 1539, 214, 209, 211, 207, 126, 898, 719, 749, 819, 576]
    ] (by decide +kernel)

private theorem block1541 {env : Nat → Bool}
    (prior : PrefixSat database env 1541) : PrefixSat database env 1549 :=
  Rup.checkBlock_sound prior
    [
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 1006, 325, 327, 713, 1035, 192, 197, 1540, 326, 676, 132, 117, 202, 1532, 1535, 330, 322],
      [1166, 193, 749, 576, 819, 1497, 376, 342, 742, 340],
      [1538, 1504, 32, 188, 808, 1035, 1006, 392, 394, 713, 325, 389, 386, 1541, 905, 127, 1542, 326, 676, 132, 728, 202, 819, 704, 576, 792],
      [192, 197, 206, 211, 214, 237, 792, 576, 491, 1492, 327, 802, 472, 587, 794, 218, 238, 244, 793, 198, 582, 193, 1493, 1444, 1432],
      [327, 206, 1543, 1538, 32, 188, 1504, 192, 197, 211, 214, 237, 792, 576, 491, 365, 1544, 202, 116, 1423, 338, 102, 341, 335, 350, 351, 370, 718, 330, 321],
      [327, 482, 1493, 803, 341, 330, 339, 321, 115],
      [327, 206, 208, 1543, 1538, 1504, 32, 188, 1545, 60, 193, 749, 198, 576, 491, 1492, 365, 1546, 582, 793, 243, 217, 202, 116, 1423, 338, 102, 341, 335, 350, 351, 370, 718, 330, 321],
      [1543, 1538, 32, 188, 1504, 192, 197, 324, 1547, 326, 1498, 1492, 60, 491, 193, 576, 749]
    ] (by decide +kernel)

private theorem block1549 {env : Nat → Bool}
    (prior : PrefixSat database env 1549) : PrefixSat database env 1557 :=
  Rup.checkBlock_sound prior
    [
      [1547, 1548, 206, 1543, 1538, 32, 188, 1504, 192, 197, 1488, 211, 321, 1489, 214, 329, 202, 237, 116, 792, 338, 576, 763, 491, 364, 1426, 365, 482, 102, 582, 335, 793, 351, 238, 342, 215, 340, 212, 89, 207],
      [976, 472, 587, 794, 244, 206, 208, 217, 218, 243, 209, 793, 207, 582, 89, 43, 339, 321, 341, 329, 1493],
      [1548, 1543, 1538, 1504, 32, 188, 1547, 1549, 60, 193, 749, 198, 576, 491, 1492, 1550, 202, 116, 338, 341, 763, 1426, 102, 1427, 321, 329, 365, 364, 354, 483, 337, 988, 126, 390],
      [1543, 1538, 32, 188, 1504, 192, 197, 1548, 1551, 325, 1486, 60, 193, 749, 198, 576, 491, 1492, 1424, 1550, 202],
      [491, 804, 333, 210, 1500, 217, 115, 202, 323, 116, 44, 338, 701, 341],
      [1543, 327, 802, 472, 587, 794, 1552, 1538, 1504, 32, 188, 84, 193, 749, 198, 576, 244, 491, 1492, 365, 1546, 582, 793, 243, 1553, 1482, 115, 339, 341, 701, 126, 1499, 390, 322, 1243, 330, 483, 370, 1093, 809, 350, 828, 395, 335, 95, 387],
      [1492, 1166, 491, 193, 576, 749],
      [1504, 1538, 1543, 1552, 1555, 324, 326, 1554]
    ] (by decide +kernel)

private theorem block1557 {env : Nat → Bool}
    (prior : PrefixSat database env 1557) : PrefixSat database env 1565 :=
  Rup.checkBlock_sound prior
    [
      [210, 976, 472, 587, 794, 244, 217, 218, 243, 211, 793, 205, 582, 1319, 89, 1493, 339, 341],
      [116, 338, 341, 763, 1426, 102, 44, 1427, 337, 321, 354, 329, 365],
      [341, 763, 354, 364, 483, 988, 389, 390, 127, 126, 337],
      [115, 89, 1524, 205, 582, 208, 793, 217, 243],
      [365, 1559],
      [1556, 1504, 1538, 1543, 1552, 1555, 32, 188, 84, 1554, 193, 749, 198, 576, 491, 1558, 202, 1557, 117, 387, 1560, 339, 341, 1561, 329, 1176, 322, 926, 102, 217, 337, 243, 354, 793, 359, 582, 482],
      [188, 704, 1557, 276, 198, 1075, 193],
      [749, 275, 193, 1075]
    ] (by decide +kernel)

private theorem block1565 {env : Nat → Bool}
    (prior : PrefixSat database env 1565) : PrefixSat database env 1573 :=
  Rup.checkBlock_sound prior
    [
      [32, 188, 1504, 192, 197, 788, 1538, 1543, 1552, 1555, 1556, 1562, 325, 1546, 582, 793, 1564, 576, 1424, 202, 1563, 60, 1482, 193, 43, 198, 205, 243, 208, 217],
      [192, 200, 245, 219, 394, 387, 392, 390, 389, 206, 212, 211, 207, 218, 250, 244, 201, 794, 193, 587, 101, 817, 1220],
      [808, 392, 390, 389, 713, 1035, 206, 208, 217, 802, 816, 591, 795, 192, 200, 243, 793, 582, 818, 365, 1566, 126, 114, 336, 340, 351, 342],
      [808, 394, 387, 1035, 1471, 1480, 135, 321],
      [203, 206, 208, 217, 324, 327, 802, 816, 591, 795, 199, 808, 392, 394, 390, 387, 1568, 192, 1566, 1567, 200, 126, 326, 243, 1219, 328, 793, 370, 582, 818],
      [206, 208, 217, 327, 802, 472, 587, 794, 249, 201, 192, 193, 200, 243, 244, 793, 218, 582, 209, 482, 473, 207, 803, 809, 101, 330, 336, 321, 322, 1451],
      [203, 324, 199, 1569, 1570, 1471, 1480, 83, 321],
      [327, 365, 348, 713, 338, 394, 386, 344, 345, 347, 351, 340, 370, 336, 73, 330, 321]
    ] (by decide +kernel)

private theorem block1573 {env : Nat → Bool}
    (prior : PrefixSat database env 1573) : PrefixSat database env 1581 :=
  Rup.checkBlock_sound prior
    [
      [192, 200, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 418, 402, 1035, 1200, 404, 203, 327, 802, 816, 591, 795, 217, 243, 793, 582, 818, 1572, 1313, 96, 193, 721, 201, 321, 250, 113, 221, 204],
      [423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 324, 199, 788, 1564, 576, 819, 1573, 210, 926, 126, 330, 336, 1219, 1133, 376, 96, 331, 326],
      [203, 218, 210, 211, 217, 221, 205, 243, 204, 793, 65, 582, 721],
      [324, 423, 808, 1035, 418, 392, 394, 389, 390, 386, 387, 26, 402, 1574, 1417, 135, 191, 321, 200, 330, 789, 803, 792, 817, 576, 587, 819, 794, 244, 1575, 126, 336, 1219, 1133, 376, 96, 331, 326],
      [192, 200, 244, 218, 210, 211, 217, 1505, 249, 193, 201],
      [327, 802, 472, 587, 794, 790, 249, 793, 217, 582, 926, 482, 330, 803],
      [1166, 84, 326],
      [203, 324, 327, 802, 472, 587, 794, 244, 218, 210, 211, 1575, 217, 205, 243, 1316, 793, 326, 582, 328, 482, 803]
    ] (by decide +kernel)

private theorem block1581 {env : Nat → Bool}
    (prior : PrefixSat database env 1581) : PrefixSat database env 1589 :=
  Rup.checkBlock_sound prior
    [
      [324, 32, 1565, 190, 203, 1571, 1576, 1578, 201, 1579, 191, 193, 200, 789, 792, 576, 491, 804, 1580, 83, 321, 330, 331, 803, 326, 482, 582, 793, 243, 220, 217, 204, 208, 65, 205],
      [789, 792, 576, 819, 808, 1006, 392, 394, 326, 390, 611, 328, 1040, 1028, 126, 582, 211, 793, 214, 243],
      [206, 324, 192, 200, 789, 792, 576, 1582, 1570, 491, 202, 1492, 326, 1546, 116, 582, 338, 793, 341, 790, 243, 701, 201, 214, 193, 209, 101, 207],
      [199, 788, 791, 569, 808, 1006, 1582, 392, 394, 713, 326, 200, 389, 390, 611, 338, 191, 126, 1022, 336, 337, 1111, 102, 334, 323],
      [83, 321, 330, 803, 482, 582, 793, 238, 206, 208, 10, 202, 217, 218, 237, 209, 792, 207, 576, 101, 491, 701, 1072, 1432],
      [1581, 324, 32, 1565, 190, 199, 206, 208, 1583, 1496, 83, 321, 330, 803, 1584, 482, 582, 793, 1585, 191, 200, 789, 243, 792, 214, 217, 576, 209, 202, 491, 207, 65, 1492, 326],
      [324, 818, 1492, 326, 1546, 1006],
      [819, 423, 808, 1006, 418, 392, 394, 713, 326, 389, 390, 386, 387, 611, 1497, 1040, 26, 342, 1152, 402, 340, 129]
    ] (by decide +kernel)

private theorem block1589 {env : Nat → Bool}
    (prior : PrefixSat database env 1589) : PrefixSat database env 1597 :=
  Rup.checkBlock_sound prior
    [
      [32, 1565, 190, 324, 1581, 1586, 1579, 191, 200, 789, 792, 576, 1587, 582, 793, 790, 243, 201, 193, 1588, 491, 804, 1492, 333, 326, 1501, 83, 321, 323, 330, 102, 803, 370, 483, 1097, 809],
      [199, 239, 222, 209, 220, 237, 792, 576, 206, 1467, 207, 208, 126, 97, 221, 751, 244, 337, 200, 125, 192],
      [203, 199, 423, 808, 1035, 676, 392, 394, 1394, 389, 390, 386, 387, 359, 132, 26, 480, 817, 204, 401, 591, 587, 220, 415, 795, 794, 249, 408, 240, 201, 1590, 100, 193, 1577, 1384, 126],
      [812, 591, 795, 240, 1515, 212, 329, 207, 321, 322, 16],
      [325, 203, 217, 812, 591, 795, 250, 249, 221, 794, 204, 587, 116, 472, 783, 338, 358, 757],
      [325, 321, 322, 69, 16, 1104, 207, 116, 209, 204, 222],
      [759, 364, 587, 763, 794, 338, 244, 116, 221, 204],
      [203, 206, 208, 217, 812, 591, 795, 199, 192, 1570, 200, 325, 245, 243, 219, 793, 582, 482, 1592, 1593, 201, 1595, 193, 329, 1594]
    ] (by decide +kernel)

private theorem block1597 {env : Nat → Bool}
    (prior : PrefixSat database env 1597) : PrefixSat database env 1605 :=
  Rup.checkBlock_sound prior
    [
      [812, 591, 795, 240, 203, 1467, 1592, 204, 219, 116, 239, 338, 794, 763, 587, 358, 472],
      [1081, 370, 582, 763, 793, 338, 238, 116, 221, 204],
      [203, 217, 243, 1595, 793, 482, 582],
      [802, 482, 473, 1410, 364, 809, 429, 386, 387, 763, 393, 412, 688, 1219, 339, 407, 391, 129, 1400, 114],
      [206, 208, 203, 218, 221, 209, 204, 207, 65],
      [1596, 199, 203, 206, 208, 217, 237, 792, 576, 491, 1597, 83, 321, 329, 802, 365, 474, 1598, 332, 323, 1599, 200, 1601, 191, 238, 69, 793, 343, 1394, 582, 430, 1600],
      [199, 325, 327, 759, 587, 794, 239, 219, 802, 206, 208, 217, 237, 792, 576, 211, 212, 218, 207, 238, 244, 793, 200, 582, 191, 482, 473, 721, 1446, 101, 809, 321, 336, 1451],
      [203, 199, 206, 208, 217, 237, 792, 576, 491, 804, 1596, 1602, 325, 333, 1603, 83, 321, 323, 1476, 721, 330, 72, 582, 803, 370, 793, 483, 347, 1219, 238, 809, 344, 126, 221, 393, 338, 391, 204, 94]
    ] (by decide +kernel)

private theorem block1605 {env : Nat → Bool}
    (prior : PrefixSat database env 1605) : PrefixSat database env 1613 :=
  Rup.checkBlock_sound prior
    [
      [203, 84, 193, 201, 790, 1578, 793, 1593, 582, 926, 482, 329, 364, 759, 763, 587, 338, 794, 116, 249, 204, 220],
      [1589, 32, 1565, 190, 203, 1591, 1604, 100, 192, 200, 1605, 325, 327, 1578, 759, 201, 587, 193, 1115, 1505, 277, 208, 243, 217],
      [199, 788, 791, 569, 821, 808, 1035, 1006, 676, 392, 394, 325, 1394, 390, 386, 387, 327, 377, 132, 365, 333, 202, 818, 582, 793, 238, 1056, 218, 100, 135, 206, 321, 323, 211, 330, 102, 126, 866, 337],
      [976, 472, 587, 794, 192, 200, 244, 215, 206, 211, 1577, 212, 214, 202, 207, 243, 116, 793, 338, 582, 341, 1493, 329, 855, 321],
      [192, 200, 244, 206, 208, 217, 218, 243, 249, 209, 793, 201, 207, 582, 193, 43, 101, 321, 336, 329, 858],
      [482, 1493, 359, 1243, 1176, 354, 102, 337],
      [976, 472, 587, 794, 192, 200, 789, 792, 576, 491, 1492, 1608, 1609, 202, 116, 338, 341, 763, 370, 332, 1610, 582, 793, 790, 243, 201, 214, 193, 209, 207, 43, 101, 321, 323, 329, 102, 365, 337, 856],
      [976, 257, 793, 576, 582, 491, 1081, 482, 473, 1492, 332, 809, 1610, 341, 339, 115, 321, 323, 329, 102, 364, 1097]
    ] (by decide +kernel)

private theorem block1613 {env : Nat → Bool}
    (prior : PrefixSat database env 1613) : PrefixSat database env 1621 :=
  Rup.checkBlock_sound prior
    [
      [321, 329, 199, 238, 206, 208, 217, 218, 237, 243, 209, 792, 200, 207, 576, 191, 101, 491, 336, 365, 856, 337, 102, 323, 332, 803, 370, 483, 763, 350, 809, 338, 611, 74, 395, 390],
      [199, 1611, 1612, 238, 1494, 83, 1613, 202, 10, 65, 191, 207, 200, 209, 243, 214],
      [1614, 325, 206, 192, 200, 789, 792, 576, 491, 1492, 1546, 582, 793, 790, 243, 201, 214, 193, 209, 211, 207, 43, 101, 708],
      [257, 793, 576, 582, 491, 1546, 1492],
      [818, 1546, 1492],
      [199, 325, 1616, 238, 215, 206, 211, 212, 214, 861, 207, 243, 576, 200, 491, 191, 101, 701, 708, 341, 115, 339],
      [199, 1614, 325, 1615, 1618, 83, 1585, 321, 191, 330, 200, 803, 789, 792, 576, 491, 483, 804, 1492, 370, 809, 333, 323, 102, 1097],
      [84, 1612, 193, 790, 201]
    ] (by decide +kernel)

private theorem block1621 {env : Nat → Bool}
    (prior : PrefixSat database env 1621) : PrefixSat database env 1629 :=
  Rup.checkBlock_sound prior
    [
      [32, 188, 196, 1565, 190, 1589, 1606, 1607, 1619, 100, 192, 200, 789, 1620, 325, 1616, 1617, 790, 582, 201, 276, 193, 1075],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 1035, 1200, 404, 611, 713, 327, 803, 364, 1243, 330, 1240, 321, 114, 1536],
      [203, 206, 208, 217, 192, 197, 1622, 817, 587, 277, 238, 243, 218, 198, 211, 193, 60],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 1035, 1532, 212, 197, 207, 191, 1464],
      [203, 206, 208, 217, 808, 394, 611, 387, 392, 389, 713, 1035, 188, 190, 196, 231, 275, 576, 819, 1623, 135, 321, 330, 803, 371, 817, 354, 587, 277, 233, 219, 1624, 60, 114, 191, 340, 197, 342, 237, 347, 276, 370, 582, 818],
      [394, 611, 387, 392, 390, 389, 327, 802, 816, 591, 287, 277, 170, 587, 144, 817, 922, 1243, 1220, 204, 86],
      [192, 194, 233, 206, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 203, 211, 222, 218, 204, 232, 238, 82, 276, 195, 322, 582, 694, 330, 818, 1219, 370],
      [203, 206, 208, 217, 808, 392, 389, 713, 327, 802, 816, 591, 192, 1623, 194, 762, 1626, 1627, 109, 60, 340, 193, 342, 195, 347, 237, 238, 276, 221, 582, 204, 818, 82, 370, 322, 330]
    ] (by decide +kernel)

private theorem block1629 {env : Nat → Bool}
    (prior : PrefixSat database env 1629) : PrefixSat database env 1637 :=
  Rup.checkBlock_sound prior
    [
      [203, 219, 223, 699, 204, 582, 82, 818, 323, 804, 333],
      [206, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 1035, 211, 218, 226, 275, 576, 819, 371, 212, 207, 133, 125, 340, 335, 342, 351],
      [203, 206, 208, 217, 808, 394, 387, 392, 389, 713, 1035, 1628, 135, 321, 330, 803, 817, 587, 277, 228, 1629, 1630, 109, 60, 340, 191, 342, 194, 347, 231, 370, 275, 818, 576, 582, 819, 276, 371, 376, 232, 351, 333, 221, 336, 323, 204, 86],
      [817, 904, 1243, 211, 82, 222, 204],
      [203, 206, 208, 217, 1035, 423, 808, 394, 387, 392, 390, 1200, 404, 611, 389, 713, 327, 802, 816, 591, 278, 192, 197, 239, 237, 276, 582, 818, 804, 365, 333, 348, 1632, 587, 277, 1627, 238, 109, 221, 340, 204, 345, 82, 113, 323],
      [206, 808, 392, 390, 1035, 211, 212, 218, 207, 238, 1464, 197, 191],
      [203, 206, 208, 217, 808, 394, 611, 387, 392, 390, 389, 713, 1035, 327, 802, 816, 591, 278, 1625, 1631, 189, 196, 234, 231, 275, 576, 819, 1633, 135, 321, 1629, 330, 803, 371, 817, 354, 587, 277, 233, 1634, 109, 340, 342, 347, 351, 370, 376, 335, 818, 333, 125, 582, 323, 207, 276, 82, 209, 1222],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 192, 193, 197, 60, 1532]
    ] (by decide +kernel)

private theorem block1637 {env : Nat → Bool}
    (prior : PrefixSat database env 1637) : PrefixSat database env 1645 :=
  Rup.checkBlock_sound prior
    [
      [206, 208, 217, 328, 803, 817, 587, 277, 243, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 1035, 188, 190, 196, 198, 231, 275, 576, 819, 806, 334, 1636, 135, 321, 323, 331, 129, 1240, 376],
      [203, 217, 237, 238, 276, 221, 582, 204, 721, 82, 322],
      [1627, 193, 60],
      [195, 328, 803, 817, 587, 277, 228, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 1035, 203, 796, 569, 821, 1639, 135, 321, 1629, 331, 1630, 377, 60, 191, 194, 197, 945, 207, 133, 125, 340, 335, 342, 351],
      [808, 713, 338, 394, 611, 387, 392, 390, 389, 1035, 324, 203, 0, 151, 1621, 153, 159, 722, 206, 208, 1635, 326, 328, 803, 817, 587, 277, 1637, 1638, 1640, 189, 196, 197, 191, 192, 135, 321, 1022, 721, 1464, 582, 207, 276, 209, 232, 218],
      [423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 713, 1035, 821, 190, 704, 127, 135, 335, 321, 1114, 330, 333, 372, 323, 352, 129, 345, 340],
      [749, 198, 576, 189, 894],
      [423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 713, 338, 1035, 327, 796, 569, 821, 344, 1572, 818, 582, 276, 789, 1642, 118, 336, 1384, 1114, 333, 1643, 193, 135, 321, 323, 330, 129, 372, 340, 352, 345]
    ] (by decide +kernel)

private theorem block1645 {env : Nat → Bool}
    (prior : PrefixSat database env 1645) : PrefixSat database env 1653 :=
  Rup.checkBlock_sound prior
    [
      [328, 392, 389, 713, 394, 188, 190, 197, 905, 127, 788, 335, 275, 576, 819, 371, 376, 351, 742, 342, 340],
      [394, 611, 392, 389, 749, 198, 576, 189, 911, 127],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 418, 402, 713, 1035, 324, 203, 1621, 722, 796, 569, 821, 1641, 1644, 96, 1313, 326, 191, 328, 1645, 118, 336, 1219, 1111, 370, 334, 818, 492, 582, 424, 276, 789, 1646, 193, 135, 321, 323, 331, 129, 377, 340, 351, 342],
      [802, 816, 591, 278, 192, 1577, 200, 114, 243, 340, 277, 342, 587, 347, 817, 364],
      [804, 333, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 1035, 135, 321, 323, 330, 129, 1240, 370],
      [199, 808, 392, 389, 713, 1035, 324, 327, 237, 276, 582, 818, 1649, 192, 1648, 200, 326, 243, 328, 277, 803, 587, 817],
      [324, 203, 1621, 722, 423, 808, 418, 392, 394, 389, 390, 386, 387, 26, 402, 1647, 1650, 217, 208, 926, 206, 1505, 191, 200, 789, 276, 582, 818, 721, 1572, 96],
      [192, 208, 217, 243, 188, 190, 197, 198, 238, 193, 218, 60, 211]
    ] (by decide +kernel)

private theorem block1653 {env : Nat → Bool}
    (prior : PrefixSat database env 1653) : PrefixSat database env 1661 :=
  Rup.checkBlock_sound prior
    [
      [60, 1453, 1462, 212, 204, 207, 82, 101, 322, 1072],
      [203, 217, 327, 802, 472, 587, 277, 238, 237, 221, 276, 204, 582, 82, 482, 322, 803, 330],
      [203, 206, 208, 217, 327, 802, 472, 587, 277, 228, 192, 194, 233, 231, 219, 275, 576, 1652, 1654, 195, 197, 193, 189, 1653],
      [203, 206, 208, 217, 231, 275, 576, 327, 802, 472, 587, 277, 233, 219, 228, 60, 1453, 1462, 211, 212, 204, 218, 207, 232, 101, 68, 276, 337, 582, 353, 482, 364],
      [208, 217, 327, 802, 472, 587, 277, 238, 237, 218, 276, 211, 582, 83, 482, 321, 803, 330],
      [203, 206, 1655, 1657, 188, 190, 196, 197, 1656, 191],
      [206, 327, 802, 472, 587, 277, 228, 203, 60, 211, 218, 226, 275, 576, 1653, 219, 223, 1629, 699, 204, 103, 582, 82, 343, 482, 1243],
      [328, 330, 321, 322, 83, 82, 1462, 204]
    ] (by decide +kernel)

private theorem block1661 {env : Nat → Bool}
    (prior : PrefixSat database env 1661) : PrefixSat database env 1669 :=
  Rup.checkBlock_sound prior
    [
      [203, 206, 208, 217, 327, 802, 472, 587, 277, 228, 1659, 189, 196, 231, 275, 576, 491, 804, 333, 1660, 803, 482, 582, 276, 232, 218, 221, 211, 204, 83, 82, 323],
      [321, 322, 83, 82, 211, 204, 222],
      [327, 802, 472, 587, 277, 203, 206, 208, 217, 1655, 1658, 1661, 191, 194, 233, 231, 275, 576, 491, 804, 333, 1662, 330, 803, 482, 582, 276, 232, 218, 221, 211, 204, 83, 82, 323],
      [327, 802, 472, 587, 277, 1652, 704, 205, 276, 1316, 582, 330, 482, 803],
      [327, 802, 472, 587, 277, 233, 203, 1312, 1505, 92, 60, 208, 211, 217, 222, 231, 204, 275, 42, 576, 994, 491],
      [203, 188, 190, 196, 1664, 1665, 191, 197, 788, 1657, 275, 205, 576, 1316, 491, 330, 804, 803, 333, 482, 582, 276, 237, 220, 217, 204, 210, 13, 83, 323],
      [1312, 1384, 118],
      [195, 749, 1654, 576, 208, 926, 491, 205, 330, 804, 803, 333, 482, 483, 582, 809, 276, 789, 237, 198, 220, 189, 204, 82, 1072, 323, 118, 103, 386, 1133, 395, 335, 389, 127]
    ] (by decide +kernel)

private theorem block1669 {env : Nat → Bool}
    (prior : PrefixSat database env 1669) : PrefixSat database env 1677 :=
  Rup.checkBlock_sound prior
    [
      [327, 802, 472, 587, 277, 233, 203, 208, 1662, 217, 330, 231, 803, 275, 482, 576, 582, 491, 276, 804, 232, 333, 218, 221, 211, 204, 83, 82, 323],
      [194, 803, 482, 582, 276, 232, 203, 217, 1654, 221, 231, 197, 204, 275, 189, 82, 68, 576, 335, 491, 1133, 804, 103, 333, 323],
      [194, 220, 231, 237, 285, 197, 170, 915, 144],
      [905, 429, 415, 408, 133],
      [796, 569, 499, 1663, 1666, 1667, 1668, 191, 193, 194, 1669, 205, 1316, 330, 803, 482, 582, 276, 1670, 210, 83, 1671, 204, 82, 68, 323, 335, 333, 804, 376, 492, 350, 809, 341, 611, 339, 395, 109, 389],
      [188, 190, 196, 197, 232, 191, 218, 60, 211],
      [203, 206, 1655, 1657, 1674, 1669, 1661, 194, 191],
      [1166, 191, 203, 188, 190, 704, 197, 1472, 210, 83, 1481]
    ] (by decide +kernel)

private theorem block1677 {env : Nat → Bool}
    (prior : PrefixSat database env 1677) : PrefixSat database env 1685 :=
  Rup.checkBlock_sound prior
    [
      [796, 569, 499, 806, 324, 203, 1673, 326, 328, 334, 803, 482, 582, 276, 1675, 1166, 191, 194, 1676, 1668, 193, 1669, 205, 1671, 204, 82, 322, 323, 331, 83, 804, 210, 491, 217, 576, 231, 275],
      [199, 206, 1570, 1657],
      [192, 193, 200, 1505, 243, 208, 217],
      [203, 0, 151, 1621, 153, 159, 722, 324, 327, 802, 1651, 472, 1578, 587, 277, 1677, 199, 201, 1679, 1657, 1505, 191, 200, 789, 243, 276, 217, 582, 926, 482, 330, 803],
      [208, 221, 238, 194, 197, 233, 189, 222, 117, 211],
      [359, 817, 587, 277, 206, 208, 221, 226, 275, 576, 819, 371, 332, 1681, 191, 192, 135, 321, 323, 329, 129, 365, 751, 818, 1464, 582, 207, 1358, 209],
      [1680, 1621, 722, 423, 808, 1035, 676, 418, 392, 394, 713, 1394, 389, 390, 386, 387, 338, 359, 26, 132, 344, 817, 402, 204, 587, 220, 277, 243, 1682, 100, 192, 1681, 205, 1505, 1319, 193, 198, 1643, 188, 118],
      [192, 206, 812, 591, 278, 203, 188, 190, 1652, 197, 277, 239, 587, 472, 759, 358, 329, 1176, 321, 336, 855, 350, 207, 343, 209, 103, 222, 204]
    ] (by decide +kernel)

private theorem block1685 {env : Nat → Bool}
    (prior : PrefixSat database env 1685) : PrefixSat database env 1693 :=
  Rup.checkBlock_sound prior
    [
      [325, 1081, 332, 482, 322, 1243, 323, 329, 341, 611, 830, 802, 759, 339, 473, 587, 809, 277, 395, 831, 389, 211, 109],
      [194, 16, 1456, 207, 60, 209, 189, 222, 197, 239],
      [194, 206, 208, 812, 591, 278, 82, 204, 221, 1686, 321, 329, 759, 587, 277, 233, 238, 222, 197, 211, 189, 60],
      [325, 194, 203, 206, 208, 217, 1687, 1685, 582, 276, 237, 232, 197, 218, 189, 211, 60],
      [812, 591, 192, 762, 203, 206, 208, 217, 278, 1655, 325, 1684, 1688, 193, 195, 239, 237, 276, 582, 1081, 1685, 328, 82, 204, 221, 222, 1467, 244, 209, 198, 207, 189, 16, 117, 1477, 387],
      [812, 591, 278, 203, 206, 208, 217, 249, 192, 1689, 201, 200, 1679, 244, 277, 218, 587, 209, 759, 207, 329, 855, 321],
      [203, 1657, 194, 197, 1669, 188],
      [1690, 206, 203, 327, 1663, 1675, 759, 792, 276, 587, 576, 582, 277, 482, 721, 228, 803, 321, 328, 83, 1691, 191, 1660, 1462, 190, 204, 1450]
    ] (by decide +kernel)

private theorem block1693 {env : Nat → Bool}
    (prior : PrefixSat database env 1693) : PrefixSat database env 1701 :=
  Rup.checkBlock_sound prior
    [
      [203, 812, 591, 278, 239, 219, 325, 206, 1467, 211, 212, 204, 218, 207, 238, 68, 277, 783, 587],
      [812, 591, 762, 325, 203, 206, 208, 217, 188, 190, 197, 237, 276, 582, 1081, 482, 328, 332, 1693, 83, 117, 321, 323, 387, 329, 394, 1410, 1477, 802, 364, 341, 343, 204, 473, 809, 429, 395, 1248, 389, 132, 1229],
      [203, 206, 208, 217, 194, 231, 275, 576, 491, 325, 82, 1685, 582, 276, 237, 232, 197, 218, 189, 209, 211, 207, 83, 117, 68, 323, 335, 332, 803, 707, 370, 1133, 483, 337, 763, 809, 338, 397, 50, 388],
      [206, 211, 212, 222, 207, 233, 16, 277, 321, 587, 329, 759],
      [325, 206, 208, 812, 591, 194, 762, 1694, 1695, 204, 221, 223, 232, 276, 582, 482, 1685, 1696, 83, 321, 329, 802, 759, 364, 473, 587, 763, 809, 277, 339, 1681, 109, 387, 389, 395],
      [830, 103, 832, 343, 855, 350, 207, 358, 212, 472, 219, 587, 233, 277],
      [325, 1081, 332, 482, 1698, 321, 323, 329, 802, 759, 364, 473, 587, 809, 277, 1097, 233, 68, 219, 207, 212],
      [1621, 722, 1680, 1683, 1690, 1692, 1697, 191, 325, 203, 206, 208, 217, 812, 591, 278, 188, 190, 196, 60, 234, 231, 1693, 275, 1674, 576, 276, 1454, 582, 1699, 204, 1457, 1459]
    ] (by decide +kernel)

private theorem block1701 {env : Nat → Bool}
    (prior : PrefixSat database env 1701) : PrefixSat database env 1709 :=
  Rup.checkBlock_sound prior
    [
      [322, 329, 325, 1081, 482, 332, 364, 323, 353, 83, 837, 101, 68, 337],
      [322, 329, 206, 211, 212, 218, 207, 232, 677, 101, 68, 196, 576, 337, 189, 491, 707, 365, 332, 354, 323, 343, 103],
      [325, 1690, 203, 206, 208, 217, 82, 1701, 582, 699, 276, 219, 1702, 60, 83, 189, 323, 196, 332, 231, 232, 275, 218, 576, 209, 707, 207, 101, 68, 337],
      [325, 16, 207, 212, 223, 228, 277, 587, 813, 472, 783, 358, 757, 920, 338],
      [322, 1459, 329, 228, 759, 277, 587],
      [325, 206, 211, 1358, 582, 1081, 482, 328, 1705, 1704, 321, 329, 802, 364, 473, 763, 338, 339, 713, 134, 129, 429, 404, 400, 406, 415],
      [1621, 722, 1680, 1683, 1690, 206, 208, 1692, 325, 1697, 191, 1700, 1703, 204, 221, 226, 275, 576, 1706, 60, 83, 189, 321, 196, 329, 232, 759, 276, 587, 582, 277, 1081, 233, 332, 222, 323, 209, 69, 207, 1382, 101],
      [1683, 1680, 203, 1621, 722, 797, 206, 208, 217, 1690, 1707, 199, 1678, 240, 237, 325, 1693, 276, 83, 582, 321, 1081, 482, 329, 332, 364, 802, 759, 323, 763, 473, 587, 338, 424, 277, 713, 243, 1600, 200, 343, 191, 69]
    ] (by decide +kernel)

private theorem block1709 {env : Nat → Bool}
    (prior : PrefixSat database env 1709) : PrefixSat database env 1717 :=
  Rup.checkBlock_sound prior
    [
      [203, 188, 190, 1652, 704, 1507, 205, 276, 910, 582, 721],
      [327, 1673, 759, 587, 277, 1709, 1667, 1668, 193],
      [1312, 1384, 92, 1195, 343, 1414, 1243],
      [210, 217, 243, 277, 211, 587, 205, 759, 1319],
      [325, 812, 591, 278, 203, 188, 190, 704, 792, 276, 576, 582, 1081, 482, 328, 1711, 193, 198, 244, 218, 1712, 117, 387, 1519, 1524, 587, 830, 277, 1652, 243, 205, 220, 1319, 204, 832],
      [1685, 211, 82, 222, 204],
      [812, 591, 278, 195, 239, 325, 203, 210, 217, 237, 276, 582, 1081, 482, 332, 1714, 205, 1319, 759, 364, 587, 763, 277, 338, 238, 243, 221, 198, 204, 189, 82, 71, 323, 335, 832],
      [195, 812, 591, 278, 244, 238, 198, 277, 189, 587, 117, 1519, 387]
    ] (by decide +kernel)

private theorem block1717 {env : Nat → Bool}
    (prior : PrefixSat database env 1717) : PrefixSat database env 1725 :=
  Rup.checkBlock_sound prior
    [
      [208, 1685, 221, 82, 204],
      [325, 1081, 482, 328, 1717, 205, 1319, 802, 364, 473, 763, 809, 338, 339, 393, 109, 389, 391, 395, 74, 1097, 743],
      [830, 45, 103, 351, 343, 344, 354, 1243, 339, 337, 483, 73, 809, 388, 397],
      [192, 203, 1710, 325, 1713, 1667, 193, 195, 749, 576, 491, 1715, 1716, 1718, 582, 276, 789, 237, 198, 220, 217, 189, 204, 208, 926, 117, 82, 205, 329, 387, 365, 1719, 323, 332, 803, 370, 483, 763, 809, 339, 395, 109, 389],
      [327, 1578, 759, 201, 587, 1679, 277],
      [0, 151, 1621, 153, 159, 722, 203, 1680, 1683, 812, 591, 278, 1708, 100, 192, 1720, 199, 200, 788, 789, 275, 276, 576, 582, 482, 1721, 325, 1711, 193, 201, 790, 249, 277, 217, 587, 926, 759, 329],
      [803, 817, 587, 277, 238, 215, 206, 212, 211, 207, 214, 133, 237, 340, 276, 342, 582, 347, 818, 370],
      [58, 188, 192, 197, 328, 803, 817, 587, 277, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 190, 1637, 202, 1723, 60, 193, 198, 789, 243, 276, 214, 582, 209, 818, 207, 1423, 370, 133, 1240]
    ] (by decide +kernel)

private theorem block1725 {env : Nat → Bool}
    (prior : PrefixSat database env 1725) : PrefixSat database env 1733 :=
  Rup.checkBlock_sound prior
    [
      [1621, 722, 328, 803, 817, 587, 277, 790, 808, 394, 387, 1722, 192, 1724, 200, 201, 789, 243, 193, 276, 214, 582, 209, 818, 207, 370, 101, 1219],
      [37, 212, 1723, 207, 197, 1464, 191],
      [324, 1722, 58, 188, 711, 1621, 722, 796, 569, 821, 423, 808, 1035, 1006, 392, 394, 713, 326, 389, 390, 386, 387, 611, 328, 26, 401, 415, 408, 1725, 1649, 135, 818, 321, 582, 331, 276, 377, 789, 232, 354, 215, 1726, 190, 199, 200, 237, 191, 214, 1464, 209, 207],
      [788, 275, 576, 327, 802, 472, 587, 277, 238, 215, 206, 60, 1432, 212, 211, 207, 214, 101, 237, 336, 276, 350, 582, 364, 482],
      [1621, 722, 1722, 58, 188, 192, 197, 788, 275, 576, 491, 327, 802, 472, 587, 277, 206, 190, 1652, 202, 1423, 1728, 193, 198, 789, 276, 582, 482, 803, 364, 330, 347, 321, 718],
      [1621, 722, 327, 802, 472, 587, 277, 790, 192, 1729, 200, 201, 789, 243, 193, 276, 214, 582, 209, 482, 473, 207, 803, 809, 101, 330, 336, 321, 322, 1451],
      [324, 327, 803, 364, 328, 330, 347, 326, 321, 322, 342, 115, 1432, 339, 340, 350, 344, 336, 48],
      [324, 327, 711, 206, 37, 211, 214, 231, 275, 576, 491, 365, 1731, 482, 582, 276, 1358, 232, 1423, 215, 1432, 212, 354, 207, 101, 336, 337, 350, 68, 370, 326, 328]
    ] (by decide +kernel)

private theorem block1733 {env : Nat → Bool}
    (prior : PrefixSat database env 1733) : PrefixSat database env 1741 :=
  Rup.checkBlock_sound prior
    [
      [324, 1727, 1730, 206, 327, 1722, 58, 188, 1621, 722, 37, 211, 214, 1732, 191, 197, 1657, 237, 202, 276, 582, 482, 803, 364, 330, 347, 321, 718],
      [788, 275, 576, 10, 1731, 211, 482, 214, 582, 237, 276],
      [324, 327, 802, 1722, 58, 1621, 722, 206, 1727, 472, 587, 277, 1730, 1733, 190, 199, 1678, 202, 1734, 191, 200, 789, 243, 276, 214, 582, 895, 482, 321, 803, 330],
      [324, 808, 1006, 326, 328, 1166, 803, 191, 817, 1645, 200, 587, 789, 277, 276, 790, 582, 201, 818, 193, 1649],
      [324, 1166, 1312, 1505, 326, 1652, 92, 202, 994, 42],
      [1621, 722, 1722, 58, 1735, 1736, 188, 192, 197, 788, 275, 576, 491, 324, 327, 802, 472, 587, 277, 190, 1737, 193, 198, 789, 276, 582, 482, 803, 364, 328, 330, 347, 326, 321, 1664, 718, 202],
      [1621, 722, 324, 327, 802, 1722, 58, 1735, 1736, 472, 587, 277, 790, 192, 1738, 201, 1679, 200, 193, 1278, 243, 1505, 214, 211],
      [324, 1166, 1312, 1505, 326, 997, 211, 92, 275, 576, 491, 1731, 994, 482, 42, 582, 1358]
    ] (by decide +kernel)

private theorem block1741 {env : Nat → Bool}
    (prior : PrefixSat database env 1741) : PrefixSat database env 1749 :=
  Rup.checkBlock_sound prior
    [
      [324, 327, 803, 364, 328, 330, 347, 326, 321, 1316, 718, 205, 202, 1657],
      [68, 44, 1316, 337, 330, 353, 370],
      [1739, 1621, 722, 1722, 58, 1735, 1736, 324, 188, 37, 210, 1740, 191, 197, 788, 275, 576, 491, 804, 1741, 482, 582, 276, 237, 214, 217, 211, 202, 205, 1423, 1742, 326, 328, 1161, 331, 1133, 321, 103],
      [324, 1505, 1740, 1657, 1278],
      [1722, 58, 1621, 722, 324, 327, 802, 1735, 1736, 472, 587, 277, 1739, 1743, 190, 199, 1744, 191, 200, 789, 243, 276, 214, 582, 482, 803, 328, 330, 326, 321, 1316, 83, 205, 211],
      [808, 1035, 1006, 676, 394, 325, 1394, 386, 387, 327, 365, 132, 117, 818, 211, 582, 1358],
      [830, 718, 351],
      [759, 364, 587, 763, 277, 339, 238, 89, 215, 207, 212]
    ] (by decide +kernel)

private theorem block1749 {env : Nat → Bool}
    (prior : PrefixSat database env 1749) : PrefixSat database env 1757 :=
  Rup.checkBlock_sound prior
    [
      [812, 591, 278, 239, 325, 206, 211, 214, 237, 276, 582, 482, 359, 1748, 329, 321, 322, 16, 1747, 207, 202, 212, 219],
      [1081, 332, 394, 321, 323, 329, 1410, 802, 364, 341, 343, 473, 353, 338, 339, 48, 429, 337, 923, 1229, 114],
      [1722, 58, 188, 192, 197, 206, 1745, 1621, 722, 1746, 812, 1730, 591, 325, 278, 1749, 117, 60, 387, 193, 198, 789, 244, 276, 582, 482, 359, 1750, 1747, 678],
      [808, 1006, 676, 325, 1394, 327, 365],
      [858, 329, 855, 321],
      [101, 336, 1753],
      [472, 759, 358, 329, 763, 321, 339, 115],
      [1745, 1722, 58, 1621, 722, 192, 1751, 190, 200, 789, 276, 582, 818, 1752, 1730, 325, 1755, 587, 277, 790, 243, 201, 214, 193, 209, 1754, 207]
    ] (by decide +kernel)

private theorem block1757 {env : Nat → Bool}
    (prior : PrefixSat database env 1757) : PrefixSat database env 1765 :=
  Rup.checkBlock_sound prior
    [
      [208, 808, 1035, 1746, 1752, 394, 190, 818, 386, 199, 582, 132, 276, 202, 237, 217],
      [206, 1657, 219, 197, 212, 191, 207, 101],
      [711, 327, 759, 587, 277, 233, 802, 482, 473, 803, 364, 809, 330, 347, 393, 321, 322, 342, 83, 115, 339, 340, 341, 344, 713, 350, 429, 336, 412, 407, 1758, 202, 94, 389, 391, 395, 1060, 386],
      [711, 276, 232, 215, 327, 206, 58, 188, 37, 211, 212, 214, 1358, 207, 231, 237, 89, 275, 197, 339, 576, 191, 341, 491, 101, 365, 336, 351, 350, 718, 370, 321, 330],
      [206, 58, 188, 1759, 582, 276, 789, 1760, 190, 199, 1678, 200, 237, 202, 191, 214, 10, 211],
      [325, 1081, 332, 328, 482, 359, 711, 1755, 587, 277, 233, 58, 188, 37, 1749, 197, 191, 1754, 207, 212, 219, 202, 1747, 321, 323, 329, 802, 364, 473, 763, 809, 338, 339, 1097, 713, 923, 429, 1229, 120, 1244, 132, 343, 755, 386],
      [215, 1754, 207, 209, 212, 218, 10, 202],
      [325, 1755, 587, 277, 206, 208, 58, 1762, 190, 199, 238, 1763, 191, 200, 243, 214, 217, 209, 202, 207, 1753, 68, 335]
    ] (by decide +kernel)

private theorem block1765 {env : Nat → Bool}
    (prior : PrefixSat database env 1765) : PrefixSat database env 1773 :=
  Rup.checkBlock_sound prior
    [
      [711, 276, 232, 215, 325, 206, 58, 188, 37, 211, 1749, 212, 214, 1358, 197, 207, 231, 191, 89, 101, 68, 275, 339, 337, 576, 341, 751, 491, 354, 103, 365, 321, 329],
      [1745, 1722, 58, 1621, 722, 206, 208, 1756, 1757, 1761, 1764, 582, 276, 789, 1765, 190, 199, 200, 237, 191, 214, 217, 211, 202, 10],
      [188, 192, 197, 788, 275, 576, 819, 808, 1035, 1006, 676, 1752, 392, 394, 713, 325, 1394, 489, 389, 386, 728, 587, 132, 127, 277, 202, 190, 1056],
      [1745, 1766, 100, 1722, 58, 188, 190, 718, 202, 217, 1652, 243, 1505, 198, 193],
      [327, 759, 587, 277, 790, 192, 201, 200, 1721, 193, 243, 1278, 1505, 214, 211],
      [1621, 722, 1745, 1766, 100, 1722, 58, 1767, 1769, 327, 759, 587, 277, 803, 364, 330, 347, 321, 926, 1768],
      [188, 192, 197, 789, 704, 237, 198, 202, 214, 193, 11, 1505, 211],
      [1722, 58, 1745, 1766, 100, 1621, 722, 1767, 1771, 276, 582, 482, 188, 192, 197, 788, 275, 576, 1770, 325, 1711, 193, 1755, 587, 277, 790, 201, 190, 198, 243, 214, 803, 328, 359, 1652, 211, 202, 117, 1747, 387, 1524]
    ] (by decide +kernel)

private theorem block1773 {env : Nat → Bool}
    (prior : PrefixSat database env 1773) : PrefixSat database env 1781 :=
  Rup.checkBlock_sound prior
    [
      [1621, 722, 1722, 58, 188, 1745, 1766, 100, 192, 197, 788, 275, 576, 1767, 1771, 276, 582, 482, 1770, 325, 1755, 1711, 587, 193, 277, 790, 201, 190, 1772, 205, 1319, 89, 364, 339, 763],
      [188, 324, 203, 190, 1637, 1623, 326],
      [808, 394, 387, 392, 390, 389, 433, 423, 192, 206, 208, 217, 249, 201, 200, 193, 244, 243, 218, 277, 209, 587, 207, 817, 1386, 1220],
      [192, 194, 203, 206, 208, 217, 1773, 154, 826, 324, 327, 802, 816, 591, 278, 808, 394, 611, 1775, 1774, 32, 155, 758, 287, 233, 1632, 587, 286, 237, 195, 197, 1639, 189],
      [203, 206, 208, 217, 324, 327, 802, 1773, 154, 826, 192, 194, 1776, 472, 587, 277, 243, 200, 1652, 32, 1654, 155, 195, 197, 758, 193, 189, 286, 60, 232, 211, 218],
      [208, 217, 226, 231, 218, 194, 196, 211, 191, 189, 60],
      [1778, 208, 217, 154, 826, 489, 818, 587, 582, 294, 276, 285, 237, 823, 199, 1674, 155, 32],
      [203, 219, 206, 211, 212, 222, 207, 204, 68]
    ] (by decide +kernel)

private theorem block1781 {env : Nat → Bool}
    (prior : PrefixSat database env 1781) : PrefixSat database env 1789 :=
  Rup.checkBlock_sound prior
    [
      [324, 327, 802, 482, 473, 803, 364, 809, 328, 330, 326, 321, 322, 1097, 1780, 91, 387, 394, 395, 429, 389, 390, 1229, 114, 1240],
      [1674, 199],
      [324, 327, 802, 472, 587, 277, 203, 206, 208, 217, 188, 196, 233, 1781, 582, 276, 237, 1782],
      [324, 327, 802, 203, 1773, 154, 826, 206, 1777, 1778, 1779, 1649, 472, 587, 1783, 32, 155, 758, 285, 286, 582, 227, 1781],
      [818, 192, 324, 423, 808, 418, 392, 394, 1572, 389, 390, 386, 387, 26, 402, 96, 326, 721, 1645, 926, 1573],
      [324, 327, 802, 816, 591, 203, 154, 826, 704, 276, 295, 582, 1785, 1578, 472, 482, 587, 803, 286, 328, 823, 326, 1664, 1371, 201, 193],
      [324, 327, 802, 816, 591, 203, 154, 826, 1786, 32, 1667, 155, 193, 758, 195, 1668, 287, 788, 423, 808, 790, 285, 418, 392, 394, 201, 582, 389, 390, 386, 387, 1644, 818, 118, 26, 1219, 402, 370, 96, 328, 326],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 418, 402, 324, 1644, 96, 1313, 326, 191, 1645]
    ] (by decide +kernel)

private theorem block1789 {env : Nat → Bool}
    (prior : PrefixSat database env 1789) : PrefixSat database env 1797 :=
  Rup.checkBlock_sound prior
    [
      [0, 151, 1773, 1784, 1787, 324, 203, 154, 826, 1649, 818, 582, 1788, 199, 1576, 788, 155, 285, 758],
      [324, 327, 802, 473, 482, 809, 803, 364, 328, 330, 326, 321, 322, 1097, 127, 389, 395, 386, 387, 992, 1219, 46],
      [208, 1782, 217, 237],
      [1417, 60, 155, 210, 758, 217, 285, 231],
      [1789, 188, 196, 0, 151, 1773, 1784, 1787, 203, 154, 826, 1790, 582, 800, 276, 1791, 205, 1792, 191, 197, 788, 237, 275, 285, 217, 576, 823, 155, 220, 926, 491, 204, 804, 65, 331, 326],
      [199, 238, 324, 203, 328, 330, 326, 322, 926, 217, 221, 243, 204, 200, 42, 191],
      [0, 151, 1773, 1784, 1787, 324, 327, 802, 154, 826, 1789, 472, 587, 277, 1793, 190, 199, 788, 294, 1794, 803, 482, 582, 276, 285, 789, 823, 200, 155, 191, 1417],
      [32, 155, 758, 798, 576, 154, 826, 796, 569, 808, 1035, 1649, 392, 394, 492, 1779, 389, 390, 387, 611, 424, 205, 125, 135, 911, 321, 330]
    ] (by decide +kernel)

private theorem block1797 {env : Nat → Bool}
    (prior : PrefixSat database env 1797) : PrefixSat database env 1805 :=
  Rup.checkBlock_sound prior
    [
      [324, 482, 1790, 803, 189, 330, 197, 926, 1654],
      [203, 1773, 154, 826, 0, 151, 324, 1784, 1787, 1795, 32, 1667, 155, 191, 758, 194, 798, 576, 1796, 491, 804, 333, 1797, 582, 285, 788, 231, 1778, 197, 220, 217, 205, 189, 204, 926, 82, 330, 331, 323, 326, 103, 68, 1133, 335],
      [360, 808, 676, 1394, 365, 329, 1176, 321, 1361],
      [855, 329, 321],
      [206, 208, 217, 244, 243, 218, 277, 209, 587, 207, 759, 1800],
      [203, 812, 591, 278, 1801, 192, 1684, 200],
      [482, 803, 328, 206, 327, 330, 802, 759, 364, 321, 322, 473, 587, 1506, 809, 277, 204, 1097, 233, 222, 209, 211, 207, 45],
      [322, 321, 188, 196, 203, 206, 1791, 276, 582, 1803, 325, 1802, 482, 803, 328, 60, 1456, 1699, 204]
    ] (by decide +kernel)

private theorem block1805 {env : Nat → Bool}
    (prior : PrefixSat database env 1805) : PrefixSat database env 1813 :=
  Rup.checkBlock_sound prior
    [
      [154, 826, 203, 206, 1779, 1799, 188, 196, 1791, 276, 582, 1803, 325, 812, 591, 295, 278, 321, 322, 16, 207, 209, 218, 1804, 191, 197, 239, 238, 222, 287, 204, 823, 103, 155, 1104, 116],
      [154, 826, 203, 206, 1779, 1799, 1802, 1791, 812, 591, 295, 276, 582, 482, 188, 196, 1803, 325, 1805, 329, 759, 364, 587, 763, 277, 286, 338, 233, 823, 155, 1601, 116, 238, 204, 197, 222, 191, 211, 60],
      [803, 328, 206, 327, 330, 802, 759, 364, 321, 322, 473, 587, 809, 277, 1097, 238, 218, 209, 211, 207, 45],
      [325, 154, 826, 278, 239, 203, 321, 322, 1594, 16, 155, 207, 758, 209, 287, 218, 238],
      [154, 826, 203, 206, 1779, 1799, 812, 591, 278, 1801, 188, 1791, 196, 276, 582, 482, 295, 234, 1802, 1806, 190, 199, 200, 191, 1807, 325, 1693, 1808, 329, 759, 587, 277, 286, 238, 823, 1601, 155],
      [803, 328, 206, 327, 330, 802, 759, 364, 321, 322, 473, 587, 82, 809, 286, 204, 1097, 227, 222, 209, 211, 207, 45],
      [206, 192, 1717, 1688, 238, 193, 195],
      [325, 321, 322, 16, 82, 207, 204, 209, 1704, 222, 233, 194, 196, 191, 189, 60]
    ] (by decide +kernel)

private theorem block1813 {env : Nat → Bool}
    (prior : PrefixSat database env 1813) : PrefixSat database env 1821 :=
  Rup.checkBlock_sound prior
    [
      [227, 802, 473, 809, 482, 364, 803, 332, 328, 206, 60, 211, 1780, 1222, 335, 1097, 832, 323],
      [803, 332, 206, 208, 203, 218, 221, 209, 211, 204, 207, 109, 82, 391, 323, 1243, 1287],
      [203, 154, 826, 206, 1778, 1779, 1799, 812, 591, 1809, 32, 155, 758, 287, 285, 582, 482, 1810, 325, 1811, 1812, 329, 802, 759, 364, 473, 587, 763, 809, 286, 338, 339, 393, 713, 429, 412, 1814, 232, 194, 196, 191, 189, 1813],
      [154, 826, 423, 808, 1035, 676, 1799, 392, 394, 713, 818, 1779, 390, 386, 387, 338, 582, 205, 1200, 344, 276, 1319, 404, 789, 704, 124, 1643, 1667, 193],
      [803, 188, 197, 203, 327, 330, 802, 759, 364, 321, 926, 473, 587, 217, 809, 277, 243, 397, 238, 200, 1059, 221, 190, 103, 204],
      [203, 1815, 1816, 812, 591, 192, 154, 826, 704, 792, 276, 576, 582, 482, 1817, 325, 1713, 1605, 1711, 155, 193, 758, 201, 287, 790],
      [1773, 154, 826, 203, 1798, 1815, 100, 192, 1816, 1818, 32, 1667, 155, 193, 758, 195, 749, 1668, 1715, 788, 576, 1716, 285, 491, 1718, 582],
      [206, 1773, 154, 826, 327, 802, 816, 591, 278, 1779, 1637, 1649, 1775]
    ] (by decide +kernel)

private theorem block1821 {env : Nat → Bool}
    (prior : PrefixSat database env 1821) : PrefixSat database env 1829 :=
  Rup.checkBlock_sound prior
    [
      [818, 721, 370, 321, 322, 113, 1244],
      [188, 198, 192, 193, 197, 200, 190, 60, 1723],
      [808, 394, 387, 392, 390, 1035, 433, 423, 10, 212, 207, 1386, 125, 337],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 1035, 1200, 404, 328, 611, 713, 1819, 1006, 711, 1773, 154, 826, 796, 569, 821, 188, 1820, 202, 1821, 582, 276, 789, 232, 215, 1822, 135, 321, 331, 377, 354, 1823, 191, 197, 200, 237, 190, 214, 1723, 209, 39, 207],
      [808, 394, 387, 392, 390, 433, 423, 206, 208, 1779, 217, 218, 1649, 370, 237, 209, 1219, 195, 207, 193, 1386],
      [324, 1819, 711, 1773, 423, 808, 1035, 1006, 392, 394, 713, 326, 390, 387, 338, 328, 1200, 803, 404, 817, 587, 1824, 32, 155, 758, 798, 286, 576, 232, 819, 806, 334, 1825, 202, 82, 322, 323, 331, 113, 376, 344, 347],
      [327, 802, 472, 587, 154, 826, 1778, 1791, 294, 276, 286, 582, 823, 482, 473, 155, 803, 364, 809, 328, 330, 322, 1097, 102],
      [188, 789, 198, 192, 193, 197, 200, 237, 190, 214, 60, 211]
    ] (by decide +kernel)

private theorem block1829 {env : Nat → Bool}
    (prior : PrefixSat database env 1829) : PrefixSat database env 1837 :=
  Rup.checkBlock_sound prior
    [
      [324, 206, 1827, 202, 188, 327, 802, 472, 587, 711, 482, 473, 803, 364, 809, 328, 330, 326, 321, 322, 1097, 102, 155, 758, 286, 232, 215, 1828, 895, 68, 214, 207, 237, 212, 197, 10, 191],
      [206, 154, 826, 1829, 582, 276, 1828, 711, 232, 800, 324, 1827, 202, 10, 211, 214, 231, 237, 275, 285, 199, 576, 823, 190, 491, 155, 804, 1494, 326, 331, 1418, 322],
      [206, 154, 826, 188, 1829, 582, 276, 789, 1828, 1830, 191, 197, 200, 237, 190, 214, 209, 211, 207, 39],
      [208, 711, 1778, 217, 294, 237, 171, 197, 144, 963],
      [327, 802, 472, 587, 286, 711, 192, 1832, 202, 82, 322, 330, 803, 482, 582, 285, 788, 231, 195, 197, 214, 193, 189, 211, 60],
      [711, 327, 802, 472, 587, 286, 232, 206, 1778, 218, 285, 895, 582, 321, 482, 330, 803],
      [324, 1819, 711, 1773, 0, 151, 206, 1826, 1831, 32, 155, 160, 758, 798, 576, 491, 804, 333, 1833, 1834, 202, 82, 322, 323, 330, 895, 803, 214, 482, 231, 582, 285],
      [324, 154, 826, 796, 569, 423, 808, 1006, 1736, 392, 394, 326, 32, 389, 390, 386, 387, 611, 328, 155, 118, 26, 758, 1219, 401, 798, 370, 415, 576, 492, 408, 819, 424, 376, 911, 331, 112, 322]
    ] (by decide +kernel)

private theorem block1837 {env : Nat → Bool}
    (prior : PrefixSat database env 1837) : PrefixSat database env 1845 :=
  Rup.checkBlock_sound prior
    [
      [324, 327, 802, 472, 587, 188, 192, 197, 788, 294, 154, 826, 277, 790, 276, 286, 582, 823, 1790, 155, 190, 1579, 201, 193],
      [188, 324, 154, 826, 192, 197, 788, 275, 576, 491, 1837, 789, 704, 198, 202, 193, 1166, 1312, 1384, 326, 44, 92, 994],
      [324, 328, 330, 326, 1316],
      [188, 789, 198, 197, 200, 237, 190, 217, 898, 210],
      [324, 711, 154, 826, 1827, 205, 1839, 803, 482, 582, 276, 1840, 191, 1417, 1792, 155, 190, 758, 199, 285, 788],
      [324, 327, 802, 472, 587, 482, 473, 1790, 803, 364, 809, 190, 328, 330, 326, 322, 1097, 42, 102, 191, 155, 200, 758, 789, 286],
      [324, 1417, 1166, 1312, 1384, 155, 326, 44, 758, 92, 798, 994, 576, 491],
      [327, 491, 365, 348, 338, 341, 1037, 701, 1482, 103, 70, 345, 340]
    ] (by decide +kernel)

private theorem block1845 {env : Nat → Bool}
    (prior : PrefixSat database env 1845) : PrefixSat database env 1853 :=
  Rup.checkBlock_sound prior
    [
      [804, 1037, 331, 343, 321, 103],
      [1773, 1819, 1835, 1836, 324, 154, 826, 188, 1838, 1841, 202, 1842, 582, 800, 276, 789, 1843, 191, 197, 200, 788, 237, 190, 275, 285, 576, 823, 491, 155, 1845, 326, 1501, 116, 1844],
      [324, 327, 802, 472, 587, 286, 711, 1832, 205, 1839, 803, 482, 582, 800, 285, 171, 788, 144, 197, 963],
      [1819, 1773, 0, 151, 324, 1835, 1836, 1846, 32, 1667, 155, 191, 160, 758, 798, 576, 491, 1847, 202, 82, 322, 712, 330, 189, 803, 197, 482, 788, 582, 285],
      [135, 321, 323, 330, 129, 112, 372, 340, 335, 345, 352],
      [1848, 1819, 1773, 154, 826, 796, 569, 821, 0, 151, 159, 423, 808, 1035, 1006, 676, 1752, 418, 392, 394, 713, 325, 1394, 818, 1779, 389, 390, 386, 387, 377, 582, 202, 26, 333, 800, 276, 401, 402, 415, 408, 1849, 1828, 32, 82, 897, 322, 798, 330, 576, 371, 819],
      [327, 802, 812, 591, 154, 826, 276, 295, 286, 582, 823, 482, 473, 155, 803, 364, 809, 328, 330, 322, 1097, 102],
      [327, 802, 482, 473, 803, 364, 809, 328, 330, 322, 1097, 102]
    ] (by decide +kernel)

private theorem block1853 {env : Nat → Bool}
    (prior : PrefixSat database env 1853) : PrefixSat database env 1861 :=
  Rup.checkBlock_sound prior
    [
      [711, 232, 215, 206, 1828, 188, 321, 322, 895, 102, 214, 335, 231, 237, 275, 199, 197, 576, 190, 191, 491, 103, 60, 365, 212, 351, 207, 344, 89, 339],
      [711, 232, 215, 206, 212, 211, 207, 214, 231, 237, 275, 199, 576, 190, 491, 1845, 89, 804, 370, 1421, 339, 333, 347, 102, 344, 323, 103],
      [188, 789, 198, 206, 1828, 10, 191, 197, 200, 237, 190, 214, 898, 209, 207],
      [1855, 327, 1853, 1854, 330],
      [206, 711, 154, 826, 327, 1827, 759, 202, 587, 1851, 232, 215, 1855, 212, 211, 207, 214, 231, 237, 199, 190, 89, 339, 341, 1856, 155, 758, 285, 582, 482, 803, 1243, 330, 1506, 321],
      [1081, 328, 711, 976, 1610, 472, 473, 341, 611, 587, 809, 338, 339, 394, 395, 277, 828, 429, 389, 390, 233, 1229, 114, 93, 710],
      [1857, 325, 812, 591, 206, 711, 154, 826, 1791, 276, 582, 1858, 155, 758, 287, 286, 233, 587, 219, 813, 472, 759, 783, 358, 329, 1800, 757, 322, 207, 338, 339, 212, 713, 923, 429, 1229, 114],
      [792, 276, 576, 582, 491, 1610, 1037]
    ] (by decide +kernel)

private theorem block1861 {env : Nat → Bool}
    (prior : PrefixSat database env 1861) : PrefixSat database env 1869 :=
  Rup.checkBlock_sound prior
    [
      [206, 711, 116, 338, 341, 1860, 232, 1828, 1855, 1494],
      [325, 813, 472, 759, 783, 809, 358, 329, 1176, 757, 397, 322, 336, 1219, 338, 339, 350, 388, 713, 923, 343, 54, 112, 429, 400, 408, 415],
      [206, 711, 154, 826, 1857, 325, 1859, 202, 1861, 155, 758, 1862, 587, 286, 232, 1828, 1855, 215, 211, 212, 214, 207, 231, 68, 285, 335, 582, 1753],
      [798, 576, 491, 804, 206, 711, 1833, 333, 1834, 202, 82, 322, 323, 330, 895, 803, 214, 482, 231, 582, 285],
      [711, 232, 206, 208, 1778, 217, 218, 285, 237, 209, 211, 582, 195, 207, 482, 1081, 1753, 1800, 43, 898, 364, 332, 335, 802, 323, 189, 763, 473, 197, 339, 191, 923, 1399],
      [322, 329, 802, 325, 482, 1081, 473, 364, 1243, 332, 809, 763, 611, 323, 339, 395, 860, 389, 207, 109, 212],
      [1848, 1819, 711, 1773, 0, 151, 206, 1850, 1863, 32, 155, 160, 758, 1864, 325, 1862, 587, 286, 232, 215, 1865, 202, 82, 1866, 582, 285, 788, 231, 195, 214, 209, 211, 207, 898, 189, 197, 191, 192, 9],
      [192, 200, 188, 190, 198, 127, 193, 337, 111]
    ] (by decide +kernel)

private theorem block1869 {env : Nat → Bool}
    (prior : PrefixSat database env 1869) : PrefixSat database env 1877 :=
  Rup.checkBlock_sound prior
    [
      [1848, 1867, 100, 1819, 1773, 154, 826, 796, 569, 821, 423, 808, 1006, 676, 1752, 1850, 418, 392, 394, 713, 325, 818, 205, 389, 390, 386, 387, 338, 327, 582, 1044, 26, 344, 367, 276, 356, 402, 789, 1868, 1667, 118, 193, 1643],
      [1414, 102, 321, 335, 103, 351, 344],
      [804, 333, 994, 323, 103],
      [154, 826, 192, 188, 197, 788, 275, 576, 491, 327, 759, 365, 587, 1851, 789, 1828, 704, 200, 198, 205, 202, 190, 193, 12, 89, 1312, 1384, 339, 1871, 1414, 1870, 321, 853, 1506, 582],
      [1862, 587, 325, 154, 826, 276, 286, 582, 758, 155, 1858, 1860, 202, 341, 116, 338],
      [192, 154, 826, 188, 197, 788, 275, 576, 1872, 325, 1873, 789, 1828, 704, 198, 205, 202, 193, 12, 1384, 1711, 84, 482, 853, 582],
      [482, 803, 327, 1833, 330, 802, 205, 321, 322, 473, 67, 809, 336, 1451],
      [214, 482, 803, 328, 1667, 208, 211, 217, 117, 202, 387, 82, 12, 1524, 1243, 984]
    ] (by decide +kernel)

private theorem block1877 {env : Nat → Bool}
    (prior : PrefixSat database env 1877) : PrefixSat database env 1885 :=
  Rup.checkBlock_sound prior
    [
      [0, 151, 1773, 1819, 1848, 1867, 100, 1869, 1874, 32, 1667, 155, 193, 160, 758, 195, 788, 285, 582, 482, 1875, 325, 1873, 789, 237, 198, 189, 1876, 205, 1319, 89, 364, 339, 763],
      [394, 387, 392, 390, 389, 209, 212, 218, 126, 238, 1220, 277, 817, 587],
      [203, 327, 802, 816, 591, 278, 239, 219, 365, 348, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 206, 1878, 207, 133, 340, 342, 345, 347, 351, 370, 336, 330, 126, 321, 211, 103, 222, 204],
      [327, 802, 816, 591, 808, 394, 387, 392, 390, 389, 1035, 433, 423, 206, 208, 203, 217, 276, 582, 818, 1649, 192, 197, 1879, 153, 162, 166, 287, 286, 238, 243, 587, 218, 198, 817, 209, 193, 1220, 207, 1311],
      [1877, 700, 206, 208, 203, 217, 188, 196, 231, 275, 576, 819, 324, 327, 366, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 1035, 0, 152, 1650, 190, 1880, 232, 237, 218, 197, 209, 191, 192, 207, 1464, 133, 355, 340, 342],
      [206, 208, 203, 217, 188, 196, 231, 0, 1877, 152, 700, 324, 327, 802, 816, 591, 278, 1881, 154, 162, 166, 285, 582, 818, 1649, 192, 1775, 197, 190, 237, 1880],
      [808, 394, 387, 386, 1035, 206, 208, 203, 217, 1877, 700, 1882, 1799, 818, 582, 276, 838, 237, 211, 199, 117, 190],
      [327, 365, 713, 338, 394, 387, 336, 1219, 351, 370, 344, 330, 103, 321]
    ] (by decide +kernel)

private theorem block1885 {env : Nat → Bool}
    (prior : PrefixSat database env 1885) : PrefixSat database env 1893 :=
  Rup.checkBlock_sound prior
    [
      [327, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 611, 1884, 126, 694, 277, 587, 817, 803, 1243, 364, 330, 1244, 321, 103],
      [327, 802, 816, 591, 1877, 700, 276, 582, 818, 1649, 192, 762, 194, 203, 0, 152, 1880, 1879, 195, 1885, 204, 223, 908],
      [1877, 700, 276, 582, 818, 1649, 192, 327, 802, 816, 591, 278, 808, 203, 207, 1886, 189, 197, 239, 1878, 219],
      [327, 365, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 1035, 433, 1879, 133, 195, 340, 193, 342, 1311, 351, 336],
      [327, 365, 1035, 423, 808, 392, 390, 394, 387, 1200, 404, 713, 338, 336, 1219, 351, 370, 344, 330, 113, 321],
      [101, 126, 193, 211, 198, 218, 244],
      [1877, 700, 276, 582, 818, 1649, 192, 327, 802, 816, 591, 278, 808, 394, 387, 392, 390, 389, 203, 206, 208, 1887, 1888, 189, 197, 1890, 1220, 1889, 817, 204, 587, 221, 277, 238],
      [327, 802, 816, 591, 1883, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 203, 206, 0, 1877, 152, 700, 276, 582, 818, 1649, 1891, 153, 162, 166, 287, 286, 587, 817, 1220, 904, 211, 694, 218, 195, 238]
    ] (by decide +kernel)

private theorem block1893 {env : Nat → Bool}
    (prior : PrefixSat database env 1893) : PrefixSat database env 1901 :=
  Rup.checkBlock_sound prior
    [
      [206, 208, 203, 217, 237, 195, 327, 423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 1035, 1200, 404, 713, 192, 193, 194, 747, 197, 232, 576, 189, 221, 218, 819, 204, 209, 211, 366, 207, 126, 133, 336, 340, 352, 342, 345, 351, 113, 371, 321, 330],
      [324, 808, 394, 387, 392, 390, 1035, 206, 208, 203, 217, 1893, 135, 6, 321, 189, 196, 231, 232, 275, 218, 1601, 576, 211, 326, 819, 126, 331, 1219, 376],
      [206, 208, 203, 217, 237, 195, 808, 394, 387, 392, 390, 1035, 433, 423, 192, 193, 194, 231, 232, 285, 221, 218, 582, 204, 209, 818, 1889, 207, 1311],
      [324, 1883, 808, 394, 611, 387, 392, 390, 1035, 206, 208, 203, 217, 0, 1877, 152, 700, 1892, 1894, 153, 162, 166, 798, 576, 819, 1895, 1649, 135, 818, 321, 582, 330, 285, 371, 226, 231, 354, 218, 194, 209, 191, 207, 1464],
      [206, 208, 203, 217, 324, 327, 802, 816, 591, 0, 1877, 152, 1896, 154, 162, 166, 287, 243, 1883, 423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 700, 276, 295, 286, 582, 754, 587, 818, 155, 817, 1649, 1887, 1220, 904, 1888, 694, 189, 198],
      [206, 208, 203, 217, 0, 1877, 152, 324, 1896, 154, 162, 166, 1897, 1895, 1649, 818, 582, 800, 285, 754, 231, 155, 194, 196, 902],
      [206, 208, 203, 217, 1877, 700, 796, 569, 821, 423, 433, 808, 1035, 392, 394, 713, 389, 390, 386, 387, 26, 401, 415, 408, 1898, 676, 1799, 818, 582, 276, 838, 237, 209, 211, 207, 117, 1800, 97, 189, 367, 340, 197, 345, 191, 192, 356, 1386, 125, 337],
      [203, 219, 802, 472, 587, 277, 209, 212, 218, 831, 222, 238, 336, 204, 197, 126, 116, 188, 391, 340, 109]
    ] (by decide +kernel)

private theorem block1901 {env : Nat → Bool}
    (prior : PrefixSat database env 1901) : PrefixSat database env 1909 :=
  Rup.checkBlock_sound prior
    [
      [206, 208, 203, 217, 700, 324, 327, 802, 472, 587, 277, 243, 228, 161, 276, 286, 582, 166, 170, 636, 482, 473, 162, 144, 233, 803, 364, 809, 153, 154, 1781, 328, 330, 347, 393, 192, 326, 321, 322, 342, 1097, 1900, 207, 1451, 336, 101, 193, 198, 188, 189, 922, 920, 204, 338, 103, 344],
      [324, 327, 803, 364, 328, 330, 347, 326, 321, 116, 103, 338, 344],
      [321, 322, 840, 103, 337, 344, 920, 338],
      [324, 327, 491, 365, 804, 203, 217, 231, 1902, 482, 483, 582, 285, 896, 154, 101, 336, 351, 1903, 330, 331, 370, 326, 350, 116, 341, 338],
      [206, 208, 203, 217, 237, 195, 324, 327, 802, 472, 587, 152, 700, 192, 193, 194, 747, 197, 231, 232, 576, 188, 189, 294, 221, 218, 491, 754, 204, 209, 365, 207, 1904, 153, 155, 162, 101, 166, 336, 285, 351, 582, 482, 473, 803, 1903, 330],
      [188, 189, 902, 6, 194, 154, 231, 896, 285],
      [227, 1781, 582, 206, 208, 203, 217, 1906, 196, 231, 232, 275, 285, 218, 1601, 576, 166, 211, 326, 491, 162, 804, 154, 331, 83, 321],
      [1899, 206, 208, 203, 217, 0, 1877, 152, 700, 324, 1901, 227, 1905, 1781, 582, 800, 754, 1907, 153, 155, 162, 166, 798, 285, 576, 226, 231, 491, 221, 218, 194, 804, 204, 209, 211, 191, 207, 83, 101, 321, 330, 331, 370, 326, 353, 68, 337]
    ] (by decide +kernel)

private theorem block1909 {env : Nat → Bool}
    (prior : PrefixSat database env 1909) : PrefixSat database env 1917 :=
  Rup.checkBlock_sound prior
    [
      [194, 203, 482, 1803, 1807, 189, 197],
      [206, 208, 203, 217, 192, 194, 231, 275, 576, 1909, 582, 276, 285, 237, 232, 166, 195, 197, 218, 162, 193, 189, 209, 211, 66, 207, 322, 1072, 154, 101],
      [203, 212, 223, 967, 204, 321, 1698],
      [192, 206, 188, 1685, 189, 325, 812, 591, 762, 194, 278, 203, 209, 218, 1911, 66, 193, 195, 239, 238, 222, 277, 204, 587, 116, 472, 783, 338, 358, 757],
      [482, 325, 192, 206, 188, 189, 1685, 1912, 207, 1800, 802, 364, 473, 763, 338, 339, 713, 134, 133, 429, 404, 412, 409],
      [325, 192, 812, 591, 278, 203, 1801, 206, 208, 482, 1913, 197, 198, 239, 1597, 193, 1594, 329, 759, 364, 587, 763, 277, 338, 238, 116, 221, 204],
      [206, 208, 203, 217, 192, 194, 231, 275, 576, 491, 1910, 325, 1914, 582, 276, 285, 237, 232, 166, 195, 197, 221, 218, 162, 193, 189, 204, 209, 211, 154, 66, 116, 207, 338, 1800, 101, 341, 763, 365, 354, 370, 337, 332, 45, 323],
      [700, 327, 759, 587, 277, 802, 203, 276, 286, 582, 166, 636, 482, 1803, 473, 162, 233, 803, 189, 809, 154, 219, 330, 321, 322, 83, 1758, 212, 336, 207, 1451]
    ] (by decide +kernel)

private theorem block1917 {env : Nat → Bool}
    (prior : PrefixSat database env 1917) : PrefixSat database env 1925 :=
  Rup.checkBlock_sound prior
    [
      [327, 802, 203, 206, 482, 1909, 473, 803, 364, 902, 809, 328, 330, 196, 321, 322, 232, 1097, 218, 209, 211, 207, 45],
      [206, 208, 203, 217, 152, 700, 1916, 237, 1917, 582, 1906, 196, 197, 231, 232, 191, 275, 285, 218, 576, 166, 209, 211, 491, 162, 207, 154, 101, 83, 336, 321, 1076, 330],
      [276, 582, 325, 188, 189, 902, 1685, 6, 154, 896, 286, 587, 813, 472, 759, 783, 358, 329, 757, 321, 338, 920],
      [812, 591, 1693, 238, 287, 277, 166, 587, 162, 759, 154, 329, 83, 321],
      [1081, 332, 482, 359, 814, 83, 321, 323, 329, 69, 343, 1394, 430, 1600],
      [812, 591, 278, 234, 203, 219, 223, 233, 204, 277, 116, 587, 338, 472, 763, 358],
      [1922, 812, 591, 278, 234, 1081, 328, 1921, 212, 207, 65, 204, 1696, 1459],
      [325, 1601, 812, 591, 278, 206, 276, 582, 1919, 196, 234, 1920, 197, 191, 1923, 154, 162, 166, 287, 286, 233, 587, 759, 783, 329, 1780, 1594]
    ] (by decide +kernel)

private theorem block1925 {env : Nat → Bool}
    (prior : PrefixSat database env 1925) : PrefixSat database env 1933 :=
  Rup.checkBlock_sound prior
    [
      [1908, 1899, 0, 1877, 152, 700, 1915, 1918, 325, 1601, 1924, 232, 194, 196, 902],
      [325, 813, 472, 759, 783, 358, 329, 1176, 1800, 757, 321, 322, 336, 207, 338, 350, 209, 920, 343, 222, 190, 103, 204],
      [812, 591, 287, 278, 203, 1801, 206, 208, 217, 192, 1910, 194, 200, 231, 233, 285, 582, 1926, 587, 286, 237, 232, 195, 197, 218, 193, 188, 189, 211, 1685, 66],
      [206, 208, 203, 217, 194, 1909, 231, 582, 285],
      [227, 327, 482, 803, 330, 321, 322, 1506, 66, 1222, 211],
      [798, 576, 491, 804, 333, 1929, 582, 800, 285, 754, 226, 155, 218, 211, 83, 66, 323],
      [700, 153, 162, 166, 1927, 206, 208, 203, 217, 327, 1916, 759, 587, 1928, 191, 1930, 189, 196, 231, 232, 285, 294, 218, 582, 754, 211, 482, 155, 83, 803, 321, 330],
      [325, 812, 591, 287, 295, 286, 754, 587, 155, 813, 472, 759, 783, 358, 329, 757, 321, 322, 338, 83, 920, 1780, 188, 233, 196]
    ] (by decide +kernel)

private theorem block1933 {env : Nat → Bool}
    (prior : PrefixSat database env 1933) : PrefixSat database env 1941 :=
  Rup.checkBlock_sound prior
    [
      [325, 206, 208, 203, 217, 194, 231, 232, 285, 221, 218, 582, 204, 209, 482, 1081, 1685, 207, 328, 1800, 68, 802, 364, 1097, 473, 809],
      [208, 217, 231, 232, 294, 218, 754, 211, 155, 1921],
      [1081, 332, 482, 1921, 66, 155, 1243, 323, 754, 343, 294, 103, 226, 678],
      [203, 227, 219, 206, 482, 1081, 328, 332, 1935, 211, 212, 1780, 1222, 207, 335, 1800, 832, 802, 364, 323, 473, 1097, 809],
      [1932, 227, 206, 208, 203, 217, 237, 199, 1926, 587, 325, 798, 576, 700, 188, 189, 1933, 191, 1936, 582, 800, 285, 754, 226, 155, 221, 218, 204, 209, 211, 207, 66, 83, 68, 101, 323, 337, 332, 707],
      [206, 208, 0, 1877, 152, 700, 203, 217, 1899, 1908, 1925, 153, 162, 166, 1927, 1931, 325, 1932, 227, 237, 199, 1926, 587, 1937, 196, 197, 231, 191, 285, 1934, 582],
      [324, 327, 802, 816, 591, 295, 711, 188, 189, 58, 154, 155, 162, 896, 171, 286, 144, 587, 963, 817, 202, 1902],
      [324, 327, 802, 816, 591, 278, 239, 215, 219, 244, 238, 202, 200, 277, 190, 587, 1902, 817]
    ] (by decide +kernel)

private theorem block1941 {env : Nat → Bool}
    (prior : PrefixSat database env 1941) : PrefixSat database env 1949 :=
  Rup.checkBlock_sound prior
    [
      [324, 327, 802, 816, 591, 278, 206, 126, 211, 214, 249, 192, 197, 58, 1940, 212, 207, 101, 1890, 193, 202, 198, 201, 243, 190, 277, 1902, 587, 817],
      [192, 0, 1877, 152, 1938, 324, 327, 802, 816, 591, 295, 754, 1939, 197, 700, 276, 582, 818, 808, 394, 611, 387, 392, 390, 433, 423, 206, 701, 126, 211, 214, 1941, 154, 162, 166, 287, 238, 243, 215, 198, 212, 193, 207, 1386],
      [808, 394, 611, 392, 389, 803, 1243, 364, 328, 949],
      [1938, 324, 327, 1943, 817, 587, 0, 1877, 152, 1942, 286, 153, 166, 162],
      [423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 206, 126, 211, 212, 214, 207, 237, 111, 195, 193],
      [394, 611, 324, 1938, 701, 818, 582, 1877, 700, 796, 569, 821, 875, 386, 392, 389, 713, 711, 206, 208, 0, 188, 189, 58, 154, 896, 798, 576, 819, 702, 1040, 326, 285, 231, 1119, 214, 103, 211, 345, 109, 340],
      [206, 208, 1938, 711, 1944, 232, 221, 215, 192, 324, 1035, 423, 808, 392, 390, 394, 387, 1200, 404, 611, 386, 713, 1877, 700, 796, 569, 821, 0, 152, 1945, 701, 875, 818, 582, 1946, 197, 788, 237, 275, 285, 217, 576, 166, 202, 819, 162, 702, 154, 115, 113, 340, 345],
      [808, 394, 387, 392, 390, 433, 423, 206, 208, 800, 294, 582, 788, 231, 1119, 818, 195, 214, 1889, 193, 209, 1386, 207]
    ] (by decide +kernel)

private theorem block1949 {env : Nat → Bool}
    (prior : PrefixSat database env 1949) : PrefixSat database env 1957 :=
  Rup.checkBlock_sound prior
    [
      [1938, 324, 327, 1943, 817, 587, 711, 206, 208, 0, 1877, 152, 192, 1944, 789, 232, 221, 1947, 153, 162, 166, 1948, 754, 155, 58, 188, 197, 198, 788, 237, 193, 285, 214, 217, 582, 209, 202, 818, 207, 1889, 101],
      [206, 208, 1938, 711, 1877, 700, 276, 232, 221, 392, 390, 0, 1906, 1946, 214, 126, 211],
      [423, 808, 394, 386, 392, 389, 390, 387, 26, 401, 415, 408, 713, 200, 197, 190, 1723, 37],
      [37, 10, 190, 202, 217, 1650],
      [808, 1949, 324, 1649, 818, 582, 1950, 1938, 711, 1877, 700, 276, 232, 215, 789, 1035, 394, 387, 135, 321, 330, 327, 1943, 817, 587, 277, 233, 611, 206, 208, 796, 569, 821, 58, 1951, 191, 1952, 211, 1494, 1222, 326, 1823, 331, 354, 377],
      [324, 1949, 1649, 818, 582, 1035, 808, 394, 387, 135, 611, 386, 392, 390, 1938, 711, 206, 0, 1877, 152, 1953, 154, 162, 166, 798, 285, 576, 231, 819, 214, 702, 211, 126],
      [808, 394, 387, 1035, 1938, 711, 206, 208, 0, 1877, 152, 700, 324, 1949, 1649, 135, 818, 321, 582, 330, 800, 276, 754, 789, 1954, 153, 155, 162, 58, 166, 188, 1951, 285, 191, 231, 1952, 214, 211],
      [209, 212, 214, 117, 237, 189, 197]
    ] (by decide +kernel)

private theorem block1957 {env : Nat → Bool}
    (prior : PrefixSat database env 1957) : PrefixSat database env 1965 :=
  Rup.checkBlock_sound prior
    [
      [808, 394, 387, 1799, 818, 582, 276, 711, 232, 215, 192, 1956, 207, 1044, 796, 569, 821, 1800, 367, 356, 850, 206, 1945, 336, 352, 366, 819, 337, 576, 102, 275, 322, 231, 848, 214, 211],
      [153, 155, 162, 132, 166, 1119, 285],
      [333, 1849],
      [321, 329, 367, 126, 336, 114, 340, 345, 356, 352, 337, 372, 102, 332, 323],
      [1938, 711, 206, 208, 1877, 700, 796, 569, 821, 0, 152, 423, 808, 1035, 418, 392, 394, 713, 389, 390, 386, 387, 26, 401, 402, 415, 408, 1955, 676, 1799, 1394, 818, 377, 582, 800, 276, 754, 232, 221, 1958, 1957, 135, 1959, 325, 1960, 1494],
      [206, 208, 1938, 711, 1877, 700, 1961, 324, 1852, 582, 276, 232, 221, 327, 0, 188, 189, 58, 154, 896, 798, 285, 576, 788, 231, 1119, 491, 195, 214, 1845, 1902, 365, 193, 209, 326, 483, 348, 207, 116, 809, 338, 393, 341, 701, 126, 390, 391, 392, 395, 109, 429, 387, 340, 418, 111, 345, 402, 128],
      [1877, 700, 1938, 1961, 324, 1852, 582, 276, 789, 192, 206, 208, 0, 152, 198, 197, 193, 788, 237, 275, 285, 214, 217, 576, 166, 209, 202, 491, 162, 207, 154, 1492, 101, 326, 701, 116, 341, 338],
      [324, 1961, 1938, 711, 206, 0, 1852, 582, 1963, 188, 1962, 58, 211, 154, 214, 896, 231, 285]
    ] (by decide +kernel)

private theorem block1965 {env : Nat → Bool}
    (prior : PrefixSat database env 1965) : PrefixSat database env 1973 :=
  Rup.checkBlock_sound prior
    [
      [920, 340, 923, 109],
      [789, 200, 324, 327, 802, 472, 587, 482, 473, 803, 364, 809, 328, 330, 347, 326, 321, 322, 342, 1097, 1965, 188, 190, 197, 788, 237, 294, 217, 754, 202, 155, 718],
      [800, 285, 754, 788, 155, 197, 58, 188],
      [1961, 324, 327, 802, 472, 587, 1938, 711, 206, 208, 0, 1877, 152, 192, 1964, 153, 162, 166, 286, 232, 215, 1967, 582, 482, 473, 1966, 803, 809, 211, 212, 330, 214, 207, 321, 322, 231, 237, 1451, 294, 195, 336, 754, 193, 155, 101],
      [189, 1906, 39, 214, 207, 209],
      [1968, 324, 1961, 1938, 1877, 700, 58, 37, 190, 1678, 200, 202, 191, 10],
      [206, 208, 1938, 711, 1877, 700, 1961, 324, 1852, 582, 276, 232, 221, 789, 1968, 0, 152, 1969, 1970, 154, 162, 166, 285, 788, 1119, 197, 10, 191],
      [1968, 324, 1961, 1938, 711, 206, 0, 1877, 152, 700, 1852, 582, 276, 232, 1971, 211, 1494, 214, 326, 231, 275, 285, 576, 166, 491, 162, 1492, 154]
    ] (by decide +kernel)

private theorem block1973 {env : Nat → Bool}
    (prior : PrefixSat database env 1973) : PrefixSat database env 1981 :=
  Rup.checkBlock_sound prior
    [
      [206, 208, 1938, 711, 1961, 324, 327, 802, 472, 587, 0, 1877, 152, 1972, 153, 162, 166, 286, 232, 221, 789, 1968, 1970, 155, 754, 800, 294, 582, 1119, 1966, 10, 191],
      [1961, 1938, 711, 206, 0, 1877, 152, 700, 324, 327, 802, 472, 587, 277, 233, 1972, 153, 162, 166, 286, 1973, 211, 214, 1222, 231, 237, 285, 294, 199, 582, 754, 482, 155, 803, 364, 58, 330, 347, 190, 321, 718],
      [482, 1852, 473, 803, 325, 809, 328, 1610, 341, 611, 339, 394, 395, 429, 389, 1229, 114],
      [192, 789, 200, 58, 188, 190, 198, 197, 193, 788, 237, 66, 275, 217, 576, 202, 491, 1423],
      [276, 192, 711, 206, 208, 1976, 154, 162, 166, 798, 285, 576, 788, 231, 491, 195, 197, 214, 804, 193, 189, 209, 333, 66, 207, 323, 43],
      [325, 192, 789, 200, 58, 188, 190, 198, 197, 193, 788, 237, 66, 275, 217, 576, 202, 491, 116, 1426, 338, 763],
      [1938, 1974, 976, 192, 1961, 711, 206, 208, 0, 1877, 152, 700, 1975, 582, 276, 232, 221, 1977, 325, 1978, 154, 162, 166, 798, 285, 576, 788, 231, 1119, 491, 195, 197, 214, 116, 193, 189, 209, 338, 66, 207, 763, 43, 370, 323, 332],
      [976, 482, 1852, 473, 803, 325, 809, 328, 1610, 341, 611, 338, 339, 395, 116, 390, 202, 93, 219, 207, 212]
    ] (by decide +kernel)

private theorem block1981 {env : Nat → Bool}
    (prior : PrefixSat database env 1981) : PrefixSat database env 1989 :=
  Rup.checkBlock_sound prior
    [
      [192, 1974, 1961, 1938, 711, 206, 0, 1877, 152, 161, 700, 976, 472, 587, 277, 233, 1979, 211, 214, 231, 294, 1980, 582, 276, 285, 232, 237, 170, 215, 197, 144, 212, 930, 207],
      [803, 192, 711, 327, 330, 759, 321, 587, 43, 286, 207, 209, 969, 214, 189, 237, 197],
      [1862, 587, 188, 189, 58, 1866, 66, 155, 193, 754, 195, 294, 788],
      [192, 1967, 582, 482, 711, 1982, 325, 1862, 587, 286, 789, 232, 215, 1983, 198, 197, 193, 788, 237, 294, 214, 754, 209, 155, 207, 1754],
      [214, 482, 803, 327, 330, 759, 321, 322, 587, 286, 1222, 237, 1506, 197, 189],
      [1974, 1961, 812, 591, 1938, 711, 206, 0, 1877, 152, 192, 1981, 153, 162, 166, 287, 1967, 233, 582, 1984, 211, 214, 231, 1985, 1862, 587, 286, 294, 237, 754, 197, 155, 188, 58],
      [976, 1975],
      [1986, 1974, 1961, 1938, 711, 1877, 700, 327, 330, 1761, 759, 321, 155, 587, 895, 754, 214, 294, 231]
    ] (by decide +kernel)

private theorem block1989 {env : Nat → Bool}
    (prior : PrefixSat database env 1989) : PrefixSat database env 1997 :=
  Rup.checkBlock_sound prior
    [
      [711, 188, 189, 58, 39, 155, 207, 754, 209, 294, 214, 231],
      [711, 232, 231, 237, 294, 197, 754, 191, 155, 1763],
      [1986, 1974, 1961, 1938, 206, 208, 0, 1877, 152, 482, 803, 1987, 153, 162, 166, 1988, 325, 1862, 587, 286, 1989, 1990, 214, 217, 209, 202, 207, 68, 1753, 335],
      [788, 1119, 197, 10, 191],
      [206, 208, 1938, 711, 1877, 700, 1991, 582, 276, 232, 221, 1986, 1974, 1961, 0, 152, 1969, 1992, 285, 166, 162, 154, 1761, 58, 1765, 325, 190, 1614],
      [1986, 1938, 711, 206, 208, 0, 1877, 152, 700, 1991, 582, 800, 276, 754, 232, 221, 1993, 153, 155, 162, 58, 166, 188, 285, 1992],
      [711, 976, 1980, 472, 233, 587, 277],
      [1938, 711, 206, 1994, 211, 214, 231, 1986, 1974, 1961, 0, 1877, 152, 700, 482, 803, 1995, 153, 1988, 162, 325, 1862, 166, 587, 286, 294, 1990, 754, 188, 155, 58]
    ] (by decide +kernel)

private theorem block1997 {env : Nat → Bool}
    (prior : PrefixSat database env 1997) : PrefixSat database env 2005 :=
  Rup.checkBlock_sound prior
    [
      [0, 1877, 152, 700, 206, 1938, 711, 1961, 1974, 1986, 1994, 211, 214, 231, 1996, 582, 276, 285, 232, 166, 162, 153, 154, 1494, 1761, 325],
      [324, 818, 423, 808, 1649, 418, 392, 394, 1572, 1785, 389, 390, 386, 387, 118, 26, 1219, 402, 370, 96, 328, 326],
      [324, 327, 802, 473, 809, 1998, 482, 1790, 472, 803, 364, 587, 328, 330, 347, 277, 326, 321, 322, 1794, 1097, 190, 920, 338, 341, 344, 350, 46, 336],
      [192, 818, 1799, 482, 803, 203, 327, 1817, 330, 802, 759, 364, 1667, 321, 926, 473, 587, 193, 217, 809, 277, 195, 243, 397, 238, 198, 1059, 221, 189, 204, 103],
      [103, 116, 344, 338],
      [325, 818, 1877, 700, 1997, 1999, 1799, 482, 803, 328, 359, 188, 189, 117, 387, 1524, 830, 351, 2001, 204, 221, 208, 926, 746, 205, 329, 1243, 802, 364, 341, 343, 473, 339, 128, 1672, 401],
      [325, 472, 759, 783, 358, 329, 757, 926, 338, 221, 116, 204],
      [1877, 700, 1997, 1999, 2000, 325, 818, 1799, 482, 203, 84, 193, 1716, 2002, 198, 2003, 587, 277, 243, 220, 217, 204, 926, 116, 329, 338, 364, 763]
    ] (by decide +kernel)

private theorem block2005 {env : Nat → Bool}
    (prior : PrefixSat database env 2005) : PrefixSat database env 2013 :=
  Rup.checkBlock_sound prior
    [
      [325, 818, 1799, 482, 803, 328, 203, 117, 387, 1519, 1524, 587, 830, 286, 237, 220, 217, 204, 926, 832, 329],
      [818, 1877, 700, 1997, 1999, 1799, 812, 591, 482, 203, 0, 152, 2000, 325, 2004, 153, 162, 166, 798, 287, 576, 1711, 193, 195, 2005, 189, 198, 789, 243, 286, 217, 587, 926, 759, 329],
      [818, 1799, 482, 803, 328, 327, 330, 802, 759, 364, 321, 322, 926, 473, 587, 83, 217, 809, 154, 397, 1097, 852, 1059, 91, 286, 69, 387, 237, 191, 395, 197, 389, 189, 906],
      [0, 1997, 203, 1877, 700, 1999, 2006, 2007, 325, 84, 191, 194, 818, 1799, 188, 189, 2002, 6, 117, 232, 154, 387, 852, 1519, 286, 587],
      [818, 1799, 482, 803, 332, 321, 323, 329, 802, 364, 473, 763, 338, 339, 713, 110, 129, 429, 402, 418],
      [818, 1877, 700, 1997, 1999, 1799, 812, 591, 0, 2006, 203, 2007, 325, 2009, 83, 154, 852, 287, 84, 191, 2008, 197, 238, 2003, 587, 286, 237, 220, 217, 204, 208, 65, 205],
      [830, 818, 1799, 203, 117, 387, 1519, 587, 294, 231, 220, 217, 204, 926, 832, 329],
      [203, 1997, 1877, 700, 0, 818, 1999, 1799, 812, 482, 591, 2006, 2007, 325, 2009, 83, 154, 852, 2010, 798, 155, 576, 754, 1711, 295, 191, 194, 2011, 189, 197, 788, 237, 294, 217, 587, 926, 759, 329]
    ] (by decide +kernel)

private theorem block2013 {env : Nat → Bool}
    (prior : PrefixSat database env 2013) : PrefixSat database env 2021 :=
  Rup.checkBlock_sound prior
    [
      [423, 418, 808, 394, 386, 392, 389, 390, 387, 26, 402, 713, 338, 324, 327, 1579, 126, 193, 1219, 1643, 749, 198, 342, 344, 576, 189, 340, 96, 819, 127, 326, 376, 742],
      [192, 194, 153, 155, 162, 166, 285, 788, 231, 195, 217, 193, 208, 1505],
      [324, 789, 203, 2014, 1579, 2013, 193, 195, 749, 198, 237, 576, 189, 220, 217, 491, 204, 926, 804, 330, 331, 370, 326, 1482, 347, 2001],
      [188, 189, 6, 127, 154, 911, 896, 576, 798],
      [324, 330, 1579, 126, 191, 336, 1219, 2016, 197, 788, 275, 576, 819, 1133, 376, 96, 331, 326],
      [188, 189, 911, 127],
      [324, 1877, 800, 754, 1997, 700, 796, 569, 0, 152, 423, 808, 1035, 1649, 418, 392, 394, 492, 389, 390, 386, 387, 611, 424, 26, 135, 402, 321, 330, 2017, 153, 155, 162, 166, 798, 285, 576, 788, 2018, 196, 197, 231, 191, 217, 1505, 208],
      [324, 203, 188, 189, 1906, 6, 220, 217, 154, 204, 208, 926, 896, 205, 798, 65, 13, 576, 326, 1072, 1152]
    ] (by decide +kernel)

private theorem block2021 {env : Nat → Bool}
    (prior : PrefixSat database env 2021) : PrefixSat database env 2029 :=
  Rup.checkBlock_sound prior
    [
      [276, 203, 1579, 191, 2020, 197, 788, 237, 275, 220, 217, 576, 204, 208, 926, 491, 205, 804, 65, 331, 326],
      [2012, 582, 793, 228, 1877, 800, 754, 700, 276, 203, 1997, 0, 152, 324, 2015, 2019, 2021, 153, 155, 162, 83, 166, 171, 321, 798, 285, 144, 576, 788, 491, 804, 333, 323, 1414, 191, 194, 197, 231, 922, 217, 204, 208, 13, 205],
      [0, 1877, 152, 203, 2012, 582, 800, 754, 2014, 2022, 700, 276, 1997, 188, 189, 1667, 117, 193, 387, 195, 749, 394, 237, 576, 808, 220, 217, 491, 204, 208, 926, 804, 205, 330, 331, 1421, 1482, 45],
      [192, 789, 197, 198, 788, 237, 193, 285, 217, 166, 208, 162, 1505, 154],
      [2022, 1877, 2012, 582, 800, 754, 700, 276, 203, 1997, 0, 152, 2014, 2024, 188, 189, 2023, 1667, 117, 325, 193, 387, 195, 749, 394, 237, 576, 808, 220, 217, 491, 204, 208, 926, 116, 205, 329, 338, 13, 365, 763, 1719, 370, 323, 332],
      [387, 394, 808, 189, 188, 203, 1906, 6, 220, 217, 154, 204, 208, 926, 852, 205, 330, 798, 13, 803, 576, 1072, 483, 118, 809, 388, 397],
      [793, 228, 800, 203, 188, 189, 1667, 117, 191, 387, 194, 394, 808, 2026, 153, 155, 162, 852, 83, 171, 798, 285, 144, 576, 231, 922, 491, 217, 204, 804, 208, 333, 205, 323, 13],
      [423, 808, 1035, 676, 418, 392, 394, 713, 1394, 389, 390, 386, 387, 377, 126, 26, 135, 333, 336, 402, 321, 323, 129, 330, 340, 372, 345, 352]
    ] (by decide +kernel)

private theorem block2029 {env : Nat → Bool}
    (prior : PrefixSat database env 2029) : PrefixSat database env 2037 :=
  Rup.checkBlock_sound prior
    [
      [1877, 700, 796, 569, 821, 2028, 196, 276, 1997, 0, 231, 237, 275, 285, 199, 197, 576, 852, 191, 154, 1166, 1667, 83, 190, 1482],
      [1312, 1667, 1505, 154, 852, 798, 285, 576, 788, 491, 199, 1871, 190],
      [0, 1877, 152, 1997, 2012, 582, 800, 754, 2022, 2025, 2027, 203, 700, 796, 569, 821, 2028, 2029, 220, 217, 204, 208, 205, 13, 2030, 191, 197, 788, 275, 285, 576, 852, 491, 154, 804, 83, 333, 323],
      [2025, 2022, 1877, 2012, 582, 800, 754, 203, 1997, 0, 152, 2027, 196, 2031, 153, 155, 852, 285, 788, 231, 197, 217, 191, 208, 1505],
      [203, 220, 217, 204, 208, 65, 205],
      [84, 191, 2033, 237, 1906, 197],
      [0, 2025, 2022, 1997, 2012, 582, 1877, 700, 276, 2032, 325, 2034, 153, 852, 798, 576, 285, 800, 754, 155, 83, 203, 188, 189, 1667, 117, 191, 387, 194, 394, 231, 808, 220, 217, 491, 204, 208, 205, 13, 68, 323, 335, 332, 1133, 803, 370, 128, 483, 763, 401, 339, 1672],
      [203, 1997, 1877, 700, 0, 2012, 582, 800, 276, 754, 2022, 2025, 2032, 325, 2034, 153, 155, 852, 285, 788, 2035, 196, 197, 231, 191, 217, 1505, 208]
    ] (by decide +kernel)

private theorem block2037 {env : Nat → Bool}
    (prior : PrefixSat database env 2037) : PrefixSat database env 2045 :=
  Rup.checkBlock_sound prior
    [
      [203, 700, 1999, 582, 800, 276, 754, 237, 2014, 195, 1579, 193],
      [189, 812, 591, 278, 239, 203, 218, 222, 238, 204, 277, 975, 587, 1519],
      [759, 364, 587, 763, 277, 338, 238, 116, 221, 204],
      [195, 812, 591, 278, 203, 218, 2038, 244, 198],
      [203, 210, 217, 192, 194, 231, 275, 576, 818, 2000, 1799, 325, 482, 1711, 193, 195, 237, 2040, 211, 205, 1319, 759, 2039, 587, 153, 286, 162, 166],
      [203, 210, 217, 700, 2037, 2041, 582, 276, 237, 2024, 195, 188, 193, 1667],
      [1579, 1667, 153, 188, 162, 196, 166, 231, 285],
      [1999, 582, 276, 237, 2043, 191, 194, 197, 231, 1906, 285, 153, 166, 162]
    ] (by decide +kernel)

private theorem block2045 {env : Nat → Bool}
    (prior : PrefixSat database env 2045) : PrefixSat database env 2053 :=
  Rup.checkBlock_sound prior
    [
      [818, 1799, 482, 803, 328, 1312, 1384, 1276, 1176, 576, 802, 364, 1711, 473, 347, 721, 809, 342, 321, 322, 393, 73, 992, 1097, 340, 713, 110, 52, 429, 401, 391, 418, 415, 402, 406, 80, 403],
      [194, 818, 1799, 812, 591, 287, 233, 189, 482, 803, 328, 327, 330, 1985, 802, 364, 321, 322, 211, 1506, 205, 204, 917],
      [189, 188, 203, 210, 217, 2045, 191, 194, 818, 1799, 482, 359, 812, 591, 6, 154, 852, 287, 233, 2046, 325, 2009, 830, 351, 2001, 204, 222, 221, 211, 232, 205, 286, 1319, 587, 759],
      [812, 591, 287, 233, 189, 203, 218, 222, 232, 204, 286, 975, 587, 1519],
      [203, 210, 217, 2045, 191, 194, 818, 1799, 482, 189, 2047, 153, 852, 2046, 325, 2009, 830, 2048, 211, 205, 1319, 759, 832, 587, 204, 286, 221, 232],
      [818, 1799, 482, 803, 328, 203, 327, 1817, 330, 802, 759, 364, 321, 322, 473, 587, 347, 809, 277, 342, 1097, 238, 920, 218, 340, 211, 47, 205],
      [812, 591, 278, 239, 210, 203, 2039, 1319, 205, 211, 218, 222, 238, 204, 277, 116, 587, 338, 472, 763, 358],
      [203, 210, 217, 818, 1799, 812, 482, 591, 2045, 191, 2049, 197, 237, 2050, 325, 2051, 153, 852, 287, 286, 238, 587, 218, 759, 211, 1319, 205]
    ] (by decide +kernel)

private theorem blocks597 {env : Nat → Bool}
    (prior : PrefixSat database env 597) : PrefixSat database env 853 :=
  block845 (block837 (block829 (block821 (block813 (block805 (block797 (block789 (block781 (block773 (block765 (block757 (block749 (block741 (block733 (block725 (block717 (block709 (block701 (block693 (block685 (block677 (block669 (block661 (block653 (block645 (block637 (block629 (block621 (block613 (block605 (block597 (prior))))))))))))))))))))))))))))))))

private theorem blocks853 {env : Nat → Bool}
    (prior : PrefixSat database env 853) : PrefixSat database env 1109 :=
  block1101 (block1093 (block1085 (block1077 (block1069 (block1061 (block1053 (block1045 (block1037 (block1029 (block1021 (block1013 (block1005 (block997 (block989 (block981 (block973 (block965 (block957 (block949 (block941 (block933 (block925 (block917 (block909 (block901 (block893 (block885 (block877 (block869 (block861 (block853 (prior))))))))))))))))))))))))))))))))

private theorem blocks1109 {env : Nat → Bool}
    (prior : PrefixSat database env 1109) : PrefixSat database env 1365 :=
  block1357 (block1349 (block1341 (block1333 (block1325 (block1317 (block1309 (block1301 (block1293 (block1285 (block1277 (block1269 (block1261 (block1253 (block1245 (block1237 (block1229 (block1221 (block1213 (block1205 (block1197 (block1189 (block1181 (block1173 (block1165 (block1157 (block1149 (block1141 (block1133 (block1125 (block1117 (block1109 (prior))))))))))))))))))))))))))))))))

private theorem blocks1365 {env : Nat → Bool}
    (prior : PrefixSat database env 1365) : PrefixSat database env 1621 :=
  block1613 (block1605 (block1597 (block1589 (block1581 (block1573 (block1565 (block1557 (block1549 (block1541 (block1533 (block1525 (block1517 (block1509 (block1501 (block1493 (block1485 (block1477 (block1469 (block1461 (block1453 (block1445 (block1437 (block1429 (block1421 (block1413 (block1405 (block1397 (block1389 (block1381 (block1373 (block1365 (prior))))))))))))))))))))))))))))))))

private theorem blocks1621 {env : Nat → Bool}
    (prior : PrefixSat database env 1621) : PrefixSat database env 1877 :=
  block1869 (block1861 (block1853 (block1845 (block1837 (block1829 (block1821 (block1813 (block1805 (block1797 (block1789 (block1781 (block1773 (block1765 (block1757 (block1749 (block1741 (block1733 (block1725 (block1717 (block1709 (block1701 (block1693 (block1685 (block1677 (block1669 (block1661 (block1653 (block1645 (block1637 (block1629 (block1621 (prior))))))))))))))))))))))))))))))))

private theorem blocks1877 {env : Nat → Bool}
    (prior : PrefixSat database env 1877) : PrefixSat database env 2053 :=
  block2045 (block2037 (block2029 (block2021 (block2013 (block2005 (block1997 (block1989 (block1981 (block1973 (block1965 (block1957 (block1949 (block1941 (block1933 (block1925 (block1917 (block1909 (block1901 (block1893 (block1885 (block1877 (prior))))))))))))))))))))))

theorem firstPart {env : Nat → Bool}
    (pref : PrefixSat database env 597) : PrefixSat database env 2053 := by
  have pref1 := blocks597 pref
  have pref2 := blocks853 pref1
  have pref3 := blocks1109 pref2
  have pref4 := blocks1365 pref3
  have pref5 := blocks1621 pref4
  have pref6 := blocks1877 pref5
  exact pref6

end Erdos142Kernel.Wave3R35Certificate

#print axioms Erdos142Kernel.Wave3R35Certificate.firstPart

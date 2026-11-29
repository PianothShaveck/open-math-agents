module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.R53Certificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  bif i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  bif i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  bif i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  bif i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 5 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  bif i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  bif i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  bif i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  bif i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  bif i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  bif i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  bif i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  bif i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 15 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 10 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  bif i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  bif i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  bif i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  bif i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  bif i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  bif i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  bif i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  bif i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 25 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  bif i == 31 then [(31, false), (32, false), (33, false), (34, false), (35, false)] else
  bif i == 32 then [(32, false), (33, false), (34, false), (35, false), (36, false)] else
  bif i == 33 then [(33, false), (34, false), (35, false), (36, false), (37, false)] else
  bif i == 34 then [(34, false), (35, false), (36, false), (37, false), (38, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 35 then [(35, false), (36, false), (37, false), (38, false), (39, false)] else
  bif i == 36 then [(36, false), (37, false), (38, false), (39, false), (40, false)] else
  bif i == 37 then [(37, false), (38, false), (39, false), (40, false), (41, false)] else
  bif i == 38 then [(38, false), (39, false), (40, false), (41, false), (42, false)] else
  bif i == 39 then [(39, false), (40, false), (41, false), (42, false), (43, false)] else
  bif i == 40 then [(40, false), (41, false), (42, false), (43, false), (44, false)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 35 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 30 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 20 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 41 then [(41, false), (42, false), (43, false), (44, false), (45, false)] else
  bif i == 42 then [(42, false), (43, false), (44, false), (45, false), (46, false)] else
  bif i == 43 then [(43, false), (44, false), (45, false), (46, false), (47, false)] else
  bif i == 44 then [(44, false), (45, false), (46, false), (47, false), (48, false)] else
  bif i == 45 then [(45, false), (46, false), (47, false), (48, false), (49, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 46 then [(46, false), (47, false), (48, false), (49, false), (50, false)] else
  bif i == 47 then [(47, false), (48, false), (49, false), (50, false), (51, false)] else
  bif i == 48 then [(48, false), (49, false), (50, false), (51, false), (52, false)] else
  bif i == 49 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  bif i == 50 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 46 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 51 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  bif i == 52 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  bif i == 53 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  bif i == 54 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  bif i == 55 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 56 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  bif i == 57 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  bif i == 58 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  bif i == 59 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  bif i == 60 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  bif i == 61 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 51 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 62 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  bif i == 63 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  bif i == 64 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  bif i == 65 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  bif i == 66 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 67 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  bif i == 68 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  bif i == 69 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  bif i == 70 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  bif i == 71 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 67 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 72 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  bif i == 73 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  bif i == 74 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  bif i == 75 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  bif i == 76 then [(27, false), (29, false), (31, false), (33, false), (35, false)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 77 then [(28, false), (30, false), (32, false), (34, false), (36, false)] else
  bif i == 78 then [(29, false), (31, false), (33, false), (35, false), (37, false)] else
  bif i == 79 then [(30, false), (32, false), (34, false), (36, false), (38, false)] else
  bif i == 80 then [(31, false), (33, false), (35, false), (37, false), (39, false)] else
  bif i == 81 then [(32, false), (34, false), (36, false), (38, false), (40, false)] else
  bif i == 82 then [(33, false), (35, false), (37, false), (39, false), (41, false)] else
  []

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  bif i.blt 77 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  bif i.blt 62 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  bif i.blt 41 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  bif i == 83 then [(34, false), (36, false), (38, false), (40, false), (42, false)] else
  bif i == 84 then [(35, false), (37, false), (39, false), (41, false), (43, false)] else
  bif i == 85 then [(36, false), (38, false), (40, false), (42, false), (44, false)] else
  bif i == 86 then [(37, false), (39, false), (41, false), (43, false), (45, false)] else
  bif i == 87 then [(38, false), (40, false), (42, false), (44, false), (46, false)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 88 then [(39, false), (41, false), (43, false), (45, false), (47, false)] else
  bif i == 89 then [(40, false), (42, false), (44, false), (46, false), (48, false)] else
  bif i == 90 then [(41, false), (43, false), (45, false), (47, false), (49, false)] else
  bif i == 91 then [(42, false), (44, false), (46, false), (48, false), (50, false)] else
  bif i == 92 then [(43, false), (45, false), (47, false), (49, false), (51, false)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 93 then [(44, false), (46, false), (48, false), (50, false), (52, false)] else
  bif i == 94 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  bif i == 95 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  bif i == 96 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  bif i == 97 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 98 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  bif i == 99 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  bif i == 100 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  bif i == 101 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  bif i == 102 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 98 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 93 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 103 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  bif i == 104 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  bif i == 105 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  bif i == 106 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  bif i == 107 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 108 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  bif i == 109 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  bif i == 110 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  bif i == 111 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  bif i == 112 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 108 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 113 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  bif i == 114 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  bif i == 115 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  bif i == 116 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  bif i == 117 then [(23, false), (26, false), (29, false), (32, false), (35, false)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 118 then [(24, false), (27, false), (30, false), (33, false), (36, false)] else
  bif i == 119 then [(25, false), (28, false), (31, false), (34, false), (37, false)] else
  bif i == 120 then [(26, false), (29, false), (32, false), (35, false), (38, false)] else
  bif i == 121 then [(27, false), (30, false), (33, false), (36, false), (39, false)] else
  bif i == 122 then [(28, false), (31, false), (34, false), (37, false), (40, false)] else
  bif i == 123 then [(29, false), (32, false), (35, false), (38, false), (41, false)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 118 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 113 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 103 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 124 then [(30, false), (33, false), (36, false), (39, false), (42, false)] else
  bif i == 125 then [(31, false), (34, false), (37, false), (40, false), (43, false)] else
  bif i == 126 then [(32, false), (35, false), (38, false), (41, false), (44, false)] else
  bif i == 127 then [(33, false), (36, false), (39, false), (42, false), (45, false)] else
  bif i == 128 then [(34, false), (37, false), (40, false), (43, false), (46, false)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 129 then [(35, false), (38, false), (41, false), (44, false), (47, false)] else
  bif i == 130 then [(36, false), (39, false), (42, false), (45, false), (48, false)] else
  bif i == 131 then [(37, false), (40, false), (43, false), (46, false), (49, false)] else
  bif i == 132 then [(38, false), (41, false), (44, false), (47, false), (50, false)] else
  bif i == 133 then [(39, false), (42, false), (45, false), (48, false), (51, false)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 129 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 134 then [(40, false), (43, false), (46, false), (49, false), (52, false)] else
  bif i == 135 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  bif i == 136 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  bif i == 137 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  bif i == 138 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 139 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  bif i == 140 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  bif i == 141 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  bif i == 142 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  bif i == 143 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  bif i == 144 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 139 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 134 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 145 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  bif i == 146 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  bif i == 147 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  bif i == 148 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  bif i == 149 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 150 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  bif i == 151 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  bif i == 152 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  bif i == 153 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  bif i == 154 then [(19, false), (23, false), (27, false), (31, false), (35, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 150 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 155 then [(20, false), (24, false), (28, false), (32, false), (36, false)] else
  bif i == 156 then [(21, false), (25, false), (29, false), (33, false), (37, false)] else
  bif i == 157 then [(22, false), (26, false), (30, false), (34, false), (38, false)] else
  bif i == 158 then [(23, false), (27, false), (31, false), (35, false), (39, false)] else
  bif i == 159 then [(24, false), (28, false), (32, false), (36, false), (40, false)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 160 then [(25, false), (29, false), (33, false), (37, false), (41, false)] else
  bif i == 161 then [(26, false), (30, false), (34, false), (38, false), (42, false)] else
  bif i == 162 then [(27, false), (31, false), (35, false), (39, false), (43, false)] else
  bif i == 163 then [(28, false), (32, false), (36, false), (40, false), (44, false)] else
  bif i == 164 then [(29, false), (33, false), (37, false), (41, false), (45, false)] else
  bif i == 165 then [(30, false), (34, false), (38, false), (42, false), (46, false)] else
  []

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  bif i.blt 155 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  bif i.blt 145 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  bif i.blt 124 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i.blt 83 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  bif i == 166 then [(31, false), (35, false), (39, false), (43, false), (47, false)] else
  bif i == 167 then [(32, false), (36, false), (40, false), (44, false), (48, false)] else
  bif i == 168 then [(33, false), (37, false), (41, false), (45, false), (49, false)] else
  bif i == 169 then [(34, false), (38, false), (42, false), (46, false), (50, false)] else
  bif i == 170 then [(35, false), (39, false), (43, false), (47, false), (51, false)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 171 then [(36, false), (40, false), (44, false), (48, false), (52, false)] else
  bif i == 172 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  bif i == 173 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  bif i == 174 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  bif i == 175 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 171 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 176 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  bif i == 177 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  bif i == 178 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  bif i == 179 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  bif i == 180 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 181 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  bif i == 182 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  bif i == 183 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  bif i == 184 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  bif i == 185 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 181 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 186 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  bif i == 187 then [(15, false), (20, false), (25, false), (30, false), (35, false)] else
  bif i == 188 then [(16, false), (21, false), (26, false), (31, false), (36, false)] else
  bif i == 189 then [(17, false), (22, false), (27, false), (32, false), (37, false)] else
  bif i == 190 then [(18, false), (23, false), (28, false), (33, false), (38, false)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 191 then [(19, false), (24, false), (29, false), (34, false), (39, false)] else
  bif i == 192 then [(20, false), (25, false), (30, false), (35, false), (40, false)] else
  bif i == 193 then [(21, false), (26, false), (31, false), (36, false), (41, false)] else
  bif i == 194 then [(22, false), (27, false), (32, false), (37, false), (42, false)] else
  bif i == 195 then [(23, false), (28, false), (33, false), (38, false), (43, false)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 191 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 196 then [(24, false), (29, false), (34, false), (39, false), (44, false)] else
  bif i == 197 then [(25, false), (30, false), (35, false), (40, false), (45, false)] else
  bif i == 198 then [(26, false), (31, false), (36, false), (41, false), (46, false)] else
  bif i == 199 then [(27, false), (32, false), (37, false), (42, false), (47, false)] else
  bif i == 200 then [(28, false), (33, false), (38, false), (43, false), (48, false)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 201 then [(29, false), (34, false), (39, false), (44, false), (49, false)] else
  bif i == 202 then [(30, false), (35, false), (40, false), (45, false), (50, false)] else
  bif i == 203 then [(31, false), (36, false), (41, false), (46, false), (51, false)] else
  bif i == 204 then [(32, false), (37, false), (42, false), (47, false), (52, false)] else
  bif i == 205 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  bif i == 206 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 201 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 196 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 186 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 207 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  bif i == 208 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  bif i == 209 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  bif i == 210 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  bif i == 211 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 212 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  bif i == 213 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  bif i == 214 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  bif i == 215 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  bif i == 216 then [(11, false), (17, false), (23, false), (29, false), (35, false)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 212 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 217 then [(12, false), (18, false), (24, false), (30, false), (36, false)] else
  bif i == 218 then [(13, false), (19, false), (25, false), (31, false), (37, false)] else
  bif i == 219 then [(14, false), (20, false), (26, false), (32, false), (38, false)] else
  bif i == 220 then [(15, false), (21, false), (27, false), (33, false), (39, false)] else
  bif i == 221 then [(16, false), (22, false), (28, false), (34, false), (40, false)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 222 then [(17, false), (23, false), (29, false), (35, false), (41, false)] else
  bif i == 223 then [(18, false), (24, false), (30, false), (36, false), (42, false)] else
  bif i == 224 then [(19, false), (25, false), (31, false), (37, false), (43, false)] else
  bif i == 225 then [(20, false), (26, false), (32, false), (38, false), (44, false)] else
  bif i == 226 then [(21, false), (27, false), (33, false), (39, false), (45, false)] else
  bif i == 227 then [(22, false), (28, false), (34, false), (40, false), (46, false)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 222 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 217 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 228 then [(23, false), (29, false), (35, false), (41, false), (47, false)] else
  bif i == 229 then [(24, false), (30, false), (36, false), (42, false), (48, false)] else
  bif i == 230 then [(25, false), (31, false), (37, false), (43, false), (49, false)] else
  bif i == 231 then [(26, false), (32, false), (38, false), (44, false), (50, false)] else
  bif i == 232 then [(27, false), (33, false), (39, false), (45, false), (51, false)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 233 then [(28, false), (34, false), (40, false), (46, false), (52, false)] else
  bif i == 234 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  bif i == 235 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  bif i == 236 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  bif i == 237 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 233 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 238 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  bif i == 239 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  bif i == 240 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  bif i == 241 then [(7, false), (14, false), (21, false), (28, false), (35, false)] else
  bif i == 242 then [(8, false), (15, false), (22, false), (29, false), (36, false)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 243 then [(9, false), (16, false), (23, false), (30, false), (37, false)] else
  bif i == 244 then [(10, false), (17, false), (24, false), (31, false), (38, false)] else
  bif i == 245 then [(11, false), (18, false), (25, false), (32, false), (39, false)] else
  bif i == 246 then [(12, false), (19, false), (26, false), (33, false), (40, false)] else
  bif i == 247 then [(13, false), (20, false), (27, false), (34, false), (41, false)] else
  bif i == 248 then [(14, false), (21, false), (28, false), (35, false), (42, false)] else
  []

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  bif i.blt 243 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  bif i.blt 238 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  bif i.blt 228 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  bif i.blt 207 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  bif i == 249 then [(15, false), (22, false), (29, false), (36, false), (43, false)] else
  bif i == 250 then [(16, false), (23, false), (30, false), (37, false), (44, false)] else
  bif i == 251 then [(17, false), (24, false), (31, false), (38, false), (45, false)] else
  bif i == 252 then [(18, false), (25, false), (32, false), (39, false), (46, false)] else
  bif i == 253 then [(19, false), (26, false), (33, false), (40, false), (47, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 254 then [(20, false), (27, false), (34, false), (41, false), (48, false)] else
  bif i == 255 then [(21, false), (28, false), (35, false), (42, false), (49, false)] else
  bif i == 256 then [(22, false), (29, false), (36, false), (43, false), (50, false)] else
  bif i == 257 then [(23, false), (30, false), (37, false), (44, false), (51, false)] else
  bif i == 258 then [(24, false), (31, false), (38, false), (45, false), (52, false)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 254 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 259 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  bif i == 260 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  bif i == 261 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  bif i == 262 then [(3, false), (11, false), (19, false), (27, false), (35, false)] else
  bif i == 263 then [(4, false), (12, false), (20, false), (28, false), (36, false)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 264 then [(5, false), (13, false), (21, false), (29, false), (37, false)] else
  bif i == 265 then [(6, false), (14, false), (22, false), (30, false), (38, false)] else
  bif i == 266 then [(7, false), (15, false), (23, false), (31, false), (39, false)] else
  bif i == 267 then [(8, false), (16, false), (24, false), (32, false), (40, false)] else
  bif i == 268 then [(9, false), (17, false), (25, false), (33, false), (41, false)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 259 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 269 then [(10, false), (18, false), (26, false), (34, false), (42, false)] else
  bif i == 270 then [(11, false), (19, false), (27, false), (35, false), (43, false)] else
  bif i == 271 then [(12, false), (20, false), (28, false), (36, false), (44, false)] else
  bif i == 272 then [(13, false), (21, false), (29, false), (37, false), (45, false)] else
  bif i == 273 then [(14, false), (22, false), (30, false), (38, false), (46, false)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 274 then [(15, false), (23, false), (31, false), (39, false), (47, false)] else
  bif i == 275 then [(16, false), (24, false), (32, false), (40, false), (48, false)] else
  bif i == 276 then [(17, false), (25, false), (33, false), (41, false), (49, false)] else
  bif i == 277 then [(18, false), (26, false), (34, false), (42, false), (50, false)] else
  bif i == 278 then [(19, false), (27, false), (35, false), (43, false), (51, false)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 274 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 279 then [(20, false), (28, false), (36, false), (44, false), (52, false)] else
  bif i == 280 then [(0, false), (9, false), (18, false), (27, false), (36, false)] else
  bif i == 281 then [(1, false), (10, false), (19, false), (28, false), (37, false)] else
  bif i == 282 then [(2, false), (11, false), (20, false), (29, false), (38, false)] else
  bif i == 283 then [(3, false), (12, false), (21, false), (30, false), (39, false)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 284 then [(4, false), (13, false), (22, false), (31, false), (40, false)] else
  bif i == 285 then [(5, false), (14, false), (23, false), (32, false), (41, false)] else
  bif i == 286 then [(6, false), (15, false), (24, false), (33, false), (42, false)] else
  bif i == 287 then [(7, false), (16, false), (25, false), (34, false), (43, false)] else
  bif i == 288 then [(8, false), (17, false), (26, false), (35, false), (44, false)] else
  bif i == 289 then [(9, false), (18, false), (27, false), (36, false), (45, false)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 284 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 279 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 269 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 290 then [(10, false), (19, false), (28, false), (37, false), (46, false)] else
  bif i == 291 then [(11, false), (20, false), (29, false), (38, false), (47, false)] else
  bif i == 292 then [(12, false), (21, false), (30, false), (39, false), (48, false)] else
  bif i == 293 then [(13, false), (22, false), (31, false), (40, false), (49, false)] else
  bif i == 294 then [(14, false), (23, false), (32, false), (41, false), (50, false)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 295 then [(15, false), (24, false), (33, false), (42, false), (51, false)] else
  bif i == 296 then [(16, false), (25, false), (34, false), (43, false), (52, false)] else
  bif i == 297 then [(0, false), (10, false), (20, false), (30, false), (40, false)] else
  bif i == 298 then [(1, false), (11, false), (21, false), (31, false), (41, false)] else
  bif i == 299 then [(2, false), (12, false), (22, false), (32, false), (42, false)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 295 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 300 then [(3, false), (13, false), (23, false), (33, false), (43, false)] else
  bif i == 301 then [(4, false), (14, false), (24, false), (34, false), (44, false)] else
  bif i == 302 then [(5, false), (15, false), (25, false), (35, false), (45, false)] else
  bif i == 303 then [(6, false), (16, false), (26, false), (36, false), (46, false)] else
  bif i == 304 then [(7, false), (17, false), (27, false), (37, false), (47, false)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 305 then [(8, false), (18, false), (28, false), (38, false), (48, false)] else
  bif i == 306 then [(9, false), (19, false), (29, false), (39, false), (49, false)] else
  bif i == 307 then [(10, false), (20, false), (30, false), (40, false), (50, false)] else
  bif i == 308 then [(11, false), (21, false), (31, false), (41, false), (51, false)] else
  bif i == 309 then [(12, false), (22, false), (32, false), (42, false), (52, false)] else
  bif i == 310 then [(0, false), (11, false), (22, false), (33, false), (44, false)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 305 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 300 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 311 then [(1, false), (12, false), (23, false), (34, false), (45, false)] else
  bif i == 312 then [(2, false), (13, false), (24, false), (35, false), (46, false)] else
  bif i == 313 then [(3, false), (14, false), (25, false), (36, false), (47, false)] else
  bif i == 314 then [(4, false), (15, false), (26, false), (37, false), (48, false)] else
  bif i == 315 then [(5, false), (16, false), (27, false), (38, false), (49, false)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 316 then [(6, false), (17, false), (28, false), (39, false), (50, false)] else
  bif i == 317 then [(7, false), (18, false), (29, false), (40, false), (51, false)] else
  bif i == 318 then [(8, false), (19, false), (30, false), (41, false), (52, false)] else
  bif i == 319 then [(0, false), (12, false), (24, false), (36, false), (48, false)] else
  bif i == 320 then [(1, false), (13, false), (25, false), (37, false), (49, false)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 316 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 321 then [(2, false), (14, false), (26, false), (38, false), (50, false)] else
  bif i == 322 then [(3, false), (15, false), (27, false), (39, false), (51, false)] else
  bif i == 323 then [(4, false), (16, false), (28, false), (40, false), (52, false)] else
  bif i == 324 then [(0, false), (13, false), (26, false), (39, false), (52, false)] else
  bif i == 325 then [(2, true), (53, true)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 326 then [(1, true), (53, true)] else
  bif i == 327 then [(1, true), (2, true), (54, true)] else
  bif i == 328 then [(53, false), (55, true)] else
  bif i == 329 then [(54, false), (56, true)] else
  bif i == 330 then [(0, true), (55, true)] else
  bif i == 331 then [(0, true), (53, false), (56, true)] else
  []

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  bif i.blt 326 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  bif i.blt 321 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  bif i.blt 311 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  bif i.blt 290 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i.blt 249 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 166 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  bif i == 332 then [(0, true), (54, false), (57, true)] else
  bif i == 333 then [(5, true), (58, true)] else
  bif i == 334 then [(4, true), (58, true)] else
  bif i == 335 then [(4, true), (5, true), (59, true)] else
  bif i == 336 then [(58, false), (60, true)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 337 then [(59, false), (61, true)] else
  bif i == 338 then [(3, true), (60, true)] else
  bif i == 339 then [(3, true), (58, false), (61, true)] else
  bif i == 340 then [(3, true), (59, false), (62, true)] else
  bif i == 341 then [(60, false), (63, true)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 337 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 342 then [(61, false), (64, true)] else
  bif i == 343 then [(62, false), (65, true)] else
  bif i == 344 then [(55, false), (63, true)] else
  bif i == 345 then [(55, false), (60, false), (64, true)] else
  bif i == 346 then [(55, false), (61, false), (65, true)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 347 then [(55, false), (62, false), (66, true)] else
  bif i == 348 then [(56, false), (64, true)] else
  bif i == 349 then [(56, false), (60, false), (65, true)] else
  bif i == 350 then [(56, false), (61, false), (66, true)] else
  bif i == 351 then [(56, false), (62, false), (67, true)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 347 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 342 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 352 then [(57, false), (65, true)] else
  bif i == 353 then [(57, false), (60, false), (66, true)] else
  bif i == 354 then [(57, false), (61, false), (67, true)] else
  bif i == 355 then [(57, false), (62, false), (68, true)] else
  bif i == 356 then [(8, true), (69, true)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 357 then [(7, true), (69, true)] else
  bif i == 358 then [(7, true), (8, true), (70, true)] else
  bif i == 359 then [(69, false), (71, true)] else
  bif i == 360 then [(70, false), (72, true)] else
  bif i == 361 then [(6, true), (71, true)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 357 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 362 then [(6, true), (69, false), (72, true)] else
  bif i == 363 then [(6, true), (70, false), (73, true)] else
  bif i == 364 then [(10, true), (74, true)] else
  bif i == 365 then [(9, true), (74, true)] else
  bif i == 366 then [(9, true), (10, true), (75, true)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 367 then [(12, true), (76, true)] else
  bif i == 368 then [(11, true), (76, true)] else
  bif i == 369 then [(11, true), (12, true), (77, true)] else
  bif i == 370 then [(76, false), (78, true)] else
  bif i == 371 then [(77, false), (79, true)] else
  bif i == 372 then [(74, false), (78, true)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 367 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 362 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 352 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 373 then [(74, false), (76, false), (79, true)] else
  bif i == 374 then [(74, false), (77, false), (80, true)] else
  bif i == 375 then [(75, false), (79, true)] else
  bif i == 376 then [(75, false), (76, false), (80, true)] else
  bif i == 377 then [(75, false), (77, false), (81, true)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 378 then [(78, false), (82, true)] else
  bif i == 379 then [(79, false), (83, true)] else
  bif i == 380 then [(80, false), (84, true)] else
  bif i == 381 then [(81, false), (85, true)] else
  bif i == 382 then [(71, false), (82, true)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 378 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 383 then [(71, false), (78, false), (83, true)] else
  bif i == 384 then [(71, false), (79, false), (84, true)] else
  bif i == 385 then [(71, false), (80, false), (85, true)] else
  bif i == 386 then [(71, false), (81, false), (86, true)] else
  bif i == 387 then [(72, false), (83, true)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 388 then [(72, false), (78, false), (84, true)] else
  bif i == 389 then [(72, false), (79, false), (85, true)] else
  bif i == 390 then [(72, false), (80, false), (86, true)] else
  bif i == 391 then [(72, false), (81, false), (87, true)] else
  bif i == 392 then [(73, false), (84, true)] else
  bif i == 393 then [(73, false), (78, false), (85, true)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 388 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 383 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 394 then [(73, false), (79, false), (86, true)] else
  bif i == 395 then [(73, false), (80, false), (87, true)] else
  bif i == 396 then [(73, false), (81, false), (88, true)] else
  bif i == 397 then [(82, false), (89, true)] else
  bif i == 398 then [(83, false), (90, true)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 399 then [(84, false), (91, true)] else
  bif i == 400 then [(85, false), (92, true)] else
  bif i == 401 then [(86, false), (93, true)] else
  bif i == 402 then [(87, false), (94, true)] else
  bif i == 403 then [(88, false), (95, true)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 399 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 404 then [(63, false), (89, true)] else
  bif i == 405 then [(63, false), (82, false), (90, true)] else
  bif i == 406 then [(63, false), (83, false), (91, true)] else
  bif i == 407 then [(63, false), (84, false), (92, true)] else
  bif i == 408 then [(63, false), (85, false), (93, true)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 409 then [(63, false), (86, false), (94, true)] else
  bif i == 410 then [(63, false), (87, false), (95, true)] else
  bif i == 411 then [(63, false), (88, false), (96, true)] else
  bif i == 412 then [(64, false), (90, true)] else
  bif i == 413 then [(64, false), (82, false), (91, true)] else
  bif i == 414 then [(64, false), (83, false), (92, true)] else
  []

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  bif i.blt 409 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  bif i.blt 404 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  bif i.blt 394 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  bif i.blt 373 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  bif i == 415 then [(64, false), (84, false), (93, true)] else
  bif i == 416 then [(64, false), (85, false), (94, true)] else
  bif i == 417 then [(64, false), (86, false), (95, true)] else
  bif i == 418 then [(64, false), (87, false), (96, true)] else
  bif i == 419 then [(64, false), (88, false), (97, true)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 420 then [(65, false), (91, true)] else
  bif i == 421 then [(65, false), (82, false), (92, true)] else
  bif i == 422 then [(65, false), (83, false), (93, true)] else
  bif i == 423 then [(65, false), (84, false), (94, true)] else
  bif i == 424 then [(65, false), (85, false), (95, true)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 420 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 425 then [(65, false), (86, false), (96, true)] else
  bif i == 426 then [(65, false), (87, false), (97, true)] else
  bif i == 427 then [(65, false), (88, false), (98, true)] else
  bif i == 428 then [(66, false), (92, true)] else
  bif i == 429 then [(66, false), (82, false), (93, true)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 430 then [(66, false), (83, false), (94, true)] else
  bif i == 431 then [(66, false), (84, false), (95, true)] else
  bif i == 432 then [(66, false), (85, false), (96, true)] else
  bif i == 433 then [(66, false), (86, false), (97, true)] else
  bif i == 434 then [(66, false), (87, false), (98, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 430 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 425 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 435 then [(66, false), (88, false), (99, true)] else
  bif i == 436 then [(67, false), (93, true)] else
  bif i == 437 then [(67, false), (82, false), (94, true)] else
  bif i == 438 then [(67, false), (83, false), (95, true)] else
  bif i == 439 then [(67, false), (84, false), (96, true)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 440 then [(67, false), (85, false), (97, true)] else
  bif i == 441 then [(67, false), (86, false), (98, true)] else
  bif i == 442 then [(67, false), (87, false), (99, true)] else
  bif i == 443 then [(67, false), (88, false), (100, true)] else
  bif i == 444 then [(68, false), (94, true)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 440 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 445 then [(68, false), (82, false), (95, true)] else
  bif i == 446 then [(68, false), (83, false), (96, true)] else
  bif i == 447 then [(68, false), (84, false), (97, true)] else
  bif i == 448 then [(68, false), (85, false), (98, true)] else
  bif i == 449 then [(68, false), (86, false), (99, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 450 then [(68, false), (87, false), (100, true)] else
  bif i == 451 then [(68, false), (88, false), (101, true)] else
  bif i == 452 then [(15, true), (102, true)] else
  bif i == 453 then [(14, true), (102, true)] else
  bif i == 454 then [(14, true), (15, true), (103, true)] else
  bif i == 455 then [(102, false), (104, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 450 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 445 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 435 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 456 then [(103, false), (105, true)] else
  bif i == 457 then [(13, true), (104, true)] else
  bif i == 458 then [(13, true), (102, false), (105, true)] else
  bif i == 459 then [(13, true), (103, false), (106, true)] else
  bif i == 460 then [(18, true), (107, true)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 461 then [(17, true), (107, true)] else
  bif i == 462 then [(17, true), (18, true), (108, true)] else
  bif i == 463 then [(107, false), (109, true)] else
  bif i == 464 then [(108, false), (110, true)] else
  bif i == 465 then [(16, true), (109, true)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 461 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 466 then [(16, true), (107, false), (110, true)] else
  bif i == 467 then [(16, true), (108, false), (111, true)] else
  bif i == 468 then [(109, false), (112, true)] else
  bif i == 469 then [(110, false), (113, true)] else
  bif i == 470 then [(111, false), (114, true)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 471 then [(104, false), (112, true)] else
  bif i == 472 then [(104, false), (109, false), (113, true)] else
  bif i == 473 then [(104, false), (110, false), (114, true)] else
  bif i == 474 then [(104, false), (111, false), (115, true)] else
  bif i == 475 then [(105, false), (113, true)] else
  bif i == 476 then [(105, false), (109, false), (114, true)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 471 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 466 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 477 then [(105, false), (110, false), (115, true)] else
  bif i == 478 then [(105, false), (111, false), (116, true)] else
  bif i == 479 then [(106, false), (114, true)] else
  bif i == 480 then [(106, false), (109, false), (115, true)] else
  bif i == 481 then [(106, false), (110, false), (116, true)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 482 then [(106, false), (111, false), (117, true)] else
  bif i == 483 then [(21, true), (118, true)] else
  bif i == 484 then [(20, true), (118, true)] else
  bif i == 485 then [(20, true), (21, true), (119, true)] else
  bif i == 486 then [(118, false), (120, true)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 482 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 487 then [(119, false), (121, true)] else
  bif i == 488 then [(19, true), (120, true)] else
  bif i == 489 then [(19, true), (118, false), (121, true)] else
  bif i == 490 then [(19, true), (119, false), (122, true)] else
  bif i == 491 then [(23, true), (123, true)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 492 then [(22, true), (123, true)] else
  bif i == 493 then [(22, true), (23, true), (124, true)] else
  bif i == 494 then [(25, true), (125, true)] else
  bif i == 495 then [(24, true), (125, true)] else
  bif i == 496 then [(24, true), (25, true), (126, true)] else
  bif i == 497 then [(125, false), (127, true)] else
  []

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  bif i.blt 492 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  bif i.blt 487 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  bif i.blt 477 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  bif i.blt 456 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i.blt 415 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  bif i == 498 then [(126, false), (128, true)] else
  bif i == 499 then [(123, false), (127, true)] else
  bif i == 500 then [(123, false), (125, false), (128, true)] else
  bif i == 501 then [(123, false), (126, false), (129, true)] else
  bif i == 502 then [(124, false), (128, true)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 503 then [(124, false), (125, false), (129, true)] else
  bif i == 504 then [(124, false), (126, false), (130, true)] else
  bif i == 505 then [(127, false), (131, true)] else
  bif i == 506 then [(128, false), (132, true)] else
  bif i == 507 then [(129, false), (133, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 503 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 508 then [(130, false), (134, true)] else
  bif i == 509 then [(120, false), (131, true)] else
  bif i == 510 then [(120, false), (127, false), (132, true)] else
  bif i == 511 then [(120, false), (128, false), (133, true)] else
  bif i == 512 then [(120, false), (129, false), (134, true)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 513 then [(120, false), (130, false), (135, true)] else
  bif i == 514 then [(121, false), (132, true)] else
  bif i == 515 then [(121, false), (127, false), (133, true)] else
  bif i == 516 then [(121, false), (128, false), (134, true)] else
  bif i == 517 then [(121, false), (129, false), (135, true)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 513 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 508 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 518 then [(121, false), (130, false), (136, true)] else
  bif i == 519 then [(122, false), (133, true)] else
  bif i == 520 then [(122, false), (127, false), (134, true)] else
  bif i == 521 then [(122, false), (128, false), (135, true)] else
  bif i == 522 then [(122, false), (129, false), (136, true)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 523 then [(122, false), (130, false), (137, true)] else
  bif i == 524 then [(131, false), (138, true)] else
  bif i == 525 then [(132, false), (139, true)] else
  bif i == 526 then [(133, false), (140, true)] else
  bif i == 527 then [(134, false), (141, true)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 523 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 528 then [(135, false), (142, true)] else
  bif i == 529 then [(136, false), (143, true)] else
  bif i == 530 then [(137, false), (144, true)] else
  bif i == 531 then [(112, false), (138, true)] else
  bif i == 532 then [(112, false), (131, false), (139, true)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 533 then [(112, false), (132, false), (140, true)] else
  bif i == 534 then [(112, false), (133, false), (141, true)] else
  bif i == 535 then [(112, false), (134, false), (142, true)] else
  bif i == 536 then [(112, false), (135, false), (143, true)] else
  bif i == 537 then [(112, false), (136, false), (144, true)] else
  bif i == 538 then [(112, false), (137, false), (145, true)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 533 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 518 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 539 then [(113, false), (139, true)] else
  bif i == 540 then [(113, false), (131, false), (140, true)] else
  bif i == 541 then [(113, false), (132, false), (141, true)] else
  bif i == 542 then [(113, false), (133, false), (142, true)] else
  bif i == 543 then [(113, false), (134, false), (143, true)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 544 then [(113, false), (135, false), (144, true)] else
  bif i == 545 then [(113, false), (136, false), (145, true)] else
  bif i == 546 then [(113, false), (137, false), (146, true)] else
  bif i == 547 then [(114, false), (140, true)] else
  bif i == 548 then [(114, false), (131, false), (141, true)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 549 then [(114, false), (132, false), (142, true)] else
  bif i == 550 then [(114, false), (133, false), (143, true)] else
  bif i == 551 then [(114, false), (134, false), (144, true)] else
  bif i == 552 then [(114, false), (135, false), (145, true)] else
  bif i == 553 then [(114, false), (136, false), (146, true)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 554 then [(114, false), (137, false), (147, true)] else
  bif i == 555 then [(115, false), (141, true)] else
  bif i == 556 then [(115, false), (131, false), (142, true)] else
  bif i == 557 then [(115, false), (132, false), (143, true)] else
  bif i == 558 then [(115, false), (133, false), (144, true)] else
  bif i == 559 then [(115, false), (134, false), (145, true)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 554 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 549 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 560 then [(115, false), (135, false), (146, true)] else
  bif i == 561 then [(115, false), (136, false), (147, true)] else
  bif i == 562 then [(115, false), (137, false), (148, true)] else
  bif i == 563 then [(116, false), (142, true)] else
  bif i == 564 then [(116, false), (131, false), (143, true)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 565 then [(116, false), (132, false), (144, true)] else
  bif i == 566 then [(116, false), (133, false), (145, true)] else
  bif i == 567 then [(116, false), (134, false), (146, true)] else
  bif i == 568 then [(116, false), (135, false), (147, true)] else
  bif i == 569 then [(116, false), (136, false), (148, true)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 565 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 570 then [(116, false), (137, false), (149, true)] else
  bif i == 571 then [(117, false), (143, true)] else
  bif i == 572 then [(117, false), (131, false), (144, true)] else
  bif i == 573 then [(117, false), (132, false), (145, true)] else
  bif i == 574 then [(117, false), (133, false), (146, true)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 575 then [(117, false), (134, false), (147, true)] else
  bif i == 576 then [(117, false), (135, false), (148, true)] else
  bif i == 577 then [(117, false), (136, false), (149, true)] else
  bif i == 578 then [(117, false), (137, false), (150, true)] else
  bif i == 579 then [(138, false), (151, true)] else
  bif i == 580 then [(139, false), (152, true)] else
  []

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  bif i.blt 575 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  bif i.blt 570 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  bif i.blt 539 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  bif i == 581 then [(140, false), (153, true)] else
  bif i == 582 then [(141, false), (154, true)] else
  bif i == 583 then [(142, false), (155, true)] else
  bif i == 584 then [(143, false), (156, true)] else
  bif i == 585 then [(144, false), (157, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 586 then [(145, false), (158, true)] else
  bif i == 587 then [(146, false), (159, true)] else
  bif i == 588 then [(147, false), (160, true)] else
  bif i == 589 then [(148, false), (161, true)] else
  bif i == 590 then [(149, false), (162, true)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 586 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 591 then [(150, false), (163, true)] else
  bif i == 592 then [(89, false), (151, true)] else
  bif i == 593 then [(89, false), (138, false), (152, true)] else
  bif i == 594 then [(89, false), (139, false), (153, true)] else
  bif i == 595 then [(89, false), (140, false), (154, true)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 596 then [(89, false), (141, false), (155, true)] else
  bif i == 597 then [(89, false), (142, false), (156, true)] else
  bif i == 598 then [(89, false), (143, false), (157, true)] else
  bif i == 599 then [(89, false), (144, false), (158, true)] else
  bif i == 600 then [(89, false), (145, false), (159, true)] else
  bif i == 601 then [(89, false), (146, false), (160, true)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 596 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 591 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 602 then [(89, false), (147, false), (161, true)] else
  bif i == 603 then [(89, false), (148, false), (162, true)] else
  bif i == 604 then [(89, false), (149, false), (163, true)] else
  bif i == 605 then [(89, false), (150, false), (164, true)] else
  bif i == 606 then [(90, false), (152, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 607 then [(90, false), (138, false), (153, true)] else
  bif i == 608 then [(90, false), (139, false), (154, true)] else
  bif i == 609 then [(90, false), (140, false), (155, true)] else
  bif i == 610 then [(90, false), (141, false), (156, true)] else
  bif i == 611 then [(90, false), (142, false), (157, true)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 607 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 612 then [(90, false), (143, false), (158, true)] else
  bif i == 613 then [(90, false), (144, false), (159, true)] else
  bif i == 614 then [(90, false), (145, false), (160, true)] else
  bif i == 615 then [(90, false), (146, false), (161, true)] else
  bif i == 616 then [(90, false), (147, false), (162, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 617 then [(90, false), (148, false), (163, true)] else
  bif i == 618 then [(90, false), (149, false), (164, true)] else
  bif i == 619 then [(90, false), (150, false), (165, true)] else
  bif i == 620 then [(91, false), (153, true)] else
  bif i == 621 then [(91, false), (138, false), (154, true)] else
  bif i == 622 then [(91, false), (139, false), (155, true)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 617 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 612 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 602 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 623 then [(91, false), (140, false), (156, true)] else
  bif i == 624 then [(91, false), (141, false), (157, true)] else
  bif i == 625 then [(91, false), (142, false), (158, true)] else
  bif i == 626 then [(91, false), (143, false), (159, true)] else
  bif i == 627 then [(91, false), (144, false), (160, true)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 628 then [(91, false), (145, false), (161, true)] else
  bif i == 629 then [(91, false), (146, false), (162, true)] else
  bif i == 630 then [(91, false), (147, false), (163, true)] else
  bif i == 631 then [(91, false), (148, false), (164, true)] else
  bif i == 632 then [(91, false), (149, false), (165, true)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 628 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 633 then [(91, false), (150, false), (166, true)] else
  bif i == 634 then [(92, false), (154, true)] else
  bif i == 635 then [(92, false), (138, false), (155, true)] else
  bif i == 636 then [(92, false), (139, false), (156, true)] else
  bif i == 637 then [(92, false), (140, false), (157, true)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 638 then [(92, false), (141, false), (158, true)] else
  bif i == 639 then [(92, false), (142, false), (159, true)] else
  bif i == 640 then [(92, false), (143, false), (160, true)] else
  bif i == 641 then [(92, false), (144, false), (161, true)] else
  bif i == 642 then [(92, false), (145, false), (162, true)] else
  bif i == 643 then [(92, false), (146, false), (163, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 638 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 633 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 644 then [(92, false), (147, false), (164, true)] else
  bif i == 645 then [(92, false), (148, false), (165, true)] else
  bif i == 646 then [(92, false), (149, false), (166, true)] else
  bif i == 647 then [(92, false), (150, false)] else
  bif i == 648 then [(93, false), (155, true)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 649 then [(93, false), (138, false), (156, true)] else
  bif i == 650 then [(93, false), (139, false), (157, true)] else
  bif i == 651 then [(93, false), (140, false), (158, true)] else
  bif i == 652 then [(93, false), (141, false), (159, true)] else
  bif i == 653 then [(93, false), (142, false), (160, true)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 649 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 654 then [(93, false), (143, false), (161, true)] else
  bif i == 655 then [(93, false), (144, false), (162, true)] else
  bif i == 656 then [(93, false), (145, false), (163, true)] else
  bif i == 657 then [(93, false), (146, false), (164, true)] else
  bif i == 658 then [(93, false), (147, false), (165, true)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 659 then [(93, false), (148, false), (166, true)] else
  bif i == 660 then [(93, false), (149, false)] else
  bif i == 661 then [(94, false), (156, true)] else
  bif i == 662 then [(94, false), (138, false), (157, true)] else
  bif i == 663 then [(94, false), (139, false), (158, true)] else
  bif i == 664 then [(94, false), (140, false), (159, true)] else
  []

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  bif i.blt 659 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  bif i.blt 654 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  bif i.blt 644 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  bif i.blt 623 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i.blt 581 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 498 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 332 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  bif i == 665 then [(94, false), (141, false), (160, true)] else
  bif i == 666 then [(94, false), (142, false), (161, true)] else
  bif i == 667 then [(94, false), (143, false), (162, true)] else
  bif i == 668 then [(94, false), (144, false), (163, true)] else
  bif i == 669 then [(94, false), (145, false), (164, true)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 670 then [(94, false), (146, false), (165, true)] else
  bif i == 671 then [(94, false), (147, false), (166, true)] else
  bif i == 672 then [(94, false), (148, false)] else
  bif i == 673 then [(95, false), (157, true)] else
  bif i == 674 then [(95, false), (138, false), (158, true)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 670 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 675 then [(95, false), (139, false), (159, true)] else
  bif i == 676 then [(95, false), (140, false), (160, true)] else
  bif i == 677 then [(95, false), (141, false), (161, true)] else
  bif i == 678 then [(95, false), (142, false), (162, true)] else
  bif i == 679 then [(95, false), (143, false), (163, true)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 680 then [(95, false), (144, false), (164, true)] else
  bif i == 681 then [(95, false), (145, false), (165, true)] else
  bif i == 682 then [(95, false), (146, false), (166, true)] else
  bif i == 683 then [(95, false), (147, false)] else
  bif i == 684 then [(96, false), (158, true)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 680 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 675 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 685 then [(96, false), (138, false), (159, true)] else
  bif i == 686 then [(96, false), (139, false), (160, true)] else
  bif i == 687 then [(96, false), (140, false), (161, true)] else
  bif i == 688 then [(96, false), (141, false), (162, true)] else
  bif i == 689 then [(96, false), (142, false), (163, true)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 690 then [(96, false), (143, false), (164, true)] else
  bif i == 691 then [(96, false), (144, false), (165, true)] else
  bif i == 692 then [(96, false), (145, false), (166, true)] else
  bif i == 693 then [(96, false), (146, false)] else
  bif i == 694 then [(97, false), (159, true)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 690 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 695 then [(97, false), (138, false), (160, true)] else
  bif i == 696 then [(97, false), (139, false), (161, true)] else
  bif i == 697 then [(97, false), (140, false), (162, true)] else
  bif i == 698 then [(97, false), (141, false), (163, true)] else
  bif i == 699 then [(97, false), (142, false), (164, true)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 700 then [(97, false), (143, false), (165, true)] else
  bif i == 701 then [(97, false), (144, false), (166, true)] else
  bif i == 702 then [(97, false), (145, false)] else
  bif i == 703 then [(98, false), (160, true)] else
  bif i == 704 then [(98, false), (138, false), (161, true)] else
  bif i == 705 then [(98, false), (139, false), (162, true)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 700 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 695 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 685 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 706 then [(98, false), (140, false), (163, true)] else
  bif i == 707 then [(98, false), (141, false), (164, true)] else
  bif i == 708 then [(98, false), (142, false), (165, true)] else
  bif i == 709 then [(98, false), (143, false), (166, true)] else
  bif i == 710 then [(98, false), (144, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 711 then [(99, false), (161, true)] else
  bif i == 712 then [(99, false), (138, false), (162, true)] else
  bif i == 713 then [(99, false), (139, false), (163, true)] else
  bif i == 714 then [(99, false), (140, false), (164, true)] else
  bif i == 715 then [(99, false), (141, false), (165, true)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 711 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 716 then [(99, false), (142, false), (166, true)] else
  bif i == 717 then [(99, false), (143, false)] else
  bif i == 718 then [(100, false), (162, true)] else
  bif i == 719 then [(100, false), (138, false), (163, true)] else
  bif i == 720 then [(100, false), (139, false), (164, true)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 721 then [(100, false), (140, false), (165, true)] else
  bif i == 722 then [(100, false), (141, false), (166, true)] else
  bif i == 723 then [(100, false), (142, false)] else
  bif i == 724 then [(101, false), (163, true)] else
  bif i == 725 then [(101, false), (138, false), (164, true)] else
  bif i == 726 then [(101, false), (139, false), (165, true)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 721 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 716 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 727 then [(101, false), (140, false), (166, true)] else
  bif i == 728 then [(101, false), (141, false)] else
  bif i == 729 then [(28, true), (167, true)] else
  bif i == 730 then [(27, true), (167, true)] else
  bif i == 731 then [(27, true), (28, true), (168, true)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 732 then [(167, false), (169, true)] else
  bif i == 733 then [(168, false), (170, true)] else
  bif i == 734 then [(26, true), (169, true)] else
  bif i == 735 then [(26, true), (167, false), (170, true)] else
  bif i == 736 then [(26, true), (168, false), (171, true)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 732 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 737 then [(31, true), (172, true)] else
  bif i == 738 then [(30, true), (172, true)] else
  bif i == 739 then [(30, true), (31, true), (173, true)] else
  bif i == 740 then [(172, false), (174, true)] else
  bif i == 741 then [(173, false), (175, true)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 742 then [(29, true), (174, true)] else
  bif i == 743 then [(29, true), (172, false), (175, true)] else
  bif i == 744 then [(29, true), (173, false), (176, true)] else
  bif i == 745 then [(174, false), (177, true)] else
  bif i == 746 then [(175, false), (178, true)] else
  bif i == 747 then [(176, false), (179, true)] else
  []

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  bif i.blt 742 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  bif i.blt 737 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  bif i.blt 727 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  bif i.blt 706 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  bif i == 748 then [(169, false), (177, true)] else
  bif i == 749 then [(169, false), (174, false), (178, true)] else
  bif i == 750 then [(169, false), (175, false), (179, true)] else
  bif i == 751 then [(169, false), (176, false), (180, true)] else
  bif i == 752 then [(170, false), (178, true)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 753 then [(170, false), (174, false), (179, true)] else
  bif i == 754 then [(170, false), (175, false), (180, true)] else
  bif i == 755 then [(170, false), (176, false), (181, true)] else
  bif i == 756 then [(171, false), (179, true)] else
  bif i == 757 then [(171, false), (174, false), (180, true)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 753 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 758 then [(171, false), (175, false), (181, true)] else
  bif i == 759 then [(171, false), (176, false), (182, true)] else
  bif i == 760 then [(34, true), (183, true)] else
  bif i == 761 then [(33, true), (183, true)] else
  bif i == 762 then [(33, true), (34, true), (184, true)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 763 then [(183, false), (185, true)] else
  bif i == 764 then [(184, false), (186, true)] else
  bif i == 765 then [(32, true), (185, true)] else
  bif i == 766 then [(32, true), (183, false), (186, true)] else
  bif i == 767 then [(32, true), (184, false), (187, true)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 763 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 758 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 768 then [(36, true), (188, true)] else
  bif i == 769 then [(35, true), (188, true)] else
  bif i == 770 then [(35, true), (36, true), (189, true)] else
  bif i == 771 then [(38, true), (190, true)] else
  bif i == 772 then [(37, true), (190, true)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 773 then [(37, true), (38, true), (191, true)] else
  bif i == 774 then [(190, false), (192, true)] else
  bif i == 775 then [(191, false), (193, true)] else
  bif i == 776 then [(188, false), (192, true)] else
  bif i == 777 then [(188, false), (190, false), (193, true)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 773 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 778 then [(188, false), (191, false), (194, true)] else
  bif i == 779 then [(189, false), (193, true)] else
  bif i == 780 then [(189, false), (190, false), (194, true)] else
  bif i == 781 then [(189, false), (191, false), (195, true)] else
  bif i == 782 then [(192, false), (196, true)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 783 then [(193, false), (197, true)] else
  bif i == 784 then [(194, false), (198, true)] else
  bif i == 785 then [(195, false), (199, true)] else
  bif i == 786 then [(185, false), (196, true)] else
  bif i == 787 then [(185, false), (192, false), (197, true)] else
  bif i == 788 then [(185, false), (193, false), (198, true)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 783 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 778 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 768 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 789 then [(185, false), (194, false), (199, true)] else
  bif i == 790 then [(185, false), (195, false), (200, true)] else
  bif i == 791 then [(186, false), (197, true)] else
  bif i == 792 then [(186, false), (192, false), (198, true)] else
  bif i == 793 then [(186, false), (193, false), (199, true)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 794 then [(186, false), (194, false), (200, true)] else
  bif i == 795 then [(186, false), (195, false), (201, true)] else
  bif i == 796 then [(187, false), (198, true)] else
  bif i == 797 then [(187, false), (192, false), (199, true)] else
  bif i == 798 then [(187, false), (193, false), (200, true)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 794 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 799 then [(187, false), (194, false), (201, true)] else
  bif i == 800 then [(187, false), (195, false), (202, true)] else
  bif i == 801 then [(196, false), (203, true)] else
  bif i == 802 then [(197, false), (204, true)] else
  bif i == 803 then [(198, false), (205, true)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 804 then [(199, false), (206, true)] else
  bif i == 805 then [(200, false), (207, true)] else
  bif i == 806 then [(201, false), (208, true)] else
  bif i == 807 then [(202, false), (209, true)] else
  bif i == 808 then [(177, false), (203, true)] else
  bif i == 809 then [(177, false), (196, false), (204, true)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 804 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 799 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 810 then [(177, false), (197, false), (205, true)] else
  bif i == 811 then [(177, false), (198, false), (206, true)] else
  bif i == 812 then [(177, false), (199, false), (207, true)] else
  bif i == 813 then [(177, false), (200, false), (208, true)] else
  bif i == 814 then [(177, false), (201, false), (209, true)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 815 then [(177, false), (202, false), (210, true)] else
  bif i == 816 then [(178, false), (204, true)] else
  bif i == 817 then [(178, false), (196, false), (205, true)] else
  bif i == 818 then [(178, false), (197, false), (206, true)] else
  bif i == 819 then [(178, false), (198, false), (207, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 815 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 820 then [(178, false), (199, false), (208, true)] else
  bif i == 821 then [(178, false), (200, false), (209, true)] else
  bif i == 822 then [(178, false), (201, false), (210, true)] else
  bif i == 823 then [(178, false), (202, false), (211, true)] else
  bif i == 824 then [(179, false), (205, true)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 825 then [(179, false), (196, false), (206, true)] else
  bif i == 826 then [(179, false), (197, false), (207, true)] else
  bif i == 827 then [(179, false), (198, false), (208, true)] else
  bif i == 828 then [(179, false), (199, false), (209, true)] else
  bif i == 829 then [(179, false), (200, false), (210, true)] else
  bif i == 830 then [(179, false), (201, false), (211, true)] else
  []

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  bif i.blt 825 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  bif i.blt 820 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  bif i.blt 810 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  bif i.blt 789 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i.blt 748 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  bif i == 831 then [(179, false), (202, false), (212, true)] else
  bif i == 832 then [(180, false), (206, true)] else
  bif i == 833 then [(180, false), (196, false), (207, true)] else
  bif i == 834 then [(180, false), (197, false), (208, true)] else
  bif i == 835 then [(180, false), (198, false), (209, true)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 836 then [(180, false), (199, false), (210, true)] else
  bif i == 837 then [(180, false), (200, false), (211, true)] else
  bif i == 838 then [(180, false), (201, false), (212, true)] else
  bif i == 839 then [(180, false), (202, false), (213, true)] else
  bif i == 840 then [(181, false), (207, true)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 836 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 841 then [(181, false), (196, false), (208, true)] else
  bif i == 842 then [(181, false), (197, false), (209, true)] else
  bif i == 843 then [(181, false), (198, false), (210, true)] else
  bif i == 844 then [(181, false), (199, false), (211, true)] else
  bif i == 845 then [(181, false), (200, false), (212, true)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 846 then [(181, false), (201, false), (213, true)] else
  bif i == 847 then [(181, false), (202, false), (214, true)] else
  bif i == 848 then [(182, false), (208, true)] else
  bif i == 849 then [(182, false), (196, false), (209, true)] else
  bif i == 850 then [(182, false), (197, false), (210, true)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 846 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 841 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 851 then [(182, false), (198, false), (211, true)] else
  bif i == 852 then [(182, false), (199, false), (212, true)] else
  bif i == 853 then [(182, false), (200, false), (213, true)] else
  bif i == 854 then [(182, false), (201, false), (214, true)] else
  bif i == 855 then [(182, false), (202, false), (215, true)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 856 then [(41, true), (216, true)] else
  bif i == 857 then [(40, true), (216, true)] else
  bif i == 858 then [(40, true), (41, true), (217, true)] else
  bif i == 859 then [(216, false), (218, true)] else
  bif i == 860 then [(217, false), (219, true)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 856 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 861 then [(39, true), (218, true)] else
  bif i == 862 then [(39, true), (216, false), (219, true)] else
  bif i == 863 then [(39, true), (217, false), (220, true)] else
  bif i == 864 then [(43, true), (221, true)] else
  bif i == 865 then [(42, true), (221, true)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 866 then [(42, true), (43, true), (222, true)] else
  bif i == 867 then [(45, true), (223, true)] else
  bif i == 868 then [(44, true), (223, true)] else
  bif i == 869 then [(44, true), (45, true), (224, true)] else
  bif i == 870 then [(223, false), (225, true)] else
  bif i == 871 then [(224, false), (226, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 866 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 861 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 851 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 872 then [(221, false), (225, true)] else
  bif i == 873 then [(221, false), (223, false), (226, true)] else
  bif i == 874 then [(221, false), (224, false), (227, true)] else
  bif i == 875 then [(222, false), (226, true)] else
  bif i == 876 then [(222, false), (223, false), (227, true)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 877 then [(222, false), (224, false), (228, true)] else
  bif i == 878 then [(225, false), (229, true)] else
  bif i == 879 then [(226, false), (230, true)] else
  bif i == 880 then [(227, false), (231, true)] else
  bif i == 881 then [(228, false), (232, true)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 877 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 882 then [(218, false), (229, true)] else
  bif i == 883 then [(218, false), (225, false), (230, true)] else
  bif i == 884 then [(218, false), (226, false), (231, true)] else
  bif i == 885 then [(218, false), (227, false), (232, true)] else
  bif i == 886 then [(218, false), (228, false), (233, true)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 887 then [(219, false), (230, true)] else
  bif i == 888 then [(219, false), (225, false), (231, true)] else
  bif i == 889 then [(219, false), (226, false), (232, true)] else
  bif i == 890 then [(219, false), (227, false), (233, true)] else
  bif i == 891 then [(219, false), (228, false), (234, true)] else
  bif i == 892 then [(220, false), (231, true)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 887 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 882 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 893 then [(220, false), (225, false), (232, true)] else
  bif i == 894 then [(220, false), (226, false), (233, true)] else
  bif i == 895 then [(220, false), (227, false), (234, true)] else
  bif i == 896 then [(220, false), (228, false), (235, true)] else
  bif i == 897 then [(48, true), (236, true)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 898 then [(47, true), (236, true)] else
  bif i == 899 then [(47, true), (48, true), (237, true)] else
  bif i == 900 then [(236, false), (238, true)] else
  bif i == 901 then [(237, false), (239, true)] else
  bif i == 902 then [(46, true), (238, true)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 898 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 903 then [(46, true), (236, false), (239, true)] else
  bif i == 904 then [(46, true), (237, false), (240, true)] else
  bif i == 905 then [(50, true), (241, true)] else
  bif i == 906 then [(49, true), (241, true)] else
  bif i == 907 then [(49, true), (50, true), (242, true)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 908 then [(52, true), (243, true)] else
  bif i == 909 then [(51, true), (243, true)] else
  bif i == 910 then [(51, true), (52, true), (244, true)] else
  bif i == 911 then [(243, false), (245, true)] else
  bif i == 912 then [(244, false), (246, true)] else
  bif i == 913 then [(241, false), (245, true)] else
  []

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  bif i.blt 908 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  bif i.blt 903 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  bif i.blt 893 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  bif i == 914 then [(241, false), (243, false), (246, true)] else
  bif i == 915 then [(241, false), (244, false), (247, true)] else
  bif i == 916 then [(242, false), (246, true)] else
  bif i == 917 then [(242, false), (243, false), (247, true)] else
  bif i == 918 then [(242, false), (244, false), (248, true)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 919 then [(245, false), (249, true)] else
  bif i == 920 then [(246, false), (250, true)] else
  bif i == 921 then [(247, false), (251, true)] else
  bif i == 922 then [(248, false), (252, true)] else
  bif i == 923 then [(238, false), (249, true)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 919 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 924 then [(238, false), (245, false), (250, true)] else
  bif i == 925 then [(238, false), (246, false), (251, true)] else
  bif i == 926 then [(238, false), (247, false), (252, true)] else
  bif i == 927 then [(238, false), (248, false), (253, true)] else
  bif i == 928 then [(239, false), (250, true)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 929 then [(239, false), (245, false), (251, true)] else
  bif i == 930 then [(239, false), (246, false), (252, true)] else
  bif i == 931 then [(239, false), (247, false), (253, true)] else
  bif i == 932 then [(239, false), (248, false), (254, true)] else
  bif i == 933 then [(240, false), (251, true)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 929 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 924 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 934 then [(240, false), (245, false), (252, true)] else
  bif i == 935 then [(240, false), (246, false), (253, true)] else
  bif i == 936 then [(240, false), (247, false), (254, true)] else
  bif i == 937 then [(240, false), (248, false), (255, true)] else
  bif i == 938 then [(249, false), (256, true)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 939 then [(250, false), (257, true)] else
  bif i == 940 then [(251, false), (258, true)] else
  bif i == 941 then [(252, false), (259, true)] else
  bif i == 942 then [(253, false), (260, true)] else
  bif i == 943 then [(254, false), (261, true)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 939 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(255, false), (262, true)] else
  bif i == 945 then [(229, false), (256, true)] else
  bif i == 946 then [(229, false), (249, false), (257, true)] else
  bif i == 947 then [(229, false), (250, false), (258, true)] else
  bif i == 948 then [(229, false), (251, false), (259, true)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 949 then [(229, false), (252, false), (260, true)] else
  bif i == 950 then [(229, false), (253, false), (261, true)] else
  bif i == 951 then [(229, false), (254, false), (262, true)] else
  bif i == 952 then [(229, false), (255, false), (263, true)] else
  bif i == 953 then [(230, false), (257, true)] else
  bif i == 954 then [(230, false), (249, false), (258, true)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 949 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 934 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 955 then [(230, false), (250, false), (259, true)] else
  bif i == 956 then [(230, false), (251, false), (260, true)] else
  bif i == 957 then [(230, false), (252, false), (261, true)] else
  bif i == 958 then [(230, false), (253, false), (262, true)] else
  bif i == 959 then [(230, false), (254, false), (263, true)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 960 then [(230, false), (255, false), (264, true)] else
  bif i == 961 then [(231, false), (258, true)] else
  bif i == 962 then [(231, false), (249, false), (259, true)] else
  bif i == 963 then [(231, false), (250, false), (260, true)] else
  bif i == 964 then [(231, false), (251, false), (261, true)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 960 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 965 then [(231, false), (252, false), (262, true)] else
  bif i == 966 then [(231, false), (253, false), (263, true)] else
  bif i == 967 then [(231, false), (254, false), (264, true)] else
  bif i == 968 then [(231, false), (255, false), (265, true)] else
  bif i == 969 then [(232, false), (259, true)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 970 then [(232, false), (249, false), (260, true)] else
  bif i == 971 then [(232, false), (250, false), (261, true)] else
  bif i == 972 then [(232, false), (251, false), (262, true)] else
  bif i == 973 then [(232, false), (252, false), (263, true)] else
  bif i == 974 then [(232, false), (253, false), (264, true)] else
  bif i == 975 then [(232, false), (254, false), (265, true)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 970 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 965 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 976 then [(232, false), (255, false), (266, true)] else
  bif i == 977 then [(233, false), (260, true)] else
  bif i == 978 then [(233, false), (249, false), (261, true)] else
  bif i == 979 then [(233, false), (250, false), (262, true)] else
  bif i == 980 then [(233, false), (251, false), (263, true)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 981 then [(233, false), (252, false), (264, true)] else
  bif i == 982 then [(233, false), (253, false), (265, true)] else
  bif i == 983 then [(233, false), (254, false), (266, true)] else
  bif i == 984 then [(233, false), (255, false), (267, true)] else
  bif i == 985 then [(234, false), (261, true)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 981 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 986 then [(234, false), (249, false), (262, true)] else
  bif i == 987 then [(234, false), (250, false), (263, true)] else
  bif i == 988 then [(234, false), (251, false), (264, true)] else
  bif i == 989 then [(234, false), (252, false), (265, true)] else
  bif i == 990 then [(234, false), (253, false), (266, true)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 991 then [(234, false), (254, false), (267, true)] else
  bif i == 992 then [(234, false), (255, false), (268, true)] else
  bif i == 993 then [(235, false), (262, true)] else
  bif i == 994 then [(235, false), (249, false), (263, true)] else
  bif i == 995 then [(235, false), (250, false), (264, true)] else
  bif i == 996 then [(235, false), (251, false), (265, true)] else
  []

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  bif i.blt 991 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  bif i.blt 986 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  bif i.blt 976 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  bif i.blt 955 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i.blt 914 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 831 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  bif i == 997 then [(235, false), (252, false), (266, true)] else
  bif i == 998 then [(235, false), (253, false), (267, true)] else
  bif i == 999 then [(235, false), (254, false), (268, true)] else
  bif i == 1000 then [(235, false), (255, false), (269, true)] else
  bif i == 1001 then [(256, false), (270, true)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1002 then [(257, false), (271, true)] else
  bif i == 1003 then [(258, false), (272, true)] else
  bif i == 1004 then [(259, false), (273, true)] else
  bif i == 1005 then [(260, false), (274, true)] else
  bif i == 1006 then [(261, false), (275, true)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1002 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1007 then [(262, false), (276, true)] else
  bif i == 1008 then [(263, false), (277, true)] else
  bif i == 1009 then [(264, false), (278, true)] else
  bif i == 1010 then [(265, false), (279, true)] else
  bif i == 1011 then [(266, false), (280, true)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1012 then [(267, false), (281, true)] else
  bif i == 1013 then [(268, false), (282, true)] else
  bif i == 1014 then [(269, false), (283, true)] else
  bif i == 1015 then [(203, false), (270, true)] else
  bif i == 1016 then [(203, false), (256, false), (271, true)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1012 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1007 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1017 then [(203, false), (257, false), (272, true)] else
  bif i == 1018 then [(203, false), (258, false), (273, true)] else
  bif i == 1019 then [(203, false), (259, false), (274, true)] else
  bif i == 1020 then [(203, false), (260, false), (275, true)] else
  bif i == 1021 then [(203, false), (261, false), (276, true)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1022 then [(203, false), (262, false), (277, true)] else
  bif i == 1023 then [(203, false), (263, false), (278, true)] else
  bif i == 1024 then [(203, false), (264, false), (279, true)] else
  bif i == 1025 then [(203, false), (265, false), (280, true)] else
  bif i == 1026 then [(203, false), (266, false), (281, true)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1022 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1027 then [(203, false), (267, false), (282, true)] else
  bif i == 1028 then [(203, false), (268, false), (283, true)] else
  bif i == 1029 then [(203, false), (269, false), (284, true)] else
  bif i == 1030 then [(204, false), (271, true)] else
  bif i == 1031 then [(204, false), (256, false), (272, true)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1032 then [(204, false), (257, false), (273, true)] else
  bif i == 1033 then [(204, false), (258, false), (274, true)] else
  bif i == 1034 then [(204, false), (259, false), (275, true)] else
  bif i == 1035 then [(204, false), (260, false), (276, true)] else
  bif i == 1036 then [(204, false), (261, false), (277, true)] else
  bif i == 1037 then [(204, false), (262, false), (278, true)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1027 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1017 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1038 then [(204, false), (263, false), (279, true)] else
  bif i == 1039 then [(204, false), (264, false), (280, true)] else
  bif i == 1040 then [(204, false), (265, false), (281, true)] else
  bif i == 1041 then [(204, false), (266, false), (282, true)] else
  bif i == 1042 then [(204, false), (267, false), (283, true)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1043 then [(204, false), (268, false), (284, true)] else
  bif i == 1044 then [(204, false), (269, false), (285, true)] else
  bif i == 1045 then [(205, false), (272, true)] else
  bif i == 1046 then [(205, false), (256, false), (273, true)] else
  bif i == 1047 then [(205, false), (257, false), (274, true)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1043 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1048 then [(205, false), (258, false), (275, true)] else
  bif i == 1049 then [(205, false), (259, false), (276, true)] else
  bif i == 1050 then [(205, false), (260, false), (277, true)] else
  bif i == 1051 then [(205, false), (261, false), (278, true)] else
  bif i == 1052 then [(205, false), (262, false), (279, true)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1053 then [(205, false), (263, false), (280, true)] else
  bif i == 1054 then [(205, false), (264, false), (281, true)] else
  bif i == 1055 then [(205, false), (265, false), (282, true)] else
  bif i == 1056 then [(205, false), (266, false), (283, true)] else
  bif i == 1057 then [(205, false), (267, false), (284, true)] else
  bif i == 1058 then [(205, false), (268, false), (285, true)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1053 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1059 then [(205, false), (269, false)] else
  bif i == 1060 then [(206, false), (273, true)] else
  bif i == 1061 then [(206, false), (256, false), (274, true)] else
  bif i == 1062 then [(206, false), (257, false), (275, true)] else
  bif i == 1063 then [(206, false), (258, false), (276, true)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1064 then [(206, false), (259, false), (277, true)] else
  bif i == 1065 then [(206, false), (260, false), (278, true)] else
  bif i == 1066 then [(206, false), (261, false), (279, true)] else
  bif i == 1067 then [(206, false), (262, false), (280, true)] else
  bif i == 1068 then [(206, false), (263, false), (281, true)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1069 then [(206, false), (264, false), (282, true)] else
  bif i == 1070 then [(206, false), (265, false), (283, true)] else
  bif i == 1071 then [(206, false), (266, false), (284, true)] else
  bif i == 1072 then [(206, false), (267, false), (285, true)] else
  bif i == 1073 then [(206, false), (268, false)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1074 then [(207, false), (274, true)] else
  bif i == 1075 then [(207, false), (256, false), (275, true)] else
  bif i == 1076 then [(207, false), (257, false), (276, true)] else
  bif i == 1077 then [(207, false), (258, false), (277, true)] else
  bif i == 1078 then [(207, false), (259, false), (278, true)] else
  bif i == 1079 then [(207, false), (260, false), (279, true)] else
  []

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  bif i.blt 1074 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  bif i.blt 1069 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  bif i.blt 1059 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  bif i.blt 1038 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  bif i == 1080 then [(207, false), (261, false), (280, true)] else
  bif i == 1081 then [(207, false), (262, false), (281, true)] else
  bif i == 1082 then [(207, false), (263, false), (282, true)] else
  bif i == 1083 then [(207, false), (264, false), (283, true)] else
  bif i == 1084 then [(207, false), (265, false), (284, true)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1085 then [(207, false), (266, false), (285, true)] else
  bif i == 1086 then [(207, false), (267, false)] else
  bif i == 1087 then [(208, false), (275, true)] else
  bif i == 1088 then [(208, false), (256, false), (276, true)] else
  bif i == 1089 then [(208, false), (257, false), (277, true)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1085 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1090 then [(208, false), (258, false), (278, true)] else
  bif i == 1091 then [(208, false), (259, false), (279, true)] else
  bif i == 1092 then [(208, false), (260, false), (280, true)] else
  bif i == 1093 then [(208, false), (261, false), (281, true)] else
  bif i == 1094 then [(208, false), (262, false), (282, true)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1095 then [(208, false), (263, false), (283, true)] else
  bif i == 1096 then [(208, false), (264, false), (284, true)] else
  bif i == 1097 then [(208, false), (265, false), (285, true)] else
  bif i == 1098 then [(208, false), (266, false)] else
  bif i == 1099 then [(209, false), (276, true)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1095 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1090 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1100 then [(209, false), (256, false), (277, true)] else
  bif i == 1101 then [(209, false), (257, false), (278, true)] else
  bif i == 1102 then [(209, false), (258, false), (279, true)] else
  bif i == 1103 then [(209, false), (259, false), (280, true)] else
  bif i == 1104 then [(209, false), (260, false), (281, true)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1105 then [(209, false), (261, false), (282, true)] else
  bif i == 1106 then [(209, false), (262, false), (283, true)] else
  bif i == 1107 then [(209, false), (263, false), (284, true)] else
  bif i == 1108 then [(209, false), (264, false), (285, true)] else
  bif i == 1109 then [(209, false), (265, false)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1105 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1110 then [(210, false), (277, true)] else
  bif i == 1111 then [(210, false), (256, false), (278, true)] else
  bif i == 1112 then [(210, false), (257, false), (279, true)] else
  bif i == 1113 then [(210, false), (258, false), (280, true)] else
  bif i == 1114 then [(210, false), (259, false), (281, true)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1115 then [(210, false), (260, false), (282, true)] else
  bif i == 1116 then [(210, false), (261, false), (283, true)] else
  bif i == 1117 then [(210, false), (262, false), (284, true)] else
  bif i == 1118 then [(210, false), (263, false), (285, true)] else
  bif i == 1119 then [(210, false), (264, false)] else
  bif i == 1120 then [(211, false), (278, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1115 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1110 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1100 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1121 then [(211, false), (256, false), (279, true)] else
  bif i == 1122 then [(211, false), (257, false), (280, true)] else
  bif i == 1123 then [(211, false), (258, false), (281, true)] else
  bif i == 1124 then [(211, false), (259, false), (282, true)] else
  bif i == 1125 then [(211, false), (260, false), (283, true)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1126 then [(211, false), (261, false), (284, true)] else
  bif i == 1127 then [(211, false), (262, false), (285, true)] else
  bif i == 1128 then [(211, false), (263, false)] else
  bif i == 1129 then [(212, false), (279, true)] else
  bif i == 1130 then [(212, false), (256, false), (280, true)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1126 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1131 then [(212, false), (257, false), (281, true)] else
  bif i == 1132 then [(212, false), (258, false), (282, true)] else
  bif i == 1133 then [(212, false), (259, false), (283, true)] else
  bif i == 1134 then [(212, false), (260, false), (284, true)] else
  bif i == 1135 then [(212, false), (261, false), (285, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1136 then [(212, false), (262, false)] else
  bif i == 1137 then [(213, false), (280, true)] else
  bif i == 1138 then [(213, false), (256, false), (281, true)] else
  bif i == 1139 then [(213, false), (257, false), (282, true)] else
  bif i == 1140 then [(213, false), (258, false), (283, true)] else
  bif i == 1141 then [(213, false), (259, false), (284, true)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1136 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1131 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1142 then [(213, false), (260, false), (285, true)] else
  bif i == 1143 then [(213, false), (261, false)] else
  bif i == 1144 then [(214, false), (281, true)] else
  bif i == 1145 then [(214, false), (256, false), (282, true)] else
  bif i == 1146 then [(214, false), (257, false), (283, true)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1147 then [(214, false), (258, false), (284, true)] else
  bif i == 1148 then [(214, false), (259, false), (285, true)] else
  bif i == 1149 then [(214, false), (260, false)] else
  bif i == 1150 then [(215, false), (282, true)] else
  bif i == 1151 then [(215, false), (256, false), (283, true)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1147 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1152 then [(215, false), (257, false), (284, true)] else
  bif i == 1153 then [(215, false), (258, false), (285, true)] else
  bif i == 1154 then [(215, false), (259, false)] else
  bif i == 1155 then [(270, false), (286, true)] else
  bif i == 1156 then [(271, false), (287, true)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1157 then [(272, false), (288, true)] else
  bif i == 1158 then [(273, false), (289, true)] else
  bif i == 1159 then [(274, false), (290, true)] else
  bif i == 1160 then [(275, false), (291, true)] else
  bif i == 1161 then [(276, false), (292, true)] else
  bif i == 1162 then [(277, false), (293, true)] else
  []

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  bif i.blt 1157 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  bif i.blt 1152 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  bif i.blt 1142 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  bif i.blt 1121 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  bif i == 1163 then [(278, false), (294, true)] else
  bif i == 1164 then [(279, false), (295, true)] else
  bif i == 1165 then [(280, false), (296, true)] else
  bif i == 1166 then [(281, false), (297, true)] else
  bif i == 1167 then [(282, false), (298, true)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1168 then [(283, false), (299, true)] else
  bif i == 1169 then [(284, false), (300, true)] else
  bif i == 1170 then [(285, false), (301, true)] else
  bif i == 1171 then [(151, false), (286, true)] else
  bif i == 1172 then [(151, false), (270, false), (287, true)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1173 then [(151, false), (271, false), (288, true)] else
  bif i == 1174 then [(151, false), (272, false), (289, true)] else
  bif i == 1175 then [(151, false), (273, false), (290, true)] else
  bif i == 1176 then [(151, false), (274, false), (291, true)] else
  bif i == 1177 then [(151, false), (275, false), (292, true)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1178 then [(151, false), (276, false), (293, true)] else
  bif i == 1179 then [(151, false), (277, false), (294, true)] else
  bif i == 1180 then [(151, false), (278, false), (295, true)] else
  bif i == 1181 then [(151, false), (279, false), (296, true)] else
  bif i == 1182 then [(151, false), (280, false), (297, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1178 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1173 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1183 then [(151, false), (281, false), (298, true)] else
  bif i == 1184 then [(151, false), (282, false), (299, true)] else
  bif i == 1185 then [(151, false), (283, false), (300, true)] else
  bif i == 1186 then [(151, false), (284, false), (301, true)] else
  bif i == 1187 then [(151, false), (285, false)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1188 then [(152, false), (287, true)] else
  bif i == 1189 then [(152, false), (270, false), (288, true)] else
  bif i == 1190 then [(152, false), (271, false), (289, true)] else
  bif i == 1191 then [(152, false), (272, false), (290, true)] else
  bif i == 1192 then [(152, false), (273, false), (291, true)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1188 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1193 then [(152, false), (274, false), (292, true)] else
  bif i == 1194 then [(152, false), (275, false), (293, true)] else
  bif i == 1195 then [(152, false), (276, false), (294, true)] else
  bif i == 1196 then [(152, false), (277, false), (295, true)] else
  bif i == 1197 then [(152, false), (278, false), (296, true)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1198 then [(152, false), (279, false), (297, true)] else
  bif i == 1199 then [(152, false), (280, false), (298, true)] else
  bif i == 1200 then [(152, false), (281, false), (299, true)] else
  bif i == 1201 then [(152, false), (282, false), (300, true)] else
  bif i == 1202 then [(152, false), (283, false), (301, true)] else
  bif i == 1203 then [(152, false), (284, false)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1198 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1193 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1183 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1204 then [(153, false), (288, true)] else
  bif i == 1205 then [(153, false), (270, false), (289, true)] else
  bif i == 1206 then [(153, false), (271, false), (290, true)] else
  bif i == 1207 then [(153, false), (272, false), (291, true)] else
  bif i == 1208 then [(153, false), (273, false), (292, true)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1209 then [(153, false), (274, false), (293, true)] else
  bif i == 1210 then [(153, false), (275, false), (294, true)] else
  bif i == 1211 then [(153, false), (276, false), (295, true)] else
  bif i == 1212 then [(153, false), (277, false), (296, true)] else
  bif i == 1213 then [(153, false), (278, false), (297, true)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1209 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1214 then [(153, false), (279, false), (298, true)] else
  bif i == 1215 then [(153, false), (280, false), (299, true)] else
  bif i == 1216 then [(153, false), (281, false), (300, true)] else
  bif i == 1217 then [(153, false), (282, false), (301, true)] else
  bif i == 1218 then [(153, false), (283, false)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1219 then [(154, false), (289, true)] else
  bif i == 1220 then [(154, false), (270, false), (290, true)] else
  bif i == 1221 then [(154, false), (271, false), (291, true)] else
  bif i == 1222 then [(154, false), (272, false), (292, true)] else
  bif i == 1223 then [(154, false), (273, false), (293, true)] else
  bif i == 1224 then [(154, false), (274, false), (294, true)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1219 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1214 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1225 then [(154, false), (275, false), (295, true)] else
  bif i == 1226 then [(154, false), (276, false), (296, true)] else
  bif i == 1227 then [(154, false), (277, false), (297, true)] else
  bif i == 1228 then [(154, false), (278, false), (298, true)] else
  bif i == 1229 then [(154, false), (279, false), (299, true)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1230 then [(154, false), (280, false), (300, true)] else
  bif i == 1231 then [(154, false), (281, false), (301, true)] else
  bif i == 1232 then [(154, false), (282, false)] else
  bif i == 1233 then [(155, false), (290, true)] else
  bif i == 1234 then [(155, false), (270, false), (291, true)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1230 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1235 then [(155, false), (271, false), (292, true)] else
  bif i == 1236 then [(155, false), (272, false), (293, true)] else
  bif i == 1237 then [(155, false), (273, false), (294, true)] else
  bif i == 1238 then [(155, false), (274, false), (295, true)] else
  bif i == 1239 then [(155, false), (275, false), (296, true)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1240 then [(155, false), (276, false), (297, true)] else
  bif i == 1241 then [(155, false), (277, false), (298, true)] else
  bif i == 1242 then [(155, false), (278, false), (299, true)] else
  bif i == 1243 then [(155, false), (279, false), (300, true)] else
  bif i == 1244 then [(155, false), (280, false), (301, true)] else
  bif i == 1245 then [(155, false), (281, false)] else
  []

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  bif i.blt 1235 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  bif i.blt 1225 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  bif i.blt 1204 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  bif i == 1246 then [(156, false), (291, true)] else
  bif i == 1247 then [(156, false), (270, false), (292, true)] else
  bif i == 1248 then [(156, false), (271, false), (293, true)] else
  bif i == 1249 then [(156, false), (272, false), (294, true)] else
  bif i == 1250 then [(156, false), (273, false), (295, true)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1251 then [(156, false), (274, false), (296, true)] else
  bif i == 1252 then [(156, false), (275, false), (297, true)] else
  bif i == 1253 then [(156, false), (276, false), (298, true)] else
  bif i == 1254 then [(156, false), (277, false), (299, true)] else
  bif i == 1255 then [(156, false), (278, false), (300, true)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1251 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1256 then [(156, false), (279, false), (301, true)] else
  bif i == 1257 then [(156, false), (280, false)] else
  bif i == 1258 then [(157, false), (292, true)] else
  bif i == 1259 then [(157, false), (270, false), (293, true)] else
  bif i == 1260 then [(157, false), (271, false), (294, true)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1261 then [(157, false), (272, false), (295, true)] else
  bif i == 1262 then [(157, false), (273, false), (296, true)] else
  bif i == 1263 then [(157, false), (274, false), (297, true)] else
  bif i == 1264 then [(157, false), (275, false), (298, true)] else
  bif i == 1265 then [(157, false), (276, false), (299, true)] else
  bif i == 1266 then [(157, false), (277, false), (300, true)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1261 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1267 then [(157, false), (278, false), (301, true)] else
  bif i == 1268 then [(157, false), (279, false)] else
  bif i == 1269 then [(158, false), (293, true)] else
  bif i == 1270 then [(158, false), (270, false), (294, true)] else
  bif i == 1271 then [(158, false), (271, false), (295, true)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1272 then [(158, false), (272, false), (296, true)] else
  bif i == 1273 then [(158, false), (273, false), (297, true)] else
  bif i == 1274 then [(158, false), (274, false), (298, true)] else
  bif i == 1275 then [(158, false), (275, false), (299, true)] else
  bif i == 1276 then [(158, false), (276, false), (300, true)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1272 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1277 then [(158, false), (277, false), (301, true)] else
  bif i == 1278 then [(158, false), (278, false)] else
  bif i == 1279 then [(159, false), (294, true)] else
  bif i == 1280 then [(159, false), (270, false), (295, true)] else
  bif i == 1281 then [(159, false), (271, false), (296, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1282 then [(159, false), (272, false), (297, true)] else
  bif i == 1283 then [(159, false), (273, false), (298, true)] else
  bif i == 1284 then [(159, false), (274, false), (299, true)] else
  bif i == 1285 then [(159, false), (275, false), (300, true)] else
  bif i == 1286 then [(159, false), (276, false), (301, true)] else
  bif i == 1287 then [(159, false), (277, false)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1282 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1277 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1267 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1288 then [(160, false), (295, true)] else
  bif i == 1289 then [(160, false), (270, false), (296, true)] else
  bif i == 1290 then [(160, false), (271, false), (297, true)] else
  bif i == 1291 then [(160, false), (272, false), (298, true)] else
  bif i == 1292 then [(160, false), (273, false), (299, true)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1293 then [(160, false), (274, false), (300, true)] else
  bif i == 1294 then [(160, false), (275, false), (301, true)] else
  bif i == 1295 then [(160, false), (276, false)] else
  bif i == 1296 then [(161, false), (296, true)] else
  bif i == 1297 then [(161, false), (270, false), (297, true)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1293 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 1298 then [(161, false), (271, false), (298, true)] else
  bif i == 1299 then [(161, false), (272, false), (299, true)] else
  bif i == 1300 then [(161, false), (273, false), (300, true)] else
  bif i == 1301 then [(161, false), (274, false), (301, true)] else
  bif i == 1302 then [(161, false), (275, false)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 1303 then [(162, false), (297, true)] else
  bif i == 1304 then [(162, false), (270, false), (298, true)] else
  bif i == 1305 then [(162, false), (271, false), (299, true)] else
  bif i == 1306 then [(162, false), (272, false), (300, true)] else
  bif i == 1307 then [(162, false), (273, false), (301, true)] else
  bif i == 1308 then [(162, false), (274, false)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 1303 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 1298 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 1309 then [(163, false), (298, true)] else
  bif i == 1310 then [(163, false), (270, false), (299, true)] else
  bif i == 1311 then [(163, false), (271, false), (300, true)] else
  bif i == 1312 then [(163, false), (272, false), (301, true)] else
  bif i == 1313 then [(163, false), (273, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 1314 then [(164, false), (299, true)] else
  bif i == 1315 then [(164, false), (270, false), (300, true)] else
  bif i == 1316 then [(164, false), (271, false), (301, true)] else
  bif i == 1317 then [(164, false), (272, false)] else
  bif i == 1318 then [(165, false), (300, true)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 1314 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 1319 then [(165, false), (270, false), (301, true)] else
  bif i == 1320 then [(165, false), (271, false)] else
  bif i == 1321 then [(166, false), (301, true)] else
  bif i == 1322 then [(166, false), (270, false)] else
  bif i == 1323 then [(48, true)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 1324 then [(49, true)] else
  bif i == 1325 then [(50, true)] else
  bif i == 1326 then [(51, true)] else
  bif i == 1327 then [(52, true)] else
  bif i == 1328 then [(52, false)] else
  bif i == 1329 then [] else
  []

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  bif i.blt 1324 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  bif i.blt 1319 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  bif i.blt 1309 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i.blt 1246 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 1163 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 997 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 665 then databaseL i else databaseR i

private theorem input_count (cnf : CNF Nat) (h : cnf.clauses.size = 1328)
    (matching : Rup.inputsMatch database cnf) (env : Nat → Bool)
    (sat : cnf.eval env = true) : PrefixSat database env 1328 := by
  rw [← h]
  exact Rup.inputs_of_cnf matching sat

private theorem block1328 {env : Nat → Bool}
    (prior : PrefixSat database env 1328) : PrefixSat database env 1330 :=
  Rup.checkBlock_sound prior
    [
      [1326, 1323, 1324, 1325, 48],
      [1328, 1327]
    ] (by decide +kernel)

private theorem blocks1328 {env : Nat → Bool}
    (prior : PrefixSat database env 1328) : PrefixSat database env 1330 :=
  block1328 (prior)

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 1328)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 1329) (by decide +kernel)
  intro env sat
  have pref := input_count cnf h matching env sat
  have pref1 := blocks1328 pref
  exact pref1

end Erdos142Kernel.R53Certificate

#print axioms Erdos142Kernel.R53Certificate.unsat

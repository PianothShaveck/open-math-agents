module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave3R53TailCertificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  []

noncomputable def databaseLLLLLLLLLR (i : Nat) : Clause :=
  bif i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  bif i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  bif i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  bif i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  bif i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  bif i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  []

noncomputable def databaseLLLLLLLLL (i : Nat) : Clause :=
  bif i.blt 6 then databaseLLLLLLLLLL i else databaseLLLLLLLLLR i

noncomputable def databaseLLLLLLLLRL (i : Nat) : Clause :=
  bif i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  bif i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  bif i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  bif i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  bif i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  bif i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  []

noncomputable def databaseLLLLLLLLRR (i : Nat) : Clause :=
  bif i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  bif i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  bif i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  bif i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  bif i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  bif i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  bif i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  []

noncomputable def databaseLLLLLLLLR (i : Nat) : Clause :=
  bif i.blt 18 then databaseLLLLLLLLRL i else databaseLLLLLLLLRR i

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i.blt 12 then databaseLLLLLLLLL i else databaseLLLLLLLLR i

noncomputable def databaseLLLLLLLRLL (i : Nat) : Clause :=
  bif i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  bif i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  bif i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  bif i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  bif i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  bif i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  []

noncomputable def databaseLLLLLLLRLR (i : Nat) : Clause :=
  bif i == 31 then [(31, false), (32, false), (33, false), (34, false), (35, false)] else
  bif i == 32 then [(32, false), (33, false), (34, false), (35, false), (36, false)] else
  bif i == 33 then [(33, false), (34, false), (35, false), (36, false), (37, false)] else
  bif i == 34 then [(34, false), (35, false), (36, false), (37, false), (38, false)] else
  bif i == 35 then [(35, false), (36, false), (37, false), (38, false), (39, false)] else
  bif i == 36 then [(36, false), (37, false), (38, false), (39, false), (40, false)] else
  []

noncomputable def databaseLLLLLLLRL (i : Nat) : Clause :=
  bif i.blt 31 then databaseLLLLLLLRLL i else databaseLLLLLLLRLR i

noncomputable def databaseLLLLLLLRRL (i : Nat) : Clause :=
  bif i == 37 then [(37, false), (38, false), (39, false), (40, false), (41, false)] else
  bif i == 38 then [(38, false), (39, false), (40, false), (41, false), (42, false)] else
  bif i == 39 then [(39, false), (40, false), (41, false), (42, false), (43, false)] else
  bif i == 40 then [(40, false), (41, false), (42, false), (43, false), (44, false)] else
  bif i == 41 then [(41, false), (42, false), (43, false), (44, false), (45, false)] else
  bif i == 42 then [(42, false), (43, false), (44, false), (45, false), (46, false)] else
  []

noncomputable def databaseLLLLLLLRRR (i : Nat) : Clause :=
  bif i == 43 then [(43, false), (44, false), (45, false), (46, false), (47, false)] else
  bif i == 44 then [(44, false), (45, false), (46, false), (47, false), (48, false)] else
  bif i == 45 then [(45, false), (46, false), (47, false), (48, false), (49, false)] else
  bif i == 46 then [(46, false), (47, false), (48, false), (49, false), (50, false)] else
  bif i == 47 then [(47, false), (48, false), (49, false), (50, false), (51, false)] else
  bif i == 48 then [(48, false), (49, false), (50, false), (51, false), (52, false)] else
  bif i == 49 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  []

noncomputable def databaseLLLLLLLRR (i : Nat) : Clause :=
  bif i.blt 43 then databaseLLLLLLLRRL i else databaseLLLLLLLRRR i

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i.blt 37 then databaseLLLLLLLRL i else databaseLLLLLLLRR i

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 25 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRLLL (i : Nat) : Clause :=
  bif i == 50 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  bif i == 51 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  bif i == 52 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  bif i == 53 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  bif i == 54 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  bif i == 55 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  []

noncomputable def databaseLLLLLLRLLR (i : Nat) : Clause :=
  bif i == 56 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  bif i == 57 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  bif i == 58 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  bif i == 59 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  bif i == 60 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  bif i == 61 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  []

noncomputable def databaseLLLLLLRLL (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLLRLLL i else databaseLLLLLLRLLR i

noncomputable def databaseLLLLLLRLRL (i : Nat) : Clause :=
  bif i == 62 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  bif i == 63 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  bif i == 64 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  bif i == 65 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  bif i == 66 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  bif i == 67 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  []

noncomputable def databaseLLLLLLRLRR (i : Nat) : Clause :=
  bif i == 68 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  bif i == 69 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  bif i == 70 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  bif i == 71 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  bif i == 72 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  bif i == 73 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  bif i == 74 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  []

noncomputable def databaseLLLLLLRLR (i : Nat) : Clause :=
  bif i.blt 68 then databaseLLLLLLRLRL i else databaseLLLLLLRLRR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i.blt 62 then databaseLLLLLLRLL i else databaseLLLLLLRLR i

noncomputable def databaseLLLLLLRRLL (i : Nat) : Clause :=
  bif i == 75 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  bif i == 76 then [(27, false), (29, false), (31, false), (33, false), (35, false)] else
  bif i == 77 then [(28, false), (30, false), (32, false), (34, false), (36, false)] else
  bif i == 78 then [(29, false), (31, false), (33, false), (35, false), (37, false)] else
  bif i == 79 then [(30, false), (32, false), (34, false), (36, false), (38, false)] else
  bif i == 80 then [(31, false), (33, false), (35, false), (37, false), (39, false)] else
  []

noncomputable def databaseLLLLLLRRLR (i : Nat) : Clause :=
  bif i == 81 then [(32, false), (34, false), (36, false), (38, false), (40, false)] else
  bif i == 82 then [(33, false), (35, false), (37, false), (39, false), (41, false)] else
  bif i == 83 then [(34, false), (36, false), (38, false), (40, false), (42, false)] else
  bif i == 84 then [(35, false), (37, false), (39, false), (41, false), (43, false)] else
  bif i == 85 then [(36, false), (38, false), (40, false), (42, false), (44, false)] else
  bif i == 86 then [(37, false), (39, false), (41, false), (43, false), (45, false)] else
  []

noncomputable def databaseLLLLLLRRL (i : Nat) : Clause :=
  bif i.blt 81 then databaseLLLLLLRRLL i else databaseLLLLLLRRLR i

noncomputable def databaseLLLLLLRRRL (i : Nat) : Clause :=
  bif i == 87 then [(38, false), (40, false), (42, false), (44, false), (46, false)] else
  bif i == 88 then [(39, false), (41, false), (43, false), (45, false), (47, false)] else
  bif i == 89 then [(40, false), (42, false), (44, false), (46, false), (48, false)] else
  bif i == 90 then [(41, false), (43, false), (45, false), (47, false), (49, false)] else
  bif i == 91 then [(42, false), (44, false), (46, false), (48, false), (50, false)] else
  bif i == 92 then [(43, false), (45, false), (47, false), (49, false), (51, false)] else
  []

noncomputable def databaseLLLLLLRRRR (i : Nat) : Clause :=
  bif i == 93 then [(44, false), (46, false), (48, false), (50, false), (52, false)] else
  bif i == 94 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  bif i == 95 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  bif i == 96 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  bif i == 97 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  bif i == 98 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  bif i == 99 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  []

noncomputable def databaseLLLLLLRRR (i : Nat) : Clause :=
  bif i.blt 93 then databaseLLLLLLRRRL i else databaseLLLLLLRRRR i

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i.blt 87 then databaseLLLLLLRRL i else databaseLLLLLLRRR i

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 75 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 50 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLLLL (i : Nat) : Clause :=
  bif i == 100 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  bif i == 101 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  bif i == 102 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  bif i == 103 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  bif i == 104 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  bif i == 105 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  []

noncomputable def databaseLLLLLRLLLR (i : Nat) : Clause :=
  bif i == 106 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  bif i == 107 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  bif i == 108 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  bif i == 109 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  bif i == 110 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  bif i == 111 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  []

noncomputable def databaseLLLLLRLLL (i : Nat) : Clause :=
  bif i.blt 106 then databaseLLLLLRLLLL i else databaseLLLLLRLLLR i

noncomputable def databaseLLLLLRLLRL (i : Nat) : Clause :=
  bif i == 112 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  bif i == 113 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  bif i == 114 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  bif i == 115 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  bif i == 116 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  bif i == 117 then [(23, false), (26, false), (29, false), (32, false), (35, false)] else
  []

noncomputable def databaseLLLLLRLLRR (i : Nat) : Clause :=
  bif i == 118 then [(24, false), (27, false), (30, false), (33, false), (36, false)] else
  bif i == 119 then [(25, false), (28, false), (31, false), (34, false), (37, false)] else
  bif i == 120 then [(26, false), (29, false), (32, false), (35, false), (38, false)] else
  bif i == 121 then [(27, false), (30, false), (33, false), (36, false), (39, false)] else
  bif i == 122 then [(28, false), (31, false), (34, false), (37, false), (40, false)] else
  bif i == 123 then [(29, false), (32, false), (35, false), (38, false), (41, false)] else
  bif i == 124 then [(30, false), (33, false), (36, false), (39, false), (42, false)] else
  []

noncomputable def databaseLLLLLRLLR (i : Nat) : Clause :=
  bif i.blt 118 then databaseLLLLLRLLRL i else databaseLLLLLRLLRR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i.blt 112 then databaseLLLLLRLLL i else databaseLLLLLRLLR i

noncomputable def databaseLLLLLRLRLL (i : Nat) : Clause :=
  bif i == 125 then [(31, false), (34, false), (37, false), (40, false), (43, false)] else
  bif i == 126 then [(32, false), (35, false), (38, false), (41, false), (44, false)] else
  bif i == 127 then [(33, false), (36, false), (39, false), (42, false), (45, false)] else
  bif i == 128 then [(34, false), (37, false), (40, false), (43, false), (46, false)] else
  bif i == 129 then [(35, false), (38, false), (41, false), (44, false), (47, false)] else
  bif i == 130 then [(36, false), (39, false), (42, false), (45, false), (48, false)] else
  []

noncomputable def databaseLLLLLRLRLR (i : Nat) : Clause :=
  bif i == 131 then [(37, false), (40, false), (43, false), (46, false), (49, false)] else
  bif i == 132 then [(38, false), (41, false), (44, false), (47, false), (50, false)] else
  bif i == 133 then [(39, false), (42, false), (45, false), (48, false), (51, false)] else
  bif i == 134 then [(40, false), (43, false), (46, false), (49, false), (52, false)] else
  bif i == 135 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  bif i == 136 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  []

noncomputable def databaseLLLLLRLRL (i : Nat) : Clause :=
  bif i.blt 131 then databaseLLLLLRLRLL i else databaseLLLLLRLRLR i

noncomputable def databaseLLLLLRLRRL (i : Nat) : Clause :=
  bif i == 137 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  bif i == 138 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  bif i == 139 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  bif i == 140 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  bif i == 141 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  bif i == 142 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  []

noncomputable def databaseLLLLLRLRRR (i : Nat) : Clause :=
  bif i == 143 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  bif i == 144 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  bif i == 145 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  bif i == 146 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  bif i == 147 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  bif i == 148 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  bif i == 149 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  []

noncomputable def databaseLLLLLRLRR (i : Nat) : Clause :=
  bif i.blt 143 then databaseLLLLLRLRRL i else databaseLLLLLRLRRR i

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i.blt 137 then databaseLLLLLRLRL i else databaseLLLLLRLRR i

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 125 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRLLL (i : Nat) : Clause :=
  bif i == 150 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  bif i == 151 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  bif i == 152 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  bif i == 153 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  bif i == 154 then [(19, false), (23, false), (27, false), (31, false), (35, false)] else
  bif i == 155 then [(20, false), (24, false), (28, false), (32, false), (36, false)] else
  []

noncomputable def databaseLLLLLRRLLR (i : Nat) : Clause :=
  bif i == 156 then [(21, false), (25, false), (29, false), (33, false), (37, false)] else
  bif i == 157 then [(22, false), (26, false), (30, false), (34, false), (38, false)] else
  bif i == 158 then [(23, false), (27, false), (31, false), (35, false), (39, false)] else
  bif i == 159 then [(24, false), (28, false), (32, false), (36, false), (40, false)] else
  bif i == 160 then [(25, false), (29, false), (33, false), (37, false), (41, false)] else
  bif i == 161 then [(26, false), (30, false), (34, false), (38, false), (42, false)] else
  []

noncomputable def databaseLLLLLRRLL (i : Nat) : Clause :=
  bif i.blt 156 then databaseLLLLLRRLLL i else databaseLLLLLRRLLR i

noncomputable def databaseLLLLLRRLRL (i : Nat) : Clause :=
  bif i == 162 then [(27, false), (31, false), (35, false), (39, false), (43, false)] else
  bif i == 163 then [(28, false), (32, false), (36, false), (40, false), (44, false)] else
  bif i == 164 then [(29, false), (33, false), (37, false), (41, false), (45, false)] else
  bif i == 165 then [(30, false), (34, false), (38, false), (42, false), (46, false)] else
  bif i == 166 then [(31, false), (35, false), (39, false), (43, false), (47, false)] else
  bif i == 167 then [(32, false), (36, false), (40, false), (44, false), (48, false)] else
  []

noncomputable def databaseLLLLLRRLRR (i : Nat) : Clause :=
  bif i == 168 then [(33, false), (37, false), (41, false), (45, false), (49, false)] else
  bif i == 169 then [(34, false), (38, false), (42, false), (46, false), (50, false)] else
  bif i == 170 then [(35, false), (39, false), (43, false), (47, false), (51, false)] else
  bif i == 171 then [(36, false), (40, false), (44, false), (48, false), (52, false)] else
  bif i == 172 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  bif i == 173 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  bif i == 174 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  []

noncomputable def databaseLLLLLRRLR (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLLLRRLRL i else databaseLLLLLRRLRR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i.blt 162 then databaseLLLLLRRLL i else databaseLLLLLRRLR i

noncomputable def databaseLLLLLRRRLL (i : Nat) : Clause :=
  bif i == 175 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  bif i == 176 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  bif i == 177 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  bif i == 178 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  bif i == 179 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  bif i == 180 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  []

noncomputable def databaseLLLLLRRRLR (i : Nat) : Clause :=
  bif i == 181 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  bif i == 182 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  bif i == 183 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  bif i == 184 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  bif i == 185 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  bif i == 186 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  []

noncomputable def databaseLLLLLRRRL (i : Nat) : Clause :=
  bif i.blt 181 then databaseLLLLLRRRLL i else databaseLLLLLRRRLR i

noncomputable def databaseLLLLLRRRRL (i : Nat) : Clause :=
  bif i == 187 then [(15, false), (20, false), (25, false), (30, false), (35, false)] else
  bif i == 188 then [(16, false), (21, false), (26, false), (31, false), (36, false)] else
  bif i == 189 then [(17, false), (22, false), (27, false), (32, false), (37, false)] else
  bif i == 190 then [(18, false), (23, false), (28, false), (33, false), (38, false)] else
  bif i == 191 then [(19, false), (24, false), (29, false), (34, false), (39, false)] else
  bif i == 192 then [(20, false), (25, false), (30, false), (35, false), (40, false)] else
  []

noncomputable def databaseLLLLLRRRRR (i : Nat) : Clause :=
  bif i == 193 then [(21, false), (26, false), (31, false), (36, false), (41, false)] else
  bif i == 194 then [(22, false), (27, false), (32, false), (37, false), (42, false)] else
  bif i == 195 then [(23, false), (28, false), (33, false), (38, false), (43, false)] else
  bif i == 196 then [(24, false), (29, false), (34, false), (39, false), (44, false)] else
  bif i == 197 then [(25, false), (30, false), (35, false), (40, false), (45, false)] else
  bif i == 198 then [(26, false), (31, false), (36, false), (41, false), (46, false)] else
  bif i == 199 then [(27, false), (32, false), (37, false), (42, false), (47, false)] else
  []

noncomputable def databaseLLLLLRRRR (i : Nat) : Clause :=
  bif i.blt 193 then databaseLLLLLRRRRL i else databaseLLLLLRRRRR i

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i.blt 187 then databaseLLLLLRRRL i else databaseLLLLLRRRR i

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 175 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 150 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 100 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLLLL (i : Nat) : Clause :=
  bif i == 200 then [(28, false), (33, false), (38, false), (43, false), (48, false)] else
  bif i == 201 then [(29, false), (34, false), (39, false), (44, false), (49, false)] else
  bif i == 202 then [(30, false), (35, false), (40, false), (45, false), (50, false)] else
  bif i == 203 then [(31, false), (36, false), (41, false), (46, false), (51, false)] else
  bif i == 204 then [(32, false), (37, false), (42, false), (47, false), (52, false)] else
  bif i == 205 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  []

noncomputable def databaseLLLLRLLLLR (i : Nat) : Clause :=
  bif i == 206 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  bif i == 207 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  bif i == 208 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  bif i == 209 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  bif i == 210 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  bif i == 211 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  []

noncomputable def databaseLLLLRLLLL (i : Nat) : Clause :=
  bif i.blt 206 then databaseLLLLRLLLLL i else databaseLLLLRLLLLR i

noncomputable def databaseLLLLRLLLRL (i : Nat) : Clause :=
  bif i == 212 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  bif i == 213 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  bif i == 214 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  bif i == 215 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  bif i == 216 then [(11, false), (17, false), (23, false), (29, false), (35, false)] else
  bif i == 217 then [(12, false), (18, false), (24, false), (30, false), (36, false)] else
  []

noncomputable def databaseLLLLRLLLRR (i : Nat) : Clause :=
  bif i == 218 then [(13, false), (19, false), (25, false), (31, false), (37, false)] else
  bif i == 219 then [(14, false), (20, false), (26, false), (32, false), (38, false)] else
  bif i == 220 then [(15, false), (21, false), (27, false), (33, false), (39, false)] else
  bif i == 221 then [(16, false), (22, false), (28, false), (34, false), (40, false)] else
  bif i == 222 then [(17, false), (23, false), (29, false), (35, false), (41, false)] else
  bif i == 223 then [(18, false), (24, false), (30, false), (36, false), (42, false)] else
  bif i == 224 then [(19, false), (25, false), (31, false), (37, false), (43, false)] else
  []

noncomputable def databaseLLLLRLLLR (i : Nat) : Clause :=
  bif i.blt 218 then databaseLLLLRLLLRL i else databaseLLLLRLLLRR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i.blt 212 then databaseLLLLRLLLL i else databaseLLLLRLLLR i

noncomputable def databaseLLLLRLLRLL (i : Nat) : Clause :=
  bif i == 225 then [(20, false), (26, false), (32, false), (38, false), (44, false)] else
  bif i == 226 then [(21, false), (27, false), (33, false), (39, false), (45, false)] else
  bif i == 227 then [(22, false), (28, false), (34, false), (40, false), (46, false)] else
  bif i == 228 then [(23, false), (29, false), (35, false), (41, false), (47, false)] else
  bif i == 229 then [(24, false), (30, false), (36, false), (42, false), (48, false)] else
  bif i == 230 then [(25, false), (31, false), (37, false), (43, false), (49, false)] else
  []

noncomputable def databaseLLLLRLLRLR (i : Nat) : Clause :=
  bif i == 231 then [(26, false), (32, false), (38, false), (44, false), (50, false)] else
  bif i == 232 then [(27, false), (33, false), (39, false), (45, false), (51, false)] else
  bif i == 233 then [(28, false), (34, false), (40, false), (46, false), (52, false)] else
  bif i == 234 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  bif i == 235 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  bif i == 236 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  []

noncomputable def databaseLLLLRLLRL (i : Nat) : Clause :=
  bif i.blt 231 then databaseLLLLRLLRLL i else databaseLLLLRLLRLR i

noncomputable def databaseLLLLRLLRRL (i : Nat) : Clause :=
  bif i == 237 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  bif i == 238 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  bif i == 239 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  bif i == 240 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  bif i == 241 then [(7, false), (14, false), (21, false), (28, false), (35, false)] else
  bif i == 242 then [(8, false), (15, false), (22, false), (29, false), (36, false)] else
  []

noncomputable def databaseLLLLRLLRRR (i : Nat) : Clause :=
  bif i == 243 then [(9, false), (16, false), (23, false), (30, false), (37, false)] else
  bif i == 244 then [(10, false), (17, false), (24, false), (31, false), (38, false)] else
  bif i == 245 then [(11, false), (18, false), (25, false), (32, false), (39, false)] else
  bif i == 246 then [(12, false), (19, false), (26, false), (33, false), (40, false)] else
  bif i == 247 then [(13, false), (20, false), (27, false), (34, false), (41, false)] else
  bif i == 248 then [(14, false), (21, false), (28, false), (35, false), (42, false)] else
  bif i == 249 then [(15, false), (22, false), (29, false), (36, false), (43, false)] else
  []

noncomputable def databaseLLLLRLLRR (i : Nat) : Clause :=
  bif i.blt 243 then databaseLLLLRLLRRL i else databaseLLLLRLLRRR i

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i.blt 237 then databaseLLLLRLLRL i else databaseLLLLRLLRR i

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 225 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRLLL (i : Nat) : Clause :=
  bif i == 250 then [(16, false), (23, false), (30, false), (37, false), (44, false)] else
  bif i == 251 then [(17, false), (24, false), (31, false), (38, false), (45, false)] else
  bif i == 252 then [(18, false), (25, false), (32, false), (39, false), (46, false)] else
  bif i == 253 then [(19, false), (26, false), (33, false), (40, false), (47, false)] else
  bif i == 254 then [(20, false), (27, false), (34, false), (41, false), (48, false)] else
  bif i == 255 then [(21, false), (28, false), (35, false), (42, false), (49, false)] else
  []

noncomputable def databaseLLLLRLRLLR (i : Nat) : Clause :=
  bif i == 256 then [(22, false), (29, false), (36, false), (43, false), (50, false)] else
  bif i == 257 then [(23, false), (30, false), (37, false), (44, false), (51, false)] else
  bif i == 258 then [(24, false), (31, false), (38, false), (45, false), (52, false)] else
  bif i == 259 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  bif i == 260 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  bif i == 261 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  []

noncomputable def databaseLLLLRLRLL (i : Nat) : Clause :=
  bif i.blt 256 then databaseLLLLRLRLLL i else databaseLLLLRLRLLR i

noncomputable def databaseLLLLRLRLRL (i : Nat) : Clause :=
  bif i == 262 then [(3, false), (11, false), (19, false), (27, false), (35, false)] else
  bif i == 263 then [(4, false), (12, false), (20, false), (28, false), (36, false)] else
  bif i == 264 then [(5, false), (13, false), (21, false), (29, false), (37, false)] else
  bif i == 265 then [(6, false), (14, false), (22, false), (30, false), (38, false)] else
  bif i == 266 then [(7, false), (15, false), (23, false), (31, false), (39, false)] else
  bif i == 267 then [(8, false), (16, false), (24, false), (32, false), (40, false)] else
  []

noncomputable def databaseLLLLRLRLRR (i : Nat) : Clause :=
  bif i == 268 then [(9, false), (17, false), (25, false), (33, false), (41, false)] else
  bif i == 269 then [(10, false), (18, false), (26, false), (34, false), (42, false)] else
  bif i == 270 then [(11, false), (19, false), (27, false), (35, false), (43, false)] else
  bif i == 271 then [(12, false), (20, false), (28, false), (36, false), (44, false)] else
  bif i == 272 then [(13, false), (21, false), (29, false), (37, false), (45, false)] else
  bif i == 273 then [(14, false), (22, false), (30, false), (38, false), (46, false)] else
  bif i == 274 then [(15, false), (23, false), (31, false), (39, false), (47, false)] else
  []

noncomputable def databaseLLLLRLRLR (i : Nat) : Clause :=
  bif i.blt 268 then databaseLLLLRLRLRL i else databaseLLLLRLRLRR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i.blt 262 then databaseLLLLRLRLL i else databaseLLLLRLRLR i

noncomputable def databaseLLLLRLRRLL (i : Nat) : Clause :=
  bif i == 275 then [(16, false), (24, false), (32, false), (40, false), (48, false)] else
  bif i == 276 then [(17, false), (25, false), (33, false), (41, false), (49, false)] else
  bif i == 277 then [(18, false), (26, false), (34, false), (42, false), (50, false)] else
  bif i == 278 then [(19, false), (27, false), (35, false), (43, false), (51, false)] else
  bif i == 279 then [(20, false), (28, false), (36, false), (44, false), (52, false)] else
  bif i == 280 then [(0, false), (9, false), (18, false), (27, false), (36, false)] else
  []

noncomputable def databaseLLLLRLRRLR (i : Nat) : Clause :=
  bif i == 281 then [(1, false), (10, false), (19, false), (28, false), (37, false)] else
  bif i == 282 then [(2, false), (11, false), (20, false), (29, false), (38, false)] else
  bif i == 283 then [(3, false), (12, false), (21, false), (30, false), (39, false)] else
  bif i == 284 then [(4, false), (13, false), (22, false), (31, false), (40, false)] else
  bif i == 285 then [(5, false), (14, false), (23, false), (32, false), (41, false)] else
  bif i == 286 then [(6, false), (15, false), (24, false), (33, false), (42, false)] else
  []

noncomputable def databaseLLLLRLRRL (i : Nat) : Clause :=
  bif i.blt 281 then databaseLLLLRLRRLL i else databaseLLLLRLRRLR i

noncomputable def databaseLLLLRLRRRL (i : Nat) : Clause :=
  bif i == 287 then [(7, false), (16, false), (25, false), (34, false), (43, false)] else
  bif i == 288 then [(8, false), (17, false), (26, false), (35, false), (44, false)] else
  bif i == 289 then [(9, false), (18, false), (27, false), (36, false), (45, false)] else
  bif i == 290 then [(10, false), (19, false), (28, false), (37, false), (46, false)] else
  bif i == 291 then [(11, false), (20, false), (29, false), (38, false), (47, false)] else
  bif i == 292 then [(12, false), (21, false), (30, false), (39, false), (48, false)] else
  []

noncomputable def databaseLLLLRLRRRR (i : Nat) : Clause :=
  bif i == 293 then [(13, false), (22, false), (31, false), (40, false), (49, false)] else
  bif i == 294 then [(14, false), (23, false), (32, false), (41, false), (50, false)] else
  bif i == 295 then [(15, false), (24, false), (33, false), (42, false), (51, false)] else
  bif i == 296 then [(16, false), (25, false), (34, false), (43, false), (52, false)] else
  bif i == 297 then [(0, false), (10, false), (20, false), (30, false), (40, false)] else
  bif i == 298 then [(1, false), (11, false), (21, false), (31, false), (41, false)] else
  bif i == 299 then [(2, false), (12, false), (22, false), (32, false), (42, false)] else
  []

noncomputable def databaseLLLLRLRRR (i : Nat) : Clause :=
  bif i.blt 293 then databaseLLLLRLRRRL i else databaseLLLLRLRRRR i

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i.blt 287 then databaseLLLLRLRRL i else databaseLLLLRLRRR i

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 275 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 250 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLLLL (i : Nat) : Clause :=
  bif i == 300 then [(3, false), (13, false), (23, false), (33, false), (43, false)] else
  bif i == 301 then [(4, false), (14, false), (24, false), (34, false), (44, false)] else
  bif i == 302 then [(5, false), (15, false), (25, false), (35, false), (45, false)] else
  bif i == 303 then [(6, false), (16, false), (26, false), (36, false), (46, false)] else
  bif i == 304 then [(7, false), (17, false), (27, false), (37, false), (47, false)] else
  bif i == 305 then [(8, false), (18, false), (28, false), (38, false), (48, false)] else
  []

noncomputable def databaseLLLLRRLLLR (i : Nat) : Clause :=
  bif i == 306 then [(9, false), (19, false), (29, false), (39, false), (49, false)] else
  bif i == 307 then [(10, false), (20, false), (30, false), (40, false), (50, false)] else
  bif i == 308 then [(11, false), (21, false), (31, false), (41, false), (51, false)] else
  bif i == 309 then [(12, false), (22, false), (32, false), (42, false), (52, false)] else
  bif i == 310 then [(0, false), (11, false), (22, false), (33, false), (44, false)] else
  bif i == 311 then [(1, false), (12, false), (23, false), (34, false), (45, false)] else
  []

noncomputable def databaseLLLLRRLLL (i : Nat) : Clause :=
  bif i.blt 306 then databaseLLLLRRLLLL i else databaseLLLLRRLLLR i

noncomputable def databaseLLLLRRLLRL (i : Nat) : Clause :=
  bif i == 312 then [(2, false), (13, false), (24, false), (35, false), (46, false)] else
  bif i == 313 then [(3, false), (14, false), (25, false), (36, false), (47, false)] else
  bif i == 314 then [(4, false), (15, false), (26, false), (37, false), (48, false)] else
  bif i == 315 then [(5, false), (16, false), (27, false), (38, false), (49, false)] else
  bif i == 316 then [(6, false), (17, false), (28, false), (39, false), (50, false)] else
  bif i == 317 then [(7, false), (18, false), (29, false), (40, false), (51, false)] else
  []

noncomputable def databaseLLLLRRLLRR (i : Nat) : Clause :=
  bif i == 318 then [(8, false), (19, false), (30, false), (41, false), (52, false)] else
  bif i == 319 then [(0, false), (12, false), (24, false), (36, false), (48, false)] else
  bif i == 320 then [(1, false), (13, false), (25, false), (37, false), (49, false)] else
  bif i == 321 then [(2, false), (14, false), (26, false), (38, false), (50, false)] else
  bif i == 322 then [(3, false), (15, false), (27, false), (39, false), (51, false)] else
  bif i == 323 then [(4, false), (16, false), (28, false), (40, false), (52, false)] else
  bif i == 324 then [(0, false), (13, false), (26, false), (39, false), (52, false)] else
  []

noncomputable def databaseLLLLRRLLR (i : Nat) : Clause :=
  bif i.blt 318 then databaseLLLLRRLLRL i else databaseLLLLRRLLRR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLLLRRLLL i else databaseLLLLRRLLR i

noncomputable def databaseLLLLRRLRLL (i : Nat) : Clause :=
  bif i == 325 then [(2, true), (53, true)] else
  bif i == 326 then [(1, true), (53, true)] else
  bif i == 327 then [(1, true), (2, true), (54, true)] else
  bif i == 328 then [(53, false), (55, true)] else
  bif i == 329 then [(54, false), (56, true)] else
  bif i == 330 then [(0, true), (55, true)] else
  []

noncomputable def databaseLLLLRRLRLR (i : Nat) : Clause :=
  bif i == 331 then [(0, true), (53, false), (56, true)] else
  bif i == 332 then [(0, true), (54, false), (57, true)] else
  bif i == 333 then [(5, true), (58, true)] else
  bif i == 334 then [(4, true), (58, true)] else
  bif i == 335 then [(4, true), (5, true), (59, true)] else
  bif i == 336 then [(58, false), (60, true)] else
  []

noncomputable def databaseLLLLRRLRL (i : Nat) : Clause :=
  bif i.blt 331 then databaseLLLLRRLRLL i else databaseLLLLRRLRLR i

noncomputable def databaseLLLLRRLRRL (i : Nat) : Clause :=
  bif i == 337 then [(59, false), (61, true)] else
  bif i == 338 then [(3, true), (60, true)] else
  bif i == 339 then [(3, true), (58, false), (61, true)] else
  bif i == 340 then [(3, true), (59, false), (62, true)] else
  bif i == 341 then [(60, false), (63, true)] else
  bif i == 342 then [(61, false), (64, true)] else
  []

noncomputable def databaseLLLLRRLRRR (i : Nat) : Clause :=
  bif i == 343 then [(62, false), (65, true)] else
  bif i == 344 then [(55, false), (63, true)] else
  bif i == 345 then [(55, false), (60, false), (64, true)] else
  bif i == 346 then [(55, false), (61, false), (65, true)] else
  bif i == 347 then [(55, false), (62, false), (66, true)] else
  bif i == 348 then [(56, false), (64, true)] else
  bif i == 349 then [(56, false), (60, false), (65, true)] else
  []

noncomputable def databaseLLLLRRLRR (i : Nat) : Clause :=
  bif i.blt 343 then databaseLLLLRRLRRL i else databaseLLLLRRLRRR i

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i.blt 337 then databaseLLLLRRLRL i else databaseLLLLRRLRR i

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 325 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRLLL (i : Nat) : Clause :=
  bif i == 350 then [(56, false), (61, false), (66, true)] else
  bif i == 351 then [(56, false), (62, false), (67, true)] else
  bif i == 352 then [(57, false), (65, true)] else
  bif i == 353 then [(57, false), (60, false), (66, true)] else
  bif i == 354 then [(57, false), (61, false), (67, true)] else
  bif i == 355 then [(57, false), (62, false), (68, true)] else
  []

noncomputable def databaseLLLLRRRLLR (i : Nat) : Clause :=
  bif i == 356 then [(8, true), (69, true)] else
  bif i == 357 then [(7, true), (69, true)] else
  bif i == 358 then [(7, true), (8, true), (70, true)] else
  bif i == 359 then [(69, false), (71, true)] else
  bif i == 360 then [(70, false), (72, true)] else
  bif i == 361 then [(6, true), (71, true)] else
  []

noncomputable def databaseLLLLRRRLL (i : Nat) : Clause :=
  bif i.blt 356 then databaseLLLLRRRLLL i else databaseLLLLRRRLLR i

noncomputable def databaseLLLLRRRLRL (i : Nat) : Clause :=
  bif i == 362 then [(6, true), (69, false), (72, true)] else
  bif i == 363 then [(6, true), (70, false), (73, true)] else
  bif i == 364 then [(10, true), (74, true)] else
  bif i == 365 then [(9, true), (74, true)] else
  bif i == 366 then [(9, true), (10, true), (75, true)] else
  bif i == 367 then [(12, true), (76, true)] else
  []

noncomputable def databaseLLLLRRRLRR (i : Nat) : Clause :=
  bif i == 368 then [(11, true), (76, true)] else
  bif i == 369 then [(11, true), (12, true), (77, true)] else
  bif i == 370 then [(76, false), (78, true)] else
  bif i == 371 then [(77, false), (79, true)] else
  bif i == 372 then [(74, false), (78, true)] else
  bif i == 373 then [(74, false), (76, false), (79, true)] else
  bif i == 374 then [(74, false), (77, false), (80, true)] else
  []

noncomputable def databaseLLLLRRRLR (i : Nat) : Clause :=
  bif i.blt 368 then databaseLLLLRRRLRL i else databaseLLLLRRRLRR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i.blt 362 then databaseLLLLRRRLL i else databaseLLLLRRRLR i

noncomputable def databaseLLLLRRRRLL (i : Nat) : Clause :=
  bif i == 375 then [(75, false), (79, true)] else
  bif i == 376 then [(75, false), (76, false), (80, true)] else
  bif i == 377 then [(75, false), (77, false), (81, true)] else
  bif i == 378 then [(78, false), (82, true)] else
  bif i == 379 then [(79, false), (83, true)] else
  bif i == 380 then [(80, false), (84, true)] else
  []

noncomputable def databaseLLLLRRRRLR (i : Nat) : Clause :=
  bif i == 381 then [(81, false), (85, true)] else
  bif i == 382 then [(71, false), (82, true)] else
  bif i == 383 then [(71, false), (78, false), (83, true)] else
  bif i == 384 then [(71, false), (79, false), (84, true)] else
  bif i == 385 then [(71, false), (80, false), (85, true)] else
  bif i == 386 then [(71, false), (81, false), (86, true)] else
  bif i == 387 then [(72, false), (83, true)] else
  []

noncomputable def databaseLLLLRRRRL (i : Nat) : Clause :=
  bif i.blt 381 then databaseLLLLRRRRLL i else databaseLLLLRRRRLR i

noncomputable def databaseLLLLRRRRRL (i : Nat) : Clause :=
  bif i == 388 then [(72, false), (78, false), (84, true)] else
  bif i == 389 then [(72, false), (79, false), (85, true)] else
  bif i == 390 then [(72, false), (80, false), (86, true)] else
  bif i == 391 then [(72, false), (81, false), (87, true)] else
  bif i == 392 then [(73, false), (84, true)] else
  bif i == 393 then [(73, false), (78, false), (85, true)] else
  []

noncomputable def databaseLLLLRRRRRR (i : Nat) : Clause :=
  bif i == 394 then [(73, false), (79, false), (86, true)] else
  bif i == 395 then [(73, false), (80, false), (87, true)] else
  bif i == 396 then [(73, false), (81, false), (88, true)] else
  bif i == 397 then [(82, false), (89, true)] else
  bif i == 398 then [(83, false), (90, true)] else
  bif i == 399 then [(84, false), (91, true)] else
  bif i == 400 then [(85, false), (92, true)] else
  []

noncomputable def databaseLLLLRRRRR (i : Nat) : Clause :=
  bif i.blt 394 then databaseLLLLRRRRRL i else databaseLLLLRRRRRR i

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i.blt 388 then databaseLLLLRRRRL i else databaseLLLLRRRRR i

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  bif i.blt 375 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  bif i.blt 350 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  bif i.blt 300 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLLLL (i : Nat) : Clause :=
  bif i == 401 then [(86, false), (93, true)] else
  bif i == 402 then [(87, false), (94, true)] else
  bif i == 403 then [(88, false), (95, true)] else
  bif i == 404 then [(63, false), (89, true)] else
  bif i == 405 then [(63, false), (82, false), (90, true)] else
  bif i == 406 then [(63, false), (83, false), (91, true)] else
  []

noncomputable def databaseLLLRLLLLLR (i : Nat) : Clause :=
  bif i == 407 then [(63, false), (84, false), (92, true)] else
  bif i == 408 then [(63, false), (85, false), (93, true)] else
  bif i == 409 then [(63, false), (86, false), (94, true)] else
  bif i == 410 then [(63, false), (87, false), (95, true)] else
  bif i == 411 then [(63, false), (88, false), (96, true)] else
  bif i == 412 then [(64, false), (90, true)] else
  []

noncomputable def databaseLLLRLLLLL (i : Nat) : Clause :=
  bif i.blt 407 then databaseLLLRLLLLLL i else databaseLLLRLLLLLR i

noncomputable def databaseLLLRLLLLRL (i : Nat) : Clause :=
  bif i == 413 then [(64, false), (82, false), (91, true)] else
  bif i == 414 then [(64, false), (83, false), (92, true)] else
  bif i == 415 then [(64, false), (84, false), (93, true)] else
  bif i == 416 then [(64, false), (85, false), (94, true)] else
  bif i == 417 then [(64, false), (86, false), (95, true)] else
  bif i == 418 then [(64, false), (87, false), (96, true)] else
  []

noncomputable def databaseLLLRLLLLRR (i : Nat) : Clause :=
  bif i == 419 then [(64, false), (88, false), (97, true)] else
  bif i == 420 then [(65, false), (91, true)] else
  bif i == 421 then [(65, false), (82, false), (92, true)] else
  bif i == 422 then [(65, false), (83, false), (93, true)] else
  bif i == 423 then [(65, false), (84, false), (94, true)] else
  bif i == 424 then [(65, false), (85, false), (95, true)] else
  bif i == 425 then [(65, false), (86, false), (96, true)] else
  []

noncomputable def databaseLLLRLLLLR (i : Nat) : Clause :=
  bif i.blt 419 then databaseLLLRLLLLRL i else databaseLLLRLLLLRR i

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  bif i.blt 413 then databaseLLLRLLLLL i else databaseLLLRLLLLR i

noncomputable def databaseLLLRLLLRLL (i : Nat) : Clause :=
  bif i == 426 then [(65, false), (87, false), (97, true)] else
  bif i == 427 then [(65, false), (88, false), (98, true)] else
  bif i == 428 then [(66, false), (92, true)] else
  bif i == 429 then [(66, false), (82, false), (93, true)] else
  bif i == 430 then [(66, false), (83, false), (94, true)] else
  bif i == 431 then [(66, false), (84, false), (95, true)] else
  []

noncomputable def databaseLLLRLLLRLR (i : Nat) : Clause :=
  bif i == 432 then [(66, false), (85, false), (96, true)] else
  bif i == 433 then [(66, false), (86, false), (97, true)] else
  bif i == 434 then [(66, false), (87, false), (98, true)] else
  bif i == 435 then [(66, false), (88, false), (99, true)] else
  bif i == 436 then [(67, false), (93, true)] else
  bif i == 437 then [(67, false), (82, false), (94, true)] else
  []

noncomputable def databaseLLLRLLLRL (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLLRLLLRLL i else databaseLLLRLLLRLR i

noncomputable def databaseLLLRLLLRRL (i : Nat) : Clause :=
  bif i == 438 then [(67, false), (83, false), (95, true)] else
  bif i == 439 then [(67, false), (84, false), (96, true)] else
  bif i == 440 then [(67, false), (85, false), (97, true)] else
  bif i == 441 then [(67, false), (86, false), (98, true)] else
  bif i == 442 then [(67, false), (87, false), (99, true)] else
  bif i == 443 then [(67, false), (88, false), (100, true)] else
  []

noncomputable def databaseLLLRLLLRRR (i : Nat) : Clause :=
  bif i == 444 then [(68, false), (94, true)] else
  bif i == 445 then [(68, false), (82, false), (95, true)] else
  bif i == 446 then [(68, false), (83, false), (96, true)] else
  bif i == 447 then [(68, false), (84, false), (97, true)] else
  bif i == 448 then [(68, false), (85, false), (98, true)] else
  bif i == 449 then [(68, false), (86, false), (99, true)] else
  bif i == 450 then [(68, false), (87, false), (100, true)] else
  []

noncomputable def databaseLLLRLLLRR (i : Nat) : Clause :=
  bif i.blt 444 then databaseLLLRLLLRRL i else databaseLLLRLLLRRR i

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i.blt 438 then databaseLLLRLLLRL i else databaseLLLRLLLRR i

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 426 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRLLL (i : Nat) : Clause :=
  bif i == 451 then [(68, false), (88, false), (101, true)] else
  bif i == 452 then [(15, true), (102, true)] else
  bif i == 453 then [(14, true), (102, true)] else
  bif i == 454 then [(14, true), (15, true), (103, true)] else
  bif i == 455 then [(102, false), (104, true)] else
  bif i == 456 then [(103, false), (105, true)] else
  []

noncomputable def databaseLLLRLLRLLR (i : Nat) : Clause :=
  bif i == 457 then [(13, true), (104, true)] else
  bif i == 458 then [(13, true), (102, false), (105, true)] else
  bif i == 459 then [(13, true), (103, false), (106, true)] else
  bif i == 460 then [(18, true), (107, true)] else
  bif i == 461 then [(17, true), (107, true)] else
  bif i == 462 then [(17, true), (18, true), (108, true)] else
  []

noncomputable def databaseLLLRLLRLL (i : Nat) : Clause :=
  bif i.blt 457 then databaseLLLRLLRLLL i else databaseLLLRLLRLLR i

noncomputable def databaseLLLRLLRLRL (i : Nat) : Clause :=
  bif i == 463 then [(107, false), (109, true)] else
  bif i == 464 then [(108, false), (110, true)] else
  bif i == 465 then [(16, true), (109, true)] else
  bif i == 466 then [(16, true), (107, false), (110, true)] else
  bif i == 467 then [(16, true), (108, false), (111, true)] else
  bif i == 468 then [(109, false), (112, true)] else
  []

noncomputable def databaseLLLRLLRLRR (i : Nat) : Clause :=
  bif i == 469 then [(110, false), (113, true)] else
  bif i == 470 then [(111, false), (114, true)] else
  bif i == 471 then [(104, false), (112, true)] else
  bif i == 472 then [(104, false), (109, false), (113, true)] else
  bif i == 473 then [(104, false), (110, false), (114, true)] else
  bif i == 474 then [(104, false), (111, false), (115, true)] else
  bif i == 475 then [(105, false), (113, true)] else
  []

noncomputable def databaseLLLRLLRLR (i : Nat) : Clause :=
  bif i.blt 469 then databaseLLLRLLRLRL i else databaseLLLRLLRLRR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i.blt 463 then databaseLLLRLLRLL i else databaseLLLRLLRLR i

noncomputable def databaseLLLRLLRRLL (i : Nat) : Clause :=
  bif i == 476 then [(105, false), (109, false), (114, true)] else
  bif i == 477 then [(105, false), (110, false), (115, true)] else
  bif i == 478 then [(105, false), (111, false), (116, true)] else
  bif i == 479 then [(106, false), (114, true)] else
  bif i == 480 then [(106, false), (109, false), (115, true)] else
  bif i == 481 then [(106, false), (110, false), (116, true)] else
  []

noncomputable def databaseLLLRLLRRLR (i : Nat) : Clause :=
  bif i == 482 then [(106, false), (111, false), (117, true)] else
  bif i == 483 then [(21, true), (118, true)] else
  bif i == 484 then [(20, true), (118, true)] else
  bif i == 485 then [(20, true), (21, true), (119, true)] else
  bif i == 486 then [(118, false), (120, true)] else
  bif i == 487 then [(119, false), (121, true)] else
  []

noncomputable def databaseLLLRLLRRL (i : Nat) : Clause :=
  bif i.blt 482 then databaseLLLRLLRRLL i else databaseLLLRLLRRLR i

noncomputable def databaseLLLRLLRRRL (i : Nat) : Clause :=
  bif i == 488 then [(19, true), (120, true)] else
  bif i == 489 then [(19, true), (118, false), (121, true)] else
  bif i == 490 then [(19, true), (119, false), (122, true)] else
  bif i == 491 then [(23, true), (123, true)] else
  bif i == 492 then [(22, true), (123, true)] else
  bif i == 493 then [(22, true), (23, true), (124, true)] else
  []

noncomputable def databaseLLLRLLRRRR (i : Nat) : Clause :=
  bif i == 494 then [(25, true), (125, true)] else
  bif i == 495 then [(24, true), (125, true)] else
  bif i == 496 then [(24, true), (25, true), (126, true)] else
  bif i == 497 then [(125, false), (127, true)] else
  bif i == 498 then [(126, false), (128, true)] else
  bif i == 499 then [(123, false), (127, true)] else
  bif i == 500 then [(123, false), (125, false), (128, true)] else
  []

noncomputable def databaseLLLRLLRRR (i : Nat) : Clause :=
  bif i.blt 494 then databaseLLLRLLRRRL i else databaseLLLRLLRRRR i

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLLRLLRRL i else databaseLLLRLLRRR i

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 476 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 451 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLLLL (i : Nat) : Clause :=
  bif i == 501 then [(123, false), (126, false), (129, true)] else
  bif i == 502 then [(124, false), (128, true)] else
  bif i == 503 then [(124, false), (125, false), (129, true)] else
  bif i == 504 then [(124, false), (126, false), (130, true)] else
  bif i == 505 then [(127, false), (131, true)] else
  bif i == 506 then [(128, false), (132, true)] else
  []

noncomputable def databaseLLLRLRLLLR (i : Nat) : Clause :=
  bif i == 507 then [(129, false), (133, true)] else
  bif i == 508 then [(130, false), (134, true)] else
  bif i == 509 then [(120, false), (131, true)] else
  bif i == 510 then [(120, false), (127, false), (132, true)] else
  bif i == 511 then [(120, false), (128, false), (133, true)] else
  bif i == 512 then [(120, false), (129, false), (134, true)] else
  []

noncomputable def databaseLLLRLRLLL (i : Nat) : Clause :=
  bif i.blt 507 then databaseLLLRLRLLLL i else databaseLLLRLRLLLR i

noncomputable def databaseLLLRLRLLRL (i : Nat) : Clause :=
  bif i == 513 then [(120, false), (130, false), (135, true)] else
  bif i == 514 then [(121, false), (132, true)] else
  bif i == 515 then [(121, false), (127, false), (133, true)] else
  bif i == 516 then [(121, false), (128, false), (134, true)] else
  bif i == 517 then [(121, false), (129, false), (135, true)] else
  bif i == 518 then [(121, false), (130, false), (136, true)] else
  []

noncomputable def databaseLLLRLRLLRR (i : Nat) : Clause :=
  bif i == 519 then [(122, false), (133, true)] else
  bif i == 520 then [(122, false), (127, false), (134, true)] else
  bif i == 521 then [(122, false), (128, false), (135, true)] else
  bif i == 522 then [(122, false), (129, false), (136, true)] else
  bif i == 523 then [(122, false), (130, false), (137, true)] else
  bif i == 524 then [(131, false), (138, true)] else
  bif i == 525 then [(132, false), (139, true)] else
  []

noncomputable def databaseLLLRLRLLR (i : Nat) : Clause :=
  bif i.blt 519 then databaseLLLRLRLLRL i else databaseLLLRLRLLRR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i.blt 513 then databaseLLLRLRLLL i else databaseLLLRLRLLR i

noncomputable def databaseLLLRLRLRLL (i : Nat) : Clause :=
  bif i == 526 then [(133, false), (140, true)] else
  bif i == 527 then [(134, false), (141, true)] else
  bif i == 528 then [(135, false), (142, true)] else
  bif i == 529 then [(136, false), (143, true)] else
  bif i == 530 then [(137, false), (144, true)] else
  bif i == 531 then [(112, false), (138, true)] else
  []

noncomputable def databaseLLLRLRLRLR (i : Nat) : Clause :=
  bif i == 532 then [(112, false), (131, false), (139, true)] else
  bif i == 533 then [(112, false), (132, false), (140, true)] else
  bif i == 534 then [(112, false), (133, false), (141, true)] else
  bif i == 535 then [(112, false), (134, false), (142, true)] else
  bif i == 536 then [(112, false), (135, false), (143, true)] else
  bif i == 537 then [(112, false), (136, false), (144, true)] else
  []

noncomputable def databaseLLLRLRLRL (i : Nat) : Clause :=
  bif i.blt 532 then databaseLLLRLRLRLL i else databaseLLLRLRLRLR i

noncomputable def databaseLLLRLRLRRL (i : Nat) : Clause :=
  bif i == 538 then [(112, false), (137, false), (145, true)] else
  bif i == 539 then [(113, false), (139, true)] else
  bif i == 540 then [(113, false), (131, false), (140, true)] else
  bif i == 541 then [(113, false), (132, false), (141, true)] else
  bif i == 542 then [(113, false), (133, false), (142, true)] else
  bif i == 543 then [(113, false), (134, false), (143, true)] else
  []

noncomputable def databaseLLLRLRLRRR (i : Nat) : Clause :=
  bif i == 544 then [(113, false), (135, false), (144, true)] else
  bif i == 545 then [(113, false), (136, false), (145, true)] else
  bif i == 546 then [(113, false), (137, false), (146, true)] else
  bif i == 547 then [(114, false), (140, true)] else
  bif i == 548 then [(114, false), (131, false), (141, true)] else
  bif i == 549 then [(114, false), (132, false), (142, true)] else
  bif i == 550 then [(114, false), (133, false), (143, true)] else
  []

noncomputable def databaseLLLRLRLRR (i : Nat) : Clause :=
  bif i.blt 544 then databaseLLLRLRLRRL i else databaseLLLRLRLRRR i

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i.blt 538 then databaseLLLRLRLRL i else databaseLLLRLRLRR i

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 526 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRLLL (i : Nat) : Clause :=
  bif i == 551 then [(114, false), (134, false), (144, true)] else
  bif i == 552 then [(114, false), (135, false), (145, true)] else
  bif i == 553 then [(114, false), (136, false), (146, true)] else
  bif i == 554 then [(114, false), (137, false), (147, true)] else
  bif i == 555 then [(115, false), (141, true)] else
  bif i == 556 then [(115, false), (131, false), (142, true)] else
  []

noncomputable def databaseLLLRLRRLLR (i : Nat) : Clause :=
  bif i == 557 then [(115, false), (132, false), (143, true)] else
  bif i == 558 then [(115, false), (133, false), (144, true)] else
  bif i == 559 then [(115, false), (134, false), (145, true)] else
  bif i == 560 then [(115, false), (135, false), (146, true)] else
  bif i == 561 then [(115, false), (136, false), (147, true)] else
  bif i == 562 then [(115, false), (137, false), (148, true)] else
  []

noncomputable def databaseLLLRLRRLL (i : Nat) : Clause :=
  bif i.blt 557 then databaseLLLRLRRLLL i else databaseLLLRLRRLLR i

noncomputable def databaseLLLRLRRLRL (i : Nat) : Clause :=
  bif i == 563 then [(116, false), (142, true)] else
  bif i == 564 then [(116, false), (131, false), (143, true)] else
  bif i == 565 then [(116, false), (132, false), (144, true)] else
  bif i == 566 then [(116, false), (133, false), (145, true)] else
  bif i == 567 then [(116, false), (134, false), (146, true)] else
  bif i == 568 then [(116, false), (135, false), (147, true)] else
  []

noncomputable def databaseLLLRLRRLRR (i : Nat) : Clause :=
  bif i == 569 then [(116, false), (136, false), (148, true)] else
  bif i == 570 then [(116, false), (137, false), (149, true)] else
  bif i == 571 then [(117, false), (143, true)] else
  bif i == 572 then [(117, false), (131, false), (144, true)] else
  bif i == 573 then [(117, false), (132, false), (145, true)] else
  bif i == 574 then [(117, false), (133, false), (146, true)] else
  bif i == 575 then [(117, false), (134, false), (147, true)] else
  []

noncomputable def databaseLLLRLRRLR (i : Nat) : Clause :=
  bif i.blt 569 then databaseLLLRLRRLRL i else databaseLLLRLRRLRR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i.blt 563 then databaseLLLRLRRLL i else databaseLLLRLRRLR i

noncomputable def databaseLLLRLRRRLL (i : Nat) : Clause :=
  bif i == 576 then [(117, false), (135, false), (148, true)] else
  bif i == 577 then [(117, false), (136, false), (149, true)] else
  bif i == 578 then [(117, false), (137, false), (150, true)] else
  bif i == 579 then [(138, false), (151, true)] else
  bif i == 580 then [(139, false), (152, true)] else
  bif i == 581 then [(140, false), (153, true)] else
  []

noncomputable def databaseLLLRLRRRLR (i : Nat) : Clause :=
  bif i == 582 then [(141, false), (154, true)] else
  bif i == 583 then [(142, false), (155, true)] else
  bif i == 584 then [(143, false), (156, true)] else
  bif i == 585 then [(144, false), (157, true)] else
  bif i == 586 then [(145, false), (158, true)] else
  bif i == 587 then [(146, false), (159, true)] else
  bif i == 588 then [(147, false), (160, true)] else
  []

noncomputable def databaseLLLRLRRRL (i : Nat) : Clause :=
  bif i.blt 582 then databaseLLLRLRRRLL i else databaseLLLRLRRRLR i

noncomputable def databaseLLLRLRRRRL (i : Nat) : Clause :=
  bif i == 589 then [(148, false), (161, true)] else
  bif i == 590 then [(149, false), (162, true)] else
  bif i == 591 then [(150, false), (163, true)] else
  bif i == 592 then [(89, false), (151, true)] else
  bif i == 593 then [(89, false), (138, false), (152, true)] else
  bif i == 594 then [(89, false), (139, false), (153, true)] else
  []

noncomputable def databaseLLLRLRRRRR (i : Nat) : Clause :=
  bif i == 595 then [(89, false), (140, false), (154, true)] else
  bif i == 596 then [(89, false), (141, false), (155, true)] else
  bif i == 597 then [(89, false), (142, false), (156, true)] else
  bif i == 598 then [(89, false), (143, false), (157, true)] else
  bif i == 599 then [(89, false), (144, false), (158, true)] else
  bif i == 600 then [(89, false), (145, false), (159, true)] else
  bif i == 601 then [(89, false), (146, false), (160, true)] else
  []

noncomputable def databaseLLLRLRRRR (i : Nat) : Clause :=
  bif i.blt 595 then databaseLLLRLRRRRL i else databaseLLLRLRRRRR i

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i.blt 589 then databaseLLLRLRRRL i else databaseLLLRLRRRR i

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 576 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 551 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 501 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLLLL (i : Nat) : Clause :=
  bif i == 602 then [(89, false), (147, false), (161, true)] else
  bif i == 603 then [(89, false), (148, false), (162, true)] else
  bif i == 604 then [(89, false), (149, false), (163, true)] else
  bif i == 605 then [(89, false), (150, false), (164, true)] else
  bif i == 606 then [(90, false), (152, true)] else
  bif i == 607 then [(90, false), (138, false), (153, true)] else
  []

noncomputable def databaseLLLRRLLLLR (i : Nat) : Clause :=
  bif i == 608 then [(90, false), (139, false), (154, true)] else
  bif i == 609 then [(90, false), (140, false), (155, true)] else
  bif i == 610 then [(90, false), (141, false), (156, true)] else
  bif i == 611 then [(90, false), (142, false), (157, true)] else
  bif i == 612 then [(90, false), (143, false), (158, true)] else
  bif i == 613 then [(90, false), (144, false), (159, true)] else
  []

noncomputable def databaseLLLRRLLLL (i : Nat) : Clause :=
  bif i.blt 608 then databaseLLLRRLLLLL i else databaseLLLRRLLLLR i

noncomputable def databaseLLLRRLLLRL (i : Nat) : Clause :=
  bif i == 614 then [(90, false), (145, false), (160, true)] else
  bif i == 615 then [(90, false), (146, false), (161, true)] else
  bif i == 616 then [(90, false), (147, false), (162, true)] else
  bif i == 617 then [(90, false), (148, false), (163, true)] else
  bif i == 618 then [(90, false), (149, false), (164, true)] else
  bif i == 619 then [(90, false), (150, false), (165, true)] else
  []

noncomputable def databaseLLLRRLLLRR (i : Nat) : Clause :=
  bif i == 620 then [(91, false), (153, true)] else
  bif i == 621 then [(91, false), (138, false), (154, true)] else
  bif i == 622 then [(91, false), (139, false), (155, true)] else
  bif i == 623 then [(91, false), (140, false), (156, true)] else
  bif i == 624 then [(91, false), (141, false), (157, true)] else
  bif i == 625 then [(91, false), (142, false), (158, true)] else
  bif i == 626 then [(91, false), (143, false), (159, true)] else
  []

noncomputable def databaseLLLRRLLLR (i : Nat) : Clause :=
  bif i.blt 620 then databaseLLLRRLLLRL i else databaseLLLRRLLLRR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i.blt 614 then databaseLLLRRLLLL i else databaseLLLRRLLLR i

noncomputable def databaseLLLRRLLRLL (i : Nat) : Clause :=
  bif i == 627 then [(91, false), (144, false), (160, true)] else
  bif i == 628 then [(91, false), (145, false), (161, true)] else
  bif i == 629 then [(91, false), (146, false), (162, true)] else
  bif i == 630 then [(91, false), (147, false), (163, true)] else
  bif i == 631 then [(91, false), (148, false), (164, true)] else
  bif i == 632 then [(91, false), (149, false), (165, true)] else
  []

noncomputable def databaseLLLRRLLRLR (i : Nat) : Clause :=
  bif i == 633 then [(91, false), (150, false), (166, true)] else
  bif i == 634 then [(92, false), (154, true)] else
  bif i == 635 then [(92, false), (138, false), (155, true)] else
  bif i == 636 then [(92, false), (139, false), (156, true)] else
  bif i == 637 then [(92, false), (140, false), (157, true)] else
  bif i == 638 then [(92, false), (141, false), (158, true)] else
  []

noncomputable def databaseLLLRRLLRL (i : Nat) : Clause :=
  bif i.blt 633 then databaseLLLRRLLRLL i else databaseLLLRRLLRLR i

noncomputable def databaseLLLRRLLRRL (i : Nat) : Clause :=
  bif i == 639 then [(92, false), (142, false), (159, true)] else
  bif i == 640 then [(92, false), (143, false), (160, true)] else
  bif i == 641 then [(92, false), (144, false), (161, true)] else
  bif i == 642 then [(92, false), (145, false), (162, true)] else
  bif i == 643 then [(92, false), (146, false), (163, true)] else
  bif i == 644 then [(92, false), (147, false), (164, true)] else
  []

noncomputable def databaseLLLRRLLRRR (i : Nat) : Clause :=
  bif i == 645 then [(92, false), (148, false), (165, true)] else
  bif i == 646 then [(92, false), (149, false), (166, true)] else
  bif i == 647 then [(92, false), (150, false), (167, true)] else
  bif i == 648 then [(93, false), (155, true)] else
  bif i == 649 then [(93, false), (138, false), (156, true)] else
  bif i == 650 then [(93, false), (139, false), (157, true)] else
  bif i == 651 then [(93, false), (140, false), (158, true)] else
  []

noncomputable def databaseLLLRRLLRR (i : Nat) : Clause :=
  bif i.blt 645 then databaseLLLRRLLRRL i else databaseLLLRRLLRRR i

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i.blt 639 then databaseLLLRRLLRL i else databaseLLLRRLLRR i

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 627 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRLLL (i : Nat) : Clause :=
  bif i == 652 then [(93, false), (141, false), (159, true)] else
  bif i == 653 then [(93, false), (142, false), (160, true)] else
  bif i == 654 then [(93, false), (143, false), (161, true)] else
  bif i == 655 then [(93, false), (144, false), (162, true)] else
  bif i == 656 then [(93, false), (145, false), (163, true)] else
  bif i == 657 then [(93, false), (146, false), (164, true)] else
  []

noncomputable def databaseLLLRRLRLLR (i : Nat) : Clause :=
  bif i == 658 then [(93, false), (147, false), (165, true)] else
  bif i == 659 then [(93, false), (148, false), (166, true)] else
  bif i == 660 then [(93, false), (149, false), (167, true)] else
  bif i == 661 then [(93, false), (150, false)] else
  bif i == 662 then [(94, false), (156, true)] else
  bif i == 663 then [(94, false), (138, false), (157, true)] else
  []

noncomputable def databaseLLLRRLRLL (i : Nat) : Clause :=
  bif i.blt 658 then databaseLLLRRLRLLL i else databaseLLLRRLRLLR i

noncomputable def databaseLLLRRLRLRL (i : Nat) : Clause :=
  bif i == 664 then [(94, false), (139, false), (158, true)] else
  bif i == 665 then [(94, false), (140, false), (159, true)] else
  bif i == 666 then [(94, false), (141, false), (160, true)] else
  bif i == 667 then [(94, false), (142, false), (161, true)] else
  bif i == 668 then [(94, false), (143, false), (162, true)] else
  bif i == 669 then [(94, false), (144, false), (163, true)] else
  []

noncomputable def databaseLLLRRLRLRR (i : Nat) : Clause :=
  bif i == 670 then [(94, false), (145, false), (164, true)] else
  bif i == 671 then [(94, false), (146, false), (165, true)] else
  bif i == 672 then [(94, false), (147, false), (166, true)] else
  bif i == 673 then [(94, false), (148, false), (167, true)] else
  bif i == 674 then [(94, false), (149, false)] else
  bif i == 675 then [(95, false), (157, true)] else
  bif i == 676 then [(95, false), (138, false), (158, true)] else
  []

noncomputable def databaseLLLRRLRLR (i : Nat) : Clause :=
  bif i.blt 670 then databaseLLLRRLRLRL i else databaseLLLRRLRLRR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i.blt 664 then databaseLLLRRLRLL i else databaseLLLRRLRLR i

noncomputable def databaseLLLRRLRRLL (i : Nat) : Clause :=
  bif i == 677 then [(95, false), (139, false), (159, true)] else
  bif i == 678 then [(95, false), (140, false), (160, true)] else
  bif i == 679 then [(95, false), (141, false), (161, true)] else
  bif i == 680 then [(95, false), (142, false), (162, true)] else
  bif i == 681 then [(95, false), (143, false), (163, true)] else
  bif i == 682 then [(95, false), (144, false), (164, true)] else
  []

noncomputable def databaseLLLRRLRRLR (i : Nat) : Clause :=
  bif i == 683 then [(95, false), (145, false), (165, true)] else
  bif i == 684 then [(95, false), (146, false), (166, true)] else
  bif i == 685 then [(95, false), (147, false), (167, true)] else
  bif i == 686 then [(95, false), (148, false)] else
  bif i == 687 then [(96, false), (158, true)] else
  bif i == 688 then [(96, false), (138, false), (159, true)] else
  []

noncomputable def databaseLLLRRLRRL (i : Nat) : Clause :=
  bif i.blt 683 then databaseLLLRRLRRLL i else databaseLLLRRLRRLR i

noncomputable def databaseLLLRRLRRRL (i : Nat) : Clause :=
  bif i == 689 then [(96, false), (139, false), (160, true)] else
  bif i == 690 then [(96, false), (140, false), (161, true)] else
  bif i == 691 then [(96, false), (141, false), (162, true)] else
  bif i == 692 then [(96, false), (142, false), (163, true)] else
  bif i == 693 then [(96, false), (143, false), (164, true)] else
  bif i == 694 then [(96, false), (144, false), (165, true)] else
  []

noncomputable def databaseLLLRRLRRRR (i : Nat) : Clause :=
  bif i == 695 then [(96, false), (145, false), (166, true)] else
  bif i == 696 then [(96, false), (146, false), (167, true)] else
  bif i == 697 then [(96, false), (147, false)] else
  bif i == 698 then [(97, false), (159, true)] else
  bif i == 699 then [(97, false), (138, false), (160, true)] else
  bif i == 700 then [(97, false), (139, false), (161, true)] else
  bif i == 701 then [(97, false), (140, false), (162, true)] else
  []

noncomputable def databaseLLLRRLRRR (i : Nat) : Clause :=
  bif i.blt 695 then databaseLLLRRLRRRL i else databaseLLLRRLRRRR i

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i.blt 689 then databaseLLLRRLRRL i else databaseLLLRRLRRR i

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 677 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 652 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLLLL (i : Nat) : Clause :=
  bif i == 702 then [(97, false), (141, false), (163, true)] else
  bif i == 703 then [(97, false), (142, false), (164, true)] else
  bif i == 704 then [(97, false), (143, false), (165, true)] else
  bif i == 705 then [(97, false), (144, false), (166, true)] else
  bif i == 706 then [(97, false), (145, false), (167, true)] else
  bif i == 707 then [(97, false), (146, false)] else
  []

noncomputable def databaseLLLRRRLLLR (i : Nat) : Clause :=
  bif i == 708 then [(98, false), (160, true)] else
  bif i == 709 then [(98, false), (138, false), (161, true)] else
  bif i == 710 then [(98, false), (139, false), (162, true)] else
  bif i == 711 then [(98, false), (140, false), (163, true)] else
  bif i == 712 then [(98, false), (141, false), (164, true)] else
  bif i == 713 then [(98, false), (142, false), (165, true)] else
  []

noncomputable def databaseLLLRRRLLL (i : Nat) : Clause :=
  bif i.blt 708 then databaseLLLRRRLLLL i else databaseLLLRRRLLLR i

noncomputable def databaseLLLRRRLLRL (i : Nat) : Clause :=
  bif i == 714 then [(98, false), (143, false), (166, true)] else
  bif i == 715 then [(98, false), (144, false), (167, true)] else
  bif i == 716 then [(98, false), (145, false)] else
  bif i == 717 then [(99, false), (161, true)] else
  bif i == 718 then [(99, false), (138, false), (162, true)] else
  bif i == 719 then [(99, false), (139, false), (163, true)] else
  []

noncomputable def databaseLLLRRRLLRR (i : Nat) : Clause :=
  bif i == 720 then [(99, false), (140, false), (164, true)] else
  bif i == 721 then [(99, false), (141, false), (165, true)] else
  bif i == 722 then [(99, false), (142, false), (166, true)] else
  bif i == 723 then [(99, false), (143, false), (167, true)] else
  bif i == 724 then [(99, false), (144, false)] else
  bif i == 725 then [(100, false), (162, true)] else
  bif i == 726 then [(100, false), (138, false), (163, true)] else
  []

noncomputable def databaseLLLRRRLLR (i : Nat) : Clause :=
  bif i.blt 720 then databaseLLLRRRLLRL i else databaseLLLRRRLLRR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i.blt 714 then databaseLLLRRRLLL i else databaseLLLRRRLLR i

noncomputable def databaseLLLRRRLRLL (i : Nat) : Clause :=
  bif i == 727 then [(100, false), (139, false), (164, true)] else
  bif i == 728 then [(100, false), (140, false), (165, true)] else
  bif i == 729 then [(100, false), (141, false), (166, true)] else
  bif i == 730 then [(100, false), (142, false), (167, true)] else
  bif i == 731 then [(100, false), (143, false)] else
  bif i == 732 then [(101, false), (163, true)] else
  []

noncomputable def databaseLLLRRRLRLR (i : Nat) : Clause :=
  bif i == 733 then [(101, false), (138, false), (164, true)] else
  bif i == 734 then [(101, false), (139, false), (165, true)] else
  bif i == 735 then [(101, false), (140, false), (166, true)] else
  bif i == 736 then [(101, false), (141, false), (167, true)] else
  bif i == 737 then [(101, false), (142, false)] else
  bif i == 738 then [(28, true), (168, true)] else
  []

noncomputable def databaseLLLRRRLRL (i : Nat) : Clause :=
  bif i.blt 733 then databaseLLLRRRLRLL i else databaseLLLRRRLRLR i

noncomputable def databaseLLLRRRLRRL (i : Nat) : Clause :=
  bif i == 739 then [(27, true), (168, true)] else
  bif i == 740 then [(27, true), (28, true), (169, true)] else
  bif i == 741 then [(168, false), (170, true)] else
  bif i == 742 then [(169, false), (171, true)] else
  bif i == 743 then [(26, true), (170, true)] else
  bif i == 744 then [(26, true), (168, false), (171, true)] else
  []

noncomputable def databaseLLLRRRLRRR (i : Nat) : Clause :=
  bif i == 745 then [(26, true), (169, false), (172, true)] else
  bif i == 746 then [(31, true), (173, true)] else
  bif i == 747 then [(30, true), (173, true)] else
  bif i == 748 then [(30, true), (31, true), (174, true)] else
  bif i == 749 then [(173, false), (175, true)] else
  bif i == 750 then [(174, false), (176, true)] else
  bif i == 751 then [(29, true), (175, true)] else
  []

noncomputable def databaseLLLRRRLRR (i : Nat) : Clause :=
  bif i.blt 745 then databaseLLLRRRLRRL i else databaseLLLRRRLRRR i

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i.blt 739 then databaseLLLRRRLRL i else databaseLLLRRRLRR i

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 727 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRLLL (i : Nat) : Clause :=
  bif i == 752 then [(29, true), (173, false), (176, true)] else
  bif i == 753 then [(29, true), (174, false), (177, true)] else
  bif i == 754 then [(175, false), (178, true)] else
  bif i == 755 then [(176, false), (179, true)] else
  bif i == 756 then [(177, false), (180, true)] else
  bif i == 757 then [(170, false), (178, true)] else
  []

noncomputable def databaseLLLRRRRLLR (i : Nat) : Clause :=
  bif i == 758 then [(170, false), (175, false), (179, true)] else
  bif i == 759 then [(170, false), (176, false), (180, true)] else
  bif i == 760 then [(170, false), (177, false), (181, true)] else
  bif i == 761 then [(171, false), (179, true)] else
  bif i == 762 then [(171, false), (175, false), (180, true)] else
  bif i == 763 then [(171, false), (176, false), (181, true)] else
  []

noncomputable def databaseLLLRRRRLL (i : Nat) : Clause :=
  bif i.blt 758 then databaseLLLRRRRLLL i else databaseLLLRRRRLLR i

noncomputable def databaseLLLRRRRLRL (i : Nat) : Clause :=
  bif i == 764 then [(171, false), (177, false), (182, true)] else
  bif i == 765 then [(172, false), (180, true)] else
  bif i == 766 then [(172, false), (175, false), (181, true)] else
  bif i == 767 then [(172, false), (176, false), (182, true)] else
  bif i == 768 then [(172, false), (177, false), (183, true)] else
  bif i == 769 then [(34, true), (184, true)] else
  []

noncomputable def databaseLLLRRRRLRR (i : Nat) : Clause :=
  bif i == 770 then [(33, true), (184, true)] else
  bif i == 771 then [(33, true), (34, true), (185, true)] else
  bif i == 772 then [(184, false), (186, true)] else
  bif i == 773 then [(185, false), (187, true)] else
  bif i == 774 then [(32, true), (186, true)] else
  bif i == 775 then [(32, true), (184, false), (187, true)] else
  bif i == 776 then [(32, true), (185, false), (188, true)] else
  []

noncomputable def databaseLLLRRRRLR (i : Nat) : Clause :=
  bif i.blt 770 then databaseLLLRRRRLRL i else databaseLLLRRRRLRR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i.blt 764 then databaseLLLRRRRLL i else databaseLLLRRRRLR i

noncomputable def databaseLLLRRRRRLL (i : Nat) : Clause :=
  bif i == 777 then [(36, true), (189, true)] else
  bif i == 778 then [(35, true), (189, true)] else
  bif i == 779 then [(35, true), (36, true), (190, true)] else
  bif i == 780 then [(38, true), (191, true)] else
  bif i == 781 then [(37, true), (191, true)] else
  bif i == 782 then [(37, true), (38, true), (192, true)] else
  []

noncomputable def databaseLLLRRRRRLR (i : Nat) : Clause :=
  bif i == 783 then [(191, false), (193, true)] else
  bif i == 784 then [(192, false), (194, true)] else
  bif i == 785 then [(189, false), (193, true)] else
  bif i == 786 then [(189, false), (191, false), (194, true)] else
  bif i == 787 then [(189, false), (192, false), (195, true)] else
  bif i == 788 then [(190, false), (194, true)] else
  bif i == 789 then [(190, false), (191, false), (195, true)] else
  []

noncomputable def databaseLLLRRRRRL (i : Nat) : Clause :=
  bif i.blt 783 then databaseLLLRRRRRLL i else databaseLLLRRRRRLR i

noncomputable def databaseLLLRRRRRRL (i : Nat) : Clause :=
  bif i == 790 then [(190, false), (192, false), (196, true)] else
  bif i == 791 then [(193, false), (197, true)] else
  bif i == 792 then [(194, false), (198, true)] else
  bif i == 793 then [(195, false), (199, true)] else
  bif i == 794 then [(196, false), (200, true)] else
  bif i == 795 then [(186, false), (197, true)] else
  []

noncomputable def databaseLLLRRRRRRR (i : Nat) : Clause :=
  bif i == 796 then [(186, false), (193, false), (198, true)] else
  bif i == 797 then [(186, false), (194, false), (199, true)] else
  bif i == 798 then [(186, false), (195, false), (200, true)] else
  bif i == 799 then [(186, false), (196, false), (201, true)] else
  bif i == 800 then [(187, false), (198, true)] else
  bif i == 801 then [(187, false), (193, false), (199, true)] else
  bif i == 802 then [(187, false), (194, false), (200, true)] else
  []

noncomputable def databaseLLLRRRRRR (i : Nat) : Clause :=
  bif i.blt 796 then databaseLLLRRRRRRL i else databaseLLLRRRRRRR i

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i.blt 790 then databaseLLLRRRRRL i else databaseLLLRRRRRR i

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  bif i.blt 777 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  bif i.blt 752 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  bif i.blt 702 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  bif i.blt 602 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i.blt 401 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLLLL (i : Nat) : Clause :=
  bif i == 803 then [(187, false), (195, false), (201, true)] else
  bif i == 804 then [(187, false), (196, false), (202, true)] else
  bif i == 805 then [(188, false), (199, true)] else
  bif i == 806 then [(188, false), (193, false), (200, true)] else
  bif i == 807 then [(188, false), (194, false), (201, true)] else
  bif i == 808 then [(188, false), (195, false), (202, true)] else
  []

noncomputable def databaseLLRLLLLLLR (i : Nat) : Clause :=
  bif i == 809 then [(188, false), (196, false), (203, true)] else
  bif i == 810 then [(197, false), (204, true)] else
  bif i == 811 then [(198, false), (205, true)] else
  bif i == 812 then [(199, false), (206, true)] else
  bif i == 813 then [(200, false), (207, true)] else
  bif i == 814 then [(201, false), (208, true)] else
  []

noncomputable def databaseLLRLLLLLL (i : Nat) : Clause :=
  bif i.blt 809 then databaseLLRLLLLLLL i else databaseLLRLLLLLLR i

noncomputable def databaseLLRLLLLLRL (i : Nat) : Clause :=
  bif i == 815 then [(202, false), (209, true)] else
  bif i == 816 then [(203, false), (210, true)] else
  bif i == 817 then [(178, false), (204, true)] else
  bif i == 818 then [(178, false), (197, false), (205, true)] else
  bif i == 819 then [(178, false), (198, false), (206, true)] else
  bif i == 820 then [(178, false), (199, false), (207, true)] else
  []

noncomputable def databaseLLRLLLLLRR (i : Nat) : Clause :=
  bif i == 821 then [(178, false), (200, false), (208, true)] else
  bif i == 822 then [(178, false), (201, false), (209, true)] else
  bif i == 823 then [(178, false), (202, false), (210, true)] else
  bif i == 824 then [(178, false), (203, false), (211, true)] else
  bif i == 825 then [(179, false), (205, true)] else
  bif i == 826 then [(179, false), (197, false), (206, true)] else
  bif i == 827 then [(179, false), (198, false), (207, true)] else
  []

noncomputable def databaseLLRLLLLLR (i : Nat) : Clause :=
  bif i.blt 821 then databaseLLRLLLLLRL i else databaseLLRLLLLLRR i

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  bif i.blt 815 then databaseLLRLLLLLL i else databaseLLRLLLLLR i

noncomputable def databaseLLRLLLLRLL (i : Nat) : Clause :=
  bif i == 828 then [(179, false), (199, false), (208, true)] else
  bif i == 829 then [(179, false), (200, false), (209, true)] else
  bif i == 830 then [(179, false), (201, false), (210, true)] else
  bif i == 831 then [(179, false), (202, false), (211, true)] else
  bif i == 832 then [(179, false), (203, false), (212, true)] else
  bif i == 833 then [(180, false), (206, true)] else
  []

noncomputable def databaseLLRLLLLRLR (i : Nat) : Clause :=
  bif i == 834 then [(180, false), (197, false), (207, true)] else
  bif i == 835 then [(180, false), (198, false), (208, true)] else
  bif i == 836 then [(180, false), (199, false), (209, true)] else
  bif i == 837 then [(180, false), (200, false), (210, true)] else
  bif i == 838 then [(180, false), (201, false), (211, true)] else
  bif i == 839 then [(180, false), (202, false), (212, true)] else
  []

noncomputable def databaseLLRLLLLRL (i : Nat) : Clause :=
  bif i.blt 834 then databaseLLRLLLLRLL i else databaseLLRLLLLRLR i

noncomputable def databaseLLRLLLLRRL (i : Nat) : Clause :=
  bif i == 840 then [(180, false), (203, false), (213, true)] else
  bif i == 841 then [(181, false), (207, true)] else
  bif i == 842 then [(181, false), (197, false), (208, true)] else
  bif i == 843 then [(181, false), (198, false), (209, true)] else
  bif i == 844 then [(181, false), (199, false), (210, true)] else
  bif i == 845 then [(181, false), (200, false), (211, true)] else
  []

noncomputable def databaseLLRLLLLRRR (i : Nat) : Clause :=
  bif i == 846 then [(181, false), (201, false), (212, true)] else
  bif i == 847 then [(181, false), (202, false), (213, true)] else
  bif i == 848 then [(181, false), (203, false), (214, true)] else
  bif i == 849 then [(182, false), (208, true)] else
  bif i == 850 then [(182, false), (197, false), (209, true)] else
  bif i == 851 then [(182, false), (198, false), (210, true)] else
  bif i == 852 then [(182, false), (199, false), (211, true)] else
  []

noncomputable def databaseLLRLLLLRR (i : Nat) : Clause :=
  bif i.blt 846 then databaseLLRLLLLRRL i else databaseLLRLLLLRRR i

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i.blt 840 then databaseLLRLLLLRL i else databaseLLRLLLLRR i

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 828 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRLLL (i : Nat) : Clause :=
  bif i == 853 then [(182, false), (200, false), (212, true)] else
  bif i == 854 then [(182, false), (201, false), (213, true)] else
  bif i == 855 then [(182, false), (202, false), (214, true)] else
  bif i == 856 then [(182, false), (203, false), (215, true)] else
  bif i == 857 then [(183, false), (209, true)] else
  bif i == 858 then [(183, false), (197, false), (210, true)] else
  []

noncomputable def databaseLLRLLLRLLR (i : Nat) : Clause :=
  bif i == 859 then [(183, false), (198, false), (211, true)] else
  bif i == 860 then [(183, false), (199, false), (212, true)] else
  bif i == 861 then [(183, false), (200, false), (213, true)] else
  bif i == 862 then [(183, false), (201, false), (214, true)] else
  bif i == 863 then [(183, false), (202, false), (215, true)] else
  bif i == 864 then [(183, false), (203, false), (216, true)] else
  []

noncomputable def databaseLLRLLLRLL (i : Nat) : Clause :=
  bif i.blt 859 then databaseLLRLLLRLLL i else databaseLLRLLLRLLR i

noncomputable def databaseLLRLLLRLRL (i : Nat) : Clause :=
  bif i == 865 then [(41, true), (217, true)] else
  bif i == 866 then [(40, true), (217, true)] else
  bif i == 867 then [(40, true), (41, true), (218, true)] else
  bif i == 868 then [(217, false), (219, true)] else
  bif i == 869 then [(218, false), (220, true)] else
  bif i == 870 then [(39, true), (219, true)] else
  []

noncomputable def databaseLLRLLLRLRR (i : Nat) : Clause :=
  bif i == 871 then [(39, true), (217, false), (220, true)] else
  bif i == 872 then [(39, true), (218, false), (221, true)] else
  bif i == 873 then [(43, true), (222, true)] else
  bif i == 874 then [(42, true), (222, true)] else
  bif i == 875 then [(42, true), (43, true), (223, true)] else
  bif i == 876 then [(45, true), (224, true)] else
  bif i == 877 then [(44, true), (224, true)] else
  []

noncomputable def databaseLLRLLLRLR (i : Nat) : Clause :=
  bif i.blt 871 then databaseLLRLLLRLRL i else databaseLLRLLLRLRR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i.blt 865 then databaseLLRLLLRLL i else databaseLLRLLLRLR i

noncomputable def databaseLLRLLLRRLL (i : Nat) : Clause :=
  bif i == 878 then [(44, true), (45, true), (225, true)] else
  bif i == 879 then [(224, false), (226, true)] else
  bif i == 880 then [(225, false), (227, true)] else
  bif i == 881 then [(222, false), (226, true)] else
  bif i == 882 then [(222, false), (224, false), (227, true)] else
  bif i == 883 then [(222, false), (225, false), (228, true)] else
  []

noncomputable def databaseLLRLLLRRLR (i : Nat) : Clause :=
  bif i == 884 then [(223, false), (227, true)] else
  bif i == 885 then [(223, false), (224, false), (228, true)] else
  bif i == 886 then [(223, false), (225, false), (229, true)] else
  bif i == 887 then [(226, false), (230, true)] else
  bif i == 888 then [(227, false), (231, true)] else
  bif i == 889 then [(228, false), (232, true)] else
  []

noncomputable def databaseLLRLLLRRL (i : Nat) : Clause :=
  bif i.blt 884 then databaseLLRLLLRRLL i else databaseLLRLLLRRLR i

noncomputable def databaseLLRLLLRRRL (i : Nat) : Clause :=
  bif i == 890 then [(229, false), (233, true)] else
  bif i == 891 then [(219, false), (230, true)] else
  bif i == 892 then [(219, false), (226, false), (231, true)] else
  bif i == 893 then [(219, false), (227, false), (232, true)] else
  bif i == 894 then [(219, false), (228, false), (233, true)] else
  bif i == 895 then [(219, false), (229, false), (234, true)] else
  []

noncomputable def databaseLLRLLLRRRR (i : Nat) : Clause :=
  bif i == 896 then [(220, false), (231, true)] else
  bif i == 897 then [(220, false), (226, false), (232, true)] else
  bif i == 898 then [(220, false), (227, false), (233, true)] else
  bif i == 899 then [(220, false), (228, false), (234, true)] else
  bif i == 900 then [(220, false), (229, false), (235, true)] else
  bif i == 901 then [(221, false), (232, true)] else
  bif i == 902 then [(221, false), (226, false), (233, true)] else
  []

noncomputable def databaseLLRLLLRRR (i : Nat) : Clause :=
  bif i.blt 896 then databaseLLRLLLRRRL i else databaseLLRLLLRRRR i

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i.blt 890 then databaseLLRLLLRRL i else databaseLLRLLLRRR i

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 878 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 853 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLLLL (i : Nat) : Clause :=
  bif i == 903 then [(221, false), (227, false), (234, true)] else
  bif i == 904 then [(221, false), (228, false), (235, true)] else
  bif i == 905 then [(221, false), (229, false), (236, true)] else
  bif i == 906 then [(48, true), (237, true)] else
  bif i == 907 then [(47, true), (237, true)] else
  bif i == 908 then [(47, true), (48, true), (238, true)] else
  []

noncomputable def databaseLLRLLRLLLR (i : Nat) : Clause :=
  bif i == 909 then [(237, false), (239, true)] else
  bif i == 910 then [(238, false), (240, true)] else
  bif i == 911 then [(46, true), (239, true)] else
  bif i == 912 then [(46, true), (237, false), (240, true)] else
  bif i == 913 then [(46, true), (238, false), (241, true)] else
  bif i == 914 then [(50, true), (242, true)] else
  []

noncomputable def databaseLLRLLRLLL (i : Nat) : Clause :=
  bif i.blt 909 then databaseLLRLLRLLLL i else databaseLLRLLRLLLR i

noncomputable def databaseLLRLLRLLRL (i : Nat) : Clause :=
  bif i == 915 then [(49, true), (242, true)] else
  bif i == 916 then [(49, true), (50, true), (243, true)] else
  bif i == 917 then [(52, true), (244, true)] else
  bif i == 918 then [(51, true), (244, true)] else
  bif i == 919 then [(51, true), (52, true), (245, true)] else
  bif i == 920 then [(244, false), (246, true)] else
  []

noncomputable def databaseLLRLLRLLRR (i : Nat) : Clause :=
  bif i == 921 then [(245, false), (247, true)] else
  bif i == 922 then [(242, false), (246, true)] else
  bif i == 923 then [(242, false), (244, false), (247, true)] else
  bif i == 924 then [(242, false), (245, false), (248, true)] else
  bif i == 925 then [(243, false), (247, true)] else
  bif i == 926 then [(243, false), (244, false), (248, true)] else
  bif i == 927 then [(243, false), (245, false), (249, true)] else
  []

noncomputable def databaseLLRLLRLLR (i : Nat) : Clause :=
  bif i.blt 921 then databaseLLRLLRLLRL i else databaseLLRLLRLLRR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i.blt 915 then databaseLLRLLRLLL i else databaseLLRLLRLLR i

noncomputable def databaseLLRLLRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(246, false), (250, true)] else
  bif i == 929 then [(247, false), (251, true)] else
  bif i == 930 then [(248, false), (252, true)] else
  bif i == 931 then [(249, false), (253, true)] else
  bif i == 932 then [(239, false), (250, true)] else
  bif i == 933 then [(239, false), (246, false), (251, true)] else
  []

noncomputable def databaseLLRLLRLRLR (i : Nat) : Clause :=
  bif i == 934 then [(239, false), (247, false), (252, true)] else
  bif i == 935 then [(239, false), (248, false), (253, true)] else
  bif i == 936 then [(239, false), (249, false), (254, true)] else
  bif i == 937 then [(240, false), (251, true)] else
  bif i == 938 then [(240, false), (246, false), (252, true)] else
  bif i == 939 then [(240, false), (247, false), (253, true)] else
  []

noncomputable def databaseLLRLLRLRL (i : Nat) : Clause :=
  bif i.blt 934 then databaseLLRLLRLRLL i else databaseLLRLLRLRLR i

noncomputable def databaseLLRLLRLRRL (i : Nat) : Clause :=
  bif i == 940 then [(240, false), (248, false), (254, true)] else
  bif i == 941 then [(240, false), (249, false), (255, true)] else
  bif i == 942 then [(241, false), (252, true)] else
  bif i == 943 then [(241, false), (246, false), (253, true)] else
  bif i == 944 then [(241, false), (247, false), (254, true)] else
  bif i == 945 then [(241, false), (248, false), (255, true)] else
  []

noncomputable def databaseLLRLLRLRRR (i : Nat) : Clause :=
  bif i == 946 then [(241, false), (249, false), (256, true)] else
  bif i == 947 then [(250, false), (257, true)] else
  bif i == 948 then [(251, false), (258, true)] else
  bif i == 949 then [(252, false), (259, true)] else
  bif i == 950 then [(253, false), (260, true)] else
  bif i == 951 then [(254, false), (261, true)] else
  bif i == 952 then [(255, false), (262, true)] else
  []

noncomputable def databaseLLRLLRLRR (i : Nat) : Clause :=
  bif i.blt 946 then databaseLLRLLRLRRL i else databaseLLRLLRLRRR i

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i.blt 940 then databaseLLRLLRLRL i else databaseLLRLLRLRR i

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRLLL (i : Nat) : Clause :=
  bif i == 953 then [(256, false), (263, true)] else
  bif i == 954 then [(230, false), (257, true)] else
  bif i == 955 then [(230, false), (250, false), (258, true)] else
  bif i == 956 then [(230, false), (251, false), (259, true)] else
  bif i == 957 then [(230, false), (252, false), (260, true)] else
  bif i == 958 then [(230, false), (253, false), (261, true)] else
  []

noncomputable def databaseLLRLLRRLLR (i : Nat) : Clause :=
  bif i == 959 then [(230, false), (254, false), (262, true)] else
  bif i == 960 then [(230, false), (255, false), (263, true)] else
  bif i == 961 then [(230, false), (256, false), (264, true)] else
  bif i == 962 then [(231, false), (258, true)] else
  bif i == 963 then [(231, false), (250, false), (259, true)] else
  bif i == 964 then [(231, false), (251, false), (260, true)] else
  []

noncomputable def databaseLLRLLRRLL (i : Nat) : Clause :=
  bif i.blt 959 then databaseLLRLLRRLLL i else databaseLLRLLRRLLR i

noncomputable def databaseLLRLLRRLRL (i : Nat) : Clause :=
  bif i == 965 then [(231, false), (252, false), (261, true)] else
  bif i == 966 then [(231, false), (253, false), (262, true)] else
  bif i == 967 then [(231, false), (254, false), (263, true)] else
  bif i == 968 then [(231, false), (255, false), (264, true)] else
  bif i == 969 then [(231, false), (256, false), (265, true)] else
  bif i == 970 then [(232, false), (259, true)] else
  []

noncomputable def databaseLLRLLRRLRR (i : Nat) : Clause :=
  bif i == 971 then [(232, false), (250, false), (260, true)] else
  bif i == 972 then [(232, false), (251, false), (261, true)] else
  bif i == 973 then [(232, false), (252, false), (262, true)] else
  bif i == 974 then [(232, false), (253, false), (263, true)] else
  bif i == 975 then [(232, false), (254, false), (264, true)] else
  bif i == 976 then [(232, false), (255, false), (265, true)] else
  bif i == 977 then [(232, false), (256, false), (266, true)] else
  []

noncomputable def databaseLLRLLRRLR (i : Nat) : Clause :=
  bif i.blt 971 then databaseLLRLLRRLRL i else databaseLLRLLRRLRR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i.blt 965 then databaseLLRLLRRLL i else databaseLLRLLRRLR i

noncomputable def databaseLLRLLRRRLL (i : Nat) : Clause :=
  bif i == 978 then [(233, false), (260, true)] else
  bif i == 979 then [(233, false), (250, false), (261, true)] else
  bif i == 980 then [(233, false), (251, false), (262, true)] else
  bif i == 981 then [(233, false), (252, false), (263, true)] else
  bif i == 982 then [(233, false), (253, false), (264, true)] else
  bif i == 983 then [(233, false), (254, false), (265, true)] else
  []

noncomputable def databaseLLRLLRRRLR (i : Nat) : Clause :=
  bif i == 984 then [(233, false), (255, false), (266, true)] else
  bif i == 985 then [(233, false), (256, false), (267, true)] else
  bif i == 986 then [(234, false), (261, true)] else
  bif i == 987 then [(234, false), (250, false), (262, true)] else
  bif i == 988 then [(234, false), (251, false), (263, true)] else
  bif i == 989 then [(234, false), (252, false), (264, true)] else
  bif i == 990 then [(234, false), (253, false), (265, true)] else
  []

noncomputable def databaseLLRLLRRRL (i : Nat) : Clause :=
  bif i.blt 984 then databaseLLRLLRRRLL i else databaseLLRLLRRRLR i

noncomputable def databaseLLRLLRRRRL (i : Nat) : Clause :=
  bif i == 991 then [(234, false), (254, false), (266, true)] else
  bif i == 992 then [(234, false), (255, false), (267, true)] else
  bif i == 993 then [(234, false), (256, false), (268, true)] else
  bif i == 994 then [(235, false), (262, true)] else
  bif i == 995 then [(235, false), (250, false), (263, true)] else
  bif i == 996 then [(235, false), (251, false), (264, true)] else
  []

noncomputable def databaseLLRLLRRRRR (i : Nat) : Clause :=
  bif i == 997 then [(235, false), (252, false), (265, true)] else
  bif i == 998 then [(235, false), (253, false), (266, true)] else
  bif i == 999 then [(235, false), (254, false), (267, true)] else
  bif i == 1000 then [(235, false), (255, false), (268, true)] else
  bif i == 1001 then [(235, false), (256, false), (269, true)] else
  bif i == 1002 then [(236, false), (263, true)] else
  bif i == 1003 then [(236, false), (250, false), (264, true)] else
  []

noncomputable def databaseLLRLLRRRR (i : Nat) : Clause :=
  bif i.blt 997 then databaseLLRLLRRRRL i else databaseLLRLLRRRRR i

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i.blt 991 then databaseLLRLLRRRL i else databaseLLRLLRRRR i

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 978 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 953 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 903 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLLLL (i : Nat) : Clause :=
  bif i == 1004 then [(236, false), (251, false), (265, true)] else
  bif i == 1005 then [(236, false), (252, false), (266, true)] else
  bif i == 1006 then [(236, false), (253, false), (267, true)] else
  bif i == 1007 then [(236, false), (254, false), (268, true)] else
  bif i == 1008 then [(236, false), (255, false), (269, true)] else
  bif i == 1009 then [(236, false), (256, false), (270, true)] else
  []

noncomputable def databaseLLRLRLLLLR (i : Nat) : Clause :=
  bif i == 1010 then [(257, false), (271, true)] else
  bif i == 1011 then [(258, false), (272, true)] else
  bif i == 1012 then [(259, false), (273, true)] else
  bif i == 1013 then [(260, false), (274, true)] else
  bif i == 1014 then [(261, false), (275, true)] else
  bif i == 1015 then [(262, false), (276, true)] else
  []

noncomputable def databaseLLRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1010 then databaseLLRLRLLLLL i else databaseLLRLRLLLLR i

noncomputable def databaseLLRLRLLLRL (i : Nat) : Clause :=
  bif i == 1016 then [(263, false), (277, true)] else
  bif i == 1017 then [(264, false), (278, true)] else
  bif i == 1018 then [(265, false), (279, true)] else
  bif i == 1019 then [(266, false), (280, true)] else
  bif i == 1020 then [(267, false), (281, true)] else
  bif i == 1021 then [(268, false), (282, true)] else
  []

noncomputable def databaseLLRLRLLLRR (i : Nat) : Clause :=
  bif i == 1022 then [(269, false), (283, true)] else
  bif i == 1023 then [(270, false), (284, true)] else
  bif i == 1024 then [(204, false), (271, true)] else
  bif i == 1025 then [(204, false), (257, false), (272, true)] else
  bif i == 1026 then [(204, false), (258, false), (273, true)] else
  bif i == 1027 then [(204, false), (259, false), (274, true)] else
  bif i == 1028 then [(204, false), (260, false), (275, true)] else
  []

noncomputable def databaseLLRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1022 then databaseLLRLRLLLRL i else databaseLLRLRLLLRR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i.blt 1016 then databaseLLRLRLLLL i else databaseLLRLRLLLR i

noncomputable def databaseLLRLRLLRLL (i : Nat) : Clause :=
  bif i == 1029 then [(204, false), (261, false), (276, true)] else
  bif i == 1030 then [(204, false), (262, false), (277, true)] else
  bif i == 1031 then [(204, false), (263, false), (278, true)] else
  bif i == 1032 then [(204, false), (264, false), (279, true)] else
  bif i == 1033 then [(204, false), (265, false), (280, true)] else
  bif i == 1034 then [(204, false), (266, false), (281, true)] else
  []

noncomputable def databaseLLRLRLLRLR (i : Nat) : Clause :=
  bif i == 1035 then [(204, false), (267, false), (282, true)] else
  bif i == 1036 then [(204, false), (268, false), (283, true)] else
  bif i == 1037 then [(204, false), (269, false), (284, true)] else
  bif i == 1038 then [(204, false), (270, false), (285, true)] else
  bif i == 1039 then [(205, false), (272, true)] else
  bif i == 1040 then [(205, false), (257, false), (273, true)] else
  []

noncomputable def databaseLLRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1035 then databaseLLRLRLLRLL i else databaseLLRLRLLRLR i

noncomputable def databaseLLRLRLLRRL (i : Nat) : Clause :=
  bif i == 1041 then [(205, false), (258, false), (274, true)] else
  bif i == 1042 then [(205, false), (259, false), (275, true)] else
  bif i == 1043 then [(205, false), (260, false), (276, true)] else
  bif i == 1044 then [(205, false), (261, false), (277, true)] else
  bif i == 1045 then [(205, false), (262, false), (278, true)] else
  bif i == 1046 then [(205, false), (263, false), (279, true)] else
  []

noncomputable def databaseLLRLRLLRRR (i : Nat) : Clause :=
  bif i == 1047 then [(205, false), (264, false), (280, true)] else
  bif i == 1048 then [(205, false), (265, false), (281, true)] else
  bif i == 1049 then [(205, false), (266, false), (282, true)] else
  bif i == 1050 then [(205, false), (267, false), (283, true)] else
  bif i == 1051 then [(205, false), (268, false), (284, true)] else
  bif i == 1052 then [(205, false), (269, false), (285, true)] else
  bif i == 1053 then [(205, false), (270, false), (286, true)] else
  []

noncomputable def databaseLLRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1047 then databaseLLRLRLLRRL i else databaseLLRLRLLRRR i

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i.blt 1041 then databaseLLRLRLLRL i else databaseLLRLRLLRR i

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 1029 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRLLL (i : Nat) : Clause :=
  bif i == 1054 then [(206, false), (273, true)] else
  bif i == 1055 then [(206, false), (257, false), (274, true)] else
  bif i == 1056 then [(206, false), (258, false), (275, true)] else
  bif i == 1057 then [(206, false), (259, false), (276, true)] else
  bif i == 1058 then [(206, false), (260, false), (277, true)] else
  bif i == 1059 then [(206, false), (261, false), (278, true)] else
  []

noncomputable def databaseLLRLRLRLLR (i : Nat) : Clause :=
  bif i == 1060 then [(206, false), (262, false), (279, true)] else
  bif i == 1061 then [(206, false), (263, false), (280, true)] else
  bif i == 1062 then [(206, false), (264, false), (281, true)] else
  bif i == 1063 then [(206, false), (265, false), (282, true)] else
  bif i == 1064 then [(206, false), (266, false), (283, true)] else
  bif i == 1065 then [(206, false), (267, false), (284, true)] else
  []

noncomputable def databaseLLRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1060 then databaseLLRLRLRLLL i else databaseLLRLRLRLLR i

noncomputable def databaseLLRLRLRLRL (i : Nat) : Clause :=
  bif i == 1066 then [(206, false), (268, false), (285, true)] else
  bif i == 1067 then [(206, false), (269, false), (286, true)] else
  bif i == 1068 then [(206, false), (270, false), (287, true)] else
  bif i == 1069 then [(207, false), (274, true)] else
  bif i == 1070 then [(207, false), (257, false), (275, true)] else
  bif i == 1071 then [(207, false), (258, false), (276, true)] else
  []

noncomputable def databaseLLRLRLRLRR (i : Nat) : Clause :=
  bif i == 1072 then [(207, false), (259, false), (277, true)] else
  bif i == 1073 then [(207, false), (260, false), (278, true)] else
  bif i == 1074 then [(207, false), (261, false), (279, true)] else
  bif i == 1075 then [(207, false), (262, false), (280, true)] else
  bif i == 1076 then [(207, false), (263, false), (281, true)] else
  bif i == 1077 then [(207, false), (264, false), (282, true)] else
  bif i == 1078 then [(207, false), (265, false), (283, true)] else
  []

noncomputable def databaseLLRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseLLRLRLRLRL i else databaseLLRLRLRLRR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i.blt 1066 then databaseLLRLRLRLL i else databaseLLRLRLRLR i

noncomputable def databaseLLRLRLRRLL (i : Nat) : Clause :=
  bif i == 1079 then [(207, false), (266, false), (284, true)] else
  bif i == 1080 then [(207, false), (267, false), (285, true)] else
  bif i == 1081 then [(207, false), (268, false), (286, true)] else
  bif i == 1082 then [(207, false), (269, false), (287, true)] else
  bif i == 1083 then [(207, false), (270, false)] else
  bif i == 1084 then [(208, false), (275, true)] else
  []

noncomputable def databaseLLRLRLRRLR (i : Nat) : Clause :=
  bif i == 1085 then [(208, false), (257, false), (276, true)] else
  bif i == 1086 then [(208, false), (258, false), (277, true)] else
  bif i == 1087 then [(208, false), (259, false), (278, true)] else
  bif i == 1088 then [(208, false), (260, false), (279, true)] else
  bif i == 1089 then [(208, false), (261, false), (280, true)] else
  bif i == 1090 then [(208, false), (262, false), (281, true)] else
  []

noncomputable def databaseLLRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1085 then databaseLLRLRLRRLL i else databaseLLRLRLRRLR i

noncomputable def databaseLLRLRLRRRL (i : Nat) : Clause :=
  bif i == 1091 then [(208, false), (263, false), (282, true)] else
  bif i == 1092 then [(208, false), (264, false), (283, true)] else
  bif i == 1093 then [(208, false), (265, false), (284, true)] else
  bif i == 1094 then [(208, false), (266, false), (285, true)] else
  bif i == 1095 then [(208, false), (267, false), (286, true)] else
  bif i == 1096 then [(208, false), (268, false), (287, true)] else
  []

noncomputable def databaseLLRLRLRRRR (i : Nat) : Clause :=
  bif i == 1097 then [(208, false), (269, false)] else
  bif i == 1098 then [(209, false), (276, true)] else
  bif i == 1099 then [(209, false), (257, false), (277, true)] else
  bif i == 1100 then [(209, false), (258, false), (278, true)] else
  bif i == 1101 then [(209, false), (259, false), (279, true)] else
  bif i == 1102 then [(209, false), (260, false), (280, true)] else
  bif i == 1103 then [(209, false), (261, false), (281, true)] else
  []

noncomputable def databaseLLRLRLRRR (i : Nat) : Clause :=
  bif i.blt 1097 then databaseLLRLRLRRRL i else databaseLLRLRLRRRR i

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i.blt 1091 then databaseLLRLRLRRL i else databaseLLRLRLRRR i

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 1079 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 1054 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLLLL (i : Nat) : Clause :=
  bif i == 1104 then [(209, false), (262, false), (282, true)] else
  bif i == 1105 then [(209, false), (263, false), (283, true)] else
  bif i == 1106 then [(209, false), (264, false), (284, true)] else
  bif i == 1107 then [(209, false), (265, false), (285, true)] else
  bif i == 1108 then [(209, false), (266, false), (286, true)] else
  bif i == 1109 then [(209, false), (267, false), (287, true)] else
  []

noncomputable def databaseLLRLRRLLLR (i : Nat) : Clause :=
  bif i == 1110 then [(209, false), (268, false)] else
  bif i == 1111 then [(210, false), (277, true)] else
  bif i == 1112 then [(210, false), (257, false), (278, true)] else
  bif i == 1113 then [(210, false), (258, false), (279, true)] else
  bif i == 1114 then [(210, false), (259, false), (280, true)] else
  bif i == 1115 then [(210, false), (260, false), (281, true)] else
  []

noncomputable def databaseLLRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1110 then databaseLLRLRRLLLL i else databaseLLRLRRLLLR i

noncomputable def databaseLLRLRRLLRL (i : Nat) : Clause :=
  bif i == 1116 then [(210, false), (261, false), (282, true)] else
  bif i == 1117 then [(210, false), (262, false), (283, true)] else
  bif i == 1118 then [(210, false), (263, false), (284, true)] else
  bif i == 1119 then [(210, false), (264, false), (285, true)] else
  bif i == 1120 then [(210, false), (265, false), (286, true)] else
  bif i == 1121 then [(210, false), (266, false), (287, true)] else
  []

noncomputable def databaseLLRLRRLLRR (i : Nat) : Clause :=
  bif i == 1122 then [(210, false), (267, false)] else
  bif i == 1123 then [(211, false), (278, true)] else
  bif i == 1124 then [(211, false), (257, false), (279, true)] else
  bif i == 1125 then [(211, false), (258, false), (280, true)] else
  bif i == 1126 then [(211, false), (259, false), (281, true)] else
  bif i == 1127 then [(211, false), (260, false), (282, true)] else
  bif i == 1128 then [(211, false), (261, false), (283, true)] else
  []

noncomputable def databaseLLRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1122 then databaseLLRLRRLLRL i else databaseLLRLRRLLRR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i.blt 1116 then databaseLLRLRRLLL i else databaseLLRLRRLLR i

noncomputable def databaseLLRLRRLRLL (i : Nat) : Clause :=
  bif i == 1129 then [(211, false), (262, false), (284, true)] else
  bif i == 1130 then [(211, false), (263, false), (285, true)] else
  bif i == 1131 then [(211, false), (264, false), (286, true)] else
  bif i == 1132 then [(211, false), (265, false), (287, true)] else
  bif i == 1133 then [(211, false), (266, false)] else
  bif i == 1134 then [(212, false), (279, true)] else
  []

noncomputable def databaseLLRLRRLRLR (i : Nat) : Clause :=
  bif i == 1135 then [(212, false), (257, false), (280, true)] else
  bif i == 1136 then [(212, false), (258, false), (281, true)] else
  bif i == 1137 then [(212, false), (259, false), (282, true)] else
  bif i == 1138 then [(212, false), (260, false), (283, true)] else
  bif i == 1139 then [(212, false), (261, false), (284, true)] else
  bif i == 1140 then [(212, false), (262, false), (285, true)] else
  []

noncomputable def databaseLLRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1135 then databaseLLRLRRLRLL i else databaseLLRLRRLRLR i

noncomputable def databaseLLRLRRLRRL (i : Nat) : Clause :=
  bif i == 1141 then [(212, false), (263, false), (286, true)] else
  bif i == 1142 then [(212, false), (264, false), (287, true)] else
  bif i == 1143 then [(212, false), (265, false)] else
  bif i == 1144 then [(213, false), (280, true)] else
  bif i == 1145 then [(213, false), (257, false), (281, true)] else
  bif i == 1146 then [(213, false), (258, false), (282, true)] else
  []

noncomputable def databaseLLRLRRLRRR (i : Nat) : Clause :=
  bif i == 1147 then [(213, false), (259, false), (283, true)] else
  bif i == 1148 then [(213, false), (260, false), (284, true)] else
  bif i == 1149 then [(213, false), (261, false), (285, true)] else
  bif i == 1150 then [(213, false), (262, false), (286, true)] else
  bif i == 1151 then [(213, false), (263, false), (287, true)] else
  bif i == 1152 then [(213, false), (264, false)] else
  bif i == 1153 then [(214, false), (281, true)] else
  []

noncomputable def databaseLLRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1147 then databaseLLRLRRLRRL i else databaseLLRLRRLRRR i

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i.blt 1141 then databaseLLRLRRLRL i else databaseLLRLRRLRR i

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 1129 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRLLL (i : Nat) : Clause :=
  bif i == 1154 then [(214, false), (257, false), (282, true)] else
  bif i == 1155 then [(214, false), (258, false), (283, true)] else
  bif i == 1156 then [(214, false), (259, false), (284, true)] else
  bif i == 1157 then [(214, false), (260, false), (285, true)] else
  bif i == 1158 then [(214, false), (261, false), (286, true)] else
  bif i == 1159 then [(214, false), (262, false), (287, true)] else
  []

noncomputable def databaseLLRLRRRLLR (i : Nat) : Clause :=
  bif i == 1160 then [(214, false), (263, false)] else
  bif i == 1161 then [(215, false), (282, true)] else
  bif i == 1162 then [(215, false), (257, false), (283, true)] else
  bif i == 1163 then [(215, false), (258, false), (284, true)] else
  bif i == 1164 then [(215, false), (259, false), (285, true)] else
  bif i == 1165 then [(215, false), (260, false), (286, true)] else
  []

noncomputable def databaseLLRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseLLRLRRRLLL i else databaseLLRLRRRLLR i

noncomputable def databaseLLRLRRRLRL (i : Nat) : Clause :=
  bif i == 1166 then [(215, false), (261, false), (287, true)] else
  bif i == 1167 then [(215, false), (262, false)] else
  bif i == 1168 then [(216, false), (283, true)] else
  bif i == 1169 then [(216, false), (257, false), (284, true)] else
  bif i == 1170 then [(216, false), (258, false), (285, true)] else
  bif i == 1171 then [(216, false), (259, false), (286, true)] else
  []

noncomputable def databaseLLRLRRRLRR (i : Nat) : Clause :=
  bif i == 1172 then [(216, false), (260, false), (287, true)] else
  bif i == 1173 then [(216, false), (261, false)] else
  bif i == 1174 then [(271, false), (288, true)] else
  bif i == 1175 then [(272, false), (289, true)] else
  bif i == 1176 then [(273, false), (290, true)] else
  bif i == 1177 then [(274, false), (291, true)] else
  bif i == 1178 then [(275, false), (292, true)] else
  []

noncomputable def databaseLLRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1172 then databaseLLRLRRRLRL i else databaseLLRLRRRLRR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i.blt 1166 then databaseLLRLRRRLL i else databaseLLRLRRRLR i

noncomputable def databaseLLRLRRRRLL (i : Nat) : Clause :=
  bif i == 1179 then [(276, false), (293, true)] else
  bif i == 1180 then [(277, false), (294, true)] else
  bif i == 1181 then [(278, false), (295, true)] else
  bif i == 1182 then [(279, false), (296, true)] else
  bif i == 1183 then [(280, false), (297, true)] else
  bif i == 1184 then [(281, false), (298, true)] else
  []

noncomputable def databaseLLRLRRRRLR (i : Nat) : Clause :=
  bif i == 1185 then [(282, false), (299, true)] else
  bif i == 1186 then [(283, false), (300, true)] else
  bif i == 1187 then [(284, false), (301, true)] else
  bif i == 1188 then [(285, false), (302, true)] else
  bif i == 1189 then [(286, false), (303, true)] else
  bif i == 1190 then [(287, false), (304, true)] else
  bif i == 1191 then [(151, false), (288, true)] else
  []

noncomputable def databaseLLRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1185 then databaseLLRLRRRRLL i else databaseLLRLRRRRLR i

noncomputable def databaseLLRLRRRRRL (i : Nat) : Clause :=
  bif i == 1192 then [(151, false), (271, false), (289, true)] else
  bif i == 1193 then [(151, false), (272, false), (290, true)] else
  bif i == 1194 then [(151, false), (273, false), (291, true)] else
  bif i == 1195 then [(151, false), (274, false), (292, true)] else
  bif i == 1196 then [(151, false), (275, false), (293, true)] else
  bif i == 1197 then [(151, false), (276, false), (294, true)] else
  []

noncomputable def databaseLLRLRRRRRR (i : Nat) : Clause :=
  bif i == 1198 then [(151, false), (277, false), (295, true)] else
  bif i == 1199 then [(151, false), (278, false), (296, true)] else
  bif i == 1200 then [(151, false), (279, false), (297, true)] else
  bif i == 1201 then [(151, false), (280, false), (298, true)] else
  bif i == 1202 then [(151, false), (281, false), (299, true)] else
  bif i == 1203 then [(151, false), (282, false), (300, true)] else
  bif i == 1204 then [(151, false), (283, false), (301, true)] else
  []

noncomputable def databaseLLRLRRRRR (i : Nat) : Clause :=
  bif i.blt 1198 then databaseLLRLRRRRRL i else databaseLLRLRRRRRR i

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i.blt 1192 then databaseLLRLRRRRL i else databaseLLRLRRRRR i

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  bif i.blt 1179 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  bif i.blt 1154 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  bif i.blt 1104 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  bif i.blt 1004 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLLLL (i : Nat) : Clause :=
  bif i == 1205 then [(151, false), (284, false), (302, true)] else
  bif i == 1206 then [(151, false), (285, false), (303, true)] else
  bif i == 1207 then [(151, false), (286, false), (304, true)] else
  bif i == 1208 then [(151, false), (287, false)] else
  bif i == 1209 then [(152, false), (289, true)] else
  bif i == 1210 then [(152, false), (271, false), (290, true)] else
  []

noncomputable def databaseLLRRLLLLLR (i : Nat) : Clause :=
  bif i == 1211 then [(152, false), (272, false), (291, true)] else
  bif i == 1212 then [(152, false), (273, false), (292, true)] else
  bif i == 1213 then [(152, false), (274, false), (293, true)] else
  bif i == 1214 then [(152, false), (275, false), (294, true)] else
  bif i == 1215 then [(152, false), (276, false), (295, true)] else
  bif i == 1216 then [(152, false), (277, false), (296, true)] else
  []

noncomputable def databaseLLRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1211 then databaseLLRRLLLLLL i else databaseLLRRLLLLLR i

noncomputable def databaseLLRRLLLLRL (i : Nat) : Clause :=
  bif i == 1217 then [(152, false), (278, false), (297, true)] else
  bif i == 1218 then [(152, false), (279, false), (298, true)] else
  bif i == 1219 then [(152, false), (280, false), (299, true)] else
  bif i == 1220 then [(152, false), (281, false), (300, true)] else
  bif i == 1221 then [(152, false), (282, false), (301, true)] else
  bif i == 1222 then [(152, false), (283, false), (302, true)] else
  []

noncomputable def databaseLLRRLLLLRR (i : Nat) : Clause :=
  bif i == 1223 then [(152, false), (284, false), (303, true)] else
  bif i == 1224 then [(152, false), (285, false), (304, true)] else
  bif i == 1225 then [(152, false), (286, false)] else
  bif i == 1226 then [(153, false), (290, true)] else
  bif i == 1227 then [(153, false), (271, false), (291, true)] else
  bif i == 1228 then [(153, false), (272, false), (292, true)] else
  bif i == 1229 then [(153, false), (273, false), (293, true)] else
  []

noncomputable def databaseLLRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1223 then databaseLLRRLLLLRL i else databaseLLRRLLLLRR i

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  bif i.blt 1217 then databaseLLRRLLLLL i else databaseLLRRLLLLR i

noncomputable def databaseLLRRLLLRLL (i : Nat) : Clause :=
  bif i == 1230 then [(153, false), (274, false), (294, true)] else
  bif i == 1231 then [(153, false), (275, false), (295, true)] else
  bif i == 1232 then [(153, false), (276, false), (296, true)] else
  bif i == 1233 then [(153, false), (277, false), (297, true)] else
  bif i == 1234 then [(153, false), (278, false), (298, true)] else
  bif i == 1235 then [(153, false), (279, false), (299, true)] else
  []

noncomputable def databaseLLRRLLLRLR (i : Nat) : Clause :=
  bif i == 1236 then [(153, false), (280, false), (300, true)] else
  bif i == 1237 then [(153, false), (281, false), (301, true)] else
  bif i == 1238 then [(153, false), (282, false), (302, true)] else
  bif i == 1239 then [(153, false), (283, false), (303, true)] else
  bif i == 1240 then [(153, false), (284, false), (304, true)] else
  bif i == 1241 then [(153, false), (285, false)] else
  []

noncomputable def databaseLLRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1236 then databaseLLRRLLLRLL i else databaseLLRRLLLRLR i

noncomputable def databaseLLRRLLLRRL (i : Nat) : Clause :=
  bif i == 1242 then [(154, false), (291, true)] else
  bif i == 1243 then [(154, false), (271, false), (292, true)] else
  bif i == 1244 then [(154, false), (272, false), (293, true)] else
  bif i == 1245 then [(154, false), (273, false), (294, true)] else
  bif i == 1246 then [(154, false), (274, false), (295, true)] else
  bif i == 1247 then [(154, false), (275, false), (296, true)] else
  []

noncomputable def databaseLLRRLLLRRR (i : Nat) : Clause :=
  bif i == 1248 then [(154, false), (276, false), (297, true)] else
  bif i == 1249 then [(154, false), (277, false), (298, true)] else
  bif i == 1250 then [(154, false), (278, false), (299, true)] else
  bif i == 1251 then [(154, false), (279, false), (300, true)] else
  bif i == 1252 then [(154, false), (280, false), (301, true)] else
  bif i == 1253 then [(154, false), (281, false), (302, true)] else
  bif i == 1254 then [(154, false), (282, false), (303, true)] else
  []

noncomputable def databaseLLRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1248 then databaseLLRRLLLRRL i else databaseLLRRLLLRRR i

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i.blt 1242 then databaseLLRRLLLRL i else databaseLLRRLLLRR i

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 1230 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRLLL (i : Nat) : Clause :=
  bif i == 1255 then [(154, false), (283, false), (304, true)] else
  bif i == 1256 then [(154, false), (284, false)] else
  bif i == 1257 then [(155, false), (292, true)] else
  bif i == 1258 then [(155, false), (271, false), (293, true)] else
  bif i == 1259 then [(155, false), (272, false), (294, true)] else
  bif i == 1260 then [(155, false), (273, false), (295, true)] else
  []

noncomputable def databaseLLRRLLRLLR (i : Nat) : Clause :=
  bif i == 1261 then [(155, false), (274, false), (296, true)] else
  bif i == 1262 then [(155, false), (275, false), (297, true)] else
  bif i == 1263 then [(155, false), (276, false), (298, true)] else
  bif i == 1264 then [(155, false), (277, false), (299, true)] else
  bif i == 1265 then [(155, false), (278, false), (300, true)] else
  bif i == 1266 then [(155, false), (279, false), (301, true)] else
  []

noncomputable def databaseLLRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1261 then databaseLLRRLLRLLL i else databaseLLRRLLRLLR i

noncomputable def databaseLLRRLLRLRL (i : Nat) : Clause :=
  bif i == 1267 then [(155, false), (280, false), (302, true)] else
  bif i == 1268 then [(155, false), (281, false), (303, true)] else
  bif i == 1269 then [(155, false), (282, false), (304, true)] else
  bif i == 1270 then [(155, false), (283, false)] else
  bif i == 1271 then [(156, false), (293, true)] else
  bif i == 1272 then [(156, false), (271, false), (294, true)] else
  []

noncomputable def databaseLLRRLLRLRR (i : Nat) : Clause :=
  bif i == 1273 then [(156, false), (272, false), (295, true)] else
  bif i == 1274 then [(156, false), (273, false), (296, true)] else
  bif i == 1275 then [(156, false), (274, false), (297, true)] else
  bif i == 1276 then [(156, false), (275, false), (298, true)] else
  bif i == 1277 then [(156, false), (276, false), (299, true)] else
  bif i == 1278 then [(156, false), (277, false), (300, true)] else
  bif i == 1279 then [(156, false), (278, false), (301, true)] else
  []

noncomputable def databaseLLRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1273 then databaseLLRRLLRLRL i else databaseLLRRLLRLRR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i.blt 1267 then databaseLLRRLLRLL i else databaseLLRRLLRLR i

noncomputable def databaseLLRRLLRRLL (i : Nat) : Clause :=
  bif i == 1280 then [(156, false), (279, false), (302, true)] else
  bif i == 1281 then [(156, false), (280, false), (303, true)] else
  bif i == 1282 then [(156, false), (281, false), (304, true)] else
  bif i == 1283 then [(156, false), (282, false)] else
  bif i == 1284 then [(157, false), (294, true)] else
  bif i == 1285 then [(157, false), (271, false), (295, true)] else
  []

noncomputable def databaseLLRRLLRRLR (i : Nat) : Clause :=
  bif i == 1286 then [(157, false), (272, false), (296, true)] else
  bif i == 1287 then [(157, false), (273, false), (297, true)] else
  bif i == 1288 then [(157, false), (274, false), (298, true)] else
  bif i == 1289 then [(157, false), (275, false), (299, true)] else
  bif i == 1290 then [(157, false), (276, false), (300, true)] else
  bif i == 1291 then [(157, false), (277, false), (301, true)] else
  []

noncomputable def databaseLLRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1286 then databaseLLRRLLRRLL i else databaseLLRRLLRRLR i

noncomputable def databaseLLRRLLRRRL (i : Nat) : Clause :=
  bif i == 1292 then [(157, false), (278, false), (302, true)] else
  bif i == 1293 then [(157, false), (279, false), (303, true)] else
  bif i == 1294 then [(157, false), (280, false), (304, true)] else
  bif i == 1295 then [(157, false), (281, false)] else
  bif i == 1296 then [(158, false), (295, true)] else
  bif i == 1297 then [(158, false), (271, false), (296, true)] else
  []

noncomputable def databaseLLRRLLRRRR (i : Nat) : Clause :=
  bif i == 1298 then [(158, false), (272, false), (297, true)] else
  bif i == 1299 then [(158, false), (273, false), (298, true)] else
  bif i == 1300 then [(158, false), (274, false), (299, true)] else
  bif i == 1301 then [(158, false), (275, false), (300, true)] else
  bif i == 1302 then [(158, false), (276, false), (301, true)] else
  bif i == 1303 then [(158, false), (277, false), (302, true)] else
  bif i == 1304 then [(158, false), (278, false), (303, true)] else
  []

noncomputable def databaseLLRRLLRRR (i : Nat) : Clause :=
  bif i.blt 1298 then databaseLLRRLLRRRL i else databaseLLRRLLRRRR i

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i.blt 1292 then databaseLLRRLLRRL i else databaseLLRRLLRRR i

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 1280 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 1255 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLLLL (i : Nat) : Clause :=
  bif i == 1305 then [(158, false), (279, false), (304, true)] else
  bif i == 1306 then [(158, false), (280, false)] else
  bif i == 1307 then [(159, false), (296, true)] else
  bif i == 1308 then [(159, false), (271, false), (297, true)] else
  bif i == 1309 then [(159, false), (272, false), (298, true)] else
  bif i == 1310 then [(159, false), (273, false), (299, true)] else
  []

noncomputable def databaseLLRRLRLLLR (i : Nat) : Clause :=
  bif i == 1311 then [(159, false), (274, false), (300, true)] else
  bif i == 1312 then [(159, false), (275, false), (301, true)] else
  bif i == 1313 then [(159, false), (276, false), (302, true)] else
  bif i == 1314 then [(159, false), (277, false), (303, true)] else
  bif i == 1315 then [(159, false), (278, false), (304, true)] else
  bif i == 1316 then [(159, false), (279, false)] else
  []

noncomputable def databaseLLRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1311 then databaseLLRRLRLLLL i else databaseLLRRLRLLLR i

noncomputable def databaseLLRRLRLLRL (i : Nat) : Clause :=
  bif i == 1317 then [(160, false), (297, true)] else
  bif i == 1318 then [(160, false), (271, false), (298, true)] else
  bif i == 1319 then [(160, false), (272, false), (299, true)] else
  bif i == 1320 then [(160, false), (273, false), (300, true)] else
  bif i == 1321 then [(160, false), (274, false), (301, true)] else
  bif i == 1322 then [(160, false), (275, false), (302, true)] else
  []

noncomputable def databaseLLRRLRLLRR (i : Nat) : Clause :=
  bif i == 1323 then [(160, false), (276, false), (303, true)] else
  bif i == 1324 then [(160, false), (277, false), (304, true)] else
  bif i == 1325 then [(160, false), (278, false)] else
  bif i == 1326 then [(161, false), (298, true)] else
  bif i == 1327 then [(161, false), (271, false), (299, true)] else
  bif i == 1328 then [(161, false), (272, false), (300, true)] else
  bif i == 1329 then [(161, false), (273, false), (301, true)] else
  []

noncomputable def databaseLLRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1323 then databaseLLRRLRLLRL i else databaseLLRRLRLLRR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i.blt 1317 then databaseLLRRLRLLL i else databaseLLRRLRLLR i

noncomputable def databaseLLRRLRLRLL (i : Nat) : Clause :=
  bif i == 1330 then [(161, false), (274, false), (302, true)] else
  bif i == 1331 then [(161, false), (275, false), (303, true)] else
  bif i == 1332 then [(161, false), (276, false), (304, true)] else
  bif i == 1333 then [(161, false), (277, false)] else
  bif i == 1334 then [(162, false), (299, true)] else
  bif i == 1335 then [(162, false), (271, false), (300, true)] else
  []

noncomputable def databaseLLRRLRLRLR (i : Nat) : Clause :=
  bif i == 1336 then [(162, false), (272, false), (301, true)] else
  bif i == 1337 then [(162, false), (273, false), (302, true)] else
  bif i == 1338 then [(162, false), (274, false), (303, true)] else
  bif i == 1339 then [(162, false), (275, false), (304, true)] else
  bif i == 1340 then [(162, false), (276, false)] else
  bif i == 1341 then [(163, false), (300, true)] else
  []

noncomputable def databaseLLRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1336 then databaseLLRRLRLRLL i else databaseLLRRLRLRLR i

noncomputable def databaseLLRRLRLRRL (i : Nat) : Clause :=
  bif i == 1342 then [(163, false), (271, false), (301, true)] else
  bif i == 1343 then [(163, false), (272, false), (302, true)] else
  bif i == 1344 then [(163, false), (273, false), (303, true)] else
  bif i == 1345 then [(163, false), (274, false), (304, true)] else
  bif i == 1346 then [(163, false), (275, false)] else
  bif i == 1347 then [(164, false), (301, true)] else
  []

noncomputable def databaseLLRRLRLRRR (i : Nat) : Clause :=
  bif i == 1348 then [(164, false), (271, false), (302, true)] else
  bif i == 1349 then [(164, false), (272, false), (303, true)] else
  bif i == 1350 then [(164, false), (273, false), (304, true)] else
  bif i == 1351 then [(164, false), (274, false)] else
  bif i == 1352 then [(165, false), (302, true)] else
  bif i == 1353 then [(165, false), (271, false), (303, true)] else
  bif i == 1354 then [(165, false), (272, false), (304, true)] else
  []

noncomputable def databaseLLRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1348 then databaseLLRRLRLRRL i else databaseLLRRLRLRRR i

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i.blt 1342 then databaseLLRRLRLRL i else databaseLLRRLRLRR i

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 1330 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRLLL (i : Nat) : Clause :=
  bif i == 1355 then [(165, false), (273, false)] else
  bif i == 1356 then [(166, false), (303, true)] else
  bif i == 1357 then [(166, false), (271, false), (304, true)] else
  bif i == 1358 then [(166, false), (272, false)] else
  bif i == 1359 then [(167, false), (304, true)] else
  bif i == 1360 then [(167, false), (271, false)] else
  []

noncomputable def databaseLLRRLRRLLR (i : Nat) : Clause :=
  bif i == 1361 then [(50, true)] else
  bif i == 1362 then [(51, true)] else
  bif i == 1363 then [(52, true)] else
  bif i == 1364 then [(131, true)] else
  bif i == 1365 then [(112, true)] else
  bif i == 1366 then [(139, true)] else
  []

noncomputable def databaseLLRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1361 then databaseLLRRLRRLLL i else databaseLLRRLRRLLR i

noncomputable def databaseLLRRLRRLRL (i : Nat) : Clause :=
  bif i == 1367 then [(197, true)] else
  bif i == 1368 then [(204, true)] else
  bif i == 1369 then [(178, true)] else
  bif i == 1370 then [(205, true)] else
  bif i == 1371 then [(193, true), (39, false)] else
  bif i == 1372 then [(189, true), (191, true), (34, false)] else
  []

noncomputable def databaseLLRRLRRLRR (i : Nat) : Clause :=
  bif i == 1373 then [(191, false), (198, true)] else
  bif i == 1374 then [(36, true), (206, true)] else
  bif i == 1375 then [(173, false), (32, false), (35, false), (38, false), (179, true)] else
  bif i == 1376 then [(24, true), (27, false), (29, false), (31, false), (128, true)] else
  bif i == 1377 then [(125, false), (132, true)] else
  bif i == 1378 then [(20, true), (132, true)] else
  bif i == 1379 then [(32, false), (177, false), (280, true), (26, true), (11, false), (14, false), (16, false), (18, false), (27, true), (23, false), (24, false), (25, false), (20, false)] else
  []

noncomputable def databaseLLRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1373 then databaseLLRRLRRLRL i else databaseLLRRLRRLRR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i.blt 1367 then databaseLLRRLRRLL i else databaseLLRRLRRLR i

noncomputable def databaseLLRRLRRRLL (i : Nat) : Clause :=
  bif i == 1380 then [(250, true)] else
  bif i == 1381 then [(257, true)] else
  bif i == 1382 then [(239, true), (231, true)] else
  bif i == 1383 then [(226, false), (183, false), (186, false), (280, true)] else
  bif i == 1384 then [(183, false), (32, true), (280, true), (15, false), (16, false), (24, false), (25, false)] else
  bif i == 1385 then [(177, false), (38, false), (66, false), (26, true), (11, false), (7, true), (14, false), (15, false), (13, false), (16, false), (18, false), (27, true), (23, false), (24, false), (25, false), (20, false)] else
  []

noncomputable def databaseLLRRLRRRLR (i : Nat) : Clause :=
  bif i == 1386 then [(38, false), (6, false), (79, true), (10, false), (14, false), (15, false), (13, false), (16, false), (18, false), (21, false), (23, false), (19, false), (24, false), (25, false), (20, false)] else
  bif i == 1387 then [(184, false), (211, true), (194, false), (26, true), (176, false), (16, false), (27, true), (24, false), (20, false)] else
  bif i == 1388 then [(31, false), (38, true), (280, true), (26, true), (176, false), (11, false), (15, false), (13, false), (16, false), (27, true), (21, false), (19, false), (24, false), (25, false), (20, false)] else
  bif i == 1389 then [(6, false), (79, true), (10, false), (14, false), (15, false), (13, false), (16, false), (18, false), (21, false), (23, false), (19, false), (24, false), (25, false), (20, false)] else
  bif i == 1390 then [(230, true)] else
  bif i == 1391 then [(258, true)] else
  bif i == 1392 then [(40, false), (70, true), (29, false), (32, false), (24, false), (18, false), (16, false)] else
  []

noncomputable def databaseLLRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1386 then databaseLLRRLRRRLL i else databaseLLRRLRRRLR i

noncomputable def databaseLLRRLRRRRL (i : Nat) : Clause :=
  bif i == 1393 then [(63, true)] else
  bif i == 1394 then [(128, true), (31, false), (27, false), (22, true), (29, false)] else
  bif i == 1395 then [(227, true), (40, false), (45, true), (41, false)] else
  bif i == 1396 then [(219, true), (261, true), (240, false), (45, true), (29, false), (34, false), (41, false)] else
  bif i == 1397 then [(261, true), (240, false), (45, true), (29, false), (34, false), (41, false)] else
  bif i == 1398 then [(199, true), (189, false), (38, true), (47, false), (42, false)] else
  []

noncomputable def databaseLLRRLRRRRR (i : Nat) : Clause :=
  bif i == 1399 then [(121, false), (126, false), (31, false), (144, true), (32, false), (47, false), (39, false), (22, true), (41, false)] else
  bif i == 1400 then [(76, false), (83, true), (9, false)] else
  bif i == 1401 then [(8, false), (91, true), (9, false)] else
  bif i == 1402 then [(118, false), (128, false), (107, true), (143, true), (105, false), (20, false)] else
  bif i == 1403 then [(64, true), (5, true)] else
  bif i == 1404 then [(32, true), (198, true)] else
  bif i == 1405 then [(220, true), (33, false), (35, false), (37, false), (40, true)] else
  []

noncomputable def databaseLLRRLRRRR (i : Nat) : Clause :=
  bif i.blt 1399 then databaseLLRRLRRRRL i else databaseLLRRLRRRRR i

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i.blt 1393 then databaseLLRRLRRRL i else databaseLLRRLRRRR i

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 1380 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 1355 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 1305 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLLLL (i : Nat) : Clause :=
  bif i == 1406 then [(6, true), (91, true)] else
  bif i == 1407 then [(76, false), (83, true)] else
  bif i == 1408 then [(109, true), (133, true), (78, false), (91, true)] else
  bif i == 1409 then [(142, true), (13, true), (78, false), (91, true)] else
  bif i == 1410 then [(141, true), (102, false), (19, false), (107, false), (22, false)] else
  bif i == 1411 then [(191, true), (227, true), (33, false), (28, false), (23, false), (30, false)] else
  []

noncomputable def databaseLLRRRLLLLR (i : Nat) : Clause :=
  bif i == 1412 then [(48, true), (251, true), (45, false), (43, false)] else
  bif i == 1413 then [(133, true), (21, false), (118, false), (17, false), (23, false), (24, true)] else
  bif i == 1414 then [(260, true), (198, true), (42, true), (222, false), (39, true), (32, false)] else
  bif i == 1415 then [(217, true), (44, false), (198, true), (32, false)] else
  bif i == 1416 then [(82, true), (91, true)] else
  bif i == 1417 then [(0, true), (64, true)] else
  []

noncomputable def databaseLLRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1412 then databaseLLRRRLLLLL i else databaseLLRRRLLLLR i

noncomputable def databaseLLRRRLLLRL (i : Nat) : Clause :=
  bif i == 1418 then [(16, true), (113, true), (19, false), (11, false)] else
  bif i == 1419 then [(1, true), (64, true), (6, false)] else
  bif i == 1420 then [(60, true), (12, false), (70, true), (75, true), (0, false), (5, false), (6, false)] else
  bif i == 1421 then [(118, false), (128, false), (143, true), (121, true), (14, true), (7, false), (3, false), (109, false), (11, false)] else
  bif i == 1422 then [(198, true), (191, true), (33, true)] else
  bif i == 1423 then [(259, true), (246, false)] else
  []

noncomputable def databaseLLRRRLLLRR (i : Nat) : Clause :=
  bif i == 1424 then [(198, true), (33, true)] else
  bif i == 1425 then [(232, true), (42, true), (44, true), (37, false)] else
  bif i == 1426 then [(259, true), (219, false)] else
  bif i == 1427 then [(38, true), (199, true), (184, false), (27, false), (17, false), (22, false)] else
  bif i == 1428 then [(91, true), (27, false), (22, false), (17, false)] else
  bif i == 1429 then [(143, true), (14, true), (20, false), (110, false), (120, false), (24, true), (30, false), (35, false)] else
  bif i == 1430 then [(234, true), (41, true), (227, false), (44, true), (30, false), (35, false), (39, true), (222, false)] else
  []

noncomputable def databaseLLRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1424 then databaseLLRRRLLLRL i else databaseLLRRRLLLRR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i.blt 1418 then databaseLLRRRLLLL i else databaseLLRRRLLLR i

noncomputable def databaseLLRRRLLRLL (i : Nat) : Clause :=
  bif i == 1431 then [(91, true), (9, false), (82, false), (13, false)] else
  bif i == 1432 then [(72, true), (7, true), (2, false), (4, false), (0, false), (69, false)] else
  bif i == 1433 then [(78, true), (9, false), (13, false)] else
  bif i == 1434 then [(64, true), (84, true), (9, false), (69, false), (3, true), (13, false)] else
  bif i == 1435 then [(92, true), (9, false), (69, false), (3, true), (13, false)] else
  bif i == 1436 then [(125, true), (26, false), (27, false), (23, false)] else
  []

noncomputable def databaseLLRRRLLRLR (i : Nat) : Clause :=
  bif i == 1437 then [(227, false), (237, false), (261, true), (43, false), (39, true), (37, false)] else
  bif i == 1438 then [(220, false), (48, false), (45, true), (261, true)] else
  bif i == 1439 then [(189, false), (176, false), (32, true), (34, true), (43, false), (209, true), (48, false)] else
  bif i == 1440 then [(177, false), (32, true), (34, true), (43, false), (209, true), (48, false)] else
  bif i == 1441 then [(29, true), (31, true), (32, true), (34, true), (43, false), (45, false), (40, false), (209, true), (48, false)] else
  bif i == 1442 then [(29, true), (32, true), (34, true), (43, false), (45, false), (46, false), (40, false), (41, false), (209, true), (48, false)] else
  []

noncomputable def databaseLLRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1437 then databaseLLRRRLLRLL i else databaseLLRRRLLRLR i

noncomputable def databaseLLRRRLLRRL (i : Nat) : Clause :=
  bif i == 1443 then [(114, true), (24, false), (14, true), (21, false), (13, true), (27, false)] else
  bif i == 1444 then [(259, true), (224, false), (46, false)] else
  bif i == 1445 then [(39, false), (42, false), (43, false), (231, false), (45, false), (36, false), (277, true)] else
  bif i == 1446 then [(226, true), (44, false), (39, true), (260, true)] else
  bif i == 1447 then [(47, false), (42, false), (41, false), (44, false), (189, false), (199, true)] else
  bif i == 1448 then [(47, true), (240, true), (44, false)] else
  []

noncomputable def databaseLLRRRLLRRR (i : Nat) : Clause :=
  bif i == 1449 then [(44, false), (39, true), (260, true), (189, false), (199, true), (219, false)] else
  bif i == 1450 then [(44, true), (260, true), (189, false), (199, true), (219, false)] else
  bif i == 1451 then [(184, false), (47, false), (42, false), (189, false), (199, true)] else
  bif i == 1452 then [(37, false), (47, false), (42, false), (39, false), (36, true), (207, true)] else
  bif i == 1453 then [(47, false), (42, false), (39, false), (36, true), (207, true)] else
  bif i == 1454 then [(42, false), (260, true), (36, true), (207, true), (219, false)] else
  bif i == 1455 then [(36, true), (219, false), (277, true)] else
  []

noncomputable def databaseLLRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1449 then databaseLLRRRLLRRL i else databaseLLRRRLLRRR i

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i.blt 1443 then databaseLLRRRLLRL i else databaseLLRRRLLRR i

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 1431 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRLLL (i : Nat) : Clause :=
  bif i == 1456 then [(260, true), (44, false), (42, true), (219, false)] else
  bif i == 1457 then [(44, false), (42, true), (219, false), (277, true)] else
  bif i == 1458 then [(42, true), (219, false), (277, true)] else
  bif i == 1459 then [(175, true), (198, true)] else
  bif i == 1460 then [(46, true), (47, true), (252, true)] else
  bif i == 1461 then [(206, true), (252, true), (44, true), (42, false), (36, false), (233, true)] else
  []

noncomputable def databaseLLRRRLRLLR (i : Nat) : Clause :=
  bif i == 1462 then [(44, true), (219, false), (277, true)] else
  bif i == 1463 then [(47, false), (38, true), (32, false), (42, false), (36, false), (199, true)] else
  bif i == 1464 then [(38, true), (32, false), (219, false), (277, true)] else
  bif i == 1465 then [(206, true), (170, false)] else
  bif i == 1466 then [(231, true), (40, true), (44, false), (42, false), (219, false)] else
  bif i == 1467 then [(32, false), (219, false), (277, true)] else
  []

noncomputable def databaseLLRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1462 then databaseLLRRRLRLLL i else databaseLLRRRLRLLR i

noncomputable def databaseLLRRRLRLRL (i : Nat) : Clause :=
  bif i == 1468 then [(38, false), (219, false), (277, true)] else
  bif i == 1469 then [(219, false), (277, true)] else
  bif i == 1470 then [(199, true), (32, true), (36, false), (38, true), (193, false)] else
  bif i == 1471 then [(32, true), (36, false), (38, true), (277, true)] else
  bif i == 1472 then [(199, false), (32, false), (36, false), (277, true)] else
  bif i == 1473 then [(259, true), (199, true), (32, false), (36, false), (38, true), (217, true)] else
  []

noncomputable def databaseLLRRRLRLRR (i : Nat) : Clause :=
  bif i == 1474 then [(31, true), (179, true)] else
  bif i == 1475 then [(251, true), (46, true)] else
  bif i == 1476 then [(36, false), (38, true), (277, true)] else
  bif i == 1477 then [(46, true), (38, true), (277, true)] else
  bif i == 1478 then [(207, true), (36, true), (38, true), (39, false)] else
  bif i == 1479 then [(33, false), (38, true), (277, true)] else
  bif i == 1480 then [(38, true), (277, true)] else
  []

noncomputable def databaseLLRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1474 then databaseLLRRRLRLRL i else databaseLLRRRLRLRR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i.blt 1468 then databaseLLRRRLRLL i else databaseLLRRRLRLR i

noncomputable def databaseLLRRRLRRLL (i : Nat) : Clause :=
  bif i == 1481 then [(194, false), (184, false), (277, true)] else
  bif i == 1482 then [(259, true), (277, true)] else
  bif i == 1483 then [(33, true), (277, true)] else
  bif i == 1484 then [(189, true), (277, true)] else
  bif i == 1485 then [(277, true)] else
  bif i == 1486 then [(161, false)] else
  []

noncomputable def databaseLLRRRLRRLR (i : Nat) : Clause :=
  bif i == 1487 then [(128, true), (28, false), (24, true), (34, false), (31, false)] else
  bif i == 1488 then [(26, false), (105, true), (2, false), (0, false), (39, false), (38, false)] else
  bif i == 1489 then [(23, false), (103, true), (32, false), (31, false), (47, false), (39, false), (41, false)] else
  bif i == 1490 then [(132, true), (19, true)] else
  bif i == 1491 then [(48, false), (49, false)] else
  bif i == 1492 then [(43, false), (45, false), (47, false), (49, false)] else
  []

noncomputable def databaseLLRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1487 then databaseLLRRRLRRLL i else databaseLLRRRLRRLR i

noncomputable def databaseLLRRRLRRRL (i : Nat) : Clause :=
  bif i == 1493 then [(48, false), (44, false), (46, false)] else
  bif i == 1494 then [(47, false), (44, false), (41, false), (38, false)] else
  bif i == 1495 then [(48, false), (42, false), (45, false), (39, false)] else
  bif i == 1496 then [(43, false), (49, false), (46, false), (40, false)] else
  bif i == 1497 then [(34, false), (46, false), (38, false), (42, false)] else
  bif i == 1498 then [(43, false), (47, false), (39, false), (35, false)] else
  []

noncomputable def databaseLLRRRLRRRR (i : Nat) : Clause :=
  bif i == 1499 then [(48, false), (44, false), (36, false), (40, false)] else
  bif i == 1500 then [(30, false), (45, false), (35, false), (40, false)] else
  bif i == 1501 then [(46, false), (36, false), (41, false), (31, false)] else
  bif i == 1502 then [(37, false), (32, false), (47, false), (42, false)] else
  bif i == 1503 then [(26, false), (44, false), (38, false), (32, false)] else
  bif i == 1504 then [(27, false), (45, false), (39, false), (33, false)] else
  bif i == 1505 then [(28, false), (46, false), (40, false), (34, false)] else
  []

noncomputable def databaseLLRRRLRRR (i : Nat) : Clause :=
  bif i.blt 1499 then databaseLLRRRLRRRL i else databaseLLRRRLRRRR i

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i.blt 1493 then databaseLLRRRLRRL i else databaseLLRRRLRRR i

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 1481 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 1456 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLLLL (i : Nat) : Clause :=
  bif i == 1506 then [(22, false), (29, false), (43, false), (36, false)] else
  bif i == 1507 then [(23, false), (37, false), (44, false), (30, false)] else
  bif i == 1508 then [(24, false), (45, false), (31, false), (38, false)] else
  bif i == 1509 then [(18, false), (26, false), (34, false), (42, false)] else
  bif i == 1510 then [(19, false), (27, false), (35, false), (43, false)] else
  bif i == 1511 then [(28, false), (20, false), (44, false), (36, false)] else
  []

noncomputable def databaseLLRRRRLLLR (i : Nat) : Clause :=
  bif i == 1512 then [(14, false), (23, false), (41, false), (32, false)] else
  bif i == 1513 then [(15, false), (24, false), (33, false), (42, false)] else
  bif i == 1514 then [(16, false), (25, false), (34, false), (43, false)] else
  bif i == 1515 then [(10, false), (20, false), (40, false), (30, false)] else
  bif i == 1516 then [(11, false), (21, false), (31, false), (41, false)] else
  bif i == 1517 then [(12, false), (22, false), (42, false), (32, false)] else
  []

noncomputable def databaseLLRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseLLRRRRLLLL i else databaseLLRRRRLLLR i

noncomputable def databaseLLRRRRLLRL (i : Nat) : Clause :=
  bif i == 1518 then [(6, false), (28, false), (39, false), (17, false)] else
  bif i == 1519 then [(7, false), (29, false), (40, false), (18, false)] else
  bif i == 1520 then [(19, false), (8, false), (30, false), (41, false)] else
  bif i == 1521 then [(14, false), (2, false), (26, false), (38, false)] else
  bif i == 1522 then [(3, false), (27, false), (39, false), (15, false)] else
  bif i == 1523 then [(4, false), (28, false), (40, false), (16, false)] else
  []

noncomputable def databaseLLRRRRLLRR (i : Nat) : Clause :=
  bif i == 1524 then [(13, false), (0, false), (26, false), (39, false)] else
  bif i == 1525 then [(90, true), (82, false)] else
  bif i == 1526 then [(91, true), (83, false)] else
  bif i == 1527 then [(84, false), (92, true)] else
  bif i == 1528 then [(85, false), (93, true)] else
  bif i == 1529 then [(86, false), (94, true)] else
  bif i == 1530 then [(87, false), (95, true)] else
  []

noncomputable def databaseLLRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1524 then databaseLLRRRRLLRL i else databaseLLRRRRLLRR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i.blt 1518 then databaseLLRRRRLLL i else databaseLLRRRRLLR i

noncomputable def databaseLLRRRRLRLL (i : Nat) : Clause :=
  bif i == 1531 then [(132, false), (140, true)] else
  bif i == 1532 then [(133, false), (141, true)] else
  bif i == 1533 then [(134, false), (142, true)] else
  bif i == 1534 then [(135, false), (143, true)] else
  bif i == 1535 then [(136, false), (144, true)] else
  bif i == 1536 then [(137, false), (145, true)] else
  []

noncomputable def databaseLLRRRRLRLR (i : Nat) : Clause :=
  bif i == 1537 then [(140, true), (113, false)] else
  bif i == 1538 then [(141, true), (114, false)] else
  bif i == 1539 then [(115, false), (142, true)] else
  bif i == 1540 then [(116, false), (143, true)] else
  bif i == 1541 then [(117, false), (144, true)] else
  bif i == 1542 then [(146, false), (90, false)] else
  []

noncomputable def databaseLLRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1537 then databaseLLRRRRLRLL i else databaseLLRRRRLRLR i

noncomputable def databaseLLRRRRLRRL (i : Nat) : Clause :=
  bif i == 1543 then [(145, false), (91, false)] else
  bif i == 1544 then [(156, true), (92, false)] else
  bif i == 1545 then [(157, true), (93, false)] else
  bif i == 1546 then [(158, true), (94, false)] else
  bif i == 1547 then [(95, false), (159, true)] else
  bif i == 1548 then [(198, false), (206, true)] else
  []

noncomputable def databaseLLRRRRLRRR (i : Nat) : Clause :=
  bif i == 1549 then [(199, false), (207, true)] else
  bif i == 1550 then [(200, false), (208, true)] else
  bif i == 1551 then [(201, false), (209, true)] else
  bif i == 1552 then [(202, false), (210, true)] else
  bif i == 1553 then [(179, false), (206, true)] else
  bif i == 1554 then [(180, false), (207, true)] else
  bif i == 1555 then [(181, false), (208, true)] else
  []

noncomputable def databaseLLRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1549 then databaseLLRRRRLRRL i else databaseLLRRRRLRRR i

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i.blt 1543 then databaseLLRRRRLRL i else databaseLLRRRRLRR i

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 1531 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRLLL (i : Nat) : Clause :=
  bif i == 1556 then [(182, false), (209, true)] else
  bif i == 1557 then [(183, false), (210, true)] else
  bif i == 1558 then [(251, false), (259, true)] else
  bif i == 1559 then [(252, false), (260, true)] else
  bif i == 1560 then [(253, false), (261, true)] else
  bif i == 1561 then [(231, false), (259, true)] else
  []

noncomputable def databaseLLRRRRRLLR (i : Nat) : Clause :=
  bif i == 1562 then [(232, false), (260, true)] else
  bif i == 1563 then [(233, false), (261, true)] else
  bif i == 1564 then [(234, false), (262, true)] else
  bif i == 1565 then [(235, false), (263, true)] else
  bif i == 1566 then [(264, false), (279, true)] else
  bif i == 1567 then [(262, false), (278, true)] else
  []

noncomputable def databaseLLRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1562 then databaseLLRRRRRLLL i else databaseLLRRRRRLLR i

noncomputable def databaseLLRRRRRLRL (i : Nat) : Clause :=
  bif i == 1568 then [(263, false), (279, true)] else
  bif i == 1569 then [(278, true), (209, false)] else
  bif i == 1570 then [(279, true), (210, false)] else
  bif i == 1571 then [(211, false), (280, true)] else
  bif i == 1572 then [(158, true), (19, true), (142, false), (114, false), (127, false), (31, false), (41, false)] else
  bif i == 1573 then [(109, true), (20, false), (19, false)] else
  []

noncomputable def databaseLLRRRRRLRR (i : Nat) : Clause :=
  bif i == 1574 then [(200, true), (31, false), (28, false), (38, true), (44, false), (40, false), (33, false), (195, false)] else
  bif i == 1575 then [(91, true), (19, false), (26, false), (33, false)] else
  bif i == 1576 then [(19, false), (158, true), (20, true), (26, false), (14, true), (18, true), (23, false), (132, false), (127, false), (33, false)] else
  bif i == 1577 then [(114, true), (107, false), (102, false), (22, false), (28, false), (34, false), (91, true)] else
  bif i == 1578 then [(91, true), (132, false), (46, false), (36, false), (39, false), (158, true), (26, false), (105, false), (28, false)] else
  bif i == 1579 then [(141, true), (105, false)] else
  bif i == 1580 then [(125, false), (24, false), (133, true), (19, true), (26, false), (28, false)] else
  []

noncomputable def databaseLLRRRRRLR (i : Nat) : Clause :=
  bif i.blt 1574 then databaseLLRRRRRLRL i else databaseLLRRRRRLRR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseLLRRRRRLL i else databaseLLRRRRRLR i

noncomputable def databaseLLRRRRRRLL (i : Nat) : Clause :=
  bif i == 1581 then [(109, true), (25, false), (223, true), (26, false), (34, false)] else
  bif i == 1582 then [(261, true), (227, false), (41, true), (28, false), (34, false)] else
  bif i == 1583 then [(120, true), (22, false), (18, false)] else
  bif i == 1584 then [(118, true), (19, false), (23, false), (22, false)] else
  bif i == 1585 then [(120, true), (107, true)] else
  bif i == 1586 then [(10, true), (92, true), (16, false), (6, true)] else
  []

noncomputable def databaseLLRRRRRRLR (i : Nat) : Clause :=
  bif i == 1587 then [(76, false), (2, true), (92, true), (6, true)] else
  bif i == 1588 then [(13, false), (92, true), (71, false), (39, false), (26, false)] else
  bif i == 1589 then [(91, true), (13, false), (10, true)] else
  bif i == 1590 then [(91, true), (9, true), (18, false), (26, false), (34, false)] else
  bif i == 1591 then [(19, false), (113, true), (11, false), (25, false), (22, false), (28, false)] else
  bif i == 1592 then [(10, false), (113, true), (22, false), (18, false), (26, false), (34, false), (28, false)] else
  bif i == 1593 then [(13, true), (113, true), (107, true)] else
  []

noncomputable def databaseLLRRRRRRL (i : Nat) : Clause :=
  bif i.blt 1587 then databaseLLRRRRRRLL i else databaseLLRRRRRRLR i

noncomputable def databaseLLRRRRRRRL (i : Nat) : Clause :=
  bif i == 1594 then [(92, true), (11, false), (14, false), (79, false), (17, false)] else
  bif i == 1595 then [(93, true), (79, false), (7, true), (14, false), (17, false), (11, false)] else
  bif i == 1596 then [(20, true), (24, true), (23, false), (133, true), (17, false)] else
  bif i == 1597 then [(105, true), (75, true), (14, true), (20, false), (25, false), (1, false), (5, false), (17, false)] else
  bif i == 1598 then [(91, true), (15, false), (13, false), (20, false)] else
  bif i == 1599 then [(134, false), (6, false), (91, false), (36, false), (232, false), (107, false), (104, false), (207, false), (26, false)] else
  []

noncomputable def databaseLLRRRRRRRR (i : Nat) : Clause :=
  bif i == 1600 then [(261, true), (193, true), (227, false), (232, false), (31, false)] else
  bif i == 1601 then [(78, true), (13, false)] else
  bif i == 1602 then [(91, true), (64, false)] else
  bif i == 1603 then [(109, true), (7, false), (8, false), (6, false), (12, false), (65, true), (13, false), (125, true), (134, true), (58, false)] else
  bif i == 1604 then [(102, true), (76, true), (13, false)] else
  bif i == 1605 then [(1, true), (8, false), (6, false), (65, true), (5, true)] else
  bif i == 1606 then [(33, true), (35, true), (40, false), (278, true), (200, true), (32, true)] else
  []

noncomputable def databaseLLRRRRRRR (i : Nat) : Clause :=
  bif i.blt 1600 then databaseLLRRRRRRRL i else databaseLLRRRRRRRR i

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i.blt 1594 then databaseLLRRRRRRL i else databaseLLRRRRRRR i

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  bif i.blt 1581 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  bif i.blt 1556 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  bif i.blt 1506 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  bif i.blt 1406 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i.blt 1205 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 803 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLLLL (i : Nat) : Clause :=
  bif i == 1607 then [(199, true), (33, true), (32, true)] else
  bif i == 1608 then [(39, true), (260, true), (217, false)] else
  bif i == 1609 then [(44, true), (39, false), (260, true), (219, false)] else
  bif i == 1610 then [(226, false), (28, false), (34, false), (260, true), (41, true)] else
  bif i == 1611 then [(226, true), (42, false), (44, false), (39, false), (252, true)] else
  bif i == 1612 then [(260, true), (33, false), (200, true), (41, true), (29, false), (32, true)] else
  []

noncomputable def databaseLRLLLLLLLR (i : Nat) : Clause :=
  bif i == 1613 then [(28, true), (39, false), (190, true), (179, true), (33, false), (29, false)] else
  bif i == 1614 then [(38, false), (46, false), (223, true), (28, false), (34, false), (33, false), (23, false)] else
  bif i == 1615 then [(38, true), (39, false), (207, true), (32, true)] else
  bif i == 1616 then [(36, true), (31, false), (194, true), (33, false), (29, false)] else
  bif i == 1617 then [(221, false), (261, true)] else
  bif i == 1618 then [(217, true), (44, false), (43, false), (42, false)] else
  []

noncomputable def databaseLRLLLLLLL (i : Nat) : Clause :=
  bif i.blt 1613 then databaseLRLLLLLLLL i else databaseLRLLLLLLLR i

noncomputable def databaseLRLLLLLLRL (i : Nat) : Clause :=
  bif i == 1619 then [(219, false), (260, true), (39, false), (35, true), (41, false), (226, false), (42, false), (278, true), (186, false)] else
  bif i == 1620 then [(224, false), (260, true), (39, false), (41, false), (42, true)] else
  bif i == 1621 then [(43, false), (40, false), (44, false), (45, false), (252, true), (39, false), (41, false)] else
  bif i == 1622 then [(91, true), (29, false), (23, false), (17, false)] else
  bif i == 1623 then [(83, true), (6, true), (11, false)] else
  bif i == 1624 then [(82, true)] else
  []

noncomputable def databaseLRLLLLLLRR (i : Nat) : Clause :=
  bif i == 1625 then [(90, true)] else
  bif i == 1626 then [(7, true), (83, true), (11, false)] else
  bif i == 1627 then [(53, false), (9, false), (12, false), (6, false), (65, true), (58, false)] else
  bif i == 1628 then [(133, true), (123, false), (19, false), (20, true), (23, false), (17, false)] else
  bif i == 1629 then [(3, true), (2, false), (8, false), (6, false), (65, true), (5, true)] else
  bif i == 1630 then [(146, false)] else
  bif i == 1631 then [(132, true), (19, false), (127, false), (23, false), (17, false)] else
  []

noncomputable def databaseLRLLLLLLR (i : Nat) : Clause :=
  bif i.blt 1625 then databaseLRLLLLLLRL i else databaseLRLLLLLLRR i

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1619 then databaseLRLLLLLLL i else databaseLRLLLLLLR i

noncomputable def databaseLRLLLLLRLL (i : Nat) : Clause :=
  bif i == 1632 then [(28, true), (33, false), (181, true), (31, true), (21, false), (24, false), (26, true)] else
  bif i == 1633 then [(278, true), (180, false), (33, true)] else
  bif i == 1634 then [(199, true), (259, true), (33, true)] else
  bif i == 1635 then [(120, true), (17, false), (18, false)] else
  bif i == 1636 then [(120, false), (22, true), (142, true), (125, false), (109, false), (32, false), (41, false)] else
  bif i == 1637 then [(69, false), (22, false), (77, false), (14, false), (72, true), (85, true), (18, false)] else
  []

noncomputable def databaseLRLLLLLRLR (i : Nat) : Clause :=
  bif i == 1638 then [(84, true), (69, true), (77, false), (79, false)] else
  bif i == 1639 then [(125, false), (9, false), (110, true), (19, true), (104, true), (133, true)] else
  bif i == 1640 then [(3, true), (6, false), (65, true), (5, true), (8, false)] else
  bif i == 1641 then [(199, false), (172, false), (29, true), (280, true), (19, false), (8, false)] else
  bif i == 1642 then [(28, true), (23, false), (280, true), (169, true), (26, true), (30, true), (187, false), (199, false), (29, true), (19, false)] else
  bif i == 1643 then [(259, true), (193, false), (201, true), (211, true), (30, true), (28, false), (29, true), (170, false), (33, true), (32, true)] else
  []

noncomputable def databaseLRLLLLLRL (i : Nat) : Clause :=
  bif i.blt 1638 then databaseLRLLLLLRLL i else databaseLRLLLLLRLR i

noncomputable def databaseLRLLLLLRRL (i : Nat) : Clause :=
  bif i == 1644 then [(217, true), (34, false), (39, false), (31, false), (192, true), (260, true), (28, false)] else
  bif i == 1645 then [(39, false), (31, false), (200, true), (260, true), (28, false), (33, true), (32, true)] else
  bif i == 1646 then [(34, false), (40, false), (41, false), (219, false), (31, false), (192, true), (260, true), (28, false)] else
  bif i == 1647 then [(210, true), (260, true), (30, true), (28, false), (29, true), (170, false), (33, true), (32, true)] else
  bif i == 1648 then [(280, true), (30, true), (28, false), (29, true), (170, false), (33, true), (32, true)] else
  bif i == 1649 then [(127, true), (182, true), (47, false), (174, false), (168, false), (35, false), (41, false)] else
  []

noncomputable def databaseLRLLLLLRRR (i : Nat) : Clause :=
  bif i == 1650 then [(91, true), (10, true)] else
  bif i == 1651 then [(48, false), (260, true), (44, true), (239, false)] else
  bif i == 1652 then [(231, true), (224, false)] else
  bif i == 1653 then [(260, true), (44, true), (47, true)] else
  bif i == 1654 then [(251, true), (47, true)] else
  bif i == 1655 then [(217, true), (43, false), (39, false), (42, false)] else
  bif i == 1656 then [(39, false), (42, false), (48, false), (232, true), (44, true)] else
  []

noncomputable def databaseLRLLLLLRR (i : Nat) : Clause :=
  bif i.blt 1650 then databaseLRLLLLLRRL i else databaseLRLLLLLRRR i

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1644 then databaseLRLLLLLRL i else databaseLRLLLLLRR i

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 1632 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRLLL (i : Nat) : Clause :=
  bif i == 1657 then [(13, false), (19, false), (91, true), (103, true)] else
  bif i == 1658 then [(13, false), (91, true), (141, true)] else
  bif i == 1659 then [(91, true), (141, true)] else
  bif i == 1660 then [(156, true)] else
  bif i == 1661 then [(282, false)] else
  bif i == 1662 then [(6, false), (18, false), (12, false), (10, true), (24, false), (76, false), (15, false), (93, true)] else
  []

noncomputable def databaseLRLLLLRLLR (i : Nat) : Clause :=
  bif i == 1663 then [(12, false), (10, true), (110, true), (132, true), (102, true), (13, false), (93, true)] else
  bif i == 1664 then [(107, true), (18, false), (12, true), (74, false), (132, true), (102, true), (13, false), (93, true)] else
  bif i == 1665 then [(1, false), (6, false), (16, false), (12, true), (74, false), (132, true), (13, false), (85, true)] else
  bif i == 1666 then [(84, true), (23, false), (12, true), (79, false), (74, false), (19, false), (15, false)] else
  bif i == 1667 then [(7, false), (64, true), (23, false), (12, true), (74, false), (132, true), (15, false), (13, false), (85, true)] else
  bif i == 1668 then [(16, false), (12, true), (79, false), (74, false), (132, true), (15, false), (13, false), (93, true)] else
  []

noncomputable def databaseLRLLLLRLL (i : Nat) : Clause :=
  bif i.blt 1663 then databaseLRLLLLRLLL i else databaseLRLLLLRLLR i

noncomputable def databaseLRLLLLRLRL (i : Nat) : Clause :=
  bif i == 1669 then [(10, true), (110, true), (132, true), (102, true), (13, false), (93, true)] else
  bif i == 1670 then [(18, true), (110, true), (102, true), (13, false)] else
  bif i == 1671 then [(16, false), (18, false), (72, true), (5, true), (10, false), (132, true), (65, true), (13, false)] else
  bif i == 1672 then [(113, true), (132, true), (102, true), (13, false), (93, true), (181, true)] else
  bif i == 1673 then [(132, true), (102, true), (13, false), (157, true), (181, true)] else
  bif i == 1674 then [(10, true), (5, false), (84, true), (76, false)] else
  []

noncomputable def databaseLRLLLLRLRR (i : Nat) : Clause :=
  bif i == 1675 then [(6, false), (118, false), (10, false), (70, true), (18, false), (64, true), (14, false), (13, false), (133, true)] else
  bif i == 1676 then [(102, true), (13, false), (141, true), (157, true), (181, true)] else
  bif i == 1677 then [(20, true), (9, false), (5, false), (7, false), (10, false), (104, false), (13, false), (141, true)] else
  bif i == 1678 then [(9, false), (64, true), (5, false), (8, false), (77, true), (7, false), (10, false), (104, false), (13, false), (141, true)] else
  bif i == 1679 then [(64, true), (5, false), (8, false), (79, true), (7, false), (10, false), (104, false), (13, false), (141, true)] else
  bif i == 1680 then [(140, true), (104, false)] else
  bif i == 1681 then [(84, true), (7, false), (64, true), (6, true), (10, false), (104, false), (13, false), (141, true)] else
  []

noncomputable def databaseLRLLLLRLR (i : Nat) : Clause :=
  bif i.blt 1675 then databaseLRLLLLRLRL i else databaseLRLLLLRLRR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1669 then databaseLRLLLLRLL i else databaseLRLLLLRLR i

noncomputable def databaseLRLLLLRRLL (i : Nat) : Clause :=
  bif i == 1682 then [(6, true), (10, false), (92, true), (104, false), (13, false), (141, true)] else
  bif i == 1683 then [(14, false), (77, true), (64, true), (8, false), (6, false), (10, false), (70, true), (110, true), (13, false), (133, true)] else
  bif i == 1684 then [(7, true), (10, false), (92, true), (104, false), (13, false), (141, true)] else
  bif i == 1685 then [(8, false), (77, true), (64, true), (7, false), (6, false), (10, false), (70, true), (104, false), (13, false), (141, true)] else
  bif i == 1686 then [(64, true), (7, false), (6, false), (10, false), (84, true), (104, false), (13, false), (141, true)] else
  bif i == 1687 then [(16, true), (15, false), (11, false), (104, false), (13, false), (141, true)] else
  []

noncomputable def databaseLRLLLLRRLR (i : Nat) : Clause :=
  bif i == 1688 then [(10, false), (92, true), (104, false), (13, false), (141, true), (134, true)] else
  bif i == 1689 then [(11, false), (107, true), (15, false), (16, false), (10, true), (92, true), (13, false), (133, true)] else
  bif i == 1690 then [(107, true), (15, false), (16, false), (10, true), (92, true), (13, false), (133, true)] else
  bif i == 1691 then [(15, false), (16, false), (10, true), (92, true), (102, false), (13, false), (141, true)] else
  bif i == 1692 then [(132, true), (14, false), (6, false), (16, false), (74, false), (92, true), (108, true), (13, false), (85, true)] else
  bif i == 1693 then [(76, false), (10, true), (92, true)] else
  []

noncomputable def databaseLRLLLLRRL (i : Nat) : Clause :=
  bif i.blt 1688 then databaseLRLLLLRRLL i else databaseLRLLLLRRLR i

noncomputable def databaseLRLLLLRRRL (i : Nat) : Clause :=
  bif i == 1694 then [(64, true), (9, false), (17, false), (6, false), (13, false)] else
  bif i == 1695 then [(16, false), (102, false), (13, false), (141, true), (157, true)] else
  bif i == 1696 then [(13, false), (141, true), (157, true), (181, true)] else
  bif i == 1697 then [(16, true), (11, false), (14, false), (104, false), (141, true)] else
  bif i == 1698 then [(17, false), (10, true), (92, true), (14, false), (15, false), (104, false), (141, true)] else
  bif i == 1699 then [(10, true), (92, true), (14, false), (15, false), (104, false), (141, true)] else
  []

noncomputable def databaseLRLLLLRRRR (i : Nat) : Clause :=
  bif i == 1700 then [(17, true), (16, false), (92, true), (14, false), (15, false), (104, false), (141, true)] else
  bif i == 1701 then [(16, false), (92, true), (14, false), (15, false), (104, false), (141, true)] else
  bif i == 1702 then [(92, true), (141, true), (14, false), (15, false), (104, false)] else
  bif i == 1703 then [(141, true), (157, true), (181, true)] else
  bif i == 1704 then [(20, true), (18, true), (104, false), (2, false), (7, false), (11, false), (12, false), (1, false), (6, false), (142, true)] else
  bif i == 1705 then [(14, false), (104, false), (91, true), (142, true)] else
  bif i == 1706 then [(132, true), (103, false), (7, false), (1, false), (115, true)] else
  []

noncomputable def databaseLRLLLLRRR (i : Nat) : Clause :=
  bif i.blt 1700 then databaseLRLLLLRRRL i else databaseLRLLLLRRRR i

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1694 then databaseLRLLLLRRL i else databaseLRLLLLRRR i

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 1682 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 1657 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLLLL (i : Nat) : Clause :=
  bif i == 1707 then [(103, false), (91, true), (142, true)] else
  bif i == 1708 then [(104, false), (91, true), (142, true)] else
  bif i == 1709 then [(157, true), (181, true)] else
  bif i == 1710 then [(91, true), (13, false), (142, true)] else
  bif i == 1711 then [(80, false), (6, false), (11, false), (7, false), (93, true), (14, false)] else
  bif i == 1712 then [(6, true), (11, false), (1, false), (7, false), (93, true), (102, true), (13, false)] else
  []

noncomputable def databaseLRLLLRLLLR (i : Nat) : Clause :=
  bif i == 1713 then [(124, false), (118, false), (1, false), (7, false), (13, false), (134, true)] else
  bif i == 1714 then [(72, false), (17, false), (1, false), (93, true), (76, false), (13, false)] else
  bif i == 1715 then [(77, false), (71, false), (20, false), (93, true), (15, false)] else
  bif i == 1716 then [(10, true), (75, true), (80, true), (6, false), (18, false), (7, false), (15, false), (13, false)] else
  bif i == 1717 then [(26, true), (179, true)] else
  bif i == 1718 then [(8, false), (64, true), (5, false), (6, false), (26, false), (20, false), (7, false), (14, false)] else
  []

noncomputable def databaseLRLLLRLLL (i : Nat) : Clause :=
  bif i.blt 1713 then databaseLRLLLRLLLL i else databaseLRLLLRLLLR i

noncomputable def databaseLRLLLRLLRL (i : Nat) : Clause :=
  bif i == 1719 then [(132, true), (1, false), (7, false), (13, false)] else
  bif i == 1720 then [(64, true), (8, false), (6, false), (26, false), (20, false), (7, false), (14, false)] else
  bif i == 1721 then [(64, true), (10, false), (20, false), (15, false)] else
  bif i == 1722 then [(53, false), (4, true), (10, false), (20, false), (65, true), (15, false)] else
  bif i == 1723 then [(119, false), (133, true), (1, false), (7, false), (13, false)] else
  bif i == 1724 then [(92, true), (23, false), (18, false), (1, true), (83, false), (13, false)] else
  []

noncomputable def databaseLRLLLRLLRR (i : Nat) : Clause :=
  bif i == 1725 then [(92, true), (20, false), (76, false), (15, false)] else
  bif i == 1726 then [(64, true), (26, false), (20, false), (1, true), (85, true), (76, false), (14, false), (15, false)] else
  bif i == 1727 then [(4, true), (84, true), (20, false), (53, false), (65, true), (76, false), (15, false)] else
  bif i == 1728 then [(10, true), (84, true), (61, true), (7, false), (102, true), (13, false)] else
  bif i == 1729 then [(58, false), (26, false), (20, false), (1, true), (7, false), (93, true), (102, true), (13, false)] else
  bif i == 1730 then [(124, false), (25, true), (4, false), (9, false), (14, false), (134, true)] else
  bif i == 1731 then [(22, false), (20, true), (17, true), (10, false), (6, false), (102, true), (13, false), (142, true)] else
  []

noncomputable def databaseLRLLLRLLR (i : Nat) : Clause :=
  bif i.blt 1725 then databaseLRLLLRLLRL i else databaseLRLLLRLLRR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1719 then databaseLRLLLRLLL i else databaseLRLLLRLLR i

noncomputable def databaseLRLLLRLRLL (i : Nat) : Clause :=
  bif i == 1732 then [(20, true), (23, false), (123, false), (17, false), (133, true)] else
  bif i == 1733 then [(132, true), (127, false), (17, false), (15, false), (13, false)] else
  bif i == 1734 then [(8, false), (18, false), (23, false), (6, false), (64, true), (13, false)] else
  bif i == 1735 then [(60, true), (7, false), (6, false), (5, false)] else
  bif i == 1736 then [(159, true), (73, false), (64, true), (9, true), (76, false), (15, false)] else
  bif i == 1737 then [(39, true), (182, false), (23, false), (280, true), (14, false)] else
  []

noncomputable def databaseLRLLLRLRLR (i : Nat) : Clause :=
  bif i == 1738 then [(217, false), (32, true), (181, false), (24, false), (280, true), (15, false)] else
  bif i == 1739 then [(3, true), (7, false), (10, false), (64, true), (13, false)] else
  bif i == 1740 then [(132, true), (21, false), (120, false), (22, false)] else
  bif i == 1741 then [(172, false), (208, true)] else
  bif i == 1742 then [(259, true), (33, false), (199, true), (39, false), (217, true)] else
  bif i == 1743 then [(38, true), (36, true), (195, true), (33, false), (39, false), (41, false)] else
  []

noncomputable def databaseLRLLLRLRL (i : Nat) : Clause :=
  bif i.blt 1738 then databaseLRLLLRLRLL i else databaseLRLLLRLRLR i

noncomputable def databaseLRLLLRLRRL (i : Nat) : Clause :=
  bif i == 1744 then [(105, false), (12, false), (121, false), (123, false), (158, true), (30, false)] else
  bif i == 1745 then [(105, true), (64, true), (26, false), (27, false), (38, false), (39, false)] else
  bif i == 1746 then [(105, false), (121, false), (123, false), (158, true), (30, false)] else
  bif i == 1747 then [(128, true), (22, true), (26, false), (27, false)] else
  bif i == 1748 then [(121, false), (128, false), (123, false), (26, false), (27, false), (158, true), (30, false), (38, false), (39, false)] else
  bif i == 1749 then [(47, false), (262, true), (208, false), (30, false), (171, true), (34, false), (32, false), (35, false), (38, false), (42, true), (33, false), (39, false), (217, true)] else
  []

noncomputable def databaseLRLLLRLRRR (i : Nat) : Clause :=
  bif i == 1750 then [(208, false), (30, false), (171, true), (34, false), (281, true), (32, false), (35, false), (38, false), (42, true), (33, false), (39, false), (217, true)] else
  bif i == 1751 then [(30, false), (171, true), (34, false), (281, true), (32, false), (35, false), (38, false), (42, true), (33, false), (39, false), (217, true)] else
  bif i == 1752 then [(36, true), (199, true), (42, true), (33, false), (209, true), (39, false), (217, true)] else
  bif i == 1753 then [(47, false), (229, true), (35, false), (45, true), (38, false), (42, true), (39, false), (41, false)] else
  bif i == 1754 then [(125, true), (26, false), (27, false), (28, false)] else
  bif i == 1755 then [(26, false), (121, false), (123, false), (158, true), (27, false), (28, false), (38, false), (39, false)] else
  bif i == 1756 then [(179, true), (35, false), (27, false), (173, false), (33, false)] else
  []

noncomputable def databaseLRLLLRLRR (i : Nat) : Clause :=
  bif i.blt 1750 then databaseLRLLLRLRRL i else databaseLRLLLRLRRR i

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1744 then databaseLRLLLRLRL i else databaseLRLLLRLRR i

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 1732 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRLLL (i : Nat) : Clause :=
  bif i == 1757 then [(176, true), (30, true), (35, false), (33, false), (27, false)] else
  bif i == 1758 then [(262, false), (208, false), (198, false)] else
  bif i == 1759 then [(261, true), (232, false), (41, false), (45, true), (42, true), (38, false), (39, false), (35, false)] else
  bif i == 1760 then [(91, true), (142, true)] else
  bif i == 1761 then [(13, true), (113, true)] else
  bif i == 1762 then [(157, true), (141, true), (16, false), (104, false), (13, false)] else
  []

noncomputable def databaseLRLLLRRLLR (i : Nat) : Clause :=
  bif i == 1763 then [(33, true), (36, false), (185, true), (199, true), (40, false), (38, false)] else
  bif i == 1764 then [(23, true), (133, true), (19, true), (109, true)] else
  bif i == 1765 then [(42, true), (227, true), (251, true)] else
  bif i == 1766 then [(18, true), (113, true)] else
  bif i == 1767 then [(91, true), (64, false)] else
  bif i == 1768 then [(65, false), (92, true)] else
  []

noncomputable def databaseLRLLLRRLL (i : Nat) : Clause :=
  bif i.blt 1763 then databaseLRLLLRRLLL i else databaseLRLLLRRLLR i

noncomputable def databaseLRLLLRRLRL (i : Nat) : Clause :=
  bif i == 1769 then [(66, false), (93, true)] else
  bif i == 1770 then [(67, false), (94, true)] else
  bif i == 1771 then [(135, false), (115, false)] else
  bif i == 1772 then [(116, false), (134, false)] else
  bif i == 1773 then [(142, false), (157, true)] else
  bif i == 1774 then [(143, false), (158, true)] else
  []

noncomputable def databaseLRLLLRRLRR (i : Nat) : Clause :=
  bif i == 1775 then [(144, false), (159, true)] else
  bif i == 1776 then [(145, false), (160, true)] else
  bif i == 1777 then [(263, false), (208, false)] else
  bif i == 1778 then [(261, false), (210, false)] else
  bif i == 1779 then [(9, false), (91, true), (13, false)] else
  bif i == 1780 then [(14, true), (121, true), (24, false), (22, false), (113, true), (103, true), (18, false)] else
  bif i == 1781 then [(200, true), (34, true), (36, true), (41, false), (39, false), (38, true)] else
  []

noncomputable def databaseLRLLLRRLR (i : Nat) : Clause :=
  bif i.blt 1775 then databaseLRLLLRRLRL i else databaseLRLLLRRLRR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1769 then databaseLRLLLRRLL i else databaseLRLLLRRLR i

noncomputable def databaseLRLLLRRRLL (i : Nat) : Clause :=
  bif i == 1782 then [(187, true), (34, true), (41, false), (260, true), (39, false), (37, false), (251, true)] else
  bif i == 1783 then [(42, true), (33, false), (41, false), (260, true), (39, false), (37, false), (251, true)] else
  bif i == 1784 then [(13, false), (129, true), (19, false), (23, true), (31, false), (49, false), (40, false), (37, false)] else
  bif i == 1785 then [(91, true), (44, false), (22, false), (33, false)] else
  bif i == 1786 then [(92, true), (18, false), (16, false), (11, true), (14, false), (22, false)] else
  bif i == 1787 then [(80, true), (10, true), (18, false), (11, true), (21, false), (15, false)] else
  []

noncomputable def databaseLRLLLRRRLR (i : Nat) : Clause :=
  bif i == 1788 then [(217, true), (227, true), (35, false), (30, false)] else
  bif i == 1789 then [(226, true), (252, true), (42, false), (39, false)] else
  bif i == 1790 then [(260, true), (42, false), (251, false), (39, false), (219, false)] else
  bif i == 1791 then [(198, true), (38, false), (32, false), (30, false), (46, true), (219, false), (278, true), (42, true), (39, false)] else
  bif i == 1792 then [(198, true), (32, false), (30, false), (46, true), (219, false), (278, true), (42, true), (39, false)] else
  bif i == 1793 then [(32, false), (30, false), (46, true), (219, false), (207, true), (278, true), (42, true), (39, false)] else
  bif i == 1794 then [(32, true), (46, true), (219, false), (207, true), (278, true), (42, true), (39, false)] else
  []

noncomputable def databaseLRLLLRRRL (i : Nat) : Clause :=
  bif i.blt 1788 then databaseLRLLLRRRLL i else databaseLRLLLRRRLR i

noncomputable def databaseLRLLLRRRRL (i : Nat) : Clause :=
  bif i == 1795 then [(46, true), (219, false), (261, true), (42, true), (39, false), (28, false), (26, false), (207, true), (32, false)] else
  bif i == 1796 then [(232, true), (41, true), (36, false), (219, false), (222, false), (28, false), (32, false)] else
  bif i == 1797 then [(36, false), (46, false), (219, false), (261, true), (42, true), (185, true), (39, false), (27, false), (28, false), (31, false), (32, false)] else
  bif i == 1798 then [(219, false), (261, true), (42, true), (39, false), (179, true), (207, true), (32, false), (173, false)] else
  bif i == 1799 then [(38, false), (46, false), (217, true), (39, false), (207, true), (32, false)] else
  bif i == 1800 then [(46, false), (217, true), (39, false), (207, true), (32, false)] else
  []

noncomputable def databaseLRLLLRRRRR (i : Nat) : Clause :=
  bif i == 1801 then [(30, false), (33, false), (179, true), (36, false), (39, false), (32, false)] else
  bif i == 1802 then [(33, false), (179, true), (36, false), (38, true), (40, false), (39, false), (199, true), (32, false)] else
  bif i == 1803 then [(135, false), (159, true), (34, false), (26, false)] else
  bif i == 1804 then [(22, true), (119, false), (135, true), (29, false), (23, true), (27, false), (34, false), (31, false), (39, false)] else
  bif i == 1805 then [(128, false), (103, true), (110, false), (113, false), (119, false), (135, true), (159, true)] else
  bif i == 1806 then [(48, false), (159, true), (30, false), (29, false), (23, true), (27, false), (37, false), (34, false), (21, true), (26, false), (31, false), (217, true), (39, false), (32, false)] else
  bif i == 1807 then [(128, true), (49, false), (144, true), (30, false), (29, false), (27, false), (35, false), (37, false), (34, false), (21, true), (26, false), (31, false), (40, false), (39, false), (32, false)] else
  []

noncomputable def databaseLRLLLRRRR (i : Nat) : Clause :=
  bif i.blt 1801 then databaseLRLLLRRRRL i else databaseLRLLLRRRRR i

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i.blt 1795 then databaseLRLLLRRRL i else databaseLRLLLRRRR i

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 1782 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 1757 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 1707 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLLLL (i : Nat) : Clause :=
  bif i == 1808 then [(119, false), (128, false), (49, false), (159, true), (30, false), (29, false), (23, true), (27, false), (37, false), (34, false), (26, false), (31, false), (40, false), (39, false), (32, false)] else
  bif i == 1809 then [(49, false), (159, true), (30, false), (29, false), (27, false), (35, false), (37, false), (34, false), (21, true), (26, false), (31, false), (217, true), (39, false), (32, false)] else
  bif i == 1810 then [(20, false), (133, false), (158, true), (30, false), (27, false), (34, false), (217, true)] else
  bif i == 1811 then [(128, false), (158, true), (135, true), (30, false), (29, false), (23, true), (27, false), (34, false), (21, true), (26, false), (31, false), (217, true), (39, false)] else
  bif i == 1812 then [(233, false), (30, false), (29, false), (27, false), (35, false), (37, false), (34, false), (21, true), (26, false), (31, false), (206, false), (46, true), (217, true), (39, false), (32, false)] else
  bif i == 1813 then [(119, false), (135, true), (144, true), (24, true), (30, false), (29, false), (23, true), (27, false), (37, false), (34, false), (26, false), (31, false), (39, false), (32, false)] else
  []

noncomputable def databaseLRLLRLLLLR (i : Nat) : Clause :=
  bif i == 1814 then [(38, true), (217, true), (42, true), (39, false), (207, true), (32, false)] else
  bif i == 1815 then [(34, false), (31, false), (191, false), (38, false), (40, false), (199, true), (32, false)] else
  bif i == 1816 then [(217, true), (42, true), (39, false), (207, true), (32, false)] else
  bif i == 1817 then [(35, false), (179, true), (194, true), (33, false), (39, false), (32, false)] else
  bif i == 1818 then [(19, false), (134, false), (104, false), (20, false), (159, true), (26, false), (33, false)] else
  bif i == 1819 then [(135, false), (159, true), (27, false), (38, false), (26, false), (39, false)] else
  []

noncomputable def databaseLRLLRLLLL (i : Nat) : Clause :=
  bif i.blt 1814 then databaseLRLLRLLLLL i else databaseLRLLRLLLLR i

noncomputable def databaseLRLLRLLLRL (i : Nat) : Clause :=
  bif i == 1820 then [(129, false), (135, true), (159, true), (21, true), (38, false), (26, false), (33, false), (32, false)] else
  bif i == 1821 then [(20, false), (129, true), (25, true), (28, false), (29, false), (36, false), (26, false), (32, false)] else
  bif i == 1822 then [(23, true), (121, false), (124, true), (251, false), (225, false), (27, false), (28, false), (29, false), (38, false), (36, false), (26, false), (206, false), (219, false), (42, true), (39, false)] else
  bif i == 1823 then [(41, false), (27, false), (28, false), (29, false), (38, false), (36, false), (26, false), (31, false), (264, true), (206, false), (33, false), (219, false), (42, true), (39, false), (32, false)] else
  bif i == 1824 then [(23, false), (133, false), (220, false), (225, false), (27, false), (28, false), (38, false), (36, false), (26, false), (264, true), (206, false), (33, false), (42, true), (39, false)] else
  bif i == 1825 then [(121, false), (124, true), (220, false), (225, false), (27, false), (28, false), (29, false), (38, false), (36, false), (26, false), (264, true), (206, false), (33, false), (42, true), (39, false)] else
  []

noncomputable def databaseLRLLRLLLRR (i : Nat) : Clause :=
  bif i == 1826 then [(23, true), (104, false), (143, true), (16, true), (120, false), (124, true), (125, false), (27, false), (37, false), (32, false)] else
  bif i == 1827 then [(129, true), (220, false), (27, false), (28, false), (29, false), (37, false), (38, false), (36, false), (26, false), (31, false), (264, true), (206, false), (33, false), (42, true), (39, false), (32, false)] else
  bif i == 1828 then [(22, false), (104, false), (16, true), (129, false), (144, true), (27, false), (37, false), (32, false)] else
  bif i == 1829 then [(134, false), (113, false), (109, false), (159, true), (27, false), (38, false), (26, false), (39, false)] else
  bif i == 1830 then [(34, true), (42, true), (39, false), (207, true), (32, false)] else
  bif i == 1831 then [(91, true), (19, false), (28, false), (37, false)] else
  bif i == 1832 then [(113, true), (92, true), (119, true), (28, false), (38, false), (27, false), (26, false), (34, false), (39, false)] else
  []

noncomputable def databaseLRLLRLLLR (i : Nat) : Clause :=
  bif i.blt 1826 then databaseLRLLRLLLRL i else databaseLRLLRLLLRR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1820 then databaseLRLLRLLLL i else databaseLRLLRLLLR i

noncomputable def databaseLRLLRLLRLL (i : Nat) : Clause :=
  bif i == 1833 then [(91, true), (121, true), (116, true), (6, false), (28, false), (191, true), (26, false), (39, false), (32, false)] else
  bif i == 1834 then [(20, false), (115, true), (145, true), (121, true), (92, true), (6, false), (28, false), (38, false), (27, false), (26, false), (34, false), (39, false), (32, false)] else
  bif i == 1835 then [(64, true), (19, false), (21, false), (115, true), (92, true), (6, false), (28, false), (191, true), (27, false), (26, false), (39, false)] else
  bif i == 1836 then [(102, true), (7, false), (21, false), (65, true), (28, false), (38, false), (27, false), (26, false), (39, false)] else
  bif i == 1837 then [(14, false), (8, false), (13, false), (7, false), (11, false), (12, false), (75, true), (65, true), (6, false), (38, false), (26, false)] else
  bif i == 1838 then [(121, true), (134, false), (92, true), (6, false), (28, false), (191, true), (27, false), (26, false), (34, false), (39, false), (32, false)] else
  []

noncomputable def databaseLRLLRLLRLR (i : Nat) : Clause :=
  bif i == 1839 then [(13, false), (122, true), (75, true), (114, true), (7, false), (76, true), (103, true), (11, false), (92, true), (17, true), (6, false), (38, false), (27, false), (26, false), (34, false), (39, false)] else
  bif i == 1840 then [(105, true), (11, false), (135, false), (92, true), (113, false), (17, true), (6, false), (129, false), (38, false), (27, false), (26, false), (34, false), (39, false)] else
  bif i == 1841 then [(11, false), (135, false), (92, true), (113, false), (17, true), (6, false), (129, false), (38, false), (27, false), (26, false), (34, false), (39, false)] else
  bif i == 1842 then [(135, false), (92, true), (113, false), (17, true), (6, false), (129, false), (38, false), (27, false), (26, false), (34, false), (39, false)] else
  bif i == 1843 then [(113, true), (107, false), (12, false), (10, false)] else
  bif i == 1844 then [(110, true), (119, true), (17, true), (9, false), (12, false), (8, false), (103, true), (92, true), (76, false)] else
  []

noncomputable def databaseLRLLRLLRL (i : Nat) : Clause :=
  bif i.blt 1839 then databaseLRLLRLLRLL i else databaseLRLLRLLRLR i

noncomputable def databaseLRLLRLLRRL (i : Nat) : Clause :=
  bif i == 1845 then [(119, true), (114, true), (17, true), (9, false), (12, false), (8, false), (103, true), (92, true), (76, false)] else
  bif i == 1846 then [(260, true), (42, true), (219, false), (37, false)] else
  bif i == 1847 then [(14, false), (18, false), (119, false), (114, true), (134, true), (107, false), (9, false), (12, false), (7, false), (8, false), (64, true), (10, false)] else
  bif i == 1848 then [(18, false), (119, false), (114, true), (134, true), (107, false), (9, false), (12, false), (7, false), (8, false), (105, true), (64, true), (10, false)] else
  bif i == 1849 then [(114, true), (134, true), (17, true), (9, false), (12, false), (7, false), (8, false), (105, true), (92, true), (76, false)] else
  bif i == 1850 then [(132, true), (22, true), (17, false)] else
  []

noncomputable def databaseLRLLRLLRRR (i : Nat) : Clause :=
  bif i == 1851 then [(129, false), (17, false), (142, true)] else
  bif i == 1852 then [(224, false), (41, true), (31, false), (34, false), (42, true), (234, true), (39, true), (37, false)] else
  bif i == 1853 then [(41, false), (36, false), (31, false), (29, false), (225, true), (33, false), (252, true), (191, true)] else
  bif i == 1854 then [(19, true), (121, true), (141, true), (37, false), (29, false), (45, false)] else
  bif i == 1855 then [(121, true), (29, false), (37, false), (92, true), (113, true), (141, true), (45, false)] else
  bif i == 1856 then [(84, true), (9, true), (11, true), (76, false), (14, false)] else
  bif i == 1857 then [(46, true), (219, false), (39, false), (35, false), (252, true), (262, true), (42, true), (224, false)] else
  []

noncomputable def databaseLRLLRLLRR (i : Nat) : Clause :=
  bif i.blt 1851 then databaseLRLLRLLRRL i else databaseLRLLRLLRRR i

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1845 then databaseLRLLRLLRL i else databaseLRLLRLLRR i

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 1833 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRLLL (i : Nat) : Clause :=
  bif i == 1858 then [(20, true), (23, false), (25, false), (110, true), (133, true), (24, true), (13, false), (22, false)] else
  bif i == 1859 then [(6, true), (64, true), (16, false), (23, false), (92, true), (13, false), (18, false)] else
  bif i == 1860 then [(64, true), (21, false), (16, false), (23, false), (11, false), (92, true), (13, false), (18, false)] else
  bif i == 1861 then [(91, true), (23, false), (13, false), (18, false)] else
  bif i == 1862 then [(22, false), (2, false), (128, false), (104, false), (7, false), (11, false), (12, false), (1, false), (10, false), (6, false), (143, true), (18, false), (13, false)] else
  bif i == 1863 then [(107, false), (110, true), (121, true), (128, false), (3, false), (7, false), (14, true), (11, false), (1, false), (6, false), (143, true)] else
  []

noncomputable def databaseLRLLRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(91, true), (143, true), (18, false), (23, true), (13, false)] else
  bif i == 1865 then [(21, true), (109, true), (121, true)] else
  bif i == 1866 then [(6, false), (64, true), (21, false), (16, false), (11, false)] else
  bif i == 1867 then [(83, true), (21, false), (16, false), (103, true), (65, true), (121, true), (17, false), (11, false), (13, false)] else
  bif i == 1868 then [(15, false), (10, false), (13, false), (64, true), (17, false), (121, true), (11, false)] else
  bif i == 1869 then [(260, true), (198, true), (47, true), (37, false), (251, false)] else
  []

noncomputable def databaseLRLLRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseLRLLRLRLLL i else databaseLRLLRLRLLR i

noncomputable def databaseLRLLRLRLRL (i : Nat) : Clause :=
  bif i == 1870 then [(219, false), (39, false), (260, true), (251, false), (37, false)] else
  bif i == 1871 then [(39, false), (38, false), (260, true), (251, false), (37, false)] else
  bif i == 1872 then [(39, true), (231, true), (260, true), (44, false)] else
  bif i == 1873 then [(173, true), (190, true), (26, false), (217, true), (227, true), (46, false)] else
  bif i == 1874 then [(26, false), (170, false), (18, false), (42, false), (33, true), (191, false), (217, true), (193, false), (227, true), (46, false), (210, true), (32, true)] else
  bif i == 1875 then [(30, true), (176, true), (171, false), (41, false), (38, true), (39, false), (49, false), (46, false), (210, true), (44, false)] else
  []

noncomputable def databaseLRLLRLRLRR (i : Nat) : Clause :=
  bif i == 1876 then [(168, false), (18, false), (42, false), (33, true), (217, true), (38, true), (39, false), (49, false), (227, true), (46, false), (210, true), (44, false), (32, true)] else
  bif i == 1877 then [(35, true), (188, false), (41, false), (191, false), (46, false), (210, true)] else
  bif i == 1878 then [(31, true), (30, true), (35, false), (180, true), (188, false), (6, true), (27, false), (28, false), (120, false), (17, false), (18, false), (159, true), (40, false), (41, false), (191, false), (45, false), (210, true), (44, false)] else
  bif i == 1879 then [(107, true), (159, true), (42, false), (33, true), (217, true), (38, true), (39, false), (49, false), (45, false), (227, true), (46, false), (210, true), (44, false), (32, true)] else
  bif i == 1880 then [(73, false), (133, false), (159, true)] else
  bif i == 1881 then [(134, true), (18, false), (25, true), (125, false), (23, true), (21, true), (26, false)] else
  bif i == 1882 then [(18, false), (25, true), (125, false), (23, true), (21, true), (28, false), (29, false), (26, false), (109, false), (159, true), (40, false), (39, false), (37, false)] else
  []

noncomputable def databaseLRLLRLRLR (i : Nat) : Clause :=
  bif i.blt 1876 then databaseLRLLRLRLRL i else databaseLRLLRLRLRR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1870 then databaseLRLLRLRLL i else databaseLRLLRLRLR i

noncomputable def databaseLRLLRLRRLL (i : Nat) : Clause :=
  bif i == 1883 then [(119, false), (113, false), (128, false), (28, false), (159, true), (37, false)] else
  bif i == 1884 then [(91, true), (20, false), (18, true), (115, true), (28, false), (26, false), (39, false)] else
  bif i == 1885 then [(179, true), (35, false), (31, false), (173, false), (109, false), (159, true), (42, false), (40, false), (39, false), (49, false), (37, false)] else
  bif i == 1886 then [(34, false), (180, true), (31, false), (173, false), (40, false), (39, false), (49, false), (44, false), (37, false)] else
  bif i == 1887 then [(31, false), (173, false), (109, false), (159, true), (42, false), (33, true), (40, false), (41, false), (191, false), (39, false), (49, false), (46, false), (210, true), (44, false), (32, true), (37, false)] else
  bif i == 1888 then [(114, true), (108, false), (92, true), (26, false), (36, false), (39, false), (46, false)] else
  []

noncomputable def databaseLRLLRLRRLR (i : Nat) : Clause :=
  bif i == 1889 then [(114, false), (127, false), (119, false), (28, false), (159, true), (37, false)] else
  bif i == 1890 then [(91, true), (108, true), (28, false), (29, false), (40, false), (39, false)] else
  bif i == 1891 then [(18, false), (92, true), (114, true), (27, false), (26, false), (29, false), (36, false), (107, false), (40, false), (39, false), (45, false), (46, false)] else
  bif i == 1892 then [(18, true), (108, true), (119, false), (125, false), (28, false), (29, false), (35, false), (159, true), (41, false), (37, false)] else
  bif i == 1893 then [(18, false), (114, true), (133, false), (21, true), (27, false), (28, false), (26, false), (29, false), (36, false), (107, false), (159, true), (40, false), (39, false), (45, false), (46, false), (37, false)] else
  bif i == 1894 then [(188, false), (201, true), (174, false), (107, false), (159, true), (42, false), (40, false), (41, false), (191, false), (39, false), (49, false), (45, false), (46, false), (210, true), (44, false), (37, false)] else
  []

noncomputable def databaseLRLLRLRRL (i : Nat) : Clause :=
  bif i.blt 1889 then databaseLRLLRLRRLL i else databaseLRLLRLRRLR i

noncomputable def databaseLRLLRLRRRL (i : Nat) : Clause :=
  bif i == 1895 then [(30, true), (107, false), (159, true), (42, false), (40, false), (41, false), (191, false), (39, false), (49, false), (45, false), (46, false), (210, true), (44, false), (32, true), (37, false)] else
  bif i == 1896 then [(35, true), (33, true), (191, false), (217, true), (39, false), (49, false), (227, true), (46, false), (210, true), (44, false), (32, true)] else
  bif i == 1897 then [(168, false), (217, true), (38, true), (39, false), (49, false), (45, false), (227, true), (46, false), (210, true), (259, false), (44, false), (32, true), (37, false)] else
  bif i == 1898 then [(159, true), (217, true), (38, true), (39, false), (49, false), (45, false), (227, true), (46, false), (210, true), (44, false), (32, true), (37, false)] else
  bif i == 1899 then [(260, true), (210, true), (47, true), (251, false), (44, false), (32, true), (37, false)] else
  bif i == 1900 then [(208, true), (187, false), (199, false), (191, false), (46, false), (41, false)] else
  []

noncomputable def databaseLRLLRLRRRR (i : Nat) : Clause :=
  bif i == 1901 then [(200, true), (180, true), (33, true), (227, true), (191, false), (46, false), (217, true), (32, true)] else
  bif i == 1902 then [(227, true), (191, false), (49, false), (46, false), (217, true), (209, true), (32, true), (37, false)] else
  bif i == 1903 then [(179, true), (170, false), (227, true), (190, true), (46, false), (217, true)] else
  bif i == 1904 then [(189, true), (174, true), (227, true), (46, false), (217, true)] else
  bif i == 1905 then [(208, true), (199, false), (191, false), (29, true), (227, true), (46, false), (217, true), (186, false)] else
  bif i == 1906 then [(179, true), (191, false), (29, true), (227, true), (46, false), (217, true), (201, true), (32, true)] else
  bif i == 1907 then [(194, false), (175, false), (208, true), (46, false), (40, false), (32, true)] else
  []

noncomputable def databaseLRLLRLRRR (i : Nat) : Clause :=
  bif i.blt 1901 then databaseLRLLRLRRRL i else databaseLRLLRLRRRR i

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1895 then databaseLRLLRLRRL i else databaseLRLLRLRRR i

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 1883 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 1858 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLLLL (i : Nat) : Clause :=
  bif i == 1908 then [(200, true), (175, true), (194, false), (232, true), (217, true), (32, true), (37, false)] else
  bif i == 1909 then [(222, true), (45, false), (41, false), (44, false)] else
  bif i == 1910 then [(38, true), (199, true), (32, true)] else
  bif i == 1911 then [(36, true), (179, true), (199, true), (40, false), (32, true), (37, false)] else
  bif i == 1912 then [(39, true), (232, true), (40, true), (222, true), (217, false), (44, false)] else
  bif i == 1913 then [(232, true), (42, false), (222, false), (36, false), (33, false), (217, false)] else
  []

noncomputable def databaseLRLLRRLLLR (i : Nat) : Clause :=
  bif i == 1914 then [(29, true), (179, true), (39, false), (36, false), (33, false)] else
  bif i == 1915 then [(119, false), (129, false), (28, false), (159, true), (37, false)] else
  bif i == 1916 then [(21, true), (119, true), (129, false), (30, false), (40, false), (159, true), (26, false), (33, false)] else
  bif i == 1917 then [(10, true), (113, false), (129, false), (40, false), (159, true), (26, false), (33, false)] else
  bif i == 1918 then [(261, true), (39, false), (47, true), (37, false), (219, false), (44, true), (42, false)] else
  bif i == 1919 then [(40, false), (35, false), (38, false), (180, true), (43, false), (45, false), (252, true), (47, true), (33, false)] else
  []

noncomputable def databaseLRLLRRLLL (i : Nat) : Clause :=
  bif i.blt 1914 then databaseLRLLRRLLLL i else databaseLRLLRRLLLR i

noncomputable def databaseLRLLRRLLRL (i : Nat) : Clause :=
  bif i == 1920 then [(119, false), (129, false), (159, true), (26, false), (33, false)] else
  bif i == 1921 then [(18, true), (22, true), (108, true), (104, false), (29, false), (16, true), (126, false), (20, false), (144, true), (26, false)] else
  bif i == 1922 then [(16, true), (114, true), (144, true), (91, true), (129, false), (13, false)] else
  bif i == 1923 then [(189, false), (278, true), (252, false), (184, false), (26, false)] else
  bif i == 1924 then [(232, true), (40, true), (37, false), (45, false), (224, false)] else
  bif i == 1925 then [(220, true), (40, true), (37, false), (45, false), (33, false), (179, true)] else
  []

noncomputable def databaseLRLLRRLLRR (i : Nat) : Clause :=
  bif i == 1926 then [(43, false), (251, true), (38, false), (28, false), (33, false), (45, false)] else
  bif i == 1927 then [(194, false), (279, true), (39, true), (32, true), (41, true), (28, false), (37, false), (31, false)] else
  bif i == 1928 then [(104, true), (76, true)] else
  bif i == 1929 then [(23, true), (133, true), (24, true), (28, false), (31, false)] else
  bif i == 1930 then [(109, true), (133, true), (19, true), (20, false), (29, false), (26, false)] else
  bif i == 1931 then [(128, true), (23, true), (18, false), (20, false), (26, false)] else
  bif i == 1932 then [(65, true), (56, false), (1, true), (7, false), (8, false), (6, false)] else
  []

noncomputable def databaseLRLLRRLLR (i : Nat) : Clause :=
  bif i.blt 1926 then databaseLRLLRRLLRL i else databaseLRLLRRLLRR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1920 then databaseLRLLRRLLL i else databaseLRLLRRLLR i

noncomputable def databaseLRLLRRLRLL (i : Nat) : Clause :=
  bif i == 1933 then [(84, true), (79, false), (77, false)] else
  bif i == 1934 then [(10, false), (16, false), (7, false), (53, false), (15, false), (13, false), (20, false), (65, true)] else
  bif i == 1935 then [(80, false), (1, true), (69, false), (94, true)] else
  bif i == 1936 then [(198, true), (193, false), (30, false), (31, false), (32, false)] else
  bif i == 1937 then [(184, true), (173, true), (32, false)] else
  bif i == 1938 then [(251, true), (184, false), (37, false), (38, false), (36, false), (189, false), (31, false), (199, true), (233, true)] else
  []

noncomputable def databaseLRLLRRLRLR (i : Nat) : Clause :=
  bif i == 1939 then [(120, true), (114, true), (35, false), (25, false), (37, false), (173, true)] else
  bif i == 1940 then [(260, true), (44, false), (40, true), (226, false), (35, false), (38, false)] else
  bif i == 1941 then [(222, false), (39, false), (220, false), (27, false), (185, true), (199, true), (261, true)] else
  bif i == 1942 then [(35, true), (30, false), (199, true), (37, true), (191, false)] else
  bif i == 1943 then [(220, false), (38, false), (34, false), (43, true), (261, true)] else
  bif i == 1944 then [(28, true), (208, true), (37, true), (191, false), (26, true)] else
  []

noncomputable def databaseLRLLRRLRL (i : Nat) : Clause :=
  bif i.blt 1939 then databaseLRLLRRLRLL i else databaseLRLLRRLRLR i

noncomputable def databaseLRLLRRLRRL (i : Nat) : Clause :=
  bif i == 1945 then [(176, true), (261, true), (30, true), (40, true), (32, false), (34, false), (38, false), (35, false), (27, false)] else
  bif i == 1946 then [(39, true), (31, false), (226, false), (261, true), (40, true), (36, false)] else
  bif i == 1947 then [(199, true), (36, false), (180, true), (185, true), (33, true), (279, true), (198, false), (34, false), (38, false), (35, false), (27, false)] else
  bif i == 1948 then [(40, true), (218, true), (222, false), (31, false), (261, true), (36, false), (38, false)] else
  bif i == 1949 then [(232, true), (252, true), (223, false), (31, false), (36, false), (38, false)] else
  bif i == 1950 then [(43, true), (31, false), (175, false), (199, false), (36, false), (34, false), (279, true), (38, false)] else
  []

noncomputable def databaseLRLLRRLRRR (i : Nat) : Clause :=
  bif i == 1951 then [(251, true), (39, true), (31, false), (233, true), (36, false), (34, false), (38, false)] else
  bif i == 1952 then [(46, false), (232, true), (39, true), (31, false), (36, false), (34, false), (38, false)] else
  bif i == 1953 then [(222, false), (46, true), (232, true), (39, true), (261, true), (38, false)] else
  bif i == 1954 then [(31, false), (175, false), (199, false), (36, false), (34, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1955 then [(46, true), (43, false), (260, true), (35, false)] else
  bif i == 1956 then [(251, false), (46, false), (179, false), (199, false), (36, false), (34, false), (33, true), (279, true), (38, false), (35, false)] else
  bif i == 1957 then [(43, false), (179, false), (199, false), (36, false), (34, false), (33, true), (279, true), (38, false), (35, false)] else
  []

noncomputable def databaseLRLLRRLRR (i : Nat) : Clause :=
  bif i.blt 1951 then databaseLRLLRRLRRL i else databaseLRLLRRLRRR i

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1945 then databaseLRLLRRLRL i else databaseLRLLRRLRR i

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 1933 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRLLL (i : Nat) : Clause :=
  bif i == 1958 then [(46, false), (179, false), (199, false), (36, false), (34, false), (33, true), (279, true), (38, false), (35, false)] else
  bif i == 1959 then [(179, false), (199, false), (36, false), (34, false), (33, true), (279, true), (38, false), (35, false)] else
  bif i == 1960 then [(43, true), (42, true), (30, false), (31, false), (261, true), (36, false), (34, false), (38, false), (35, false)] else
  bif i == 1961 then [(199, false), (36, false), (34, false), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1962 then [(36, false), (185, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1963 then [(44, false), (40, true), (219, false), (252, false), (32, false), (42, false), (198, false), (279, true), (38, false)] else
  []

noncomputable def databaseLRLLRRRLLR (i : Nat) : Clause :=
  bif i == 1964 then [(40, true), (219, false), (37, false), (252, false), (32, false), (42, false), (198, false), (279, true), (38, false)] else
  bif i == 1965 then [(44, true), (40, false), (225, true), (219, false), (39, false), (37, false), (47, true), (32, false), (42, false), (198, false), (279, true), (38, false), (35, false)] else
  bif i == 1966 then [(219, false), (39, false), (37, false), (252, false), (47, true), (32, false), (42, false), (198, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1967 then [(39, false), (37, false), (27, false), (252, false), (47, true), (32, false), (42, false), (198, false), (279, true), (38, false), (35, false)] else
  bif i == 1968 then [(217, true), (40, false), (227, true), (177, true), (37, false), (32, false), (34, false), (38, false), (35, false)] else
  bif i == 1969 then [(199, true), (42, false), (185, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLLRRRLL (i : Nat) : Clause :=
  bif i.blt 1964 then databaseLRLLRRRLLL i else databaseLRLLRRRLLR i

noncomputable def databaseLRLLRRRLRL (i : Nat) : Clause :=
  bif i == 1970 then [(252, false), (219, false), (199, false), (279, true), (35, false), (27, false)] else
  bif i == 1971 then [(39, true), (45, false), (41, true), (217, false), (199, false), (46, true), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false)] else
  bif i == 1972 then [(45, false), (44, false), (217, false), (252, true), (219, false), (199, false), (42, false), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false)] else
  bif i == 1973 then [(224, false), (217, false), (47, false), (227, true), (232, true), (35, false)] else
  bif i == 1974 then [(217, false), (252, true), (219, false), (199, false), (42, false), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false)] else
  bif i == 1975 then [(219, false), (199, false), (42, false), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLLRRRLRR (i : Nat) : Clause :=
  bif i == 1976 then [(199, false), (42, false), (27, false), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false)] else
  bif i == 1977 then [(42, false), (185, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1978 then [(208, true), (194, false), (39, false), (40, false), (229, true), (199, false), (42, true), (184, false), (38, false), (35, false), (27, false)] else
  bif i == 1979 then [(39, false), (217, true), (199, false), (42, true), (189, false), (184, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1980 then [(44, false), (252, true), (219, false), (217, true), (199, false), (42, true), (34, false), (184, false), (279, true), (38, false), (35, false)] else
  bif i == 1981 then [(217, true), (199, false), (42, true), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1982 then [(220, false), (261, true), (42, true)] else
  []

noncomputable def databaseLRLLRRRLR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseLRLLRRRLRL i else databaseLRLLRRRLRR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1970 then databaseLRLLRRRLL i else databaseLRLLRRRLR i

noncomputable def databaseLRLLRRRRLL (i : Nat) : Clause :=
  bif i == 1983 then [(227, true), (39, false), (231, false), (199, false), (42, true), (279, true), (35, false), (27, false)] else
  bif i == 1984 then [(199, false), (42, true), (189, false), (34, false), (184, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1985 then [(179, true), (32, false), (34, false), (38, false), (35, false)] else
  bif i == 1986 then [(251, true), (227, false), (39, false), (228, true), (180, true), (261, true), (32, false), (42, true), (34, false), (38, false), (35, false)] else
  bif i == 1987 then [(227, false), (39, false), (180, true), (219, false), (261, true), (32, false), (42, true), (34, false), (38, false), (35, false)] else
  bif i == 1988 then [(39, false), (180, true), (219, false), (261, true), (37, false), (32, false), (42, true), (34, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRLLRRRRLR (i : Nat) : Clause :=
  bif i == 1989 then [(217, false), (37, false), (32, false), (42, true), (34, false), (198, false), (279, true), (38, false), (35, false)] else
  bif i == 1990 then [(185, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 1991 then [(261, true), (177, true), (42, true), (32, false), (193, true), (38, false), (35, false)] else
  bif i == 1992 then [(42, true), (32, false), (193, true), (198, false), (279, true), (38, false), (35, false)] else
  bif i == 1993 then [(217, true), (30, false), (31, false), (47, true), (219, false), (36, false), (262, true), (35, false)] else
  bif i == 1994 then [(179, true), (47, true), (36, false), (39, true), (32, false), (262, true), (38, false), (35, false)] else
  bif i == 1995 then [(217, false), (261, true), (47, true), (42, false), (39, true), (38, false)] else
  []

noncomputable def databaseLRLLRRRRL (i : Nat) : Clause :=
  bif i.blt 1989 then databaseLRLLRRRRLL i else databaseLRLLRRRRLR i

noncomputable def databaseLRLLRRRRRL (i : Nat) : Clause :=
  bif i == 1996 then [(199, true), (187, false), (33, true), (279, true), (38, false), (35, false)] else
  bif i == 1997 then [(47, true), (217, true), (219, false), (32, false), (199, false), (279, true), (38, false), (35, false)] else
  bif i == 1998 then [(227, true), (191, false), (217, true), (209, true), (32, false), (199, false), (187, false), (279, true), (38, false), (35, false)] else
  bif i == 1999 then [(217, true), (219, false), (42, false), (32, false), (199, false), (187, false), (279, true), (38, false), (35, false)] else
  bif i == 2000 then [(39, true), (42, false), (32, false), (199, false), (187, false), (279, true), (38, false), (35, false)] else
  bif i == 2001 then [(179, true), (227, true), (39, false), (32, false), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLLRRRRRR (i : Nat) : Clause :=
  bif i == 2002 then [(260, true), (226, false), (219, false), (39, false), (42, false), (38, false), (35, false)] else
  bif i == 2003 then [(219, false), (42, false), (32, false), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2004 then [(42, false), (32, false), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2005 then [(217, true), (39, false), (42, true), (32, false), (199, false), (187, false), (279, true), (38, false), (35, false)] else
  bif i == 2006 then [(39, false), (32, false), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2007 then [(32, false), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2008 then [(46, true), (39, true), (222, false), (261, true), (38, false)] else
  []

noncomputable def databaseLRLLRRRRR (i : Nat) : Clause :=
  bif i.blt 2002 then databaseLRLLRRRRRL i else databaseLRLLRRRRRR i

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i.blt 1996 then databaseLRLLRRRRL i else databaseLRLLRRRRR i

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  bif i.blt 1983 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  bif i.blt 1958 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  bif i.blt 1908 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLLLL (i : Nat) : Clause :=
  bif i == 2009 then [(232, false), (42, true), (188, false), (199, false), (279, true)] else
  bif i == 2010 then [(39, true), (232, true), (42, true), (199, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2011 then [(227, true), (200, false), (39, false), (42, true), (279, true), (35, false), (27, false)] else
  bif i == 2012 then [(42, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2013 then [(219, true), (42, false), (38, false)] else
  bif i == 2014 then [(39, false), (252, true), (42, false), (188, false), (279, true), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLLLLLR (i : Nat) : Clause :=
  bif i == 2015 then [(83, true), (19, true), (129, false), (47, false), (29, false), (145, true), (40, false), (41, false), (31, false), (38, false)] else
  bif i == 2016 then [(20, true), (144, true), (19, true), (129, false), (37, false), (29, false), (45, false)] else
  bif i == 2017 then [(113, false), (76, false), (144, true), (19, true), (129, false), (37, false), (28, false), (29, false), (45, false), (160, true), (42, false), (35, false)] else
  bif i == 2018 then [(251, true), (126, false), (28, false), (29, false), (174, true), (160, true), (217, true), (31, false), (227, true), (194, true), (42, false), (38, false), (35, false), (27, false)] else
  bif i == 2019 then [(200, false), (227, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2020 then [(174, true), (29, false), (217, true), (40, false), (41, false), (227, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLLL (i : Nat) : Clause :=
  bif i.blt 2015 then databaseLRLRLLLLLL i else databaseLRLRLLLLLR i

noncomputable def databaseLRLRLLLLRL (i : Nat) : Clause :=
  bif i == 2021 then [(144, true), (130, false), (29, false), (19, true), (45, false), (37, false)] else
  bif i == 2022 then [(130, false), (160, true), (46, false), (26, false), (29, false), (19, true), (45, false), (40, false), (193, true)] else
  bif i == 2023 then [(91, true), (24, false), (48, false), (36, false)] else
  bif i == 2024 then [(29, false), (217, true), (40, false), (41, false), (227, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2025 then [(40, false), (41, false), (232, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2026 then [(41, false), (232, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLLRR (i : Nat) : Clause :=
  bif i == 2027 then [(232, true), (33, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2028 then [(144, true), (23, false), (129, false), (28, false), (29, false), (48, false), (19, true), (45, false), (40, false), (36, false), (37, false), (26, false), (160, true), (47, false), (46, false), (42, false), (38, false), (35, false)] else
  bif i == 2029 then [(33, true), (279, true), (27, false), (38, false), (35, false)] else
  bif i == 2030 then [(168, false), (29, false), (208, true), (176, false), (38, false), (35, false)] else
  bif i == 2031 then [(83, true), (130, false), (145, true), (29, false), (19, true), (47, false), (40, false), (38, false)] else
  bif i == 2032 then [(198, true), (47, false), (42, false)] else
  bif i == 2033 then [(45, false), (198, false), (224, false), (40, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLLR (i : Nat) : Clause :=
  bif i.blt 2027 then databaseLRLRLLLLRL i else databaseLRLRLLLLRR i

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  bif i.blt 2021 then databaseLRLRLLLLL i else databaseLRLRLLLLR i

noncomputable def databaseLRLRLLLRLL (i : Nat) : Clause :=
  bif i == 2034 then [(233, true), (225, false), (47, false), (217, false), (35, false)] else
  bif i == 2035 then [(43, false), (28, false), (251, true), (40, false), (33, false), (38, false)] else
  bif i == 2036 then [(47, false), (44, true), (42, false), (40, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2037 then [(206, true), (222, false), (234, true), (44, true), (41, true), (33, false), (35, false), (27, false)] else
  bif i == 2038 then [(222, false), (251, false), (44, true), (41, true), (33, false), (279, true), (35, false), (27, false)] else
  bif i == 2039 then [(227, false), (262, true), (43, false), (47, true), (42, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLRLR (i : Nat) : Clause :=
  bif i == 2040 then [(262, true), (43, false), (47, true), (44, true), (42, false), (40, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2041 then [(44, true), (42, false), (40, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2042 then [(227, false), (43, false), (233, true), (262, true), (42, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2043 then [(39, false), (43, false), (262, true), (193, false), (46, true), (44, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2044 then [(47, true), (39, true), (44, false), (42, false), (40, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2045 then [(252, false), (198, false), (47, false), (231, false), (227, true), (262, true), (40, false), (217, false), (33, false), (279, true), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLRL (i : Nat) : Clause :=
  bif i.blt 2040 then databaseLRLRLLLRLL i else databaseLRLRLLLRLR i

noncomputable def databaseLRLRLLLRRL (i : Nat) : Clause :=
  bif i == 2046 then [(45, false), (252, true), (180, true), (47, false), (43, false), (46, true), (40, false), (33, false), (38, false), (35, false), (27, false)] else
  bif i == 2047 then [(43, false), (44, false), (42, false), (40, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2048 then [(39, true), (44, false), (42, false), (40, false), (217, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2049 then [(42, false), (40, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2050 then [(206, true), (39, false), (33, false), (35, false), (27, false)] else
  bif i == 2051 then [(36, false), (207, true), (39, false), (33, false), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLRRR (i : Nat) : Clause :=
  bif i == 2052 then [(30, true), (44, false), (207, true), (33, false), (38, false), (35, false), (27, false)] else
  bif i == 2053 then [(198, true), (44, false), (46, false), (207, true), (39, false), (42, true), (40, false), (38, false)] else
  bif i == 2054 then [(44, false), (46, false), (207, true), (208, true), (39, false), (42, true), (40, false), (33, false), (38, false), (35, false), (27, false)] else
  bif i == 2055 then [(223, false), (39, false), (42, true), (40, false), (219, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2056 then [(39, false), (40, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2057 then [(262, true), (224, false), (44, false), (220, false), (42, true), (40, false)] else
  bif i == 2058 then [(44, false), (220, false), (42, true), (40, false), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLLRR (i : Nat) : Clause :=
  bif i.blt 2052 then databaseLRLRLLLRRL i else databaseLRLRLLLRRR i

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i.blt 2046 then databaseLRLRLLLRL i else databaseLRLRLLLRR i

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 2034 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRLLL (i : Nat) : Clause :=
  bif i == 2059 then [(206, true), (251, true), (44, true), (229, true), (42, true), (40, false), (33, false), (38, false), (35, false), (27, false)] else
  bif i == 2060 then [(40, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2061 then [(42, true), (234, true), (44, true), (218, false), (41, true), (33, false), (279, true), (35, false), (27, false)] else
  bif i == 2062 then [(251, true), (43, false), (42, false), (234, true), (44, true), (218, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2063 then [(233, true), (44, true), (218, false), (33, false), (27, false)] else
  bif i == 2064 then [(262, true), (44, true), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLRLLR (i : Nat) : Clause :=
  bif i == 2065 then [(251, true), (228, true), (28, false), (198, true), (44, true), (33, false), (38, false)] else
  bif i == 2066 then [(44, true), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2067 then [(262, true), (47, true), (43, false), (42, false), (221, false), (251, false), (44, false)] else
  bif i == 2068 then [(206, true), (44, false), (38, false)] else
  bif i == 2069 then [(43, false), (42, false), (207, true), (221, false), (251, false), (262, true), (44, false), (33, false), (38, false), (35, false), (27, false)] else
  bif i == 2070 then [(221, false), (251, false), (44, false), (279, true), (38, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLRLL (i : Nat) : Clause :=
  bif i.blt 2065 then databaseLRLRLLRLLL i else databaseLRLRLLRLLR i

noncomputable def databaseLRLRLLRLRL (i : Nat) : Clause :=
  bif i == 2071 then [(251, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2072 then [(39, false), (41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2073 then [(91, true), (126, false), (119, false), (23, true), (26, false), (137, true), (44, false), (33, false)] else
  bif i == 2074 then [(126, false), (119, false), (23, true), (37, false), (28, false), (36, false), (26, false), (160, true), (46, false), (44, false), (33, false)] else
  bif i == 2075 then [(19, false), (144, true), (25, false), (121, false), (23, true), (37, false), (28, false), (125, false), (31, false)] else
  bif i == 2076 then [(144, true), (45, false), (25, false), (119, false), (23, true), (37, false), (28, false), (125, false), (36, false), (26, false), (31, false), (160, true), (30, false), (46, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLLRLRR (i : Nat) : Clause :=
  bif i == 2077 then [(91, true), (119, false), (23, true), (125, false), (36, false), (26, false), (145, true), (46, false), (44, false), (33, false)] else
  bif i == 2078 then [(41, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2079 then [(261, true), (47, true), (39, true), (217, false), (38, false)] else
  bif i == 2080 then [(44, false), (278, true), (39, true), (217, false), (41, false), (38, false)] else
  bif i == 2081 then [(233, true), (206, true), (42, false), (44, true), (252, true)] else
  bif i == 2082 then [(206, true), (241, true), (48, true), (42, false), (31, false), (41, false)] else
  bif i == 2083 then [(44, true), (220, false), (37, false), (28, false), (30, false), (26, false), (31, false), (227, true), (41, false), (33, false), (279, true), (38, false)] else
  []

noncomputable def databaseLRLRLLRLR (i : Nat) : Clause :=
  bif i.blt 2077 then databaseLRLRLLRLRL i else databaseLRLRLLRLRR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i.blt 2071 then databaseLRLRLLRLL i else databaseLRLRLLRLR i

noncomputable def databaseLRLRLLRRLL (i : Nat) : Clause :=
  bif i == 2084 then [(36, false), (119, true), (44, false), (28, false), (26, false), (31, false), (41, false)] else
  bif i == 2085 then [(222, false), (262, true), (240, false), (220, false), (37, false), (227, true), (41, false), (33, false)] else
  bif i == 2086 then [(37, false), (28, false), (30, false), (26, false), (31, false), (227, true), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2087 then [(187, false), (208, true), (47, true), (191, false), (219, false), (41, false), (279, true), (35, false), (27, false)] else
  bif i == 2088 then [(220, false), (44, false), (191, false), (219, false), (30, false), (26, false), (31, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2089 then [(39, false), (31, false), (227, true), (33, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLLRRLR (i : Nat) : Clause :=
  bif i == 2090 then [(179, true), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2091 then [(198, false), (45, false), (232, false), (224, false), (39, true), (31, false), (42, false), (217, false), (179, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2092 then [(198, true), (252, true), (31, false), (42, false), (41, false), (33, false), (35, false)] else
  bif i == 2093 then [(224, false), (31, false), (42, false), (220, false), (217, false), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2094 then [(224, true), (222, true), (41, false)] else
  bif i == 2095 then [(198, false), (45, false), (173, false), (232, false), (42, false), (43, false), (179, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLLRRL (i : Nat) : Clause :=
  bif i.blt 2090 then databaseLRLRLLRRLL i else databaseLRLRLLRRLR i

noncomputable def databaseLRLRLLRRRL (i : Nat) : Clause :=
  bif i == 2096 then [(45, false), (173, false), (232, false), (42, false), (43, false), (217, false), (179, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2097 then [(222, true), (220, false), (217, false), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2098 then [(224, true), (217, false), (179, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2099 then [(217, false), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2100 then [(198, false), (208, true), (47, true), (231, false), (43, false), (45, false), (40, false), (179, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2101 then [(252, true), (246, false), (198, true), (181, true), (47, true), (222, true), (30, true), (41, false), (33, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLLRRRR (i : Nat) : Clause :=
  bif i == 2102 then [(47, true), (222, true), (176, false), (217, true), (179, false), (227, true), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2103 then [(208, true), (222, true), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2104 then [(222, true), (227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2105 then [(227, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2106 then [(47, true), (179, false), (39, true), (45, false), (227, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2107 then [(198, true), (43, true), (30, true), (47, false), (262, true), (219, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2108 then [(43, true), (176, false), (40, false), (47, false), (179, false), (208, true), (39, true), (45, false), (222, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLLRRR (i : Nat) : Clause :=
  bif i.blt 2102 then databaseLRLRLLRRRL i else databaseLRLRLLRRRR i

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i.blt 2096 then databaseLRLRLLRRL i else databaseLRLRLLRRR i

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 2084 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 2059 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLLLL (i : Nat) : Clause :=
  bif i == 2109 then [(198, false), (43, false), (176, false), (179, false), (232, false), (45, false), (33, false), (279, true), (38, false)] else
  bif i == 2110 then [(261, true), (42, true), (198, true), (43, false), (40, false), (181, true), (232, false), (39, true), (45, false), (222, false), (33, false), (38, false), (35, false)] else
  bif i == 2111 then [(40, false), (179, false), (45, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2112 then [(179, false), (45, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2113 then [(198, true), (47, false), (252, true), (28, false), (220, false), (30, false), (31, false), (45, false), (41, false), (33, false), (263, true), (38, false)] else
  bif i == 2114 then [(47, false), (28, false), (233, false), (220, false), (30, false), (31, false), (45, false), (41, false), (33, false), (279, true), (38, false)] else
  []

noncomputable def databaseLRLRLRLLLR (i : Nat) : Clause :=
  bif i == 2115 then [(45, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2116 then [(46, false), (39, true), (251, false), (28, false), (31, false), (45, true), (222, false), (227, false), (41, false), (279, true), (38, false), (35, false)] else
  bif i == 2117 then [(39, true), (47, true), (28, false), (31, false), (45, true), (222, false), (227, false), (41, false), (279, true), (38, false), (35, false)] else
  bif i == 2118 then [(232, true), (43, true), (224, false), (227, false), (38, false)] else
  bif i == 2119 then [(186, true), (173, true)] else
  bif i == 2120 then [(39, false), (194, true), (29, true), (179, true), (41, false), (33, false), (35, false)] else
  []

noncomputable def databaseLRLRLRLLL (i : Nat) : Clause :=
  bif i.blt 2115 then databaseLRLRLRLLLL i else databaseLRLRLRLLLR i

noncomputable def databaseLRLRLRLLRL (i : Nat) : Clause :=
  bif i == 2121 then [(39, true), (262, true), (42, true), (28, false), (31, false), (45, true), (222, false), (227, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2122 then [(184, true), (179, true), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2123 then [(39, false), (261, true), (31, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2124 then [(261, true), (179, true), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2125 then [(42, false), (233, false), (47, false), (199, true), (184, false), (31, false), (41, false), (33, false), (279, true), (35, false)] else
  bif i == 2126 then [(144, true), (126, false), (49, false), (121, false), (23, true), (40, false), (31, false)] else
  []

noncomputable def databaseLRLRLRLLRR (i : Nat) : Clause :=
  bif i == 2127 then [(179, true), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2128 then [(39, true), (28, false), (31, false), (179, false), (45, true), (222, false), (227, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2129 then [(39, false), (31, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2130 then [(207, true), (31, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2131 then [(31, false), (222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2132 then [(44, false), (261, true), (224, false), (227, false), (41, false), (38, false)] else
  bif i == 2133 then [(261, true), (45, true), (222, false), (227, false), (41, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRLRLRLLR (i : Nat) : Clause :=
  bif i.blt 2127 then databaseLRLRLRLLRL i else databaseLRLRLRLLRR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i.blt 2121 then databaseLRLRLRLLL i else databaseLRLRLRLLR i

noncomputable def databaseLRLRLRLRLL (i : Nat) : Clause :=
  bif i == 2134 then [(222, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2135 then [(251, true), (233, false), (207, true), (42, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2136 then [(233, false), (207, true), (42, false), (41, false), (33, false), (279, true), (38, false), (35, false)] else
  bif i == 2137 then [(198, true), (48, true), (23, true), (28, false), (30, false), (26, false), (40, false), (31, false), (232, false), (42, false), (43, false), (41, false), (33, false), (279, true), (35, false), (27, false)] else
  bif i == 2138 then [(47, true), (252, true), (48, true), (40, false), (43, false)] else
  bif i == 2139 then [(91, true), (32, false), (49, false), (21, true), (145, true), (125, false), (23, true), (30, false), (40, false), (19, true), (42, false), (38, false), (27, false)] else
  []

noncomputable def databaseLRLRLRLRLR (i : Nat) : Clause :=
  bif i == 2140 then [(32, false), (49, false), (21, true), (160, true), (23, true), (28, false), (30, false), (26, false), (40, false), (31, false), (222, true), (38, false), (35, false), (27, false)] else
  bif i == 2141 then [(179, true), (40, false), (31, false), (261, false), (199, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2142 then [(31, false), (261, false), (207, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2143 then [(31, true), (207, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2144 then [(207, true), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2145 then [(31, false), (170, false), (184, false), (47, false), (46, false), (208, true), (42, false), (41, false), (33, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLRLRL (i : Nat) : Clause :=
  bif i.blt 2140 then databaseLRLRLRLRLL i else databaseLRLRLRLRLR i

noncomputable def databaseLRLRLRLRRL (i : Nat) : Clause :=
  bif i == 2146 then [(40, false), (279, true), (38, false), (35, false), (27, false)] else
  bif i == 2147 then [(279, true), (38, false), (27, false), (35, false)] else
  bif i == 2148 then [(227, false), (261, true), (217, false), (43, false), (219, false), (35, false)] else
  bif i == 2149 then [(21, true), (142, true), (26, false), (23, true), (19, true)] else
  bif i == 2150 then [(142, true), (26, false), (30, false), (23, true), (29, false), (33, false), (46, false), (19, true), (38, false), (27, false)] else
  bif i == 2151 then [(129, true), (14, true), (108, true), (106, true), (143, true), (24, true), (23, true), (91, true), (45, false), (35, false), (27, false)] else
  []

noncomputable def databaseLRLRLRLRRR (i : Nat) : Clause :=
  bif i == 2152 then [(113, true), (143, true), (23, true), (91, true)] else
  bif i == 2153 then [(143, true), (30, false), (24, true), (23, true), (91, true), (45, false), (120, false), (38, false), (35, false), (27, false)] else
  bif i == 2154 then [(106, false), (26, false), (115, true), (143, true), (127, false), (11, false), (6, false)] else
  bif i == 2155 then [(13, true), (106, true), (14, true), (143, true), (24, true), (0, false), (5, false), (10, false), (45, false), (19, true), (35, false)] else
  bif i == 2156 then [(13, false), (23, false), (7, false), (10, false), (64, true), (33, false), (43, false)] else
  bif i == 2157 then [(158, true), (128, false), (109, false), (91, false), (19, true)] else
  bif i == 2158 then [(92, true), (18, false), (76, false), (23, false), (13, false), (6, false)] else
  []

noncomputable def databaseLRLRLRLRR (i : Nat) : Clause :=
  bif i.blt 2152 then databaseLRLRLRLRRL i else databaseLRLRLRLRRR i

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i.blt 2146 then databaseLRLRLRLRL i else databaseLRLRLRLRR i

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 2134 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRLLL (i : Nat) : Clause :=
  bif i == 2159 then [(32, true), (191, false), (39, false), (200, true), (35, true), (30, false), (27, false)] else
  bif i == 2160 then [(121, true), (20, true), (15, false), (17, false), (23, false)] else
  bif i == 2161 then [(80, true), (76, false), (12, true), (10, true), (7, false), (15, false), (13, false)] else
  bif i == 2162 then [(47, true), (240, true), (260, true)] else
  bif i == 2163 then [(179, true), (39, false), (35, false), (175, false), (23, false)] else
  bif i == 2164 then [(219, false), (31, false), (184, false), (226, false), (39, false), (179, false), (47, false), (41, false), (260, true), (278, true)] else
  []

noncomputable def databaseLRLRLRRLLR (i : Nat) : Clause :=
  bif i == 2165 then [(33, true), (39, false), (170, false), (47, false), (35, false), (41, false), (260, true), (29, true), (278, true)] else
  bif i == 2166 then [(199, true), (217, true), (33, false), (222, false), (39, false), (28, true), (35, false), (41, false), (29, true), (278, true)] else
  bif i == 2167 then [(217, true), (33, false), (222, false), (39, false), (28, true), (35, false), (41, false), (29, true), (278, true)] else
  bif i == 2168 then [(39, false), (28, true), (47, false), (35, false), (41, false), (260, true), (29, true), (278, true)] else
  bif i == 2169 then [(28, true), (47, false), (35, false), (41, false), (260, true), (29, true), (278, true)] else
  bif i == 2170 then [(198, true), (39, true), (47, false), (260, true)] else
  []

noncomputable def databaseLRLRLRRLL (i : Nat) : Clause :=
  bif i.blt 2165 then databaseLRLRLRRLLL i else databaseLRLRLRRLLR i

noncomputable def databaseLRLRLRRLRL (i : Nat) : Clause :=
  bif i == 2171 then [(199, true), (189, false), (39, true), (260, true)] else
  bif i == 2172 then [(44, false), (192, true), (175, true), (189, false), (200, true), (217, true), (219, false), (47, false), (41, false), (260, true)] else
  bif i == 2173 then [(173, true), (175, true), (26, false), (189, false), (200, true), (217, true), (219, false), (47, false), (41, false), (260, true)] else
  bif i == 2174 then [(175, true), (26, false), (260, true), (189, false), (200, true), (217, true), (219, false), (47, false), (41, false)] else
  bif i == 2175 then [(189, false), (170, false), (208, true), (39, true), (47, false), (41, false), (260, true)] else
  bif i == 2176 then [(170, false), (208, true), (39, true), (47, false), (41, false), (260, true)] else
  []

noncomputable def databaseLRLRLRRLRR (i : Nat) : Clause :=
  bif i == 2177 then [(222, false), (189, true), (27, false), (28, false), (180, true), (208, true), (217, true), (219, false), (47, false), (41, false), (260, true)] else
  bif i == 2178 then [(32, true), (199, true), (251, true), (43, false), (28, false), (45, false)] else
  bif i == 2179 then [(189, true), (27, false), (28, false), (26, false), (180, true), (208, true), (217, true), (219, false), (47, false), (41, false), (260, true)] else
  bif i == 2180 then [(32, false), (192, true), (186, false), (36, true), (46, false), (42, false), (199, false), (26, false), (208, true), (227, true), (217, true), (47, false)] else
  bif i == 2181 then [(222, true), (175, false), (199, false), (189, false), (28, false), (26, false), (208, true), (227, true), (217, true), (47, false), (41, false), (260, true), (209, true)] else
  bif i == 2182 then [(39, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2183 then [(179, true), (49, false), (46, false), (38, true), (44, false), (200, true), (39, false), (41, false), (260, true)] else
  []

noncomputable def databaseLRLRLRRLR (i : Nat) : Clause :=
  bif i.blt 2177 then databaseLRLRLRRLRL i else databaseLRLRLRRLRR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i.blt 2171 then databaseLRLRLRRLL i else databaseLRLRLRRLR i

noncomputable def databaseLRLRLRRRLL (i : Nat) : Clause :=
  bif i == 2184 then [(199, true), (42, false), (44, false), (47, false), (41, false)] else
  bif i == 2185 then [(36, false), (32, false), (31, false), (42, false), (44, false), (45, false), (200, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2186 then [(32, false), (31, false), (42, false), (44, false), (45, false), (200, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2187 then [(36, true), (32, true), (38, true), (200, true), (39, false), (41, false)] else
  bif i == 2188 then [(224, true), (223, true), (208, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2189 then [(227, true), (208, true), (47, false), (41, false), (260, true), (278, true)] else
  []

noncomputable def databaseLRLRLRRRLR (i : Nat) : Clause :=
  bif i == 2190 then [(44, false), (36, true), (32, false), (217, true), (251, true), (208, true), (39, false), (47, false), (41, false), (260, true)] else
  bif i == 2191 then [(36, true), (32, false), (251, true), (219, true), (208, true), (39, false), (47, false), (41, false), (260, true)] else
  bif i == 2192 then [(42, false), (199, true), (36, false), (32, false), (219, true), (47, false)] else
  bif i == 2193 then [(32, false), (251, true), (219, true), (208, true), (39, false), (47, false), (41, false), (260, true)] else
  bif i == 2194 then [(38, false), (219, true), (39, false), (47, false), (41, false), (260, true)] else
  bif i == 2195 then [(208, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2196 then [(36, false), (32, true), (180, true), (191, false), (45, false), (217, true), (42, false), (46, false), (227, true), (39, false), (41, false), (209, true)] else
  []

noncomputable def databaseLRLRLRRRL (i : Nat) : Clause :=
  bif i.blt 2190 then databaseLRLRLRRRLL i else databaseLRLRLRRRLR i

noncomputable def databaseLRLRLRRRRL (i : Nat) : Clause :=
  bif i == 2197 then [(32, true), (180, true), (49, false), (44, false), (45, false), (38, true), (217, true), (42, false), (46, false), (227, true), (39, false), (41, false), (209, true)] else
  bif i == 2198 then [(34, true), (179, true), (185, true), (192, false), (45, false), (217, true), (46, false), (227, true), (39, false), (201, true)] else
  bif i == 2199 then [(179, true), (185, true), (192, false), (49, false), (44, false), (45, false), (217, true), (46, false), (227, true), (39, false), (201, true)] else
  bif i == 2200 then [(36, true), (47, false), (41, false), (260, true), (278, true)] else
  bif i == 2201 then [(47, false), (41, false), (260, true), (278, true)] else
  bif i == 2202 then [(192, false), (199, true), (42, false), (45, false), (39, false)] else
  []

noncomputable def databaseLRLRLRRRRR (i : Nat) : Clause :=
  bif i == 2203 then [(41, false), (260, true), (278, true)] else
  bif i == 2204 then [(199, true), (38, true), (47, false), (42, false)] else
  bif i == 2205 then [(189, true), (179, true), (45, false), (49, false), (40, false), (188, true), (42, false), (44, false), (39, false)] else
  bif i == 2206 then [(184, false), (189, false), (38, true), (47, false), (200, true), (42, false)] else
  bif i == 2207 then [(260, true), (278, true)] else
  bif i == 2208 then [(33, false), (45, false), (39, false), (42, false), (44, false), (179, true), (207, true)] else
  bif i == 2209 then [(33, true), (189, false), (44, false), (26, false), (199, true)] else
  []

noncomputable def databaseLRLRLRRRR (i : Nat) : Clause :=
  bif i.blt 2203 then databaseLRLRLRRRRL i else databaseLRLRLRRRRR i

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i.blt 2197 then databaseLRLRLRRRL i else databaseLRLRLRRRR i

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 2184 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 2159 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 2109 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLLLL (i : Nat) : Clause :=
  bif i == 2210 then [(38, true), (39, false), (42, false), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2211 then [(39, false), (42, false), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2212 then [(38, false), (231, false), (42, false), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2213 then [(45, true), (42, false), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2214 then [(38, true), (42, false), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2215 then [(42, false), (189, false), (278, true), (44, false), (179, true)] else
  []

noncomputable def databaseLRLRRLLLLR (i : Nat) : Clause :=
  bif i == 2216 then [(38, false), (39, true), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2217 then [(39, true), (189, false), (44, false), (179, true), (278, true)] else
  bif i == 2218 then [(38, true), (39, false), (42, true), (33, false), (179, true), (278, true)] else
  bif i == 2219 then [(189, false), (44, false), (179, true), (278, true)] else
  bif i == 2220 then [(38, false), (39, false), (42, true), (44, false), (179, true), (278, true)] else
  bif i == 2221 then [(39, false), (42, true), (44, false), (179, true), (278, true)] else
  []

noncomputable def databaseLRLRRLLLL (i : Nat) : Clause :=
  bif i.blt 2216 then databaseLRLRRLLLLL i else databaseLRLRRLLLLR i

noncomputable def databaseLRLRRLLLRL (i : Nat) : Clause :=
  bif i == 2222 then [(38, true), (42, true), (44, false), (179, true), (278, true)] else
  bif i == 2223 then [(42, true), (44, false), (179, true), (278, true)] else
  bif i == 2224 then [(38, false), (39, true), (42, false), (36, false), (44, false), (278, true)] else
  bif i == 2225 then [(220, false), (261, true), (47, true), (42, false), (44, false)] else
  bif i == 2226 then [(39, true), (42, false), (189, true), (44, false), (174, true), (278, true)] else
  bif i == 2227 then [(217, true), (261, true), (32, false), (47, true), (39, false), (35, false), (36, false), (44, false), (179, true), (207, true)] else
  []

noncomputable def databaseLRLRRLLLRR (i : Nat) : Clause :=
  bif i == 2228 then [(231, true), (219, false), (32, false), (39, false), (42, false), (35, false), (36, false), (44, false), (179, true)] else
  bif i == 2229 then [(38, true), (44, false), (179, true), (278, true)] else
  bif i == 2230 then [(44, false), (179, true), (278, true)] else
  bif i == 2231 then [(33, false), (35, false), (36, false), (38, false), (39, false), (42, false), (179, true), (207, true)] else
  bif i == 2232 then [(35, false), (36, false), (38, false), (39, false), (42, false), (179, true), (207, true)] else
  bif i == 2233 then [(33, true), (189, false), (38, false), (185, true), (42, false), (26, false), (278, true)] else
  bif i == 2234 then [(251, false), (232, false), (42, false), (44, true), (278, true)] else
  []

noncomputable def databaseLRLRRLLLR (i : Nat) : Clause :=
  bif i.blt 2228 then databaseLRLRRLLLRL i else databaseLRLRRLLLRR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i.blt 2222 then databaseLRLRRLLLL i else databaseLRLRRLLLR i

noncomputable def databaseLRLRRLLRLL (i : Nat) : Clause :=
  bif i == 2235 then [(36, false), (38, false), (39, false), (42, false), (179, true), (278, true)] else
  bif i == 2236 then [(38, false), (39, false), (42, false), (179, true), (278, true)] else
  bif i == 2237 then [(39, false), (42, false), (179, true), (278, true)] else
  bif i == 2238 then [(38, true), (46, false), (42, false), (179, true), (278, true)] else
  bif i == 2239 then [(232, true), (184, false), (38, false), (46, false), (39, true), (226, false), (26, false), (31, false), (176, true), (199, true)] else
  bif i == 2240 then [(46, false), (42, false), (179, true), (278, true)] else
  []

noncomputable def databaseLRLRRLLRLR (i : Nat) : Clause :=
  bif i == 2241 then [(35, false), (38, false), (217, true), (227, true), (179, true), (199, true)] else
  bif i == 2242 then [(184, false), (189, false), (46, true), (42, false), (26, false), (278, true)] else
  bif i == 2243 then [(38, false), (42, false), (179, true), (278, true)] else
  bif i == 2244 then [(42, false), (179, true), (278, true)] else
  bif i == 2245 then [(38, true), (251, false), (179, true), (278, true)] else
  bif i == 2246 then [(261, true), (38, false), (46, true), (222, false), (44, true)] else
  []

noncomputable def databaseLRLRRLLRL (i : Nat) : Clause :=
  bif i.blt 2241 then databaseLRLRRLLRLL i else databaseLRLRRLLRLR i

noncomputable def databaseLRLRRLLRRL (i : Nat) : Clause :=
  bif i == 2247 then [(217, true), (252, true), (27, false), (36, false), (198, true), (38, false), (233, true), (46, true), (42, true), (44, true), (207, true)] else
  bif i == 2248 then [(46, true), (179, true), (278, true)] else
  bif i == 2249 then [(206, true), (46, false), (42, true), (44, true), (31, false), (234, true)] else
  bif i == 2250 then [(225, false), (39, false), (179, true), (278, true)] else
  bif i == 2251 then [(217, true), (39, false), (179, true), (278, true)] else
  bif i == 2252 then [(190, false), (40, false), (43, false), (31, false), (199, true)] else
  []

noncomputable def databaseLRLRRLLRRR (i : Nat) : Clause :=
  bif i == 2253 then [(39, false), (38, false), (179, true), (278, true)] else
  bif i == 2254 then [(38, false), (179, true), (278, true)] else
  bif i == 2255 then [(36, true), (32, false), (191, false), (31, false), (199, true)] else
  bif i == 2256 then [(179, true), (278, true)] else
  bif i == 2257 then [(42, true), (40, true), (31, false), (36, false), (278, true)] else
  bif i == 2258 then [(34, false), (31, false), (36, false), (278, true)] else
  bif i == 2259 then [(31, false), (36, false), (278, true)] else
  []

noncomputable def databaseLRLRRLLRR (i : Nat) : Clause :=
  bif i.blt 2253 then databaseLRLRRLLRRL i else databaseLRLRRLLRRR i

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2247 then databaseLRLRRLLRL i else databaseLRLRRLLRR i

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 2235 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRLLL (i : Nat) : Clause :=
  bif i == 2260 then [(193, true), (36, false), (278, true)] else
  bif i == 2261 then [(36, false), (278, true)] else
  bif i == 2262 then [(39, true), (217, false), (278, true)] else
  bif i == 2263 then [(217, false), (278, true)] else
  bif i == 2264 then [(260, false), (278, true)] else
  bif i == 2265 then [(278, true)] else
  []

noncomputable def databaseLRLRRLRLLR (i : Nat) : Clause :=
  bif i == 2266 then [(160, false)] else
  bif i == 2267 then [(145, false)] else
  bif i == 2268 then [(137, false)] else
  bif i == 2269 then [(34, false), (180, true), (29, true), (35, false), (198, true)] else
  bif i == 2270 then [(261, true), (232, false), (28, false), (219, false), (44, true), (198, true), (38, false)] else
  bif i == 2271 then [(129, false), (113, false), (19, true), (30, false), (26, false), (159, true), (33, false), (40, false)] else
  []

noncomputable def databaseLRLRRLRLL (i : Nat) : Clause :=
  bif i.blt 2266 then databaseLRLRRLRLLL i else databaseLRLRRLRLLR i

noncomputable def databaseLRLRRLRLRL (i : Nat) : Clause :=
  bif i == 2272 then [(18, true), (23, true), (251, true), (30, false), (26, false), (24, true), (27, false), (35, false), (198, true), (40, false), (38, false)] else
  bif i == 2273 then [(113, false), (23, true), (251, true), (30, false), (26, false), (168, true), (36, false), (35, false), (198, true), (40, false), (38, false)] else
  bif i == 2274 then [(121, false), (78, false), (110, true), (69, false), (23, true), (46, false), (26, false), (159, true), (125, false), (27, false), (36, false), (198, true)] else
  bif i == 2275 then [(23, true), (48, false), (251, true), (30, false), (26, false), (168, true), (36, false), (35, false), (198, true), (40, false), (38, false)] else
  bif i == 2276 then [(20, false), (129, true), (18, true), (14, true), (120, false), (30, false), (159, true), (24, true), (27, false), (35, false), (198, true), (40, false)] else
  bif i == 2277 then [(110, true), (84, true), (18, true), (23, false), (251, true), (30, false), (26, false), (27, false), (36, false), (37, false)] else
  []

noncomputable def databaseLRLRRLRLRR (i : Nat) : Clause :=
  bif i == 2278 then [(23, false), (251, true), (30, false), (26, false), (168, true), (36, false), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2279 then [(107, false), (49, false), (113, true), (18, false), (120, false), (30, false), (26, false), (159, true), (125, false), (27, false), (32, false), (41, false), (38, false)] else
  bif i == 2280 then [(251, true), (30, false), (26, false), (168, true), (36, false), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2281 then [(135, true), (19, true), (124, false), (120, false), (30, false), (24, true), (35, false), (40, false)] else
  bif i == 2282 then [(91, true), (13, false), (21, false), (114, true), (129, false), (26, false), (144, true)] else
  bif i == 2283 then [(113, true), (21, false), (124, false), (120, false), (17, false), (30, false), (26, false), (159, true), (24, true), (28, false), (35, false), (217, true)] else
  bif i == 2284 then [(17, false), (18, false), (23, true), (30, false), (26, false), (159, true), (24, true), (27, false), (28, false), (35, false), (198, true), (217, true)] else
  []

noncomputable def databaseLRLRRLRLR (i : Nat) : Clause :=
  bif i.blt 2278 then databaseLRLRRLRLRL i else databaseLRLRRLRLRR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2272 then databaseLRLRRLRLL i else databaseLRLRRLRLR i

noncomputable def databaseLRLRRLRRLL (i : Nat) : Clause :=
  bif i == 2285 then [(91, true), (107, false), (128, false), (30, false), (26, false), (159, true), (28, false), (198, true), (40, false)] else
  bif i == 2286 then [(19, true), (121, true), (113, false), (123, false), (30, false), (26, false), (159, true), (24, true), (35, false), (33, false), (40, false)] else
  bif i == 2287 then [(20, false), (113, false), (123, false), (30, false), (26, false), (159, true), (24, true), (35, false), (33, false), (40, false)] else
  bif i == 2288 then [(113, false), (143, true), (123, false), (30, false), (26, false), (159, true), (24, true), (28, false), (35, false), (198, true), (217, true)] else
  bif i == 2289 then [(18, false), (23, true), (30, false), (26, false), (24, true), (27, false), (28, false), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2290 then [(23, true), (30, false), (26, false), (24, true), (27, false), (28, false), (35, false), (198, true), (217, true), (38, false)] else
  []

noncomputable def databaseLRLRRLRRLR (i : Nat) : Clause :=
  bif i == 2291 then [(123, false), (113, false), (107, false), (30, false), (26, false), (159, true), (24, true), (28, false), (35, false), (198, true), (217, true)] else
  bif i == 2292 then [(31, true), (26, false), (168, true), (180, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2293 then [(123, true), (21, true), (31, false), (127, false), (27, false), (28, false), (35, false), (198, true), (41, false), (38, false)] else
  bif i == 2294 then [(134, false), (109, false), (14, true), (20, false), (113, false), (159, true)] else
  bif i == 2295 then [(19, false), (25, false), (124, true), (31, false), (168, true), (35, false)] else
  bif i == 2296 then [(113, false), (123, false), (21, true), (31, false), (26, false), (24, true), (168, true), (35, false), (198, true), (38, false)] else
  []

noncomputable def databaseLRLRRLRRL (i : Nat) : Clause :=
  bif i.blt 2291 then databaseLRLRRLRRLL i else databaseLRLRRLRRLR i

noncomputable def databaseLRLRRLRRRL (i : Nat) : Clause :=
  bif i == 2297 then [(129, false), (103, true), (13, false), (21, true), (26, false), (159, true), (28, false), (198, true), (38, false)] else
  bif i == 2298 then [(26, false), (168, true), (180, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2299 then [(14, false), (129, true), (31, false), (30, false), (24, true), (168, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2300 then [(113, true), (104, false), (124, true), (168, true), (198, true), (38, false)] else
  bif i == 2301 then [(123, false), (134, true), (129, true), (31, false), (30, false), (24, true), (168, true), (35, false), (40, false)] else
  bif i == 2302 then [(143, true), (14, true), (129, true), (31, false), (30, false), (24, true), (168, true), (35, false), (198, true), (40, false), (38, false)] else
  []

noncomputable def databaseLRLRRLRRRR (i : Nat) : Clause :=
  bif i == 2303 then [(129, true), (31, false), (30, false), (24, true), (168, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2304 then [(118, false), (113, false), (129, false), (159, true), (28, false), (37, false)] else
  bif i == 2305 then [(113, false), (129, false), (31, false), (30, false), (159, true), (28, false), (37, false), (217, true)] else
  bif i == 2306 then [(134, true), (126, false), (23, true), (18, false), (129, false)] else
  bif i == 2307 then [(20, false), (23, true), (113, true), (129, false), (31, false), (30, false), (159, true), (24, true), (35, false), (217, true)] else
  bif i == 2308 then [(168, true), (180, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2309 then [(279, true), (28, false), (45, true), (227, false), (31, false), (179, false), (206, false), (35, false), (39, true), (198, true), (41, false), (38, false)] else
  []

noncomputable def databaseLRLRRLRRR (i : Nat) : Clause :=
  bif i.blt 2303 then databaseLRLRRLRRRL i else databaseLRLRRLRRRR i

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i.blt 2297 then databaseLRLRRLRRL i else databaseLRLRRLRRR i

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 2285 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 2260 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLLLL (i : Nat) : Clause :=
  bif i == 2310 then [(129, false), (159, true), (28, false), (21, true), (30, false), (26, false), (198, true), (40, false)] else
  bif i == 2311 then [(20, false), (129, true), (159, true), (24, true), (28, false), (118, false), (30, false), (26, false), (35, false), (33, false), (40, false), (38, false)] else
  bif i == 2312 then [(113, false), (119, false), (159, true), (24, true), (28, false), (225, false), (251, false), (31, false), (206, false), (35, false), (219, false), (198, true), (41, false), (38, false)] else
  bif i == 2313 then [(28, false), (180, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2314 then [(22, false), (113, true), (27, false), (30, false), (26, false), (198, true)] else
  bif i == 2315 then [(113, true), (124, true), (119, false), (159, true), (27, false), (30, false), (31, false), (26, false), (35, false), (198, true)] else
  []

noncomputable def databaseLRLRRRLLLR (i : Nat) : Clause :=
  bif i == 2316 then [(23, false), (113, false), (119, false), (127, false), (159, true), (27, false), (31, false), (26, false), (35, false), (198, true), (41, false)] else
  bif i == 2317 then [(119, false), (125, false), (159, true), (27, false), (30, false), (31, false), (26, false), (35, false), (198, true), (41, false)] else
  bif i == 2318 then [(180, true), (35, false), (198, true), (217, true), (38, false)] else
  bif i == 2319 then [(127, true), (26, false), (23, false)] else
  bif i == 2320 then [(46, true), (252, true), (262, true), (225, false), (219, false), (198, true)] else
  bif i == 2321 then [(133, false), (109, false), (18, false), (158, true), (102, false), (23, false), (113, false)] else
  []

noncomputable def databaseLRLRRRLLL (i : Nat) : Clause :=
  bif i.blt 2316 then databaseLRLRRRLLLL i else databaseLRLRRRLLLR i

noncomputable def databaseLRLRRRLLRL (i : Nat) : Clause :=
  bif i == 2322 then [(143, false), (92, false)] else
  bif i == 2323 then [(144, false), (91, false)] else
  bif i == 2324 then [(94, false), (141, false)] else
  bif i == 2325 then [(136, false), (113, false)] else
  bif i == 2326 then [(116, false), (133, false)] else
  bif i == 2327 then [(93, false), (142, false)] else
  []

noncomputable def databaseLRLRRRLLRR (i : Nat) : Clause :=
  bif i == 2328 then [(115, false), (134, false)] else
  bif i == 2329 then [(114, false), (135, false)] else
  bif i == 2330 then [(122, false), (130, false)] else
  bif i == 2331 then [(83, true), (130, false), (29, false), (19, true), (47, false), (40, false), (38, false)] else
  bif i == 2332 then [(91, true), (119, false), (126, false), (23, true), (26, false), (44, false), (33, false)] else
  bif i == 2333 then [(20, false), (123, false), (120, false), (158, true), (30, false), (113, false), (35, false), (40, false)] else
  bif i == 2334 then [(133, true), (22, false), (19, true), (127, false), (30, false), (23, false), (35, false), (40, false)] else
  []

noncomputable def databaseLRLRRRLLR (i : Nat) : Clause :=
  bif i.blt 2328 then databaseLRLRRRLLRL i else databaseLRLRRRLLRR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i.blt 2322 then databaseLRLRRRLLL i else databaseLRLRRRLLR i

noncomputable def databaseLRLRRRLRLL (i : Nat) : Clause :=
  bif i == 2335 then [(157, true), (76, false), (91, false), (134, true), (102, false), (140, false)] else
  bif i == 2336 then [(133, true), (125, false), (19, true), (127, false), (30, false), (23, false), (35, false), (40, false)] else
  bif i == 2337 then [(113, true), (14, true), (19, false)] else
  bif i == 2338 then [(115, true), (16, true), (103, false), (91, true), (109, false), (23, false)] else
  bif i == 2339 then [(92, true), (6, true), (17, false), (18, false), (13, false), (23, false)] else
  bif i == 2340 then [(72, true), (8, true), (4, false), (3, false), (5, false)] else
  []

noncomputable def databaseLRLRRRLRLR (i : Nat) : Clause :=
  bif i == 2341 then [(26, false), (185, true), (12, false), (2, false), (19, false), (10, false), (5, false), (18, false)] else
  bif i == 2342 then [(31, true), (34, false), (260, true), (176, true), (132, true), (10, false)] else
  bif i == 2343 then [(31, true), (260, true), (176, true), (28, true), (33, false), (26, true), (210, true), (32, true), (21, false), (132, true), (10, false)] else
  bif i == 2344 then [(208, true), (175, false), (179, false), (32, true), (27, true), (18, false), (13, false), (23, false)] else
  bif i == 2345 then [(28, true), (173, false), (180, true), (169, true), (25, false), (21, false), (23, false)] else
  bif i == 2346 then [(29, true), (176, true), (33, true), (171, false), (28, false), (39, false), (260, true), (32, true), (210, true)] else
  []

noncomputable def databaseLRLRRRLRL (i : Nat) : Clause :=
  bif i.blt 2341 then databaseLRLRRRLRLL i else databaseLRLRRRLRLR i

noncomputable def databaseLRLRRRLRRL (i : Nat) : Clause :=
  bif i == 2347 then [(194, true), (37, true), (33, true), (39, false), (199, false), (252, true), (179, false), (32, true), (279, true)] else
  bif i == 2348 then [(40, false), (42, true), (35, false), (220, false), (30, false), (262, true)] else
  bif i == 2349 then [(40, false), (35, false), (261, true), (220, false), (30, false)] else
  bif i == 2350 then [(45, true), (184, false), (40, true), (200, true), (261, true), (220, false), (31, false), (39, true)] else
  bif i == 2351 then [(226, false), (34, true), (40, true), (169, true), (195, true), (200, true), (35, false), (261, true), (220, false), (37, true), (191, false), (31, false), (39, true), (279, true)] else
  bif i == 2352 then [(226, true), (41, false)] else
  []

noncomputable def databaseLRLRRRLRRR (i : Nat) : Clause :=
  bif i == 2353 then [(35, false), (199, false), (220, false), (37, true), (191, false), (173, true), (39, true), (279, true)] else
  bif i == 2354 then [(38, true), (39, true), (47, false), (208, true), (226, false), (42, false), (261, true), (40, true), (35, true)] else
  bif i == 2355 then [(39, true), (47, false), (46, false), (208, true), (226, false), (42, false), (261, true), (40, true), (35, true)] else
  bif i == 2356 then [(13, false), (18, true), (134, false), (36, false), (26, false), (207, false), (39, false), (232, false)] else
  bif i == 2357 then [(33, false), (38, false), (129, true), (190, true), (179, true), (36, false), (39, false), (227, true), (42, false)] else
  bif i == 2358 then [(185, false), (200, true), (47, false), (42, false), (189, false)] else
  bif i == 2359 then [(34, true), (129, true), (190, true), (179, true), (36, false), (200, true), (39, false), (47, false), (227, true), (42, false), (189, false)] else
  []

noncomputable def databaseLRLRRRLRR (i : Nat) : Clause :=
  bif i.blt 2353 then databaseLRLRRRLRRL i else databaseLRLRRRLRRR i

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i.blt 2347 then databaseLRLRRRLRL i else databaseLRLRRRLRR i

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 2335 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRLLL (i : Nat) : Clause :=
  bif i == 2360 then [(34, false), (179, true), (36, false), (200, true), (39, false), (251, true), (261, true), (189, false), (220, false)] else
  bif i == 2361 then [(83, true), (91, false), (104, false), (107, false), (129, false), (29, false), (38, false), (26, false), (207, false), (36, false), (47, false), (232, false)] else
  bif i == 2362 then [(64, false), (92, true), (104, false), (107, false), (129, false), (29, false), (26, false), (232, false), (36, false), (207, false), (38, false), (47, false)] else
  bif i == 2363 then [(18, true), (49, false), (134, false), (129, false), (27, false), (29, false), (26, false), (232, false), (36, false), (39, false), (207, false), (38, false), (47, false)] else
  bif i == 2364 then [(64, true), (49, false), (134, false), (27, false), (28, false), (26, false), (39, false), (38, false)] else
  bif i == 2365 then [(13, false), (220, false), (6, true), (45, true), (27, false), (84, true), (142, false), (17, false), (207, false), (184, false), (38, false), (26, false), (39, false), (189, false), (200, true), (47, false)] else
  []

noncomputable def databaseLRLRRRRLLR (i : Nat) : Clause :=
  bif i == 2366 then [(83, true), (6, true)] else
  bif i == 2367 then [(6, true), (27, false), (33, false), (134, false), (142, false), (17, false), (18, false), (64, false), (207, false), (184, false), (219, false), (38, false), (179, true), (39, false), (189, false), (200, true), (47, false)] else
  bif i == 2368 then [(28, true), (33, false), (184, false), (179, true), (39, false), (200, true)] else
  bif i == 2369 then [(107, true), (64, false), (184, false), (38, false), (129, false), (179, true), (39, false), (189, false), (200, true), (47, false), (42, false)] else
  bif i == 2370 then [(261, true), (40, true), (38, false), (42, true), (36, false), (31, false)] else
  bif i == 2371 then [(41, false), (220, false), (263, true), (37, false), (38, false), (47, false), (222, false), (36, false), (29, false), (33, false), (179, true)] else
  []

noncomputable def databaseLRLRRRRLL (i : Nat) : Clause :=
  bif i.blt 2366 then databaseLRLRRRRLLL i else databaseLRLRRRRLLR i

noncomputable def databaseLRLRRRRLRL (i : Nat) : Clause :=
  bif i == 2372 then [(263, false), (207, false)] else
  bif i == 2373 then [(225, false), (129, true), (28, false), (37, false), (220, false), (42, true), (263, true), (38, false), (36, false), (29, false), (33, false), (31, false)] else
  bif i == 2374 then [(10, true), (85, true), (8, true), (12, true), (76, false), (13, false), (15, false)] else
  bif i == 2375 then [(119, false), (4, false), (123, false), (134, true), (9, false), (14, false)] else
  bif i == 2376 then [(70, false), (12, true), (16, false), (93, true), (21, false)] else
  bif i == 2377 then [(133, true), (4, false), (9, false), (123, false), (118, false), (14, false)] else
  []

noncomputable def databaseLRLRRRRLRR (i : Nat) : Clause :=
  bif i == 2378 then [(217, false), (194, false), (37, true), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2379 then [(217, true), (30, false), (35, false), (36, false), (38, false), (261, true), (179, true)] else
  bif i == 2380 then [(41, false), (217, false), (35, false), (36, false), (38, false), (261, true), (179, true)] else
  bif i == 2381 then [(224, true), (232, true), (41, true), (219, false), (30, false), (35, false), (36, false), (38, false), (261, true), (31, false)] else
  bif i == 2382 then [(46, true), (41, true), (217, false), (30, false), (35, false), (36, false), (38, false), (261, true), (31, false)] else
  bif i == 2383 then [(232, true), (35, false), (36, false), (38, false), (32, true), (279, true), (179, true), (33, true)] else
  bif i == 2384 then [(194, true), (37, true), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  []

noncomputable def databaseLRLRRRRLR (i : Nat) : Clause :=
  bif i.blt 2378 then databaseLRLRRRRLRL i else databaseLRLRRRRLRR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i.blt 2372 then databaseLRLRRRRLL i else databaseLRLRRRRLR i

noncomputable def databaseLRLRRRRRLL (i : Nat) : Clause :=
  bif i == 2385 then [(189, true), (260, true), (40, false), (41, false), (194, false), (279, true), (179, true)] else
  bif i == 2386 then [(251, false), (189, false), (217, true), (194, false), (32, true), (279, true), (31, false), (33, true), (28, false)] else
  bif i == 2387 then [(37, true), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2388 then [(19, true), (14, false), (136, true), (126, false), (23, true), (21, true), (49, false), (39, false), (40, false), (179, true), (28, false)] else
  bif i == 2389 then [(19, false), (92, true), (58, false), (9, true), (27, false), (35, false), (46, false), (37, false), (28, false)] else
  bif i == 2390 then [(13, true), (58, false), (9, true), (109, false), (126, false), (23, true), (27, false), (21, true), (35, false), (49, false), (39, false), (46, false), (40, false), (37, false), (179, true), (28, false)] else
  []

noncomputable def databaseLRLRRRRRLR (i : Nat) : Clause :=
  bif i == 2391 then [(58, false), (9, true), (109, false), (126, false), (23, true), (27, false), (29, false), (21, true), (35, false), (49, false), (45, false), (39, false), (46, false), (40, false), (37, false), (179, true), (28, false)] else
  bif i == 2392 then [(19, false), (110, false), (134, false), (46, false), (37, false), (28, false)] else
  bif i == 2393 then [(110, false), (126, false), (23, true), (21, true), (49, false), (39, false), (46, false), (40, false), (37, false), (179, true), (28, false)] else
  bif i == 2394 then [(126, false), (23, true), (27, false), (29, false), (21, true), (35, false), (49, false), (44, false), (45, false), (39, false), (46, false), (40, false), (37, false), (179, true), (28, false)] else
  bif i == 2395 then [(107, true), (73, true), (29, false), (35, false), (44, false), (39, false), (40, false), (26, false), (28, false)] else
  bif i == 2396 then [(18, false), (8, true), (79, false), (25, true), (125, false), (23, true), (29, false), (21, true), (40, false), (26, false)] else
  bif i == 2397 then [(134, true), (24, false), (125, false), (23, true), (21, true), (26, false), (28, false)] else
  []

noncomputable def databaseLRLRRRRRL (i : Nat) : Clause :=
  bif i.blt 2391 then databaseLRLRRRRRLL i else databaseLRLRRRRRLR i

noncomputable def databaseLRLRRRRRRL (i : Nat) : Clause :=
  bif i == 2398 then [(19, false), (134, false), (24, false), (86, true), (27, false), (29, false), (35, false), (49, false), (44, false), (39, false), (46, false), (40, false), (37, false), (26, false), (28, false)] else
  bif i == 2399 then [(113, true), (121, false), (125, false), (23, true), (29, false), (49, false), (39, false), (40, false), (179, true)] else
  bif i == 2400 then [(13, false), (113, false), (121, false), (125, false), (23, true), (49, false), (39, false), (40, false), (179, true)] else
  bif i == 2401 then [(135, false), (104, false), (113, false), (29, false), (39, false), (40, false), (28, false)] else
  bif i == 2402 then [(259, true), (251, true), (260, true), (188, false), (217, true), (37, false), (210, true), (179, true), (28, false)] else
  bif i == 2403 then [(251, true), (189, false), (188, false), (217, true), (37, false), (279, true), (179, true), (28, false)] else
  []

noncomputable def databaseLRLRRRRRRR (i : Nat) : Clause :=
  bif i == 2404 then [(189, false), (217, true), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2405 then [(217, true), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2406 then [(188, false), (41, false), (39, false), (219, false), (279, true), (179, true)] else
  bif i == 2407 then [(129, true), (30, false), (23, true), (25, true), (26, false), (28, false)] else
  bif i == 2408 then [(135, false), (22, false), (104, false), (27, false), (18, true)] else
  bif i == 2409 then [(19, false), (134, false), (18, true), (46, false), (39, false), (37, false), (28, false)] else
  bif i == 2410 then [(251, true), (191, false), (34, false), (41, false), (39, false), (219, false), (37, false), (187, false), (199, false), (279, true), (179, true), (28, false)] else
  []

noncomputable def databaseLRLRRRRRR (i : Nat) : Clause :=
  bif i.blt 2404 then databaseLRLRRRRRRL i else databaseLRLRRRRRRR i

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i.blt 2398 then databaseLRLRRRRRL i else databaseLRLRRRRRR i

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  bif i.blt 2385 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  bif i.blt 2360 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  bif i.blt 2310 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  bif i.blt 2210 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i.blt 2009 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLLLL (i : Nat) : Clause :=
  bif i == 2411 then [(191, false), (34, false), (41, false), (39, false), (217, false), (37, false), (187, false), (199, false), (279, true), (179, true), (28, false)] else
  bif i == 2412 then [(46, true), (38, false), (40, true), (41, false), (219, false), (37, false), (261, true)] else
  bif i == 2413 then [(41, false), (39, false), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2414 then [(34, false), (41, true), (39, false), (37, false), (261, true), (279, true), (179, true), (184, false), (28, false)] else
  bif i == 2415 then [(39, false), (32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2416 then [(193, true), (220, false), (218, true), (217, false), (261, true), (279, true), (179, true)] else
  []

noncomputable def databaseLRRLLLLLLR (i : Nat) : Clause :=
  bif i == 2417 then [(32, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2418 then [(39, true), (40, true), (38, false), (261, true), (226, false), (279, true), (31, false), (33, true)] else
  bif i == 2419 then [(227, true), (47, false), (39, false), (44, true), (41, false)] else
  bif i == 2420 then [(42, false), (251, true), (189, false), (200, true), (38, false), (33, true)] else
  bif i == 2421 then [(251, true), (189, false), (200, true), (39, false), (228, true), (44, true), (38, false), (41, false), (33, true)] else
  bif i == 2422 then [(36, true), (208, true), (39, false), (219, false), (44, true), (38, false), (261, true), (41, false), (32, false), (31, false), (33, true)] else
  []

noncomputable def databaseLRRLLLLLL (i : Nat) : Clause :=
  bif i.blt 2417 then databaseLRRLLLLLLL i else databaseLRRLLLLLLR i

noncomputable def databaseLRRLLLLLRL (i : Nat) : Clause :=
  bif i == 2423 then [(40, true), (38, false), (261, true), (41, false), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2424 then [(36, false), (47, false), (251, false), (38, false), (261, true), (41, false), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2425 then [(42, false), (36, true), (47, false), (200, true), (38, false), (32, false), (179, true), (33, true)] else
  bif i == 2426 then [(47, false), (251, false), (38, false), (261, true), (41, false), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2427 then [(251, false), (38, false), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2428 then [(200, true), (187, false), (251, true), (40, false), (38, false), (261, true), (41, false), (32, false), (179, true), (33, true)] else
  []

noncomputable def databaseLRRLLLLLRR (i : Nat) : Clause :=
  bif i == 2429 then [(42, true), (260, true), (251, true), (224, false), (41, false)] else
  bif i == 2430 then [(38, false), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2431 then [(39, true), (260, true), (195, false), (46, false), (279, true), (33, true), (28, false)] else
  bif i == 2432 then [(19, true), (25, true), (125, false), (23, true), (29, false), (21, true), (40, false), (49, false), (39, false), (179, true), (28, false)] else
  bif i == 2433 then [(129, true), (20, false), (25, true), (125, false), (23, true), (26, false), (28, false)] else
  bif i == 2434 then [(135, false), (109, false), (113, false), (19, false), (29, false), (40, false), (39, false), (28, false)] else
  bif i == 2435 then [(13, false), (92, true), (134, false), (29, false), (40, false), (39, false), (26, false), (28, false)] else
  []

noncomputable def databaseLRRLLLLLR (i : Nat) : Clause :=
  bif i.blt 2429 then databaseLRRLLLLLRL i else databaseLRRLLLLLRR i

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  bif i.blt 2423 then databaseLRRLLLLLL i else databaseLRRLLLLLR i

noncomputable def databaseLRRLLLLRLL (i : Nat) : Clause :=
  bif i == 2436 then [(114, true), (13, true), (92, true), (20, false), (130, true), (107, false), (25, true), (23, true), (42, false), (32, false), (28, false)] else
  bif i == 2437 then [(20, false), (130, true), (107, false), (113, false), (78, false), (25, true), (125, false), (120, false), (23, true), (29, false), (40, false), (39, false), (42, false), (32, false), (26, false), (28, false)] else
  bif i == 2438 then [(113, false), (74, false), (19, false), (23, true), (27, false), (29, false), (21, true), (40, false), (44, false), (35, false), (39, false), (42, false), (32, false), (26, false), (28, false)] else
  bif i == 2439 then [(187, false), (39, false), (192, false), (42, false), (36, true), (46, false), (32, false), (279, true), (179, true), (28, false)] else
  bif i == 2440 then [(42, false), (36, true), (251, true), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2441 then [(219, false), (29, false), (39, false), (42, true), (36, true), (251, true), (38, true), (233, true), (41, false), (279, true), (186, false)] else
  []

noncomputable def databaseLRRLLLLRLR (i : Nat) : Clause :=
  bif i == 2442 then [(21, true), (49, false), (23, true), (44, false), (45, false), (35, false), (37, false), (40, false), (27, false), (29, false), (39, false), (46, false), (179, true), (28, false)] else
  bif i == 2443 then [(120, false), (70, true), (134, true), (143, true), (104, false), (23, true), (37, false), (40, false), (25, true), (125, false), (27, false), (29, false), (32, false)] else
  bif i == 2444 then [(19, false), (76, false), (13, true), (21, false), (49, false), (23, true), (44, false), (35, false), (37, false), (40, false), (27, false), (29, false), (39, false), (46, false), (32, false), (26, false), (28, false)] else
  bif i == 2445 then [(134, true), (19, true), (23, true), (25, true), (125, false), (26, false), (28, false)] else
  bif i == 2446 then [(29, false), (39, false), (251, true), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2447 then [(39, false), (251, true), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  []

noncomputable def databaseLRRLLLLRL (i : Nat) : Clause :=
  bif i.blt 2442 then databaseLRRLLLLRLL i else databaseLRRLLLLRLR i

noncomputable def databaseLRRLLLLRRL (i : Nat) : Clause :=
  bif i == 2448 then [(251, true), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2449 then [(189, false), (200, true), (40, false), (38, true), (31, false), (33, true), (28, false)] else
  bif i == 2450 then [(39, true), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2451 then [(36, false), (40, false), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2452 then [(34, false), (237, false), (44, false), (252, true), (40, false), (39, false), (32, false), (179, true), (28, false)] else
  bif i == 2453 then [(217, true), (21, true), (49, false), (46, false), (37, false), (35, false), (190, true), (44, false), (45, false), (227, true), (40, false), (39, false), (179, true), (28, false)] else
  []

noncomputable def databaseLRRLLLLRRR (i : Nat) : Clause :=
  bif i == 2454 then [(40, false), (261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2455 then [(36, true), (200, true), (252, true), (227, true), (39, false), (38, true), (41, false), (32, false), (179, true), (184, false), (28, false)] else
  bif i == 2456 then [(45, false), (44, false), (46, true), (200, true), (223, true), (252, true), (39, false), (38, true), (41, false), (32, false), (179, true), (33, true), (28, false)] else
  bif i == 2457 then [(261, true), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2458 then [(44, false), (224, false), (46, true), (39, false), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2459 then [(38, true), (252, true), (224, false), (46, true), (39, false), (194, true), (207, true), (32, false), (262, true)] else
  bif i == 2460 then [(252, true), (44, true), (224, false), (46, true), (34, false), (39, false), (207, true), (41, false), (32, false), (262, true), (179, true), (184, false)] else
  []

noncomputable def databaseLRRLLLLRR (i : Nat) : Clause :=
  bif i.blt 2454 then databaseLRRLLLLRRL i else databaseLRRLLLLRRR i

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i.blt 2448 then databaseLRRLLLLRL i else databaseLRRLLLLRR i

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 2436 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRLLL (i : Nat) : Clause :=
  bif i == 2461 then [(38, false), (252, false), (44, true), (34, false), (194, true), (32, false), (279, true), (179, true), (198, false)] else
  bif i == 2462 then [(224, false), (46, true), (39, false), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2463 then [(42, false), (238, true), (38, true), (45, false), (39, false), (199, true)] else
  bif i == 2464 then [(144, true), (47, false), (135, false), (121, false), (126, false), (37, false), (34, false), (39, false), (41, false), (32, false), (179, true), (28, false)] else
  bif i == 2465 then [(46, true), (39, false), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2466 then [(39, false), (41, false), (279, true), (179, true), (33, true), (28, false)] else
  []

noncomputable def databaseLRRLLLRLLR (i : Nat) : Clause :=
  bif i == 2467 then [(36, true), (199, true), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2468 then [(187, false), (38, false), (199, true), (279, true), (33, true)] else
  bif i == 2469 then [(38, false), (46, true), (39, true), (199, true), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2470 then [(41, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2471 then [(221, false), (46, true), (36, false), (199, true), (38, true), (32, false), (262, true)] else
  bif i == 2472 then [(46, true), (27, false), (218, false), (35, false), (36, false), (199, true), (38, true), (41, true), (32, false), (262, true), (31, false), (28, false)] else
  []

noncomputable def databaseLRRLLLRLL (i : Nat) : Clause :=
  bif i.blt 2467 then databaseLRRLLLRLLL i else databaseLRRLLLRLLR i

noncomputable def databaseLRRLLLRLRL (i : Nat) : Clause :=
  bif i == 2473 then [(47, true), (252, true), (222, false), (39, false), (220, false), (29, false), (34, false), (262, true)] else
  bif i == 2474 then [(39, false), (46, false), (27, false), (220, false), (29, false), (34, false), (35, false), (36, false), (199, true), (38, true), (41, true), (32, false), (262, true), (31, false), (28, false)] else
  bif i == 2475 then [(42, true), (221, false), (262, true)] else
  bif i == 2476 then [(199, true), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2477 then [(39, true), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2478 then [(44, true), (187, false), (40, false), (47, false), (39, false), (228, true), (38, true), (219, false), (32, false), (279, true), (31, false), (33, true), (28, false)] else
  []

noncomputable def databaseLRRLLLRLRR (i : Nat) : Clause :=
  bif i == 2479 then [(251, true), (40, false), (47, false), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2480 then [(260, true), (251, false), (39, false), (219, false)] else
  bif i == 2481 then [(40, false), (47, false), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2482 then [(47, false), (38, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2483 then [(220, false), (44, false), (47, true), (261, true)] else
  bif i == 2484 then [(44, false), (200, true), (47, true), (261, true), (38, true), (41, true), (32, false), (31, false), (33, true), (28, false)] else
  bif i == 2485 then [(38, true), (279, true), (179, true), (33, true), (28, false)] else
  []

noncomputable def databaseLRRLLLRLR (i : Nat) : Clause :=
  bif i.blt 2479 then databaseLRRLLLRLRL i else databaseLRRLLLRLRR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i.blt 2473 then databaseLRRLLLRLL i else databaseLRRLLLRLR i

noncomputable def databaseLRRLLLRRLL (i : Nat) : Clause :=
  bif i == 2486 then [(261, true), (40, false), (47, true), (44, true), (38, false), (217, false)] else
  bif i == 2487 then [(40, false), (47, true), (38, false), (217, false), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2488 then [(47, true), (38, false), (41, true), (32, false), (279, true), (179, true), (33, true)] else
  bif i == 2489 then [(91, true), (135, false), (129, false), (27, false), (39, false), (34, false), (38, false), (26, false), (28, false)] else
  bif i == 2490 then [(135, false), (129, false), (48, false), (27, false), (39, false), (34, false), (38, false), (26, false), (28, false)] else
  bif i == 2491 then [(21, true), (135, true), (126, false), (22, true), (29, false), (32, false), (26, false)] else
  []

noncomputable def databaseLRRLLLRRLR (i : Nat) : Clause :=
  bif i == 2492 then [(20, false), (144, true), (13, true), (16, true), (126, false), (22, true), (29, false), (38, false), (32, false), (26, false)] else
  bif i == 2493 then [(144, true), (13, true), (16, true), (135, true), (126, false), (22, true), (39, false), (29, false), (47, false), (38, false), (32, false), (179, true)] else
  bif i == 2494 then [(199, true), (220, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2495 then [(218, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2496 then [(42, false), (200, true), (189, false), (40, false), (47, false), (38, false), (32, false), (179, true), (33, true)] else
  bif i == 2497 then [(36, false), (200, true), (189, false), (39, false), (40, false), (38, false), (32, false), (33, true)] else
  []

noncomputable def databaseLRRLLLRRL (i : Nat) : Clause :=
  bif i.blt 2492 then databaseLRRLLLRRLL i else databaseLRRLLLRRLR i

noncomputable def databaseLRRLLLRRRL (i : Nat) : Clause :=
  bif i == 2498 then [(39, false), (43, false), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2499 then [(39, true), (279, true), (179, true), (33, true), (28, false)] else
  bif i == 2500 then [(35, false), (38, false), (32, false), (279, true), (179, true)] else
  bif i == 2501 then [(279, true), (179, true), (33, true), (28, false)] else
  bif i == 2502 then [(217, true), (39, false), (200, true), (32, false), (35, true), (189, false), (38, false), (33, true)] else
  bif i == 2503 then [(128, false), (113, false), (37, false), (158, true), (118, false), (28, false)] else
  []

noncomputable def databaseLRRLLLRRRR (i : Nat) : Clause :=
  bif i == 2504 then [(175, true), (32, false), (31, false), (28, false)] else
  bif i == 2505 then [(46, true), (224, false), (36, false), (38, true), (261, true), (279, true), (179, false), (219, false)] else
  bif i == 2506 then [(192, false), (32, false), (199, true), (36, false)] else
  bif i == 2507 then [(39, true), (232, true), (37, false), (177, true), (199, true), (46, false), (224, false), (191, false)] else
  bif i == 2508 then [(232, true), (37, false), (180, true), (199, true), (46, false), (44, true), (261, true), (38, true), (31, true)] else
  bif i == 2509 then [(233, true), (223, false), (46, false), (44, true), (34, false), (189, true), (180, true)] else
  bif i == 2510 then [(219, false), (240, false), (46, true), (36, false), (179, false), (42, true), (279, true), (38, true)] else
  []

noncomputable def databaseLRRLLLRRR (i : Nat) : Clause :=
  bif i.blt 2504 then databaseLRRLLLRRRL i else databaseLRRLLLRRRR i

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i.blt 2498 then databaseLRRLLLRRL i else databaseLRRLLLRRR i

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 2486 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 2461 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLLLL (i : Nat) : Clause :=
  bif i == 2511 then [(192, false), (32, false), (199, true)] else
  bif i == 2512 then [(232, false), (261, true), (279, true), (33, false), (34, false), (175, false), (35, false), (37, false), (199, true), (36, true), (32, false), (198, false)] else
  bif i == 2513 then [(224, false), (42, true), (232, true), (35, false), (37, false)] else
  bif i == 2514 then [(260, true), (44, false), (42, true), (33, false), (35, false), (37, false), (199, true), (189, false)] else
  bif i == 2515 then [(42, true), (232, true), (279, true), (33, false), (35, false), (37, false), (31, true), (199, true), (189, false), (198, false)] else
  bif i == 2516 then [(220, false), (47, true), (42, false), (232, true), (261, true)] else
  []

noncomputable def databaseLRRLLRLLLR (i : Nat) : Clause :=
  bif i == 2517 then [(38, true), (184, true), (39, true), (35, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2518 then [(174, false), (168, false), (38, false), (208, true), (35, false)] else
  bif i == 2519 then [(30, true), (37, false), (174, true), (170, false), (34, false), (208, true), (35, false), (33, false)] else
  bif i == 2520 then [(176, false), (30, false), (27, true), (34, false), (208, true)] else
  bif i == 2521 then [(29, true), (37, false), (38, false), (34, false), (208, true), (35, false), (33, false), (279, true), (193, false)] else
  bif i == 2522 then [(198, false), (175, false), (179, false), (37, false), (38, false), (34, false), (208, true), (39, true), (35, false), (33, false), (279, true)] else
  []

noncomputable def databaseLRRLLRLLL (i : Nat) : Clause :=
  bif i.blt 2517 then databaseLRRLLRLLLL i else databaseLRRLLRLLLR i

noncomputable def databaseLRRLLRLLRL (i : Nat) : Clause :=
  bif i == 2523 then [(37, false), (38, false), (34, false), (208, true), (39, true), (35, false), (33, false), (279, true), (193, false)] else
  bif i == 2524 then [(184, true), (39, true), (35, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2525 then [(47, true), (252, true), (226, false), (31, false), (26, false), (176, true), (261, true), (38, false), (184, false), (39, true), (199, true)] else
  bif i == 2526 then [(171, true), (176, true), (261, true), (27, true), (37, false), (38, false), (32, false), (184, false), (39, true), (35, false), (33, false), (199, true)] else
  bif i == 2527 then [(39, true), (35, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2528 then [(180, true), (173, false), (32, false), (168, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRRLLRLLRR (i : Nat) : Clause :=
  bif i == 2529 then [(184, false), (38, false), (39, false), (35, false), (33, false), (279, true), (199, true), (189, false)] else
  bif i == 2530 then [(260, true), (219, false), (37, false), (32, false), (38, false), (39, false)] else
  bif i == 2531 then [(42, false), (30, false), (37, false), (32, false), (261, true), (34, false), (38, false), (39, false), (35, false), (33, false)] else
  bif i == 2532 then [(37, false), (32, false), (261, true), (34, false), (38, false), (39, false), (35, false), (33, false), (279, true), (193, false)] else
  bif i == 2533 then [(219, false), (42, true), (260, true), (199, true), (189, false)] else
  bif i == 2534 then [(42, true), (260, true), (39, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2535 then [(260, true), (38, false), (35, false), (33, false), (279, true), (199, true), (36, true)] else
  []

noncomputable def databaseLRRLLRLLR (i : Nat) : Clause :=
  bif i.blt 2529 then databaseLRRLLRLLRL i else databaseLRRLLRLLRR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i.blt 2523 then databaseLRRLLRLLL i else databaseLRRLLRLLR i

noncomputable def databaseLRRLLRLRLL (i : Nat) : Clause :=
  bif i == 2536 then [(180, false), (208, true), (34, false), (38, false), (39, false), (35, false), (33, false), (279, true), (193, false)] else
  bif i == 2537 then [(32, false), (180, true), (184, true), (168, false), (38, false), (35, false)] else
  bif i == 2538 then [(38, false), (35, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2539 then [(170, false), (180, true), (208, true), (40, false), (240, false), (44, false), (34, false), (173, false), (261, true), (37, false), (39, false), (35, false), (33, false)] else
  bif i == 2540 then [(35, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2541 then [(42, false), (252, true), (34, false), (32, false), (37, false), (38, false)] else
  []

noncomputable def databaseLRRLLRLRLR (i : Nat) : Clause :=
  bif i == 2542 then [(261, true), (209, true), (45, true), (28, false), (39, false), (34, false), (32, false), (37, false), (38, false), (33, false), (199, true), (36, true)] else
  bif i == 2543 then [(126, false), (6, false), (124, false), (22, true), (144, true), (41, false), (47, false), (26, false), (31, false), (27, false), (28, false), (39, false), (34, false), (32, false), (191, true)] else
  bif i == 2544 then [(24, false), (129, false), (144, true), (16, false), (29, false), (26, false), (27, false), (28, false), (39, false), (34, false), (32, false), (38, false)] else
  bif i == 2545 then [(22, true), (64, false), (16, false), (41, false), (47, false), (23, true), (29, false), (26, false), (31, false), (27, false), (28, false), (39, false), (34, false), (32, false), (191, true)] else
  bif i == 2546 then [(20, true), (143, true), (129, false), (109, false), (27, false), (39, false), (33, false)] else
  bif i == 2547 then [(143, true), (129, false), (133, false), (109, false), (41, false), (26, false), (27, false), (39, false), (34, false), (32, false), (38, false), (33, false)] else
  []

noncomputable def databaseLRRLLRLRL (i : Nat) : Clause :=
  bif i.blt 2542 then databaseLRRLLRLRLL i else databaseLRRLLRLRLR i

noncomputable def databaseLRRLLRLRRL (i : Nat) : Clause :=
  bif i == 2548 then [(24, true), (109, false), (10, true), (16, false), (49, false), (41, false), (47, false), (23, true), (25, true), (29, false), (26, false), (31, false), (27, false), (28, false), (39, false), (34, false), (32, false), (38, false), (33, false)] else
  bif i == 2549 then [(92, true), (19, true), (20, true), (109, false), (10, true), (144, true), (16, false), (128, false), (26, false)] else
  bif i == 2550 then [(16, false), (49, false), (41, false), (47, false), (23, true), (29, false), (26, false), (31, false), (27, false), (28, false), (39, false), (34, false), (32, false), (191, true), (33, false)] else
  bif i == 2551 then [(20, true), (143, true), (16, true), (23, true), (125, false), (25, true), (29, false), (27, false), (39, false), (34, false), (32, false), (37, false), (33, false)] else
  bif i == 2552 then [(143, true), (16, true), (41, false), (23, true), (25, true), (29, false), (26, false), (27, false), (28, false), (39, false), (34, false), (32, false), (37, false), (38, false), (33, false)] else
  bif i == 2553 then [(76, false), (92, true), (49, false), (46, false), (23, true), (25, true), (26, false), (27, false), (28, false), (39, false), (191, true)] else
  []

noncomputable def databaseLRRLLRLRRR (i : Nat) : Clause :=
  bif i == 2554 then [(168, true), (39, false), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2555 then [(39, false), (171, true), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2556 then [(261, true), (224, false), (39, true), (34, false), (32, false), (37, false), (38, false)] else
  bif i == 2557 then [(44, true), (39, true), (34, false), (173, false), (32, false), (37, false), (38, false), (198, false), (33, false), (262, true), (279, true)] else
  bif i == 2558 then [(180, true), (33, false), (279, true), (199, true), (36, true)] else
  bif i == 2559 then [(33, false), (279, true), (199, true), (36, true)] else
  bif i == 2560 then [(42, false), (39, false), (37, false), (38, false), (35, false), (261, true), (32, false), (34, false), (198, false), (279, true)] else
  []

noncomputable def databaseLRRLLRLRR (i : Nat) : Clause :=
  bif i.blt 2554 then databaseLRRLLRLRRL i else databaseLRRLLRLRRR i

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i.blt 2548 then databaseLRRLLRLRL i else databaseLRRLLRLRR i

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 2536 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRLLL (i : Nat) : Clause :=
  bif i == 2561 then [(39, false), (279, true), (37, false), (38, false), (35, false), (261, true), (32, false), (34, false), (198, false)] else
  bif i == 2562 then [(279, true), (199, true), (36, true)] else
  bif i == 2563 then [(261, true), (37, false), (38, false), (35, false), (32, false), (34, false), (39, true)] else
  bif i == 2564 then [(180, true), (30, true), (40, false), (170, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2565 then [(23, true), (125, false), (120, false), (22, true), (158, true)] else
  bif i == 2566 then [(134, false), (23, false), (158, true)] else
  []

noncomputable def databaseLRRLLRRLLR (i : Nat) : Clause :=
  bif i == 2567 then [(125, false), (29, false), (19, true), (22, true), (27, false), (28, false), (158, true), (42, false), (45, false), (37, false), (35, false)] else
  bif i == 2568 then [(13, true), (133, false), (23, false), (16, true), (29, false), (158, true)] else
  bif i == 2569 then [(23, false), (16, true), (25, false), (29, false), (127, false), (19, true), (27, false), (28, false), (158, true), (34, false)] else
  bif i == 2570 then [(29, false), (22, true), (27, false), (28, false), (43, false), (158, true), (42, false), (45, false), (37, false), (35, false), (34, false)] else
  bif i == 2571 then [(168, true), (174, false), (43, false), (158, true), (42, false), (170, false), (45, false), (261, false), (37, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2572 then [(127, false), (113, true), (157, true), (29, false), (45, false), (37, false)] else
  []

noncomputable def databaseLRRLLRRLL (i : Nat) : Clause :=
  bif i.blt 2567 then databaseLRRLLRRLLL i else databaseLRRLLRRLLR i

noncomputable def databaseLRRLLRRLRL (i : Nat) : Clause :=
  bif i == 2573 then [(113, true), (157, true), (29, false), (169, true), (43, false), (40, false), (42, false), (45, false), (37, false), (32, false), (34, false)] else
  bif i == 2574 then [(40, false), (42, false), (26, true), (45, false), (220, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2575 then [(168, true), (29, false), (158, true), (43, false), (42, false), (45, false), (37, false), (35, false), (32, false), (34, false)] else
  bif i == 2576 then [(168, false), (169, true), (180, true), (158, true), (43, false), (42, false), (26, true), (44, false), (45, false), (37, false), (38, false), (35, false), (32, false)] else
  bif i == 2577 then [(42, false), (26, true), (44, false), (45, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2578 then [(173, true), (120, false), (27, false), (28, false), (158, true), (224, true), (37, false), (38, false), (35, false), (34, false)] else
  []

noncomputable def databaseLRRLLRRLRR (i : Nat) : Clause :=
  bif i == 2579 then [(168, true), (158, true), (43, false), (29, true), (42, true), (170, false), (224, true), (41, true), (261, false), (37, false), (38, false), (35, false), (198, false), (34, false), (39, true)] else
  bif i == 2580 then [(171, false), (43, false), (29, true), (42, true), (45, false), (41, true), (182, true), (37, false), (35, false), (198, false), (34, false), (39, true)] else
  bif i == 2581 then [(280, true), (42, true), (170, false), (45, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2582 then [(168, true), (262, true), (29, true), (158, true), (42, true), (170, false), (224, true), (41, true), (261, false), (37, false), (38, false), (35, false), (198, false), (34, false), (39, true)] else
  bif i == 2583 then [(30, true), (29, true), (158, true), (42, true), (26, true), (224, true), (41, true), (261, false), (37, false), (38, false), (35, false), (198, false), (34, false), (39, true)] else
  bif i == 2584 then [(29, true), (158, true), (42, true), (26, true), (224, true), (41, true), (261, false), (37, false), (38, false), (35, false), (198, false), (34, false), (39, true)] else
  bif i == 2585 then [(120, true), (10, true), (47, false), (28, false), (29, false), (158, true), (45, false), (37, false), (38, false), (32, false)] else
  []

noncomputable def databaseLRRLLRRLR (i : Nat) : Clause :=
  bif i.blt 2579 then databaseLRRLLRRLRL i else databaseLRRLLRRLRR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i.blt 2573 then databaseLRRLLRRLL i else databaseLRRLLRRLR i

noncomputable def databaseLRRLLRRRLL (i : Nat) : Clause :=
  bif i == 2586 then [(113, false), (120, false), (10, true), (19, false), (23, true), (168, true), (158, true), (37, false), (32, false)] else
  bif i == 2587 then [(19, false), (23, true), (30, false), (168, true), (221, false), (29, false), (158, true), (42, true), (45, false), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2588 then [(113, true), (19, true), (23, true), (27, false), (29, false), (158, true), (45, false), (37, false), (32, false)] else
  bif i == 2589 then [(142, true), (110, false), (113, false), (19, true), (127, false), (29, false), (45, false), (37, false)] else
  bif i == 2590 then [(110, false), (22, false), (25, false), (113, false), (19, true), (127, false), (30, false), (29, false), (158, true), (45, false), (37, false), (38, false), (35, false)] else
  bif i == 2591 then [(22, false), (125, true), (113, false), (19, true), (127, false), (30, false), (168, true), (29, false), (158, true), (45, false), (37, false), (38, false), (35, false), (32, false)] else
  []

noncomputable def databaseLRRLLRRRLR (i : Nat) : Clause :=
  bif i == 2592 then [(125, true), (19, true), (23, true), (30, false), (168, true), (29, false), (158, true), (45, false), (37, false), (38, false), (35, false), (32, false)] else
  bif i == 2593 then [(30, false), (168, true), (221, false), (29, false), (158, true), (42, true), (44, false), (45, false), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2594 then [(113, false), (120, false), (126, false), (128, false), (28, false), (29, false), (158, true), (45, false), (37, false), (34, false)] else
  bif i == 2595 then [(19, true), (126, false), (128, false), (27, false), (28, false), (29, false), (158, true), (45, false), (37, false), (32, false), (34, false)] else
  bif i == 2596 then [(168, true), (221, false), (174, true), (29, false), (158, true), (42, true), (44, false), (45, false), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2597 then [(113, true), (46, false), (19, false), (125, false), (23, true), (30, false), (29, false), (158, true), (45, false), (191, true)] else
  bif i == 2598 then [(120, false), (113, false), (128, false), (27, false), (23, true), (24, true), (30, false), (158, true), (45, false), (38, false), (35, false)] else
  []

noncomputable def databaseLRRLLRRRL (i : Nat) : Clause :=
  bif i.blt 2592 then databaseLRRLLRRRLL i else databaseLRRLLRRRLR i

noncomputable def databaseLRRLLRRRRL (i : Nat) : Clause :=
  bif i == 2599 then [(19, false), (128, false), (27, false), (23, true), (24, true), (30, false), (221, false), (29, false), (158, true), (42, true), (45, false), (263, true), (35, false), (191, true)] else
  bif i == 2600 then [(221, false), (169, true), (180, true), (29, false), (158, true), (42, true), (26, true), (44, false), (45, false), (263, true), (35, false), (191, true), (32, false), (34, false)] else
  bif i == 2601 then [(208, true), (29, false), (26, true), (44, false), (45, false), (41, true), (35, false), (191, true), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2602 then [(24, true), (23, true), (113, false), (19, true), (29, false), (158, true), (45, false), (37, false), (35, false)] else
  bif i == 2603 then [(128, false), (24, false), (113, false), (19, true), (29, false), (158, true), (45, false), (37, false)] else
  bif i == 2604 then [(91, true), (13, true), (20, false), (21, false), (24, false), (115, true)] else
  []

noncomputable def databaseLRRLLRRRRR (i : Nat) : Clause :=
  bif i == 2605 then [(118, true), (176, false), (23, true), (113, false), (19, true), (29, false), (158, true), (26, true), (45, false), (261, false), (37, false), (35, false), (198, false)] else
  bif i == 2606 then [(23, true), (113, false), (19, true), (30, true), (29, false), (158, true), (26, true), (45, false), (261, false), (37, false), (38, false), (35, false), (198, false), (34, false)] else
  bif i == 2607 then [(91, true), (23, false), (45, false), (34, false)] else
  bif i == 2608 then [(127, true), (47, false), (27, false), (28, false), (24, false), (119, true), (114, true), (23, false), (92, true), (40, false), (29, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2609 then [(24, false), (181, true), (23, false), (113, false), (19, true), (30, true), (40, false), (252, true), (29, false), (158, true), (26, true), (45, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2610 then [(113, false), (19, true), (169, true), (40, false), (252, true), (29, false), (158, true), (26, true), (45, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2611 then [(92, true), (23, false), (69, false), (18, false), (13, false), (45, false), (34, false)] else
  []

noncomputable def databaseLRRLLRRRR (i : Nat) : Clause :=
  bif i.blt 2605 then databaseLRRLLRRRRL i else databaseLRRLLRRRRR i

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i.blt 2599 then databaseLRRLLRRRL i else databaseLRRLLRRRR i

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 2586 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 2561 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 2511 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLLLL (i : Nat) : Clause :=
  bif i == 2612 then [(92, false), (21, true), (18, false), (110, true), (19, true), (30, true), (158, true), (26, true), (45, false), (261, false), (37, false), (38, false), (32, false), (198, false)] else
  bif i == 2613 then [(19, true), (169, true), (40, false), (252, true), (29, false), (158, true), (26, true), (45, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2614 then [(23, true), (24, true), (21, true), (113, true), (19, false), (158, true)] else
  bif i == 2615 then [(113, true), (19, false), (30, true), (40, false), (29, false), (158, true), (26, true), (45, false), (261, false), (37, false), (32, false), (198, false), (34, false)] else
  bif i == 2616 then [(168, true), (19, false), (40, false), (262, true), (42, true), (220, false), (35, false), (34, false)] else
  bif i == 2617 then [(23, false), (47, false), (27, false), (171, false), (134, true), (113, false), (19, false), (30, true), (29, false), (45, false), (261, false), (38, false), (35, false), (198, false), (34, false)] else
  []

noncomputable def databaseLRRLRLLLLR (i : Nat) : Clause :=
  bif i == 2618 then [(24, false), (47, false), (171, false), (134, true), (113, false), (19, false), (30, true), (29, false), (45, false), (261, false), (38, false), (198, false), (34, false)] else
  bif i == 2619 then [(157, true), (141, false)] else
  bif i == 2620 then [(142, true), (31, false), (125, false), (23, true), (49, false), (27, false), (113, false), (19, false), (40, false), (37, false), (32, false)] else
  bif i == 2621 then [(27, false), (171, false), (113, false), (19, false), (40, false), (262, true), (29, false), (158, true), (42, true), (44, false), (45, false), (220, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2622 then [(169, true), (40, false), (262, true), (29, false), (158, true), (42, true), (26, true), (44, false), (45, false), (220, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2623 then [(224, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  []

noncomputable def databaseLRRLRLLLL (i : Nat) : Clause :=
  bif i.blt 2618 then databaseLRRLRLLLLL i else databaseLRRLRLLLLR i

noncomputable def databaseLRRLRLLLRL (i : Nat) : Clause :=
  bif i == 2624 then [(40, false), (30, true), (26, true), (45, false), (224, false), (220, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2625 then [(30, true), (24, true), (29, false), (158, true), (45, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2626 then [(31, false), (169, true), (43, false), (30, false), (24, true), (29, false), (158, true), (45, false), (113, false), (37, false), (35, false), (32, false), (34, false)] else
  bif i == 2627 then [(24, true), (29, false), (158, true), (45, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2628 then [(25, false), (23, false), (119, true), (114, true), (27, false), (28, false), (46, false), (43, false), (30, false), (29, false), (158, true), (38, false), (35, false), (34, false)] else
  bif i == 2629 then [(125, false), (142, true), (128, true), (19, true), (27, false), (30, false), (24, false), (29, false), (45, false), (113, false), (37, false), (32, false)] else
  []

noncomputable def databaseLRRLRLLLRR (i : Nat) : Clause :=
  bif i == 2630 then [(142, true), (46, false), (168, true), (43, false), (30, false), (24, false), (29, false), (158, true), (45, false), (132, false), (113, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2631 then [(30, false), (29, false), (158, true), (45, false), (132, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2632 then [(29, false), (158, true), (45, false), (132, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2633 then [(177, false), (181, true), (224, false), (41, true), (37, false), (38, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2634 then [(262, true), (42, true), (174, true), (45, false), (224, false), (41, true), (37, false), (35, false), (34, false), (39, true)] else
  bif i == 2635 then [(40, false), (180, true), (174, true), (45, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2636 then [(30, true), (43, false), (180, true), (174, true), (29, true), (158, true), (45, false), (113, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRLLLR (i : Nat) : Clause :=
  bif i.blt 2630 then databaseLRRLRLLLRL i else databaseLRRLRLLLRR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i.blt 2624 then databaseLRRLRLLLL i else databaseLRRLRLLLR i

noncomputable def databaseLRRLRLLRLL (i : Nat) : Clause :=
  bif i == 2637 then [(168, true), (31, false), (30, false), (43, false), (158, true), (45, false), (113, false), (38, false), (35, false), (34, false)] else
  bif i == 2638 then [(31, false), (30, false), (43, false), (171, true), (158, true), (45, false), (113, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2639 then [(42, true), (174, true), (29, true), (158, true), (45, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2640 then [(158, true), (45, false), (132, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2641 then [(45, false), (132, false), (113, false), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2642 then [(262, true), (45, true), (224, false), (41, true), (37, false), (38, false), (32, false), (34, false), (39, true)] else
  []

noncomputable def databaseLRRLRLLRLR (i : Nat) : Clause :=
  bif i == 2643 then [(228, true), (30, false), (40, false), (42, true), (180, true), (158, true), (45, true), (113, false), (224, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2644 then [(19, true), (24, false), (49, false), (123, false), (31, false), (27, false), (46, false), (30, false), (40, false), (29, false), (158, true), (113, false), (38, false), (35, false)] else
  bif i == 2645 then [(128, true), (102, false), (24, false), (49, false), (123, false), (31, false), (27, false), (30, false), (40, false), (29, false), (115, true), (158, true), (37, false), (35, false), (32, false)] else
  bif i == 2646 then [(22, false), (128, false), (102, false), (49, false), (31, false), (27, false), (40, false), (115, true), (143, true), (37, false), (32, false)] else
  bif i == 2647 then [(21, true), (119, true), (123, false), (30, false), (40, false), (158, true), (113, false), (35, false)] else
  bif i == 2648 then [(13, true), (18, true), (21, false), (14, true), (24, false), (31, false), (27, false), (158, true), (132, false), (38, false)] else
  []

noncomputable def databaseLRRLRLLRL (i : Nat) : Clause :=
  bif i.blt 2643 then databaseLRRLRLLRLL i else databaseLRRLRLLRLR i

noncomputable def databaseLRRLRLLRRL (i : Nat) : Clause :=
  bif i == 2649 then [(24, false), (49, false), (23, true), (31, false), (27, false), (46, false), (30, false), (40, false), (29, false), (158, true), (132, false), (113, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2650 then [(22, true), (24, true), (23, true), (30, false), (40, false), (130, true), (158, true), (35, false)] else
  bif i == 2651 then [(40, false), (42, true), (169, true), (29, false), (180, true), (158, true), (45, true), (132, false), (113, false), (224, false), (220, false), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2652 then [(27, false), (24, true), (23, true), (30, false), (46, false), (43, false), (134, true), (158, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2653 then [(27, true), (30, false), (169, true), (29, false), (180, true), (38, false), (35, false), (32, false)] else
  bif i == 2654 then [(128, false), (102, false), (107, false), (22, false), (28, false), (19, true), (158, true), (34, false)] else
  []

noncomputable def databaseLRRLRLLRRR (i : Nat) : Clause :=
  bif i == 2655 then [(22, false), (28, false), (19, true), (27, false), (23, true), (30, false), (46, false), (43, false), (158, true), (132, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2656 then [(28, false), (19, true), (27, false), (23, true), (30, false), (47, false), (46, false), (43, false), (29, false), (158, true), (132, false), (113, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2657 then [(30, false), (49, false), (47, false), (46, false), (44, false), (43, false), (169, true), (29, false), (180, true), (158, true), (132, false), (113, false), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2658 then [(128, false), (107, false), (22, false), (19, true), (28, false), (158, true), (113, false), (37, false), (34, false)] else
  bif i == 2659 then [(91, true), (24, false), (17, true), (22, false), (28, false), (115, true), (34, false)] else
  bif i == 2660 then [(22, false), (19, true), (125, false), (27, false), (28, false), (31, false), (29, false), (115, true), (158, true), (113, false), (37, false), (32, false), (34, false)] else
  bif i == 2661 then [(42, true), (169, true), (29, false), (180, true), (158, true), (45, true), (132, false), (113, false), (224, false), (41, true), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false), (39, true)] else
  []

noncomputable def databaseLRRLRLLRR (i : Nat) : Clause :=
  bif i.blt 2655 then databaseLRRLRLLRRL i else databaseLRRLRLLRRR i

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i.blt 2649 then databaseLRRLRLLRL i else databaseLRRLRLLRR i

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 2637 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRLLL (i : Nat) : Clause :=
  bif i == 2662 then [(29, false), (180, true), (172, true), (158, true), (45, true), (132, false), (113, false), (224, false), (41, true), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false), (39, true)] else
  bif i == 2663 then [(31, true), (28, false), (174, true), (29, true), (180, true), (32, false), (34, false)] else
  bif i == 2664 then [(28, false), (27, false), (174, true), (29, true), (134, true), (45, true), (132, false), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2665 then [(168, false), (171, true), (180, true), (45, true), (41, true), (235, true), (37, false), (38, false), (35, false), (32, false), (34, false), (39, true)] else
  bif i == 2666 then [(132, false), (113, false), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2667 then [(180, true), (28, false), (132, true), (224, false), (41, true), (263, true), (37, false), (38, false), (35, false), (32, false), (34, false), (39, true)] else
  []

noncomputable def databaseLRRLRLRLLR (i : Nat) : Clause :=
  bif i == 2668 then [(28, false), (132, true), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2669 then [(262, true), (224, false), (41, true), (37, false), (38, false), (32, false), (34, false), (39, true)] else
  bif i == 2670 then [(132, true), (224, false), (41, true), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2671 then [(169, false), (180, true), (172, true), (38, false), (35, false), (32, false)] else
  bif i == 2672 then [(26, false), (19, true), (27, false), (30, false), (31, false), (225, true), (223, true), (158, true), (38, false), (32, false), (34, false)] else
  bif i == 2673 then [(45, false), (128, false), (29, false), (19, true), (27, false), (113, true), (158, true), (37, false), (32, false)] else
  []

noncomputable def databaseLRRLRLRLL (i : Nat) : Clause :=
  bif i.blt 2668 then databaseLRRLRLRLLL i else databaseLRRLRLRLLR i

noncomputable def databaseLRRLRLRLRL (i : Nat) : Clause :=
  bif i == 2674 then [(24, true), (29, false), (27, false), (30, false), (31, false), (46, false), (43, false), (225, true), (113, true), (158, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2675 then [(28, true), (43, false), (251, true), (225, true), (223, true), (169, true), (113, true), (180, true), (158, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2676 then [(23, true), (125, false), (19, true), (27, false), (113, true), (158, true), (37, false), (32, false)] else
  bif i == 2677 then [(128, false), (134, true), (24, false), (91, false), (19, true), (28, false), (158, true), (32, false)] else
  bif i == 2678 then [(134, true), (174, true), (24, false), (31, false), (19, true), (27, false), (28, false), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2679 then [(24, false), (31, false), (19, true), (27, false), (28, false), (225, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  []

noncomputable def databaseLRRLRLRLRR (i : Nat) : Clause :=
  bif i == 2680 then [(31, false), (19, true), (27, false), (28, false), (225, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2681 then [(23, false), (128, false), (19, true), (27, false), (28, false), (18, false), (13, false), (158, true), (34, false)] else
  bif i == 2682 then [(128, false), (19, true), (27, false), (28, false), (43, false), (113, true), (158, true), (37, false), (32, false), (34, false)] else
  bif i == 2683 then [(23, true), (124, true), (19, true), (27, false), (43, false), (113, true), (158, true), (37, false), (32, false), (34, false)] else
  bif i == 2684 then [(125, true), (23, false), (173, false), (19, true), (27, false), (28, false), (43, false), (110, true), (180, true), (158, true), (37, false), (32, false), (34, false)] else
  bif i == 2685 then [(27, false), (28, false), (43, false), (225, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2686 then [(221, false), (42, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  []

noncomputable def databaseLRRLRLRLR (i : Nat) : Clause :=
  bif i.blt 2680 then databaseLRRLRLRLRL i else databaseLRRLRLRLRR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i.blt 2674 then databaseLRRLRLRLL i else databaseLRRLRLRLR i

noncomputable def databaseLRRLRLRRLL (i : Nat) : Clause :=
  bif i == 2687 then [(27, true), (40, false), (169, true), (180, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2688 then [(28, false), (42, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2689 then [(42, true), (41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2690 then [(41, true), (35, false), (33, true), (34, false), (39, true), (199, true), (189, false)] else
  bif i == 2691 then [(42, false), (262, true), (132, false), (40, false), (168, false), (226, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2692 then [(43, false), (40, false), (168, false), (27, false), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  []

noncomputable def databaseLRRLRLRRLR (i : Nat) : Clause :=
  bif i == 2693 then [(177, false), (19, true), (168, false), (27, false), (41, false), (261, false), (198, false), (34, false)] else
  bif i == 2694 then [(141, true), (127, false), (19, true), (27, false), (41, false), (34, false)] else
  bif i == 2695 then [(118, true), (26, false), (92, true), (31, false), (132, false), (158, true), (27, false), (41, false), (38, false), (32, false), (34, false)] else
  bif i == 2696 then [(20, false), (133, false), (129, true), (26, false), (24, true), (45, false), (158, true), (27, false), (41, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2697 then [(113, false), (121, false), (125, false), (45, false), (158, true), (34, false)] else
  bif i == 2698 then [(19, true), (30, true), (45, false), (47, false), (158, true), (168, false), (27, false), (29, true), (41, false), (261, false), (37, false), (38, false), (32, false), (198, false), (34, false)] else
  []

noncomputable def databaseLRRLRLRRL (i : Nat) : Clause :=
  bif i.blt 2693 then databaseLRRLRLRRLL i else databaseLRRLRLRRLR i

noncomputable def databaseLRRLRLRRRL (i : Nat) : Clause :=
  bif i == 2699 then [(113, true), (121, false), (13, false), (19, false), (158, true), (27, false), (41, false), (37, false), (32, false)] else
  bif i == 2700 then [(121, false), (13, false), (19, false), (30, true), (45, false), (158, true), (170, false), (27, false), (29, true), (41, false), (261, false), (37, false), (32, false), (198, false), (34, false)] else
  bif i == 2701 then [(113, false), (120, false), (132, false), (13, false), (19, false), (30, true), (45, false), (143, true), (170, false), (27, false), (29, true), (261, false), (37, false), (38, false), (35, false), (198, false)] else
  bif i == 2702 then [(25, true), (126, true), (23, true), (113, true), (21, false), (120, false), (158, true), (27, false), (37, false), (32, false)] else
  bif i == 2703 then [(13, false), (19, false), (30, true), (45, false), (158, true), (168, false), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2704 then [(132, false), (19, false), (30, true), (45, false), (158, true), (168, false), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  []

noncomputable def databaseLRRLRLRRRR (i : Nat) : Clause :=
  bif i == 2705 then [(208, false), (223, false), (40, false), (168, false), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (219, false)] else
  bif i == 2706 then [(20, false), (124, false), (158, true), (217, true), (30, false), (40, false), (27, false), (35, false), (34, false)] else
  bif i == 2707 then [(19, false), (158, true), (217, true), (128, false), (22, true), (31, false), (30, false), (40, false), (27, false), (41, false), (37, false), (35, false), (34, false)] else
  bif i == 2708 then [(223, false), (40, false), (168, false), (27, false), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2709 then [(40, false), (168, false), (27, false), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2710 then [(23, true), (158, true), (125, false), (22, true), (31, false), (26, false), (27, false), (41, false), (38, false), (32, false), (34, false)] else
  bif i == 2711 then [(158, true), (125, false), (22, true), (31, false), (26, false), (27, false), (41, false), (38, false), (35, false), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRLRRR (i : Nat) : Clause :=
  bif i.blt 2705 then databaseLRRLRLRRRL i else databaseLRRLRLRRRR i

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i.blt 2699 then databaseLRRLRLRRL i else databaseLRRLRLRRR i

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 2687 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 2662 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLLLL (i : Nat) : Clause :=
  bif i == 2712 then [(45, false), (42, true), (22, true), (31, false), (26, false), (220, false), (27, false), (41, false), (207, false), (38, false), (35, false), (32, false), (34, false), (159, true)] else
  bif i == 2713 then [(180, true), (220, false), (168, false), (27, false), (41, false), (207, false), (38, false), (35, false), (32, false), (34, false), (159, true)] else
  bif i == 2714 then [(23, true), (22, true), (121, false), (158, true)] else
  bif i == 2715 then [(22, true), (30, false), (20, true), (45, false), (19, true), (158, true), (27, false), (34, false)] else
  bif i == 2716 then [(168, false), (27, false), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true), (159, true)] else
  bif i == 2717 then [(125, true), (30, false), (113, false), (121, false), (19, true), (17, true), (22, false), (158, true), (28, false), (41, false), (35, false), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRRLLLR (i : Nat) : Clause :=
  bif i == 2718 then [(125, false), (128, true), (113, false), (121, false), (107, false), (22, false), (158, true), (28, false), (41, false), (32, false), (34, false)] else
  bif i == 2719 then [(113, false), (121, false), (19, true), (22, false), (158, true), (28, false), (27, false), (29, true), (41, false), (261, false), (37, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2720 then [(113, true), (19, true), (107, false), (22, false), (158, true), (28, false), (27, false), (41, false), (32, false), (34, false)] else
  bif i == 2721 then [(14, false), (111, true), (181, true), (20, false), (21, false), (128, true), (17, true), (28, false), (27, false), (29, true), (41, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2722 then [(19, true), (22, false), (158, true), (28, false), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2723 then [(16, false), (14, true), (113, false), (19, false), (22, false), (158, true), (168, true), (27, false), (37, false), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRRLLL (i : Nat) : Clause :=
  bif i.blt 2718 then databaseLRRLRRLLLL i else databaseLRRLRRLLLR i

noncomputable def databaseLRRLRRLLRL (i : Nat) : Clause :=
  bif i == 2724 then [(14, true), (113, false), (19, false), (22, false), (158, true), (168, true), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  bif i == 2725 then [(16, true), (104, false), (127, false), (142, true), (17, true), (22, false)] else
  bif i == 2726 then [(16, false), (23, true), (113, false), (19, false), (22, false), (158, true), (168, true), (37, false), (32, false), (34, false)] else
  bif i == 2727 then [(113, false), (19, false), (22, false), (158, true), (168, true), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  bif i == 2728 then [(22, false), (158, true), (168, true), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2729 then [(113, true), (19, false), (109, false), (142, true), (22, true), (158, true), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRRLLRR (i : Nat) : Clause :=
  bif i == 2730 then [(20, true), (113, false), (19, false), (109, false), (142, true), (22, true), (158, true), (28, false), (27, false), (41, false), (37, false), (32, false)] else
  bif i == 2731 then [(19, false), (109, false), (142, true), (16, false), (22, true), (158, true), (28, false), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  bif i == 2732 then [(109, false), (142, true), (16, false), (22, true), (158, true), (28, false), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  bif i == 2733 then [(133, true), (19, true), (109, true), (16, false), (123, false), (28, false), (32, false)] else
  bif i == 2734 then [(19, true), (109, true), (142, true), (16, false), (22, true), (158, true), (28, false), (27, false), (41, false), (32, false), (34, false)] else
  bif i == 2735 then [(113, true), (19, false), (126, true), (109, true), (22, true), (158, true), (28, false), (27, false), (29, true), (41, false), (261, false), (37, false), (32, false), (198, false), (34, false)] else
  bif i == 2736 then [(142, true), (16, false), (22, true), (158, true), (28, false), (27, false), (29, true), (41, false), (261, false), (37, false), (32, false), (198, false), (34, false)] else
  []

noncomputable def databaseLRRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2730 then databaseLRRLRRLLRL i else databaseLRRLRRLLRR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i.blt 2724 then databaseLRRLRRLLL i else databaseLRRLRRLLR i

noncomputable def databaseLRRLRRLRLL (i : Nat) : Clause :=
  bif i == 2737 then [(16, false), (22, true), (158, true), (28, false), (27, false), (29, true), (41, false), (261, false), (37, false), (32, false), (198, false), (34, false)] else
  bif i == 2738 then [(23, false), (19, true), (91, true), (16, true), (127, false), (158, true), (41, false), (32, false)] else
  bif i == 2739 then [(91, true), (16, true), (22, true), (158, true), (28, false), (27, false), (41, false), (37, false), (32, false), (34, false)] else
  bif i == 2740 then [(19, true), (91, false), (16, true), (22, true), (158, true), (27, false), (41, false), (32, false), (34, false)] else
  bif i == 2741 then [(23, false), (103, true), (13, true), (20, false), (19, false), (158, true), (27, false), (41, false), (32, false)] else
  bif i == 2742 then [(22, true), (158, true), (34, false), (28, false), (27, false), (29, true), (41, false), (261, false), (37, false), (32, false), (198, false)] else
  []

noncomputable def databaseLRRLRRLRLR (i : Nat) : Clause :=
  bif i == 2743 then [(158, true), (168, true), (27, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2744 then [(22, true), (121, false), (126, false), (45, false), (34, false), (159, true)] else
  bif i == 2745 then [(23, false), (109, false), (134, false), (45, false), (41, false), (32, false), (34, false), (159, true)] else
  bif i == 2746 then [(27, false), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true), (159, true)] else
  bif i == 2747 then [(180, true), (172, true), (27, true), (175, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2748 then [(121, false), (134, true), (158, true), (2, false), (7, false), (104, false), (12, false), (0, false), (6, false), (23, true)] else
  []

noncomputable def databaseLRRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2743 then databaseLRRLRRLRLL i else databaseLRRLRRLRLR i

noncomputable def databaseLRRLRRLRRL (i : Nat) : Clause :=
  bif i == 2749 then [(169, false), (22, false), (181, true), (29, true), (38, false), (34, false)] else
  bif i == 2750 then [(128, true), (143, true), (181, true), (91, true), (23, true), (27, true), (29, true), (37, false), (38, false), (34, false)] else
  bif i == 2751 then [(22, false), (128, false), (113, false), (158, true), (181, true), (91, true), (27, true), (29, true), (37, false), (38, false), (34, false)] else
  bif i == 2752 then [(28, false), (22, true), (128, false), (158, true), (91, true), (23, true), (37, false), (35, false)] else
  bif i == 2753 then [(91, true), (23, true), (27, true), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2754 then [(133, true), (173, true), (114, true), (124, false), (37, false), (35, false)] else
  []

noncomputable def databaseLRRLRRLRRR (i : Nat) : Clause :=
  bif i == 2755 then [(125, true), (13, false), (31, false), (26, false), (229, true), (158, true), (128, false), (91, false), (44, true), (37, false), (38, false), (34, false)] else
  bif i == 2756 then [(181, true), (229, true), (158, true), (169, false), (22, true), (91, false), (23, true), (44, true), (29, true), (37, false), (38, false), (35, false), (32, false), (34, false)] else
  bif i == 2757 then [(169, false), (22, true), (91, false), (23, true), (44, true), (29, true), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (219, false)] else
  bif i == 2758 then [(133, true), (110, true), (28, false), (124, false), (32, false)] else
  bif i == 2759 then [(173, false), (113, true), (28, false), (22, true), (91, false), (23, true), (168, false), (44, true), (29, true), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (219, false)] else
  bif i == 2760 then [(113, true), (22, true), (91, false), (23, true), (27, true), (44, true), (29, true), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (219, false)] else
  bif i == 2761 then [(22, true), (91, false), (23, true), (27, true), (44, true), (29, true), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (219, false)] else
  []

noncomputable def databaseLRRLRRLRR (i : Nat) : Clause :=
  bif i.blt 2755 then databaseLRRLRRLRRL i else databaseLRRLRRLRRR i

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i.blt 2749 then databaseLRRLRRLRL i else databaseLRRLRRLRR i

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 2737 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRLLL (i : Nat) : Clause :=
  bif i == 2762 then [(26, false), (174, true), (133, true), (20, false), (28, false), (22, false), (23, true), (32, false), (34, false)] else
  bif i == 2763 then [(128, false), (76, false), (16, true), (24, false), (31, false), (142, true), (158, true), (113, false), (22, false), (38, false)] else
  bif i == 2764 then [(31, false), (142, true), (158, true), (118, true), (28, false), (113, false), (22, false), (23, true), (41, false), (37, false), (38, false), (32, false), (34, false)] else
  bif i == 2765 then [(171, false), (31, true), (20, false), (113, false), (22, false), (127, false), (29, true), (261, false), (35, false), (198, false)] else
  bif i == 2766 then [(158, true), (118, true), (28, false), (113, false), (22, false), (91, false), (23, true), (168, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2767 then [(208, true), (27, true), (175, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  []

noncomputable def databaseLRRLRRRLLR (i : Nat) : Clause :=
  bif i == 2768 then [(28, false), (113, false), (22, false), (91, false), (23, true), (158, true), (168, false), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2769 then [(113, false), (22, false), (23, true), (27, true), (41, false), (261, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false)] else
  bif i == 2770 then [(19, true), (133, true), (92, true), (113, true), (23, true)] else
  bif i == 2771 then [(169, false), (113, true), (22, false), (23, true), (29, true), (261, false), (37, false), (38, false), (198, false), (34, false)] else
  bif i == 2772 then [(157, true), (133, true), (28, false), (134, true), (113, true), (22, false), (91, false), (23, true)] else
  bif i == 2773 then [(181, true), (31, true), (28, false), (168, false), (29, true), (32, false), (34, false)] else
  []

noncomputable def databaseLRRLRRRLL (i : Nat) : Clause :=
  bif i.blt 2768 then databaseLRRLRRRLLL i else databaseLRRLRRRLLR i

noncomputable def databaseLRRLRRRLRL (i : Nat) : Clause :=
  bif i == 2774 then [(157, true), (28, false), (134, true), (113, true), (22, false), (91, false), (23, true)] else
  bif i == 2775 then [(23, true), (27, true), (41, false), (37, false), (38, false), (35, false), (32, false), (198, false), (34, false), (39, true)] else
  bif i == 2776 then [(31, false), (113, false), (22, false), (28, false), (23, false), (158, true), (262, true), (44, true), (226, false), (37, false), (38, false), (32, false), (34, false), (39, true)] else
  bif i == 2777 then [(157, true), (134, true), (14, true)] else
  bif i == 2778 then [(141, true), (128, false), (132, false), (14, true)] else
  bif i == 2779 then [(113, true), (92, true), (45, false), (28, false), (23, false), (34, false)] else
  []

noncomputable def databaseLRRLRRRLRR (i : Nat) : Clause :=
  bif i == 2780 then [(28, false), (181, true), (14, true), (23, false), (158, true), (262, true), (168, false), (44, true), (29, true), (226, false), (37, false), (38, false), (32, false), (34, false), (39, true)] else
  bif i == 2781 then [(45, false), (113, false), (173, true), (123, false), (23, false), (158, true), (37, false), (38, false), (35, false), (34, false)] else
  bif i == 2782 then [(225, false), (42, true), (31, false), (234, true), (37, false), (34, false), (39, true)] else
  bif i == 2783 then [(33, true), (34, false), (39, true), (199, true), (36, true)] else
  bif i == 2784 then [(27, false), (121, true), (48, false), (43, false), (41, false), (35, false), (34, false)] else
  bif i == 2785 then [(126, false), (142, true), (134, true), (23, true)] else
  bif i == 2786 then [(13, false), (18, true), (21, false), (22, false), (107, false), (19, false), (114, true), (25, false)] else
  []

noncomputable def databaseLRRLRRRLR (i : Nat) : Clause :=
  bif i.blt 2780 then databaseLRRLRRRLRL i else databaseLRRLRRRLRR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i.blt 2774 then databaseLRRLRRRLL i else databaseLRRLRRRLR i

noncomputable def databaseLRRLRRRRLL (i : Nat) : Clause :=
  bif i == 2787 then [(9, true), (71, false), (75, true), (15, false), (20, false), (92, true)] else
  bif i == 2788 then [(10, false), (9, false), (16, false), (15, false), (20, false), (21, false), (92, true), (25, false)] else
  bif i == 2789 then [(13, true), (15, true), (16, true), (2, false), (10, false), (6, false), (115, true)] else
  bif i == 2790 then [(30, false), (218, true), (8, false), (20, false), (19, false), (10, false)] else
  bif i == 2791 then [(200, false), (217, true), (190, true), (279, true), (171, false)] else
  bif i == 2792 then [(39, true), (35, false), (209, true), (260, true), (217, true), (174, true), (171, false)] else
  []

noncomputable def databaseLRRLRRRRLR (i : Nat) : Clause :=
  bif i == 2793 then [(38, true), (189, false), (209, true), (232, true), (217, true), (32, true), (171, false)] else
  bif i == 2794 then [(46, true), (38, false), (260, true), (41, false)] else
  bif i == 2795 then [(36, true), (35, true), (209, true), (232, true), (217, true), (32, true), (279, true), (171, false)] else
  bif i == 2796 then [(41, false), (31, false), (38, false), (36, false), (217, false), (261, true)] else
  bif i == 2797 then [(207, true), (171, false)] else
  bif i == 2798 then [(47, true), (231, false), (41, false), (36, false), (198, false), (279, true), (171, false)] else
  bif i == 2799 then [(41, false), (42, false), (47, false), (217, false), (199, true), (219, false), (198, false), (279, true), (171, false)] else
  []

noncomputable def databaseLRRLRRRRL (i : Nat) : Clause :=
  bif i.blt 2793 then databaseLRRLRRRRLL i else databaseLRRLRRRRLR i

noncomputable def databaseLRRLRRRRRL (i : Nat) : Clause :=
  bif i == 2800 then [(47, true), (260, true), (219, false)] else
  bif i == 2801 then [(201, true), (36, true), (34, true), (38, true), (41, false), (32, true), (39, false)] else
  bif i == 2802 then [(200, true), (34, true), (38, true), (41, false), (42, false), (32, true), (39, false), (47, false)] else
  bif i == 2803 then [(33, false), (195, true), (36, false), (29, false), (38, true), (41, false), (42, false), (227, true), (232, true), (39, false), (47, false), (25, false)] else
  bif i == 2804 then [(200, true), (34, true), (222, false), (38, true), (217, false), (42, false), (232, true), (32, true), (193, false), (47, false)] else
  bif i == 2805 then [(91, true), (18, false), (24, false)] else
  []

noncomputable def databaseLRRLRRRRRR (i : Nat) : Clause :=
  bif i == 2806 then [(132, true), (23, true), (18, false)] else
  bif i == 2807 then [(64, true), (15, false), (76, false), (12, true), (16, false), (13, false), (11, false), (85, true), (118, true)] else
  bif i == 2808 then [(7, false), (80, true), (15, false), (76, false), (12, true), (16, false), (13, false), (19, false)] else
  bif i == 2809 then [(129, true), (65, true), (24, true), (8, false), (6, false), (10, false), (13, false), (22, true), (18, false), (15, false), (20, false)] else
  bif i == 2810 then [(208, true), (171, false), (173, false), (25, false), (21, false)] else
  bif i == 2811 then [(92, true), (9, false), (3, false), (64, false), (15, false), (20, false)] else
  bif i == 2812 then [(110, false), (13, true), (19, false), (29, false), (142, true), (9, false)] else
  []

noncomputable def databaseLRRLRRRRR (i : Nat) : Clause :=
  bif i.blt 2806 then databaseLRRLRRRRRL i else databaseLRRLRRRRRR i

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i.blt 2800 then databaseLRRLRRRRL i else databaseLRRLRRRRR i

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  bif i.blt 2787 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  bif i.blt 2762 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  bif i.blt 2712 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  bif i.blt 2612 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLLLL (i : Nat) : Clause :=
  bif i == 2813 then [(8, true), (70, true), (93, true), (19, false), (12, true), (15, false), (3, false), (20, false)] else
  bif i == 2814 then [(93, true), (16, false), (19, false), (5, true), (6, false), (15, false), (21, false), (9, false), (3, false), (10, false), (20, false)] else
  bif i == 2815 then [(13, true), (29, false), (141, true), (19, false), (9, false)] else
  bif i == 2816 then [(132, true), (21, false), (120, false)] else
  bif i == 2817 then [(8, true), (70, true), (12, true), (15, false), (76, false), (16, false), (19, false), (85, true), (13, false)] else
  bif i == 2818 then [(84, true), (64, true), (21, false), (69, false), (12, true), (16, false), (78, false)] else
  []

noncomputable def databaseLRRRLLLLLR (i : Nat) : Clause :=
  bif i == 2819 then [(74, false), (21, false), (69, false), (12, true), (16, false), (93, true)] else
  bif i == 2820 then [(34, false), (18, false), (42, false), (46, false), (171, true), (40, false)] else
  bif i == 2821 then [(16, false), (93, true), (134, false), (107, false), (9, true), (26, false), (36, false), (69, false), (46, false), (21, false), (78, false)] else
  bif i == 2822 then [(25, false), (19, true), (9, true), (26, false), (22, true), (28, true), (125, false), (36, false), (38, false), (33, false), (69, false), (180, true), (30, false), (29, false), (46, false), (169, true), (173, false), (21, false), (13, false)] else
  bif i == 2823 then [(15, true), (11, false), (103, true), (114, true), (20, false), (16, false), (8, false), (12, false)] else
  bif i == 2824 then [(102, true), (16, false), (12, false), (13, false)] else
  []

noncomputable def databaseLRRRLLLLL (i : Nat) : Clause :=
  bif i.blt 2819 then databaseLRRRLLLLLL i else databaseLRRRLLLLLR i

noncomputable def databaseLRRRLLLLRL (i : Nat) : Clause :=
  bif i == 2825 then [(128, true), (19, false), (24, true), (16, false), (13, false)] else
  bif i == 2826 then [(133, true), (118, false), (120, false), (24, true), (16, false), (13, false)] else
  bif i == 2827 then [(69, false), (21, false), (10, true), (15, false), (16, false), (18, false), (93, true), (79, false)] else
  bif i == 2828 then [(11, false), (7, false), (8, false), (19, false), (14, false), (15, false), (93, true), (79, false), (2, false)] else
  bif i == 2829 then [(79, true), (10, true), (18, false), (21, false), (15, false)] else
  bif i == 2830 then [(6, false), (65, true), (9, false), (1, true), (8, false), (7, false)] else
  []

noncomputable def databaseLRRRLLLLRR (i : Nat) : Clause :=
  bif i == 2831 then [(114, true), (110, false), (18, true), (19, false), (16, true), (21, false), (15, false)] else
  bif i == 2832 then [(18, true), (114, true), (19, false), (16, true), (21, false), (15, false)] else
  bif i == 2833 then [(64, true), (11, false), (1, true), (8, false), (14, false)] else
  bif i == 2834 then [(259, true), (42, true)] else
  bif i == 2835 then [(251, true), (199, true), (260, true), (23, false), (14, false), (42, true)] else
  bif i == 2836 then [(231, true), (252, true), (42, true)] else
  bif i == 2837 then [(200, true), (177, true), (33, true), (31, true), (32, true), (23, false), (49, false), (38, true), (44, false), (39, false)] else
  []

noncomputable def databaseLRRRLLLLR (i : Nat) : Clause :=
  bif i.blt 2831 then databaseLRRRLLLLRL i else databaseLRRRLLLLRR i

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  bif i.blt 2825 then databaseLRRRLLLLL i else databaseLRRRLLLLR i

noncomputable def databaseLRRRLLLRLL (i : Nat) : Clause :=
  bif i == 2838 then [(141, true), (16, true), (13, true), (76, true)] else
  bif i == 2839 then [(14, true), (7, false), (109, false), (13, true), (11, false), (142, true), (23, false)] else
  bif i == 2840 then [(33, true), (173, true), (34, true), (49, false), (44, false), (38, true), (39, false), (217, true), (47, false), (46, false), (227, true), (42, false), (210, true)] else
  bif i == 2841 then [(173, true), (34, true), (49, false), (44, false), (45, false), (38, true), (39, false), (217, true), (47, false), (46, false), (227, true), (42, false), (175, false), (210, true)] else
  bif i == 2842 then [(33, false), (176, false), (34, true), (41, false), (45, false), (38, true), (39, false), (42, false), (210, true)] else
  bif i == 2843 then [(170, false), (185, false), (181, true), (217, true), (47, false), (46, false), (227, true), (42, false), (176, false), (29, true), (210, true)] else
  []

noncomputable def databaseLRRRLLLRLR (i : Nat) : Clause :=
  bif i == 2844 then [(200, true), (28, false), (34, true), (40, false), (41, false), (44, false), (38, true), (39, false), (47, false), (42, false)] else
  bif i == 2845 then [(259, true), (176, false), (171, true), (29, true), (18, false), (210, true)] else
  bif i == 2846 then [(185, false), (28, false), (36, false), (42, false), (46, false), (219, true), (200, true), (279, true)] else
  bif i == 2847 then [(168, true), (42, false), (46, false), (34, true), (219, true), (200, true), (209, true), (29, true), (279, true)] else
  bif i == 2848 then [(42, false), (46, false), (34, true), (219, true), (209, true), (176, false), (29, true), (279, true)] else
  bif i == 2849 then [(170, false), (46, false), (34, true), (219, true), (209, true), (176, false), (169, true), (29, true), (279, true)] else
  []

noncomputable def databaseLRRRLLLRL (i : Nat) : Clause :=
  bif i.blt 2844 then databaseLRRRLLLRLL i else databaseLRRRLLLRLR i

noncomputable def databaseLRRRLLLRRL (i : Nat) : Clause :=
  bif i == 2850 then [(33, false), (27, false), (42, true), (46, false), (198, false), (219, true), (179, false), (29, true), (279, true)] else
  bif i == 2851 then [(46, false), (34, true), (219, true), (209, true), (176, false), (169, true), (29, true), (279, true)] else
  bif i == 2852 then [(260, true), (42, true), (251, false)] else
  bif i == 2853 then [(168, true), (33, false), (32, false), (36, false), (225, true), (219, true)] else
  bif i == 2854 then [(42, true), (251, false), (34, true), (219, true), (176, false), (279, true)] else
  bif i == 2855 then [(180, false), (38, true), (42, false), (46, true), (198, false), (209, true), (279, true)] else
  []

noncomputable def databaseLRRRLLLRRR (i : Nat) : Clause :=
  bif i == 2856 then [(199, true), (168, true), (225, true), (36, false), (38, true), (34, true), (219, true)] else
  bif i == 2857 then [(34, true), (219, true), (209, true), (176, false), (169, true), (29, true), (279, true)] else
  bif i == 2858 then [(199, false), (34, false), (40, false), (209, true), (176, false), (18, false), (279, true)] else
  bif i == 2859 then [(38, true), (180, true), (28, false), (199, true), (34, false), (40, false), (29, true)] else
  bif i == 2860 then [(38, false), (27, false), (222, false), (199, true), (34, false), (40, false), (41, false), (39, false), (279, true)] else
  bif i == 2861 then [(168, true), (42, true), (199, true), (34, false), (40, false), (41, false), (39, false), (29, true), (279, true)] else
  bif i == 2862 then [(198, true), (36, false), (34, false), (40, false)] else
  []

noncomputable def databaseLRRRLLLRR (i : Nat) : Clause :=
  bif i.blt 2856 then databaseLRRRLLLRRL i else databaseLRRRLLLRRR i

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i.blt 2850 then databaseLRRRLLLRL i else databaseLRRRLLLRR i

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 2838 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRLLL (i : Nat) : Clause :=
  bif i == 2863 then [(42, true), (181, true), (199, true), (34, false), (219, true), (176, false), (171, true), (29, true), (279, true)] else
  bif i == 2864 then [(219, true), (176, false), (171, true), (29, true), (18, false), (279, true)] else
  bif i == 2865 then [(40, false), (222, false), (27, false), (28, false), (180, true), (199, true), (34, false), (219, false), (179, false), (29, true), (279, true)] else
  bif i == 2866 then [(46, true), (41, false), (39, false), (261, true), (42, true), (219, false)] else
  bif i == 2867 then [(261, true), (40, true), (42, true), (27, false), (28, false), (180, true), (36, false), (199, true), (34, false), (219, false), (29, true)] else
  bif i == 2868 then [(41, true), (44, true), (31, false), (37, false), (33, false), (40, true), (42, true), (27, false), (34, false), (234, true)] else
  []

noncomputable def databaseLRRRLLRLLR (i : Nat) : Clause :=
  bif i == 2869 then [(180, true), (199, true), (34, false), (219, false), (176, false), (29, true), (18, false), (279, true)] else
  bif i == 2870 then [(45, true), (41, false), (39, false), (225, true), (42, true), (180, false), (279, true)] else
  bif i == 2871 then [(260, true), (39, false), (42, true), (219, false)] else
  bif i == 2872 then [(44, true), (28, false), (198, true), (42, true), (261, true), (219, false)] else
  bif i == 2873 then [(42, true), (40, true), (180, false), (36, false), (34, false), (219, false), (169, true), (29, true), (279, true)] else
  bif i == 2874 then [(198, true), (42, false), (40, true), (261, true), (34, false), (219, false)] else
  []

noncomputable def databaseLRRRLLRLL (i : Nat) : Clause :=
  bif i.blt 2869 then databaseLRRRLLRLLL i else databaseLRRRLLRLLR i

noncomputable def databaseLRRRLLRLRL (i : Nat) : Clause :=
  bif i == 2875 then [(40, true), (180, false), (199, true), (34, false), (219, false), (169, true), (29, true), (279, true)] else
  bif i == 2876 then [(42, false), (47, false), (40, false), (36, false), (199, true), (34, false)] else
  bif i == 2877 then [(199, true), (34, false), (219, false), (176, false), (169, true), (29, true), (18, false), (279, true)] else
  bif i == 2878 then [(34, false), (219, false), (209, true), (176, false), (169, true), (29, true), (18, false), (279, true)] else
  bif i == 2879 then [(260, true), (217, false), (42, true), (219, false)] else
  bif i == 2880 then [(198, true), (27, false), (186, false), (279, true)] else
  []

noncomputable def databaseLRRRLLRLRR (i : Nat) : Clause :=
  bif i == 2881 then [(40, true), (27, false), (174, true), (42, true), (34, true), (219, false), (179, false), (279, true)] else
  bif i == 2882 then [(199, true), (193, false), (27, false), (28, false), (174, true), (42, true), (34, true), (219, false), (176, false), (279, true)] else
  bif i == 2883 then [(260, true), (42, true), (219, false)] else
  bif i == 2884 then [(180, true), (42, true), (34, true), (219, false), (176, false), (29, true), (279, true)] else
  bif i == 2885 then [(42, true), (34, true), (219, false), (176, false), (169, true), (29, true), (279, true)] else
  bif i == 2886 then [(198, true), (193, true), (261, true), (26, false), (28, false), (42, false), (219, false), (176, false), (279, true)] else
  bif i == 2887 then [(193, true), (26, false), (170, false), (28, false), (42, false), (219, false), (209, true), (176, false), (29, true), (279, true)] else
  []

noncomputable def databaseLRRRLLRLR (i : Nat) : Clause :=
  bif i.blt 2881 then databaseLRRRLLRLRL i else databaseLRRRLLRLRR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i.blt 2875 then databaseLRRRLLRLL i else databaseLRRRLLRLR i

noncomputable def databaseLRRRLLRRLL (i : Nat) : Clause :=
  bif i == 2888 then [(27, true), (42, false), (184, false), (219, false), (209, true), (176, false), (171, true), (29, true), (279, true)] else
  bif i == 2889 then [(180, false), (193, false), (27, false), (42, false), (184, false), (219, false), (209, true), (279, true)] else
  bif i == 2890 then [(44, true), (33, false), (38, false), (260, true), (28, false), (219, false)] else
  bif i == 2891 then [(38, false), (260, true), (28, false), (26, false), (27, false), (42, false), (34, true), (219, false), (200, true), (279, true)] else
  bif i == 2892 then [(217, false), (33, false), (35, false), (227, true), (47, false), (260, true), (27, false)] else
  bif i == 2893 then [(217, true), (189, true), (260, true), (174, true), (219, false)] else
  []

noncomputable def databaseLRRRLLRRLR (i : Nat) : Clause :=
  bif i == 2894 then [(260, true), (28, false), (26, false), (174, true), (188, true), (27, false), (42, false), (34, true), (219, false), (200, true), (279, true)] else
  bif i == 2895 then [(35, false), (217, false), (33, false), (32, false), (192, true), (199, true), (28, false), (261, true), (27, false), (42, false), (219, false), (279, true)] else
  bif i == 2896 then [(217, false), (33, false), (32, false), (199, true), (28, false), (26, false), (261, true), (27, false), (42, false), (184, false), (219, false), (279, true)] else
  bif i == 2897 then [(189, false), (252, true), (224, false), (40, false), (33, false), (199, true), (28, false), (261, true), (42, false), (184, false), (219, false)] else
  bif i == 2898 then [(28, false), (26, false), (174, true), (177, true), (193, false), (27, false), (42, false), (34, true), (219, false), (200, true), (179, false), (279, true)] else
  bif i == 2899 then [(193, false), (27, false), (42, false), (34, true), (219, false), (209, true), (176, false), (29, true), (279, true)] else
  []

noncomputable def databaseLRRRLLRRL (i : Nat) : Clause :=
  bif i.blt 2894 then databaseLRRRLLRRLL i else databaseLRRRLLRRLR i

noncomputable def databaseLRRRLLRRRL (i : Nat) : Clause :=
  bif i == 2900 then [(27, false), (42, false), (279, true), (34, true), (219, false), (209, true), (176, false), (29, true)] else
  bif i == 2901 then [(176, false), (171, true), (29, true), (18, false), (279, true)] else
  bif i == 2902 then [(193, true), (27, false), (279, true)] else
  bif i == 2903 then [(199, true), (261, true), (38, true), (35, false), (36, false), (193, false), (262, true), (34, true), (42, false), (219, false), (173, true)] else
  bif i == 2904 then [(179, false), (189, true), (27, false), (34, true), (42, false), (219, false), (173, true), (174, true), (279, true)] else
  bif i == 2905 then [(260, true), (39, true), (189, true), (219, false), (174, true)] else
  []

noncomputable def databaseLRRRLLRRRR (i : Nat) : Clause :=
  bif i == 2906 then [(261, true), (220, false), (39, true), (35, false), (36, false), (173, true)] else
  bif i == 2907 then [(41, false), (47, true), (220, false), (36, false), (262, true), (31, false)] else
  bif i == 2908 then [(218, false), (47, true), (39, true), (33, false), (262, true), (27, false), (42, false)] else
  bif i == 2909 then [(220, false), (39, true), (33, false), (28, false), (35, false), (36, false), (27, false), (42, false), (173, true), (279, true)] else
  bif i == 2910 then [(189, true), (27, false), (34, true), (42, false), (219, false), (176, true), (29, true), (279, true)] else
  bif i == 2911 then [(38, true), (231, false), (46, true), (189, false), (184, false), (42, false), (186, false), (279, true)] else
  bif i == 2912 then [(47, true), (41, false), (36, false), (39, true), (189, false), (193, false), (198, false), (34, true), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  []

noncomputable def databaseLRRRLLRRR (i : Nat) : Clause :=
  bif i.blt 2906 then databaseLRRRLLRRRL i else databaseLRRRLLRRRR i

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i.blt 2900 then databaseLRRRLLRRL i else databaseLRRRLLRRR i

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 2888 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 2863 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLLLL (i : Nat) : Clause :=
  bif i == 2913 then [(41, false), (36, false), (39, true), (189, false), (193, false), (198, false), (34, true), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2914 then [(47, false), (38, false), (41, true), (36, false), (39, true), (189, false), (34, true), (42, false), (175, false), (279, true)] else
  bif i == 2915 then [(38, false), (41, true), (36, false), (39, true), (189, false), (198, false), (27, false), (34, true), (42, false), (175, false), (279, true)] else
  bif i == 2916 then [(36, false), (39, true), (189, false), (27, false), (34, true), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2917 then [(41, true), (36, true), (39, true), (27, false), (184, false), (42, false), (173, true), (279, true)] else
  bif i == 2918 then [(200, true), (47, false), (190, false), (184, false), (42, false), (186, false)] else
  []

noncomputable def databaseLRRRLRLLLR (i : Nat) : Clause :=
  bif i == 2919 then [(47, false), (190, false), (38, false), (41, false), (184, false), (42, false), (219, false), (186, false), (175, false), (279, true)] else
  bif i == 2920 then [(38, false), (41, false), (36, true), (39, true), (27, false), (34, true), (42, false), (219, false), (186, false), (175, false), (279, true)] else
  bif i == 2921 then [(47, true), (46, false), (191, false), (199, false), (39, true), (42, false), (219, false), (186, false), (29, true), (279, true)] else
  bif i == 2922 then [(39, true), (189, false), (27, false), (34, true), (42, false), (219, false), (173, true), (29, true), (279, true)] else
  bif i == 2923 then [(38, true), (47, false), (36, true), (39, false), (189, false), (27, false), (184, false), (42, false), (196, true), (219, false), (31, false), (175, false), (279, true)] else
  bif i == 2924 then [(47, false), (36, true), (39, false), (189, false), (27, false), (184, false), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  []

noncomputable def databaseLRRRLRLLL (i : Nat) : Clause :=
  bif i.blt 2919 then databaseLRRRLRLLLL i else databaseLRRRLRLLLR i

noncomputable def databaseLRRRLRLLRL (i : Nat) : Clause :=
  bif i == 2925 then [(36, true), (39, false), (189, false), (27, false), (184, false), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2926 then [(179, true), (33, true), (175, false), (279, true)] else
  bif i == 2927 then [(27, false), (34, true), (42, false), (219, false), (176, true), (29, true), (279, true)] else
  bif i == 2928 then [(39, false), (36, false), (179, false), (26, false), (34, true), (42, false), (219, false), (30, false), (279, true)] else
  bif i == 2929 then [(260, true), (39, true), (36, false), (34, true), (42, false), (219, false), (173, true), (174, true), (175, false), (279, true)] else
  bif i == 2930 then [(47, false), (199, true), (39, true), (36, false), (179, false), (184, false), (42, false), (219, false), (173, true), (279, true)] else
  []

noncomputable def databaseLRRRLRLLRR (i : Nat) : Clause :=
  bif i == 2931 then [(35, false), (47, true), (39, true), (36, false), (262, true), (179, false), (26, false), (219, false), (173, true), (279, true)] else
  bif i == 2932 then [(36, false), (262, true), (179, false), (26, false), (34, true), (42, false), (219, false), (173, true), (174, true), (175, false), (279, true)] else
  bif i == 2933 then [(34, true), (42, false), (219, false), (176, true), (171, true), (29, true), (279, true)] else
  bif i == 2934 then [(39, false), (260, true), (36, true), (27, false), (28, false), (200, true), (34, false), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2935 then [(36, true), (27, false), (28, false), (179, false), (34, false), (42, false), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2936 then [(260, true), (192, true), (39, true), (28, false), (34, false), (219, false), (31, false)] else
  bif i == 2937 then [(189, false), (39, true), (36, false), (261, true), (28, false), (179, false), (34, false), (42, false), (219, false), (173, true), (279, true)] else
  []

noncomputable def databaseLRRRLRLLR (i : Nat) : Clause :=
  bif i.blt 2931 then databaseLRRRLRLLRL i else databaseLRRRLRLLRR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i.blt 2925 then databaseLRRRLRLLL i else databaseLRRRLRLLR i

noncomputable def databaseLRRRLRLRLL (i : Nat) : Clause :=
  bif i == 2938 then [(39, true), (36, false), (27, false), (28, false), (179, false), (34, false), (42, false), (219, false), (173, true), (174, true), (279, true)] else
  bif i == 2939 then [(42, false), (219, false), (171, true), (29, true), (18, false), (279, true)] else
  bif i == 2940 then [(36, false), (168, true), (34, false), (39, false), (208, true), (30, false), (175, false), (279, true)] else
  bif i == 2941 then [(168, true), (34, false), (39, false), (208, true), (222, false), (219, false), (30, false), (175, false), (279, true)] else
  bif i == 2942 then [(28, false), (261, true), (36, false), (199, true), (26, false), (34, false), (39, false), (42, true), (219, false), (173, true)] else
  bif i == 2943 then [(34, false), (39, false), (42, true), (219, false), (173, true), (171, true), (175, false), (279, true)] else
  []

noncomputable def databaseLRRRLRLRLR (i : Nat) : Clause :=
  bif i == 2944 then [(38, true), (33, false), (194, true), (39, false), (31, false)] else
  bif i == 2945 then [(168, false), (34, true), (39, false), (42, true), (219, false), (186, false), (30, false), (31, false), (171, true), (175, false), (279, true)] else
  bif i == 2946 then [(199, true), (27, false), (34, true), (39, false), (30, false), (279, true)] else
  bif i == 2947 then [(39, false), (42, true), (219, false), (173, true), (171, true), (29, true), (279, true)] else
  bif i == 2948 then [(38, false), (32, false), (28, false), (33, false), (26, false), (261, true), (42, true), (219, false)] else
  bif i == 2949 then [(38, true), (36, true), (261, true), (39, true), (195, true), (42, true), (219, false), (30, false)] else
  []

noncomputable def databaseLRRRLRLRL (i : Nat) : Clause :=
  bif i.blt 2944 then databaseLRRRLRLRLL i else databaseLRRRLRLRLR i

noncomputable def databaseLRRRLRLRRL (i : Nat) : Clause :=
  bif i == 2950 then [(36, true), (199, false), (39, true), (195, true), (42, true), (219, false), (30, false), (175, false), (279, true)] else
  bif i == 2951 then [(199, false), (184, false), (39, true), (42, true), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2952 then [(261, true), (35, false), (36, false), (39, true), (42, true), (219, false), (173, true)] else
  bif i == 2953 then [(40, false), (225, true), (28, false), (35, false), (32, false), (36, false), (30, false)] else
  bif i == 2954 then [(17, false), (70, true), (44, false), (47, false), (27, false), (26, false), (35, false), (37, false)] else
  bif i == 2955 then [(76, true), (10, false), (14, false), (13, false)] else
  []

noncomputable def databaseLRRRLRLRRR (i : Nat) : Clause :=
  bif i == 2956 then [(113, false), (122, false), (23, true), (44, false), (125, false), (33, false)] else
  bif i == 2957 then [(233, true), (27, false), (28, false), (26, false), (218, true), (33, false), (262, true), (35, false), (37, false), (32, false), (36, false), (42, true), (219, false), (173, true), (18, false)] else
  bif i == 2958 then [(38, true), (34, true), (39, true), (42, true), (219, false), (173, true), (175, false), (18, false), (279, true)] else
  bif i == 2959 then [(220, false), (28, false), (44, true), (33, false), (262, true), (38, false), (42, true)] else
  bif i == 2960 then [(28, false), (44, true), (33, false), (262, true), (37, false), (38, false), (36, false), (39, true), (42, true), (219, false), (31, false)] else
  bif i == 2961 then [(27, false), (26, false), (37, false), (38, false), (34, true), (39, true), (42, true), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2962 then [(32, true), (179, false), (199, true), (184, false), (39, true), (42, true), (219, false), (173, true), (279, true)] else
  []

noncomputable def databaseLRRRLRLRR (i : Nat) : Clause :=
  bif i.blt 2956 then databaseLRRRLRLRRL i else databaseLRRRLRLRRR i

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i.blt 2950 then databaseLRRRLRLRL i else databaseLRRRLRLRR i

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 2938 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRLLL (i : Nat) : Clause :=
  bif i == 2963 then [(33, true), (38, false), (199, true), (34, true), (279, true)] else
  bif i == 2964 then [(206, true), (32, false), (38, false), (186, false), (279, true)] else
  bif i == 2965 then [(28, true), (37, false), (38, false), (34, true), (39, true), (42, true), (219, false), (173, true), (171, true), (175, false), (279, true)] else
  bif i == 2966 then [(206, true), (38, false), (186, false), (279, true)] else
  bif i == 2967 then [(32, true), (184, false), (39, true), (42, true), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2968 then [(37, false), (38, false), (34, true), (39, true), (42, true), (219, false), (173, true), (174, true), (171, true), (175, false), (279, true)] else
  []

noncomputable def databaseLRRRLRRLLR (i : Nat) : Clause :=
  bif i == 2969 then [(34, true), (39, true), (42, true), (219, false), (173, true), (174, true), (171, true), (175, false), (18, false), (279, true)] else
  bif i == 2970 then [(32, false), (34, false), (39, true), (42, true), (219, false), (173, true), (175, false), (279, true)] else
  bif i == 2971 then [(179, false), (32, true), (34, false), (39, true), (208, true), (222, false), (31, false), (279, true)] else
  bif i == 2972 then [(37, false), (36, false), (38, false), (28, false), (262, true), (33, false), (34, false), (39, true), (42, true), (219, false), (31, false)] else
  bif i == 2973 then [(36, false), (35, true), (38, false), (28, false), (262, true), (33, false), (34, false), (39, true), (42, true), (219, false), (173, true), (279, true)] else
  bif i == 2974 then [(36, true), (39, true), (195, true), (42, true), (219, false), (30, false), (175, false), (279, true)] else
  []

noncomputable def databaseLRRRLRRLL (i : Nat) : Clause :=
  bif i.blt 2969 then databaseLRRRLRRLLL i else databaseLRRRLRRLLR i

noncomputable def databaseLRRRLRRLRL (i : Nat) : Clause :=
  bif i == 2975 then [(38, false), (36, false), (27, false), (28, false), (262, true), (33, false), (34, false), (39, true), (42, true), (219, false), (173, true), (279, true)] else
  bif i == 2976 then [(219, false), (171, true), (29, true), (18, false), (279, true)] else
  bif i == 2977 then [(36, false), (38, true), (42, true), (34, false), (40, false), (41, false), (39, false), (186, false), (30, false), (31, false), (175, false), (279, true)] else
  bif i == 2978 then [(208, true), (36, true), (38, true), (41, false), (39, false), (186, false), (175, false), (279, true)] else
  bif i == 2979 then [(38, true), (42, true), (34, false), (40, false), (41, false), (39, false), (186, false), (30, false), (31, false), (175, false), (279, true)] else
  bif i == 2980 then [(260, true), (38, false), (42, true), (219, true)] else
  []

noncomputable def databaseLRRRLRRLRR (i : Nat) : Clause :=
  bif i == 2981 then [(36, true), (190, true), (208, true), (38, false), (175, false), (279, true)] else
  bif i == 2982 then [(42, true), (34, false), (219, true), (186, false), (30, false), (31, false), (175, false), (279, true)] else
  bif i == 2983 then [(34, false), (171, true), (29, true), (18, false), (279, true)] else
  bif i == 2984 then [(36, false), (260, true), (42, false), (34, true), (39, false), (217, true), (30, false), (31, false), (175, false), (279, true)] else
  bif i == 2985 then [(259, true), (38, true), (42, false), (34, true), (39, false), (217, true), (173, true), (175, false), (210, true)] else
  bif i == 2986 then [(260, true), (209, true), (38, true), (42, false), (34, true), (39, false), (217, true), (186, false), (30, false), (31, false), (175, false), (18, false), (279, true)] else
  bif i == 2987 then [(42, false), (34, true), (219, true), (173, true), (175, false), (18, false), (279, true)] else
  []

noncomputable def databaseLRRRLRRLR (i : Nat) : Clause :=
  bif i.blt 2981 then databaseLRRRLRRLRL i else databaseLRRRLRRLRR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i.blt 2975 then databaseLRRRLRRLL i else databaseLRRRLRRLR i

noncomputable def databaseLRRRLRRRLL (i : Nat) : Clause :=
  bif i == 2988 then [(199, true), (38, true), (34, true), (39, false), (186, false), (31, false)] else
  bif i == 2989 then [(208, true), (199, false), (38, true), (41, false), (39, false), (186, false), (29, true), (279, true)] else
  bif i == 2990 then [(38, true), (42, true), (34, true), (40, false), (41, false), (39, false), (186, false), (30, false), (31, false), (29, true), (279, true)] else
  bif i == 2991 then [(179, true), (36, false), (39, false), (29, true), (279, true)] else
  bif i == 2992 then [(171, true), (29, true), (18, false), (279, true)] else
  bif i == 2993 then [(38, false), (219, true), (39, false), (180, false), (279, true)] else
  []

noncomputable def databaseLRRRLRRRLR (i : Nat) : Clause :=
  bif i == 2994 then [(42, true), (198, false), (41, false), (171, false), (29, true), (279, true)] else
  bif i == 2995 then [(46, true), (42, false), (38, true), (180, false), (279, true)] else
  bif i == 2996 then [(36, false), (219, true), (39, false), (171, false), (29, true), (279, true)] else
  bif i == 2997 then [(219, true), (39, false), (171, false), (29, true), (279, true)] else
  bif i == 2998 then [(198, false), (42, false), (41, false), (219, false), (39, false), (180, false), (171, false), (279, true)] else
  bif i == 2999 then [(42, false), (41, false), (174, true), (219, false), (39, false), (180, false), (171, false), (279, true)] else
  bif i == 3000 then [(41, false), (39, false), (171, false), (29, true), (279, true)] else
  []

noncomputable def databaseLRRRLRRRL (i : Nat) : Clause :=
  bif i.blt 2994 then databaseLRRRLRRRLL i else databaseLRRRLRRRLR i

noncomputable def databaseLRRRLRRRRL (i : Nat) : Clause :=
  bif i == 3001 then [(208, true), (193, false), (171, false), (29, true)] else
  bif i == 3002 then [(39, false), (171, false), (29, true), (279, true)] else
  bif i == 3003 then [(260, true), (174, true), (199, true), (39, true)] else
  bif i == 3004 then [(29, true), (18, false), (279, true)] else
  bif i == 3005 then [(35, false), (37, false), (38, false), (174, true), (33, false), (32, false), (39, true), (261, true), (29, false)] else
  bif i == 3006 then [(208, true), (36, false), (180, false), (39, true), (261, true), (171, false), (29, false)] else
  []

noncomputable def databaseLRRRLRRRRR (i : Nat) : Clause :=
  bif i == 3007 then [(180, false), (39, true), (171, false), (29, false), (279, true)] else
  bif i == 3008 then [(260, true), (174, true), (173, true), (39, true), (171, false), (279, true)] else
  bif i == 3009 then [(217, true), (194, true), (36, false), (199, true), (30, false), (31, false), (219, false), (261, true), (29, false)] else
  bif i == 3010 then [(47, false), (217, false), (198, false), (173, true), (39, true), (171, false), (279, true)] else
  bif i == 3011 then [(39, true), (171, false), (29, false), (279, true)] else
  bif i == 3012 then [(40, true), (47, true), (41, true), (38, false), (31, false), (36, false), (261, true)] else
  bif i == 3013 then [(47, true), (41, true), (38, false), (199, true), (30, false), (31, false), (219, false), (36, false), (39, false), (261, true)] else
  []

noncomputable def databaseLRRRLRRRR (i : Nat) : Clause :=
  bif i.blt 3007 then databaseLRRRLRRRRL i else databaseLRRRLRRRRR i

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i.blt 3001 then databaseLRRRLRRRL i else databaseLRRRLRRRR i

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 2988 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 2963 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 2913 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLLLL (i : Nat) : Clause :=
  bif i == 3014 then [(40, false), (47, false), (38, false), (199, true), (30, false), (31, false), (36, false), (39, false), (261, true), (29, false)] else
  bif i == 3015 then [(38, false), (199, true), (30, false), (217, false), (31, false), (219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3016 then [(47, false), (35, false), (38, true), (199, true), (30, false), (31, false), (219, false), (36, false), (39, false), (261, true)] else
  bif i == 3017 then [(41, false), (47, true), (198, false), (219, false), (36, false), (171, false), (279, true)] else
  bif i == 3018 then [(226, false), (41, true), (47, true), (35, false), (37, false), (34, false), (30, false), (219, false), (261, true)] else
  bif i == 3019 then [(41, true), (47, true), (261, true), (35, false), (37, false), (34, false), (30, false), (219, false)] else
  []

noncomputable def databaseLRRRRLLLLR (i : Nat) : Clause :=
  bif i == 3020 then [(199, true), (173, true), (217, false), (31, false), (219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3021 then [(173, true), (217, false), (31, false), (219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3022 then [(38, true), (47, false), (180, false), (219, false), (279, true)] else
  bif i == 3023 then [(42, true), (38, false), (180, false), (31, false), (219, false), (36, false), (39, false), (261, true), (279, true)] else
  bif i == 3024 then [(47, false), (180, false), (217, false), (31, false), (219, false), (36, false), (39, false), (261, true), (279, true)] else
  bif i == 3025 then [(180, false), (217, false), (279, true), (31, false), (219, false), (36, false), (39, false), (261, true)] else
  []

noncomputable def databaseLRRRRLLLL (i : Nat) : Clause :=
  bif i.blt 3020 then databaseLRRRRLLLLL i else databaseLRRRRLLLLR i

noncomputable def databaseLRRRRLLLRL (i : Nat) : Clause :=
  bif i == 3026 then [(217, false), (31, false), (219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3027 then [(31, false), (219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3028 then [(208, true), (31, true), (36, false), (193, false), (171, false)] else
  bif i == 3029 then [(219, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3030 then [(42, false), (47, false), (31, true), (38, true), (180, false), (217, true), (36, false), (39, false), (171, false), (279, true)] else
  bif i == 3031 then [(42, true), (38, true), (180, false), (41, false), (39, false), (29, false), (279, true)] else
  []

noncomputable def databaseLRRRRLLLRR (i : Nat) : Clause :=
  bif i == 3032 then [(47, true), (180, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3033 then [(180, false), (36, false), (171, false), (29, false), (279, true)] else
  bif i == 3034 then [(42, false), (47, false), (38, true), (251, false), (30, false), (217, true), (36, false), (39, false), (179, false), (279, true)] else
  bif i == 3035 then [(42, true), (38, true), (232, true), (251, false), (186, false), (30, false), (40, false), (179, false), (279, true)] else
  bif i == 3036 then [(38, true), (46, true), (186, false), (30, false), (198, false), (217, true), (36, false), (39, false), (171, false), (279, true)] else
  bif i == 3037 then [(36, false), (171, false), (29, false), (279, true)] else
  bif i == 3038 then [(42, true), (38, false), (260, true)] else
  []

noncomputable def databaseLRRRRLLLR (i : Nat) : Clause :=
  bif i.blt 3032 then databaseLRRRRLLLRL i else databaseLRRRRLLLRR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i.blt 3026 then databaseLRRRRLLLL i else databaseLRRRRLLLR i

noncomputable def databaseLRRRRLLRLL (i : Nat) : Clause :=
  bif i == 3039 then [(38, false), (260, true), (39, false)] else
  bif i == 3040 then [(219, false), (42, false), (171, false), (29, false), (279, true)] else
  bif i == 3041 then [(32, true), (47, false), (217, true), (171, false), (29, false), (279, true)] else
  bif i == 3042 then [(173, true), (32, false), (47, false), (217, true), (42, false), (38, true), (189, false), (171, false), (279, true)] else
  bif i == 3043 then [(47, false), (42, false), (171, false), (18, false), (279, true)] else
  bif i == 3044 then [(42, false), (171, false), (18, false), (279, true)] else
  []

noncomputable def databaseLRRRRLLRLR (i : Nat) : Clause :=
  bif i == 3045 then [(171, false), (18, false), (279, true)] else
  bif i == 3046 then [(260, true), (34, false), (42, true), (41, false), (39, false), (29, false)] else
  bif i == 3047 then [(251, true), (246, false), (44, false)] else
  bif i == 3048 then [(28, true), (45, false), (179, true), (200, true), (40, false), (36, true), (39, false), (191, false), (169, true)] else
  bif i == 3049 then [(224, true), (179, true), (200, true), (217, true), (36, true), (39, false), (38, true), (169, true)] else
  bif i == 3050 then [(28, false), (31, false), (32, false), (34, false), (200, true), (40, false), (36, true), (38, true)] else
  []

noncomputable def databaseLRRRRLLRL (i : Nat) : Clause :=
  bif i.blt 3045 then databaseLRRRRLLRLL i else databaseLRRRRLLRLR i

noncomputable def databaseLRRRRLLRRL (i : Nat) : Clause :=
  bif i == 3051 then [(200, true), (42, true), (217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3052 then [(28, true), (45, false), (34, true), (179, true), (201, true), (40, false), (36, true), (39, false), (191, false), (169, true)] else
  bif i == 3053 then [(42, true), (217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3054 then [(28, false), (45, false), (184, false), (179, true), (217, true), (36, true), (39, false), (38, true), (29, false), (279, true)] else
  bif i == 3055 then [(45, false), (179, true), (217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3056 then [(179, true), (260, true), (217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  []

noncomputable def databaseLRRRRLLRRR (i : Nat) : Clause :=
  bif i == 3057 then [(83, true), (7, true)] else
  bif i == 3058 then [(135, false), (104, false), (26, false), (28, false), (71, false), (40, false), (39, false), (29, false)] else
  bif i == 3059 then [(200, false), (217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3060 then [(217, true), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3061 then [(179, false), (40, false), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3062 then [(45, false), (34, true), (179, true), (40, false), (201, true), (36, true), (39, false), (191, false), (169, true), (279, true)] else
  bif i == 3063 then [(28, false), (175, true), (184, false), (179, true), (201, true), (36, true), (38, true), (29, false), (279, true)] else
  []

noncomputable def databaseLRRRRLLRR (i : Nat) : Clause :=
  bif i.blt 3057 then databaseLRRRRLLRRL i else databaseLRRRRLLRRR i

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i.blt 3051 then databaseLRRRRLLRL i else databaseLRRRRLLRR i

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 3039 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRLLL (i : Nat) : Clause :=
  bif i == 3064 then [(33, false), (28, true), (30, false), (184, false), (179, true), (201, true), (39, false), (191, false), (29, false)] else
  bif i == 3065 then [(185, false), (42, false), (219, false), (189, false), (38, true), (279, true)] else
  bif i == 3066 then [(175, false), (33, false), (42, false), (184, false), (179, true), (219, false), (36, true), (39, false), (38, true), (29, false), (279, true)] else
  bif i == 3067 then [(42, false), (34, true), (179, true), (219, false), (36, true), (39, false), (38, true), (29, false), (279, true)] else
  bif i == 3068 then [(34, true), (40, false), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3069 then [(184, false), (200, true), (42, true), (34, false), (179, true), (40, false), (228, true), (36, true), (39, false), (38, true), (169, true)] else
  []

noncomputable def databaseLRRRRLRLLR (i : Nat) : Clause :=
  bif i == 3070 then [(195, true), (33, false), (31, false), (36, true), (38, true), (29, false)] else
  bif i == 3071 then [(40, false), (36, true), (39, false), (38, true), (18, false), (279, true)] else
  bif i == 3072 then [(32, false), (28, false), (39, true), (40, true), (42, false), (34, true), (184, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3073 then [(261, true), (39, true), (40, true), (31, false), (36, false), (38, false)] else
  bif i == 3074 then [(193, true), (33, false), (31, false), (29, false)] else
  bif i == 3075 then [(39, true), (40, true), (42, false), (34, true), (33, false), (184, false), (179, true), (29, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRLRLL (i : Nat) : Clause :=
  bif i.blt 3070 then databaseLRRRRLRLLL i else databaseLRRRRLRLLR i

noncomputable def databaseLRRRRLRLRL (i : Nat) : Clause :=
  bif i == 3076 then [(199, true), (27, false), (40, true), (42, false), (193, false), (33, false), (184, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3077 then [(40, true), (42, false), (34, true), (33, false), (184, false), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3078 then [(168, true), (187, false), (261, true), (40, false), (42, false), (34, true), (198, false), (33, false), (179, true), (29, false), (36, false), (38, false), (279, true)] else
  bif i == 3079 then [(41, false), (37, false), (261, true), (40, false), (219, false), (33, false), (31, false), (29, false), (36, false)] else
  bif i == 3080 then [(37, false), (39, true), (24, true), (30, false), (261, true), (44, true), (40, false), (219, false), (33, false), (179, true), (169, true), (29, false), (18, false), (36, false), (38, false)] else
  bif i == 3081 then [(260, true), (190, true), (39, true), (173, true), (231, false), (219, false), (26, false)] else
  []

noncomputable def databaseLRRRRLRLRR (i : Nat) : Clause :=
  bif i == 3082 then [(187, false), (199, false), (40, false), (42, false), (34, true), (198, false), (33, false), (195, true), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3083 then [(39, true), (126, false), (23, true), (175, false), (189, false), (261, true), (136, true), (40, false), (42, false), (34, true), (198, false), (33, false), (179, true), (29, false), (36, false), (38, false), (279, true)] else
  bif i == 3084 then [(199, false), (42, false), (34, true), (33, false), (195, true), (184, false), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3085 then [(42, false), (34, true), (33, false), (195, true), (184, false), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3086 then [(32, false), (168, true), (39, true), (42, true), (33, false), (186, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3087 then [(168, true), (39, true), (42, true), (33, false), (184, false), (179, true), (29, false), (36, false), (38, false), (279, true)] else
  bif i == 3088 then [(39, true), (42, true), (33, false), (184, false), (179, true), (29, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRLRLR (i : Nat) : Clause :=
  bif i.blt 3082 then databaseLRRRRLRLRL i else databaseLRRRRLRLRR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i.blt 3076 then databaseLRRRRLRLL i else databaseLRRRRLRLR i

noncomputable def databaseLRRRRLRRLL (i : Nat) : Clause :=
  bif i == 3089 then [(187, false), (39, false), (42, true), (193, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3090 then [(34, true), (33, false), (195, true), (184, false), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3091 then [(33, false), (195, true), (184, false), (179, true), (18, false), (36, false), (38, false), (279, true)] else
  bif i == 3092 then [(187, true), (30, false), (33, true), (36, false), (38, false)] else
  bif i == 3093 then [(42, true), (33, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3094 then [(41, false), (252, true), (185, false), (42, false), (189, false), (31, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRLRRLR (i : Nat) : Clause :=
  bif i == 3095 then [(39, true), (185, false), (42, false), (261, true), (189, false), (31, false), (36, false), (38, false), (279, true)] else
  bif i == 3096 then [(33, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3097 then [(260, true), (31, false), (36, false), (38, false)] else
  bif i == 3098 then [(41, false), (252, true), (40, false), (39, true), (29, false), (184, false), (261, true), (219, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3099 then [(144, true), (110, false), (37, false), (92, true), (30, false), (129, false), (45, false), (19, true), (40, false), (29, false)] else
  bif i == 3100 then [(23, false), (37, false), (30, false), (129, false), (27, false), (45, false), (251, true), (19, true), (40, false), (18, true), (29, false), (26, false), (36, false)] else
  []

noncomputable def databaseLRRRRLRRL (i : Nat) : Clause :=
  bif i.blt 3095 then databaseLRRRRLRRLL i else databaseLRRRRLRRLR i

noncomputable def databaseLRRRRLRRRL (i : Nat) : Clause :=
  bif i == 3101 then [(39, true), (34, true), (261, true), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3102 then [(218, false), (47, false), (189, false), (39, false), (18, true), (29, false), (34, true), (261, true), (42, false), (200, true), (33, false), (179, true), (36, false), (38, false)] else
  bif i == 3103 then [(40, true), (218, true), (261, true), (31, false), (36, false), (38, false)] else
  bif i == 3104 then [(40, false), (28, false), (45, true), (261, true), (42, false), (33, false), (36, false), (38, false)] else
  bif i == 3105 then [(34, true), (261, true), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3106 then [(261, true), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRLRRRR (i : Nat) : Clause :=
  bif i == 3107 then [(262, true), (218, false), (46, true), (34, false), (27, false), (28, false), (224, false), (29, false), (39, false), (33, false), (38, false)] else
  bif i == 3108 then [(218, false), (34, false), (27, false), (28, false), (224, false), (29, false), (39, false), (42, false), (33, false), (38, false), (279, true)] else
  bif i == 3109 then [(233, false), (46, true), (42, false), (279, true)] else
  bif i == 3110 then [(252, true), (240, false), (23, true), (22, true), (21, true), (113, false), (46, true), (34, false), (27, false), (28, false), (29, false), (39, false), (179, true), (38, false)] else
  bif i == 3111 then [(225, false), (40, true), (39, false), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3112 then [(40, true), (39, false), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3113 then [(39, false), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRLRRR (i : Nat) : Clause :=
  bif i.blt 3107 then databaseLRRRRLRRRL i else databaseLRRRRLRRRR i

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i.blt 3101 then databaseLRRRRLRRL i else databaseLRRRRLRRR i

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 3089 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 3064 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLLLL (i : Nat) : Clause :=
  bif i == 3114 then [(34, true), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3115 then [(232, true), (40, true), (39, true)] else
  bif i == 3116 then [(252, true), (191, true), (28, false), (29, false), (233, true), (46, true), (40, true), (39, true), (33, false), (31, false), (36, false), (38, false)] else
  bif i == 3117 then [(191, true), (42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3118 then [(42, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3119 then [(262, true), (40, true), (39, true), (42, true), (31, false), (36, false), (38, false)] else
  []

noncomputable def databaseLRRRRRLLLR (i : Nat) : Clause :=
  bif i == 3120 then [(46, true), (252, true), (29, false), (34, false), (37, false), (224, false), (220, false), (39, true), (42, true), (33, false), (179, true), (36, false), (38, false), (263, true)] else
  bif i == 3121 then [(46, false), (206, true), (40, true), (39, true), (42, true), (33, false), (31, false), (36, false), (38, false), (263, true)] else
  bif i == 3122 then [(40, true), (39, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3123 then [(206, true), (40, false), (36, false), (38, false), (279, true)] else
  bif i == 3124 then [(44, true), (46, true), (39, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3125 then [(224, false), (44, false), (46, true), (262, true), (40, false), (39, true), (42, true), (38, false)] else
  []

noncomputable def databaseLRRRRRLLL (i : Nat) : Clause :=
  bif i.blt 3120 then databaseLRRRRRLLLL i else databaseLRRRRRLLLR i

noncomputable def databaseLRRRRRLLRL (i : Nat) : Clause :=
  bif i == 3126 then [(217, true), (45, false), (48, true), (44, false), (199, true), (46, true), (253, true), (262, true), (219, false), (33, false), (179, true), (38, false)] else
  bif i == 3127 then [(46, true), (39, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3128 then [(43, false), (45, false), (48, true), (44, false), (252, true), (46, false), (40, false)] else
  bif i == 3129 then [(191, false), (32, true), (199, true), (46, false), (40, false), (169, true), (38, false), (279, true)] else
  bif i == 3130 then [(35, false), (37, false), (220, false), (262, true), (40, false), (42, true), (33, false), (31, false), (176, true)] else
  bif i == 3131 then [(44, false), (39, true), (179, true), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRLLRR (i : Nat) : Clause :=
  bif i == 3132 then [(39, true), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3133 then [(35, false), (246, false), (48, true), (46, true), (262, true), (40, false), (39, false), (222, false), (179, true), (38, false), (279, true)] else
  bif i == 3134 then [(44, false), (46, true), (40, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3135 then [(186, true), (40, false), (36, false), (38, false)] else
  bif i == 3136 then [(46, true), (40, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3137 then [(40, false), (179, true), (36, false), (38, false), (279, true)] else
  bif i == 3138 then [(46, false), (28, false), (262, true), (40, true), (187, true), (29, false), (39, false), (42, true), (33, false), (26, false), (31, false), (36, false), (38, false)] else
  []

noncomputable def databaseLRRRRRLLR (i : Nat) : Clause :=
  bif i.blt 3132 then databaseLRRRRRLLRL i else databaseLRRRRRLLRR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i.blt 3126 then databaseLRRRRRLLL i else databaseLRRRRRLLR i

noncomputable def databaseLRRRRRLRLL (i : Nat) : Clause :=
  bif i == 3139 then [(220, false), (34, false), (46, true), (28, false), (262, true), (29, false), (39, false), (42, true), (33, false), (38, false)] else
  bif i == 3140 then [(252, true), (41, false), (46, true), (262, true), (194, true), (219, false), (29, false), (39, false), (42, true), (33, false), (31, false), (36, false), (38, false)] else
  bif i == 3141 then [(34, false), (46, true), (28, false), (262, true), (194, true), (40, true), (29, false), (39, false), (42, true), (33, false), (31, false), (36, false), (38, false)] else
  bif i == 3142 then [(34, true), (207, true), (187, true), (39, false), (42, true)] else
  bif i == 3143 then [(262, true), (28, false), (46, true), (34, false), (199, true), (40, true), (29, false), (39, false), (42, true), (33, false), (179, true), (36, false), (38, false), (264, true)] else
  bif i == 3144 then [(28, false), (46, true), (179, true), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRLRLR (i : Nat) : Clause :=
  bif i == 3145 then [(28, true), (39, false), (33, false), (179, true), (36, false)] else
  bif i == 3146 then [(83, true), (23, true), (129, false), (25, true), (47, false), (27, false), (32, false), (191, true), (46, false), (28, false), (34, false), (29, false), (39, false), (33, false), (26, false), (36, false), (38, false)] else
  bif i == 3147 then [(92, true), (83, false), (49, false), (23, true), (25, true), (27, false), (191, true), (46, false), (28, false), (39, false), (33, false), (26, false), (38, false)] else
  bif i == 3148 then [(20, true), (119, true), (143, true), (23, true), (125, false), (25, true), (27, false), (37, false), (32, false), (34, false), (29, false), (39, false), (33, false), (26, false), (31, false), (36, false)] else
  bif i == 3149 then [(179, true), (36, false), (38, false), (279, true)] else
  bif i == 3150 then [(34, false), (41, true), (29, false), (224, false), (28, false), (33, false), (46, false), (39, false), (262, true), (38, false)] else
  []

noncomputable def databaseLRRRRRLRL (i : Nat) : Clause :=
  bif i.blt 3145 then databaseLRRRRRLRLL i else databaseLRRRRRLRLR i

noncomputable def databaseLRRRRRLRRL (i : Nat) : Clause :=
  bif i == 3151 then [(31, false), (29, false), (27, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3152 then [(184, false), (176, false), (27, false), (28, false), (33, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3153 then [(198, false), (32, false), (219, false), (42, true), (176, false), (28, false), (33, false), (208, true), (179, false), (38, false), (279, true)] else
  bif i == 3154 then [(261, true), (198, true), (219, false), (41, false), (42, true), (224, false), (28, false), (38, false)] else
  bif i == 3155 then [(32, false), (29, false), (27, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3156 then [(29, false), (27, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRLRRR (i : Nat) : Clause :=
  bif i == 3157 then [(27, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3158 then [(207, true), (30, true), (34, false), (168, false), (28, false), (33, false), (46, false), (187, true), (39, false), (262, true), (36, false), (38, false)] else
  bif i == 3159 then [(32, false), (34, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3160 then [(44, false), (29, false), (41, false), (252, true), (34, false), (39, false), (38, false)] else
  bif i == 3161 then [(34, false), (28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3162 then [(29, false), (219, false), (184, false), (168, false), (28, false), (33, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3163 then [(219, false), (34, true), (168, false), (28, false), (33, false), (39, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRLRR (i : Nat) : Clause :=
  bif i.blt 3157 then databaseLRRRRRLRRL i else databaseLRRRRRLRRR i

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i.blt 3151 then databaseLRRRRRLRL i else databaseLRRRRRLRR i

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 3139 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRLLL (i : Nat) : Clause :=
  bif i == 3164 then [(28, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3165 then [(217, true), (180, true), (32, false), (168, false), (46, false), (199, true), (39, false), (36, false), (38, false)] else
  bif i == 3166 then [(173, false), (261, true), (180, true), (194, true), (32, false), (28, true), (33, false), (39, false), (36, false), (38, false)] else
  bif i == 3167 then [(184, false), (33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3168 then [(171, false), (39, false), (36, false), (279, true)] else
  bif i == 3169 then [(32, true), (189, false), (30, true), (42, true), (170, false), (39, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRRLLR (i : Nat) : Clause :=
  bif i == 3170 then [(33, false), (46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3171 then [(46, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3172 then [(33, true), (189, false), (44, true), (32, false), (46, true), (199, true), (179, false), (38, false), (279, true)] else
  bif i == 3173 then [(174, false), (180, true), (32, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3174 then [(30, false), (32, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3175 then [(180, false), (39, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRRLL (i : Nat) : Clause :=
  bif i.blt 3170 then databaseLRRRRRRLLL i else databaseLRRRRRRLLR i

noncomputable def databaseLRRRRRRLRL (i : Nat) : Clause :=
  bif i == 3176 then [(40, true), (232, true), (261, true), (31, false), (39, false), (36, false), (38, false)] else
  bif i == 3177 then [(35, false), (173, false), (32, false), (180, true), (38, false), (279, true)] else
  bif i == 3178 then [(40, false), (189, false), (199, true), (39, false), (36, false), (38, false)] else
  bif i == 3179 then [(261, true), (40, true), (31, false), (251, false), (39, false), (36, false), (38, false)] else
  bif i == 3180 then [(232, true), (253, true), (45, true), (28, false), (34, false), (33, false), (40, true), (173, false), (32, false), (180, true), (46, true), (39, false), (38, false)] else
  bif i == 3181 then [(168, true), (198, true), (40, true), (31, false), (173, false), (32, false), (180, true), (46, true), (39, false), (262, true), (36, false), (38, false)] else
  []

noncomputable def databaseLRRRRRRLRR (i : Nat) : Clause :=
  bif i == 3182 then [(252, true), (29, false), (44, true), (34, false), (37, false), (33, false), (194, true), (40, true), (31, false), (32, false), (46, true), (169, true), (39, false), (262, true), (36, false), (38, false)] else
  bif i == 3183 then [(32, false), (39, false), (36, false), (38, false), (279, true)] else
  bif i == 3184 then [(220, false), (232, true), (261, true), (39, false)] else
  bif i == 3185 then [(42, false), (47, false), (218, true), (232, true), (34, false), (39, false), (36, false), (38, false)] else
  bif i == 3186 then [(47, false), (261, true), (34, false), (46, true), (199, true), (39, false), (36, false), (38, false)] else
  bif i == 3187 then [(39, false), (36, false), (38, false), (279, true)] else
  bif i == 3188 then [(231, true), (39, true)] else
  []

noncomputable def databaseLRRRRRRLR (i : Nat) : Clause :=
  bif i.blt 3182 then databaseLRRRRRRLRL i else databaseLRRRRRRLRR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i.blt 3176 then databaseLRRRRRRLL i else databaseLRRRRRRLR i

noncomputable def databaseLRRRRRRRLL (i : Nat) : Clause :=
  bif i == 3189 then [(252, false), (36, false), (38, false), (279, true)] else
  bif i == 3190 then [(40, false), (207, true), (36, false), (38, false), (279, true)] else
  bif i == 3191 then [(189, true), (207, true), (36, false), (38, false), (279, true)] else
  bif i == 3192 then [(207, true), (36, false), (38, false), (279, true)] else
  bif i == 3193 then [(40, true), (36, false), (38, false), (279, true)] else
  bif i == 3194 then [(217, false), (198, false), (175, false), (42, false), (36, false), (38, false), (279, true)] else
  []

noncomputable def databaseLRRRRRRRLR (i : Nat) : Clause :=
  bif i == 3195 then [(208, true), (189, false), (43, false), (33, false), (41, false), (198, false), (173, false), (224, false), (184, false), (42, false), (186, false), (40, false), (261, true), (252, true), (39, true), (179, false)] else
  bif i == 3196 then [(130, false), (32, false), (30, false), (29, false), (19, true), (26, false), (47, false), (40, false), (38, false)] else
  bif i == 3197 then [(144, true), (135, false), (84, true), (25, false), (129, false), (125, false), (22, true), (30, false), (19, true), (45, false), (180, true), (46, false), (28, true), (33, false), (173, false), (40, false), (36, false), (38, false)] else
  bif i == 3198 then [(135, false), (84, true), (25, false), (129, false), (125, false), (22, true), (30, false), (19, true), (45, false), (180, true), (46, false), (28, true), (33, false), (173, false), (40, false), (36, false), (38, false)] else
  bif i == 3199 then [(92, true), (25, false), (129, false), (125, false), (22, true), (30, false), (45, false), (180, true), (46, false), (28, true), (47, false), (33, false), (173, false), (40, false), (36, false), (38, false)] else
  bif i == 3200 then [(124, false), (130, true), (24, true), (22, true), (30, false), (45, false), (180, true), (46, false), (28, true), (47, false), (33, false), (173, false), (40, false), (36, false), (38, false)] else
  bif i == 3201 then [(143, true), (20, true), (24, true), (22, true), (30, false), (19, true), (45, false), (180, true), (46, false), (28, true), (33, false), (173, false), (40, false), (36, false), (38, false)] else
  []

noncomputable def databaseLRRRRRRRL (i : Nat) : Clause :=
  bif i.blt 3195 then databaseLRRRRRRRLL i else databaseLRRRRRRRLR i

noncomputable def databaseLRRRRRRRRL (i : Nat) : Clause :=
  bif i == 3202 then [(135, true), (20, true), (23, false), (128, false), (123, false), (24, true), (29, false), (27, false), (19, true)] else
  bif i == 3203 then [(18, false), (135, false), (92, true), (23, false), (29, false), (27, false), (45, false), (40, false), (36, false)] else
  bif i == 3204 then [(189, false), (43, false), (33, false), (198, false), (31, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3205 then [(28, false), (35, false), (33, false), (31, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3206 then [(171, false), (181, true), (173, false), (39, true), (279, true)] else
  bif i == 3207 then [(29, true), (171, true), (173, false), (34, true), (42, false), (219, false), (279, true)] else
  []

noncomputable def databaseLRRRRRRRRR (i : Nat) : Clause :=
  bif i == 3208 then [(27, true), (176, false), (33, false), (169, true), (198, false), (44, true), (219, false), (38, false), (279, true)] else
  bif i == 3209 then [(176, false), (33, false), (169, true), (198, false), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3210 then [(35, true), (33, false), (198, false), (31, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3211 then [(33, false), (198, false), (31, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3212 then [(33, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3213 then [(198, true), (42, false), (36, false), (38, false), (279, true)] else
  bif i == 3214 then [(47, true), (31, false), (261, true), (252, true), (39, true), (36, false), (38, false)] else
  []

noncomputable def databaseLRRRRRRRR (i : Nat) : Clause :=
  bif i.blt 3208 then databaseLRRRRRRRRL i else databaseLRRRRRRRRR i

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i.blt 3202 then databaseLRRRRRRRL i else databaseLRRRRRRRR i

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  bif i.blt 3189 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  bif i.blt 3164 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  bif i.blt 3114 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  bif i.blt 3014 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i.blt 2813 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 2411 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 1607 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLLLL (i : Nat) : Clause :=
  bif i == 3215 then [(42, false), (36, false), (38, false), (279, true)] else
  bif i == 3216 then [(44, true), (33, false), (198, false), (36, false), (38, false), (279, true)] else
  bif i == 3217 then [(44, false), (41, false), (46, false), (42, true), (40, false), (261, true), (252, true), (219, false), (38, false)] else
  bif i == 3218 then [(33, true), (36, false), (38, false), (279, true)] else
  bif i == 3219 then [(36, false), (38, false), (279, true)] else
  bif i == 3220 then [(219, false), (227, false), (28, false), (34, false), (32, false), (26, false), (33, false), (261, true), (38, false)] else
  []

noncomputable def databaseRLLLLLLLLR (i : Nat) : Clause :=
  bif i == 3221 then [(186, true), (179, true), (39, false), (33, false), (261, true), (38, false)] else
  bif i == 3222 then [(27, false), (28, false), (222, false), (34, false), (39, false), (33, false), (38, false), (279, true)] else
  bif i == 3223 then [(44, true), (28, false), (42, true), (34, false), (33, false), (261, true), (38, false)] else
  bif i == 3224 then [(224, false), (44, false), (28, false), (222, false), (34, false), (261, true), (38, false)] else
  bif i == 3225 then [(227, false), (44, false), (29, false), (28, false), (34, false), (39, false), (261, true), (38, false)] else
  bif i == 3226 then [(41, false), (48, true), (227, true), (45, false), (44, false), (170, false), (226, false), (34, false), (195, true), (179, true), (39, false), (33, false), (261, true), (38, false)] else
  []

noncomputable def databaseRLLLLLLLL (i : Nat) : Clause :=
  bif i.blt 3221 then databaseRLLLLLLLLL i else databaseRLLLLLLLLR i

noncomputable def databaseRLLLLLLLRL (i : Nat) : Clause :=
  bif i == 3227 then [(28, false), (42, true), (34, false), (39, false), (33, false), (38, false), (279, true)] else
  bif i == 3228 then [(44, false), (227, false), (29, false), (224, false), (34, false), (39, false), (261, true), (38, false)] else
  bif i == 3229 then [(42, true), (34, false), (39, false), (33, false), (38, false), (279, true)] else
  bif i == 3230 then [(34, false), (39, false), (33, false), (38, false), (279, true)] else
  bif i == 3231 then [(219, false), (190, false), (28, false), (184, false), (186, false), (26, false), (200, true), (39, false), (33, false), (261, true), (38, false)] else
  bif i == 3232 then [(190, false), (28, false), (184, false), (186, false), (26, false), (200, true), (39, false), (33, false), (261, true), (38, false)] else
  []

noncomputable def databaseRLLLLLLLRR (i : Nat) : Clause :=
  bif i == 3233 then [(39, false), (33, false), (38, false), (279, true)] else
  bif i == 3234 then [(175, true), (184, false), (39, true), (33, false), (36, true), (279, true)] else
  bif i == 3235 then [(260, true), (27, false), (175, false), (34, true), (39, true), (38, false), (279, true)] else
  bif i == 3236 then [(179, true), (190, false), (34, true), (33, false), (38, false), (279, true)] else
  bif i == 3237 then [(190, false), (34, true), (33, false), (38, false), (279, true)] else
  bif i == 3238 then [(34, true), (33, false), (38, false), (279, true)] else
  bif i == 3239 then [(260, true), (34, false), (231, false), (219, false), (38, false)] else
  []

noncomputable def databaseRLLLLLLLR (i : Nat) : Clause :=
  bif i.blt 3233 then databaseRLLLLLLLRL i else databaseRLLLLLLLRR i

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  bif i.blt 3227 then databaseRLLLLLLLL i else databaseRLLLLLLLR i

noncomputable def databaseRLLLLLLRLL (i : Nat) : Clause :=
  bif i == 3240 then [(42, false), (33, false), (38, false), (279, true)] else
  bif i == 3241 then [(33, false), (38, false), (279, true)] else
  bif i == 3242 then [(208, true), (34, false), (38, false), (279, true)] else
  bif i == 3243 then [(34, false), (38, false), (279, true)] else
  bif i == 3244 then [(260, true), (38, false), (279, true)] else
  bif i == 3245 then [(38, false), (279, true)] else
  []

noncomputable def databaseRLLLLLLRLR (i : Nat) : Clause :=
  bif i == 3246 then [(39, true), (219, false), (261, true), (35, false), (36, false), (37, false), (32, false), (173, true), (27, false), (31, false), (262, true)] else
  bif i == 3247 then [(42, false), (222, false), (39, false), (219, false), (187, false), (194, true), (32, false), (30, false), (27, false), (208, true), (279, true)] else
  bif i == 3248 then [(219, false), (187, false), (194, true), (32, false), (173, true), (27, false), (26, false), (31, false), (208, true), (279, true)] else
  bif i == 3249 then [(187, false), (194, true), (32, false), (173, true), (27, false), (26, false), (31, false), (208, true), (279, true)] else
  bif i == 3250 then [(47, true), (253, true), (222, false), (45, true), (46, true), (40, false), (39, false), (34, false), (36, false), (29, false), (262, true)] else
  bif i == 3251 then [(219, true), (34, false), (35, false), (36, false), (37, false), (32, false), (30, false), (29, false), (27, false), (31, false), (279, true)] else
  []

noncomputable def databaseRLLLLLLRL (i : Nat) : Clause :=
  bif i.blt 3246 then databaseRLLLLLLRLL i else databaseRLLLLLLRLR i

noncomputable def databaseRLLLLLLRRL (i : Nat) : Clause :=
  bif i == 3252 then [(40, false), (42, true), (219, false), (34, false), (35, false), (36, false), (37, false), (30, false), (29, false), (26, false), (31, false), (262, true)] else
  bif i == 3253 then [(218, false), (42, true), (34, false), (35, false), (29, false), (27, false), (31, false), (262, true)] else
  bif i == 3254 then [(129, false), (122, false), (19, true), (20, true), (45, false), (34, false), (37, false), (29, false), (26, false)] else
  bif i == 3255 then [(22, false), (18, true), (135, false), (27, false)] else
  bif i == 3256 then [(22, false), (135, false), (34, false), (30, false), (27, false), (26, false)] else
  bif i == 3257 then [(18, true), (124, false), (135, false), (119, false), (24, true), (45, false), (35, false)] else
  []

noncomputable def databaseRLLLLLLRRR (i : Nat) : Clause :=
  bif i == 3258 then [(135, false), (20, true), (47, false), (24, true), (45, false), (39, false), (41, false), (34, false), (35, false), (36, false), (37, false), (32, false), (30, false), (29, false), (27, false), (26, false), (31, false)] else
  bif i == 3259 then [(39, false), (42, true), (219, false), (34, false), (35, false), (36, false), (37, false), (32, false), (30, false), (29, false), (27, false), (26, false), (31, false), (262, true)] else
  bif i == 3260 then [(42, true), (219, false), (34, false), (35, false), (36, false), (37, false), (32, false), (30, false), (29, false), (27, false), (26, false), (31, false), (262, true)] else
  bif i == 3261 then [(224, true), (199, true), (232, true), (46, true), (42, false), (219, false), (34, false), (35, false), (175, true), (279, true)] else
  bif i == 3262 then [(46, true), (217, false), (47, true), (42, false), (219, false), (34, false), (35, false), (27, false), (175, true), (31, false), (279, true)] else
  bif i == 3263 then [(39, false), (224, false), (41, true), (47, true), (219, false), (34, false), (35, false), (30, false), (29, false), (27, false), (31, false), (262, true)] else
  bif i == 3264 then [(224, false), (41, true), (217, false), (47, true), (219, false), (34, false), (35, false), (37, false), (30, false), (29, false), (27, false), (31, false), (262, true)] else
  []

noncomputable def databaseRLLLLLLRR (i : Nat) : Clause :=
  bif i.blt 3258 then databaseRLLLLLLRRL i else databaseRLLLLLLRRR i

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i.blt 3252 then databaseRLLLLLLRL i else databaseRLLLLLLRR i

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 3240 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRLLL (i : Nat) : Clause :=
  bif i == 3265 then [(194, true), (32, false), (179, true), (33, true), (208, true), (279, true)] else
  bif i == 3266 then [(39, false), (40, true), (35, false), (224, true), (34, false), (199, false), (29, false), (27, false), (31, false), (184, false), (200, true), (279, true)] else
  bif i == 3267 then [(35, false), (224, true), (34, false), (199, false), (32, false), (29, false), (173, true), (27, false), (31, false), (184, false), (200, true), (279, true)] else
  bif i == 3268 then [(42, false), (39, true), (37, false), (36, false), (189, false), (44, false), (261, true), (32, false), (27, false), (26, false), (31, false), (184, false), (279, true)] else
  bif i == 3269 then [(39, true), (37, false), (36, false), (189, false), (44, false), (34, false), (261, true), (32, false), (27, false), (26, false), (31, false), (184, false), (279, true)] else
  bif i == 3270 then [(217, true), (42, true), (246, false), (39, false), (37, false), (36, false), (44, false), (45, false), (261, true), (31, false)] else
  []

noncomputable def databaseRLLLLLRLLR (i : Nat) : Clause :=
  bif i == 3271 then [(43, false), (218, true), (39, false), (37, false), (45, false), (34, false), (31, false)] else
  bif i == 3272 then [(42, true), (43, true), (246, false), (39, false), (37, false), (36, false), (44, false), (45, false), (261, true), (31, false)] else
  bif i == 3273 then [(224, true), (34, false), (199, false), (32, false), (29, false), (173, true), (27, false), (26, false), (31, false), (184, false), (200, true), (279, true)] else
  bif i == 3274 then [(44, false), (42, false), (39, false), (224, false), (34, false), (261, true), (29, false), (27, false), (31, false), (184, false), (200, true), (38, true)] else
  bif i == 3275 then [(217, true), (222, false), (35, false), (36, false), (44, true), (261, true), (30, false), (31, false)] else
  bif i == 3276 then [(189, true), (44, true), (39, false), (224, false), (261, true), (30, false), (27, false), (26, false), (31, false)] else
  []

noncomputable def databaseRLLLLLRLL (i : Nat) : Clause :=
  bif i.blt 3271 then databaseRLLLLLRLLL i else databaseRLLLLLRLLR i

noncomputable def databaseRLLLLLRLRL (i : Nat) : Clause :=
  bif i == 3277 then [(42, false), (39, false), (224, false), (34, false), (261, true), (30, false), (29, false), (28, true), (179, true), (184, false), (200, true), (279, true)] else
  bif i == 3278 then [(35, false), (44, true), (42, true), (39, false), (224, false), (233, true), (30, false), (27, false), (31, false)] else
  bif i == 3279 then [(44, true), (42, true), (39, false), (224, false), (34, false), (261, true), (30, false), (27, false), (26, false), (31, false), (195, true), (38, true)] else
  bif i == 3280 then [(39, false), (224, false), (34, false), (261, true), (30, false), (29, false), (28, true), (179, true), (184, false), (200, true), (279, true)] else
  bif i == 3281 then [(42, true), (223, true), (39, true), (226, false), (34, false), (261, true), (173, true), (31, false), (195, true), (38, true)] else
  bif i == 3282 then [(189, true), (39, true), (261, true), (173, true), (26, false), (31, false)] else
  []

noncomputable def databaseRLLLLLRLRR (i : Nat) : Clause :=
  bif i == 3283 then [(32, false), (179, true), (33, true), (208, true), (279, true)] else
  bif i == 3284 then [(179, true), (33, true), (208, true), (279, true)] else
  bif i == 3285 then [(246, false), (31, false), (39, false), (224, true), (34, false), (261, true), (36, false), (199, true), (38, true)] else
  bif i == 3286 then [(40, false), (49, false), (31, false), (39, false), (224, true), (34, false), (35, false), (37, false), (180, true)] else
  bif i == 3287 then [(173, true), (40, true), (175, false), (31, false), (39, false), (44, false), (34, false), (35, false), (261, true), (199, true), (279, true)] else
  bif i == 3288 then [(31, false), (39, false), (224, true), (33, true), (208, true), (279, true)] else
  bif i == 3289 then [(29, true), (31, true), (39, false), (33, true), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLLRLR (i : Nat) : Clause :=
  bif i.blt 3283 then databaseRLLLLLRLRL i else databaseRLLLLLRLRR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i.blt 3277 then databaseRLLLLLRLL i else databaseRLLLLLRLR i

noncomputable def databaseRLLLLLRRLL (i : Nat) : Clause :=
  bif i == 3290 then [(40, true), (246, false), (39, false), (44, false), (35, false), (261, true), (199, true), (38, true)] else
  bif i == 3291 then [(39, false), (224, true), (33, true), (208, true), (279, true)] else
  bif i == 3292 then [(46, true), (237, false), (39, true), (37, false), (32, false), (36, false), (179, false), (279, true)] else
  bif i == 3293 then [(220, false), (44, false), (261, true), (199, true), (38, true)] else
  bif i == 3294 then [(224, true), (33, true), (208, true), (279, true)] else
  bif i == 3295 then [(39, true), (224, false), (34, false), (199, true), (179, false), (177, true), (279, true)] else
  []

noncomputable def databaseRLLLLLRRLR (i : Nat) : Clause :=
  bif i == 3296 then [(42, true), (29, false), (46, false), (43, true), (39, false), (224, false), (34, false), (37, false), (189, true), (261, true), (180, true)] else
  bif i == 3297 then [(46, false), (217, true), (33, true), (208, true), (279, true)] else
  bif i == 3298 then [(46, true), (224, false), (35, false), (199, true), (179, false), (279, true)] else
  bif i == 3299 then [(42, true), (217, false), (224, false), (35, false), (261, true)] else
  bif i == 3300 then [(33, true), (208, true), (279, true)] else
  bif i == 3301 then [(199, true), (43, false), (219, false), (35, false), (42, false), (46, false), (261, true), (224, false), (33, false), (177, true), (38, true)] else
  []

noncomputable def databaseRLLLLLRRL (i : Nat) : Clause :=
  bif i.blt 3296 then databaseRLLLLLRRLL i else databaseRLLLLLRRLR i

noncomputable def databaseRLLLLLRRRL (i : Nat) : Clause :=
  bif i == 3302 then [(37, false), (179, true), (219, false), (36, false), (35, false), (42, false), (33, false), (279, true)] else
  bif i == 3303 then [(34, true), (187, true), (179, true), (219, false), (35, false), (42, false), (33, false), (279, true)] else
  bif i == 3304 then [(27, true), (34, false), (179, true), (36, false), (42, false), (46, false), (261, true), (226, false), (33, false)] else
  bif i == 3305 then [(43, false), (219, false), (189, true), (35, false), (42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3306 then [(217, false), (189, true), (35, false), (42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3307 then [(189, true), (35, false), (42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLLRRRR (i : Nat) : Clause :=
  bif i == 3308 then [(199, true), (194, false), (35, false), (33, false), (279, true)] else
  bif i == 3309 then [(36, false), (189, false), (35, false), (42, false), (46, false), (208, true), (279, true)] else
  bif i == 3310 then [(44, false), (19, true), (25, true), (251, true), (41, false), (27, false), (28, false), (30, false), (37, false), (34, false), (26, false), (35, false), (42, false), (33, false)] else
  bif i == 3311 then [(91, true), (20, true), (45, false), (19, true), (25, true), (41, false), (28, false), (136, true), (30, false), (34, false), (179, true)] else
  bif i == 3312 then [(21, false), (144, true), (121, false), (25, true), (41, false), (27, false), (28, false), (30, false), (113, false), (107, false), (34, false), (31, false), (35, false), (42, false), (33, false)] else
  bif i == 3313 then [(32, true), (35, false), (42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3314 then [(35, false), (42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLLRRR (i : Nat) : Clause :=
  bif i.blt 3308 then databaseRLLLLLRRRL i else databaseRLLLLLRRRR i

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i.blt 3302 then databaseRLLLLLRRL i else databaseRLLLLLRRR i

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 3290 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 3265 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLLLL (i : Nat) : Clause :=
  bif i == 3315 then [(184, false), (35, true), (42, false), (46, false), (261, true), (226, false), (33, false), (208, true), (38, true)] else
  bif i == 3316 then [(40, true), (36, false), (41, true), (179, true), (34, false), (189, false), (261, true), (226, false), (200, true)] else
  bif i == 3317 then [(36, false), (41, true), (179, true), (34, false), (189, false), (46, false), (261, true), (224, false), (33, false), (200, true), (38, true)] else
  bif i == 3318 then [(41, true), (179, true), (34, false), (35, true), (42, false), (46, false), (261, true), (224, false), (33, false), (200, true), (38, true)] else
  bif i == 3319 then [(179, true), (34, false), (35, true), (42, false), (46, false), (261, true), (224, false), (33, false), (200, true), (38, true)] else
  bif i == 3320 then [(41, false), (45, true), (30, true), (47, true), (36, false), (199, true), (34, false), (46, false), (261, true), (180, true), (38, true)] else
  []

noncomputable def databaseRLLLLRLLLR (i : Nat) : Clause :=
  bif i == 3321 then [(42, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3322 then [(41, true), (37, false), (34, false), (218, true), (42, true), (46, false), (233, true), (224, false)] else
  bif i == 3323 then [(28, true), (31, true), (169, true), (39, false), (36, false), (33, false), (180, true)] else
  bif i == 3324 then [(179, false), (34, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3325 then [(217, false), (36, true), (41, false), (176, true), (34, false), (42, true), (261, true), (224, false), (33, false), (200, true), (38, true)] else
  bif i == 3326 then [(41, false), (179, true), (34, false), (42, true), (46, false), (261, true), (224, false), (33, false), (200, true), (38, true)] else
  []

noncomputable def databaseRLLLLRLLL (i : Nat) : Clause :=
  bif i.blt 3321 then databaseRLLLLRLLLL i else databaseRLLLLRLLLR i

noncomputable def databaseRLLLLRLLRL (i : Nat) : Clause :=
  bif i == 3327 then [(34, false), (46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3328 then [(217, false), (184, false), (42, true), (46, false), (261, true), (224, false), (33, false), (208, true), (191, false)] else
  bif i == 3329 then [(179, true), (41, false), (195, true), (184, false), (42, true), (46, false), (33, false), (279, true)] else
  bif i == 3330 then [(46, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3331 then [(179, false), (186, false), (46, true), (224, false), (208, true), (279, true)] else
  bif i == 3332 then [(42, true), (41, false), (179, true), (34, true), (232, true), (47, false), (224, false), (33, false), (200, true), (38, true)] else
  []

noncomputable def databaseRLLLLRLLRR (i : Nat) : Clause :=
  bif i == 3333 then [(39, false), (35, false), (36, false), (42, false), (41, false), (179, true), (34, true), (47, false), (33, false), (200, true), (38, true)] else
  bif i == 3334 then [(41, false), (34, true), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3335 then [(34, true), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3336 then [(217, false), (35, false), (232, true), (47, false), (224, false)] else
  bif i == 3337 then [(30, true), (35, false), (179, true), (33, false)] else
  bif i == 3338 then [(35, false), (42, false), (179, true), (195, true), (232, true), (47, false), (224, false), (33, false), (38, true)] else
  bif i == 3339 then [(219, true), (37, false), (36, false), (179, true), (34, false), (33, false)] else
  []

noncomputable def databaseRLLLLRLLR (i : Nat) : Clause :=
  bif i.blt 3333 then databaseRLLLLRLLRL i else databaseRLLLLRLLRR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i.blt 3327 then databaseRLLLLRLLL i else databaseRLLLLRLLR i

noncomputable def databaseRLLLLRLRLL (i : Nat) : Clause :=
  bif i == 3340 then [(42, false), (186, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3341 then [(186, false), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3342 then [(222, true), (219, true)] else
  bif i == 3343 then [(42, false), (225, true), (219, true), (35, true), (175, false), (32, false), (47, false), (33, false), (208, true), (38, true)] else
  bif i == 3344 then [(179, true), (225, true), (219, true), (175, false), (32, false), (34, false), (33, false), (200, true), (38, true)] else
  bif i == 3345 then [(219, true), (35, true), (175, false), (32, false), (34, false), (223, true), (228, true), (47, false), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLRLRLR (i : Nat) : Clause :=
  bif i == 3346 then [(40, false), (25, true), (123, false), (27, false), (28, false), (36, false), (195, false), (26, false), (31, false), (42, false), (43, false), (225, true), (32, false), (34, false), (220, true), (46, true), (252, true), (33, false), (200, true), (38, true)] else
  bif i == 3347 then [(35, true), (261, true), (224, false), (208, true), (279, true)] else
  bif i == 3348 then [(261, true), (224, false), (208, true), (279, true)] else
  bif i == 3349 then [(232, true), (227, true), (28, false), (29, false), (34, false), (37, false), (26, false), (31, false), (32, false), (36, false), (224, false)] else
  bif i == 3350 then [(227, true), (27, false), (28, false), (29, false), (34, false), (26, false), (31, false), (199, true), (224, false), (33, false), (279, true)] else
  bif i == 3351 then [(41, true), (39, false), (227, false), (34, false), (207, true), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRLRL (i : Nat) : Clause :=
  bif i.blt 3346 then databaseRLLLLRLRLL i else databaseRLLLLRLRLR i

noncomputable def databaseRLLLLRLRRL (i : Nat) : Clause :=
  bif i == 3352 then [(39, false), (34, false), (207, true), (224, false), (33, false), (279, true)] else
  bif i == 3353 then [(34, false), (207, true), (224, false), (33, false), (279, true)] else
  bif i == 3354 then [(233, true), (28, false), (227, false), (222, false), (30, false), (35, false), (219, false), (37, false), (32, false), (36, false), (33, false)] else
  bif i == 3355 then [(224, false), (208, true), (279, true)] else
  bif i == 3356 then [(39, true), (40, true), (227, false), (37, false), (44, false), (45, false), (33, false), (262, true)] else
  bif i == 3357 then [(41, true), (40, true), (227, false), (199, true), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLRLRRR (i : Nat) : Clause :=
  bif i == 3358 then [(40, true), (227, false), (199, true), (208, true), (279, true)] else
  bif i == 3359 then [(39, false), (28, true), (36, false), (208, true), (279, true)] else
  bif i == 3360 then [(173, true), (40, false), (199, true), (45, false), (191, false)] else
  bif i == 3361 then [(40, false), (199, true), (208, true), (279, true)] else
  bif i == 3362 then [(29, false), (199, true), (208, true), (279, true)] else
  bif i == 3363 then [(176, false), (199, true), (208, true), (279, true)] else
  bif i == 3364 then [(199, true), (208, true), (279, true)] else
  []

noncomputable def databaseRLLLLRLRR (i : Nat) : Clause :=
  bif i.blt 3358 then databaseRLLLLRLRRL i else databaseRLLLLRLRRR i

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i.blt 3352 then databaseRLLLLRLRL i else databaseRLLLLRLRR i

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 3340 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRLLL (i : Nat) : Clause :=
  bif i == 3365 then [(220, false), (29, true), (208, true), (279, true)] else
  bif i == 3366 then [(29, true), (208, true), (279, true)] else
  bif i == 3367 then [(35, false), (40, false), (179, true), (45, false), (33, false)] else
  bif i == 3368 then [(217, true), (29, false), (179, true), (44, false), (45, false), (33, false), (200, true), (38, true)] else
  bif i == 3369 then [(195, false), (40, false), (179, true), (44, false), (33, false), (200, true), (38, true)] else
  bif i == 3370 then [(130, false), (30, false), (136, true), (19, true), (37, false), (40, false), (29, false), (45, false)] else
  []

noncomputable def databaseRLLLLRRLLR (i : Nat) : Clause :=
  bif i == 3371 then [(220, false), (40, false), (29, false), (261, true), (179, true), (207, false), (44, false), (45, false), (33, false), (200, true), (38, true)] else
  bif i == 3372 then [(40, false), (29, false), (261, true), (179, true), (207, false), (44, false), (45, false), (33, false), (200, true), (38, true)] else
  bif i == 3373 then [(39, false), (40, true), (219, false), (29, false), (261, true), (179, true), (45, false), (33, false), (200, true), (38, true)] else
  bif i == 3374 then [(208, true), (279, true)] else
  bif i == 3375 then [(29, false), (36, true), (40, true), (279, true)] else
  bif i == 3376 then [(45, false), (40, true), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRRLL (i : Nat) : Clause :=
  bif i.blt 3371 then databaseRLLLLRRLLL i else databaseRLLLLRRLLR i

noncomputable def databaseRLLLLRRLRL (i : Nat) : Clause :=
  bif i == 3377 then [(36, true), (200, true), (35, true), (41, false), (47, false), (42, false), (39, false), (38, true)] else
  bif i == 3378 then [(36, false), (174, true), (41, false), (46, false), (42, false), (39, false), (33, false)] else
  bif i == 3379 then [(144, true), (134, false), (19, true), (129, false), (27, false), (34, false), (109, false), (113, false), (41, false), (39, false), (33, false)] else
  bif i == 3380 then [(19, true), (122, true), (129, false), (23, true), (25, true), (27, false), (28, false), (34, false), (26, false), (31, false), (18, true), (41, false), (39, false), (33, false)] else
  bif i == 3381 then [(29, true), (40, true), (33, false), (279, true)] else
  bif i == 3382 then [(40, true), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRRLRR (i : Nat) : Clause :=
  bif i == 3383 then [(29, false), (36, true), (219, false), (41, false), (42, false), (39, false), (279, true)] else
  bif i == 3384 then [(219, false), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3385 then [(27, true), (195, false), (34, false), (29, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3386 then [(36, true), (34, false), (29, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3387 then [(34, false), (29, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3388 then [(36, false), (34, true), (29, true), (219, true), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3389 then [(45, true), (29, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRRLR (i : Nat) : Clause :=
  bif i.blt 3383 then databaseRLLLLRRLRL i else databaseRLLLLRRLRR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i.blt 3377 then databaseRLLLLRRLL i else databaseRLLLLRRLR i

noncomputable def databaseRLLLLRRRLL (i : Nat) : Clause :=
  bif i == 3390 then [(29, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3391 then [(209, true), (45, false), (200, false), (36, true), (34, true), (39, false), (40, false), (279, true)] else
  bif i == 3392 then [(179, true), (27, true), (45, false), (36, true), (184, false), (29, false), (217, true), (39, false), (279, true)] else
  bif i == 3393 then [(25, true), (21, true), (19, true), (28, false), (23, true), (26, false), (32, false), (44, false), (18, true), (29, false), (42, false), (39, false), (40, false), (33, false)] else
  bif i == 3394 then [(134, false), (110, false), (25, false), (28, false), (26, false), (35, false), (45, false), (113, false), (29, false), (39, false), (40, false)] else
  bif i == 3395 then [(45, false), (36, true), (34, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRRRLR (i : Nat) : Clause :=
  bif i == 3396 then [(36, true), (34, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3397 then [(34, true), (41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3398 then [(45, true), (34, false), (29, false), (225, true), (39, false), (260, true)] else
  bif i == 3399 then [(231, false), (199, false), (189, false), (27, true), (34, false), (29, false), (217, true), (42, false), (40, false), (279, true)] else
  bif i == 3400 then [(41, false), (42, false), (39, false), (33, false), (279, true)] else
  bif i == 3401 then [(34, false), (27, true), (41, true), (226, false), (39, false), (279, true)] else
  bif i == 3402 then [(42, false), (39, false), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLLRRRL (i : Nat) : Clause :=
  bif i.blt 3396 then databaseRLLLLRRRLL i else databaseRLLLLRRRLR i

noncomputable def databaseRLLLLRRRRL (i : Nat) : Clause :=
  bif i == 3403 then [(36, true), (34, true), (45, false), (41, false), (209, true), (39, false), (40, false), (279, true)] else
  bif i == 3404 then [(34, true), (39, false), (33, false), (279, true)] else
  bif i == 3405 then [(39, false), (33, false), (279, true)] else
  bif i == 3406 then [(171, false), (174, true), (39, true), (279, true)] else
  bif i == 3407 then [(134, true), (110, false), (23, true), (125, false), (30, false), (32, false), (19, true), (27, false), (34, false), (41, false), (42, false), (40, false)] else
  bif i == 3408 then [(20, false), (134, false), (110, false), (30, false), (27, false), (34, false), (41, false), (40, false)] else
  []

noncomputable def databaseRLLLLRRRRR (i : Nat) : Clause :=
  bif i == 3409 then [(104, false), (134, false), (108, false), (36, false), (26, false), (46, false)] else
  bif i == 3410 then [(25, false), (119, true), (23, true), (30, false), (36, false), (32, false), (49, false), (27, false), (18, true), (26, false), (34, false), (46, false), (41, false), (47, false), (42, false), (40, false), (33, false)] else
  bif i == 3411 then [(121, false), (126, false), (23, true), (30, false), (136, true), (27, false), (26, false), (34, false)] else
  bif i == 3412 then [(23, true), (30, false), (36, false), (32, false), (49, false), (44, false), (27, false), (18, true), (26, false), (34, false), (46, false), (41, false), (47, false), (42, false), (40, false), (33, false)] else
  bif i == 3413 then [(126, false), (121, false), (144, true), (14, true), (36, false), (32, false), (29, false), (113, false), (107, false), (26, false), (46, false), (42, false)] else
  bif i == 3414 then [(36, false), (32, false), (29, false), (49, false), (44, false), (27, false), (18, true), (26, false), (174, true), (34, false), (46, false), (45, false), (41, false), (47, false), (42, false), (40, false), (33, false)] else
  bif i == 3415 then [(35, false), (27, false), (176, true), (45, false), (40, false), (33, false)] else
  []

noncomputable def databaseRLLLLRRRR (i : Nat) : Clause :=
  bif i.blt 3409 then databaseRLLLLRRRRL i else databaseRLLLLRRRRR i

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i.blt 3403 then databaseRLLLLRRRL i else databaseRLLLLRRRR i

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 3390 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 3365 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 3315 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLLLL (i : Nat) : Clause :=
  bif i == 3416 then [(196, false), (170, false), (209, true)] else
  bif i == 3417 then [(44, false), (34, false), (33, false), (279, true)] else
  bif i == 3418 then [(23, false), (24, true), (128, false), (123, false), (29, false), (20, true), (113, false), (19, true), (27, false), (34, false), (45, false)] else
  bif i == 3419 then [(34, false), (33, false), (279, true)] else
  bif i == 3420 then [(18, true), (130, false), (19, true), (28, false), (35, false), (42, false)] else
  bif i == 3421 then [(36, false), (29, false), (33, false), (279, true)] else
  []

noncomputable def databaseRLLLRLLLLR (i : Nat) : Clause :=
  bif i == 3422 then [(29, false), (33, false), (279, true)] else
  bif i == 3423 then [(33, false), (279, true)] else
  bif i == 3424 then [(34, true), (171, true), (29, true), (219, false), (42, false), (279, true)] else
  bif i == 3425 then [(176, false), (39, false), (35, false), (36, false), (29, true), (180, true), (219, false), (199, false), (42, false), (279, true)] else
  bif i == 3426 then [(29, true), (219, false), (42, false), (47, false), (279, true)] else
  bif i == 3427 then [(200, true), (222, false), (217, false), (34, true), (42, false), (47, false), (279, true)] else
  []

noncomputable def databaseRLLLRLLLL (i : Nat) : Clause :=
  bif i.blt 3422 then databaseRLLLRLLLLL i else databaseRLLLRLLLLR i

noncomputable def databaseRLLLRLLLRL (i : Nat) : Clause :=
  bif i == 3428 then [(39, false), (174, true), (219, false), (42, false), (47, false), (279, true)] else
  bif i == 3429 then [(190, false), (201, true), (42, false), (47, false), (279, true)] else
  bif i == 3430 then [(173, true), (45, false), (46, false), (41, false), (40, false), (190, true)] else
  bif i == 3431 then [(39, true), (219, false), (42, false), (47, false), (279, true)] else
  bif i == 3432 then [(219, false), (42, false), (47, false), (279, true)] else
  bif i == 3433 then [(187, false), (192, false), (209, true), (217, true), (279, true)] else
  []

noncomputable def databaseRLLLRLLLRR (i : Nat) : Clause :=
  bif i == 3434 then [(175, true), (34, false), (190, true), (46, false), (219, true), (260, true)] else
  bif i == 3435 then [(34, false), (209, true), (46, false), (42, false), (47, false), (279, true)] else
  bif i == 3436 then [(209, true), (46, false), (42, false), (47, false), (279, true)] else
  bif i == 3437 then [(175, true), (46, false), (42, false), (47, false), (279, true)] else
  bif i == 3438 then [(34, false), (46, false), (42, false), (47, false), (279, true)] else
  bif i == 3439 then [(189, false), (185, false), (201, true), (42, false), (47, false), (38, true)] else
  bif i == 3440 then [(18, true), (119, false), (128, false), (28, false), (26, false), (29, false), (37, false), (46, false), (219, true)] else
  []

noncomputable def databaseRLLLRLLLR (i : Nat) : Clause :=
  bif i.blt 3434 then databaseRLLLRLLLRL i else databaseRLLLRLLLRR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i.blt 3428 then databaseRLLLRLLLL i else databaseRLLLRLLLR i

noncomputable def databaseRLLLRLLRLL (i : Nat) : Clause :=
  bif i == 3441 then [(37, false), (46, false), (42, false), (47, false), (279, true)] else
  bif i == 3442 then [(46, false), (42, false), (47, false), (279, true)] else
  bif i == 3443 then [(174, false), (49, false), (44, false), (209, true), (180, true), (40, false), (41, false), (39, false), (42, false), (47, false), (38, true)] else
  bif i == 3444 then [(34, true), (42, false), (47, false), (279, true)] else
  bif i == 3445 then [(42, false), (47, false), (279, true)] else
  bif i == 3446 then [(34, false), (42, true), (279, true)] else
  []

noncomputable def databaseRLLLRLLRLR (i : Nat) : Clause :=
  bif i == 3447 then [(42, true), (279, true)] else
  bif i == 3448 then [(34, true), (279, true)] else
  bif i == 3449 then [(279, true)] else
  bif i == 3450 then [(159, false)] else
  bif i == 3451 then [(95, false)] else
  bif i == 3452 then [(144, false)] else
  []

noncomputable def databaseRLLLRLLRL (i : Nat) : Clause :=
  bif i.blt 3447 then databaseRLLLRLLRLL i else databaseRLLLRLLRLR i

noncomputable def databaseRLLLRLLRRL (i : Nat) : Clause :=
  bif i == 3453 then [(87, false)] else
  bif i == 3454 then [(136, false)] else
  bif i == 3455 then [(117, false)] else
  bif i == 3456 then [(105, false), (21, false), (133, false), (107, false), (26, false)] else
  bif i == 3457 then [(6, true), (17, false), (16, false), (14, false), (5, false), (72, true), (10, false), (84, true)] else
  bif i == 3458 then [(6, true), (110, false), (92, true), (133, false), (26, false), (39, false)] else
  []

noncomputable def databaseRLLLRLLRRR (i : Nat) : Clause :=
  bif i == 3459 then [(104, true), (92, true), (26, false), (39, false)] else
  bif i == 3460 then [(74, false), (8, true), (17, false), (85, true), (6, true), (22, false), (27, false)] else
  bif i == 3461 then [(64, true), (118, false), (9, false), (3, true), (14, false), (30, false), (16, false), (133, true)] else
  bif i == 3462 then [(10, true), (92, true), (21, false), (16, false), (26, false)] else
  bif i == 3463 then [(29, true), (171, false), (176, true), (38, true), (46, false), (41, false), (209, true)] else
  bif i == 3464 then [(128, false), (20, true), (19, true), (135, true), (11, false), (107, false), (1, false), (6, false), (104, false)] else
  bif i == 3465 then [(17, false), (124, true), (29, false), (91, true)] else
  []

noncomputable def databaseRLLLRLLRR (i : Nat) : Clause :=
  bif i.blt 3459 then databaseRLLLRLLRRL i else databaseRLLLRLLRRR i

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i.blt 3453 then databaseRLLLRLLRL i else databaseRLLLRLLRR i

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 3441 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRLLL (i : Nat) : Clause :=
  bif i == 3466 then [(127, true), (26, false)] else
  bif i == 3467 then [(20, true), (92, true), (119, true), (19, true), (39, false), (108, false), (26, false), (127, false)] else
  bif i == 3468 then [(133, false), (20, false), (114, false), (39, false), (110, false), (26, false)] else
  bif i == 3469 then [(13, false), (16, false), (21, false), (92, true), (39, false), (26, false)] else
  bif i == 3470 then [(115, true), (21, false), (20, false), (92, true), (39, false), (108, false), (26, false)] else
  bif i == 3471 then [(92, true), (19, true), (39, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRLRLLR (i : Nat) : Clause :=
  bif i == 3472 then [(11, false), (84, true), (15, false), (21, false), (76, false), (13, false), (16, false), (26, false)] else
  bif i == 3473 then [(19, true), (39, false), (108, false), (26, false)] else
  bif i == 3474 then [(102, true), (11, true), (16, false), (20, false), (0, true), (13, false), (19, false), (113, false), (26, false)] else
  bif i == 3475 then [(79, false), (24, false), (84, true), (11, true), (16, false), (20, false)] else
  bif i == 3476 then [(11, true), (142, true), (16, false), (20, false), (0, true), (13, false), (19, false), (110, false), (26, false)] else
  bif i == 3477 then [(84, true), (6, true), (11, false), (103, true), (142, true), (16, false), (20, false), (13, false), (19, false)] else
  []

noncomputable def databaseRLLLRLRLL (i : Nat) : Clause :=
  bif i.blt 3472 then databaseRLLLRLRLLL i else databaseRLLLRLRLLR i

noncomputable def databaseRLLLRLRLRL (i : Nat) : Clause :=
  bif i == 3478 then [(16, false), (118, true), (13, false), (19, false), (39, false), (110, false), (26, false)] else
  bif i == 3479 then [(76, false), (79, true), (111, false), (20, false), (0, true), (19, false)] else
  bif i == 3480 then [(115, false), (13, false), (39, false), (26, false)] else
  bif i == 3481 then [(118, true), (13, false), (39, false), (108, false), (26, false)] else
  bif i == 3482 then [(142, true), (84, true), (118, false), (85, true), (13, false), (19, false), (108, false), (26, false)] else
  bif i == 3483 then [(13, false), (39, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRLRLRR (i : Nat) : Clause :=
  bif i == 3484 then [(64, false), (132, false), (39, false), (108, false), (26, false)] else
  bif i == 3485 then [(32, true), (188, true), (251, false), (180, false), (280, true), (23, false), (33, true), (1, false), (12, false)] else
  bif i == 3486 then [(251, false), (29, true), (170, false), (280, true), (22, false), (23, false), (38, true), (30, true), (14, false), (33, true), (1, false), (12, false), (39, false)] else
  bif i == 3487 then [(219, false), (189, false), (47, false), (180, false), (280, true), (38, true), (184, false)] else
  bif i == 3488 then [(29, true), (170, false), (280, true), (22, false), (23, false), (38, true), (30, true), (14, false), (33, true), (1, false), (12, false), (6, false), (16, false), (39, false), (26, false)] else
  bif i == 3489 then [(180, true), (29, false), (28, true), (24, true), (30, true), (128, true)] else
  bif i == 3490 then [(20, false), (74, true), (83, true), (16, false), (64, true), (132, false), (13, true), (19, false), (39, false), (110, false), (26, false)] else
  []

noncomputable def databaseRLLLRLRLR (i : Nat) : Clause :=
  bif i.blt 3484 then databaseRLLLRLRLRL i else databaseRLLLRLRLRR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i.blt 3478 then databaseRLLLRLRLL i else databaseRLLLRLRLR i

noncomputable def databaseRLLLRLRRLL (i : Nat) : Clause :=
  bif i == 3491 then [(74, true), (83, true), (16, false), (64, true), (132, false), (13, true), (19, false), (39, false), (110, false), (26, false)] else
  bif i == 3492 then [(83, true), (16, false), (64, true), (132, false), (13, true), (19, false), (39, false), (110, false), (26, false)] else
  bif i == 3493 then [(11, true), (9, true), (14, false), (84, true)] else
  bif i == 3494 then [(3, false), (6, false), (12, false), (14, false), (15, false), (119, true), (16, false), (64, true), (84, true), (19, false)] else
  bif i == 3495 then [(78, true), (6, false), (15, false), (119, true), (16, false), (64, true)] else
  bif i == 3496 then [(11, false), (7, false), (71, false), (4, false), (6, false), (14, false), (15, false), (119, true), (133, true), (16, false), (64, true), (92, true), (19, false)] else
  []

noncomputable def databaseRLLLRLRRLR (i : Nat) : Clause :=
  bif i == 3497 then [(6, false), (12, false), (14, false), (15, false), (105, true), (280, true), (133, true), (16, false), (64, true), (92, true), (19, false), (39, false), (26, false)] else
  bif i == 3498 then [(12, false), (14, false), (15, false), (105, true), (280, true), (133, true), (16, false), (64, true), (92, true), (19, false), (39, false), (26, false)] else
  bif i == 3499 then [(6, true), (8, false), (12, true), (14, false), (5, false), (92, true)] else
  bif i == 3500 then [(16, false), (64, true), (132, false), (13, true), (19, false), (39, false), (110, false), (26, false)] else
  bif i == 3501 then [(132, false), (39, false), (108, false), (26, false)] else
  bif i == 3502 then [(9, false), (64, true), (14, false), (12, false), (6, false), (24, false), (19, false)] else
  []

noncomputable def databaseRLLLRLRRL (i : Nat) : Clause :=
  bif i.blt 3497 then databaseRLLLRLRRLL i else databaseRLLLRLRRLR i

noncomputable def databaseRLLLRLRRRL (i : Nat) : Clause :=
  bif i == 3503 then [(64, true), (14, false), (92, true), (15, false), (6, false), (24, false), (20, false), (19, false), (26, false)] else
  bif i == 3504 then [(9, true), (75, true), (14, false), (92, true), (15, false), (6, false), (20, false)] else
  bif i == 3505 then [(14, false), (92, true), (11, false), (15, false), (6, false), (24, false), (25, false), (20, false), (19, false), (26, false)] else
  bif i == 3506 then [(91, true), (15, false), (20, false)] else
  bif i == 3507 then [(105, false), (15, false), (6, false), (132, true), (108, false), (26, false)] else
  bif i == 3508 then [(92, true), (14, false), (15, false), (6, false), (24, false), (25, false), (20, false), (19, false), (26, false)] else
  []

noncomputable def databaseRLLLRLRRRR (i : Nat) : Clause :=
  bif i == 3509 then [(10, false), (11, true), (16, false), (14, false), (15, false), (6, false), (21, false), (24, false), (25, false), (20, false), (93, true), (19, false)] else
  bif i == 3510 then [(9, false), (64, true), (74, false), (16, false), (14, false), (6, false), (21, false), (24, false), (93, true), (19, false)] else
  bif i == 3511 then [(15, false), (6, false), (39, false), (108, false), (26, false)] else
  bif i == 3512 then [(16, false), (14, false), (92, true), (6, false), (21, false), (24, false), (20, false), (19, false), (26, false)] else
  bif i == 3513 then [(14, false), (6, false), (39, false), (108, false), (26, false)] else
  bif i == 3514 then [(6, false), (39, false), (108, false), (26, false)] else
  bif i == 3515 then [(14, true), (39, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRLRRR (i : Nat) : Clause :=
  bif i.blt 3509 then databaseRLLLRLRRRL i else databaseRLLLRLRRRR i

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i.blt 3503 then databaseRLLLRLRRL i else databaseRLLLRLRRR i

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 3491 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 3466 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLLLL (i : Nat) : Clause :=
  bif i == 3516 then [(76, true), (64, true), (15, false), (16, false), (14, false), (6, true), (24, false), (20, false), (85, true), (19, false)] else
  bif i == 3517 then [(64, true), (15, false), (16, false), (14, false), (6, true), (24, false), (20, false), (85, true), (19, false), (26, false)] else
  bif i == 3518 then [(74, false), (84, true), (16, false), (6, true), (24, false), (20, false)] else
  bif i == 3519 then [(15, false), (16, false), (14, false), (6, true), (24, false), (25, false), (20, false), (93, true), (19, false), (26, false)] else
  bif i == 3520 then [(16, false), (14, false), (6, true), (24, false), (25, false), (20, false), (13, true), (19, false), (110, false), (26, false)] else
  bif i == 3521 then [(39, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRLLLR (i : Nat) : Clause :=
  bif i == 3522 then [(14, false), (7, false), (8, false), (11, false), (132, true), (105, true), (20, false), (64, true), (26, false)] else
  bif i == 3523 then [(84, true), (74, false), (132, true), (6, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3524 then [(74, false), (132, true), (6, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3525 then [(10, false), (6, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3526 then [(6, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3527 then [(14, false), (105, true), (132, true), (10, true), (92, true), (12, false), (6, false), (20, false), (64, true), (26, false)] else
  []

noncomputable def databaseRLLLRRLLL (i : Nat) : Clause :=
  bif i.blt 3522 then databaseRLLLRRLLLL i else databaseRLLLRRLLLR i

noncomputable def databaseRLLLRRLLRL (i : Nat) : Clause :=
  bif i == 3528 then [(10, true), (76, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3529 then [(105, true), (15, true), (10, false), (76, true)] else
  bif i == 3530 then [(76, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3531 then [(15, true), (20, false), (64, true), (111, false), (26, false)] else
  bif i == 3532 then [(20, false), (64, true), (111, false), (26, false)] else
  bif i == 3533 then [(171, false), (176, false), (198, false), (29, true), (182, true), (280, true), (39, true)] else
  []

noncomputable def databaseRLLLRRLLRR (i : Nat) : Clause :=
  bif i == 3534 then [(30, true), (38, true), (33, true), (29, true), (182, true), (25, false), (22, false), (27, true), (1, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3535 then [(176, false), (209, true), (38, true), (198, false), (29, true), (182, true), (27, true), (1, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3536 then [(38, true), (33, true), (29, true), (182, true), (25, false), (22, false), (8, false), (27, true), (1, false), (13, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3537 then [(33, true), (29, true), (25, false), (22, false), (23, false), (8, false), (27, true), (1, false), (6, false), (14, false), (13, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3538 then [(28, false), (176, false), (209, true), (29, true), (182, true), (25, false), (22, false), (27, true), (1, false), (6, false), (14, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3539 then [(176, false), (209, true), (29, true), (182, true), (25, false), (22, false), (27, true), (1, false), (6, false), (14, false), (13, false), (19, false), (280, true), (10, false), (39, true)] else
  bif i == 3540 then [(69, false), (14, false), (15, false), (21, false), (13, false), (19, false), (280, true), (133, true), (10, false), (76, false), (84, true), (118, false), (64, true), (39, true)] else
  []

noncomputable def databaseRLLLRRLLR (i : Nat) : Clause :=
  bif i.blt 3534 then databaseRLLLRRLLRL i else databaseRLLLRRLLRR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i.blt 3528 then databaseRLLLRRLLL i else databaseRLLLRRLLR i

noncomputable def databaseRLLLRRLRLL (i : Nat) : Clause :=
  bif i == 3541 then [(29, true), (173, false), (198, false), (171, false), (280, true), (39, true)] else
  bif i == 3542 then [(76, false), (64, true), (111, false), (39, true), (26, false)] else
  bif i == 3543 then [(64, true), (111, false), (39, true), (26, false)] else
  bif i == 3544 then [(115, false), (15, false), (14, false), (64, false), (26, false)] else
  bif i == 3545 then [(8, true), (132, true), (76, false), (13, false), (102, true), (15, false), (84, true), (93, true), (26, false)] else
  bif i == 3546 then [(15, false), (14, false), (64, false), (111, false), (26, false)] else
  []

noncomputable def databaseRLLLRRLRLR (i : Nat) : Clause :=
  bif i == 3547 then [(15, true), (64, false), (111, false)] else
  bif i == 3548 then [(111, false), (39, true), (26, false)] else
  bif i == 3549 then [(92, true), (132, true), (64, false), (15, false), (16, false), (26, false)] else
  bif i == 3550 then [(11, false), (142, true), (21, false), (24, false), (25, false), (19, false), (20, false), (84, true), (108, false), (26, false)] else
  bif i == 3551 then [(132, true), (93, true), (64, false), (15, false), (108, false), (26, false)] else
  bif i == 3552 then [(114, false), (64, false), (15, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRLRL (i : Nat) : Clause :=
  bif i.blt 3547 then databaseRLLLRRLRLL i else databaseRLLLRRLRLR i

noncomputable def databaseRLLLRRLRRL (i : Nat) : Clause :=
  bif i == 3553 then [(118, false), (84, true), (142, true), (13, false), (85, true), (108, false), (26, false)] else
  bif i == 3554 then [(77, false), (84, true)] else
  bif i == 3555 then [(84, true), (64, false), (15, false), (108, false), (26, false)] else
  bif i == 3556 then [(7, false), (6, false), (8, false), (75, true), (132, true), (65, true), (13, false), (16, false)] else
  bif i == 3557 then [(74, true), (53, false), (24, false), (19, false), (20, false), (65, true), (14, false), (15, false)] else
  bif i == 3558 then [(77, false), (132, true), (65, true), (12, true), (14, false), (76, false), (13, false), (85, true), (15, false), (16, false), (26, false)] else
  []

noncomputable def databaseRLLLRRLRRR (i : Nat) : Clause :=
  bif i == 3559 then [(64, false), (15, false), (108, false), (26, false)] else
  bif i == 3560 then [(102, true), (132, true), (19, false), (13, false), (77, true), (15, false), (108, false), (26, false)] else
  bif i == 3561 then [(12, true), (85, true), (118, true), (13, false), (77, true), (64, true), (15, false), (16, false)] else
  bif i == 3562 then [(72, true), (8, true), (132, true), (13, false), (64, true)] else
  bif i == 3563 then [(132, true), (19, false), (13, false), (77, true), (15, false), (108, false), (26, false)] else
  bif i == 3564 then [(20, false), (24, false), (12, true), (14, false), (76, false), (85, true), (19, false), (13, false), (64, true), (15, false), (16, false), (26, false)] else
  bif i == 3565 then [(19, false), (13, false), (77, true), (142, true), (15, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRLRR (i : Nat) : Clause :=
  bif i.blt 3559 then databaseRLLLRRLRRL i else databaseRLLLRRLRRR i

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i.blt 3553 then databaseRLLLRRLRL i else databaseRLLLRRLRR i

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 3541 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRLLL (i : Nat) : Clause :=
  bif i == 3566 then [(13, false), (77, true), (142, true), (15, false), (108, false), (26, false)] else
  bif i == 3567 then [(77, true), (142, true), (15, false), (108, false), (26, false)] else
  bif i == 3568 then [(13, true), (77, false), (142, true), (64, true), (15, false), (16, false), (110, false), (127, false)] else
  bif i == 3569 then [(20, false), (93, true), (75, true), (77, false), (64, true), (15, false)] else
  bif i == 3570 then [(9, false), (6, false), (32, true), (14, false), (280, true), (124, true), (24, false), (19, false), (21, false), (93, true), (13, false), (15, false), (108, false), (26, false)] else
  bif i == 3571 then [(9, true), (12, true), (19, false), (21, false), (93, true), (75, true), (13, false), (16, false)] else
  []

noncomputable def databaseRLLLRRRLLR (i : Nat) : Clause :=
  bif i == 3572 then [(93, true), (85, true), (92, false), (15, false), (108, false), (26, false)] else
  bif i == 3573 then [(85, true), (92, false), (15, false), (108, false), (26, false)] else
  bif i == 3574 then [(92, false), (15, false), (108, false), (26, false)] else
  bif i == 3575 then [(13, false), (133, true), (118, false), (11, false), (12, false), (10, true), (20, false), (84, true), (15, false), (16, false)] else
  bif i == 3576 then [(20, false), (15, false), (108, false), (26, false)] else
  bif i == 3577 then [(10, true), (114, false), (20, true), (92, true), (16, false), (26, false)] else
  []

noncomputable def databaseRLLLRRRLL (i : Nat) : Clause :=
  bif i.blt 3572 then databaseRLLLRRRLLL i else databaseRLLLRRRLLR i

noncomputable def databaseRLLLRRRLRL (i : Nat) : Clause :=
  bif i == 3578 then [(119, false), (7, false), (125, false), (114, false), (103, true), (15, false), (110, false), (127, false)] else
  bif i == 3579 then [(91, true), (119, true), (71, false), (64, true), (15, false), (16, false)] else
  bif i == 3580 then [(32, true), (200, true), (191, false), (180, false), (1, false), (6, false), (33, true), (12, false), (23, false), (280, true), (16, false), (26, false)] else
  bif i == 3581 then [(7, false), (69, false), (24, true), (13, true), (15, false), (108, false), (26, false)] else
  bif i == 3582 then [(8, true), (24, true), (13, true), (15, false), (108, false), (26, false)] else
  bif i == 3583 then [(69, false), (6, false), (24, true), (13, true), (15, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRRLRR (i : Nat) : Clause :=
  bif i == 3584 then [(6, false), (24, true), (13, true), (15, false), (108, false), (26, false)] else
  bif i == 3585 then [(24, true), (13, true), (15, false), (108, false), (26, false)] else
  bif i == 3586 then [(8, false), (14, false), (6, true), (10, false), (92, true), (5, false), (16, false)] else
  bif i == 3587 then [(6, true), (24, false), (10, false), (13, true), (132, false), (118, false), (92, true), (5, false), (61, true), (15, false), (16, false), (110, false), (127, false)] else
  bif i == 3588 then [(121, true), (14, false), (69, false), (6, false), (24, false), (20, true), (84, true), (64, true), (15, false), (16, false)] else
  bif i == 3589 then [(14, false), (69, false), (6, false), (24, false), (114, false), (20, true), (84, true), (64, true), (15, false), (16, false), (127, false)] else
  bif i == 3590 then [(69, false), (6, false), (24, false), (13, true), (20, true), (84, true), (64, true), (15, false), (16, false), (110, false), (127, false)] else
  []

noncomputable def databaseRLLLRRRLR (i : Nat) : Clause :=
  bif i.blt 3584 then databaseRLLLRRRLRL i else databaseRLLLRRRLRR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i.blt 3578 then databaseRLLLRRRLL i else databaseRLLLRRRLR i

noncomputable def databaseRLLLRRRRLL (i : Nat) : Clause :=
  bif i == 3591 then [(115, false), (3, false), (7, false), (132, false), (118, false), (15, false), (127, false)] else
  bif i == 3592 then [(13, true), (15, false), (108, false), (26, false)] else
  bif i == 3593 then [(114, false), (19, true), (11, false), (20, true), (16, false), (26, false)] else
  bif i == 3594 then [(102, true), (11, false), (69, true), (13, false), (92, true), (64, true), (16, false)] else
  bif i == 3595 then [(11, false), (69, true), (15, false), (108, false), (26, false)] else
  bif i == 3596 then [(69, true), (15, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRRRLR (i : Nat) : Clause :=
  bif i == 3597 then [(11, true), (69, false), (13, false), (84, true), (64, true), (15, false)] else
  bif i == 3598 then [(15, false), (108, false), (26, false)] else
  bif i == 3599 then [(76, false), (14, false), (19, false), (24, false), (64, true), (13, false), (79, true), (92, true), (11, false), (16, false)] else
  bif i == 3600 then [(13, false), (92, true), (69, false), (11, false), (108, false), (26, false)] else
  bif i == 3601 then [(78, false), (115, false), (84, true), (69, false), (11, false), (16, false), (26, false)] else
  bif i == 3602 then [(143, true), (64, true), (12, false), (9, false), (13, true), (108, false), (26, false)] else
  bif i == 3603 then [(180, false), (32, true), (191, false), (23, false), (33, true), (1, false), (210, true), (6, false), (280, true), (12, false), (16, false), (26, false)] else
  []

noncomputable def databaseRLLLRRRRL (i : Nat) : Clause :=
  bif i.blt 3597 then databaseRLLLRRRRLL i else databaseRLLLRRRRLR i

noncomputable def databaseRLLLRRRRRL (i : Nat) : Clause :=
  bif i == 3604 then [(180, true), (28, true), (30, true), (24, true), (128, true)] else
  bif i == 3605 then [(64, true), (12, false), (9, false), (13, true), (11, false), (108, false), (26, false)] else
  bif i == 3606 then [(64, false), (115, false), (92, true), (11, false), (16, false), (26, false)] else
  bif i == 3607 then [(92, true), (69, false), (11, false), (108, false), (26, false)] else
  bif i == 3608 then [(9, false), (70, true), (64, true), (14, false), (24, false), (13, false), (19, false), (11, false)] else
  bif i == 3609 then [(69, false), (11, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLLRRRRRR (i : Nat) : Clause :=
  bif i == 3610 then [(92, true), (14, false), (16, false), (6, true), (8, false), (5, false)] else
  bif i == 3611 then [(14, false), (13, false), (64, true), (7, false), (8, false), (11, false), (114, false), (16, false)] else
  bif i == 3612 then [(6, true), (115, false), (13, false), (7, false), (16, false)] else
  bif i == 3613 then [(13, false), (64, true), (11, false), (108, false), (26, false)] else
  bif i == 3614 then [(6, false), (64, true), (11, false), (108, false), (26, false)] else
  bif i == 3615 then [(64, true), (11, false), (108, false), (26, false)] else
  bif i == 3616 then [(6, true), (64, false), (11, false), (102, false), (16, false), (110, false)] else
  []

noncomputable def databaseRLLLRRRRR (i : Nat) : Clause :=
  bif i.blt 3610 then databaseRLLLRRRRRL i else databaseRLLLRRRRRR i

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i.blt 3604 then databaseRLLLRRRRL i else databaseRLLLRRRRR i

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  bif i.blt 3591 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  bif i.blt 3566 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  bif i.blt 3516 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  bif i.blt 3416 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLLLL (i : Nat) : Clause :=
  bif i == 3617 then [(11, false), (108, false), (26, false)] else
  bif i == 3618 then [(64, false), (13, false), (11, true), (114, false), (16, false)] else
  bif i == 3619 then [(8, true), (21, false), (14, false), (132, true), (64, true), (13, false), (6, false), (76, false), (93, true), (16, false)] else
  bif i == 3620 then [(142, true), (13, false), (6, false), (108, false), (26, false)] else
  bif i == 3621 then [(132, true), (12, false), (72, true), (64, true), (13, false), (16, false)] else
  bif i == 3622 then [(13, false), (6, false), (108, false), (26, false)] else
  []

noncomputable def databaseRLLRLLLLLR (i : Nat) : Clause :=
  bif i == 3623 then [(6, false), (108, false), (26, false)] else
  bif i == 3624 then [(13, true), (108, false), (26, false)] else
  bif i == 3625 then [(8, true), (132, true), (64, true), (13, false), (70, true), (76, false), (85, true), (16, false)] else
  bif i == 3626 then [(132, true), (64, true), (13, false), (6, true), (11, true), (85, true), (16, false)] else
  bif i == 3627 then [(108, false), (26, false)] else
  bif i == 3628 then [(85, true), (76, false), (8, true), (64, true), (6, true), (13, false), (16, false)] else
  []

noncomputable def databaseRLLRLLLLL (i : Nat) : Clause :=
  bif i.blt 3623 then databaseRLLRLLLLLL i else databaseRLLRLLLLLR i

noncomputable def databaseRLLRLLLLRL (i : Nat) : Clause :=
  bif i == 3629 then [(10, false), (7, false), (103, true), (113, true), (133, true), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3630 then [(10, true), (121, true), (113, true), (11, true), (80, true), (5, false), (13, false), (16, false)] else
  bif i == 3631 then [(11, true), (132, false), (8, true), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3632 then [(109, true), (10, false), (105, true), (121, true), (79, true), (11, false), (64, true), (13, false)] else
  bif i == 3633 then [(10, false), (113, true), (280, true), (79, true), (73, false), (11, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3634 then [(73, false), (11, false), (132, false), (64, true), (13, false), (16, false), (26, false)] else
  []

noncomputable def databaseRLLRLLLLRR (i : Nat) : Clause :=
  bif i == 3635 then [(23, false), (198, false), (20, true), (28, true), (173, false), (17, false), (133, true), (280, true), (12, false), (7, false), (11, false), (39, true), (5, false)] else
  bif i == 3636 then [(14, false), (128, true), (17, false), (21, false), (18, false), (133, true), (280, true), (12, false), (7, false), (11, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3637 then [(75, false), (7, false), (11, false), (132, false), (72, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3638 then [(141, true), (10, false), (7, false), (132, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3639 then [(133, true), (76, true), (280, true), (10, false), (7, false), (11, false), (114, true), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3640 then [(132, false), (8, true), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3641 then [(113, true), (4, false), (10, true), (7, false), (18, false), (23, false), (24, false), (19, false), (20, false), (81, true), (16, false)] else
  []

noncomputable def databaseRLLRLLLLR (i : Nat) : Clause :=
  bif i.blt 3635 then databaseRLLRLLLLRL i else databaseRLLRLLLLRR i

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  bif i.blt 3629 then databaseRLLRLLLLL i else databaseRLLRLLLLR i

noncomputable def databaseRLLRLLLRLL (i : Nat) : Clause :=
  bif i == 3642 then [(76, false), (80, true), (4, false), (7, false), (18, false), (21, false), (24, false), (19, false), (8, true), (64, true), (6, true), (13, false), (16, false)] else
  bif i == 3643 then [(7, false), (18, false), (21, false), (132, true), (8, true), (64, true), (6, true), (13, false), (16, false)] else
  bif i == 3644 then [(75, false), (73, false)] else
  bif i == 3645 then [(12, false), (103, true), (18, false), (21, false), (24, false), (20, false), (16, false)] else
  bif i == 3646 then [(10, true), (12, true), (73, false), (23, false), (27, true), (21, false), (24, false), (19, false), (20, false), (39, true), (64, true), (16, false), (26, false)] else
  bif i == 3647 then [(8, true), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  []

noncomputable def databaseRLLRLLLRLR (i : Nat) : Clause :=
  bif i == 3648 then [(15, false), (75, true), (80, true), (140, false), (69, false), (2, false), (171, false), (18, false), (23, false), (21, false), (32, true), (20, false), (39, true), (64, true), (16, false), (26, false)] else
  bif i == 3649 then [(132, true), (76, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3650 then [(9, false), (105, false), (12, true), (21, false), (132, false), (64, true), (13, false), (16, false)] else
  bif i == 3651 then [(105, false), (20, false), (21, false), (24, false), (18, false), (132, false), (76, false), (8, false), (64, true), (6, true), (13, false), (16, false)] else
  bif i == 3652 then [(77, true), (27, true), (15, false), (12, true), (118, true), (21, false), (14, true), (198, false), (18, false), (132, false), (8, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3653 then [(118, true), (21, false), (14, true), (24, false), (18, false), (76, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  []

noncomputable def databaseRLLRLLLRL (i : Nat) : Clause :=
  bif i.blt 3648 then databaseRLLRLLLRLL i else databaseRLLRLLLRLR i

noncomputable def databaseRLLRLLLRRL (i : Nat) : Clause :=
  bif i == 3654 then [(10, true), (80, true), (93, true), (12, true), (15, false), (21, false), (76, false), (13, false), (16, false)] else
  bif i == 3655 then [(69, false), (10, false), (141, false), (113, false), (12, true), (27, true), (118, false), (21, false), (32, true), (18, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3656 then [(84, true), (12, true), (15, false), (21, false), (76, false), (13, false), (16, false), (26, false)] else
  bif i == 3657 then [(7, false), (280, true), (10, false), (31, true), (134, true), (27, true), (15, false), (118, false), (24, false), (18, false), (8, false), (64, true), (13, false), (16, false), (26, false)] else
  bif i == 3658 then [(141, false), (10, false), (93, true), (31, true), (92, false), (15, false), (118, false), (21, false), (104, false), (24, false), (18, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3659 then [(141, true), (118, false), (14, true), (132, false), (127, false)] else
  []

noncomputable def databaseRLLRLLLRRR (i : Nat) : Clause :=
  bif i == 3660 then [(15, false), (141, false), (118, false), (21, false), (104, false), (24, false), (18, false), (76, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3661 then [(142, true), (10, false), (20, true), (105, false), (118, false), (132, false), (13, false), (16, false), (127, false)] else
  bif i == 3662 then [(10, false), (20, true), (105, false), (118, false), (21, false), (132, false), (76, false), (5, false), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3663 then [(21, false), (14, true), (24, false), (18, false), (76, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3664 then [(10, true), (85, true), (21, true), (14, true), (24, false), (76, false), (8, false), (5, false), (6, true), (13, false), (16, false), (127, false)] else
  bif i == 3665 then [(119, false), (142, true), (14, true), (127, false)] else
  bif i == 3666 then [(142, true), (10, false), (21, true), (14, true), (132, false), (64, true), (127, false)] else
  []

noncomputable def databaseRLLRLLLRR (i : Nat) : Clause :=
  bif i.blt 3660 then databaseRLLRLLLRRL i else databaseRLLRLLLRRR i

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i.blt 3654 then databaseRLLRLLLRL i else databaseRLLRLLLRR i

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 3642 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRLLL (i : Nat) : Clause :=
  bif i == 3667 then [(14, true), (24, false), (18, false), (76, false), (64, true), (6, true), (13, false), (16, false), (26, false)] else
  bif i == 3668 then [(133, true), (21, true), (14, false), (18, false), (8, false), (64, true), (13, false), (26, false)] else
  bif i == 3669 then [(10, true), (1, false), (3, false), (85, true), (76, false), (5, false), (6, true)] else
  bif i == 3670 then [(19, true), (128, false), (109, false), (13, false), (12, true), (16, false), (142, true), (77, true), (85, true), (64, true)] else
  bif i == 3671 then [(129, false), (109, false), (13, false), (12, true), (16, false), (142, true), (77, true), (85, true), (64, true)] else
  bif i == 3672 then [(142, true), (4, false), (124, false), (118, false), (9, false)] else
  []

noncomputable def databaseRLLRLLRLLR (i : Nat) : Clause :=
  bif i == 3673 then [(19, true), (109, false), (21, true), (92, true), (128, false), (118, false), (76, false)] else
  bif i == 3674 then [(14, true), (19, false), (103, true), (21, true), (128, false), (143, true), (10, false), (64, true)] else
  bif i == 3675 then [(4, false), (124, false), (118, false), (69, false), (9, false), (10, false), (12, true), (13, false), (16, false), (64, true)] else
  bif i == 3676 then [(124, false), (118, false), (9, false), (10, false), (11, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3677 then [(22, true), (17, true), (14, true), (3, false), (124, true), (120, false), (69, false), (10, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3678 then [(122, false), (104, false), (17, true), (3, false), (143, true), (8, false), (13, false)] else
  []

noncomputable def databaseRLLRLLRLL (i : Nat) : Clause :=
  bif i.blt 3673 then databaseRLLRLLRLLL i else databaseRLLRLLRLLR i

noncomputable def databaseRLLRLLRLRL (i : Nat) : Clause :=
  bif i == 3679 then [(92, true), (119, true), (115, true), (22, false), (17, true), (14, true), (118, false), (69, false), (12, true), (13, false), (16, false), (64, true)] else
  bif i == 3680 then [(58, false), (118, false), (9, false), (10, false), (11, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3681 then [(133, true), (114, true), (19, true), (118, false), (10, false), (11, false), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3682 then [(17, false), (133, false), (69, false), (9, false), (11, false), (8, false), (13, false), (64, true)] else
  bif i == 3683 then [(14, true), (103, true), (17, true), (133, false), (19, true), (69, false), (9, false), (10, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3684 then [(173, false), (32, true), (29, true), (28, true), (26, true), (280, true), (15, false), (3, false)] else
  []

noncomputable def databaseRLLRLLRLRR (i : Nat) : Clause :=
  bif i == 3685 then [(134, true), (280, true), (122, false), (119, false), (6, false), (15, false), (3, false), (1, false), (14, false), (4, false), (74, true), (8, false), (13, false), (16, false), (0, false)] else
  bif i == 3686 then [(18, false), (6, false), (3, false), (14, false), (124, true), (10, false), (8, false), (13, false)] else
  bif i == 3687 then [(92, true), (15, false), (3, false), (1, false), (14, false), (133, false), (19, true), (4, false), (124, true), (69, false), (74, true), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3688 then [(15, false), (114, true), (19, true), (118, false), (74, true), (12, true), (8, false), (13, false), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3689 then [(114, true), (19, true), (118, false), (74, true), (12, true), (8, false), (13, false), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3690 then [(29, true), (172, false), (210, true), (14, false), (6, false), (22, false), (32, true)] else
  bif i == 3691 then [(30, false), (180, false), (219, false), (14, false), (6, false), (22, false), (23, false), (25, false), (280, true), (3, false), (32, true), (9, false), (16, false)] else
  []

noncomputable def databaseRLLRLLRLR (i : Nat) : Clause :=
  bif i.blt 3685 then databaseRLLRLLRLRL i else databaseRLLRLLRLRR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i.blt 3679 then databaseRLLRLLRLL i else databaseRLLRLLRLR i

noncomputable def databaseRLLRLLRRLL (i : Nat) : Clause :=
  bif i == 3692 then [(181, false), (217, false), (280, true), (32, true)] else
  bif i == 3693 then [(172, false), (217, false), (14, false), (6, false), (22, false), (23, false), (25, false), (280, true), (3, false), (32, true), (9, false), (16, false)] else
  bif i == 3694 then [(31, false), (14, false), (6, false), (28, true), (22, false), (23, false), (25, false), (280, true), (3, false), (32, true), (26, true), (4, false), (9, false), (13, false), (16, false)] else
  bif i == 3695 then [(217, false), (31, true), (14, false), (171, false), (6, false), (22, false), (23, false), (25, false), (280, true), (3, false), (32, true), (9, false), (16, false)] else
  bif i == 3696 then [(219, false), (190, true), (174, false), (41, false), (14, false), (168, false), (198, false), (280, true), (3, false), (127, true)] else
  bif i == 3697 then [(34, true), (174, false), (41, false), (14, false), (168, false), (280, true), (3, false), (32, true), (127, true), (11, false), (0, false)] else
  []

noncomputable def databaseRLLRLLRRLR (i : Nat) : Clause :=
  bif i == 3698 then [(19, true), (118, false), (74, true), (12, true), (8, false), (13, false), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3699 then [(14, false), (23, false), (123, false), (118, false), (9, false), (10, false), (11, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3700 then [(92, true), (14, true), (22, true), (124, true), (120, false), (69, false), (9, false), (10, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3701 then [(182, false), (32, true), (280, true)] else
  bif i == 3702 then [(32, true), (280, true), (172, false), (30, true), (15, false), (24, false), (21, false), (11, false)] else
  bif i == 3703 then [(118, false), (74, true), (12, true), (8, false), (13, false), (16, false), (77, true), (85, true), (64, true)] else
  []

noncomputable def databaseRLLRLLRRL (i : Nat) : Clause :=
  bif i.blt 3698 then databaseRLLRLLRRLL i else databaseRLLRLLRRLR i

noncomputable def databaseRLLRLLRRRL (i : Nat) : Clause :=
  bif i == 3704 then [(30, true), (172, false), (32, true), (280, true), (21, false), (11, false)] else
  bif i == 3705 then [(172, false), (32, true), (280, true), (20, false), (21, false), (10, false), (11, false)] else
  bif i == 3706 then [(38, true), (37, true), (218, false), (30, false), (32, true), (280, true), (179, false)] else
  bif i == 3707 then [(261, true), (47, true), (220, false)] else
  bif i == 3708 then [(26, true), (176, false), (261, true), (38, true), (40, true), (32, true), (280, true), (20, false)] else
  bif i == 3709 then [(19, true), (142, true), (15, true), (20, false), (21, false), (9, false), (12, true), (8, false), (13, false), (16, false), (77, true), (85, true), (64, true)] else
  []

noncomputable def databaseRLLRLLRRRR (i : Nat) : Clause :=
  bif i == 3710 then [(23, false), (30, false), (19, false), (142, true), (17, true), (15, true), (9, false), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3711 then [(124, false), (19, false), (129, true), (70, true), (15, true), (21, false), (9, false), (11, false), (12, true), (13, false), (16, false), (64, true)] else
  bif i == 3712 then [(132, false), (23, false), (142, true), (15, true), (21, false), (9, false), (11, false), (12, true), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3713 then [(12, true), (8, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3714 then [(9, false), (132, false), (20, false), (21, false), (1, false), (3, false), (12, false), (13, false), (16, false), (64, true)] else
  bif i == 3715 then [(142, true), (105, false), (132, false), (20, false), (3, false), (8, false), (13, false)] else
  bif i == 3716 then [(23, true), (120, false), (7, false), (143, true), (105, false), (125, false), (2, false), (12, false)] else
  []

noncomputable def databaseRLLRLLRRR (i : Nat) : Clause :=
  bif i.blt 3710 then databaseRLLRLLRRRL i else databaseRLLRLLRRRR i

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i.blt 3704 then databaseRLLRLLRRL i else databaseRLLRLLRRR i

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 3692 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 3667 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLLLL (i : Nat) : Clause :=
  bif i == 3717 then [(118, true), (12, false), (8, false), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3718 then [(121, false), (125, false), (18, true), (105, false), (2, false), (12, false)] else
  bif i == 3719 then [(91, true), (19, false), (13, false), (16, false)] else
  bif i == 3720 then [(125, false), (18, true), (105, false), (118, false), (2, false), (12, false), (8, false), (13, false), (16, false), (75, true), (5, false)] else
  bif i == 3721 then [(19, false), (20, true), (25, false), (18, true), (105, false), (120, false), (13, false), (16, false)] else
  bif i == 3722 then [(133, true), (121, false), (19, true), (20, true), (24, false), (25, false)] else
  []

noncomputable def databaseRLLRLRLLLR (i : Nat) : Clause :=
  bif i == 3723 then [(18, true), (105, false), (118, false), (12, false), (8, false), (13, false), (16, false), (75, true), (64, true)] else
  bif i == 3724 then [(91, true), (121, false), (23, true), (18, false), (105, false), (2, false), (12, false)] else
  bif i == 3725 then [(121, false), (23, true), (18, false), (105, false), (2, false), (12, false), (78, false), (0, false)] else
  bif i == 3726 then [(125, true), (19, false), (23, true), (18, false), (113, false), (120, false), (1, false), (12, false), (13, false), (16, false), (0, false)] else
  bif i == 3727 then [(105, false), (118, false), (12, false), (8, false), (13, false), (16, false), (75, true), (64, true)] else
  bif i == 3728 then [(14, false), (2, false), (12, false), (8, false), (16, false), (79, true), (5, false)] else
  []

noncomputable def databaseRLLRLRLLL (i : Nat) : Clause :=
  bif i.blt 3723 then databaseRLLRLRLLLL i else databaseRLLRLRLLLR i

noncomputable def databaseRLLRLRLLRL (i : Nat) : Clause :=
  bif i == 3729 then [(10, true), (14, true), (118, false), (12, false), (8, false), (13, false), (16, false), (75, true), (64, true)] else
  bif i == 3730 then [(24, false), (18, false), (10, false), (15, false), (14, true), (12, false), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3731 then [(143, true), (21, true), (128, false), (10, false), (14, true), (103, true), (64, true)] else
  bif i == 3732 then [(21, true), (125, false), (23, true), (10, false), (14, true), (103, true), (2, false), (12, false), (13, false), (64, true)] else
  bif i == 3733 then [(119, false), (143, true), (128, false), (14, true)] else
  bif i == 3734 then [(19, false), (143, true), (125, false), (23, true), (10, false), (14, true), (120, false), (13, false), (16, false)] else
  []

noncomputable def databaseRLLRLRLLRR (i : Nat) : Clause :=
  bif i == 3735 then [(18, false), (12, false), (8, false), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3736 then [(125, false), (143, true), (121, false), (19, true), (18, true), (20, true), (15, false), (1, false), (2, false), (12, false), (13, false), (16, false), (64, true)] else
  bif i == 3737 then [(30, true), (219, false), (28, false), (170, false), (29, true), (280, true), (31, true), (32, true), (24, false), (15, false)] else
  bif i == 3738 then [(199, true), (30, false), (27, false), (187, false), (32, true), (24, false)] else
  bif i == 3739 then [(22, false), (280, true), (11, false), (17, false), (72, true), (32, true), (24, false), (134, true), (19, true), (20, true), (10, false), (15, false), (1, false), (2, false), (3, false), (12, false), (8, false), (16, false)] else
  bif i == 3740 then [(170, true), (22, true), (128, true)] else
  bif i == 3741 then [(33, true), (39, true), (180, false), (170, false), (29, true), (280, true), (32, true)] else
  []

noncomputable def databaseRLLRLRLLR (i : Nat) : Clause :=
  bif i.blt 3735 then databaseRLLRLRLLRL i else databaseRLLRLRLLRR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i.blt 3729 then databaseRLLRLRLLL i else databaseRLLRLRLLR i

noncomputable def databaseRLLRLRLRLL (i : Nat) : Clause :=
  bif i == 3742 then [(39, true), (180, false), (170, false), (7, false), (29, true), (23, false), (280, true), (32, true), (24, false), (10, false), (15, false), (13, false), (64, true)] else
  bif i == 3743 then [(280, true), (11, false), (17, false), (72, true), (24, false), (128, true), (134, true), (19, true), (10, false), (15, false), (12, false), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3744 then [(143, true), (19, true), (12, false), (8, false), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3745 then [(22, true), (32, true), (24, false), (122, false), (128, true), (280, true), (91, true), (18, true), (10, false), (15, false), (3, false), (104, false), (13, false), (64, true)] else
  bif i == 3746 then [(176, false), (23, false), (26, true), (17, true), (29, true), (22, false), (32, true), (24, false), (115, true), (280, true), (91, true), (10, false), (15, false), (3, false), (13, false), (64, true)] else
  bif i == 3747 then [(33, false), (42, true), (228, true), (23, false), (22, false), (91, true), (10, false), (13, false), (64, true)] else
  []

noncomputable def databaseRLLRLRLRLR (i : Nat) : Clause :=
  bif i == 3748 then [(42, true), (261, true), (34, true), (39, true), (31, false), (23, false), (179, false), (22, false), (32, true), (143, false), (10, false), (13, false), (64, true)] else
  bif i == 3749 then [(193, true), (252, true), (27, false), (24, false), (91, true), (2, false), (13, false), (16, false), (5, false)] else
  bif i == 3750 then [(24, false), (122, false), (128, true), (143, false), (18, true), (10, false), (15, false), (12, false), (8, false), (13, false), (16, false), (64, true)] else
  bif i == 3751 then [(19, true), (12, false), (8, false), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3752 then [(114, false), (127, false), (69, false), (143, true), (20, true), (15, false), (1, false), (13, false), (16, false), (64, true)] else
  bif i == 3753 then [(8, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  []

noncomputable def databaseRLLRLRLRL (i : Nat) : Clause :=
  bif i.blt 3748 then databaseRLLRLRLRLL i else databaseRLLRLRLRLR i

noncomputable def databaseRLLRLRLRRL (i : Nat) : Clause :=
  bif i == 3754 then [(127, false), (6, false), (70, false), (14, true), (108, true), (10, false), (15, false), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3755 then [(70, false), (14, true), (108, true), (104, false), (10, false), (15, false), (73, true), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3756 then [(125, true), (113, false), (18, false), (23, false), (12, false), (19, true), (20, true), (13, false), (16, false), (64, true)] else
  bif i == 3757 then [(123, true), (11, false), (12, false), (7, false), (108, true), (20, true), (10, false), (143, true), (13, false), (16, false), (64, true)] else
  bif i == 3758 then [(134, true), (18, false), (123, false), (12, false), (19, true), (20, true), (15, false)] else
  bif i == 3759 then [(18, false), (103, true), (123, false), (11, false), (12, false), (1, false), (19, true), (14, true), (10, false), (15, false), (69, false), (78, false), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRLRLRRR (i : Nat) : Clause :=
  bif i == 3760 then [(113, false), (127, false), (11, false), (19, true), (20, true), (69, false), (78, false), (16, false), (64, true)] else
  bif i == 3761 then [(14, true), (108, true), (104, false), (10, false), (15, false), (8, true), (73, true), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3762 then [(108, true), (104, false), (10, false), (15, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3763 then [(114, false), (20, true), (15, false), (8, true), (13, false), (16, false), (64, true)] else
  bif i == 3764 then [(110, false), (1, false), (11, false), (10, false), (15, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3765 then [(1, false), (11, false), (10, false), (15, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3766 then [(1, true), (10, false), (8, true), (73, true), (13, false), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRLRLRR (i : Nat) : Clause :=
  bif i.blt 3760 then databaseRLLRLRLRRL i else databaseRLLRLRLRRR i

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i.blt 3754 then databaseRLLRLRLRL i else databaseRLLRLRLRR i

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 3742 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRLLL (i : Nat) : Clause :=
  bif i == 3767 then [(10, false), (15, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3768 then [(15, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3769 then [(10, true), (15, true), (8, true), (73, true), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3770 then [(115, false), (8, true), (13, false), (64, true)] else
  bif i == 3771 then [(110, false), (11, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3772 then [(132, true), (11, false), (1, false), (10, false), (8, true), (73, true), (13, false), (16, false)] else
  []

noncomputable def databaseRLLRLRRLLR (i : Nat) : Clause :=
  bif i == 3773 then [(123, false), (21, true), (6, false), (142, true), (132, false), (108, true), (1, false), (10, false), (104, false), (13, false), (79, true), (64, true)] else
  bif i == 3774 then [(127, false), (121, false), (22, false), (21, true), (6, false), (142, true), (132, false), (10, false), (64, true)] else
  bif i == 3775 then [(18, true), (24, false), (25, false), (121, false), (19, true), (23, false), (114, true), (142, true), (108, true), (11, false), (1, false), (75, true), (5, false)] else
  bif i == 3776 then [(6, false), (142, true), (132, false), (108, true), (11, false), (1, false), (10, false), (15, true), (13, false), (16, false), (79, true), (64, true)] else
  bif i == 3777 then [(172, false), (189, false), (280, true), (176, false), (25, false), (21, false), (20, false), (18, false), (11, false), (10, false)] else
  bif i == 3778 then [(189, false), (280, true), (28, true), (31, true), (24, false), (25, false), (21, false), (20, false), (29, true), (18, false), (26, true), (11, false), (10, false)] else
  []

noncomputable def databaseRLLRLRRLL (i : Nat) : Clause :=
  bif i.blt 3773 then databaseRLLRLRRLLL i else databaseRLLRLRRLLR i

noncomputable def databaseRLLRLRRLRL (i : Nat) : Clause :=
  bif i == 3779 then [(280, true), (28, true), (31, true), (24, false), (25, false), (21, false), (20, false), (2, false), (29, true), (18, false), (12, false), (26, true), (11, false), (10, false), (13, false)] else
  bif i == 3780 then [(142, true), (11, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3781 then [(123, false), (105, false), (12, false), (121, false), (6, false), (143, true), (0, false)] else
  bif i == 3782 then [(11, false), (13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3783 then [(22, false), (142, true), (17, true), (6, false), (10, false), (15, true), (13, false), (16, false)] else
  bif i == 3784 then [(18, false), (2, false), (142, true), (109, false), (6, false), (12, false), (10, false), (15, true), (0, false)] else
  []

noncomputable def databaseRLLRLRRLRR (i : Nat) : Clause :=
  bif i == 3785 then [(13, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3786 then [(142, true), (9, false), (6, false), (15, true), (18, true), (13, true), (16, false), (77, true), (64, true)] else
  bif i == 3787 then [(182, false), (33, true), (280, true)] else
  bif i == 3788 then [(132, true), (2, false), (7, false), (69, false), (280, true), (84, true), (116, true), (9, false), (78, false), (1, false), (15, true), (18, true), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  bif i == 3789 then [(12, true), (119, true), (17, false), (14, false), (4, false), (69, false), (84, true), (133, true), (9, false), (78, false), (16, false), (77, true), (64, true)] else
  bif i == 3790 then [(29, true), (28, true), (26, true), (30, true), (23, false), (199, false), (171, false), (33, true), (280, true)] else
  bif i == 3791 then [(24, false), (199, false), (171, false), (33, true), (25, false), (17, false), (14, false), (2, false), (4, false), (7, false), (69, false), (280, true), (84, true), (133, true), (9, false), (78, false), (10, false), (16, false), (77, true), (64, true)] else
  []

noncomputable def databaseRLLRLRRLR (i : Nat) : Clause :=
  bif i.blt 3785 then databaseRLLRLRRLRL i else databaseRLLRLRRLRR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i.blt 3779 then databaseRLLRLRRLL i else databaseRLLRLRRLR i

noncomputable def databaseRLLRLRRRLL (i : Nat) : Clause :=
  bif i == 3792 then [(125, false), (25, false), (17, false), (14, false), (2, false), (4, false), (7, false), (69, false), (84, true), (133, true), (9, false), (78, false), (16, false), (77, true), (64, true)] else
  bif i == 3793 then [(172, false), (219, false), (199, true), (30, true), (24, false), (182, true), (198, false), (17, false), (280, true), (10, false)] else
  bif i == 3794 then [(171, false), (33, true), (25, false), (17, false), (14, false), (2, false), (4, false), (7, false), (69, false), (280, true), (84, true), (133, true), (9, false), (78, false), (10, false), (16, false), (77, true), (64, true)] else
  bif i == 3795 then [(25, false), (17, false), (14, false), (2, false), (7, false), (69, false), (280, true), (84, true), (133, true), (9, false), (78, false), (1, false), (10, false), (16, false), (77, true), (64, true)] else
  bif i == 3796 then [(8, true), (280, true), (143, true), (9, false), (78, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  bif i == 3797 then [(14, false), (17, false), (8, false), (10, false), (16, false), (77, true), (5, false)] else
  []

noncomputable def databaseRLLRLRRRLR (i : Nat) : Clause :=
  bif i == 3798 then [(17, false), (69, false), (8, false), (280, true), (84, true), (143, true), (9, false), (78, false), (1, false), (15, true), (109, false), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  bif i == 3799 then [(76, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3800 then [(132, true), (14, false), (9, false), (12, false), (6, false), (64, true)] else
  bif i == 3801 then [(194, false), (32, true), (33, true), (24, false), (280, true), (180, false), (23, false), (14, false), (4, false), (12, false), (1, false)] else
  bif i == 3802 then [(200, false), (189, true), (280, true), (180, false), (171, false)] else
  bif i == 3803 then [(32, true), (39, false), (191, false), (260, true), (29, false), (33, true), (24, false), (280, true), (180, false), (171, false), (22, false), (23, false), (14, false), (4, false), (12, false), (1, false)] else
  bif i == 3804 then [(32, false), (260, true), (22, false), (23, false), (14, false), (12, false)] else
  []

noncomputable def databaseRLLRLRRRL (i : Nat) : Clause :=
  bif i.blt 3798 then databaseRLLRLRRRLL i else databaseRLLRLRRRLR i

noncomputable def databaseRLLRLRRRRL (i : Nat) : Clause :=
  bif i == 3805 then [(199, false), (33, true), (127, true), (20, false), (24, false), (280, true), (28, true), (22, false), (23, false), (30, true), (14, false), (2, false), (4, false), (26, true), (11, false), (12, false), (1, false)] else
  bif i == 3806 then [(181, true), (25, false), (28, true), (23, false), (30, true), (26, true)] else
  bif i == 3807 then [(199, false), (181, false), (127, true), (20, false), (24, false), (280, true), (91, true), (28, true), (22, false), (23, false), (30, true), (14, false), (2, false), (4, false), (26, true), (11, false), (12, false), (1, false)] else
  bif i == 3808 then [(32, true), (199, true), (181, false), (20, false), (280, true), (171, false), (173, false), (2, false), (11, false)] else
  bif i == 3809 then [(24, false), (280, true), (91, true), (28, true), (30, true), (14, false), (2, false), (4, false), (9, false), (108, false), (21, true), (11, false), (12, false), (1, false), (105, false), (18, true)] else
  bif i == 3810 then [(32, false), (181, false), (280, true), (91, true), (22, false), (23, false), (14, false), (12, false)] else
  []

noncomputable def databaseRLLRLRRRRR (i : Nat) : Clause :=
  bif i == 3811 then [(14, false), (9, false), (108, false), (11, false), (12, false), (6, false), (105, false), (18, true), (10, false), (16, false), (64, true)] else
  bif i == 3812 then [(32, true), (173, false), (181, false), (171, false), (23, false), (280, true), (20, false), (91, true), (2, false), (11, false)] else
  bif i == 3813 then [(38, true), (192, true), (42, true), (181, false), (22, false), (23, false), (280, true), (11, false), (12, false), (1, false), (0, false)] else
  bif i == 3814 then [(9, false), (108, false), (11, false), (12, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3815 then [(34, false), (44, true), (42, true), (229, true), (25, false), (23, false), (12, false), (1, false), (16, false)] else
  bif i == 3816 then [(193, true), (177, true), (42, true), (38, false), (32, false), (261, true)] else
  bif i == 3817 then [(42, true), (38, false), (32, false), (280, true), (25, false), (181, false), (171, false), (23, false), (12, false), (1, false), (16, false)] else
  []

noncomputable def databaseRLLRLRRRR (i : Nat) : Clause :=
  bif i.blt 3811 then databaseRLLRLRRRRL i else databaseRLLRLRRRRR i

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i.blt 3805 then databaseRLLRLRRRL i else databaseRLLRLRRRR i

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 3792 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 3767 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 3717 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLLLL (i : Nat) : Clause :=
  bif i == 3818 then [(123, false), (32, false), (78, false), (115, false), (120, false), (16, false), (0, false)] else
  bif i == 3819 then [(32, false), (280, true), (25, false), (181, false), (171, false), (23, false), (78, false), (115, false), (120, false), (11, false), (12, false), (1, false), (16, false), (0, false)] else
  bif i == 3820 then [(42, true), (32, true), (280, true), (181, false)] else
  bif i == 3821 then [(38, true), (32, true), (280, true), (181, false), (23, false), (12, false), (1, false)] else
  bif i == 3822 then [(280, true), (25, false), (181, false), (173, false), (171, false), (23, false), (78, false), (115, false), (120, false), (11, false), (12, false), (1, false), (16, false), (0, false)] else
  bif i == 3823 then [(158, true), (78, false), (115, false), (12, false), (16, false)] else
  []

noncomputable def databaseRLLRRLLLLR (i : Nat) : Clause :=
  bif i == 3824 then [(181, false), (173, false), (171, false), (23, false), (2, false), (78, false), (110, false), (21, true), (11, false), (12, false), (1, false), (15, true), (18, true), (13, true), (16, false), (0, false)] else
  bif i == 3825 then [(25, true), (2, false), (78, false), (115, false), (21, true), (12, false), (105, false), (18, true), (16, false)] else
  bif i == 3826 then [(8, false), (110, false), (12, false), (15, true), (10, false), (13, true), (16, false)] else
  bif i == 3827 then [(208, true), (191, false), (28, true), (23, false), (25, false), (26, true)] else
  bif i == 3828 then [(32, false), (261, true), (40, true), (23, false), (22, false), (14, false), (12, false)] else
  bif i == 3829 then [(29, false), (31, false), (32, true), (217, false), (38, true), (28, true), (23, false), (14, false), (24, false), (19, false), (25, false), (280, true), (26, true)] else
  []

noncomputable def databaseRLLRRLLLL (i : Nat) : Clause :=
  bif i.blt 3824 then databaseRLLRRLLLLL i else databaseRLLRRLLLLR i

noncomputable def databaseRLLRRLLLRL (i : Nat) : Clause :=
  bif i == 3830 then [(31, false), (32, true), (217, false), (30, false), (28, true), (23, false), (22, false), (14, false), (24, false), (19, false), (25, false), (280, true), (26, true), (6, false)] else
  bif i == 3831 then [(181, true), (28, true), (23, false), (22, false), (14, false), (24, false), (19, false), (20, false), (25, false), (280, true), (26, true), (12, false), (6, false), (10, false)] else
  bif i == 3832 then [(28, true), (23, false), (2, false), (78, false), (26, true), (110, false), (11, false), (12, false), (1, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (0, false)] else
  bif i == 3833 then [(108, false), (11, false), (12, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (75, true), (64, true)] else
  bif i == 3834 then [(8, true), (2, false), (78, false), (115, false), (17, false), (12, false)] else
  bif i == 3835 then [(20, true), (2, false), (115, false), (23, false), (17, false), (12, false)] else
  []

noncomputable def databaseRLLRRLLLRR (i : Nat) : Clause :=
  bif i == 3836 then [(78, false), (128, true), (115, false), (23, false), (17, false), (12, false), (6, false), (16, false), (75, true), (64, true)] else
  bif i == 3837 then [(125, false), (2, false), (128, true), (115, false), (17, false), (12, false)] else
  bif i == 3838 then [(26, true), (280, true), (28, true), (33, true), (25, false), (30, true), (29, true), (23, false)] else
  bif i == 3839 then [(199, true), (31, false), (260, true), (32, false), (39, false), (26, false), (186, false), (23, false), (12, false), (1, false), (6, false), (16, false)] else
  bif i == 3840 then [(143, false), (28, true), (33, true), (25, false), (30, true), (20, false), (2, false), (128, true), (29, true), (23, false), (17, false), (11, false), (12, false), (1, false), (6, false), (16, false)] else
  bif i == 3841 then [(115, false), (23, false), (17, false), (11, false), (12, false), (6, false), (16, false), (75, true), (64, true)] else
  bif i == 3842 then [(83, true), (24, false), (2, false), (71, false), (119, false), (14, false), (17, false), (12, false), (6, false), (134, true), (64, true)] else
  []

noncomputable def databaseRLLRRLLLR (i : Nat) : Clause :=
  bif i.blt 3836 then databaseRLLRRLLLRL i else databaseRLLRRLLLRR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i.blt 3830 then databaseRLLRRLLLL i else databaseRLLRRLLLR i

noncomputable def databaseRLLRRLLRLL (i : Nat) : Clause :=
  bif i == 3843 then [(2, false), (119, false), (20, true), (8, true), (14, false), (17, false), (12, false), (6, false), (105, false), (18, true), (64, true)] else
  bif i == 3844 then [(23, false), (11, false), (12, false), (6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (75, true), (64, true)] else
  bif i == 3845 then [(60, true), (84, true), (12, false), (6, false), (75, true), (64, true)] else
  bif i == 3846 then [(121, false), (2, false), (23, true), (17, false), (12, false), (6, false), (134, true), (105, false), (0, false)] else
  bif i == 3847 then [(83, true), (78, false), (20, false), (2, false), (23, true), (17, false), (129, true), (12, false), (16, false)] else
  bif i == 3848 then [(78, false), (20, false), (2, false), (23, true), (17, false), (120, false), (12, false), (114, false), (16, false)] else
  []

noncomputable def databaseRLLRRLLRLR (i : Nat) : Clause :=
  bif i == 3849 then [(143, true), (4, false), (9, false), (123, false), (118, false), (15, true), (109, false), (13, true)] else
  bif i == 3850 then [(6, false), (15, true), (18, true), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3851 then [(118, false), (9, false), (123, false), (6, true), (15, true), (109, false), (13, true), (16, false), (64, true)] else
  bif i == 3852 then [(132, false), (14, false), (9, false), (23, true), (6, true), (105, false), (18, true), (16, false), (64, true)] else
  bif i == 3853 then [(171, false), (182, true), (280, true), (12, false), (198, false), (31, true), (3, false), (29, true), (21, false)] else
  bif i == 3854 then [(17, false), (1, false), (2, false), (3, false), (22, false), (24, false), (25, false), (19, false), (14, false), (21, false), (9, false), (6, true), (141, false), (10, false), (16, false), (77, true), (85, true), (5, false)] else
  []

noncomputable def databaseRLLRRLLRL (i : Nat) : Clause :=
  bif i.blt 3849 then databaseRLLRRLLRLL i else databaseRLLRRLLRLR i

noncomputable def databaseRLLRRLLRRL (i : Nat) : Clause :=
  bif i == 3855 then [(14, false), (21, false), (9, false), (23, true), (6, true), (105, false), (18, true), (10, false), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3856 then [(58, false), (70, true), (24, false), (280, true), (84, true), (17, false), (20, false), (9, false), (143, true), (15, true), (109, false), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  bif i == 3857 then [(7, true), (4, false), (84, true), (6, true), (16, false), (0, false)] else
  bif i == 3858 then [(3, false), (7, false), (22, false), (17, false), (9, false), (77, true), (64, true)] else
  bif i == 3859 then [(9, false), (23, true), (6, true), (15, true), (18, true), (10, false), (13, true), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3860 then [(8, false), (7, false), (12, false), (143, true), (15, true), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRLLRRR (i : Nat) : Clause :=
  bif i == 3861 then [(174, false), (177, true), (172, false), (21, false), (17, false), (25, false), (280, true)] else
  bif i == 3862 then [(172, false), (261, true), (31, true), (3, false), (21, false), (22, false), (17, false), (25, false), (20, false), (280, true), (76, true), (10, false)] else
  bif i == 3863 then [(30, false), (29, false), (261, true), (180, false), (3, false), (21, false), (20, false), (280, true), (76, true), (10, false)] else
  bif i == 3864 then [(219, false), (181, false), (33, true), (22, false), (280, true), (12, false)] else
  bif i == 3865 then [(7, false), (76, true), (74, false), (23, true), (6, true), (15, true), (18, true), (10, false), (13, true), (16, false), (85, true), (64, true)] else
  bif i == 3866 then [(23, true), (15, true), (18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3867 then [(7, true), (70, true), (78, false), (12, false), (6, true), (15, true), (109, false), (10, false), (13, true), (16, false)] else
  []

noncomputable def databaseRLLRRLLRR (i : Nat) : Clause :=
  bif i.blt 3861 then databaseRLLRRLLRRL i else databaseRLLRRLLRRR i

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i.blt 3855 then databaseRLLRRLLRL i else databaseRLLRRLLRR i

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 3843 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRLLL (i : Nat) : Clause :=
  bif i == 3868 then [(78, false), (11, false), (12, false), (23, false), (6, true), (15, true), (18, true), (10, false), (13, true), (16, false), (85, true), (64, true)] else
  bif i == 3869 then [(17, false), (14, false), (2, false), (7, false), (11, false), (12, false), (23, false), (133, true)] else
  bif i == 3870 then [(14, false), (2, false), (4, false), (7, false), (9, false), (11, false), (12, false), (23, false), (143, true), (105, false), (18, true)] else
  bif i == 3871 then [(7, false), (9, false), (11, false), (12, false), (23, false), (143, true), (15, true), (18, true), (13, true), (64, true)] else
  bif i == 3872 then [(11, false), (12, false), (23, false), (6, true), (15, true), (18, true), (10, false), (13, true), (16, false), (85, true), (64, true)] else
  bif i == 3873 then [(12, false), (15, true), (18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  []

noncomputable def databaseRLLRRLRLLR (i : Nat) : Clause :=
  bif i == 3874 then [(7, false), (9, false), (78, false), (11, false), (23, false), (6, true), (114, false), (109, false), (10, false), (13, true), (64, true)] else
  bif i == 3875 then [(15, true), (18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3876 then [(114, false), (14, false), (7, true), (9, false), (11, false), (12, true), (20, true), (16, false), (64, true)] else
  bif i == 3877 then [(23, false), (19, false), (280, true), (133, true), (1, false), (17, false), (14, false), (9, false), (11, false), (20, true), (15, false), (16, false), (64, true)] else
  bif i == 3878 then [(14, false), (7, true), (9, false), (73, true), (12, true), (15, false), (18, true), (10, false), (113, false), (104, false), (16, false), (77, true), (64, true)] else
  bif i == 3879 then [(7, true), (9, false), (73, true), (12, true), (15, false), (18, true), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  []

noncomputable def databaseRLLRRLRLL (i : Nat) : Clause :=
  bif i.blt 3874 then databaseRLLRRLRLLL i else databaseRLLRRLRLLR i

noncomputable def databaseRLLRRLRLRL (i : Nat) : Clause :=
  bif i == 3880 then [(114, false), (69, false), (7, false), (11, false), (12, true), (20, true), (15, false), (16, false), (64, true)] else
  bif i == 3881 then [(142, false), (14, false), (17, false), (7, false), (9, false), (11, false), (12, true), (15, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3882 then [(12, true), (18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3883 then [(19, true), (133, true), (20, true)] else
  bif i == 3884 then [(127, true), (9, false), (11, false), (8, true), (14, false), (17, false), (133, true), (12, false), (141, false), (20, true), (15, false), (16, false), (64, true)] else
  bif i == 3885 then [(9, false), (11, false), (14, false), (17, false), (133, true), (12, false), (141, false), (15, false), (10, false), (16, false), (77, true), (85, true), (64, true)] else
  []

noncomputable def databaseRLLRRLRLRR (i : Nat) : Clause :=
  bif i == 3886 then [(121, true), (73, true), (11, false), (19, false), (8, true), (17, false), (124, true), (12, false), (20, true), (15, false), (16, false), (64, true)] else
  bif i == 3887 then [(32, false), (280, true), (1, false), (181, false), (171, false), (22, false), (23, false), (25, false), (11, false), (14, false), (12, false), (281, true), (16, false), (0, false)] else
  bif i == 3888 then [(11, false), (14, false), (17, false), (133, true), (12, false), (141, false), (15, false), (10, false), (16, false), (77, true), (85, true), (64, true)] else
  bif i == 3889 then [(23, false), (9, false), (73, true), (8, true), (14, false), (17, false), (133, true), (12, false), (20, true), (77, true), (64, true)] else
  bif i == 3890 then [(142, true), (18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3891 then [(6, true), (22, false), (8, true), (14, false), (123, false), (84, true), (12, false), (118, false), (18, true), (104, false), (64, true)] else
  bif i == 3892 then [(110, false), (6, false), (69, false), (123, false), (84, true), (20, true), (15, false), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRLRLR (i : Nat) : Clause :=
  bif i.blt 3886 then databaseRLLRRLRLRL i else databaseRLLRRLRLRR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i.blt 3880 then databaseRLLRRLRLL i else databaseRLLRRLRLR i

noncomputable def databaseRLLRRLRRLL (i : Nat) : Clause :=
  bif i == 3893 then [(22, false), (8, true), (14, false), (123, false), (84, true), (12, false), (20, true), (15, false), (18, true), (13, true), (16, false), (75, true), (64, true)] else
  bif i == 3894 then [(134, true), (6, false), (124, false), (69, false), (14, false), (84, true), (20, true), (15, false), (16, false), (64, true)] else
  bif i == 3895 then [(6, false), (124, false), (69, false), (14, false), (84, true), (12, false), (20, true), (15, false), (113, false), (16, false), (64, true)] else
  bif i == 3896 then [(14, false), (23, true), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (75, true), (64, true)] else
  bif i == 3897 then [(128, false), (114, false), (20, true), (16, false), (64, true)] else
  bif i == 3898 then [(83, true), (2, false), (1, false), (6, false), (22, false), (105, false), (127, false), (12, false), (20, true), (18, true), (16, false)] else
  []

noncomputable def databaseRLLRRLRRLR (i : Nat) : Clause :=
  bif i == 3899 then [(6, false), (22, false), (105, false), (123, false), (84, true), (12, false), (20, true), (15, false), (18, true), (16, false), (79, true), (64, true)] else
  bif i == 3900 then [(76, false), (17, false), (6, true), (22, false), (92, true), (12, false)] else
  bif i == 3901 then [(23, true), (92, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3902 then [(7, true), (11, false), (6, true), (84, true), (12, false), (10, false)] else
  bif i == 3903 then [(11, false), (280, true), (6, true), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3904 then [(6, true), (142, false), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  []

noncomputable def databaseRLLRRLRRL (i : Nat) : Clause :=
  bif i.blt 3899 then databaseRLLRRLRRLL i else databaseRLLRRLRRLR i

noncomputable def databaseRLLRRLRRRL (i : Nat) : Clause :=
  bif i == 3905 then [(29, true), (177, true), (171, false), (198, false), (7, false), (280, true), (30, true), (23, false), (15, false)] else
  bif i == 3906 then [(181, false), (29, false), (180, false), (38, true), (26, false), (198, false), (184, false), (14, false), (280, true), (1, false), (23, false), (12, false)] else
  bif i == 3907 then [(26, false), (182, true), (198, false), (184, false), (28, true), (21, false), (22, true), (14, false), (128, true), (7, false), (280, true), (30, true), (2, false), (1, false), (23, false), (12, false), (15, false), (16, false)] else
  bif i == 3908 then [(19, true), (7, false), (4, false), (280, true), (143, true), (9, false), (2, false), (1, false), (23, false), (12, false), (20, true), (15, false), (18, true), (10, false), (13, true), (16, false), (0, false)] else
  bif i == 3909 then [(123, false), (125, false), (69, false), (134, true), (6, false), (23, false), (84, true), (20, true), (15, false), (18, true), (13, true), (16, false), (64, true)] else
  bif i == 3910 then [(181, false), (22, false), (14, false), (33, true), (280, true), (1, false), (23, false), (12, false)] else
  []

noncomputable def databaseRLLRRLRRRR (i : Nat) : Clause :=
  bif i == 3911 then [(14, false), (33, true), (19, false), (7, false), (280, true), (134, true), (9, false), (2, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3912 then [(105, false), (7, false), (143, true), (2, false), (23, false), (12, false), (20, true), (18, true)] else
  bif i == 3913 then [(260, true), (172, false), (181, false), (22, false), (14, false), (280, true), (1, false), (23, false), (12, false)] else
  bif i == 3914 then [(76, false), (142, false), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3915 then [(32, true), (171, false), (173, false), (44, true), (181, false), (280, true), (1, false), (23, false), (12, false)] else
  bif i == 3916 then [(32, false), (181, false), (280, true), (14, false), (22, false), (11, false), (1, false), (23, false), (12, false), (0, false)] else
  bif i == 3917 then [(181, false), (280, true), (14, false), (22, false), (11, false), (2, false), (1, false), (6, false), (23, false), (12, false), (0, false)] else
  []

noncomputable def databaseRLLRRLRRR (i : Nat) : Clause :=
  bif i.blt 3911 then databaseRLLRRLRRRL i else databaseRLLRRLRRRR i

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i.blt 3905 then databaseRLLRRLRRL i else databaseRLLRRLRRR i

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 3893 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 3868 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLLLL (i : Nat) : Clause :=
  bif i == 3918 then [(78, false), (8, true), (22, false), (11, false), (2, false), (23, false), (84, true), (12, false), (20, true), (15, false), (18, true), (104, false)] else
  bif i == 3919 then [(108, false), (181, true), (28, true), (30, true), (69, false), (6, false), (23, false), (84, true), (20, true), (15, false), (13, true), (16, false), (64, true)] else
  bif i == 3920 then [(181, true), (28, true), (30, true), (69, false), (22, false), (11, false), (2, false), (6, false), (23, false), (84, true), (12, false), (20, true), (15, false), (18, true), (13, true), (16, false), (64, true)] else
  bif i == 3921 then [(158, true), (22, false), (11, false), (2, false), (23, false), (142, false), (12, false), (20, true), (15, false), (18, true), (104, false)] else
  bif i == 3922 then [(143, true), (110, false), (22, false), (11, false), (2, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3923 then [(108, false), (280, true), (22, false), (11, false), (2, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRRLLLR (i : Nat) : Clause :=
  bif i == 3924 then [(19, true), (280, true), (22, false), (11, false), (2, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3925 then [(14, false), (280, true), (22, false), (11, false), (2, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3926 then [(9, false), (26, true), (28, true), (25, false), (29, true), (17, false), (280, true), (2, false), (1, false), (23, false), (16, false)] else
  bif i == 3927 then [(22, false), (11, false), (2, false), (6, false), (23, false), (142, false), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3928 then [(19, false), (123, false), (11, false), (6, false), (23, false), (84, true), (12, false), (15, false), (18, true), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3929 then [(171, false), (182, true), (198, false), (30, true), (29, true), (7, false), (280, true), (23, false), (15, false)] else
  []

noncomputable def databaseRLLRRRLLL (i : Nat) : Clause :=
  bif i.blt 3924 then databaseRLLRRRLLLL i else databaseRLLRRRLLLR i

noncomputable def databaseRLLRRRLLRL (i : Nat) : Clause :=
  bif i == 3930 then [(28, true), (169, true), (9, false), (29, true), (17, false), (280, true), (128, true), (22, true), (2, false), (1, false), (23, false), (16, false)] else
  bif i == 3931 then [(18, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3932 then [(9, false), (84, true), (11, false), (105, false), (12, false), (23, false), (15, false), (18, false), (10, false), (113, false), (64, true)] else
  bif i == 3933 then [(7, true), (19, true), (78, false), (84, true), (11, false), (12, false), (20, true), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3934 then [(17, false), (2, false), (78, false), (84, true), (11, false), (12, false), (15, false), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3935 then [(7, true), (114, false), (84, true), (11, false), (12, false), (20, true), (18, false), (10, false), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRRLLRR (i : Nat) : Clause :=
  bif i == 3936 then [(114, false), (84, true), (11, false), (12, false), (23, false), (15, false), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3937 then [(84, true), (11, false), (105, false), (12, false), (23, false), (15, false), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3938 then [(142, true), (105, false), (20, true), (15, false), (18, false), (113, false), (16, false)] else
  bif i == 3939 then [(12, false), (23, false), (15, false), (18, false), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3940 then [(17, false), (8, false), (69, false), (53, true), (280, true), (9, false), (78, false), (11, false), (23, false), (20, true), (15, false), (18, false), (113, false), (16, false), (64, true)] else
  bif i == 3941 then [(3, false), (53, true), (105, false), (84, true), (9, false), (11, false), (12, true), (23, false), (20, true), (15, false), (18, false), (113, false), (16, false), (64, true)] else
  bif i == 3942 then [(8, false), (4, false), (2, false), (84, true), (9, false), (11, false), (10, false), (16, false), (0, false)] else
  []

noncomputable def databaseRLLRRRLLR (i : Nat) : Clause :=
  bif i.blt 3936 then databaseRLLRRRLLRL i else databaseRLLRRRLLRR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i.blt 3930 then databaseRLLRRRLLL i else databaseRLLRRRLLR i

noncomputable def databaseRLLRRRLRLL (i : Nat) : Clause :=
  bif i == 3943 then [(53, true), (105, false), (84, true), (9, false), (11, false), (12, true), (23, false), (15, false), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3944 then [(17, false), (69, false), (4, false), (3, false), (280, true), (78, false), (11, false), (23, false), (15, false), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3945 then [(105, false), (84, true), (9, false), (11, false), (12, true), (23, false), (15, false), (18, false), (10, false), (113, false), (16, false), (64, true)] else
  bif i == 3946 then [(7, true), (14, false), (84, true), (134, true), (9, false), (11, false), (12, true), (20, true), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3947 then [(84, true), (9, false), (11, false), (12, true), (23, false), (15, false), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3948 then [(2, false), (14, false), (7, true), (73, true), (11, false), (18, false), (10, false), (5, false)] else
  []

noncomputable def databaseRLLRRRLRLR (i : Nat) : Clause :=
  bif i == 3949 then [(23, false), (15, false), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3950 then [(142, true), (4, false), (9, false), (123, false), (20, true), (15, false), (18, false), (13, true), (16, false)] else
  bif i == 3951 then [(84, true), (109, false), (7, true), (9, false), (11, false), (12, true), (127, false), (20, true), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3952 then [(7, true), (9, false), (73, true), (11, false), (12, true), (123, false), (15, false), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3953 then [(12, true), (15, false), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3954 then [(9, false), (105, false), (12, false), (123, false), (20, true), (15, false), (18, false), (113, false), (16, false)] else
  []

noncomputable def databaseRLLRRRLRL (i : Nat) : Clause :=
  bif i.blt 3949 then databaseRLLRRRLRLL i else databaseRLLRRRLRLR i

noncomputable def databaseRLLRRRLRRL (i : Nat) : Clause :=
  bif i == 3955 then [(114, false), (11, false), (72, true), (84, true), (12, false), (123, false), (15, false), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3956 then [(15, false), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3957 then [(12, false), (123, false), (20, true), (15, true), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3958 then [(69, true), (9, false), (11, false), (10, false)] else
  bif i == 3959 then [(84, true), (19, false), (109, true), (9, false), (11, false), (123, false), (20, true), (15, true), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3960 then [(19, false), (109, true), (9, false), (123, false), (20, true), (15, true), (18, false), (10, false), (13, true), (16, false), (77, true), (64, true)] else
  []

noncomputable def databaseRLLRRRLRRR (i : Nat) : Clause :=
  bif i == 3961 then [(123, false), (20, true), (15, true), (18, false), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3962 then [(109, false), (9, false), (11, false), (12, true), (22, false), (23, false), (20, true), (15, true), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3963 then [(114, false), (121, false), (17, false), (9, false), (91, false), (78, false), (11, false), (22, false), (23, false), (20, true), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3964 then [(14, false), (17, false), (69, false), (9, false), (73, true), (78, false), (22, false), (23, false), (20, true), (18, false), (10, false), (113, false), (16, false), (77, true), (64, true)] else
  bif i == 3965 then [(12, true), (20, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3966 then [(53, true), (7, false), (11, false), (106, false), (12, false), (22, false), (20, true), (18, false), (16, false)] else
  bif i == 3967 then [(11, false), (106, false), (12, false), (22, false), (20, true), (18, false), (10, false), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRRLRR (i : Nat) : Clause :=
  bif i.blt 3961 then databaseRLLRRRLRRL i else databaseRLLRRRLRRR i

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i.blt 3955 then databaseRLLRRRLRL i else databaseRLLRRRLRR i

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 3943 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRLLL (i : Nat) : Clause :=
  bif i == 3968 then [(20, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3969 then [(22, false), (106, false), (9, false), (12, false), (76, false), (20, false), (18, false), (16, false), (75, true), (64, true)] else
  bif i == 3970 then [(17, false), (22, true), (133, true), (114, false), (78, false), (12, false), (20, false), (18, false), (16, false), (0, false)] else
  bif i == 3971 then [(11, true), (20, false), (15, true), (18, false), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3972 then [(132, true), (142, false), (12, false), (127, false), (11, false), (20, false), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3973 then [(115, false), (12, false), (123, false), (11, false), (20, false), (18, false), (10, false), (16, false), (64, true)] else
  []

noncomputable def databaseRLLRRRRLLR (i : Nat) : Clause :=
  bif i == 3974 then [(6, false), (109, true), (134, true), (12, false), (123, false), (11, false), (18, false), (16, false), (64, true)] else
  bif i == 3975 then [(12, false), (22, true), (11, false), (20, false), (15, true), (18, false), (10, false), (13, true), (16, false), (64, true)] else
  bif i == 3976 then [(106, false), (142, true), (20, false)] else
  bif i == 3977 then [(109, true), (14, false), (133, true), (11, false), (20, false)] else
  bif i == 3978 then [(6, true), (9, false), (73, true), (78, false), (11, false), (20, false), (15, true), (18, false), (10, false), (13, true), (64, true)] else
  bif i == 3979 then [(109, false), (118, false), (6, false), (143, true), (9, false), (123, false), (15, true), (18, false), (10, false), (13, true), (64, true)] else
  []

noncomputable def databaseRLLRRRRLL (i : Nat) : Clause :=
  bif i.blt 3974 then databaseRLLRRRRLLL i else databaseRLLRRRRLLR i

noncomputable def databaseRLLRRRRLRL (i : Nat) : Clause :=
  bif i == 3980 then [(22, true), (10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3981 then [(6, false), (109, true), (114, false), (127, false), (22, false), (11, false), (16, false), (64, true)] else
  bif i == 3982 then [(12, false), (6, true), (17, false), (84, true), (22, false), (11, false), (10, false), (16, false), (64, true)] else
  bif i == 3983 then [(109, true), (22, false), (20, false), (15, true), (18, false), (10, false), (13, true), (16, false), (79, true), (64, true)] else
  bif i == 3984 then [(180, false), (188, false), (32, true), (33, true), (26, false), (29, true), (170, false), (6, false), (280, true), (16, false)] else
  bif i == 3985 then [(32, true), (33, true), (185, false), (26, false), (29, true), (3, false), (8, false), (28, true), (19, false), (6, false), (280, true), (128, true), (24, true), (11, false), (20, false), (10, false), (16, false)] else
  []

noncomputable def databaseRLLRRRRLRR (i : Nat) : Clause :=
  bif i == 3986 then [(26, false), (29, true), (3, false), (8, false), (2, false), (19, false), (280, true), (91, true), (128, true), (22, false), (11, false), (20, false), (18, false), (10, false), (16, false), (5, false)] else
  bif i == 3987 then [(32, false), (26, true), (78, false), (1, false), (115, false), (22, false), (11, false), (20, false), (18, false), (10, false), (16, false), (0, false)] else
  bif i == 3988 then [(30, false), (32, true), (26, true), (175, false), (8, false), (28, true), (19, false), (280, true), (22, false), (11, false), (20, false), (10, false), (0, false)] else
  bif i == 3989 then [(29, true), (78, false), (115, false), (22, false), (11, false), (20, false), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3990 then [(26, true), (38, true), (78, false), (1, false), (115, false), (22, false), (11, false), (20, false), (18, false), (10, false), (16, false), (0, false)] else
  bif i == 3991 then [(78, false), (115, false), (22, false), (11, false), (20, false), (18, false), (10, false), (16, false), (64, true)] else
  bif i == 3992 then [(29, false), (32, true), (180, false), (30, true), (2, false), (28, true), (19, false), (1, false), (23, false), (25, false), (280, true), (91, true), (11, false), (20, false), (18, false), (16, false)] else
  []

noncomputable def databaseRLLRRRRLR (i : Nat) : Clause :=
  bif i.blt 3986 then databaseRLLRRRRLRL i else databaseRLLRRRRLRR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i.blt 3980 then databaseRLLRRRRLL i else databaseRLLRRRRLR i

noncomputable def databaseRLLRRRRRLL (i : Nat) : Clause :=
  bif i == 3993 then [(26, false), (29, true), (32, true), (180, false), (170, false), (2, false), (19, false), (280, true), (91, true), (18, false), (10, false), (16, false), (5, false)] else
  bif i == 3994 then [(10, false), (16, false), (79, true), (85, true), (64, true)] else
  bif i == 3995 then [(30, true), (32, true), (171, false), (29, true), (280, true)] else
  bif i == 3996 then [(173, false), (181, false), (32, true), (26, true), (28, true), (29, true), (280, true)] else
  bif i == 3997 then [(38, true), (173, true), (181, false), (32, true), (280, true)] else
  bif i == 3998 then [(181, false), (32, true), (26, true), (28, true), (29, true), (280, true)] else
  []

noncomputable def databaseRLLRRRRRLR (i : Nat) : Clause :=
  bif i == 3999 then [(260, true), (200, true), (246, false), (38, false), (31, false), (30, false), (186, false)] else
  bif i == 4000 then [(217, true), (227, true), (42, false), (39, true), (190, true), (199, true), (38, false), (31, false), (30, false), (261, true)] else
  bif i == 4001 then [(35, true), (47, false), (42, false), (218, true), (190, true), (199, true), (38, false), (31, false), (261, true)] else
  bif i == 4002 then [(217, false), (42, false), (39, true), (190, true), (199, true), (38, false), (27, false), (173, true), (261, true), (19, false)] else
  bif i == 4003 then [(42, false), (39, true), (199, true), (38, false), (27, false), (173, true), (30, false), (261, true), (32, true), (19, false)] else
  bif i == 4004 then [(39, true), (199, true), (38, false), (27, false), (173, true), (30, false), (261, true), (32, true), (19, false)] else
  bif i == 4005 then [(38, false), (27, false), (173, true), (30, false), (32, true), (180, false), (280, true), (19, false), (16, false), (5, false)] else
  []

noncomputable def databaseRLLRRRRRL (i : Nat) : Clause :=
  bif i.blt 3999 then databaseRLLRRRRRLL i else databaseRLLRRRRRLR i

noncomputable def databaseRLLRRRRRRL (i : Nat) : Clause :=
  bif i == 4006 then [(200, true), (189, false), (35, false), (39, false), (38, true), (31, false), (32, true)] else
  bif i == 4007 then [(259, true), (35, false), (30, false)] else
  bif i == 4008 then [(217, true), (36, false), (35, false), (260, true), (31, false), (30, false)] else
  bif i == 4009 then [(35, false), (39, false), (38, true), (31, false), (30, false), (32, true), (180, false), (280, true)] else
  bif i == 4010 then [(39, false), (38, true), (27, false), (173, true), (30, false), (32, true), (180, false), (280, true)] else
  bif i == 4011 then [(32, true), (26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  []

noncomputable def databaseRLLRRRRRRR (i : Nat) : Clause :=
  bif i == 4012 then [(200, true), (47, false), (260, true), (190, false), (184, false), (186, false)] else
  bif i == 4013 then [(47, false), (190, false), (173, true), (41, false), (32, false), (180, false), (280, true)] else
  bif i == 4014 then [(46, false), (173, true), (217, true), (35, true), (32, false), (180, false), (280, true)] else
  bif i == 4015 then [(38, true), (46, true), (186, false), (189, false), (32, false), (180, false), (280, true)] else
  bif i == 4016 then [(173, true), (217, true), (261, true), (35, true), (30, false), (32, false), (180, false), (280, true)] else
  bif i == 4017 then [(198, true), (38, false), (40, false), (35, true)] else
  bif i == 4018 then [(38, false), (173, false), (40, false), (35, true), (171, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLLRRRRRR (i : Nat) : Clause :=
  bif i.blt 4012 then databaseRLLRRRRRRL i else databaseRLLRRRRRRR i

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i.blt 4006 then databaseRLLRRRRRL i else databaseRLLRRRRRR i

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  bif i.blt 3993 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  bif i.blt 3968 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  bif i.blt 3918 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  bif i.blt 3818 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i.blt 3617 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLLLL (i : Nat) : Clause :=
  bif i == 4019 then [(251, false), (39, false), (191, false), (181, false), (35, true), (30, false), (280, true)] else
  bif i == 4020 then [(42, true), (33, false), (39, false), (191, false), (181, false), (41, false), (35, true), (30, false), (280, true)] else
  bif i == 4021 then [(33, false), (39, false), (38, true), (181, false), (41, false), (35, true), (30, false), (280, true)] else
  bif i == 4022 then [(217, true), (35, true), (30, false), (32, false), (171, false), (29, true), (280, true)] else
  bif i == 4023 then [(181, false), (38, true), (219, false), (189, false), (280, true)] else
  bif i == 4024 then [(38, true), (219, false), (189, false), (32, false), (171, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLLLLR (i : Nat) : Clause :=
  bif i == 4025 then [(181, true), (35, true), (30, false), (26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  bif i == 4026 then [(198, true), (38, false), (35, true), (30, false), (32, false)] else
  bif i == 4027 then [(35, true), (30, false), (26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  bif i == 4028 then [(260, true), (38, false), (35, false), (30, false)] else
  bif i == 4029 then [(217, true), (219, false), (198, true), (261, true), (38, false), (35, false), (30, false)] else
  bif i == 4030 then [(42, false), (217, false), (198, true), (261, true), (38, false), (35, false), (30, false), (32, false)] else
  []

noncomputable def databaseRLRLLLLLL (i : Nat) : Clause :=
  bif i.blt 4025 then databaseRLRLLLLLLL i else databaseRLRLLLLLLR i

noncomputable def databaseRLRLLLLLRL (i : Nat) : Clause :=
  bif i == 4031 then [(217, false), (198, true), (261, true), (38, false), (35, false), (30, false), (32, false)] else
  bif i == 4032 then [(181, false), (38, false), (35, false), (30, false), (32, false), (280, true)] else
  bif i == 4033 then [(219, true), (222, false), (38, false), (35, false), (30, false), (171, false), (29, true), (280, true)] else
  bif i == 4034 then [(217, true), (219, false), (43, true), (31, false), (38, false), (35, false), (30, false), (32, false), (262, true), (180, false), (280, true)] else
  bif i == 4035 then [(40, false), (225, true), (220, false), (36, false), (38, false), (35, false), (30, false), (262, true)] else
  bif i == 4036 then [(208, true), (217, false), (222, false), (31, false), (27, false), (38, false), (35, false), (30, false), (262, true), (171, false), (29, true)] else
  []

noncomputable def databaseRLRLLLLLRR (i : Nat) : Clause :=
  bif i == 4037 then [(42, false), (40, true), (261, true), (217, false), (219, false), (27, false), (173, true), (199, true), (38, false), (35, false), (32, false), (19, false)] else
  bif i == 4038 then [(40, true), (261, true), (19, false), (217, false), (219, false), (27, false), (173, true), (199, true), (38, false), (35, false), (32, false)] else
  bif i == 4039 then [(38, false), (30, false), (26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  bif i == 4040 then [(232, false), (42, false), (261, true), (38, true), (180, false), (280, true)] else
  bif i == 4041 then [(40, false), (217, false), (261, true), (38, true), (35, false), (30, false), (180, false), (280, true)] else
  bif i == 4042 then [(47, true), (41, false), (219, false), (38, true), (171, false), (29, true), (280, true)] else
  bif i == 4043 then [(199, false), (41, false), (39, false), (36, false), (219, false), (210, true), (171, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLLLR (i : Nat) : Clause :=
  bif i.blt 4037 then databaseRLRLLLLLRL i else databaseRLRLLLLLRR i

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  bif i.blt 4031 then databaseRLRLLLLLL i else databaseRLRLLLLLR i

noncomputable def databaseRLRLLLLRLL (i : Nat) : Clause :=
  bif i == 4044 then [(232, true), (40, true), (36, false), (219, false), (38, true), (210, true), (35, false), (171, false), (29, true), (280, true)] else
  bif i == 4045 then [(217, false), (38, true), (35, false), (30, false), (32, false), (171, false), (29, true), (280, true)] else
  bif i == 4046 then [(219, false), (227, false), (217, true), (174, true), (38, true), (32, false), (171, false), (29, true), (280, true)] else
  bif i == 4047 then [(232, false), (41, false), (38, true), (171, false), (29, true), (280, true)] else
  bif i == 4048 then [(209, true), (46, false), (41, false), (38, true), (171, false), (29, true)] else
  bif i == 4049 then [(46, false), (39, false), (224, false), (231, false), (41, false), (38, true), (210, true), (32, false), (171, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLLRLR (i : Nat) : Clause :=
  bif i == 4050 then [(30, false), (26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  bif i == 4051 then [(46, true), (38, true), (181, false), (280, true)] else
  bif i == 4052 then [(210, true), (41, false), (46, false), (191, false), (30, true), (32, false), (171, false), (29, true)] else
  bif i == 4053 then [(217, true), (38, true), (30, true), (32, false), (26, true), (28, true), (29, true), (280, true)] else
  bif i == 4054 then [(38, true), (30, true), (32, false), (26, true), (28, true), (29, true), (280, true)] else
  bif i == 4055 then [(198, false), (38, false), (173, false), (171, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLLRL (i : Nat) : Clause :=
  bif i.blt 4050 then databaseRLRLLLLRLL i else databaseRLRLLLLRLR i

noncomputable def databaseRLRLLLLRRL (i : Nat) : Clause :=
  bif i == 4056 then [(39, false), (31, false), (219, false), (38, false), (173, false), (171, false), (29, true), (280, true)] else
  bif i == 4057 then [(39, true), (217, false), (198, true), (38, false), (261, true)] else
  bif i == 4058 then [(217, false), (38, false), (30, true), (171, false), (29, true), (280, true)] else
  bif i == 4059 then [(260, true), (39, true), (198, true)] else
  bif i == 4060 then [(26, true), (28, true), (29, true), (280, true), (19, false), (16, false), (5, false)] else
  bif i == 4061 then [(199, true), (193, false), (39, true), (30, false), (38, false), (33, true)] else
  []

noncomputable def databaseRLRLLLLRRR (i : Nat) : Clause :=
  bif i == 4062 then [(39, true), (173, true), (180, false), (38, false), (33, true), (26, false), (280, true)] else
  bif i == 4063 then [(171, false), (38, false), (33, true), (26, false), (29, true), (280, true)] else
  bif i == 4064 then [(128, false), (21, true), (105, false), (134, true), (143, true)] else
  bif i == 4065 then [(173, true), (105, false), (39, false), (27, false), (38, false), (33, true), (26, false), (179, false), (280, true), (134, true), (11, false), (12, false), (143, true), (9, false), (16, false), (0, false)] else
  bif i == 4066 then [(31, false), (190, true), (32, false), (105, false), (39, false), (27, false), (26, false), (19, false), (134, true), (11, false), (12, false), (143, true), (9, false), (16, false), (0, false)] else
  bif i == 4067 then [(39, false), (38, false), (28, true), (29, true), (280, true), (19, false), (134, true), (11, false), (12, false), (143, true), (9, false), (16, false), (64, true)] else
  bif i == 4068 then [(36, true), (199, true), (39, true), (33, true)] else
  []

noncomputable def databaseRLRLLLLRR (i : Nat) : Clause :=
  bif i.blt 4062 then databaseRLRLLLLRRL i else databaseRLRLLLLRRR i

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i.blt 4056 then databaseRLRLLLLRL i else databaseRLRLLLLRR i

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 4044 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRLLL (i : Nat) : Clause :=
  bif i == 4069 then [(18, true), (105, false), (32, false), (27, false), (26, false), (134, true), (12, false), (10, true), (16, false)] else
  bif i == 4070 then [(36, true), (200, true), (180, false), (39, true), (38, false), (33, true), (280, true)] else
  bif i == 4071 then [(180, false), (39, true), (27, false), (38, false), (33, true), (26, false), (170, false), (29, true), (280, true), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4072 then [(102, true), (17, false), (38, false), (26, false), (11, false), (12, false), (73, true), (9, false), (64, true)] else
  bif i == 4073 then [(36, false), (173, true), (39, true), (27, false), (38, false), (33, true), (26, false), (179, false), (280, true), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4074 then [(188, false), (193, false), (173, true), (39, true), (201, true), (26, false), (179, false), (280, true)] else
  []

noncomputable def databaseRLRLLLRLLR (i : Nat) : Clause :=
  bif i == 4075 then [(260, true), (188, true), (173, true), (39, true), (201, true), (38, false), (33, true), (26, false)] else
  bif i == 4076 then [(43, true), (224, false), (200, true), (261, true), (189, false), (219, false), (38, false), (33, true)] else
  bif i == 4077 then [(32, false), (200, true), (261, true), (36, true), (39, true), (27, false), (38, false), (33, true), (26, false), (19, false)] else
  bif i == 4078 then [(38, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4079 then [(47, true), (173, true), (261, true), (190, true), (39, true), (26, false)] else
  bif i == 4080 then [(189, false), (209, true), (39, true), (38, true), (33, true), (26, false), (170, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLRLL (i : Nat) : Clause :=
  bif i.blt 4075 then databaseRLRLLLRLLL i else databaseRLRLLLRLLR i

noncomputable def databaseRLRLLLRLRL (i : Nat) : Clause :=
  bif i == 4081 then [(173, true), (261, true), (189, true), (39, true), (26, false)] else
  bif i == 4082 then [(173, false), (209, true), (39, true), (38, true), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4083 then [(209, true), (39, true), (38, true), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4084 then [(39, true), (38, true), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4085 then [(35, false), (109, false), (17, false), (217, false), (47, false), (44, false), (27, false), (123, false), (37, false), (232, true), (118, false), (26, false), (19, false), (11, false), (143, true), (78, false), (9, false), (13, true), (64, true)] else
  bif i == 4086 then [(219, false), (27, false), (37, false), (187, false), (260, true), (173, true), (189, false), (39, false), (38, true), (26, false), (179, false), (280, true), (19, false), (11, false), (12, false), (73, true), (143, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLRLLLRLRR (i : Nat) : Clause :=
  bif i == 4087 then [(18, true), (47, false), (8, true), (27, false), (37, false), (132, false), (118, false), (30, false), (108, true), (12, false), (73, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  bif i == 4088 then [(18, false), (190, true), (40, false), (41, false), (27, false), (32, true), (260, true), (30, false), (39, false), (38, true), (26, false), (179, false), (280, true), (9, false), (0, false)] else
  bif i == 4089 then [(47, true), (37, false), (32, true), (260, true), (280, true)] else
  bif i == 4090 then [(27, false), (37, false), (32, true), (260, true), (173, true), (189, false), (39, false), (38, true), (26, false), (179, false), (280, true), (19, false), (11, false), (12, false), (73, true), (143, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  bif i == 4091 then [(37, false), (32, true), (260, true), (173, true), (189, false), (39, false), (38, true), (26, false), (28, true), (175, false), (280, true), (19, false), (11, false), (12, false), (73, true), (143, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  bif i == 4092 then [(32, true), (260, true), (173, true), (189, false), (39, false), (38, true), (26, false), (28, true), (175, false), (280, true), (19, false), (11, false), (12, false), (73, true), (143, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  bif i == 4093 then [(259, true), (32, false), (21, true), (30, false), (31, false), (39, false), (28, true), (29, true), (280, true), (19, false), (12, false), (10, true), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLRLLLRLR (i : Nat) : Clause :=
  bif i.blt 4087 then databaseRLRLLLRLRL i else databaseRLRLLLRLRR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i.blt 4081 then databaseRLRLLLRLL i else databaseRLRLLLRLR i

noncomputable def databaseRLRLLLRRLL (i : Nat) : Clause :=
  bif i == 4094 then [(192, false), (210, true), (32, false), (173, true), (189, false), (39, false), (26, false), (28, true), (175, false), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4095 then [(102, true), (6, false), (27, false), (23, true), (32, false), (129, true), (108, true), (19, false), (12, false), (9, false), (64, true)] else
  bif i == 4096 then [(6, false), (27, false), (23, true), (32, false), (21, true), (26, false), (19, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4097 then [(27, false), (23, true), (32, false), (21, true), (26, false), (19, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4098 then [(32, false), (173, true), (189, false), (38, true), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4099 then [(173, true), (189, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLRLLLRRLR (i : Nat) : Clause :=
  bif i == 4100 then [(30, false), (7, true), (259, true), (190, true), (26, false), (19, false), (73, true), (16, false)] else
  bif i == 4101 then [(32, true), (176, false), (189, false), (38, true), (33, true), (28, true), (29, true), (280, true), (19, false), (11, false), (73, true), (143, true), (78, false), (9, false), (13, true), (16, false), (64, true)] else
  bif i == 4102 then [(259, true), (37, false), (32, false)] else
  bif i == 4103 then [(210, true), (30, true), (27, false), (32, false), (180, false), (199, false), (39, false), (191, false), (26, false), (170, false), (29, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4104 then [(30, true), (27, false), (32, false), (180, false), (189, false), (39, false), (38, true), (26, false), (170, false), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4105 then [(259, true), (27, false), (189, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  []

noncomputable def databaseRLRLLLRRL (i : Nat) : Clause :=
  bif i.blt 4100 then databaseRLRLLLRRLL i else databaseRLRLLLRRLR i

noncomputable def databaseRLRLLLRRRL (i : Nat) : Clause :=
  bif i == 4106 then [(102, true), (129, true), (4, false), (21, false), (23, true), (27, false), (32, false), (108, true), (19, false), (12, false), (9, false)] else
  bif i == 4107 then [(27, false), (189, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4108 then [(189, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (73, true), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4109 then [(259, true), (174, true), (189, true)] else
  bif i == 4110 then [(199, false), (210, true), (171, false), (32, false), (35, false), (36, false), (38, true), (29, true), (280, true)] else
  bif i == 4111 then [(217, false), (37, false), (171, false), (32, false), (35, false), (38, true), (198, false), (29, true), (280, true)] else
  []

noncomputable def databaseRLRLLLRRRR (i : Nat) : Clause :=
  bif i == 4112 then [(46, false), (217, true), (174, true), (171, false), (32, false), (189, true), (39, false), (38, true), (29, true), (280, true)] else
  bif i == 4113 then [(171, false), (32, false), (189, true), (39, false), (38, true), (182, true), (198, false), (29, true), (280, true)] else
  bif i == 4114 then [(32, false), (189, true), (38, true), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (64, true)] else
  bif i == 4115 then [(129, false), (17, false), (26, false), (134, true), (10, true), (16, false)] else
  bif i == 4116 then [(14, false), (23, true), (129, true), (1, false), (2, false), (4, false), (17, false), (27, false), (19, false), (11, false), (12, false), (9, false), (74, false), (113, false), (16, false), (85, true), (0, false)] else
  bif i == 4117 then [(21, true), (119, true), (114, false), (23, true), (2, false), (17, false), (12, false), (78, false), (16, false)] else
  bif i == 4118 then [(23, true), (1, false), (2, false), (4, false), (109, false), (17, false), (27, false), (26, false), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (85, true), (64, true)] else
  []

noncomputable def databaseRLRLLLRRR (i : Nat) : Clause :=
  bif i.blt 4112 then databaseRLRLLLRRRL i else databaseRLRLLLRRRR i

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i.blt 4106 then databaseRLRLLLRRL i else databaseRLRLLLRRR i

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 4094 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 4069 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLLLL (i : Nat) : Clause :=
  bif i == 4119 then [(27, false), (28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (85, true), (64, true)] else
  bif i == 4120 then [(28, true), (29, true), (280, true), (19, false), (11, false), (12, false), (9, false), (10, true), (13, true), (16, false), (85, true), (64, true)] else
  bif i == 4121 then [(210, true), (260, true), (39, false), (32, true), (171, false), (33, true), (28, false), (29, true)] else
  bif i == 4122 then [(64, true), (18, false), (13, false), (22, true), (129, true), (12, false), (6, false), (16, false), (92, true)] else
  bif i == 4123 then [(8, false), (2, false), (23, false), (64, true), (105, true), (18, false), (11, false), (6, false)] else
  bif i == 4124 then [(79, true), (64, true), (105, true), (18, false), (12, false), (6, false), (10, true), (16, false), (85, true)] else
  []

noncomputable def databaseRLRLLRLLLR (i : Nat) : Clause :=
  bif i == 4125 then [(105, true), (18, false), (7, false), (8, false), (143, true), (6, false), (64, true), (17, true), (10, false), (16, false), (77, true)] else
  bif i == 4126 then [(23, true), (128, true), (21, true), (133, true), (18, false), (16, false)] else
  bif i == 4127 then [(127, false), (13, true), (23, false), (118, false), (12, true), (133, true), (14, true), (74, false), (79, false), (109, false), (84, true)] else
  bif i == 4128 then [(12, true), (105, false), (14, true), (18, false), (74, false), (79, false), (64, true), (109, false), (16, false), (92, true)] else
  bif i == 4129 then [(23, false), (280, true), (106, true), (12, false), (133, true), (114, false), (18, false), (7, false), (8, false), (6, false), (64, true), (10, false), (16, false)] else
  bif i == 4130 then [(18, false), (64, true), (17, true), (10, false), (16, false), (92, true)] else
  []

noncomputable def databaseRLRLLRLLL (i : Nat) : Clause :=
  bif i.blt 4125 then databaseRLRLLRLLLL i else databaseRLRLLRLLLR i

noncomputable def databaseRLRLLRLLRL (i : Nat) : Clause :=
  bif i == 4131 then [(105, true), (14, true), (133, true), (7, false), (64, true), (10, false), (16, false)] else
  bif i == 4132 then [(12, false), (133, true), (110, false), (7, false), (8, false), (143, true), (64, true), (10, false), (16, false)] else
  bif i == 4133 then [(104, true), (9, true), (69, true), (64, true), (16, false), (92, true)] else
  bif i == 4134 then [(64, true), (17, true), (10, false), (16, false), (92, true)] else
  bif i == 4135 then [(132, true), (8, false), (12, false), (16, false)] else
  bif i == 4136 then [(110, false), (8, false), (102, false), (7, false), (6, false), (76, true), (143, true), (10, false), (16, false), (65, true)] else
  []

noncomputable def databaseRLRLLRLLRR (i : Nat) : Clause :=
  bif i == 4137 then [(133, true), (120, false), (13, false), (24, true), (18, false), (58, false), (8, false), (83, true), (16, false), (65, true)] else
  bif i == 4138 then [(13, false), (20, false), (18, false), (8, false), (134, true), (143, true), (83, true), (109, false), (10, false), (16, false), (65, true)] else
  bif i == 4139 then [(20, false), (18, false), (8, false), (14, true), (134, true), (143, true), (83, true), (109, false), (10, false), (16, false), (65, true)] else
  bif i == 4140 then [(13, true), (125, false), (20, true), (106, true), (14, true), (11, false), (7, false), (143, true), (109, false)] else
  bif i == 4141 then [(125, false), (20, true), (18, false), (106, true), (58, false), (8, false), (14, true), (134, true), (11, false), (7, false), (6, false), (143, true), (109, false), (10, false), (16, false), (65, true)] else
  bif i == 4142 then [(13, false), (119, false), (3, false), (8, false), (104, false), (7, false), (143, true), (17, true), (10, false), (16, false)] else
  bif i == 4143 then [(8, false), (14, true), (143, true), (83, true), (17, true), (10, false), (16, false), (65, true)] else
  []

noncomputable def databaseRLRLLRLLR (i : Nat) : Clause :=
  bif i.blt 4137 then databaseRLRLLRLLRL i else databaseRLRLLRLLRR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i.blt 4131 then databaseRLRLLRLLL i else databaseRLRLLRLLR i

noncomputable def databaseRLRLLRLRLL (i : Nat) : Clause :=
  bif i == 4144 then [(115, true), (9, false), (13, true), (14, true), (12, false), (6, false), (17, true)] else
  bif i == 4145 then [(18, false), (132, true), (9, false), (83, true), (16, false), (65, true)] else
  bif i == 4146 then [(14, true), (17, true), (10, false), (16, false), (92, true)] else
  bif i == 4147 then [(59, false), (9, false), (12, false), (6, false), (65, true)] else
  bif i == 4148 then [(5, true), (61, true), (9, false), (133, true), (14, false), (7, false), (6, false), (76, true), (143, true), (10, false), (16, false), (65, true)] else
  bif i == 4149 then [(0, true), (9, false), (133, true), (14, false), (7, false), (6, false), (76, true), (143, true), (10, false), (16, false), (65, true)] else
  []

noncomputable def databaseRLRLLRLRLR (i : Nat) : Clause :=
  bif i == 4150 then [(15, false), (23, false), (5, false), (0, false), (133, true), (11, false), (7, false), (10, false)] else
  bif i == 4151 then [(132, true), (4, false), (9, false), (14, false)] else
  bif i == 4152 then [(4, false), (5, false), (0, false), (9, false), (110, false), (14, false), (7, false), (76, true), (143, true), (10, false)] else
  bif i == 4153 then [(15, false), (21, true), (5, false), (0, false), (133, true), (11, false), (7, false), (10, false)] else
  bif i == 4154 then [(5, false), (9, false), (26, true), (110, false), (14, false), (7, false), (6, false), (76, true), (91, false), (10, false), (16, false), (65, true)] else
  bif i == 4155 then [(17, true), (10, false), (16, false), (92, true)] else
  []

noncomputable def databaseRLRLLRLRL (i : Nat) : Clause :=
  bif i.blt 4150 then databaseRLRLLRLRLL i else databaseRLRLLRLRLR i

noncomputable def databaseRLRLLRLRRL (i : Nat) : Clause :=
  bif i == 4156 then [(5, true), (134, true), (11, false), (12, false), (7, false), (6, false), (14, false), (9, false), (17, false), (16, false), (65, true)] else
  bif i == 4157 then [(22, true), (4, false), (21, true), (5, false), (109, false), (13, true), (11, false), (14, false), (143, true), (9, false), (17, false), (10, false)] else
  bif i == 4158 then [(123, false), (0, false), (4, false), (21, true), (5, false), (109, false), (13, true), (14, false), (143, true), (9, false), (10, false)] else
  bif i == 4159 then [(15, false), (23, false), (0, false), (169, false), (22, false), (1, false), (21, true), (5, false), (134, true), (113, false), (91, false), (11, false), (12, false), (7, false), (14, false), (9, false), (17, false), (10, false)] else
  bif i == 4160 then [(4, false), (1, false), (21, true), (56, true), (5, false), (91, false), (7, false), (76, true), (14, false), (143, true), (9, false), (17, false), (10, false), (16, false)] else
  bif i == 4161 then [(105, false), (2, false), (21, true), (109, false), (134, true), (11, false), (12, false), (7, false), (14, false), (143, true), (17, false)] else
  []

noncomputable def databaseRLRLLRLRRR (i : Nat) : Clause :=
  bif i == 4162 then [(58, false), (21, true), (5, false), (109, false), (7, false), (6, false), (76, true), (14, false), (143, true), (9, false), (17, false), (10, false), (65, true)] else
  bif i == 4163 then [(21, true), (91, false), (7, false), (6, false), (76, true), (14, false), (143, true), (9, false), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4164 then [(124, false), (118, false), (4, false), (134, true), (14, false), (9, false)] else
  bif i == 4165 then [(118, false), (28, true), (4, false), (22, true), (2, false), (26, true), (5, false), (134, true), (113, false), (91, false), (11, false), (14, false), (9, false), (17, false), (16, false)] else
  bif i == 4166 then [(83, true), (14, false), (143, true), (9, false), (10, false), (16, false), (92, true)] else
  bif i == 4167 then [(14, false), (143, true), (9, false), (10, false), (16, false), (92, true)] else
  bif i == 4168 then [(71, true), (9, false), (10, false)] else
  []

noncomputable def databaseRLRLLRLRR (i : Nat) : Clause :=
  bif i.blt 4162 then databaseRLRLLRLRRL i else databaseRLRLLRLRRR i

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i.blt 4156 then databaseRLRLLRLRL i else databaseRLRLLRLRR i

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 4144 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRLLL (i : Nat) : Clause :=
  bif i == 4169 then [(20, false), (0, false), (23, true), (115, true), (13, true), (5, false), (14, true), (143, true), (10, false)] else
  bif i == 4170 then [(23, true), (115, true), (22, true), (56, true), (13, true), (5, false), (14, true), (143, true), (83, true), (10, false), (16, false)] else
  bif i == 4171 then [(114, true), (13, true), (14, true), (12, false), (6, false), (9, false)] else
  bif i == 4172 then [(109, true), (123, false), (133, true), (56, true), (83, true), (16, false)] else
  bif i == 4173 then [(22, true), (133, true), (56, true), (13, true), (5, false), (14, true), (143, true), (83, true), (17, false), (10, false), (16, false)] else
  bif i == 4174 then [(109, false), (106, false), (28, true), (15, true), (118, false), (4, false), (5, false), (143, true), (64, false), (9, false), (17, false), (16, false), (92, true)] else
  []

noncomputable def databaseRLRLLRRLLR (i : Nat) : Clause :=
  bif i == 4175 then [(5, false), (143, true), (9, false), (10, false), (16, false), (92, true)] else
  bif i == 4176 then [(143, true), (9, false), (10, false), (16, false), (92, true)] else
  bif i == 4177 then [(9, false), (10, false), (16, false), (92, true)] else
  bif i == 4178 then [(91, true), (10, false), (16, false), (85, true)] else
  bif i == 4179 then [(22, true), (109, false), (103, false), (133, true), (118, false), (7, false), (143, true), (17, false), (10, false), (16, false)] else
  bif i == 4180 then [(28, true), (176, false), (29, true), (280, true), (26, true), (32, true)] else
  []

noncomputable def databaseRLRLLRRLL (i : Nat) : Clause :=
  bif i.blt 4175 then databaseRLRLLRRLLL i else databaseRLRLLRRLLR i

noncomputable def databaseRLRLLRRLRL (i : Nat) : Clause :=
  bif i == 4181 then [(13, false), (22, false), (114, false), (133, true), (11, false), (7, false), (8, false), (6, false), (64, true), (91, false), (17, false), (10, false), (16, false)] else
  bif i == 4182 then [(109, false), (103, false), (105, false), (133, true), (11, false), (7, false), (8, false), (6, false), (64, true), (91, false), (17, false), (10, false), (16, false)] else
  bif i == 4183 then [(133, true), (11, false), (14, true), (7, false), (8, false), (6, false), (64, true), (91, false), (17, false), (10, false), (16, false)] else
  bif i == 4184 then [(113, true), (23, false), (11, false), (2, false), (8, false), (6, false), (64, true)] else
  bif i == 4185 then [(105, true), (39, true), (280, true), (180, false), (29, true), (32, true), (170, false), (23, false), (24, false), (14, true), (7, false), (64, true), (10, false)] else
  bif i == 4186 then [(127, true), (11, false), (14, true), (7, false), (8, false), (6, false), (64, true), (91, false), (17, false), (10, false), (16, false)] else
  []

noncomputable def databaseRLRLLRRLRR (i : Nat) : Clause :=
  bif i == 4187 then [(18, false), (122, true), (23, false), (106, true), (21, true), (14, true), (8, false), (6, false), (64, true), (17, false), (10, false), (16, false)] else
  bif i == 4188 then [(23, false), (127, false), (114, true), (11, false), (14, true), (7, false), (8, false), (6, false), (64, true), (143, true), (17, false), (10, false), (16, false)] else
  bif i == 4189 then [(18, true), (127, false), (114, true), (21, true), (14, true), (7, false), (64, true), (143, true), (10, false), (16, false)] else
  bif i == 4190 then [(109, false), (127, false), (114, true), (21, true), (14, true), (104, false), (7, false), (64, true), (143, true), (10, false), (16, false)] else
  bif i == 4191 then [(26, true), (187, false), (39, true), (28, false), (32, true), (31, true), (29, true), (24, false), (15, false), (280, true)] else
  bif i == 4192 then [(28, false), (32, true), (31, true), (29, true), (24, false), (25, false), (22, false), (15, false), (280, true), (6, false), (17, false), (10, false), (16, false)] else
  bif i == 4193 then [(103, true), (13, false), (18, false), (23, true), (280, true), (21, true), (2, false), (3, false), (14, true), (8, false), (6, false), (64, true), (143, true), (17, false), (10, false), (16, false)] else
  []

noncomputable def databaseRLRLLRRLR (i : Nat) : Clause :=
  bif i.blt 4187 then databaseRLRLLRRLRL i else databaseRLRLLRRLRR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i.blt 4181 then databaseRLRLLRRLL i else databaseRLRLLRRLR i

noncomputable def databaseRLRLLRRRLL (i : Nat) : Clause :=
  bif i == 4194 then [(13, false), (121, false), (18, false), (23, true), (280, true), (127, false), (21, true), (14, true), (7, false), (8, false), (6, false), (64, true), (143, true), (17, false), (10, false), (16, false)] else
  bif i == 4195 then [(11, false), (14, true), (104, false), (7, false), (8, false), (6, false), (64, true), (91, false), (17, false), (10, false), (16, false)] else
  bif i == 4196 then [(13, true), (114, true), (23, true), (118, false), (15, false), (12, false), (2, false), (102, false), (6, false), (0, false), (143, true), (17, false), (16, false)] else
  bif i == 4197 then [(23, true), (15, false), (64, true), (10, false), (16, false), (92, true)] else
  bif i == 4198 then [(280, true), (170, false), (32, true), (29, true), (24, false), (105, true), (23, false), (15, false), (3, false), (14, true), (7, false), (6, false), (64, true), (17, false), (10, false)] else
  bif i == 4199 then [(15, false), (64, true), (10, false), (16, false), (92, true)] else
  []

noncomputable def databaseRLRLLRRRLR (i : Nat) : Clause :=
  bif i == 4200 then [(13, false), (23, false), (105, false), (123, false), (12, false), (7, false), (8, false), (6, false), (64, true), (143, true), (10, false), (16, false)] else
  bif i == 4201 then [(13, true), (103, false), (15, true), (22, true), (12, false), (7, false), (8, false), (64, true), (143, true), (78, false), (17, false), (10, false), (16, false)] else
  bif i == 4202 then [(64, true), (10, false), (16, false), (92, true)] else
  bif i == 4203 then [(124, false), (120, false), (13, false), (105, false), (58, false), (8, false), (12, false), (7, false), (6, false), (143, true), (65, true)] else
  bif i == 4204 then [(13, false), (23, true), (105, false), (8, false), (11, false), (12, false), (7, false), (6, false), (143, true), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4205 then [(23, true), (103, false), (8, false), (83, true), (143, true), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4206 then [(106, false), (56, true), (115, true), (83, true), (143, true), (17, false), (16, false)] else
  []

noncomputable def databaseRLRLLRRRL (i : Nat) : Clause :=
  bif i.blt 4200 then databaseRLRLLRRRLL i else databaseRLRLLRRRLR i

noncomputable def databaseRLRLLRRRRL (i : Nat) : Clause :=
  bif i == 4207 then [(2, true), (19, true), (13, false), (23, false), (105, false), (58, false), (8, false), (11, false), (12, false), (6, false), (143, true), (16, false), (65, true)] else
  bif i == 4208 then [(133, true), (123, false), (19, true), (8, false), (12, false), (16, false)] else
  bif i == 4209 then [(103, false), (8, false), (83, true), (143, true), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4210 then [(53, false), (18, false), (125, false), (22, true), (13, false), (15, false), (58, false), (8, false), (7, false), (135, true), (10, false), (16, false), (65, true)] else
  bif i == 4211 then [(109, true), (119, true), (125, false), (22, true), (13, false), (15, false), (8, false), (11, false), (12, false), (7, false), (6, false), (135, true), (10, false), (16, false), (65, true)] else
  bif i == 4212 then [(121, true), (19, true), (13, false), (103, true), (83, true), (17, false), (16, false), (65, true)] else
  []

noncomputable def databaseRLRLLRRRRR (i : Nat) : Clause :=
  bif i == 4213 then [(128, false), (22, true), (121, false), (13, false), (15, false), (8, false), (104, false), (11, false), (12, false), (7, false), (6, false), (143, true), (10, false), (16, false), (65, true)] else
  bif i == 4214 then [(18, false), (24, false), (23, false), (13, false), (58, false), (8, false), (12, false), (6, false), (65, true)] else
  bif i == 4215 then [(22, true), (133, false), (121, false), (13, false), (15, false), (8, false), (104, false), (11, false), (12, false), (7, false), (6, false), (91, false), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4216 then [(125, true), (122, false), (3, false), (29, true), (0, false), (22, false), (133, false), (15, false), (8, false), (12, false), (6, false), (91, false), (17, false), (10, false), (16, false)] else
  bif i == 4217 then [(133, false), (121, false), (13, false), (15, false), (8, false), (104, false), (11, false), (12, false), (7, false), (6, false), (91, false), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4218 then [(13, false), (8, false), (83, true), (91, false), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4219 then [(19, true), (20, true), (24, false), (134, true), (105, false), (15, false), (56, true), (12, false), (7, false), (6, false), (143, true), (17, false)] else
  []

noncomputable def databaseRLRLLRRRR (i : Nat) : Clause :=
  bif i.blt 4213 then databaseRLRLLRRRRL i else databaseRLRLLRRRRR i

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i.blt 4207 then databaseRLRLLRRRL i else databaseRLRLLRRRR i

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 4194 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 4169 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 4119 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLLLL (i : Nat) : Clause :=
  bif i == 4220 then [(19, false), (13, true), (8, false), (83, true), (143, true), (17, false), (10, false), (16, false), (65, true)] else
  bif i == 4221 then [(20, true), (19, true), (134, true), (105, false), (15, false), (56, true), (11, false), (12, false), (7, false), (6, false), (143, true), (17, false), (16, false)] else
  bif i == 4222 then [(10, false), (16, false), (92, true)] else
  bif i == 4223 then [(114, true), (105, false), (5, true), (9, false), (7, false), (134, true), (13, true), (11, false), (12, false), (6, false), (16, false), (65, true)] else
  bif i == 4224 then [(83, true), (8, false), (13, true), (11, false), (12, false), (6, false), (10, true), (16, false), (65, true)] else
  bif i == 4225 then [(17, true), (7, false), (14, true), (2, false), (118, false), (0, false), (115, true), (13, true), (11, false), (12, false), (143, true), (6, false)] else
  []

noncomputable def databaseRLRLRLLLLR (i : Nat) : Clause :=
  bif i == 4226 then [(8, false), (13, true), (16, false), (92, true)] else
  bif i == 4227 then [(105, false), (22, true), (4, false), (21, true), (0, false), (9, false), (7, false), (13, true), (11, false), (12, false), (143, true), (6, false)] else
  bif i == 4228 then [(17, false), (2, false), (4, false), (21, true), (0, false), (9, false), (7, false), (13, true), (11, false), (12, false), (143, true), (6, false)] else
  bif i == 4229 then [(105, true), (13, true), (16, false), (92, true)] else
  bif i == 4230 then [(14, false), (23, false), (133, true), (105, false), (2, false), (4, false), (21, true), (0, false), (9, false), (7, false), (11, false), (12, false), (143, true), (6, false), (16, false)] else
  bif i == 4231 then [(23, false), (105, false), (2, false), (9, false), (64, true), (7, false), (13, true), (11, false), (12, false), (143, true), (6, false), (16, false)] else
  []

noncomputable def databaseRLRLRLLLL (i : Nat) : Clause :=
  bif i.blt 4226 then databaseRLRLRLLLLL i else databaseRLRLRLLLLR i

noncomputable def databaseRLRLRLLLRL (i : Nat) : Clause :=
  bif i == 4232 then [(13, true), (16, false), (92, true)] else
  bif i == 4233 then [(71, false), (16, false), (92, true)] else
  bif i == 4234 then [(105, false), (114, true), (120, false), (2, false), (3, false), (58, false), (7, false), (8, false), (13, false), (12, false), (143, true), (6, false), (65, true)] else
  bif i == 4235 then [(18, true), (14, false), (108, true), (5, true), (9, false), (7, false), (11, false), (12, false), (143, true), (6, false), (16, false), (65, true)] else
  bif i == 4236 then [(9, false), (7, false), (8, false), (13, false), (104, false), (11, false), (12, false), (143, true), (6, false), (16, false), (65, true)] else
  bif i == 4237 then [(18, false), (23, true), (16, false), (92, true)] else
  []

noncomputable def databaseRLRLRLLLRR (i : Nat) : Clause :=
  bif i == 4238 then [(23, true), (16, false), (92, true)] else
  bif i == 4239 then [(6, true), (16, false), (92, true)] else
  bif i == 4240 then [(141, true), (128, false), (14, true)] else
  bif i == 4241 then [(260, true), (42, true), (38, false)] else
  bif i == 4242 then [(91, true), (16, false), (85, true)] else
  bif i == 4243 then [(127, false), (132, true), (17, false), (23, false)] else
  bif i == 4244 then [(198, true), (193, false), (30, false), (31, false)] else
  []

noncomputable def databaseRLRLRLLLR (i : Nat) : Clause :=
  bif i.blt 4238 then databaseRLRLRLLLRL i else databaseRLRLRLLLRR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i.blt 4232 then databaseRLRLRLLLL i else databaseRLRLRLLLR i

noncomputable def databaseRLRLRLLRLL (i : Nat) : Clause :=
  bif i == 4245 then [(47, true), (198, true), (260, true), (37, false)] else
  bif i == 4246 then [(37, true), (208, true), (26, true), (28, true)] else
  bif i == 4247 then [(37, true), (35, true), (199, true), (30, false)] else
  bif i == 4248 then [(198, true), (35, true), (38, false), (30, false)] else
  bif i == 4249 then [(2, false), (4, false), (7, true), (0, false), (72, true)] else
  bif i == 4250 then [(15, false), (10, true), (80, true), (13, false), (12, true), (7, false)] else
  []

noncomputable def databaseRLRLRLLRLR (i : Nat) : Clause :=
  bif i == 4251 then [(251, true), (28, false), (38, false), (44, true), (198, true), (228, true)] else
  bif i == 4252 then [(15, false), (8, true), (10, true), (13, false), (12, true), (85, true)] else
  bif i == 4253 then [(109, false), (21, true), (19, true), (76, false), (92, true), (128, false)] else
  bif i == 4254 then [(142, true), (15, false), (105, false), (20, true), (18, false), (16, false)] else
  bif i == 4255 then [(19, false), (25, false), (114, true), (13, false), (22, false), (18, true), (21, false)] else
  bif i == 4256 then [(19, false), (15, false), (80, true), (7, false), (13, false), (16, false), (12, true)] else
  []

noncomputable def databaseRLRLRLLRL (i : Nat) : Clause :=
  bif i.blt 4251 then databaseRLRLRLLRLL i else databaseRLRLRLLRLR i

noncomputable def databaseRLRLRLLRRL (i : Nat) : Clause :=
  bif i == 4257 then [(105, true), (18, false), (79, true), (64, true), (12, false), (6, false), (16, false), (85, true)] else
  bif i == 4258 then [(209, true), (38, true), (39, true), (10, false), (1, false), (27, true), (29, true), (19, false), (280, true), (198, false), (176, false)] else
  bif i == 4259 then [(19, false), (20, false), (15, false), (18, false), (23, false), (13, false), (16, false), (14, false), (24, false), (25, false), (21, false), (6, false), (79, true)] else
  bif i == 4260 then [(38, true), (33, true), (13, false), (39, true), (22, false), (25, false), (8, false), (1, false), (27, true), (19, false), (280, true), (10, false), (29, true)] else
  bif i == 4261 then [(209, true), (27, true), (29, true), (39, true), (25, false), (22, false), (1, false), (6, false), (14, false), (13, false), (19, false), (280, true), (10, false), (176, false)] else
  bif i == 4262 then [(198, true), (260, true)] else
  []

noncomputable def databaseRLRLRLLRRR (i : Nat) : Clause :=
  bif i == 4263 then [(46, true), (260, true), (38, false)] else
  bif i == 4264 then [(35, true), (40, false), (198, true)] else
  bif i == 4265 then [(259, true), (199, true)] else
  bif i == 4266 then [(49, true), (246, true)] else
  bif i == 4267 then [(56, true), (1, true), (2, true)] else
  bif i == 4268 then [(1, true), (2, true), (0, true), (57, true)] else
  bif i == 4269 then [(61, true), (4, true), (5, true)] else
  []

noncomputable def databaseRLRLRLLRR (i : Nat) : Clause :=
  bif i.blt 4263 then databaseRLRLRLLRRL i else databaseRLRLRLLRRR i

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i.blt 4257 then databaseRLRLRLLRL i else databaseRLRLRLLRR i

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 4245 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRLLL (i : Nat) : Clause :=
  bif i == 4270 then [(4, true), (5, true), (3, true), (62, true)] else
  bif i == 4271 then [(72, true), (8, true), (7, true)] else
  bif i == 4272 then [(8, true), (7, true), (6, true), (73, true)] else
  bif i == 4273 then [(105, true), (14, true), (15, true)] else
  bif i == 4274 then [(14, true), (15, true), (106, true), (13, true)] else
  bif i == 4275 then [(110, true), (18, true), (17, true)] else
  []

noncomputable def databaseRLRLRLRLLR (i : Nat) : Clause :=
  bif i == 4276 then [(18, true), (17, true), (111, true), (16, true)] else
  bif i == 4277 then [(121, true), (21, true), (20, true)] else
  bif i == 4278 then [(21, true), (20, true), (19, true), (122, true)] else
  bif i == 4279 then [(171, true), (27, true), (28, true)] else
  bif i == 4280 then [(27, true), (28, true), (172, true), (26, true)] else
  bif i == 4281 then [(176, true), (31, true), (30, true)] else
  []

noncomputable def databaseRLRLRLRLL (i : Nat) : Clause :=
  bif i.blt 4276 then databaseRLRLRLRLLL i else databaseRLRLRLRLLR i

noncomputable def databaseRLRLRLRLRL (i : Nat) : Clause :=
  bif i == 4282 then [(31, true), (30, true), (177, true), (29, true)] else
  bif i == 4283 then [(187, true), (33, true), (34, true)] else
  bif i == 4284 then [(33, true), (34, true), (32, true), (188, true)] else
  bif i == 4285 then [(220, true), (41, true), (40, true)] else
  bif i == 4286 then [(41, true), (40, true), (39, true), (221, true)] else
  bif i == 4287 then [(240, true), (48, true), (47, true)] else
  []

noncomputable def databaseRLRLRLRLRR (i : Nat) : Clause :=
  bif i == 4288 then [(237, false), (246, false), (251, true)] else
  bif i == 4289 then [(79, true), (9, true), (10, true)] else
  bif i == 4290 then [(9, true), (10, true), (76, false), (80, true)] else
  bif i == 4291 then [(9, true), (10, true), (77, false), (81, true)] else
  bif i == 4292 then [(79, true), (11, true), (12, true)] else
  bif i == 4293 then [(11, true), (12, true), (80, true), (74, false)] else
  bif i == 4294 then [(11, true), (12, true), (9, true), (10, true), (81, true)] else
  []

noncomputable def databaseRLRLRLRLR (i : Nat) : Clause :=
  bif i.blt 4288 then databaseRLRLRLRLRL i else databaseRLRLRLRLRR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i.blt 4282 then databaseRLRLRLRLL i else databaseRLRLRLRLR i

noncomputable def databaseRLRLRLRRLL (i : Nat) : Clause :=
  bif i == 4295 then [(128, true), (23, true), (22, true)] else
  bif i == 4296 then [(23, true), (22, true), (125, false), (129, true)] else
  bif i == 4297 then [(128, true), (25, true), (24, true)] else
  bif i == 4298 then [(25, true), (24, true), (123, false), (129, true)] else
  bif i == 4299 then [(194, true), (36, true), (35, true)] else
  bif i == 4300 then [(36, true), (35, true), (191, false), (195, true)] else
  []

noncomputable def databaseRLRLRLRRLR (i : Nat) : Clause :=
  bif i == 4301 then [(36, true), (35, true), (196, true), (192, false)] else
  bif i == 4302 then [(194, true), (37, true), (38, true)] else
  bif i == 4303 then [(37, true), (38, true), (189, false), (195, true)] else
  bif i == 4304 then [(37, true), (38, true), (36, true), (35, true), (196, true)] else
  bif i == 4305 then [(43, true), (42, true), (228, true), (224, false)] else
  bif i == 4306 then [(43, true), (42, true), (225, false), (229, true)] else
  []

noncomputable def databaseRLRLRLRRL (i : Nat) : Clause :=
  bif i.blt 4301 then databaseRLRLRLRRLL i else databaseRLRLRLRRLR i

noncomputable def databaseRLRLRLRRRL (i : Nat) : Clause :=
  bif i == 4307 then [(227, true), (45, true), (44, true)] else
  bif i == 4308 then [(45, true), (44, true), (222, false), (228, true)] else
  bif i == 4309 then [(45, true), (44, true), (43, true), (42, true), (229, true)] else
  bif i == 4310 then [(2, true), (55, true)] else
  bif i == 4311 then [(2, true), (56, true), (0, true)] else
  bif i == 4312 then [(1, true), (55, true)] else
  []

noncomputable def databaseRLRLRLRRRR (i : Nat) : Clause :=
  bif i == 4313 then [(1, true), (56, true), (0, true)] else
  bif i == 4314 then [(4, true), (60, true)] else
  bif i == 4315 then [(4, true), (3, true), (61, true)] else
  bif i == 4316 then [(5, true), (60, true)] else
  bif i == 4317 then [(5, true), (3, true), (61, true)] else
  bif i == 4318 then [(8, true), (71, true)] else
  bif i == 4319 then [(8, true), (6, true), (72, true)] else
  []

noncomputable def databaseRLRLRLRRR (i : Nat) : Clause :=
  bif i.blt 4313 then databaseRLRLRLRRRL i else databaseRLRLRLRRRR i

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i.blt 4307 then databaseRLRLRLRRL i else databaseRLRLRLRRR i

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 4295 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 4270 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLLLL (i : Nat) : Clause :=
  bif i == 4320 then [(7, true), (71, true)] else
  bif i == 4321 then [(7, true), (6, true), (72, true)] else
  bif i == 4322 then [(14, true), (104, true)] else
  bif i == 4323 then [(14, true), (13, true), (105, true)] else
  bif i == 4324 then [(15, true), (104, true)] else
  bif i == 4325 then [(15, true), (13, true), (105, true)] else
  []

noncomputable def databaseRLRLRRLLLR (i : Nat) : Clause :=
  bif i == 4326 then [(18, true), (109, true)] else
  bif i == 4327 then [(18, true), (16, true), (110, true)] else
  bif i == 4328 then [(17, true), (109, true)] else
  bif i == 4329 then [(17, true), (16, true), (110, true)] else
  bif i == 4330 then [(20, true), (120, true)] else
  bif i == 4331 then [(20, true), (19, true), (121, true)] else
  []

noncomputable def databaseRLRLRRLLL (i : Nat) : Clause :=
  bif i.blt 4326 then databaseRLRLRRLLLL i else databaseRLRLRRLLLR i

noncomputable def databaseRLRLRRLLRL (i : Nat) : Clause :=
  bif i == 4332 then [(21, true), (120, true)] else
  bif i == 4333 then [(21, true), (19, true), (121, true)] else
  bif i == 4334 then [(28, true), (170, true)] else
  bif i == 4335 then [(28, true), (171, true), (26, true)] else
  bif i == 4336 then [(27, true), (170, true)] else
  bif i == 4337 then [(27, true), (171, true), (26, true)] else
  []

noncomputable def databaseRLRLRRLLRR (i : Nat) : Clause :=
  bif i == 4338 then [(30, true), (175, true)] else
  bif i == 4339 then [(30, true), (176, true), (29, true)] else
  bif i == 4340 then [(31, true), (175, true)] else
  bif i == 4341 then [(31, true), (176, true), (29, true)] else
  bif i == 4342 then [(34, true), (186, true)] else
  bif i == 4343 then [(34, true), (32, true), (187, true)] else
  bif i == 4344 then [(33, true), (186, true)] else
  []

noncomputable def databaseRLRLRRLLR (i : Nat) : Clause :=
  bif i.blt 4338 then databaseRLRLRRLLRL i else databaseRLRLRRLLRR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i.blt 4332 then databaseRLRLRRLLL i else databaseRLRLRRLLR i

noncomputable def databaseRLRLRRLRLL (i : Nat) : Clause :=
  bif i == 4345 then [(33, true), (32, true), (187, true)] else
  bif i == 4346 then [(40, true), (219, true)] else
  bif i == 4347 then [(40, true), (39, true), (220, true)] else
  bif i == 4348 then [(41, true), (219, true)] else
  bif i == 4349 then [(41, true), (39, true), (220, true)] else
  bif i == 4350 then [(48, true), (240, true), (46, true)] else
  []

noncomputable def databaseRLRLRRLRLR (i : Nat) : Clause :=
  bif i == 4351 then [(48, true), (246, false), (251, true)] else
  bif i == 4352 then [(65, true), (1, true), (2, true), (0, true)] else
  bif i == 4353 then [(66, true), (60, false), (1, true), (2, true), (0, true)] else
  bif i == 4354 then [(61, false), (67, true), (1, true), (2, true), (0, true)] else
  bif i == 4355 then [(65, true), (4, true), (5, true), (3, true)] else
  bif i == 4356 then [(55, false), (66, true), (4, true), (5, true), (3, true)] else
  []

noncomputable def databaseRLRLRRLRL (i : Nat) : Clause :=
  bif i.blt 4351 then databaseRLRLRRLRLL i else databaseRLRLRRLRLR i

noncomputable def databaseRLRLRRLRRL (i : Nat) : Clause :=
  bif i == 4357 then [(56, false), (67, true), (4, true), (5, true), (3, true)] else
  bif i == 4358 then [(85, true), (11, true), (12, true), (9, true), (10, true)] else
  bif i == 4359 then [(71, false), (86, true), (11, true), (12, true), (9, true), (10, true)] else
  bif i == 4360 then [(72, false), (11, true), (12, true), (9, true), (10, true)] else
  bif i == 4361 then [(114, true), (14, true), (15, true), (13, true)] else
  bif i == 4362 then [(109, false), (115, true), (14, true), (15, true), (13, true)] else
  []

noncomputable def databaseRLRLRRLRRR (i : Nat) : Clause :=
  bif i == 4363 then [(110, false), (116, true), (14, true), (15, true), (13, true)] else
  bif i == 4364 then [(111, false), (14, true), (15, true), (13, true)] else
  bif i == 4365 then [(114, true), (18, true), (17, true), (16, true)] else
  bif i == 4366 then [(104, false), (115, true), (18, true), (17, true), (16, true)] else
  bif i == 4367 then [(105, false), (116, true), (18, true), (17, true), (16, true)] else
  bif i == 4368 then [(18, true), (17, true), (16, true), (14, true), (15, true), (13, true)] else
  bif i == 4369 then [(180, true), (27, true), (28, true), (26, true)] else
  []

noncomputable def databaseRLRLRRLRR (i : Nat) : Clause :=
  bif i.blt 4363 then databaseRLRLRRLRRL i else databaseRLRLRRLRRR i

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i.blt 4357 then databaseRLRLRRLRL i else databaseRLRLRRLRR i

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 4345 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRLLL (i : Nat) : Clause :=
  bif i == 4370 then [(181, true), (175, false), (27, true), (28, true), (26, true)] else
  bif i == 4371 then [(182, true), (176, false), (27, true), (28, true), (26, true)] else
  bif i == 4372 then [(180, true), (31, true), (30, true), (29, true)] else
  bif i == 4373 then [(181, true), (170, false), (31, true), (30, true), (29, true)] else
  bif i == 4374 then [(182, true), (171, false), (31, true), (30, true), (29, true)] else
  bif i == 4375 then [(200, true), (37, true), (38, true), (36, true), (35, true)] else
  []

noncomputable def databaseRLRLRRRLLR (i : Nat) : Clause :=
  bif i == 4376 then [(201, true), (186, false), (37, true), (38, true), (36, true), (35, true)] else
  bif i == 4377 then [(187, false), (202, true), (37, true), (38, true), (36, true), (35, true)] else
  bif i == 4378 then [(234, true), (219, false), (45, true), (44, true), (43, true), (42, true)] else
  bif i == 4379 then [(84, true), (8, true), (7, true), (6, true)] else
  bif i == 4380 then [(85, true), (78, false), (8, true), (7, true), (6, true)] else
  bif i == 4381 then [(79, false), (86, true), (8, true), (7, true), (6, true)] else
  []

noncomputable def databaseRLRLRRRLL (i : Nat) : Clause :=
  bif i.blt 4376 then databaseRLRLRRRLLL i else databaseRLRLRRRLLR i

noncomputable def databaseRLRLRRRLRL (i : Nat) : Clause :=
  bif i == 4382 then [(80, false), (8, true), (7, true), (6, true)] else
  bif i == 4383 then [(127, false), (134, true), (21, true), (20, true), (19, true)] else
  bif i == 4384 then [(280, false), (94, false)] else
  bif i == 4385 then [(280, false), (143, false)] else
  bif i == 4386 then [(280, false), (93, false), (140, false)] else
  bif i == 4387 then [(280, false), (142, false), (91, false)] else
  []

noncomputable def databaseRLRLRRRLRR (i : Nat) : Clause :=
  bif i == 4388 then [(280, false), (141, false), (92, false)] else
  bif i == 4389 then [(200, true), (193, false), (33, true), (34, true), (32, true)] else
  bif i == 4390 then [(201, true), (194, false), (33, true), (34, true), (32, true)] else
  bif i == 4391 then [(195, false), (202, true), (33, true), (34, true), (32, true)] else
  bif i == 4392 then [(233, true), (226, false), (41, true), (40, true), (39, true)] else
  bif i == 4393 then [(49, true), (240, false), (252, true)] else
  bif i == 4394 then [(49, true), (48, true), (251, true)] else
  []

noncomputable def databaseRLRLRRRLR (i : Nat) : Clause :=
  bif i.blt 4388 then databaseRLRLRRRLRL i else databaseRLRLRRRLRR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i.blt 4382 then databaseRLRLRRRLL i else databaseRLRLRRRLR i

noncomputable def databaseRLRLRRRRLL (i : Nat) : Clause :=
  bif i == 4395 then [(281, false), (141, false)] else
  bif i == 4396 then [(60, true), (7, false), (6, false)] else
  bif i == 4397 then [(32, true), (64, true), (23, false), (17, false), (280, true), (10, false), (29, true), (6, false), (14, true), (7, false), (24, false), (170, false), (3, false), (105, true)] else
  bif i == 4398 then [(142, false), (92, false)] else
  bif i == 4399 then [(67, false), (83, false)] else
  bif i == 4400 then [(94, false), (140, false)] else
  []

noncomputable def databaseRLRLRRRRLR (i : Nat) : Clause :=
  bif i == 4401 then [(143, false), (91, false)] else
  bif i == 4402 then [(66, false), (84, false)] else
  bif i == 4403 then [(116, false), (132, false)] else
  bif i == 4404 then [(93, false), (141, false)] else
  bif i == 4405 then [(135, false), (113, false)] else
  bif i == 4406 then [(115, false), (133, false)] else
  bif i == 4407 then [(85, false), (65, false)] else
  []

noncomputable def databaseRLRLRRRRL (i : Nat) : Clause :=
  bif i.blt 4401 then databaseRLRLRRRRLL i else databaseRLRLRRRRLR i

noncomputable def databaseRLRLRRRRRL (i : Nat) : Clause :=
  bif i == 4408 then [(134, false), (114, false)] else
  bif i == 4409 then [(86, false), (64, false)] else
  bif i == 4410 then [(110, false), (14, true), (21, true), (104, false), (11, false), (12, false), (143, true), (7, false), (8, false), (23, false), (16, false)] else
  bif i == 4411 then [(19, true), (123, false), (134, true), (21, true), (12, false), (8, false), (16, false)] else
  bif i == 4412 then [(16, false), (92, true), (13, false)] else
  bif i == 4413 then [(64, true), (125, false), (6, false), (8, false), (15, true), (17, false), (11, false), (143, true), (16, true), (13, false)] else
  []

noncomputable def databaseRLRLRRRRRR (i : Nat) : Clause :=
  bif i == 4414 then [(18, false), (23, true), (123, false), (56, true), (7, false), (125, false), (6, false), (19, false), (134, true), (17, false), (12, false), (13, false)] else
  bif i == 4415 then [(110, false), (128, false), (115, true), (8, false), (15, true), (17, false), (11, false), (143, true)] else
  bif i == 4416 then [(123, false), (125, false), (6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4417 then [(3, true), (61, true), (7, false), (6, false), (8, false), (65, true)] else
  bif i == 4418 then [(125, false), (6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4419 then [(7, false), (23, false), (110, false), (25, false), (6, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (65, true), (13, false)] else
  bif i == 4420 then [(28, true), (26, true), (22, false), (280, true), (176, false), (29, true), (17, false), (12, false)] else
  []

noncomputable def databaseRLRLRRRRR (i : Nat) : Clause :=
  bif i.blt 4414 then databaseRLRLRRRRRL i else databaseRLRLRRRRRR i

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i.blt 4408 then databaseRLRLRRRRL i else databaseRLRLRRRRR i

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  bif i.blt 4395 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  bif i.blt 4370 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  bif i.blt 4320 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  bif i.blt 4220 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLLLL (i : Nat) : Clause :=
  bif i == 4421 then [(23, false), (110, false), (6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4422 then [(32, true), (31, true), (39, true), (26, true), (28, false), (280, true), (29, true), (21, false), (22, false), (24, false), (17, false), (11, false), (12, false), (92, true)] else
  bif i == 4423 then [(28, false), (280, true), (29, true), (21, false), (22, false), (20, false), (24, false), (25, false), (6, false), (19, false), (17, false), (11, false), (12, false), (92, true)] else
  bif i == 4424 then [(31, false), (9, true), (24, false), (25, false), (6, false), (8, false), (19, false), (17, false), (12, false), (92, true), (13, false)] else
  bif i == 4425 then [(280, true), (5, false), (176, false), (115, false), (21, false), (22, false), (20, false), (24, false), (25, false), (6, false), (19, false), (17, false), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4426 then [(91, true), (25, false), (6, false), (19, false), (13, false)] else
  []

noncomputable def databaseRLRRLLLLLR (i : Nat) : Clause :=
  bif i == 4427 then [(132, true), (127, false), (110, false), (24, false), (25, false), (6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4428 then [(110, false), (6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4429 then [(6, false), (8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4430 then [(22, true), (105, false), (6, true), (17, false), (143, true), (92, true), (13, false)] else
  bif i == 4431 then [(8, false), (19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4432 then [(19, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLLLL (i : Nat) : Clause :=
  bif i.blt 4427 then databaseRLRRLLLLLL i else databaseRLRRLLLLLR i

noncomputable def databaseRLRRLLLLRL (i : Nat) : Clause :=
  bif i == 4433 then [(8, true), (6, false), (115, true), (120, false), (15, true), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4434 then [(22, true), (128, true), (18, false), (7, false), (8, false), (6, false), (12, false), (65, true), (13, false)] else
  bif i == 4435 then [(105, false), (7, false), (8, false), (6, false), (19, true), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4436 then [(7, false), (6, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4437 then [(6, false), (15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4438 then [(15, true), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLLLRR (i : Nat) : Clause :=
  bif i == 4439 then [(6, true), (104, false), (9, true), (19, true), (15, false), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4440 then [(20, true), (64, true), (6, false), (104, false), (19, true), (15, false), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4441 then [(18, false), (22, true), (8, false), (64, true), (6, false), (129, true), (12, false), (13, false)] else
  bif i == 4442 then [(182, false), (280, true)] else
  bif i == 4443 then [(26, true), (28, true), (31, true), (24, false), (29, true), (21, false), (280, true), (3, false), (12, false)] else
  bif i == 4444 then [(28, true), (31, true), (29, true), (21, false), (280, true), (128, true), (22, true), (3, false), (20, false), (0, false), (15, false), (12, false), (13, false)] else
  bif i == 4445 then [(198, true), (26, false), (219, false), (28, false), (234, true), (24, false), (25, false), (23, false), (3, false), (20, false), (5, false), (15, false), (13, false)] else
  []

noncomputable def databaseRLRRLLLLR (i : Nat) : Clause :=
  bif i.blt 4439 then databaseRLRRLLLLRL i else databaseRLRRLLLLRR i

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  bif i.blt 4433 then databaseRLRRLLLLL i else databaseRLRRLLLLR i

noncomputable def databaseRLRRLLLRLL (i : Nat) : Clause :=
  bif i == 4446 then [(35, false), (261, true), (26, false), (219, false), (24, false), (25, false), (2, false), (8, false), (5, false), (15, false), (17, false), (13, false)] else
  bif i == 4447 then [(45, true), (44, true), (38, false), (189, false), (261, true), (200, true), (219, false), (28, false), (23, false)] else
  bif i == 4448 then [(209, true), (34, true), (193, false), (198, false), (26, false), (28, false), (31, true), (24, false), (29, true), (170, false)] else
  bif i == 4449 then [(44, true), (38, false), (189, false), (198, false), (26, false), (231, false), (219, false), (28, false), (31, true), (24, false), (29, true), (170, false), (23, false), (280, true), (1, false), (12, false)] else
  bif i == 4450 then [(38, false), (35, true), (198, false), (26, false), (231, false), (219, false), (28, false), (31, true), (24, false), (29, true), (170, false), (23, false), (280, true), (20, false), (1, false), (15, false), (12, false)] else
  bif i == 4451 then [(26, false), (231, false), (219, false), (28, false), (31, true), (24, false), (25, false), (29, true), (170, false), (23, false), (280, true), (2, false), (3, false), (8, false), (20, false), (1, false), (5, false), (15, false), (17, false), (12, false), (13, false)] else
  []

noncomputable def databaseRLRRLLLRLR (i : Nat) : Clause :=
  bif i == 4452 then [(38, true), (35, true), (195, true), (252, true), (27, false), (189, false), (24, false), (25, false), (7, false), (1, false), (0, false), (17, false), (12, false), (13, false)] else
  bif i == 4453 then [(191, false), (35, true), (34, true), (189, false), (200, true), (28, false), (24, false), (20, false)] else
  bif i == 4454 then [(35, true), (34, true), (27, false), (261, true), (189, false), (39, true), (28, false), (180, false), (24, false), (25, false), (280, true), (7, false), (20, false), (1, false), (0, false), (15, false), (17, false), (12, false), (13, false)] else
  bif i == 4455 then [(198, false), (189, false), (26, true), (28, false), (31, true), (24, false), (25, false), (29, true), (21, false), (170, false), (280, true), (2, false), (3, false), (7, false), (20, false), (1, false), (0, false), (6, false), (15, false), (17, false), (12, false), (13, false)] else
  bif i == 4456 then [(189, false), (26, true), (28, false), (31, true), (24, false), (25, false), (29, true), (21, false), (170, false), (280, true), (2, false), (3, false), (7, false), (20, false), (1, false), (0, false), (6, false), (15, false), (17, false), (12, false), (13, false)] else
  bif i == 4457 then [(31, true), (29, true), (21, false), (280, true), (128, true), (2, false), (3, false), (7, false), (8, false), (20, false), (1, false), (0, false), (5, false), (6, false), (15, false), (17, false), (12, false), (13, false)] else
  []

noncomputable def databaseRLRRLLLRL (i : Nat) : Clause :=
  bif i.blt 4452 then databaseRLRRLLLRLL i else databaseRLRRLLLRLR i

noncomputable def databaseRLRRLLLRRL (i : Nat) : Clause :=
  bif i == 4458 then [(189, true), (220, false), (24, false), (25, false), (29, true), (170, false), (280, true), (2, false), (20, false), (1, false), (0, false), (5, false), (15, false), (12, false), (13, false)] else
  bif i == 4459 then [(35, false), (220, false), (24, false), (25, false), (29, true), (170, false), (280, true), (2, false), (20, false), (5, false), (15, false), (13, false)] else
  bif i == 4460 then [(198, true), (262, true), (35, true), (39, true), (31, false), (24, false), (15, false)] else
  bif i == 4461 then [(180, false), (35, true), (189, false), (220, false), (39, true), (31, false), (24, false), (29, true), (170, false), (280, true), (15, false)] else
  bif i == 4462 then [(38, false), (227, true), (261, true), (36, false), (42, false), (39, true), (31, false), (24, false)] else
  bif i == 4463 then [(28, true), (171, true), (128, true), (22, true)] else
  []

noncomputable def databaseRLRRLLLRRR (i : Nat) : Clause :=
  bif i == 4464 then [(36, false), (33, true), (42, false), (28, false), (189, false), (220, false), (39, true), (31, false), (179, false), (24, false), (25, false), (280, true), (20, false), (1, false), (0, false), (12, false), (13, false)] else
  bif i == 4465 then [(45, false), (47, false), (36, true), (33, true), (42, false), (35, true), (201, true), (31, false), (24, false), (23, false), (1, false), (12, false)] else
  bif i == 4466 then [(42, false), (28, false), (30, false), (35, true), (189, false), (41, true), (39, true), (31, false), (179, false), (24, false), (25, false), (23, false), (280, true), (20, false), (1, false), (0, false), (15, false), (12, false), (13, false)] else
  bif i == 4467 then [(83, false), (17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4468 then [(2, false), (128, true), (20, false), (8, false), (10, false), (7, false), (6, false), (104, false), (19, true), (15, false), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4469 then [(2, true), (20, false), (4, true), (56, true), (10, false), (15, false), (65, true)] else
  bif i == 4470 then [(20, false), (8, false), (10, false), (7, false), (6, false), (104, false), (19, true), (15, false), (17, false), (143, true), (12, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLLRR (i : Nat) : Clause :=
  bif i.blt 4464 then databaseRLRRLLLRRL i else databaseRLRRLLLRRR i

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i.blt 4458 then databaseRLRRLLLRL i else databaseRLRRLLLRR i

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 4446 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRLLL (i : Nat) : Clause :=
  bif i == 4471 then [(17, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4472 then [(6, false), (7, false), (2, true), (128, true), (115, true), (17, true), (12, false), (92, true), (13, false)] else
  bif i == 4473 then [(7, false), (2, true), (128, true), (115, true), (17, true), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4474 then [(2, true), (128, true), (115, true), (17, true), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4475 then [(7, true), (128, true), (115, true), (17, true), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4476 then [(8, false), (64, true), (6, false), (7, false), (2, false), (20, true), (110, false), (11, false), (143, true), (65, true)] else
  []

noncomputable def databaseRLRRLLRLLR (i : Nat) : Clause :=
  bif i == 4477 then [(64, true), (6, false), (7, false), (2, false), (20, true), (110, false), (11, false), (143, true), (92, true), (13, false)] else
  bif i == 4478 then [(15, false), (19, false), (18, false), (8, false), (6, false), (7, false), (128, true), (11, false), (12, false), (65, true)] else
  bif i == 4479 then [(6, false), (128, true), (20, true), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4480 then [(128, true), (20, true), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4481 then [(104, true), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4482 then [(6, true), (7, false), (10, true), (11, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLRLL (i : Nat) : Clause :=
  bif i.blt 4477 then databaseRLRRLLRLLL i else databaseRLRRLLRLLR i

noncomputable def databaseRLRRLLRLRL (i : Nat) : Clause :=
  bif i == 4483 then [(71, false), (7, false), (10, true), (11, false), (92, true), (13, false)] else
  bif i == 4484 then [(7, false), (22, true), (18, false), (19, false), (10, true), (129, true), (11, false), (12, false), (92, true), (13, false)] else
  bif i == 4485 then [(128, false), (10, true), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4486 then [(7, true), (14, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4487 then [(64, true), (8, false), (60, false), (14, false), (11, false)] else
  bif i == 4488 then [(171, false), (21, false), (30, true), (32, true), (26, true), (280, true), (2, false), (18, false), (7, false), (20, false), (11, false)] else
  []

noncomputable def databaseRLRRLLRLRR (i : Nat) : Clause :=
  bif i == 4489 then [(29, false), (35, true), (36, true), (34, true), (21, false), (32, true), (25, false), (202, true), (2, false), (20, false), (11, false)] else
  bif i == 4490 then [(14, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4491 then [(71, false), (20, false), (15, false), (7, false), (11, false), (92, true), (13, false)] else
  bif i == 4492 then [(24, true), (8, false), (20, false), (128, true), (9, true), (15, false), (18, false), (6, false), (92, true), (13, false)] else
  bif i == 4493 then [(128, true), (115, true), (6, false), (7, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4494 then [(115, true), (6, false), (7, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4495 then [(6, false), (7, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLRLR (i : Nat) : Clause :=
  bif i.blt 4489 then databaseRLRRLLRLRL i else databaseRLRRLLRLRR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i.blt 4483 then databaseRLRRLLRLL i else databaseRLRRLLRLR i

noncomputable def databaseRLRRLLRRLL (i : Nat) : Clause :=
  bif i == 4496 then [(15, false), (3, false), (71, false), (7, false), (133, true), (11, false), (92, true), (13, false)] else
  bif i == 4497 then [(7, false), (11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4498 then [(105, false), (64, true), (6, false), (8, false), (17, true), (143, true), (16, true), (13, false)] else
  bif i == 4499 then [(3, true), (64, true), (7, true), (72, true)] else
  bif i == 4500 then [(11, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4501 then [(7, true), (64, true), (76, false), (12, false), (72, true), (84, true)] else
  []

noncomputable def databaseRLRRLLRRLR (i : Nat) : Clause :=
  bif i == 4502 then [(17, true), (120, false), (8, false), (104, false), (115, true), (6, false), (64, true), (143, true), (12, false), (16, true), (13, false)] else
  bif i == 4503 then [(15, false), (6, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4504 then [(6, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4505 then [(23, true), (129, true), (14, false), (21, true), (22, true), (4, false), (9, false), (76, false), (109, false), (92, true)] else
  bif i == 4506 then [(15, true), (22, true), (17, false), (4, false), (6, true), (76, false), (143, true), (92, true), (13, false)] else
  bif i == 4507 then [(14, false), (22, true), (17, false), (4, false), (6, true), (76, false), (143, true), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLLRRL (i : Nat) : Clause :=
  bif i.blt 4502 then databaseRLRRLLRRLL i else databaseRLRRLLRRLR i

noncomputable def databaseRLRRLLRRRL (i : Nat) : Clause :=
  bif i == 4508 then [(17, false), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4509 then [(18, false), (14, true), (22, true), (110, false), (8, false), (3, false), (64, true), (10, false), (143, true), (13, false)] else
  bif i == 4510 then [(14, true), (22, true), (17, true), (8, false), (3, false), (76, false), (143, true), (92, true), (13, false)] else
  bif i == 4511 then [(20, true), (133, true), (14, false), (123, false), (4, false), (9, false)] else
  bif i == 4512 then [(22, true), (143, true), (12, false), (92, true), (13, false)] else
  bif i == 4513 then [(32, true), (29, true), (28, true), (21, false), (24, false), (18, false), (26, true), (280, true)] else
  []

noncomputable def databaseRLRRLLRRRR (i : Nat) : Clause :=
  bif i == 4514 then [(27, true), (42, true), (40, true), (29, true), (28, true), (21, false), (26, true), (280, true), (3, false), (12, false)] else
  bif i == 4515 then [(29, true), (28, true), (21, false), (24, false), (18, false), (26, true), (280, true), (22, false), (4, false), (9, false), (3, false), (0, false), (12, false), (13, false)] else
  bif i == 4516 then [(32, false), (261, true), (40, true), (25, false), (18, false), (22, false), (12, false)] else
  bif i == 4517 then [(46, false), (195, true), (30, true), (41, false), (191, false), (28, true), (24, false), (18, false), (26, true), (182, true), (9, false), (2, false), (0, false), (13, false)] else
  bif i == 4518 then [(220, true), (32, true), (210, true), (261, true), (191, false), (40, true), (28, true), (21, false), (24, false), (25, false), (18, false), (26, true), (182, true), (14, false), (9, false), (2, false), (3, false), (0, false), (12, false), (13, false)] else
  bif i == 4519 then [(39, false), (199, false), (220, false), (261, true), (171, false), (21, false), (280, true), (3, false), (12, false)] else
  bif i == 4520 then [(20, false), (280, true), (133, true), (115, true), (14, false), (22, false), (17, true), (9, false), (2, false), (8, false), (7, false), (64, true), (10, false), (12, false), (16, true), (13, false)] else
  []

noncomputable def databaseRLRRLLRRR (i : Nat) : Clause :=
  bif i.blt 4514 then databaseRLRRLLRRRL i else databaseRLRRLLRRRR i

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i.blt 4508 then databaseRLRRLLRRL i else databaseRLRRLLRRR i

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 4496 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 4471 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLLLL (i : Nat) : Clause :=
  bif i == 4521 then [(26, true), (209, true), (28, true), (27, true), (21, false), (31, true), (182, true), (5, false), (13, false)] else
  bif i == 4522 then [(39, true), (40, true), (28, true), (27, true), (21, false), (15, false), (31, true), (19, false), (280, true), (22, false), (8, false), (3, false), (5, false), (12, false), (13, false)] else
  bif i == 4523 then [(39, false), (28, true), (27, true), (21, false), (31, true), (182, true), (3, false), (0, false), (12, false), (13, false)] else
  bif i == 4524 then [(26, true), (210, true), (220, false), (40, false), (28, true), (27, true), (21, false), (31, true), (182, true), (281, true), (5, false), (13, false)] else
  bif i == 4525 then [(220, false), (40, false), (219, false), (28, true), (27, true), (21, false), (15, false), (31, true), (19, false), (280, true), (281, true), (14, false), (22, false), (2, false), (8, false), (3, false), (5, false), (12, false), (13, false)] else
  bif i == 4526 then [(14, false), (143, true), (12, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLRLLLR (i : Nat) : Clause :=
  bif i == 4527 then [(115, true), (21, false), (14, true), (17, true), (9, false), (12, false), (16, true)] else
  bif i == 4528 then [(21, false), (14, true), (22, false), (17, true), (9, false), (64, true), (10, false), (143, true), (12, false), (16, true)] else
  bif i == 4529 then [(105, false), (17, true), (8, false), (3, false), (143, true), (16, true), (13, false)] else
  bif i == 4530 then [(143, true), (12, false), (92, true), (13, false)] else
  bif i == 4531 then [(18, false), (15, false), (91, true), (12, false), (16, true), (13, false)] else
  bif i == 4532 then [(171, false), (31, true), (32, false), (29, true), (21, false), (3, false), (280, true), (12, false)] else
  []

noncomputable def databaseRLRRLRLLL (i : Nat) : Clause :=
  bif i.blt 4527 then databaseRLRRLRLLLL i else databaseRLRRLRLLLR i

noncomputable def databaseRLRRLRLLRL (i : Nat) : Clause :=
  bif i == 4533 then [(181, false), (33, true), (39, true), (28, false), (32, false), (24, false), (280, true)] else
  bif i == 4534 then [(40, true), (261, true), (30, false), (39, true), (180, false), (32, false), (24, false), (143, false), (13, false)] else
  bif i == 4535 then [(30, false), (28, false), (171, true), (180, false), (32, false), (24, false), (25, false), (21, false), (17, false), (143, false), (12, false), (13, false)] else
  bif i == 4536 then [(15, false), (143, false), (12, false), (16, true), (13, false)] else
  bif i == 4537 then [(181, false), (36, true), (32, false), (24, false), (39, true), (28, false), (23, false), (143, false), (13, false)] else
  bif i == 4538 then [(32, false), (31, true), (24, false), (30, true), (39, true), (28, false), (20, false), (133, true), (29, true), (23, false), (143, false), (12, false), (13, false)] else
  []

noncomputable def databaseRLRRLRLLRR (i : Nat) : Clause :=
  bif i == 4539 then [(170, true), (200, true), (24, false), (28, false), (20, false), (133, true), (91, true), (13, false)] else
  bif i == 4540 then [(24, false), (30, true), (28, false), (20, false), (133, true), (23, false), (17, false), (143, false), (12, false), (13, false)] else
  bif i == 4541 then [(24, true), (115, false), (17, false), (91, true), (12, false), (13, false)] else
  bif i == 4542 then [(120, true), (199, true), (209, true), (30, false), (39, true), (28, false), (31, true), (29, true), (3, false), (91, true), (280, true), (12, false)] else
  bif i == 4543 then [(261, true), (38, false), (43, true), (33, false), (200, true), (220, false), (30, false), (39, true), (28, false), (24, false), (20, false), (23, false), (2, false), (13, false)] else
  bif i == 4544 then [(208, true), (21, false), (25, false), (180, false), (30, false), (28, false), (176, false), (24, false), (17, false), (143, false), (12, false), (13, false)] else
  bif i == 4545 then [(28, false), (24, false), (20, false), (133, true), (23, false), (17, false), (143, false), (12, false), (13, false)] else
  []

noncomputable def databaseRLRRLRLLR (i : Nat) : Clause :=
  bif i.blt 4539 then databaseRLRRLRLLRL i else databaseRLRRLRLLRR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i.blt 4533 then databaseRLRRLRLLL i else databaseRLRRLRLLR i

noncomputable def databaseRLRRLRLRLL (i : Nat) : Clause :=
  bif i == 4546 then [(19, true), (261, true), (40, true), (30, false), (28, true), (31, true), (24, false), (133, true), (29, true), (22, true), (143, false), (12, false), (13, false)] else
  bif i == 4547 then [(261, true), (40, true), (30, false), (28, true), (115, false), (29, true), (17, false), (143, false), (12, false), (13, false)] else
  bif i == 4548 then [(30, false), (28, true), (20, false), (115, false), (29, true), (17, false), (143, false), (12, false), (13, false)] else
  bif i == 4549 then [(23, false), (17, false), (143, false), (12, false), (16, true), (13, false)] else
  bif i == 4550 then [(133, true), (23, true), (22, true), (91, true), (13, false)] else
  bif i == 4551 then [(17, false), (143, false), (12, false), (16, true), (13, false)] else
  []

noncomputable def databaseRLRRLRLRLR (i : Nat) : Clause :=
  bif i == 4552 then [(12, false), (92, true), (13, false)] else
  bif i == 4553 then [(115, false), (23, true), (17, true), (92, true), (13, false)] else
  bif i == 4554 then [(104, true), (9, false), (11, false), (8, false), (133, true), (123, false), (76, false), (92, true)] else
  bif i == 4555 then [(14, false), (18, false), (9, false), (11, false), (6, false), (8, false), (133, true), (23, true), (64, true), (10, false)] else
  bif i == 4556 then [(28, true), (32, true), (24, false), (27, true), (19, false), (21, false), (29, true), (15, false), (280, true), (18, false), (8, false), (71, false), (92, true), (13, false)] else
  bif i == 4557 then [(30, false), (176, false), (28, false), (32, true), (24, false), (27, true), (19, false), (29, true), (15, false), (22, false), (280, true), (8, false)] else
  []

noncomputable def databaseRLRRLRLRL (i : Nat) : Clause :=
  bif i.blt 4552 then databaseRLRRLRLRLL i else databaseRLRRLRLRLR i

noncomputable def databaseRLRRLRLRRL (i : Nat) : Clause :=
  bif i == 4558 then [(32, true), (24, false), (25, false), (27, true), (19, false), (21, false), (29, true), (15, false), (22, false), (280, true), (18, false), (8, false), (71, false), (92, true), (13, false)] else
  bif i == 4559 then [(28, false), (2, false), (39, true), (32, false), (24, false), (25, false), (27, true), (19, false), (29, true), (15, false), (22, false), (280, true), (18, false), (1, false), (10, false)] else
  bif i == 4560 then [(30, true), (171, false), (39, true), (25, false), (19, false), (29, true), (280, true), (13, false)] else
  bif i == 4561 then [(42, false), (30, false), (180, false), (39, true), (24, false), (25, false), (27, true), (19, false), (15, false), (22, false), (280, true), (18, false), (1, false), (8, false), (10, false), (13, false)] else
  bif i == 4562 then [(7, true), (133, true), (23, true), (17, true), (92, true), (13, false)] else
  bif i == 4563 then [(11, false), (8, false), (7, false), (105, true), (110, false), (76, false), (92, true)] else
  []

noncomputable def databaseRLRRLRLRRR (i : Nat) : Clause :=
  bif i == 4564 then [(11, true), (10, false), (12, true), (84, true)] else
  bif i == 4565 then [(7, false), (105, true), (110, false), (92, true), (13, false)] else
  bif i == 4566 then [(23, true), (17, true), (92, true), (13, false)] else
  bif i == 4567 then [(171, false), (32, false), (41, true), (38, true), (25, false), (280, true), (29, true), (14, false), (3, false)] else
  bif i == 4568 then [(171, true), (41, true), (25, false), (280, true), (19, false), (22, false), (104, true), (281, true), (3, false), (6, false), (8, false), (23, false), (92, true), (13, false)] else
  bif i == 4569 then [(30, false), (25, false), (280, true), (19, false), (22, false), (104, true), (281, true), (3, false), (6, false), (8, false), (23, false), (92, true), (13, false)] else
  bif i == 4570 then [(32, true), (30, true), (21, false), (25, false), (280, true), (27, true), (29, true), (19, false), (22, false), (104, true), (6, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLRLRR (i : Nat) : Clause :=
  bif i.blt 4564 then databaseRLRRLRLRRL i else databaseRLRRLRLRRR i

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i.blt 4558 then databaseRLRRLRLRL i else databaseRLRRLRLRR i

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 4546 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRLLL (i : Nat) : Clause :=
  bif i == 4571 then [(104, true), (114, false), (9, false), (8, false), (23, false), (92, true), (13, false)] else
  bif i == 4572 then [(9, false), (8, false), (17, true), (92, true), (13, false)] else
  bif i == 4573 then [(8, false), (17, true), (92, true), (13, false)] else
  bif i == 4574 then [(17, true), (92, true), (13, false)] else
  bif i == 4575 then [(8, true), (92, true), (13, false)] else
  bif i == 4576 then [(32, false), (194, true), (28, false), (27, false), (20, false), (24, false), (22, false), (17, false)] else
  []

noncomputable def databaseRLRRLRRLLR (i : Nat) : Clause :=
  bif i == 4577 then [(30, true), (29, true), (26, true), (20, false), (31, true), (24, false), (22, false), (280, true), (6, false), (92, true), (13, false)] else
  bif i == 4578 then [(105, false), (7, false), (92, true), (13, false)] else
  bif i == 4579 then [(198, true), (181, false), (30, false), (280, true)] else
  bif i == 4580 then [(39, false), (7, false), (92, true), (13, false)] else
  bif i == 4581 then [(171, false), (39, true), (31, true), (29, true), (280, true)] else
  bif i == 4582 then [(7, false), (92, true), (13, false)] else
  []

noncomputable def databaseRLRRLRRLL (i : Nat) : Clause :=
  bif i.blt 4577 then databaseRLRRLRRLLL i else databaseRLRRLRRLLR i

noncomputable def databaseRLRRLRRLRL (i : Nat) : Clause :=
  bif i == 4583 then [(92, true), (13, false)] else
  bif i == 4584 then [(28, false), (32, false), (15, false), (181, false), (24, false), (39, true), (280, true)] else
  bif i == 4585 then [(191, false), (15, false), (181, false), (24, false), (39, true), (280, true)] else
  bif i == 4586 then [(32, false), (15, false), (22, false), (181, false), (24, false), (39, true), (280, true), (171, true), (17, false)] else
  bif i == 4587 then [(15, false), (22, false), (181, false), (24, false), (39, true), (280, true), (171, true), (17, false)] else
  bif i == 4588 then [(33, true), (22, false), (181, false), (24, false), (39, true), (280, true), (171, true), (17, false)] else
  []

noncomputable def databaseRLRRLRRLRR (i : Nat) : Clause :=
  bif i == 4589 then [(10, true), (22, true), (12, true), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4590 then [(16, true), (104, false), (22, true), (8, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4591 then [(141, true), (22, true), (8, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4592 then [(22, true), (12, true), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4593 then [(10, true), (15, true), (12, true), (8, false), (76, false), (9, true), (5, false), (71, false), (17, false)] else
  bif i == 4594 then [(141, true), (10, false), (15, true), (22, false), (6, false), (13, false)] else
  bif i == 4595 then [(132, true), (110, true), (85, true), (12, true), (8, false), (74, false), (64, true), (6, false), (13, false)] else
  []

noncomputable def databaseRLRRLRRLR (i : Nat) : Clause :=
  bif i.blt 4589 then databaseRLRRLRRLRL i else databaseRLRRLRRLRR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i.blt 4583 then databaseRLRRLRRLL i else databaseRLRRLRRLR i

noncomputable def databaseRLRRLRRRLL (i : Nat) : Clause :=
  bif i == 4596 then [(15, true), (12, true), (3, false), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4597 then [(80, true), (15, false), (12, true), (8, false), (76, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4598 then [(19, true), (121, true), (18, false), (24, false), (171, true), (133, true), (15, false), (22, false)] else
  bif i == 4599 then [(132, true), (15, false), (12, true), (8, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4600 then [(19, false), (86, true), (113, true), (15, false), (22, false), (12, true), (9, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4601 then [(12, true), (3, false), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRLRRRLR (i : Nat) : Clause :=
  bif i == 4602 then [(113, true), (15, false), (12, false), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4603 then [(18, false), (128, true), (12, false), (8, false), (64, true), (6, false), (13, false)] else
  bif i == 4604 then [(127, false), (21, true), (113, false), (15, false), (76, false), (9, true), (64, true), (71, false), (17, false), (13, false)] else
  bif i == 4605 then [(10, false), (110, false), (15, false), (12, false), (8, false), (64, true), (6, false), (142, true)] else
  bif i == 4606 then [(39, true), (27, true), (171, false), (14, false), (280, true), (29, true), (22, false), (25, false), (26, true), (19, false), (3, false), (8, false), (6, false), (13, false)] else
  bif i == 4607 then [(27, true), (171, false), (14, false), (280, true), (29, true), (22, false), (23, false), (25, false), (26, true), (19, false), (3, false), (8, false), (6, false), (17, false), (13, false)] else
  bif i == 4608 then [(171, false), (14, false), (280, true), (29, true), (22, false), (23, false), (25, false), (26, true), (19, false), (15, false), (3, false), (8, false), (6, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRLRRRL (i : Nat) : Clause :=
  bif i.blt 4602 then databaseRLRRLRRRLL i else databaseRLRRLRRRLR i

noncomputable def databaseRLRRLRRRRL (i : Nat) : Clause :=
  bif i == 4609 then [(19, false), (15, false), (3, false), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4610 then [(15, false), (3, false), (8, false), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4611 then [(105, false), (19, true), (3, false), (8, false), (13, false)] else
  bif i == 4612 then [(19, true), (15, true), (12, false), (3, false), (8, false), (76, false), (9, true), (64, true), (6, false), (71, false), (13, false)] else
  bif i == 4613 then [(18, false), (133, true), (12, false), (8, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4614 then [(18, true), (114, true), (132, false), (15, true), (12, false), (8, false), (76, false), (9, true), (6, false), (71, false)] else
  []

noncomputable def databaseRLRRLRRRRR (i : Nat) : Clause :=
  bif i == 4615 then [(18, false), (19, false), (104, false), (12, false), (8, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4616 then [(132, false), (18, true), (15, true), (12, false), (8, false), (76, false), (9, true), (6, false), (71, false), (142, true)] else
  bif i == 4617 then [(72, true), (76, false), (64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4618 then [(3, false), (8, false), (114, true), (133, true), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4619 then [(8, false), (114, true), (133, true), (76, false), (64, true), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4620 then [(113, false), (72, false), (76, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4621 then [(24, true), (128, true), (110, true), (141, true), (72, false), (76, false), (9, true), (64, true), (6, false), (13, false)] else
  []

noncomputable def databaseRLRRLRRRR (i : Nat) : Clause :=
  bif i.blt 4615 then databaseRLRRLRRRRL i else databaseRLRRLRRRRR i

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i.blt 4609 then databaseRLRRLRRRL i else databaseRLRRLRRRR i

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 4596 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 4571 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 4521 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLLLL (i : Nat) : Clause :=
  bif i == 4622 then [(15, true), (2, false), (18, false), (105, true), (72, false), (76, false), (9, true), (6, false)] else
  bif i == 4623 then [(10, true), (15, false), (12, true), (72, false), (76, false), (9, true), (17, false), (13, false)] else
  bif i == 4624 then [(15, false), (12, true), (133, true), (72, false), (76, false), (9, true), (64, true), (17, false), (13, false)] else
  bif i == 4625 then [(76, false), (64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4626 then [(10, false), (15, true), (125, false), (76, true), (64, true), (6, false), (13, false)] else
  bif i == 4627 then [(141, true), (15, true), (125, false), (104, false), (11, false), (1, false), (6, false)] else
  []

noncomputable def databaseRLRRRLLLLR (i : Nat) : Clause :=
  bif i == 4628 then [(15, true), (18, false), (64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4629 then [(105, false), (18, false), (64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4630 then [(8, false), (18, false), (104, false), (11, false), (12, false), (64, true), (6, false), (17, false), (13, false)] else
  bif i == 4631 then [(85, true), (72, false), (105, true), (19, true), (15, false), (18, false), (104, false), (12, false), (9, true), (64, true), (6, false), (142, true)] else
  bif i == 4632 then [(18, false), (64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4633 then [(132, true), (16, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLLL (i : Nat) : Clause :=
  bif i.blt 4628 then databaseRLRRRLLLLL i else databaseRLRRRLLLLR i

noncomputable def databaseRLRRRLLLRL (i : Nat) : Clause :=
  bif i == 4634 then [(16, false), (72, false), (113, false), (64, true), (17, false), (13, false)] else
  bif i == 4635 then [(72, false), (18, true), (76, true), (9, true), (64, true), (17, false), (13, false)] else
  bif i == 4636 then [(110, false), (14, true), (104, false), (11, false), (17, false), (13, false)] else
  bif i == 4637 then [(64, true), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4638 then [(11, false), (19, true), (8, false), (79, true), (65, true), (105, true), (133, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4639 then [(19, true), (8, false), (79, true), (65, true), (105, true), (133, true), (16, false), (6, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLLRR (i : Nat) : Clause :=
  bif i == 4640 then [(11, true), (8, false), (79, true), (65, true), (105, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4641 then [(8, false), (79, true), (13, false), (65, true), (105, true), (133, true), (16, false), (6, false), (17, false)] else
  bif i == 4642 then [(18, true), (16, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4643 then [(104, true), (18, false), (16, false), (17, false)] else
  bif i == 4644 then [(5, true), (12, false), (19, true), (11, false), (65, true), (8, false), (18, false), (16, false), (6, false), (13, false)] else
  bif i == 4645 then [(21, true), (5, false), (12, false), (10, false), (19, true), (15, false), (65, true), (8, false), (18, false), (16, false), (6, false), (13, false)] else
  bif i == 4646 then [(15, false), (11, false), (65, true), (79, true), (8, false), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLLR (i : Nat) : Clause :=
  bif i.blt 4640 then databaseRLRRRLLLRL i else databaseRLRRRLLLRR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i.blt 4634 then databaseRLRRRLLLL i else databaseRLRRRLLLR i

noncomputable def databaseRLRRRLLRLL (i : Nat) : Clause :=
  bif i == 4647 then [(65, true), (79, true), (8, false), (105, true), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4648 then [(1, false), (20, true), (11, false), (15, true), (141, true), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4649 then [(21, true), (20, true), (141, true), (18, false), (16, false), (17, false), (13, false)] else
  bif i == 4650 then [(123, true), (55, false), (24, false), (19, false), (5, true), (14, false), (79, true), (8, false), (18, false), (66, true), (16, false), (13, false)] else
  bif i == 4651 then [(11, false), (14, false), (15, true), (141, true), (79, true), (8, false), (18, false), (66, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4652 then [(14, false), (15, true), (13, false), (141, true), (79, true), (8, false), (18, false), (66, true), (16, false), (6, false), (17, false)] else
  []

noncomputable def databaseRLRRRLLRLR (i : Nat) : Clause :=
  bif i == 4653 then [(15, true), (141, true), (79, true), (8, false), (105, true), (18, false), (66, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4654 then [(11, true), (15, false), (79, true), (18, false), (6, false)] else
  bif i == 4655 then [(79, true), (8, false), (105, true), (18, false), (16, false), (6, false), (83, false), (17, false), (13, false)] else
  bif i == 4656 then [(12, false), (11, false), (3, true), (20, false), (109, true), (133, true), (65, true), (8, false), (16, false), (6, false)] else
  bif i == 4657 then [(10, false), (3, true), (20, false), (15, false), (65, true), (8, false), (6, false)] else
  bif i == 4658 then [(9, false), (74, false), (15, false), (18, false), (80, true), (6, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLRL (i : Nat) : Clause :=
  bif i.blt 4653 then databaseRLRRRLLRLL i else databaseRLRRRLLRLR i

noncomputable def databaseRLRRRLLRRL (i : Nat) : Clause :=
  bif i == 4659 then [(15, false), (109, true), (133, true), (65, true), (8, false), (18, false), (80, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4660 then [(76, true), (14, false), (15, true), (141, true), (65, true), (8, false), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4661 then [(11, false), (14, false), (15, true), (141, true), (65, true), (8, false), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4662 then [(23, true), (19, false), (128, true), (16, false), (13, false)] else
  bif i == 4663 then [(20, true), (76, false), (141, true), (65, true), (8, false), (18, false), (80, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4664 then [(8, false), (105, true), (16, false), (6, false), (7, true), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLRRR (i : Nat) : Clause :=
  bif i == 4665 then [(123, false), (109, true), (133, true), (79, true), (105, true), (18, false), (17, false), (13, false)] else
  bif i == 4666 then [(20, false), (109, true), (133, true), (280, true), (65, true), (79, true), (105, true), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4667 then [(105, true), (16, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4668 then [(21, false), (9, false), (11, false), (8, false), (65, true), (16, false), (6, false), (17, false), (13, false)] else
  bif i == 4669 then [(21, true), (76, true), (8, false), (128, true), (65, true), (133, true), (109, true), (18, false), (16, false), (6, false), (13, false)] else
  bif i == 4670 then [(3, false), (8, false), (128, true), (105, false), (18, false), (16, false), (13, false)] else
  bif i == 4671 then [(10, true), (5, false), (8, false), (79, true), (84, true), (65, true), (133, true), (109, true), (18, false), (16, false), (6, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLLRR (i : Nat) : Clause :=
  bif i.blt 4665 then databaseRLRRRLLRRL i else databaseRLRRRLLRRR i

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i.blt 4659 then databaseRLRRRLLRL i else databaseRLRRRLLRR i

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 4647 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRLLL (i : Nat) : Clause :=
  bif i == 4672 then [(19, false), (10, false), (128, true), (133, true), (109, true), (16, false), (17, false), (13, false)] else
  bif i == 4673 then [(123, false), (19, true), (8, false), (79, true), (128, true), (133, true), (109, true), (16, false), (17, false), (13, false)] else
  bif i == 4674 then [(16, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4675 then [(76, true), (5, false), (26, true), (28, true), (24, false), (23, false), (22, false), (18, false), (280, true), (6, false), (17, false)] else
  bif i == 4676 then [(105, false), (8, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4677 then [(84, true), (5, false), (18, false), (76, false), (22, false), (105, true), (6, false), (71, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLRLLR (i : Nat) : Clause :=
  bif i == 4678 then [(79, true), (141, true), (18, false), (76, false), (22, false), (6, false), (17, false), (13, false)] else
  bif i == 4679 then [(10, false), (141, true), (65, true), (3, true), (18, false), (22, false), (8, false), (109, false), (6, false), (13, false)] else
  bif i == 4680 then [(80, true), (15, false), (10, true), (18, false), (76, false), (6, false), (17, false), (13, false)] else
  bif i == 4681 then [(9, false), (140, true), (5, false), (65, true), (3, true), (17, false), (13, false)] else
  bif i == 4682 then [(15, false), (10, true), (65, true), (28, true), (3, true), (18, false), (26, true), (24, false), (76, false), (22, false), (8, false), (16, true), (64, false), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4683 then [(65, true), (28, true), (3, true), (18, false), (26, true), (24, false), (76, false), (22, false), (105, true), (8, false), (16, true), (64, false), (6, false), (71, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLRLL (i : Nat) : Clause :=
  bif i.blt 4678 then databaseRLRRRLRLLL i else databaseRLRRRLRLLR i

noncomputable def databaseRLRRRLRLRL (i : Nat) : Clause :=
  bif i == 4684 then [(18, false), (127, true), (24, false), (76, false), (22, false), (8, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4685 then [(65, false), (18, true), (76, false), (8, false), (6, false), (7, true), (17, false), (13, false)] else
  bif i == 4686 then [(141, true), (15, false), (10, false), (65, true), (80, true), (110, false), (113, false), (23, false), (26, true), (125, true), (22, false), (8, false), (64, false), (6, false), (17, false), (13, false)] else
  bif i == 4687 then [(15, false), (10, false), (65, true), (110, false), (113, false), (23, false), (26, true), (125, true), (76, false), (22, false), (8, false), (64, false), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4688 then [(10, false), (65, true), (110, false), (113, false), (23, false), (26, true), (125, true), (76, false), (22, false), (105, true), (8, false), (64, false), (6, false), (71, false), (17, false), (13, false)] else
  bif i == 4689 then [(127, true), (125, true), (76, false), (22, false), (8, false), (6, false), (7, true), (17, false), (13, false)] else
  []

noncomputable def databaseRLRRRLRLRR (i : Nat) : Clause :=
  bif i == 4690 then [(10, true), (113, false), (127, false), (25, false), (76, false), (64, false), (71, false), (17, false), (13, false)] else
  bif i == 4691 then [(141, true), (10, false), (22, false), (8, false), (18, true), (6, false), (17, false), (13, false)] else
  bif i == 4692 then [(171, true), (201, true), (261, true), (191, false), (40, true), (32, true), (14, false), (20, false), (2, false), (3, false), (127, true), (6, false), (17, false), (13, false)] else
  bif i == 4693 then [(30, false), (32, true), (14, false), (20, false), (2, false), (3, false), (127, true), (280, true), (10, false), (22, false), (6, false), (17, false), (13, false)] else
  bif i == 4694 then [(39, false), (181, false), (176, false), (2, false), (32, true), (20, false), (280, true), (127, true), (6, false), (17, false), (13, false)] else
  bif i == 4695 then [(181, false), (176, false), (2, false), (32, true), (3, false), (20, false), (14, false), (280, true), (127, true), (6, false), (17, false), (13, false)] else
  bif i == 4696 then [(260, true), (194, true), (231, false), (219, false), (2, false), (3, false), (14, false), (125, true), (13, false)] else
  []

noncomputable def databaseRLRRRLRLR (i : Nat) : Clause :=
  bif i.blt 4690 then databaseRLRRRLRLRL i else databaseRLRRRLRLRR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i.blt 4684 then databaseRLRRRLRLL i else databaseRLRRRLRLR i

noncomputable def databaseRLRRRLRRLL (i : Nat) : Clause :=
  bif i == 4697 then [(16, false), (14, false), (141, false), (127, true), (7, false), (10, false), (8, false), (6, false), (17, false), (13, false)] else
  bif i == 4698 then [(14, false), (15, true), (127, true), (7, false), (10, false), (8, false), (6, false), (17, false), (13, false)] else
  bif i == 4699 then [(2, true), (1, true), (18, false), (93, true), (60, false), (6, false), (24, false)] else
  bif i == 4700 then [(105, false), (93, true), (16, true), (17, false), (8, false), (6, false), (7, false), (10, false), (127, true), (13, false)] else
  bif i == 4701 then [(46, false), (194, true), (181, true), (9, false), (10, false), (0, false), (26, true), (175, false), (2, false), (24, false), (19, false), (18, false), (13, false)] else
  bif i == 4702 then [(35, false), (39, true), (3, false), (11, false), (26, true), (17, false), (31, true), (23, false), (19, false), (280, true)] else
  []

noncomputable def databaseRLRRRLRRLR (i : Nat) : Clause :=
  bif i == 4703 then [(280, true), (209, false), (31, true), (171, false), (38, false), (36, false), (22, false)] else
  bif i == 4704 then [(261, true), (39, true), (38, false), (31, false), (222, false), (36, false)] else
  bif i == 4705 then [(39, true), (180, false), (200, true), (280, true), (33, true), (222, false), (38, false), (31, false)] else
  bif i == 4706 then [(80, false), (6, false), (18, false), (13, false), (93, true), (23, false)] else
  bif i == 4707 then [(6, true), (72, true), (5, true), (10, false), (16, false), (18, false), (13, false), (93, true), (23, false)] else
  bif i == 4708 then [(71, false), (56, true), (74, false), (20, false), (93, true), (4, true), (7, false), (17, false), (15, false), (10, false), (78, false), (22, false)] else
  []

noncomputable def databaseRLRRRLRRL (i : Nat) : Clause :=
  bif i.blt 4703 then databaseRLRRRLRRLL i else databaseRLRRRLRRLR i

noncomputable def databaseRLRRRLRRRL (i : Nat) : Clause :=
  bif i == 4709 then [(16, false), (128, true), (14, false), (24, true), (18, false), (13, false), (134, true), (21, true), (22, false)] else
  bif i == 4710 then [(93, true), (84, false), (12, true), (8, true), (15, false), (20, false), (13, false)] else
  bif i == 4711 then [(10, false), (79, false), (8, true), (15, false), (20, false), (14, false), (94, true), (18, false), (22, false)] else
  bif i == 4712 then [(12, true), (8, true), (15, false), (11, true), (20, false), (14, false), (94, true), (17, false), (18, false), (13, false), (22, false)] else
  bif i == 4713 then [(86, true), (6, true), (17, false), (64, true), (12, false), (10, true), (8, true), (76, false), (13, false), (22, false)] else
  bif i == 4714 then [(9, false), (132, true), (17, false), (64, true), (14, false), (13, false)] else
  []

noncomputable def databaseRLRRRLRRRR (i : Nat) : Clause :=
  bif i == 4715 then [(6, true), (17, false), (64, true), (12, false), (10, true), (8, true), (104, true), (13, false), (22, false)] else
  bif i == 4716 then [(17, false), (64, true), (128, true), (12, false), (10, true), (8, true), (104, true), (19, false), (18, false), (13, false), (22, false)] else
  bif i == 4717 then [(64, true), (128, true), (141, true), (12, false), (10, true), (8, true), (16, true), (104, true), (19, false), (18, false), (13, false), (22, false)] else
  bif i == 4718 then [(6, true), (12, false), (10, true), (8, true), (22, false), (1, true), (17, false), (64, false), (104, true)] else
  bif i == 4719 then [(12, false), (10, true), (8, true), (22, false), (1, true), (18, false), (17, false), (64, false), (104, true), (13, false)] else
  bif i == 4720 then [(10, true), (23, false), (28, false), (22, false), (1, true), (18, false), (17, false), (64, false), (104, true), (13, false)] else
  bif i == 4721 then [(85, false), (12, true), (80, true), (10, false), (55, false), (16, true), (64, false), (104, true)] else
  []

noncomputable def databaseRLRRRLRRR (i : Nat) : Clause :=
  bif i.blt 4715 then databaseRLRRRLRRRL i else databaseRLRRRLRRRR i

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i.blt 4709 then databaseRLRRRLRRL i else databaseRLRRRLRRR i

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 4697 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 4672 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLLLL (i : Nat) : Clause :=
  bif i == 4722 then [(12, true), (72, false), (10, false), (55, false), (17, false), (64, false), (104, true), (13, false)] else
  bif i == 4723 then [(132, true), (61, true), (9, false), (10, false), (104, true)] else
  bif i == 4724 then [(85, true), (12, false), (133, true), (6, true), (10, false), (8, true), (23, false), (22, false), (1, true), (17, false), (104, true), (78, false)] else
  bif i == 4725 then [(23, false), (28, false), (18, false), (22, false), (1, true), (17, false), (64, false), (104, true), (13, false)] else
  bif i == 4726 then [(20, false), (25, false), (7, false), (8, false), (65, true), (74, false), (80, true), (10, false), (22, false), (1, true), (17, false), (104, true)] else
  bif i == 4727 then [(74, false), (6, true), (10, false), (94, true), (123, false), (120, false), (22, false), (1, true), (17, false), (64, false), (104, true), (13, false)] else
  []

noncomputable def databaseRLRRRRLLLR (i : Nat) : Clause :=
  bif i == 4728 then [(133, true), (20, true), (127, false), (17, false), (15, false), (13, false)] else
  bif i == 4729 then [(20, true), (9, false), (10, false), (123, false), (18, false), (22, false), (1, true), (17, false), (64, false), (104, true), (13, false)] else
  bif i == 4730 then [(4, true), (10, true), (55, false), (93, true), (76, false)] else
  bif i == 4731 then [(84, true), (11, true), (1, true), (123, true), (6, true), (10, false), (65, true), (18, false), (17, false), (13, false)] else
  bif i == 4732 then [(11, true), (1, true), (123, true), (6, true), (10, false), (65, true), (18, false), (93, true), (17, false), (13, false)] else
  bif i == 4733 then [(1, true), (123, true), (6, true), (10, false), (133, false), (17, false), (104, true), (13, false)] else
  []

noncomputable def databaseRLRRRRLLL (i : Nat) : Clause :=
  bif i.blt 4728 then databaseRLRRRRLLLL i else databaseRLRRRRLLLR i

noncomputable def databaseRLRRRRLLRL (i : Nat) : Clause :=
  bif i == 4734 then [(123, true), (6, true), (10, false), (133, false), (17, false), (104, true), (13, false)] else
  bif i == 4735 then [(113, true), (18, false), (4, true), (76, true), (72, true), (74, false), (123, false), (6, true), (93, true), (10, false), (17, false), (13, false)] else
  bif i == 4736 then [(11, false), (105, true), (8, false), (121, true), (64, true), (10, false), (17, false), (13, false)] else
  bif i == 4737 then [(15, true), (12, false), (114, true), (8, false), (18, true), (10, false)] else
  bif i == 4738 then [(15, false), (133, true), (64, true), (127, false), (10, false), (17, false), (13, false)] else
  bif i == 4739 then [(6, true), (121, true), (11, true), (72, true), (5, false), (85, true), (13, false), (12, true), (16, false), (17, false), (10, false)] else
  []

noncomputable def databaseRLRRRRLLRR (i : Nat) : Clause :=
  bif i == 4740 then [(125, true), (26, true), (28, true), (21, false), (3, false), (0, false), (280, true), (13, false), (16, false), (17, false), (8, false), (10, false)] else
  bif i == 4741 then [(32, true), (29, true), (22, false), (26, true), (20, false), (28, true), (7, false), (6, false), (280, true), (14, false), (13, false), (17, false), (10, false)] else
  bif i == 4742 then [(121, true), (72, true), (64, true), (65, true), (85, true), (280, true), (133, true), (14, false), (13, false), (12, true), (16, false), (17, false), (8, false), (10, false)] else
  bif i == 4743 then [(16, false), (6, false), (105, true), (13, false), (17, false), (113, false), (8, false), (15, true), (10, false)] else
  bif i == 4744 then [(6, false), (105, true), (13, false), (17, false), (18, true), (8, false), (15, true), (10, false)] else
  bif i == 4745 then [(56, false), (11, true), (65, true), (93, true), (132, true), (14, false)] else
  bif i == 4746 then [(1, true), (4, true), (56, true), (22, false), (9, false), (72, true), (84, true), (93, true), (11, true), (17, false)] else
  []

noncomputable def databaseRLRRRRLLR (i : Nat) : Clause :=
  bif i.blt 4740 then databaseRLRRRRLLRL i else databaseRLRRRRLLRR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i.blt 4734 then databaseRLRRRRLLL i else databaseRLRRRRLLR i

noncomputable def databaseRLRRRRLRLL (i : Nat) : Clause :=
  bif i == 4747 then [(132, true), (84, true), (93, true), (11, true), (14, false), (13, false), (17, false), (8, false)] else
  bif i == 4748 then [(12, true), (84, true), (11, true)] else
  bif i == 4749 then [(4, true), (5, true), (12, false), (114, true), (9, false), (84, true), (65, true), (76, false), (105, true), (17, false), (8, false), (15, true)] else
  bif i == 4750 then [(123, false), (128, true), (21, true), (133, true), (4, false), (9, false), (14, false)] else
  bif i == 4751 then [(121, true), (171, false), (29, true), (23, false), (128, true), (21, true), (280, true), (15, false), (4, false), (1, false), (10, false), (7, false), (9, false), (14, false), (17, false)] else
  bif i == 4752 then [(4, false), (1, false), (132, false), (3, false), (10, false), (7, false), (12, false), (9, false), (92, false), (14, false), (17, false), (8, false)] else
  []

noncomputable def databaseRLRRRRLRLR (i : Nat) : Clause :=
  bif i == 4753 then [(1, false), (26, true), (17, false), (29, true), (30, true), (5, true), (24, false), (25, false), (92, false), (23, false), (170, false), (19, false), (10, false), (7, false), (132, false), (15, false), (4, true), (9, false), (83, false)] else
  bif i == 4754 then [(55, false), (5, true), (23, false), (8, false), (18, false), (132, false), (4, true), (83, false)] else
  bif i == 4755 then [(133, true), (16, true), (10, false), (8, false), (7, false), (21, true), (18, false), (120, false), (15, false), (22, true), (4, true), (9, false), (76, false), (14, false)] else
  bif i == 4756 then [(76, false), (133, true), (114, true), (79, true), (20, false), (13, true), (8, false), (7, false), (10, false), (24, false), (120, false), (15, false), (22, true), (4, true)] else
  bif i == 4757 then [(20, false), (13, true), (72, true), (10, false), (6, true), (125, true), (120, false), (15, false), (22, true), (4, true)] else
  bif i == 4758 then [(76, true), (20, true), (13, true), (7, false), (143, true), (23, false), (15, false), (123, false)] else
  []

noncomputable def databaseRLRRRRLRL (i : Nat) : Clause :=
  bif i.blt 4753 then databaseRLRRRRLRLL i else databaseRLRRRRLRLR i

noncomputable def databaseRLRRRRLRRL (i : Nat) : Clause :=
  bif i == 4759 then [(11, false), (109, false), (76, false), (13, true), (8, false), (7, false), (10, false), (71, false), (132, false), (60, false)] else
  bif i == 4760 then [(142, true), (18, true), (20, true), (13, true), (120, false), (15, false), (22, true)] else
  bif i == 4761 then [(92, true), (76, false), (7, false), (6, true), (4, true)] else
  bif i == 4762 then [(142, true), (20, true), (80, true), (13, true), (7, false), (10, false), (120, false), (15, false), (22, true), (4, true)] else
  bif i == 4763 then [(20, true), (13, true), (7, false), (10, false), (6, true), (120, false), (15, false), (22, true), (4, true)] else
  bif i == 4764 then [(13, true), (72, true), (10, false), (6, true), (120, false), (15, false), (22, true), (4, true)] else
  []

noncomputable def databaseRLRRRRLRRR (i : Nat) : Clause :=
  bif i == 4765 then [(3, true), (10, false), (65, true), (20, false), (15, false), (4, true)] else
  bif i == 4766 then [(10, false), (79, true), (84, true), (65, true), (18, false), (121, true), (20, false), (15, false), (22, true), (13, false), (129, true), (8, false), (7, false), (4, true)] else
  bif i == 4767 then [(79, true), (84, true), (4, true), (65, true), (18, false), (121, true), (20, false), (15, false), (22, true), (13, false), (129, true), (8, false), (7, false)] else
  bif i == 4768 then [(128, false), (20, false), (15, false), (22, true), (13, false), (120, false), (64, false), (72, true), (6, true), (142, true), (4, true)] else
  bif i == 4769 then [(123, false), (128, true), (12, false), (18, false), (13, false), (1, false), (133, true), (7, false), (15, false)] else
  bif i == 4770 then [(17, true), (12, false), (113, true), (13, false), (15, false)] else
  bif i == 4771 then [(13, false), (55, true), (10, true), (141, true), (64, false), (7, false), (71, false), (15, false)] else
  []

noncomputable def databaseRLRRRRLRR (i : Nat) : Clause :=
  bif i.blt 4765 then databaseRLRRRRLRRL i else databaseRLRRRRLRRR i

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i.blt 4759 then databaseRLRRRRLRL i else databaseRLRRRRLRR i

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 4747 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRLLL (i : Nat) : Clause :=
  bif i == 4772 then [(55, true), (3, true), (10, true), (64, false), (84, false), (8, false), (7, false), (71, false), (15, false), (4, true)] else
  bif i == 4773 then [(3, true), (10, true), (64, false), (84, false), (8, false), (7, false), (71, false), (15, false), (4, true)] else
  bif i == 4774 then [(132, true), (80, true), (12, false), (113, true), (22, false), (13, false), (10, true), (7, false), (15, false)] else
  bif i == 4775 then [(140, true), (80, true), (12, false), (22, false), (10, true), (7, false), (15, false)] else
  bif i == 4776 then [(13, false), (109, false), (1, false), (5, false), (141, true), (17, false), (80, true), (10, true), (7, false)] else
  bif i == 4777 then [(16, true), (1, false), (5, false), (141, true), (4, false), (17, false), (80, true), (10, true), (7, false)] else
  []

noncomputable def databaseRLRRRRRLLR (i : Nat) : Clause :=
  bif i == 4778 then [(3, true), (8, false), (65, true), (141, true), (4, false), (2, true), (17, false), (80, true), (12, false), (10, true), (7, false)] else
  bif i == 4779 then [(13, true), (141, true), (11, false), (3, false), (7, false)] else
  bif i == 4780 then [(19, true), (27, true), (22, false), (18, false), (26, true), (4, false), (16, false), (280, true), (109, true), (13, false), (133, true), (11, false), (12, false), (5, false), (3, false), (17, false)] else
  bif i == 4781 then [(22, false), (18, false), (26, true), (113, true), (4, false), (16, false), (280, true), (109, true), (141, true), (11, false), (12, false), (5, false), (0, false), (3, false), (17, false), (7, false)] else
  bif i == 4782 then [(4, false), (16, false), (280, true), (109, true), (141, true), (76, true), (79, false), (5, false), (0, false), (1, false), (3, false), (17, false), (7, false)] else
  bif i == 4783 then [(22, true), (16, false), (1, false), (12, false), (13, false), (141, true), (17, false), (7, false)] else
  []

noncomputable def databaseRLRRRRRLL (i : Nat) : Clause :=
  bif i.blt 4778 then databaseRLRRRRRLLL i else databaseRLRRRRRLLR i

noncomputable def databaseRLRRRRRLRL (i : Nat) : Clause :=
  bif i == 4784 then [(8, true), (60, false), (79, false), (2, true), (109, true), (18, false), (1, false), (76, true), (133, true)] else
  bif i == 4785 then [(79, false), (2, true), (13, false), (8, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4786 then [(60, true), (22, false), (79, true), (13, false), (8, true), (16, false), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4787 then [(5, false), (79, true), (13, false), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4788 then [(10, false), (60, false), (22, false), (2, true), (13, false), (8, true), (109, true), (1, false), (76, true), (141, true)] else
  bif i == 4789 then [(2, true), (13, false), (8, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  []

noncomputable def databaseRLRRRRRLRR (i : Nat) : Clause :=
  bif i == 4790 then [(79, true), (13, false), (8, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4791 then [(7, true), (79, false), (13, false), (8, true), (16, false), (17, false), (86, true)] else
  bif i == 4792 then [(13, false), (8, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4793 then [(13, true), (109, true), (17, false), (105, true)] else
  bif i == 4794 then [(72, false), (19, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4795 then [(19, true), (109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4796 then [(79, false), (22, false), (3, true), (5, true), (6, true), (10, true), (8, false), (17, false), (76, true), (141, true)] else
  []

noncomputable def databaseRLRRRRRLR (i : Nat) : Clause :=
  bif i.blt 4790 then databaseRLRRRRRLRL i else databaseRLRRRRRLRR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i.blt 4784 then databaseRLRRRRRLL i else databaseRLRRRRRLR i

noncomputable def databaseRLRRRRRRLL (i : Nat) : Clause :=
  bif i == 4797 then [(109, true), (1, false), (17, false), (76, true), (141, true)] else
  bif i == 4798 then [(13, false), (132, true), (17, false), (76, true), (141, true)] else
  bif i == 4799 then [(5, true), (7, true), (6, true), (21, false), (28, true), (8, true), (14, false), (15, false), (132, true), (17, false), (140, false)] else
  bif i == 4800 then [(7, true), (79, true), (16, false), (14, false), (15, false), (132, true), (1, false), (17, false), (76, true)] else
  bif i == 4801 then [(61, false), (65, true), (74, false), (7, false), (72, false), (22, false), (94, true), (17, false)] else
  bif i == 4802 then [(10, true), (3, true), (7, false), (72, false), (6, true), (16, false), (24, false), (22, false), (19, false), (20, false), (94, true), (14, false), (17, false)] else
  []

noncomputable def databaseRLRRRRRRLR (i : Nat) : Clause :=
  bif i == 4803 then [(74, false), (61, false), (7, false), (72, false), (6, true), (16, false), (24, false), (22, false), (20, false), (94, true), (17, false)] else
  bif i == 4804 then [(7, false), (6, true), (11, false), (13, true), (17, false), (141, true)] else
  bif i == 4805 then [(1, false), (11, false), (13, true), (17, false), (141, true)] else
  bif i == 4806 then [(6, true), (7, true), (55, false), (21, false), (28, true), (8, true), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4807 then [(5, false), (280, true), (79, true), (26, true), (28, true), (16, false), (24, false), (25, false), (19, false), (20, false), (14, false), (15, false)] else
  bif i == 4808 then [(74, false), (6, false), (72, false), (1, true), (21, false), (28, true), (16, false), (11, false), (24, false), (25, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4809 then [(7, true), (1, true), (16, false), (11, false), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  []

noncomputable def databaseRLRRRRRRL (i : Nat) : Clause :=
  bif i.blt 4803 then databaseRLRRRRRRLL i else databaseRLRRRRRRLR i

noncomputable def databaseRLRRRRRRRL (i : Nat) : Clause :=
  bif i == 4810 then [(4, true), (5, true), (3, true), (7, false), (1, true), (22, false), (94, true), (17, false)] else
  bif i == 4811 then [(5, true), (3, true), (7, false), (1, true), (71, false), (24, false), (22, false), (19, false), (94, true), (14, false), (17, false)] else
  bif i == 4812 then [(9, true), (10, true), (80, true), (60, false), (7, false), (1, true), (71, false), (22, false), (94, true), (17, false)] else
  bif i == 4813 then [(11, false), (13, true), (17, false), (141, true)] else
  bif i == 4814 then [(1, true), (7, false), (29, true), (4, true), (10, true), (5, false), (28, true), (16, false), (11, true), (22, false), (19, false), (20, false), (140, false), (14, false), (17, false)] else
  bif i == 4815 then [(7, false), (29, true), (4, true), (9, false), (10, true), (5, false), (28, true), (16, false), (11, true), (22, false), (19, false), (20, false), (140, false), (14, false), (17, false)] else
  []

noncomputable def databaseRLRRRRRRRR (i : Nat) : Clause :=
  bif i == 4816 then [(8, true), (7, true), (9, false), (74, false), (11, true), (94, true), (132, true), (14, false)] else
  bif i == 4817 then [(9, false), (10, true), (5, false), (16, false), (11, true), (132, true), (140, false), (14, false), (17, false)] else
  bif i == 4818 then [(7, true), (9, true), (10, true), (16, false), (11, true), (86, true), (132, true)] else
  bif i == 4819 then [(8, false), (9, true), (5, false), (16, false), (11, true), (22, false), (132, true), (140, false), (14, false), (15, false)] else
  bif i == 4820 then [(5, false), (16, false), (11, true), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4821 then [(8, true), (7, false), (280, true), (65, true), (9, true), (85, true), (5, true), (16, false), (11, true), (132, true), (14, false), (15, false), (17, false)] else
  bif i == 4822 then [(8, false), (280, true), (65, true), (9, true), (85, true), (5, true), (16, false), (11, true), (132, true), (15, false), (17, false)] else
  []

noncomputable def databaseRLRRRRRRR (i : Nat) : Clause :=
  bif i.blt 4816 then databaseRLRRRRRRRL i else databaseRLRRRRRRRR i

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i.blt 4810 then databaseRLRRRRRRL i else databaseRLRRRRRRR i

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  bif i.blt 4797 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  bif i.blt 4772 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  bif i.blt 4722 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  bif i.blt 4622 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i.blt 4421 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 4019 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLLLL (i : Nat) : Clause :=
  bif i == 4823 then [(9, true), (16, false), (11, true), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4824 then [(74, false), (80, true), (71, false), (7, false), (61, false), (11, true), (22, false), (94, true), (17, false)] else
  bif i == 4825 then [(3, false), (280, true), (30, true), (10, false), (29, true), (28, true), (24, false), (22, false), (15, false), (17, false)] else
  bif i == 4826 then [(3, true), (7, false), (4, true), (5, true), (11, true), (22, false), (94, true), (17, false)] else
  bif i == 4827 then [(10, false), (3, false), (7, false), (56, true), (29, true), (4, true), (64, false), (28, true), (11, true), (24, false), (25, false), (22, false), (20, false), (140, false), (15, false), (17, false)] else
  bif i == 4828 then [(7, false), (29, true), (4, true), (9, false), (5, true), (28, true), (16, false), (11, true), (24, false), (25, false), (22, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLLLR (i : Nat) : Clause :=
  bif i == 4829 then [(74, false), (80, true), (7, true), (9, false), (16, false), (11, true), (94, true), (132, true), (14, false)] else
  bif i == 4830 then [(3, false), (30, true), (10, false), (7, true), (29, true), (9, false), (64, false), (28, true), (11, true), (24, false), (22, false), (140, false), (15, false), (17, false)] else
  bif i == 4831 then [(16, false), (11, true), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4832 then [(7, true), (28, true), (6, true), (30, true), (10, false), (29, true), (9, false), (4, true), (5, true), (11, true), (24, false), (22, false), (140, false), (15, false), (17, false)] else
  bif i == 4833 then [(28, true), (6, true), (10, false), (29, true), (9, false), (4, true), (5, true), (11, true), (24, false), (25, false), (22, false), (20, false), (140, false), (15, false), (17, false)] else
  bif i == 4834 then [(65, false), (7, false), (31, true), (30, true), (29, true), (26, true), (11, true), (22, false), (140, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLLL (i : Nat) : Clause :=
  bif i.blt 4829 then databaseRRLLLLLLLL i else databaseRRLLLLLLLR i

noncomputable def databaseRRLLLLLLRL (i : Nat) : Clause :=
  bif i == 4835 then [(7, false), (28, false), (10, false), (29, true), (9, false), (4, true), (5, true), (26, true), (23, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (15, false), (17, false)] else
  bif i == 4836 then [(10, false), (9, false), (4, true), (5, true), (23, false), (18, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4837 then [(7, true), (74, false), (9, false), (85, true), (18, false), (11, true), (15, false)] else
  bif i == 4838 then [(12, true), (31, true), (28, false), (74, false), (29, true), (9, false), (5, true), (26, true), (11, true), (24, false), (25, false), (22, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4839 then [(71, false), (7, false), (74, false), (61, false), (85, true), (11, true), (22, false), (94, true), (17, false)] else
  bif i == 4840 then [(28, false), (12, true), (74, false), (9, false), (5, true), (26, true), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLLRR (i : Nat) : Clause :=
  bif i == 4841 then [(9, false), (4, true), (5, true), (23, false), (18, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4842 then [(10, true), (2, false), (9, true), (85, true), (11, true), (22, false), (17, false)] else
  bif i == 4843 then [(4, true), (5, true), (23, false), (18, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4844 then [(10, false), (182, true), (56, true), (74, false), (5, true), (18, false), (11, true), (24, false), (25, false), (22, false), (20, false), (94, true), (14, false), (15, false), (17, false)] else
  bif i == 4845 then [(5, true), (23, false), (18, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4846 then [(85, true), (9, true), (65, true), (10, true), (18, false), (11, true), (24, false), (22, false), (17, false)] else
  bif i == 4847 then [(30, true), (31, true), (29, true), (6, false), (280, true), (26, true), (24, false), (22, false), (15, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLLR (i : Nat) : Clause :=
  bif i.blt 4841 then databaseRRLLLLLLRL i else databaseRRLLLLLLRR i

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  bif i.blt 4835 then databaseRRLLLLLLL i else databaseRRLLLLLLR i

noncomputable def databaseRRLLLLLRLL (i : Nat) : Clause :=
  bif i == 4848 then [(31, true), (29, true), (7, false), (8, false), (6, false), (280, true), (18, false), (24, false), (25, false), (22, false), (19, false), (20, false), (14, false), (15, false), (17, false)] else
  bif i == 4849 then [(71, true), (280, true), (64, true), (23, false), (18, false), (24, false), (25, false), (22, false), (19, false), (20, false), (14, false), (15, false), (17, false)] else
  bif i == 4850 then [(28, true), (29, true), (27, true), (12, false), (280, true), (26, true), (23, false), (22, false), (14, false), (17, false)] else
  bif i == 4851 then [(9, true), (23, false), (18, false), (11, true), (24, false), (25, false), (22, false), (19, false), (20, false), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4852 then [(181, false), (219, false), (33, true), (189, false), (30, false), (280, true)] else
  bif i == 4853 then [(199, true), (27, false), (33, true), (35, true), (30, false), (22, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLRLR (i : Nat) : Clause :=
  bif i == 4854 then [(219, false), (33, true), (35, true), (30, false), (176, false), (280, true), (26, true), (18, false), (24, false), (22, false), (17, false)] else
  bif i == 4855 then [(1, false), (35, true), (30, false), (176, false), (280, true), (9, false), (65, true), (74, false), (5, false), (18, false), (11, true), (94, true), (132, true), (14, false), (17, false)] else
  bif i == 4856 then [(1, true), (71, false), (56, true), (60, false), (9, false), (74, false), (18, false), (11, true), (22, false), (94, true), (15, false), (17, false)] else
  bif i == 4857 then [(30, false), (176, false), (280, true), (1, false), (9, false), (5, false), (18, false), (11, true), (94, true), (132, true), (14, false), (15, false), (17, false)] else
  bif i == 4858 then [(31, true), (280, true), (1, false), (9, false), (5, false), (18, false), (11, true), (94, true), (132, true), (14, false), (15, false), (17, false)] else
  bif i == 4859 then [(280, true), (1, false), (9, false), (5, false), (18, false), (11, true), (94, true), (132, true), (14, false), (15, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLRL (i : Nat) : Clause :=
  bif i.blt 4854 then databaseRRLLLLLRLL i else databaseRRLLLLLRLR i

noncomputable def databaseRRLLLLLRRL (i : Nat) : Clause :=
  bif i == 4860 then [(71, false), (18, false), (11, true), (132, true), (140, false), (14, false), (15, false), (17, false)] else
  bif i == 4861 then [(13, true), (17, false), (141, true)] else
  bif i == 4862 then [(71, true), (5, false), (9, false)] else
  bif i == 4863 then [(60, false), (71, false), (65, true), (74, false), (1, true), (94, true), (18, false), (22, false), (11, true), (15, false), (9, false), (17, false)] else
  bif i == 4864 then [(5, false), (94, true), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4865 then [(74, false), (1, true), (71, false), (60, false), (94, true), (18, false), (22, false), (11, true), (15, false), (9, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLRRR (i : Nat) : Clause :=
  bif i == 4866 then [(65, false), (30, true), (71, false), (140, false), (18, false), (132, true), (11, true), (15, false), (13, false), (17, false)] else
  bif i == 4867 then [(84, true), (65, true), (10, false), (1, true), (71, false), (18, false), (123, true), (11, true), (15, false), (13, false), (17, false)] else
  bif i == 4868 then [(79, true), (8, true), (2, false), (85, true), (18, false), (22, false), (11, true), (15, false), (78, false), (17, false)] else
  bif i == 4869 then [(28, true), (40, true), (280, true), (176, false), (3, false), (0, false), (30, true), (18, false), (23, false), (26, true), (24, false), (25, false), (15, false), (9, false)] else
  bif i == 4870 then [(1, true), (71, false), (140, false), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4871 then [(8, true), (7, true), (85, true), (18, false), (11, true), (15, false), (78, false)] else
  bif i == 4872 then [(1, false), (140, false), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  []

noncomputable def databaseRRLLLLLRR (i : Nat) : Clause :=
  bif i.blt 4866 then databaseRRLLLLLRRL i else databaseRRLLLLLRRR i

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i.blt 4860 then databaseRRLLLLLRL i else databaseRRLLLLLRR i

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 4848 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRLLL (i : Nat) : Clause :=
  bif i == 4873 then [(140, false), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4874 then [(8, false), (66, true), (6, false), (7, false), (55, false), (4, true), (18, false), (23, false), (9, false), (13, false)] else
  bif i == 4875 then [(6, false), (7, false), (1, true), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4876 then [(12, true), (72, false), (7, false), (55, false), (64, false), (104, true), (15, false), (13, false), (17, false)] else
  bif i == 4877 then [(8, true), (6, true), (7, false), (28, true), (1, true), (29, true), (64, false), (140, true), (132, true), (15, false), (13, false), (17, false), (133, true)] else
  bif i == 4878 then [(12, false), (80, true), (3, true), (71, false), (176, false), (7, false), (28, true), (1, true), (29, true), (140, true), (26, true), (24, false), (25, false), (22, false), (19, false), (20, false), (15, false), (17, false)] else
  []

noncomputable def databaseRRLLLLRLLR (i : Nat) : Clause :=
  bif i == 4879 then [(7, false), (1, true), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4880 then [(3, true), (66, true), (7, true), (55, false), (4, true), (18, false), (132, true), (11, true), (15, false), (9, false)] else
  bif i == 4881 then [(6, true), (7, true), (55, false), (86, true), (104, true), (18, false), (23, false), (132, true), (11, true), (15, false), (9, false), (13, false)] else
  bif i == 4882 then [(1, true), (18, false), (132, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4883 then [(10, true), (8, true), (7, true), (86, true), (18, false), (76, false), (15, false), (13, false), (17, false)] else
  bif i == 4884 then [(8, true), (5, true), (33, true), (1, false), (29, true), (64, false), (4, true), (14, false), (18, false), (132, true), (11, true), (15, false), (13, false), (17, false)] else
  []

noncomputable def databaseRRLLLLRLL (i : Nat) : Clause :=
  bif i.blt 4879 then databaseRRLLLLRLLL i else databaseRRLLLLRLLR i

noncomputable def databaseRRLLLLRLRL (i : Nat) : Clause :=
  bif i == 4885 then [(18, false), (132, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4886 then [(72, false), (5, true), (33, true), (1, false), (85, true), (29, true), (4, true), (14, false), (140, false), (170, false), (23, false), (24, false), (25, false), (22, false), (20, false), (11, true), (15, false), (13, false), (17, false)] else
  bif i == 4887 then [(1, false), (14, false), (140, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4888 then [(8, true), (7, true), (55, false), (94, true), (104, true), (132, true), (11, true), (9, false), (78, false)] else
  bif i == 4889 then [(72, false), (55, false), (85, true), (94, true), (104, true), (132, true), (76, false), (9, false), (78, false)] else
  bif i == 4890 then [(7, true), (55, false), (94, true), (104, true), (127, true), (132, true), (11, true), (9, false), (13, false), (17, false)] else
  []

noncomputable def databaseRRLLLLRLRR (i : Nat) : Clause :=
  bif i == 4891 then [(8, false), (6, false), (7, false), (1, true), (4, true), (94, true), (11, true), (15, false), (9, false)] else
  bif i == 4892 then [(65, false), (6, false), (31, true), (7, false), (55, false), (29, true), (4, true), (140, false), (26, true), (25, false), (22, false), (20, false), (11, true), (15, false), (9, false), (17, false)] else
  bif i == 4893 then [(6, false), (104, true), (140, false), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4894 then [(65, true), (80, true), (7, false), (1, true), (104, true), (132, true), (15, false), (9, false), (13, false), (17, false)] else
  bif i == 4895 then [(132, true), (15, false), (9, false), (17, false), (141, true)] else
  bif i == 4896 then [(127, true), (61, true), (64, false), (27, true), (22, false), (10, false), (8, false), (12, false), (280, true), (104, true), (1, true), (18, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4897 then [(5, true), (61, true), (8, false), (21, true), (14, false), (128, true), (18, false), (9, false), (13, false), (133, true)] else
  []

noncomputable def databaseRRLLLLRLR (i : Nat) : Clause :=
  bif i.blt 4891 then databaseRRLLLLRLRL i else databaseRRLLLLRLRR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i.blt 4885 then databaseRRLLLLRLL i else databaseRRLLLLRLR i

noncomputable def databaseRRLLLLRRLL (i : Nat) : Clause :=
  bif i == 4898 then [(22, false), (10, false), (8, false), (12, false), (280, true), (104, true), (7, false), (1, true), (66, true), (18, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4899 then [(65, false), (104, true), (7, false), (1, true), (18, false), (140, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4900 then [(123, true), (8, false), (12, false), (6, true), (10, false), (104, true), (7, false), (1, true), (18, false), (140, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4901 then [(8, false), (12, false), (6, true), (10, false), (104, true), (7, false), (1, true), (18, false), (140, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4902 then [(123, false), (21, true), (10, false), (61, true), (14, false), (128, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4903 then [(12, false), (6, true), (10, false), (104, true), (7, false), (1, true), (18, false), (140, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  []

noncomputable def databaseRRLLLLRRLR (i : Nat) : Clause :=
  bif i == 4904 then [(8, true), (123, true), (12, true), (6, true), (104, true), (7, false), (55, false), (18, false), (94, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4905 then [(21, true), (12, true), (6, true), (10, false), (65, true), (104, true), (7, false), (1, true), (18, false), (94, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4906 then [(21, false), (104, true), (110, true), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4907 then [(10, false), (21, true), (104, true), (7, false), (1, true), (18, false), (140, false), (15, false), (9, false), (13, false), (17, false), (133, true)] else
  bif i == 4908 then [(6, true), (80, false), (21, true), (14, false), (55, false), (128, true), (18, false), (94, true), (9, false), (13, false), (133, true)] else
  bif i == 4909 then [(92, true), (16, false)] else
  []

noncomputable def databaseRRLLLLRRL (i : Nat) : Clause :=
  bif i.blt 4904 then databaseRRLLLLRRLL i else databaseRRLLLLRRLR i

noncomputable def databaseRRLLLLRRRL (i : Nat) : Clause :=
  bif i == 4910 then [(38, false), (219, true), (260, true)] else
  bif i == 4911 then [(38, false), (260, true), (47, true)] else
  bif i == 4912 then [(259, true), (48, false)] else
  bif i == 4913 then [(259, true), (49, true)] else
  bif i == 4914 then [(116, false), (18, false)] else
  bif i == 4915 then [(116, false), (15, false)] else
  []

noncomputable def databaseRRLLLLRRRR (i : Nat) : Clause :=
  bif i == 4916 then [(83, true), (60, true)] else
  bif i == 4917 then [(91, true), (55, false)] else
  bif i == 4918 then [(132, true), (109, true)] else
  bif i == 4919 then [(86, false), (10, false)] else
  bif i == 4920 then [(140, true), (23, true)] else
  bif i == 4921 then [(67, false)] else
  bif i == 4922 then [(134, false), (110, false)] else
  []

noncomputable def databaseRRLLLLRRR (i : Nat) : Clause :=
  bif i.blt 4916 then databaseRRLLLLRRRL i else databaseRRLLLLRRRR i

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i.blt 4910 then databaseRRLLLLRRL i else databaseRRLLLLRRR i

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 4898 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 4873 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLLLL (i : Nat) : Clause :=
  bif i == 4923 then [(134, false), (105, false)] else
  bif i == 4924 then [(134, false), (143, true)] else
  bif i == 4925 then [(134, false), (18, true)] else
  bif i == 4926 then [(134, false), (14, true)] else
  bif i == 4927 then [(134, false)] else
  bif i == 4928 then [(127, true), (21, false)] else
  []

noncomputable def databaseRRLLLRLLLR (i : Nat) : Clause :=
  bif i == 4929 then [(120, true), (109, true)] else
  bif i == 4930 then [(109, true), (104, true)] else
  bif i == 4931 then [(109, true), (114, false)] else
  bif i == 4932 then [(78, true), (8, false)] else
  bif i == 4933 then [(71, true), (60, true)] else
  bif i == 4934 then [(8, true), (55, false), (12, false), (141, true), (10, true), (17, false), (104, true), (9, false), (13, false)] else
  []

noncomputable def databaseRRLLLRLLL (i : Nat) : Clause :=
  bif i.blt 4929 then databaseRRLLLRLLLL i else databaseRRLLLRLLLR i

noncomputable def databaseRRLLLRLLRL (i : Nat) : Clause :=
  bif i == 4935 then [(64, true), (7, false), (1, true), (12, false), (128, true), (21, true), (133, true), (17, false), (14, false), (9, false)] else
  bif i == 4936 then [(22, true), (8, false), (61, true), (128, true), (21, true), (18, false), (133, true), (14, false), (9, false), (13, false)] else
  bif i == 4937 then [(1, true), (12, false), (141, true), (10, true), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4938 then [(12, false), (141, true), (10, true), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4939 then [(55, false), (141, true), (10, true), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4940 then [(141, true), (10, true), (17, false), (104, true), (9, false), (13, false)] else
  []

noncomputable def databaseRRLLLRLLRR (i : Nat) : Clause :=
  bif i == 4941 then [(12, true), (93, true), (74, false), (11, true), (17, false), (9, false), (13, false)] else
  bif i == 4942 then [(71, true), (12, false), (65, true), (15, false), (9, false)] else
  bif i == 4943 then [(133, true), (7, false), (21, true), (1, true), (64, true), (12, false), (17, false), (14, false), (9, false)] else
  bif i == 4944 then [(10, true), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4945 then [(93, true), (79, false), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4946 then [(1, true), (74, false), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4947 then [(74, false), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  []

noncomputable def databaseRRLLLRLLR (i : Nat) : Clause :=
  bif i.blt 4941 then databaseRRLLLRLLRL i else databaseRRLLLRLLRR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i.blt 4935 then databaseRRLLLRLLL i else databaseRRLLLRLLR i

noncomputable def databaseRRLLLRLRLL (i : Nat) : Clause :=
  bif i == 4948 then [(18, false), (8, false), (7, false), (1, false), (21, true), (133, true), (5, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4949 then [(123, false), (7, false), (1, false), (21, true), (133, true), (13, false)] else
  bif i == 4950 then [(7, false), (1, false), (21, true), (133, true), (5, true), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4951 then [(23, false), (29, true), (22, false), (8, false), (280, true), (18, false), (110, true), (133, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4952 then [(22, false), (1, false), (21, true), (133, true), (5, true), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  bif i == 4953 then [(1, false), (21, true), (133, true), (5, true), (6, true), (12, false), (17, false), (104, true), (9, false), (13, false)] else
  []

noncomputable def databaseRRLLLRLRLR (i : Nat) : Clause :=
  bif i == 4954 then [(18, false), (6, true), (104, true), (12, false), (140, false), (17, false), (9, false), (123, false), (1, true), (133, true), (13, false)] else
  bif i == 4955 then [(21, true), (61, true), (104, true), (17, false), (9, false), (123, false), (133, true), (13, false)] else
  bif i == 4956 then [(18, true), (16, true), (104, true), (132, false), (17, false), (9, false), (123, false), (55, false), (133, true), (13, false)] else
  bif i == 4957 then [(104, true), (12, false), (132, false), (17, false), (9, false), (123, false), (1, true), (133, true), (13, false)] else
  bif i == 4958 then [(55, false), (93, true), (128, true), (15, false), (14, false), (17, false), (9, false), (123, false), (133, true), (13, false)] else
  bif i == 4959 then [(15, false), (14, false), (104, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  []

noncomputable def databaseRRLLLRLRL (i : Nat) : Clause :=
  bif i.blt 4954 then databaseRRLLLRLRLL i else databaseRRLLLRLRLR i

noncomputable def databaseRRLLLRLRRL (i : Nat) : Clause :=
  bif i == 4960 then [(21, true), (1, false), (14, false), (104, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4961 then [(55, true), (14, false), (104, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4962 then [(21, false), (104, false), (14, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4963 then [(15, true), (14, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4964 then [(55, false), (14, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4965 then [(84, true), (7, true), (10, false), (11, true), (14, false), (78, false)] else
  []

noncomputable def databaseRRLLLRLRRR (i : Nat) : Clause :=
  bif i == 4966 then [(21, true), (14, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4967 then [(14, false), (17, false), (9, false), (22, true), (133, true), (13, false)] else
  bif i == 4968 then [(21, false), (15, false), (17, false), (9, false), (123, false), (133, true), (13, false)] else
  bif i == 4969 then [(1, false), (23, false), (93, true), (21, true), (110, true), (76, false), (17, false), (9, false), (123, false), (133, true), (13, false)] else
  bif i == 4970 then [(18, false), (7, true), (8, false), (61, true), (23, false), (85, true), (25, false), (20, false), (11, true), (15, false), (9, false), (13, false)] else
  bif i == 4971 then [(7, true), (8, false), (61, true), (23, false), (85, true), (24, false), (25, false), (110, true), (20, false), (15, false), (17, false), (9, false), (13, false)] else
  bif i == 4972 then [(16, false), (80, true), (7, false), (8, false), (24, false), (19, false), (20, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRLLLRLRR (i : Nat) : Clause :=
  bif i.blt 4966 then databaseRRLLLRLRRL i else databaseRRLLLRLRRR i

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i.blt 4960 then databaseRRLLLRLRL i else databaseRRLLLRLRR i

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 4948 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRLLL (i : Nat) : Clause :=
  bif i == 4973 then [(8, false), (1, true), (65, true), (85, true), (113, false), (110, true), (24, false), (25, false), (19, false), (20, false), (127, false), (23, false), (15, false), (17, false), (9, false), (13, false)] else
  bif i == 4974 then [(72, false), (93, true), (21, true), (127, false), (14, true), (132, false), (76, false), (13, false)] else
  bif i == 4975 then [(22, true), (128, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  bif i == 4976 then [(127, false), (1, false), (141, true), (21, true), (22, false), (8, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  bif i == 4977 then [(1, false), (141, true), (21, true), (22, false), (8, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  bif i == 4978 then [(104, true), (10, false), (24, false), (1, true), (18, false), (140, false), (21, true), (8, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  []

noncomputable def databaseRRLLLRRLLR (i : Nat) : Clause :=
  bif i == 4979 then [(16, false), (24, false), (18, false), (141, true), (21, true), (22, false), (17, false), (13, false)] else
  bif i == 4980 then [(24, false), (141, true), (21, true), (22, false), (8, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  bif i == 4981 then [(141, true), (21, true), (22, false), (8, true), (15, false), (17, false), (9, false), (133, true), (13, false)] else
  bif i == 4982 then [(80, false), (23, false), (18, false), (93, true), (13, false)] else
  bif i == 4983 then [(9, true), (104, true), (123, true), (127, false), (22, false), (18, false), (93, true), (17, false), (13, false)] else
  bif i == 4984 then [(104, true), (123, true), (127, false), (22, false), (18, false), (93, true), (21, true), (17, false), (13, false)] else
  []

noncomputable def databaseRRLLLRRLL (i : Nat) : Clause :=
  bif i.blt 4979 then databaseRRLLLRRLLL i else databaseRRLLLRRLLR i

noncomputable def databaseRRLLLRRLRL (i : Nat) : Clause :=
  bif i == 4985 then [(1, false), (16, false), (17, false), (76, false), (6, true), (10, false), (9, false), (23, false), (18, false), (93, true), (13, false)] else
  bif i == 4986 then [(16, false), (127, false), (17, false), (76, false), (6, true), (10, false), (9, false), (123, true), (113, true), (93, true), (13, false)] else
  bif i == 4987 then [(127, false), (17, false), (76, false), (6, true), (10, false), (9, false), (123, true), (113, true), (93, true), (13, false)] else
  bif i == 4988 then [(104, true), (21, true), (17, false), (6, true), (10, false), (9, false), (123, true), (18, false), (93, true), (13, false)] else
  bif i == 4989 then [(5, true), (16, false), (6, true), (10, false), (23, false), (18, false), (93, true), (13, false)] else
  bif i == 4990 then [(17, false), (76, false), (6, true), (10, false), (9, false), (123, true), (113, true), (93, true), (13, false)] else
  []

noncomputable def databaseRRLLLRRLRR (i : Nat) : Clause :=
  bif i == 4991 then [(11, true), (16, false), (12, true), (76, false), (6, true), (10, false), (23, false), (18, false), (93, true), (13, false)] else
  bif i == 4992 then [(104, true), (6, true), (10, false), (9, false), (123, true), (113, true), (93, true), (13, false)] else
  bif i == 4993 then [(76, true), (10, false), (9, false), (13, false)] else
  bif i == 4994 then [(79, false), (23, false), (18, false), (6, true), (10, false), (93, true), (13, false)] else
  bif i == 4995 then [(76, false), (17, false), (123, true), (113, true), (6, true), (10, false), (93, true), (13, false)] else
  bif i == 4996 then [(17, false), (123, true), (113, true), (11, false), (6, true), (10, false), (93, true), (13, false)] else
  bif i == 4997 then [(123, true), (113, true), (11, false), (6, true), (10, false), (93, true), (13, false)] else
  []

noncomputable def databaseRRLLLRRLR (i : Nat) : Clause :=
  bif i.blt 4991 then databaseRRLLLRRLRL i else databaseRRLLLRRLRR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i.blt 4985 then databaseRRLLLRRLL i else databaseRRLLLRRLR i

noncomputable def databaseRRLLLRRRLL (i : Nat) : Clause :=
  bif i == 4998 then [(17, true), (9, false), (79, true), (113, true), (6, true), (93, true), (13, false)] else
  bif i == 4999 then [(11, false), (9, false), (79, true), (113, true), (6, true), (10, false), (93, true), (13, false)] else
  bif i == 5000 then [(3, true), (5, true), (7, false), (10, false), (65, true), (13, false)] else
  bif i == 5001 then [(19, true), (8, false), (7, false), (21, true), (12, false), (17, false), (123, false), (10, false), (15, false), (18, false), (65, true), (13, false)] else
  bif i == 5002 then [(4, false), (23, true), (19, false), (7, false), (64, false), (12, false), (17, false), (123, false), (9, false), (10, false), (104, true), (18, false), (65, true), (13, false)] else
  bif i == 5003 then [(55, true), (23, true), (6, true), (7, false), (12, false), (18, false), (8, false), (15, false), (79, true), (74, true), (93, true), (13, false)] else
  []

noncomputable def databaseRRLLLRRRLR (i : Nat) : Clause :=
  bif i == 5004 then [(4, true), (61, true), (23, true), (21, true), (6, true), (7, false), (12, false), (15, false), (79, true), (74, true), (93, true), (13, false)] else
  bif i == 5005 then [(113, true), (23, true), (6, true), (7, false), (12, false), (18, false), (14, false), (8, false), (15, false), (79, true), (74, true), (93, true), (13, false)] else
  bif i == 5006 then [(23, true), (6, true), (7, false), (12, false), (18, false), (14, false), (8, false), (15, false), (79, true), (74, true), (93, true), (13, false)] else
  bif i == 5007 then [(4, false), (133, true), (56, true), (5, false), (21, true), (7, false), (14, false), (15, false), (74, true), (13, false)] else
  bif i == 5008 then [(133, true), (3, true), (21, true), (7, false), (14, false), (15, false), (65, true), (74, true), (13, false)] else
  bif i == 5009 then [(11, true), (18, false), (14, false), (15, false), (84, true), (74, true), (93, true), (13, false)] else
  bif i == 5010 then [(60, true), (21, true), (22, true), (8, false), (18, false), (15, false), (10, false), (13, false)] else
  []

noncomputable def databaseRRLLLRRRL (i : Nat) : Clause :=
  bif i.blt 5004 then databaseRRLLLRRRLL i else databaseRRLLLRRRLR i

noncomputable def databaseRRLLLRRRRL (i : Nat) : Clause :=
  bif i == 5011 then [(20, true), (4, false), (21, true), (16, false), (127, false), (14, false), (9, false), (13, false)] else
  bif i == 5012 then [(4, false), (21, true), (16, false), (65, true), (6, false), (8, false), (18, false), (14, false), (15, false), (74, true), (13, false)] else
  bif i == 5013 then [(21, true), (16, false), (65, true), (6, false), (8, false), (18, false), (14, false), (15, false), (74, true), (13, false)] else
  bif i == 5014 then [(1, true), (65, true), (6, false), (8, false), (18, false), (14, false), (15, false), (74, true), (13, false)] else
  bif i == 5015 then [(8, true), (7, true), (16, false), (18, false), (93, true), (21, false), (15, false), (78, false)] else
  bif i == 5016 then [(93, true), (72, false), (16, false), (13, false)] else
  []

noncomputable def databaseRRLLLRRRRR (i : Nat) : Clause :=
  bif i == 5017 then [(20, true), (133, true), (23, true), (16, false), (13, false)] else
  bif i == 5018 then [(113, true), (17, true), (72, false), (8, false), (23, true), (18, false), (16, false), (21, false), (10, false), (15, false), (13, false)] else
  bif i == 5019 then [(72, false), (8, false), (23, true), (18, false), (16, false), (21, false), (10, false), (15, false), (13, false)] else
  bif i == 5020 then [(18, false), (21, false), (113, false), (6, false), (83, false), (8, false), (10, false), (15, false), (79, true), (16, false), (20, false), (129, true), (23, true)] else
  bif i == 5021 then [(132, true), (16, false), (13, false), (23, true)] else
  bif i == 5022 then [(141, true), (104, false), (79, true), (132, false), (13, false), (133, true), (123, false)] else
  bif i == 5023 then [(113, true), (18, false), (104, false), (79, true), (13, false), (133, true), (123, false)] else
  []

noncomputable def databaseRRLLLRRRR (i : Nat) : Clause :=
  bif i.blt 5017 then databaseRRLLLRRRRL i else databaseRRLLLRRRRR i

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i.blt 5011 then databaseRRLLLRRRL i else databaseRRLLLRRRR i

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 4998 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 4973 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 4923 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLLLL (i : Nat) : Clause :=
  bif i == 5024 then [(109, true), (20, false), (133, true), (23, true)] else
  bif i == 5025 then [(15, false), (21, false), (19, false), (113, false), (18, false), (93, true), (79, true), (20, false), (13, false), (16, false), (129, true), (23, true)] else
  bif i == 5026 then [(19, false), (113, false), (18, false), (93, true), (79, true), (13, false), (16, false), (133, true), (23, true)] else
  bif i == 5027 then [(18, false), (104, false), (79, true), (13, false), (16, false), (133, true), (23, true)] else
  bif i == 5028 then [(10, false), (15, false), (79, false), (93, true), (24, false), (25, false), (21, false), (20, false), (16, false)] else
  bif i == 5029 then [(84, true), (10, true), (15, false), (79, false), (24, false), (20, false), (13, false), (16, false)] else
  []

noncomputable def databaseRRLLRLLLLR (i : Nat) : Clause :=
  bif i == 5030 then [(12, true), (11, true), (5, false), (10, true), (85, true)] else
  bif i == 5031 then [(11, true), (5, false), (10, true), (15, false), (85, true), (18, true), (19, true), (114, true), (13, false), (16, false), (133, true), (123, false)] else
  bif i == 5032 then [(15, false), (79, false), (93, true), (18, true), (19, true), (114, true), (20, false), (13, false), (16, false), (133, true), (123, false)] else
  bif i == 5033 then [(8, false), (64, true), (21, false), (10, true), (15, true), (24, false), (72, true), (85, true), (20, false), (16, false)] else
  bif i == 5034 then [(13, true), (4, false), (109, false), (9, false), (15, true), (142, true)] else
  bif i == 5035 then [(64, true), (25, false), (21, false), (10, true), (15, true), (24, false), (72, true), (85, true), (20, false), (16, false)] else
  []

noncomputable def databaseRRLLRLLLL (i : Nat) : Clause :=
  bif i.blt 5030 then databaseRRLLRLLLLL i else databaseRRLLRLLLLR i

noncomputable def databaseRRLLRLLLRL (i : Nat) : Clause :=
  bif i == 5036 then [(84, true), (21, false), (10, true), (24, false), (65, true), (79, false), (20, false), (16, false)] else
  bif i == 5037 then [(21, false), (10, true), (15, true), (24, false), (93, true), (79, false), (20, false), (16, false)] else
  bif i == 5038 then [(15, true), (18, true), (9, false), (8, true), (64, true), (72, true), (142, true)] else
  bif i == 5039 then [(114, true), (13, true), (133, true), (18, true), (12, false), (4, false), (2, false), (9, false), (7, false), (6, false), (21, true)] else
  bif i == 5040 then [(114, false), (13, true), (11, false), (9, false), (6, false), (8, true), (64, true), (142, true), (79, false)] else
  bif i == 5041 then [(18, true), (114, true), (133, true), (13, true), (11, false), (9, false), (6, false), (64, true), (24, false), (79, false)] else
  []

noncomputable def databaseRRLLRLLLRR (i : Nat) : Clause :=
  bif i == 5042 then [(4, false), (14, false), (21, true), (16, false), (18, false), (133, true), (9, false), (24, false)] else
  bif i == 5043 then [(132, true), (120, false), (16, false), (18, false), (24, false)] else
  bif i == 5044 then [(16, false), (13, true), (11, false), (9, false), (6, false), (8, true), (64, true), (24, false), (142, true), (79, false)] else
  bif i == 5045 then [(13, true), (11, false), (9, false), (6, false), (8, true), (64, true), (24, false), (92, false), (79, false)] else
  bif i == 5046 then [(33, true), (260, true), (191, false), (35, true), (201, true), (32, true), (4, false), (3, false), (25, false), (24, false), (14, false)] else
  bif i == 5047 then [(22, false), (20, false), (24, false), (7, true), (11, false), (123, false), (84, false), (79, false), (21, false), (12, true), (15, false), (14, false), (113, false), (18, false), (13, false), (6, false), (64, true)] else
  bif i == 5048 then [(33, false), (32, true), (22, true), (29, true), (23, false), (128, true), (280, true), (21, false), (15, false), (24, false), (11, false), (18, false), (13, false), (0, false)] else
  []

noncomputable def databaseRRLLRLLLR (i : Nat) : Clause :=
  bif i.blt 5042 then databaseRRLLRLLLRL i else databaseRRLLRLLLRR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i.blt 5036 then databaseRRLLRLLLL i else databaseRRLLRLLLR i

noncomputable def databaseRRLLRLLRLL (i : Nat) : Clause :=
  bif i == 5049 then [(171, false), (33, true), (32, true), (189, false), (29, true), (25, false), (280, true), (170, false), (21, false), (24, false), (18, false), (13, false), (1, false), (0, false)] else
  bif i == 5050 then [(32, true), (189, false), (22, true), (29, true), (25, false), (23, false), (128, true), (280, true), (21, false), (15, false), (2, false), (14, false), (24, false), (11, false), (18, false), (13, false), (1, false), (0, false)] else
  bif i == 5051 then [(171, true), (186, false), (39, true), (32, false), (280, true), (2, false), (29, true), (19, false), (141, true), (128, true), (22, true), (27, true), (21, false), (13, false), (15, false), (14, false), (24, false), (11, false), (5, false)] else
  bif i == 5052 then [(33, true), (32, false), (280, true), (2, false), (3, false), (29, true), (19, false), (141, true), (128, true), (22, true), (21, false), (13, false), (15, false), (14, false), (24, false), (11, false), (18, false), (5, false)] else
  bif i == 5053 then [(32, false), (280, true), (2, false), (3, false), (29, true), (19, false), (141, true), (128, true), (22, true), (21, false), (13, false), (15, false), (14, false), (24, false), (11, false), (18, false), (5, false)] else
  bif i == 5054 then [(280, true), (1, false), (2, false), (3, false), (29, true), (19, false), (141, true), (128, true), (22, true), (21, false), (13, false), (15, false), (14, false), (24, false), (11, false), (18, false), (64, true)] else
  []

noncomputable def databaseRRLLRLLRLR (i : Nat) : Clause :=
  bif i == 5055 then [(8, false), (23, false), (13, false), (14, false), (11, false), (18, false), (64, true)] else
  bif i == 5056 then [(9, true), (79, true), (13, false), (14, false)] else
  bif i == 5057 then [(20, false), (23, false), (18, false), (110, true), (11, false), (12, false), (14, false)] else
  bif i == 5058 then [(20, true), (123, false), (24, true), (1, false), (13, false), (7, false)] else
  bif i == 5059 then [(22, true), (24, true), (18, false), (1, false), (110, true), (11, false), (12, false), (13, false), (142, true), (7, false), (14, false)] else
  bif i == 5060 then [(18, false), (64, true), (110, true), (104, false), (11, false), (12, false), (13, false), (142, true), (7, false), (6, false), (14, false)] else
  []

noncomputable def databaseRRLLRLLRL (i : Nat) : Clause :=
  bif i.blt 5055 then databaseRRLLRLLRLL i else databaseRRLLRLLRLR i

noncomputable def databaseRRLLRLLRRL (i : Nat) : Clause :=
  bif i == 5061 then [(64, true), (110, true), (104, false), (11, false), (12, false), (13, false), (142, true), (7, false), (6, false), (14, false)] else
  bif i == 5062 then [(76, true), (132, false), (13, false), (84, false), (7, false), (6, false), (14, false)] else
  bif i == 5063 then [(17, false), (21, true), (16, false), (76, false), (64, false), (13, false), (7, false), (6, false), (12, false), (11, false), (18, false), (14, false)] else
  bif i == 5064 then [(16, false), (76, false), (1, false), (64, false), (13, false), (7, false), (6, false), (12, false), (11, false), (18, false), (14, false)] else
  bif i == 5065 then [(76, false), (1, false), (13, false), (7, false), (6, false), (110, true), (12, false), (11, false), (18, false), (14, false)] else
  bif i == 5066 then [(65, true), (2, true), (5, true), (9, false), (60, false), (6, false), (12, false)] else
  []

noncomputable def databaseRRLLRLLRRR (i : Nat) : Clause :=
  bif i == 5067 then [(9, false), (133, true), (93, true), (17, false), (1, false), (13, false), (7, false), (6, false), (12, false), (11, false), (18, false), (14, false)] else
  bif i == 5068 then [(16, true), (1, false), (13, false), (7, false), (6, false), (110, true), (12, false), (11, false), (18, false), (14, false)] else
  bif i == 5069 then [(1, false), (110, true), (18, false), (79, false), (14, false), (65, true), (5, true), (13, false), (7, false), (6, false), (12, false), (11, false)] else
  bif i == 5070 then [(1, true), (85, true), (10, true), (14, false), (65, true), (5, true), (9, true), (17, false), (13, false), (7, false), (6, false), (12, false)] else
  bif i == 5071 then [(14, false), (65, true), (5, true), (9, true), (17, false), (13, false), (7, false), (6, false), (12, false), (11, false)] else
  bif i == 5072 then [(1, false), (19, true), (84, true), (17, false), (16, false), (133, true), (65, true), (5, true), (9, true), (13, false), (7, false), (6, false), (12, false), (11, false)] else
  bif i == 5073 then [(19, true), (84, true), (11, false), (17, false), (16, false), (133, true), (65, true), (5, true), (9, true), (13, false), (7, false), (6, false), (12, false)] else
  []

noncomputable def databaseRRLLRLLRR (i : Nat) : Clause :=
  bif i.blt 5067 then databaseRRLLRLLRRL i else databaseRRLLRLLRRR i

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i.blt 5061 then databaseRRLLRLLRL i else databaseRRLLRLLRR i

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 5049 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRLLL (i : Nat) : Clause :=
  bif i == 5074 then [(110, true), (18, true), (14, true), (65, true), (5, true), (9, true), (13, false), (7, false), (6, false), (12, false), (11, false)] else
  bif i == 5075 then [(18, true), (14, true), (65, true), (5, true), (9, true), (13, false), (7, false), (6, false), (12, false), (11, false)] else
  bif i == 5076 then [(105, false), (79, false), (16, false), (109, false), (64, false), (142, true), (12, false)] else
  bif i == 5077 then [(15, true), (79, false), (5, true), (14, true), (16, false), (12, false)] else
  bif i == 5078 then [(105, false), (15, false), (79, false), (5, true), (16, false), (12, false)] else
  bif i == 5079 then [(71, true), (141, true), (79, false), (5, true), (14, true), (16, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRLLR (i : Nat) : Clause :=
  bif i == 5080 then [(8, false), (65, true), (141, true), (13, false), (5, true), (14, true), (16, false), (12, false)] else
  bif i == 5081 then [(55, true), (17, false), (7, false), (141, true), (13, false), (16, false), (12, false)] else
  bif i == 5082 then [(113, true), (18, false), (7, false), (6, false), (65, true), (71, false), (128, true), (141, true), (13, false), (15, false), (5, true), (104, false), (16, false), (12, false)] else
  bif i == 5083 then [(18, false), (7, false), (6, false), (65, true), (71, false), (128, true), (141, true), (13, false), (15, false), (5, true), (104, false), (16, false), (12, false)] else
  bif i == 5084 then [(141, true), (79, false), (5, true), (14, true), (16, false), (12, false)] else
  bif i == 5085 then [(2, true), (5, true), (65, true), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRLL (i : Nat) : Clause :=
  bif i.blt 5080 then databaseRRLLRLRLLL i else databaseRRLLRLRLLR i

noncomputable def databaseRRLLRLRLRL (i : Nat) : Clause :=
  bif i == 5086 then [(109, true), (19, false), (133, true), (22, true), (17, false)] else
  bif i == 5087 then [(23, true), (133, true), (22, true), (129, true), (8, false), (16, false), (12, false)] else
  bif i == 5088 then [(13, true), (22, true), (17, false), (8, false), (16, false), (12, false)] else
  bif i == 5089 then [(133, true), (22, true), (17, false), (8, false), (16, false), (12, false)] else
  bif i == 5090 then [(11, true), (7, false), (15, false), (25, false), (21, false), (20, false), (80, true), (3, true), (18, false), (93, true), (13, false)] else
  bif i == 5091 then [(20, false), (23, false), (22, true), (17, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRLRR (i : Nat) : Clause :=
  bif i == 5092 then [(24, true), (20, true), (23, false), (109, true), (123, false), (129, true), (17, false)] else
  bif i == 5093 then [(83, true), (55, false), (7, false), (14, false), (19, false), (24, false), (23, false), (66, true), (18, false), (13, false), (8, false)] else
  bif i == 5094 then [(1, true), (7, false), (14, false), (19, false), (24, false), (23, false), (18, false), (93, true), (13, false), (8, false), (16, false), (12, false)] else
  bif i == 5095 then [(4, false), (65, true), (7, false), (14, false), (19, false), (24, false), (3, true), (93, true), (13, false), (8, false), (16, false), (12, false)] else
  bif i == 5096 then [(5, false), (1, false), (10, true), (14, false), (80, true), (13, false), (17, false), (8, false)] else
  bif i == 5097 then [(65, true), (5, true), (7, false), (14, false), (19, false), (24, false), (3, true), (93, true), (13, false), (8, false), (16, false), (12, false)] else
  bif i == 5098 then [(7, false), (19, false), (23, false), (22, true), (17, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRLR (i : Nat) : Clause :=
  bif i.blt 5092 then databaseRRLLRLRLRL i else databaseRRLLRLRLRR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i.blt 5086 then databaseRRLLRLRLL i else databaseRRLLRLRLR i

noncomputable def databaseRRLLRLRRLL (i : Nat) : Clause :=
  bif i == 5099 then [(7, true), (72, true), (13, false), (17, false), (16, false)] else
  bif i == 5100 then [(23, false), (22, true), (17, false), (8, false), (16, false), (12, false)] else
  bif i == 5101 then [(71, false), (79, false), (1, true), (10, true), (14, false), (9, true), (93, true), (8, false)] else
  bif i == 5102 then [(22, true), (17, false), (8, false), (16, false), (12, false)] else
  bif i == 5103 then [(9, true), (21, false), (14, false), (84, true), (6, false), (93, true), (10, true), (17, false), (8, false), (16, false)] else
  bif i == 5104 then [(21, false), (14, false), (6, false), (93, true), (7, false), (10, true), (17, false), (8, false), (16, false), (12, false)] else
  []

noncomputable def databaseRRLLRLRRLR (i : Nat) : Clause :=
  bif i == 5105 then [(1, true), (9, false), (6, false), (7, false), (93, true), (17, false), (8, false), (16, false)] else
  bif i == 5106 then [(83, true), (22, false), (125, false), (5, true), (21, true), (14, false), (93, true), (13, false), (19, false), (17, false), (8, false), (16, false)] else
  bif i == 5107 then [(12, false), (65, true), (22, false), (5, true), (7, false), (17, false), (8, false), (16, false)] else
  bif i == 5108 then [(22, false), (9, false), (21, true), (14, false), (6, false), (93, true), (13, false), (19, false), (17, false), (8, false), (16, false)] else
  bif i == 5109 then [(9, false), (21, true), (14, false), (6, false), (93, true), (13, false), (19, false), (17, false), (8, false), (16, false)] else
  bif i == 5110 then [(19, false), (12, true), (123, false), (9, true), (6, false), (7, false), (93, true), (13, false), (16, false)] else
  []

noncomputable def databaseRRLLRLRRL (i : Nat) : Clause :=
  bif i.blt 5105 then databaseRRLLRLRRLL i else databaseRRLLRLRRLR i

noncomputable def databaseRRLLRLRRRL (i : Nat) : Clause :=
  bif i == 5111 then [(21, true), (14, true), (19, true), (76, false), (22, true), (9, true), (6, false), (93, true), (13, false), (8, false), (142, true)] else
  bif i == 5112 then [(80, true), (15, false), (18, false), (21, false), (19, true), (65, true), (12, true), (22, true), (9, true), (6, false), (7, false), (13, false), (8, false), (16, false)] else
  bif i == 5113 then [(113, true), (14, true), (12, true), (22, true), (9, true), (6, false), (7, false), (93, true), (13, false), (129, true), (8, false), (16, false)] else
  bif i == 5114 then [(80, false), (79, false), (23, false), (113, false), (21, false), (110, true), (19, true), (123, false), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5115 then [(113, false), (21, false), (14, true), (19, true), (7, false), (22, true), (9, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5116 then [(113, true), (14, true), (129, true), (7, false), (22, true), (9, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  []

noncomputable def databaseRRLLRLRRRR (i : Nat) : Clause :=
  bif i == 5117 then [(14, true), (19, true), (7, false), (22, true), (9, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5118 then [(21, true), (19, true), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5119 then [(12, true), (60, false), (84, true), (24, false), (14, false), (18, false), (21, false), (6, false), (93, true), (8, false), (16, false)] else
  bif i == 5120 then [(12, false), (14, false), (113, true), (22, true), (13, false), (8, false), (16, false)] else
  bif i == 5121 then [(84, true), (65, true), (12, true), (14, false), (113, true), (21, false), (6, false), (13, false), (8, false), (16, false)] else
  bif i == 5122 then [(14, false), (113, true), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5123 then [(113, true), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  []

noncomputable def databaseRRLLRLRRR (i : Nat) : Clause :=
  bif i.blt 5117 then databaseRRLLRLRRRL i else databaseRRLLRLRRRR i

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i.blt 5111 then databaseRRLLRLRRL i else databaseRRLLRLRRR i

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 5099 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 5074 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLLLL (i : Nat) : Clause :=
  bif i == 5124 then [(109, true), (17, false), (65, true), (14, true), (133, true), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5125 then [(17, false), (65, true), (14, true), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5126 then [(12, true), (84, true), (80, true), (3, true), (15, false), (65, true), (19, false), (21, false), (6, false), (72, true), (13, false), (16, false)] else
  bif i == 5127 then [(23, false), (3, true), (5, false), (18, false), (15, false), (65, true), (19, false), (133, true), (21, false), (123, false), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5128 then [(23, true), (5, false), (18, false), (15, false), (104, false), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5129 then [(5, false), (18, false), (15, false), (65, true), (19, false), (104, false), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  []

noncomputable def databaseRRLLRRLLLR (i : Nat) : Clause :=
  bif i == 5130 then [(18, false), (15, false), (65, true), (19, false), (104, false), (21, false), (22, true), (6, false), (93, true), (13, false), (8, false), (16, false)] else
  bif i == 5131 then [(5, true), (8, false), (110, false), (15, false), (21, false), (65, true), (6, false), (93, true), (13, false), (16, false)] else
  bif i == 5132 then [(132, true), (5, false), (8, false), (15, false), (21, false), (6, false), (93, true), (16, false)] else
  bif i == 5133 then [(64, true), (22, true), (14, false), (280, true), (5, false), (8, false), (23, false), (133, true), (15, false), (21, false), (19, false), (6, false), (85, true), (13, false), (16, false)] else
  bif i == 5134 then [(22, true), (14, false), (76, false), (280, true), (5, false), (8, false), (23, false), (133, true), (15, false), (21, false), (65, true), (19, false), (6, false), (93, true), (13, false), (16, false)] else
  bif i == 5135 then [(8, false), (23, false), (18, true), (15, false), (21, false), (65, true), (19, false), (6, false), (93, true), (13, false), (16, false)] else
  []

noncomputable def databaseRRLLRRLLL (i : Nat) : Clause :=
  bif i.blt 5130 then databaseRRLLRRLLLL i else databaseRRLLRRLLLR i

noncomputable def databaseRRLLRRLLRL (i : Nat) : Clause :=
  bif i == 5136 then [(19, false), (10, false), (64, true), (8, false), (15, false), (21, false), (65, true), (6, false), (93, true), (13, false), (16, false)] else
  bif i == 5137 then [(11, true), (12, true), (8, false), (15, false), (21, false), (65, true), (6, false), (93, true), (13, false), (16, false)] else
  bif i == 5138 then [(133, false), (104, false), (22, false), (123, false), (19, true), (10, false), (1, true), (26, true), (8, false), (15, false), (21, false), (65, true), (6, false), (72, true), (13, false), (16, false)] else
  bif i == 5139 then [(133, true), (23, true), (120, false), (10, false), (5, false), (15, false), (13, false), (16, false)] else
  bif i == 5140 then [(23, true), (19, true), (12, true), (8, false), (15, false), (21, false), (65, true), (6, false), (93, true), (13, false), (16, false)] else
  bif i == 5141 then [(133, false), (22, false), (72, true), (23, false), (10, false), (8, false), (15, false), (21, false), (65, true), (6, false), (13, false), (16, false)] else
  []

noncomputable def databaseRRLLRRLLRR (i : Nat) : Clause :=
  bif i == 5142 then [(22, false), (72, true), (5, false), (23, false), (19, true), (10, false), (8, false), (15, false), (21, false), (65, true), (6, false), (13, false), (16, false)] else
  bif i == 5143 then [(133, true), (123, false), (5, false), (19, true), (10, false), (15, false)] else
  bif i == 5144 then [(141, true), (23, false), (19, true), (10, false), (8, false), (15, false), (65, true), (6, false), (13, false)] else
  bif i == 5145 then [(25, true), (22, false), (23, false), (19, true), (133, true)] else
  bif i == 5146 then [(17, false), (127, true), (29, true), (30, true), (22, false), (280, true), (3, false), (6, false), (10, false), (15, false)] else
  bif i == 5147 then [(31, true), (16, false), (127, true), (29, true), (30, true), (280, true), (20, false), (15, false)] else
  bif i == 5148 then [(32, true), (65, true), (11, false), (16, false), (31, false), (114, true), (280, true), (29, true), (127, true), (24, false), (25, false), (22, false), (20, false), (10, false), (15, false)] else
  []

noncomputable def databaseRRLLRRLLR (i : Nat) : Clause :=
  bif i.blt 5142 then databaseRRLLRRLLRL i else databaseRRLLRRLLRR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i.blt 5136 then databaseRRLLRRLLL i else databaseRRLLRRLLR i

noncomputable def databaseRRLLRRLRLL (i : Nat) : Clause :=
  bif i == 5149 then [(16, false), (31, false), (114, true), (280, true), (29, true), (93, true), (8, false), (127, true), (24, false), (25, false), (22, false), (20, false), (10, false), (15, false)] else
  bif i == 5150 then [(17, true), (16, true), (114, true), (72, true), (93, true), (8, false), (23, false), (5, true), (22, false), (10, false)] else
  bif i == 5151 then [(114, true), (13, true), (2, false), (7, false), (16, true), (84, true), (93, true), (8, false), (23, false), (5, true), (22, false), (20, false), (10, false)] else
  bif i == 5152 then [(19, false), (31, false), (176, false), (182, true), (127, true), (25, false), (22, false), (15, false)] else
  bif i == 5153 then [(17, true), (16, true), (115, true), (132, false), (93, true), (8, false), (23, false), (5, true), (22, false), (64, false), (10, false)] else
  bif i == 5154 then [(65, true), (3, true), (16, true), (132, false), (93, true), (8, false), (23, false), (5, true), (22, false), (20, false), (10, false), (15, false)] else
  []

noncomputable def databaseRRLLRRLRLR (i : Nat) : Clause :=
  bif i == 5155 then [(16, true), (31, false), (29, true), (280, true), (93, true), (8, false), (127, true), (24, false), (25, false), (22, false), (20, false), (10, false), (15, false)] else
  bif i == 5156 then [(31, false), (29, true), (280, true), (93, true), (8, false), (127, true), (24, false), (25, false), (22, false), (20, false), (10, false), (15, false)] else
  bif i == 5157 then [(83, false), (1, true), (23, false), (16, true), (93, true), (8, false), (5, true), (20, false), (10, false), (132, false), (22, false), (15, false)] else
  bif i == 5158 then [(1, true), (23, false), (16, true), (93, true), (8, false), (5, true), (20, false), (10, false), (132, false), (22, false), (15, false)] else
  bif i == 5159 then [(12, true), (6, true), (109, false), (84, true), (8, false), (60, false), (10, false), (132, false), (15, false)] else
  bif i == 5160 then [(12, false), (7, false), (6, false), (17, false), (5, true), (93, true), (16, true), (8, false), (10, false), (132, false), (22, false), (15, false)] else
  []

noncomputable def databaseRRLLRRLRL (i : Nat) : Clause :=
  bif i.blt 5155 then databaseRRLLRRLRLL i else databaseRRLLRRLRLR i

noncomputable def databaseRRLLRRLRRL (i : Nat) : Clause :=
  bif i == 5161 then [(104, false), (23, true), (13, false), (114, true), (19, true), (29, true), (3, false), (92, false), (11, false), (6, false), (17, false), (16, true), (10, false), (22, false), (15, false)] else
  bif i == 5162 then [(14, false), (19, true), (142, true), (11, false), (6, false), (17, false), (8, false), (10, false), (22, false)] else
  bif i == 5163 then [(13, false), (114, true), (19, true), (29, true), (3, false), (92, false), (11, false), (6, false), (17, false), (16, true), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5164 then [(7, false), (6, false), (17, false), (5, true), (93, true), (16, true), (8, false), (10, false), (132, false), (22, false), (15, false)] else
  bif i == 5165 then [(13, true), (19, true), (142, true), (11, false), (83, false), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5166 then [(105, false), (16, true), (3, false), (65, true), (280, true), (142, true), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  []

noncomputable def databaseRRLLRRLRRR (i : Nat) : Clause :=
  bif i == 5167 then [(16, true), (3, false), (65, true), (280, true), (13, true), (142, true), (11, false), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5168 then [(20, false), (12, true), (14, false), (93, true), (17, false), (8, false), (10, false), (15, false)] else
  bif i == 5169 then [(127, true), (29, true), (5, false), (19, false), (280, true), (16, false), (22, false)] else
  bif i == 5170 then [(3, false), (32, true), (28, true), (24, false), (29, true), (19, false), (14, false), (280, true), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5171 then [(11, true), (14, false), (65, true), (280, true), (93, true), (133, true), (16, false), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5172 then [(14, false), (65, true), (280, true), (93, true), (133, true), (16, false), (6, false), (17, false), (8, false), (10, false), (22, false), (15, false)] else
  bif i == 5173 then [(5, true), (6, true), (12, true), (10, false), (109, false), (93, true), (132, false), (8, false), (15, false)] else
  []

noncomputable def databaseRRLLRRLRR (i : Nat) : Clause :=
  bif i.blt 5167 then databaseRRLLRRLRRL i else databaseRRLLRRLRRR i

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i.blt 5161 then databaseRRLLRRLRL i else databaseRRLLRRLRR i

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 5149 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRLLL (i : Nat) : Clause :=
  bif i == 5174 then [(5, false), (6, true), (10, true), (14, false), (17, false), (22, false), (16, false), (93, true), (8, false)] else
  bif i == 5175 then [(6, true), (10, true), (14, false), (17, false), (22, false), (16, false), (93, true), (8, false)] else
  bif i == 5176 then [(3, true), (2, true), (12, false), (5, true), (16, false), (66, true), (8, false)] else
  bif i == 5177 then [(133, true), (4, false), (121, false), (20, true), (9, false), (14, false)] else
  bif i == 5178 then [(7, false), (12, false), (5, true), (10, true), (14, false), (17, false), (22, false), (16, false), (93, true), (8, false)] else
  bif i == 5179 then [(12, false), (5, true), (10, true), (14, false), (17, false), (22, false), (16, false), (93, true), (8, false)] else
  []

noncomputable def databaseRRLLRRRLLR (i : Nat) : Clause :=
  bif i == 5180 then [(133, true), (20, true), (14, false), (9, false), (4, false), (17, false)] else
  bif i == 5181 then [(16, false), (12, false), (17, false), (7, false), (65, true), (5, true), (8, false)] else
  bif i == 5182 then [(14, false), (9, false), (4, false), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5183 then [(133, false), (7, true), (16, false), (17, false)] else
  bif i == 5184 then [(9, false), (4, false), (7, true), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5185 then [(4, false), (79, true), (6, false), (7, true), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  []

noncomputable def databaseRRLLRRRLL (i : Nat) : Clause :=
  bif i.blt 5180 then databaseRRLLRRRLLL i else databaseRRLLRRRLLR i

noncomputable def databaseRRLLRRRLRL (i : Nat) : Clause :=
  bif i == 5186 then [(65, true), (84, true), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5187 then [(13, true), (14, true), (21, true), (3, false), (11, false), (7, false), (114, true), (22, false), (16, false)] else
  bif i == 5188 then [(56, true), (280, true), (3, false), (11, false), (7, false), (6, false), (79, true), (12, false), (16, false), (17, false), (8, false)] else
  bif i == 5189 then [(4, false), (93, true), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5190 then [(93, true), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5191 then [(23, true), (109, true), (13, false), (133, true), (16, false)] else
  []

noncomputable def databaseRRLLRRRLRR (i : Nat) : Clause :=
  bif i == 5192 then [(7, false), (12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5193 then [(12, false), (16, false), (5, true), (17, false), (8, false)] else
  bif i == 5194 then [(79, true), (12, true), (141, true), (109, true), (16, false), (17, false), (8, false)] else
  bif i == 5195 then [(9, false), (14, false), (4, false), (141, true), (18, false), (16, false), (17, false)] else
  bif i == 5196 then [(14, false), (4, false), (5, true), (141, true), (109, true), (16, false), (17, false), (8, false)] else
  bif i == 5197 then [(80, false), (5, true), (94, true), (3, true), (8, false)] else
  bif i == 5198 then [(17, false), (21, false), (23, true), (113, true), (133, true), (15, false), (10, true), (85, true), (12, true), (13, false), (8, false)] else
  []

noncomputable def databaseRRLLRRRLR (i : Nat) : Clause :=
  bif i.blt 5192 then databaseRRLLRRRLRL i else databaseRRLLRRRLRR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i.blt 5186 then databaseRRLLRRRLL i else databaseRRLLRRRLR i

noncomputable def databaseRRLLRRRRLL (i : Nat) : Clause :=
  bif i == 5199 then [(7, false), (1, false), (3, false), (141, true), (15, false), (10, true), (85, true), (12, true), (13, false), (8, false)] else
  bif i == 5200 then [(18, false), (17, true), (11, false), (1, false), (3, false), (6, false), (141, true), (13, false), (8, false)] else
  bif i == 5201 then [(6, false), (141, true), (65, true), (15, false), (10, true), (85, true), (12, true), (5, true), (13, false), (8, false)] else
  bif i == 5202 then [(6, true), (15, false), (10, true), (85, true), (12, true), (13, false)] else
  bif i == 5203 then [(84, true), (15, false), (10, true), (12, true), (13, false)] else
  bif i == 5204 then [(65, false), (5, true), (8, false), (11, false), (9, false), (10, true), (15, false), (12, true), (13, false)] else
  []

noncomputable def databaseRRLLRRRRLR (i : Nat) : Clause :=
  bif i == 5205 then [(6, false), (65, true), (5, true), (8, false), (64, false), (141, true), (17, true), (11, false), (10, true), (15, false), (12, true), (13, false)] else
  bif i == 5206 then [(5, true), (8, false), (64, false), (141, true), (11, false), (9, false), (10, true), (15, false), (12, true), (13, false)] else
  bif i == 5207 then [(14, false), (3, true), (85, false), (65, true), (5, false), (8, false), (11, false), (9, false)] else
  bif i == 5208 then [(18, false), (30, true), (2, false), (4, false), (26, true), (132, true), (280, true), (16, false), (5, false), (8, false), (11, false), (15, false), (13, false)] else
  bif i == 5209 then [(3, true), (85, false), (6, true), (65, true), (5, false), (8, false), (11, false), (9, false), (15, false), (76, false), (13, false)] else
  bif i == 5210 then [(104, false), (132, true), (141, true), (17, true), (11, false), (3, false), (8, false), (15, false), (13, false)] else
  bif i == 5211 then [(132, true), (64, true), (141, true), (11, false), (9, false), (3, false), (8, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRLLRRRRL (i : Nat) : Clause :=
  bif i.blt 5205 then databaseRRLLRRRRLL i else databaseRRLLRRRRLR i

noncomputable def databaseRRLLRRRRRL (i : Nat) : Clause :=
  bif i == 5212 then [(64, true), (141, true), (11, false), (9, false), (3, false), (8, false), (15, false), (13, false)] else
  bif i == 5213 then [(140, true), (3, false), (8, false), (13, false)] else
  bif i == 5214 then [(5, false), (60, false), (25, false), (85, true), (20, false), (141, true), (14, false), (12, true), (17, true), (11, false), (15, false), (18, false), (3, false), (8, false), (13, false)] else
  bif i == 5215 then [(141, true), (14, false), (16, false), (12, true), (11, false), (9, false), (15, false), (18, false), (3, false), (8, false), (13, false)] else
  bif i == 5216 then [(84, true), (6, false), (65, true), (14, false), (16, false), (12, true), (71, false), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5217 then [(11, false), (9, false), (15, false), (113, true), (18, false), (3, false), (8, false), (13, false)] else
  []

noncomputable def databaseRRLLRRRRRR (i : Nat) : Clause :=
  bif i == 5218 then [(7, true), (74, false), (21, true), (6, false), (64, true), (72, true), (12, true), (85, true), (104, true), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5219 then [(21, true), (6, false), (64, true), (17, true), (93, true), (104, true), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5220 then [(6, false), (64, true), (17, true), (93, true), (104, true), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5221 then [(64, true), (17, true), (93, true), (104, true), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5222 then [(6, true), (11, false), (84, true), (72, true), (14, false), (15, false), (13, false)] else
  bif i == 5223 then [(17, true), (93, true), (104, true), (15, false), (113, true), (18, false), (8, false), (13, false)] else
  bif i == 5224 then [(12, true), (84, true), (17, false), (65, true), (14, false), (15, false), (18, false), (8, false), (13, false)] else
  []

noncomputable def databaseRRLLRRRRR (i : Nat) : Clause :=
  bif i.blt 5218 then databaseRRLLRRRRRL i else databaseRRLLRRRRRR i

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i.blt 5212 then databaseRRLLRRRRL i else databaseRRLLRRRRR i

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  bif i.blt 5199 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  bif i.blt 5174 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  bif i.blt 5124 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  bif i.blt 5024 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLLLL (i : Nat) : Clause :=
  bif i == 5225 then [(84, true), (17, false), (93, true), (104, true), (15, false), (18, false), (8, false), (13, false)] else
  bif i == 5226 then [(9, false), (17, false), (113, true), (18, false), (6, true), (12, false), (64, true), (93, true), (104, true), (15, false), (13, false)] else
  bif i == 5227 then [(113, true), (18, false), (8, false), (6, true), (12, false), (64, true), (93, true), (104, true), (15, false), (13, false)] else
  bif i == 5228 then [(121, false), (23, false), (20, true), (9, false), (133, true), (18, false), (6, true), (64, true), (85, true), (14, false), (13, false)] else
  bif i == 5229 then [(23, false), (10, false), (9, false), (133, true), (18, false), (6, true), (64, true), (93, true), (14, false), (15, false), (13, false)] else
  bif i == 5230 then [(10, false), (9, false), (133, true), (18, false), (6, true), (64, true), (93, true), (14, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLLLR (i : Nat) : Clause :=
  bif i == 5231 then [(123, false), (7, false), (21, true), (10, true), (9, false), (133, true), (93, true), (104, true), (13, false)] else
  bif i == 5232 then [(20, true), (23, false), (21, true), (9, false), (133, true), (18, false), (6, true), (64, true), (85, true), (14, false), (13, false)] else
  bif i == 5233 then [(30, true), (25, false), (280, true), (29, true), (4, false), (28, true), (23, false), (26, true), (22, false), (12, false), (14, false), (13, false)] else
  bif i == 5234 then [(32, false), (261, true), (198, false), (25, false), (280, true), (29, true), (4, false), (171, false), (12, false), (123, true), (18, false), (14, false), (13, false)] else
  bif i == 5235 then [(125, true), (280, true), (29, true), (4, false), (28, true), (26, true), (7, false), (12, false), (20, false), (123, true), (18, false), (14, false), (15, false), (13, false)] else
  bif i == 5236 then [(85, true), (21, true), (133, true), (123, true), (9, false), (18, false), (6, true), (64, true), (104, true), (15, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLLL (i : Nat) : Clause :=
  bif i.blt 5231 then databaseRRLRLLLLLL i else databaseRRLRLLLLLR i

noncomputable def databaseRRLRLLLLRL (i : Nat) : Clause :=
  bif i == 5237 then [(132, false), (60, false), (10, true), (12, false), (85, false), (22, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5238 then [(8, false), (4, false), (1, false), (10, true), (12, false), (85, false), (123, true), (18, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5239 then [(132, true), (8, true), (4, false), (1, false), (10, true), (6, true), (104, true), (13, false)] else
  bif i == 5240 then [(4, false), (1, false), (10, true), (12, false), (85, false), (123, true), (18, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5241 then [(8, true), (7, true), (19, false), (10, true), (16, true), (12, false), (141, true), (22, false), (18, false), (6, true), (104, true), (13, false)] else
  bif i == 5242 then [(1, false), (10, true), (12, false), (85, false), (123, true), (18, false), (6, true), (104, true), (15, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLLRR (i : Nat) : Clause :=
  bif i == 5243 then [(3, true), (132, true), (1, true), (10, true), (12, false), (85, false), (22, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5244 then [(132, true), (10, true), (12, false), (85, false), (123, true), (18, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5245 then [(10, true), (12, false), (85, false), (123, true), (18, false), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5246 then [(141, true), (64, true), (8, true), (132, false), (10, false), (12, false), (22, false), (6, true), (14, false), (15, false), (13, false)] else
  bif i == 5247 then [(64, true), (8, true), (18, false), (132, false), (10, false), (12, false), (123, true), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5248 then [(8, true), (18, false), (132, false), (10, false), (12, false), (123, true), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5249 then [(9, false), (280, true), (17, false), (18, false), (110, true), (133, true), (8, false), (94, true), (10, false), (12, false), (123, true), (104, true), (15, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLLR (i : Nat) : Clause :=
  bif i.blt 5243 then databaseRRLRLLLLRL i else databaseRRLRLLLLRR i

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  bif i.blt 5237 then databaseRRLRLLLLL i else databaseRRLRLLLLR i

noncomputable def databaseRRLRLLLRLL (i : Nat) : Clause :=
  bif i == 5250 then [(141, true), (85, true), (8, false), (132, false), (10, false), (12, false), (123, true), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5251 then [(1, false), (61, true), (17, false), (7, false), (9, false), (10, false), (13, false)] else
  bif i == 5252 then [(64, false), (8, false), (132, false), (10, false), (12, false), (123, true), (6, true), (104, true), (15, false), (13, false)] else
  bif i == 5253 then [(4, false), (7, false), (1, true), (84, true), (17, false), (18, true), (9, false), (14, false), (10, false), (13, false)] else
  bif i == 5254 then [(65, true), (4, true), (7, false), (1, true), (84, true), (22, false), (17, false), (9, false), (13, false)] else
  bif i == 5255 then [(141, true), (17, false), (18, true), (9, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLRLR (i : Nat) : Clause :=
  bif i == 5256 then [(132, true), (104, true), (93, true), (17, false), (140, false), (9, false), (13, false)] else
  bif i == 5257 then [(84, true), (104, true), (17, false), (18, true), (9, false), (13, false)] else
  bif i == 5258 then [(104, true), (17, false), (18, true), (9, false), (13, false)] else
  bif i == 5259 then [(14, false), (10, false), (114, false), (17, false), (9, false), (13, false)] else
  bif i == 5260 then [(7, true), (72, true), (76, false), (127, true), (22, false), (125, true), (17, false), (13, false)] else
  bif i == 5261 then [(10, false), (110, false), (114, false), (17, false), (9, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLRL (i : Nat) : Clause :=
  bif i.blt 5256 then databaseRRLRLLLRLL i else databaseRRLRLLLRLR i

noncomputable def databaseRRLRLLLRRL (i : Nat) : Clause :=
  bif i == 5262 then [(76, false), (132, true), (7, false), (1, true), (84, true), (10, true), (17, false), (9, false), (13, false)] else
  bif i == 5263 then [(132, true), (22, false), (7, false), (1, true), (84, true), (10, true), (17, false), (9, false), (13, false)] else
  bif i == 5264 then [(105, false), (65, false), (5, true), (12, false), (114, true), (17, false), (78, false)] else
  bif i == 5265 then [(83, true), (66, true), (14, false), (110, true), (104, false), (11, false), (12, false), (7, false), (17, false), (9, false), (13, false)] else
  bif i == 5266 then [(133, true), (65, true), (72, true), (14, false), (76, true), (7, false), (17, false), (9, false), (13, false)] else
  bif i == 5267 then [(93, true), (14, false), (110, true), (76, true), (7, false), (17, false), (9, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLRRR (i : Nat) : Clause :=
  bif i == 5268 then [(14, false), (76, true), (132, false), (7, false), (17, false), (9, false), (13, false)] else
  bif i == 5269 then [(76, true), (132, false), (7, false), (17, false), (9, false), (13, false)] else
  bif i == 5270 then [(8, false), (84, true), (105, false), (11, false), (65, true), (76, false), (7, false), (9, false), (13, false)] else
  bif i == 5271 then [(16, false), (10, false), (6, false), (105, false), (5, true), (11, false), (65, true), (7, false), (17, false), (13, false)] else
  bif i == 5272 then [(29, true), (32, true), (31, true), (26, true), (23, false), (18, false), (6, false), (280, true), (17, false), (13, false)] else
  bif i == 5273 then [(28, false), (30, false), (201, true), (261, true), (191, false), (40, true), (35, true), (32, true), (24, false), (23, false), (18, false), (6, false), (17, false), (13, false)] else
  bif i == 5274 then [(11, false), (93, true), (14, true), (76, false), (7, false), (17, false), (9, false), (13, false)] else
  []

noncomputable def databaseRRLRLLLRR (i : Nat) : Clause :=
  bif i.blt 5268 then databaseRRLRLLLRRL i else databaseRRLRLLLRRR i

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i.blt 5262 then databaseRRLRLLLRL i else databaseRRLRLLLRR i

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 5250 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRLLL (i : Nat) : Clause :=
  bif i == 5275 then [(38, true), (189, false), (32, true), (30, false), (28, true), (219, false), (280, true), (26, true), (17, false), (23, false), (175, false), (7, false)] else
  bif i == 5276 then [(94, true), (80, false), (8, true), (132, true), (13, false)] else
  bif i == 5277 then [(64, true), (10, true), (9, true), (8, true), (76, false), (17, false), (18, false), (132, true), (13, false)] else
  bif i == 5278 then [(10, true), (9, true), (8, true), (11, true), (17, false), (18, false), (132, true), (13, false)] else
  bif i == 5279 then [(9, true), (141, true), (6, false), (8, true), (11, true), (30, true), (17, false), (18, false), (132, true), (13, false)] else
  bif i == 5280 then [(141, true), (6, false), (8, true), (11, true), (30, true), (17, false), (18, false), (132, true), (13, false)] else
  []

noncomputable def databaseRRLRLLRLLR (i : Nat) : Clause :=
  bif i == 5281 then [(6, false), (84, false), (12, false), (11, true), (17, false), (18, false), (9, false), (8, true), (132, true), (13, false)] else
  bif i == 5282 then [(11, true), (17, false), (18, false), (10, true), (9, false), (8, true), (132, true), (13, false)] else
  bif i == 5283 then [(6, true), (93, true), (11, false), (9, false), (8, true), (13, false)] else
  bif i == 5284 then [(17, false), (18, false), (10, true), (9, false), (8, true), (132, true), (13, false)] else
  bif i == 5285 then [(56, false), (15, true), (5, true), (60, false), (9, false), (83, false), (132, true)] else
  bif i == 5286 then [(84, true), (6, false), (11, false), (17, true), (18, false), (9, false), (8, true), (132, true), (13, false)] else
  []

noncomputable def databaseRRLRLLRLL (i : Nat) : Clause :=
  bif i.blt 5281 then databaseRRLRLLRLLL i else databaseRRLRLLRLLR i

noncomputable def databaseRRLRLLRLRL (i : Nat) : Clause :=
  bif i == 5287 then [(7, false), (84, false), (6, false), (11, false), (9, false), (132, true), (13, false)] else
  bif i == 5288 then [(5, true), (1, true), (15, true), (14, false), (7, true), (6, false), (11, false), (9, false), (132, true), (78, false)] else
  bif i == 5289 then [(8, false), (5, false), (1, true), (104, false), (4, true), (14, false), (83, false), (11, false), (132, true), (13, false)] else
  bif i == 5290 then [(1, true), (15, true), (14, false), (7, true), (6, false), (11, false), (9, false), (132, true), (13, false)] else
  bif i == 5291 then [(16, false), (18, false), (1, false), (6, false), (11, false), (132, true)] else
  bif i == 5292 then [(18, false), (84, false), (72, false), (1, false), (104, false), (14, false), (6, false), (11, false), (9, false), (132, true)] else
  []

noncomputable def databaseRRLRLLRLRR (i : Nat) : Clause :=
  bif i == 5293 then [(72, false), (17, true), (1, false), (104, false), (14, false), (6, false), (11, false), (9, false), (132, true), (13, false)] else
  bif i == 5294 then [(141, true), (18, true), (104, false), (9, false), (13, false)] else
  bif i == 5295 then [(16, false), (1, false), (6, false), (11, false), (132, true), (13, false)] else
  bif i == 5296 then [(17, false), (14, false), (11, false), (9, false), (132, true), (13, false)] else
  bif i == 5297 then [(15, true), (14, false), (7, true), (6, false), (11, false), (9, false), (132, true), (13, false)] else
  bif i == 5298 then [(8, false), (93, true), (6, true), (14, false), (11, false), (132, true), (18, false), (13, false)] else
  bif i == 5299 then [(93, true), (6, true), (14, false), (11, false), (132, true), (18, false), (13, false)] else
  []

noncomputable def databaseRRLRLLRLR (i : Nat) : Clause :=
  bif i.blt 5293 then databaseRRLRLLRLRL i else databaseRRLRLLRLRR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i.blt 5287 then databaseRRLRLLRLL i else databaseRRLRLLRLR i

noncomputable def databaseRRLRLLRRLL (i : Nat) : Clause :=
  bif i == 5300 then [(9, true), (80, true), (8, true), (76, false), (16, false), (6, true), (86, true), (14, false), (19, false), (13, false)] else
  bif i == 5301 then [(7, false), (65, true), (4, true), (9, false), (11, false), (132, true), (13, false)] else
  bif i == 5302 then [(86, false), (9, false), (141, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5303 then [(104, true), (61, true), (79, true), (9, false), (132, true)] else
  bif i == 5304 then [(61, true), (2, false), (7, true), (9, false), (8, true), (141, true), (6, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5305 then [(28, false), (170, false), (30, true), (16, false), (18, false), (23, false), (280, true), (29, true), (132, true), (13, false)] else
  []

noncomputable def databaseRRLRLLRRLR (i : Nat) : Clause :=
  bif i == 5306 then [(61, false), (85, false), (29, true), (9, false), (11, false), (132, true), (13, false)] else
  bif i == 5307 then [(7, true), (9, false), (8, true), (141, true), (6, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5308 then [(9, false), (8, true), (141, true), (6, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5309 then [(8, true), (6, true), (7, true), (76, false), (79, false), (9, true)] else
  bif i == 5310 then [(6, true), (94, false), (9, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5311 then [(10, false), (3, true), (1, true), (6, false), (66, true), (18, false), (15, false), (14, false), (132, true)] else
  []

noncomputable def databaseRRLRLLRRL (i : Nat) : Clause :=
  bif i.blt 5306 then databaseRRLRLLRRLL i else databaseRRLRLLRRLR i

noncomputable def databaseRRLRLLRRRL (i : Nat) : Clause :=
  bif i == 5312 then [(8, false), (94, false), (9, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5313 then [(94, false), (9, true), (14, false), (11, false), (132, true), (13, false)] else
  bif i == 5314 then [(132, true), (10, false), (15, false), (8, true), (14, false), (11, false), (9, true), (13, false)] else
  bif i == 5315 then [(5, true), (132, false), (10, false), (15, false), (8, true), (6, false), (79, false), (14, false), (11, false), (13, false)] else
  bif i == 5316 then [(20, false), (56, true), (5, false), (132, false), (10, false), (12, true), (15, false), (84, false), (8, true), (6, false), (14, false), (13, false)] else
  bif i == 5317 then [(18, true), (20, true), (132, false), (12, true), (15, false), (8, true), (79, false), (11, false), (13, false)] else
  []

noncomputable def databaseRRLRLLRRRR (i : Nat) : Clause :=
  bif i == 5318 then [(113, false), (22, true), (20, true), (132, false), (15, false), (8, true), (79, false), (11, false), (142, true)] else
  bif i == 5319 then [(93, true), (55, false), (10, false), (8, true), (6, false), (79, false), (13, false)] else
  bif i == 5320 then [(20, true), (132, false), (10, false), (15, false), (8, true), (6, false), (79, false), (14, false), (11, false), (13, false)] else
  bif i == 5321 then [(10, false), (15, false), (8, true), (6, false), (14, false), (11, false), (9, true), (13, false)] else
  bif i == 5322 then [(64, false), (72, false), (85, false), (10, true), (9, true)] else
  bif i == 5323 then [(94, false), (17, true), (72, false), (10, true), (14, false), (9, true), (13, false)] else
  bif i == 5324 then [(7, true), (85, false), (6, false), (10, true), (8, true), (14, false), (9, true), (13, false)] else
  []

noncomputable def databaseRRLRLLRRR (i : Nat) : Clause :=
  bif i.blt 5318 then databaseRRLRLLRRRL i else databaseRRLRLLRRRR i

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i.blt 5312 then databaseRRLRLLRRL i else databaseRRLRLLRRR i

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 5300 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 5275 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLLLL (i : Nat) : Clause :=
  bif i == 5325 then [(132, true), (14, false), (13, false), (76, true), (141, true)] else
  bif i == 5326 then [(14, false), (13, false), (76, true), (141, true), (56, true), (7, false)] else
  bif i == 5327 then [(113, true), (13, false), (76, true), (141, true), (56, true), (7, false)] else
  bif i == 5328 then [(13, false), (76, true), (141, true), (56, true), (7, false)] else
  bif i == 5329 then [(76, true), (141, true), (56, true), (7, false)] else
  bif i == 5330 then [(72, false), (7, false), (10, true), (8, true), (9, true)] else
  []

noncomputable def databaseRRLRLRLLLR (i : Nat) : Clause :=
  bif i == 5331 then [(132, true), (14, false), (13, false), (7, false), (10, true), (8, true), (9, true)] else
  bif i == 5332 then [(15, false), (12, false), (2, false), (113, true), (133, true), (1, false), (13, false), (7, false)] else
  bif i == 5333 then [(12, false), (113, true), (55, true), (1, false), (141, true), (13, false), (7, false)] else
  bif i == 5334 then [(104, false), (11, false), (113, true), (141, true), (64, true), (14, false), (13, false), (6, false)] else
  bif i == 5335 then [(17, false), (15, false), (11, false), (18, false), (133, true), (1, false), (0, false), (280, true), (14, false), (13, false), (6, false), (7, false)] else
  bif i == 5336 then [(14, false), (13, false), (7, false), (10, true), (8, true), (9, true)] else
  []

noncomputable def databaseRRLRLRLLL (i : Nat) : Clause :=
  bif i.blt 5331 then databaseRRLRLRLLLL i else databaseRRLRLRLLLR i

noncomputable def databaseRRLRLRLLRL (i : Nat) : Clause :=
  bif i == 5337 then [(141, true), (13, false), (7, false), (10, true), (8, true), (9, true)] else
  bif i == 5338 then [(113, true), (11, false), (12, false), (64, true), (104, false), (6, false), (7, false)] else
  bif i == 5339 then [(21, true), (24, true), (133, true), (1, false), (13, false), (7, false)] else
  bif i == 5340 then [(18, false), (133, true), (11, false), (12, false), (114, true), (64, true), (14, true), (13, false), (6, false), (7, false)] else
  bif i == 5341 then [(13, false), (7, false), (10, true), (8, true), (9, true)] else
  bif i == 5342 then [(105, false), (18, true), (12, false), (2, false), (7, false), (142, true)] else
  []

noncomputable def databaseRRLRLRLLRR (i : Nat) : Clause :=
  bif i == 5343 then [(114, false), (120, false), (15, false), (7, false), (10, true), (71, false), (9, true)] else
  bif i == 5344 then [(120, false), (18, true), (12, false), (2, false), (13, true), (7, false), (10, true), (71, false), (9, true)] else
  bif i == 5345 then [(110, true), (21, false), (18, true), (64, true), (13, true), (6, false), (10, true), (71, false), (9, true)] else
  bif i == 5346 then [(18, true), (12, false), (64, true), (13, true), (6, false), (7, false), (10, true), (71, false), (9, true)] else
  bif i == 5347 then [(16, true), (11, false), (132, false), (18, false), (12, false), (2, false), (13, true), (7, false), (79, false), (8, true)] else
  bif i == 5348 then [(12, false), (64, true), (7, false), (10, true), (8, true), (9, true)] else
  bif i == 5349 then [(64, true), (7, false), (10, true), (8, true), (9, true)] else
  []

noncomputable def databaseRRLRLRLLR (i : Nat) : Clause :=
  bif i.blt 5343 then databaseRRLRLRLLRL i else databaseRRLRLRLLRR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i.blt 5337 then databaseRRLRLRLLL i else databaseRRLRLRLLR i

noncomputable def databaseRRLRLRLRLL (i : Nat) : Clause :=
  bif i == 5350 then [(7, false), (10, true), (8, true), (9, true)] else
  bif i == 5351 then [(13, true), (72, false), (10, true), (9, true)] else
  bif i == 5352 then [(76, false), (10, true), (8, true), (9, true)] else
  bif i == 5353 then [(10, true), (8, true), (9, true)] else
  bif i == 5354 then [(141, true), (113, false), (76, true), (13, false), (10, false)] else
  bif i == 5355 then [(93, true), (6, false), (76, true), (13, false), (84, false), (72, false), (7, true)] else
  []

noncomputable def databaseRRLRLRLRLR (i : Nat) : Clause :=
  bif i == 5356 then [(6, false), (76, true), (13, false), (84, false), (72, false), (7, true), (10, false)] else
  bif i == 5357 then [(76, true), (13, false), (7, true), (10, false), (8, true), (78, false)] else
  bif i == 5358 then [(104, false), (85, false), (6, false), (13, false), (80, true), (7, true), (74, false)] else
  bif i == 5359 then [(113, false), (15, false), (85, false), (10, false)] else
  bif i == 5360 then [(13, false), (7, true), (8, true), (9, true)] else
  bif i == 5361 then [(64, false), (13, true), (72, false), (74, false)] else
  []

noncomputable def databaseRRLRLRLRL (i : Nat) : Clause :=
  bif i.blt 5356 then databaseRRLRLRLRLL i else databaseRRLRLRLRLR i

noncomputable def databaseRRLRLRLRRL (i : Nat) : Clause :=
  bif i == 5362 then [(132, true), (12, false), (16, true), (6, false), (64, true), (13, true), (115, true), (10, false)] else
  bif i == 5363 then [(85, true), (13, true), (7, true), (10, false), (8, true), (74, false)] else
  bif i == 5364 then [(7, true), (8, true), (9, true)] else
  bif i == 5365 then [(13, true), (85, false), (10, false)] else
  bif i == 5366 then [(64, true), (80, true), (15, false), (85, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5367 then [(80, true), (15, false), (85, false), (7, false), (10, false), (8, true), (74, false)] else
  []

noncomputable def databaseRRLRLRLRRR (i : Nat) : Clause :=
  bif i == 5368 then [(140, true), (56, true), (6, false), (18, false), (13, false), (7, false), (10, false)] else
  bif i == 5369 then [(15, false), (85, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5370 then [(72, true), (64, true), (14, false), (13, false), (141, true), (7, false), (10, false), (8, true)] else
  bif i == 5371 then [(55, true), (85, false), (8, true), (9, true)] else
  bif i == 5372 then [(85, false), (8, true), (9, true)] else
  bif i == 5373 then [(105, false), (2, false), (16, true), (12, false), (142, true), (7, false)] else
  bif i == 5374 then [(60, true), (76, true), (14, true), (84, false), (13, false), (7, false), (10, false)] else
  []

noncomputable def databaseRRLRLRLRR (i : Nat) : Clause :=
  bif i.blt 5368 then databaseRRLRLRLRRL i else databaseRRLRLRLRRR i

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i.blt 5362 then databaseRRLRLRLRL i else databaseRRLRLRLRR i

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 5350 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRLLL (i : Nat) : Clause :=
  bif i == 5375 then [(72, false), (13, false), (8, true), (9, true)] else
  bif i == 5376 then [(64, true), (11, false), (133, true), (15, false), (13, false), (7, false), (10, false)] else
  bif i == 5377 then [(19, true), (56, true), (16, true), (12, false), (15, false), (104, false), (2, false), (6, false), (13, false), (7, false)] else
  bif i == 5378 then [(11, false), (19, false), (16, true), (15, false), (104, false), (13, false), (7, false)] else
  bif i == 5379 then [(132, false), (84, false), (16, true), (12, false), (15, false), (104, false), (2, false), (13, false), (7, false), (10, false)] else
  bif i == 5380 then [(56, true), (16, true), (12, false), (15, false), (104, false), (2, false), (72, true), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  []

noncomputable def databaseRRLRLRRLLR (i : Nat) : Clause :=
  bif i == 5381 then [(16, true), (12, false), (15, false), (104, false), (2, false), (72, true), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5382 then [(141, true), (16, false), (12, false), (105, true), (15, false), (14, true), (2, false), (13, false), (7, false), (10, false)] else
  bif i == 5383 then [(64, true), (16, false), (12, false), (105, true), (15, false), (14, true), (2, false), (13, false), (7, false), (10, false)] else
  bif i == 5384 then [(5, false), (20, false), (123, false), (109, true), (11, false), (56, true), (16, false), (15, false), (6, false), (10, false)] else
  bif i == 5385 then [(113, true), (11, false), (65, true), (16, false), (12, false), (15, false), (104, false), (2, false), (6, false), (13, false), (7, false), (10, false)] else
  bif i == 5386 then [(123, false), (18, false), (133, true), (65, true), (4, true), (19, true), (12, false), (15, false), (13, false), (7, false), (10, false)] else
  []

noncomputable def databaseRRLRLRRLL (i : Nat) : Clause :=
  bif i.blt 5381 then databaseRRLRLRRLLL i else databaseRRLRLRRLLR i

noncomputable def databaseRRLRLRRLRL (i : Nat) : Clause :=
  bif i == 5387 then [(18, false), (133, true), (11, false), (79, true), (65, true), (16, false), (12, false), (15, false), (104, false), (6, false), (13, false), (7, false), (10, false)] else
  bif i == 5388 then [(12, false), (105, true), (15, false), (14, true), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5389 then [(113, false), (132, false), (16, false), (84, false), (105, true), (14, true), (142, true), (7, false), (10, false)] else
  bif i == 5390 then [(93, true), (17, false), (18, false), (16, false), (84, false), (11, false), (12, true), (15, false), (14, true), (2, false), (6, false), (13, false), (7, false), (10, false), (8, true)] else
  bif i == 5391 then [(22, false), (23, false), (133, true), (18, false), (4, true), (19, true), (16, false), (65, true), (11, false), (15, false), (6, false), (10, false)] else
  bif i == 5392 then [(23, false), (133, true), (10, false), (18, false), (4, true), (19, true), (16, false), (65, true), (11, false), (15, false), (6, false)] else
  []

noncomputable def databaseRRLRLRRLRR (i : Nat) : Clause :=
  bif i == 5393 then [(16, false), (84, false), (11, false), (12, true), (105, true), (15, false), (14, true), (2, false), (6, false), (13, false), (7, false), (10, false), (8, true)] else
  bif i == 5394 then [(105, true), (15, false), (14, true), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5395 then [(16, true), (105, false), (15, false), (2, false), (13, false), (80, true), (7, false), (74, false)] else
  bif i == 5396 then [(15, false), (14, true), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5397 then [(12, false), (11, false), (17, false), (18, false), (19, true), (16, false), (56, true), (133, true), (2, false), (6, false), (7, false)] else
  bif i == 5398 then [(11, false), (16, false), (105, false), (2, false), (6, false), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5399 then [(16, false), (105, false), (2, false), (6, false), (13, false), (80, true), (7, false), (10, false), (8, true), (74, false)] else
  []

noncomputable def databaseRRLRLRRLR (i : Nat) : Clause :=
  bif i.blt 5393 then databaseRRLRLRRLRL i else databaseRRLRLRRLRR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i.blt 5387 then databaseRRLRLRRLL i else databaseRRLRLRRLR i

noncomputable def databaseRRLRLRRRLL (i : Nat) : Clause :=
  bif i == 5400 then [(105, false), (2, false), (72, true), (13, false), (80, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5401 then [(15, true), (84, false), (11, false), (16, true), (105, true), (2, false), (72, true), (13, false), (10, false), (8, true)] else
  bif i == 5402 then [(12, true), (16, true), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5403 then [(93, true), (18, true), (79, false), (15, false), (12, false), (16, true), (2, false), (72, true), (13, false), (7, false), (10, false), (8, true)] else
  bif i == 5404 then [(15, false), (16, true), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5405 then [(16, true), (2, false), (13, false), (8, true), (9, true)] else
  []

noncomputable def databaseRRLRLRRRLR (i : Nat) : Clause :=
  bif i == 5406 then [(15, true), (12, false), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5407 then [(12, false), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5408 then [(15, false), (2, false), (13, false), (8, true), (9, true)] else
  bif i == 5409 then [(2, false), (13, false), (8, true), (9, true)] else
  bif i == 5410 then [(14, false), (15, true), (13, false), (8, true), (9, true)] else
  bif i == 5411 then [(105, false), (2, true), (6, false), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5412 then [(15, true), (13, false), (8, true), (9, true)] else
  []

noncomputable def databaseRRLRLRRRL (i : Nat) : Clause :=
  bif i.blt 5406 then databaseRRLRLRRRLL i else databaseRRLRLRRRLR i

noncomputable def databaseRRLRLRRRRL (i : Nat) : Clause :=
  bif i == 5413 then [(65, true), (18, false), (12, false), (4, true), (19, true), (16, false), (11, false), (15, false), (2, true), (60, false), (6, false), (10, false)] else
  bif i == 5414 then [(79, true), (141, true), (18, false), (16, false), (66, true), (104, false), (15, false), (13, false), (7, false), (10, false), (74, false)] else
  bif i == 5415 then [(18, false), (12, false), (16, false), (11, false), (104, false), (15, false), (2, true), (6, false), (13, false), (7, false), (10, false), (71, false), (74, false)] else
  bif i == 5416 then [(113, false), (4, true), (19, true), (15, false), (2, true), (60, false), (142, true), (10, false), (83, false)] else
  bif i == 5417 then [(16, false), (11, false), (104, false), (15, false), (2, true), (6, false), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5418 then [(11, false), (104, false), (15, false), (2, true), (6, false), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  []

noncomputable def databaseRRLRLRRRRR (i : Nat) : Clause :=
  bif i == 5419 then [(14, true), (15, false), (2, true), (6, false), (13, false), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5420 then [(19, true), (141, true), (12, false), (79, false), (14, false), (15, false), (2, true), (60, false), (13, false), (7, false), (10, false), (8, true)] else
  bif i == 5421 then [(65, true), (19, false), (141, true), (12, false), (15, false), (2, true), (60, false), (13, false), (7, false), (10, false)] else
  bif i == 5422 then [(13, false), (8, true), (9, true)] else
  bif i == 5423 then [(141, true), (15, false), (13, true), (80, true), (7, false), (74, false)] else
  bif i == 5424 then [(11, true), (14, false), (15, false), (8, true), (9, true)] else
  bif i == 5425 then [(16, false), (17, false), (20, true), (18, true), (12, false), (56, true), (127, false), (60, false), (11, false), (15, false), (13, true), (7, false), (8, true), (74, false)] else
  []

noncomputable def databaseRRLRLRRRR (i : Nat) : Clause :=
  bif i.blt 5419 then databaseRRLRLRRRRL i else databaseRRLRLRRRRR i

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i.blt 5413 then databaseRRLRLRRRL i else databaseRRLRLRRRR i

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 5400 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 5375 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 5325 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLLLL (i : Nat) : Clause :=
  bif i == 5426 then [(17, false), (20, true), (18, true), (12, false), (132, false), (56, true), (60, false), (23, true), (11, false), (15, false), (13, true), (7, false), (8, true), (74, false)] else
  bif i == 5427 then [(17, true), (18, true), (115, true), (132, false), (104, false)] else
  bif i == 5428 then [(2, true), (20, false), (3, true), (65, true), (15, false), (10, false)] else
  bif i == 5429 then [(18, true), (12, false), (132, false), (3, true), (23, true), (11, false), (65, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5430 then [(20, false), (18, false), (3, true), (14, false), (65, true), (15, false), (13, true), (10, false), (8, true), (74, false)] else
  bif i == 5431 then [(2, false), (120, false), (18, false), (12, false), (132, false), (23, true), (14, false), (104, false), (113, false), (7, false), (10, false), (8, true), (78, false)] else
  []

noncomputable def databaseRRLRRLLLLR (i : Nat) : Clause :=
  bif i == 5432 then [(12, false), (132, false), (3, true), (23, true), (11, false), (14, false), (65, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5433 then [(132, false), (11, false), (14, false), (19, false), (15, false), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5434 then [(14, false), (19, false), (15, false), (8, true), (9, true)] else
  bif i == 5435 then [(18, true), (12, false), (3, true), (23, true), (11, false), (105, false), (65, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5436 then [(20, false), (132, false), (105, false), (19, false), (15, false), (10, false), (83, false)] else
  bif i == 5437 then [(142, true), (20, true), (132, false), (18, false), (105, false), (15, false)] else
  []

noncomputable def databaseRRLRRLLLL (i : Nat) : Clause :=
  bif i.blt 5432 then databaseRRLRRLLLLL i else databaseRRLRRLLLLR i

noncomputable def databaseRRLRRLLLRL (i : Nat) : Clause :=
  bif i == 5438 then [(12, false), (11, false), (105, false), (19, false), (65, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5439 then [(11, false), (105, false), (19, false), (15, false), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5440 then [(19, false), (15, false), (8, true), (9, true)] else
  bif i == 5441 then [(133, false), (18, true), (104, false), (113, false), (143, true)] else
  bif i == 5442 then [(18, true), (19, true), (93, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5443 then [(16, false), (12, false), (11, false), (114, true), (133, true), (6, false), (20, false), (18, false), (19, true), (65, true), (15, false), (13, true), (7, false), (10, false), (143, true)] else
  []

noncomputable def databaseRRLRRLLLRR (i : Nat) : Clause :=
  bif i == 5444 then [(20, false), (19, true), (93, true), (15, false), (13, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5445 then [(15, false), (8, true), (9, true)] else
  bif i == 5446 then [(133, false), (105, false), (113, false), (143, true)] else
  bif i == 5447 then [(92, true), (115, true), (15, true), (13, true), (7, false), (10, false), (8, true), (78, false)] else
  bif i == 5448 then [(20, true), (18, false), (15, true), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5449 then [(72, false), (16, false), (13, true), (85, true), (10, false), (74, false)] else
  bif i == 5450 then [(14, true), (115, true), (15, true), (13, true)] else
  []

noncomputable def databaseRRLRRLLLR (i : Nat) : Clause :=
  bif i.blt 5444 then databaseRRLRRLLLRL i else databaseRRLRRLLLRR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i.blt 5438 then databaseRRLRRLLLL i else databaseRRLRRLLLR i

noncomputable def databaseRRLRRLLRLL (i : Nat) : Clause :=
  bif i == 5451 then [(16, false), (14, false), (20, false), (18, false), (93, true), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5452 then [(142, true), (18, false), (15, true), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5453 then [(18, false), (15, true), (13, true), (85, true), (7, false), (10, false), (8, true), (74, false)] else
  bif i == 5454 then [(115, false), (18, true), (105, false), (7, false), (8, true), (74, false)] else
  bif i == 5455 then [(76, true), (56, true), (6, false), (142, true), (17, false), (16, false), (14, false), (18, true), (105, false), (7, false)] else
  bif i == 5456 then [(8, true), (9, true)] else
  []

noncomputable def databaseRRLRRLLRLR (i : Nat) : Clause :=
  bif i == 5457 then [(181, false), (33, true), (34, true), (32, true), (280, true)] else
  bif i == 5458 then [(33, true), (34, true), (171, false), (31, true), (32, true), (19, false), (20, false), (280, true), (10, false), (8, false)] else
  bif i == 5459 then [(30, false), (23, false), (175, false), (26, true), (3, false), (32, true), (7, false), (6, false), (28, true), (25, false), (22, false), (19, false), (20, false), (280, true), (17, false), (14, false), (10, false), (8, false)] else
  bif i == 5460 then [(18, true), (14, false), (110, true), (105, false), (85, true), (10, false), (9, true)] else
  bif i == 5461 then [(71, false), (17, false), (12, true), (14, false), (93, true), (85, true), (9, true)] else
  bif i == 5462 then [(17, false), (12, true), (133, true), (18, false), (14, false), (93, true), (85, true), (10, false), (9, true)] else
  []

noncomputable def databaseRRLRRLLRL (i : Nat) : Clause :=
  bif i.blt 5457 then databaseRRLRRLLRLL i else databaseRRLRRLLRLR i

noncomputable def databaseRRLRRLLRRL (i : Nat) : Clause :=
  bif i == 5463 then [(84, true), (6, false), (21, false), (24, false), (79, false), (12, true), (16, false), (18, false), (14, false), (93, true), (8, false)] else
  bif i == 5464 then [(6, false), (21, false), (24, false), (16, false), (18, false), (14, false), (93, true), (85, true), (10, false), (9, true)] else
  bif i == 5465 then [(31, true), (210, true), (34, true), (26, true), (171, false), (28, true), (32, true), (27, true), (21, false), (132, true), (280, true), (10, false), (8, false)] else
  bif i == 5466 then [(26, true), (3, false), (28, true), (32, true), (5, false), (11, false), (7, false), (132, true), (16, false), (280, true), (18, false), (14, false), (10, false), (8, false)] else
  bif i == 5467 then [(29, false), (31, true), (171, false), (32, true), (11, false), (7, false), (21, false), (24, false), (25, false), (19, false), (20, false), (280, true), (18, false), (14, false), (10, false), (8, false)] else
  bif i == 5468 then [(16, false), (92, false), (18, false), (14, false), (105, false), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRLLRRR (i : Nat) : Clause :=
  bif i == 5469 then [(28, true), (32, true), (31, true), (1, false), (27, true), (26, true), (22, false), (23, false), (19, false), (12, false), (17, false), (280, true), (14, false), (8, false)] else
  bif i == 5470 then [(32, true), (31, true), (4, false), (1, false), (27, true), (132, true), (12, false), (17, false), (280, true), (18, false), (14, false), (10, false), (8, false)] else
  bif i == 5471 then [(28, false), (199, true), (4, false), (1, false), (23, false), (19, false), (20, false), (12, false), (18, false), (10, false)] else
  bif i == 5472 then [(92, false), (14, false), (110, true), (105, false), (10, false), (13, true), (9, true)] else
  bif i == 5473 then [(115, true), (15, true), (10, false), (13, true), (9, true)] else
  bif i == 5474 then [(180, false), (209, true), (28, true), (32, true), (23, false), (24, false), (25, false), (18, false), (19, false), (20, false), (3, false), (5, false), (280, true), (12, false), (11, false), (10, false), (8, false)] else
  bif i == 5475 then [(26, true), (180, true), (28, true), (23, false), (25, false)] else
  []

noncomputable def databaseRRLRRLLRR (i : Nat) : Clause :=
  bif i.blt 5469 then databaseRRLRRLLRRL i else databaseRRLRRLLRRR i

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i.blt 5463 then databaseRRLRRLLRL i else databaseRRLRRLLRR i

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 5451 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRLLL (i : Nat) : Clause :=
  bif i == 5476 then [(209, true), (28, true), (32, true), (23, false), (24, false), (25, false), (18, false), (128, true), (19, false), (20, false), (3, false), (5, false), (280, true), (12, false), (11, false), (14, false), (10, false), (8, false)] else
  bif i == 5477 then [(180, true), (232, true), (28, true), (18, false), (3, false), (132, true), (7, false), (12, false)] else
  bif i == 5478 then [(29, false), (21, false), (199, false), (171, false), (232, true), (261, true), (32, true), (24, false), (25, false), (18, false), (19, false), (20, false), (3, false), (280, true), (7, false), (12, false), (11, false), (14, false), (10, false), (8, false)] else
  bif i == 5479 then [(26, false), (261, true), (28, true), (32, true), (18, false), (3, false), (132, true), (5, false), (280, true), (7, false), (12, false), (11, false), (14, false), (10, false), (8, false)] else
  bif i == 5480 then [(29, true), (26, true), (28, true), (32, true), (18, false), (132, true), (0, false), (280, true), (11, false), (10, false), (8, false)] else
  bif i == 5481 then [(28, true), (32, true), (18, false), (3, false), (132, true), (0, false), (5, false), (280, true), (7, false), (12, false), (11, false), (14, false), (281, true), (10, false), (8, false)] else
  []

noncomputable def databaseRRLRRLRLLR (i : Nat) : Clause :=
  bif i == 5482 then [(29, false), (179, false), (189, false), (37, true), (32, true), (24, false), (18, false), (19, false), (20, false), (280, true), (7, false), (11, false), (14, false)] else
  bif i == 5483 then [(12, false), (11, false), (14, false), (72, true), (115, false), (105, false), (10, false), (8, false)] else
  bif i == 5484 then [(14, false), (115, false), (105, false), (10, false), (9, true)] else
  bif i == 5485 then [(32, true), (189, false), (37, true), (39, true), (28, false), (180, false), (170, false), (29, true), (23, false), (18, false), (280, true)] else
  bif i == 5486 then [(28, false), (26, true), (29, true), (23, false), (24, false), (17, false), (18, false), (19, false), (20, false), (1, false), (3, false), (6, false), (280, true), (11, false), (10, false)] else
  bif i == 5487 then [(76, false), (11, false), (15, true), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRLRLL (i : Nat) : Clause :=
  bif i.blt 5482 then databaseRRLRRLRLLL i else databaseRRLRRLRLLR i

noncomputable def databaseRRLRRLRLRL (i : Nat) : Clause :=
  bif i == 5488 then [(29, true), (17, false), (280, true), (18, false), (28, true), (132, true), (12, false), (72, true), (10, false), (8, false)] else
  bif i == 5489 then [(18, false), (28, true), (132, true), (12, false), (11, false), (14, true), (72, true), (142, false), (15, true), (10, false), (13, true), (8, false)] else
  bif i == 5490 then [(18, true), (132, true), (12, false), (14, true), (16, true), (15, true), (13, true)] else
  bif i == 5491 then [(83, true), (2, true), (18, false), (24, false), (12, false), (65, true)] else
  bif i == 5492 then [(7, false), (22, false), (17, false), (280, true), (28, false), (23, false), (18, false), (24, false), (25, false), (19, false), (20, false), (12, false), (11, false), (92, true), (10, false)] else
  bif i == 5493 then [(132, true), (12, false), (11, false), (14, true), (72, true), (142, false), (15, true), (10, false), (13, true), (8, false)] else
  []

noncomputable def databaseRRLRRLRLRR (i : Nat) : Clause :=
  bif i == 5494 then [(11, false), (15, true), (10, false), (13, true), (9, true)] else
  bif i == 5495 then [(15, true), (10, false), (13, true), (9, true)] else
  bif i == 5496 then [(105, false), (92, false), (79, false), (83, false), (22, false), (16, true), (132, true), (15, false), (10, false), (8, false)] else
  bif i == 5497 then [(76, false), (22, false), (16, true), (18, false), (132, true), (10, false), (13, true), (9, true)] else
  bif i == 5498 then [(12, false), (16, true), (18, false), (132, true), (10, false), (13, true), (9, true)] else
  bif i == 5499 then [(16, true), (18, false), (132, true), (10, false), (13, true), (9, true)] else
  bif i == 5500 then [(181, false), (34, true), (32, true), (280, true), (24, false), (15, false)] else
  []

noncomputable def databaseRRLRRLRLR (i : Nat) : Clause :=
  bif i.blt 5494 then databaseRRLRRLRLRL i else databaseRRLRRLRLRR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i.blt 5488 then databaseRRLRRLRLL i else databaseRRLRRLRLR i

noncomputable def databaseRRLRRLRRLL (i : Nat) : Clause :=
  bif i == 5501 then [(6, false), (14, false), (65, true), (280, true), (16, false), (18, false), (132, true), (15, false), (85, true), (10, false), (9, true)] else
  bif i == 5502 then [(18, false), (132, true), (10, false), (13, true), (9, true)] else
  bif i == 5503 then [(141, true), (18, true), (13, true)] else
  bif i == 5504 then [(16, false), (93, true), (132, true), (15, false), (10, false), (9, true)] else
  bif i == 5505 then [(12, true), (84, true), (93, true), (5, true), (19, false), (15, false), (9, true)] else
  bif i == 5506 then [(76, false), (22, false), (132, true), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRLRRLR (i : Nat) : Clause :=
  bif i == 5507 then [(79, false), (11, false), (84, true), (93, true), (5, true), (19, false), (15, false), (8, false)] else
  bif i == 5508 then [(6, false), (11, false), (12, false), (110, false), (5, true), (64, false), (19, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5509 then [(23, true), (132, true), (10, false), (13, true), (9, true)] else
  bif i == 5510 then [(11, false), (23, false), (12, false), (110, false), (72, true), (5, true), (64, false), (19, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5511 then [(132, true), (10, false), (13, true), (9, true)] else
  bif i == 5512 then [(19, false), (3, false), (7, false), (20, false), (83, false), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRLRRL (i : Nat) : Clause :=
  bif i.blt 5507 then databaseRRLRRLRRLL i else databaseRRLRRLRRLR i

noncomputable def databaseRRLRRLRRRL (i : Nat) : Clause :=
  bif i == 5513 then [(11, true), (19, true), (60, false), (7, false), (6, false), (142, true), (84, true), (83, false), (10, false), (13, true), (9, true)] else
  bif i == 5514 then [(109, true), (11, false), (19, true), (56, true), (6, false), (142, true), (20, false), (65, true), (83, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5515 then [(20, false), (76, false), (10, false), (13, true), (9, true)] else
  bif i == 5516 then [(133, false), (76, false), (13, true), (9, true)] else
  bif i == 5517 then [(71, true), (11, false), (133, true), (20, true), (79, false), (83, false), (132, false), (15, false), (13, true), (8, false)] else
  bif i == 5518 then [(105, false), (142, true), (20, true), (132, false), (15, false)] else
  []

noncomputable def databaseRRLRRLRRRR (i : Nat) : Clause :=
  bif i == 5519 then [(11, false), (133, true), (20, true), (79, false), (83, false), (132, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5520 then [(71, true), (18, false), (64, true), (14, false), (10, false)] else
  bif i == 5521 then [(22, true), (17, false), (133, true), (20, true)] else
  bif i == 5522 then [(123, false), (12, false), (18, false), (133, true), (20, true), (15, false)] else
  bif i == 5523 then [(18, false), (110, true), (280, true), (64, true), (14, false), (11, true), (133, true), (20, true), (72, true), (15, false), (85, true), (10, false), (9, true)] else
  bif i == 5524 then [(14, false), (76, false), (10, false), (13, true), (9, true)] else
  bif i == 5525 then [(76, false), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRLRRR (i : Nat) : Clause :=
  bif i.blt 5519 then databaseRRLRRLRRRL i else databaseRRLRRLRRRR i

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i.blt 5513 then databaseRRLRRLRRL i else databaseRRLRRLRRR i

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 5501 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 5476 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLLLL (i : Nat) : Clause :=
  bif i == 5526 then [(92, true), (24, false), (7, true), (18, false), (11, false), (12, false), (10, false)] else
  bif i == 5527 then [(17, false), (18, false), (133, true), (20, true), (10, false), (13, true), (9, true)] else
  bif i == 5528 then [(110, false), (7, true), (11, false), (12, false), (132, false), (10, false), (13, true), (8, false)] else
  bif i == 5529 then [(16, false), (20, true), (12, false), (132, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5530 then [(17, true), (133, true), (20, true), (11, false), (12, false), (132, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5531 then [(133, true), (20, true), (10, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRRLLLR (i : Nat) : Clause :=
  bif i == 5532 then [(110, false), (133, false), (12, false), (10, false), (13, true), (8, false)] else
  bif i == 5533 then [(83, false), (17, false), (133, false), (11, false), (13, true), (8, false)] else
  bif i == 5534 then [(17, false), (18, false), (133, false), (20, true), (11, false), (12, false), (15, false), (10, false), (13, true), (8, false)] else
  bif i == 5535 then [(20, true), (10, false), (13, true), (9, true)] else
  bif i == 5536 then [(133, false), (143, true), (20, false), (11, false), (12, false), (10, false), (13, true), (8, false)] else
  bif i == 5537 then [(16, false), (18, false), (109, false), (20, false), (12, false), (132, false), (13, true)] else
  []

noncomputable def databaseRRLRRRLLL (i : Nat) : Clause :=
  bif i.blt 5532 then databaseRRLRRRLLLL i else databaseRRLRRRLLLR i

noncomputable def databaseRRLRRRLLRL (i : Nat) : Clause :=
  bif i == 5538 then [(110, false), (115, true), (64, false), (12, false), (132, false), (10, false), (13, true), (8, false)] else
  bif i == 5539 then [(17, true), (110, true), (115, true), (20, false), (12, false), (132, false), (13, true)] else
  bif i == 5540 then [(16, false), (105, false), (17, false), (133, true), (20, false), (12, false), (132, false), (15, false), (10, false), (8, false)] else
  bif i == 5541 then [(10, false), (13, true), (9, true)] else
  bif i == 5542 then [(92, true), (128, true), (18, false), (12, false), (17, false), (79, false)] else
  bif i == 5543 then [(11, false), (18, false), (109, false), (12, false), (17, false), (20, false), (72, true), (79, false), (13, true), (8, false)] else
  []

noncomputable def databaseRRLRRRLLRR (i : Nat) : Clause :=
  bif i == 5544 then [(16, true), (110, true), (12, false), (17, false), (20, false), (13, true), (9, true)] else
  bif i == 5545 then [(64, true), (121, true), (60, false), (16, false), (12, false), (17, false), (13, true), (9, true)] else
  bif i == 5546 then [(16, false), (12, false), (17, false), (20, false), (13, true), (9, true)] else
  bif i == 5547 then [(64, false), (110, false), (17, false), (20, false), (13, true), (9, true)] else
  bif i == 5548 then [(11, false), (61, true), (110, false), (17, false), (20, false), (143, true), (79, false), (13, true), (8, false)] else
  bif i == 5549 then [(12, false), (17, false), (20, false), (13, true), (9, true)] else
  bif i == 5550 then [(17, false), (20, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRRLLR (i : Nat) : Clause :=
  bif i.blt 5544 then databaseRRLRRRLLRL i else databaseRRLRRRLLRR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i.blt 5538 then databaseRRLRRRLLL i else databaseRRLRRRLLR i

noncomputable def databaseRRLRRRLRLL (i : Nat) : Clause :=
  bif i == 5551 then [(71, true), (7, false), (11, false), (64, true), (16, false), (142, true), (133, true), (17, true), (13, true), (8, false)] else
  bif i == 5552 then [(7, false), (11, false), (64, true), (16, false), (142, true), (133, true), (80, false), (17, true), (13, true), (8, false)] else
  bif i == 5553 then [(11, false), (64, true), (16, false), (142, true), (133, true), (80, false), (17, true), (72, true), (13, true), (8, false)] else
  bif i == 5554 then [(64, true), (16, false), (12, true), (20, false), (13, true), (9, true)] else
  bif i == 5555 then [(64, false), (12, true), (13, true), (9, true)] else
  bif i == 5556 then [(12, true), (20, false), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRRLRLR (i : Nat) : Clause :=
  bif i == 5557 then [(71, true), (11, false), (64, true), (65, true), (110, false), (143, true), (13, true), (8, false)] else
  bif i == 5558 then [(11, false), (64, true), (16, true), (12, false), (17, true), (143, true), (72, true), (79, false), (13, true), (8, false)] else
  bif i == 5559 then [(64, true), (16, true), (20, false), (13, true), (9, true)] else
  bif i == 5560 then [(16, true), (20, false), (13, true), (9, true)] else
  bif i == 5561 then [(20, false), (13, true), (9, true)] else
  bif i == 5562 then [(84, true), (105, true), (133, true), (13, true), (9, true)] else
  []

noncomputable def databaseRRLRRRLRL (i : Nat) : Clause :=
  bif i.blt 5557 then databaseRRLRRRLRLL i else databaseRRLRRRLRLR i

noncomputable def databaseRRLRRRLRRL (i : Nat) : Clause :=
  bif i == 5563 then [(12, false), (17, true), (16, false), (13, true), (9, true)] else
  bif i == 5564 then [(17, true), (16, false), (13, true), (9, true)] else
  bif i == 5565 then [(14, true), (142, true), (20, true), (13, true)] else
  bif i == 5566 then [(64, true), (16, false), (13, true), (9, true)] else
  bif i == 5567 then [(16, false), (13, true), (9, true)] else
  bif i == 5568 then [(14, true), (133, true), (11, false), (115, true), (20, true), (79, false), (13, true), (8, false)] else
  []

noncomputable def databaseRRLRRRLRRR (i : Nat) : Clause :=
  bif i == 5569 then [(17, false), (11, false), (13, true), (9, true)] else
  bif i == 5570 then [(110, false), (13, true), (9, true)] else
  bif i == 5571 then [(13, true), (9, true)] else
  bif i == 5572 then [(10, true), (85, true), (64, true), (11, true), (128, true), (18, false), (9, true)] else
  bif i == 5573 then [(71, true), (10, false), (64, true), (19, false), (18, false), (105, true), (133, true), (17, false), (9, true)] else
  bif i == 5574 then [(93, true), (64, true), (20, true), (11, true), (18, false), (105, true), (133, true), (114, true), (17, false), (9, true)] else
  bif i == 5575 then [(64, true), (20, true), (11, true), (18, false), (109, false), (133, true), (132, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRLRR (i : Nat) : Clause :=
  bif i.blt 5569 then databaseRRLRRRLRRL i else databaseRRLRRRLRRR i

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i.blt 5563 then databaseRRLRRRLRL i else databaseRRLRRRLRR i

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 5551 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRLLL (i : Nat) : Clause :=
  bif i == 5576 then [(20, true), (11, true), (18, false), (109, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5577 then [(12, true), (22, false), (14, false), (85, true), (11, true), (18, false), (9, true)] else
  bif i == 5578 then [(10, false), (12, false), (123, true), (104, true), (141, true), (85, true), (18, false), (132, false), (9, true)] else
  bif i == 5579 then [(123, true), (19, false), (104, true), (141, true), (85, true), (11, true), (128, true), (18, false), (65, true), (132, false), (17, false), (9, true)] else
  bif i == 5580 then [(22, false), (24, false), (25, false), (123, false), (19, false), (104, true), (64, false), (11, true), (18, false), (65, true), (94, true), (17, false), (9, true)] else
  bif i == 5581 then [(10, false), (3, true), (25, false), (15, false), (72, true), (20, false), (65, true), (9, true)] else
  []

noncomputable def databaseRRLRRRRLLR (i : Nat) : Clause :=
  bif i == 5582 then [(19, false), (104, true), (141, true), (64, false), (20, false), (11, true), (128, true), (18, false), (65, true), (132, false), (17, false), (9, true)] else
  bif i == 5583 then [(10, true), (15, false), (85, true), (11, true), (18, false), (133, true), (65, true), (17, false), (9, true)] else
  bif i == 5584 then [(6, false), (10, false), (19, true), (15, false), (14, false), (141, true), (128, true), (18, false), (65, true), (9, true)] else
  bif i == 5585 then [(64, false), (11, true), (18, false), (109, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5586 then [(6, true), (10, true), (104, true), (64, true), (11, true), (18, false), (133, true), (86, true), (17, false), (9, true)] else
  bif i == 5587 then [(104, true), (64, true), (20, false), (11, true), (18, false), (133, true), (140, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRLL (i : Nat) : Clause :=
  bif i.blt 5582 then databaseRRLRRRRLLL i else databaseRRLRRRRLLR i

noncomputable def databaseRRLRRRRLRL (i : Nat) : Clause :=
  bif i == 5588 then [(11, true), (18, false), (109, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5589 then [(23, true), (7, false), (12, false), (15, false), (56, true), (18, false), (133, true), (17, false), (13, false)] else
  bif i == 5590 then [(6, true), (10, true), (15, false), (64, true), (85, true), (18, false), (133, true), (17, false), (9, true)] else
  bif i == 5591 then [(28, true), (180, false), (24, false), (25, false), (21, false), (29, true), (26, true), (20, false), (15, false), (280, true), (11, false), (18, false)] else
  bif i == 5592 then [(104, false), (18, false), (16, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5593 then [(18, false), (16, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRLRR (i : Nat) : Clause :=
  bif i == 5594 then [(20, true), (64, true), (15, false), (14, false), (76, false), (93, true), (133, true), (17, false), (9, true)] else
  bif i == 5595 then [(220, false), (39, true), (31, false), (180, false), (29, true), (24, false), (25, false), (2, false), (170, false), (1, false), (12, false), (20, false), (0, false), (5, false), (15, false), (280, true), (13, false)] else
  bif i == 5596 then [(16, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5597 then [(93, true), (21, false), (22, true), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5598 then [(85, true), (3, true), (18, false), (25, false), (21, false), (1, false), (12, true), (20, false), (15, false), (16, false), (133, true), (65, true), (17, false), (9, true)] else
  bif i == 5599 then [(1, false), (22, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5600 then [(85, false), (55, false), (22, true), (14, true), (132, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRLR (i : Nat) : Clause :=
  bif i.blt 5594 then databaseRRLRRRRLRL i else databaseRRLRRRRLRR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i.blt 5588 then databaseRRLRRRRLL i else databaseRRLRRRRLR i

noncomputable def databaseRRLRRRRRLL (i : Nat) : Clause :=
  bif i == 5601 then [(18, false), (3, false), (22, true), (133, true), (17, false), (9, true)] else
  bif i == 5602 then [(3, false), (22, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5603 then [(22, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5604 then [(61, true), (12, true), (3, true), (85, true), (7, false), (15, false), (16, false), (65, true), (9, true)] else
  bif i == 5605 then [(12, true), (3, true), (85, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5606 then [(3, true), (85, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRRLR (i : Nat) : Clause :=
  bif i == 5607 then [(12, false), (3, false), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5608 then [(113, true), (3, false), (104, false), (16, false), (133, true), (9, true)] else
  bif i == 5609 then [(28, true), (25, false), (26, true), (32, true), (23, false), (24, false), (29, true), (0, false), (11, false), (280, true), (3, false), (22, false), (7, false), (15, false), (13, false)] else
  bif i == 5610 then [(180, false), (39, true), (170, false), (32, true), (23, false), (24, false), (29, true), (0, false), (11, false), (280, true), (3, false), (22, false), (15, false), (13, false)] else
  bif i == 5611 then [(33, false), (228, true), (23, false), (24, false), (0, false), (11, false), (3, false), (22, false), (15, false), (13, false)] else
  bif i == 5612 then [(31, false), (35, true), (27, false), (30, false), (219, false), (28, false), (179, false), (25, false), (32, true), (23, false), (24, false), (0, false), (11, false), (280, true), (3, false), (22, false), (15, false), (13, false)] else
  bif i == 5613 then [(85, true), (7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRRL (i : Nat) : Clause :=
  bif i.blt 5607 then databaseRRLRRRRRLL i else databaseRRLRRRRRLR i

noncomputable def databaseRRLRRRRRRL (i : Nat) : Clause :=
  bif i == 5614 then [(26, true), (32, true), (21, false), (29, true), (11, false), (28, true), (25, false), (4, false), (23, false), (0, false), (280, true), (22, false), (7, false), (15, false), (13, false)] else
  bif i == 5615 then [(220, false), (226, false), (27, false), (180, false), (26, false), (32, true), (18, false), (280, true), (7, false), (17, false)] else
  bif i == 5616 then [(191, false), (210, true), (187, false), (40, false), (31, true), (29, true), (170, false), (125, false), (23, false), (19, true), (133, true)] else
  bif i == 5617 then [(37, false), (240, true), (27, false), (26, false), (4, false), (7, false), (15, false), (17, false)] else
  bif i == 5618 then [(7, false), (20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5619 then [(12, true), (109, true), (72, false), (15, false), (16, false), (133, true), (94, true), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRRRR (i : Nat) : Clause :=
  bif i == 5620 then [(20, false), (15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5621 then [(15, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5622 then [(72, false), (10, true), (104, false), (16, false), (133, true), (132, false), (9, true)] else
  bif i == 5623 then [(113, true), (4, true), (20, true), (104, false), (16, false), (133, true), (65, true), (94, true), (17, false), (9, true)] else
  bif i == 5624 then [(4, true), (20, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5625 then [(64, true), (4, false), (7, false), (10, true), (15, true), (16, false), (17, false), (9, true)] else
  bif i == 5626 then [(20, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRLRRRRRR (i : Nat) : Clause :=
  bif i.blt 5620 then databaseRRLRRRRRRL i else databaseRRLRRRRRRR i

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i.blt 5614 then databaseRRLRRRRRL i else databaseRRLRRRRRR i

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  bif i.blt 5601 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  bif i.blt 5576 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  bif i.blt 5526 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  bif i.blt 5426 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i.blt 5225 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLLLL (i : Nat) : Clause :=
  bif i == 5627 then [(141, true), (22, false), (20, false), (15, true), (16, false), (132, false)] else
  bif i == 5628 then [(4, false), (7, false), (64, true), (15, true), (16, false), (17, false), (9, true)] else
  bif i == 5629 then [(22, false), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5630 then [(93, true), (133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5631 then [(133, true), (132, false), (84, false), (17, false), (9, true)] else
  bif i == 5632 then [(10, false), (14, false), (16, false), (64, true), (18, false), (93, true), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLLLR (i : Nat) : Clause :=
  bif i == 5633 then [(15, true), (7, false), (16, false), (64, true), (93, true), (113, true), (17, false), (9, true)] else
  bif i == 5634 then [(12, false), (7, false), (16, false), (64, true), (17, false), (8, false)] else
  bif i == 5635 then [(6, false), (23, true), (12, true), (19, true), (14, true), (15, false), (7, false), (16, false), (18, false), (93, true), (65, true), (9, true)] else
  bif i == 5636 then [(16, false), (64, true), (133, false), (65, true), (132, false), (17, false), (9, true)] else
  bif i == 5637 then [(12, true), (14, false), (64, true), (18, false), (93, true), (17, false), (9, true)] else
  bif i == 5638 then [(132, false), (84, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLLL (i : Nat) : Clause :=
  bif i.blt 5633 then databaseRRRLLLLLLL i else databaseRRRLLLLLLR i

noncomputable def databaseRRRLLLLLRL (i : Nat) : Clause :=
  bif i == 5639 then [(113, true), (12, false), (64, true), (93, true), (132, true), (9, true)] else
  bif i == 5640 then [(7, false), (12, false), (56, true), (132, true), (17, false), (13, false)] else
  bif i == 5641 then [(12, false), (64, true), (93, true), (132, true), (17, false), (9, true)] else
  bif i == 5642 then [(6, true), (64, true), (93, true), (132, true), (17, false), (9, true)] else
  bif i == 5643 then [(93, true), (84, false), (17, false), (9, true)] else
  bif i == 5644 then [(6, false), (64, true), (132, true), (17, false), (13, false)] else
  []

noncomputable def databaseRRRLLLLLRR (i : Nat) : Clause :=
  bif i == 5645 then [(18, false), (3, false), (132, true), (9, true)] else
  bif i == 5646 then [(7, false), (64, true), (84, false), (17, false), (9, true)] else
  bif i == 5647 then [(18, true), (72, false), (64, true), (76, false), (114, true), (16, true), (20, false), (9, true)] else
  bif i == 5648 then [(10, true), (64, true), (84, false), (17, false), (9, true)] else
  bif i == 5649 then [(29, true), (280, true), (12, false), (14, false), (10, false), (4, false), (28, true), (18, false), (132, true), (17, false), (13, false)] else
  bif i == 5650 then [(30, false), (33, false), (27, false), (187, false), (32, true), (29, false), (280, true), (180, false), (132, true), (8, false)] else
  bif i == 5651 then [(27, false), (32, true), (34, true), (29, false), (280, true), (12, false), (10, false), (1, false), (2, false), (28, true), (26, true), (23, false), (22, false), (132, true), (9, true)] else
  []

noncomputable def databaseRRRLLLLLR (i : Nat) : Clause :=
  bif i.blt 5645 then databaseRRRLLLLLRL i else databaseRRRLLLLLRR i

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  bif i.blt 5639 then databaseRRRLLLLLL i else databaseRRRLLLLLR i

noncomputable def databaseRRRLLLLRLL (i : Nat) : Clause :=
  bif i == 5652 then [(32, true), (29, false), (280, true), (12, false), (14, false), (10, false), (1, false), (2, false), (28, true), (26, true), (23, false), (132, true), (17, false), (9, true)] else
  bif i == 5653 then [(31, false), (194, true), (10, false), (132, true), (17, false), (13, false)] else
  bif i == 5654 then [(64, true), (84, false), (17, false), (9, true)] else
  bif i == 5655 then [(94, true), (18, false), (10, false), (84, false), (17, false), (9, true)] else
  bif i == 5656 then [(18, true), (10, false), (84, false), (17, false), (9, true)] else
  bif i == 5657 then [(31, true), (61, false), (30, true), (11, true), (15, false), (14, false), (280, true), (18, false), (132, true), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLRLR (i : Nat) : Clause :=
  bif i == 5658 then [(10, false), (84, false), (17, false), (9, true)] else
  bif i == 5659 then [(61, false), (14, false), (18, false), (84, false), (17, false), (9, true)] else
  bif i == 5660 then [(14, false), (18, false), (84, false), (17, false), (9, true)] else
  bif i == 5661 then [(18, false), (84, false), (17, false), (9, true)] else
  bif i == 5662 then [(84, false), (17, false), (9, true)] else
  bif i == 5663 then [(14, false), (20, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLRL (i : Nat) : Clause :=
  bif i.blt 5658 then databaseRRRLLLLRLL i else databaseRRRLLLLRLR i

noncomputable def databaseRRRLLLLRRL (i : Nat) : Clause :=
  bif i == 5664 then [(110, false), (132, true), (17, false), (9, true)] else
  bif i == 5665 then [(11, true), (132, true), (17, false), (9, true)] else
  bif i == 5666 then [(76, false), (7, false), (132, true), (17, false), (9, true)] else
  bif i == 5667 then [(7, false), (132, true), (17, false), (9, true)] else
  bif i == 5668 then [(132, true), (17, false), (9, true)] else
  bif i == 5669 then [(7, true), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLRRR (i : Nat) : Clause :=
  bif i == 5670 then [(65, true), (2, true), (12, false), (18, false), (15, false), (104, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5671 then [(16, false), (1, false), (10, false), (22, false), (12, false), (18, false), (20, false), (19, true), (15, false), (11, false), (6, false), (17, false), (8, false)] else
  bif i == 5672 then [(1, false), (10, false), (22, false), (93, true), (12, false), (18, false), (20, false), (15, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5673 then [(22, false), (93, true), (12, false), (18, false), (20, false), (15, false), (104, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5674 then [(22, true), (12, false), (18, false), (19, true), (15, false), (104, false), (17, false), (9, true)] else
  bif i == 5675 then [(76, true), (18, false), (20, false), (15, false), (14, true), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5676 then [(12, false), (22, false), (10, false), (83, false), (18, false), (20, false), (15, false), (104, false), (11, false), (6, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLLRR (i : Nat) : Clause :=
  bif i.blt 5670 then databaseRRRLLLLRRL i else databaseRRRLLLLRRR i

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i.blt 5664 then databaseRRRLLLLRL i else databaseRRRLLLLRR i

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 5652 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRLLL (i : Nat) : Clause :=
  bif i == 5677 then [(141, true), (22, false), (18, false), (20, false), (15, false), (14, true), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5678 then [(22, false), (18, false), (20, false), (15, false), (14, true), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5679 then [(93, true), (22, true), (10, false), (83, false), (18, false), (20, false), (19, true), (15, false), (14, true), (6, false), (17, false), (9, true)] else
  bif i == 5680 then [(18, false), (20, false), (15, false), (14, true), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5681 then [(3, true), (4, true), (10, false), (22, false), (93, true), (16, false), (20, false), (15, false), (6, false), (7, false), (17, false), (8, false)] else
  bif i == 5682 then [(12, false), (10, false), (128, true), (16, false), (20, false), (15, false), (17, false), (8, false)] else
  []

noncomputable def databaseRRRLLLRLLR (i : Nat) : Clause :=
  bif i == 5683 then [(10, false), (22, false), (133, true), (16, false), (18, true), (20, false), (15, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5684 then [(20, false), (15, false), (14, true), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5685 then [(10, true), (22, false), (18, false), (93, true), (15, false), (104, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5686 then [(12, false), (4, true), (22, false), (16, false), (20, true), (15, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5687 then [(14, true), (11, false), (105, true), (6, false), (17, false), (9, true)] else
  bif i == 5688 then [(15, false), (14, false), (11, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLRLL (i : Nat) : Clause :=
  bif i.blt 5683 then databaseRRRLLLRLLL i else databaseRRRLLLRLLR i

noncomputable def databaseRRRLLLRLRL (i : Nat) : Clause :=
  bif i == 5689 then [(16, true), (18, false), (14, false), (11, false), (6, false), (17, false), (9, true)] else
  bif i == 5690 then [(16, false), (11, false), (105, true), (6, false), (17, false), (9, true)] else
  bif i == 5691 then [(11, false), (105, true), (6, false), (17, false), (9, true)] else
  bif i == 5692 then [(113, false), (18, false), (105, true), (6, false), (17, false), (9, true)] else
  bif i == 5693 then [(65, true), (5, false), (2, true), (16, false), (22, false), (19, true), (18, false), (15, false), (10, false), (12, false), (60, false), (6, false), (72, true), (9, true)] else
  bif i == 5694 then [(18, false), (105, true), (6, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLRLRR (i : Nat) : Clause :=
  bif i == 5695 then [(105, true), (6, false), (17, false), (9, true)] else
  bif i == 5696 then [(83, true), (6, false), (17, false), (9, true)] else
  bif i == 5697 then [(11, false), (6, false), (17, false), (9, true)] else
  bif i == 5698 then [(6, false), (17, false), (9, true)] else
  bif i == 5699 then [(133, true), (16, false), (18, false), (17, false), (9, true)] else
  bif i == 5700 then [(16, false), (18, false), (17, false), (9, true)] else
  bif i == 5701 then [(18, false), (17, false), (9, true)] else
  []

noncomputable def databaseRRRLLLRLR (i : Nat) : Clause :=
  bif i.blt 5695 then databaseRRRLLLRLRL i else databaseRRRLLLRLRR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i.blt 5689 then databaseRRRLLLRLL i else databaseRRRLLLRLR i

noncomputable def databaseRRRLLLRRLL (i : Nat) : Clause :=
  bif i == 5702 then [(17, false), (9, true)] else
  bif i == 5703 then [(7, false), (10, false), (280, true), (93, true), (16, false), (18, true), (9, true)] else
  bif i == 5704 then [(22, false), (6, false), (71, false), (10, false), (93, true), (16, false), (18, true), (9, true)] else
  bif i == 5705 then [(15, false), (20, false), (71, false), (10, false), (93, true), (16, false), (18, true), (9, true)] else
  bif i == 5706 then [(15, true), (6, false), (71, false), (10, false), (93, true), (16, false), (18, true), (9, true)] else
  bif i == 5707 then [(10, false), (280, true), (93, true), (16, false), (18, true), (9, true)] else
  []

noncomputable def databaseRRRLLLRRLR (i : Nat) : Clause :=
  bif i == 5708 then [(104, true), (10, true), (93, true), (16, false), (9, true)] else
  bif i == 5709 then [(10, true), (93, true), (16, false), (18, true), (9, true)] else
  bif i == 5710 then [(93, true), (16, false), (18, true), (9, true)] else
  bif i == 5711 then [(10, false), (79, false), (15, false), (132, true), (16, false), (113, false), (9, true)] else
  bif i == 5712 then [(85, true), (80, false), (10, true), (15, false), (23, false), (12, true), (19, false), (9, true)] else
  bif i == 5713 then [(6, false), (64, true), (10, true), (132, true), (16, false), (86, true), (9, true)] else
  []

noncomputable def databaseRRRLLLRRL (i : Nat) : Clause :=
  bif i.blt 5708 then databaseRRRLLLRRLL i else databaseRRRLLLRRLR i

noncomputable def databaseRRRLLLRRRL (i : Nat) : Clause :=
  bif i == 5714 then [(16, false), (18, true), (9, true)] else
  bif i == 5715 then [(80, false), (114, false), (13, false)] else
  bif i == 5716 then [(18, true), (9, true)] else
  bif i == 5717 then [(93, true), (72, true), (79, false), (83, false), (64, false), (132, true), (10, false), (105, true), (9, true)] else
  bif i == 5718 then [(76, false), (64, false), (132, true), (10, false), (110, false), (9, true)] else
  bif i == 5719 then [(64, false), (132, true), (10, false), (16, true), (9, true)] else
  []

noncomputable def databaseRRRLLLRRRR (i : Nat) : Clause :=
  bif i == 5720 then [(132, true), (10, false), (16, true), (9, true)] else
  bif i == 5721 then [(6, true), (80, true), (64, true), (79, false), (15, false), (93, true), (10, false), (133, true), (9, true)] else
  bif i == 5722 then [(64, true), (79, false), (15, false), (14, false), (93, true), (10, false), (133, true), (9, true)] else
  bif i == 5723 then [(10, false), (16, true), (9, true)] else
  bif i == 5724 then [(93, true), (64, false), (16, true), (9, true)] else
  bif i == 5725 then [(64, false), (16, true), (9, true)] else
  bif i == 5726 then [(141, true), (16, true), (9, true)] else
  []

noncomputable def databaseRRRLLLRRR (i : Nat) : Clause :=
  bif i.blt 5720 then databaseRRRLLLRRRL i else databaseRRRLLLRRRR i

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i.blt 5714 then databaseRRRLLLRRL i else databaseRRRLLLRRR i

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 5702 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 5677 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLLLL (i : Nat) : Clause :=
  bif i == 5727 then [(104, true), (16, true), (9, true)] else
  bif i == 5728 then [(16, true), (9, true)] else
  bif i == 5729 then [(132, true), (93, true), (10, true), (9, true)] else
  bif i == 5730 then [(80, false), (7, false), (93, true), (64, true), (10, true), (9, true)] else
  bif i == 5731 then [(7, false), (93, true), (64, true), (10, true), (9, true)] else
  bif i == 5732 then [(93, true), (64, true), (10, true), (9, true)] else
  []

noncomputable def databaseRRRLLRLLLR (i : Nat) : Clause :=
  bif i == 5733 then [(76, true), (141, true), (9, true)] else
  bif i == 5734 then [(12, false), (141, true), (9, true)] else
  bif i == 5735 then [(1, true), (86, true), (14, false), (64, true), (10, true), (9, true)] else
  bif i == 5736 then [(11, false), (7, false), (104, true), (133, true), (64, true), (9, true)] else
  bif i == 5737 then [(7, false), (86, true), (104, true), (64, true), (10, true), (9, true)] else
  bif i == 5738 then [(86, true), (104, true), (64, true), (10, true), (9, true)] else
  []

noncomputable def databaseRRRLLRLLL (i : Nat) : Clause :=
  bif i.blt 5733 then databaseRRRLLRLLLL i else databaseRRRLLRLLLR i

noncomputable def databaseRRRLLRLLRL (i : Nat) : Clause :=
  bif i == 5739 then [(104, true), (64, true), (10, true), (9, true)] else
  bif i == 5740 then [(64, true), (10, true), (9, true)] else
  bif i == 5741 then [(80, false), (3, true), (55, false), (85, true), (94, true), (7, false), (8, false)] else
  bif i == 5742 then [(3, true), (55, false), (94, true), (7, false), (10, true), (9, true)] else
  bif i == 5743 then [(3, false), (113, false), (7, false), (10, true), (9, true)] else
  bif i == 5744 then [(104, false), (7, false), (10, true), (9, true)] else
  []

noncomputable def databaseRRRLLRLLRR (i : Nat) : Clause :=
  bif i == 5745 then [(94, true), (7, false), (10, true), (9, true)] else
  bif i == 5746 then [(7, false), (10, true), (9, true)] else
  bif i == 5747 then [(10, true), (9, true)] else
  bif i == 5748 then [(94, false), (71, false), (9, true)] else
  bif i == 5749 then [(80, false), (7, true), (9, true)] else
  bif i == 5750 then [(113, false), (141, true), (64, true), (11, false), (79, false), (9, true)] else
  bif i == 5751 then [(85, false), (11, false), (79, false), (94, true), (9, true)] else
  []

noncomputable def databaseRRRLLRLLR (i : Nat) : Clause :=
  bif i.blt 5745 then databaseRRRLLRLLRL i else databaseRRRLLRLLRR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i.blt 5739 then databaseRRRLLRLLL i else databaseRRRLLRLLR i

noncomputable def databaseRRRLLRLRLL (i : Nat) : Clause :=
  bif i == 5752 then [(3, false), (141, true), (104, true), (6, false), (11, false), (65, true), (9, true)] else
  bif i == 5753 then [(141, true), (104, true), (6, false), (11, false), (65, true), (9, true)] else
  bif i == 5754 then [(104, true), (6, false), (11, false), (65, true), (84, false), (79, false), (9, true)] else
  bif i == 5755 then [(64, true), (133, true), (6, false), (11, false), (9, true)] else
  bif i == 5756 then [(12, true), (7, true), (9, true)] else
  bif i == 5757 then [(11, false), (7, true), (9, true)] else
  []

noncomputable def databaseRRRLLRLRLR (i : Nat) : Clause :=
  bif i == 5758 then [(7, true), (9, true)] else
  bif i == 5759 then [(12, false), (9, true)] else
  bif i == 5760 then [(15, false), (93, true), (133, true), (6, false), (11, false), (9, true)] else
  bif i == 5761 then [(93, true), (133, true), (6, false), (11, false), (9, true)] else
  bif i == 5762 then [(133, true), (6, false), (11, false), (9, true)] else
  bif i == 5763 then [(113, true), (93, true), (17, true), (13, false), (104, true), (18, false), (8, false)] else
  []

noncomputable def databaseRRRLLRLRL (i : Nat) : Clause :=
  bif i.blt 5758 then databaseRRRLLRLRLL i else databaseRRRLLRLRLR i

noncomputable def databaseRRRLLRLRRL (i : Nat) : Clause :=
  bif i == 5764 then [(133, false), (9, true)] else
  bif i == 5765 then [(64, true), (11, false), (9, true)] else
  bif i == 5766 then [(11, false), (9, true)] else
  bif i == 5767 then [(104, true), (9, true)] else
  bif i == 5768 then [(9, true)] else
  bif i == 5769 then [(23, true), (15, false), (113, false), (104, false), (18, false), (13, false), (16, false), (10, false)] else
  []

noncomputable def databaseRRRLLRLRRR (i : Nat) : Clause :=
  bif i == 5770 then [(93, false), (20, false), (127, false), (28, true), (3, true), (23, false), (15, false), (113, false), (140, false), (18, false), (13, false), (12, true), (16, false), (14, false), (10, false), (78, false)] else
  bif i == 5771 then [(20, false), (127, false), (23, false), (15, false), (113, false), (140, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5772 then [(123, false), (23, false), (15, false), (113, false), (140, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5773 then [(22, false), (133, true), (18, false), (13, false), (16, false), (14, false), (10, false)] else
  bif i == 5774 then [(20, true), (113, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5775 then [(93, true), (3, true), (7, true), (133, true), (18, false), (13, false), (12, true), (16, false), (14, false), (83, false), (10, false)] else
  bif i == 5776 then [(6, false), (61, false), (132, true), (15, true), (7, true), (94, true), (18, false), (13, false), (12, true), (14, false), (10, false)] else
  []

noncomputable def databaseRRRLLRLRR (i : Nat) : Clause :=
  bif i.blt 5770 then databaseRRRLLRLRRL i else databaseRRRLLRLRRR i

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i.blt 5764 then databaseRRRLLRLRL i else databaseRRRLLRLRR i

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 5752 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRLLL (i : Nat) : Clause :=
  bif i == 5777 then [(23, false), (7, true), (113, false), (140, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5778 then [(19, false), (113, false), (104, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5779 then [(113, false), (104, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5780 then [(133, true), (17, false), (18, false), (13, false), (16, false), (14, false), (10, false)] else
  bif i == 5781 then [(17, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5782 then [(133, false), (17, true), (18, false), (13, false), (142, true), (8, false)] else
  []

noncomputable def databaseRRRLLRRLLR (i : Nat) : Clause :=
  bif i == 5783 then [(7, false), (22, true), (133, true), (109, false), (18, false), (13, false), (12, true), (16, false), (10, false), (8, false)] else
  bif i == 5784 then [(94, true), (61, false), (79, false), (84, false), (7, true), (18, false), (14, false), (10, false)] else
  bif i == 5785 then [(23, false), (4, true), (11, true), (15, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5786 then [(4, true), (11, true), (15, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5787 then [(11, true), (15, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5788 then [(23, true), (72, false), (15, false), (22, true), (133, true), (18, false), (13, false), (16, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLLRRLL (i : Nat) : Clause :=
  bif i.blt 5783 then databaseRRRLLRRLLL i else databaseRRRLLRRLLR i

noncomputable def databaseRRRLLRRLRL (i : Nat) : Clause :=
  bif i == 5789 then [(120, true), (30, true), (28, true), (23, false), (26, true), (2, false), (280, true), (20, false), (4, false), (11, false), (15, false), (129, true), (123, false), (18, false), (14, false)] else
  bif i == 5790 then [(65, true), (280, true), (4, false), (113, true), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5791 then [(128, true), (2, true), (6, false), (66, true), (4, false), (3, true), (11, false), (15, false), (123, false), (133, true), (16, false), (14, false), (10, false)] else
  bif i == 5792 then [(4, false), (113, true), (93, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5793 then [(128, false), (4, true), (3, true), (11, false), (15, false), (133, true), (109, false), (18, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5794 then [(2, true), (5, true), (23, false), (4, true), (3, true), (11, false), (7, true), (18, false), (13, false), (16, false), (83, false), (8, false)] else
  []

noncomputable def databaseRRRLLRRLRR (i : Nat) : Clause :=
  bif i == 5795 then [(20, false), (21, false), (4, true), (3, true), (15, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5796 then [(2, false), (132, false), (4, true), (3, true), (11, false), (15, false), (109, false), (18, false), (12, true), (14, false), (10, false), (8, false)] else
  bif i == 5797 then [(21, false), (4, true), (3, true), (15, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5798 then [(113, true), (93, false), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5799 then [(113, false), (141, true), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5800 then [(113, true), (18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5801 then [(18, false), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLLRRLR (i : Nat) : Clause :=
  bif i.blt 5795 then databaseRRRLLRRLRL i else databaseRRRLLRRLRR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i.blt 5789 then databaseRRRLLRRLL i else databaseRRRLLRRLR i

noncomputable def databaseRRRLLRRRLL (i : Nat) : Clause :=
  bif i == 5802 then [(21, false), (20, false), (104, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5803 then [(23, true), (104, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5804 then [(123, false), (11, false), (21, true), (20, false), (23, false), (15, false), (280, true), (65, true), (133, true), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5805 then [(20, false), (104, true), (280, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5806 then [(104, true), (280, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5807 then [(20, true), (104, false), (18, true), (13, false), (16, false), (14, false), (10, false)] else
  []

noncomputable def databaseRRRLLRRRLR (i : Nat) : Clause :=
  bif i == 5808 then [(19, false), (23, false), (280, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5809 then [(23, false), (280, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5810 then [(280, true), (93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5811 then [(93, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5812 then [(65, true), (13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5813 then [(13, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5814 then [(141, true), (6, false), (11, false), (20, false), (66, true), (13, true), (16, false), (14, false), (10, false)] else
  []

noncomputable def databaseRRRLLRRRL (i : Nat) : Clause :=
  bif i.blt 5808 then databaseRRRLLRRRLL i else databaseRRRLLRRRLR i

noncomputable def databaseRRRLLRRRRL (i : Nat) : Clause :=
  bif i == 5815 then [(132, true), (2, true), (18, false), (93, true), (6, false), (11, false), (16, false), (14, false)] else
  bif i == 5816 then [(125, true), (18, false), (15, false), (84, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5817 then [(18, false), (15, false), (84, true), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5818 then [(15, false), (84, true), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5819 then [(84, true), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5820 then [(29, true), (32, true), (31, true), (33, true), (24, false), (26, true), (21, false), (17, false), (6, false), (18, false), (280, true)] else
  []

noncomputable def databaseRRRLLRRRRR (i : Nat) : Clause :=
  bif i == 5821 then [(28, false), (232, true), (17, false), (4, false), (6, false), (16, false)] else
  bif i == 5822 then [(15, true), (6, false), (18, false), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5823 then [(6, false), (18, false), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5824 then [(15, false), (125, true), (4, true), (127, false), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5825 then [(64, true), (4, true), (6, true), (85, true), (16, false), (10, false)] else
  bif i == 5826 then [(4, true), (18, false), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5827 then [(18, false), (280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLLRRRR (i : Nat) : Clause :=
  bif i.blt 5821 then databaseRRRLLRRRRL i else databaseRRRLLRRRRR i

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i.blt 5815 then databaseRRRLLRRRL i else databaseRRRLLRRRR i

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 5802 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 5777 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 5727 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLLLL (i : Nat) : Clause :=
  bif i == 5828 then [(280, true), (20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5829 then [(20, false), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5830 then [(4, true), (18, false), (64, true), (85, true), (16, false), (14, false), (10, false)] else
  bif i == 5831 then [(18, false), (64, true), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5832 then [(64, true), (16, false), (14, false), (10, false), (8, false)] else
  bif i == 5833 then [(18, true), (16, false), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRLLLLR (i : Nat) : Clause :=
  bif i == 5834 then [(16, false), (14, false), (10, false), (8, false)] else
  bif i == 5835 then [(133, true), (20, true), (55, false), (22, true), (104, false), (16, true), (14, false), (83, false)] else
  bif i == 5836 then [(133, false), (12, true), (13, true), (16, true), (14, false), (83, false), (8, false)] else
  bif i == 5837 then [(64, true), (20, false), (55, false), (12, true), (13, true), (14, false), (10, false), (8, false)] else
  bif i == 5838 then [(6, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5839 then [(110, false), (12, false), (64, false), (127, false), (18, false), (13, true), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRLLLL (i : Nat) : Clause :=
  bif i.blt 5834 then databaseRRRLRLLLLL i else databaseRRRLRLLLLR i

noncomputable def databaseRRRLRLLLRL (i : Nat) : Clause :=
  bif i == 5840 then [(64, false), (133, true), (22, true), (20, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5841 then [(3, false), (28, true), (21, false), (7, false), (12, false), (24, false), (25, false), (26, true), (280, true), (23, false), (17, false), (18, false), (10, false)] else
  bif i == 5842 then [(30, false), (27, true), (40, true), (29, false), (1, false), (28, true), (4, false), (12, false), (24, false), (25, false), (26, true), (280, true), (23, false), (17, false), (18, false), (14, false), (10, false)] else
  bif i == 5843 then [(29, false), (1, false), (28, true), (21, false), (4, false), (7, false), (12, false), (24, false), (25, false), (26, true), (280, true), (23, false), (17, false), (18, false), (14, false), (10, false)] else
  bif i == 5844 then [(17, false), (64, true), (133, true), (22, true), (20, false), (6, true), (18, false), (13, true), (14, false), (10, false), (8, false)] else
  bif i == 5845 then [(133, true), (22, true), (20, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRLLLRR (i : Nat) : Clause :=
  bif i == 5846 then [(133, false), (20, false), (13, true), (83, false), (10, false), (143, true)] else
  bif i == 5847 then [(92, true), (22, false), (20, false), (6, true), (13, true), (14, false), (10, false), (8, false)] else
  bif i == 5848 then [(64, true), (22, false), (20, false), (6, true), (18, false), (13, true), (85, true), (14, false), (10, false), (8, false)] else
  bif i == 5849 then [(15, true), (11, true), (7, false), (72, true), (84, true), (142, true), (22, false), (13, true), (65, true), (93, true), (16, true)] else
  bif i == 5850 then [(4, true), (2, true), (15, false), (20, false), (65, true), (10, false)] else
  bif i == 5851 then [(17, false), (15, false), (12, false), (7, false), (92, false), (22, false), (133, true), (20, false), (18, false), (140, false), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5852 then [(20, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRLLLR (i : Nat) : Clause :=
  bif i.blt 5846 then databaseRRRLRLLLRL i else databaseRRRLRLLLRR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i.blt 5840 then databaseRRRLRLLLL i else databaseRRRLRLLLR i

noncomputable def databaseRRRLRLLRLL (i : Nat) : Clause :=
  bif i == 5853 then [(84, true), (72, true), (7, false), (4, true), (15, false), (17, false), (133, true), (22, false), (20, true), (6, true), (18, false), (93, true), (109, false), (10, false), (8, false)] else
  bif i == 5854 then [(64, true), (7, false), (4, true)] else
  bif i == 5855 then [(7, false), (4, true), (15, false), (17, false), (133, true), (22, false), (20, true), (6, true), (18, false), (93, true), (109, false), (10, false), (8, false)] else
  bif i == 5856 then [(142, true), (22, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5857 then [(22, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5858 then [(110, false), (18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  []

noncomputable def databaseRRRLRLLRLR (i : Nat) : Clause :=
  bif i == 5859 then [(18, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5860 then [(20, true), (17, false), (114, false), (133, true), (14, false), (10, false), (8, false)] else
  bif i == 5861 then [(92, true), (20, false), (17, false), (110, false), (13, true), (14, false), (10, false), (8, false)] else
  bif i == 5862 then [(17, false), (13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5863 then [(13, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5864 then [(27, true), (22, false), (182, true), (26, true), (30, true), (29, true), (25, false), (19, false)] else
  []

noncomputable def databaseRRRLRLLRL (i : Nat) : Clause :=
  bif i.blt 5859 then databaseRRRLRLLRLL i else databaseRRRLRLLRLR i

noncomputable def databaseRRRLRLLRRL (i : Nat) : Clause :=
  bif i == 5865 then [(27, false), (11, false), (3, false), (15, false), (132, true)] else
  bif i == 5866 then [(15, false), (132, true), (20, false), (17, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5867 then [(132, true), (20, false), (17, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5868 then [(20, false), (17, true), (93, true), (14, false), (10, false), (8, false)] else
  bif i == 5869 then [(84, false), (3, true), (15, true), (132, true), (14, true)] else
  bif i == 5870 then [(13, false), (17, true), (84, true), (105, false), (15, true), (132, true), (10, true), (20, false)] else
  []

noncomputable def databaseRRRLRLLRRR (i : Nat) : Clause :=
  bif i == 5871 then [(17, true), (84, true), (15, true), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5872 then [(83, true), (12, false), (18, false), (65, true), (22, false), (17, false), (24, false)] else
  bif i == 5873 then [(13, true), (22, false), (17, false), (72, true), (3, true), (15, true), (24, false), (10, true), (14, true)] else
  bif i == 5874 then [(64, true), (13, false), (17, false), (60, false)] else
  bif i == 5875 then [(7, true), (8, false), (13, false), (17, false), (72, true), (105, false)] else
  bif i == 5876 then [(3, true), (15, true), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5877 then [(13, false), (17, false), (3, false), (105, false), (132, true), (10, true)] else
  []

noncomputable def databaseRRRLRLLRR (i : Nat) : Clause :=
  bif i.blt 5871 then databaseRRRLRLLRRL i else databaseRRRLRLLRRR i

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i.blt 5865 then databaseRRRLRLLRL i else databaseRRRLRLLRR i

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 5853 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRLLL (i : Nat) : Clause :=
  bif i == 5878 then [(84, true), (15, true), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5879 then [(15, true), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5880 then [(16, false), (8, true), (18, false), (13, false), (15, false), (132, true), (10, true), (104, false)] else
  bif i == 5881 then [(18, false), (13, false), (3, false), (17, true), (84, false), (15, false), (132, true), (10, true), (104, false), (20, false)] else
  bif i == 5882 then [(13, false), (3, false), (17, true), (84, false), (15, false), (132, true), (10, true), (104, false), (20, false)] else
  bif i == 5883 then [(105, false), (17, true), (84, false), (15, false), (132, true), (10, true)] else
  []

noncomputable def databaseRRRLRLRLLR (i : Nat) : Clause :=
  bif i == 5884 then [(85, true), (79, false), (8, false), (16, false), (3, true), (13, false), (65, true), (15, false), (132, true), (10, true)] else
  bif i == 5885 then [(16, false), (18, false), (3, true), (13, false), (65, true), (15, false), (132, true), (10, true), (104, false)] else
  bif i == 5886 then [(18, false), (3, true), (13, false), (17, true), (84, false), (15, false), (132, true), (10, true), (104, false)] else
  bif i == 5887 then [(17, true), (84, false), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5888 then [(13, false), (64, true), (17, false), (15, false), (132, true), (10, true)] else
  bif i == 5889 then [(32, true), (194, false), (219, false), (180, false), (280, true), (15, false), (24, false)] else
  []

noncomputable def databaseRRRLRLRLL (i : Nat) : Clause :=
  bif i.blt 5884 then databaseRRRLRLRLLL i else databaseRRRLRLRLLR i

noncomputable def databaseRRRLRLRLRL (i : Nat) : Clause :=
  bif i == 5890 then [(8, false), (76, true), (110, true), (5, false), (280, true), (17, false), (15, false), (132, true), (20, false)] else
  bif i == 5891 then [(7, false), (76, true), (64, true), (22, false), (17, false)] else
  bif i == 5892 then [(76, true), (110, true), (114, false), (64, true), (280, true), (17, false), (15, false), (132, true), (10, true), (20, false)] else
  bif i == 5893 then [(16, false), (29, true), (6, false), (11, false), (64, true), (280, true), (22, false), (132, true)] else
  bif i == 5894 then [(6, false), (11, false), (79, false), (110, true), (13, true), (64, true), (17, false), (92, false), (15, false), (132, true), (20, false)] else
  bif i == 5895 then [(219, false), (260, true), (39, false), (180, false), (26, false), (32, true), (8, false), (280, true), (17, false), (15, false), (24, false)] else
  []

noncomputable def databaseRRRLRLRLRR (i : Nat) : Clause :=
  bif i == 5896 then [(11, false), (79, false), (13, true), (64, true), (17, false), (92, false), (15, false), (132, true), (14, true), (20, false)] else
  bif i == 5897 then [(7, false), (12, false), (64, true), (22, false), (17, false)] else
  bif i == 5898 then [(84, false), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5899 then [(64, true), (3, true), (76, true), (22, false), (17, false), (72, true)] else
  bif i == 5900 then [(5, false), (6, false), (17, false), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5901 then [(12, false), (56, true), (7, false), (5, true), (6, false), (17, false), (15, false), (132, true), (78, false), (14, true)] else
  bif i == 5902 then [(12, true), (5, true), (93, true), (84, true), (15, false), (19, false), (74, false)] else
  []

noncomputable def databaseRRRLRLRLR (i : Nat) : Clause :=
  bif i.blt 5896 then databaseRRRLRLRLRL i else databaseRRRLRLRLRR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i.blt 5890 then databaseRRRLRLRLL i else databaseRRRLRLRLR i

noncomputable def databaseRRRLRLRRLL (i : Nat) : Clause :=
  bif i == 5903 then [(6, false), (17, false), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5904 then [(17, false), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5905 then [(6, true), (132, true), (10, true), (14, true), (20, false)] else
  bif i == 5906 then [(76, true), (7, false), (6, false), (17, true), (15, false), (132, true), (10, true), (14, true)] else
  bif i == 5907 then [(11, false), (5, true), (79, false), (7, false), (84, true), (15, false), (19, false), (74, false)] else
  bif i == 5908 then [(7, false), (132, true), (10, true), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRLRRLR (i : Nat) : Clause :=
  bif i == 5909 then [(132, true), (10, true), (14, true), (20, false)] else
  bif i == 5910 then [(72, true), (76, true), (15, false), (7, true), (115, true), (132, false), (14, true)] else
  bif i == 5911 then [(17, false), (79, true), (76, true), (15, false), (7, true), (10, true), (14, true), (20, false)] else
  bif i == 5912 then [(17, true), (110, true), (72, false), (12, false), (115, true), (132, false), (104, false), (20, false)] else
  bif i == 5913 then [(76, true), (15, false), (7, true), (10, true), (14, true), (20, false)] else
  bif i == 5914 then [(13, true), (12, false), (17, false), (114, true), (79, false), (7, true), (14, true)] else
  []

noncomputable def databaseRRRLRLRRL (i : Nat) : Clause :=
  bif i.blt 5909 then databaseRRRLRLRRLL i else databaseRRRLRLRRLR i

noncomputable def databaseRRRLRLRRRL (i : Nat) : Clause :=
  bif i == 5915 then [(93, true), (13, false), (17, false), (79, false), (7, true)] else
  bif i == 5916 then [(12, false), (17, false), (15, false), (7, true), (10, true), (14, true), (20, false)] else
  bif i == 5917 then [(13, false), (12, true), (17, false), (114, true), (76, false), (15, false), (7, true), (74, false), (94, true)] else
  bif i == 5918 then [(17, false), (15, false), (7, true), (10, true), (14, true), (20, false)] else
  bif i == 5919 then [(15, false), (7, true), (10, true), (14, true), (20, false)] else
  bif i == 5920 then [(7, true), (10, true), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRLRRRR (i : Nat) : Clause :=
  bif i == 5921 then [(15, true), (93, true), (114, true), (76, false), (13, false), (17, false), (7, false), (10, true), (14, true)] else
  bif i == 5922 then [(93, true), (114, true), (76, false), (13, false), (17, false), (7, false), (10, true), (14, true)] else
  bif i == 5923 then [(13, false), (17, false), (10, true), (14, true), (20, false)] else
  bif i == 5924 then [(28, true), (1, false), (2, false), (32, true), (29, true), (11, false), (21, false), (25, false), (280, true), (23, false), (18, false), (16, false), (17, false)] else
  bif i == 5925 then [(64, true), (12, true), (21, false), (25, false), (280, true), (23, false), (18, false), (16, false), (85, true), (17, false), (7, false), (10, true)] else
  bif i == 5926 then [(22, false), (76, false), (280, true), (23, false), (19, true), (18, false), (16, false), (93, true), (133, true), (15, false), (17, false), (7, false), (10, true), (20, false)] else
  bif i == 5927 then [(76, false), (280, true), (128, true), (23, false), (19, true), (18, false), (16, false), (93, true), (133, true), (15, false), (17, false), (7, false), (10, true), (20, false)] else
  []

noncomputable def databaseRRRLRLRRR (i : Nat) : Clause :=
  bif i.blt 5921 then databaseRRRLRLRRRL i else databaseRRRLRLRRRR i

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i.blt 5915 then databaseRRRLRLRRL i else databaseRRRLRLRRR i

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 5903 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 5878 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLLLL (i : Nat) : Clause :=
  bif i == 5928 then [(109, true), (133, true), (141, false), (15, false), (17, false), (7, false), (10, true), (20, false)] else
  bif i == 5929 then [(17, false), (10, true), (14, true), (20, false)] else
  bif i == 5930 then [(110, false), (115, true), (132, false), (14, true)] else
  bif i == 5931 then [(12, false), (65, true), (79, false), (72, true), (15, false), (16, false), (93, true), (18, false), (7, false), (20, false)] else
  bif i == 5932 then [(10, true), (14, true), (20, false)] else
  bif i == 5933 then [(7, true), (65, true), (72, true), (23, false), (18, false), (15, false), (13, false), (10, false), (20, false)] else
  []

noncomputable def databaseRRRLRRLLLR (i : Nat) : Clause :=
  bif i == 5934 then [(132, false), (15, false), (13, false), (16, false), (17, true), (14, true), (20, false)] else
  bif i == 5935 then [(93, true), (18, false), (21, false), (5, true), (23, false), (19, false), (15, false), (13, false), (16, false), (10, false), (104, false)] else
  bif i == 5936 then [(181, false), (191, false), (29, false), (32, true), (280, true), (24, false), (19, false), (15, false)] else
  bif i == 5937 then [(6, false), (11, false), (65, true), (280, true), (18, false), (21, false), (30, true), (5, true), (132, true), (15, false), (13, false), (16, false), (20, false)] else
  bif i == 5938 then [(65, true), (280, true), (18, false), (132, true), (85, true), (15, false), (13, false), (16, false), (10, false), (20, false)] else
  bif i == 5939 then [(18, false), (132, true), (85, true), (15, false), (13, false), (16, false), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRRLLL (i : Nat) : Clause :=
  bif i.blt 5934 then databaseRRRLRRLLLL i else databaseRRRLRRLLLR i

noncomputable def databaseRRRLRRLLRL (i : Nat) : Clause :=
  bif i == 5940 then [(15, false), (13, false), (16, false), (17, true), (14, true), (20, false)] else
  bif i == 5941 then [(13, false), (16, false), (17, true), (14, true), (20, false)] else
  bif i == 5942 then [(16, false), (17, true), (14, true), (20, false)] else
  bif i == 5943 then [(18, false), (92, true), (110, false), (14, true), (20, false)] else
  bif i == 5944 then [(105, false), (17, true), (14, true), (20, false)] else
  bif i == 5945 then [(17, true), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRRLLRR (i : Nat) : Clause :=
  bif i == 5946 then [(13, false), (113, false), (15, false), (18, false), (14, true), (20, false)] else
  bif i == 5947 then [(7, false), (56, true), (6, true), (182, true), (30, true), (26, true), (23, false), (142, true), (84, true), (105, false), (16, true), (15, false), (17, false)] else
  bif i == 5948 then [(56, true), (6, true), (17, false), (182, true), (30, true), (26, true), (23, false), (142, true), (84, true), (105, false), (16, true), (15, false)] else
  bif i == 5949 then [(6, true), (182, true), (60, false), (30, true), (26, true), (23, false), (142, true), (84, true), (93, true), (105, false), (16, true), (15, false), (17, false)] else
  bif i == 5950 then [(280, true), (142, true), (16, true), (15, false), (18, false), (14, true), (20, false)] else
  bif i == 5951 then [(142, true), (16, true), (15, false), (18, false), (14, true), (20, false)] else
  bif i == 5952 then [(92, true), (64, false), (15, false), (18, false), (20, false)] else
  []

noncomputable def databaseRRRLRRLLR (i : Nat) : Clause :=
  bif i.blt 5946 then databaseRRRLRRLLRL i else databaseRRRLRRLLRR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i.blt 5940 then databaseRRRLRRLLL i else databaseRRRLRRLLR i

noncomputable def databaseRRRLRRLRLL (i : Nat) : Clause :=
  bif i == 5953 then [(83, true), (15, false), (18, false)] else
  bif i == 5954 then [(127, true), (16, false), (18, false), (20, false)] else
  bif i == 5955 then [(12, false), (15, false), (18, false), (14, true), (20, false)] else
  bif i == 5956 then [(133, false), (12, true), (83, false), (16, false), (15, false), (14, true), (20, false)] else
  bif i == 5957 then [(25, true), (23, false), (128, true), (133, true), (19, true)] else
  bif i == 5958 then [(7, false), (32, true), (27, true), (56, true), (30, true), (11, false), (72, true), (280, true), (21, false), (16, false), (18, false), (10, false), (20, false)] else
  []

noncomputable def databaseRRRLRRLRLR (i : Nat) : Clause :=
  bif i == 5959 then [(7, true), (56, true), (109, true), (13, true), (11, false), (72, true), (65, true), (83, false), (19, true), (142, true), (15, false), (10, false), (20, false)] else
  bif i == 5960 then [(141, false), (15, false), (18, false), (14, true), (20, false)] else
  bif i == 5961 then [(15, false), (18, false), (14, true), (20, false)] else
  bif i == 5962 then [(16, false), (18, false), (14, true), (20, false)] else
  bif i == 5963 then [(132, false), (114, false), (15, true), (18, false), (17, false), (14, true)] else
  bif i == 5964 then [(12, false), (92, true), (24, false), (22, false), (18, false), (17, false), (10, false)] else
  []

noncomputable def databaseRRRLRRLRL (i : Nat) : Clause :=
  bif i.blt 5959 then databaseRRRLRRLRLL i else databaseRRRLRRLRLR i

noncomputable def databaseRRRLRRLRRL (i : Nat) : Clause :=
  bif i == 5965 then [(7, true), (142, false), (18, false), (14, true), (20, false)] else
  bif i == 5966 then [(171, false), (142, false), (18, false), (14, true), (20, false)] else
  bif i == 5967 then [(142, false), (18, false), (14, true), (20, false)] else
  bif i == 5968 then [(7, false), (13, false), (132, true), (93, true), (18, false), (17, false), (10, false), (14, true)] else
  bif i == 5969 then [(18, false), (14, true), (20, false)] else
  bif i == 5970 then [(64, true), (72, false), (116, true), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRRLRRR (i : Nat) : Clause :=
  bif i == 5971 then [(84, true), (6, true), (7, true)] else
  bif i == 5972 then [(141, true), (18, true), (17, false), (104, false)] else
  bif i == 5973 then [(6, true), (7, true), (14, true), (20, false)] else
  bif i == 5974 then [(13, false), (6, false), (7, true), (18, true), (17, false), (10, false), (104, false)] else
  bif i == 5975 then [(110, false), (7, true), (14, true), (20, false)] else
  bif i == 5976 then [(8, false), (7, true), (14, true), (20, false)] else
  bif i == 5977 then [(7, true), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRRLRR (i : Nat) : Clause :=
  bif i.blt 5971 then databaseRRRLRRLRRL i else databaseRRRLRRLRRR i

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i.blt 5965 then databaseRRRLRRLRL i else databaseRRRLRRLRR i

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 5953 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRLLL (i : Nat) : Clause :=
  bif i == 5978 then [(142, true), (13, true), (65, true), (3, true), (6, false), (15, false), (14, true), (20, false)] else
  bif i == 5979 then [(13, true), (65, true), (3, true), (6, false), (15, false), (14, true), (20, false)] else
  bif i == 5980 then [(65, true), (3, true), (6, false), (15, false), (14, true), (20, false)] else
  bif i == 5981 then [(3, true), (6, false), (15, false), (14, true), (20, false)] else
  bif i == 5982 then [(6, false), (15, false), (14, true), (20, false)] else
  bif i == 5983 then [(105, false), (3, false), (15, false), (14, true), (20, false)] else
  []

noncomputable def databaseRRRLRRRLLR (i : Nat) : Clause :=
  bif i == 5984 then [(110, false), (13, false), (17, false), (10, false), (104, false)] else
  bif i == 5985 then [(13, false), (15, false), (14, true), (20, false)] else
  bif i == 5986 then [(15, false), (14, true), (20, false)] else
  bif i == 5987 then [(13, true), (15, true), (18, true), (14, true)] else
  bif i == 5988 then [(14, true), (20, false)] else
  bif i == 5989 then [(10, false), (110, true), (16, false), (15, true), (18, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRLRRRLL (i : Nat) : Clause :=
  bif i.blt 5984 then databaseRRRLRRRLLL i else databaseRRRLRRRLLR i

noncomputable def databaseRRRLRRRLRL (i : Nat) : Clause :=
  bif i == 5990 then [(8, true), (79, false), (72, true), (93, true), (15, true), (18, true), (142, true)] else
  bif i == 5991 then [(110, true), (16, false), (15, true), (18, true), (13, false), (20, false)] else
  bif i == 5992 then [(64, true), (132, true), (72, true), (16, false), (85, true), (15, true), (13, false), (20, false)] else
  bif i == 5993 then [(8, false), (132, true), (16, false), (93, true), (15, true), (13, false), (20, false)] else
  bif i == 5994 then [(16, false), (15, true), (18, true), (13, false), (20, false)] else
  bif i == 5995 then [(15, true), (18, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRLRRRLRR (i : Nat) : Clause :=
  bif i == 5996 then [(72, true), (11, true), (132, true), (93, true), (8, true), (15, false), (13, false), (20, false)] else
  bif i == 5997 then [(11, true), (132, true), (93, true), (8, true), (15, false), (13, false), (20, false)] else
  bif i == 5998 then [(11, false), (93, true), (8, true), (15, false), (13, false), (20, false)] else
  bif i == 5999 then [(114, true), (16, true), (18, true), (13, false)] else
  bif i == 6000 then [(132, true), (8, true), (93, true), (20, false), (15, false), (13, false)] else
  bif i == 6001 then [(11, false), (114, false), (15, false), (13, false), (20, false)] else
  bif i == 6002 then [(10, true), (11, true), (93, true), (132, true), (80, true), (15, false), (13, false), (14, false)] else
  []

noncomputable def databaseRRRLRRRLR (i : Nat) : Clause :=
  bif i.blt 5996 then databaseRRRLRRRLRL i else databaseRRRLRRRLRR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i.blt 5990 then databaseRRRLRRRLL i else databaseRRRLRRRLR i

noncomputable def databaseRRRLRRRRLL (i : Nat) : Clause :=
  bif i == 6003 then [(114, false), (15, false), (13, false), (20, false)] else
  bif i == 6004 then [(28, true), (26, true), (25, false), (32, true), (29, true), (22, false), (23, false), (280, true), (4, false), (3, false), (6, false), (16, false), (13, false), (14, false)] else
  bif i == 6005 then [(31, true), (219, false), (170, false), (127, true), (25, false), (32, true), (29, true), (22, false), (23, false), (280, true), (3, false), (6, false), (16, false), (15, false), (20, false)] else
  bif i == 6006 then [(176, false), (181, true), (26, true), (32, true), (24, false), (29, true), (22, false), (23, false), (280, true), (3, false), (11, false), (0, false), (15, false), (13, false)] else
  bif i == 6007 then [(24, false), (93, true), (8, false), (18, true), (13, false), (20, false)] else
  bif i == 6008 then [(93, true), (8, false), (18, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRLRRRRLR (i : Nat) : Clause :=
  bif i == 6009 then [(11, false), (132, true), (141, true), (8, false), (16, false), (15, false), (94, true), (13, false), (14, false)] else
  bif i == 6010 then [(64, true), (27, true), (29, true), (60, false), (24, false), (23, false), (280, true), (8, false), (16, false), (20, false)] else
  bif i == 6011 then [(8, false), (18, true), (13, false), (20, false)] else
  bif i == 6012 then [(85, true), (21, false), (7, true), (132, true), (8, true), (104, true), (12, true), (16, false), (94, true), (78, false)] else
  bif i == 6013 then [(132, true), (8, true), (104, true), (16, false), (15, false), (113, false), (13, false), (14, false)] else
  bif i == 6014 then [(18, true), (13, false), (20, false)] else
  bif i == 6015 then [(19, false), (4, false), (1, false), (7, false), (129, true), (123, false), (13, false), (14, false)] else
  []

noncomputable def databaseRRRLRRRRL (i : Nat) : Clause :=
  bif i.blt 6009 then databaseRRRLRRRRLL i else databaseRRRLRRRRLR i

noncomputable def databaseRRRLRRRRRL (i : Nat) : Clause :=
  bif i == 6016 then [(29, true), (30, true), (27, true), (171, false), (23, false), (2, false), (28, true), (7, false), (280, true), (15, false), (14, false)] else
  bif i == 6017 then [(26, false), (219, false), (37, true), (29, false), (180, false), (23, false), (24, false), (2, false), (280, true), (15, false), (20, false)] else
  bif i == 6018 then [(64, true), (104, true), (110, true), (280, true), (11, true), (15, false), (86, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6019 then [(11, true), (15, false), (132, false), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6020 then [(85, true), (2, false), (7, true), (15, false), (12, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6021 then [(28, false), (29, true), (30, true), (24, false), (23, false), (170, false), (280, true), (16, false), (13, false), (20, false)] else
  []

noncomputable def databaseRRRLRRRRRR (i : Nat) : Clause :=
  bif i == 6022 then [(2, false), (280, true), (11, false), (15, false), (94, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6023 then [(10, true), (24, false), (55, false), (133, true), (11, false), (15, false), (94, true), (12, true), (16, false), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6024 then [(24, false), (2, true), (11, false), (15, false), (94, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6025 then [(6, false), (2, true), (11, false), (15, false), (94, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6026 then [(15, false), (132, false), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6027 then [(141, true), (11, false), (104, false), (132, false), (20, false)] else
  bif i == 6028 then [(21, false), (56, true), (6, false), (93, true), (11, false), (76, false), (16, false), (71, false), (18, false), (14, false)] else
  []

noncomputable def databaseRRRLRRRRR (i : Nat) : Clause :=
  bif i.blt 6022 then databaseRRRLRRRRRL i else databaseRRRLRRRRRR i

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i.blt 6016 then databaseRRRLRRRRL i else databaseRRRLRRRRR i

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  bif i.blt 6003 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  bif i.blt 5978 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  bif i.blt 5928 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  bif i.blt 5828 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLLLL (i : Nat) : Clause :=
  bif i == 6029 then [(11, false), (132, false), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6030 then [(93, true), (11, true), (12, true), (16, false), (8, true), (13, false)] else
  bif i == 6031 then [(132, false), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6032 then [(94, true), (11, true), (132, true), (12, true), (16, false), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6033 then [(10, false), (6, false), (11, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6034 then [(64, true), (280, true), (60, false), (29, true), (132, true), (22, true), (16, false), (18, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLLLR (i : Nat) : Clause :=
  bif i == 6035 then [(10, true), (11, true), (21, false), (132, true), (22, true), (12, true), (16, false), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6036 then [(11, true), (16, false), (8, true), (13, false), (20, false)] else
  bif i == 6037 then [(6, true), (11, false), (132, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6038 then [(16, false), (8, true), (13, false), (20, false)] else
  bif i == 6039 then [(85, true), (12, true), (65, true), (15, false), (7, true), (4, true), (8, true), (13, false), (20, false)] else
  bif i == 6040 then [(22, true), (3, false), (1, false), (64, true), (280, true), (141, true), (15, false), (11, false), (132, true), (18, false), (13, false), (14, false)] else
  []

noncomputable def databaseRRRRLLLLL (i : Nat) : Clause :=
  bif i.blt 6035 then databaseRRRRLLLLLL i else databaseRRRRLLLLLR i

noncomputable def databaseRRRRLLLLRL (i : Nat) : Clause :=
  bif i == 6041 then [(28, false), (194, false), (171, false), (22, false), (280, true), (11, false), (29, true), (25, false), (23, false), (19, false), (18, false), (13, false)] else
  bif i == 6042 then [(11, false), (132, true), (8, true), (13, false), (20, false)] else
  bif i == 6043 then [(64, true), (11, true), (132, true), (16, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6044 then [(93, true), (64, false), (11, true), (132, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6045 then [(65, true), (1, true), (6, false), (11, true), (132, true), (16, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6046 then [(12, true), (80, true), (65, false), (7, false), (6, false), (11, true), (132, true), (18, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLLRR (i : Nat) : Clause :=
  bif i == 6047 then [(12, false), (6, false), (141, true), (11, true), (132, true), (16, true), (8, true), (18, false), (13, false)] else
  bif i == 6048 then [(7, false), (6, false), (11, true), (132, true), (16, true), (8, true), (18, false), (13, false), (14, false)] else
  bif i == 6049 then [(6, false), (132, true), (8, true), (13, false), (20, false)] else
  bif i == 6050 then [(7, true), (6, true), (133, true), (64, false), (11, true), (132, true), (8, true), (18, false), (13, false)] else
  bif i == 6051 then [(85, false), (12, false), (7, false), (64, false), (60, false), (132, true), (16, true), (13, false)] else
  bif i == 6052 then [(140, true), (12, false), (133, true), (132, true), (18, false), (13, false)] else
  bif i == 6053 then [(12, false), (7, false), (72, false), (114, true), (133, true), (64, false), (76, false), (60, false), (132, true), (16, true), (18, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLLR (i : Nat) : Clause :=
  bif i.blt 6047 then databaseRRRRLLLLRL i else databaseRRRRLLLLRR i

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  bif i.blt 6041 then databaseRRRRLLLLL i else databaseRRRRLLLLR i

noncomputable def databaseRRRRLLLRLL (i : Nat) : Clause :=
  bif i == 6054 then [(132, true), (8, true), (13, false), (20, false)] else
  bif i == 6055 then [(11, true), (93, true), (17, false), (12, true), (8, true), (13, false)] else
  bif i == 6056 then [(104, false), (133, true), (12, true), (8, true), (13, false), (20, false)] else
  bif i == 6057 then [(93, true), (15, false), (12, true), (8, true), (13, false), (20, false)] else
  bif i == 6058 then [(133, true), (12, true), (8, true), (13, false), (20, false)] else
  bif i == 6059 then [(12, true), (8, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLLRLR (i : Nat) : Clause :=
  bif i == 6060 then [(104, true), (93, true), (8, true), (13, false), (20, false)] else
  bif i == 6061 then [(64, true), (22, false), (17, false), (85, true), (12, false), (8, true), (13, false)] else
  bif i == 6062 then [(93, true), (8, true), (13, false), (20, false)] else
  bif i == 6063 then [(8, true), (13, false), (20, false)] else
  bif i == 6064 then [(12, false), (6, true), (64, false), (132, false), (21, true), (104, true), (17, false), (133, true), (8, false), (13, false)] else
  bif i == 6065 then [(104, true), (110, true), (17, false), (133, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLLRL (i : Nat) : Clause :=
  bif i.blt 6060 then databaseRRRRLLLRLL i else databaseRRRRLLLRLR i

noncomputable def databaseRRRRLLLRRL (i : Nat) : Clause :=
  bif i == 6066 then [(12, true), (61, false), (85, true), (127, true), (132, true), (94, true), (11, true), (22, false), (17, false), (13, false)] else
  bif i == 6067 then [(104, false), (17, false), (109, false), (93, false), (13, false), (20, false)] else
  bif i == 6068 then [(17, false), (109, false), (93, false), (13, false), (20, false)] else
  bif i == 6069 then [(7, true), (11, true), (6, true), (3, true), (4, true), (94, true), (15, false), (18, false), (20, false)] else
  bif i == 6070 then [(7, false), (171, false), (182, true), (94, true), (15, false), (76, false), (132, true), (13, false), (20, false)] else
  bif i == 6071 then [(11, true), (7, true), (22, false), (3, true), (4, true), (94, true), (15, false), (18, false), (20, false)] else
  []

noncomputable def databaseRRRRLLLRRR (i : Nat) : Clause :=
  bif i == 6072 then [(22, false), (280, true), (94, true), (15, false), (76, false), (132, true), (13, false), (20, false)] else
  bif i == 6073 then [(11, false), (21, false), (22, true), (56, true), (29, true), (24, false), (25, false), (23, false), (128, true), (280, true), (15, false), (13, false), (20, false)] else
  bif i == 6074 then [(110, false), (93, false), (13, false), (20, false)] else
  bif i == 6075 then [(94, true), (84, false), (15, false), (79, false), (64, false), (10, true), (16, false), (3, true), (132, true), (8, false), (13, false)] else
  bif i == 6076 then [(85, true), (11, true), (15, false), (10, true), (12, true), (16, false), (4, true), (132, true), (8, false), (18, false), (13, false)] else
  bif i == 6077 then [(65, true), (280, true), (16, false), (28, true), (3, true), (29, true), (4, true), (19, false), (8, false), (20, false)] else
  bif i == 6078 then [(15, false), (79, false), (16, false), (132, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLLRR (i : Nat) : Clause :=
  bif i.blt 6072 then databaseRRRRLLLRRL i else databaseRRRRLLLRRR i

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i.blt 6066 then databaseRRRRLLLRL i else databaseRRRRLLLRR i

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 6054 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRLLL (i : Nat) : Clause :=
  bif i == 6079 then [(132, true), (93, false), (13, false), (20, false)] else
  bif i == 6080 then [(4, true), (65, true), (10, true), (12, true), (3, true), (94, true), (8, false), (14, false)] else
  bif i == 6081 then [(11, false), (65, true), (15, false), (22, true), (12, true), (16, false), (3, true), (141, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6082 then [(17, true), (23, false), (93, false), (13, false), (20, false)] else
  bif i == 6083 then [(17, false), (93, false), (13, false), (20, false)] else
  bif i == 6084 then [(55, true), (93, false), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLRLLR (i : Nat) : Clause :=
  bif i == 6085 then [(93, false), (13, false), (20, false)] else
  bif i == 6086 then [(15, false), (22, true), (12, true), (16, false), (93, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6087 then [(133, true), (23, true), (4, false), (22, true), (14, false)] else
  bif i == 6088 then [(17, false), (16, false), (13, false), (20, false)] else
  bif i == 6089 then [(55, false), (133, true), (76, false), (10, true), (22, true), (93, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6090 then [(23, false), (94, true), (2, false), (0, false), (10, true), (12, true), (93, true), (8, false), (18, false), (13, false), (14, false)] else
  []

noncomputable def databaseRRRRLLRLL (i : Nat) : Clause :=
  bif i.blt 6085 then databaseRRRRLLRLLL i else databaseRRRRLLRLLR i

noncomputable def databaseRRRRLLRLRL (i : Nat) : Clause :=
  bif i == 6091 then [(16, false), (13, false), (20, false)] else
  bif i == 6092 then [(5, false), (2, false), (10, true), (12, true), (85, true), (8, false), (14, false)] else
  bif i == 6093 then [(84, true), (10, true), (114, true), (12, true), (13, false), (20, false)] else
  bif i == 6094 then [(10, true), (23, true), (12, true), (13, false), (20, false)] else
  bif i == 6095 then [(23, true), (12, true), (13, false), (20, false)] else
  bif i == 6096 then [(17, false), (12, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLRLRR (i : Nat) : Clause :=
  bif i == 6097 then [(12, true), (13, false), (20, false)] else
  bif i == 6098 then [(11, false), (13, false), (20, false)] else
  bif i == 6099 then [(84, true), (10, true), (76, false), (12, false), (16, true), (93, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6100 then [(17, false), (64, true), (79, false), (10, true), (12, false), (109, false), (93, true), (13, false), (14, false)] else
  bif i == 6101 then [(132, true), (61, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6102 then [(10, true), (11, true), (12, false), (16, true), (93, true), (8, false), (18, false), (13, false), (14, false)] else
  bif i == 6103 then [(64, true), (13, false), (20, false)] else
  []

noncomputable def databaseRRRRLLRLR (i : Nat) : Clause :=
  bif i.blt 6097 then databaseRRRRLLRLRL i else databaseRRRRLLRLRR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i.blt 6091 then databaseRRRRLLRLL i else databaseRRRRLLRLR i

noncomputable def databaseRRRRLLRRLL (i : Nat) : Clause :=
  bif i == 6104 then [(13, false), (20, false)] else
  bif i == 6105 then [(11, true), (109, false), (8, true), (10, false), (17, false), (84, true), (18, false), (142, true), (20, false)] else
  bif i == 6106 then [(109, false), (10, false), (17, false), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  bif i == 6107 then [(10, false), (17, false), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  bif i == 6108 then [(109, true), (84, true), (18, false), (133, true), (20, false)] else
  bif i == 6109 then [(11, true), (10, true), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRLLRRLR (i : Nat) : Clause :=
  bif i == 6110 then [(17, false), (93, true), (18, false), (64, false), (142, true), (20, false)] else
  bif i == 6111 then [(12, false), (11, false), (17, true), (84, true), (18, false), (142, true), (20, false)] else
  bif i == 6112 then [(6, true), (76, false), (84, true), (93, true), (20, false)] else
  bif i == 6113 then [(10, true), (15, false), (11, false), (17, true), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  bif i == 6114 then [(15, false), (11, false), (17, true), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  bif i == 6115 then [(11, false), (17, true), (84, true), (93, true), (18, false), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRLLRRL (i : Nat) : Clause :=
  bif i.blt 6110 then databaseRRRRLLRRLL i else databaseRRRRLLRRLR i

noncomputable def databaseRRRRLLRRRL (i : Nat) : Clause :=
  bif i == 6116 then [(93, true), (18, false), (64, false), (142, true), (20, false)] else
  bif i == 6117 then [(84, true), (21, false), (12, true), (16, false), (23, false), (19, false), (15, false), (18, false), (14, false)] else
  bif i == 6118 then [(10, true), (7, true), (11, false), (65, true), (16, false), (132, true), (18, false), (64, false), (20, false)] else
  bif i == 6119 then [(11, false), (141, true), (18, false), (64, false), (20, false)] else
  bif i == 6120 then [(10, false), (72, true), (65, true), (16, false), (4, true), (15, false), (18, false), (20, false)] else
  bif i == 6121 then [(18, false), (64, false), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRLLRRRR (i : Nat) : Clause :=
  bif i == 6122 then [(12, true), (19, false), (10, true), (15, false), (84, true), (93, true)] else
  bif i == 6123 then [(132, true), (10, true), (280, true), (16, false), (15, false), (84, true), (93, true), (20, false)] else
  bif i == 6124 then [(55, true), (23, true), (11, false), (12, false), (6, false), (7, false), (17, false), (16, false), (133, true)] else
  bif i == 6125 then [(8, true), (17, false), (72, true), (74, false), (16, false), (15, false), (84, true), (93, true), (133, true), (20, false)] else
  bif i == 6126 then [(10, true), (16, false), (15, false), (64, false), (142, true), (20, false)] else
  bif i == 6127 then [(76, false), (12, false), (17, false), (114, true), (10, false), (16, false), (15, false), (84, true), (18, true), (133, true), (20, false)] else
  bif i == 6128 then [(5, true), (6, false), (7, false), (23, true), (11, false), (12, false), (17, false), (10, false), (16, false), (15, false), (66, true), (133, true), (14, false)] else
  []

noncomputable def databaseRRRRLLRRR (i : Nat) : Clause :=
  bif i.blt 6122 then databaseRRRRLLRRRL i else databaseRRRRLLRRRR i

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i.blt 6116 then databaseRRRRLLRRL i else databaseRRRRLLRRR i

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 6104 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 6079 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLLLL (i : Nat) : Clause :=
  bif i == 6129 then [(72, true), (11, false), (12, false), (17, false), (8, true), (10, false), (16, false), (15, false), (66, true), (133, true), (20, false)] else
  bif i == 6130 then [(5, false), (65, true), (123, false), (11, false), (12, false), (10, false), (15, false), (84, true), (133, true), (20, false)] else
  bif i == 6131 then [(4, true), (7, false), (65, true), (11, false), (12, false), (17, false), (10, false), (15, false), (133, true), (20, false)] else
  bif i == 6132 then [(32, true), (260, true), (41, false), (39, false), (181, false), (24, false), (25, false), (3, false), (4, false), (280, true), (15, false), (14, false)] else
  bif i == 6133 then [(7, false), (56, true), (65, true), (11, false), (12, false), (17, false), (10, false), (280, true), (16, false), (15, false), (133, true), (20, false)] else
  bif i == 6134 then [(12, false), (17, false), (114, true), (10, false), (16, false), (15, false), (84, true), (18, true), (133, true), (20, false)] else
  []

noncomputable def databaseRRRRLRLLLR (i : Nat) : Clause :=
  bif i == 6135 then [(128, true), (3, true), (4, false), (123, false), (65, true), (6, false), (11, false), (10, false), (16, false), (15, false), (133, true), (20, false)] else
  bif i == 6136 then [(3, true), (4, false), (123, false), (65, true), (6, false), (11, false), (10, false), (16, false), (15, false), (133, true), (20, false)] else
  bif i == 6137 then [(4, false), (7, false), (65, true), (6, false), (11, false), (17, false), (10, false), (182, true), (16, false), (15, false), (133, true), (20, false)] else
  bif i == 6138 then [(132, false), (16, false), (15, false), (64, false), (142, true), (20, false)] else
  bif i == 6139 then [(12, true), (4, true), (19, false), (10, false), (15, false), (84, true), (93, true), (20, false)] else
  bif i == 6140 then [(3, false), (12, false), (19, false), (15, false), (84, true), (93, true), (20, false)] else
  []

noncomputable def databaseRRRRLRLLL (i : Nat) : Clause :=
  bif i.blt 6135 then databaseRRRRLRLLLL i else databaseRRRRLRLLLR i

noncomputable def databaseRRRRLRLLRL (i : Nat) : Clause :=
  bif i == 6141 then [(16, false), (15, false), (64, false), (142, true), (20, false)] else
  bif i == 6142 then [(10, false), (3, true), (12, false), (25, false), (22, false), (4, true), (17, false), (15, false), (93, true), (20, false)] else
  bif i == 6143 then [(55, false), (78, false), (3, true), (4, true), (93, true)] else
  bif i == 6144 then [(12, false), (25, false), (22, false), (4, true), (19, false), (17, false), (15, false), (93, true), (64, false), (20, false)] else
  bif i == 6145 then [(15, false), (64, false), (142, true), (20, false)] else
  bif i == 6146 then [(12, true), (280, true), (16, false), (17, false), (132, true), (4, true), (84, true), (93, true), (20, false)] else
  []

noncomputable def databaseRRRRLRLLRR (i : Nat) : Clause :=
  bif i == 6147 then [(6, false), (21, false), (11, false), (55, false), (12, false), (29, true), (280, true), (28, true), (19, false), (16, false), (4, true), (66, true)] else
  bif i == 6148 then [(6, true), (55, false), (12, false), (22, false), (17, false), (4, true), (84, true), (93, true)] else
  bif i == 6149 then [(11, false), (6, false), (55, false), (12, false), (280, true), (16, false), (17, false), (132, true), (4, true), (66, true), (20, false)] else
  bif i == 6150 then [(55, false), (280, true), (16, false), (17, false), (132, true), (4, true), (84, true), (93, true), (20, false)] else
  bif i == 6151 then [(64, false), (142, true), (20, false)] else
  bif i == 6152 then [(16, false), (132, true), (4, true), (105, false), (12, false), (142, true), (20, false)] else
  bif i == 6153 then [(132, true), (4, true), (105, false), (12, false), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRLRLLR (i : Nat) : Clause :=
  bif i.blt 6147 then databaseRRRRLRLLRL i else databaseRRRRLRLLRR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i.blt 6141 then databaseRRRRLRLLL i else databaseRRRRLRLLR i

noncomputable def databaseRRRRLRLRLL (i : Nat) : Clause :=
  bif i == 6154 then [(109, true), (12, false), (20, false)] else
  bif i == 6155 then [(15, true), (12, false), (142, true), (20, false)] else
  bif i == 6156 then [(114, false), (74, false), (12, false), (64, true), (142, true), (14, false)] else
  bif i == 6157 then [(120, false), (129, false)] else
  bif i == 6158 then [(6, false), (17, false), (13, false), (64, true)] else
  bif i == 6159 then [(33, false), (17, false), (25, false), (1, false)] else
  []

noncomputable def databaseRRRRLRLRLR (i : Nat) : Clause :=
  bif i == 6160 then [(1, false), (17, false), (13, false), (5, false)] else
  bif i == 6161 then [(21, false), (18, false), (12, false), (15, false)] else
  bif i == 6162 then [(6, false), (18, false), (12, false), (15, false)] else
  bif i == 6163 then [(128, false), (121, false)] else
  bif i == 6164 then [(24, false), (19, false), (4, false), (14, false)] else
  bif i == 6165 then [(29, false), (24, false), (14, false), (19, false)] else
  []

noncomputable def databaseRRRRLRLRL (i : Nat) : Clause :=
  bif i.blt 6160 then databaseRRRRLRLRLL i else databaseRRRRLRLRLR i

noncomputable def databaseRRRRLRLRRL (i : Nat) : Clause :=
  bif i == 6166 then [(21, false), (5, false), (17, false), (13, false)] else
  bif i == 6167 then [(3, false), (1, false), (5, false), (7, false)] else
  bif i == 6168 then [(3, false), (11, false), (5, false), (7, false)] else
  bif i == 6169 then [(3, false), (6, false), (12, false), (0, false)] else
  bif i == 6170 then [(3, false), (6, false), (15, false), (12, false)] else
  bif i == 6171 then [(27, false), (21, false), (15, false), (3, false)] else
  []

noncomputable def databaseRRRRLRLRRR (i : Nat) : Clause :=
  bif i == 6172 then [(30, false), (23, false), (16, false), (2, false)] else
  bif i == 6173 then [(11, false), (12, false), (13, false), (10, false)] else
  bif i == 6174 then [(7, false), (15, false), (11, false), (13, false)] else
  bif i == 6175 then [(7, false), (5, false), (11, false), (13, false)] else
  bif i == 6176 then [(11, false), (15, false), (17, false), (13, false)] else
  bif i == 6177 then [(7, false), (8, false), (10, false), (6, false)] else
  bif i == 6178 then [(8, false), (7, false), (10, false), (11, false)] else
  []

noncomputable def databaseRRRRLRLRR (i : Nat) : Clause :=
  bif i.blt 6172 then databaseRRRRLRLRRL i else databaseRRRRLRLRRR i

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i.blt 6166 then databaseRRRRLRLRL i else databaseRRRRLRLRR i

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 6154 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRLLL (i : Nat) : Clause :=
  bif i == 6179 then [(8, false), (7, false), (6, false), (5, false)] else
  bif i == 6180 then [(1, true), (8, false), (6, false), (7, false), (65, true)] else
  bif i == 6181 then [(29, false), (19, false), (13, true), (141, true)] else
  bif i == 6182 then [(6, false), (19, false), (14, false), (24, false), (12, false), (64, true)] else
  bif i == 6183 then [(5, true), (11, false), (14, false), (65, true), (6, false), (16, false), (17, false), (7, false), (12, false)] else
  bif i == 6184 then [(21, true), (19, true), (20, true), (127, false)] else
  []

noncomputable def databaseRRRRLRRLLR (i : Nat) : Clause :=
  bif i == 6185 then [(19, true), (123, false), (12, false), (20, true), (18, false), (15, false)] else
  bif i == 6186 then [(4, false), (76, true), (0, false), (10, false), (14, false), (143, true), (110, false), (7, false), (5, false)] else
  bif i == 6187 then [(26, true), (28, true), (29, true), (23, false), (16, false), (2, false), (1, false), (17, false), (280, true), (25, false)] else
  bif i == 6188 then [(21, true), (10, false), (5, false), (123, false), (13, true), (0, false), (4, false), (109, false), (143, true), (14, false)] else
  bif i == 6189 then [(71, true), (10, false)] else
  bif i == 6190 then [(6, false), (132, true), (64, true), (12, false), (14, false)] else
  []

noncomputable def databaseRRRRLRRLL (i : Nat) : Clause :=
  bif i.blt 6185 then databaseRRRRLRRLLL i else databaseRRRRLRRLLR i

noncomputable def databaseRRRRLRRLRL (i : Nat) : Clause :=
  bif i == 6191 then [(4, false), (132, true), (14, false)] else
  bif i == 6192 then [(4, false), (123, false), (20, true), (133, true), (14, false)] else
  bif i == 6193 then [(21, false), (16, false), (65, true), (13, false), (8, false), (17, false), (11, false), (6, false)] else
  bif i == 6194 then [(21, true), (128, true), (133, true), (4, false), (14, false), (123, false)] else
  bif i == 6195 then [(11, true), (16, false), (94, true), (14, false), (80, true), (7, true), (132, true), (74, false)] else
  bif i == 6196 then [(11, true), (18, false), (15, false), (74, false), (7, true), (85, true)] else
  []

noncomputable def databaseRRRRLRRLRR (i : Nat) : Clause :=
  bif i == 6197 then [(71, true), (5, false)] else
  bif i == 6198 then [(21, false), (104, true), (17, false), (110, true), (133, true), (13, false), (15, false)] else
  bif i == 6199 then [(1, true), (15, false), (21, true), (133, true), (17, false), (10, false), (7, false), (104, true), (13, false), (18, false), (140, false)] else
  bif i == 6200 then [(71, true), (65, true), (12, false), (15, false)] else
  bif i == 6201 then [(104, true), (17, false), (10, true), (13, false)] else
  bif i == 6202 then [(104, true), (74, false), (13, false), (6, true), (17, false), (12, false)] else
  bif i == 6203 then [(21, true), (17, false), (22, false), (141, true), (15, false), (13, false), (133, true), (8, true)] else
  []

noncomputable def databaseRRRRLRRLR (i : Nat) : Clause :=
  bif i.blt 6197 then databaseRRRRLRRLRL i else databaseRRRRLRRLRR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i.blt 6191 then databaseRRRRLRRLL i else databaseRRRRLRRLR i

noncomputable def databaseRRRRLRRRLL (i : Nat) : Clause :=
  bif i == 6204 then [(76, true), (10, false), (13, false)] else
  bif i == 6205 then [(79, true), (113, true), (6, true), (10, false), (93, true), (11, false), (13, false)] else
  bif i == 6206 then [(4, false), (109, false), (13, true), (142, true), (15, true)] else
  bif i == 6207 then [(2, false), (21, true), (18, true), (13, true), (133, true), (6, false), (7, false), (4, false), (114, true), (12, false)] else
  bif i == 6208 then [(6, false), (24, false), (11, false), (79, false), (13, true), (64, true), (92, false), (8, true)] else
  bif i == 6209 then [(2, true), (5, true), (60, false), (12, false), (6, false), (65, true)] else
  []

noncomputable def databaseRRRRLRRRLR (i : Nat) : Clause :=
  bif i == 6210 then [(21, true), (17, false), (13, false), (19, false), (93, true), (6, false), (8, false), (16, false), (14, false)] else
  bif i == 6211 then [(121, false), (4, false), (14, false), (20, true), (133, true)] else
  bif i == 6212 then [(4, false), (20, true), (133, true), (14, false), (17, false)] else
  bif i == 6213 then [(15, false), (113, true), (18, false), (104, true), (64, true), (12, false), (6, true), (93, true), (17, false), (13, false)] else
  bif i == 6214 then [(15, false), (10, false), (93, true), (133, true), (18, false), (6, true), (14, false), (64, true), (13, false)] else
  bif i == 6215 then [(141, true), (17, false), (18, true), (13, false)] else
  bif i == 6216 then [(76, true), (7, false), (13, false), (132, false), (17, false)] else
  []

noncomputable def databaseRRRRLRRRL (i : Nat) : Clause :=
  bif i.blt 6210 then databaseRRRRLRRRLL i else databaseRRRRLRRRLR i

noncomputable def databaseRRRRLRRRRL (i : Nat) : Clause :=
  bif i == 6217 then [(11, false), (7, false), (93, true), (14, true), (17, false), (76, false), (13, false)] else
  bif i == 6218 then [(6, true), (11, false), (93, true), (8, true), (13, false)] else
  bif i == 6219 then [(11, true), (132, true), (80, true), (7, true), (110, true), (74, false), (15, false), (71, false), (20, false)] else
  bif i == 6220 then [(8, true), (6, true), (7, true), (74, false), (12, false), (20, false)] else
  bif i == 6221 then [(4, true), (110, true), (15, false), (12, false), (64, true), (20, false)] else
  bif i == 6222 then [(7, true), (72, true), (15, false), (12, false), (64, true)] else
  []

noncomputable def databaseRRRRLRRRRR (i : Nat) : Clause :=
  bif i == 6223 then [(6, false), (76, false), (12, false), (142, true), (20, false)] else
  bif i == 6224 then [(76, false), (12, false), (142, true), (20, false)] else
  bif i == 6225 then [(12, false), (142, true), (20, false)] else
  bif i == 6226 then [(4, false), (6, false), (10, true), (7, true), (142, true), (20, false)] else
  bif i == 6227 then [(11, false), (60, false), (6, false), (79, false), (92, false), (7, true), (64, true), (20, false)] else
  bif i == 6228 then [(6, false), (15, false), (7, true), (142, true), (20, false)] else
  bif i == 6229 then [(15, false), (7, true), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRLRRRR (i : Nat) : Clause :=
  bif i.blt 6223 then databaseRRRRLRRRRL i else databaseRRRRLRRRRR i

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i.blt 6217 then databaseRRRRLRRRL i else databaseRRRRLRRRR i

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 6204 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 6179 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 6129 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLLLL (i : Nat) : Clause :=
  bif i == 6230 then [(6, true), (93, true), (7, true), (76, false), (20, false)] else
  bif i == 6231 then [(79, true), (7, true), (142, true), (20, false)] else
  bif i == 6232 then [(7, true), (142, true), (20, false)] else
  bif i == 6233 then [(16, true), (125, false), (11, false), (142, true), (20, false)] else
  bif i == 6234 then [(11, false), (79, false), (6, false), (142, true), (20, false)] else
  bif i == 6235 then [(79, false), (6, false), (142, true), (20, false)] else
  []

noncomputable def databaseRRRRRLLLLR (i : Nat) : Clause :=
  bif i == 6236 then [(6, false), (142, true), (20, false)] else
  bif i == 6237 then [(10, false), (142, true), (20, false)] else
  bif i == 6238 then [(142, true), (20, false)] else
  bif i == 6239 then [(6, true), (10, true), (20, false)] else
  bif i == 6240 then [(18, true), (64, true), (10, true), (20, false)] else
  bif i == 6241 then [(64, true), (10, true), (20, false)] else
  []

noncomputable def databaseRRRRRLLLL (i : Nat) : Clause :=
  bif i.blt 6236 then databaseRRRRRLLLLL i else databaseRRRRRLLLLR i

noncomputable def databaseRRRRRLLLRL (i : Nat) : Clause :=
  bif i == 6242 then [(10, true), (20, false)] else
  bif i == 6243 then [(2, true), (4, true), (83, true), (6, false), (65, true)] else
  bif i == 6244 then [(15, false), (4, true), (12, false), (6, false), (20, false)] else
  bif i == 6245 then [(4, true), (64, false), (6, false), (20, false)] else
  bif i == 6246 then [(105, false), (64, false), (6, false), (20, false)] else
  bif i == 6247 then [(64, false), (6, false), (20, false)] else
  []

noncomputable def databaseRRRRRLLLRR (i : Nat) : Clause :=
  bif i == 6248 then [(12, false), (6, false), (20, false)] else
  bif i == 6249 then [(6, false), (20, false)] else
  bif i == 6250 then [(20, false)] else
  bif i == 6251 then [(132, true)] else
  bif i == 6252 then [(120, true)] else
  bif i == 6253 then [(140, true)] else
  bif i == 6254 then [(116, false)] else
  []

noncomputable def databaseRRRRRLLLR (i : Nat) : Clause :=
  bif i.blt 6248 then databaseRRRRRLLLRL i else databaseRRRRRLLLRR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i.blt 6242 then databaseRRRRRLLLL i else databaseRRRRRLLLR i

noncomputable def databaseRRRRRLLRLL (i : Nat) : Clause :=
  bif i == 6255 then [(129, false)] else
  bif i == 6256 then [(94, false)] else
  bif i == 6257 then [(86, false)] else
  bif i == 6258 then [(13, true), (15, true), (14, false), (10, false), (4, false), (12, false), (143, true)] else
  bif i == 6259 then [(105, false), (114, true), (14, false), (4, false), (143, true)] else
  bif i == 6260 then [(133, true), (110, true), (13, false), (14, false), (4, false)] else
  []

noncomputable def databaseRRRRRLLRLR (i : Nat) : Clause :=
  bif i == 6261 then [(15, true), (14, false), (10, false), (4, false), (12, false), (143, true)] else
  bif i == 6262 then [(13, false), (133, false), (15, false), (14, false), (64, true), (12, false), (6, true)] else
  bif i == 6263 then [(133, false), (14, false), (64, true), (10, false), (4, false), (12, false), (6, true)] else
  bif i == 6264 then [(14, false), (64, true), (10, false), (4, false), (12, false), (6, true)] else
  bif i == 6265 then [(92, true), (133, true), (110, true), (64, true), (12, false), (6, true)] else
  bif i == 6266 then [(17, false), (11, true), (142, true), (133, true), (14, true), (64, true), (10, false), (6, true)] else
  []

noncomputable def databaseRRRRRLLRL (i : Nat) : Clause :=
  bif i.blt 6261 then databaseRRRRRLLRLL i else databaseRRRRRLLRLR i

noncomputable def databaseRRRRRLLRRL (i : Nat) : Clause :=
  bif i == 6267 then [(133, true), (64, true), (10, false), (4, false), (12, false), (6, true)] else
  bif i == 6268 then [(142, true), (133, false), (14, true), (10, false), (12, false), (6, true)] else
  bif i == 6269 then [(64, true), (10, false), (4, false), (12, false), (6, true)] else
  bif i == 6270 then [(14, true), (10, false), (4, false), (12, false), (6, true)] else
  bif i == 6271 then [(133, true), (15, false), (14, false), (114, true), (4, false), (12, false), (115, true)] else
  bif i == 6272 then [(10, false), (4, false), (12, false), (6, true)] else
  []

noncomputable def databaseRRRRRLLRRR (i : Nat) : Clause :=
  bif i == 6273 then [(15, false), (13, false), (133, false), (14, false), (74, false), (12, false), (6, true)] else
  bif i == 6274 then [(113, true), (133, false), (14, false), (10, true), (12, false), (6, true)] else
  bif i == 6275 then [(133, false), (14, false), (10, true), (12, false), (6, true)] else
  bif i == 6276 then [(13, true), (21, false), (17, true), (4, false), (12, false), (115, true)] else
  bif i == 6277 then [(14, false), (4, false), (12, false), (6, true)] else
  bif i == 6278 then [(17, true), (13, false), (93, true), (4, false), (12, false), (6, true)] else
  bif i == 6279 then [(7, false), (17, false), (13, false), (93, true), (14, true), (10, true)] else
  []

noncomputable def databaseRRRRRLLRR (i : Nat) : Clause :=
  bif i.blt 6273 then databaseRRRRRLLRRL i else databaseRRRRRLLRRR i

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i.blt 6267 then databaseRRRRRLLRL i else databaseRRRRRLLRR i

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 6255 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRLLL (i : Nat) : Clause :=
  bif i == 6280 then [(13, false), (19, false), (4, false), (12, false), (6, true)] else
  bif i == 6281 then [(133, true), (4, false), (12, false), (6, true)] else
  bif i == 6282 then [(13, true), (133, false), (14, true), (143, true)] else
  bif i == 6283 then [(4, false), (12, false), (6, true)] else
  bif i == 6284 then [(133, false), (13, false), (14, true), (12, false), (6, true)] else
  bif i == 6285 then [(17, false), (93, true), (133, true), (13, false), (12, false), (6, true)] else
  []

noncomputable def databaseRRRRRLRLLR (i : Nat) : Clause :=
  bif i == 6286 then [(13, false), (14, true), (12, false), (6, true)] else
  bif i == 6287 then [(14, true), (12, false), (6, true)] else
  bif i == 6288 then [(17, true), (64, true), (13, true), (12, false), (6, true)] else
  bif i == 6289 then [(10, true), (17, false), (1, false), (3, false), (7, true), (5, false), (85, true), (14, false), (6, true)] else
  bif i == 6290 then [(64, true), (133, true), (13, true), (12, false), (6, true)] else
  bif i == 6291 then [(17, false), (84, true), (133, true), (93, true), (12, false), (6, true)] else
  []

noncomputable def databaseRRRRRLRLL (i : Nat) : Clause :=
  bif i.blt 6286 then databaseRRRRRLRLLL i else databaseRRRRRLRLLR i

noncomputable def databaseRRRRRLRLRL (i : Nat) : Clause :=
  bif i == 6292 then [(133, true), (13, true), (12, false), (6, true)] else
  bif i == 6293 then [(92, true), (4, true), (6, true)] else
  bif i == 6294 then [(13, true), (12, false), (6, true)] else
  bif i == 6295 then [(133, false), (64, true), (12, false), (6, true)] else
  bif i == 6296 then [(113, true), (17, true), (13, false), (12, false)] else
  bif i == 6297 then [(64, true), (12, false), (6, true)] else
  []

noncomputable def databaseRRRRRLRLRR (i : Nat) : Clause :=
  bif i == 6298 then [(104, true), (79, true), (84, true), (93, true), (13, false), (114, true), (14, false), (12, false)] else
  bif i == 6299 then [(113, false), (12, false), (6, true)] else
  bif i == 6300 then [(16, false), (12, false), (6, true)] else
  bif i == 6301 then [(141, true), (12, false), (6, true)] else
  bif i == 6302 then [(12, false), (6, true)] else
  bif i == 6303 then [(84, true), (6, true)] else
  bif i == 6304 then [(17, false), (105, true), (8, false), (11, false), (5, false), (13, false)] else
  []

noncomputable def databaseRRRRRLRLR (i : Nat) : Clause :=
  bif i.blt 6298 then databaseRRRRRLRLRL i else databaseRRRRRLRLRR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i.blt 6292 then databaseRRRRRLRLL i else databaseRRRRRLRLR i

noncomputable def databaseRRRRRLRRLL (i : Nat) : Clause :=
  bif i == 6305 then [(11, false), (10, false), (93, true), (13, false), (6, true)] else
  bif i == 6306 then [(17, true), (123, false), (16, true), (4, false), (8, false), (13, false), (115, true)] else
  bif i == 6307 then [(10, false), (93, true), (13, false), (6, true)] else
  bif i == 6308 then [(93, true), (13, false), (6, true)] else
  bif i == 6309 then [(64, true), (13, false), (6, true)] else
  bif i == 6310 then [(7, true), (13, false), (6, true)] else
  []

noncomputable def databaseRRRRRLRRLR (i : Nat) : Clause :=
  bif i == 6311 then [(10, false), (13, false), (6, true)] else
  bif i == 6312 then [(13, false), (6, true)] else
  bif i == 6313 then [(11, true), (6, true)] else
  bif i == 6314 then [(7, false), (6, true)] else
  bif i == 6315 then [(6, true)] else
  bif i == 6316 then [(4, false), (64, true), (133, true), (14, false), (11, false), (115, true), (13, true)] else
  []

noncomputable def databaseRRRRRLRRL (i : Nat) : Clause :=
  bif i.blt 6311 then databaseRRRRRLRRLL i else databaseRRRRRLRRLR i

noncomputable def databaseRRRRRLRRRL (i : Nat) : Clause :=
  bif i == 6317 then [(64, true), (133, true), (15, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6318 then [(12, false), (4, true), (280, true), (142, true), (133, true), (15, false), (23, false), (19, false), (11, false), (83, false), (13, true)] else
  bif i == 6319 then [(12, true), (84, true), (15, false), (19, false), (14, false), (7, true), (13, true)] else
  bif i == 6320 then [(133, true), (15, false), (23, false), (19, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6321 then [(15, false), (23, false), (19, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6322 then [(92, true), (76, false), (14, false), (7, true), (13, true)] else
  []

noncomputable def databaseRRRRRLRRRR (i : Nat) : Clause :=
  bif i == 6323 then [(76, false), (105, false), (19, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6324 then [(114, true), (23, false), (19, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6325 then [(23, false), (19, false), (14, false), (11, false), (7, true), (13, true)] else
  bif i == 6326 then [(133, false), (12, false), (143, true), (13, true)] else
  bif i == 6327 then [(15, false), (110, true), (4, true), (133, true), (12, false), (123, false), (11, false), (65, true)] else
  bif i == 6328 then [(12, false), (123, false), (19, false), (14, false), (11, false), (83, false), (13, true)] else
  bif i == 6329 then [(19, false), (14, false), (11, false), (7, true), (13, true)] else
  []

noncomputable def databaseRRRRRLRRR (i : Nat) : Clause :=
  bif i.blt 6323 then databaseRRRRRLRRRL i else databaseRRRRRLRRRR i

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i.blt 6317 then databaseRRRRRLRRL i else databaseRRRRRLRRR i

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 6305 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 6280 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLLLL (i : Nat) : Clause :=
  bif i == 6330 then [(14, false), (11, false), (7, true), (13, true)] else
  bif i == 6331 then [(26, true), (176, false), (198, false), (27, true), (29, true), (17, false), (280, true)] else
  bif i == 6332 then [(28, false), (2, false), (26, false), (27, true), (24, false), (25, false), (29, true), (10, false), (22, false), (1, false), (18, false), (17, false), (19, false), (280, true), (15, false)] else
  bif i == 6333 then [(2, false), (176, false), (27, true), (24, false), (25, false), (29, true), (10, false), (22, false), (1, false), (18, false), (17, false), (19, false), (280, true), (15, false), (11, false)] else
  bif i == 6334 then [(123, false), (29, true), (3, false), (10, false), (18, false), (17, false), (64, true), (280, true), (133, true), (15, false), (11, false)] else
  bif i == 6335 then [(11, false), (7, true), (13, true)] else
  []

noncomputable def databaseRRRRRRLLLR (i : Nat) : Clause :=
  bif i == 6336 then [(92, true), (7, true), (13, true)] else
  bif i == 6337 then [(12, false), (15, false), (133, true), (14, false), (114, true), (11, true), (7, true), (93, true)] else
  bif i == 6338 then [(12, true), (7, true), (13, true)] else
  bif i == 6339 then [(7, true), (13, true)] else
  bif i == 6340 then [(10, true), (76, false), (14, false), (12, false), (105, false), (13, true)] else
  bif i == 6341 then [(76, false), (14, false), (12, false), (15, true), (13, true)] else
  []

noncomputable def databaseRRRRRRLLL (i : Nat) : Clause :=
  bif i.blt 6336 then databaseRRRRRRLLLL i else databaseRRRRRRLLLR i

noncomputable def databaseRRRRRRLLRL (i : Nat) : Clause :=
  bif i == 6342 then [(109, true), (10, false), (14, false), (12, false)] else
  bif i == 6343 then [(2, true), (56, true), (65, true), (10, false), (14, false), (12, false), (15, true)] else
  bif i == 6344 then [(10, false), (14, false), (12, false), (15, true), (13, true)] else
  bif i == 6345 then [(18, true), (110, true), (105, false)] else
  bif i == 6346 then [(114, true), (143, true), (78, false), (11, false), (14, false), (12, false), (105, false), (13, true)] else
  bif i == 6347 then [(14, false), (12, false), (15, true), (13, true)] else
  []

noncomputable def databaseRRRRRRLLRR (i : Nat) : Clause :=
  bif i == 6348 then [(14, true), (15, true), (13, true)] else
  bif i == 6349 then [(92, true), (15, true), (13, true)] else
  bif i == 6350 then [(15, true), (13, true)] else
  bif i == 6351 then [(17, false), (10, true), (76, false), (142, true), (13, true)] else
  bif i == 6352 then [(10, true), (76, false), (142, true), (13, true)] else
  bif i == 6353 then [(22, true), (10, false), (142, true), (13, true)] else
  bif i == 6354 then [(11, false), (21, false), (4, true), (16, false), (78, false), (19, false), (13, true)] else
  []

noncomputable def databaseRRRRRRLLR (i : Nat) : Clause :=
  bif i.blt 6348 then databaseRRRRRRLLRL i else databaseRRRRRRLLRR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i.blt 6342 then databaseRRRRRRLLL i else databaseRRRRRRLLR i

noncomputable def databaseRRRRRRLRLL (i : Nat) : Clause :=
  bif i == 6355 then [(12, false), (4, true), (17, false), (22, false), (78, false), (13, true)] else
  bif i == 6356 then [(76, false), (142, true), (13, true)] else
  bif i == 6357 then [(142, true), (13, true)] else
  bif i == 6358 then [(133, true), (76, true), (14, false), (13, true)] else
  bif i == 6359 then [(19, false), (76, true), (14, false), (13, true)] else
  bif i == 6360 then [(31, false), (33, true), (24, false), (29, true), (171, false), (170, false), (23, false), (21, false), (10, false), (280, true), (17, false), (11, false), (13, true)] else
  []

noncomputable def databaseRRRRRRLRLR (i : Nat) : Clause :=
  bif i == 6361 then [(32, false), (181, false), (39, false), (30, false), (33, true), (29, true), (171, false), (23, false), (280, true), (14, false)] else
  bif i == 6362 then [(76, true), (14, false), (13, true)] else
  bif i == 6363 then [(14, false), (13, true)] else
  bif i == 6364 then [(29, true), (32, true), (24, false), (25, false), (2, false), (21, false), (1, false), (280, true), (11, false), (10, false), (18, false), (22, false), (19, false), (17, false), (15, false)] else
  bif i == 6365 then [(189, true), (227, true), (29, false), (25, false), (5, false), (22, false), (15, false)] else
  bif i == 6366 then [(194, false), (28, true), (219, false), (27, true), (32, true), (33, true), (24, false), (2, false), (280, true), (10, false), (18, false), (15, false)] else
  []

noncomputable def databaseRRRRRRLRL (i : Nat) : Clause :=
  bif i.blt 6361 then databaseRRRRRRLRLL i else databaseRRRRRRLRLR i

noncomputable def databaseRRRRRRLRRL (i : Nat) : Clause :=
  bif i == 6367 then [(189, false), (194, true), (28, true), (210, true), (27, true), (32, true), (33, true), (24, false), (10, false), (22, false), (17, false)] else
  bif i == 6368 then [(28, true), (40, true), (29, false), (32, true), (33, true), (24, false), (25, false), (2, false), (21, false), (5, false), (280, true), (11, false), (10, false), (18, false), (22, false), (17, false), (15, false)] else
  bif i == 6369 then [(143, true), (17, false), (13, true)] else
  bif i == 6370 then [(17, false), (13, true)] else
  bif i == 6371 then [(13, true)] else
  bif i == 6372 then [(78, true)] else
  []

noncomputable def databaseRRRRRRLRRR (i : Nat) : Clause :=
  bif i == 6373 then [(92, true)] else
  bif i == 6374 then [(143, false)] else
  bif i == 6375 then [(142, false)] else
  bif i == 6376 then [(115, false)] else
  bif i == 6377 then [(114, false)] else
  bif i == 6378 then [(64, true), (85, true), (4, true), (14, false), (23, false), (15, false), (18, false)] else
  bif i == 6379 then [(110, false), (22, true), (133, true), (15, false), (18, false)] else
  []

noncomputable def databaseRRRRRRLRR (i : Nat) : Clause :=
  bif i.blt 6373 then databaseRRRRRRLRRL i else databaseRRRRRRLRRR i

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i.blt 6367 then databaseRRRRRRLRL i else databaseRRRRRRLRR i

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 6355 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRLLL (i : Nat) : Clause :=
  bif i == 6380 then [(2, true), (65, true), (4, true), (7, true), (85, true), (16, false), (21, false), (23, false), (15, false), (18, false)] else
  bif i == 6381 then [(14, false), (7, true), (64, false), (16, false), (23, false), (123, false), (133, true), (15, false), (18, false)] else
  bif i == 6382 then [(7, true), (64, false), (16, false), (22, true), (133, true), (15, false), (18, false)] else
  bif i == 6383 then [(64, false), (16, false), (22, true), (133, true), (15, false), (18, false)] else
  bif i == 6384 then [(22, true), (133, true), (15, false), (18, false), (17, true)] else
  bif i == 6385 then [(64, true), (21, false), (10, true), (24, false), (23, false), (16, false), (19, false), (15, false), (18, false)] else
  []

noncomputable def databaseRRRRRRRLLR (i : Nat) : Clause :=
  bif i == 6386 then [(16, false), (22, false), (133, true), (15, false), (18, false)] else
  bif i == 6387 then [(133, true), (15, false), (18, false), (17, true)] else
  bif i == 6388 then [(15, false), (18, false), (17, true)] else
  bif i == 6389 then [(8, true), (24, false), (4, true), (19, false), (93, true), (16, false), (18, false)] else
  bif i == 6390 then [(18, false), (17, true)] else
  bif i == 6391 then [(8, false), (17, true)] else
  []

noncomputable def databaseRRRRRRRLL (i : Nat) : Clause :=
  bif i.blt 6386 then databaseRRRRRRRLLL i else databaseRRRRRRRLLR i

noncomputable def databaseRRRRRRRLRL (i : Nat) : Clause :=
  bif i == 6392 then [(17, true)] else
  bif i == 6393 then [(64, true)] else
  bif i == 6394 then [(85, false)] else
  bif i == 6395 then [(93, true), (12, true), (16, false), (8, true)] else
  bif i == 6396 then [(12, true), (16, false), (8, true)] else
  bif i == 6397 then [(141, true), (12, false), (16, false), (71, false)] else
  []

noncomputable def databaseRRRRRRRLRR (i : Nat) : Clause :=
  bif i == 6398 then [(16, false), (8, true)] else
  bif i == 6399 then [(15, true), (8, true)] else
  bif i == 6400 then [(8, true)] else
  bif i == 6401 then [(141, true)] else
  bif i == 6402 then [(93, false)] else
  bif i == 6403 then [(84, false)] else
  bif i == 6404 then [(133, true), (123, false), (1, false), (7, false)] else
  []

noncomputable def databaseRRRRRRRLR (i : Nat) : Clause :=
  bif i.blt 6398 then databaseRRRRRRRLRL i else databaseRRRRRRRLRR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i.blt 6392 then databaseRRRRRRRLL i else databaseRRRRRRRLR i

noncomputable def databaseRRRRRRRRLL (i : Nat) : Clause :=
  bif i == 6405 then [(7, false), (18, false), (12, true)] else
  bif i == 6406 then [(18, false), (12, true)] else
  bif i == 6407 then [(12, true)] else
  bif i == 6408 then [(10, true), (14, false), (76, false), (16, true)] else
  bif i == 6409 then [(7, false)] else
  bif i == 6410 then [(83, true)] else
  []

noncomputable def databaseRRRRRRRRLR (i : Nat) : Clause :=
  bif i == 6411 then [(16, false)] else
  bif i == 6412 then [(105, false)] else
  bif i == 6413 then [(65, false)] else
  bif i == 6414 then [(109, true)] else
  bif i == 6415 then [(18, true)] else
  bif i == 6416 then [(15, false)] else
  bif i == 6417 then [(104, true)] else
  []

noncomputable def databaseRRRRRRRRL (i : Nat) : Clause :=
  bif i.blt 6411 then databaseRRRRRRRRLL i else databaseRRRRRRRRLR i

noncomputable def databaseRRRRRRRRRL (i : Nat) : Clause :=
  bif i == 6418 then [(14, true)] else
  bif i == 6419 then [(110, false)] else
  bif i == 6420 then [(113, true)] else
  bif i == 6421 then [(10, false)] else
  bif i == 6422 then [(133, false)] else
  bif i == 6423 then [(11, true)] else
  []

noncomputable def databaseRRRRRRRRRR (i : Nat) : Clause :=
  bif i == 6424 then [(4, false)] else
  bif i == 6425 then [(5, false)] else
  bif i == 6426 then [(61, true)] else
  bif i == 6427 then [(3, true)] else
  bif i == 6428 then [(55, false)] else
  bif i == 6429 then [(0, false)] else
  bif i == 6430 then [] else
  []

noncomputable def databaseRRRRRRRRR (i : Nat) : Clause :=
  bif i.blt 6424 then databaseRRRRRRRRRL i else databaseRRRRRRRRRR i

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i.blt 6418 then databaseRRRRRRRRL i else databaseRRRRRRRRR i

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  bif i.blt 6405 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  bif i.blt 6380 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  bif i.blt 6330 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  bif i.blt 6230 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i.blt 6029 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 5627 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 4823 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 3215 then databaseL i else databaseR i

end Erdos142Kernel.Wave3R53TailCertificate

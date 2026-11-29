module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave3R40Certificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  []

noncomputable def databaseLLLLLLLLR (i : Nat) : Clause :=
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  bif i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  bif i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  bif i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  bif i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  bif i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  []

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i.blt 5 then databaseLLLLLLLLL i else databaseLLLLLLLLR i

noncomputable def databaseLLLLLLLRL (i : Nat) : Clause :=
  bif i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  bif i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  bif i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  bif i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  bif i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  []

noncomputable def databaseLLLLLLLRR (i : Nat) : Clause :=
  bif i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  bif i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  bif i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  bif i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  bif i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  bif i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLLRL i else databaseLLLLLLLRR i

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 11 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRLL (i : Nat) : Clause :=
  bif i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  bif i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  bif i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  bif i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  bif i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  []

noncomputable def databaseLLLLLLRLR (i : Nat) : Clause :=
  bif i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  bif i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  bif i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  bif i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  bif i == 31 then [(31, false), (32, false), (33, false), (34, false), (35, false)] else
  bif i == 32 then [(32, false), (33, false), (34, false), (35, false), (36, false)] else
  []

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i.blt 27 then databaseLLLLLLRLL i else databaseLLLLLLRLR i

noncomputable def databaseLLLLLLRRL (i : Nat) : Clause :=
  bif i == 33 then [(33, false), (34, false), (35, false), (36, false), (37, false)] else
  bif i == 34 then [(34, false), (35, false), (36, false), (37, false), (38, false)] else
  bif i == 35 then [(35, false), (36, false), (37, false), (38, false), (39, false)] else
  bif i == 36 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  bif i == 37 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  []

noncomputable def databaseLLLLLLRRR (i : Nat) : Clause :=
  bif i == 38 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  bif i == 39 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  bif i == 40 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  bif i == 41 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  bif i == 42 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  bif i == 43 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i.blt 38 then databaseLLLLLLRRL i else databaseLLLLLLRRR i

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 33 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 22 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLLL (i : Nat) : Clause :=
  bif i == 44 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  bif i == 45 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  bif i == 46 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  bif i == 47 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  bif i == 48 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  []

noncomputable def databaseLLLLLRLLR (i : Nat) : Clause :=
  bif i == 49 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  bif i == 50 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  bif i == 51 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  bif i == 52 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  bif i == 53 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  bif i == 54 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  []

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i.blt 49 then databaseLLLLLRLLL i else databaseLLLLLRLLR i

noncomputable def databaseLLLLLRLRL (i : Nat) : Clause :=
  bif i == 55 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  bif i == 56 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  bif i == 57 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  bif i == 58 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  bif i == 59 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  []

noncomputable def databaseLLLLLRLRR (i : Nat) : Clause :=
  bif i == 60 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  bif i == 61 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  bif i == 62 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  bif i == 63 then [(27, false), (29, false), (31, false), (33, false), (35, false)] else
  bif i == 64 then [(28, false), (30, false), (32, false), (34, false), (36, false)] else
  bif i == 65 then [(29, false), (31, false), (33, false), (35, false), (37, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i.blt 60 then databaseLLLLLRLRL i else databaseLLLLLRLRR i

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 55 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRLL (i : Nat) : Clause :=
  bif i == 66 then [(30, false), (32, false), (34, false), (36, false), (38, false)] else
  bif i == 67 then [(31, false), (33, false), (35, false), (37, false), (39, false)] else
  bif i == 68 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  bif i == 69 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  bif i == 70 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  []

noncomputable def databaseLLLLLRRLR (i : Nat) : Clause :=
  bif i == 71 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  bif i == 72 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  bif i == 73 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  bif i == 74 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  bif i == 75 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  bif i == 76 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  []

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i.blt 71 then databaseLLLLLRRLL i else databaseLLLLLRRLR i

noncomputable def databaseLLLLLRRRL (i : Nat) : Clause :=
  bif i == 77 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  bif i == 78 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  bif i == 79 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  bif i == 80 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  bif i == 81 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  bif i == 82 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  []

noncomputable def databaseLLLLLRRRR (i : Nat) : Clause :=
  bif i == 83 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  bif i == 84 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  bif i == 85 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  bif i == 86 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  bif i == 87 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  bif i == 88 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i.blt 83 then databaseLLLLLRRRL i else databaseLLLLLRRRR i

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 77 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 66 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 44 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLLL (i : Nat) : Clause :=
  bif i == 89 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  bif i == 90 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  bif i == 91 then [(23, false), (26, false), (29, false), (32, false), (35, false)] else
  bif i == 92 then [(24, false), (27, false), (30, false), (33, false), (36, false)] else
  bif i == 93 then [(25, false), (28, false), (31, false), (34, false), (37, false)] else
  []

noncomputable def databaseLLLLRLLLR (i : Nat) : Clause :=
  bif i == 94 then [(26, false), (29, false), (32, false), (35, false), (38, false)] else
  bif i == 95 then [(27, false), (30, false), (33, false), (36, false), (39, false)] else
  bif i == 96 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  bif i == 97 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  bif i == 98 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  bif i == 99 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  []

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i.blt 94 then databaseLLLLRLLLL i else databaseLLLLRLLLR i

noncomputable def databaseLLLLRLLRL (i : Nat) : Clause :=
  bif i == 100 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  bif i == 101 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  bif i == 102 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  bif i == 103 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  bif i == 104 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  []

noncomputable def databaseLLLLRLLRR (i : Nat) : Clause :=
  bif i == 105 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  bif i == 106 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  bif i == 107 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  bif i == 108 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  bif i == 109 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  bif i == 110 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i.blt 105 then databaseLLLLRLLRL i else databaseLLLLRLLRR i

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 100 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRLL (i : Nat) : Clause :=
  bif i == 111 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  bif i == 112 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  bif i == 113 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  bif i == 114 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  bif i == 115 then [(19, false), (23, false), (27, false), (31, false), (35, false)] else
  []

noncomputable def databaseLLLLRLRLR (i : Nat) : Clause :=
  bif i == 116 then [(20, false), (24, false), (28, false), (32, false), (36, false)] else
  bif i == 117 then [(21, false), (25, false), (29, false), (33, false), (37, false)] else
  bif i == 118 then [(22, false), (26, false), (30, false), (34, false), (38, false)] else
  bif i == 119 then [(23, false), (27, false), (31, false), (35, false), (39, false)] else
  bif i == 120 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  bif i == 121 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  []

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i.blt 116 then databaseLLLLRLRLL i else databaseLLLLRLRLR i

noncomputable def databaseLLLLRLRRL (i : Nat) : Clause :=
  bif i == 122 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  bif i == 123 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  bif i == 124 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  bif i == 125 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  bif i == 126 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  bif i == 127 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  []

noncomputable def databaseLLLLRLRRR (i : Nat) : Clause :=
  bif i == 128 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  bif i == 129 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  bif i == 130 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  bif i == 131 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  bif i == 132 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  bif i == 133 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i.blt 128 then databaseLLLLRLRRL i else databaseLLLLRLRRR i

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 122 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 111 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLLL (i : Nat) : Clause :=
  bif i == 134 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  bif i == 135 then [(15, false), (20, false), (25, false), (30, false), (35, false)] else
  bif i == 136 then [(16, false), (21, false), (26, false), (31, false), (36, false)] else
  bif i == 137 then [(17, false), (22, false), (27, false), (32, false), (37, false)] else
  bif i == 138 then [(18, false), (23, false), (28, false), (33, false), (38, false)] else
  []

noncomputable def databaseLLLLRRLLR (i : Nat) : Clause :=
  bif i == 139 then [(19, false), (24, false), (29, false), (34, false), (39, false)] else
  bif i == 140 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  bif i == 141 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  bif i == 142 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  bif i == 143 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  bif i == 144 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  []

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i.blt 139 then databaseLLLLRRLLL i else databaseLLLLRRLLR i

noncomputable def databaseLLLLRRLRL (i : Nat) : Clause :=
  bif i == 145 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  bif i == 146 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  bif i == 147 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  bif i == 148 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  bif i == 149 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  []

noncomputable def databaseLLLLRRLRR (i : Nat) : Clause :=
  bif i == 150 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  bif i == 151 then [(11, false), (17, false), (23, false), (29, false), (35, false)] else
  bif i == 152 then [(12, false), (18, false), (24, false), (30, false), (36, false)] else
  bif i == 153 then [(13, false), (19, false), (25, false), (31, false), (37, false)] else
  bif i == 154 then [(14, false), (20, false), (26, false), (32, false), (38, false)] else
  bif i == 155 then [(15, false), (21, false), (27, false), (33, false), (39, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i.blt 150 then databaseLLLLRRLRL i else databaseLLLLRRLRR i

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 145 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRLL (i : Nat) : Clause :=
  bif i == 156 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  bif i == 157 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  bif i == 158 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  bif i == 159 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  bif i == 160 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  []

noncomputable def databaseLLLLRRRLR (i : Nat) : Clause :=
  bif i == 161 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  bif i == 162 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  bif i == 163 then [(7, false), (14, false), (21, false), (28, false), (35, false)] else
  bif i == 164 then [(8, false), (15, false), (22, false), (29, false), (36, false)] else
  bif i == 165 then [(9, false), (16, false), (23, false), (30, false), (37, false)] else
  bif i == 166 then [(10, false), (17, false), (24, false), (31, false), (38, false)] else
  []

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i.blt 161 then databaseLLLLRRRLL i else databaseLLLLRRRLR i

noncomputable def databaseLLLLRRRRL (i : Nat) : Clause :=
  bif i == 167 then [(11, false), (18, false), (25, false), (32, false), (39, false)] else
  bif i == 168 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  bif i == 169 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  bif i == 170 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  bif i == 171 then [(3, false), (11, false), (19, false), (27, false), (35, false)] else
  bif i == 172 then [(4, false), (12, false), (20, false), (28, false), (36, false)] else
  []

noncomputable def databaseLLLLRRRRR (i : Nat) : Clause :=
  bif i == 173 then [(5, false), (13, false), (21, false), (29, false), (37, false)] else
  bif i == 174 then [(6, false), (14, false), (22, false), (30, false), (38, false)] else
  bif i == 175 then [(7, false), (15, false), (23, false), (31, false), (39, false)] else
  bif i == 176 then [(0, false), (9, false), (18, false), (27, false), (36, false)] else
  bif i == 177 then [(1, false), (10, false), (19, false), (28, false), (37, false)] else
  bif i == 178 then [(2, false), (11, false), (20, false), (29, false), (38, false)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i.blt 173 then databaseLLLLRRRRL i else databaseLLLLRRRRR i

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  bif i.blt 167 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  bif i.blt 156 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  bif i.blt 134 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  bif i.blt 89 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLLL (i : Nat) : Clause :=
  bif i == 179 then [(3, false), (12, false), (21, false), (30, false), (39, false)] else
  bif i == 180 then [(1, true), (40, true)] else
  bif i == 181 then [(0, true), (40, true)] else
  bif i == 182 then [(0, true), (1, true), (41, true)] else
  bif i == 183 then [(4, true), (42, true)] else
  []

noncomputable def databaseLLLRLLLLR (i : Nat) : Clause :=
  bif i == 184 then [(3, true), (42, true)] else
  bif i == 185 then [(3, true), (4, true), (43, true)] else
  bif i == 186 then [(42, false), (44, true)] else
  bif i == 187 then [(43, false), (45, true)] else
  bif i == 188 then [(2, true), (44, true)] else
  bif i == 189 then [(2, true), (42, false), (45, true)] else
  []

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLLLLL i else databaseLLLRLLLLR i

noncomputable def databaseLLLRLLLRL (i : Nat) : Clause :=
  bif i == 190 then [(2, true), (43, false), (46, true)] else
  bif i == 191 then [(44, false), (47, true)] else
  bif i == 192 then [(45, false), (48, true)] else
  bif i == 193 then [(46, false), (49, true)] else
  bif i == 194 then [(40, false), (47, true)] else
  []

noncomputable def databaseLLLRLLLRR (i : Nat) : Clause :=
  bif i == 195 then [(40, false), (44, false), (48, true)] else
  bif i == 196 then [(40, false), (45, false), (49, true)] else
  bif i == 197 then [(40, false), (46, false), (50, true)] else
  bif i == 198 then [(41, false), (48, true)] else
  bif i == 199 then [(41, false), (44, false), (49, true)] else
  bif i == 200 then [(41, false), (45, false), (50, true)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i.blt 195 then databaseLLLRLLLRL i else databaseLLLRLLLRR i

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 190 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRLL (i : Nat) : Clause :=
  bif i == 201 then [(41, false), (46, false), (51, true)] else
  bif i == 202 then [(6, true), (52, true)] else
  bif i == 203 then [(5, true), (52, true)] else
  bif i == 204 then [(5, true), (6, true), (53, true)] else
  bif i == 205 then [(9, true), (54, true)] else
  []

noncomputable def databaseLLLRLLRLR (i : Nat) : Clause :=
  bif i == 206 then [(8, true), (54, true)] else
  bif i == 207 then [(8, true), (9, true), (55, true)] else
  bif i == 208 then [(54, false), (56, true)] else
  bif i == 209 then [(55, false), (57, true)] else
  bif i == 210 then [(7, true), (56, true)] else
  bif i == 211 then [(7, true), (54, false), (57, true)] else
  []

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i.blt 206 then databaseLLLRLLRLL i else databaseLLLRLLRLR i

noncomputable def databaseLLLRLLRRL (i : Nat) : Clause :=
  bif i == 212 then [(7, true), (55, false), (58, true)] else
  bif i == 213 then [(56, false), (59, true)] else
  bif i == 214 then [(57, false), (60, true)] else
  bif i == 215 then [(58, false), (61, true)] else
  bif i == 216 then [(52, false), (59, true)] else
  bif i == 217 then [(52, false), (56, false), (60, true)] else
  []

noncomputable def databaseLLLRLLRRR (i : Nat) : Clause :=
  bif i == 218 then [(52, false), (57, false), (61, true)] else
  bif i == 219 then [(52, false), (58, false), (62, true)] else
  bif i == 220 then [(53, false), (60, true)] else
  bif i == 221 then [(53, false), (56, false), (61, true)] else
  bif i == 222 then [(53, false), (57, false), (62, true)] else
  bif i == 223 then [(53, false), (58, false), (63, true)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i.blt 218 then databaseLLLRLLRRL i else databaseLLLRLLRRR i

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 212 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 201 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLLL (i : Nat) : Clause :=
  bif i == 224 then [(59, false), (64, true)] else
  bif i == 225 then [(60, false), (65, true)] else
  bif i == 226 then [(61, false), (66, true)] else
  bif i == 227 then [(62, false), (67, true)] else
  bif i == 228 then [(63, false), (68, true)] else
  []

noncomputable def databaseLLLRLRLLR (i : Nat) : Clause :=
  bif i == 229 then [(47, false), (64, true)] else
  bif i == 230 then [(47, false), (59, false), (65, true)] else
  bif i == 231 then [(47, false), (60, false), (66, true)] else
  bif i == 232 then [(47, false), (61, false), (67, true)] else
  bif i == 233 then [(47, false), (62, false), (68, true)] else
  bif i == 234 then [(47, false), (63, false), (69, true)] else
  []

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i.blt 229 then databaseLLLRLRLLL i else databaseLLLRLRLLR i

noncomputable def databaseLLLRLRLRL (i : Nat) : Clause :=
  bif i == 235 then [(48, false), (65, true)] else
  bif i == 236 then [(48, false), (59, false), (66, true)] else
  bif i == 237 then [(48, false), (60, false), (67, true)] else
  bif i == 238 then [(48, false), (61, false), (68, true)] else
  bif i == 239 then [(48, false), (62, false), (69, true)] else
  []

noncomputable def databaseLLLRLRLRR (i : Nat) : Clause :=
  bif i == 240 then [(48, false), (63, false), (70, true)] else
  bif i == 241 then [(49, false), (66, true)] else
  bif i == 242 then [(49, false), (59, false), (67, true)] else
  bif i == 243 then [(49, false), (60, false), (68, true)] else
  bif i == 244 then [(49, false), (61, false), (69, true)] else
  bif i == 245 then [(49, false), (62, false), (70, true)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i.blt 240 then databaseLLLRLRLRL i else databaseLLLRLRLRR i

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 235 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRLL (i : Nat) : Clause :=
  bif i == 246 then [(49, false), (63, false), (71, true)] else
  bif i == 247 then [(50, false), (67, true)] else
  bif i == 248 then [(50, false), (59, false), (68, true)] else
  bif i == 249 then [(50, false), (60, false), (69, true)] else
  bif i == 250 then [(50, false), (61, false), (70, true)] else
  []

noncomputable def databaseLLLRLRRLR (i : Nat) : Clause :=
  bif i == 251 then [(50, false), (62, false), (71, true)] else
  bif i == 252 then [(50, false), (63, false), (72, true)] else
  bif i == 253 then [(51, false), (68, true)] else
  bif i == 254 then [(51, false), (59, false), (69, true)] else
  bif i == 255 then [(51, false), (60, false), (70, true)] else
  bif i == 256 then [(51, false), (61, false), (71, true)] else
  []

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i.blt 251 then databaseLLLRLRRLL i else databaseLLLRLRRLR i

noncomputable def databaseLLLRLRRRL (i : Nat) : Clause :=
  bif i == 257 then [(51, false), (62, false), (72, true)] else
  bif i == 258 then [(51, false), (63, false), (73, true)] else
  bif i == 259 then [(11, true), (74, true)] else
  bif i == 260 then [(10, true), (74, true)] else
  bif i == 261 then [(10, true), (11, true), (75, true)] else
  bif i == 262 then [(14, true), (76, true)] else
  []

noncomputable def databaseLLLRLRRRR (i : Nat) : Clause :=
  bif i == 263 then [(13, true), (76, true)] else
  bif i == 264 then [(13, true), (14, true), (77, true)] else
  bif i == 265 then [(76, false), (78, true)] else
  bif i == 266 then [(77, false), (79, true)] else
  bif i == 267 then [(12, true), (78, true)] else
  bif i == 268 then [(12, true), (76, false), (79, true)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i.blt 263 then databaseLLLRLRRRL i else databaseLLLRLRRRR i

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 257 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 246 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 224 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLLL (i : Nat) : Clause :=
  bif i == 269 then [(12, true), (77, false), (80, true)] else
  bif i == 270 then [(78, false), (81, true)] else
  bif i == 271 then [(79, false), (82, true)] else
  bif i == 272 then [(80, false), (83, true)] else
  bif i == 273 then [(74, false), (81, true)] else
  []

noncomputable def databaseLLLRRLLLR (i : Nat) : Clause :=
  bif i == 274 then [(74, false), (78, false), (82, true)] else
  bif i == 275 then [(74, false), (79, false), (83, true)] else
  bif i == 276 then [(74, false), (80, false), (84, true)] else
  bif i == 277 then [(75, false), (82, true)] else
  bif i == 278 then [(75, false), (78, false), (83, true)] else
  bif i == 279 then [(75, false), (79, false), (84, true)] else
  []

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i.blt 274 then databaseLLLRRLLLL i else databaseLLLRRLLLR i

noncomputable def databaseLLLRRLLRL (i : Nat) : Clause :=
  bif i == 280 then [(75, false), (80, false), (85, true)] else
  bif i == 281 then [(16, true), (86, true)] else
  bif i == 282 then [(15, true), (86, true)] else
  bif i == 283 then [(15, true), (16, true), (87, true)] else
  bif i == 284 then [(19, true), (88, true)] else
  []

noncomputable def databaseLLLRRLLRR (i : Nat) : Clause :=
  bif i == 285 then [(18, true), (88, true)] else
  bif i == 286 then [(18, true), (19, true), (89, true)] else
  bif i == 287 then [(88, false), (90, true)] else
  bif i == 288 then [(89, false), (91, true)] else
  bif i == 289 then [(17, true), (90, true)] else
  bif i == 290 then [(17, true), (88, false), (91, true)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i.blt 285 then databaseLLLRRLLRL i else databaseLLLRRLLRR i

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRLL (i : Nat) : Clause :=
  bif i == 291 then [(17, true), (89, false), (92, true)] else
  bif i == 292 then [(90, false), (93, true)] else
  bif i == 293 then [(91, false), (94, true)] else
  bif i == 294 then [(92, false), (95, true)] else
  bif i == 295 then [(86, false), (93, true)] else
  []

noncomputable def databaseLLLRRLRLR (i : Nat) : Clause :=
  bif i == 296 then [(86, false), (90, false), (94, true)] else
  bif i == 297 then [(86, false), (91, false), (95, true)] else
  bif i == 298 then [(86, false), (92, false), (96, true)] else
  bif i == 299 then [(87, false), (94, true)] else
  bif i == 300 then [(87, false), (90, false), (95, true)] else
  bif i == 301 then [(87, false), (91, false), (96, true)] else
  []

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLLRRLRLL i else databaseLLLRRLRLR i

noncomputable def databaseLLLRRLRRL (i : Nat) : Clause :=
  bif i == 302 then [(87, false), (92, false), (97, true)] else
  bif i == 303 then [(93, false), (98, true)] else
  bif i == 304 then [(94, false), (99, true)] else
  bif i == 305 then [(95, false), (100, true)] else
  bif i == 306 then [(96, false), (101, true)] else
  bif i == 307 then [(97, false), (102, true)] else
  []

noncomputable def databaseLLLRRLRRR (i : Nat) : Clause :=
  bif i == 308 then [(81, false), (98, true)] else
  bif i == 309 then [(81, false), (93, false), (99, true)] else
  bif i == 310 then [(81, false), (94, false), (100, true)] else
  bif i == 311 then [(81, false), (95, false), (101, true)] else
  bif i == 312 then [(81, false), (96, false), (102, true)] else
  bif i == 313 then [(81, false), (97, false), (103, true)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i.blt 308 then databaseLLLRRLRRL i else databaseLLLRRLRRR i

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 302 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 291 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLLL (i : Nat) : Clause :=
  bif i == 314 then [(82, false), (99, true)] else
  bif i == 315 then [(82, false), (93, false), (100, true)] else
  bif i == 316 then [(82, false), (94, false), (101, true)] else
  bif i == 317 then [(82, false), (95, false), (102, true)] else
  bif i == 318 then [(82, false), (96, false), (103, true)] else
  []

noncomputable def databaseLLLRRRLLR (i : Nat) : Clause :=
  bif i == 319 then [(82, false), (97, false), (104, true)] else
  bif i == 320 then [(83, false), (100, true)] else
  bif i == 321 then [(83, false), (93, false), (101, true)] else
  bif i == 322 then [(83, false), (94, false), (102, true)] else
  bif i == 323 then [(83, false), (95, false), (103, true)] else
  bif i == 324 then [(83, false), (96, false), (104, true)] else
  []

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i.blt 319 then databaseLLLRRRLLL i else databaseLLLRRRLLR i

noncomputable def databaseLLLRRRLRL (i : Nat) : Clause :=
  bif i == 325 then [(83, false), (97, false), (105, true)] else
  bif i == 326 then [(84, false), (101, true)] else
  bif i == 327 then [(84, false), (93, false), (102, true)] else
  bif i == 328 then [(84, false), (94, false), (103, true)] else
  bif i == 329 then [(84, false), (95, false), (104, true)] else
  []

noncomputable def databaseLLLRRRLRR (i : Nat) : Clause :=
  bif i == 330 then [(84, false), (96, false), (105, true)] else
  bif i == 331 then [(84, false), (97, false), (106, true)] else
  bif i == 332 then [(85, false), (102, true)] else
  bif i == 333 then [(85, false), (93, false), (103, true)] else
  bif i == 334 then [(85, false), (94, false), (104, true)] else
  bif i == 335 then [(85, false), (95, false), (105, true)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i.blt 330 then databaseLLLRRRLRL i else databaseLLLRRRLRR i

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 325 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRLL (i : Nat) : Clause :=
  bif i == 336 then [(85, false), (96, false), (106, true)] else
  bif i == 337 then [(85, false), (97, false), (107, true)] else
  bif i == 338 then [(98, false), (108, true)] else
  bif i == 339 then [(99, false), (109, true)] else
  bif i == 340 then [(100, false), (110, true)] else
  []

noncomputable def databaseLLLRRRRLR (i : Nat) : Clause :=
  bif i == 341 then [(101, false), (111, true)] else
  bif i == 342 then [(102, false), (112, true)] else
  bif i == 343 then [(103, false), (113, true)] else
  bif i == 344 then [(104, false), (114, true)] else
  bif i == 345 then [(105, false), (115, true)] else
  bif i == 346 then [(106, false), (116, true)] else
  []

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i.blt 341 then databaseLLLRRRRLL i else databaseLLLRRRRLR i

noncomputable def databaseLLLRRRRRL (i : Nat) : Clause :=
  bif i == 347 then [(107, false), (117, true)] else
  bif i == 348 then [(64, false), (108, true)] else
  bif i == 349 then [(64, false), (98, false), (109, true)] else
  bif i == 350 then [(64, false), (99, false), (110, true)] else
  bif i == 351 then [(64, false), (100, false), (111, true)] else
  bif i == 352 then [(64, false), (101, false), (112, true)] else
  []

noncomputable def databaseLLLRRRRRR (i : Nat) : Clause :=
  bif i == 353 then [(64, false), (102, false), (113, true)] else
  bif i == 354 then [(64, false), (103, false), (114, true)] else
  bif i == 355 then [(64, false), (104, false), (115, true)] else
  bif i == 356 then [(64, false), (105, false), (116, true)] else
  bif i == 357 then [(64, false), (106, false), (117, true)] else
  bif i == 358 then [(64, false), (107, false), (118, true)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i.blt 353 then databaseLLLRRRRRL i else databaseLLLRRRRRR i

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  bif i.blt 347 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  bif i.blt 314 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  bif i.blt 269 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i.blt 179 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLLL (i : Nat) : Clause :=
  bif i == 359 then [(65, false), (109, true)] else
  bif i == 360 then [(65, false), (98, false), (110, true)] else
  bif i == 361 then [(65, false), (99, false), (111, true)] else
  bif i == 362 then [(65, false), (100, false), (112, true)] else
  bif i == 363 then [(65, false), (101, false), (113, true)] else
  []

noncomputable def databaseLLRLLLLLR (i : Nat) : Clause :=
  bif i == 364 then [(65, false), (102, false), (114, true)] else
  bif i == 365 then [(65, false), (103, false), (115, true)] else
  bif i == 366 then [(65, false), (104, false), (116, true)] else
  bif i == 367 then [(65, false), (105, false), (117, true)] else
  bif i == 368 then [(65, false), (106, false), (118, true)] else
  bif i == 369 then [(65, false), (107, false)] else
  []

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  bif i.blt 364 then databaseLLRLLLLLL i else databaseLLRLLLLLR i

noncomputable def databaseLLRLLLLRL (i : Nat) : Clause :=
  bif i == 370 then [(66, false), (110, true)] else
  bif i == 371 then [(66, false), (98, false), (111, true)] else
  bif i == 372 then [(66, false), (99, false), (112, true)] else
  bif i == 373 then [(66, false), (100, false), (113, true)] else
  bif i == 374 then [(66, false), (101, false), (114, true)] else
  []

noncomputable def databaseLLRLLLLRR (i : Nat) : Clause :=
  bif i == 375 then [(66, false), (102, false), (115, true)] else
  bif i == 376 then [(66, false), (103, false), (116, true)] else
  bif i == 377 then [(66, false), (104, false), (117, true)] else
  bif i == 378 then [(66, false), (105, false), (118, true)] else
  bif i == 379 then [(66, false), (106, false)] else
  bif i == 380 then [(67, false), (111, true)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i.blt 375 then databaseLLRLLLLRL i else databaseLLRLLLLRR i

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 370 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRLL (i : Nat) : Clause :=
  bif i == 381 then [(67, false), (98, false), (112, true)] else
  bif i == 382 then [(67, false), (99, false), (113, true)] else
  bif i == 383 then [(67, false), (100, false), (114, true)] else
  bif i == 384 then [(67, false), (101, false), (115, true)] else
  bif i == 385 then [(67, false), (102, false), (116, true)] else
  []

noncomputable def databaseLLRLLLRLR (i : Nat) : Clause :=
  bif i == 386 then [(67, false), (103, false), (117, true)] else
  bif i == 387 then [(67, false), (104, false), (118, true)] else
  bif i == 388 then [(67, false), (105, false)] else
  bif i == 389 then [(68, false), (112, true)] else
  bif i == 390 then [(68, false), (98, false), (113, true)] else
  bif i == 391 then [(68, false), (99, false), (114, true)] else
  []

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i.blt 386 then databaseLLRLLLRLL i else databaseLLRLLLRLR i

noncomputable def databaseLLRLLLRRL (i : Nat) : Clause :=
  bif i == 392 then [(68, false), (100, false), (115, true)] else
  bif i == 393 then [(68, false), (101, false), (116, true)] else
  bif i == 394 then [(68, false), (102, false), (117, true)] else
  bif i == 395 then [(68, false), (103, false), (118, true)] else
  bif i == 396 then [(68, false), (104, false)] else
  []

noncomputable def databaseLLRLLLRRR (i : Nat) : Clause :=
  bif i == 397 then [(69, false), (113, true)] else
  bif i == 398 then [(69, false), (98, false), (114, true)] else
  bif i == 399 then [(69, false), (99, false), (115, true)] else
  bif i == 400 then [(69, false), (100, false), (116, true)] else
  bif i == 401 then [(69, false), (101, false), (117, true)] else
  bif i == 402 then [(69, false), (102, false), (118, true)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i.blt 397 then databaseLLRLLLRRL i else databaseLLRLLLRRR i

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 381 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLLL (i : Nat) : Clause :=
  bif i == 403 then [(69, false), (103, false)] else
  bif i == 404 then [(70, false), (114, true)] else
  bif i == 405 then [(70, false), (98, false), (115, true)] else
  bif i == 406 then [(70, false), (99, false), (116, true)] else
  bif i == 407 then [(70, false), (100, false), (117, true)] else
  []

noncomputable def databaseLLRLLRLLR (i : Nat) : Clause :=
  bif i == 408 then [(70, false), (101, false), (118, true)] else
  bif i == 409 then [(70, false), (102, false)] else
  bif i == 410 then [(71, false), (115, true)] else
  bif i == 411 then [(71, false), (98, false), (116, true)] else
  bif i == 412 then [(71, false), (99, false), (117, true)] else
  bif i == 413 then [(71, false), (100, false), (118, true)] else
  []

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRLLRLLL i else databaseLLRLLRLLR i

noncomputable def databaseLLRLLRLRL (i : Nat) : Clause :=
  bif i == 414 then [(71, false), (101, false)] else
  bif i == 415 then [(72, false), (116, true)] else
  bif i == 416 then [(72, false), (98, false), (117, true)] else
  bif i == 417 then [(72, false), (99, false), (118, true)] else
  bif i == 418 then [(72, false), (100, false)] else
  []

noncomputable def databaseLLRLLRLRR (i : Nat) : Clause :=
  bif i == 419 then [(73, false), (117, true)] else
  bif i == 420 then [(73, false), (98, false), (118, true)] else
  bif i == 421 then [(73, false), (99, false)] else
  bif i == 422 then [(21, true), (119, true)] else
  bif i == 423 then [(20, true), (119, true)] else
  bif i == 424 then [(20, true), (21, true), (120, true)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i.blt 419 then databaseLLRLLRLRL i else databaseLLRLLRLRR i

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 414 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRLL (i : Nat) : Clause :=
  bif i == 425 then [(24, true), (121, true)] else
  bif i == 426 then [(23, true), (121, true)] else
  bif i == 427 then [(23, true), (24, true), (122, true)] else
  bif i == 428 then [(121, false), (123, true)] else
  bif i == 429 then [(122, false), (124, true)] else
  []

noncomputable def databaseLLRLLRRLR (i : Nat) : Clause :=
  bif i == 430 then [(22, true), (123, true)] else
  bif i == 431 then [(22, true), (121, false), (124, true)] else
  bif i == 432 then [(22, true), (122, false), (125, true)] else
  bif i == 433 then [(123, false), (126, true)] else
  bif i == 434 then [(124, false), (127, true)] else
  bif i == 435 then [(125, false), (128, true)] else
  []

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i.blt 430 then databaseLLRLLRRLL i else databaseLLRLLRRLR i

noncomputable def databaseLLRLLRRRL (i : Nat) : Clause :=
  bif i == 436 then [(119, false), (126, true)] else
  bif i == 437 then [(119, false), (123, false), (127, true)] else
  bif i == 438 then [(119, false), (124, false), (128, true)] else
  bif i == 439 then [(119, false), (125, false), (129, true)] else
  bif i == 440 then [(120, false), (127, true)] else
  bif i == 441 then [(120, false), (123, false), (128, true)] else
  []

noncomputable def databaseLLRLLRRRR (i : Nat) : Clause :=
  bif i == 442 then [(120, false), (124, false), (129, true)] else
  bif i == 443 then [(120, false), (125, false), (130, true)] else
  bif i == 444 then [(26, true), (131, true)] else
  bif i == 445 then [(25, true), (131, true)] else
  bif i == 446 then [(25, true), (26, true), (132, true)] else
  bif i == 447 then [(29, true), (133, true)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i.blt 442 then databaseLLRLLRRRL i else databaseLLRLLRRRR i

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 436 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 425 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 403 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLLL (i : Nat) : Clause :=
  bif i == 448 then [(28, true), (133, true)] else
  bif i == 449 then [(28, true), (29, true), (134, true)] else
  bif i == 450 then [(133, false), (135, true)] else
  bif i == 451 then [(134, false), (136, true)] else
  bif i == 452 then [(27, true), (135, true)] else
  []

noncomputable def databaseLLRLRLLLR (i : Nat) : Clause :=
  bif i == 453 then [(27, true), (133, false), (136, true)] else
  bif i == 454 then [(27, true), (134, false), (137, true)] else
  bif i == 455 then [(135, false), (138, true)] else
  bif i == 456 then [(136, false), (139, true)] else
  bif i == 457 then [(137, false), (140, true)] else
  bif i == 458 then [(131, false), (138, true)] else
  []

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i.blt 453 then databaseLLRLRLLLL i else databaseLLRLRLLLR i

noncomputable def databaseLLRLRLLRL (i : Nat) : Clause :=
  bif i == 459 then [(131, false), (135, false), (139, true)] else
  bif i == 460 then [(131, false), (136, false), (140, true)] else
  bif i == 461 then [(131, false), (137, false), (141, true)] else
  bif i == 462 then [(132, false), (139, true)] else
  bif i == 463 then [(132, false), (135, false), (140, true)] else
  []

noncomputable def databaseLLRLRLLRR (i : Nat) : Clause :=
  bif i == 464 then [(132, false), (136, false), (141, true)] else
  bif i == 465 then [(132, false), (137, false), (142, true)] else
  bif i == 466 then [(138, false), (143, true)] else
  bif i == 467 then [(139, false), (144, true)] else
  bif i == 468 then [(140, false), (145, true)] else
  bif i == 469 then [(141, false), (146, true)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRLRLLRL i else databaseLLRLRLLRR i

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 459 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRLL (i : Nat) : Clause :=
  bif i == 470 then [(142, false), (147, true)] else
  bif i == 471 then [(126, false), (143, true)] else
  bif i == 472 then [(126, false), (138, false), (144, true)] else
  bif i == 473 then [(126, false), (139, false), (145, true)] else
  bif i == 474 then [(126, false), (140, false), (146, true)] else
  []

noncomputable def databaseLLRLRLRLR (i : Nat) : Clause :=
  bif i == 475 then [(126, false), (141, false), (147, true)] else
  bif i == 476 then [(126, false), (142, false), (148, true)] else
  bif i == 477 then [(127, false), (144, true)] else
  bif i == 478 then [(127, false), (138, false), (145, true)] else
  bif i == 479 then [(127, false), (139, false), (146, true)] else
  bif i == 480 then [(127, false), (140, false), (147, true)] else
  []

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i.blt 475 then databaseLLRLRLRLL i else databaseLLRLRLRLR i

noncomputable def databaseLLRLRLRRL (i : Nat) : Clause :=
  bif i == 481 then [(127, false), (141, false), (148, true)] else
  bif i == 482 then [(127, false), (142, false), (149, true)] else
  bif i == 483 then [(128, false), (145, true)] else
  bif i == 484 then [(128, false), (138, false), (146, true)] else
  bif i == 485 then [(128, false), (139, false), (147, true)] else
  bif i == 486 then [(128, false), (140, false), (148, true)] else
  []

noncomputable def databaseLLRLRLRRR (i : Nat) : Clause :=
  bif i == 487 then [(128, false), (141, false), (149, true)] else
  bif i == 488 then [(128, false), (142, false), (150, true)] else
  bif i == 489 then [(129, false), (146, true)] else
  bif i == 490 then [(129, false), (138, false), (147, true)] else
  bif i == 491 then [(129, false), (139, false), (148, true)] else
  bif i == 492 then [(129, false), (140, false), (149, true)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i.blt 487 then databaseLLRLRLRRL i else databaseLLRLRLRRR i

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 481 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 470 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLLL (i : Nat) : Clause :=
  bif i == 493 then [(129, false), (141, false), (150, true)] else
  bif i == 494 then [(129, false), (142, false), (151, true)] else
  bif i == 495 then [(130, false), (147, true)] else
  bif i == 496 then [(130, false), (138, false), (148, true)] else
  bif i == 497 then [(130, false), (139, false), (149, true)] else
  []

noncomputable def databaseLLRLRRLLR (i : Nat) : Clause :=
  bif i == 498 then [(130, false), (140, false), (150, true)] else
  bif i == 499 then [(130, false), (141, false), (151, true)] else
  bif i == 500 then [(130, false), (142, false), (152, true)] else
  bif i == 501 then [(31, true), (153, true)] else
  bif i == 502 then [(30, true), (153, true)] else
  bif i == 503 then [(30, true), (31, true), (154, true)] else
  []

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i.blt 498 then databaseLLRLRRLLL i else databaseLLRLRRLLR i

noncomputable def databaseLLRLRRLRL (i : Nat) : Clause :=
  bif i == 504 then [(34, true), (155, true)] else
  bif i == 505 then [(33, true), (155, true)] else
  bif i == 506 then [(33, true), (34, true), (156, true)] else
  bif i == 507 then [(155, false), (157, true)] else
  bif i == 508 then [(156, false), (158, true)] else
  []

noncomputable def databaseLLRLRRLRR (i : Nat) : Clause :=
  bif i == 509 then [(32, true), (157, true)] else
  bif i == 510 then [(32, true), (155, false), (158, true)] else
  bif i == 511 then [(32, true), (156, false), (159, true)] else
  bif i == 512 then [(157, false), (160, true)] else
  bif i == 513 then [(158, false), (161, true)] else
  bif i == 514 then [(159, false), (162, true)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i.blt 509 then databaseLLRLRRLRL i else databaseLLRLRRLRR i

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 504 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRLL (i : Nat) : Clause :=
  bif i == 515 then [(153, false), (160, true)] else
  bif i == 516 then [(153, false), (157, false), (161, true)] else
  bif i == 517 then [(153, false), (158, false), (162, true)] else
  bif i == 518 then [(153, false), (159, false), (163, true)] else
  bif i == 519 then [(154, false), (161, true)] else
  []

noncomputable def databaseLLRLRRRLR (i : Nat) : Clause :=
  bif i == 520 then [(154, false), (157, false), (162, true)] else
  bif i == 521 then [(154, false), (158, false), (163, true)] else
  bif i == 522 then [(154, false), (159, false), (164, true)] else
  bif i == 523 then [(36, true), (165, true)] else
  bif i == 524 then [(35, true), (165, true)] else
  bif i == 525 then [(35, true), (36, true), (166, true)] else
  []

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLLRLRRRLL i else databaseLLRLRRRLR i

noncomputable def databaseLLRLRRRRL (i : Nat) : Clause :=
  bif i == 526 then [(39, true), (167, true)] else
  bif i == 527 then [(38, true), (167, true)] else
  bif i == 528 then [(38, true), (39, true), (168, true)] else
  bif i == 529 then [(167, false), (169, true)] else
  bif i == 530 then [(168, false), (170, true)] else
  bif i == 531 then [(37, true), (169, true)] else
  []

noncomputable def databaseLLRLRRRRR (i : Nat) : Clause :=
  bif i == 532 then [(37, true), (167, false), (170, true)] else
  bif i == 533 then [(37, true), (168, false), (171, true)] else
  bif i == 534 then [(169, false), (172, true)] else
  bif i == 535 then [(170, false), (173, true)] else
  bif i == 536 then [(171, false), (174, true)] else
  bif i == 537 then [(165, false), (172, true)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i.blt 532 then databaseLLRLRRRRL i else databaseLLRLRRRRR i

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  bif i.blt 526 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  bif i.blt 515 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  bif i.blt 493 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  bif i.blt 448 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLLL (i : Nat) : Clause :=
  bif i == 538 then [(165, false), (169, false), (173, true)] else
  bif i == 539 then [(165, false), (170, false), (174, true)] else
  bif i == 540 then [(165, false), (171, false), (175, true)] else
  bif i == 541 then [(166, false), (173, true)] else
  bif i == 542 then [(166, false), (169, false), (174, true)] else
  []

noncomputable def databaseLLRRLLLLR (i : Nat) : Clause :=
  bif i == 543 then [(166, false), (170, false), (175, true)] else
  bif i == 544 then [(166, false), (171, false), (176, true)] else
  bif i == 545 then [(172, false), (177, true)] else
  bif i == 546 then [(173, false), (178, true)] else
  bif i == 547 then [(174, false), (179, true)] else
  bif i == 548 then [(175, false), (180, true)] else
  []

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  bif i.blt 543 then databaseLLRRLLLLL i else databaseLLRRLLLLR i

noncomputable def databaseLLRRLLLRL (i : Nat) : Clause :=
  bif i == 549 then [(176, false), (181, true)] else
  bif i == 550 then [(160, false), (177, true)] else
  bif i == 551 then [(160, false), (172, false), (178, true)] else
  bif i == 552 then [(160, false), (173, false), (179, true)] else
  bif i == 553 then [(160, false), (174, false), (180, true)] else
  []

noncomputable def databaseLLRRLLLRR (i : Nat) : Clause :=
  bif i == 554 then [(160, false), (175, false), (181, true)] else
  bif i == 555 then [(160, false), (176, false), (182, true)] else
  bif i == 556 then [(161, false), (178, true)] else
  bif i == 557 then [(161, false), (172, false), (179, true)] else
  bif i == 558 then [(161, false), (173, false), (180, true)] else
  bif i == 559 then [(161, false), (174, false), (181, true)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i.blt 554 then databaseLLRRLLLRL i else databaseLLRRLLLRR i

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 549 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRLL (i : Nat) : Clause :=
  bif i == 560 then [(161, false), (175, false), (182, true)] else
  bif i == 561 then [(161, false), (176, false), (183, true)] else
  bif i == 562 then [(162, false), (179, true)] else
  bif i == 563 then [(162, false), (172, false), (180, true)] else
  bif i == 564 then [(162, false), (173, false), (181, true)] else
  []

noncomputable def databaseLLRRLLRLR (i : Nat) : Clause :=
  bif i == 565 then [(162, false), (174, false), (182, true)] else
  bif i == 566 then [(162, false), (175, false), (183, true)] else
  bif i == 567 then [(162, false), (176, false), (184, true)] else
  bif i == 568 then [(163, false), (180, true)] else
  bif i == 569 then [(163, false), (172, false), (181, true)] else
  bif i == 570 then [(163, false), (173, false), (182, true)] else
  []

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i.blt 565 then databaseLLRRLLRLL i else databaseLLRRLLRLR i

noncomputable def databaseLLRRLLRRL (i : Nat) : Clause :=
  bif i == 571 then [(163, false), (174, false), (183, true)] else
  bif i == 572 then [(163, false), (175, false), (184, true)] else
  bif i == 573 then [(163, false), (176, false), (185, true)] else
  bif i == 574 then [(164, false), (181, true)] else
  bif i == 575 then [(164, false), (172, false), (182, true)] else
  bif i == 576 then [(164, false), (173, false), (183, true)] else
  []

noncomputable def databaseLLRRLLRRR (i : Nat) : Clause :=
  bif i == 577 then [(164, false), (174, false), (184, true)] else
  bif i == 578 then [(164, false), (175, false), (185, true)] else
  bif i == 579 then [(164, false), (176, false), (186, true)] else
  bif i == 580 then [(177, false), (187, true)] else
  bif i == 581 then [(178, false), (188, true)] else
  bif i == 582 then [(179, false), (189, true)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i.blt 577 then databaseLLRRLLRRL i else databaseLLRRLLRRR i

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 571 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 560 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLLL (i : Nat) : Clause :=
  bif i == 583 then [(180, false), (190, true)] else
  bif i == 584 then [(181, false), (191, true)] else
  bif i == 585 then [(182, false), (192, true)] else
  bif i == 586 then [(183, false), (193, true)] else
  bif i == 587 then [(184, false), (194, true)] else
  []

noncomputable def databaseLLRRLRLLR (i : Nat) : Clause :=
  bif i == 588 then [(185, false), (195, true)] else
  bif i == 589 then [(186, false), (196, true)] else
  bif i == 590 then [(143, false), (187, true)] else
  bif i == 591 then [(143, false), (177, false), (188, true)] else
  bif i == 592 then [(143, false), (178, false), (189, true)] else
  bif i == 593 then [(143, false), (179, false), (190, true)] else
  []

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i.blt 588 then databaseLLRRLRLLL i else databaseLLRRLRLLR i

noncomputable def databaseLLRRLRLRL (i : Nat) : Clause :=
  bif i == 594 then [(143, false), (180, false), (191, true)] else
  bif i == 595 then [(143, false), (181, false), (192, true)] else
  bif i == 596 then [(143, false), (182, false), (193, true)] else
  bif i == 597 then [(143, false), (183, false), (194, true)] else
  bif i == 598 then [(143, false), (184, false), (195, true)] else
  []

noncomputable def databaseLLRRLRLRR (i : Nat) : Clause :=
  bif i == 599 then [(143, false), (185, false), (196, true)] else
  bif i == 600 then [(143, false), (186, false), (197, true)] else
  bif i == 601 then [(144, false), (188, true)] else
  bif i == 602 then [(144, false), (177, false), (189, true)] else
  bif i == 603 then [(144, false), (178, false), (190, true)] else
  bif i == 604 then [(144, false), (179, false), (191, true)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i.blt 599 then databaseLLRRLRLRL i else databaseLLRRLRLRR i

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 594 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRLL (i : Nat) : Clause :=
  bif i == 605 then [(144, false), (180, false), (192, true)] else
  bif i == 606 then [(144, false), (181, false), (193, true)] else
  bif i == 607 then [(144, false), (182, false), (194, true)] else
  bif i == 608 then [(144, false), (183, false), (195, true)] else
  bif i == 609 then [(144, false), (184, false), (196, true)] else
  []

noncomputable def databaseLLRRLRRLR (i : Nat) : Clause :=
  bif i == 610 then [(144, false), (185, false), (197, true)] else
  bif i == 611 then [(144, false), (186, false)] else
  bif i == 612 then [(145, false), (189, true)] else
  bif i == 613 then [(145, false), (177, false), (190, true)] else
  bif i == 614 then [(145, false), (178, false), (191, true)] else
  bif i == 615 then [(145, false), (179, false), (192, true)] else
  []

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i.blt 610 then databaseLLRRLRRLL i else databaseLLRRLRRLR i

noncomputable def databaseLLRRLRRRL (i : Nat) : Clause :=
  bif i == 616 then [(145, false), (180, false), (193, true)] else
  bif i == 617 then [(145, false), (181, false), (194, true)] else
  bif i == 618 then [(145, false), (182, false), (195, true)] else
  bif i == 619 then [(145, false), (183, false), (196, true)] else
  bif i == 620 then [(145, false), (184, false), (197, true)] else
  bif i == 621 then [(145, false), (185, false)] else
  []

noncomputable def databaseLLRRLRRRR (i : Nat) : Clause :=
  bif i == 622 then [(146, false), (190, true)] else
  bif i == 623 then [(146, false), (177, false), (191, true)] else
  bif i == 624 then [(146, false), (178, false), (192, true)] else
  bif i == 625 then [(146, false), (179, false), (193, true)] else
  bif i == 626 then [(146, false), (180, false), (194, true)] else
  bif i == 627 then [(146, false), (181, false), (195, true)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i.blt 622 then databaseLLRRLRRRL i else databaseLLRRLRRRR i

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 616 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 605 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 583 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLLL (i : Nat) : Clause :=
  bif i == 628 then [(146, false), (182, false), (196, true)] else
  bif i == 629 then [(146, false), (183, false), (197, true)] else
  bif i == 630 then [(146, false), (184, false)] else
  bif i == 631 then [(147, false), (191, true)] else
  bif i == 632 then [(147, false), (177, false), (192, true)] else
  []

noncomputable def databaseLLRRRLLLR (i : Nat) : Clause :=
  bif i == 633 then [(147, false), (178, false), (193, true)] else
  bif i == 634 then [(147, false), (179, false), (194, true)] else
  bif i == 635 then [(147, false), (180, false), (195, true)] else
  bif i == 636 then [(147, false), (181, false), (196, true)] else
  bif i == 637 then [(147, false), (182, false), (197, true)] else
  bif i == 638 then [(147, false), (183, false)] else
  []

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i.blt 633 then databaseLLRRRLLLL i else databaseLLRRRLLLR i

noncomputable def databaseLLRRRLLRL (i : Nat) : Clause :=
  bif i == 639 then [(148, false), (192, true)] else
  bif i == 640 then [(148, false), (177, false), (193, true)] else
  bif i == 641 then [(148, false), (178, false), (194, true)] else
  bif i == 642 then [(148, false), (179, false), (195, true)] else
  bif i == 643 then [(148, false), (180, false), (196, true)] else
  []

noncomputable def databaseLLRRRLLRR (i : Nat) : Clause :=
  bif i == 644 then [(148, false), (181, false), (197, true)] else
  bif i == 645 then [(148, false), (182, false)] else
  bif i == 646 then [(149, false), (193, true)] else
  bif i == 647 then [(149, false), (177, false), (194, true)] else
  bif i == 648 then [(149, false), (178, false), (195, true)] else
  bif i == 649 then [(149, false), (179, false), (196, true)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i.blt 644 then databaseLLRRRLLRL i else databaseLLRRRLLRR i

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 639 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRLL (i : Nat) : Clause :=
  bif i == 650 then [(149, false), (180, false), (197, true)] else
  bif i == 651 then [(149, false), (181, false)] else
  bif i == 652 then [(150, false), (194, true)] else
  bif i == 653 then [(150, false), (177, false), (195, true)] else
  bif i == 654 then [(150, false), (178, false), (196, true)] else
  []

noncomputable def databaseLLRRRLRLR (i : Nat) : Clause :=
  bif i == 655 then [(150, false), (179, false), (197, true)] else
  bif i == 656 then [(150, false), (180, false)] else
  bif i == 657 then [(151, false), (195, true)] else
  bif i == 658 then [(151, false), (177, false), (196, true)] else
  bif i == 659 then [(151, false), (178, false), (197, true)] else
  bif i == 660 then [(151, false), (179, false)] else
  []

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i.blt 655 then databaseLLRRRLRLL i else databaseLLRRRLRLR i

noncomputable def databaseLLRRRLRRL (i : Nat) : Clause :=
  bif i == 661 then [(152, false), (196, true)] else
  bif i == 662 then [(152, false), (177, false), (197, true)] else
  bif i == 663 then [(152, false), (178, false)] else
  bif i == 664 then [(187, false), (198, true)] else
  bif i == 665 then [(188, false), (199, true)] else
  bif i == 666 then [(189, false), (200, true)] else
  []

noncomputable def databaseLLRRRLRRR (i : Nat) : Clause :=
  bif i == 667 then [(190, false), (201, true)] else
  bif i == 668 then [(191, false), (202, true)] else
  bif i == 669 then [(192, false), (203, true)] else
  bif i == 670 then [(193, false), (204, true)] else
  bif i == 671 then [(194, false), (205, true)] else
  bif i == 672 then [(195, false), (206, true)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i.blt 667 then databaseLLRRRLRRL i else databaseLLRRRLRRR i

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 661 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 650 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLLL (i : Nat) : Clause :=
  bif i == 673 then [(196, false), (207, true)] else
  bif i == 674 then [(197, false), (208, true)] else
  bif i == 675 then [(108, false), (198, true)] else
  bif i == 676 then [(108, false), (187, false), (199, true)] else
  bif i == 677 then [(108, false), (188, false), (200, true)] else
  []

noncomputable def databaseLLRRRRLLR (i : Nat) : Clause :=
  bif i == 678 then [(108, false), (189, false), (201, true)] else
  bif i == 679 then [(108, false), (190, false), (202, true)] else
  bif i == 680 then [(108, false), (191, false), (203, true)] else
  bif i == 681 then [(108, false), (192, false), (204, true)] else
  bif i == 682 then [(108, false), (193, false), (205, true)] else
  bif i == 683 then [(108, false), (194, false), (206, true)] else
  []

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i.blt 678 then databaseLLRRRRLLL i else databaseLLRRRRLLR i

noncomputable def databaseLLRRRRLRL (i : Nat) : Clause :=
  bif i == 684 then [(108, false), (195, false), (207, true)] else
  bif i == 685 then [(108, false), (196, false), (208, true)] else
  bif i == 686 then [(108, false), (197, false)] else
  bif i == 687 then [(109, false), (199, true)] else
  bif i == 688 then [(109, false), (187, false), (200, true)] else
  []

noncomputable def databaseLLRRRRLRR (i : Nat) : Clause :=
  bif i == 689 then [(109, false), (188, false), (201, true)] else
  bif i == 690 then [(109, false), (189, false), (202, true)] else
  bif i == 691 then [(109, false), (190, false), (203, true)] else
  bif i == 692 then [(109, false), (191, false), (204, true)] else
  bif i == 693 then [(109, false), (192, false), (205, true)] else
  bif i == 694 then [(109, false), (193, false), (206, true)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i.blt 689 then databaseLLRRRRLRL i else databaseLLRRRRLRR i

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 684 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRLL (i : Nat) : Clause :=
  bif i == 695 then [(109, false), (194, false), (207, true)] else
  bif i == 696 then [(109, false), (195, false), (208, true)] else
  bif i == 697 then [(109, false), (196, false)] else
  bif i == 698 then [(110, false), (200, true)] else
  bif i == 699 then [(110, false), (187, false), (201, true)] else
  []

noncomputable def databaseLLRRRRRLR (i : Nat) : Clause :=
  bif i == 700 then [(110, false), (188, false), (202, true)] else
  bif i == 701 then [(110, false), (189, false), (203, true)] else
  bif i == 702 then [(110, false), (190, false), (204, true)] else
  bif i == 703 then [(110, false), (191, false), (205, true)] else
  bif i == 704 then [(110, false), (192, false), (206, true)] else
  bif i == 705 then [(110, false), (193, false), (207, true)] else
  []

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i.blt 700 then databaseLLRRRRRLL i else databaseLLRRRRRLR i

noncomputable def databaseLLRRRRRRL (i : Nat) : Clause :=
  bif i == 706 then [(110, false), (194, false), (208, true)] else
  bif i == 707 then [(110, false), (195, false)] else
  bif i == 708 then [(111, false), (201, true)] else
  bif i == 709 then [(111, false), (187, false), (202, true)] else
  bif i == 710 then [(111, false), (188, false), (203, true)] else
  bif i == 711 then [(111, false), (189, false), (204, true)] else
  []

noncomputable def databaseLLRRRRRRR (i : Nat) : Clause :=
  bif i == 712 then [(111, false), (190, false), (205, true)] else
  bif i == 713 then [(111, false), (191, false), (206, true)] else
  bif i == 714 then [(111, false), (192, false), (207, true)] else
  bif i == 715 then [(111, false), (193, false), (208, true)] else
  bif i == 716 then [(111, false), (194, false)] else
  bif i == 717 then [(112, false), (202, true)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i.blt 712 then databaseLLRRRRRRL i else databaseLLRRRRRRR i

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  bif i.blt 706 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  bif i.blt 695 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  bif i.blt 673 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  bif i.blt 628 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i.blt 538 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 359 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLLL (i : Nat) : Clause :=
  bif i == 718 then [(112, false), (187, false), (203, true)] else
  bif i == 719 then [(112, false), (188, false), (204, true)] else
  bif i == 720 then [(112, false), (189, false), (205, true)] else
  bif i == 721 then [(112, false), (190, false), (206, true)] else
  bif i == 722 then [(112, false), (191, false), (207, true)] else
  []

noncomputable def databaseLRLLLLLLR (i : Nat) : Clause :=
  bif i == 723 then [(112, false), (192, false), (208, true)] else
  bif i == 724 then [(112, false), (193, false)] else
  bif i == 725 then [(113, false), (203, true)] else
  bif i == 726 then [(113, false), (187, false), (204, true)] else
  bif i == 727 then [(113, false), (188, false), (205, true)] else
  bif i == 728 then [(113, false), (189, false), (206, true)] else
  []

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  bif i.blt 723 then databaseLRLLLLLLL i else databaseLRLLLLLLR i

noncomputable def databaseLRLLLLLRL (i : Nat) : Clause :=
  bif i == 729 then [(113, false), (190, false), (207, true)] else
  bif i == 730 then [(113, false), (191, false), (208, true)] else
  bif i == 731 then [(113, false), (192, false)] else
  bif i == 732 then [(114, false), (204, true)] else
  bif i == 733 then [(114, false), (187, false), (205, true)] else
  []

noncomputable def databaseLRLLLLLRR (i : Nat) : Clause :=
  bif i == 734 then [(114, false), (188, false), (206, true)] else
  bif i == 735 then [(114, false), (189, false), (207, true)] else
  bif i == 736 then [(114, false), (190, false), (208, true)] else
  bif i == 737 then [(114, false), (191, false)] else
  bif i == 738 then [(115, false), (205, true)] else
  bif i == 739 then [(115, false), (187, false), (206, true)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i.blt 734 then databaseLRLLLLLRL i else databaseLRLLLLLRR i

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 729 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRLL (i : Nat) : Clause :=
  bif i == 740 then [(115, false), (188, false), (207, true)] else
  bif i == 741 then [(115, false), (189, false), (208, true)] else
  bif i == 742 then [(115, false), (190, false)] else
  bif i == 743 then [(116, false), (206, true)] else
  bif i == 744 then [(116, false), (187, false), (207, true)] else
  []

noncomputable def databaseLRLLLLRLR (i : Nat) : Clause :=
  bif i == 745 then [(116, false), (188, false), (208, true)] else
  bif i == 746 then [(116, false), (189, false)] else
  bif i == 747 then [(117, false), (207, true)] else
  bif i == 748 then [(117, false), (187, false), (208, true)] else
  bif i == 749 then [(117, false), (188, false)] else
  bif i == 750 then [(118, false), (208, true)] else
  []

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i.blt 745 then databaseLRLLLLRLL i else databaseLRLLLLRLR i

noncomputable def databaseLRLLLLRRL (i : Nat) : Clause :=
  bif i == 751 then [(118, false), (187, false)] else
  bif i == 752 then [(93, true)] else
  bif i == 753 then [(81, true)] else
  bif i == 754 then [(99, true)] else
  bif i == 755 then [(59, true)] else
  []

noncomputable def databaseLRLLLLRRR (i : Nat) : Clause :=
  bif i == 756 then [(64, true)] else
  bif i == 757 then [(47, true)] else
  bif i == 758 then [(65, true)] else
  bif i == 759 then [(111, true)] else
  bif i == 760 then [(194, false)] else
  bif i == 761 then [(143, true)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i.blt 756 then databaseLRLLLLRRL i else databaseLRLLLLRRR i

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 751 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 740 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLLL (i : Nat) : Clause :=
  bif i == 762 then [(133, true), (32, false), (153, true)] else
  bif i == 763 then [(135, false), (144, true)] else
  bif i == 764 then [(153, true), (135, true)] else
  bif i == 765 then [(25, true), (144, true)] else
  bif i == 766 then [(144, true)] else
  []

noncomputable def databaseLRLLLRLLR (i : Nat) : Clause :=
  bif i == 767 then [(182, false)] else
  bif i == 768 then [(126, true)] else
  bif i == 769 then [(119, true), (123, true)] else
  bif i == 770 then [(94, true), (174, true), (30, false), (16, true), (36, true), (32, false), (25, false), (27, false), (20, false), (22, false)] else
  bif i == 771 then [(165, true), (155, true), (32, false)] else
  bif i == 772 then [(94, true), (131, false), (18, true), (39, false), (173, false), (20, true), (30, true), (155, true), (90, false), (27, false), (121, true)] else
  []

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i.blt 767 then databaseLRLLLRLLL i else databaseLRLLLRLLR i

noncomputable def databaseLRLLLRLRL (i : Nat) : Clause :=
  bif i == 773 then [(180, false), (193, true), (131, false), (18, true), (39, false), (34, false), (20, true), (33, false), (27, false), (24, false)] else
  bif i == 774 then [(92, false), (179, false), (138, false), (39, false), (20, true), (33, false), (27, false)] else
  bif i == 775 then [(161, false), (193, true), (131, false), (18, true), (39, false), (34, false), (20, true), (165, false), (33, false), (32, false), (27, false), (123, true)] else
  bif i == 776 then [(101, true), (88, false), (22, false), (15, true), (34, false), (27, false), (28, false), (32, false)] else
  bif i == 777 then [(135, false), (192, true), (88, false), (25, true), (22, false), (131, false), (15, true), (21, false), (165, false), (31, false), (160, false), (27, false), (36, false), (32, false)] else
  []

noncomputable def databaseLRLLLRLRR (i : Nat) : Clause :=
  bif i == 778 then [(92, false), (25, true), (15, true), (21, false), (178, false), (31, false), (36, false)] else
  bif i == 779 then [(123, true), (131, false), (21, false), (161, true), (24, false), (167, true), (27, false), (28, false), (36, false), (33, false), (32, false)] else
  bif i == 780 then [(78, true), (60, true), (22, false), (17, false), (21, false), (27, false)] else
  bif i == 781 then [(12, false), (74, true), (57, true), (22, false), (17, false), (27, false)] else
  bif i == 782 then [(54, true), (60, true), (14, false), (74, true), (17, false)] else
  bif i == 783 then [(60, true), (76, true), (74, true), (17, false)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i.blt 778 then databaseLRLLLRLRL i else databaseLRLLLRLRR i

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 773 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRLL (i : Nat) : Clause :=
  bif i == 784 then [(153, false), (179, true), (165, false), (22, false), (17, false), (27, false)] else
  bif i == 785 then [(15, true), (95, true), (18, true), (10, false), (13, false), (22, false)] else
  bif i == 786 then [(44, true), (52, true)] else
  bif i == 787 then [(7, false), (12, false), (17, false), (10, false), (13, false), (22, false), (1, false), (45, true)] else
  bif i == 788 then [(169, true), (165, true)] else
  []

noncomputable def databaseLRLLLRRLR (i : Nat) : Clause :=
  bif i == 789 then [(138, true)] else
  bif i == 790 then [(15, false), (17, false), (60, true), (19, false), (145, true), (10, false), (40, true), (76, true)] else
  bif i == 791 then [(94, true), (88, false), (76, true)] else
  bif i == 792 then [(145, true), (10, false), (40, true), (101, false), (15, false), (19, false), (17, false), (76, true)] else
  bif i == 793 then [(153, false), (178, true)] else
  bif i == 794 then [(172, true)] else
  []

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i.blt 789 then databaseLRLLLRRLL i else databaseLRLLLRRLR i

noncomputable def databaseLRLLLRRRL (i : Nat) : Clause :=
  bif i == 795 then [(177, true)] else
  bif i == 796 then [(178, true)] else
  bif i == 797 then [(5, true), (60, true), (10, false)] else
  bif i == 798 then [(10, false), (40, true), (101, false), (15, false), (19, false), (17, false), (76, true)] else
  bif i == 799 then [(190, true)] else
  bif i == 800 then [(115, false)] else
  []

noncomputable def databaseLRLLLRRRR (i : Nat) : Clause :=
  bif i == 801 then [(103, false)] else
  bif i == 802 then [(9, true), (12, false), (57, true), (136, true), (22, false), (1, false), (15, false), (17, false)] else
  bif i == 803 then [(120, false), (40, true), (101, false), (15, false), (19, false), (17, false), (94, false), (76, true)] else
  bif i == 804 then [(123, true), (25, true), (8, false), (20, false), (1, false), (140, true), (15, false), (17, false), (14, false)] else
  bif i == 805 then [(56, true), (20, false), (1, false), (192, true), (15, false), (19, false), (17, false), (76, true)] else
  bif i == 806 then [(60, true), (20, false), (1, false), (192, true), (15, false), (19, false), (17, false), (76, true)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i.blt 801 then databaseLRLLLRRRL i else databaseLRLLLRRRR i

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 795 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 762 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLLL (i : Nat) : Clause :=
  bif i == 807 then [(40, true), (101, false), (15, false), (19, false), (17, false), (94, false), (76, true)] else
  bif i == 808 then [(66, true), (24, false), (40, false), (19, false), (14, false)] else
  bif i == 809 then [(121, true), (40, false), (101, false), (21, true), (19, false), (17, false), (14, false)] else
  bif i == 810 then [(101, false), (15, false), (19, false), (17, false), (94, false), (76, true)] else
  bif i == 811 then [(97, false)] else
  []

noncomputable def databaseLRLLRLLLR (i : Nat) : Clause :=
  bif i == 812 then [(66, true), (121, false), (40, false), (12, false), (10, false), (21, true), (15, false), (17, false), (129, true)] else
  bif i == 813 then [(25, true), (20, false), (22, false), (122, true), (139, true), (17, false), (14, false)] else
  bif i == 814 then [(121, false), (40, false), (12, false), (10, false), (21, true), (15, false), (19, false), (17, false), (100, false), (14, false)] else
  bif i == 815 then [(135, true), (22, false), (162, true), (24, false), (12, false), (19, false), (17, false), (14, false)] else
  bif i == 816 then [(135, false), (26, true), (20, false), (192, true), (24, false), (40, false), (10, false), (15, false), (17, false), (100, false)] else
  bif i == 817 then [(135, true), (192, true), (24, false), (12, false), (119, false), (19, false), (17, false), (14, false)] else
  []

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i.blt 812 then databaseLRLLRLLLL i else databaseLRLLRLLLR i

noncomputable def databaseLRLLRLLRL (i : Nat) : Clause :=
  bif i == 818 then [(20, false), (135, false), (192, true), (23, false), (24, false), (40, false), (10, false), (15, false), (17, false), (100, false), (14, false)] else
  bif i == 819 then [(40, false), (12, false), (10, false), (21, true), (15, false), (19, false), (17, false), (100, false), (14, false)] else
  bif i == 820 then [(146, true), (120, false), (135, false), (121, true)] else
  bif i == 821 then [(60, true), (1, false), (12, false), (10, false), (17, false), (76, true)] else
  bif i == 822 then [(135, false), (121, true), (192, true), (10, false), (15, false), (19, false), (17, false), (76, true)] else
  []

noncomputable def databaseLRLLRLLRR (i : Nat) : Clause :=
  bif i == 823 then [(121, true), (192, true), (12, false), (10, false), (15, false), (19, false), (17, false), (76, true)] else
  bif i == 824 then [(15, false), (19, false), (17, false), (94, false), (76, true)] else
  bif i == 825 then [(119, false), (12, false), (128, true), (121, false), (10, false), (91, true), (18, true), (76, true)] else
  bif i == 826 then [(66, true), (40, false), (21, false), (10, false), (17, false), (13, false)] else
  bif i == 827 then [(16, false), (61, true), (21, false), (12, false), (10, false), (19, false), (17, false), (76, true)] else
  bif i == 828 then [(66, true), (21, false), (12, false), (10, false), (17, false), (76, true)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i.blt 823 then databaseLRLLRLLRL i else databaseLRLLRLLRR i

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 818 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRLL (i : Nat) : Clause :=
  bif i == 829 then [(114, true), (21, false), (12, false), (10, false), (19, false), (17, false), (88, false), (76, true)] else
  bif i == 830 then [(12, false), (192, true), (121, false), (10, false), (91, true), (18, true), (76, true)] else
  bif i == 831 then [(145, true), (119, true), (121, false), (19, false), (17, false), (76, true)] else
  bif i == 832 then [(119, true), (101, false), (82, false), (121, false), (10, false), (15, true), (19, false), (17, false), (90, false), (76, true)] else
  bif i == 833 then [(192, true), (121, false), (74, false), (10, false), (91, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLLRLRLR (i : Nat) : Clause :=
  bif i == 834 then [(113, true), (74, false), (10, false), (15, true), (19, false), (88, false), (76, true)] else
  bif i == 835 then [(131, true), (120, true), (23, false), (19, false), (17, false), (14, false)] else
  bif i == 836 then [(119, false), (131, false), (12, false), (123, false), (24, false), (192, true), (19, false), (17, false), (14, false)] else
  bif i == 837 then [(101, true), (74, false), (10, false), (91, true), (18, true), (76, true)] else
  bif i == 838 then [(135, true), (21, false), (23, false), (24, false), (180, true), (10, false), (19, false), (17, false), (14, false)] else
  bif i == 839 then [(21, false), (123, false), (23, false), (24, false), (146, true), (180, true), (10, false), (19, false), (17, false), (14, false)] else
  []

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i.blt 834 then databaseLRLLRLRLL i else databaseLRLLRLRLR i

noncomputable def databaseLRLLRLRRL (i : Nat) : Clause :=
  bif i == 840 then [(123, false), (23, false), (24, false), (192, true), (10, false), (19, false), (17, false), (14, false)] else
  bif i == 841 then [(135, true), (95, false), (119, false), (24, false), (192, true), (74, false), (19, false), (17, false), (14, false)] else
  bif i == 842 then [(74, false), (10, false), (91, true), (18, true), (76, true)] else
  bif i == 843 then [(121, true), (24, false), (135, false), (10, false), (91, true), (18, true), (76, true)] else
  bif i == 844 then [(145, true), (121, false), (19, false), (17, false), (76, true)] else
  bif i == 845 then [(121, false), (135, false), (10, false), (91, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLLRLRRR (i : Nat) : Clause :=
  bif i == 846 then [(135, false), (10, false), (76, true), (91, true), (18, true)] else
  bif i == 847 then [(24, false), (135, true), (192, true), (11, false), (10, false), (19, false), (17, false), (76, true)] else
  bif i == 848 then [(10, false), (91, true), (18, true), (76, true)] else
  bif i == 849 then [(192, true), (122, false), (145, false), (135, true), (17, false)] else
  bif i == 850 then [(20, false), (11, false), (145, false), (24, true), (135, true), (17, false), (100, false), (76, true)] else
  bif i == 851 then [(122, false), (78, true), (60, true), (20, true), (27, false), (17, false), (129, true)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i.blt 846 then databaseLRLLRLRRL i else databaseLRLLRLRRR i

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 829 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLLL (i : Nat) : Clause :=
  bif i == 852 then [(113, true), (20, true), (11, false), (24, true), (135, true), (74, false), (15, true), (19, false), (17, false), (94, false), (90, false)] else
  bif i == 853 then [(11, false), (24, true), (135, true), (74, false), (19, false), (17, false), (88, false), (76, true)] else
  bif i == 854 then [(24, true), (135, true), (10, true), (19, false), (17, false), (88, false), (76, true)] else
  bif i == 855 then [(145, false), (155, false), (9, true), (24, false), (153, false), (15, true), (19, false), (100, false), (90, false), (14, false)] else
  bif i == 856 then [(113, true), (23, false), (56, false), (29, false), (10, true), (17, false), (94, false)] else
  []

noncomputable def databaseLRLLRRLLR (i : Nat) : Clause :=
  bif i == 857 then [(101, true), (192, true), (24, false), (135, true), (74, false), (15, true), (19, false), (17, false), (94, false), (90, false), (14, false)] else
  bif i == 858 then [(135, true), (10, true), (19, false), (17, false), (88, false), (76, true)] else
  bif i == 859 then [(66, true), (54, false), (28, false), (20, false), (24, false), (132, true), (128, true), (19, false), (17, false), (76, true)] else
  bif i == 860 then [(145, true), (135, false), (19, false), (17, false), (76, true)] else
  bif i == 861 then [(54, true), (20, false), (24, false), (66, true), (83, true), (10, true), (19, false), (17, false), (76, true)] else
  bif i == 862 then [(20, false), (24, false), (66, true), (158, true), (132, true), (128, true), (140, true), (83, true), (10, true), (19, false), (17, false), (76, true)] else
  []

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i.blt 857 then databaseLRLLRRLLL i else databaseLRLLRRLLR i

noncomputable def databaseLRLLRRLRL (i : Nat) : Clause :=
  bif i == 863 then [(54, false), (133, false), (20, true), (1, false), (60, true), (146, true), (83, true), (135, false), (10, true), (19, false), (17, false), (76, true)] else
  bif i == 864 then [(28, true), (20, true), (1, false), (24, false), (60, true), (146, true), (83, true), (135, false), (10, true), (19, false), (17, false), (76, true)] else
  bif i == 865 then [(7, false), (28, false), (20, true), (0, false), (1, false), (146, true), (135, false), (19, false), (76, true)] else
  bif i == 866 then [(24, false), (66, true), (192, true), (83, true), (135, false), (10, true), (19, false), (17, false), (76, true)] else
  bif i == 867 then [(119, false), (24, true), (146, true), (135, false), (19, false), (17, false), (14, false)] else
  []

noncomputable def databaseLRLLRRLRR (i : Nat) : Clause :=
  bif i == 868 then [(131, true), (20, false), (21, false), (57, true), (161, true), (19, false), (17, false), (76, true)] else
  bif i == 869 then [(66, true), (192, true), (83, true), (135, false), (10, true), (19, false), (17, false), (76, true)] else
  bif i == 870 then [(131, false), (23, true), (20, false), (12, false), (11, false), (16, false), (146, true), (145, false), (135, false), (15, true), (19, false), (88, false), (76, true)] else
  bif i == 871 then [(20, false), (12, false), (11, false), (16, false), (161, true), (146, true), (135, false), (19, false), (17, false), (88, false), (76, true)] else
  bif i == 872 then [(131, true), (124, true), (16, false), (128, true), (19, false), (17, false), (76, true)] else
  bif i == 873 then [(192, true), (10, true), (19, false), (17, false), (88, false), (76, true)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i.blt 868 then databaseLRLLRRLRL i else databaseLRLLRRLRR i

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 863 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRLL (i : Nat) : Clause :=
  bif i == 874 then [(6, true), (1, false), (60, true), (17, false), (13, false)] else
  bif i == 875 then [(56, true), (136, true), (24, false), (22, false), (12, false), (19, false), (17, false), (14, false)] else
  bif i == 876 then [(121, true), (22, false), (131, false), (12, false), (11, false), (16, false), (66, true), (19, false), (17, false), (147, true), (76, true)] else
  bif i == 877 then [(52, true), (55, true), (11, false), (48, true), (17, false), (76, true)] else
  bif i == 878 then [(22, false), (119, false), (131, false), (12, false), (11, false), (16, false), (66, true), (135, false), (19, false), (17, false), (147, true), (76, true)] else
  []

noncomputable def databaseLRLLRRRLR (i : Nat) : Clause :=
  bif i == 879 then [(119, false), (131, false), (12, false), (11, false), (16, false), (66, true), (135, false), (19, false), (17, false), (147, true), (76, true)] else
  bif i == 880 then [(91, true), (18, true), (76, true)] else
  bif i == 881 then [(131, true), (128, true), (20, true), (9, false), (17, false), (13, false)] else
  bif i == 882 then [(120, false), (121, true), (22, false), (192, true), (11, false), (17, false)] else
  bif i == 883 then [(135, true), (21, false), (22, false), (6, false), (15, true), (7, false), (74, false), (41, true), (60, true), (11, false), (17, false), (91, false), (14, false)] else
  bif i == 884 then [(121, true), (22, false), (131, false), (6, false), (20, true), (15, true), (7, false), (74, false), (41, true), (60, true), (11, false), (17, false), (91, false), (14, false)] else
  []

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i.blt 879 then databaseLRLLRRRLL i else databaseLRLLRRRLR i

noncomputable def databaseLRLLRRRRL (i : Nat) : Clause :=
  bif i == 885 then [(22, false), (131, false), (6, false), (20, true), (15, true), (7, false), (74, false), (41, true), (60, true), (11, false), (17, false), (91, false), (14, false)] else
  bif i == 886 then [(66, true), (11, false), (17, false), (91, false), (76, true)] else
  bif i == 887 then [(86, true), (17, false), (76, true)] else
  bif i == 888 then [(22, true), (127, true), (11, false), (17, false), (14, false)] else
  bif i == 889 then [(20, false), (127, true), (139, true), (11, false), (17, false), (76, true)] else
  bif i == 890 then [(11, false), (17, false), (91, false), (76, true)] else
  []

noncomputable def databaseLRLLRRRRR (i : Nat) : Clause :=
  bif i == 891 then [(66, false), (135, true), (22, false), (74, false), (95, false), (17, false)] else
  bif i == 892 then [(135, true), (21, false), (22, false), (11, true), (95, false), (17, false), (76, true)] else
  bif i == 893 then [(127, true), (20, true), (22, false), (11, true), (95, false), (17, false), (76, true)] else
  bif i == 894 then [(114, true), (22, false), (11, true), (95, false), (17, false), (76, true)] else
  bif i == 895 then [(44, true), (12, false), (60, true), (22, false), (17, false)] else
  bif i == 896 then [(7, true), (1, false), (60, true), (17, false), (13, false)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i.blt 891 then databaseLRLLRRRRL i else databaseLRLLRRRRR i

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  bif i.blt 885 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  bif i.blt 874 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  bif i.blt 852 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  bif i.blt 807 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLLL (i : Nat) : Clause :=
  bif i == 897 then [(27, true), (122, true), (20, false), (139, true), (22, false), (17, false), (14, false)] else
  bif i == 898 then [(7, false), (66, true), (22, false), (17, false), (91, false), (76, true)] else
  bif i == 899 then [(66, true), (22, false), (17, false), (91, false), (76, true)] else
  bif i == 900 then [(22, false), (17, false), (91, false), (76, true)] else
  bif i == 901 then [(145, true), (22, true), (17, false), (76, true)] else
  []

noncomputable def databaseLRLRLLLLR (i : Nat) : Clause :=
  bif i == 902 then [(17, false), (91, false), (76, true)] else
  bif i == 903 then [(7, true), (12, false), (10, false), (60, true), (14, false)] else
  bif i == 904 then [(52, true), (12, false), (10, false), (66, true), (76, true)] else
  bif i == 905 then [(95, false), (11, true), (66, true), (119, false), (102, true), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 906 then [(11, true), (66, true), (119, false), (102, true), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 907 then [(10, false), (0, false), (5, false), (11, false), (57, true), (45, true), (119, false), (96, true), (20, false), (22, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  bif i.blt 902 then databaseLRLRLLLLL i else databaseLRLRLLLLR i

noncomputable def databaseLRLRLLLRL (i : Nat) : Clause :=
  bif i == 908 then [(82, false), (11, false), (57, true), (119, false), (102, true), (22, true), (17, true), (91, false), (94, false), (18, true), (14, false)] else
  bif i == 909 then [(52, true), (82, true), (11, false), (57, true), (48, true), (119, false), (96, true), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 910 then [(66, true), (119, false), (102, true), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 911 then [(119, false), (145, false), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 912 then [(131, true), (53, true), (10, false), (11, false), (15, false), (16, false), (21, false), (20, false)] else
  []

noncomputable def databaseLRLRLLLRR (i : Nat) : Clause :=
  bif i == 913 then [(121, true), (136, true), (11, false), (19, false), (158, true), (15, false), (16, false), (20, false), (14, false)] else
  bif i == 914 then [(66, false), (145, false), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 915 then [(10, false), (15, false), (66, true), (20, false)] else
  bif i == 916 then [(40, false), (122, true), (19, false), (15, false), (11, false), (66, true), (14, false)] else
  bif i == 917 then [(56, true), (15, false), (11, false), (13, false)] else
  bif i == 918 then [(15, false), (11, false), (145, false), (20, false), (22, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i.blt 913 then databaseLRLRLLLRL i else databaseLRLRLLLRR i

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 908 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRLL (i : Nat) : Clause :=
  bif i == 919 then [(52, true), (16, false), (11, false), (48, true), (21, false)] else
  bif i == 920 then [(11, false), (145, false), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 921 then [(15, true), (11, true), (60, true), (102, true), (18, true), (76, true)] else
  bif i == 922 then [(145, false), (20, false), (22, true), (18, true), (76, true)] else
  bif i == 923 then [(7, true), (43, true), (19, false), (12, false), (60, true), (15, false), (24, false), (14, false)] else
  []

noncomputable def databaseLRLRLLRLR (i : Nat) : Clause :=
  bif i == 924 then [(75, false), (86, false), (60, true), (15, false), (24, false), (21, false), (139, true), (18, true), (76, true)] else
  bif i == 925 then [(86, false), (11, true), (60, true), (15, false), (23, false), (24, false), (21, false), (139, true), (20, false), (18, true), (76, true)] else
  bif i == 926 then [(10, false), (101, false), (60, true), (15, false), (23, false), (139, true), (20, false)] else
  bif i == 927 then [(135, true), (161, true), (16, false), (24, false), (20, false)] else
  bif i == 928 then [(11, true), (60, true), (15, false), (23, false), (24, false), (21, false), (139, true), (20, false), (18, true), (76, true)] else
  bif i == 929 then [(131, true), (5, false), (6, false), (78, false), (11, false), (57, true), (15, false), (23, false), (24, false), (21, false), (136, true), (20, false), (17, true), (18, true), (14, false)] else
  []

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i.blt 924 then databaseLRLRLLRLL i else databaseLRLRLLRLR i

noncomputable def databaseLRLRLLRRL (i : Nat) : Clause :=
  bif i == 930 then [(60, true), (15, false), (23, false), (24, false), (21, false), (139, true), (20, false), (18, true), (76, true)] else
  bif i == 931 then [(135, true), (180, true), (15, false), (23, false), (21, false), (132, true), (20, false)] else
  bif i == 932 then [(114, true), (29, false), (131, true), (66, false), (15, false), (24, false), (21, false), (20, false), (18, true), (76, true)] else
  bif i == 933 then [(15, false), (23, false), (24, false), (21, false), (139, true), (20, false), (18, true), (76, true)] else
  bif i == 934 then [(66, false), (32, true), (29, false), (101, false), (86, false), (24, false), (17, true), (18, true), (14, false)] else
  bif i == 935 then [(179, true), (32, true), (28, false), (29, false), (25, false), (26, false), (15, true), (24, false), (21, false), (17, true), (18, true), (14, false)] else
  []

noncomputable def databaseLRLRLLRRR (i : Nat) : Clause :=
  bif i == 936 then [(131, true), (15, true), (23, false), (24, false), (21, false), (136, true), (20, false), (18, true), (76, true)] else
  bif i == 937 then [(20, false), (22, true), (18, true), (76, true)] else
  bif i == 938 then [(15, true), (133, true), (24, false), (22, true), (18, true), (76, true)] else
  bif i == 939 then [(101, false), (54, false), (19, false), (28, false), (24, false), (20, true), (123, false), (14, false)] else
  bif i == 940 then [(19, false), (133, true), (121, true), (22, true), (18, true), (76, true)] else
  bif i == 941 then [(133, true), (121, true), (22, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRLRLLRRL i else databaseLRLRLLRRR i

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 930 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 919 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLLL (i : Nat) : Clause :=
  bif i == 942 then [(92, false), (135, false), (121, true), (114, true), (20, true), (76, true)] else
  bif i == 943 then [(146, true), (19, false), (133, false), (121, true), (127, false), (20, true)] else
  bif i == 944 then [(121, true), (22, true), (18, true), (76, true)] else
  bif i == 945 then [(22, true), (18, true), (76, true)] else
  bif i == 946 then [(101, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRLLR (i : Nat) : Clause :=
  bif i == 947 then [(95, true), (21, false), (60, true), (48, true), (83, true), (18, true), (76, true)] else
  bif i == 948 then [(16, false), (15, false), (82, true), (21, false), (60, true), (48, true), (76, true)] else
  bif i == 949 then [(133, true), (40, true), (15, false), (21, false), (57, true), (22, false), (14, false)] else
  bif i == 950 then [(11, false), (19, false), (15, false), (122, true), (21, false), (139, true), (66, true), (22, false), (76, true)] else
  bif i == 951 then [(133, false), (9, false), (19, false), (15, false), (122, true), (21, false), (43, true), (139, true), (14, false)] else
  bif i == 952 then [(15, false), (82, true), (122, true), (21, false), (139, true), (66, true), (96, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i.blt 947 then databaseLRLRLRLLL i else databaseLRLRLRLLR i

noncomputable def databaseLRLRLRLRL (i : Nat) : Clause :=
  bif i == 953 then [(20, true), (123, false), (18, true), (76, true)] else
  bif i == 954 then [(139, true), (29, true), (24, false), (20, false), (22, false)] else
  bif i == 955 then [(24, false), (54, true), (19, false), (21, false), (15, true), (20, false), (18, true), (76, true)] else
  bif i == 956 then [(54, true), (19, false), (21, false), (15, true), (20, false), (18, true), (76, true)] else
  bif i == 957 then [(114, true), (56, false), (21, false), (15, true), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRLRR (i : Nat) : Clause :=
  bif i == 958 then [(19, false), (21, false), (15, true), (20, false), (18, true), (76, true)] else
  bif i == 959 then [(52, true), (66, true), (82, true), (16, false), (21, false), (76, true)] else
  bif i == 960 then [(11, true), (8, false), (82, true), (16, false), (14, false)] else
  bif i == 961 then [(21, false), (15, true), (20, false), (18, true), (76, true)] else
  bif i == 962 then [(15, true), (123, false), (18, true), (76, true)] else
  bif i == 963 then [(119, false), (78, false), (16, false), (15, false), (20, false), (123, false), (101, false), (22, false), (17, true), (94, false), (18, true), (13, false)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i.blt 958 then databaseLRLRLRLRL i else databaseLRLRLRLRR i

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 953 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRLL (i : Nat) : Clause :=
  bif i == 964 then [(66, true), (95, true), (83, true), (21, false), (18, true), (76, true)] else
  bif i == 965 then [(19, false), (102, true), (21, false), (78, false), (16, false), (20, false), (18, true), (76, true)] else
  bif i == 966 then [(74, true), (21, false), (16, false), (15, false), (20, false), (101, false), (13, false)] else
  bif i == 967 then [(102, true), (82, false), (21, false), (78, false), (16, false), (20, false), (18, true), (76, true)] else
  bif i == 968 then [(19, false), (122, true), (139, true), (161, true), (21, false), (16, false), (20, false), (22, false), (13, false)] else
  []

noncomputable def databaseLRLRLRRLR (i : Nat) : Clause :=
  bif i == 969 then [(16, false), (123, false), (18, true), (76, true)] else
  bif i == 970 then [(96, false), (15, false), (20, false), (76, true)] else
  bif i == 971 then [(10, true), (82, true), (15, false), (76, true)] else
  bif i == 972 then [(66, false), (23, true), (19, false), (86, false), (20, false), (101, false), (22, false), (17, true), (18, true), (14, false)] else
  bif i == 973 then [(21, false), (123, false), (18, true), (76, true)] else
  bif i == 974 then [(123, false), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i.blt 969 then databaseLRLRLRRLL i else databaseLRLRLRRLR i

noncomputable def databaseLRLRLRRRL (i : Nat) : Clause :=
  bif i == 975 then [(86, false), (82, false), (96, true), (15, false), (66, true), (20, false), (24, false), (22, false), (17, true), (91, false), (18, true), (14, false)] else
  bif i == 976 then [(131, true), (23, false), (24, false), (22, false)] else
  bif i == 977 then [(139, true), (16, false), (82, false), (20, false), (131, false), (24, false), (22, false), (17, true), (18, true), (13, false)] else
  bif i == 978 then [(15, false), (10, true), (66, true), (20, false), (18, true), (76, true)] else
  bif i == 979 then [(102, true), (15, true), (74, false), (55, true), (20, false), (134, true), (24, false), (17, true), (91, false), (18, true), (14, false)] else
  bif i == 980 then [(10, true), (66, true), (20, false), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRRRR (i : Nat) : Clause :=
  bif i == 981 then [(191, true), (15, true), (20, false), (131, false), (24, false), (22, false), (17, true), (18, true), (14, false)] else
  bif i == 982 then [(66, true), (20, false), (18, true), (76, true)] else
  bif i == 983 then [(20, false), (18, true), (76, true)] else
  bif i == 984 then [(191, true), (20, true), (123, true), (22, false)] else
  bif i == 985 then [(21, false), (139, true), (18, true), (76, true)] else
  bif i == 986 then [(139, true), (29, false), (18, true), (76, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i.blt 981 then databaseLRLRLRRRL i else databaseLRLRLRRRR i

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 975 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 964 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 942 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLLL (i : Nat) : Clause :=
  bif i == 987 then [(16, false), (29, false), (18, true), (76, true)] else
  bif i == 988 then [(29, false), (18, true), (76, true)] else
  bif i == 989 then [(18, true), (76, true)] else
  bif i == 990 then [(148, false)] else
  bif i == 991 then [(85, false)] else
  []

noncomputable def databaseLRLRRLLLR (i : Nat) : Clause :=
  bif i == 992 then [(130, false)] else
  bif i == 993 then [(139, true), (29, true), (24, false)] else
  bif i == 994 then [(25, false), (119, false), (21, false), (22, false), (90, false), (19, false), (139, false), (15, true), (24, false), (13, false)] else
  bif i == 995 then [(127, false), (25, true), (21, false), (22, false), (0, false), (57, true), (90, false), (29, true), (15, true), (24, false), (76, true)] else
  bif i == 996 then [(101, true), (21, false), (22, false), (1, false), (66, true), (90, false), (19, false), (15, true), (76, true)] else
  bif i == 997 then [(21, false), (22, false), (66, true), (90, false), (19, false), (29, true), (15, true), (24, false), (76, true)] else
  []

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i.blt 992 then databaseLRLRRLLLL i else databaseLRLRRLLLR i

noncomputable def databaseLRLRRLLRL (i : Nat) : Clause :=
  bif i == 998 then [(146, true), (21, true), (22, false), (66, true), (19, false), (29, true), (24, false), (76, true)] else
  bif i == 999 then [(22, false), (66, true), (90, false), (19, false), (29, true), (15, true), (24, false), (76, true)] else
  bif i == 1000 then [(21, true), (22, true), (43, true), (57, true), (90, false), (19, false), (139, false), (15, true), (24, false), (76, true)] else
  bif i == 1001 then [(54, true), (66, true), (90, false), (19, false), (29, true), (15, true), (24, false), (76, true)] else
  bif i == 1002 then [(66, true), (90, false), (19, false), (29, true), (15, true), (24, false), (76, true)] else
  []

noncomputable def databaseLRLRRLLRR (i : Nat) : Clause :=
  bif i == 1003 then [(57, false), (11, false), (21, false), (16, false), (67, true)] else
  bif i == 1004 then [(22, true), (16, false), (127, true), (82, true), (67, true), (19, false), (24, false), (76, true)] else
  bif i == 1005 then [(90, false), (19, false), (29, true), (15, true), (24, false), (76, true)] else
  bif i == 1006 then [(146, true), (25, true), (22, false), (131, false), (162, true), (11, false), (16, false), (119, false), (21, false), (139, false), (29, true), (76, true)] else
  bif i == 1007 then [(66, true), (11, false), (16, false), (21, false), (17, false), (19, false), (24, false), (76, true)] else
  bif i == 1008 then [(100, false), (66, false), (11, false), (16, false), (21, false), (17, false), (19, false), (139, false), (29, true), (76, true)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1003 then databaseLRLRRLLRL i else databaseLRLRRLLRR i

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 998 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRLL (i : Nat) : Clause :=
  bif i == 1009 then [(146, true), (131, false), (162, true), (11, false), (16, false), (21, false), (17, false), (19, false), (139, false), (29, true), (76, true)] else
  bif i == 1010 then [(41, false), (12, false), (22, false), (67, true), (17, false)] else
  bif i == 1011 then [(26, false), (22, false), (154, true), (11, false), (16, false), (21, false), (76, true)] else
  bif i == 1012 then [(22, false), (161, true), (82, true), (11, false), (16, false), (21, false), (17, false), (19, false), (133, false), (24, false), (76, true)] else
  bif i == 1013 then [(11, false), (16, false), (21, false), (17, false), (19, false), (29, true), (24, false), (76, true)] else
  []

noncomputable def databaseLRLRRLRLR (i : Nat) : Clause :=
  bif i == 1014 then [(82, true), (61, true), (11, true), (16, false), (21, false), (17, false), (19, false), (76, true)] else
  bif i == 1015 then [(113, true), (11, true), (16, false), (21, false), (17, false), (19, false), (24, false), (76, true)] else
  bif i == 1016 then [(16, false), (21, false), (17, false), (19, false), (29, true), (24, false), (76, true)] else
  bif i == 1017 then [(192, true), (139, false), (29, true), (19, false), (17, false), (76, true), (21, false)] else
  bif i == 1018 then [(29, true), (24, false), (192, true), (19, false), (17, false), (76, true), (21, false)] else
  bif i == 1019 then [(127, false), (157, false), (131, false), (192, true)] else
  []

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1014 then databaseLRLRRLRLL i else databaseLRLRRLRLR i

noncomputable def databaseLRLRRLRRL (i : Nat) : Clause :=
  bif i == 1020 then [(135, true), (23, false), (34, true), (162, true), (76, true)] else
  bif i == 1021 then [(24, false), (19, false), (192, true), (17, false), (76, true), (21, false)] else
  bif i == 1022 then [(19, false), (192, true), (17, false), (76, true), (21, false)] else
  bif i == 1023 then [(192, true), (155, false), (23, false), (123, false), (131, false), (135, true)] else
  bif i == 1024 then [(23, false), (123, false), (94, false), (76, true), (131, false), (135, true)] else
  bif i == 1025 then [(128, true), (87, true), (82, true), (66, true), (122, false), (76, true)] else
  []

noncomputable def databaseLRLRRLRRR (i : Nat) : Clause :=
  bif i == 1026 then [(10, true), (113, true), (122, false), (88, false), (76, true), (135, true)] else
  bif i == 1027 then [(113, true), (122, false), (88, false), (76, true), (135, true)] else
  bif i == 1028 then [(122, false), (88, false), (76, true), (131, false), (135, true)] else
  bif i == 1029 then [(179, true), (155, true), (36, true), (32, false), (30, true), (160, false)] else
  bif i == 1030 then [(179, false), (87, false), (26, true), (21, false), (192, true), (88, false), (13, false), (29, false)] else
  bif i == 1031 then [(179, true), (30, true), (20, false), (24, false), (135, true)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1026 then databaseLRLRRLRRL i else databaseLRLRRLRRR i

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 1020 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 1009 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLLL (i : Nat) : Clause :=
  bif i == 1032 then [(119, true), (192, true), (24, false), (121, false), (88, false), (76, true), (135, true)] else
  bif i == 1033 then [(20, false), (87, true), (132, true), (32, false), (179, true), (22, false), (24, false), (76, true), (135, true)] else
  bif i == 1034 then [(192, true), (23, true), (88, false), (76, true), (131, false), (135, true)] else
  bif i == 1035 then [(60, false), (66, true)] else
  bif i == 1036 then [(61, false), (67, true)] else
  []

noncomputable def databaseLRLRRRLLR (i : Nat) : Clause :=
  bif i == 1037 then [(62, false), (68, true)] else
  bif i == 1038 then [(48, false), (66, true)] else
  bif i == 1039 then [(49, false), (67, true)] else
  bif i == 1040 then [(80, false), (75, false)] else
  bif i == 1041 then [(87, false), (92, false)] else
  bif i == 1042 then [(94, false), (100, true)] else
  []

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1037 then databaseLRLRRRLLL i else databaseLRLRRRLLR i

noncomputable def databaseLRLRRRLRL (i : Nat) : Clause :=
  bif i == 1043 then [(95, false), (101, true)] else
  bif i == 1044 then [(96, false), (102, true)] else
  bif i == 1045 then [(100, true), (82, false)] else
  bif i == 1046 then [(96, false), (82, false)] else
  bif i == 1047 then [(101, true), (83, false)] else
  []

noncomputable def databaseLRLRRRLRR (i : Nat) : Clause :=
  bif i == 1048 then [(95, false), (83, false)] else
  bif i == 1049 then [(84, false), (102, true)] else
  bif i == 1050 then [(84, false), (94, false)] else
  bif i == 1051 then [(102, false), (113, true)] else
  bif i == 1052 then [(100, false), (112, true)] else
  bif i == 1053 then [(101, false), (113, true)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseLRLRRRLRL i else databaseLRLRRRLRR i

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 1043 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRLL (i : Nat) : Clause :=
  bif i == 1054 then [(102, false), (114, true)] else
  bif i == 1055 then [(112, true), (66, false)] else
  bif i == 1056 then [(102, false), (66, false)] else
  bif i == 1057 then [(113, true), (67, false)] else
  bif i == 1058 then [(67, false), (101, false)] else
  []

noncomputable def databaseLRLRRRRLR (i : Nat) : Clause :=
  bif i == 1059 then [(114, true), (68, false)] else
  bif i == 1060 then [(68, false), (100, false)] else
  bif i == 1061 then [(125, false), (120, false)] else
  bif i == 1062 then [(139, false), (145, true)] else
  bif i == 1063 then [(140, false), (146, true)] else
  bif i == 1064 then [(141, false), (147, true)] else
  []

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1059 then databaseLRLRRRRLL i else databaseLRLRRRRLR i

noncomputable def databaseLRLRRRRRL (i : Nat) : Clause :=
  bif i == 1065 then [(145, true), (127, false)] else
  bif i == 1066 then [(128, false), (146, true)] else
  bif i == 1067 then [(140, false), (128, false)] else
  bif i == 1068 then [(129, false), (147, true)] else
  bif i == 1069 then [(139, false), (129, false)] else
  bif i == 1070 then [(161, false), (179, true)] else
  []

noncomputable def databaseLRLRRRRRR (i : Nat) : Clause :=
  bif i == 1071 then [(162, false), (180, true)] else
  bif i == 1072 then [(163, false), (181, true)] else
  bif i == 1073 then [(163, false), (173, false)] else
  bif i == 1074 then [(180, false), (191, true)] else
  bif i == 1075 then [(179, false), (191, true)] else
  bif i == 1076 then [(180, false), (192, true)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i.blt 1071 then databaseLRLRRRRRL i else databaseLRLRRRRRR i

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  bif i.blt 1065 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  bif i.blt 1054 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  bif i.blt 1032 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  bif i.blt 987 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i.blt 897 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLLL (i : Nat) : Clause :=
  bif i == 1077 then [(181, false), (193, true)] else
  bif i == 1078 then [(191, true), (145, false)] else
  bif i == 1079 then [(146, false), (192, true)] else
  bif i == 1080 then [(146, false), (180, false)] else
  bif i == 1081 then [(147, false), (192, true)] else
  []

noncomputable def databaseLRRLLLLLR (i : Nat) : Clause :=
  bif i == 1082 then [(147, false), (193, true)] else
  bif i == 1083 then [(147, false), (179, false)] else
  bif i == 1084 then [(131, true), (135, true)] else
  bif i == 1085 then [(15, false), (23, true), (88, false), (76, true), (18, false), (135, true)] else
  bif i == 1086 then [(23, true), (88, false), (76, true), (18, false), (135, true)] else
  bif i == 1087 then [(95, true), (12, false), (11, false), (21, false), (15, true), (67, true), (22, false), (54, false), (88, false), (27, false)] else
  []

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1082 then databaseLRRLLLLLL i else databaseLRRLLLLLR i

noncomputable def databaseLRRLLLLRL (i : Nat) : Clause :=
  bif i == 1088 then [(82, true), (10, true), (21, false), (15, true), (67, true), (114, true), (22, false), (8, true), (88, false), (13, false), (27, false)] else
  bif i == 1089 then [(82, false), (21, false), (86, false), (114, true), (8, true), (94, false), (88, false), (13, false)] else
  bif i == 1090 then [(21, false), (15, true), (88, false), (76, true), (18, false), (135, true)] else
  bif i == 1091 then [(127, false), (15, true), (155, false), (23, false), (88, false), (76, true), (135, true)] else
  bif i == 1092 then [(15, true), (88, false), (76, true), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLLLRR (i : Nat) : Clause :=
  bif i == 1093 then [(95, false), (20, false), (15, false), (114, true), (76, true)] else
  bif i == 1094 then [(101, false), (20, false), (114, true), (56, false), (23, false), (76, true), (135, true)] else
  bif i == 1095 then [(20, false), (88, false), (76, true), (18, false), (135, true)] else
  bif i == 1096 then [(88, false), (76, true), (18, false), (135, true)] else
  bif i == 1097 then [(22, true), (124, true), (23, false), (120, false), (19, false), (76, true), (135, true)] else
  bif i == 1098 then [(112, true), (10, true), (5, false), (8, true), (13, false)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1093 then databaseLRRLLLLRL i else databaseLRRLLLLRR i

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 1088 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRLL (i : Nat) : Clause :=
  bif i == 1099 then [(193, true), (179, false), (23, false), (120, false), (19, false), (76, true), (135, true)] else
  bif i == 1100 then [(23, false), (120, false), (76, true), (18, false), (135, true)] else
  bif i == 1101 then [(124, true), (112, true), (158, true), (23, true), (19, false), (14, false), (29, false)] else
  bif i == 1102 then [(112, true), (23, true), (120, false), (19, false), (76, true), (135, true)] else
  bif i == 1103 then [(120, false), (76, true), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLLRLR (i : Nat) : Clause :=
  bif i == 1104 then [(15, false), (24, false), (22, false), (193, true), (123, false), (76, true), (18, false), (135, true)] else
  bif i == 1105 then [(21, true), (113, true), (15, true), (146, true), (54, false), (24, false), (22, false), (123, false), (120, true), (19, false), (76, true), (18, false), (28, false)] else
  bif i == 1106 then [(113, true), (154, true), (173, true), (33, false), (32, false), (15, true), (146, true), (24, false), (22, false), (123, false), (76, true), (18, false), (135, true)] else
  bif i == 1107 then [(119, true), (22, false), (19, false), (18, false)] else
  bif i == 1108 then [(124, true), (193, true), (23, true), (76, true), (18, false), (135, true)] else
  bif i == 1109 then [(15, true), (90, false), (34, false), (154, true), (101, true), (132, true), (22, false), (120, true), (19, false), (76, true), (18, false), (28, false)] else
  []

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseLRRLLLRLL i else databaseLRRLLLRLR i

noncomputable def databaseLRRLLLRRL (i : Nat) : Clause :=
  bif i == 1110 then [(22, false), (124, false), (193, true), (76, true), (18, false), (135, true)] else
  bif i == 1111 then [(125, false), (15, false), (193, true), (135, true)] else
  bif i == 1112 then [(15, false), (193, true), (23, true), (76, true), (18, false), (135, true)] else
  bif i == 1113 then [(155, false), (193, true), (23, true), (76, true), (18, false), (135, true)] else
  bif i == 1114 then [(193, true), (23, true), (76, true), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLLRRR (i : Nat) : Clause :=
  bif i == 1115 then [(86, true), (21, false), (112, true), (76, true)] else
  bif i == 1116 then [(21, false), (125, false), (112, true), (19, false), (76, true), (18, false), (29, false)] else
  bif i == 1117 then [(34, false), (22, true), (23, true), (76, true), (18, false), (135, true)] else
  bif i == 1118 then [(21, true), (155, false), (22, true), (66, true), (23, true), (120, true), (19, false), (13, false), (14, false), (135, true)] else
  bif i == 1119 then [(22, true), (23, true), (76, true), (18, false), (135, true)] else
  bif i == 1120 then [(21, false), (22, false), (112, true), (76, true), (27, false)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1115 then databaseLRRLLLRRL i else databaseLRRLLLRRR i

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 1110 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 1099 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLLL (i : Nat) : Clause :=
  bif i == 1121 then [(23, true), (76, true), (18, false), (135, true)] else
  bif i == 1122 then [(112, true), (20, false), (8, true), (19, false), (13, false)] else
  bif i == 1123 then [(60, true), (20, false), (119, false), (8, true), (23, false), (19, false), (76, true), (135, true)] else
  bif i == 1124 then [(57, true), (94, true), (21, true), (76, true), (18, false), (135, true)] else
  bif i == 1125 then [(121, false), (94, true), (21, true), (76, true), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRLLR (i : Nat) : Clause :=
  bif i == 1126 then [(94, true), (21, true), (76, true), (18, false), (135, true)] else
  bif i == 1127 then [(21, true), (76, true), (18, false), (135, true)] else
  bif i == 1128 then [(20, false), (66, false), (76, true), (18, false), (135, true)] else
  bif i == 1129 then [(127, false), (87, true), (193, true), (21, false), (155, false), (23, false), (19, false), (135, true)] else
  bif i == 1130 then [(94, true), (66, false), (76, true), (18, false), (135, true)] else
  bif i == 1131 then [(66, false), (76, true), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1126 then databaseLRRLLRLLL i else databaseLRRLLRLLR i

noncomputable def databaseLRRLLRLRL (i : Nat) : Clause :=
  bif i == 1132 then [(76, true), (18, false), (135, true)] else
  bif i == 1133 then [(54, false), (21, false), (14, false), (66, true), (28, false)] else
  bif i == 1134 then [(192, true), (180, true), (123, false), (36, true), (25, true), (23, false), (18, false), (135, true)] else
  bif i == 1135 then [(82, true), (54, true), (76, false)] else
  bif i == 1136 then [(94, false), (36, true), (0, false), (6, false), (82, false), (21, false), (14, false), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRLRR (i : Nat) : Clause :=
  bif i == 1137 then [(123, true), (94, true), (1, false), (54, true), (14, false), (29, false)] else
  bif i == 1138 then [(83, true), (74, false), (87, true), (7, true), (52, true), (9, false), (21, false), (14, false), (66, true), (76, false), (18, false)] else
  bif i == 1139 then [(192, true), (123, false), (36, true), (25, true), (23, false), (18, false), (135, true)] else
  bif i == 1140 then [(52, true), (21, false), (14, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1141 then [(94, true), (6, false), (10, true), (15, true), (165, false), (1, false), (54, true), (21, false), (14, false), (23, false), (18, false), (135, true)] else
  bif i == 1142 then [(123, false), (192, true), (165, false), (25, true), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1137 then databaseLRRLLRLRL i else databaseLRRLLRLRR i

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 1132 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRLL (i : Nat) : Clause :=
  bif i == 1143 then [(21, false), (14, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1144 then [(127, false), (192, true), (23, false), (18, false), (135, true)] else
  bif i == 1145 then [(155, true), (165, false), (20, false), (192, true), (123, true), (14, false), (23, false), (18, false), (135, true)] else
  bif i == 1146 then [(165, false), (20, false), (192, true), (123, true), (14, false), (23, false), (18, false), (135, true)] else
  bif i == 1147 then [(192, true), (123, true), (21, true), (14, false), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRRLR (i : Nat) : Clause :=
  bif i == 1148 then [(82, true), (22, false), (14, false), (60, true), (76, false), (18, false)] else
  bif i == 1149 then [(20, false), (94, true), (75, true), (22, false), (14, false), (66, true), (23, false), (18, false)] else
  bif i == 1150 then [(16, true), (11, false), (94, true), (23, false), (27, false)] else
  bif i == 1151 then [(15, false), (16, false), (11, false), (91, true), (14, false), (23, false), (18, false), (27, false)] else
  bif i == 1152 then [(10, true), (162, true), (94, true), (83, true), (24, false), (22, false), (14, false), (23, false), (18, false), (135, true)] else
  bif i == 1153 then [(123, true), (14, false), (66, true), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1148 then databaseLRRLLRRLL i else databaseLRRLLRRLR i

noncomputable def databaseLRRLLRRRL (i : Nat) : Clause :=
  bif i == 1154 then [(74, false), (94, true), (10, false), (83, true), (21, true), (14, false), (66, true), (18, false), (135, true)] else
  bif i == 1155 then [(94, true), (10, false), (14, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1156 then [(10, false), (14, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1157 then [(14, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1158 then [(20, true), (127, true), (192, true), (6, false), (17, false), (16, false), (11, false), (23, false), (135, true)] else
  bif i == 1159 then [(17, false), (11, false), (94, true), (74, false), (66, true), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRRRR (i : Nat) : Clause :=
  bif i == 1160 then [(11, false), (94, true), (74, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1161 then [(5, true), (15, false), (80, true), (14, true), (60, true), (23, false), (18, false), (28, false)] else
  bif i == 1162 then [(54, true), (12, true), (6, false), (5, false), (15, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1163 then [(123, false), (192, true), (165, false), (23, false), (18, false), (135, true)] else
  bif i == 1164 then [(192, true), (165, false), (16, false), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1165 then [(9, false), (0, false), (7, false), (12, true), (16, false), (15, false), (14, true), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i.blt 1160 then databaseLRRLLRRRL i else databaseLRRLLRRRR i

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 1154 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 1143 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 1121 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLLL (i : Nat) : Clause :=
  bif i == 1166 then [(12, true), (6, false), (5, false), (16, false), (15, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1167 then [(6, false), (5, false), (16, false), (15, false), (66, true), (23, false), (18, false), (135, true)] else
  bif i == 1168 then [(66, true), (16, false), (15, false), (83, true), (23, false), (18, false), (135, true)] else
  bif i == 1169 then [(16, false), (15, false), (113, true), (23, false), (18, false), (135, true)] else
  bif i == 1170 then [(100, true), (16, true), (23, false), (78, false), (27, false)] else
  []

noncomputable def databaseLRRLRLLLR (i : Nat) : Clause :=
  bif i == 1171 then [(79, true), (14, true), (60, true), (15, false), (23, false), (76, false), (18, false), (28, false)] else
  bif i == 1172 then [(13, false), (192, true), (60, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1173 then [(6, false), (56, true), (66, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1174 then [(80, false), (74, false), (66, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1175 then [(74, false), (56, true), (66, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1176 then [(56, true), (66, true), (15, false), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1171 then databaseLRRLRLLLL i else databaseLRRLRLLLR i

noncomputable def databaseLRRLRLLRL (i : Nat) : Clause :=
  bif i == 1177 then [(74, true), (66, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1178 then [(66, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1179 then [(22, true), (127, true), (15, false), (18, false), (27, false)] else
  bif i == 1180 then [(191, true), (26, true), (20, false), (24, false), (15, false), (135, true)] else
  bif i == 1181 then [(74, false), (101, true), (86, false), (14, true), (158, true), (22, false), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLRLLRR (i : Nat) : Clause :=
  bif i == 1182 then [(24, false), (192, true), (127, true), (22, false), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1183 then [(192, true), (127, true), (22, false), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1184 then [(113, true), (15, false), (23, false), (18, false), (135, true)] else
  bif i == 1185 then [(15, false), (23, false), (18, false), (135, true)] else
  bif i == 1186 then [(22, true), (192, true), (23, false), (18, false), (135, true)] else
  bif i == 1187 then [(123, false), (25, true), (192, true), (23, false), (18, false), (135, true)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1182 then databaseLRRLRLLRL i else databaseLRRLRLLRR i

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 1177 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRLL (i : Nat) : Clause :=
  bif i == 1188 then [(154, false), (169, false), (155, true), (180, true)] else
  bif i == 1189 then [(155, true), (21, false), (192, true), (23, false), (18, false), (135, true)] else
  bif i == 1190 then [(21, false), (192, true), (23, false), (18, false), (135, true)] else
  bif i == 1191 then [(123, true), (131, true), (23, false)] else
  bif i == 1192 then [(29, false), (37, false), (22, false), (20, false), (25, false), (26, false), (136, true), (21, false), (23, false), (31, false), (153, false)] else
  []

noncomputable def databaseLRRLRLRLR (i : Nat) : Clause :=
  bif i == 1193 then [(163, false), (35, true), (27, false), (22, false), (26, false), (21, false), (23, false), (31, false)] else
  bif i == 1194 then [(156, false), (159, true), (27, false), (38, false), (39, false), (37, false), (19, true), (22, false), (20, false), (25, false), (26, false), (153, false)] else
  bif i == 1195 then [(169, true), (22, false), (20, false), (25, false), (26, false), (136, true), (21, false), (23, false), (31, false), (153, false)] else
  bif i == 1196 then [(91, false), (113, true), (20, false), (78, false)] else
  bif i == 1197 then [(76, true), (22, false), (16, false), (20, false)] else
  bif i == 1198 then [(139, true), (17, false), (27, true), (21, false), (13, false)] else
  []

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1193 then databaseLRRLRLRLL i else databaseLRRLRLRLR i

noncomputable def databaseLRRLRLRRL (i : Nat) : Clause :=
  bif i == 1199 then [(131, true), (56, false), (21, false), (100, false), (15, false), (74, true), (16, false), (20, false)] else
  bif i == 1200 then [(131, false), (139, true), (21, false), (192, true), (15, false), (10, false), (16, false), (12, false), (22, false), (20, false)] else
  bif i == 1201 then [(56, true), (74, true)] else
  bif i == 1202 then [(135, true), (22, false), (9, false), (21, false), (162, true), (15, false), (10, false), (16, false)] else
  bif i == 1203 then [(133, true), (161, true), (22, false), (10, false), (16, false)] else
  bif i == 1204 then [(22, false), (9, false), (131, false), (21, false), (192, true), (15, false), (74, true), (16, false), (20, false)] else
  []

noncomputable def databaseLRRLRLRRR (i : Nat) : Clause :=
  bif i == 1205 then [(66, true), (21, false), (74, true), (16, false)] else
  bif i == 1206 then [(13, false), (19, false), (25, false), (31, false), (66, true), (17, false)] else
  bif i == 1207 then [(82, true), (31, false), (76, false), (66, true), (17, false), (121, true), (20, false)] else
  bif i == 1208 then [(146, true), (158, true), (29, true), (25, true), (30, false), (24, false), (20, false)] else
  bif i == 1209 then [(157, true), (30, false), (31, false)] else
  bif i == 1210 then [(155, true), (32, false), (30, false), (31, false)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1205 then databaseLRRLRLRRL i else databaseLRRLRLRRR i

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 1199 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 1188 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLLL (i : Nat) : Clause :=
  bif i == 1211 then [(173, true), (36, true), (27, false), (23, false), (31, false)] else
  bif i == 1212 then [(18, true), (21, false), (25, false), (91, true), (23, false)] else
  bif i == 1213 then [(90, true), (21, false), (25, false), (23, false)] else
  bif i == 1214 then [(74, true), (100, false), (20, false), (15, false), (16, false), (21, false), (131, true)] else
  bif i == 1215 then [(173, true), (36, true), (33, false), (31, false)] else
  []

noncomputable def databaseLRRLRRLLR (i : Nat) : Clause :=
  bif i == 1216 then [(123, true), (131, true)] else
  bif i == 1217 then [(32, true), (179, true), (26, false), (16, false), (21, false)] else
  bif i == 1218 then [(32, false), (20, false), (122, true), (26, false), (28, false), (29, false), (16, false)] else
  bif i == 1219 then [(24, true), (92, true), (79, true), (20, false), (124, true), (26, false), (28, false), (29, false), (60, true), (15, false), (16, false), (21, false)] else
  bif i == 1220 then [(127, true), (123, false), (26, false), (28, false), (29, false), (66, true), (74, false), (82, false), (15, false), (16, false), (94, false), (21, false)] else
  bif i == 1221 then [(27, true), (139, true), (66, true), (74, false), (82, false), (192, true), (15, false), (16, false), (94, false), (21, false)] else
  []

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1216 then databaseLRRLRRLLL i else databaseLRRLRRLLR i

noncomputable def databaseLRRLRRLRL (i : Nat) : Clause :=
  bif i == 1222 then [(179, true), (133, true), (29, false), (131, true), (16, false), (21, false)] else
  bif i == 1223 then [(82, true), (66, true), (74, false), (15, false), (16, false), (21, false)] else
  bif i == 1224 then [(112, true), (74, false), (15, false), (16, false), (21, false)] else
  bif i == 1225 then [(165, true), (20, false), (154, true), (131, true), (15, false), (16, false), (21, false)] else
  bif i == 1226 then [(169, true), (34, false), (20, false), (124, true), (91, true), (28, false), (154, true), (29, false), (131, true)] else
  []

noncomputable def databaseLRRLRRLRR (i : Nat) : Clause :=
  bif i == 1227 then [(90, true), (21, false), (20, false)] else
  bif i == 1228 then [(86, true), (21, false), (20, false), (154, true), (165, true), (131, true)] else
  bif i == 1229 then [(16, false), (94, false), (21, false), (20, false), (158, false), (36, false), (26, false)] else
  bif i == 1230 then [(113, true), (16, true), (94, false), (90, false), (20, false)] else
  bif i == 1231 then [(78, true), (30, false), (124, true), (18, false), (36, false), (26, false)] else
  bif i == 1232 then [(76, true), (74, true), (45, true), (60, true), (91, true), (15, true), (30, false), (124, true), (18, false), (90, false), (26, false)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1227 then databaseLRRLRRLRL i else databaseLRRLRRLRR i

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 1222 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRLL (i : Nat) : Clause :=
  bif i == 1233 then [(158, false), (18, false), (192, true), (16, true), (165, true), (21, false), (20, false), (131, true)] else
  bif i == 1234 then [(66, true), (23, false), (13, false), (18, false), (12, false), (74, true)] else
  bif i == 1235 then [(24, true), (87, false), (20, false), (21, false), (124, true), (13, false), (30, false), (18, false), (26, false), (12, false), (74, true)] else
  bif i == 1236 then [(119, true), (124, true), (13, false), (153, true), (18, false), (131, true), (54, false), (12, false), (74, true)] else
  bif i == 1237 then [(21, false), (15, true), (20, false), (95, true), (31, false), (26, false), (11, false)] else
  []

noncomputable def databaseLRRLRRRLR (i : Nat) : Clause :=
  bif i == 1238 then [(90, true), (170, true), (31, false), (25, false), (13, false), (24, false), (10, false)] else
  bif i == 1239 then [(20, true), (146, true), (17, false), (13, false), (24, false), (131, true)] else
  bif i == 1240 then [(145, true), (24, false), (17, false), (13, false), (131, true)] else
  bif i == 1241 then [(94, true), (78, false), (16, true), (20, false), (113, true), (13, false)] else
  bif i == 1242 then [(76, false), (16, true), (20, false), (113, true), (13, false), (25, false)] else
  bif i == 1243 then [(40, false), (23, true), (125, true), (66, true), (14, false), (19, false), (12, false), (17, false)] else
  []

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1238 then databaseLRRLRRRLL i else databaseLRRLRRRLR i

noncomputable def databaseLRRLRRRRL (i : Nat) : Clause :=
  bif i == 1244 then [(131, true), (125, true), (66, true), (14, false), (19, false), (12, false), (17, false), (20, false), (13, false)] else
  bif i == 1245 then [(40, true), (124, true), (45, true), (60, true), (18, false), (12, false), (17, false), (15, false), (13, false)] else
  bif i == 1246 then [(66, true), (119, false), (18, false), (19, false), (12, false), (76, true), (17, false), (15, false), (20, false), (13, false)] else
  bif i == 1247 then [(44, true), (24, true), (125, true), (78, true), (60, true), (90, true)] else
  bif i == 1248 then [(22, true), (24, true), (119, false), (76, true), (147, true), (90, true)] else
  bif i == 1249 then [(124, false), (23, false), (119, false), (76, true), (147, true), (90, true)] else
  []

noncomputable def databaseLRRLRRRRR (i : Nat) : Clause :=
  bif i == 1250 then [(24, false), (66, true), (78, true), (90, true)] else
  bif i == 1251 then [(131, false), (128, false), (124, true), (23, false), (125, true), (78, true), (90, true)] else
  bif i == 1252 then [(112, true), (124, true), (78, true), (90, true)] else
  bif i == 1253 then [(40, true), (60, true), (121, false), (124, true), (23, false), (78, true), (90, true)] else
  bif i == 1254 then [(1, false), (87, true), (82, true), (60, true), (121, false), (124, true), (23, false), (78, true), (90, true)] else
  bif i == 1255 then [(3, false), (0, false), (60, true), (23, false), (78, true), (18, false)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i.blt 1250 then databaseLRRLRRRRL i else databaseLRRLRRRRR i

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  bif i.blt 1244 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  bif i.blt 1233 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  bif i.blt 1211 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  bif i.blt 1166 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLLL (i : Nat) : Clause :=
  bif i == 1256 then [(60, true), (24, true), (124, true), (78, true), (90, true)] else
  bif i == 1257 then [(44, true), (61, true), (22, false), (23, false), (78, true), (90, true)] else
  bif i == 1258 then [(22, true), (90, true), (24, true), (76, true), (147, true)] else
  bif i == 1259 then [(119, true), (114, true), (90, false), (52, false), (8, true), (78, true)] else
  bif i == 1260 then [(86, true), (78, true)] else
  []

noncomputable def databaseLRRRLLLLR (i : Nat) : Clause :=
  bif i == 1261 then [(66, false), (121, false), (20, true), (10, true), (16, false), (94, false), (76, true)] else
  bif i == 1262 then [(8, true), (60, true), (48, true), (127, false), (10, true), (94, false), (78, true)] else
  bif i == 1263 then [(3, true), (8, false), (48, true), (16, false), (12, false)] else
  bif i == 1264 then [(24, true), (16, false), (94, false), (78, true)] else
  bif i == 1265 then [(21, false), (139, true), (131, true), (179, true), (11, false), (24, false), (16, false), (18, false)] else
  bif i == 1266 then [(22, false), (131, true), (161, true), (91, true), (8, false), (48, true), (60, true), (24, false), (16, false), (78, true)] else
  []

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1261 then databaseLRRRLLLLL i else databaseLRRRLLLLR i

noncomputable def databaseLRRRLLLRL (i : Nat) : Clause :=
  bif i == 1267 then [(131, true), (179, true), (11, false), (91, true), (8, false), (48, true), (60, true), (24, false), (16, false), (147, true), (78, true)] else
  bif i == 1268 then [(179, true), (101, true), (127, false), (66, true), (60, true), (16, false), (90, false), (78, true)] else
  bif i == 1269 then [(101, true), (127, false), (66, true), (60, true), (16, false), (90, false), (78, true)] else
  bif i == 1270 then [(127, false), (66, true), (60, true), (16, false), (90, false), (78, true)] else
  bif i == 1271 then [(26, false), (22, false), (21, false), (179, true), (16, false), (76, true)] else
  []

noncomputable def databaseLRRRLLLRR (i : Nat) : Clause :=
  bif i == 1272 then [(66, true), (60, true), (179, true), (24, false), (16, false), (78, true)] else
  bif i == 1273 then [(94, true), (82, true), (161, true), (121, true), (21, false), (22, false), (16, false), (78, true)] else
  bif i == 1274 then [(66, true), (179, true), (24, false), (16, false), (78, true)] else
  bif i == 1275 then [(179, true), (113, true), (121, true), (21, false), (22, false), (16, false), (78, true)] else
  bif i == 1276 then [(140, false), (121, true), (21, false), (22, false), (16, false), (78, true)] else
  bif i == 1277 then [(100, true), (121, true), (179, false), (16, false), (78, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1272 then databaseLRRRLLLRL i else databaseLRRRLLLRR i

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 1267 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRLL (i : Nat) : Clause :=
  bif i == 1278 then [(113, true), (21, false), (132, true), (100, false), (23, false), (24, false), (16, false), (78, true)] else
  bif i == 1279 then [(145, true), (119, false), (135, false)] else
  bif i == 1280 then [(127, true), (179, false), (16, false), (78, true)] else
  bif i == 1281 then [(100, false), (179, false), (16, false), (78, true)] else
  bif i == 1282 then [(24, true), (179, false), (16, false), (78, true)] else
  []

noncomputable def databaseLRRRLLRLR (i : Nat) : Clause :=
  bif i == 1283 then [(179, false), (16, false), (78, true)] else
  bif i == 1284 then [(146, true), (90, true), (24, false), (179, true), (20, true), (16, false), (76, true)] else
  bif i == 1285 then [(127, true), (90, true), (24, false), (16, false), (78, true)] else
  bif i == 1286 then [(22, false), (136, true), (90, true), (24, false), (16, false), (78, true)] else
  bif i == 1287 then [(131, false), (90, true), (24, false), (16, false), (78, true)] else
  bif i == 1288 then [(29, false), (26, false), (61, true), (19, false), (24, false), (161, true), (78, true)] else
  []

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1283 then databaseLRRRLLRLL i else databaseLRRRLLRLR i

noncomputable def databaseLRRRLLRRL (i : Nat) : Clause :=
  bif i == 1289 then [(90, true), (24, false), (16, false), (78, true)] else
  bif i == 1290 then [(19, false), (24, false), (16, false), (78, true)] else
  bif i == 1291 then [(24, false), (16, false), (78, true)] else
  bif i == 1292 then [(140, false), (16, false), (78, true)] else
  bif i == 1293 then [(26, true), (132, true), (19, false), (17, false), (24, true), (20, true), (16, false), (76, true)] else
  bif i == 1294 then [(25, false), (19, false), (90, true), (24, true), (179, true), (10, true), (16, false), (76, true)] else
  []

noncomputable def databaseLRRRLLRRR (i : Nat) : Clause :=
  bif i == 1295 then [(124, false), (16, false), (78, true)] else
  bif i == 1296 then [(16, false), (78, true)] else
  bif i == 1297 then [(124, true), (119, false), (24, true), (90, true), (78, true)] else
  bif i == 1298 then [(139, false), (124, false), (119, false), (90, true), (78, true)] else
  bif i == 1299 then [(147, false), (15, false), (131, true), (90, true), (78, true)] else
  bif i == 1300 then [(15, false), (119, false), (24, true), (90, true), (78, true)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1295 then databaseLRRRLLRRL i else databaseLRRRLLRRR i

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 1289 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 1278 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLLL (i : Nat) : Clause :=
  bif i == 1301 then [(119, false), (24, true), (90, true), (78, true)] else
  bif i == 1302 then [(119, true), (90, true)] else
  bif i == 1303 then [(26, false), (20, false), (90, true), (78, true)] else
  bif i == 1304 then [(22, true), (20, false), (90, true), (78, true)] else
  bif i == 1305 then [(25, false), (179, true), (10, false), (15, false), (20, false), (24, false), (90, true), (13, false)] else
  []

noncomputable def databaseLRRRLRLLR (i : Nat) : Clause :=
  bif i == 1306 then [(136, true), (113, true), (20, false), (90, true), (78, true)] else
  bif i == 1307 then [(113, true), (20, false), (90, true), (78, true)] else
  bif i == 1308 then [(5, true), (15, false), (20, false), (90, true), (78, true)] else
  bif i == 1309 then [(0, true), (44, false), (41, true), (67, true), (15, false), (192, true), (20, false), (90, true), (76, true)] else
  bif i == 1310 then [(15, false), (20, false), (90, true), (78, true)] else
  bif i == 1311 then [(20, false), (90, true), (78, true)] else
  []

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1306 then databaseLRRRLRLLL i else databaseLRRRLRLLR i

noncomputable def databaseLRRRLRLRL (i : Nat) : Clause :=
  bif i == 1312 then [(192, true), (20, true), (24, false), (19, false), (17, false), (76, true)] else
  bif i == 1313 then [(131, false), (90, true), (78, true)] else
  bif i == 1314 then [(90, true), (78, true)] else
  bif i == 1315 then [(1, true), (66, true), (128, true), (17, false), (24, false), (78, true)] else
  bif i == 1316 then [(66, true), (95, false), (17, false), (24, false), (78, true)] else
  []

noncomputable def databaseLRRRLRLRR (i : Nat) : Clause :=
  bif i == 1317 then [(145, true), (17, false), (24, false), (76, true)] else
  bif i == 1318 then [(66, false), (131, false), (17, false), (24, false), (78, true)] else
  bif i == 1319 then [(131, false), (17, false), (24, false), (78, true)] else
  bif i == 1320 then [(66, true), (128, true), (17, false), (24, false), (78, true)] else
  bif i == 1321 then [(139, false), (17, false), (24, false), (78, true)] else
  bif i == 1322 then [(146, true), (119, false), (131, true), (17, false), (24, false), (76, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1317 then databaseLRRRLRLRL i else databaseLRRRLRLRR i

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRLL (i : Nat) : Clause :=
  bif i == 1323 then [(17, false), (24, false), (78, true)] else
  bif i == 1324 then [(113, true), (24, false), (78, true)] else
  bif i == 1325 then [(19, false), (15, false), (66, true), (21, true), (24, false), (78, true)] else
  bif i == 1326 then [(120, false), (146, true), (135, false)] else
  bif i == 1327 then [(15, false), (66, true), (21, true), (24, false), (78, true)] else
  []

noncomputable def databaseLRRRLRRLR (i : Nat) : Clause :=
  bif i == 1328 then [(66, true), (22, false), (21, true), (24, false), (78, true)] else
  bif i == 1329 then [(22, false), (21, true), (24, false), (78, true)] else
  bif i == 1330 then [(21, true), (24, false), (78, true)] else
  bif i == 1331 then [(145, false), (29, false), (26, false), (24, false), (78, true)] else
  bif i == 1332 then [(23, false), (136, true), (29, false), (26, false), (20, false), (25, false), (159, true), (87, false), (21, false), (17, true), (24, false), (76, true)] else
  bif i == 1333 then [(29, false), (26, false), (20, false), (22, true), (25, false), (24, false), (78, true)] else
  []

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1328 then databaseLRRRLRRLL i else databaseLRRRLRRLR i

noncomputable def databaseLRRRLRRRL (i : Nat) : Clause :=
  bif i == 1334 then [(29, true), (24, false), (78, true)] else
  bif i == 1335 then [(131, false), (22, true), (25, false), (29, false), (101, false), (21, false), (146, true), (76, true)] else
  bif i == 1336 then [(22, true), (25, false), (24, false), (78, true)] else
  bif i == 1337 then [(26, false), (22, false), (24, false), (78, true)] else
  bif i == 1338 then [(22, false), (123, false), (24, false), (78, true)] else
  bif i == 1339 then [(25, true), (24, false), (78, true)] else
  []

noncomputable def databaseLRRRLRRRR (i : Nat) : Clause :=
  bif i == 1340 then [(24, false), (78, true)] else
  bif i == 1341 then [(139, false), (124, false), (78, true)] else
  bif i == 1342 then [(20, false), (153, false), (26, false), (145, false), (78, true)] else
  bif i == 1343 then [(124, false), (22, false), (78, true)] else
  bif i == 1344 then [(101, true), (10, true), (78, true)] else
  bif i == 1345 then [(119, false), (10, true), (21, false), (23, false), (25, false), (78, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i.blt 1340 then databaseLRRRLRRRL i else databaseLRRRLRRRR i

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 1334 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 1323 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 1301 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLLL (i : Nat) : Clause :=
  bif i == 1346 then [(29, false), (136, true), (158, true), (20, false), (26, false), (21, false), (23, false), (25, false), (76, true)] else
  bif i == 1347 then [(26, false), (21, false), (22, false), (25, false), (78, true)] else
  bif i == 1348 then [(29, true), (156, true), (136, true), (119, true), (114, true), (23, false), (78, true)] else
  bif i == 1349 then [(119, true), (21, false), (22, false), (25, false), (78, true)] else
  bif i == 1350 then [(21, false), (22, false), (25, false), (78, true)] else
  []

noncomputable def databaseLRRRRLLLR (i : Nat) : Clause :=
  bif i == 1351 then [(139, false), (21, true), (78, true)] else
  bif i == 1352 then [(22, false), (25, false), (78, true)] else
  bif i == 1353 then [(21, true), (124, false), (78, true)] else
  bif i == 1354 then [(192, true), (25, false), (78, true)] else
  bif i == 1355 then [(25, false), (78, true)] else
  bif i == 1356 then [(113, true), (78, true)] else
  []

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1351 then databaseLRRRRLLLL i else databaseLRRRRLLLR i

noncomputable def databaseLRRRRLLRL (i : Nat) : Clause :=
  bif i == 1357 then [(78, true)] else
  bif i == 1358 then [(139, false), (24, true), (26, false), (88, false), (20, false), (74, false), (101, false), (18, false), (16, true), (90, false), (134, true), (146, true)] else
  bif i == 1359 then [(26, false), (119, true), (20, false), (74, false), (101, false), (18, false), (16, true), (90, false), (131, false), (192, true), (22, false)] else
  bif i == 1360 then [(119, true), (20, false), (74, false), (101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1361 then [(132, false), (119, false), (82, false), (18, false), (16, true), (90, false), (146, true)] else
  []

noncomputable def databaseLRRRRLLRR (i : Nat) : Clause :=
  bif i == 1362 then [(20, false), (74, false), (101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1363 then [(135, false), (20, true), (74, false), (101, false), (18, false), (16, true), (90, false), (131, false), (146, true)] else
  bif i == 1364 then [(127, true), (135, true), (20, true), (18, false), (192, true)] else
  bif i == 1365 then [(74, false), (101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1366 then [(135, true), (20, true), (56, false), (10, false), (101, false), (18, false), (94, false), (25, true), (192, true), (22, false)] else
  bif i == 1367 then [(20, true), (101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1362 then databaseLRRRRLLRL i else databaseLRRRRLLRR i

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 1357 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRLL (i : Nat) : Clause :=
  bif i == 1368 then [(135, false), (20, false), (56, false), (10, false), (101, false), (18, false), (16, true), (90, false), (25, true), (146, true), (22, false)] else
  bif i == 1369 then [(123, false), (127, true), (135, true), (20, false), (18, false), (25, true), (192, true), (22, false)] else
  bif i == 1370 then [(123, true), (101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1371 then [(101, false), (18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1372 then [(135, true), (20, false), (56, false), (10, false), (15, false), (79, true), (91, true), (18, false), (100, false), (25, true), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRLRLR (i : Nat) : Clause :=
  bif i == 1373 then [(20, false), (56, false), (10, false), (11, false), (15, false), (79, true), (91, true), (18, false), (100, false), (25, true), (192, true), (22, false)] else
  bif i == 1374 then [(135, false), (20, true), (10, false), (15, false), (79, true), (18, false), (25, true), (146, true), (22, false)] else
  bif i == 1375 then [(18, false), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1376 then [(123, false), (135, true), (20, true), (88, false), (16, true), (131, false), (192, true), (22, false)] else
  bif i == 1377 then [(95, false), (15, false), (92, true), (114, true), (23, false), (27, false), (18, true), (22, false)] else
  bif i == 1378 then [(15, false), (83, true), (114, true), (23, false), (27, false), (20, true), (18, true), (86, false), (131, false), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1373 then databaseLRRRRLRLL i else databaseLRRRRLRLR i

noncomputable def databaseLRRRRLRRL (i : Nat) : Clause :=
  bif i == 1379 then [(135, true), (20, true), (18, true), (16, true), (90, false), (131, false), (192, true), (22, false)] else
  bif i == 1380 then [(87, false), (23, false), (114, true), (18, true), (90, false), (136, true), (22, false)] else
  bif i == 1381 then [(20, true), (16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1382 then [(114, true), (95, false), (15, false), (20, false)] else
  bif i == 1383 then [(191, true), (20, false), (25, true), (22, false)] else
  bif i == 1384 then [(133, true), (119, false), (23, false), (17, false), (20, false), (25, true), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRLRRR (i : Nat) : Clause :=
  bif i == 1385 then [(11, true), (15, false), (114, true), (20, false), (94, false)] else
  bif i == 1386 then [(23, false), (11, false), (19, false), (17, false), (15, false), (20, false), (25, true), (192, true), (22, false)] else
  bif i == 1387 then [(27, true), (23, true), (20, false), (25, true), (146, true), (22, false)] else
  bif i == 1388 then [(135, false), (28, false), (23, true), (20, false), (25, true), (146, true), (22, false)] else
  bif i == 1389 then [(24, false), (153, false), (28, false), (27, false), (17, false), (20, false), (25, true), (192, true), (22, false)] else
  bif i == 1390 then [(28, false), (23, true), (17, false), (20, false), (25, true), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1385 then databaseLRRRRLRRL i else databaseLRRRRLRRR i

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 1379 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 1368 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLLL (i : Nat) : Clause :=
  bif i == 1391 then [(153, false), (179, true), (27, false), (17, false), (22, false)] else
  bif i == 1392 then [(15, false), (20, false), (18, true), (94, false), (86, false), (25, true), (192, true), (22, false)] else
  bif i == 1393 then [(16, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1394 then [(153, true), (179, true), (27, false), (23, true), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1395 then [(135, false), (32, false), (155, true), (160, false), (179, true), (123, false), (16, false), (25, true), (146, true), (22, false)] else
  []

noncomputable def databaseLRRRRRLLR (i : Nat) : Clause :=
  bif i == 1396 then [(179, true), (23, true), (20, false), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1397 then [(23, true), (20, false), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1398 then [(145, true), (23, false), (20, false), (16, false), (25, true), (180, true), (22, false)] else
  bif i == 1399 then [(135, true), (20, false), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1400 then [(153, false), (123, false), (135, false), (179, true), (16, false), (25, true), (146, true), (22, false)] else
  bif i == 1401 then [(123, false), (135, false), (179, true), (23, false), (20, false), (16, false), (25, true), (146, true), (22, false)] else
  []

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1396 then databaseLRRRRRLLL i else databaseLRRRRRLLR i

noncomputable def databaseLRRRRRLRL (i : Nat) : Clause :=
  bif i == 1402 then [(20, false), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1403 then [(153, true), (23, false), (179, true), (26, false), (21, false), (16, false), (136, true)] else
  bif i == 1404 then [(135, false), (16, false), (25, true), (192, true), (22, false)] else
  bif i == 1405 then [(179, true), (121, true), (82, false), (165, false), (33, false), (34, false), (28, false), (29, false), (153, false), (27, false), (20, true), (128, true), (22, false)] else
  bif i == 1406 then [(173, true), (35, true), (21, false), (123, true), (18, true), (24, false), (193, true), (165, false), (33, false), (34, false), (32, false), (28, false), (27, false), (20, true), (131, false)] else
  []

noncomputable def databaseLRRRRRLRR (i : Nat) : Clause :=
  bif i == 1407 then [(121, true), (157, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1408 then [(157, true), (90, false), (25, true), (192, true), (22, false)] else
  bif i == 1409 then [(90, false), (25, true), (192, true), (22, false)] else
  bif i == 1410 then [(127, false), (27, false), (25, true), (192, true), (22, false)] else
  bif i == 1411 then [(27, false), (20, true), (25, true), (192, true), (22, false)] else
  bif i == 1412 then [(27, true), (25, true), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i.blt 1407 then databaseLRRRRRLRL i else databaseLRRRRRLRR i

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1402 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRLL (i : Nat) : Clause :=
  bif i == 1413 then [(25, true), (192, true), (22, false)] else
  bif i == 1414 then [(153, true), (179, true), (134, true), (23, false), (24, false), (27, false), (25, false), (22, false)] else
  bif i == 1415 then [(121, true), (18, false), (20, false), (135, false), (27, false), (192, true), (22, false)] else
  bif i == 1416 then [(24, false), (88, false), (21, false), (18, false), (20, false), (135, false), (27, false), (192, true), (22, false)] else
  bif i == 1417 then [(153, false), (102, true), (179, true), (91, false), (21, false), (18, false), (27, false), (25, false)] else
  []

noncomputable def databaseLRRRRRRLR (i : Nat) : Clause :=
  bif i == 1418 then [(15, true), (114, true), (91, false), (21, false)] else
  bif i == 1419 then [(114, true), (179, true), (91, false), (21, false), (18, false), (20, false), (27, false), (25, false), (22, false)] else
  bif i == 1420 then [(102, true), (26, false), (136, true), (179, true), (91, false), (23, false), (21, false), (18, false), (20, false), (27, false), (25, false)] else
  bif i == 1421 then [(14, true), (79, true), (15, false), (60, true), (28, false), (23, false), (18, false)] else
  bif i == 1422 then [(14, false), (66, true), (28, false), (26, false), (161, true), (21, false), (18, false), (20, false), (22, false)] else
  bif i == 1423 then [(15, false), (66, true), (28, false), (26, false), (136, true), (179, true), (91, false), (23, false), (21, false), (18, false), (20, false), (22, false)] else
  []

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i.blt 1418 then databaseLRRRRRRLL i else databaseLRRRRRRLR i

noncomputable def databaseLRRRRRRRL (i : Nat) : Clause :=
  bif i == 1424 then [(34, true), (15, true), (14, true), (28, false), (26, false), (136, true), (179, true), (91, false), (23, false), (21, false), (18, false)] else
  bif i == 1425 then [(179, true), (91, false), (23, false), (21, false), (18, false), (20, false), (135, false), (27, false), (25, false), (22, false)] else
  bif i == 1426 then [(91, false), (23, false), (21, false), (18, false), (20, false), (135, false), (27, false), (192, true), (22, false)] else
  bif i == 1427 then [(102, true), (79, false), (14, true), (10, true), (60, true), (48, true), (15, false), (17, false), (90, false), (21, false), (27, false), (22, false)] else
  bif i == 1428 then [(28, false), (14, true), (66, true), (15, false), (17, false), (23, false), (90, false), (21, false), (18, false), (20, false), (27, false), (25, false), (22, false)] else
  bif i == 1429 then [(14, true), (66, true), (15, false), (17, false), (23, false), (90, false), (21, false), (18, false), (20, false), (27, false), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRRRRR (i : Nat) : Clause :=
  bif i == 1430 then [(14, false), (15, false), (17, false), (23, false), (90, false), (18, false), (20, false), (135, false), (22, false)] else
  bif i == 1431 then [(191, true), (15, false), (17, false), (23, false), (21, false), (18, false), (20, false), (135, false), (27, false), (25, false), (22, false)] else
  bif i == 1432 then [(10, true), (101, true), (114, true), (76, false), (15, false), (17, false), (23, false), (21, false), (18, false), (27, false), (22, false)] else
  bif i == 1433 then [(34, true), (28, false), (158, true), (80, true), (14, true), (17, false), (23, false), (18, false), (27, false), (22, false)] else
  bif i == 1434 then [(154, false), (17, false), (27, false), (180, true), (22, false)] else
  bif i == 1435 then [(15, false), (17, false), (23, false), (90, false), (21, false), (18, false), (20, false), (135, false), (27, false), (192, true), (22, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i.blt 1430 then databaseLRRRRRRRL i else databaseLRRRRRRRR i

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  bif i.blt 1424 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  bif i.blt 1413 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  bif i.blt 1391 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  bif i.blt 1346 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i.blt 1256 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 1077 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 718 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLLL (i : Nat) : Clause :=
  bif i == 1436 then [(30, true), (94, false), (17, false), (29, true), (23, false), (18, false), (20, false), (135, false), (27, false), (192, true), (22, false)] else
  bif i == 1437 then [(153, false), (80, true), (14, true), (30, false), (17, false), (29, true), (23, false), (18, false), (135, false), (27, false), (192, true), (22, false)] else
  bif i == 1438 then [(161, false), (153, true), (76, false), (18, false), (20, false), (23, false), (192, true), (27, false), (90, false), (17, false), (22, false)] else
  bif i == 1439 then [(139, true), (158, true), (29, true), (135, false), (80, true), (14, true), (18, false), (23, false), (30, false), (27, false), (17, false), (22, false)] else
  bif i == 1440 then [(34, true), (36, false), (170, true), (158, true), (30, false), (27, false), (17, false), (22, false)] else
  []

noncomputable def databaseRLLLLLLLR (i : Nat) : Clause :=
  bif i == 1441 then [(153, true), (80, true), (14, true), (18, false), (20, false), (23, false), (192, true), (30, false), (27, false), (90, false), (17, false), (22, false)] else
  bif i == 1442 then [(80, true), (14, true), (18, false), (123, false), (20, false), (23, false), (192, true), (30, false), (27, false), (90, false), (17, false), (22, false)] else
  bif i == 1443 then [(15, true), (119, true), (113, true)] else
  bif i == 1444 then [(16, true), (119, true), (113, true)] else
  bif i == 1445 then [(66, true), (17, false), (14, false), (113, true), (119, true)] else
  bif i == 1446 then [(82, true), (17, false), (14, true), (76, false), (22, false), (16, false), (67, true), (21, false)] else
  []

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  bif i.blt 1441 then databaseRLLLLLLLL i else databaseRLLLLLLLR i

noncomputable def databaseRLLLLLLRL (i : Nat) : Clause :=
  bif i == 1447 then [(66, true), (14, true), (113, true), (119, true)] else
  bif i == 1448 then [(60, true), (14, true), (113, true), (119, true)] else
  bif i == 1449 then [(14, true), (113, true), (119, true)] else
  bif i == 1450 then [(5, false), (48, true), (10, false), (15, false), (20, false)] else
  bif i == 1451 then [(48, true), (10, false), (113, true), (119, true)] else
  []

noncomputable def databaseRLLLLLLRR (i : Nat) : Clause :=
  bif i == 1452 then [(10, false), (113, true), (119, true)] else
  bif i == 1453 then [(113, true), (119, true)] else
  bif i == 1454 then [(19, false), (122, true), (14, false), (9, false), (7, false), (11, false), (43, true), (15, false)] else
  bif i == 1455 then [(3, true), (84, true), (13, true), (66, true), (16, false), (8, false), (10, true), (21, false)] else
  bif i == 1456 then [(11, false), (3, false), (66, true), (16, false), (54, true), (21, false)] else
  bif i == 1457 then [(1, true), (6, false), (48, true), (8, false)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i.blt 1452 then databaseRLLLLLLRL i else databaseRLLLLLLRR i

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1447 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRLL (i : Nat) : Clause :=
  bif i == 1458 then [(13, true), (12, true), (2, false), (75, false), (3, false), (54, true), (119, true)] else
  bif i == 1459 then [(131, true), (133, true), (179, true), (21, false), (16, false)] else
  bif i == 1460 then [(84, false), (3, false), (16, false), (9, false), (119, true)] else
  bif i == 1461 then [(44, true), (75, false), (3, false), (16, false), (54, true), (119, true)] else
  bif i == 1462 then [(6, false), (7, false), (11, true), (3, false), (48, true), (16, false), (54, true), (119, true)] else
  []

noncomputable def databaseRLLLLLRLR (i : Nat) : Clause :=
  bif i == 1463 then [(7, false), (3, false), (66, true), (16, false), (54, true), (119, true)] else
  bif i == 1464 then [(114, true), (83, false), (10, false), (119, true)] else
  bif i == 1465 then [(11, true), (75, true), (79, false), (131, false), (16, false), (119, true)] else
  bif i == 1466 then [(191, true), (10, false), (131, false), (16, false), (20, false)] else
  bif i == 1467 then [(10, false), (66, false), (79, false), (3, false), (9, false), (131, false), (16, false), (119, true)] else
  bif i == 1468 then [(79, false), (3, false), (54, true), (131, false), (16, false), (119, true)] else
  []

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i.blt 1463 then databaseRLLLLLRLL i else databaseRLLLLLRLR i

noncomputable def databaseRLLLLLRRL (i : Nat) : Clause :=
  bif i == 1469 then [(191, true), (131, false), (16, false), (119, true)] else
  bif i == 1470 then [(94, false), (10, true), (3, false), (54, true), (114, true), (16, false), (21, false)] else
  bif i == 1471 then [(121, true), (28, false), (79, true), (8, false), (16, false), (20, false)] else
  bif i == 1472 then [(94, true), (3, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1473 then [(22, false), (133, true), (10, false), (94, false), (79, true), (54, true), (114, true), (16, false), (119, true)] else
  []

noncomputable def databaseRLLLLLRRR (i : Nat) : Clause :=
  bif i == 1474 then [(133, true), (3, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1475 then [(121, true), (79, true), (3, false), (8, false), (16, false), (20, false)] else
  bif i == 1476 then [(3, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1477 then [(12, false), (22, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1478 then [(94, true), (88, false), (22, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1479 then [(94, false), (79, false), (82, false), (114, true), (16, false), (21, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i.blt 1474 then databaseRLLLLLRRL i else databaseRLLLLLRRR i

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1469 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1458 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLLL (i : Nat) : Clause :=
  bif i == 1480 then [(94, true), (22, false), (119, true), (54, true), (131, false), (16, false)] else
  bif i == 1481 then [(22, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1482 then [(83, false), (11, false), (15, false), (3, true), (8, false), (114, true), (16, false), (119, true)] else
  bif i == 1483 then [(48, true), (53, true), (10, false), (15, false), (3, true), (8, false), (20, false)] else
  bif i == 1484 then [(79, false), (15, false), (54, true), (131, false), (16, false), (119, true)] else
  []

noncomputable def databaseRLLLLRLLR (i : Nat) : Clause :=
  bif i == 1485 then [(76, true), (15, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1486 then [(94, true), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1487 then [(12, false), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1488 then [(79, true), (54, true), (131, false), (16, false), (119, true)] else
  bif i == 1489 then [(54, true), (131, false), (16, false), (119, true)] else
  bif i == 1490 then [(60, true), (41, true), (10, false), (15, false), (11, false), (56, false), (16, false), (119, true)] else
  []

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i.blt 1485 then databaseRLLLLRLLL i else databaseRLLLLRLLR i

noncomputable def databaseRLLLLRLRL (i : Nat) : Clause :=
  bif i == 1491 then [(66, true), (11, false), (56, false), (16, false), (21, false)] else
  bif i == 1492 then [(44, false), (10, false), (15, false), (67, true), (11, false), (56, false), (16, false), (119, true)] else
  bif i == 1493 then [(79, false), (131, false), (16, false), (119, true)] else
  bif i == 1494 then [(53, false), (42, true), (10, false), (15, false), (11, false), (79, true), (54, false), (114, true), (16, false)] else
  bif i == 1495 then [(57, true), (8, true), (6, false), (3, false), (4, false), (10, false), (15, false), (79, true), (54, false), (16, false)] else
  []

noncomputable def databaseRLLLLRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(13, true), (89, true), (8, true), (6, false), (3, false), (2, false), (10, false), (15, false), (58, true), (11, false), (79, true)] else
  bif i == 1497 then [(91, true), (6, false), (3, false), (4, false), (2, false), (10, false), (15, false), (58, true), (11, false), (79, true), (16, false)] else
  bif i == 1498 then [(44, true), (5, true), (10, false), (15, false), (58, true), (11, false), (79, true), (54, false), (114, true), (16, false), (21, false)] else
  bif i == 1499 then [(4, false), (7, false), (55, true), (89, true), (1, false), (74, true), (15, false), (43, true), (11, false), (131, false), (16, false), (119, true)] else
  bif i == 1500 then [(74, true), (15, false), (48, true), (11, false), (131, false), (16, false), (119, true)] else
  bif i == 1501 then [(6, false), (7, false), (55, true), (15, false), (48, true), (11, false), (79, true), (16, false), (21, false)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLLLLRLRL i else databaseRLLLLRLRR i

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1491 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRLL (i : Nat) : Clause :=
  bif i == 1502 then [(4, false), (10, false), (7, false), (8, false), (79, true), (16, false), (20, false)] else
  bif i == 1503 then [(13, true), (10, false), (8, false), (79, true), (16, false)] else
  bif i == 1504 then [(23, false), (17, false), (18, false), (5, false), (11, false), (13, false), (8, false), (134, true)] else
  bif i == 1505 then [(48, true), (7, false), (42, false), (12, false), (16, false), (125, true), (24, true), (18, false), (17, false), (13, false), (8, false)] else
  bif i == 1506 then [(114, true), (15, false), (66, false), (4, true), (119, true), (24, true), (18, false), (5, false), (11, true), (13, false), (8, false)] else
  []

noncomputable def databaseRLLLLRRLR (i : Nat) : Clause :=
  bif i == 1507 then [(15, false), (66, false), (7, false), (4, true), (12, false), (119, true), (24, true), (18, false), (17, false), (5, false), (11, true), (13, false), (8, false)] else
  bif i == 1508 then [(7, false), (12, false), (16, false), (119, true), (24, true), (18, false), (17, false), (90, false), (5, false), (11, true), (13, false), (8, false)] else
  bif i == 1509 then [(119, false), (5, false), (11, false), (22, true), (18, false), (66, false), (24, true), (88, false), (13, false), (8, false)] else
  bif i == 1510 then [(119, true), (22, true), (18, false), (24, true), (13, false), (8, false)] else
  bif i == 1511 then [(22, true), (18, false), (48, false), (24, true), (88, false), (13, false), (8, false)] else
  bif i == 1512 then [(128, false), (10, false), (12, false), (16, false), (17, false), (193, true), (22, false), (18, false)] else
  []

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i.blt 1507 then databaseRLLLLRRLL i else databaseRLLLLRRLR i

noncomputable def databaseRLLLLRRRL (i : Nat) : Clause :=
  bif i == 1513 then [(113, true), (88, false), (66, false), (5, false), (11, false), (22, false), (18, false), (123, false), (13, false), (8, false)] else
  bif i == 1514 then [(192, true), (119, false), (22, false), (18, false), (24, true), (13, false), (8, false)] else
  bif i == 1515 then [(66, false), (113, true), (5, false), (11, false), (22, false), (18, false), (123, false), (13, false), (8, false)] else
  bif i == 1516 then [(10, false), (90, false), (19, false), (113, true), (22, false), (18, false), (13, false), (8, false)] else
  bif i == 1517 then [(90, false), (19, false), (123, false), (113, true), (22, false), (18, false), (13, false), (8, false)] else
  bif i == 1518 then [(56, false), (134, true), (129, true), (20, true), (16, false), (66, true), (79, true), (11, false), (17, false), (18, false), (13, false), (8, false)] else
  []

noncomputable def databaseRLLLLRRRR (i : Nat) : Clause :=
  bif i == 1519 then [(10, true), (19, false), (123, false), (113, true), (22, false), (18, false), (13, false), (8, false)] else
  bif i == 1520 then [(9, false), (122, true), (19, false), (15, false), (129, true), (66, true), (79, true), (10, false), (17, false), (18, false), (13, false), (8, false)] else
  bif i == 1521 then [(16, true), (74, false), (10, false), (17, false), (113, true), (18, false), (13, false), (8, false)] else
  bif i == 1522 then [(21, true), (121, false), (12, false), (15, false), (129, true), (66, true), (10, false), (17, false), (18, false), (13, false)] else
  bif i == 1523 then [(15, false), (16, false), (125, true), (129, true), (66, true), (79, true), (10, false), (17, false), (18, false), (13, false), (8, false)] else
  bif i == 1524 then [(74, false), (10, false), (17, false), (113, true), (18, false), (13, false), (8, false)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i.blt 1519 then databaseRLLLLRRRL i else databaseRLLLLRRRR i

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1513 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1502 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLLL (i : Nat) : Clause :=
  bif i == 1525 then [(8, false), (125, true), (79, true), (66, true), (10, false), (17, false), (113, true), (13, false), (18, false)] else
  bif i == 1526 then [(8, true), (5, false), (60, true), (48, true), (17, false), (13, false)] else
  bif i == 1527 then [(94, true), (15, true), (7, false), (10, false), (13, false)] else
  bif i == 1528 then [(94, false), (66, true), (10, false), (17, false), (113, true), (13, false), (18, false)] else
  bif i == 1529 then [(66, true), (10, false), (17, false), (113, true), (13, false), (18, false)] else
  []

noncomputable def databaseRLLLRLLLR (i : Nat) : Clause :=
  bif i == 1530 then [(48, true), (6, false), (8, false), (125, true), (42, false), (16, false), (12, false), (18, false), (7, false), (17, false), (13, false)] else
  bif i == 1531 then [(24, false), (21, true), (6, false), (1, false), (8, false), (113, true), (16, false), (12, false), (18, false), (7, false), (10, false), (17, false), (13, false)] else
  bif i == 1532 then [(60, true), (1, false), (8, false), (113, true), (16, false), (12, false), (18, false), (88, false), (11, false), (7, false), (10, false), (17, false), (13, false)] else
  bif i == 1533 then [(1, false), (8, false), (113, true), (100, true), (15, false), (7, false), (10, false), (17, false), (13, false)] else
  bif i == 1534 then [(8, false), (113, true), (100, true), (15, false), (7, false), (10, false), (17, false), (13, false)] else
  bif i == 1535 then [(113, true), (100, true), (15, false), (7, false), (10, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i.blt 1530 then databaseRLLLRLLLL i else databaseRLLLRLLLR i

noncomputable def databaseRLLLRLLRL (i : Nat) : Clause :=
  bif i == 1536 then [(22, true), (192, true), (24, true), (18, false), (17, false), (13, false)] else
  bif i == 1537 then [(124, false), (27, true), (146, true), (17, false), (13, false)] else
  bif i == 1538 then [(21, false), (23, false), (27, true), (22, false), (192, true), (18, false), (17, false), (13, false)] else
  bif i == 1539 then [(192, true), (12, false), (24, true), (18, false), (7, false), (17, false), (13, false)] else
  bif i == 1540 then [(10, false), (100, true), (113, true), (7, false), (17, false), (13, false)] else
  []

noncomputable def databaseRLLLRLLRR (i : Nat) : Clause :=
  bif i == 1541 then [(113, true), (66, false), (7, false), (17, false), (13, false)] else
  bif i == 1542 then [(22, false), (19, false), (16, false), (192, true), (13, false)] else
  bif i == 1543 then [(94, true), (15, true), (192, true), (17, false), (13, false)] else
  bif i == 1544 then [(22, true), (191, true), (15, true), (95, true), (17, false), (13, false)] else
  bif i == 1545 then [(114, true), (9, true), (95, false), (17, false), (22, false), (13, false)] else
  bif i == 1546 then [(119, true), (17, false), (87, false), (22, false), (13, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i.blt 1541 then databaseRLLLRLLRL i else databaseRLLLRLLRR i

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1536 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRLL (i : Nat) : Clause :=
  bif i == 1547 then [(191, true), (119, false), (17, false), (22, false)] else
  bif i == 1548 then [(95, false), (114, true), (17, false), (22, false), (13, false)] else
  bif i == 1549 then [(82, true), (9, false), (18, false), (61, true), (17, false), (22, false), (13, false)] else
  bif i == 1550 then [(5, false), (192, true), (66, true), (9, false), (18, false), (19, false), (83, true), (119, false), (17, false), (22, false), (13, false)] else
  bif i == 1551 then [(9, false), (18, false), (19, false), (119, false), (17, false), (94, false), (22, false), (13, false)] else
  []

noncomputable def databaseRLLLRLRLR (i : Nat) : Clause :=
  bif i == 1552 then [(113, true), (17, false), (52, false), (54, false), (13, false)] else
  bif i == 1553 then [(120, false), (128, true), (11, false), (192, true), (17, false), (22, false)] else
  bif i == 1554 then [(21, true), (120, true), (192, true), (18, false), (16, false), (8, false), (22, false), (13, false)] else
  bif i == 1555 then [(79, false), (74, true), (119, true), (20, false), (15, false), (56, false), (21, false), (16, false)] else
  bif i == 1556 then [(13, false), (18, false), (131, false), (119, true), (8, false), (21, false), (22, false), (17, false)] else
  bif i == 1557 then [(133, false), (24, true), (131, false), (192, true), (22, false), (17, false)] else
  []

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRLLLRLRLL i else databaseRLLLRLRLR i

noncomputable def databaseRLLLRLRRL (i : Nat) : Clause :=
  bif i == 1558 then [(24, true), (131, false), (119, true), (21, false), (22, false), (17, false)] else
  bif i == 1559 then [(155, false), (161, true), (133, true)] else
  bif i == 1560 then [(135, false), (133, true), (24, false), (192, true), (131, false), (22, false), (17, false)] else
  bif i == 1561 then [(74, false), (82, true)] else
  bif i == 1562 then [(75, false), (83, true)] else
  bif i == 1563 then [(119, false), (16, false), (22, false), (17, true), (20, false), (18, true), (123, false), (15, false), (13, false), (94, false), (101, false)] else
  []

noncomputable def databaseRLLLRLRRR (i : Nat) : Clause :=
  bif i == 1564 then [(91, false), (113, true), (20, false)] else
  bif i == 1565 then [(94, true), (13, false), (16, true), (113, true), (20, false)] else
  bif i == 1566 then [(82, true), (76, true), (113, true), (22, false), (17, false)] else
  bif i == 1567 then [(128, false), (18, false), (1, false), (6, false), (57, true), (193, true), (87, true), (10, false), (12, false), (22, false), (17, false)] else
  bif i == 1568 then [(16, true), (25, false), (23, false), (120, true), (66, true), (10, false), (94, true)] else
  bif i == 1569 then [(18, false), (27, true), (193, true), (66, true), (56, false), (10, false), (11, false), (94, true), (12, false), (119, false), (22, false), (17, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i.blt 1564 then databaseRLLLRLRRL i else databaseRLLLRLRRR i

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1558 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1547 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLLL (i : Nat) : Clause :=
  bif i == 1570 then [(79, false), (12, false), (113, true), (22, false), (17, false)] else
  bif i == 1571 then [(17, false), (136, true), (23, false), (24, false), (22, false), (127, false), (43, true), (5, false), (193, true), (16, false), (11, false), (10, false)] else
  bif i == 1572 then [(113, true), (100, false), (128, true), (15, false), (16, false), (74, true), (91, true), (10, false)] else
  bif i == 1573 then [(120, false), (123, true), (192, true), (128, true), (15, false), (11, false), (91, true)] else
  bif i == 1574 then [(123, true), (192, true), (128, true), (15, false), (16, false), (11, false), (91, true)] else
  []

noncomputable def databaseRLLLRRLLR (i : Nat) : Clause :=
  bif i == 1575 then [(18, true), (192, true), (15, false), (94, true), (23, false), (22, false), (123, false), (11, false)] else
  bif i == 1576 then [(21, true), (136, true), (16, false), (135, false), (192, true), (15, false), (91, true), (23, false), (22, false), (120, true), (10, false)] else
  bif i == 1577 then [(133, false), (17, false), (21, false), (136, true), (16, false), (18, false), (192, true), (15, false), (23, false), (22, false), (11, false)] else
  bif i == 1578 then [(17, false), (21, false), (136, true), (16, false), (18, false), (192, true), (15, false), (23, false), (22, false), (74, true)] else
  bif i == 1579 then [(136, true), (16, false), (18, false), (192, true), (15, false), (91, true), (23, false), (22, false), (120, true), (74, true)] else
  bif i == 1580 then [(16, false), (18, false), (192, true), (15, false), (91, true), (23, false), (22, false), (120, true), (123, false), (74, true)] else
  []

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i.blt 1575 then databaseRLLLRRLLL i else databaseRLLLRRLLR i

noncomputable def databaseRLLLRRLRL (i : Nat) : Clause :=
  bif i == 1581 then [(192, true), (15, false), (94, true), (23, false), (22, false), (120, true), (123, false), (74, true)] else
  bif i == 1582 then [(5, true), (76, false), (7, true), (113, true), (10, false)] else
  bif i == 1583 then [(60, false), (136, false), (5, false), (21, true), (67, true), (15, false), (10, false)] else
  bif i == 1584 then [(16, true), (18, false), (113, true), (15, false), (94, true), (23, false), (74, true)] else
  bif i == 1585 then [(19, false), (17, false), (113, true), (15, false), (23, false), (74, true)] else
  []

noncomputable def databaseRLLLRRLRR (i : Nat) : Clause :=
  bif i == 1586 then [(54, true), (60, true), (17, false), (80, true), (15, false), (74, true)] else
  bif i == 1587 then [(12, true), (13, true), (76, false), (19, true), (17, false), (101, true), (15, false)] else
  bif i == 1588 then [(113, true), (91, false), (20, true), (29, true), (42, false), (7, false), (12, false), (17, false), (74, true)] else
  bif i == 1589 then [(16, false), (21, false), (140, true), (41, true), (29, true), (7, false), (14, false), (6, false), (11, false)] else
  bif i == 1590 then [(23, false), (14, false), (12, false), (60, true), (17, false), (15, false), (74, true)] else
  bif i == 1591 then [(94, true), (16, true), (9, false), (12, false), (6, false)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i.blt 1586 then databaseRLLLRRLRL i else databaseRLLLRRLRR i

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1581 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRLL (i : Nat) : Clause :=
  bif i == 1592 then [(139, false), (119, false), (100, false), (121, false), (42, false), (7, false), (12, false), (17, false)] else
  bif i == 1593 then [(25, true), (24, false), (192, true), (127, false), (139, true), (20, false)] else
  bif i == 1594 then [(119, true), (22, true), (139, true), (136, true), (20, false), (23, true), (14, false), (17, false)] else
  bif i == 1595 then [(22, true), (139, true), (136, true), (20, false), (7, false), (23, true), (14, false), (60, true), (17, false), (94, false), (100, false)] else
  bif i == 1596 then [(16, true), (113, true), (90, false), (20, false)] else
  []

noncomputable def databaseRLLLRRRLR (i : Nat) : Clause :=
  bif i == 1597 then [(112, true), (90, false), (20, false)] else
  bif i == 1598 then [(7, true), (113, true), (82, true), (76, false), (15, false), (20, false)] else
  bif i == 1599 then [(5, false), (19, false), (8, true), (14, false), (7, false), (125, true), (67, true), (10, false), (11, false), (12, false), (17, false), (15, false), (20, false)] else
  bif i == 1600 then [(113, true), (100, true), (76, false), (17, false), (129, true), (86, true), (89, true), (20, false)] else
  bif i == 1601 then [(13, false), (55, true), (48, true), (7, false), (17, false), (128, true), (82, true), (10, false), (86, true), (20, false)] else
  bif i == 1602 then [(119, true), (127, false), (22, true), (23, true), (14, false), (17, false), (20, false)] else
  []

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i.blt 1597 then databaseRLLLRRRLL i else databaseRLLLRRRLR i

noncomputable def databaseRLLLRRRRL (i : Nat) : Clause :=
  bif i == 1603 then [(22, true), (9, false), (18, true), (14, false), (43, true), (7, false), (17, false), (11, false), (129, true), (15, false), (20, false)] else
  bif i == 1604 then [(13, true), (57, true), (48, true), (7, false), (17, false), (82, true), (10, false), (86, true), (20, false)] else
  bif i == 1605 then [(57, true), (48, true), (7, false), (17, false), (82, true), (10, false), (86, true), (20, false)] else
  bif i == 1606 then [(119, false), (192, true), (30, true), (123, false), (135, false), (25, false)] else
  bif i == 1607 then [(154, false), (21, false), (192, true), (25, false), (15, false)] else
  bif i == 1608 then [(30, true), (169, true), (22, false), (23, false), (136, true), (154, true), (20, false), (21, false), (131, true)] else
  []

noncomputable def databaseRLLLRRRRR (i : Nat) : Clause :=
  bif i == 1609 then [(173, true), (22, false), (23, false), (27, false), (136, true), (119, true), (131, true), (86, true)] else
  bif i == 1610 then [(167, true), (30, false), (156, true), (22, false), (27, false), (21, false), (26, false), (15, false)] else
  bif i == 1611 then [(27, false), (122, true), (29, false), (33, false), (30, false), (21, false), (25, false)] else
  bif i == 1612 then [(157, true), (30, false), (136, true), (165, false), (180, true), (21, false), (131, true), (15, false)] else
  bif i == 1613 then [(29, false), (27, false), (155, true), (30, false), (119, true), (131, true)] else
  bif i == 1614 then [(161, false), (27, false), (155, true), (30, false), (119, true), (131, true)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i.blt 1609 then databaseRLLLRRRRL i else databaseRLLLRRRRR i

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  bif i.blt 1603 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  bif i.blt 1570 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  bif i.blt 1525 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLLL (i : Nat) : Clause :=
  bif i == 1615 then [(27, false), (134, true), (155, true), (30, false), (119, true), (131, true)] else
  bif i == 1616 then [(88, true), (167, true), (122, true), (133, true), (155, true)] else
  bif i == 1617 then [(145, false), (91, false), (160, false), (169, false), (30, false), (119, true), (25, false)] else
  bif i == 1618 then [(173, true), (87, true), (31, false), (169, false), (33, false), (30, false), (119, true), (131, true)] else
  bif i == 1619 then [(167, true), (31, false), (133, true), (155, true), (30, false), (119, true), (131, true)] else
  []

noncomputable def databaseRLLRLLLLR (i : Nat) : Clause :=
  bif i == 1620 then [(31, false), (133, true), (155, true), (30, false), (119, true), (131, true)] else
  bif i == 1621 then [(133, true), (155, true), (30, false), (119, true), (131, true)] else
  bif i == 1622 then [(155, true), (38, false), (39, false), (165, true), (30, false), (119, true), (131, true), (169, false)] else
  bif i == 1623 then [(145, false), (91, true), (27, true), (33, false), (155, false), (38, false), (173, true), (30, false), (119, true), (131, true), (169, false)] else
  bif i == 1624 then [(91, true), (27, true), (33, false), (155, false), (38, false), (173, true), (30, false), (119, true), (131, true), (169, false)] else
  bif i == 1625 then [(33, false), (38, false), (39, false), (173, true), (30, false), (119, true), (131, true), (169, false)] else
  []

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  bif i.blt 1620 then databaseRLLRLLLLL i else databaseRLLRLLLLR i

noncomputable def databaseRLLRLLLRL (i : Nat) : Clause :=
  bif i == 1626 then [(158, true), (33, true), (155, false), (38, false), (36, false), (30, false)] else
  bif i == 1627 then [(173, true), (30, false), (119, true), (131, true), (37, true)] else
  bif i == 1628 then [(34, false), (155, false), (30, false), (119, true), (131, true), (37, true)] else
  bif i == 1629 then [(173, false), (27, true), (155, false), (192, true)] else
  bif i == 1630 then [(165, true), (39, false), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  []

noncomputable def databaseRLLRLLLRR (i : Nat) : Clause :=
  bif i == 1631 then [(39, false), (167, false), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  bif i == 1632 then [(173, false), (24, true), (27, false), (29, true), (37, false), (155, false), (119, true), (131, true)] else
  bif i == 1633 then [(145, true), (92, true), (31, false), (32, false), (38, false), (24, true), (27, false), (29, true), (37, false), (33, false), (25, false)] else
  bif i == 1634 then [(161, true), (38, false), (27, false), (37, false), (169, false), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  bif i == 1635 then [(27, false), (37, false), (39, true), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  bif i == 1636 then [(37, false), (39, true), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i.blt 1631 then databaseRLLRLLLRL i else databaseRLLRLLLRR i

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1626 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRLL (i : Nat) : Clause :=
  bif i == 1637 then [(39, true), (33, false), (155, false), (30, false), (119, true), (131, true)] else
  bif i == 1638 then [(112, true), (20, false)] else
  bif i == 1639 then [(94, true), (15, true), (20, false)] else
  bif i == 1640 then [(61, false), (114, true), (20, false), (15, false), (5, false)] else
  bif i == 1641 then [(82, true), (124, true), (54, true), (26, false), (14, false), (13, false), (8, false), (3, false)] else
  []

noncomputable def databaseRLLRLLRLR (i : Nat) : Clause :=
  bif i == 1642 then [(192, true), (119, false), (158, false)] else
  bif i == 1643 then [(54, true), (27, false), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1644 then [(82, true), (146, true), (27, false), (26, false), (20, false), (15, false), (14, false), (13, false), (5, false)] else
  bif i == 1645 then [(27, false), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1646 then [(82, true), (135, false), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (5, false), (3, false)] else
  bif i == 1647 then [(10, false), (82, false), (135, false), (32, true), (26, false), (20, false), (15, false), (5, false)] else
  []

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i.blt 1642 then databaseRLLRLLRLL i else databaseRLLRLLRLR i

noncomputable def databaseRLLRLLRRL (i : Nat) : Clause :=
  bif i == 1648 then [(22, true), (192, true), (92, true), (119, false), (26, false), (20, false), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1649 then [(192, true), (119, false), (27, true), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1650 then [(119, false), (74, false), (82, false), (27, true), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1651 then [(18, true), (17, true), (12, true), (86, false), (74, false)] else
  bif i == 1652 then [(9, false), (86, false), (22, true), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1653 then [(179, true), (22, true), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLLRLLRRR (i : Nat) : Clause :=
  bif i == 1654 then [(22, true), (26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1655 then [(179, true), (25, false), (22, false), (134, true), (32, true), (15, false), (8, false)] else
  bif i == 1656 then [(26, false), (20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1657 then [(119, true), (92, true), (27, true), (22, true), (26, true), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1658 then [(27, true), (22, true), (26, true), (20, false), (15, false), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1659 then [(119, true), (155, false), (27, false), (22, true), (26, true), (20, false), (15, false), (7, true), (5, false), (3, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i.blt 1654 then databaseRLLRLLRRL i else databaseRLLRLLRRR i

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1648 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1637 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLLL (i : Nat) : Clause :=
  bif i == 1660 then [(179, true), (119, false), (34, true), (27, false), (22, true), (131, false), (147, true)] else
  bif i == 1661 then [(22, true), (26, true), (20, false), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1662 then [(119, true), (134, true), (27, true), (22, false), (131, false), (15, false), (13, false), (8, false), (5, false)] else
  bif i == 1663 then [(192, true), (161, true), (119, false), (92, true), (27, true), (22, false), (131, false), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1664 then [(88, false), (113, true), (20, false), (15, false), (14, false), (13, false)] else
  []

noncomputable def databaseRLLRLRLLR (i : Nat) : Clause :=
  bif i == 1665 then [(113, true), (22, false), (20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  bif i == 1666 then [(27, true), (192, true), (22, false), (131, false), (20, false), (15, false), (14, false), (13, false), (8, false), (5, false), (3, false)] else
  bif i == 1667 then [(179, true), (21, false), (34, true), (27, false), (22, false), (15, false), (14, false), (6, false)] else
  bif i == 1668 then [(21, false), (100, false), (34, true), (27, false), (192, true), (22, false), (131, false), (15, false), (14, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1669 then [(179, true), (23, false), (24, false), (157, false), (134, true), (27, false), (25, false), (22, false)] else
  bif i == 1670 then [(20, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i.blt 1665 then databaseRLLRLRLLL i else databaseRLLRLRLLR i

noncomputable def databaseRLLRLRLRL (i : Nat) : Clause :=
  bif i == 1671 then [(192, true), (27, true), (22, true), (20, true), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1672 then [(21, false), (18, true), (23, false), (133, true), (131, true), (179, true), (95, true)] else
  bif i == 1673 then [(23, false), (124, false), (133, true), (131, true), (179, true), (95, true), (20, true), (13, false), (8, false), (7, true), (3, false)] else
  bif i == 1674 then [(21, false), (23, true), (139, true), (34, false), (131, true), (179, true), (95, true), (27, true), (22, true), (119, false), (14, false), (13, false)] else
  bif i == 1675 then [(124, false), (139, true), (34, false), (131, true), (179, true), (27, true), (22, true), (20, true), (14, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLLRLRLRR (i : Nat) : Clause :=
  bif i == 1676 then [(89, false), (95, true), (15, false), (14, false), (13, false)] else
  bif i == 1677 then [(133, true), (19, false), (23, false), (131, true), (179, true), (95, true), (22, true), (20, true), (14, false), (13, false), (8, false), (7, true), (3, false)] else
  bif i == 1678 then [(124, false), (139, false), (18, true), (23, false), (25, false), (20, true)] else
  bif i == 1679 then [(23, false), (131, true), (179, true), (27, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (4, false), (3, false)] else
  bif i == 1680 then [(139, true), (124, false), (131, true), (179, true), (27, true), (22, true), (20, true), (14, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1681 then [(131, true), (179, true), (27, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i.blt 1676 then databaseRLLRLRLRL i else databaseRLLRLRLRR i

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1671 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRLL (i : Nat) : Clause :=
  bif i == 1682 then [(124, false), (19, false), (88, false), (139, false), (20, true), (15, false), (13, false)] else
  bif i == 1683 then [(23, false), (139, false), (113, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (4, false), (3, false)] else
  bif i == 1684 then [(179, true), (27, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1685 then [(124, false), (18, true), (23, false), (25, false), (179, false), (20, true)] else
  bif i == 1686 then [(23, false), (131, true), (179, false), (89, true), (113, true), (22, true), (20, true), (14, false), (13, false), (8, false), (7, true), (4, false), (3, false)] else
  []

noncomputable def databaseRLLRLRRLR (i : Nat) : Clause :=
  bif i == 1687 then [(124, false), (179, false), (27, true), (20, true), (14, false), (13, false)] else
  bif i == 1688 then [(27, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1689 then [(23, false), (25, false), (27, false), (22, true), (26, false), (119, false), (15, false), (14, false), (13, false), (8, false), (6, false), (4, false), (3, false)] else
  bif i == 1690 then [(21, false), (19, false), (88, false), (113, true), (27, false), (15, false), (13, false), (7, true), (3, false)] else
  bif i == 1691 then [(18, true), (23, true), (27, false), (22, true), (20, true), (15, false), (14, false), (13, false), (7, true), (4, false), (3, false)] else
  bif i == 1692 then [(21, false), (18, false), (23, true), (27, false), (22, true), (119, false), (15, false), (7, true), (3, false)] else
  []

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i.blt 1687 then databaseRLLRLRRLL i else databaseRLLRLRRLR i

noncomputable def databaseRLLRLRRRL (i : Nat) : Clause :=
  bif i == 1693 then [(23, true), (22, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1694 then [(113, true), (154, true), (131, false), (23, false), (27, false), (22, true), (26, false), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (4, false), (3, false)] else
  bif i == 1695 then [(179, true), (131, false), (23, false), (27, false), (22, true), (26, false), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 1696 then [(22, true), (26, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1697 then [(192, true), (179, true), (131, true), (27, true), (22, false), (26, false), (119, false), (15, false), (8, false)] else
  bif i == 1698 then [(192, true), (131, true), (27, true), (22, false), (26, false), (119, false), (15, false), (8, false)] else
  []

noncomputable def databaseRLLRLRRRR (i : Nat) : Clause :=
  bif i == 1699 then [(18, true), (89, true), (101, true), (25, false), (22, false), (14, false), (13, false), (8, false), (5, false)] else
  bif i == 1700 then [(131, true), (27, true), (22, false), (26, false), (119, false), (15, false), (14, false), (13, false), (8, false), (5, false)] else
  bif i == 1701 then [(192, true), (139, false), (22, false), (26, false), (119, false)] else
  bif i == 1702 then [(94, false), (76, false), (113, true), (7, true)] else
  bif i == 1703 then [(18, true), (113, true), (15, false), (14, false), (13, false), (7, true)] else
  bif i == 1704 then [(113, true), (22, false), (26, false), (15, false), (14, false), (13, false), (8, false), (7, true), (3, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i.blt 1699 then databaseRLLRLRRRL i else databaseRLLRLRRRR i

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1693 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1682 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1660 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLLL (i : Nat) : Clause :=
  bif i == 1705 then [(27, true), (139, true), (22, false), (26, false), (119, false), (15, false), (14, false), (13, false), (8, false), (5, false)] else
  bif i == 1706 then [(23, false), (27, false), (192, true), (22, false), (26, false), (20, true), (15, false), (14, false), (8, false), (6, false)] else
  bif i == 1707 then [(26, false), (15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1708 then [(22, true), (26, true), (20, true), (15, false), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1709 then [(27, true), (192, true), (22, false), (131, false), (119, false), (15, false), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  []

noncomputable def databaseRLLRRLLLR (i : Nat) : Clause :=
  bif i == 1710 then [(135, true), (18, true), (192, true), (22, false), (131, false), (20, true), (15, false), (14, false), (13, false), (4, false)] else
  bif i == 1711 then [(23, false), (192, true), (22, false), (131, false), (20, true), (15, false), (14, false), (13, false), (8, false), (4, false), (3, false)] else
  bif i == 1712 then [(192, true), (22, false), (131, false), (20, true), (15, false), (14, false), (13, false), (8, false), (6, false), (4, false), (3, false)] else
  bif i == 1713 then [(15, false), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1714 then [(119, true), (131, true), (91, false), (32, true), (15, true)] else
  bif i == 1715 then [(131, true), (91, false), (20, false), (26, false), (192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (3, false)] else
  []

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i.blt 1710 then databaseRLLRRLLLL i else databaseRLLRRLLLR i

noncomputable def databaseRLLRRLLRL (i : Nat) : Clause :=
  bif i == 1716 then [(91, false), (20, false), (26, false), (192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1717 then [(23, false), (91, true), (20, false), (26, false), (14, false), (13, false), (8, false), (3, false)] else
  bif i == 1718 then [(20, false), (26, false), (192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (5, false), (3, false)] else
  bif i == 1719 then [(26, false), (192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (5, false), (3, false)] else
  bif i == 1720 then [(139, true), (21, false), (23, false), (26, true)] else
  []

noncomputable def databaseRLLRRLLRR (i : Nat) : Clause :=
  bif i == 1721 then [(21, false), (18, true), (23, false), (94, false), (26, true), (146, true), (180, true), (22, true), (15, true), (14, false), (8, false), (5, false)] else
  bif i == 1722 then [(127, false), (20, false), (131, false), (192, true), (13, false), (6, false)] else
  bif i == 1723 then [(20, false), (192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (6, false), (5, false), (3, false)] else
  bif i == 1724 then [(192, true), (22, true), (15, true), (14, false), (13, false), (8, false), (6, false), (5, false), (3, false)] else
  bif i == 1725 then [(20, false), (26, false), (113, true), (22, true), (15, true), (14, false), (13, false), (8, false), (7, true), (4, false), (3, false)] else
  bif i == 1726 then [(18, true), (113, true), (86, false), (7, true)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i.blt 1721 then databaseRLLRRLLRL i else databaseRLLRRLLRR i

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1716 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRLL (i : Nat) : Clause :=
  bif i == 1727 then [(94, false), (21, false), (113, true), (15, true), (7, true)] else
  bif i == 1728 then [(21, false), (26, false), (113, true), (15, true), (13, false), (8, false), (7, true), (6, false)] else
  bif i == 1729 then [(112, true), (86, false), (13, false), (8, false), (7, true), (6, false)] else
  bif i == 1730 then [(26, false), (113, true), (22, true), (15, true), (14, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1731 then [(22, true), (14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLLRRLRLR (i : Nat) : Clause :=
  bif i == 1732 then [(119, true), (17, true), (91, false), (32, true), (20, false), (18, true), (23, false), (22, false), (15, true)] else
  bif i == 1733 then [(20, false), (23, false), (26, false), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  bif i == 1734 then [(23, false), (26, false), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  bif i == 1735 then [(91, true), (18, true), (119, true), (192, true), (22, false), (15, true), (13, false)] else
  bif i == 1736 then [(18, true), (119, true), (32, true), (20, false), (23, true), (192, true), (22, false), (15, true), (14, false), (13, false)] else
  bif i == 1737 then [(119, true), (32, true), (20, false), (23, true), (26, false), (192, true), (22, false), (15, true), (14, false), (13, false)] else
  []

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i.blt 1732 then databaseRLLRRLRLL i else databaseRLLRRLRLR i

noncomputable def databaseRLLRRLRRL (i : Nat) : Clause :=
  bif i == 1738 then [(20, false), (23, true), (26, false), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false)] else
  bif i == 1739 then [(26, false), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (4, false), (3, false)] else
  bif i == 1740 then [(119, true), (18, true), (23, false), (26, true), (192, true), (22, false), (15, true), (13, false)] else
  bif i == 1741 then [(135, true), (24, false), (158, true), (18, true), (23, false), (20, false), (136, true), (25, false), (22, false), (15, true), (13, false), (6, false)] else
  bif i == 1742 then [(23, false), (20, false), (26, true), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  bif i == 1743 then [(18, true), (119, true), (24, false), (20, false), (131, false), (192, true), (22, false), (15, true), (14, false), (13, false)] else
  []

noncomputable def databaseRLLRRLRRR (i : Nat) : Clause :=
  bif i == 1744 then [(20, false), (26, true), (192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (3, false)] else
  bif i == 1745 then [(21, false), (18, true), (23, false), (26, true), (25, false), (15, true)] else
  bif i == 1746 then [(23, false), (20, true), (26, true), (192, true), (22, false), (15, true), (13, false), (8, false), (4, false), (3, false)] else
  bif i == 1747 then [(192, true), (22, false), (15, true), (14, false), (13, false), (8, false), (6, false), (4, false), (3, false)] else
  bif i == 1748 then [(14, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1749 then [(114, true), (101, false), (91, false), (21, false), (20, false), (15, false), (56, false)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRLLRRLRRL i else databaseRLLRRLRRR i

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1738 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1727 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLLL (i : Nat) : Clause :=
  bif i == 1750 then [(131, true), (119, true), (20, false), (18, true), (23, false), (26, false), (22, true), (15, false), (56, false), (5, false)] else
  bif i == 1751 then [(139, true), (131, false), (21, false), (20, false), (23, false), (180, true), (15, false)] else
  bif i == 1752 then [(91, false), (114, true), (21, false), (20, false), (26, false), (15, false), (6, false)] else
  bif i == 1753 then [(119, true), (20, false), (18, true), (23, false), (26, false), (180, true), (22, true), (15, false), (13, false), (56, false), (6, false), (5, false)] else
  bif i == 1754 then [(20, false), (23, false), (26, false), (192, true), (22, true), (15, false), (13, false), (8, false), (56, false), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLLRRRLLR (i : Nat) : Clause :=
  bif i == 1755 then [(95, false), (114, true), (76, false), (7, true)] else
  bif i == 1756 then [(131, true), (95, true), (24, false), (136, true), (179, true), (21, false), (18, true), (23, false), (26, false)] else
  bif i == 1757 then [(23, false), (26, false), (192, true), (22, true), (15, false), (76, false), (13, false), (8, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1758 then [(26, false), (192, true), (22, true), (15, false), (76, false), (13, false), (8, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1759 then [(91, false), (114, true), (21, false), (121, true), (20, false), (15, false), (8, false), (56, false), (3, false)] else
  bif i == 1760 then [(20, false), (23, false), (26, true), (192, true), (22, true), (15, false), (13, false), (8, false), (56, false), (6, false), (3, false)] else
  []

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i.blt 1755 then databaseRLLRRRLLL i else databaseRLLRRRLLR i

noncomputable def databaseRLLRRRLRL (i : Nat) : Clause :=
  bif i == 1761 then [(23, false), (26, true), (192, true), (22, true), (15, false), (13, false), (8, false), (56, false), (6, false), (3, false)] else
  bif i == 1762 then [(192, true), (22, true), (15, false), (76, false), (13, false), (8, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1763 then [(20, false), (113, true), (15, false), (76, false), (13, false), (8, false), (7, true), (4, false)] else
  bif i == 1764 then [(23, false), (91, true), (113, true), (15, false), (76, false), (13, false), (8, false), (6, false), (4, false), (3, false)] else
  bif i == 1765 then [(11, true), (83, true), (76, false), (8, false), (6, false), (4, false)] else
  []

noncomputable def databaseRLLRRRLRR (i : Nat) : Clause :=
  bif i == 1766 then [(18, true), (11, false), (91, true), (15, false), (13, false)] else
  bif i == 1767 then [(21, false), (26, false), (11, false), (94, true), (15, false), (13, false), (6, false)] else
  bif i == 1768 then [(112, true), (76, false), (7, true)] else
  bif i == 1769 then [(119, true), (26, false), (18, true), (23, false), (20, false), (25, false), (22, false), (180, true), (15, false), (13, false), (8, false), (6, false)] else
  bif i == 1770 then [(26, false), (18, true), (23, false), (20, false), (22, false), (192, true), (15, false), (13, false), (8, false), (6, false)] else
  bif i == 1771 then [(21, false), (26, true), (18, true), (23, false), (82, false), (20, false), (25, false), (15, false), (56, false)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i.blt 1766 then databaseRLLRRRLRL i else databaseRLLRRRLRR i

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1761 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRLL (i : Nat) : Clause :=
  bif i == 1772 then [(114, true), (91, false), (121, true), (74, false), (20, false), (15, false), (8, false), (3, false)] else
  bif i == 1773 then [(191, true), (24, false), (119, false), (26, true), (20, false), (15, false)] else
  bif i == 1774 then [(23, false), (74, false), (20, false), (22, false), (192, true), (15, false), (13, false), (8, false), (56, false), (6, false), (3, false)] else
  bif i == 1775 then [(91, false), (21, false), (26, false), (23, true), (82, false), (20, false), (22, false), (15, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1776 then [(21, false), (18, true), (26, false), (23, true), (82, false), (20, false), (22, false), (15, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLLRRRRLR (i : Nat) : Clause :=
  bif i == 1777 then [(119, false), (26, false), (23, true), (20, false), (22, false), (192, true), (15, false), (13, false), (8, false), (6, false)] else
  bif i == 1778 then [(26, false), (23, true), (82, false), (20, false), (22, false), (192, true), (15, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1779 then [(91, false), (57, false), (21, false), (82, false), (76, false), (8, false), (6, false), (4, false)] else
  bif i == 1780 then [(20, false), (192, true), (15, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1781 then [(26, false), (18, true), (23, false), (20, true), (25, false), (128, true), (22, false), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1782 then [(21, false), (26, true), (23, false), (119, false), (25, false), (22, false), (146, true)] else
  []

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i.blt 1777 then databaseRLLRRRRLL i else databaseRLLRRRRLR i

noncomputable def databaseRLLRRRRRL (i : Nat) : Clause :=
  bif i == 1783 then [(23, false), (20, true), (22, false), (192, true), (76, false), (13, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1784 then [(192, true), (15, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1785 then [(22, true), (23, true), (11, false), (20, true), (94, true), (119, false), (15, false), (147, true), (13, false), (7, true), (6, false), (3, false)] else
  bif i == 1786 then [(15, false), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1787 then [(96, false), (76, false), (7, true)] else
  bif i == 1788 then [(91, false), (26, false), (21, false), (96, true), (15, true), (76, false), (8, false), (6, false), (4, false)] else
  []

noncomputable def databaseRLLRRRRRR (i : Nat) : Clause :=
  bif i == 1789 then [(26, false), (18, true), (23, false), (21, false), (20, false), (192, true), (15, true), (76, false), (13, false), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1790 then [(23, false), (21, false), (123, false), (20, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1791 then [(119, true), (22, true), (20, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1792 then [(22, true), (20, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1793 then [(26, false), (23, true), (119, true), (22, false), (20, false), (192, true), (96, true), (15, true), (76, false), (13, false), (8, false), (6, false), (4, false)] else
  bif i == 1794 then [(91, false), (131, false), (119, true), (96, true), (15, true)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i.blt 1789 then databaseRLLRRRRRL i else databaseRLLRRRRRR i

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  bif i.blt 1783 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  bif i.blt 1772 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  bif i.blt 1750 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  bif i.blt 1705 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i.blt 1615 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLLL (i : Nat) : Clause :=
  bif i == 1795 then [(119, true), (20, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1796 then [(26, false), (18, true), (23, false), (119, false), (22, false), (192, true), (15, true), (76, false), (13, false), (7, true)] else
  bif i == 1797 then [(23, false), (119, false), (22, false), (20, false), (192, true), (15, true), (76, false), (13, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1798 then [(20, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1799 then [(23, false), (192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRLLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(192, true), (13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1801 then [(22, true), (17, false), (23, true), (20, true), (113, true), (15, true), (147, true), (13, false), (8, false), (7, true), (6, false)] else
  bif i == 1802 then [(13, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1803 then [(91, true), (18, true), (21, false), (23, false), (15, false)] else
  bif i == 1804 then [(26, false), (18, true), (119, true), (22, true), (23, false), (20, false), (180, true), (15, false), (56, false), (6, false), (5, false)] else
  bif i == 1805 then [(18, true), (119, true), (22, true), (23, false), (20, false), (192, true), (15, false), (8, false), (56, false), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRLRLLLLLL i else databaseRLRLLLLLR i

noncomputable def databaseRLRLLLLRL (i : Nat) : Clause :=
  bif i == 1806 then [(191, true), (26, false), (18, false), (119, true), (22, true), (23, false), (20, false), (180, true), (15, false)] else
  bif i == 1807 then [(17, false), (10, true), (136, true), (102, true), (26, false), (23, false), (20, false), (13, true), (8, false), (4, false)] else
  bif i == 1808 then [(139, true), (161, true), (91, true), (102, true), (26, false), (119, true), (23, false), (20, false), (180, true), (15, false), (13, true), (8, false), (5, false), (4, false)] else
  bif i == 1809 then [(10, true), (79, false), (102, true), (26, false), (119, true), (6, false)] else
  bif i == 1810 then [(12, true), (114, true), (26, false), (135, false), (119, true), (20, false), (15, false), (13, true), (8, false), (6, false), (5, false)] else
  []

noncomputable def databaseRLRLLLLRR (i : Nat) : Clause :=
  bif i == 1811 then [(26, false), (18, false), (119, true), (22, true), (23, false), (20, false), (180, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1812 then [(119, true), (22, true), (23, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1813 then [(26, false), (91, true), (24, false), (119, false), (123, false), (23, false), (20, false), (192, true), (15, false)] else
  bif i == 1814 then [(22, true), (23, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1815 then [(114, true), (26, false), (88, false), (119, true), (10, true), (23, false), (20, false), (15, false), (13, true), (6, false)] else
  bif i == 1816 then [(26, false), (119, true), (10, true), (25, false), (22, false), (23, false), (20, false), (15, false), (13, true), (8, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i.blt 1811 then databaseRLRLLLLRL i else databaseRLRLLLLRR i

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1806 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRLL (i : Nat) : Clause :=
  bif i == 1817 then [(119, true), (10, true), (22, false), (23, false), (20, false), (192, true), (15, false), (13, true), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1818 then [(26, false), (119, false), (74, false), (22, false), (23, false), (20, false), (192, true), (15, false), (13, true), (8, false), (4, false)] else
  bif i == 1819 then [(91, false), (95, true), (102, true), (74, false), (20, false), (76, false), (8, false), (4, false)] else
  bif i == 1820 then [(135, true), (90, false), (19, false), (114, true), (25, false), (22, false), (23, false), (20, false), (15, false)] else
  bif i == 1821 then [(18, true), (91, true), (114, true), (131, false), (119, false), (22, false), (23, false), (20, false), (192, true), (15, false)] else
  []

noncomputable def databaseRLRLLLRLR (i : Nat) : Clause :=
  bif i == 1822 then [(114, true), (131, false), (119, false), (74, false), (22, false), (23, false), (20, false), (192, true), (15, false), (76, false), (8, false), (4, false)] else
  bif i == 1823 then [(23, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1824 then [(22, true), (114, true), (119, true), (26, false), (23, true), (20, false), (192, true), (15, false), (13, true), (6, false), (5, false)] else
  bif i == 1825 then [(114, true), (119, true), (26, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1826 then [(119, true), (26, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1827 then [(26, false), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i.blt 1822 then databaseRLRLLLRLL i else databaseRLRLLLRLR i

noncomputable def databaseRLRLLLRRL (i : Nat) : Clause :=
  bif i == 1828 then [(22, true), (21, false), (131, false), (23, true), (20, false), (192, true)] else
  bif i == 1829 then [(135, true), (67, true), (22, false), (21, false), (15, false), (8, false), (7, true), (6, false), (3, false)] else
  bif i == 1830 then [(18, true), (24, false), (32, false), (135, false), (80, true), (91, true), (22, false), (21, false), (131, false), (192, true), (13, true)] else
  bif i == 1831 then [(114, true), (74, false), (90, false), (21, false), (131, false), (23, true), (20, false), (192, true), (15, false), (13, true), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1832 then [(119, true), (20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRLLLRRR (i : Nat) : Clause :=
  bif i == 1833 then [(20, false), (192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1834 then [(25, false), (95, true), (21, false), (24, false), (123, false), (23, false), (119, false), (192, true)] else
  bif i == 1835 then [(22, true), (23, false), (20, true), (192, true), (15, false), (76, false), (7, true)] else
  bif i == 1836 then [(26, false), (23, false), (20, true), (192, true), (15, false), (76, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1837 then [(23, false), (20, true), (192, true), (15, false), (76, false), (8, false), (7, true), (6, false), (4, false), (3, false)] else
  bif i == 1838 then [(86, false), (88, false), (11, false), (101, true), (95, true), (13, true), (8, false), (5, false)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i.blt 1833 then databaseRLRLLLRRL i else databaseRLRLLLRRR i

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1828 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1817 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLLL (i : Nat) : Clause :=
  bif i == 1839 then [(192, true), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1840 then [(20, false), (113, true), (15, false), (76, false), (7, true), (6, false), (3, false)] else
  bif i == 1841 then [(21, false), (25, false), (23, false), (26, false), (11, false), (94, true), (6, false)] else
  bif i == 1842 then [(25, false), (22, true), (23, false), (26, false), (20, true), (11, false), (80, true), (94, true), (193, true), (13, true), (6, false), (5, false)] else
  bif i == 1843 then [(16, true), (136, true), (23, false), (11, false), (94, true), (5, false)] else
  []

noncomputable def databaseRLRLLRLLR (i : Nat) : Clause :=
  bif i == 1844 then [(135, true), (23, false), (89, true), (11, false), (15, false)] else
  bif i == 1845 then [(25, false), (23, false), (26, false), (20, true), (11, false), (80, true), (94, true), (15, false), (193, true), (13, true), (8, false), (6, false), (5, false), (4, false)] else
  bif i == 1846 then [(123, false), (128, true), (131, false), (23, false), (26, false), (20, true), (11, false), (94, true), (119, false), (147, true), (6, false), (5, false)] else
  bif i == 1847 then [(21, false), (24, false), (23, false), (26, false), (11, false), (94, true), (113, true), (15, false), (76, false), (6, false)] else
  bif i == 1848 then [(18, true), (136, true), (23, false), (11, false), (91, true), (15, false), (5, false)] else
  bif i == 1849 then [(133, true), (18, false), (16, false), (161, true), (24, false), (22, false), (41, true), (83, true), (15, false), (76, false), (8, false), (6, false)] else
  []

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i.blt 1844 then databaseRLRLLRLLL i else databaseRLRLLRLLR i

noncomputable def databaseRLRLLRLRL (i : Nat) : Clause :=
  bif i == 1850 then [(23, false), (26, false), (20, true), (41, true), (94, true), (113, true), (15, false), (193, true), (13, true), (8, false), (6, false), (5, false), (4, false)] else
  bif i == 1851 then [(22, true), (25, false), (23, true), (26, false), (20, true), (11, false), (94, true), (113, true), (193, true), (7, true), (6, false), (4, false)] else
  bif i == 1852 then [(17, false), (22, false), (11, false), (113, true), (13, true), (8, false), (5, false)] else
  bif i == 1853 then [(25, false), (23, true), (26, false), (20, true), (113, true), (15, false), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1854 then [(22, true), (131, false), (23, true), (26, false), (20, true), (11, false), (113, true), (15, false), (147, true), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLRLLRLRR (i : Nat) : Clause :=
  bif i == 1855 then [(26, false), (15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1856 then [(22, true), (23, false), (131, false), (20, true), (11, false), (94, true), (113, true), (15, false), (147, true), (76, false), (56, false), (5, false)] else
  bif i == 1857 then [(25, false), (27, true), (16, false), (18, false), (19, false), (22, false), (131, false), (11, false), (15, false), (193, true), (8, false), (4, false)] else
  bif i == 1858 then [(23, false), (26, true), (20, true), (41, true), (94, true), (113, true), (15, false), (193, true), (13, true), (8, false), (56, false), (6, false), (5, false), (4, false)] else
  bif i == 1859 then [(22, true), (23, true), (26, true), (20, true), (91, true), (119, false), (15, false), (193, true), (7, true), (3, false)] else
  bif i == 1860 then [(25, false), (16, false), (18, false), (19, false), (22, false), (127, false), (131, false), (11, false), (15, false), (193, true), (8, false), (4, false)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i.blt 1855 then databaseRLRLLRLRL i else databaseRLRLLRLRR i

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1850 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRLL (i : Nat) : Clause :=
  bif i == 1861 then [(15, false), (8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1862 then [(83, false), (135, false), (18, true), (25, false), (94, false), (23, false), (86, false)] else
  bif i == 1863 then [(91, false), (135, false), (26, false), (15, true), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1864 then [(91, true), (18, true), (25, false), (22, true), (146, true), (20, false), (26, false), (23, false)] else
  bif i == 1865 then [(135, true), (25, false), (26, false)] else
  []

noncomputable def databaseRLRLLRRLR (i : Nat) : Clause :=
  bif i == 1866 then [(83, false), (21, false), (20, false), (26, false), (15, true), (13, true), (8, false), (4, false)] else
  bif i == 1867 then [(119, true), (30, false), (155, true), (136, true), (131, true)] else
  bif i == 1868 then [(21, false), (131, true), (18, false), (25, false), (20, false), (26, false), (15, true), (13, true), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1869 then [(119, false), (91, true), (25, false), (22, true), (192, true), (94, false), (20, false), (26, false), (23, false), (13, true), (6, false)] else
  bif i == 1870 then [(25, false), (22, true), (20, false), (26, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1871 then [(21, false), (88, false), (20, false), (26, false), (23, false), (15, true), (96, true), (13, true), (8, false), (6, false), (4, false)] else
  []

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i.blt 1866 then databaseRLRLLRRLL i else databaseRLRLLRRLR i

noncomputable def databaseRLRLLRRRL (i : Nat) : Clause :=
  bif i == 1872 then [(119, false), (25, true), (22, true), (192, true), (20, false)] else
  bif i == 1873 then [(22, true), (20, false), (26, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1874 then [(18, true), (91, true), (22, false), (192, true), (94, false), (20, false), (26, false), (23, false), (86, false), (13, true), (8, false), (6, false), (4, false)] else
  bif i == 1875 then [(21, false), (22, false), (20, false), (26, false), (23, false), (15, true), (96, true), (13, true), (8, false), (6, false), (4, false)] else
  bif i == 1876 then [(20, false), (26, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1877 then [(21, false), (95, true), (102, true), (25, false), (26, false), (23, false), (15, true), (76, false), (8, false), (6, false), (4, false)] else
  []

noncomputable def databaseRLRLLRRRR (i : Nat) : Clause :=
  bif i == 1878 then [(25, false), (26, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1879 then [(83, false), (127, false), (21, false), (131, false), (23, false), (86, false)] else
  bif i == 1880 then [(127, false), (21, false), (131, false), (26, false), (23, false), (15, true), (76, false), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1881 then [(21, false), (25, true), (119, false), (26, false), (23, false), (15, true), (76, false), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1882 then [(22, true), (120, false), (23, false), (86, false), (76, false), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1883 then [(26, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i.blt 1878 then databaseRLRLLRRRL i else databaseRLRLLRRRR i

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1861 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1839 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLLL (i : Nat) : Clause :=
  bif i == 1884 then [(21, false), (20, false), (26, true), (23, false), (15, true), (76, false), (8, false), (7, true), (4, false)] else
  bif i == 1885 then [(22, true), (119, false), (20, false), (131, false), (23, false), (15, true), (76, false), (7, true)] else
  bif i == 1886 then [(83, false), (25, false), (22, false), (119, false), (94, false), (15, true)] else
  bif i == 1887 then [(135, false), (90, false), (11, false), (80, true), (22, false), (119, false), (20, false), (131, false), (15, true), (13, true), (8, false), (7, true), (5, false), (4, false)] else
  bif i == 1888 then [(18, true), (17, true), (28, false), (25, false), (22, false), (15, true), (96, true)] else
  []

noncomputable def databaseRLRLRLLLR (i : Nat) : Clause :=
  bif i == 1889 then [(135, true), (11, false), (80, true), (25, false), (22, false), (21, true), (192, true), (23, false), (15, true), (96, true), (13, true), (6, false), (5, false), (4, false)] else
  bif i == 1890 then [(25, false), (20, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1891 then [(20, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1892 then [(127, false), (139, false), (21, false), (131, false), (23, false), (86, false), (76, false), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1893 then [(21, false), (119, false), (26, true), (23, false), (86, false), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1894 then [(94, false), (25, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  []

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i.blt 1889 then databaseRLRLRLLLL i else databaseRLRLRLLLR i

noncomputable def databaseRLRLRLLRL (i : Nat) : Clause :=
  bif i == 1895 then [(25, false), (23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1896 then [(23, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1897 then [(20, false), (21, false), (22, true), (23, true), (15, true), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1898 then [(21, false), (22, true), (23, true), (15, true), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1899 then [(22, true), (23, true), (15, true), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  []

noncomputable def databaseRLRLRLLRR (i : Nat) : Clause :=
  bif i == 1900 then [(26, false), (20, false), (21, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1901 then [(83, false), (119, true), (131, false), (90, false), (94, false), (15, true)] else
  bif i == 1902 then [(191, true), (131, false), (20, false), (21, false), (23, true)] else
  bif i == 1903 then [(20, false), (21, false), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1904 then [(94, false), (26, false), (119, false), (21, false), (23, true), (15, true), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1905 then [(26, false), (119, false), (21, false), (23, true), (15, true), (76, false), (8, false), (44, false), (7, true), (6, false), (4, false)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i.blt 1900 then databaseRLRLRLLRL i else databaseRLRLRLLRR i

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1895 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRLL (i : Nat) : Clause :=
  bif i == 1906 then [(94, false), (131, false), (91, true), (127, false), (22, false), (76, false), (8, false), (7, true), (6, false), (4, false)] else
  bif i == 1907 then [(192, true), (19, false), (16, false), (131, false), (127, false), (22, false)] else
  bif i == 1908 then [(21, false), (15, true), (13, true), (8, false), (44, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1909 then [(94, false), (26, false), (21, true), (15, true), (13, true), (8, false), (7, true), (6, false), (5, false), (4, false)] else
  bif i == 1910 then [(94, true), (21, true), (22, false), (123, false), (15, true), (13, true), (8, false), (6, false), (5, false), (4, false)] else
  []

noncomputable def databaseRLRLRLRLR (i : Nat) : Clause :=
  bif i == 1911 then [(8, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1912 then [(114, true), (20, false), (94, false), (15, false), (60, false), (5, false)] else
  bif i == 1913 then [(22, true), (94, false), (26, false), (76, false), (21, false), (23, false), (15, false), (60, false), (7, true), (5, false)] else
  bif i == 1914 then [(20, false), (22, false), (192, true), (94, false), (26, false), (13, false), (21, false), (23, false), (15, false), (60, false), (6, false), (5, false)] else
  bif i == 1915 then [(94, false), (26, false), (76, false), (13, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false)] else
  bif i == 1916 then [(114, true), (20, false), (11, true), (15, false), (60, false), (5, false)] else
  []

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i.blt 1911 then databaseRLRLRLRLL i else databaseRLRLRLRLR i

noncomputable def databaseRLRLRLRRL (i : Nat) : Clause :=
  bif i == 1917 then [(22, true), (18, false), (11, true), (26, false), (76, false), (23, false), (15, false), (60, false), (7, true), (5, false)] else
  bif i == 1918 then [(26, false), (76, false), (13, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false)] else
  bif i == 1919 then [(94, false), (26, true), (76, false), (21, false), (23, false), (15, false), (60, false), (7, true), (5, false)] else
  bif i == 1920 then [(20, false), (123, false), (94, true), (114, true), (131, false), (76, false), (13, false), (21, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1921 then [(22, true), (76, false), (13, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1922 then [(20, false), (76, false), (13, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRLRLRRR (i : Nat) : Clause :=
  bif i == 1923 then [(192, true), (119, false), (22, false), (26, true), (21, false), (23, false)] else
  bif i == 1924 then [(76, false), (13, false), (21, false), (23, false), (15, false), (8, true), (44, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1925 then [(191, true), (20, false), (22, true), (76, true), (21, false), (23, false), (15, false)] else
  bif i == 1926 then [(20, false), (22, true), (76, true), (21, false), (23, false), (15, false), (57, false), (44, false), (6, false), (5, false)] else
  bif i == 1927 then [(192, true), (95, true), (119, false), (22, true), (135, false), (21, false), (23, false)] else
  bif i == 1928 then [(113, true), (18, false), (21, false), (23, false), (15, false), (60, false), (44, false), (6, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i.blt 1923 then databaseRLRLRLRRL i else databaseRLRLRLRRR i

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1917 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1906 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLLL (i : Nat) : Clause :=
  bif i == 1929 then [(22, true), (76, true), (21, false), (23, false), (15, false), (57, false), (44, false), (6, false), (5, false)] else
  bif i == 1930 then [(20, false), (95, true), (90, false), (22, false), (76, true), (21, false), (23, false), (15, false)] else
  bif i == 1931 then [(76, true), (21, false), (23, false), (15, false), (57, false), (44, false), (6, false), (5, false)] else
  bif i == 1932 then [(94, false), (22, true), (5, false), (76, false), (21, false), (23, false), (15, false), (60, false), (7, true)] else
  bif i == 1933 then [(26, false), (16, false), (22, true), (76, false), (21, false), (23, false), (15, false), (60, false), (7, true), (6, false), (5, false)] else
  []

noncomputable def databaseRLRLRRLLR (i : Nat) : Clause :=
  bif i == 1934 then [(79, true), (16, false), (20, false), (18, false), (13, true), (76, false)] else
  bif i == 1935 then [(20, false), (22, true), (13, true), (76, false), (21, false), (23, false), (15, false), (60, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1936 then [(22, true), (13, true), (76, false), (21, false), (23, false), (15, false), (60, false), (44, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1937 then [(94, false), (74, false), (76, false), (15, false), (8, true), (7, true), (6, false), (3, false)] else
  bif i == 1938 then [(20, false), (22, false), (13, true), (76, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1939 then [(94, false), (22, false), (13, true), (76, false), (21, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i.blt 1934 then databaseRLRLRRLLL i else databaseRLRLRRLLR i

noncomputable def databaseRLRLRRLRL (i : Nat) : Clause :=
  bif i == 1940 then [(21, false), (23, false), (15, false), (8, true), (44, false), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1941 then [(94, false), (114, true), (22, true), (76, false), (23, false), (15, false), (60, false), (7, true), (5, false)] else
  bif i == 1942 then [(20, false), (22, true), (76, false), (119, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1943 then [(113, true), (76, false), (15, false), (8, true), (7, true), (6, false), (3, false)] else
  bif i == 1944 then [(22, true), (76, false), (119, false), (23, false), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRLRRLRR (i : Nat) : Clause :=
  bif i == 1945 then [(26, false), (94, true), (20, false), (22, false), (192, true), (119, false), (23, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 1946 then [(123, true), (26, true), (94, true), (20, false), (192, true), (119, false), (23, false), (15, false), (60, false), (5, false)] else
  bif i == 1947 then [(20, false), (76, false), (23, false), (15, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1948 then [(76, false), (23, false), (15, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1949 then [(20, false), (22, true), (76, true), (119, false), (23, false), (15, false), (8, true), (7, true), (5, false), (4, false)] else
  bif i == 1950 then [(22, true), (76, true), (21, true), (23, false), (15, false), (8, true), (7, true), (5, false), (4, false)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i.blt 1945 then databaseRLRLRRLRL i else databaseRLRLRRLRR i

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1940 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRLL (i : Nat) : Clause :=
  bif i == 1951 then [(23, false), (15, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1952 then [(22, true), (192, true), (23, true), (15, false), (60, false), (6, false), (5, false)] else
  bif i == 1953 then [(26, false), (119, true), (16, false), (10, true), (21, false), (76, false), (15, false), (8, true), (7, true), (6, false), (3, false)] else
  bif i == 1954 then [(114, true), (16, false), (100, false), (20, false), (21, false), (15, false), (57, false), (5, false)] else
  bif i == 1955 then [(20, false), (21, false), (76, false), (23, true), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRLRRRLR (i : Nat) : Clause :=
  bif i == 1956 then [(94, false), (114, true), (76, false), (15, false), (8, true), (7, true), (6, false), (3, false)] else
  bif i == 1957 then [(26, false), (91, true), (80, true), (24, false), (119, false), (21, false), (22, false), (192, true), (123, false), (15, false)] else
  bif i == 1958 then [(21, false), (76, false), (23, true), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1959 then [(76, false), (23, true), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1960 then [(113, true), (20, false), (76, true), (15, false), (60, false), (5, false)] else
  bif i == 1961 then [(20, false), (21, false), (76, true), (23, true), (15, false), (60, false), (8, true), (6, false), (5, false)] else
  []

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i.blt 1956 then databaseRLRLRRRLL i else databaseRLRLRRRLR i

noncomputable def databaseRLRLRRRRL (i : Nat) : Clause :=
  bif i == 1962 then [(22, true), (95, true), (20, true), (21, false), (135, false), (18, false), (13, false), (14, false), (23, true), (15, false), (147, true), (7, true), (3, false)] else
  bif i == 1963 then [(21, false), (23, true), (15, false), (8, true), (7, true), (6, false), (5, false), (3, false)] else
  bif i == 1964 then [(20, false), (119, false), (76, true), (23, true), (15, false), (60, false), (6, false), (5, false)] else
  bif i == 1965 then [(15, false), (6, false), (5, false), (4, false), (3, false)] else
  bif i == 1966 then [(114, true), (90, false), (21, false), (94, false), (76, false), (15, true), (57, false), (7, true)] else
  bif i == 1967 then [(21, false), (22, true), (20, false), (23, false), (76, false), (15, true), (57, false), (7, true)] else
  []

noncomputable def databaseRLRLRRRRR (i : Nat) : Clause :=
  bif i == 1968 then [(22, true), (20, false), (23, false), (76, false), (15, true), (57, false), (7, true), (6, false)] else
  bif i == 1969 then [(18, true), (26, false), (21, false), (25, false), (22, false), (20, false), (23, false), (76, false), (15, true), (102, true)] else
  bif i == 1970 then [(17, false), (13, false), (18, false), (26, false), (21, false), (22, false), (80, true), (192, true), (94, false), (20, false), (23, false)] else
  bif i == 1971 then [(91, false), (18, false), (131, true), (135, false), (136, true), (179, true), (21, false), (22, false), (192, true), (20, false), (23, false), (15, true), (96, true)] else
  bif i == 1972 then [(21, false), (22, false), (20, false), (23, false), (76, false), (15, true), (57, false), (7, true)] else
  bif i == 1973 then [(114, true), (94, false), (76, false), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRLRLRRRRL i else databaseRLRLRRRRR i

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  bif i.blt 1962 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  bif i.blt 1951 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  bif i.blt 1929 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  bif i.blt 1884 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLLL (i : Nat) : Clause :=
  bif i == 1974 then [(20, false), (23, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1975 then [(192, true), (18, false), (95, true), (22, true), (21, false), (119, false), (23, false)] else
  bif i == 1976 then [(22, true), (21, false), (23, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1977 then [(192, true), (22, false), (21, false), (119, false), (23, false), (76, false), (86, false), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1978 then [(21, false), (23, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLRRLLLLR (i : Nat) : Clause :=
  bif i == 1979 then [(22, true), (17, false), (120, false), (23, false), (66, false), (5, false)] else
  bif i == 1980 then [(192, true), (18, false), (120, false), (23, false)] else
  bif i == 1981 then [(113, true), (76, false), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1982 then [(23, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1983 then [(82, false), (27, false), (88, false), (24, false), (22, false), (179, true), (90, false), (94, false), (21, false), (15, true), (57, false), (3, false)] else
  bif i == 1984 then [(20, false), (21, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  []

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  bif i.blt 1979 then databaseRLRRLLLLL i else databaseRLRRLLLLR i

noncomputable def databaseRLRRLLLRL (i : Nat) : Clause :=
  bif i == 1985 then [(21, false), (76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1986 then [(76, false), (15, true), (8, true), (44, false), (7, true), (6, false), (3, false)] else
  bif i == 1987 then [(114, true), (20, false), (21, false), (15, true), (57, false)] else
  bif i == 1988 then [(20, false), (21, false), (23, false), (76, true), (15, true), (57, false), (6, false)] else
  bif i == 1989 then [(113, true), (21, false), (76, true), (15, true), (57, false), (7, true)] else
  []

noncomputable def databaseRLRRLLLRR (i : Nat) : Clause :=
  bif i == 1990 then [(21, false), (23, false), (76, true), (15, true), (57, false), (7, true), (6, false)] else
  bif i == 1991 then [(20, false), (114, true), (119, false), (23, false), (18, false), (14, false), (15, true), (8, true), (7, true), (6, false), (4, false)] else
  bif i == 1992 then [(113, true), (76, true), (86, false), (57, false), (7, true)] else
  bif i == 1993 then [(23, false), (76, true), (15, true), (8, true), (7, true), (6, false), (4, false)] else
  bif i == 1994 then [(20, false), (21, false), (23, true), (18, false), (15, true), (57, false)] else
  bif i == 1995 then [(119, false), (121, false), (192, true), (135, false), (18, false), (14, false)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i.blt 1990 then databaseRLRRLLLRL i else databaseRLRRLLLRR i

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1985 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRLL (i : Nat) : Clause :=
  bif i == 1996 then [(6, false), (5, false), (4, false), (3, false)] else
  bif i == 1997 then [(91, false), (54, true), (20, false), (21, false), (8, false), (23, false), (76, false), (15, false), (60, false), (7, true), (5, false), (4, false)] else
  bif i == 1998 then [(22, true), (18, false), (54, true), (20, false), (21, false), (23, false), (76, false), (15, false), (60, false), (7, true), (5, false)] else
  bif i == 1999 then [(54, true), (20, false), (21, false), (8, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2000 then [(20, false), (21, false), (8, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLLRLR (i : Nat) : Clause :=
  bif i == 2001 then [(54, true), (20, true), (21, false), (8, false), (23, false), (76, false), (15, false), (66, false), (7, true), (3, false)] else
  bif i == 2002 then [(21, false), (8, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2003 then [(22, true), (82, false), (20, false), (119, false), (8, false), (23, false), (76, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 2004 then [(18, true), (82, false), (20, false), (119, false), (8, false), (23, false), (76, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 2005 then [(82, false), (20, false), (119, false), (8, false), (23, false), (76, false), (15, false), (60, false), (5, false), (4, false), (3, false)] else
  bif i == 2006 then [(20, false), (8, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i.blt 2001 then databaseRLRRLLRLL i else databaseRLRRLLRLR i

noncomputable def databaseRLRRLLRRL (i : Nat) : Clause :=
  bif i == 2007 then [(192, true), (75, true), (120, false), (20, true), (23, false), (76, false), (15, false), (7, true), (4, false)] else
  bif i == 2008 then [(113, true), (76, false), (7, true), (52, false)] else
  bif i == 2009 then [(21, false), (139, true), (179, true), (101, true), (20, false), (23, false), (180, true), (15, false), (5, false), (4, false)] else
  bif i == 2010 then [(20, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2011 then [(21, false), (23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2012 then [(23, false), (76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLLRRR (i : Nat) : Clause :=
  bif i == 2013 then [(22, true), (8, false), (21, false), (20, false), (23, true), (192, true), (76, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 2014 then [(114, true), (74, false), (8, false), (90, false), (20, false), (76, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 2015 then [(8, false), (21, false), (20, false), (23, true), (192, true), (76, false), (15, false), (60, false), (5, false), (4, false)] else
  bif i == 2016 then [(21, false), (20, false), (23, true), (76, false), (15, false), (7, true), (52, false), (5, false), (4, false)] else
  bif i == 2017 then [(20, false), (23, true), (76, false), (15, false), (7, true), (52, false), (5, false), (4, false)] else
  bif i == 2018 then [(54, true), (101, true), (24, false), (22, false), (21, false), (119, false), (123, false), (192, true), (76, false), (15, false), (3, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i.blt 2013 then databaseRLRRLLRRL i else databaseRLRRLLRRR i

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2007 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1996 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLLL (i : Nat) : Clause :=
  bif i == 2019 then [(76, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2020 then [(20, false), (61, false), (23, false), (135, false), (15, false), (5, false), (4, false)] else
  bif i == 2021 then [(23, false), (15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2022 then [(22, true), (90, false), (21, false), (192, true), (20, false), (23, true), (18, false), (15, false), (60, false), (5, false)] else
  bif i == 2023 then [(20, false), (23, true), (76, true), (15, false), (60, false), (5, false)] else
  []

noncomputable def databaseRLRRLRLLR (i : Nat) : Clause :=
  bif i == 2024 then [(15, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2025 then [(22, true), (21, false), (76, false), (20, false), (23, false), (15, true), (66, false), (7, true), (4, false)] else
  bif i == 2026 then [(21, false), (76, false), (20, false), (23, false), (15, true), (66, false), (7, true), (4, false), (3, false)] else
  bif i == 2027 then [(22, true), (119, false), (76, false), (20, false), (23, false), (15, true), (66, false), (7, true)] else
  bif i == 2028 then [(114, true), (76, false), (94, false), (7, true), (52, false)] else
  bif i == 2029 then [(76, false), (20, false), (23, false), (15, true), (7, true), (52, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRLRRLRLLL i else databaseRLRRLRLLR i

noncomputable def databaseRLRRLRLRL (i : Nat) : Clause :=
  bif i == 2030 then [(20, false), (23, false), (15, true), (7, true), (52, false), (4, false), (3, false)] else
  bif i == 2031 then [(22, true), (21, false), (76, false), (119, false), (23, false), (86, false), (7, true), (52, false)] else
  bif i == 2032 then [(21, false), (76, false), (119, false), (23, false), (86, false), (7, true), (52, false)] else
  bif i == 2033 then [(76, false), (20, true), (23, false), (15, true), (7, true), (52, false)] else
  bif i == 2034 then [(23, false), (15, true), (7, true), (52, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLRLRR (i : Nat) : Clause :=
  bif i == 2035 then [(54, true), (18, true), (24, false), (22, false), (119, true), (76, false), (192, true), (20, false), (15, true), (102, true), (4, false)] else
  bif i == 2036 then [(76, false), (20, false), (15, true), (7, true), (52, false), (4, false), (3, false)] else
  bif i == 2037 then [(22, true), (8, false), (21, false), (13, false), (14, false), (192, true), (20, false), (23, true), (15, true), (5, false), (3, false)] else
  bif i == 2038 then [(20, false), (7, true), (5, false), (4, false), (3, false)] else
  bif i == 2039 then [(76, false), (20, true), (23, true), (15, true), (7, true), (52, false)] else
  bif i == 2040 then [(7, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i.blt 2035 then databaseRLRRLRLRL i else databaseRLRRLRLRR i

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2030 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRLL (i : Nat) : Clause :=
  bif i == 2041 then [(114, true), (94, false), (20, false), (15, false), (7, false), (52, false), (5, false), (3, false)] else
  bif i == 2042 then [(22, true), (124, true), (26, false), (131, true), (136, true), (179, true), (18, true), (119, true), (21, false), (23, false), (20, false), (15, false), (7, false), (5, false), (3, false)] else
  bif i == 2043 then [(54, true), (22, false), (25, false), (26, false), (136, true), (179, true), (21, false), (23, false), (20, false), (15, false), (3, false)] else
  bif i == 2044 then [(18, true), (119, true), (21, false), (180, true), (23, false), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2045 then [(54, true), (16, false), (114, true), (18, false), (119, true), (21, false), (76, false), (20, false), (15, false), (7, false), (3, false)] else
  []

noncomputable def databaseRLRRLRRLR (i : Nat) : Clause :=
  bif i == 2046 then [(114, true), (18, false), (119, true), (21, false), (23, false), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2047 then [(11, false), (25, false), (134, true), (22, false), (179, true), (55, true), (18, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2048 then [(119, true), (21, false), (180, true), (23, false), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2049 then [(145, true), (119, false), (21, false), (180, true), (23, false), (20, false), (15, false)] else
  bif i == 2050 then [(21, false), (192, true), (23, false), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2051 then [(114, true), (18, true), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i.blt 2046 then databaseRLRRLRRLL i else databaseRLRRLRRLR i

noncomputable def databaseRLRRLRRRL (i : Nat) : Clause :=
  bif i == 2052 then [(191, true), (119, false), (192, true), (20, false), (15, false)] else
  bif i == 2053 then [(22, true), (135, false), (91, true), (119, false), (192, true), (23, false), (20, false), (15, false)] else
  bif i == 2054 then [(8, false), (74, false), (22, false), (18, false), (119, false), (192, true), (23, false), (76, false), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2055 then [(192, true), (23, false), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2056 then [(9, false), (18, false), (21, false), (83, true), (76, false), (15, false), (7, false), (5, false), (3, false)] else
  bif i == 2057 then [(17, false), (191, true), (119, false)] else
  []

noncomputable def databaseRLRRLRRRR (i : Nat) : Clause :=
  bif i == 2058 then [(54, true), (113, true), (76, false), (20, false), (15, false), (7, false), (5, false), (3, false)] else
  bif i == 2059 then [(113, true), (76, false), (20, false), (15, false), (7, false), (52, false), (5, false), (3, false)] else
  bif i == 2060 then [(18, true), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2061 then [(114, true), (54, true), (119, true), (18, false), (76, false), (20, false), (15, false), (7, false), (52, false), (5, false), (3, false)] else
  bif i == 2062 then [(191, true), (21, false), (18, false), (23, true), (20, false)] else
  bif i == 2063 then [(119, true), (76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i.blt 2058 then databaseRLRRLRRRL i else databaseRLRRLRRRR i

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 2052 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 2041 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 2019 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLLL (i : Nat) : Clause :=
  bif i == 2064 then [(76, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2065 then [(23, false), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2066 then [(119, true), (20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2067 then [(20, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2068 then [(54, true), (91, false), (21, false), (114, true), (192, true), (23, false), (76, false), (119, false), (15, false), (7, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRRRLLLR (i : Nat) : Clause :=
  bif i == 2069 then [(21, false), (114, true), (192, true), (18, true), (23, false), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2070 then [(120, false), (192, true), (18, true), (20, true), (4, false)] else
  bif i == 2071 then [(191, true), (20, true)] else
  bif i == 2072 then [(192, true), (18, true), (23, false), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2073 then [(21, false), (113, true), (18, true), (23, false), (15, false)] else
  bif i == 2074 then [(54, true), (101, true), (90, false), (76, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i.blt 2069 then databaseRLRRRLLLL i else databaseRLRRRLLLR i

noncomputable def databaseRLRRRLLRL (i : Nat) : Clause :=
  bif i == 2075 then [(18, true), (23, false), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2076 then [(54, true), (21, false), (192, true), (18, false), (23, false), (76, false), (102, true), (119, false), (15, false), (7, false), (5, false), (3, false)] else
  bif i == 2077 then [(192, true), (18, false), (23, false), (76, false), (20, true), (15, false), (7, false), (52, false), (5, false), (3, false)] else
  bif i == 2078 then [(9, true), (113, true), (18, false), (23, false), (76, false), (15, false), (52, false), (3, false)] else
  bif i == 2079 then [(23, false), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRLLRR (i : Nat) : Clause :=
  bif i == 2080 then [(54, true), (29, false), (22, false), (21, false), (192, true), (123, false), (119, false), (15, false), (3, false)] else
  bif i == 2081 then [(94, true), (80, true), (24, false), (22, false), (21, false), (192, true), (18, true), (123, false), (119, false), (15, false)] else
  bif i == 2082 then [(192, true), (18, true), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2083 then [(18, true), (76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2084 then [(192, true), (18, false), (23, true), (20, true), (15, false)] else
  bif i == 2085 then [(21, false), (113, true), (18, false), (23, true), (76, false), (119, false), (15, false), (7, false), (52, false), (5, false), (3, false)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i.blt 2080 then databaseRLRRRLLRL i else databaseRLRRRLLRR i

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 2075 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRLL (i : Nat) : Clause :=
  bif i == 2086 then [(54, true), (125, true), (113, true), (18, false), (23, true), (76, false), (5, false), (4, false), (3, false)] else
  bif i == 2087 then [(76, false), (15, false), (5, false), (4, false), (3, false)] else
  bif i == 2088 then [(192, true), (135, false), (18, false), (13, false), (14, false), (20, true), (15, false), (52, false), (3, false)] else
  bif i == 2089 then [(8, true), (113, true), (7, false), (52, false), (5, false), (3, false)] else
  bif i == 2090 then [(54, false), (113, true), (76, true), (15, false), (7, false), (52, false), (4, false)] else
  []

noncomputable def databaseRLRRRLRLR (i : Nat) : Clause :=
  bif i == 2091 then [(15, false), (5, false), (4, false), (3, false)] else
  bif i == 2092 then [(87, false), (2, false), (21, false), (74, false), (96, true), (8, false), (9, false), (23, false), (20, false), (192, true), (18, true), (15, true), (5, false)] else
  bif i == 2093 then [(66, true), (21, false), (54, true), (23, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2094 then [(102, true), (11, true), (82, false), (8, false), (20, false), (90, false), (15, true), (7, false), (4, false)] else
  bif i == 2095 then [(54, true), (23, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2096 then [(82, false), (21, false), (66, false), (23, false), (18, true), (15, true)] else
  []

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i.blt 2091 then databaseRLRRRLRLL i else databaseRLRRRLRLR i

noncomputable def databaseRLRRRLRRL (i : Nat) : Clause :=
  bif i == 2097 then [(87, false), (11, false), (21, false), (66, false), (23, false), (18, true), (5, false)] else
  bif i == 2098 then [(21, false), (66, false), (23, false), (20, false), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2099 then [(82, false), (119, false), (66, false), (88, false), (86, false)] else
  bif i == 2100 then [(87, false), (119, false), (66, false), (88, false)] else
  bif i == 2101 then [(23, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2102 then [(66, true), (82, false), (21, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRLRRR (i : Nat) : Clause :=
  bif i == 2103 then [(82, false), (21, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2104 then [(8, false), (66, false), (10, false), (11, false), (79, true), (21, false), (23, true), (20, false), (192, true), (18, true), (15, true), (7, false), (5, false), (4, false)] else
  bif i == 2105 then [(21, false), (20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2106 then [(82, false), (102, true), (119, false), (20, false), (88, false), (5, false), (4, false), (3, false)] else
  bif i == 2107 then [(20, false), (192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2108 then [(23, false), (75, true), (91, true), (21, false), (20, true), (192, true), (18, true), (5, false), (3, false)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i.blt 2103 then databaseRLRRRLRRL i else databaseRLRRRLRRR i

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 2097 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 2086 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLLL (i : Nat) : Clause :=
  bif i == 2109 then [(192, true), (18, true), (5, false), (4, false), (3, false)] else
  bif i == 2110 then [(18, true), (5, false), (4, false), (3, false)] else
  bif i == 2111 then [(66, true), (23, false), (21, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2112 then [(82, false), (135, false), (66, false), (23, false), (21, false), (20, false), (18, false), (15, true), (4, false)] else
  bif i == 2113 then [(114, true), (9, true), (10, false), (79, true), (66, false), (21, false), (20, false), (15, true), (7, false), (4, false)] else
  []

noncomputable def databaseRLRRRRLLR (i : Nat) : Clause :=
  bif i == 2114 then [(135, false), (23, false), (21, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2115 then [(23, false), (21, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2116 then [(56, true), (21, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2117 then [(21, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2118 then [(102, true), (66, true), (23, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2119 then [(66, true), (23, false), (20, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i.blt 2114 then databaseRLRRRRLLL i else databaseRLRRRRLLR i

noncomputable def databaseRLRRRRLRL (i : Nat) : Clause :=
  bif i == 2120 then [(82, false), (66, false), (23, false), (119, false), (94, false), (18, false), (15, true)] else
  bif i == 2121 then [(114, true), (23, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2122 then [(23, false), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2123 then [(66, true), (20, false), (5, false), (4, false), (3, false)] else
  bif i == 2124 then [(20, false), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRRLRR (i : Nat) : Clause :=
  bif i == 2125 then [(90, false), (21, false), (13, true), (56, true), (114, true), (15, true), (3, false)] else
  bif i == 2126 then [(192, true), (25, true), (21, false), (23, false), (95, true), (119, false), (18, false)] else
  bif i == 2127 then [(101, true), (13, true), (11, true), (8, false), (74, false), (15, true)] else
  bif i == 2128 then [(23, false), (11, true), (56, true), (20, true), (18, false), (15, true), (3, false)] else
  bif i == 2129 then [(90, false), (21, false), (56, true), (5, false), (4, false), (3, false)] else
  bif i == 2130 then [(128, true), (66, true), (5, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i.blt 2125 then databaseRLRRRRLRL i else databaseRLRRRRLRR i

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 2120 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRLL (i : Nat) : Clause :=
  bif i == 2131 then [(66, true), (5, false), (4, false), (3, false)] else
  bif i == 2132 then [(192, true), (23, false), (101, true), (20, true), (18, false), (15, true), (4, false)] else
  bif i == 2133 then [(23, false), (5, false), (4, false), (3, false)] else
  bif i == 2134 then [(82, false), (29, false), (22, false), (21, false), (192, true), (123, false), (101, true), (66, false), (119, false), (18, false), (15, true)] else
  bif i == 2135 then [(192, true), (23, true), (66, false), (20, true), (18, false), (15, true), (4, false)] else
  []

noncomputable def databaseRLRRRRRLR (i : Nat) : Clause :=
  bif i == 2136 then [(5, false), (4, false), (3, false)] else
  bif i == 2137 then [(84, false), (192, true), (90, false), (7, false), (54, true), (66, true), (20, false), (15, false), (3, false)] else
  bif i == 2138 then [(18, true), (12, true), (7, false), (54, true), (66, true), (20, false), (15, false), (3, false)] else
  bif i == 2139 then [(21, false), (23, false), (192, true), (7, false), (54, true), (6, false), (66, true), (20, false), (15, false), (3, false)] else
  bif i == 2140 then [(23, false), (192, true), (66, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2141 then [(11, false), (77, true), (95, true), (21, false), (1, false), (8, false), (9, false), (7, false), (6, false), (20, false), (15, false), (3, false)] else
  []

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i.blt 2136 then databaseRLRRRRRLL i else databaseRLRRRRRLR i

noncomputable def databaseRLRRRRRRL (i : Nat) : Clause :=
  bif i == 2142 then [(21, false), (23, true), (192, true), (7, false), (54, true), (6, false), (66, true), (20, false), (15, false), (3, false)] else
  bif i == 2143 then [(192, true), (66, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2144 then [(66, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2145 then [(74, false), (131, true), (136, true), (55, true), (179, true), (23, false), (21, false), (18, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2146 then [(23, false), (7, true), (21, false), (18, true), (180, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2147 then [(114, true), (8, false), (74, false), (7, true), (18, true), (66, false), (20, false), (52, false), (4, false)] else
  []

noncomputable def databaseRLRRRRRRR (i : Nat) : Clause :=
  bif i == 2148 then [(8, false), (74, false), (23, true), (7, true), (21, false), (18, true), (66, false), (20, false), (15, false), (52, false), (4, false)] else
  bif i == 2149 then [(74, false), (23, true), (7, true), (21, false), (18, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2150 then [(114, true), (8, false), (11, false), (7, true), (18, true), (66, false), (20, false), (15, false), (52, false), (4, false)] else
  bif i == 2151 then [(8, false), (10, false), (11, false), (23, true), (7, true), (21, false), (18, true), (66, false), (20, false), (15, false), (52, false), (4, false)] else
  bif i == 2152 then [(114, true), (8, true), (7, true), (76, false), (15, false), (5, true), (3, false)] else
  bif i == 2153 then [(7, true), (21, false), (18, true), (180, true), (20, false), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i.blt 2148 then databaseRLRRRRRRL i else databaseRLRRRRRRR i

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  bif i.blt 2142 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  bif i.blt 2131 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  bif i.blt 2109 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  bif i.blt 2064 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i.blt 1974 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 1795 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLLL (i : Nat) : Clause :=
  bif i == 2154 then [(91, false), (74, false), (76, false), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2155 then [(114, true), (8, false), (13, true), (11, true), (74, false), (90, false), (66, false), (20, false), (15, false)] else
  bif i == 2156 then [(8, false), (13, true), (11, true), (17, false), (23, true), (74, false), (7, false), (21, false), (90, false), (66, false), (20, false), (15, false)] else
  bif i == 2157 then [(114, true), (8, true), (11, true), (74, false), (90, false), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2158 then [(74, false), (7, false), (21, false), (18, true), (20, false), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLLLLR (i : Nat) : Clause :=
  bif i == 2159 then [(114, true), (89, false), (60, false), (10, false), (7, false), (66, false), (20, false), (15, false), (52, false)] else
  bif i == 2160 then [(23, false), (139, true), (179, true), (10, false), (7, false), (21, false), (180, true), (20, false), (15, false)] else
  bif i == 2161 then [(21, false), (18, true), (180, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2162 then [(74, false), (114, true), (119, false), (18, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2163 then [(7, true), (11, false), (114, true), (18, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2164 then [(18, true), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  bif i.blt 2159 then databaseRRLLLLLLL i else databaseRRLLLLLLR i

noncomputable def databaseRRLLLLLRL (i : Nat) : Clause :=
  bif i == 2165 then [(114, true), (21, false), (7, true), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2166 then [(21, false), (7, true), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2167 then [(7, true), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2168 then [(8, false), (16, false), (79, true), (75, true), (94, true), (7, false), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2169 then [(114, true), (21, false), (7, false), (74, false), (18, false), (20, false), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLLLRR (i : Nat) : Clause :=
  bif i == 2170 then [(21, false), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2171 then [(23, false), (76, false), (8, false), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2172 then [(76, false), (8, false), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2173 then [(8, false), (74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2174 then [(74, false), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2175 then [(94, true), (76, false), (8, false), (21, false), (74, true), (192, true), (20, false), (15, false), (4, false)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i.blt 2170 then databaseRRLLLLLRL i else databaseRRLLLLLRR i

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 2165 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRLL (i : Nat) : Clause :=
  bif i == 2176 then [(191, true), (8, false), (21, false), (11, false), (18, false), (192, true), (20, false), (15, false), (4, false)] else
  bif i == 2177 then [(76, false), (114, true), (8, false), (21, false), (7, true), (74, true), (192, true), (20, false), (15, false), (52, false), (4, false)] else
  bif i == 2178 then [(61, true), (8, false), (21, false), (7, true), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2179 then [(8, false), (21, false), (7, true), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2180 then [(114, true), (57, false), (54, false), (90, false), (21, false), (74, true), (15, false), (5, true)] else
  []

noncomputable def databaseRRLLLLRLR (i : Nat) : Clause :=
  bif i == 2181 then [(21, false), (7, true), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2182 then [(23, false), (91, true), (119, false), (10, false), (11, false), (18, false), (192, true), (20, false), (15, false), (4, false)] else
  bif i == 2183 then [(23, true), (119, false), (11, false), (18, false), (192, true), (20, false), (4, false)] else
  bif i == 2184 then [(7, true), (192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2185 then [(76, false), (8, false), (101, true), (114, true), (21, false), (74, true), (192, true), (20, false), (15, false), (5, true), (4, false)] else
  bif i == 2186 then [(8, false), (101, true), (114, true), (21, false), (88, false), (7, false), (74, true), (192, true), (20, false), (15, false), (5, true), (4, false)] else
  []

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i.blt 2181 then databaseRRLLLLRLL i else databaseRRLLLLRLR i

noncomputable def databaseRRLLLLRRL (i : Nat) : Clause :=
  bif i == 2187 then [(114, true), (21, false), (19, true), (7, false), (74, true), (18, false), (192, true), (66, false), (20, false), (15, false), (5, true), (4, false)] else
  bif i == 2188 then [(21, false), (19, true), (7, false), (74, true), (18, false), (192, true), (66, false), (20, false), (15, false), (5, true), (4, false)] else
  bif i == 2189 then [(79, true), (13, true), (20, false), (16, false), (18, false)] else
  bif i == 2190 then [(192, true), (20, false), (15, false), (4, false), (3, false)] else
  bif i == 2191 then [(7, true), (20, false), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLLRRR (i : Nat) : Clause :=
  bif i == 2192 then [(20, false), (15, false), (4, false), (3, false)] else
  bif i == 2193 then [(76, true), (192, true), (20, true), (15, false), (52, false), (3, false)] else
  bif i == 2194 then [(74, false), (7, true), (76, false), (114, true), (15, false), (5, true), (3, false)] else
  bif i == 2195 then [(18, true), (11, false), (94, true), (80, true), (192, true), (20, true), (15, false), (4, false)] else
  bif i == 2196 then [(7, true), (192, true), (15, false), (4, false), (3, false)] else
  bif i == 2197 then [(11, false), (18, true), (74, false), (192, true), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i.blt 2192 then databaseRRLLLLRRL i else databaseRRLLLLRRR i

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 2187 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 2176 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLLL (i : Nat) : Clause :=
  bif i == 2198 then [(94, false), (11, true), (82, false), (114, true), (5, true)] else
  bif i == 2199 then [(18, true), (74, false), (192, true), (15, false), (4, false), (3, false)] else
  bif i == 2200 then [(74, false), (192, true), (15, false), (4, false), (3, false)] else
  bif i == 2201 then [(18, true), (19, true), (74, true), (7, false), (76, false), (192, true), (20, true), (15, false), (5, true), (4, false)] else
  bif i == 2202 then [(192, true), (15, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRLLR (i : Nat) : Clause :=
  bif i == 2203 then [(74, false), (113, true), (15, false), (5, true), (3, false)] else
  bif i == 2204 then [(18, true), (89, true), (11, false), (113, true), (15, false), (52, false), (3, false)] else
  bif i == 2205 then [(7, true), (15, false), (4, false), (3, false)] else
  bif i == 2206 then [(15, false), (4, false), (3, false)] else
  bif i == 2207 then [(114, true), (18, true), (20, false), (74, false), (15, true), (52, false), (4, false)] else
  bif i == 2208 then [(66, true), (21, false), (11, false), (18, true), (20, false), (74, false), (192, true), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i.blt 2203 then databaseRRLLLRLLL i else databaseRRLLLRLLR i

noncomputable def databaseRRLLLRLRL (i : Nat) : Clause :=
  bif i == 2209 then [(21, false), (11, false), (18, true), (20, false), (74, false), (192, true), (4, false), (3, false)] else
  bif i == 2210 then [(119, false), (191, true), (18, true), (96, true), (192, true), (15, true)] else
  bif i == 2211 then [(66, true), (11, true), (119, true), (7, false), (90, false), (4, false), (3, false)] else
  bif i == 2212 then [(18, true), (20, false), (74, false), (192, true), (4, false), (3, false)] else
  bif i == 2213 then [(114, true), (90, false), (21, false), (11, false), (101, false), (82, false), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRLRR (i : Nat) : Clause :=
  bif i == 2214 then [(21, false), (11, false), (18, false), (20, false), (82, false), (192, true), (4, false), (3, false)] else
  bif i == 2215 then [(102, true), (13, true), (8, false), (11, false), (18, false), (20, false), (74, false), (15, true)] else
  bif i == 2216 then [(11, false), (20, false), (74, false), (192, true), (4, false), (3, false)] else
  bif i == 2217 then [(21, false), (11, true), (18, false), (20, false), (82, false), (192, true), (4, false), (3, false)] else
  bif i == 2218 then [(20, false), (74, false), (192, true), (4, false), (3, false)] else
  bif i == 2219 then [(18, true), (74, false), (192, true), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i.blt 2214 then databaseRRLLLRLRL i else databaseRRLLLRLRR i

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 2209 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRLL (i : Nat) : Clause :=
  bif i == 2220 then [(22, true), (21, false), (18, false), (95, true), (119, false), (192, true)] else
  bif i == 2221 then [(90, true), (33, false), (25, false), (21, false), (119, false), (146, true)] else
  bif i == 2222 then [(21, false), (11, false), (74, false), (192, true), (4, false), (3, false)] else
  bif i == 2223 then [(120, false), (18, false), (192, true)] else
  bif i == 2224 then [(74, false), (192, true), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRRLR (i : Nat) : Clause :=
  bif i == 2225 then [(82, false), (21, false), (88, false), (94, false), (74, true), (15, true), (5, true)] else
  bif i == 2226 then [(114, true), (21, false), (18, true), (20, false), (74, true), (4, false), (3, false)] else
  bif i == 2227 then [(61, true), (26, false), (23, false), (12, false), (21, false), (88, false), (20, false), (74, true), (15, true), (5, true), (4, false)] else
  bif i == 2228 then [(23, false), (191, true), (21, false), (18, true), (20, false), (74, true), (15, true), (5, true), (4, false)] else
  bif i == 2229 then [(21, false), (18, true), (20, false), (74, true), (4, false), (3, false)] else
  bif i == 2230 then [(18, true), (20, false), (192, true), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i.blt 2225 then databaseRRLLLRRLL i else databaseRRLLLRRLR i

noncomputable def databaseRRLLLRRRL (i : Nat) : Clause :=
  bif i == 2231 then [(114, true), (79, true), (21, false), (18, false), (20, false), (74, true), (15, true), (5, true), (4, false)] else
  bif i == 2232 then [(21, false), (20, false), (192, true), (4, false), (3, false)] else
  bif i == 2233 then [(16, false), (79, true), (7, false), (18, false), (20, false), (10, false), (4, false)] else
  bif i == 2234 then [(114, true), (87, false), (79, true), (23, false), (18, false), (100, false), (20, false), (66, false), (10, false), (11, false), (52, false), (3, false)] else
  bif i == 2235 then [(20, false), (192, true), (4, false), (3, false)] else
  bif i == 2236 then [(18, true), (192, true), (4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRRRR (i : Nat) : Clause :=
  bif i == 2237 then [(192, true), (4, false), (3, false)] else
  bif i == 2238 then [(94, false), (113, true), (52, false)] else
  bif i == 2239 then [(13, true), (74, false), (4, false), (3, false)] else
  bif i == 2240 then [(74, false), (4, false), (3, false)] else
  bif i == 2241 then [(13, true), (79, true), (10, false), (18, false), (16, false)] else
  bif i == 2242 then [(4, false), (3, false)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i.blt 2237 then databaseRRLLLRRRL i else databaseRRLLLRRRR i

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 2231 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 2220 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 2198 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLLL (i : Nat) : Clause :=
  bif i == 2243 then [(6, false), (26, false), (119, true), (12, false), (77, true), (5, false), (66, true), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (3, false)] else
  bif i == 2244 then [(56, true), (5, false), (11, false), (3, false)] else
  bif i == 2245 then [(5, false), (66, true), (21, false), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2246 then [(66, true), (21, false), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2247 then [(21, false), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRLLLR (i : Nat) : Clause :=
  bif i == 2248 then [(91, true), (5, false), (119, false), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true)] else
  bif i == 2249 then [(5, false), (66, true), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2250 then [(66, true), (11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2251 then [(11, false), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2252 then [(21, false), (66, true), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2253 then [(9, true), (12, false), (16, false), (17, false), (79, true), (124, true), (2, false), (57, true), (20, false), (3, false)] else
  []

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i.blt 2248 then databaseRRLLRLLLL i else databaseRRLLRLLLR i

noncomputable def databaseRRLLRLLRL (i : Nat) : Clause :=
  bif i == 2254 then [(66, true), (23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2255 then [(21, false), (95, true), (11, true), (23, false), (192, true), (15, false), (20, false), (18, true)] else
  bif i == 2256 then [(25, true), (119, false), (192, true), (20, false)] else
  bif i == 2257 then [(23, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2258 then [(191, true), (66, true), (21, false), (23, true), (15, false), (20, false), (3, false)] else
  []

noncomputable def databaseRRLLRLLRR (i : Nat) : Clause :=
  bif i == 2259 then [(86, false), (95, true), (114, true), (57, true), (11, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2260 then [(66, true), (21, false), (11, false), (23, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2261 then [(86, false), (27, false), (29, false), (22, false), (158, true), (25, false), (102, true), (21, false), (18, true), (74, false)] else
  bif i == 2262 then [(191, true), (102, true), (21, false), (11, false), (23, true), (180, true), (15, false), (20, false), (18, true), (74, false)] else
  bif i == 2263 then [(21, false), (11, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2264 then [(66, true), (29, false), (22, false), (11, false), (15, false), (3, false)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i.blt 2259 then databaseRRLLRLLRL i else databaseRRLLRLLRR i

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 2254 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRLL (i : Nat) : Clause :=
  bif i == 2265 then [(11, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2266 then [(7, true), (12, false), (66, true), (3, false)] else
  bif i == 2267 then [(21, false), (66, true), (11, true), (23, true), (128, true), (15, false), (20, false), (18, true), (3, false)] else
  bif i == 2268 then [(66, true), (11, true), (23, true), (192, true), (15, false), (20, false), (18, true), (3, false)] else
  bif i == 2269 then [(79, true), (32, false), (16, false), (9, true), (27, false), (29, false), (24, false), (22, false), (179, true), (21, false), (92, true), (192, true), (15, false), (20, false), (18, true), (82, false)] else
  []

noncomputable def databaseRRLLRLRLR (i : Nat) : Clause :=
  bif i == 2270 then [(191, true), (21, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2271 then [(22, false), (12, false), (10, false), (17, false), (114, true), (192, true), (15, false), (20, false), (76, false), (74, false), (3, false)] else
  bif i == 2272 then [(21, false), (192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2273 then [(192, true), (15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2274 then [(15, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2275 then [(16, false), (66, true), (21, false), (11, false), (3, false)] else
  []

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i.blt 2270 then databaseRRLLRLRLL i else databaseRRLLRLRLR i

noncomputable def databaseRRLLRLRRL (i : Nat) : Clause :=
  bif i == 2276 then [(139, true), (131, false), (17, false), (21, false), (23, false), (20, false)] else
  bif i == 2277 then [(21, false), (23, false), (11, false), (15, true), (20, false), (18, true), (82, false), (3, false)] else
  bif i == 2278 then [(23, false), (11, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2279 then [(66, true), (21, false), (121, false), (11, false), (15, true), (18, true), (74, false), (3, false)] else
  bif i == 2280 then [(21, false), (11, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2281 then [(11, false), (20, false), (18, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRLRRR (i : Nat) : Clause :=
  bif i == 2282 then [(91, false), (21, false), (23, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2283 then [(21, false), (23, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2284 then [(119, false), (20, false), (18, true), (74, false), (3, false)] else
  bif i == 2285 then [(91, false), (66, true), (23, true), (21, false), (11, true), (15, true), (20, false), (76, false), (74, false), (3, false)] else
  bif i == 2286 then [(191, true), (91, true), (23, true), (119, true), (192, true), (80, true), (15, true), (20, false), (18, true)] else
  bif i == 2287 then [(66, true), (20, false), (18, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i.blt 2282 then databaseRRLLRLRRL i else databaseRRLLRLRRR i

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 2276 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 2265 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLLL (i : Nat) : Clause :=
  bif i == 2288 then [(20, false), (18, true), (74, false), (3, false)] else
  bif i == 2289 then [(21, false), (23, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2290 then [(192, true), (11, false), (120, false), (23, false), (15, false), (92, true)] else
  bif i == 2291 then [(11, false), (66, true), (23, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2292 then [(91, false), (11, true), (120, false), (102, true), (82, false)] else
  []

noncomputable def databaseRRLLRRLLR (i : Nat) : Clause :=
  bif i == 2293 then [(192, true), (17, false), (120, false)] else
  bif i == 2294 then [(66, true), (23, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2295 then [(23, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2296 then [(91, false), (21, false), (11, false), (114, true), (82, false), (3, false)] else
  bif i == 2297 then [(66, true), (21, false), (11, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2298 then [(21, false), (11, false), (15, false), (18, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i.blt 2293 then databaseRRLLRRLLL i else databaseRRLLRRLLR i

noncomputable def databaseRRLLRRLRL (i : Nat) : Clause :=
  bif i == 2299 then [(11, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2300 then [(94, false), (66, true), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2301 then [(192, true), (94, true), (21, false), (23, true), (15, false), (80, true), (119, false), (18, true)] else
  bif i == 2302 then [(66, true), (21, false), (15, false), (18, true), (74, false), (3, false)] else
  bif i == 2303 then [(21, false), (15, false), (18, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRRLRR (i : Nat) : Clause :=
  bif i == 2304 then [(15, false), (18, true), (74, false), (3, false)] else
  bif i == 2305 then [(18, true), (74, false), (3, false)] else
  bif i == 2306 then [(91, false), (180, true), (11, false), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2307 then [(191, true), (20, false), (91, true), (192, true), (11, false), (23, false), (21, false), (66, true), (15, false), (18, false), (3, false)] else
  bif i == 2308 then [(17, false), (114, true), (20, false), (86, false), (11, false), (23, false), (21, false), (74, false), (3, false)] else
  bif i == 2309 then [(20, false), (192, true), (11, false), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i.blt 2304 then databaseRRLLRRLRL i else databaseRRLLRRLRR i

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 2299 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRLL (i : Nat) : Clause :=
  bif i == 2310 then [(192, true), (11, false), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2311 then [(90, true), (23, false), (21, false), (15, false)] else
  bif i == 2312 then [(11, false), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2313 then [(91, false), (20, false), (192, true), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2314 then [(94, false), (91, true), (20, false), (192, true), (11, true), (23, false), (21, false), (66, true), (15, false), (18, false), (3, false)] else
  []

noncomputable def databaseRRLLRRRLR (i : Nat) : Clause :=
  bif i == 2315 then [(191, true), (86, true), (20, false), (192, true), (23, false), (21, false), (15, false), (18, false)] else
  bif i == 2316 then [(8, true), (66, true), (3, false)] else
  bif i == 2317 then [(20, false), (192, true), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2318 then [(192, true), (23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2319 then [(23, false), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2320 then [(17, false), (79, true), (11, false), (20, false), (192, true), (21, false), (8, false), (1, false), (60, true), (15, false), (18, false)] else
  []

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i.blt 2315 then databaseRRLLRRRLL i else databaseRRLLRRRLR i

noncomputable def databaseRRLLRRRRL (i : Nat) : Clause :=
  bif i == 2321 then [(11, false), (192, true), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2322 then [(17, false), (13, false), (86, true), (79, true), (125, true), (8, false), (60, true), (48, true), (18, false), (42, false)] else
  bif i == 2323 then [(192, true), (21, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2324 then [(11, false), (77, true), (94, true), (5, false), (21, false), (66, true), (15, false), (3, false)] else
  bif i == 2325 then [(13, true), (10, false), (79, true), (5, false), (113, true), (23, true), (21, false), (66, true), (15, false), (18, false), (3, false)] else
  bif i == 2326 then [(21, false), (66, true), (15, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLLRRRRR (i : Nat) : Clause :=
  bif i == 2327 then [(79, true), (20, false), (11, false), (95, true), (13, true), (66, true), (15, false), (18, false), (3, false)] else
  bif i == 2328 then [(192, true), (11, false), (23, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2329 then [(11, false), (23, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2330 then [(192, true), (11, true), (23, false), (21, true), (66, true), (15, false), (18, false), (3, false)] else
  bif i == 2331 then [(23, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2332 then [(146, true), (11, false), (23, true), (119, false), (66, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i.blt 2327 then databaseRRLLRRRRL i else databaseRRLLRRRRR i

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  bif i.blt 2321 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  bif i.blt 2310 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  bif i.blt 2288 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  bif i.blt 2243 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLLL (i : Nat) : Clause :=
  bif i == 2333 then [(11, false), (66, true), (15, false), (74, false), (3, false)] else
  bif i == 2334 then [(146, true), (23, true), (119, false), (8, false), (1, false), (15, false)] else
  bif i == 2335 then [(66, true), (15, false), (74, false), (3, false)] else
  bif i == 2336 then [(94, false), (77, true), (11, false), (21, false), (23, false), (80, true), (66, false), (15, false), (18, false), (82, false)] else
  bif i == 2337 then [(20, false), (79, true), (11, false), (21, false), (23, false), (15, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLLLR (i : Nat) : Clause :=
  bif i == 2338 then [(79, true), (11, false), (21, false), (23, false), (15, false), (74, false), (3, false)] else
  bif i == 2339 then [(83, false), (21, false), (23, false), (192, true), (66, false), (15, false), (18, false)] else
  bif i == 2340 then [(94, false), (20, false), (10, false), (11, true), (77, true), (21, false), (23, false), (80, true), (192, true), (95, true), (15, false), (18, false)] else
  bif i == 2341 then [(17, false), (22, true), (13, false), (86, true), (79, true), (21, false), (192, true), (15, false), (18, false)] else
  bif i == 2342 then [(57, false), (114, true), (16, false), (20, false), (21, false), (15, false), (100, false)] else
  bif i == 2343 then [(20, false), (21, false), (23, false), (15, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  bif i.blt 2338 then databaseRRLRLLLLL i else databaseRRLRLLLLR i

noncomputable def databaseRRLRLLLRL (i : Nat) : Clause :=
  bif i == 2344 then [(21, false), (23, false), (15, false), (74, false), (3, false)] else
  bif i == 2345 then [(86, false), (11, false), (77, true), (20, false), (119, false), (23, false), (66, false), (15, false), (82, false)] else
  bif i == 2346 then [(11, false), (23, false), (15, false), (74, false), (3, false)] else
  bif i == 2347 then [(23, false), (15, false), (74, false), (3, false)] else
  bif i == 2348 then [(22, false), (119, true), (57, true), (16, false), (91, true), (79, true), (21, false), (20, false), (192, true), (15, false), (18, false)] else
  []

noncomputable def databaseRRLRLLLRR (i : Nat) : Clause :=
  bif i == 2349 then [(22, true), (11, false), (16, false), (21, false), (20, false), (23, true), (192, true), (18, false)] else
  bif i == 2350 then [(22, false), (57, true), (16, false), (91, true), (79, true), (21, false), (23, true), (192, true), (15, false), (18, false)] else
  bif i == 2351 then [(21, false), (23, true), (66, false), (15, false), (18, false), (74, false)] else
  bif i == 2352 then [(15, false), (74, false), (3, false)] else
  bif i == 2353 then [(79, true), (20, false), (2, false), (13, true), (8, false), (21, false), (23, false), (15, true), (18, false), (82, false)] else
  bif i == 2354 then [(20, false), (66, true), (21, false), (23, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i.blt 2349 then databaseRRLRLLLRL i else databaseRRLRLLLRR i

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 2344 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRLL (i : Nat) : Clause :=
  bif i == 2355 then [(66, true), (21, false), (192, true), (23, false), (74, false), (3, false)] else
  bif i == 2356 then [(20, false), (66, false), (21, false), (23, false), (15, true), (18, false), (74, false)] else
  bif i == 2357 then [(21, false), (192, true), (23, false), (74, false), (3, false)] else
  bif i == 2358 then [(79, true), (66, true), (119, false), (192, true), (23, false), (18, false), (3, false)] else
  bif i == 2359 then [(192, true), (23, false), (74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLRLR (i : Nat) : Clause :=
  bif i == 2360 then [(23, false), (74, false), (3, false)] else
  bif i == 2361 then [(22, false), (119, true), (5, false), (16, false), (79, true), (91, true), (20, false), (21, false), (66, true), (18, false), (3, false)] else
  bif i == 2362 then [(119, true), (20, false), (21, false), (192, true), (66, true), (74, false), (3, false)] else
  bif i == 2363 then [(20, false), (21, false), (192, true), (66, true), (74, false), (3, false)] else
  bif i == 2364 then [(16, false), (24, false), (127, false), (21, false), (192, true), (0, false), (8, false)] else
  bif i == 2365 then [(21, false), (192, true), (66, true), (74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i.blt 2360 then databaseRRLRLLRLL i else databaseRRLRLLRLR i

noncomputable def databaseRRLRLLRRL (i : Nat) : Clause :=
  bif i == 2366 then [(192, true), (66, true), (74, false), (3, false)] else
  bif i == 2367 then [(11, true), (113, true), (8, false), (66, true), (15, true), (18, false), (74, false)] else
  bif i == 2368 then [(66, true), (74, false), (3, false)] else
  bif i == 2369 then [(20, false), (21, false), (66, false), (23, true), (15, true), (18, false), (82, false)] else
  bif i == 2370 then [(21, false), (66, false), (23, true), (15, true), (18, false), (82, false)] else
  bif i == 2371 then [(74, false), (3, false)] else
  []

noncomputable def databaseRRLRLLRRR (i : Nat) : Clause :=
  bif i == 2372 then [(18, true), (23, false), (21, false), (66, true), (15, false), (3, false)] else
  bif i == 2373 then [(23, false), (21, false), (66, true), (15, false), (3, false)] else
  bif i == 2374 then [(18, true), (101, true), (86, false), (5, false), (8, false), (15, false), (11, false)] else
  bif i == 2375 then [(94, true), (21, false), (66, true), (15, false), (3, false)] else
  bif i == 2376 then [(21, false), (66, true), (15, false), (3, false)] else
  bif i == 2377 then [(192, true), (18, true), (120, false), (20, true), (10, false)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i.blt 2372 then databaseRRLRLLRRL i else databaseRRLRLLRRR i

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 2366 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 2355 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLLL (i : Nat) : Clause :=
  bif i == 2378 then [(91, true), (23, false), (113, true), (18, true), (15, false), (74, true)] else
  bif i == 2379 then [(23, false), (18, true), (66, true), (15, false), (3, false)] else
  bif i == 2380 then [(91, true), (80, true), (18, true), (60, true), (15, false), (3, false)] else
  bif i == 2381 then [(18, true), (66, true), (15, false), (3, false)] else
  bif i == 2382 then [(23, false), (66, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRLLR (i : Nat) : Clause :=
  bif i == 2383 then [(147, true), (23, true), (120, false), (1, false), (8, false), (15, false)] else
  bif i == 2384 then [(66, true), (15, false), (3, false)] else
  bif i == 2385 then [(82, false), (192, true), (91, false), (21, false), (15, false), (3, false)] else
  bif i == 2386 then [(101, false), (20, false), (54, false), (180, true), (21, false), (23, false), (66, false), (15, false), (10, false)] else
  bif i == 2387 then [(20, false), (54, false), (146, true), (180, true), (91, false), (21, false), (23, false), (15, false), (3, false)] else
  bif i == 2388 then [(22, false), (17, false), (16, false), (67, true), (82, true), (21, false), (23, false), (76, false), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i.blt 2383 then databaseRRLRLRLLL i else databaseRRLRLRLLR i

noncomputable def databaseRRLRLRLRL (i : Nat) : Clause :=
  bif i == 2389 then [(21, false), (23, false), (18, true), (15, false), (3, false)] else
  bif i == 2390 then [(82, false), (21, true), (23, false), (88, false), (66, false), (15, false), (74, true)] else
  bif i == 2391 then [(7, false), (60, false), (52, false), (114, true), (20, false), (18, true), (15, false), (3, false)] else
  bif i == 2392 then [(20, false), (192, true), (23, false), (18, true), (15, false), (3, false)] else
  bif i == 2393 then [(192, true), (23, false), (18, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRLRR (i : Nat) : Clause :=
  bif i == 2394 then [(23, false), (18, true), (15, false), (3, false)] else
  bif i == 2395 then [(82, false), (94, false), (21, false), (20, false), (192, true), (18, true), (15, false), (3, false)] else
  bif i == 2396 then [(191, true), (21, false), (20, false), (23, true), (15, false), (10, false)] else
  bif i == 2397 then [(16, false), (12, false), (100, false), (21, false), (20, false), (192, true), (23, true), (15, false), (3, false)] else
  bif i == 2398 then [(94, false), (21, false), (20, false), (192, true), (18, true), (15, false), (3, false)] else
  bif i == 2399 then [(21, false), (20, false), (192, true), (18, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i.blt 2394 then databaseRRLRLRLRL i else databaseRRLRLRLRR i

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 2389 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRLL (i : Nat) : Clause :=
  bif i == 2400 then [(20, false), (192, true), (18, true), (15, false), (3, false)] else
  bif i == 2401 then [(16, false), (192, true), (18, true), (15, false), (3, false)] else
  bif i == 2402 then [(192, true), (18, true), (15, false), (3, false)] else
  bif i == 2403 then [(18, true), (15, false), (3, false)] else
  bif i == 2404 then [(91, false), (20, false), (21, false), (23, false), (192, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRRLR (i : Nat) : Clause :=
  bif i == 2405 then [(82, false), (94, false), (20, false), (80, true), (21, false), (23, false), (180, true), (18, false), (66, false), (15, false), (74, true)] else
  bif i == 2406 then [(191, true), (77, true), (94, false), (91, true), (20, false), (80, true), (21, false), (23, false), (192, true), (18, false), (15, false), (10, false)] else
  bif i == 2407 then [(17, false), (24, true), (77, true), (20, false), (21, false), (23, false), (192, true), (18, false), (15, false), (11, false)] else
  bif i == 2408 then [(76, false), (94, false), (20, false), (21, false), (23, false), (192, true), (15, false), (3, false)] else
  bif i == 2409 then [(94, false), (20, false), (21, false), (23, false), (192, true), (15, false), (3, false)] else
  bif i == 2410 then [(20, false), (21, false), (23, false), (192, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i.blt 2405 then databaseRRLRLRRLL i else databaseRRLRLRRLR i

noncomputable def databaseRRLRLRRRL (i : Nat) : Clause :=
  bif i == 2411 then [(21, false), (23, false), (192, true), (15, false), (3, false)] else
  bif i == 2412 then [(23, false), (192, true), (15, false), (3, false)] else
  bif i == 2413 then [(16, false), (94, false), (21, false), (192, true), (15, false), (3, false)] else
  bif i == 2414 then [(22, false), (94, false), (21, false), (192, true), (15, false), (3, false)] else
  bif i == 2415 then [(94, false), (21, false), (192, true), (15, false), (3, false)] else
  bif i == 2416 then [(21, false), (192, true), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRRRR (i : Nat) : Clause :=
  bif i == 2417 then [(192, true), (15, false), (3, false)] else
  bif i == 2418 then [(8, true), (13, false), (57, true), (15, false), (11, false)] else
  bif i == 2419 then [(22, false), (16, false), (20, false), (21, false), (91, true), (82, true), (67, true), (18, false)] else
  bif i == 2420 then [(23, false), (21, false), (15, false), (3, false)] else
  bif i == 2421 then [(90, true), (22, false), (21, false), (15, false), (3, false)] else
  bif i == 2422 then [(22, false), (21, false), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i.blt 2417 then databaseRRLRLRRRL i else databaseRRLRLRRRR i

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 2411 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 2400 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 2378 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLLL (i : Nat) : Clause :=
  bif i == 2423 then [(21, false), (15, false), (3, false)] else
  bif i == 2424 then [(23, false), (15, false), (3, false)] else
  bif i == 2425 then [(13, false), (22, false), (20, false), (113, true), (66, false), (15, false), (10, false)] else
  bif i == 2426 then [(13, true), (20, false), (15, false), (3, false)] else
  bif i == 2427 then [(20, false), (15, false), (3, false)] else
  []

noncomputable def databaseRRLRRLLLR (i : Nat) : Clause :=
  bif i == 2428 then [(90, true), (13, false), (15, false), (11, false)] else
  bif i == 2429 then [(13, false), (22, false), (128, false), (79, true), (94, true), (18, false), (193, true), (15, false), (74, true)] else
  bif i == 2430 then [(15, false), (3, false)] else
  bif i == 2431 then [(22, false), (16, true), (20, false), (13, false), (21, false), (23, false), (18, true), (15, true)] else
  bif i == 2432 then [(89, false), (22, true), (92, true), (20, false), (13, false), (21, false), (23, false), (15, true)] else
  bif i == 2433 then [(91, false), (19, false), (22, true), (87, false), (12, false), (20, false), (21, false), (23, false), (3, false)] else
  []

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i.blt 2428 then databaseRRLRRLLLL i else databaseRRLRRLLLR i

noncomputable def databaseRRLRRLLRL (i : Nat) : Clause :=
  bif i == 2434 then [(16, true), (20, false), (13, false), (21, false), (23, false), (18, true), (3, false)] else
  bif i == 2435 then [(22, false), (192, true), (102, true), (20, false), (21, false), (23, false), (18, true), (15, true)] else
  bif i == 2436 then [(20, false), (13, false), (21, false), (23, false), (18, true), (3, false)] else
  bif i == 2437 then [(22, false), (17, false), (114, true), (13, false), (18, true), (3, false)] else
  bif i == 2438 then [(87, false), (20, true), (21, false), (23, false), (18, true), (3, false)] else
  []

noncomputable def databaseRRLRRLLRR (i : Nat) : Clause :=
  bif i == 2439 then [(13, false), (21, false), (23, false), (18, true), (3, false)] else
  bif i == 2440 then [(87, false), (20, false), (21, false), (23, false), (18, true), (3, false)] else
  bif i == 2441 then [(20, false), (21, false), (23, false), (18, true), (3, false)] else
  bif i == 2442 then [(21, false), (23, false), (18, true), (3, false)] else
  bif i == 2443 then [(22, false), (13, false), (16, true), (20, false), (23, false), (18, true), (3, false)] else
  bif i == 2444 then [(13, false), (16, true), (20, false), (23, false), (18, true), (3, false)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i.blt 2439 then databaseRRLRRLLRL i else databaseRRLRRLLRR i

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 2434 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRLL (i : Nat) : Clause :=
  bif i == 2445 then [(16, true), (20, false), (23, false), (18, true), (3, false)] else
  bif i == 2446 then [(191, true), (16, false), (20, false), (119, false), (10, false)] else
  bif i == 2447 then [(22, false), (13, false), (114, true), (16, false), (18, true), (3, false)] else
  bif i == 2448 then [(91, false), (22, true), (16, false), (20, false), (119, false), (3, false)] else
  bif i == 2449 then [(13, false), (20, false), (23, false), (18, true), (3, false)] else
  []

noncomputable def databaseRRLRRLRLR (i : Nat) : Clause :=
  bif i == 2450 then [(95, false), (13, true), (114, true), (16, false), (3, false)] else
  bif i == 2451 then [(20, false), (23, false), (18, true), (3, false)] else
  bif i == 2452 then [(113, true), (18, true), (3, false)] else
  bif i == 2453 then [(96, false), (13, false), (87, false), (121, false), (192, true), (18, true), (44, false)] else
  bif i == 2454 then [(22, false), (91, true), (13, false), (95, false), (192, true), (18, true), (15, true)] else
  bif i == 2455 then [(13, false), (87, false), (20, false), (18, true), (3, false)] else
  []

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i.blt 2450 then databaseRRLRRLRLL i else databaseRRLRRLRLR i

noncomputable def databaseRRLRRLRRL (i : Nat) : Clause :=
  bif i == 2456 then [(96, false), (13, true), (76, false), (3, false)] else
  bif i == 2457 then [(191, true), (91, true), (96, true), (80, true), (23, true), (20, false), (192, true), (18, true), (15, true)] else
  bif i == 2458 then [(87, false), (20, false), (18, true), (3, false)] else
  bif i == 2459 then [(191, true), (16, false), (20, false), (74, true)] else
  bif i == 2460 then [(13, false), (20, false), (18, true), (3, false)] else
  bif i == 2461 then [(21, false), (20, false), (18, true), (3, false)] else
  []

noncomputable def databaseRRLRRLRRR (i : Nat) : Clause :=
  bif i == 2462 then [(20, false), (18, true), (3, false)] else
  bif i == 2463 then [(18, true), (3, false)] else
  bif i == 2464 then [(22, false), (119, true), (91, true), (13, false), (87, false), (20, false), (18, false)] else
  bif i == 2465 then [(119, true), (191, true), (23, false), (13, false), (87, false), (20, false), (3, false)] else
  bif i == 2466 then [(191, true), (23, false), (13, false), (87, false), (20, false), (3, false)] else
  bif i == 2467 then [(23, false), (13, false), (87, false), (20, false), (3, false)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i.blt 2462 then databaseRRLRRLRRL i else databaseRRLRRLRRR i

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 2456 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 2445 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLLL (i : Nat) : Clause :=
  bif i == 2468 then [(119, true), (13, false), (87, false), (20, false), (3, false)] else
  bif i == 2469 then [(192, true), (119, false), (23, true), (20, false), (3, false)] else
  bif i == 2470 then [(13, false), (16, true), (20, false), (3, false)] else
  bif i == 2471 then [(22, false), (191, true), (80, true), (119, true), (23, false), (91, true), (20, false), (3, false)] else
  bif i == 2472 then [(191, true), (80, true), (119, true), (23, false), (91, true), (20, false), (3, false)] else
  []

noncomputable def databaseRRLRRRLLR (i : Nat) : Clause :=
  bif i == 2473 then [(119, true), (23, false), (16, true), (20, false), (3, false)] else
  bif i == 2474 then [(191, true), (119, false), (91, true), (3, false)] else
  bif i == 2475 then [(17, false), (22, false), (80, true), (119, false), (23, false), (13, true), (20, false), (3, false)] else
  bif i == 2476 then [(95, false), (192, true), (114, true), (119, false), (23, false), (3, false)] else
  bif i == 2477 then [(192, true), (23, false), (16, true), (20, false), (3, false)] else
  bif i == 2478 then [(23, false), (16, true), (20, false), (3, false)] else
  []

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i.blt 2473 then databaseRRLRRRLLL i else databaseRRLRRRLLR i

noncomputable def databaseRRLRRRLRL (i : Nat) : Clause :=
  bif i == 2479 then [(119, true), (16, true), (20, false), (3, false)] else
  bif i == 2480 then [(16, true), (20, false), (3, false)] else
  bif i == 2481 then [(57, true), (79, true), (91, true), (8, true), (13, false), (23, false), (16, false), (20, false), (74, true)] else
  bif i == 2482 then [(13, false), (23, false), (20, false), (3, false)] else
  bif i == 2483 then [(23, false), (20, false), (3, false)] else
  []

noncomputable def databaseRRLRRRLRR (i : Nat) : Clause :=
  bif i == 2484 then [(119, true), (20, false), (3, false)] else
  bif i == 2485 then [(20, false), (3, false)] else
  bif i == 2486 then [(66, false), (23, false), (87, false), (3, false)] else
  bif i == 2487 then [(23, false), (87, false), (3, false)] else
  bif i == 2488 then [(192, true), (13, false), (87, false), (3, false)] else
  bif i == 2489 then [(13, false), (87, false), (3, false)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i.blt 2484 then databaseRRLRRRLRL i else databaseRRLRRRLRR i

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 2479 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRLL (i : Nat) : Clause :=
  bif i == 2490 then [(17, false), (29, false), (25, false), (24, false), (161, true), (21, false), (3, false)] else
  bif i == 2491 then [(192, true), (87, false), (3, false)] else
  bif i == 2492 then [(87, false), (3, false)] else
  bif i == 2493 then [(192, true), (23, false), (13, false), (3, false)] else
  bif i == 2494 then [(23, false), (13, false), (3, false)] else
  []

noncomputable def databaseRRLRRRRLR (i : Nat) : Clause :=
  bif i == 2495 then [(192, true), (23, true), (3, false)] else
  bif i == 2496 then [(17, false), (13, false), (3, false)] else
  bif i == 2497 then [(13, false), (3, false)] else
  bif i == 2498 then [(192, true), (23, false), (3, false)] else
  bif i == 2499 then [(113, true), (3, false)] else
  bif i == 2500 then [(192, true), (3, false)] else
  []

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i.blt 2495 then databaseRRLRRRRLL i else databaseRRLRRRRLR i

noncomputable def databaseRRLRRRRRL (i : Nat) : Clause :=
  bif i == 2501 then [(3, false)] else
  bif i == 2502 then [(42, true)] else
  bif i == 2503 then [(44, true)] else
  bif i == 2504 then [(15, false), (17, false), (119, true), (18, true), (180, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2505 then [(17, false), (119, true), (18, true), (180, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2506 then [(96, false), (139, true), (179, true), (15, false), (21, false), (76, false), (180, true), (20, false), (23, false)] else
  []

noncomputable def databaseRRLRRRRRR (i : Nat) : Clause :=
  bif i == 2507 then [(15, false), (17, true), (119, true), (18, true), (180, true), (20, false), (86, false), (23, false)] else
  bif i == 2508 then [(96, false), (76, false), (13, false)] else
  bif i == 2509 then [(15, false), (114, true), (18, true), (13, false), (20, false), (86, false)] else
  bif i == 2510 then [(17, false), (18, true), (192, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2511 then [(18, true), (192, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2512 then [(191, true), (15, false), (119, true), (17, false), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i.blt 2507 then databaseRRLRRRRRL i else databaseRRLRRRRRR i

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  bif i.blt 2501 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  bif i.blt 2490 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  bif i.blt 2468 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  bif i.blt 2423 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i.blt 2333 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLLL (i : Nat) : Clause :=
  bif i == 2513 then [(22, false), (15, false), (119, true), (17, false), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  bif i == 2514 then [(15, false), (119, true), (17, false), (18, false), (192, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2515 then [(145, true), (24, false), (21, false), (17, false), (13, false), (20, false), (23, false)] else
  bif i == 2516 then [(119, true), (17, false), (192, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2517 then [(21, false), (22, false), (15, false), (17, false), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  []

noncomputable def databaseRRRLLLLLR (i : Nat) : Clause :=
  bif i == 2518 then [(66, true), (76, false), (83, true), (15, false), (124, true), (17, false), (18, false), (13, false), (20, false)] else
  bif i == 2519 then [(90, false), (15, false), (119, false), (17, false), (18, false), (192, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2520 then [(66, true), (19, false), (25, false), (17, false), (13, false)] else
  bif i == 2521 then [(15, false), (119, false), (17, false), (18, false), (192, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2522 then [(95, false), (114, true), (17, false), (18, false), (13, false), (23, false)] else
  bif i == 2523 then [(135, true), (22, false), (12, false), (76, false), (11, false), (94, false), (114, true), (17, false), (23, false)] else
  []

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  bif i.blt 2518 then databaseRRRLLLLLL i else databaseRRRLLLLLR i

noncomputable def databaseRRRLLLLRL (i : Nat) : Clause :=
  bif i == 2524 then [(7, false), (22, false), (12, false), (19, false), (49, true), (25, false), (17, false), (13, false)] else
  bif i == 2525 then [(22, false), (9, true), (12, false), (11, false), (19, false), (94, false), (119, false), (17, false), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  bif i == 2526 then [(17, false), (192, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2527 then [(191, true), (15, false), (119, true), (17, true), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  bif i == 2528 then [(76, false), (7, true), (22, true), (114, true), (15, false), (119, true), (94, false), (18, false), (13, false), (20, false), (23, false)] else
  []

noncomputable def databaseRRRLLLLRR (i : Nat) : Clause :=
  bif i == 2529 then [(66, true), (14, false), (122, true), (19, false), (11, false), (15, false), (13, false)] else
  bif i == 2530 then [(5, true), (10, false), (11, false), (67, true), (15, false), (13, false), (20, false)] else
  bif i == 2531 then [(15, false), (119, true), (17, true), (18, false), (192, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2532 then [(22, false), (139, true), (87, false), (15, true), (119, true), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  bif i == 2533 then [(191, true), (87, false), (15, true), (119, true), (18, false), (192, true), (13, false), (20, false), (23, false)] else
  bif i == 2534 then [(119, true), (192, true), (13, false), (20, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i.blt 2529 then databaseRRRLLLLRL i else databaseRRRLLLLRR i

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 2524 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRLL (i : Nat) : Clause :=
  bif i == 2535 then [(76, false), (7, true), (114, true), (15, false), (25, false), (94, false), (18, false), (20, false)] else
  bif i == 2536 then [(15, false), (119, false), (17, true), (18, false), (192, true), (13, false), (20, false), (86, false), (23, false)] else
  bif i == 2537 then [(191, true), (119, false), (18, false), (13, false), (23, false)] else
  bif i == 2538 then [(192, true), (13, false), (20, false), (16, true), (23, false)] else
  bif i == 2539 then [(13, false), (20, false), (23, false), (16, true)] else
  []

noncomputable def databaseRRRLLLRLR (i : Nat) : Clause :=
  bif i == 2540 then [(15, false), (17, false), (21, false), (18, true), (13, true), (20, false), (86, false), (23, false)] else
  bif i == 2541 then [(139, true), (87, false), (17, false), (21, false), (18, true), (13, true), (20, false), (23, false)] else
  bif i == 2542 then [(17, false), (21, false), (18, true), (20, false), (16, true), (23, false)] else
  bif i == 2543 then [(119, true), (18, true), (20, false), (16, true), (23, false)] else
  bif i == 2544 then [(15, false), (114, true), (119, false), (192, true), (18, true), (76, false), (20, false), (86, false), (23, false)] else
  bif i == 2545 then [(17, false), (18, true), (20, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i.blt 2540 then databaseRRRLLLRLL i else databaseRRRLLLRLR i

noncomputable def databaseRRRLLLRRL (i : Nat) : Clause :=
  bif i == 2546 then [(15, false), (95, false), (119, false), (192, true), (20, false)] else
  bif i == 2547 then [(18, true), (20, false), (16, true), (23, false)] else
  bif i == 2548 then [(191, true), (15, false), (17, false), (119, true), (18, false), (20, false), (23, false)] else
  bif i == 2549 then [(15, false), (17, false), (94, false), (119, true), (18, false), (13, true), (20, false), (23, false)] else
  bif i == 2550 then [(145, true), (80, true), (17, false), (192, true), (94, false), (90, false), (123, false), (21, false), (18, false), (20, false), (23, false)] else
  bif i == 2551 then [(17, false), (119, true), (20, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLLRRR (i : Nat) : Clause :=
  bif i == 2552 then [(22, false), (191, true), (17, true), (119, true), (18, false), (20, false), (23, false)] else
  bif i == 2553 then [(191, true), (17, true), (119, true), (18, false), (20, false), (23, false)] else
  bif i == 2554 then [(15, false), (17, true), (119, true), (18, false), (13, true), (20, false), (86, false), (23, false)] else
  bif i == 2555 then [(119, true), (20, false), (16, true), (23, false)] else
  bif i == 2556 then [(21, false), (22, false), (192, true), (15, false), (17, false), (119, false), (18, false), (20, false), (23, false)] else
  bif i == 2557 then [(90, false), (192, true), (15, false), (17, false), (119, false), (18, false), (13, true), (20, false), (86, false), (23, false)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i.blt 2552 then databaseRRRLLLRRL i else databaseRRRLLLRRR i

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 2546 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 2535 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLLL (i : Nat) : Clause :=
  bif i == 2558 then [(14, false), (19, false), (22, false), (192, true), (135, false), (17, false), (119, false), (18, false), (20, false), (23, false)] else
  bif i == 2559 then [(94, false), (19, false), (25, false), (15, false), (114, true), (18, false), (76, false), (20, false), (23, false)] else
  bif i == 2560 then [(74, false), (7, true), (94, true), (77, false), (114, true), (16, true)] else
  bif i == 2561 then [(11, false), (94, true), (77, false), (19, false), (22, false), (120, true), (192, true), (135, false), (15, false), (114, true), (17, false), (16, true), (23, false)] else
  bif i == 2562 then [(192, true), (15, false), (17, false), (20, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLRLLR (i : Nat) : Clause :=
  bif i == 2563 then [(15, false), (17, false), (20, false), (16, true), (23, false)] else
  bif i == 2564 then [(82, true), (17, false), (13, true), (20, false), (23, false)] else
  bif i == 2565 then [(74, true), (25, false), (158, true), (4, false), (0, false), (1, false), (2, false), (60, true), (17, false), (18, false)] else
  bif i == 2566 then [(192, true), (19, false), (66, true), (83, true), (17, false), (119, false), (18, false), (13, true), (20, false), (23, false)] else
  bif i == 2567 then [(17, false), (20, false), (16, true), (23, false)] else
  bif i == 2568 then [(15, false), (192, true), (17, true), (119, false), (18, false), (76, false), (20, false), (86, false), (23, false)] else
  []

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i.blt 2563 then databaseRRRLLRLLL i else databaseRRRLLRLLR i

noncomputable def databaseRRRLLRLRL (i : Nat) : Clause :=
  bif i == 2569 then [(191, true), (119, false), (18, false), (23, false)] else
  bif i == 2570 then [(20, false), (16, true), (23, false)] else
  bif i == 2571 then [(192, true), (13, false), (15, false), (18, true), (17, false), (16, true), (23, false)] else
  bif i == 2572 then [(113, true), (15, false), (18, true), (86, false), (23, false)] else
  bif i == 2573 then [(15, false), (18, true), (17, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLRLRR (i : Nat) : Clause :=
  bif i == 2574 then [(18, true), (17, false), (16, true), (23, false)] else
  bif i == 2575 then [(13, false), (80, true), (192, true), (135, false), (18, false), (17, false), (20, true), (23, false)] else
  bif i == 2576 then [(95, false), (13, true), (15, false), (17, false), (114, true), (23, false)] else
  bif i == 2577 then [(192, true), (15, false), (17, false), (16, true), (23, false)] else
  bif i == 2578 then [(82, false), (13, false), (113, true), (15, false), (18, false), (17, false), (86, false)] else
  bif i == 2579 then [(13, false), (15, false), (17, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i.blt 2574 then databaseRRRLLRLRL i else databaseRRRLLRLRR i

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 2569 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRLL (i : Nat) : Clause :=
  bif i == 2580 then [(7, true), (14, false), (12, false), (60, true), (76, false), (113, true), (17, false)] else
  bif i == 2581 then [(82, false), (15, false), (17, false), (16, true), (23, false)] else
  bif i == 2582 then [(15, false), (17, false), (16, true), (23, false)] else
  bif i == 2583 then [(192, true), (13, false), (80, true), (23, false), (18, false), (17, false), (20, true)] else
  bif i == 2584 then [(13, false), (94, false), (18, false), (17, false), (20, true), (23, false)] else
  []

noncomputable def databaseRRRLLRRLR (i : Nat) : Clause :=
  bif i == 2585 then [(95, true), (21, false), (192, true), (87, false), (18, false), (119, false), (23, false)] else
  bif i == 2586 then [(95, false), (13, true), (18, false), (114, true)] else
  bif i == 2587 then [(192, true), (95, true), (87, false), (18, false), (20, true), (23, false)] else
  bif i == 2588 then [(17, false), (16, true), (23, false)] else
  bif i == 2589 then [(18, true), (16, true), (23, false)] else
  bif i == 2590 then [(82, false), (192, true), (13, false), (16, true), (23, false)] else
  []

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i.blt 2585 then databaseRRRLLRRLL i else databaseRRRLLRRLR i

noncomputable def databaseRRRLLRRRL (i : Nat) : Clause :=
  bif i == 2591 then [(66, true), (82, true), (13, false), (15, false), (18, false), (23, false)] else
  bif i == 2592 then [(192, true), (13, false), (15, false), (16, true), (23, false)] else
  bif i == 2593 then [(13, false), (15, false), (16, true), (23, false)] else
  bif i == 2594 then [(192, true), (15, false), (16, true), (23, false)] else
  bif i == 2595 then [(15, false), (16, true), (23, false)] else
  bif i == 2596 then [(16, true), (23, false)] else
  []

noncomputable def databaseRRRLLRRRR (i : Nat) : Clause :=
  bif i == 2597 then [(191, true), (20, false), (192, true), (13, false), (17, false), (15, false), (23, false)] else
  bif i == 2598 then [(94, false), (114, true), (20, false), (82, false), (13, false), (17, false), (15, false)] else
  bif i == 2599 then [(20, false), (82, false), (192, true), (13, false), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2600 then [(82, false), (192, true), (13, false), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2601 then [(20, false), (100, false), (56, false), (10, false), (11, false), (192, true), (13, false), (17, false), (15, false), (23, false)] else
  bif i == 2602 then [(192, true), (13, false), (17, false), (15, false), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i.blt 2597 then databaseRRRLLRRRL i else databaseRRRLLRRRR i

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 2591 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 2580 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 2558 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLLL (i : Nat) : Clause :=
  bif i == 2603 then [(20, false), (113, true), (13, false), (15, false), (18, true), (23, false)] else
  bif i == 2604 then [(82, false), (113, true), (13, false), (17, false), (15, false), (18, true), (16, false)] else
  bif i == 2605 then [(13, false), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2606 then [(191, true), (20, false), (192, true), (17, false), (15, false), (23, false)] else
  bif i == 2607 then [(94, false), (114, true), (20, false), (82, false), (13, true), (17, false), (15, false), (23, false)] else
  []

noncomputable def databaseRRRLRLLLR (i : Nat) : Clause :=
  bif i == 2608 then [(11, false), (94, true), (20, false), (192, true), (15, false), (18, true), (23, false)] else
  bif i == 2609 then [(66, true), (11, true), (91, true), (20, false), (192, true), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2610 then [(20, false), (82, false), (192, true), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2611 then [(82, false), (192, true), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2612 then [(192, true), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2613 then [(20, false), (17, false), (15, false), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i.blt 2608 then databaseRRRLRLLLL i else databaseRRRLRLLLR i

noncomputable def databaseRRRLRLLRL (i : Nat) : Clause :=
  bif i == 2614 then [(82, false), (17, false), (15, false), (18, true), (23, false)] else
  bif i == 2615 then [(17, false), (15, false), (18, true), (23, false)] else
  bif i == 2616 then [(191, true), (20, false), (192, true), (15, false), (18, true), (23, false)] else
  bif i == 2617 then [(20, false), (101, false), (13, false), (15, false), (18, true), (23, false)] else
  bif i == 2618 then [(82, false), (13, false), (15, false), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLRLLRR (i : Nat) : Clause :=
  bif i == 2619 then [(20, false), (192, true), (13, false), (15, false), (18, true), (23, false)] else
  bif i == 2620 then [(192, true), (13, false), (15, false), (18, true), (23, false)] else
  bif i == 2621 then [(13, false), (15, false), (18, true), (23, false)] else
  bif i == 2622 then [(20, false), (192, true), (15, false), (18, true), (23, false)] else
  bif i == 2623 then [(82, false), (20, true), (192, true), (13, true), (17, true), (15, false), (18, true), (16, false)] else
  bif i == 2624 then [(192, true), (15, false), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i.blt 2619 then databaseRRRLRLLRL i else databaseRRRLRLLRR i

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 2614 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRLL (i : Nat) : Clause :=
  bif i == 2625 then [(15, false), (18, true), (23, false)] else
  bif i == 2626 then [(191, true), (13, false), (17, false), (192, true), (18, true), (23, false)] else
  bif i == 2627 then [(82, false), (114, true), (13, false), (120, true), (17, false), (15, true), (18, true), (16, false)] else
  bif i == 2628 then [(66, true), (10, false), (12, false), (13, false), (17, false), (16, false)] else
  bif i == 2629 then [(13, false), (17, false), (192, true), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLRLRLR (i : Nat) : Clause :=
  bif i == 2630 then [(191, true), (96, true), (17, false), (192, true), (18, true), (23, false)] else
  bif i == 2631 then [(74, false), (20, false), (4, false), (19, false), (0, false), (2, false), (57, true), (114, true), (13, true), (120, true), (17, false), (146, true), (18, true), (23, false)] else
  bif i == 2632 then [(20, false), (82, false), (17, false), (192, true), (18, true), (23, false)] else
  bif i == 2633 then [(82, false), (17, false), (192, true), (18, true), (23, false)] else
  bif i == 2634 then [(17, false), (192, true), (18, true), (23, false)] else
  bif i == 2635 then [(191, true), (96, true), (192, true), (18, true), (23, false)] else
  []

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i.blt 2630 then databaseRRRLRLRLL i else databaseRRRLRLRLR i

noncomputable def databaseRRRLRLRRL (i : Nat) : Clause :=
  bif i == 2636 then [(13, false), (192, true), (18, true), (23, false)] else
  bif i == 2637 then [(191, true), (192, true), (18, true), (23, false)] else
  bif i == 2638 then [(192, true), (18, true), (23, false)] else
  bif i == 2639 then [(18, true), (23, false)] else
  bif i == 2640 then [(191, true), (17, false), (192, true), (23, false)] else
  bif i == 2641 then [(21, false), (86, true), (20, false), (15, false), (17, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRLRRR (i : Nat) : Clause :=
  bif i == 2642 then [(20, false), (82, false), (15, false), (17, false), (13, false), (192, true), (23, false)] else
  bif i == 2643 then [(20, true), (15, false), (17, false), (13, false), (192, true), (23, false)] else
  bif i == 2644 then [(15, false), (17, false), (13, false), (192, true), (23, false)] else
  bif i == 2645 then [(66, true), (17, false), (13, false)] else
  bif i == 2646 then [(21, false), (17, false), (13, false), (192, true), (23, false)] else
  bif i == 2647 then [(22, false), (17, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i.blt 2642 then databaseRRRLRLRRL i else databaseRRRLRLRRR i

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 2636 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 2625 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLLL (i : Nat) : Clause :=
  bif i == 2648 then [(17, false), (13, false), (192, true), (23, false)] else
  bif i == 2649 then [(191, true), (20, false), (17, true), (13, false), (23, false)] else
  bif i == 2650 then [(91, false), (21, false), (114, true), (20, false), (15, false), (82, false), (13, false)] else
  bif i == 2651 then [(12, false), (48, true), (55, true), (21, false), (15, false), (23, false)] else
  bif i == 2652 then [(79, false), (10, true), (74, false), (119, true), (57, true), (114, true), (15, false), (13, false), (16, false)] else
  []

noncomputable def databaseRRRLRRLLR (i : Nat) : Clause :=
  bif i == 2653 then [(8, false), (14, false), (2, false), (119, true), (22, true), (21, false), (20, false), (15, false), (13, false), (140, true), (23, false)] else
  bif i == 2654 then [(66, true), (74, false), (19, false), (57, true), (21, false), (20, false), (15, false), (13, false), (192, true), (23, false)] else
  bif i == 2655 then [(12, false), (119, true), (22, true), (55, true), (21, false), (15, false), (13, false), (18, false)] else
  bif i == 2656 then [(8, false), (14, false), (119, true), (22, true), (19, false), (57, true), (21, false), (49, true), (20, false), (15, false), (13, false), (140, true), (23, false)] else
  bif i == 2657 then [(74, false), (19, false), (57, true), (21, false), (49, true), (20, false), (15, false), (13, false), (192, true), (23, false)] else
  bif i == 2658 then [(21, false), (20, false), (15, false), (82, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i.blt 2653 then databaseRRRLRRLLL i else databaseRRRLRRLLR i

noncomputable def databaseRRRLRRLRL (i : Nat) : Clause :=
  bif i == 2659 then [(22, false), (20, false), (15, false), (82, false), (13, false), (192, true), (23, false)] else
  bif i == 2660 then [(20, false), (15, false), (82, false), (13, false), (192, true), (23, false)] else
  bif i == 2661 then [(15, false), (82, false), (13, false), (192, true), (23, false)] else
  bif i == 2662 then [(8, false), (119, true), (79, true), (22, true), (19, false), (60, true), (48, true), (15, true), (90, false), (13, false), (23, false)] else
  bif i == 2663 then [(21, false), (114, true), (82, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRRLRR (i : Nat) : Clause :=
  bif i == 2664 then [(20, false), (82, false), (13, false), (192, true), (23, false)] else
  bif i == 2665 then [(82, false), (13, false), (192, true), (23, false)] else
  bif i == 2666 then [(191, true), (17, true), (13, false), (23, false)] else
  bif i == 2667 then [(8, false), (27, true), (22, true), (119, true), (21, false), (20, false), (13, false), (192, true), (23, false)] else
  bif i == 2668 then [(8, true), (15, false), (21, false), (20, false), (114, true), (74, true), (90, false), (13, false), (16, false)] else
  bif i == 2669 then [(119, true), (15, false), (21, false), (20, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i.blt 2664 then databaseRRRLRRLRL i else databaseRRRLRRLRR i

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 2659 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRLL (i : Nat) : Clause :=
  bif i == 2670 then [(15, false), (21, false), (20, false), (13, false), (192, true), (23, false)] else
  bif i == 2671 then [(21, false), (20, false), (13, false), (192, true), (23, false)] else
  bif i == 2672 then [(123, true), (20, false), (23, false)] else
  bif i == 2673 then [(34, true), (26, false), (134, true), (158, true), (20, false), (13, false), (23, false)] else
  bif i == 2674 then [(20, false), (13, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRRRLR (i : Nat) : Clause :=
  bif i == 2675 then [(13, false), (192, true), (23, false)] else
  bif i == 2676 then [(191, true), (20, false), (192, true), (23, false)] else
  bif i == 2677 then [(119, true), (21, false), (20, false), (192, true), (23, false)] else
  bif i == 2678 then [(21, false), (20, false), (192, true), (23, false)] else
  bif i == 2679 then [(15, false), (20, false), (192, true), (23, false)] else
  bif i == 2680 then [(20, false), (192, true), (23, false)] else
  []

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i.blt 2675 then databaseRRRLRRRLL i else databaseRRRLRRRLR i

noncomputable def databaseRRRLRRRRL (i : Nat) : Clause :=
  bif i == 2681 then [(192, true), (23, false)] else
  bif i == 2682 then [(17, false), (15, false), (13, false), (20, false), (23, false)] else
  bif i == 2683 then [(66, true), (15, false), (13, false), (20, false), (75, true)] else
  bif i == 2684 then [(15, false), (13, false), (20, false), (23, false)] else
  bif i == 2685 then [(13, false), (20, false), (23, false)] else
  bif i == 2686 then [(20, false), (23, false)] else
  []

noncomputable def databaseRRRLRRRRR (i : Nat) : Clause :=
  bif i == 2687 then [(11, false), (66, true), (15, false), (13, false)] else
  bif i == 2688 then [(66, true), (15, false), (13, false), (75, true)] else
  bif i == 2689 then [(17, false), (57, true), (15, false), (13, false), (113, true)] else
  bif i == 2690 then [(57, true), (15, false), (13, false), (23, false)] else
  bif i == 2691 then [(15, false), (13, false), (23, false)] else
  bif i == 2692 then [(82, false), (86, false), (13, false), (113, true)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i.blt 2687 then databaseRRRLRRRRL i else databaseRRRLRRRRR i

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  bif i.blt 2681 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  bif i.blt 2670 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  bif i.blt 2648 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  bif i.blt 2603 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLLL (i : Nat) : Clause :=
  bif i == 2693 then [(66, true), (13, false), (23, false)] else
  bif i == 2694 then [(21, false), (13, false), (23, false)] else
  bif i == 2695 then [(13, false), (23, false)] else
  bif i == 2696 then [(10, true), (82, false), (15, false), (23, false)] else
  bif i == 2697 then [(82, false), (15, false), (23, false)] else
  []

noncomputable def databaseRRRRLLLLR (i : Nat) : Clause :=
  bif i == 2698 then [(82, true), (23, false)] else
  bif i == 2699 then [(10, true), (23, false)] else
  bif i == 2700 then [(23, false)] else
  bif i == 2701 then [(121, true)] else
  bif i == 2702 then [(123, true)] else
  bif i == 2703 then [(66, true), (192, true), (86, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  bif i.blt 2698 then databaseRRRRLLLLL i else databaseRRRRLLLLR i

noncomputable def databaseRRRRLLLRL (i : Nat) : Clause :=
  bif i == 2704 then [(18, true), (86, false), (82, false), (15, false), (13, false)] else
  bif i == 2705 then [(21, false), (20, false), (18, false), (66, false), (86, false), (82, false)] else
  bif i == 2706 then [(86, false), (82, false), (15, false), (13, false)] else
  bif i == 2707 then [(18, true), (83, false), (17, true), (16, false), (13, false)] else
  bif i == 2708 then [(21, false), (66, true), (82, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLRR (i : Nat) : Clause :=
  bif i == 2709 then [(66, true), (82, false), (15, false), (13, false)] else
  bif i == 2710 then [(91, false), (20, false), (21, false), (18, true), (82, false), (15, false), (13, false)] else
  bif i == 2711 then [(91, true), (21, false), (18, true), (15, false), (13, false)] else
  bif i == 2712 then [(21, false), (18, true), (82, false), (15, false), (13, false)] else
  bif i == 2713 then [(18, true), (82, false), (15, false), (13, false)] else
  bif i == 2714 then [(21, false), (82, false), (15, false), (13, false)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i.blt 2709 then databaseRRRRLLLRL i else databaseRRRRLLLRR i

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 2704 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRLL (i : Nat) : Clause :=
  bif i == 2715 then [(82, false), (15, false), (13, false)] else
  bif i == 2716 then [(191, true), (192, true), (10, false), (15, false)] else
  bif i == 2717 then [(18, true), (15, false), (13, false)] else
  bif i == 2718 then [(100, false), (21, false), (15, false), (13, false)] else
  bif i == 2719 then [(192, true), (20, false), (16, false), (91, true), (21, false), (18, false), (90, false), (82, true), (15, false)] else
  []

noncomputable def databaseRRRRLLRLR (i : Nat) : Clause :=
  bif i == 2720 then [(20, false), (21, false), (15, false), (13, false)] else
  bif i == 2721 then [(21, false), (15, false), (13, false)] else
  bif i == 2722 then [(16, true), (20, false), (15, false), (13, false)] else
  bif i == 2723 then [(192, true), (16, false), (20, false), (119, false), (10, false), (15, false)] else
  bif i == 2724 then [(20, false), (15, false), (13, false)] else
  bif i == 2725 then [(15, false), (13, false)] else
  []

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i.blt 2720 then databaseRRRRLLRLL i else databaseRRRRLLRLR i

noncomputable def databaseRRRRLLRRL (i : Nat) : Clause :=
  bif i == 2726 then [(21, false), (87, false), (192, true), (82, false), (20, false), (15, true)] else
  bif i == 2727 then [(87, false), (82, false), (20, false), (13, false)] else
  bif i == 2728 then [(17, true), (18, true), (21, false), (16, false), (192, true), (92, true), (13, false)] else
  bif i == 2729 then [(18, true), (21, false), (16, false), (82, false), (13, false)] else
  bif i == 2730 then [(21, false), (82, false), (20, false), (13, false)] else
  bif i == 2731 then [(82, false), (20, false), (13, false)] else
  []

noncomputable def databaseRRRRLLRRR (i : Nat) : Clause :=
  bif i == 2732 then [(18, true), (95, false), (192, true), (87, false), (20, false), (13, false)] else
  bif i == 2733 then [(21, false), (192, true), (87, false), (20, false), (13, false)] else
  bif i == 2734 then [(18, true), (192, true), (87, false), (20, false), (13, false)] else
  bif i == 2735 then [(192, true), (87, false), (20, false), (13, false)] else
  bif i == 2736 then [(16, true), (20, false), (13, false)] else
  bif i == 2737 then [(18, true), (21, false), (20, false), (13, false)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i.blt 2732 then databaseRRRRLLRRL i else databaseRRRRLLRRR i

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 2726 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 2715 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLLL (i : Nat) : Clause :=
  bif i == 2738 then [(21, false), (192, true), (20, false), (13, false)] else
  bif i == 2739 then [(192, true), (20, false), (13, false)] else
  bif i == 2740 then [(20, false), (13, false)] else
  bif i == 2741 then [(192, true), (87, false), (13, false)] else
  bif i == 2742 then [(87, false), (13, false)] else
  []

noncomputable def databaseRRRRLRLLR (i : Nat) : Clause :=
  bif i == 2743 then [(192, true), (13, false)] else
  bif i == 2744 then [(21, false), (13, false)] else
  bif i == 2745 then [(18, true), (13, false)] else
  bif i == 2746 then [(66, true), (13, false)] else
  bif i == 2747 then [(13, false)] else
  bif i == 2748 then [(76, true)] else
  []

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i.blt 2743 then databaseRRRRLRLLL i else databaseRRRRLRLLR i

noncomputable def databaseRRRRLRLRL (i : Nat) : Clause :=
  bif i == 2749 then [(191, true), (22, false), (17, false), (21, false), (192, true), (20, false), (15, false)] else
  bif i == 2750 then [(22, false), (17, false), (66, true), (21, false), (94, false), (192, true), (20, false), (15, false)] else
  bif i == 2751 then [(17, false), (66, true), (21, false), (94, false), (192, true), (20, false), (15, false)] else
  bif i == 2752 then [(66, true), (21, false), (18, true), (192, true), (20, false), (15, false), (86, false)] else
  bif i == 2753 then [(191, true), (17, false), (21, false), (192, true), (20, false), (15, false)] else
  []

noncomputable def databaseRRRRLRLRR (i : Nat) : Clause :=
  bif i == 2754 then [(22, false), (10, false), (12, false), (114, true), (17, false), (94, false), (192, true), (20, false), (15, false)] else
  bif i == 2755 then [(17, false), (66, false), (21, false), (94, false), (192, true), (20, false), (15, false)] else
  bif i == 2756 then [(21, false), (18, true), (192, true), (20, false), (15, false), (86, false)] else
  bif i == 2757 then [(66, true), (83, true), (19, false), (119, false), (146, true), (20, false), (15, false)] else
  bif i == 2758 then [(18, true), (192, true), (20, false), (15, false), (86, false)] else
  bif i == 2759 then [(17, false), (21, false), (15, false), (94, false), (192, true), (20, false)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i.blt 2754 then databaseRRRRLRLRL i else databaseRRRRLRLRR i

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 2749 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRLL (i : Nat) : Clause :=
  bif i == 2760 then [(21, false), (192, true), (20, false), (15, false), (86, false)] else
  bif i == 2761 then [(192, true), (20, false), (15, false), (86, false)] else
  bif i == 2762 then [(66, true), (19, false), (17, false), (113, true), (20, false), (15, false)] else
  bif i == 2763 then [(20, false), (15, false), (16, true)] else
  bif i == 2764 then [(17, false), (29, false), (22, false), (21, false), (158, true), (192, true), (127, false), (15, false)] else
  []

noncomputable def databaseRRRRLRRLR (i : Nat) : Clause :=
  bif i == 2765 then [(192, true), (20, true), (15, false), (86, false)] else
  bif i == 2766 then [(79, true), (22, false), (66, true), (17, false), (113, true)] else
  bif i == 2767 then [(22, false), (66, true), (17, false), (113, true), (86, false)] else
  bif i == 2768 then [(74, false), (22, true), (21, false), (101, true), (119, false), (15, false), (86, false)] else
  bif i == 2769 then [(18, true), (9, false), (7, false), (11, false), (22, true), (43, true), (101, true), (119, false), (15, false), (86, false)] else
  bif i == 2770 then [(66, true), (17, false), (21, false), (113, true), (119, false), (15, false), (86, false)] else
  []

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i.blt 2765 then databaseRRRRLRRLL i else databaseRRRRLRRLR i

noncomputable def databaseRRRRLRRRL (i : Nat) : Clause :=
  bif i == 2771 then [(17, false), (21, false), (113, true), (119, false), (15, false), (86, false)] else
  bif i == 2772 then [(17, true), (113, true), (86, false)] else
  bif i == 2773 then [(66, true), (120, false), (113, true), (86, false)] else
  bif i == 2774 then [(15, false), (16, true)] else
  bif i == 2775 then [(82, true), (66, true), (17, false), (128, true), (20, false)] else
  bif i == 2776 then [(66, true), (17, false), (192, true), (20, false), (16, true)] else
  []

noncomputable def databaseRRRRLRRRR (i : Nat) : Clause :=
  bif i == 2777 then [(21, false), (66, false), (192, true), (20, false), (16, true)] else
  bif i == 2778 then [(17, false), (192, true), (20, false), (16, true)] else
  bif i == 2779 then [(21, false), (66, true), (192, true), (20, false), (16, true)] else
  bif i == 2780 then [(114, true), (17, true), (87, false)] else
  bif i == 2781 then [(21, false), (192, true), (16, true), (20, false)] else
  bif i == 2782 then [(192, true), (20, false), (16, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i.blt 2777 then databaseRRRRLRRRL i else databaseRRRRLRRRR i

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 2771 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 2760 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 2738 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLLL (i : Nat) : Clause :=
  bif i == 2783 then [(20, false), (16, true)] else
  bif i == 2784 then [(192, true), (16, true)] else
  bif i == 2785 then [(16, true)] else
  bif i == 2786 then [(66, true), (84, true), (89, true), (15, false), (21, false), (17, false), (125, true), (20, false)] else
  bif i == 2787 then [(24, false), (46, true), (57, true), (79, true), (22, false), (19, false), (17, false), (20, false)] else
  []

noncomputable def databaseRRRRRLLLR (i : Nat) : Clause :=
  bif i == 2788 then [(24, true), (12, false), (133, false), (22, false), (119, true), (21, false), (17, false), (192, true)] else
  bif i == 2789 then [(100, false), (24, false), (79, true), (22, false), (19, false), (114, true), (15, false), (21, false), (17, false), (20, false)] else
  bif i == 2790 then [(79, true), (22, false), (18, true), (15, false), (21, false), (17, false), (192, true), (20, false)] else
  bif i == 2791 then [(79, false), (74, true), (119, true), (15, false), (20, false), (21, false)] else
  bif i == 2792 then [(79, false), (119, true), (83, true), (15, false), (21, false), (20, false)] else
  bif i == 2793 then [(18, true), (15, false), (21, false), (17, false), (192, true), (20, false)] else
  []

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i.blt 2788 then databaseRRRRRLLLL i else databaseRRRRRLLLR i

noncomputable def databaseRRRRRLLRL (i : Nat) : Clause :=
  bif i == 2794 then [(15, false), (21, false), (17, false), (192, true), (20, false)] else
  bif i == 2795 then [(66, true), (22, false), (12, false), (17, false)] else
  bif i == 2796 then [(191, true), (102, true), (18, true), (15, true), (192, true), (20, false)] else
  bif i == 2797 then [(22, false), (119, true), (79, true), (18, true), (21, false), (17, false), (192, true), (20, false)] else
  bif i == 2798 then [(119, true), (79, true), (18, true), (21, false), (17, false), (192, true), (20, false)] else
  []

noncomputable def databaseRRRRRLLRR (i : Nat) : Clause :=
  bif i == 2799 then [(79, true), (18, true), (21, false), (17, false), (192, true), (20, false)] else
  bif i == 2800 then [(18, true), (21, false), (17, false), (192, true), (20, false)] else
  bif i == 2801 then [(21, false), (17, false), (20, false), (192, true)] else
  bif i == 2802 then [(17, false), (192, true), (20, false)] else
  bif i == 2803 then [(191, true), (119, true), (154, true), (14, false), (86, true), (15, false), (21, false), (20, false)] else
  bif i == 2804 then [(66, true), (11, false), (84, true), (15, false), (21, false), (20, false)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i.blt 2799 then databaseRRRRRLLRL i else databaseRRRRRLLRR i

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 2794 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRLL (i : Nat) : Clause :=
  bif i == 2805 then [(119, true), (154, true), (14, false), (94, false), (86, true), (15, false), (21, false), (20, false)] else
  bif i == 2806 then [(119, false), (79, true), (18, true), (15, false), (21, false), (192, true), (20, false)] else
  bif i == 2807 then [(25, true), (21, false), (192, true), (20, false)] else
  bif i == 2808 then [(79, true), (15, false), (21, false), (192, true), (20, false)] else
  bif i == 2809 then [(94, false), (83, false), (79, false), (15, false), (21, false), (20, false)] else
  []

noncomputable def databaseRRRRRLRLR (i : Nat) : Clause :=
  bif i == 2810 then [(119, true), (15, false), (21, false), (192, true), (20, false)] else
  bif i == 2811 then [(15, false), (21, false), (192, true), (20, false)] else
  bif i == 2812 then [(79, true), (21, false), (192, true), (20, false)] else
  bif i == 2813 then [(21, false), (192, true), (20, false)] else
  bif i == 2814 then [(15, false), (192, true), (20, false)] else
  bif i == 2815 then [(192, true), (20, false)] else
  []

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i.blt 2810 then databaseRRRRRLRLL i else databaseRRRRRLRLR i

noncomputable def databaseRRRRRLRRL (i : Nat) : Clause :=
  bif i == 2816 then [(79, false), (21, false), (113, true)] else
  bif i == 2817 then [(18, true), (17, false), (15, false), (20, false)] else
  bif i == 2818 then [(79, false), (15, false), (20, false)] else
  bif i == 2819 then [(15, false), (20, false)] else
  bif i == 2820 then [(20, false)] else
  bif i == 2821 then [(119, true)] else
  []

noncomputable def databaseRRRRRLRRR (i : Nat) : Clause :=
  bif i == 2822 then [(191, true)] else
  bif i == 2823 then [(127, true)] else
  bif i == 2824 then [(114, false)] else
  bif i == 2825 then [(145, true)] else
  bif i == 2826 then [(102, false)] else
  bif i == 2827 then [(84, false)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i.blt 2822 then databaseRRRRRLRRL i else databaseRRRRRLRRR i

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2816 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2805 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLLL (i : Nat) : Clause :=
  bif i == 2828 then [(192, true), (21, false), (17, false), (15, false)] else
  bif i == 2829 then [(66, true), (21, false), (79, true), (17, false), (15, false)] else
  bif i == 2830 then [(45, false), (56, false), (11, false), (67, true), (21, false)] else
  bif i == 2831 then [(21, false), (79, true), (17, false), (15, false)] else
  bif i == 2832 then [(66, true), (120, false), (18, true), (79, true), (17, false)] else
  []

noncomputable def databaseRRRRRRLLR (i : Nat) : Clause :=
  bif i == 2833 then [(79, true), (17, false), (15, false)] else
  bif i == 2834 then [(21, false), (17, false), (15, false)] else
  bif i == 2835 then [(17, false), (15, false)] else
  bif i == 2836 then [(192, true), (79, true), (21, false), (15, false)] else
  bif i == 2837 then [(94, false), (113, true), (21, false)] else
  bif i == 2838 then [(79, true), (21, false), (15, false)] else
  []

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i.blt 2833 then databaseRRRRRRLLL i else databaseRRRRRRLLR i

noncomputable def databaseRRRRRRLRL (i : Nat) : Clause :=
  bif i == 2839 then [(21, false), (15, false)] else
  bif i == 2840 then [(18, true), (79, true), (15, false)] else
  bif i == 2841 then [(79, true), (15, false)] else
  bif i == 2842 then [(15, false)] else
  bif i == 2843 then [(86, true)] else
  []

noncomputable def databaseRRRRRRLRR (i : Nat) : Clause :=
  bif i == 2844 then [(18, true), (21, false), (14, false), (17, false)] else
  bif i == 2845 then [(21, false), (79, true), (17, false)] else
  bif i == 2846 then [(79, true), (17, false)] else
  bif i == 2847 then [(21, false), (17, false)] else
  bif i == 2848 then [(17, false)] else
  bif i == 2849 then [(113, true)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2844 then databaseRRRRRRLRL i else databaseRRRRRRLRR i

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2839 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRLL (i : Nat) : Clause :=
  bif i == 2850 then [(192, false)] else
  bif i == 2851 then [(146, false)] else
  bif i == 2852 then [(179, false)] else
  bif i == 2853 then [(128, false)] else
  bif i == 2854 then [(139, false)] else
  []

noncomputable def databaseRRRRRRRLR (i : Nat) : Clause :=
  bif i == 2855 then [(120, false)] else
  bif i == 2856 then [(124, false)] else
  bif i == 2857 then [(136, false)] else
  bif i == 2858 then [(21, true)] else
  bif i == 2859 then [(122, false)] else
  bif i == 2860 then [(22, true)] else
  []

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2855 then databaseRRRRRRRLL i else databaseRRRRRRRLR i

noncomputable def databaseRRRRRRRRL (i : Nat) : Clause :=
  bif i == 2861 then [(91, false)] else
  bif i == 2862 then [(24, true)] else
  bif i == 2863 then [(25, true)] else
  bif i == 2864 then [(88, false)] else
  bif i == 2865 then [(19, true)] else
  bif i == 2866 then [(18, true)] else
  []

noncomputable def databaseRRRRRRRRR (i : Nat) : Clause :=
  bif i == 2867 then [(131, false)] else
  bif i == 2868 then [(135, true)] else
  bif i == 2869 then [(133, true)] else
  bif i == 2870 then [(30, true)] else
  bif i == 2871 then [(27, true)] else
  bif i == 2872 then [] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i.blt 2867 then databaseRRRRRRRRL i else databaseRRRRRRRRR i

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  bif i.blt 2861 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  bif i.blt 2850 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  bif i.blt 2828 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  bif i.blt 2783 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i.blt 2693 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 2513 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 2154 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 1436 then databaseL i else databaseR i

private theorem block752 {env : Nat → Bool}
    (prior : PrefixSat database env 752) : PrefixSat database env 760 :=
  Rup.checkBlock_sound prior
    [
      [292, 295, 287, 289, 281, 282, 284, 285, 15],
      [270, 273, 265, 267, 259, 260, 262, 263, 10],
      [753, 752, 309],
      [213, 216, 208, 210, 202, 203, 205, 206, 5],
      [755, 224],
      [191, 194, 186, 188, 180, 181, 183, 184, 0],
      [757, 755, 230],
      [758, 754, 361]
    ] (by decide +kernel)

private theorem block760 {env : Nat → Bool}
    (prior : PrefixSat database env 760) : PrefixSat database env 768 :=
  Rup.checkBlock_sound prior
    [
      [759, 716],
      [466, 471, 455, 458, 433, 450, 452, 444, 445, 428, 448, 24, 425],
      [502, 501, 447, 448, 28],
      [467, 455, 459, 472, 445, 433, 436, 428, 430, 422, 425, 426, 21],
      [450, 448, 447, 452, 501, 502, 27],
      [763, 450, 448, 467, 462, 445, 446, 458, 472, 433, 436, 428, 430, 423, 425, 56],
      [763, 450, 452, 447, 448, 765, 25, 444, 458, 472, 433, 436, 428, 430, 422, 425, 426, 21],
      [766, 760, 607]
    ] (by decide +kernel)

private theorem block768 {env : Nat → Bool}
    (prior : PrefixSat database env 768) : PrefixSat database env 776 :=
  Rup.checkBlock_sound prior
    [
      [433, 436, 428, 430, 422, 423, 425, 426, 20],
      [428, 426, 425, 430, 422, 423, 20],
      [281, 299, 296, 283, 289, 135, 137, 525, 531, 542],
      [505, 504, 523, 524, 32],
      [760, 505, 504, 426, 425, 293, 296, 288, 282, 286, 155, 111, 139, 424, 503, 447, 440, 519, 450, 558, 459, 626, 479],
      [766, 768, 758, 753, 458, 605, 616, 731, 478, 473, 363, 440, 459, 311, 424, 450, 155, 447, 282, 139, 297, 286, 288],
      [766, 753, 758, 604, 737, 364, 312, 294, 298, 311, 282, 363, 155, 731, 424, 615, 440, 478],
      [768, 758, 753, 428, 425, 773, 458, 285, 537, 430, 557, 625, 558, 538, 531, 137, 290, 774, 291, 286, 139, 447, 450, 459, 473, 479, 615, 440, 731, 424, 363, 155, 311, 282, 297]
    ] (by decide +kernel)

private theorem block776 {env : Nat → Bool}
    (prior : PrefixSat database env 776) : PrefixSat database env 784 :=
  Rup.checkBlock_sound prior
    [
      [753, 282, 287, 296, 311, 316, 300, 297, 283, 290, 150, 132, 260, 267, 274],
      [768, 758, 753, 537, 551, 624, 474, 459, 473, 614, 737, 364, 312, 615, 552, 463, 538, 446, 531, 136, 137, 283, 290, 301],
      [766, 753, 758, 768, 282, 603, 742, 365, 313, 298, 302, 312, 283, 364, 136, 737, 446, 614, 462, 473],
      [766, 758, 526, 155, 282, 95, 502, 515, 516, 507, 771, 537, 551, 504, 519, 503, 527, 428, 430, 426, 90, 138, 285, 776, 363, 731, 777, 450, 447, 139, 286, 288, 297, 778, 291, 132, 137, 166, 267, 531, 260, 538, 274, 552, 317, 604, 364, 737],
      [214, 265, 267, 263, 127, 210, 211, 217, 205, 203, 101],
      [260, 259, 127, 211, 205, 206, 8],
      [260, 259, 205, 206, 7, 73, 210, 203, 217],
      [263, 262, 259, 214, 209, 782, 208, 211, 217, 203, 73, 41, 207]
    ] (by decide +kernel)

private theorem block784 {env : Nat → Bool}
    (prior : PrefixSat database env 784) : PrefixSat database env 792 :=
  Rup.checkBlock_sound prior
    [
      [537, 557, 515, 516, 552, 509, 538, 137, 531],
      [285, 287, 300, 282, 283, 297, 78, 288, 286],
      [203, 202, 186, 188, 183, 184, 2],
      [69, 122, 183, 189],
      [524, 523, 529, 531, 526, 527, 35],
      [455, 458, 450, 452, 444, 445, 447, 448, 25],
      [768, 789, 478, 440, 473, 462, 181, 180, 263, 262, 49, 422, 424, 437, 120, 428, 203, 426, 217, 82, 210, 446, 141],
      [287, 263, 262, 293, 296, 290, 281, 282, 13]
    ] (by decide +kernel)

private theorem block792 {env : Nat → Bool}
    (prior : PrefixSat database env 792) : PrefixSat database env 800 :=
  Rup.checkBlock_sound prior
    [
      [768, 789, 757, 766, 263, 49, 422, 262, 473, 478, 790, 462, 440, 437, 231, 424, 428, 374, 425, 426, 737, 82, 604, 444, 446, 562, 459, 130, 450, 452, 447, 111, 134, 503, 504, 520, 507],
      [556, 515, 516, 551, 507, 509, 537, 771],
      [534, 537, 788],
      [794, 545],
      [794, 793, 551, 501, 502, 512, 507, 509, 504, 505, 30],
      [220, 203, 204, 217, 208, 210, 205, 206, 6],
      [758, 789, 796, 757, 181, 180, 363, 731, 624, 484, 263, 49, 792, 614, 737, 374, 231, 214, 209, 797, 97, 120, 205, 207, 424, 211, 440, 441, 141, 479, 430, 445, 157, 459, 447, 450],
      [796, 766, 603]
    ] (by decide +kernel)

private theorem block800 {env : Nat → Bool}
    (prior : PrefixSat database env 800) : PrefixSat database env 808 :=
  Rup.checkBlock_sound prior
    [
      [799, 742],
      [800, 758, 365],
      [209, 205, 207, 211, 157, 127, 447, 453],
      [789, 796, 758, 755, 757, 263, 47, 798, 261, 180, 363, 731, 624, 484, 262, 440, 441, 478, 479, 428, 430, 614, 456, 425, 737, 364, 374, 322, 236, 231, 278, 192, 214, 220, 267, 187, 802, 97, 124, 204, 185, 71],
      [428, 430, 426, 157, 82, 447, 446, 450, 463],
      [796, 768, 789, 794, 624, 474, 263, 49, 422, 262, 208, 210, 206, 141, 445, 804, 437, 478, 479, 615, 462, 459, 557, 446, 764, 148, 516, 509],
      [796, 768, 789, 794, 805, 624, 474, 263, 49, 422, 262, 214, 209, 217, 203, 97, 205, 207, 211, 141, 445, 804, 437, 478, 479, 615, 462, 459, 557, 446, 764, 148, 516, 509],
      [758, 757, 800, 766, 796, 794, 768, 789, 363, 731, 263, 49, 422, 47, 262, 180, 798, 261, 803, 424, 806, 231, 374, 375, 737, 322, 604, 614, 278, 557, 473, 478, 267, 437, 428, 430, 426, 82, 444, 459, 452, 764, 132, 516, 509]
    ] (by decide +kernel)

private theorem block808 {env : Nat → Bool}
    (prior : PrefixSat database env 808) : PrefixSat database env 816 :=
  Rup.checkBlock_sound prior
    [
      [755, 757, 236, 231, 195, 186, 786, 183, 217, 124, 208, 205],
      [766, 796, 794, 768, 789, 425, 426, 808, 374, 737, 604, 614, 557, 473, 478, 440, 424, 82, 444, 459, 450, 764, 447, 516, 134, 507, 504],
      [758, 789, 796, 794, 755, 757, 263, 49, 422, 262, 363, 731, 624, 484, 438, 429, 807, 809, 428, 431, 437, 441, 478, 479, 424, 615, 614, 462, 557, 737, 519, 374, 236, 231, 808, 195, 427, 786, 82, 217, 444, 446, 210, 459, 147, 452, 764, 503, 784, 135, 524],
      [801, 753, 313],
      [755, 757, 236, 231, 198, 195, 797, 186, 188, 786, 183, 184, 217, 1, 210, 182, 122, 120, 431, 424, 442],
      [462, 445, 446, 459, 82, 450, 427, 448, 56],
      [758, 796, 789, 794, 422, 362, 724, 633, 490, 428, 437, 478, 812, 373, 731, 624, 615, 484, 479, 557, 438, 441, 456, 519, 429, 431, 424, 813, 130, 502, 503, 516, 87, 509, 448, 132, 453],
      [450, 452, 764, 447, 132, 517, 134, 510, 504]
    ] (by decide +kernel)

private theorem block816 {env : Nat → Bool}
    (prior : PrefixSat database env 816) : PrefixSat database env 824 :=
  Rup.checkBlock_sound prior
    [
      [768, 796, 794, 444, 624, 474, 463, 459, 446, 473, 125, 130, 614, 615, 797, 737, 557, 383, 519, 237, 503, 195, 159, 186, 184],
      [766, 789, 794, 605, 563, 450, 764, 815, 447, 430, 134, 437, 504, 478, 507, 615, 516, 557],
      [82, 816],
      [796, 789, 422, 814, 425, 426, 808, 373, 731, 624, 484, 817, 818, 424, 440, 441, 479, 430, 459, 444, 445, 22],
      [789, 440, 426, 425, 484, 479, 441, 459, 430, 444, 445, 22],
      [263, 262, 214, 797, 209, 97, 207, 205, 42, 208, 202, 217],
      [796, 768, 794, 426, 425, 624, 474, 263, 49, 262, 820, 463, 424, 82, 444, 446, 459, 130, 473, 502, 615, 515, 557, 552, 519, 535, 503, 153, 166, 532, 527],
      [263, 49, 422, 262, 425, 822, 817]
    ] (by decide +kernel)

private theorem block824 {env : Nat → Bool}
    (prior : PrefixSat database env 824) : PrefixSat database env 832 :=
  Rup.checkBlock_sound prior
    [
      [753, 789, 796, 757, 310, 263, 262, 47, 49, 259, 422, 810, 316, 277, 274, 261, 267, 819, 180, 181, 821, 231, 373, 731, 624, 484, 438, 429, 823, 431, 428, 437, 441, 478, 479, 424, 614, 813, 805, 120, 737, 141, 203, 383, 232, 221, 218, 204, 211, 42, 206],
      [789, 796, 753, 755, 757, 428, 285, 791, 290, 288, 286, 824, 263, 437, 438, 478, 431, 614, 785, 737, 311, 374, 236, 231, 821, 180, 195, 188, 786, 122, 217, 210],
      [755, 757, 236, 231, 195, 797, 786, 101, 217, 205, 208],
      [215, 263, 262, 75, 44, 212, 206, 207, 211, 101, 218, 203],
      [757, 263, 231, 826, 821, 180],
      [757, 753, 828, 791, 824, 310, 287, 383, 374, 232, 311, 827, 300, 283],
      [766, 794, 796, 768, 789, 624, 484, 605, 563, 288, 286, 285, 290, 263, 262, 825, 422, 423, 829, 737, 614, 473, 478, 456, 434, 451, 429, 431, 19, 813, 427, 109, 815, 449, 459, 56, 444],
      [768, 789, 423, 422, 263, 262, 473, 478, 456, 434, 451, 429, 431, 19, 813, 427, 109, 447, 449, 450, 56, 459, 444]
    ] (by decide +kernel)

private theorem block832 {env : Nat → Bool}
    (prior : PrefixSat database env 832) : PrefixSat database env 840 :=
  Rup.checkBlock_sound prior
    [
      [796, 758, 757, 263, 422, 831, 614, 737, 364, 374, 317, 231, 826, 300, 214, 797, 180, 283, 97, 75, 205, 211],
      [789, 796, 758, 428, 285, 791, 290, 288, 286, 824, 287, 263, 624, 484, 830, 267, 274, 316, 832, 437, 438, 478, 431, 614, 785, 737, 317, 364],
      [758, 753, 757, 791, 310, 287, 263, 262, 363, 373, 311, 316, 231, 300, 274, 214, 283, 267, 75, 44, 211, 206],
      [444, 445, 82, 53, 424],
      [796, 624, 437, 817, 479, 459],
      [768, 796, 789, 753, 285, 288, 286, 791, 290, 824, 834, 731, 833, 426, 425, 624, 484, 474, 287, 263, 262, 311, 316, 300, 785, 274, 283, 430, 267, 441, 835, 836, 422, 423, 53, 82, 108, 446, 448, 463, 450],
      [794, 563, 450, 452, 764, 447, 517, 134, 508, 504, 506, 507, 89, 520, 516, 503, 558, 115, 166, 524, 527, 538, 529],
      [768, 789, 484, 441, 835, 474, 53, 838, 463, 459, 446, 479, 82, 437, 423]
    ] (by decide +kernel)

private theorem block840 {env : Nat → Bool}
    (prior : PrefixSat database env 840) : PrefixSat database env 848 :=
  Rup.checkBlock_sound prior
    [
      [766, 796, 789, 794, 624, 484, 605, 441, 835, 839, 422, 437, 478, 479, 615, 459, 557, 450, 764, 516, 447, 507, 134, 504],
      [758, 794, 766, 450, 764, 817, 447, 267, 134, 274, 504, 317, 507, 364, 516, 737, 557, 604],
      [768, 796, 758, 757, 285, 791, 290, 288, 286, 824, 263, 262, 834, 731, 624, 833, 425, 426, 837, 840, 430, 769, 785, 841, 820, 835, 459, 473, 614, 737, 364, 374, 317, 231, 274, 267, 808, 821, 180],
      [757, 768, 753, 796, 285, 791, 310, 290, 842, 783, 231, 373, 731, 624, 288, 286, 824, 263, 262, 426, 820, 840, 835, 430, 459, 785, 473, 311, 614, 374, 737],
      [789, 428, 478, 831, 437],
      [789, 796, 757, 753, 285, 791, 310, 290, 842, 783, 231, 373, 731, 624, 484, 259, 288, 286, 824, 287, 263, 262, 844, 614, 737, 383, 374, 232, 311, 215, 300, 785, 283, 431, 75, 434, 438, 212, 479, 422, 423, 459, 76, 445, 207, 105],
      [845, 425, 843],
      [766, 794, 789, 450, 447, 764, 605, 262, 134, 504, 507, 516, 557, 615, 478, 844, 440, 426, 79, 838, 424]
    ] (by decide +kernel)

private theorem block848 {env : Nat → Bool}
    (prior : PrefixSat database env 848) : PrefixSat database env 856 :=
  Rup.checkBlock_sound prior
    [
      [757, 789, 796, 753, 285, 791, 290, 288, 286, 824, 310, 263, 262, 842, 259, 783, 231, 373, 731, 624, 484, 435, 846, 847, 425, 844, 614, 737, 374, 311, 785, 431, 432, 438, 427, 423, 79],
      [796, 789, 794, 764, 452, 624, 615, 484, 557, 435, 516, 432, 507, 509, 784, 771],
      [757, 263, 262, 79, 76, 427, 206, 208, 849, 731, 373, 231, 214, 217, 209, 211, 203, 207, 41],
      [423, 439, 429, 432, 442, 780, 424],
      [796, 789, 758, 753, 757, 423, 425, 450, 447, 452, 310, 362, 724, 633, 490, 363, 373, 311, 316, 231, 300, 274, 220, 283, 267, 851, 427, 145, 203, 204, 217, 210, 127, 431, 442, 438, 424, 485, 53, 126, 462, 446],
      [753, 796, 789, 425, 844, 450, 447, 764, 452, 791, 824, 310, 287, 850, 423, 852, 731, 624, 615, 849, 484, 427, 438, 151, 431, 524, 784],
      [758, 796, 789, 794, 764, 515, 452, 260, 791, 262, 425, 844, 614, 737, 364, 322, 853, 261, 277, 278, 316, 267, 363, 731, 624, 615, 849, 484, 557, 552, 427, 516, 507, 509, 771, 132, 538, 431, 529, 434, 438, 527, 479, 422, 423, 154, 462, 53, 446],
      [794, 758, 753, 757, 507, 516, 557, 362, 724, 616, 615, 563, 731, 517, 363, 373, 510, 311, 231, 808, 300, 214, 181, 283, 209, 168, 207]
    ] (by decide +kernel)

private theorem block856 {env : Nat → Bool}
    (prior : PrefixSat database env 856) : PrefixSat database env 864 :=
  Rup.checkBlock_sound prior
    [
      [753, 758, 757, 310, 363, 373, 316, 231, 277, 217, 261, 203, 145],
      [766, 794, 753, 450, 447, 134, 504, 764, 605, 563, 517, 510, 448, 311, 316, 300, 274, 283, 267, 112, 817, 423],
      [753, 794, 766, 768, 789, 757, 260, 791, 824, 310, 287, 263, 262, 450, 764, 447, 448, 854, 134, 129, 504, 205, 507, 208, 516, 557, 604, 737, 855, 473, 478, 844, 462, 440, 426, 856, 731, 857, 374, 231, 808, 214, 180, 181, 211, 141, 156, 446, 424, 82],
      [757, 263, 262, 231, 808, 214, 180, 181, 211, 141, 156, 446, 422, 82, 56, 438, 426, 431],
      [768, 789, 262, 473, 478, 844, 459, 440, 426, 835],
      [757, 755, 262, 808, 181, 180, 236, 192, 187, 231, 220, 263, 205, 206, 97, 124, 76, 204, 185, 261, 68, 278, 267],
      [757, 262, 808, 180, 231, 214, 209, 263, 861, 211, 208, 859, 141, 217, 448, 445, 446, 202, 203, 460, 97, 453, 207, 162, 148, 504, 510],
      [768, 423, 214, 209, 474, 263, 262, 208, 211, 217, 141, 203, 445, 97, 460, 459, 207, 453, 479, 73, 440, 437, 261, 424, 430, 278, 780]
    ] (by decide +kernel)

private theorem block864 {env : Nat → Bool}
    (prior : PrefixSat database env 864) : PrefixSat database env 872 :=
  Rup.checkBlock_sound prior
    [
      [768, 474, 263, 262, 448, 863, 205, 97, 129, 203, 449, 217, 451, 210, 460, 141, 445],
      [263, 262, 156, 141, 424, 445, 440, 459, 479],
      [789, 796, 768, 794, 757, 231, 214, 860, 615, 557, 513, 624, 474, 463, 484, 263, 262, 808, 180, 181, 862, 864, 865, 210, 211, 217, 205, 203, 97],
      [789, 484, 425, 428, 441, 438, 437, 429, 479, 427, 459, 835],
      [209, 263, 262, 444, 445, 105, 205, 207, 211, 148, 147, 509, 501, 516],
      [796, 794, 757, 860, 615, 557, 624, 262, 231, 214, 866, 425, 867, 422, 423, 868, 459, 479, 434, 429, 431, 427, 19],
      [753, 768, 426, 428, 474, 463, 791, 310, 287, 263, 262, 460, 459, 451, 479, 434, 437, 429, 431, 422, 427, 81, 108, 446, 449, 131, 134, 129, 501, 504, 855],
      [796, 753, 757, 789, 484, 791, 310, 860, 614, 737, 383, 232, 824, 263, 262, 79, 426, 870, 444, 445, 81, 431, 438, 422, 868, 126, 218, 202]
    ] (by decide +kernel)

private theorem block872 {env : Nat → Bool}
    (prior : PrefixSat database env 872) : PrefixSat database env 880 :=
  Rup.checkBlock_sound prior
    [
      [263, 262, 445, 81, 430, 431, 441, 426, 835],
      [758, 796, 768, 789, 794, 753, 791, 858, 860, 614, 737, 364, 322, 260, 824, 287, 263, 262, 624, 474, 484, 463, 615, 557, 519, 869, 374, 311, 316, 300, 277, 274, 283, 261, 267, 871, 423, 438, 867, 872, 460, 459, 836, 479, 430, 440, 81, 424, 446, 131, 501, 503, 516, 58, 509, 448, 132, 453],
      [220, 202, 204, 217, 97, 208, 205],
      [208, 210, 205, 127, 129, 453, 447],
      [757, 231, 214, 209, 263, 262, 425, 426, 808, 79, 180, 874, 121, 424, 440, 480, 460, 875, 217, 203, 97, 73, 207],
      [263, 262, 203, 786, 73, 195, 207, 180, 97],
      [755, 757, 459, 485, 231, 220, 263, 236, 214, 209, 877, 217, 210, 208, 205, 41, 204, 262, 206, 76, 81, 876, 428, 441, 437, 480, 463, 446, 424, 126],
      [755, 757, 459, 485, 231, 220, 263, 236, 214, 209, 877, 217, 210, 208, 205, 41, 204, 262, 206, 76, 438, 878, 430, 431, 441, 425, 424, 808, 121, 180]
    ] (by decide +kernel)

private theorem block880 {env : Nat → Bool}
    (prior : PrefixSat database env 880) : PrefixSat database env 888 :=
  Rup.checkBlock_sound prior
    [
      [796, 789, 758, 753, 755, 757, 285, 791, 310, 362, 724, 633, 490, 287, 263, 262, 288, 290, 286, 824, 848, 260, 858, 873, 731, 363, 373, 311, 316, 236, 231, 300, 277, 274, 214, 220, 283, 261, 267, 209, 877, 217, 208, 210, 205, 206, 41, 76, 204, 423, 879, 444, 445, 126, 81, 141, 424, 180, 442, 808, 431, 425],
      [444, 445, 105, 424, 441, 428, 430, 425, 426, 22],
      [796, 789, 426, 624, 440, 820, 478, 450, 452, 764, 615, 447, 784, 151, 524],
      [801, 450, 452, 448, 780, 156, 274, 182, 318, 121, 301, 283],
      [768, 796, 758, 753, 282, 297, 311, 363, 731, 624, 474, 425, 426, 882, 424, 21, 883, 463, 459, 446, 473, 126, 614, 283, 737, 301, 364, 312],
      [753, 758, 796, 789, 282, 297, 311, 363, 731, 624, 484, 423, 884, 428, 441, 437, 424, 479, 883, 459],
      [755, 757, 789, 796, 758, 753, 263, 262, 236, 231, 198, 214, 220, 783, 209, 877, 217, 208, 210, 205, 206, 45, 41, 76, 282, 204, 423, 297, 311, 363, 731, 624, 484, 881, 885, 430, 441, 437, 424, 478, 479, 105, 614, 462, 737, 446, 364, 126, 312, 283, 301],
      [263, 262, 281, 282, 13]
    ] (by decide +kernel)

private theorem block888 {env : Nat → Bool}
    (prior : PrefixSat database env 888) : PrefixSat database env 896 :=
  Rup.checkBlock_sound prior
    [
      [434, 430, 437, 431, 423, 426, 79],
      [434, 429, 262, 888, 456, 451, 263, 79, 813, 426, 427, 428, 437, 422, 109, 447, 449, 450, 56, 459, 444],
      [753, 766, 796, 768, 789, 887, 297, 311, 262, 886, 374, 737, 604, 614, 473, 478, 888, 440, 889, 423, 424, 437, 428, 425, 426, 21, 445, 459, 450, 452, 764, 447, 784, 151, 524],
      [753, 800, 766, 794, 764, 452, 311, 375, 374, 317, 737, 274, 604, 267, 557, 132, 516, 509],
      [801, 757, 259, 323, 263, 262, 450, 452, 448, 891, 231, 214, 780, 278, 261, 797, 826, 101, 181, 205, 156, 211],
      [753, 768, 796, 758, 423, 259, 311, 440, 437, 424, 428, 425, 426, 21, 445, 892, 459, 473, 614, 737, 364, 374, 317, 277, 274, 261, 267, 828],
      [753, 758, 755, 757, 259, 311, 364, 374, 317, 236, 231, 277, 274, 261, 267, 821, 180, 195, 188, 786, 122, 217, 210],
      [188, 786, 122, 217, 210]
    ] (by decide +kernel)

private theorem block896 {env : Nat → Bool}
    (prior : PrefixSat database env 896) : PrefixSat database env 904 :=
  Rup.checkBlock_sound prior
    [
      [214, 210, 211, 217, 205, 203, 97],
      [456, 452, 453, 459, 448, 444, 56, 82, 427],
      [766, 794, 789, 796, 768, 755, 757, 801, 231, 214, 209, 236, 192, 262, 887, 297, 890, 894, 737, 614, 473, 478, 893, 434, 429, 897, 813, 604, 557, 259, 323, 263, 127, 267, 274, 278, 318, 261, 301, 797, 125, 283, 72, 183, 186, 189, 195, 180, 874, 97, 162, 207, 504, 142, 507, 444, 516, 459, 764],
      [755, 757, 263, 236, 231, 898, 210, 896, 217, 180, 786, 195],
      [796, 768, 789, 890, 259, 887, 297, 263, 262, 894, 737, 614, 473, 478, 456, 434, 893, 451, 429, 813, 899, 891, 459, 444, 82, 426, 427, 428, 56, 437, 449, 422, 109],
      [768, 789, 430, 263, 262, 473, 478, 462, 434, 437, 431, 422, 423, 426, 82, 444, 446, 459, 109, 450, 447],
      [789, 796, 758, 753, 755, 757, 263, 887, 297, 311, 890, 363, 259, 731, 624, 484, 900, 430, 441, 901, 614, 737, 364, 374, 312, 317, 236, 231, 301, 277, 274, 198, 261, 267, 828, 797, 821, 424, 180, 182, 195, 120, 186, 786, 283, 183, 217, 72, 210],
      [214, 210, 211, 217, 206, 202, 42]
    ] (by decide +kernel)

private theorem block904 {env : Nat → Bool}
    (prior : PrefixSat database env 904) : PrefixSat database env 912 :=
  Rup.checkBlock_sound prior
    [
      [755, 757, 262, 231, 903, 214, 209, 236, 192, 187, 263, 202, 786, 42, 195, 207, 180, 181, 68, 69, 185],
      [757, 753, 758, 796, 789, 259, 231, 880, 312, 301, 902, 262, 311, 317, 363, 277, 274, 731, 261, 267, 624, 797, 484, 438, 431, 425, 904, 217, 208, 206, 44, 281, 283, 298, 120, 291, 181, 286, 808],
      [755, 757, 231, 236, 285, 791, 322, 880, 902, 263, 262, 905, 294, 297, 291, 281, 282, 286, 12, 267, 278, 261, 797, 75, 120, 210, 181, 217, 195, 786],
      [753, 758, 796, 789, 880, 301, 902, 263, 262, 120, 282, 283, 297, 298, 311, 291, 363, 286, 731, 75, 624, 211, 484, 205, 206, 438, 70, 431, 189, 425, 183, 124],
      [758, 796, 789, 430, 437, 316, 317, 363, 294, 297, 731, 291, 282, 624, 286, 484, 479, 438, 456, 431, 425, 426, 107, 103, 453, 211, 447, 205, 129],
      [753, 758, 796, 789, 209, 192, 880, 301, 263, 262, 203, 786, 195, 181, 907, 260, 274, 267, 11, 282, 283, 297, 311, 363, 731, 624, 484, 438, 431, 425, 104, 206, 207, 211, 41],
      [755, 757, 753, 758, 796, 789, 880, 312, 301, 902, 285, 791, 263, 262, 236, 231, 214, 906, 908, 909, 217, 208, 210, 205, 206, 43, 7, 282, 283, 260, 297, 274, 311, 267, 363, 104, 731, 425, 624, 431, 484, 438],
      [758, 753, 796, 789, 794, 614, 737, 364, 430, 880, 902, 285, 791, 310, 263, 262, 437, 910, 373, 374, 731, 311, 316, 624, 615, 294, 297, 484, 479, 557, 291, 281, 282, 438, 456, 513, 286, 12, 431, 267, 425, 426, 274, 259, 107, 453, 447, 448, 134, 112, 504, 510]
    ] (by decide +kernel)

private theorem block912 {env : Nat → Bool}
    (prior : PrefixSat database env 912) : PrefixSat database env 920 :=
  Rup.checkBlock_sound prior
    [
      [444, 445, 126, 125, 204],
      [425, 426, 107, 453, 447, 448, 134, 112, 504, 510],
      [757, 753, 796, 768, 789, 794, 911, 422, 285, 791, 310, 614, 737, 383, 232, 880, 902, 263, 262, 373, 374, 731, 311, 316, 624, 615, 294, 297, 474, 484, 557, 291, 281, 282, 435, 513, 286, 12, 432, 267, 274, 259, 260, 75, 210, 221, 912, 460, 913, 431, 434, 479, 459, 450, 452, 764, 448, 107, 516, 427, 509, 112],
      [757, 755, 236, 198, 231, 797, 120, 181, 182, 195, 186, 188, 183, 184, 1],
      [755, 757, 231, 236, 195, 808, 786, 427, 217, 103, 210],
      [208, 210, 205, 43],
      [757, 758, 796, 789, 914, 231, 911, 422, 614, 737, 364, 880, 902, 285, 791, 263, 262, 11, 267, 915, 260, 274, 316, 317, 363, 294, 731, 291, 624, 286, 484, 435, 432, 916, 180, 917, 297, 217, 281, 202, 121],
      [202, 786, 121, 195, 180]
    ] (by decide +kernel)

private theorem block920 {env : Nat → Bool}
    (prior : PrefixSat database env 920) : PrefixSat database env 928 :=
  Rup.checkBlock_sound prior
    [
      [796, 758, 753, 757, 755, 914, 236, 192, 187, 231, 220, 198, 911, 422, 880, 614, 737, 364, 312, 301, 902, 263, 918, 282, 283, 297, 298, 317, 291, 286, 919, 217, 208, 210, 205, 206, 75, 41, 260, 204, 274, 121, 267, 182, 100, 68, 185],
      [753, 259, 880, 312, 301, 902, 263, 262, 282, 283, 297, 298, 317, 291, 277, 274, 286, 261, 267, 75, 903],
      [796, 758, 757, 880, 285, 791, 263, 262, 614, 737, 364, 322, 914, 231, 920, 921, 915, 261, 277, 278, 317, 267, 297, 12, 281],
      [214, 210, 211, 217, 205, 202, 71, 124, 185],
      [801, 800, 755, 880, 297, 323, 902, 263, 262, 277, 278, 318, 317, 267, 298, 375, 291, 236, 286, 192, 808, 187, 180, 181, 923, 141, 156, 445, 448, 459, 450],
      [753, 766, 794, 462, 880, 297, 311, 924, 261, 797, 915, 125, 374, 445, 446, 737, 459, 604, 450, 764, 557, 447, 516, 88, 509],
      [766, 794, 462, 797, 915, 125, 374, 445, 446, 737, 459, 604, 450, 764, 557, 447, 516, 88, 509],
      [450, 764, 448, 516, 112, 509]
    ] (by decide +kernel)

private theorem block928 {env : Nat → Bool}
    (prior : PrefixSat database env 928) : PrefixSat database env 936 :=
  Rup.checkBlock_sound prior
    [
      [801, 758, 800, 766, 794, 214, 456, 880, 902, 285, 791, 263, 262, 259, 925, 281, 12, 267, 274, 316, 926, 261, 278, 322, 323, 364, 375, 294, 737, 291, 604, 286, 557, 808, 180, 927, 459, 444, 445, 23, 141, 453, 211, 447, 205, 129],
      [801, 444, 445, 126, 125, 23, 281, 260, 453, 274, 447, 318, 298, 291, 286, 103, 129, 211, 205],
      [794, 766, 753, 758, 462, 456, 880, 902, 263, 262, 214, 928, 11, 917, 267, 217, 202, 203, 929, 459, 450, 452, 764, 447, 107, 162, 57, 286, 504, 446, 291, 507, 126, 516, 281, 557, 298, 604, 312, 737, 364],
      [794, 563, 450, 452, 764, 447, 448, 517, 57, 446, 88, 26, 509, 510, 516, 520, 505, 558, 503, 155, 63, 526, 524, 529, 538],
      [757, 753, 880, 902, 285, 791, 310, 263, 262, 383, 374, 232, 311, 316, 294, 297, 291, 281, 286, 12, 129, 267, 205, 274, 208, 259, 260, 221, 912],
      [753, 757, 766, 794, 462, 456, 285, 791, 310, 930, 231, 373, 731, 605, 931, 459, 444, 445, 23, 453, 447, 448, 88, 509, 512, 932, 737, 604, 557, 552, 513, 516, 510, 501, 502, 504, 93, 135, 531, 524, 538],
      [800, 753, 766, 794, 375, 374, 312, 737, 298, 604, 291, 557, 286, 513, 134, 510, 504],
      [794, 811, 509, 512, 557, 552, 513, 516, 510, 501, 504, 93, 134, 531, 286, 538, 291, 523, 302, 136, 283]
    ] (by decide +kernel)

private theorem block936 {env : Nat → Bool}
    (prior : PrefixSat database env 936) : PrefixSat database env 944 :=
  Rup.checkBlock_sound prior
    [
      [755, 757, 766, 758, 753, 880, 282, 297, 311, 902, 262, 444, 445, 23, 453, 447, 448, 88, 934, 236, 231, 935, 604, 737, 364, 312, 921, 301, 298, 283, 291, 919, 286, 217, 129, 208, 205],
      [768, 789, 753, 758, 766, 794, 796, 430, 880, 902, 262, 922, 473, 478, 456, 462, 434, 437, 431, 422, 425, 426, 933, 282, 297, 311, 363, 731, 605, 563, 936, 459, 450, 452, 764, 447, 448, 517, 57, 446, 88, 26, 509, 510, 520, 516, 504, 505, 503, 558, 134, 63, 541, 286, 525, 291, 778],
      [789, 753, 758, 757, 796, 448, 447, 430, 937, 423, 437, 478, 614, 737, 364, 312, 880, 902, 285, 791, 310, 287, 262, 282, 297, 298, 311, 291, 363, 374, 286, 731, 231, 808, 129, 134, 624, 214, 180, 181, 205, 504, 211, 855, 865, 764],
      [758, 757, 796, 789, 423, 437, 478, 614, 737, 363, 374, 731, 231, 808, 624, 214, 181, 484, 211, 441, 156, 424],
      [789, 753, 757, 796, 425, 938, 448, 447, 426, 285, 791, 310, 430, 937, 423, 437, 478, 614, 737, 383, 232, 880, 263, 262, 129, 205, 939, 311, 316, 297, 281, 12, 267, 274, 259, 107, 103, 452, 211, 214, 218, 231, 237, 919, 373, 424, 731, 820, 624],
      [753, 758, 755, 757, 796, 789, 425, 430, 937, 423, 437, 478, 614, 737, 364, 312, 880, 902, 263, 262, 938, 940, 286, 291, 294, 298, 311, 317, 281, 363, 374, 12, 731, 236, 231, 267, 624, 274, 484, 259, 441, 917, 424, 217, 919],
      [753, 758, 755, 757, 796, 364, 312, 263, 262, 294, 298, 311, 317, 281, 282, 363, 374, 12, 731, 236, 231, 267, 624, 274, 820, 259, 424, 917, 919, 217],
      [450, 426, 479, 820, 456, 459, 424, 453, 445, 55]
    ] (by decide +kernel)

private theorem block944 {env : Nat → Bool}
    (prior : PrefixSat database env 944) : PrefixSat database env 952 :=
  Rup.checkBlock_sound prior
    [
      [789, 796, 758, 753, 755, 757, 430, 937, 423, 437, 478, 614, 737, 880, 902, 285, 791, 310, 362, 724, 633, 263, 262, 426, 941, 450, 942, 291, 286, 943, 624, 731, 363, 373, 311, 316, 236, 231, 297, 281, 282, 12, 267, 274, 259, 917, 107, 217, 453, 919, 456, 424, 485, 441],
      [789, 796, 758, 753, 755, 757, 880, 285, 791, 310, 362, 724, 633, 490, 263, 262, 937, 423, 944, 431, 442, 438, 424, 484, 624, 731, 363, 373, 311, 316, 236, 231, 297, 281, 282, 12, 267, 274, 259, 917, 919, 217],
      [753, 945, 880, 902, 285, 791, 263, 262, 311, 316, 294, 297, 291, 281, 282, 286, 78, 12, 260, 267, 274],
      [945, 880, 902, 263, 262, 294, 297, 291, 281, 282, 286, 78, 12, 267, 278, 261, 917, 919, 217],
      [263, 262, 12, 267, 274, 259, 917, 919, 217],
      [181, 180, 447, 448, 157, 156, 206, 211],
      [757, 456, 451, 231, 214, 263, 262, 916, 180, 949, 450, 453, 459, 107, 444, 445, 427, 24, 141, 449, 211, 157, 206],
      [456, 450, 453, 459, 143, 445, 185, 55, 124, 427]
    ] (by decide +kernel)

private theorem block952 {env : Nat → Bool}
    (prior : PrefixSat database env 952) : PrefixSat database env 960 :=
  Rup.checkBlock_sound prior
    [
      [757, 755, 277, 236, 192, 187, 198, 231, 945, 880, 902, 262, 948, 281, 298, 291, 286, 950, 259, 261, 274, 267, 903, 904, 217, 208, 205, 206, 951, 447, 448, 157, 156, 182],
      [789, 796, 758, 753, 755, 757, 946, 363, 731, 624, 484, 441, 945, 880, 902, 285, 791, 263, 423, 437, 478, 614, 737, 364, 312, 322, 301, 374, 236, 231, 220, 479, 438, 462, 424, 429, 947, 317, 952, 282, 283, 921, 298, 919, 291, 217, 286, 208, 210, 81, 205, 446, 41, 126, 204],
      [447, 450, 456, 459, 451, 444, 449, 56],
      [768, 796, 758, 753, 755, 757, 206, 205, 946, 945, 880, 262, 129, 124, 183, 954, 473, 614, 737, 364, 374, 312, 236, 231, 808, 301, 192, 220, 921, 180, 283, 189, 121, 70, 204],
      [789, 796, 758, 753, 755, 757, 945, 19, 946, 363, 731, 624, 880, 263, 205, 955, 427, 429, 434, 478, 479, 614, 462, 737, 364, 374, 312, 236, 231, 301, 220, 921, 283, 919, 81, 217, 446, 210, 126, 41, 204],
      [758, 753, 755, 757, 946, 880, 364, 374, 312, 236, 231, 301, 921, 217, 283, 919],
      [766, 796, 794, 768, 789, 945, 262, 19, 956, 208, 957, 737, 604, 614, 557, 473, 478, 513, 434, 508, 429, 427, 954, 134, 504, 506, 507, 510, 516, 501, 502, 29],
      [755, 236, 277, 919, 259, 261, 274, 904, 267]
    ] (by decide +kernel)

private theorem block960 {env : Nat → Bool}
    (prior : PrefixSat database env 960) : PrefixSat database env 968 :=
  Rup.checkBlock_sound prior
    [
      [277, 259, 261, 274, 44, 267],
      [811, 753, 801, 800, 755, 757, 282, 880, 902, 263, 262, 958, 286, 291, 302, 298, 283, 312, 318, 375, 236, 231, 198, 220, 959, 217, 208, 210, 205, 206, 960, 41, 7, 204, 260, 121, 274, 180, 182, 267, 195, 96, 186, 183],
      [789, 796, 794, 758, 753, 953, 946, 363, 731, 624, 484, 945, 880, 902, 263, 282, 961, 422, 437, 438, 478, 479, 429, 614, 615, 462, 737, 557, 364, 312, 301, 298, 283, 291, 286, 81, 445, 446, 459, 450, 764, 927, 447, 516, 427, 88, 509],
      [789, 796, 794, 758, 363, 731, 624, 484, 437, 438, 478, 479, 429, 614, 615, 737, 557, 364, 374, 322, 915, 278, 260, 261, 274, 317, 294, 291, 286, 81, 445, 459, 452, 927, 107, 427],
      [755, 757, 236, 231, 947],
      [766, 796, 794, 768, 789, 285, 791, 322, 946, 945, 263, 19, 81, 78, 445, 260, 274, 317, 964, 374, 737, 604, 614, 557, 473, 478, 459, 434, 927, 429, 427],
      [758, 800, 757, 766, 796, 794, 768, 789, 384, 232, 363, 731, 605, 259, 260, 917, 915, 221, 374, 912, 737, 604, 614, 557, 473, 478, 462, 459, 434, 931, 927, 429, 427],
      [880, 902, 965, 317, 286, 294, 291]
    ] (by decide +kernel)

private theorem block968 {env : Nat → Bool}
    (prior : PrefixSat database env 968) : PrefixSat database env 976 :=
  Rup.checkBlock_sound prior
    [
      [19, 81, 427, 445, 927, 459],
      [758, 800, 755, 757, 766, 796, 794, 768, 789, 801, 962, 953, 946, 945, 880, 902, 285, 791, 263, 262, 12, 267, 963, 422, 966, 274, 967, 364, 375, 737, 236, 231, 915, 604, 614, 557, 473, 478, 434, 429, 968, 286, 291, 294, 323, 278, 261, 917, 919, 217],
      [753, 801, 800, 263, 262, 312, 318, 375, 277, 915, 261, 260, 11, 274, 267],
      [277, 263, 262, 260, 261, 274, 11, 267],
      [766, 796, 794, 768, 789, 374, 737, 604, 614, 557, 473, 478, 513, 434, 508, 429, 427, 954, 934, 134, 504, 506, 507, 516, 501, 502, 29],
      [757, 758, 796, 768, 789, 880, 902, 969, 281, 953, 962, 970, 298, 291, 286, 297, 946, 945, 262, 19, 972, 231, 915, 971, 317, 364, 737, 614, 473, 478, 434, 429, 950, 427, 261, 924],
      [789, 796, 758, 946, 880, 953, 962, 969, 281, 297, 973, 422, 437, 478, 614, 737, 364, 374, 317, 915, 971],
      [757, 758, 796, 768, 231, 214, 209, 297, 298, 317, 291, 364, 286, 737, 808, 614, 180, 473, 954, 129, 157, 207]
    ] (by decide +kernel)

private theorem block976 {env : Nat → Bool}
    (prior : PrefixSat database env 976) : PrefixSat database env 984 :=
  Rup.checkBlock_sound prior
    [
      [444, 445, 22],
      [794, 766, 758, 462, 459, 450, 927, 448, 557, 56, 604, 446, 737, 81, 364, 286, 317, 291, 294],
      [768, 796, 794, 758, 946, 363, 731, 624, 474, 945, 974, 428, 425, 426, 976, 460, 880, 902, 285, 791, 263, 262, 970, 971, 975, 281, 12, 267, 977, 473, 614, 615, 737, 557, 364, 513, 322, 317, 278, 294, 261, 291, 913, 286],
      [753, 282, 297, 312, 317, 301, 298, 274, 283, 291, 267, 286, 104, 108, 207, 449, 129],
      [757, 758, 766, 796, 794, 768, 811, 231, 214, 209, 946, 363, 731, 624, 474, 945, 974, 428, 425, 426, 976, 460, 451, 880, 902, 262, 260, 978, 979, 364, 737, 604, 614, 557, 473, 954, 459, 764, 927, 516, 283, 507, 302, 504, 291, 134, 286],
      [766, 796, 794, 768, 811, 604, 614, 557, 473, 954, 459, 764, 927, 516, 283, 507, 302, 504, 291, 134, 286],
      [758, 753, 945, 974, 428, 425, 426, 976, 880, 902, 263, 262, 980, 915, 282, 981, 737, 364, 312, 301, 298, 283, 291, 78, 286],
      [800, 753, 766, 796, 794, 768, 945, 974, 428, 425, 426, 976, 946, 880, 902, 262, 982, 375, 374, 312, 737, 604, 614, 557, 473, 954, 459, 764, 927, 516, 281, 507, 298, 504, 291, 134, 286]
    ] (by decide +kernel)

private theorem block984 {env : Nat → Bool}
    (prior : PrefixSat database env 984) : PrefixSat database env 992 :=
  Rup.checkBlock_sound prior
    [
      [766, 796, 794, 768, 789, 428, 425, 426, 976, 604, 614, 557, 473, 478, 462, 459, 440, 450, 452, 764, 424, 447, 448, 515, 516, 21, 552, 507, 509, 446, 541, 505, 771, 91, 538, 525, 529, 779],
      [796, 789, 758, 753, 757, 462, 946, 945, 974, 983, 984, 737, 374, 231, 220, 880, 364, 312, 301, 285, 791, 322, 363, 731, 624, 484, 769, 438, 429, 428, 426, 425, 263, 21, 964, 446, 317, 952, 921, 283, 957, 126, 208, 210, 204, 205, 41],
      [758, 753, 789, 794, 945, 974, 983, 984, 737, 364, 312, 428, 425, 426, 976, 946, 363, 731, 880, 902, 262, 459, 450, 764, 448, 985, 424, 440, 478, 615, 557, 516, 507, 504, 134, 286, 291, 294, 298, 317, 281, 282, 150, 971],
      [753, 755, 757, 796, 758, 945, 974, 983, 984, 737, 364, 285, 791, 322, 946, 374, 363, 731, 624, 986, 479, 440, 424, 964, 317, 231, 236, 312, 428, 425, 880, 902, 262, 959, 948, 217, 282, 208, 298, 205, 291, 129, 286],
      [758, 753, 757, 946, 945, 974, 983, 984, 737, 374, 231, 214, 209, 880, 364, 312, 301, 428, 425, 902, 262, 987, 281, 283, 298, 291, 286, 808, 129, 180, 207, 157],
      [758, 796, 768, 794, 262, 880, 902, 945, 946, 363, 731, 624, 474, 974, 428, 425, 426, 976, 460, 451, 983, 984, 737, 374, 988, 447, 449, 450, 453, 463, 942, 820, 459, 291, 424, 473, 286, 21, 615, 808, 446, 557, 180, 181, 58, 519, 865, 503, 210, 111, 957],
      [796, 760, 641],
      [801, 752, 333]
    ] (by decide +kernel)

private theorem block992 {env : Nat → Bool}
    (prior : PrefixSat database env 992) : PrefixSat database env 1000 :=
  Rup.checkBlock_sound prior
    [
      [990, 789, 496],
      [447, 450, 456, 459, 451, 453, 444, 445, 449, 24],
      [753, 758, 796, 81, 21, 283, 426, 300, 428, 311, 437, 363, 479, 731, 624],
      [796, 794, 758, 753, 445, 282, 296, 310, 362, 724, 633, 993, 447, 450, 989, 262, 480, 479, 463, 460, 625, 624, 446, 451, 557, 731, 110, 449, 363, 502, 156, 311, 516, 211, 300, 509, 206, 283, 168],
      [757, 753, 231, 220, 282, 296, 263, 311, 316, 300, 277, 283, 959, 78, 217, 261, 208, 210, 121, 205, 204, 41],
      [757, 758, 796, 768, 262, 808, 181, 180, 231, 214, 993, 989, 263, 18, 423, 994, 445, 995, 437, 428, 426, 996, 363, 731, 624, 474, 460, 451, 449, 156, 128, 211, 206],
      [757, 768, 422, 262, 808, 180, 231, 214, 993, 447, 450, 989, 263, 474, 479, 463, 440, 437, 424, 428, 54, 426, 444, 446, 460, 141, 451, 211, 449, 206, 128],
      [757, 796, 758, 753, 262, 808, 181, 231, 282, 296, 310, 362, 724, 633, 993, 485, 989, 263, 997, 998, 624, 731, 363, 311, 316, 300, 283, 78, 52, 81, 260, 424, 445, 274, 440, 441, 267, 480, 428, 140, 460, 426, 202, 451, 217, 449, 208, 128, 206]
    ] (by decide +kernel)

private theorem block1000 {env : Nat → Bool}
    (prior : PrefixSat database env 1000) : PrefixSat database env 1008 :=
  Rup.checkBlock_sound prior
    [
      [796, 758, 753, 282, 296, 310, 362, 724, 633, 485, 430, 441, 989, 263, 262, 422, 424, 438, 437, 431, 479, 426, 624, 731, 363, 311, 316, 300, 283, 48, 267, 274, 260, 75, 211, 205, 206, 124, 123, 185],
      [755, 757, 796, 758, 753, 993, 231, 214, 236, 192, 187, 999, 1000, 262, 808, 180, 282, 296, 310, 362, 724, 633, 485, 447, 450, 989, 263, 205, 206, 124, 183, 185, 189, 123, 426, 431, 434, 438, 480, 479, 423, 463, 624, 142, 731, 446, 363, 141, 311, 316, 210, 300, 217, 283, 959],
      [753, 758, 796, 755, 757, 768, 794, 282, 296, 310, 362, 724, 633, 475, 993, 989, 263, 262, 236, 231, 808, 192, 214, 180, 181, 187, 999, 430, 1000, 1001, 208, 211, 217, 141, 156, 202, 445, 449, 461, 451, 454, 460, 86, 474, 480, 502, 625, 437, 557, 423, 516, 162, 507, 504],
      [757, 232, 214, 218, 237, 919],
      [757, 755, 434, 242, 193, 232, 989, 263, 262, 430, 431, 437, 426, 422, 423, 48, 267, 274, 259, 260, 75, 210, 221, 1003, 211, 205, 206, 124, 123, 185, 190, 98, 70, 204],
      [753, 796, 768, 794, 993, 473, 614, 737, 447, 450, 282, 989, 263, 262, 296, 310, 383, 1002, 373, 374, 731, 311, 316, 624, 615, 300, 277, 474, 479, 557, 283, 463, 440, 519, 1004, 78, 52, 81, 261, 424, 446, 110, 131, 503],
      [768, 447, 450, 989, 263, 262, 474, 479, 463, 460, 437, 446, 451, 428, 110, 131, 449, 426, 503, 133, 520, 505, 507],
      [757, 263, 262, 231, 808, 180, 874, 121]
    ] (by decide +kernel)

private theorem block1008 {env : Nat → Bool}
    (prior : PrefixSat database env 1008) : PrefixSat database env 1016 :=
  Rup.checkBlock_sound prior
    [
      [768, 758, 794, 796, 989, 17, 423, 473, 263, 262, 362, 724, 633, 616, 485, 563, 438, 872, 373, 731, 624, 479, 888, 81, 1006],
      [989, 17, 423, 263, 262, 479, 888, 81, 1006],
      [755, 242, 198, 199, 237, 895],
      [989, 262, 110, 131, 503],
      [754, 796, 768, 519, 1007, 372, 724, 633, 475, 989, 263, 78, 81, 260, 274, 267, 1011, 446, 464, 453, 86, 132, 502, 509, 516],
      [768, 752, 796, 794, 754, 989, 17, 423, 993, 473, 447, 450, 1007, 1008, 372, 315, 724, 633, 616, 485, 563, 438, 872, 1009, 625, 624, 557, 731, 519, 382, 1012, 431, 1004, 426, 480, 53, 463, 460, 446, 453, 131, 86, 503],
      [259, 277, 274, 261, 267, 827],
      [758, 754, 752, 757, 989, 263, 262, 363, 382, 321, 232, 1014, 315, 373, 231, 808, 180, 181, 874, 896, 140, 75, 267, 261, 278]
    ] (by decide +kernel)

private theorem block1016 {env : Nat → Bool}
    (prior : PrefixSat database env 1016) : PrefixSat database env 1024 :=
  Rup.checkBlock_sound prior
    [
      [795, 796, 768, 794, 989, 17, 423, 993, 473, 447, 263, 1013, 1015, 731, 632, 624, 615, 485, 474, 479, 557, 438, 437, 872, 428, 460, 426, 451, 453, 449, 86, 133, 502, 505, 516, 507],
      [796, 768, 794, 473, 447, 450, 989, 17, 423, 263, 262, 624, 615, 474, 479, 557, 463, 440, 437, 428, 430, 426, 835, 53, 460, 446, 451, 110, 449, 502, 133, 516, 505, 507],
      [993, 1017],
      [796, 789, 794, 624, 478, 479, 615, 459, 557, 764, 516],
      [989, 263, 450, 764, 448, 517, 133, 508, 506],
      [766, 796, 768, 794, 989, 17, 423, 624, 474, 605, 563, 263, 262, 1018, 109, 134, 445, 504, 507, 1019, 437, 428, 430, 426, 1020, 860, 463, 615, 446, 557, 110, 516, 502],
      [796, 789, 624, 484, 989, 263, 262, 17, 423, 438, 429, 1021, 425, 867, 427, 428, 450, 53, 437, 448, 445, 1019, 133, 507, 505],
      [766, 794, 768, 764, 507, 516, 557, 450, 447, 452, 605, 1019, 615, 563, 437, 473, 517, 422, 423, 462, 510, 57, 446, 88]
    ] (by decide +kernel)

private theorem block1024 {env : Nat → Bool}
    (prior : PrefixSat database env 1024) : PrefixSat database env 1032 :=
  Rup.checkBlock_sound prior
    [
      [753, 758, 755, 757, 310, 989, 263, 450, 448, 133, 128, 505, 206, 208, 1023, 731, 363, 373, 316, 236, 231, 277, 192, 214, 217, 187, 209, 211, 203, 786, 207, 195, 41, 180, 261, 37, 69, 185],
      [429, 989, 262, 435, 438, 432, 423, 50, 283, 915, 971],
      [796, 789, 753, 758, 794, 764, 791, 310, 362, 724, 373, 363, 316, 287, 311, 300, 1025, 484, 625, 557, 516, 507, 504, 509, 633, 490, 989, 262, 450, 448, 452, 260, 971, 274, 776, 283, 267, 432, 48, 439, 423],
      [796, 758, 753, 757, 789, 794, 791, 310, 362, 724, 633, 490, 429, 442, 287, 263, 764, 515, 450, 448, 447, 452, 363, 373, 311, 316, 231, 300, 1025, 484, 625, 557, 552, 516, 507, 509, 504, 771, 538, 531, 1026, 797, 173, 422, 424, 439, 915, 432, 776],
      [758, 753, 796, 789, 989, 262, 764, 515, 452, 429, 434, 478, 614, 737, 364, 312, 1027, 731, 624, 1019, 615, 849, 484, 507, 509, 552, 290, 435, 438, 505, 771, 301, 432, 422, 423, 538, 50, 529, 283, 526, 155],
      [794, 505, 504, 557, 552, 519, 541, 503, 525, 31],
      [766, 768, 758, 753, 604, 615, 737, 473, 364, 462, 312, 446, 301, 109, 290],
      [794, 764, 515, 450, 448, 557, 516, 507, 509, 1029, 116]
    ] (by decide +kernel)

private theorem block1032 {env : Nat → Bool}
    (prior : PrefixSat database env 1032) : PrefixSat database env 1040 :=
  Rup.checkBlock_sound prior
    [
      [789, 989, 263, 262, 450, 447, 452, 422, 423, 83, 86, 1031, 615, 478, 434, 431, 50, 54, 283, 1030],
      [764, 515, 552, 541, 989, 262, 450, 448, 50, 54, 1031, 116, 283, 446, 135, 525],
      [789, 796, 794, 758, 753, 426, 428, 1028, 427, 989, 764, 515, 450, 447, 452, 624, 484, 441, 1032, 438, 437, 431, 478, 1019, 479, 614, 615, 507, 509, 462, 737, 557, 552, 505, 771, 364, 519, 784, 538, 312, 290, 531, 301, 1033, 424, 83, 86, 117, 283, 1029, 503, 446, 136],
      [757, 231],
      [757, 232],
      [757, 233],
      [755, 236],
      [755, 242]
    ] (by decide +kernel)

private theorem block1040 {env : Nat → Bool}
    (prior : PrefixSat database env 1040) : PrefixSat database env 1048 :=
  Rup.checkBlock_sound prior
    [
      [991, 280],
      [811, 302],
      [753, 310],
      [753, 311],
      [753, 312],
      [752, 315],
      [801, 318],
      [752, 321]
    ] (by decide +kernel)

private theorem block1048 {env : Nat → Bool}
    (prior : PrefixSat database env 1048) : PrefixSat database env 1056 :=
  Rup.checkBlock_sound prior
    [
      [801, 323],
      [752, 327],
      [801, 328],
      [756, 353],
      [758, 362],
      [758, 363],
      [758, 364],
      [754, 372]
    ] (by decide +kernel)

private theorem block1056 {env : Nat → Bool}
    (prior : PrefixSat database env 1056) : PrefixSat database env 1064 :=
  Rup.checkBlock_sound prior
    [
      [800, 375],
      [754, 382],
      [800, 384],
      [754, 391],
      [800, 392],
      [992, 443],
      [768, 473],
      [768, 474]
    ] (by decide +kernel)

private theorem block1064 {env : Nat → Bool}
    (prior : PrefixSat database env 1064) : PrefixSat database env 1072 :=
  Rup.checkBlock_sound prior
    [
      [768, 475],
      [789, 478],
      [789, 484],
      [990, 486],
      [789, 490],
      [990, 491],
      [794, 557],
      [794, 563]
    ] (by decide +kernel)

private theorem block1072 {env : Nat → Bool}
    (prior : PrefixSat database env 1072) : PrefixSat database env 1080 :=
  Rup.checkBlock_sound prior
    [
      [794, 569],
      [767, 570],
      [761, 594],
      [766, 604],
      [766, 605],
      [766, 606],
      [796, 614],
      [796, 624]
    ] (by decide +kernel)

private theorem block1080 {env : Nat → Bool}
    (prior : PrefixSat database env 1080) : PrefixSat database env 1088 :=
  Rup.checkBlock_sound prior
    [
      [760, 626],
      [795, 632],
      [796, 633],
      [760, 634],
      [450, 448, 447, 452, 444, 445, 25],
      [791, 1042, 1084, 1034, 731, 373, 1035, 1053, 316, 1043, 426, 428, 1028, 427, 1052, 724, 1082, 1068, 263, 262, 764, 452, 83, 971, 915, 424, 442, 441, 431, 1066, 102, 625, 202, 1070, 217, 516, 208, 917, 507, 509, 206, 771, 960, 784, 281, 290, 297],
      [791, 1042, 1052, 724, 1082, 1068, 1084, 1028, 287, 263, 262, 450, 448, 452, 426, 1034, 427, 731, 1053, 373, 1043, 316, 1038, 1035, 300, 277, 198, 214, 220, 209, 1085, 282, 283, 297, 290, 783, 274, 267, 46, 108, 261, 877, 217, 208, 210, 205, 127, 41, 431, 204, 442, 140, 424, 182, 121],
      [282, 287, 300, 297, 283, 290, 1003, 127, 211]
    ] (by decide +kernel)

private theorem block1088 {env : Nat → Bool}
    (prior : PrefixSat database env 1088) : PrefixSat database env 1096 :=
  Rup.checkBlock_sound prior
    [
      [260, 206, 208, 277, 274, 261, 267, 1087, 1043, 374, 1035, 214, 217, 209, 211, 203, 207, 41],
      [1054, 206, 208, 317, 316, 297, 374, 290, 1035, 214, 217, 209, 203, 207, 101],
      [282, 791, 1042, 764, 263, 450, 448, 1086, 133, 505, 507, 516, 1070, 1075, 737, 383, 128, 206, 208, 1084, 1024, 430, 262, 447, 452, 57, 1089, 1088, 106, 102, 446, 202, 462, 217, 1062, 1035, 615, 373, 731],
      [507, 1084, 791, 1024, 430, 1042, 1052, 724, 450, 448, 764, 452, 1065, 1019, 616, 731, 1071, 1053, 517, 1020, 510, 776],
      [764, 263, 450, 448, 1086, 133, 505, 507, 516, 1070, 1075, 737, 1054, 1044, 1084, 791, 1024, 430, 287, 262, 1090, 1091, 440, 424, 50, 283, 300, 301, 290, 894, 79],
      [1054, 1043, 317, 374, 971, 915],
      [263, 452, 1053, 374, 731, 1035, 1076, 217, 1071, 202, 1020, 162],
      [1092, 791, 1042, 764, 263, 450, 448, 1086, 133, 505, 507, 516, 1070, 1075, 737, 383, 1036, 128, 206, 208, 1084, 1024, 430, 262, 452, 50, 281, 1093, 297, 290, 79, 259, 1094, 316, 971, 274, 102, 267, 202, 127, 218, 211]
    ] (by decide +kernel)

private theorem block1096 {env : Nat → Bool}
    (prior : PrefixSat database env 1096) : PrefixSat database env 1104 :=
  Rup.checkBlock_sound prior
    [
      [263, 262, 1084, 450, 448, 452, 791, 1042, 1086, 133, 128, 1024, 505, 206, 428, 430, 507, 208, 425, 1092, 83, 1095, 424, 440, 1019, 731, 1053, 373, 316, 1035, 971, 217, 102, 202],
      [262, 450, 447, 430, 431, 441, 425, 1066, 134, 1080, 1020, 1071],
      [206, 1052, 1055, 1045, 1035, 277, 214, 261, 209, 211, 41, 207],
      [440, 1065, 262, 450, 447, 616, 625, 1071, 1066, 1020, 441, 134, 428, 425],
      [1096, 284, 263, 262, 450, 448, 764, 133, 128, 505, 206, 507, 208, 516, 1070, 1083, 1068, 442, 1097, 1099, 724, 1055, 1035, 217, 202, 203, 102, 1098],
      [1055, 1035, 214, 209, 1052, 1042, 299, 426, 429, 431, 427, 134, 129, 808, 504, 207, 180, 181, 510, 157, 168, 283],
      [764, 426, 428, 441, 1066, 1080, 1071, 517, 1061, 262, 515, 450, 448, 447, 452, 1052, 1042, 1045, 1101, 442, 1068, 1083, 1070, 552, 516, 507, 509, 504, 771, 134, 538, 427, 531, 432, 137, 289, 296, 281, 282, 150, 971],
      [1096, 284, 262, 450, 447, 764, 1100, 426, 428, 441, 1066, 1102, 724, 1082, 625, 1068, 1070, 442, 516, 429, 507, 427, 504, 134]
    ] (by decide +kernel)

private theorem block1104 {env : Nat → Bool}
    (prior : PrefixSat database env 1104) : PrefixSat database env 1112 :=
  Rup.checkBlock_sound prior
    [
      [764, 450, 447, 262, 1096, 284, 134, 504, 507, 516, 1070, 625, 1103, 448, 452, 83, 422, 424, 437, 54, 1065, 479, 616, 462, 1071, 558, 446, 517, 520, 541, 87, 510, 503, 116, 135, 525],
      [1053, 1043, 1066, 262, 422, 424, 437, 50, 479, 283, 462, 299, 300, 1042, 289, 373, 859],
      [541, 1096, 284, 450, 447, 262, 129, 205, 1103, 448, 452, 1053, 1043, 1105, 86, 18, 503, 423, 87, 63, 437, 524, 525, 479, 538, 462, 531, 446, 137, 136, 289, 283, 300],
      [422, 423, 18],
      [426, 428, 1096, 284, 262, 1084, 450, 447, 764, 429, 431, 427, 134, 504, 507, 516, 1070, 625, 1104, 1107, 437, 1065, 1019, 616, 731, 1071, 520, 558, 517, 508, 510, 506, 1106],
      [1043, 300, 263, 262, 282, 283, 296, 150, 50, 81, 316, 424, 446, 277, 1011, 261],
      [1082, 1103, 1096, 284, 262, 764, 515, 450, 448, 452, 1107, 438, 1066, 485, 1079, 625, 462, 731, 1070, 552, 1053, 519, 516, 507, 509, 504, 505, 771, 538, 784, 529, 289, 526, 527, 1109, 155, 424, 50, 154, 281, 446, 296, 90, 316, 503, 971, 130],
      [1082, 1068, 764, 515, 452, 435, 439, 1066, 422, 625, 1070, 552, 516, 507, 509, 505, 771, 155, 538, 526, 529]
    ] (by decide +kernel)

private theorem block1112 {env : Nat → Bool}
    (prior : PrefixSat database env 1112) : PrefixSat database env 1120 :=
  Rup.checkBlock_sound prior
    [
      [1108, 1110, 1096, 284, 262, 450, 447, 764, 452, 1111, 432, 427, 134, 83, 504, 422, 507, 438, 516, 1066, 1070, 625],
      [1108, 1110, 764, 434, 1065, 616, 1071, 517, 508, 1096, 284, 262, 450, 448, 447, 452, 507, 510, 516, 520, 1070, 558, 625, 541, 1066, 435, 438, 432, 422, 423, 427, 86, 116, 134, 503, 525, 506, 63],
      [1096, 284, 263, 262, 764, 515, 450, 447, 452, 1082, 1068, 1108, 1110, 1112, 282, 1113, 504, 134, 427, 432, 435, 439, 1066, 422, 423, 1079, 625, 17, 162, 731, 1070, 552, 289, 516, 296, 509, 1042, 771, 373, 538, 1035, 531, 220, 173, 204],
      [1055, 1035, 1038, 1052, 1045, 281, 282, 948],
      [1055, 1035, 220, 1052, 1042, 299, 226, 1045, 263, 1115, 296, 289, 49, 17, 109, 283, 423, 959, 1014, 439, 217, 1069, 208, 210, 462, 205, 446, 41, 126, 204],
      [1114, 724, 1055, 1035, 220, 1052, 1045, 277, 1042, 299, 1103, 1096, 284, 263, 262, 450, 447, 452, 134, 427, 432, 1116, 424, 162, 202, 204, 217, 208, 210, 205, 206, 41, 960, 261, 283, 915],
      [764, 507, 516, 1070, 1083, 1068, 426, 431, 1035, 214, 209, 450, 447, 422, 424, 439, 438, 432, 1066, 485, 427, 1080, 462, 129, 808, 1071, 205, 207, 180, 517, 211, 141, 510, 446, 148],
      [1114, 724, 1052, 1042, 299, 1055, 426, 1103, 1096, 284, 263, 262, 1084, 450, 447, 431, 434, 1117, 504, 507, 1019, 731, 1118, 1115, 1116, 296, 432, 289, 427, 49, 283, 1007, 1015]
    ] (by decide +kernel)

private theorem block1120 {env : Nat → Bool}
    (prior : PrefixSat database env 1120) : PrefixSat database env 1128 :=
  Rup.checkBlock_sound prior
    [
      [1055, 1035, 1052, 1045, 1042, 1115, 296, 289, 783, 780, 274],
      [1103, 262, 452, 1114, 724, 1052, 1055, 1042, 1045, 299, 1119, 1120, 424, 50, 283, 915, 971],
      [206, 208, 1052, 1055, 1042, 1035, 299, 214, 217, 211, 203, 1098, 915, 75, 283],
      [263, 1122, 724, 206, 208, 262, 450, 447, 452, 214, 217, 209, 202, 207, 162, 129, 1020, 425, 1071, 428, 616, 437, 1065],
      [299, 1096, 284, 1121, 450, 448, 263, 128, 422, 1103, 424, 1123, 1035, 764, 133, 505, 507, 516, 1070, 1122, 724, 625, 1066, 438, 206, 262, 1084, 447, 452, 209, 211, 207, 129, 425, 428, 431, 1023, 50, 731, 281, 283, 373, 296, 107, 1045, 289, 259, 274, 127, 267],
      [1124, 299, 1096, 284, 1121, 450, 448, 263, 128, 422, 1103, 424, 1123, 1035, 764, 133, 505, 507, 516, 1070, 1122, 724, 625, 1066, 438, 262, 1084, 428, 431, 1023, 50, 731, 283, 1057, 373, 1036, 1045, 218, 971, 202, 102],
      [1096, 284, 1121, 450, 448, 263, 128, 422, 1103, 424, 1123, 1035, 764, 1122, 724, 1077, 1072, 518, 133, 262, 447, 452, 299, 1125, 425, 134, 1020, 506, 1071, 508, 511, 1076, 616, 521, 88, 112, 731, 1062, 283, 373, 462, 111, 1045, 446, 503, 971, 130],
      [450, 448, 263, 1121, 128, 1103, 1096, 284, 262, 1084, 447, 422, 424, 1123, 1035, 1126, 1042, 1024, 373, 428, 731, 425, 1076, 134, 1071, 1020]
    ] (by decide +kernel)

private theorem block1128 {env : Nat → Bool}
    (prior : PrefixSat database env 1128) : PrefixSat database env 1136 :=
  Rup.checkBlock_sound prior
    [
      [1127, 263, 450, 448, 1121, 133, 505, 1096, 284, 262, 1084, 452, 18, 17, 430, 289, 1024, 1023, 296, 731, 281, 282, 373, 12, 107, 1045, 267, 259, 274],
      [764, 507, 516, 1070, 625, 450, 447, 452, 57, 448, 1065, 479, 616, 462, 1071, 558, 446, 517, 520, 541, 26, 510, 503, 91, 111, 525, 283, 136],
      [1128, 423, 1055, 724, 1127, 263, 450, 448, 1121, 133, 505, 128, 1096, 284, 262, 447, 452, 299, 1129, 437, 428, 425, 134, 129, 83, 1020, 207, 282, 283, 1071, 209, 296, 289, 1076, 731, 1015, 1057, 1003],
      [1121, 1096, 284, 262, 1084, 450, 447, 1130, 1042, 1024, 373, 428, 731, 425, 1076, 134, 1071, 1020],
      [450, 448, 262, 263, 1121, 128, 206, 208, 1127, 1131, 1038, 1035, 214, 217, 211, 786, 156, 195, 181],
      [1035, 214, 1038, 208, 211, 217, 156, 786, 181, 195],
      [764, 515, 553, 523, 1084, 450, 448, 447, 452, 1023, 505, 138, 527, 529, 542, 538, 525, 558, 552, 63, 519, 615, 503, 1062, 26, 462, 446],
      [206, 205, 265, 271, 274, 268, 259, 260, 8]
    ] (by decide +kernel)

private theorem block1136 {env : Nat → Bool}
    (prior : PrefixSat database env 1136) : PrefixSat database env 1144 :=
  Rup.checkBlock_sound prior
    [
      [450, 447, 452, 57, 1132, 316, 1053, 731, 1076, 1134, 428, 430, 425, 102, 20, 140, 260, 984, 268, 737, 275, 1054, 322],
      [206, 205, 428, 430, 425, 157, 129, 282, 284, 296, 287],
      [1035, 1038, 265, 278, 275, 268, 77, 903, 283, 261, 919],
      [1076, 1134],
      [1132, 450, 448, 1133, 1135, 206, 205, 447, 452, 57, 1035, 1038, 202, 203, 786, 5, 195, 180, 181, 176, 1136, 299, 1137, 1139, 731, 1053, 1047, 1138, 259, 782, 919, 289, 281, 296],
      [282, 1132, 1135, 1045, 1052, 724, 265, 764, 515, 450, 448, 447, 299, 1137, 296, 283, 287, 289, 121, 284, 17, 261, 423, 278, 437, 1047, 1065, 1129, 1053, 505, 731, 138, 615, 527, 552, 529, 538],
      [1076, 1084, 764, 515, 450, 448, 447, 1023, 505, 138, 527, 529, 538, 558, 552, 516, 615, 509, 1062, 1065, 462, 437, 446, 423, 88],
      [1035, 220, 1038, 198, 1132, 265, 450, 448, 447, 452, 57, 1133, 205, 1135, 1140, 217, 210, 156, 163, 181, 182, 524, 195, 186, 188, 183, 184, 1, 143, 797, 204, 1141, 316, 1053, 731, 1142, 428, 430, 425, 129, 20, 284, 984, 287, 737, 1054, 322, 317, 278, 300, 261, 283, 121]
    ] (by decide +kernel)

private theorem block1144 {env : Nat → Bool}
    (prior : PrefixSat database env 1144) : PrefixSat database env 1152 :=
  Rup.checkBlock_sound prior
    [
      [1084, 764, 515, 450, 448, 1065, 1019, 615, 507, 509, 552, 505, 771, 538, 138, 529, 527],
      [764, 515, 1076, 553, 539, 430, 428, 425, 54, 50, 450, 448, 447, 452, 504, 505, 134, 138, 284, 527, 529, 532, 542, 538, 558, 552, 519, 516, 1075, 615, 509, 737, 1062, 116, 137, 1054, 462, 525, 290, 1044, 446, 63, 301, 503, 283, 135],
      [430, 428, 425, 54, 50, 764, 1076, 1071, 517, 1132, 265, 450, 448, 452, 1145, 507, 510, 516, 520, 116, 1070, 558, 1075, 615, 541, 538, 737, 1062, 525, 529, 531, 1054, 462, 526, 137, 446, 119, 289, 167, 503, 259, 135, 274, 283, 317, 300],
      [428, 425, 450, 448, 764, 1076, 1071, 517, 1144, 440, 424, 1146, 523, 524, 116, 509, 510, 516, 504, 505, 558, 33, 138, 535, 532, 527],
      [265, 274, 1135, 260, 208, 102, 217, 202],
      [299, 50, 281, 283, 296, 915, 289, 261, 79],
      [299, 281, 283, 296, 107, 287, 284],
      [107, 14, 284, 290]
    ] (by decide +kernel)

private theorem block1152 {env : Nat → Bool}
    (prior : PrefixSat database env 1152) : PrefixSat database env 1160 :=
  Rup.checkBlock_sound prior
    [
      [293, 1132, 265, 278, 452, 260, 261, 275, 268, 1150, 1151, 282, 296, 287, 289, 284, 815],
      [1143, 1035, 1038, 1132, 265, 450, 447, 428, 430, 425, 1147, 731, 1053, 1047, 278, 1148, 1045, 316, 1052, 293, 724, 1149, 424, 440, 1065, 616, 1071, 1152, 102, 202, 217, 208, 210, 205, 206, 1137, 129, 7, 180, 284, 259, 195, 290, 275, 895, 268],
      [299, 1035, 1132, 265, 450, 447, 452, 274, 275, 1045, 268, 1052, 903, 46, 724, 281, 283, 1082, 296, 915, 1068, 287, 289, 424, 284, 127, 442, 819, 431, 181, 425, 140, 129, 202, 205, 217, 208],
      [1035, 797, 1143, 422, 1153, 437, 1144, 731, 1053, 1047, 450, 447, 452, 293, 1154, 259, 1150, 145, 1151, 289, 282, 296],
      [1143, 422, 1153, 437, 1144, 731, 1053, 1043, 1035, 1132, 265, 450, 447, 452, 797, 1155, 316, 271, 274, 268, 259, 46, 145, 281, 289, 297, 300, 290, 283, 284, 107],
      [1035, 1132, 265, 450, 447, 764, 452, 1143, 422, 1153, 437, 1144, 731, 1053, 1047, 278, 1156, 260, 261, 274, 275, 1045, 316, 268, 1052, 293, 1150, 724, 1151, 48, 1082, 282, 424, 1068, 296, 442, 441, 287, 289, 1066, 284, 145, 151, 625, 203, 524, 217, 784, 208, 431, 205, 425, 129],
      [440, 450, 447, 151, 524, 764, 452, 423, 424, 437, 57, 126, 430, 446, 784, 462, 615, 1062],
      [452, 1150, 1157, 1035, 220, 450, 448, 447, 764, 145, 151, 203, 204, 524, 217, 208, 205, 206, 128, 264, 266, 275, 1047, 1053, 731, 1144, 434, 1158, 16, 284, 287, 296, 282, 74, 269, 276, 1049, 1054, 737, 1075, 1070, 784, 927, 431, 425]
    ] (by decide +kernel)

private theorem block1160 {env : Nat → Bool}
    (prior : PrefixSat database env 1160) : PrefixSat database env 1168 :=
  Rup.checkBlock_sound prior
    [
      [293, 452, 1159, 289, 290, 296, 284, 282, 107],
      [220, 203, 204, 217, 208, 205, 206, 74, 128, 269, 264],
      [1157, 1035, 1038, 450, 448, 447, 452, 205, 206, 128, 5, 264, 210, 269, 217, 272, 786, 1047, 195, 1053, 180, 181, 731, 157, 176, 1144, 430, 523, 437, 1142, 422, 57],
      [1144, 450, 447, 452, 437, 1142, 422, 57],
      [452, 1144, 440, 1163, 428, 430, 425, 83, 52, 424],
      [1132, 268, 452, 176, 523, 1164, 731, 1053, 1047, 272, 275, 269, 259, 264, 43],
      [1157, 1035, 214, 209, 1038, 450, 448, 447, 452, 1162, 208, 211, 217, 786, 195, 180, 181, 1165, 207, 128, 157, 264, 430, 269, 272, 1047, 1053, 731, 1144, 434, 437, 431, 422, 425, 83],
      [1157, 1035, 214, 209, 1038, 450, 448, 447, 452, 1166, 74, 205, 207, 208, 128, 217, 264, 786, 266, 195, 271, 180, 181, 157, 140, 425, 431, 434, 1144, 731, 1053, 1047, 316, 275, 293, 259, 107, 145, 284, 290]
    ] (by decide +kernel)

private theorem block1168 {env : Nat → Bool}
    (prior : PrefixSat database env 1168) : PrefixSat database env 1176 :=
  Rup.checkBlock_sound prior
    [
      [272, 450, 448, 1035, 1157, 1161, 1167, 202, 217, 208, 210, 205, 206, 128, 264, 266, 275, 259, 260, 7],
      [1057, 1036, 1053, 1047, 1132, 265, 450, 448, 447, 452, 1168, 373, 1042, 1045, 293, 271, 274, 266, 268, 259, 260, 107, 1151, 284, 264, 290, 128, 9, 145, 207, 203, 209, 218],
      [1042, 1045, 1150, 274, 259],
      [214, 209, 266, 268, 264, 128, 206, 207, 208, 74, 217, 202],
      [764, 1076, 1071, 517, 508, 1144, 440, 1084, 450, 448, 452, 133, 128, 505, 506, 206, 1023, 208, 428, 217, 425, 202, 83, 162, 424],
      [1157, 450, 448, 208, 206, 128, 264, 205, 210, 74, 6, 269, 260, 1040, 276, 261, 1050, 1160],
      [450, 448, 1132, 1035, 1157, 1171, 275, 1047, 1053, 731, 1144, 1040, 276, 1049, 1050, 1054, 1160, 737, 261, 915, 423, 437, 430, 984],
      [1035, 220, 1173, 204, 1157, 450, 448, 208, 206, 128, 264, 205, 210, 1132, 1171, 1038, 447, 452, 275, 1047, 1053, 731, 1144, 440, 1174, 269, 77, 422, 424, 437, 915, 428, 430, 425, 157, 127, 52, 180, 289, 281, 195, 296, 186, 1050, 184, 279, 39, 261]
    ] (by decide +kernel)

private theorem block1176 {env : Nat → Bool}
    (prior : PrefixSat database env 1176) : PrefixSat database env 1184 :=
  Rup.checkBlock_sound prior
    [
      [208, 210, 205, 206, 1175, 259, 260, 7],
      [1035, 1176, 217, 202, 203, 1167, 281, 450, 448, 1132, 1157, 1171, 271, 447, 452, 259, 260, 107, 145, 1150, 915, 284, 316, 423, 290, 1053, 297, 731, 317, 1144, 1054, 437, 737, 430, 984],
      [1132, 450, 448, 447, 1038, 1035, 1157, 214, 1171, 209, 1176, 217, 202, 786, 195, 180, 181, 1177, 275, 1174, 1047, 1053, 731, 1144, 1172, 434, 264, 269, 74, 140, 207, 425, 157, 431],
      [434, 430, 431, 437, 425, 422, 83],
      [764, 515, 450, 448, 1075, 1078, 1070, 552, 1031, 1062, 516, 541, 462, 509, 446, 116, 135, 525],
      [1047, 1132, 265, 450, 448, 452, 274, 316, 275, 296, 266, 268, 289, 264, 132, 133, 510, 505],
      [764, 1076, 1071, 517, 440, 1178, 1132, 265, 450, 447, 452, 83, 422, 424, 437, 54, 52, 1147, 281, 1170, 1180, 737, 383, 374, 1036, 1181, 1043, 259, 297, 107, 1150, 284, 316, 290, 271, 145, 268, 203, 781, 218],
      [1084, 764, 515, 450, 448, 452, 1076, 553, 536, 1182, 425, 428, 437, 1023, 1163, 422, 504, 505, 523, 524, 138, 155, 33, 528, 533]
    ] (by decide +kernel)

private theorem block1184 {env : Nat → Bool}
    (prior : PrefixSat database env 1184) : PrefixSat database env 1192 :=
  Rup.checkBlock_sound prior
    [
      [1178, 1132, 265, 452, 1169, 373, 1170],
      [452, 1184, 731, 1144, 1183, 1179],
      [1144, 434, 1076, 1071, 1084, 450, 447, 452, 430, 431, 437, 1023, 1163, 425, 422, 505, 524, 771, 86, 63, 509, 503, 520],
      [1076, 1084, 450, 448, 764, 1023, 1163, 1139, 504, 505, 524, 771, 138, 33, 509, 527, 516, 532, 558, 535],
      [1071, 519, 520, 558, 509, 538, 771],
      [450, 447, 452, 57, 1187, 1186, 428, 425, 20, 984, 737, 1054, 1044, 86, 764, 515, 1076, 553, 1185, 448, 504, 505, 138, 527, 529, 542, 1188, 503, 63, 524, 525, 539, 538, 530, 532, 558, 552, 528, 516, 615, 139, 509, 1062, 284, 137, 462, 290, 446, 301, 136, 283],
      [1186, 764, 1076, 1071, 517, 508, 1185, 450, 448, 447, 452, 57, 1187, 428, 425, 86, 20, 984, 737, 1054, 1044, 1189, 507, 510, 516, 520, 1070, 558, 503, 615, 541, 1062, 462, 446, 91, 524, 525, 538, 136, 529, 531, 283, 526, 527, 137, 301, 138, 290, 506, 284, 139],
      [445, 444, 428, 430, 425, 22]
    ] (by decide +kernel)

private theorem block1192 {env : Nat → Bool}
    (prior : PrefixSat database env 1192) : PrefixSat database env 1200 :=
  Rup.checkBlock_sound prior
    [
      [19, 284, 59, 88, 117, 85, 453, 290, 448, 293, 90, 1042, 506, 1052, 511, 724, 518, 1077, 1072],
      [1072, 1073, 1077, 541, 724, 525, 1052, 1120, 136, 265, 1170],
      [284, 508, 517, 1071, 1076, 731, 1053, 1043, 294, 511, 154, 137, 262, 290, 291, 265, 293, 286, 316, 167, 274, 259],
      [19, 451, 529, 531, 526, 527, 1192, 447, 449, 453, 90, 119, 504, 507, 516, 1070, 1075, 737, 1054, 1044, 1193, 518, 1194, 506, 138, 155, 989, 286, 282, 265, 288, 301, 297, 283, 317, 131, 274, 259],
      [1053, 1043, 293, 1042, 373, 297, 316, 282, 274, 915, 260],
      [262, 989, 50],
      [452, 456, 459, 453, 445, 447, 109],
      [260, 259, 444, 445, 912, 131, 130, 221, 503, 1036, 519, 383, 1070, 737, 1075]
    ] (by decide +kernel)

private theorem block1200 {env : Nat → Bool}
    (prior : PrefixSat database env 1200) : PrefixSat database env 1208 :=
  Rup.checkBlock_sound prior
    [
      [462, 1076, 459, 450, 448, 150, 504, 507, 1019, 931, 108, 434, 427, 429],
      [260, 259, 208, 210, 205, 206, 7],
      [450, 452, 764, 448, 149, 517, 150, 508, 506],
      [513, 448, 150, 504, 507, 510, 516, 762],
      [1079, 1063, 460, 1076, 1071, 260, 259, 1202, 463, 459, 1062, 615, 1070, 1203, 453, 149, 505, 507, 516, 501, 502, 131, 130, 446],
      [1201, 259, 1038, 1035, 919, 217],
      [1035, 1038, 147, 210, 896, 217, 180, 786, 195],
      [265, 1035, 214, 209, 1038, 192, 187, 426, 425, 271, 1135, 274, 266, 268, 208, 211, 259, 260, 217, 79, 159, 797, 202, 264, 185, 41, 40, 207]
    ] (by decide +kernel)

private theorem block1208 {env : Nat → Bool}
    (prior : PrefixSat database env 1208) : PrefixSat database env 1216 :=
  Rup.checkBlock_sound prior
    [
      [447, 450, 993, 445, 1063, 479, 463, 460, 446, 451, 453, 449, 60, 56, 510, 430, 505, 437, 89, 422],
      [507, 509, 504, 505, 30],
      [504, 505, 30],
      [523, 541, 538, 525, 529, 119, 526],
      [288, 285, 286, 290, 53],
      [287, 289, 284, 53],
      [1201, 1199],
      [523, 541, 538, 525, 529, 531, 526, 67]
    ] (by decide +kernel)

private theorem block1216 {env : Nat → Bool}
    (prior : PrefixSat database env 1216) : PrefixSat database env 1224 :=
  Rup.checkBlock_sound prior
    [
      [428, 1191, 426],
      [1070, 513, 509, 510, 512, 516, 505, 552, 501, 136, 1215],
      [88, 112, 427],
      [429, 425, 427, 431, 85, 1197, 19, 291, 268, 286, 48, 1171],
      [1035, 434, 437, 429, 423, 1218, 1217, 1075, 737, 1054, 322, 317, 275, 294, 1219, 108, 56, 268, 431, 262, 263, 989, 426, 1133, 128, 206],
      [456, 452, 453, 459, 447, 448, 444, 445, 1216, 1220, 1065, 615, 1070, 1217, 762, 515, 516, 552, 507, 505, 771, 117, 538, 531],
      [445, 444, 1070, 1217, 762, 515, 516, 552, 507, 505, 771, 117, 538, 531],
      [1035, 1038, 274, 948, 265]
    ] (by decide +kernel)

private theorem block1224 {env : Nat → Bool}
    (prior : PrefixSat database env 1224) : PrefixSat database env 1232 :=
  Rup.checkBlock_sound prior
    [
      [1052, 1055, 1045, 1223],
      [445, 444, 523, 524, 136, 503, 135],
      [445, 444, 529, 531, 526, 527, 93, 503, 118, 431, 425, 426, 139, 85, 284, 290],
      [287, 289, 284, 285, 17],
      [281, 282, 1225],
      [1042, 136, 501, 517, 1071, 1076, 731, 1053, 373, 316, 1205, 274, 265, 267, 262, 989, 48],
      [1042, 1053, 373, 1043, 316, 300, 283, 915, 260, 971, 274, 265],
      [265, 267, 262, 152, 110, 425, 431]
    ] (by decide +kernel)

private theorem block1232 {env : Nat → Bool}
    (prior : PrefixSat database env 1232) : PrefixSat database env 1240 :=
  Rup.checkBlock_sound prior
    [
      [1201, 217, 202, 260, 214, 209, 262, 263, 783, 110, 98, 290, 431, 189, 284, 425, 426, 184, 1005, 129, 123, 207],
      [1076, 1071, 524, 523, 1227, 445, 444, 513, 1070, 1075, 737, 1054, 1044, 615, 1065, 517, 434, 502, 429, 135, 283, 301, 300, 1043, 317, 374, 271, 1038, 1035, 266, 192, 214, 1231, 274, 260, 1201, 217, 786, 195, 180, 1232, 268, 1135, 152, 211, 425, 427, 431, 19, 1148, 284, 264, 290, 787],
      [260, 259, 9, 1201, 1038, 1035, 192, 214, 217, 187, 209, 202, 207, 123, 40, 185],
      [1227, 300, 1043, 429, 425, 427, 431, 19, 114, 284, 504, 1234, 1056, 374, 1044, 737, 301, 1075, 1078, 290, 1070, 1062, 1198, 513, 132, 510],
      [260, 259, 9, 502, 501, 445, 444, 422, 423, 1227, 131, 130, 281, 283, 296, 300, 1230, 1043, 731, 1058, 1079, 1036, 1063, 457, 1235, 54, 86, 146, 431, 454, 202, 426, 218, 1234, 209, 211, 1056, 207, 147, 1044, 128, 284, 301, 449, 290, 109],
      [1227, 131, 300, 283],
      [287, 289, 284, 166, 153, 527, 532],
      [1216, 1066, 441, 445, 423, 424, 437, 109, 479, 993]
    ] (by decide +kernel)

private theorem block1240 {env : Nat → Bool}
    (prior : PrefixSat database env 1240) : PrefixSat database env 1248 :=
  Rup.checkBlock_sound prior
    [
      [1216, 445, 1062, 1065, 993, 437, 109, 422],
      [1053, 1047, 278, 281, 299, 296, 283, 287, 289, 284, 47, 259, 261, 274, 915, 1045, 373],
      [1053, 265, 1241, 1042, 1230, 316, 373, 287, 274, 1135, 1038, 1035, 284, 1201, 214, 217, 211, 786, 141, 195, 180],
      [1035, 1038, 195, 808, 895, 427, 432],
      [1035, 444, 445, 82, 1243, 180, 896, 141],
      [429, 214, 209, 180, 181, 874, 896, 74, 140, 207, 425, 427, 123, 431, 184, 122, 189],
      [1132, 262, 1038, 1035, 915, 192, 971, 1045, 1052, 724, 1082, 1068, 439, 1244, 459, 485, 438, 1245, 195, 808, 895, 425, 431],
      [265, 263, 267, 287, 285, 289, 186, 786, 895, 184, 217, 432, 208, 427, 206, 123]
    ] (by decide +kernel)

private theorem block1248 {env : Nat → Bool}
    (prior : PrefixSat database env 1248) : PrefixSat database env 1256 :=
  Rup.checkBlock_sound prior
    [
      [425, 1068, 439, 287, 285, 1132, 262, 284, 289, 432, 431, 427, 438, 442, 485, 835, 459],
      [287, 285, 1132, 262, 1068, 284, 289, 438, 442, 485, 835, 459],
      [1035, 265, 263, 262, 267, 287, 285, 284, 289, 808, 180, 181, 874, 140],
      [1067, 287, 285, 265, 1132, 263, 267, 289, 459, 460, 485, 1082, 724, 1052, 1055, 1045, 1038, 1035, 277, 214, 209, 1250, 425, 1247, 431, 195, 180, 896, 821, 127, 261, 453, 877, 448, 217, 128, 208, 206],
      [265, 263, 267, 287, 285, 289, 1052, 1055, 1042, 1045, 1038, 1035, 1250, 299, 277, 192, 214, 425, 209, 431, 895, 195, 180, 181, 1245, 896, 821, 283, 122, 261, 189, 877, 183, 217, 96, 208, 206],
      [287, 285, 265, 1132, 1252, 724, 1082, 428, 284, 431, 1107, 437, 480, 463, 1068, 439, 263, 262, 267, 289, 180, 181, 896, 127, 141, 445, 446, 1251, 460, 82, 441, 453, 424, 448, 156],
      [277, 1252, 724, 1082, 1068, 287, 284, 285, 431, 1107, 439, 428, 265, 263, 262, 267, 289, 874, 896, 821, 141, 971, 261, 445, 283, 79, 121, 1251, 424, 441],
      [214, 209, 265, 263, 267, 123, 206, 207, 208, 68, 217, 202]
    ] (by decide +kernel)

private theorem block1256 {env : Nat → Bool}
    (prior : PrefixSat database env 1256) : PrefixSat database env 1264 :=
  Rup.checkBlock_sound prior
    [
      [267, 425, 431, 289, 265, 262, 287, 285, 1132, 284, 1107, 867, 1079, 731, 1057, 1010, 1039, 429, 427, 214, 895, 1253, 196, 195, 1038, 373, 1042, 1045, 299, 277, 1254, 182, 1255, 184, 189, 122, 210, 211, 903, 217, 206, 261, 203, 73],
      [265, 263, 267, 287, 285, 289, 186, 188, 786, 184, 122, 218, 123, 211, 206],
      [1248, 422, 423, 1227],
      [206, 208, 217, 1035, 374, 1043, 300, 265, 989, 262, 267, 422, 423, 48, 281, 283, 296, 77, 1042, 207, 383, 209, 1036, 218],
      [265, 263, 262, 267, 281, 282, 12],
      [423, 428, 437, 1065, 1078, 737, 1042, 989, 1132, 373, 374, 731, 316, 1079, 615, 277, 1066, 479, 1070, 261, 441, 438, 459, 519, 424, 431, 444, 1011],
      [214, 209, 1065, 1078, 737, 1054, 1260, 265, 989, 1132, 263, 206, 208, 217, 211, 203, 786, 207, 41, 195, 261, 180, 277, 97, 317, 316, 297, 1053, 290, 731, 284, 1079, 141, 479, 445, 459],
      [192, 187, 184, 185, 186, 96, 195, 181]
    ] (by decide +kernel)

private theorem block1264 {env : Nat → Bool}
    (prior : PrefixSat database env 1264) : PrefixSat database env 1272 :=
  Rup.checkBlock_sound prior
    [
      [1042, 1052, 724, 1082, 1068, 265, 262, 989, 267, 48, 423, 439, 46, 1132, 263, 425, 428, 437, 1261, 1038, 1035, 1262, 1263, 123, 427, 429, 432, 442, 438, 424, 1066, 485, 1079, 625, 459, 731, 1070, 444, 1053, 519, 316, 1011, 960],
      [993, 456, 444, 1070, 519, 131, 1222, 503, 453, 86],
      [445, 444, 265, 989, 263, 262, 267, 110, 81, 502, 284, 516, 290, 509, 895, 168, 195, 181],
      [1070, 265, 989, 263, 267, 1263, 123, 426, 262, 48, 423, 1068, 1266, 431, 442, 438, 424, 485, 1265],
      [1260, 296, 267, 265, 989, 262, 46, 1038, 1262, 316, 960, 1043, 297, 263, 1263, 123, 426, 428, 1132, 1042, 1052, 724, 1082, 480, 463, 1264, 48, 423, 12, 1070, 519, 1267, 459, 485, 441, 438, 424, 431, 959, 1011, 217, 446, 208, 994, 205, 284, 105, 290],
      [1260, 296, 267, 265, 989, 262, 46, 1038, 1262, 263, 1263, 123, 426, 1264, 48, 423, 1042, 1052, 724, 1132, 1043, 297, 1268, 625, 1066, 479, 438, 459, 431, 445, 1239, 81, 290, 284],
      [1038, 1260, 296, 1264, 265, 262, 989, 267, 48, 423, 46, 1132, 263, 1065, 1262, 1078, 1263, 737, 123, 1054, 426, 428, 1269, 1053, 731, 1079, 615, 1066, 479, 1070, 441, 438, 459, 424, 431, 1265, 1266, 960, 297, 317],
      [1070, 519, 989, 262, 1217, 110, 502, 503, 515, 516, 136, 507, 1029]
    ] (by decide +kernel)

private theorem block1272 {env : Nat → Bool}
    (prior : PrefixSat database env 1272) : PrefixSat database env 1280 :=
  Rup.checkBlock_sound prior
    [
      [265, 262, 989, 267, 48, 423, 1260, 1132, 263, 1038, 1250, 1270, 296, 440, 437, 424, 428, 430, 426, 21, 1271, 446, 463, 1063, 1079, 731, 1053, 316, 959, 217, 208, 206, 1263, 123],
      [267, 265, 989, 262, 46, 277, 261, 513, 508, 426, 425, 1260, 263, 296, 791, 289, 284, 1012, 1016, 134, 448, 506, 133],
      [1035, 1272],
      [425, 1070, 1274, 373, 1042, 1045, 1273],
      [265, 262, 989, 267, 48, 423, 1260, 1063, 1067, 1079, 438, 731, 1275, 625, 724, 1052, 1252, 1042, 296],
      [426, 425, 1083, 265, 262, 989, 267, 48, 423, 46, 1260, 1132, 263, 1042, 1045, 296, 791, 277, 289, 1249, 1252, 284, 261, 724, 860, 616, 625, 615, 1071, 1063, 820, 1239, 731, 463, 424, 459, 1057, 1213, 1016, 479, 446, 134, 1004, 1011, 504, 520, 507],
      [265, 262, 989, 267, 48, 423, 46, 1260, 263, 1053, 373, 1035, 1250, 1270, 220, 296, 437, 316, 430, 277, 959, 21, 261, 217, 446, 208, 210, 126, 205, 204, 41],
      [1062, 1065, 459, 437, 1216]
    ] (by decide +kernel)

private theorem block1280 {env : Nat → Bool}
    (prior : PrefixSat database env 1280) : PrefixSat database env 1288 :=
  Rup.checkBlock_sound prior
    [
      [265, 989, 1132, 262, 267, 48, 423, 1279, 615, 731, 440, 437, 424, 428, 430, 1276, 425, 426, 1277, 463, 1278],
      [1280, 265, 989, 1132, 262, 267, 48, 423, 1279, 615, 731, 1052, 373, 724, 1035, 625, 1270, 1066, 1250, 438, 1256],
      [267, 265, 989, 262, 46, 1281, 1045, 277, 261, 1042, 791, 284, 1260, 296, 289, 1083, 48, 423, 1132, 263, 867, 1258, 625, 81, 724, 445, 1055, 879],
      [265, 262, 989, 267, 48, 1260, 1132, 263, 1280, 1281, 1042, 296, 289, 1282, 1250, 1055, 724, 625, 479, 1239, 459],
      [287, 284, 289, 423, 989, 1132, 263, 1063, 1239, 463, 459, 479, 440, 437, 424, 430, 1271, 81, 446],
      [1283, 1274, 265, 262, 989, 267, 48, 1284, 1079, 731, 373, 1045, 1042, 1057, 287, 284, 1070, 423, 440, 437, 1004, 424, 428, 1273],
      [265, 989, 1132, 1283, 1274, 1055, 724, 1082, 1285, 480, 463, 287, 284, 289, 1070, 263, 262, 267, 81, 446, 110, 502, 516, 507, 509, 504, 132, 134, 453, 447],
      [265, 989, 1132, 1283, 1274, 1055, 724, 1082, 1285, 480, 463, 267, 262, 46, 48, 1284, 1079, 731, 373, 1045, 277, 261, 287, 284, 289, 1070, 423, 459, 485, 438, 460, 1286, 430, 431, 441, 426, 424, 1213, 1016, 446, 134, 131, 504, 501, 507, 516]
    ] (by decide +kernel)

private theorem block1288 {env : Nat → Bool}
    (prior : PrefixSat database env 1288) : PrefixSat database env 1296 :=
  Rup.checkBlock_sound prior
    [
      [513, 508, 265, 989, 262, 267, 129, 134, 205, 504, 506, 208, 507, 161, 221, 516, 204, 502, 146],
      [1283, 1274, 1055, 724, 1082, 1070, 265, 262, 989, 267, 48, 423, 287, 289, 284, 1284, 1079, 731, 1057, 1036, 1287, 444, 1288, 993, 485, 438, 872],
      [265, 989, 1132, 262, 267, 48, 423, 1279, 1078, 737, 1260, 1289, 296, 1042, 383, 46, 1283, 1274, 374, 316, 277, 261, 1261, 373, 731, 1079, 820, 424, 1003, 1063, 463, 1036, 1070, 263, 12, 1005, 129, 134, 1288, 205, 504, 446, 211, 855, 147, 501],
      [265, 989, 1132, 262, 267, 48, 423, 1279, 1078, 737, 1283, 46, 1260, 263, 1274, 374, 1043, 297, 1289, 296, 1042, 1261, 316, 373, 426, 277, 731, 261, 1079, 1063, 820, 463, 424, 1290, 284, 290, 1239, 459, 479, 888, 1271, 21, 446],
      [265, 262, 989, 267, 48, 423, 1291, 425, 428, 437, 1260, 1264, 296, 1067, 480, 438, 1082, 1252, 724],
      [425, 423, 989, 1132, 263, 444, 459, 1069, 439, 446, 81, 432, 431, 427, 442, 53, 424],
      [289, 1070, 989, 263, 81, 1258, 1082, 724, 1052, 1055, 1045, 1206, 277, 501, 261, 515, 516, 552, 507, 509, 771, 167, 538, 526, 529],
      [265, 262, 989, 267, 48, 423, 1132, 46, 1283, 1291, 1260, 1264, 296, 791, 284, 1294, 445, 459, 1069, 439, 289, 1292, 463, 1293, 867, 1079, 731, 1057, 1036, 263, 438, 485, 442, 1082, 424, 724, 1052, 1055, 1045, 1038, 1035, 1014, 1247, 126, 195, 874, 180]
    ] (by decide +kernel)

private theorem block1296 {env : Nat → Bool}
    (prior : PrefixSat database env 1296) : PrefixSat database env 1304 :=
  Rup.checkBlock_sound prior
    [
      [1260, 265, 989, 1132, 262, 267, 46, 48, 423, 1283, 1291, 425, 1264, 428, 296, 791, 289, 284, 1292, 463, 1293, 1294, 445, 459, 1069, 439, 1295, 429, 431, 427, 1271, 1251, 424, 441],
      [265, 262, 989, 1132, 287, 284, 289, 867, 1079, 731, 1057, 1036, 425, 428, 437, 1296, 263, 267, 429, 1256, 1252, 431, 427, 1035, 237, 724, 1257, 373, 192, 1082, 195, 1042, 1045, 480, 180, 299, 283, 971, 106, 102, 787, 444, 202, 210, 460, 218, 221, 802, 204, 97],
      [438, 287, 284, 289, 1296, 265, 989, 263, 267, 1069, 485, 442, 1082, 724, 1052, 1055, 1042, 299, 283, 1246, 49, 424],
      [445, 444, 287, 284, 289, 265, 263, 267, 1083, 1082, 1070, 724, 1052, 1055, 1045, 1035, 1206, 971, 501, 797, 516, 161, 507, 505],
      [265, 989, 1132, 1297, 1298, 459, 444, 262, 287, 284, 289, 867, 1079, 731, 263, 267, 49, 1299, 1068, 1258, 442, 106, 424, 971, 1246, 1045, 373],
      [287, 284, 289, 1296, 265, 989, 1132, 263, 262, 867, 1079, 731, 1297, 1298, 459, 444, 445, 1300, 283, 299, 1042, 1052, 373, 724, 1206, 1082, 625, 1258, 1070, 110, 519, 503],
      [422, 423, 1227],
      [1302, 1301, 1250, 1055, 724, 287, 284, 289, 265, 989, 262, 82, 54, 426, 431, 438, 1298, 1066, 993, 1079, 625, 731, 1070, 1057, 1288, 1036]
    ] (by decide +kernel)

private theorem block1304 {env : Nat → Bool}
    (prior : PrefixSat database env 1304) : PrefixSat database env 1312 :=
  Rup.checkBlock_sound prior
    [
      [1302, 265, 989, 1132, 1303, 444, 459, 1298, 1301, 1250, 1055, 724, 1082, 287, 284, 289, 1296, 263, 262, 267, 430, 431, 437, 836, 426, 480, 479, 731, 79, 463, 625, 373, 446, 1070, 1042, 1045, 519, 299, 277, 283, 261, 130, 502, 503, 515, 1238, 552, 535],
      [1070, 519, 130, 502, 503, 515, 1238, 552, 535],
      [1057, 1036, 265, 989, 1304, 262, 1302, 1301, 1250, 373, 1045, 1296, 1042, 299, 283, 971, 102, 202, 218, 267, 289, 1010, 287, 284, 263, 875, 221, 204, 120, 182, 802, 97],
      [1303, 444, 1302, 1301, 1250, 1055, 724, 1082, 1064, 1296, 265, 263, 373, 1042, 1045, 299, 283, 971, 1306, 464, 460, 446, 1063, 1305, 625],
      [1302, 1301, 287, 284, 289, 267, 265, 262, 1304, 1303, 444, 1307, 731, 1079, 1063, 460, 875, 989, 1132, 860, 1078, 737, 836, 428, 822, 971, 1045, 383, 1036, 221, 1010, 203, 204, 218, 140, 74, 182, 802],
      [287, 284, 289, 181, 182, 195, 806, 237],
      [1302, 1301, 287, 284, 289, 267, 265, 262, 1304, 1303, 444, 1307, 731, 1079, 1063, 460, 875, 836, 428, 426, 989, 1132, 860, 1078, 737, 263, 822, 971, 1045, 383, 1036, 1010, 1257, 1308, 1309, 140, 202, 218, 217, 237, 195, 180, 802, 97],
      [265, 989, 1132, 289, 287, 284, 860, 1078, 737, 1302, 1301, 1250, 374, 1296, 263, 262, 267, 1303, 444, 1304, 1307, 731, 1079, 836, 1063, 428, 463, 460, 426, 446, 875, 79, 1310, 283, 299, 1042, 316, 383, 277, 1036, 261, 1257, 221, 102, 202, 204, 218, 217, 237, 195, 180, 141, 97, 211, 205]
    ] (by decide +kernel)

private theorem block1312 {env : Nat → Bool}
    (prior : PrefixSat database env 1312) : PrefixSat database env 1320 :=
  Rup.checkBlock_sound prior
    [
      [989, 1132, 263, 1079, 1022, 1239, 424, 459, 440, 479],
      [1302, 1301, 1250, 1055, 724, 1082, 1311, 267, 265, 989, 1296, 289, 287, 284, 1312, 731, 373, 1042, 299, 283, 80, 424, 440, 480, 1045, 971, 1057, 1036, 1132, 263, 262, 459, 460, 485, 441, 428, 430, 426, 875, 102, 1257, 221, 202, 204, 218, 217, 237, 195, 180, 802, 97],
      [1296, 265, 989, 263, 267, 287, 289, 284, 1302, 1301, 1250, 1055, 724, 1082, 1311, 1312, 731, 1057, 373, 1036, 1042, 299, 283, 80, 424, 1313, 444, 1216, 1239, 441, 625, 485, 1070, 993, 1288],
      [1035, 220, 1038, 198, 265, 989, 263, 267, 180, 182, 195, 140, 186, 786, 895, 204, 184, 217, 1255, 208, 426, 205, 431, 101, 438, 422],
      [1043, 1053, 731, 1079, 1066, 265, 989, 263, 262, 267, 1038, 1035, 1315, 874, 821, 140, 181, 195, 186, 786, 895, 184, 217, 901, 208, 1078, 206, 737, 123, 1054, 426, 317, 431, 277, 438, 261, 423, 76],
      [989, 1132, 263, 1062, 1240, 459],
      [265, 989, 1132, 459, 1260, 1314, 296, 1042, 1317, 1078, 737, 383, 1036, 1296, 262, 267, 374, 373, 1043, 316, 731, 300, 1079, 615, 283, 1063, 479, 1070, 80, 971, 463, 460, 440, 422, 424, 437, 428, 430, 426, 106, 102, 818, 446, 202, 180, 130, 218, 802, 502, 169, 516, 505, 507],
      [1260, 1314, 296, 1042, 1052, 724, 1082, 1296, 265, 989, 1132, 263, 267, 459, 485, 1318, 1038, 1035, 1315, 1316, 874, 300, 140, 283, 181, 74, 195, 205, 786, 208, 217]
    ] (by decide +kernel)

private theorem block1320 {env : Nat → Bool}
    (prior : PrefixSat database env 1320) : PrefixSat database env 1328 :=
  Rup.checkBlock_sound prior
    [
      [1319, 1216, 441, 444, 1314, 1296, 265, 989, 263, 262, 267, 1038, 1035, 1315, 1316, 214, 874, 300, 209, 140, 283, 181, 80, 74, 195, 424, 207, 188, 142],
      [1319, 1216, 265, 1317, 1078, 737, 1260, 1314, 296, 1042, 1052, 724, 1082, 1296, 989, 267, 485, 1320, 374, 373, 1043, 731, 300, 1079, 283, 479, 80, 437, 422],
      [444, 989, 263, 262, 1066, 1239, 438, 82, 54, 426, 431],
      [1260, 1314, 296, 1042, 1052, 724, 1082, 1068, 1296, 265, 989, 263, 267, 1319, 445, 1321, 993, 109, 422, 1322, 1079, 731, 1053, 1230, 373, 1043, 316, 424, 1038, 1035, 300, 442, 192, 198, 283, 1245, 971, 195, 812, 821, 186, 426, 182, 184, 1255],
      [1323, 1260, 1314, 296, 1042, 1296, 265, 263, 262, 267, 1053, 373, 1043, 316, 1038, 1035, 297, 300, 192, 290, 283, 187, 284, 971, 923, 808, 904, 797, 180, 217, 69, 208, 185, 205, 37],
      [1038, 192, 187, 1035, 265, 989, 1132, 422, 1279, 1324, 731, 615, 1070, 1260, 1314, 296, 1042, 1078, 737, 383, 1036, 1079, 1063, 463, 263, 262, 267, 808, 923, 180, 141, 445, 446, 459, 1288, 479, 998, 437, 430],
      [1066, 820, 441, 428],
      [265, 989, 1132, 1324, 731, 1079, 1326, 424, 422, 1279, 1078, 737, 1323, 1260, 1325, 1093, 284, 297, 290]
    ] (by decide +kernel)

private theorem block1328 {env : Nat → Bool}
    (prior : PrefixSat database env 1328) : PrefixSat database env 1336 :=
  Rup.checkBlock_sound prior
    [
      [265, 989, 1132, 1324, 731, 1079, 1063, 463, 1326, 424, 54, 446, 422, 1279, 1078, 737, 1054, 1044, 1323, 1296, 263, 262, 1035, 214, 1327, 283, 301, 290, 284, 808, 998, 180, 129, 141, 205, 211],
      [265, 989, 1132, 1324, 731, 1079, 1326, 424, 422, 1279, 615, 1070, 519, 1260, 1314, 296, 1042, 1078, 737, 383, 1036, 1063, 463, 1323, 1296, 263, 262, 54, 446, 1328, 374, 1043, 316, 297, 300, 290, 283, 284, 971, 102, 130, 125, 503, 204, 147, 221, 210],
      [265, 989, 1132, 1324, 731, 1079, 1326, 1066, 263, 422, 1279, 615, 1070, 438, 513, 424, 1329, 430, 431, 437, 426, 479, 456, 993, 459, 444, 445, 88, 23, 510, 453, 505, 448, 133],
      [1314, 1296, 267, 265, 989, 1330, 80, 283, 300, 1043, 1058, 1036, 1324, 731, 1323, 1078, 615, 737, 1070, 1054, 1288, 1044, 284, 301, 290],
      [989, 263, 262, 88, 23, 511, 453, 448, 128, 133, 206, 506, 1133, 134, 1056, 284, 1044, 290, 301],
      [1324, 731, 1076, 1071, 514, 1296, 267, 265, 989, 1330, 80, 283, 1323, 1331, 1062, 1065, 456, 434, 1332, 431, 426],
      [1296, 267, 265, 989, 1330, 80, 283, 1323, 1314, 993, 1005, 1062, 284, 1078, 290, 737, 301, 1054, 1044],
      [1063, 989, 1132, 263, 262, 459, 460, 1062, 479, 1078, 434, 737, 431, 374, 426, 57, 453, 448, 128, 1133, 206]
    ] (by decide +kernel)

private theorem block1336 {env : Nat → Bool}
    (prior : PrefixSat database env 1336) : PrefixSat database env 1344 :=
  Rup.checkBlock_sound prior
    [
      [1334, 1314, 1296, 267, 265, 989, 1330, 80, 283, 300, 1043, 1324, 731, 1079, 1132, 1335, 444, 1333, 1331, 423, 1279],
      [1334, 265, 989, 1132, 54, 1331, 423, 1279],
      [1296, 267, 265, 989, 1330, 80, 283, 1324, 731, 1079, 1323, 1132, 1337, 444, 459, 1062, 479, 1078, 437, 737, 1107, 1054, 284, 1044, 290, 301],
      [1334, 265, 989, 1132, 1324, 731, 1079, 1063, 463, 445, 446, 459, 1331, 1062],
      [1330, 1339, 1336, 21, 1338, 426, 428],
      [434, 1260, 1314, 296, 1042, 1052, 724, 1082, 1296, 485, 479, 438, 1079, 423, 731, 1230],
      [515, 1260, 1314, 296, 1296, 265, 262, 1230, 731, 615, 1070, 552, 516, 507, 509, 771, 154, 538, 527, 529],
      [1260, 1314, 296, 1296, 265, 989, 1132, 262, 434, 1065, 1341, 459, 444, 106, 110, 502, 1342, 423, 438, 1066, 1079, 731, 1053, 1043, 316, 300, 971, 283]
    ] (by decide +kernel)

private theorem block1344 {env : Nat → Bool}
    (prior : PrefixSat database env 1344) : PrefixSat database env 1352 :=
  Rup.checkBlock_sound prior
    [
      [1260, 1314, 296, 1296, 265, 1043, 316, 300, 971, 283],
      [1344, 1053, 731, 1079, 1340, 425, 428, 1260, 1314, 296, 265, 989, 1132, 263, 1279, 437, 1078, 737, 374, 1038, 1035, 1262, 479, 128, 456, 448, 451, 453, 449, 57],
      [989, 263, 57, 88, 453, 510, 448, 505, 133],
      [1340, 1343, 429, 427, 265, 989, 263, 262, 106, 110, 502, 1344, 1053, 731, 1345, 1076, 423, 1071, 1342, 517, 1062, 508, 456, 451, 1346, 449, 133, 505, 506, 507, 90, 520, 503],
      [451, 423, 1314, 265, 989, 263, 447, 449, 453, 128, 133, 1259, 506, 202, 162],
      [265, 989, 1132, 1347, 444, 459, 1062, 1078, 737, 1054, 1044, 1340, 1343, 429, 427, 1260, 1314, 296, 1296, 263, 423, 1107, 1230, 284, 731, 1079, 615, 1063, 1070, 460, 513, 508, 1348, 109, 290, 297, 301, 1093, 283],
      [1340, 1343, 429, 427, 425, 428, 1260, 1314, 296, 1042, 1296, 265, 989, 1132, 262, 267, 1347, 444, 459, 1349, 437, 1345, 479, 102, 1079, 202, 731, 1053, 373, 1043, 1035, 300, 217, 283, 208, 77, 205],
      [1340, 425, 428, 422, 437, 1260, 1314, 296, 1042, 1052, 724, 1082, 1296, 485, 479, 441, 1079, 424, 731, 1230]
    ] (by decide +kernel)

private theorem block1352 {env : Nat → Bool}
    (prior : PrefixSat database env 1352) : PrefixSat database env 1360 :=
  Rup.checkBlock_sound prior
    [
      [265, 989, 1132, 262, 1350, 422, 1279, 1351, 459, 444, 106, 110, 1344, 502, 1053, 1342, 731, 424, 1079, 1326],
      [1260, 1314, 296, 1042, 1052, 724, 1082, 1068, 442, 1296, 422, 424, 438, 1230, 1066, 731, 1079],
      [1340, 425, 1352, 431, 1353, 434, 1065, 1078, 737, 265, 989, 1132, 1341, 459, 444, 456, 1079, 615, 1066, 1070, 435, 438, 513, 432, 423, 508, 427, 1348, 1346],
      [1340, 425, 1260, 1314, 296, 1042, 1296, 265, 989, 267, 1352, 431, 1353, 1354, 731, 1053, 373, 1043, 1344, 1035, 904, 300, 217, 283, 208, 77, 205],
      [1340, 425, 265, 989, 1132, 1355, 445, 459, 1341, 431, 428, 1260, 1314, 296, 1042, 1052, 724, 1082, 1296, 262, 1053, 1230, 1344, 423, 106, 437, 446, 480, 463],
      [265, 262, 989, 1132, 1340, 425, 428, 1355, 445, 459, 1062, 1341, 431, 1356, 731, 1079, 1063, 479, 463, 437, 446, 423, 110, 1342, 502],
      [1357, 274, 281, 296, 1062, 479, 1078, 434, 737, 429, 1054, 374, 427, 322, 317, 1035, 275, 297, 300, 290, 283, 82, 85, 262, 449, 1171],
      [1357, 1107, 284, 422, 274, 281, 1079, 1063, 460, 451, 54, 1358, 459, 1190, 427, 429, 434, 1065, 1078, 849, 737, 290, 1054, 297, 317]
    ] (by decide +kernel)

private theorem block1360 {env : Nat → Bool}
    (prior : PrefixSat database env 1360) : PrefixSat database env 1368 :=
  Rup.checkBlock_sound prior
    [
      [445, 1079, 1063, 422, 1359, 446, 462, 463, 1062, 479, 452, 1190, 615, 434, 429, 427, 1031, 86],
      [1063, 462, 463, 1062, 479, 1078, 437, 737, 428, 1054, 426, 317, 1185, 300, 283],
      [1357, 274, 445, 1079, 1066, 1360, 438, 429, 1361, 446, 54, 425, 427, 428, 437, 1187, 479, 459],
      [1357, 423, 274, 281, 296, 1063, 460, 1326, 459, 1279, 424, 479, 1078, 437, 737, 428, 1054, 374, 425, 426, 322, 317, 275, 300, 283, 80, 83, 268, 453, 262, 263, 448, 1133, 128, 206],
      [423, 440, 437, 424, 428, 1190, 426],
      [1357, 445, 1079, 1066, 274, 1362, 423, 438, 429, 1363, 452, 1364, 1065, 1144, 1078, 426, 427, 737, 428, 1054, 441, 317, 424, 300, 83, 283],
      [1079, 1066, 423, 438, 429, 445, 450, 764, 1364, 447, 515, 1065, 1144, 479, 1019, 1078, 615, 426, 427, 462, 507, 509, 737, 552, 428, 446, 504, 771, 1054, 374, 441, 106, 170, 538, 322, 1038, 1035, 424, 188, 531, 272, 797, 217, 195, 173, 202, 181, 264, 140, 269],
      [1365, 1201, 260, 259, 281, 296, 1079, 1063, 445, 460, 423, 1366, 1326, 463, 459, 1279, 424, 446, 479, 1078, 106, 437, 737, 262, 428, 1054, 374, 425, 322, 1038, 1035, 272, 214, 797, 217, 209, 202, 786, 195, 180, 181, 140, 269, 268, 264, 271, 317, 300, 283, 83, 453, 447, 157, 206, 207, 211, 41]
    ] (by decide +kernel)

private theorem block1368 {env : Nat → Bool}
    (prior : PrefixSat database env 1368) : PrefixSat database env 1376 :=
  Rup.checkBlock_sound prior
    [
      [445, 1063, 463, 459, 446, 1062, 479, 106, 54, 1078, 262, 425, 737, 428, 1054, 374, 437, 1044, 1038, 1035, 915, 1107, 192, 214, 217, 283, 284, 786, 300, 301, 290, 195, 317, 180, 271, 1135, 266, 268, 211, 264, 787],
      [434, 429, 452, 437, 1187, 422, 427, 54, 86, 446, 1031, 462, 615, 1062],
      [1079, 1365, 260, 1201, 1367, 1368, 1132, 428, 769, 425, 426, 54, 20, 446, 1147, 462, 1361, 1062, 271, 1078, 266, 268, 737, 264, 374, 1234],
      [445, 1079, 1066, 1365, 260, 1201, 1367, 1368, 452, 764, 1370, 1187, 1369, 1065, 479, 1019, 1078, 615, 462, 507, 509, 737, 446, 771, 1054, 374, 54, 784, 1044, 915, 427, 283, 429, 301, 438, 290, 1107, 284],
      [266, 445, 1079, 452, 1132, 1185, 268, 426, 428, 1369, 1065, 479, 1019, 1078, 462, 507, 509, 737, 446, 504, 505, 132, 383, 106, 290, 1036, 264, 284, 221, 162, 161, 204],
      [266, 1079, 1063, 445, 460, 451, 1372, 463, 459, 446, 1062, 479, 106, 54, 1078, 434, 262, 264, 425, 737, 429, 268, 9, 428, 383, 427, 437, 1036, 1107, 215, 284, 290, 85, 447, 449, 453, 128, 127, 207, 212],
      [423, 445, 1063, 1326, 463, 459, 424, 446, 479, 106, 437, 262, 428, 268, 425, 80],
      [1357, 281, 296, 1042, 1079, 1066, 1371, 1043, 316, 297, 300, 271, 274, 283, 259, 260, 1201, 1373, 423, 438, 429, 1374, 1132, 1185, 268, 426, 427, 428, 80, 441, 424]
    ] (by decide +kernel)

private theorem block1376 {env : Nat → Bool}
    (prior : PrefixSat database env 1376) : PrefixSat database env 1384 :=
  Rup.checkBlock_sound prior
    [
      [764, 515, 452, 423, 1079, 1066, 441, 437, 424, 1065, 1019, 1078, 615, 507, 509, 737, 552, 505, 771, 1054, 538, 784, 1044, 529, 290, 526, 301, 155, 283],
      [1357, 1054, 989, 1043, 317, 374, 271, 274, 1035, 268, 259, 214, 107, 781, 286, 291],
      [1054, 1044, 298, 989, 285, 1377, 297, 288, 290, 286, 107, 51, 259, 424, 275, 440, 268, 1019, 132, 509],
      [1357, 989, 285, 281, 296, 452, 1376, 428, 984, 426, 737, 1054, 1044, 322, 1378, 283, 300, 301, 1043, 317, 290, 374, 271, 274, 1035, 268, 781, 214],
      [1357, 1054, 1044, 989, 285, 300, 301, 1043, 317, 290, 374, 271, 274, 1035, 268, 259, 260, 214, 797, 781, 145, 453, 447],
      [1375, 281, 296, 1079, 1063, 445, 460, 423, 1379, 463, 459, 1279, 446, 479, 1078, 615, 437, 737, 1070, 428, 1054, 519, 425, 426, 322, 1380, 283, 1378, 453, 447, 448, 58, 502, 503, 515, 516, 552, 507, 509, 504, 771, 1029, 538, 164, 529, 206, 526, 139, 175, 286, 211, 288, 214, 297, 1035, 1043, 374],
      [1357, 1043, 1054, 374, 317, 915, 274, 260],
      [445, 1075, 1078, 1070, 1062, 1065, 462, 459, 434, 446, 450, 764, 429, 447, 448, 516, 56, 509, 427, 88]
    ] (by decide +kernel)

private theorem block1384 {env : Nat → Bool}
    (prior : PrefixSat database env 1384) : PrefixSat database env 1392 :=
  Rup.checkBlock_sound prior
    [
      [1079, 1063, 447, 448, 85, 446, 462, 463, 1062, 479, 452, 764, 615, 437, 784, 1070, 428, 523, 516, 425, 509, 116],
      [1357, 1054, 322, 278, 259, 261, 274, 915, 316, 374],
      [1079, 1063, 445, 460, 51, 107, 422, 453, 1384],
      [1063, 445, 460, 452, 453, 463, 459, 448, 446, 479, 56, 434, 427, 429],
      [445, 1063, 463, 459, 446, 479, 56, 434, 427, 429],
      [56, 446, 462, 1062, 615, 1070, 784, 516, 523, 509, 116],
      [1079, 1387, 1388, 764, 1389, 427, 429, 849, 434, 1065],
      [1070, 784, 516, 507, 509, 771]
    ] (by decide +kernel)

private theorem block1392 {env : Nat → Bool}
    (prior : PrefixSat database env 1392) : PrefixSat database env 1400 :=
  Rup.checkBlock_sound prior
    [
      [1383, 737, 285, 1079, 1063, 445, 460, 451, 1382, 297, 288, 290, 286, 1385, 1386, 426, 428, 1387, 1390, 448, 449, 450, 463, 459, 446, 1062, 479, 615, 434, 437, 1070, 429, 422, 513, 427, 508, 1391, 501, 502, 1209, 89, 512, 506, 552, 139, 118, 535, 528, 530],
      [1357, 1079, 1063, 445, 460, 281, 296, 1375, 285, 989, 1381, 1383, 737, 1054, 1044, 1392, 283, 300, 301, 1380, 1043, 317, 290, 1387, 374, 271, 274, 1035, 268, 781, 214],
      [1070, 513, 508, 426, 428, 445, 1079, 1063, 501, 502, 764, 1209, 463, 512, 1019, 446, 552, 434, 437, 429, 422, 427, 89, 136, 506, 523, 118, 538, 527, 529],
      [552, 771, 538, 529, 527, 504, 1070, 519, 445, 1063, 463, 459, 446, 479, 118, 437, 503, 1029, 422, 136],
      [426, 428, 1079, 1387, 1066, 1070, 519, 1394, 515, 516, 507, 509, 1395, 450, 927, 447, 448, 427, 429, 434, 438, 479, 422, 462, 446, 26, 503, 1029, 136],
      [445, 1396, 615, 1062, 1065, 462, 459, 434, 446, 450, 429, 448, 427, 56],
      [445, 1071, 1062, 1065, 462, 459, 446, 450, 452, 764, 447, 448, 517, 88, 26, 56, 509, 510, 425, 520, 516, 505, 428, 503, 558, 437, 1215, 422, 136],
      [1357, 1076, 1397, 1398, 615, 1070, 1383, 737, 1054, 1079, 450, 452, 764, 927, 447, 1203, 1391, 516, 425, 260, 509, 428, 274, 88, 1187, 317, 446, 294, 462, 291, 479, 286, 437, 19, 422]
    ] (by decide +kernel)

private theorem block1400 {env : Nat → Bool}
    (prior : PrefixSat database env 1400) : PrefixSat database env 1408 :=
  Rup.checkBlock_sound prior
    [
      [1063, 463, 446, 445, 459, 479, 437, 422, 1217, 1070, 515, 516, 1395, 507],
      [445, 459, 479, 1063, 463, 446, 460, 437, 422, 1217, 88, 447, 453, 1400, 501, 502, 136, 1209, 1211, 512, 552],
      [1079, 1063, 445, 460, 451, 1076, 1397, 1398, 615, 1070, 513, 1399, 463, 446, 1401, 428, 425, 56, 448, 449, 453, 88, 509, 510, 512, 516, 505, 552, 501, 502, 1215, 92],
      [1217, 501, 502, 762, 136, 1209, 453, 1211, 512, 552],
      [1402, 423, 1079, 1063, 445, 460, 1326, 463, 459, 1279, 424, 446, 479, 615, 1217, 437, 1070, 428, 519, 426, 1403, 515, 516, 552, 507, 504, 771, 538, 529, 527, 118, 1029, 503, 136],
      [426, 425, 1046, 515, 1391, 552, 538, 529, 526, 527, 139, 138, 286, 291, 294, 298, 317, 282, 1054, 155, 737, 424, 984, 441],
      [541, 538, 525, 529, 526, 779, 775],
      [1357, 1393, 1404, 450, 448, 507, 504, 150, 260, 274, 1045, 1052, 724, 509, 771, 505, 1076, 764, 515, 553, 447, 452, 1402, 423, 445, 1079, 1066, 425, 426, 1405, 1075, 615, 737, 1062, 1065, 1054, 462, 440, 1364, 437, 446, 424, 26, 91, 1406, 558, 519, 503, 131, 136, 261, 525, 278, 542, 322, 529, 772, 526]
    ] (by decide +kernel)

private theorem block1408 {env : Nat → Bool}
    (prior : PrefixSat database env 1408) : PrefixSat database env 1416 :=
  Rup.checkBlock_sound prior
    [
      [1393, 1404, 764, 515, 450, 448, 447, 452, 1402, 423, 1079, 1066, 507, 509, 1407, 428, 441, 437, 424, 1065, 479, 615, 462, 1070, 446, 519, 26, 503, 1029, 136],
      [445, 1076, 1071, 1393, 1402, 423, 1404, 450, 452, 764, 447, 448, 1408, 520, 516, 1019, 1070, 558, 440, 437, 615, 424, 428, 1062, 426, 462, 446, 26, 503, 136, 1211],
      [1409, 289, 445, 1079, 1065, 479, 615, 459, 1391, 764],
      [1409, 287, 285, 1302, 289, 1410, 440, 1364, 437, 424, 1279, 428, 615, 425, 1391, 86, 502],
      [1409, 287, 285, 284, 1302, 1079, 1063, 445, 460, 452, 453, 463, 459, 1279, 447, 448, 446, 479, 615, 437, 1070, 428, 425, 426, 58, 502, 515, 516, 552, 507, 535, 504, 505, 530, 139, 138, 528],
      [1079, 1063, 1409, 287, 289, 1302, 285, 1412, 1410, 1411, 437, 428, 425, 426, 54, 1384, 446, 450, 463],
      [1070, 513, 508, 501, 502, 59, 1209, 449, 512, 90, 552, 506, 1211, 92],
      [1357, 1413, 1079, 1063, 425, 426, 52, 976, 281, 460, 459, 451, 1062, 1078, 615, 737, 1070, 1054, 1414, 515, 1391, 516, 552, 289, 507, 509, 296, 771, 538, 529, 526, 167, 259, 1385, 274, 283, 317, 300]
    ] (by decide +kernel)

private theorem block1416 {env : Nat → Bool}
    (prior : PrefixSat database env 1416) : PrefixSat database env 1424 :=
  Rup.checkBlock_sound prior
    [
      [54, 52, 86, 83, 444, 502, 283, 459, 1062, 1078, 615, 737, 1391, 1054, 290, 1044, 301],
      [1357, 1070, 515, 516, 552, 507, 509, 505, 771, 538, 529, 526, 167, 155, 259, 282, 274, 297, 317],
      [1357, 1054, 1044, 301, 282, 283, 297, 1043, 317, 374, 274, 1205],
      [1357, 293, 1054, 322, 1417, 502, 1418, 130, 1385, 1382, 260, 297, 274, 275, 281, 316, 266, 50, 374, 264, 1038, 1035, 917, 919, 217],
      [1357, 1044, 1417, 301, 502, 1403, 281, 283, 297, 130, 317, 260, 274],
      [262, 1171],
      [110, 1133, 502, 206, 516, 148, 509],
      [1070, 1422, 1035, 519, 293, 1050, 915, 260, 1421, 279, 275, 261, 1048, 297, 281, 131, 1403, 503, 516, 114, 507, 504]
    ] (by decide +kernel)

private theorem block1424 {env : Nat → Bool}
    (prior : PrefixSat database env 1424) : PrefixSat database env 1432 :=
  Rup.checkBlock_sound prior
    [
      [1070, 513, 508, 504, 506, 507, 133, 516, 264, 1403, 266, 283, 271, 301, 1046],
      [57, 1070, 519, 1419, 737, 1078, 1062, 456, 459, 451, 444, 449, 1420, 1056, 1422, 1423, 1424, 90, 114, 503],
      [1357, 1413, 57, 293, 1042, 1425, 1075, 615, 737, 1062, 1054, 1418, 456, 459, 322, 1382, 451, 297, 449, 281, 50, 1214, 274, 275, 316, 1421, 374, 1035],
      [260, 275, 1049, 322, 276, 279, 296, 261, 281, 919, 217, 210, 917, 127, 264, 269],
      [915, 1035, 1038, 1421, 1427, 1054, 737, 1075, 547, 1070, 1391, 513, 501, 502, 508, 90, 135, 506, 524, 155, 138, 539, 528, 530],
      [915, 1035, 1038, 1413, 57, 1079, 1063, 262, 1428, 449, 451, 456, 460, 1062, 444, 1078, 615, 737, 1070, 1391, 1054, 513, 502, 1427, 114, 268, 504, 132, 510],
      [82, 79, 50, 444, 281, 459, 296, 1062, 1385, 1078, 737],
      [57, 1075, 1078, 547, 1070, 1391, 1062, 513, 502, 456, 459, 508, 135, 451, 444, 524, 449, 114, 539, 506, 530, 155, 138, 528]
    ] (by decide +kernel)

private theorem block1432 {env : Nat → Bool}
    (prior : PrefixSat database env 1432) : PrefixSat database env 1440 :=
  Rup.checkBlock_sound prior
    [
      [1357, 1047, 278, 260, 261, 274, 275, 1045, 316, 268, 383, 1150, 77, 127, 1003, 205, 211],
      [508, 504, 506, 510, 133, 132, 264, 269],
      [1071, 520, 507, 509, 1188, 137, 531],
      [1076, 1434, 1413, 57, 1071, 1430, 262, 1429, 1431, 737, 374, 1047, 272, 1432, 130, 502, 517, 1391, 503, 615, 1062, 456, 451, 449, 1433, 90],
      [1076, 1434, 1413, 1071, 502, 503, 517, 1391, 1075, 615, 737, 1062, 1054, 456, 459, 322, 451, 444, 272, 449, 82, 1433, 90],
      [1076, 1071, 517, 1391, 615, 1062, 456, 459, 451, 444, 449, 114, 1433],
      [1357, 764, 501, 1076, 1070, 558, 1075, 615, 1211, 737, 1062, 1279, 1054, 459, 422, 444, 1435, 136, 283, 300, 1043, 317, 374, 271, 274, 1035, 268, 781, 214],
      [456, 459, 451, 444, 449, 114, 1433]
    ] (by decide +kernel)

private theorem block1440 {env : Nat → Bool}
    (prior : PrefixSat database env 1440) : PrefixSat database env 1448 :=
  Rup.checkBlock_sound prior
    [
      [508, 504, 506, 510, 95, 137, 526, 532],
      [262, 1079, 1063, 1413, 501, 764, 59, 1209, 512, 1438, 513, 1439, 1062, 615, 552, 535, 1211, 1440, 90, 114, 449, 444, 451, 460],
      [1413, 1441, 1391, 615, 1065, 437, 422, 1190, 57, 1437],
      [1357, 1053, 1043, 1302, 300, 422, 282, 283, 296, 1042, 316, 373, 274, 1205],
      [1302, 423, 281, 1230, 296],
      [1357, 1053, 1047, 278, 1444, 1443, 423, 422, 1038, 1035, 915, 261, 76, 919, 206, 217, 208],
      [1357, 1039, 271, 274, 1135, 266, 268, 259, 260, 264, 1003, 211, 72, 122, 183, 189, 192, 196, 237, 180, 874, 121],
      [1357, 1053, 1047, 278, 1444, 1443, 423, 422, 1038, 1035, 915, 1205, 261, 275, 919, 266, 217, 264, 917]
    ] (by decide +kernel)

private theorem block1448 {env : Nat → Bool}
    (prior : PrefixSat database env 1448) : PrefixSat database env 1456 :=
  Rup.checkBlock_sound prior
    [
      [1357, 1057, 1039, 1444, 1447, 373, 1045, 271, 266, 264, 274, 260, 262, 1135, 422, 259, 1003, 211, 72, 183, 186, 199, 1201, 1443, 423, 797, 217, 120, 202, 182, 121],
      [1357, 1057, 1036, 1444, 1443, 423, 422, 262, 1447, 373, 1045, 271, 274, 1135, 266, 259, 260, 1201, 264, 1003, 221, 211, 72, 183, 186, 1448, 237, 195, 180, 181, 121, 120, 204],
      [198, 120, 181, 182, 195, 186, 188, 183, 184, 1],
      [1357, 1057, 1036, 423, 1443, 915, 373, 1045, 274, 1201, 221, 1444, 422, 259, 1003, 1449, 1196, 288, 1450, 204, 121, 180, 195, 186, 188, 183, 184, 98, 38, 286, 206, 99, 211],
      [1357, 1057, 1039, 1444, 1443, 423, 422, 915, 373, 1045, 274, 259, 1201, 1451, 237, 797, 217, 120, 202, 786, 121, 199, 182],
      [1357, 423, 422, 1053, 1443, 1444, 1196, 1047, 278, 1449, 1452, 260, 261, 274, 275, 1045, 373, 1038, 1035, 1445, 919, 290, 217, 285, 917, 48, 263, 268],
      [103, 99, 427, 185, 124],
      [260, 276, 263, 1035, 220, 1038, 192, 184, 1263, 186, 189, 268, 269, 195, 279, 264, 180, 261, 70, 121, 204]
    ] (by decide +kernel)

private theorem block1456 {env : Nat → Bool}
    (prior : PrefixSat database env 1456) : PrefixSat database env 1464 :=
  Rup.checkBlock_sound prior
    [
      [1035, 220, 1038, 198, 206, 205, 919, 217, 210, 39, 204, 121, 180, 182, 195, 186, 188, 183, 36],
      [198, 180, 182, 195, 186, 188, 183, 36],
      [1040, 269, 206, 205, 1302, 423, 422, 263, 264, 268, 142, 279, 444, 1049, 1050, 1054, 296, 737, 282, 1078, 143, 1062, 452, 459],
      [1222, 447],
      [1302, 422, 1049, 1050, 1054, 296, 737, 282, 1075, 1078, 143, 1062, 452, 456, 459, 453, 1459],
      [205, 1460, 279, 206, 1453, 731, 1079, 423, 186, 188, 183, 100, 1458, 268, 262, 989, 1132, 1197, 142, 123, 444, 426, 459, 431, 479, 434],
      [205, 1460, 206, 1453, 731, 1079, 1066, 435, 423, 422, 6, 261, 279, 1461, 195, 181, 68, 268, 263, 989, 1197, 123, 432, 426, 427, 431, 168, 434, 509, 1065, 1019, 615, 444, 1217],
      [422, 1205, 205, 1460, 276, 1456, 1035, 220, 1038, 198, 206, 1302, 423, 1462, 204, 37, 180, 182, 195, 186, 188, 1461, 183, 261, 100, 72, 915, 269, 263, 264, 282, 268, 156, 142, 296, 275, 448, 444, 322, 450, 459, 1054, 1062, 737, 1078]
    ] (by decide +kernel)

private theorem block1464 {env : Nat → Bool}
    (prior : PrefixSat database env 1464) : PrefixSat database env 1472 :=
  Rup.checkBlock_sound prior
    [
      [1047, 1302, 423, 1054, 374, 322, 915, 296, 282],
      [423, 259, 261, 275, 1464, 737, 1075, 1078, 1070, 1062, 1065, 459, 434, 450, 927, 1203, 425, 431],
      [1075, 1078, 1070, 1062, 1065, 459, 434, 450, 927, 1203, 425, 431],
      [271, 1453, 731, 1079, 1063, 460, 1302, 423, 422, 1466, 737, 374, 1464, 316, 275, 296, 282, 143, 1204, 452, 453, 463, 459, 448, 1062, 479, 615, 434, 1070, 431, 425, 112, 509, 1217, 516, 446, 502, 130],
      [205, 1460, 1302, 422, 279, 1465, 1456, 1056, 1467, 260, 275, 1047, 322, 374, 296, 737, 282, 1078, 143, 1062, 452, 459],
      [1453, 731, 423, 422, 1075, 1078, 1070, 1062, 1065, 459, 434, 450, 452, 927, 429, 447, 425, 427, 431, 57, 1413],
      [1357, 260, 274, 1054, 316, 322, 374, 278, 1456, 261],
      [425, 426, 108, 268, 263, 989, 128]
    ] (by decide +kernel)

private theorem block1472 {env : Nat → Bool}
    (prior : PrefixSat database env 1472) : PrefixSat database env 1480 :=
  Rup.checkBlock_sound prior
    [
      [1468, 206, 205, 1453, 731, 1079, 1063, 460, 1302, 423, 422, 293, 296, 288, 282, 143, 452, 453, 459, 448, 479, 434, 1471, 431, 1197, 1413, 268, 84, 77, 286],
      [448, 447, 266, 206, 205, 1453, 731, 423, 422, 1197, 1413, 268, 84, 44, 8, 284, 264, 1385, 109, 1418, 290],
      [422, 1469, 737, 1472, 1470, 1468, 206, 1453, 731, 1079, 1066, 435, 423, 447, 448, 1471, 1473, 432, 431, 434, 479, 1019, 462, 459, 509, 452, 112, 1218, 427, 446, 57],
      [425, 426, 104, 268, 263, 989, 123],
      [206, 205, 1469, 737, 1054, 1453, 731, 1079, 1063, 460, 423, 422, 1468, 266, 1472, 1470, 1474, 450, 453, 459, 143, 479, 434, 429, 1475, 431, 1197, 1135, 268, 317, 44, 104, 264, 427, 785, 123],
      [1469, 737, 423, 1197, 1135, 1045, 383, 1039, 1453, 731, 1413, 1476, 206, 205, 1079, 1063, 460, 451, 1302, 422, 100, 1263, 185, 1038, 187, 374, 196, 316, 180, 293, 296, 288, 282, 157, 77, 449, 286, 84],
      [423, 1197, 1477, 268, 1469, 737, 1054, 1049, 279, 1465, 1453, 731, 1413, 206, 205, 1302, 422, 293, 296, 290, 282, 76, 105, 1204, 264, 276, 269],
      [1054, 322, 316, 275, 374, 1205]
    ] (by decide +kernel)

private theorem block1480 {env : Nat → Bool}
    (prior : PrefixSat database env 1480) : PrefixSat database env 1488 :=
  Rup.checkBlock_sound prior
    [
      [1478, 284, 285, 1107],
      [1469, 737, 423, 422, 1197, 1135, 1477, 268, 1479, 1480],
      [1054, 1049, 422, 1047, 1464, 374, 1038, 1035, 1455, 919, 917, 217],
      [184, 186, 192, 195, 1450, 187, 189, 181, 204, 185, 36],
      [1476, 184, 186, 206, 1469, 737, 1054, 1049, 423, 422, 271, 279, 1045, 1465, 383, 1039, 1036, 199, 1482, 275, 260, 1201, 221, 1483, 237, 797, 217, 120, 202, 182, 121],
      [1484, 1481, 206, 1453, 731, 1079, 1063, 460, 423, 989, 1132, 459, 479, 434, 1179, 431, 453, 1471, 448],
      [1453, 731, 1079, 1066, 435, 1481, 432, 206, 205, 1302, 423, 422, 293, 296, 288, 282, 1484, 1485, 268, 104, 77, 427, 285, 286, 290, 51],
      [1486, 1453, 731, 1079, 1066, 435, 1481, 432, 1476, 206, 1469, 737, 769, 423, 104, 1263, 425, 427, 1038, 431, 374, 434, 316, 479, 1135, 459, 1024]
    ] (by decide +kernel)

private theorem block1488 {env : Nat → Bool}
    (prior : PrefixSat database env 1488) : PrefixSat database env 1496 :=
  Rup.checkBlock_sound prior
    [
      [1487, 1481, 206, 1453, 731, 1079, 1063, 460, 451, 423, 422, 268, 989, 1132, 463, 459, 1062, 479, 615, 434, 431, 426, 1471, 448, 449, 453, 57, 446, 88, 1217],
      [1469, 737, 422, 1486, 1488, 271, 1479],
      [423, 422, 217, 797, 202, 120, 121, 182],
      [1038, 1035, 919, 217],
      [1036, 221, 1039, 423, 422, 199, 1490, 237, 1450, 195, 204, 180, 121],
      [1489, 208, 1469, 737, 1054, 1049, 1302, 423, 422, 271, 279, 1465, 1045, 1479, 383, 296, 1036, 1003, 282, 221, 209, 1491, 374, 1047, 275, 260, 1492, 186, 188, 786, 183, 184, 217, 1467, 237, 207, 1450, 38, 204],
      [184, 183, 266, 208, 1059, 1037, 222, 221, 211, 1036, 72, 99, 383, 263, 264, 1042, 268, 293, 46, 288, 286],
      [209, 211, 207, 72, 71, 263, 268]
    ] (by decide +kernel)

private theorem block1496 {env : Nat → Bool}
    (prior : PrefixSat database env 1496) : PrefixSat database env 1504 :=
  Rup.checkBlock_sound prior
    [
      [266, 263, 264, 268, 98, 71, 286, 207, 99, 212],
      [38, 288, 1496, 72, 212, 207, 45, 71, 290, 268, 285, 262, 98],
      [186, 188, 183, 184, 1494, 204, 38, 1495, 1497, 1003, 293, 383, 1042],
      [260, 1493, 266, 1453, 731, 1079, 1066, 435, 423, 422, 69, 263, 264, 268, 100, 46, 207, 286, 1204, 1454, 432],
      [1469, 737, 1059, 1037, 422, 919, 219, 192, 187, 1493, 266, 1489, 208, 1453, 731, 1079, 1066, 435, 423, 260, 1450, 1498, 1492, 195, 383, 180, 1042, 121, 293, 204, 288, 222, 1494, 209, 211, 189, 1499, 185, 99, 284, 286, 791, 290, 268, 14, 122, 77, 80, 264, 432, 207, 427, 123],
      [121, 180, 1457, 195, 207, 186, 43, 184, 263, 71, 268],
      [100, 72, 268, 263],
      [266, 263, 264, 268, 44]
    ] (by decide +kernel)

private theorem block1504 {env : Nat → Bool}
    (prior : PrefixSat database env 1504) : PrefixSat database env 1512 :=
  Rup.checkBlock_sound prior
    [
      [128, 145, 449],
      [192, 1263, 189, 123, 122, 427, 432],
      [1357, 1453, 731, 1079, 1066, 435, 423, 259, 274, 1045, 383, 1039, 374, 1047, 278, 261, 125, 120, 1413, 181, 432, 196, 427, 187, 123, 185],
      [422, 1506, 737, 1078, 1062, 1065, 1198, 1179, 127],
      [1357, 423, 100, 183, 1453, 731, 1079, 1066, 435, 422, 425, 259, 274, 1505, 1038, 1056, 1507, 282, 296, 322, 316, 278, 374, 261, 737, 1466, 1075, 1078, 444, 1062, 1065, 1217, 1198, 434, 132, 431],
      [425, 431, 1055, 724, 1082, 1068, 439, 438, 432, 1066, 485, 427, 1079, 456, 731, 451, 373, 1504, 1042, 290, 293],
      [425, 431, 434, 422, 1453, 731, 1079, 1066, 479, 435, 456, 432, 451, 427, 128, 1186, 448, 449, 459, 453, 57, 445],
      [1357, 1038, 1055, 724, 1082, 1068, 425, 431, 1510, 439, 438, 432, 1066, 485, 427, 1079, 456, 731, 451, 1057, 373, 237, 1042, 1045, 293, 274, 260, 290, 259, 797, 1504]
    ] (by decide +kernel)

private theorem block1512 {env : Nat → Bool}
    (prior : PrefixSat database env 1512) : PrefixSat database env 1520 :=
  Rup.checkBlock_sound prior
    [
      [1082, 1066, 485, 625, 456, 1070, 513, 1203, 450, 453, 459, 1391, 132, 444, 502, 510, 114, 504],
      [1357, 287, 1055, 724, 1057, 373, 1039, 1042, 1045, 293, 296, 791, 271, 274, 290, 281, 282, 268, 260, 73, 1010, 1446, 1512, 441, 424, 120, 1450, 181, 182, 237, 196, 896, 787],
      [425, 428, 437, 1065, 1079, 615, 1413, 1066, 479, 1070, 441, 438, 456, 429, 451, 427, 128, 1144, 448, 449, 459, 453, 57, 59, 444, 424, 501, 88, 516, 509],
      [1357, 373, 1513, 1042, 1045, 284, 299, 274, 260, 78, 281, 283, 296, 47, 289],
      [1357, 1053, 1043, 300, 78, 281, 283, 296, 1042, 316, 373, 271, 274, 1038, 1035, 259, 1201, 192, 214, 217, 187, 202, 102, 262, 268, 1135, 40, 211, 185, 99],
      [1357, 1453, 437, 1053, 1047, 278, 1516, 260, 261, 274, 1045, 316, 1052, 373, 296, 724, 1038, 1035, 281, 282, 1082, 81, 917, 480, 445, 1491, 217, 460, 202, 451, 1457, 157, 447, 449, 450, 128, 459, 485, 441, 438, 424, 429, 52, 427],
      [1035, 214, 209, 1038, 1491, 217, 424, 202, 203, 786, 877, 442, 1504, 195, 268, 429, 181, 140, 427],
      [1357, 1517, 289, 1453, 437, 1053, 1047, 278, 260, 261, 274, 275, 47, 1045, 316, 1052, 373, 299, 724, 1038, 1035, 283, 1082, 220, 81, 16, 1068, 480, 445, 460, 451, 1518, 208, 210, 205, 41, 204, 1457, 121, 424, 441, 1066, 485, 625, 459, 452, 764, 1391]
    ] (by decide +kernel)

private theorem block1520 {env : Nat → Bool}
    (prior : PrefixSat database env 1520) : PrefixSat database env 1528 :=
  Rup.checkBlock_sound prior
    [
      [49, 1035, 797, 1038, 97, 180, 195, 186, 183, 184, 123, 426, 427, 812, 124, 268, 262],
      [1357, 274, 1045, 1052, 724, 1082, 1068, 373, 1035, 797, 214, 1038, 192, 1053, 316, 299, 1047, 275, 281, 1241, 283, 296, 287, 284, 49, 424, 442, 429, 1520, 205, 208, 211, 217, 202, 786, 4, 195, 183, 1245, 189, 268, 98, 262],
      [915, 1038, 192, 1035, 424, 812, 442, 1245],
      [1035, 214, 1038, 192, 14, 262, 268, 1263, 123, 426, 1522, 77, 80, 826, 205, 427, 180, 211, 432, 787],
      [1357, 1053, 1047, 1453, 274, 275, 1045, 316, 1052, 373, 724, 1038, 1035, 1082, 1068, 439, 1521, 1523, 282, 296, 287, 284, 75, 210, 896, 217, 1457, 202],
      [1038, 192, 1035, 1524, 1201, 783, 217, 268, 202, 786, 1234, 1457, 195, 896, 787, 181, 432, 140, 427],
      [214, 209, 206, 207, 208, 97, 217, 180, 786, 195],
      [282, 299, 296, 283, 287, 75, 284]
    ] (by decide +kernel)

private theorem block1528 {env : Nat → Bool}
    (prior : PrefixSat database env 1528) : PrefixSat database env 1536 :=
  Rup.checkBlock_sound prior
    [
      [1038, 1035, 797, 1526, 1453, 1053, 1042, 316, 1052, 271, 724, 1525, 1082, 439, 1068],
      [1038, 1035, 192, 797, 187, 1526, 1524, 259, 1201, 217, 202, 1457, 896, 4, 185, 123, 426, 1528, 428, 1527, 915, 47, 284, 287, 296, 281, 1205, 424, 1061, 441, 1525, 271, 1045, 1052, 724, 1082, 1068, 485, 442, 429, 431, 427, 157, 993],
      [186, 195, 1505, 181, 140],
      [1529, 1055, 724, 1082, 1068, 1057, 1039, 72, 104, 140, 424, 181, 442, 196, 187, 787, 185, 431, 123, 426],
      [1529, 1453, 797, 874, 121, 1531, 425, 1509, 428, 1515],
      [1357, 1453, 1042, 293, 288, 1045, 274, 259, 47, 286, 1529, 1055, 724, 1082, 1068, 439, 1057, 284, 287, 296, 281, 72, 183, 271, 791, 268, 1532, 237, 192, 1263, 1505, 787, 123, 104, 80, 426, 424, 431, 442],
      [1357, 1042, 1045, 274, 259, 47, 284, 287, 296, 281, 72, 183, 186, 1057, 1039, 199, 271, 791, 268, 293, 288, 286, 1201, 1533, 180, 182, 195, 196, 237, 189, 217, 122, 202, 1511, 140],
      [1357, 1042, 1045, 274, 259, 47, 284, 287, 296, 281, 72, 183, 186, 271, 791, 268, 293, 288, 286, 45, 1057, 1529, 1036, 1055, 724, 1082, 1068, 1534, 207, 209, 214, 1003, 218, 237, 202, 203, 192, 195, 1450, 189, 181, 424, 122, 140, 442, 425, 431]
    ] (by decide +kernel)

private theorem block1536 {env : Nat → Bool}
    (prior : PrefixSat database env 1536) : PrefixSat database env 1544 :=
  Rup.checkBlock_sound prior
    [
      [1079, 1066, 435, 425, 432, 431, 427, 434, 438, 1186, 1065, 479, 423, 459, 615, 456, 444, 1070, 451, 85, 513, 449, 508, 133, 505, 506, 507, 510, 516, 62, 502],
      [1066, 434, 438, 479, 422, 1198],
      [1079, 1063, 457, 454, 1413, 1198, 109, 1062, 449, 615, 133, 1070, 505, 513, 507, 508, 516, 506, 501, 90],
      [425, 428, 1079, 1066, 441, 1536, 127, 452, 1537, 429, 427, 1538, 422, 424, 437, 479, 456, 459, 453, 444, 447, 85],
      [1042, 1535, 1527],
      [1357, 373, 1045, 1540, 274, 260],
      [1413, 81],
      [282, 1079, 1066, 299, 296, 283, 287, 1302, 284, 285, 438, 16, 1542, 430, 431, 1536, 437, 426, 1239, 479, 1186, 459]
    ] (by decide +kernel)

private theorem block1544 {env : Nat → Bool}
    (prior : PrefixSat database env 1544) : PrefixSat database env 1552 :=
  Rup.checkBlock_sound prior
    [
      [1078, 1065, 434, 430, 431, 437, 425, 1302, 1240, 300, 1469, 283],
      [1357, 205, 208, 1043, 1054, 374, 317, 1038, 1035, 271, 274, 192, 214, 783, 217, 260, 209, 211, 268, 202, 207, 787, 1457],
      [422, 1302, 1453, 300, 731, 1413, 109, 105, 1545, 737, 1075, 1078, 1070, 1062, 1065, 513, 456, 1198, 993, 434, 451, 1391, 429, 449, 501, 502, 427, 90, 1209, 512, 552, 535, 1211, 1440],
      [1075, 1078, 1279, 452, 764, 1391],
      [1357, 1054, 1043, 374, 1545, 317, 1035, 271, 274, 783, 268, 259, 260, 9],
      [1357, 271, 274, 259, 260, 1201, 9, 221, 268, 262, 102, 202, 204, 218, 73, 41, 206, 211],
      [1035, 1038, 1526, 97, 1514, 180, 1457, 195, 808, 202, 895, 262, 217, 268, 1201, 275],
      [1042, 1547, 737, 383, 1036, 1054, 322, 1549, 316, 1053, 374, 731, 1038, 1035, 1413, 220, 1550, 203, 204, 217, 208, 210, 206, 141, 1457]
    ] (by decide +kernel)

private theorem block1552 {env : Nat → Bool}
    (prior : PrefixSat database env 1552) : PrefixSat database env 1560 :=
  Rup.checkBlock_sound prior
    [
      [208, 217, 1035, 1057, 1541, 1036, 211, 218],
      [882, 441, 428],
      [422, 424, 1514, 52],
      [271, 1045, 1199, 1493],
      [1107, 284, 1453, 731, 1079, 1063, 460, 451, 1413, 423, 109, 447, 449, 450, 453, 128, 459, 1416, 427, 479, 429, 434],
      [1079, 1063, 460, 451, 1413, 450, 453, 459, 1062, 479, 615, 434, 1070, 1391, 429, 513, 501, 502, 427, 59, 1209, 449, 512, 90, 552, 535, 1211, 1440],
      [1453, 731, 1413, 769, 1557, 447, 113, 505, 507, 1019, 434, 429, 427, 1023, 459, 1062, 615, 1070, 513, 516, 510, 762],
      [513, 507, 510, 516, 762]
    ] (by decide +kernel)

private theorem block1560 {env : Nat → Bool}
    (prior : PrefixSat database env 1560) : PrefixSat database env 1568 :=
  Rup.checkBlock_sound prior
    [
      [448, 447, 1413, 1079, 1326, 459, 1062, 479, 1078, 615, 737, 1070, 1054, 519, 1044, 1559, 504, 505, 90, 113, 501, 503, 422, 424, 515, 516, 437, 552, 509, 428, 541, 112, 116, 771, 426, 525, 538, 135, 529, 283, 526, 527, 301, 139, 138, 288, 286],
      [1357, 274],
      [1357, 278],
      [1357, 963],
      [1357, 1196],
      [1357, 1241],
      [989, 263, 262, 1057, 1036, 1561, 1549, 260, 205, 102, 1552, 202],
      [1082, 485, 1512, 456, 283, 802, 74]
    ] (by decide +kernel)

private theorem block1568 {env : Nat → Bool}
    (prior : PrefixSat database env 1568) : PrefixSat database env 1576 :=
  Rup.checkBlock_sound prior
    [
      [299, 281, 283, 296, 915, 1213, 424],
      [1038, 1035, 895, 195, 181, 180, 217, 202, 797, 214, 1082, 299, 140, 425, 428, 437, 480, 457, 454, 1567, 438, 441, 429, 427, 145, 447, 449, 453, 460, 445, 1568, 84, 1491, 284, 424, 287, 915, 296, 282],
      [1053, 1047, 1453, 271, 275, 1045, 316, 259, 260, 1201, 1052, 373, 724, 1035, 1082, 214, 781, 452, 1569, 285, 287, 296, 281, 282, 1491, 915, 424, 440, 1326, 480, 625, 1070, 1203, 453, 456, 460, 485, 1216, 441],
      [451, 145, 447, 449, 993, 453, 144, 479, 185, 625, 159, 1391, 501],
      [1052, 724, 1082, 1201, 259, 1053, 373, 1047, 1038, 1035, 1491, 915, 272, 192, 797, 217, 424, 187, 202, 786, 440, 441, 195, 480, 428, 430, 1216, 181, 425, 426, 460, 1571, 290, 284, 285, 78, 102, 140, 264, 269],
      [428, 426, 430, 1079, 1553, 1326, 290, 1185, 285],
      [1079, 1063, 288, 428, 430, 1216, 425, 426, 1413, 460, 21, 1573, 424, 52, 286, 107, 84, 453, 448],
      [1413, 1079, 293, 288, 285, 286, 1212, 287, 107, 422, 296, 437, 281, 479, 84, 456, 448, 453]
    ] (by decide +kernel)

private theorem block1576 {env : Nat → Bool}
    (prior : PrefixSat database env 1576) : PrefixSat database env 1584 :=
  Rup.checkBlock_sound prior
    [
      [1413, 422, 424, 1279, 130, 615, 502, 1070, 519, 1203, 503, 453, 111, 1391, 284, 290],
      [1413, 1213, 21, 1185, 453, 1557, 1435, 444, 423, 131, 1279, 501, 615, 1391],
      [1076, 1071, 514, 1413, 260, 259, 1577, 447, 448, 113, 150, 506, 508, 511, 517, 762],
      [1185, 1413, 260, 259, 1576, 1578, 290, 284, 107, 84, 453, 448],
      [1079, 1063, 1413, 260, 259, 1579, 456, 460, 1062, 479, 444, 615, 437, 1070, 422, 423, 519, 131, 130, 503],
      [293, 259, 1079, 1413, 1575, 1185, 1580, 281, 1150, 296, 289, 1302, 1213, 437, 424, 479, 456, 459, 453, 444, 447, 85],
      [1057, 1036, 203, 797, 218, 1035, 211, 373, 1135, 1045],
      [456, 1035, 237, 1055, 1450, 724, 424, 1082, 440, 480, 485, 460, 441, 1216]
    ] (by decide +kernel)

private theorem block1584 {env : Nat → Bool}
    (prior : PrefixSat database env 1584) : PrefixSat database env 1592 :=
  Rup.checkBlock_sound prior
    [
      [1053, 1047, 272, 1057, 1201, 260, 259, 281, 1150, 296, 287, 289, 284, 47, 103, 51, 263, 1582, 145, 447, 453, 1583, 214, 217, 211, 202, 205, 782, 74, 264, 269],
      [1053, 1047, 272, 1057, 260, 259, 107, 47, 103, 51, 263, 1582, 145, 447, 453, 1583, 214, 211, 205, 206, 782, 8, 264, 269],
      [260, 259, 205, 206, 782, 45, 8, 264, 269],
      [284, 287, 1047, 272, 269, 268, 264, 271, 316, 293, 296, 288, 281, 286, 14],
      [293, 1042, 1052, 724, 1082, 1068, 1201, 259, 1053, 373, 1043, 1038, 297, 192, 281, 189, 1491, 122, 424, 430, 442, 441, 431, 485, 425, 993],
      [126, 121, 444, 182, 460, 156, 451, 449],
      [259, 260, 797, 903, 214, 209, 1201, 217, 202, 42, 207, 39, 184, 74, 782, 786, 145, 79, 103, 447, 423, 286, 450, 288, 1279, 293, 1078, 1042, 737, 383, 1039, 199, 1588, 731, 1079, 1063, 1326, 424, 1589, 281, 297, 1043, 374, 1038, 1133, 192, 449, 189, 451, 122, 456, 888, 479],
      [281, 299, 296, 283, 287, 74, 285]
    ] (by decide +kernel)

private theorem block1592 {env : Nat → Bool}
    (prior : PrefixSat database env 1592) : PrefixSat database env 1600 :=
  Rup.checkBlock_sound prior
    [
      [428, 437, 1052, 724, 1082, 479, 1079, 731, 373, 1038, 192, 485, 189, 438, 122, 431],
      [1065, 615, 462, 445, 446, 459, 1019, 450, 1031, 509, 448, 60],
      [426, 431, 434, 1065, 1078, 737, 422, 1453, 731, 1079, 615, 1066, 1070, 435, 513, 432, 508, 427, 993, 1593, 113, 505, 506, 507, 1559, 510, 134, 512, 1019, 516, 453, 552, 444, 502, 154, 86, 527, 286, 529, 288, 538, 1418, 524, 135],
      [426, 214, 209, 1052, 724, 1082, 1068, 431, 1594, 439, 438, 432, 1066, 427, 1079, 993, 731, 1053, 373, 1564, 316, 1038, 288, 1561, 192, 259, 260, 1201, 76, 797, 217, 207, 39, 202, 129, 286, 184, 98, 189],
      [281, 1230, 296],
      [1052, 1055, 1042, 1045, 296, 1561, 282, 260, 915],
      [1057, 1561, 260, 1135, 211, 1582, 214, 1450, 237],
      [99, 184, 1039, 1450, 120, 237, 181, 214, 196, 209, 187, 189, 207, 122, 1454, 432]
    ] (by decide +kernel)

private theorem block1600 {env : Nat → Bool}
    (prior : PrefixSat database env 1600) : PrefixSat database env 1608 :=
  Rup.checkBlock_sound prior
    [
      [1045, 1561, 260, 259, 271, 268, 266, 282, 281, 1057, 1453, 1036, 439, 1598, 1540, 264, 1503, 14, 286, 99, 184, 1599, 203, 797, 218, 237, 209, 192, 207, 187, 189, 1454, 122, 432],
      [192, 187, 271, 887, 268, 435, 1561, 1201, 259, 282, 281, 47, 45, 72, 207, 183, 185, 104, 189, 1475, 1505, 122, 286, 431, 288, 438, 293, 422, 1500, 1042, 1199],
      [1453, 731, 1079, 479, 456, 1594],
      [79, 426, 431, 888, 1602, 439, 438, 432, 1066, 1454, 1079, 286, 731, 288, 1564],
      [209, 192, 187, 282, 1450, 271, 887, 268, 1135, 1561, 259, 266, 915, 1055, 724, 1082, 1068, 281, 264, 1503, 14, 207, 1603, 781, 122, 189, 183, 184, 144, 71, 448, 204, 453, 1494, 456, 737, 1062, 1078],
      [282, 915, 209, 1604, 1541, 1601, 731, 1066, 1079],
      [1079, 502, 515, 437, 1279, 479, 615, 456, 1070, 552, 451, 519, 516, 503, 507, 509, 504, 505, 771, 538, 531, 93, 448, 449, 453, 61],
      [1076, 1071, 519, 520, 1070, 507, 615, 505, 1188, 1062, 529, 531, 456, 526, 117, 155, 447, 453]
    ] (by decide +kernel)

private theorem block1608 {env : Nat → Bool}
    (prior : PrefixSat database env 1608) : PrefixSat database env 1616 :=
  Rup.checkBlock_sound prior
    [
      [445, 444, 502, 503, 1195],
      [445, 422, 55, 1453, 731, 1076, 1071, 514, 423, 282, 281, 1607, 1225, 444, 541, 538, 529, 531, 526, 527, 155, 1608, 118, 135, 506, 525, 1194, 136, 501],
      [526, 527, 155, 118, 506],
      [89, 427, 57],
      [451, 445, 444, 507, 509, 1209, 504, 505, 62, 501, 449, 515, 448, 117, 553, 453, 155, 539, 526, 532],
      [505, 504, 1453, 731, 1079, 1066, 435, 422, 445, 444, 61, 117, 1611, 501, 429, 432, 515, 434, 118, 1065, 527, 615, 532, 552, 535],
      [505, 422, 89, 425, 504, 1453, 731, 1076, 445, 444, 1070, 558, 1075, 615, 535, 737, 1065, 530, 434, 429, 431, 427, 114, 118, 1212, 528, 1418, 155],
      [505, 504, 1453, 731, 422, 445, 444, 89, 425, 1613, 449, 62, 509, 512, 1614, 516, 501, 93, 90, 431, 434, 1065, 615, 552, 535, 1215, 532, 95, 526]
    ] (by decide +kernel)

private theorem block1616 {env : Nat → Bool}
    (prior : PrefixSat database env 1616) : PrefixSat database env 1624 :=
  Rup.checkBlock_sound prior
    [
      [527, 526, 448, 447, 505, 504, 284, 285, 139, 138, 427],
      [1453, 731, 423, 422, 1078, 615, 737, 552, 1418, 538, 135, 524],
      [423, 422, 445, 444, 1215, 538, 136, 524, 283, 135],
      [1453, 731, 1079, 1066, 435, 448, 504, 445, 90, 432, 444, 62, 509, 512, 505, 422, 447, 117, 531, 113, 423, 526, 527, 1616, 290, 1617, 1065, 434, 431, 425, 426, 139, 138, 286, 291, 294, 1041, 1618, 552, 1075, 737, 1418, 1382],
      [1453, 731, 1076, 444, 504, 448, 62, 509, 512, 553, 505, 422, 445, 447, 117, 113, 1302, 423, 90, 1619, 532, 535, 539, 552, 523, 524, 1075, 615, 136, 135, 737, 1065, 283, 1054, 1418, 434, 300, 317, 290, 431, 271, 284, 285, 425, 426, 266, 134, 133, 264],
      [505, 504, 1453, 731, 1076, 423, 422, 445, 444, 447, 448, 113, 117, 62, 531, 509, 1620, 501, 516, 1070, 558, 1075, 615, 535, 538, 737, 1065, 532, 524, 434, 135, 429, 1418, 1616, 290],
      [445, 423, 524, 135, 523, 1453, 731, 1079, 1302, 422, 444, 504, 505, 1621, 771, 118, 95, 509, 453, 512, 456, 1062, 479, 1078, 615, 1617, 434, 737, 1217, 431, 1054, 283, 425, 426, 300, 1212, 1043, 317, 152, 374, 271, 1561, 268, 1038, 1035, 1232, 192],
      [1453, 731, 1079, 1063, 457, 454, 507, 538, 524, 1302, 423, 422, 445, 444, 1078, 615, 737, 1070, 1054, 513, 516, 1559, 510, 501, 453, 94, 154, 1618, 456, 449, 262, 300, 479, 60, 317, 434, 271, 1561, 1135, 429, 266, 268, 427, 264, 1236, 1212]
    ] (by decide +kernel)

private theorem block1624 {env : Nat → Bool}
    (prior : PrefixSat database env 1624) : PrefixSat database env 1632 :=
  Rup.checkBlock_sound prior
    [
      [1302, 445, 423, 538, 524, 135, 282, 296, 523, 1453, 731, 422, 444, 1623, 1062, 456, 453, 447, 113, 94, 290, 510, 285, 1229, 1233],
      [538, 1622, 507, 512, 445, 423, 524, 135, 523, 422, 95, 1624, 1617, 1418, 1062, 737, 456, 1075, 453, 1070, 1559],
      [508, 510, 506, 66],
      [1453, 731, 1076, 1071, 1302, 423, 422, 445, 444, 531, 535, 538, 532, 523, 524, 526, 527, 135, 282, 296, 1622, 1625, 1626, 513, 517, 1229, 1070, 501, 283, 1233, 1075, 615, 300, 285, 737, 1065, 1054, 1418, 434, 317, 1212, 290, 429, 1561, 427, 166, 260],
      [1453, 731, 1627, 507, 512, 552, 615, 1065, 434, 429, 1076, 558, 1559, 1062, 456, 453, 451, 1075, 737, 553, 536, 533, 513, 510, 423, 422, 445, 444, 62, 449, 57, 426, 427, 431, 54, 118, 527, 528, 532, 139, 539, 286, 524, 288, 135, 1418],
      [507, 512, 1076, 558, 552, 1559, 615, 453, 1062, 456],
      [507, 1453, 731, 422, 445, 523, 524, 95, 1629, 1627, 117, 67, 447, 501, 453, 516, 456, 1070, 1062, 615],
      [1453, 731, 1076, 507, 512, 553, 529, 542, 1630, 538, 539, 558, 1629, 532, 516, 95, 501, 525, 67]
    ] (by decide +kernel)

private theorem block1632 {env : Nat → Bool}
    (prior : PrefixSat database env 1632) : PrefixSat database env 1640 :=
  Rup.checkBlock_sound prior
    [
      [425, 507, 512, 1453, 731, 1076, 423, 422, 1084, 445, 558, 552, 513, 516, 1075, 615, 510, 501, 737, 1062, 1065, 456, 434, 451, 429, 431, 449, 427, 87, 137, 284, 290, 1418, 1426, 1382, 286, 294, 291],
      [425, 1062, 1065, 456, 434, 451, 429, 431, 449, 427, 87, 137, 138, 291, 286],
      [422, 445, 117, 89, 1632, 507, 512, 1453, 731, 1302, 423, 444, 513, 516, 510, 501, 154, 1618, 262, 1041, 300, 1043, 1633, 1078, 1617, 737, 288, 1054, 374, 317, 1035, 271, 1135, 214, 266, 268, 211, 264, 147, 284, 286, 290, 1539],
      [422, 445, 117, 526, 529, 1453, 731, 423, 89, 1632, 535, 538, 530, 524, 528, 135, 1634, 1070, 1075, 615, 737, 1062, 1065, 1418, 456, 434, 451, 429, 449, 427, 138, 1212],
      [526, 529, 507, 512, 1453, 731, 422, 445, 117, 447, 1635, 1629, 453, 535, 456, 530, 1062, 528, 1617, 1624],
      [1453, 731, 1076, 507, 512, 553, 536, 423, 422, 445, 444, 526, 1636, 1627, 533, 532, 558, 552, 1629, 528, 539, 513, 1075, 615, 89, 524, 510, 737, 1062, 1065, 135, 94, 1418, 456, 434, 451, 429, 449, 427, 138, 1212],
      [1052, 1055, 1597, 1042, 1045, 287, 289, 299, 1561, 284, 285, 260, 16, 915, 283],
      [282, 299, 296, 283, 287, 289, 284, 285, 16]
    ] (by decide +kernel)

private theorem block1640 {env : Nat → Bool}
    (prior : PrefixSat database env 1640) : PrefixSat database env 1648 :=
  Rup.checkBlock_sound prior
    [
      [1059, 1036, 238, 383, 1450, 1045, 260, 1561],
      [1561, 1135, 260, 989, 123, 106, 426, 431],
      [513, 1070, 1076, 615, 1071, 1279, 517, 764],
      [1638, 724, 148, 162, 504, 510, 513, 1070, 625, 1066, 205, 143, 422, 438, 1641, 1045, 1642, 731, 1053, 1564, 373, 1047, 316, 1038, 1035, 915, 1565, 1457, 896, 260, 290, 275, 285, 1475, 50, 431],
      [271, 1561, 259, 260, 11, 125, 268, 445, 989, 1132, 459, 106, 479, 1179],
      [148, 1638, 724, 162, 504, 510, 513, 1070, 1075, 625, 737, 1643, 211, 214, 1035, 374, 1047, 1562, 1644, 1045, 316, 383, 373, 237, 731, 1450, 1642, 261, 422, 1302, 126, 296, 281],
      [148, 509, 1638, 724, 1082, 271, 1561, 259, 260, 11, 125, 268, 445, 989, 459, 123, 106, 485, 426, 431, 434, 438, 1019, 1453, 731],
      [1045, 509, 915, 125, 373, 445, 731, 459, 1413, 1019, 1062, 430, 437, 1078, 615, 422, 1302, 737, 1217, 374, 281, 316, 296]
    ] (by decide +kernel)

private theorem block1648 {env : Nat → Bool}
    (prior : PrefixSat database env 1648) : PrefixSat database env 1656 :=
  Rup.checkBlock_sound prior
    [
      [148, 1642, 510, 504, 1079, 1066, 438, 430, 431, 437, 425, 426, 479, 993, 134, 82, 123, 291, 286],
      [452, 1279, 1078, 737, 1382, 294, 148, 509, 512, 1079, 1642, 615, 1063, 510, 1070, 552, 457, 504, 505, 516, 454, 501, 1215, 1648, 1413, 90, 164, 449],
      [1045, 1638, 724, 1082, 1068, 439, 1649, 731, 1053, 1564, 373, 1047, 316, 1038, 1035, 275, 1565, 1457, 214, 896, 12, 211, 290, 268, 205, 284, 285, 1197, 124, 123, 432, 427],
      [285, 989, 290, 268, 297, 275, 1048],
      [3, 1645, 452, 1646, 148, 1647, 260, 1650, 422, 71, 101, 1651, 123, 1510, 426, 124, 431, 284, 434, 290, 1065, 297, 1078, 1382, 737],
      [3, 1645, 452, 1646, 148, 1647, 260, 1650, 1302, 422, 509, 1070, 1217, 513, 516, 281, 510, 502, 296, 316, 1652, 205, 211, 214, 1035, 374, 737, 1078, 1062, 456, 459, 453, 1621],
      [3, 1645, 452, 1646, 148, 1647, 260, 1650, 1453, 731, 422, 1653, 1075, 615, 737, 1062, 1065, 1382, 456, 1198, 459, 434, 294, 453, 291, 445, 431, 448, 425, 426, 128, 286, 1212, 124, 293, 205, 316, 1133, 374],
      [509, 512, 1070, 552, 513, 516, 510, 501, 504, 505, 1215, 90, 164, 449]
    ] (by decide +kernel)

private theorem block1656 {env : Nat → Bool}
    (prior : PrefixSat database env 1656) : PrefixSat database env 1664 :=
  Rup.checkBlock_sound prior
    [
      [3, 148, 1645, 452, 1646, 1647, 260, 1650, 422, 1453, 731, 1079, 1063, 457, 454, 1654, 1413, 1655, 1075, 615, 737, 1062, 1065, 1382, 456, 1198, 434, 294, 453, 291, 429, 448, 56, 427, 19, 123, 286],
      [444, 452, 459, 1062, 422, 1453, 731, 1079, 615, 1063, 479, 1070, 463, 460, 434, 446, 453, 431, 447, 1559, 425, 426, 109, 504, 123, 291, 134, 286],
      [430, 444, 1638, 724, 1082, 452, 459, 1062, 485, 1078, 737, 1382, 294, 1657, 437, 438, 480, 479, 431, 460, 1079, 625, 425, 426, 453, 731, 1070, 123, 447, 1559, 1564, 504, 288, 134, 286],
      [507, 430, 444, 422, 1453, 143, 731, 205, 1079, 1019, 211, 1063, 434, 1179, 214, 431, 1035, 426, 1023, 459, 463, 1062, 446, 1078, 125, 1212, 737, 260, 293, 374, 1561, 316],
      [504, 507, 512, 1070, 552, 513, 1559, 516, 508, 450, 501, 502, 506, 459, 1215, 485, 92, 438, 425, 431],
      [444, 1638, 724, 1082, 430, 1658, 162, 504, 507, 1659, 437, 1065, 480, 1019, 616, 460, 731, 1071, 1053, 1564, 1047, 288, 1562, 1660, 625, 1066, 479, 438, 462, 459, 431, 446, 764, 426, 125, 517, 1185, 1020, 261, 286, 1242, 913],
      [452, 459, 1062, 422, 1453, 731, 1079, 1413, 615, 1063, 1070, 1655, 460, 453, 447, 1559, 762, 173, 771, 515, 531, 552, 538],
      [452, 459, 1079, 1063, 479, 460, 437, 453, 428, 447, 1559, 425, 426, 504, 1560, 134, 123, 291, 286]
    ] (by decide +kernel)

private theorem block1664 {env : Nat → Bool}
    (prior : PrefixSat database env 1664) : PrefixSat database env 1672 :=
  Rup.checkBlock_sound prior
    [
      [1564, 287, 290, 1596, 13],
      [1664, 284, 285, 123, 102, 1519, 426, 428],
      [1638, 724, 1082, 1064, 461, 452, 454, 459, 1062, 1078, 737, 1382, 294, 1662, 615, 1663, 1070],
      [504, 507, 512, 1070, 552, 513, 516, 535, 508, 502, 530, 506, 174, 155, 528],
      [143, 205, 211, 214, 1667, 1075, 615, 737, 1062, 383, 459, 237, 450, 1457, 447, 157],
      [1070, 1414, 516],
      [3, 1656, 444, 1661, 1665, 731, 1079, 1413, 1063, 125, 1666, 1076, 460, 260, 162, 1071, 451, 1561, 504, 1045, 507, 520, 1019, 1668, 422, 437, 428, 425, 426, 1669, 615, 1062, 1279, 993, 450, 59, 164, 1559, 503, 558, 135, 541, 525],
      [452, 423, 430, 437, 1065, 1078, 737, 1054, 1044, 1079, 615, 1066, 479, 1326, 1070, 438, 456, 459, 424, 431, 453, 1198, 425, 426, 447, 1459, 1559, 123, 281, 504, 298, 134, 291, 286]
    ] (by decide +kernel)

private theorem block1672 {env : Nat → Bool}
    (prior : PrefixSat database env 1672) : PrefixSat database env 1680 :=
  Rup.checkBlock_sound prior
    [
      [445, 1459, 1212, 281, 297],
      [123, 989, 1672, 424, 442, 1068, 1082, 724, 1052, 1055, 1045, 1035, 1135, 214, 211],
      [456, 453, 447, 1198, 1459, 289, 281, 296, 297, 1042, 290, 1052, 284, 724, 134, 1082, 427, 1068, 432, 439],
      [456, 453, 447, 1671, 731, 1053, 1043, 423, 1673, 1674, 424, 1061, 442, 432, 1068, 427, 1082, 134, 724, 284, 1052, 1055, 1042, 1038, 1035, 293, 1457, 290, 896],
      [294, 288, 291, 297, 13, 281],
      [1070, 447, 1559, 1673, 504, 431, 134, 425],
      [1069, 423, 438, 442, 485, 424, 1082, 1212, 724, 293, 1052, 1042],
      [445, 1671, 731, 1053, 1043, 1676, 123, 285, 286, 1677, 453, 456, 1678, 431, 425, 124, 205, 211, 214, 1035, 373, 1042, 1045, 293, 1561, 290, 1585]
    ] (by decide +kernel)

private theorem block1680 {env : Nat → Bool}
    (prior : PrefixSat database env 1680) : PrefixSat database env 1688 :=
  Rup.checkBlock_sound prior
    [
      [1070, 456, 1675, 453, 504, 1559],
      [423, 1679, 426, 431, 438, 1680, 1069, 485, 442, 1082, 424, 724, 1052, 1055, 1042, 1045, 1038, 1035, 1561, 1457, 1205, 896, 281, 289, 296],
      [1069, 423, 438, 442, 485, 424, 1082, 49, 724, 290, 1052, 293, 1042],
      [1053, 1043, 1676, 123, 285, 286, 1682, 431, 425, 124, 205, 211, 214, 1035, 373, 1042, 1045, 293, 1561, 290, 1585],
      [1671, 731, 452, 423, 1070, 1681, 459, 1069, 439, 432, 1683, 426, 427, 431, 438, 442, 1067, 485, 424, 460, 1082, 453, 724, 447, 448, 1559, 1052, 1055, 504, 1042, 1045, 1035, 1133, 134, 293, 1561, 782, 284, 290],
      [1083, 1068, 423, 438, 442, 1066, 424, 625, 1212, 724, 293, 1052, 1042],
      [445, 123, 285, 286, 1685, 431, 425, 124, 205, 211, 214, 1035, 1055, 373, 724, 1042, 625, 293, 1239, 290],
      [1083, 1068, 423, 438, 442, 1066, 485, 424, 625, 456, 1198, 724, 453, 289, 1052, 1055, 448, 1042, 1045, 1133, 296, 1135, 1115]
    ] (by decide +kernel)

private theorem block1688 {env : Nat → Bool}
    (prior : PrefixSat database env 1688) : PrefixSat database env 1696 :=
  Rup.checkBlock_sound prior
    [
      [452, 1671, 731, 1053, 1043, 1676, 1684, 1687, 431, 426, 1683, 1686, 459],
      [23, 123, 425, 989, 431, 438, 1066, 1079, 731, 1053, 1043, 1047, 1676, 1562, 286, 107, 259, 261, 275, 40, 268],
      [143, 49, 205, 290, 211, 293, 214, 1042, 1035, 373],
      [423, 426, 431, 438, 1066, 1079, 731, 1053, 1043, 1676, 285, 286, 1690, 424, 1061, 442, 432, 1068, 427, 1082, 124, 724, 205, 1055, 211, 1035, 214],
      [143, 83, 205, 427, 211, 432, 214, 439, 1035, 1068, 1055, 1082, 724],
      [1688, 423, 426, 431, 1691, 1692, 424, 1061, 442, 432, 1068, 427, 1082, 724, 1052, 1055, 1042, 1038, 1035, 293, 1457, 214, 896, 211, 290, 205, 284, 129, 1069, 993],
      [123, 1053, 1683, 1043, 459, 1676, 450, 286, 447, 448, 111, 26, 503],
      [423, 430, 437, 547, 1070, 519, 1694, 731, 1079, 1019, 1066, 479, 507, 509, 441, 459, 505, 771, 424, 450, 155, 539, 447, 526, 173, 532]
    ] (by decide +kernel)

private theorem block1696 {env : Nat → Bool}
    (prior : PrefixSat database env 1696) : PrefixSat database env 1704 :=
  Rup.checkBlock_sound prior
    [
      [1670, 423, 3, 430, 437, 1065, 1688, 1693, 123, 1689, 989, 445, 1695, 615, 731, 1053, 1043, 1047, 1676, 1562, 286, 107, 259, 261, 275, 40, 268],
      [1070, 1216, 437, 445, 452, 1081, 1079, 1606, 480, 479, 457, 456, 454, 453, 1655, 448, 1559, 62, 504],
      [452, 1279, 615, 1697],
      [1043, 285, 286, 287, 81, 281, 296, 297, 316, 290, 1561, 73, 259],
      [445, 1216, 1698, 731, 1053, 1043, 1047, 1676, 1562, 1699, 106, 260, 1519, 261, 1561, 275, 284, 11, 316, 791, 268],
      [1079, 1413, 479, 437, 428, 425, 426, 22],
      [1053, 1042, 316, 373, 1135, 1035, 211, 214],
      [285, 989, 287, 1702, 293, 296, 290, 281, 13]
    ] (by decide +kernel)

private theorem block1704 {env : Nat → Bool}
    (prior : PrefixSat database env 1704) : PrefixSat database env 1712 :=
  Rup.checkBlock_sound prior
    [
      [1053, 1047, 1562, 1703, 123, 106, 426, 260, 261, 428, 1561, 275, 11, 1519, 316, 268, 284, 791],
      [452, 1700, 459],
      [423, 1701, 456, 451, 1079, 1066, 1413, 22, 425, 428, 437, 441, 1065, 424, 615, 1655, 1667, 57, 447, 449, 450, 62, 1606],
      [1670, 423, 3, 1696, 1704, 731, 1079, 1413, 1642, 1701, 1066, 508, 438, 429, 1705, 1706, 426, 427, 428, 24, 993, 437, 441, 448, 164, 1065, 424, 450, 523, 615, 173, 1606, 547, 1610, 539, 532],
      [444, 423, 430, 1688, 1693, 437, 123, 1703, 731, 1079, 1066, 479, 441, 462, 459, 424, 446, 450, 57, 447],
      [1079, 1063, 460, 452, 453, 1279, 447, 1078, 615, 157, 737, 1070, 1457, 1663, 1038, 294, 374, 1043],
      [285, 287, 989, 1413, 450, 1379, 448, 12, 81, 144, 268, 286, 260, 1676, 275, 1048],
      [1413, 1079, 423, 123, 1710, 1326, 459, 424, 479, 21, 437, 425, 428]
    ] (by decide +kernel)

private theorem block1712 {env : Nat → Bool}
    (prior : PrefixSat database env 1712) : PrefixSat database env 1720 :=
  Rup.checkBlock_sound prior
    [
      [423, 1079, 1066, 438, 429, 1709, 1711, 426, 427, 428, 437, 441, 479, 424, 459, 83, 1710],
      [3, 1670, 1707, 444, 1708, 1712, 731, 1053, 1703, 1047, 123, 102, 1562, 426, 260, 261, 428, 1561, 275, 11, 1519, 316, 268, 284, 791],
      [509, 422, 1418, 737, 1075, 1078, 1070, 1062, 513, 516, 456, 510, 502, 451, 1621, 1615, 453],
      [148, 282, 1084, 1714, 1648, 1279, 298, 1078, 1044, 737, 1054],
      [148, 509, 430, 1715, 1019, 437, 422, 1418, 737, 1075, 1078, 1070, 1062, 516, 459, 764],
      [82, 123, 290, 285],
      [1079, 1066, 435, 432, 148, 509, 512, 1716, 1717, 426, 427, 431, 434, 438, 1065, 1019, 479, 422, 615, 993, 1070, 552, 173, 516, 1627, 502],
      [430, 1079, 1066, 441, 1081, 1718, 423, 1671, 424, 437, 438, 1065, 479, 431, 1078, 615, 425, 426, 737, 993, 123, 23, 1418, 445, 288, 1660, 286, 134]
    ] (by decide +kernel)

private theorem block1720 {env : Nat → Bool}
    (prior : PrefixSat database env 1720) : PrefixSat database env 1728 :=
  Rup.checkBlock_sound prior
    [
      [444, 462, 459, 446, 450, 452, 57, 447],
      [285, 430, 1720, 1062, 479, 1078, 434, 737, 431, 1054, 1418, 425, 322, 288, 290, 1562, 286, 73, 839, 261],
      [1079, 479, 1019, 459, 507, 452, 504, 162],
      [1719, 444, 1079, 1076, 430, 1639, 1722, 434, 437, 431, 422, 426, 1721, 123],
      [430, 1079, 1066, 441, 1719, 1723, 423, 424, 437, 438, 479, 431, 1720, 426],
      [282, 1053, 1043, 297, 1453, 1638, 1639, 1717, 724, 1042, 1702, 316, 1082, 373, 1561, 1068, 1035, 439, 214, 783, 432, 211, 290, 427, 205, 284, 124],
      [285, 989, 287, 1702, 296],
      [1053, 1043, 1042, 1702, 316, 373, 1561, 1035, 1205, 783, 283, 289, 300]
    ] (by decide +kernel)

private theorem block1728 {env : Nat → Bool}
    (prior : PrefixSat database env 1728) : PrefixSat database env 1736 :=
  Rup.checkBlock_sound prior
    [
      [282, 1726, 1053, 1047, 1562, 1727, 299, 296, 283, 289, 126, 259, 261, 1524],
      [1052, 1055, 1042, 1038, 1035, 296, 1457, 289, 896],
      [282, 1726, 123, 426, 431, 1729, 724, 1082, 1068, 442, 1725, 1728, 424],
      [3, 1713, 282, 1729, 724, 1082, 1068, 1724, 731, 1453, 1726, 123, 426, 431, 438, 1066, 625, 485, 439, 432, 427, 993, 1730, 444, 459, 452, 1132, 1660, 1702, 134, 296, 284, 287],
      [422, 1714, 19, 1418, 286, 737, 291, 1469, 1041, 283],
      [1413, 22, 425, 428, 123, 148, 1717, 82, 509, 1732, 437, 1642, 1701, 1065, 510, 456, 615, 504, 1070, 162, 516, 453, 501, 448, 90],
      [1079, 1066, 1413, 123, 22, 425, 428, 441, 1733, 423, 424, 437, 1212, 1418, 1065, 737, 1078],
      [285, 288, 290, 286, 1546, 1542, 283]
    ] (by decide +kernel)

private theorem block1736 {env : Nat → Bool}
    (prior : PrefixSat database env 1736) : PrefixSat database env 1744 :=
  Rup.checkBlock_sound prior
    [
      [422, 509, 1735, 1714, 1418, 1019, 737, 434, 1469, 429, 283, 427, 1546, 981],
      [1736, 106, 50, 1107, 260, 283, 284, 1561, 1546, 1046, 290, 301],
      [1079, 1066, 148, 1737, 1642, 1701, 438, 510, 456, 429, 504, 427, 162, 56, 453, 448],
      [1079, 1066, 1413, 282, 1734, 426, 428, 441, 1738, 423, 424, 437, 1701, 438, 1065, 429, 1078, 427, 737, 993, 1418, 109, 289, 290, 296, 284, 285, 1042, 124, 134, 110, 504, 502, 855],
      [422, 1735, 1720, 1418, 1062, 737, 1078],
      [285, 287, 451, 450, 452, 448, 162, 504, 507, 510, 1669, 112, 1075, 283, 737, 1380],
      [444, 1722, 1079, 1063, 460, 451, 1413, 282, 123, 285, 287, 1740, 437, 1642, 428, 425, 1741, 1279, 1078, 615, 737, 1070, 1054, 1380, 1044, 283, 298, 81, 1663, 286, 1414, 291, 1391],
      [422, 1735, 1418, 737, 1469, 981, 283, 1546]
    ] (by decide +kernel)

private theorem block1744 {env : Nat → Bool}
    (prior : PrefixSat database env 1744) : PrefixSat database env 1752 :=
  Rup.checkBlock_sound prior
    [
      [444, 1722, 434, 429, 1742, 426, 427, 428, 437, 422, 1743, 102, 50, 1107, 1556, 260, 283, 284, 290, 1561, 301, 1046],
      [1212, 1720, 1418, 1062, 737, 1078],
      [444, 1079, 1066, 1413, 123, 285, 287, 1745, 424, 440, 1326, 441, 1065, 1019, 450, 452, 764, 1379, 428, 615, 507, 509, 447, 448, 504, 505, 771, 144, 1405, 260, 1561],
      [1079, 1413, 1066, 1739, 444, 1744, 423, 438, 429, 1746, 426, 427, 428, 441, 437, 424, 1065, 479, 1019, 615, 459, 993, 507, 1070, 452, 505, 519, 1611, 61, 503],
      [3, 1713, 282, 1731, 1747, 731, 1053, 1726, 1043, 1047, 123, 102, 297, 1562, 426, 261, 428, 73, 1519, 290, 284],
      [293, 1382, 1385, 374, 297, 1491, 281],
      [422, 445, 125, 1212, 260, 293, 1561, 316, 1749, 737, 1075, 1078, 1070, 1062, 1065, 456, 434, 431, 425, 23, 993, 453, 88, 1559, 509, 1621, 516, 502],
      [462, 459, 931]
    ] (by decide +kernel)

private theorem block1752 {env : Nat → Bool}
    (prior : PrefixSat database env 1752) : PrefixSat database env 1760 :=
  Rup.checkBlock_sound prior
    [
      [1382, 293, 1385, 297, 126, 281],
      [285, 422, 1750, 1751, 1062, 1078, 737, 1752, 288, 290, 286, 49],
      [123, 285, 1079, 1066, 1076, 430, 1753, 437, 438, 1065, 479, 1722, 431, 1078, 445, 425, 737, 125, 993, 1054, 1382, 260, 85, 290, 293, 297, 322, 281, 275, 1475],
      [1054, 1043, 317, 374, 1135, 1035, 211, 214],
      [445, 1672, 23, 453],
      [430, 1079, 1066, 441, 210, 123, 1754, 423, 424, 437, 438, 1065, 479, 431, 1078, 615, 456, 425, 737, 993, 173, 531, 1755, 1756, 1019, 459, 507, 509, 764, 771, 515, 538, 552],
      [1079, 1066, 435, 432, 1757, 426, 427, 431, 434, 438, 1065, 479, 422, 423, 1302, 1078, 615, 456, 993, 1593, 1722, 737, 125, 109, 1054, 1752, 260, 290, 285, 83, 80, 453, 268, 1459, 275, 281, 322, 296],
      [1382, 293, 1749, 297, 316, 281, 271, 1475]
    ] (by decide +kernel)

private theorem block1760 {env : Nat → Bool}
    (prior : PrefixSat database env 1760) : PrefixSat database env 1768 :=
  Rup.checkBlock_sound prior
    [
      [123, 285, 444, 430, 1722, 434, 437, 431, 422, 1720, 1062, 1078, 737, 1759, 288, 290, 286, 49],
      [430, 1079, 1066, 441, 1760, 423, 424, 437, 1720, 479],
      [210, 1079, 1066, 1758, 444, 1761, 426, 431, 434, 438, 1722, 423],
      [1053, 1047, 1702, 1598, 1565, 1045, 100, 373, 268, 915, 275, 260],
      [288, 1053, 1047, 1562, 123, 285, 286, 290, 47, 1585, 261, 275, 40, 268],
      [1562, 259, 261, 275, 40, 268],
      [288, 285, 286, 290, 47],
      [126, 281, 296, 287, 289, 284, 49]
    ] (by decide +kernel)

private theorem block1768 {env : Nat → Bool}
    (prior : PrefixSat database env 1768) : PrefixSat database env 1776 :=
  Rup.checkBlock_sound prior
    [
      [1052, 1055, 1045, 1035, 1135, 214, 211],
      [422, 1212, 1752, 737, 1075, 1078, 1070, 1062, 513, 456, 1751, 508, 451, 1655, 88, 447, 453, 162, 504, 506, 507, 155, 516, 1637, 502],
      [1413, 1076, 22, 425, 428, 1769, 1642, 437, 508, 1065, 1722, 615, 1084, 1698, 1070, 1606, 162, 135, 504, 506, 524, 507, 512, 516, 552, 501, 538, 1215, 529, 95, 526],
      [1720, 1212, 1062, 293, 1078, 316, 737, 1749],
      [293, 1054, 1382, 322, 297, 275, 281, 1475],
      [1078, 1180, 1279],
      [1561, 1413, 123, 285, 287, 1770, 444, 1722, 1771, 422, 437, 428, 425, 1773, 737, 1772, 288, 1766, 286, 1385, 1542, 296, 281],
      [293, 1752, 316, 737, 1058, 1078, 1062, 1065, 456, 434, 429, 427, 56, 993, 448, 157, 453, 1457, 143, 237, 205, 214, 211]
    ] (by decide +kernel)

private theorem block1776 {env : Nat → Bool}
    (prior : PrefixSat database env 1776) : PrefixSat database env 1784 :=
  Rup.checkBlock_sound prior
    [
      [285, 1775, 288, 290, 286, 49],
      [426, 428, 1413, 1079, 1066, 1642, 437, 1701, 438, 508, 1065, 1722, 429, 615, 1698, 427, 1070, 162, 993, 504, 506, 507, 61, 516, 501],
      [1413, 1079, 1777, 422, 1775, 1776, 1107, 54, 284, 427, 290, 429, 1556, 1537, 434, 162, 1065, 479, 504, 615, 456, 507, 1391, 451, 512, 502, 1655, 552, 137, 1627],
      [214, 1035, 1056, 317, 293, 297, 316, 322, 281, 1058, 1765, 1003],
      [3, 1748, 262, 1762, 1413, 1079, 1063, 210, 125, 260, 1561, 1774, 426, 428, 1778, 444, 460, 1722, 451, 434, 437, 1662, 429, 422, 143, 427, 205, 83, 211, 285, 1779, 288, 290, 286, 49],
      [423, 22, 425, 428, 441, 437, 424, 1065, 1212, 1078, 293, 737, 1054, 1755, 322, 297, 1765, 281, 126],
      [1720, 21, 479, 425, 437, 428],
      [423, 1413, 1079, 1066, 123, 285, 287, 1781, 444, 1782, 424, 440, 441, 1326, 1065, 984, 452, 764, 1379, 615, 737, 1391, 81, 1755, 286, 294, 291]
    ] (by decide +kernel)

private theorem block1784 {env : Nat → Bool}
    (prior : PrefixSat database env 1784) : PrefixSat database env 1792 :=
  Rup.checkBlock_sound prior
    [
      [1748, 262, 3, 1079, 1762, 1066, 1413, 1780, 423, 438, 429, 1783, 426, 427, 428, 441, 437, 424, 1065, 479, 615, 456, 993, 451, 164, 173, 1655, 523, 531, 538, 552, 512, 515, 507, 501, 502, 1210],
      [426, 293, 1766, 1068, 431, 438, 442, 485, 424, 1767, 1692, 444, 452, 459],
      [3, 1748, 262, 1768, 724, 1082, 1784, 731, 1053, 1453, 1702, 1763, 1047, 293, 1765, 1764, 1766, 426, 428, 1785, 1515, 1038, 1035, 1457, 896, 289, 290, 1517, 284],
      [1044, 1046, 1056, 1135, 1035, 211, 214],
      [282, 297, 301, 1048, 283, 1765, 126],
      [285, 1639, 1079, 1063, 1787, 1788, 1212, 290, 445, 101, 85, 460, 205, 447, 211, 450, 453, 214, 459, 162, 1035, 1062, 504, 1056, 1078, 615, 507, 322, 737, 1070, 516, 1765, 1755, 501, 1237],
      [1079, 1063, 1786, 1748, 262, 3, 123, 1789, 444, 1745, 446, 463, 452, 1023, 162, 504],
      [1079, 1066, 435, 432, 430, 1786, 1639, 3, 1748, 262, 1787, 422, 1302, 1790, 426, 427, 431, 434, 1065, 1722, 479, 1593, 1078, 615, 444, 993, 737, 1788, 109, 1054, 1755, 290, 322, 300, 285, 1765, 283, 1265]
    ] (by decide +kernel)

private theorem block1792 {env : Nat → Bool}
    (prior : PrefixSat database env 1792) : PrefixSat database env 1800 :=
  Rup.checkBlock_sound prior
    [
      [1079, 1066, 1786, 282, 1748, 262, 3, 430, 1791, 438, 437, 431, 1065, 1722, 479, 425, 426, 1078, 444, 993, 123, 737, 85, 285, 1755, 290, 297],
      [422, 1639, 1788, 1735, 1107, 54, 284, 427, 290, 429, 1546, 434, 283, 1065, 100, 1078, 268, 737, 271, 1479],
      [422, 1418, 301, 737, 283, 1469],
      [1792, 3, 1748, 262, 1787, 1786, 422, 769, 1790, 1793, 444, 1794, 1735, 1107, 1556, 284, 290],
      [285, 287, 1413, 282, 22, 1701, 425, 456, 428, 437, 1065, 1078, 737, 1380, 1755, 283, 297, 81, 288, 286],
      [1642, 1413, 1079, 1063, 282, 123, 285, 287, 1796, 444, 460, 1722, 437, 428, 425, 1741, 1279, 1078, 737, 1380, 1755, 283, 297, 81, 288, 286],
      [1079, 1066, 1786, 282, 1748, 262, 3, 1792, 1795, 438, 429, 1797, 426, 427, 428, 437, 1065, 1722, 1078, 444, 737, 54, 1755, 285, 297, 287, 288, 300, 286, 283, 1542],
      [1079, 1066, 1798, 423, 438, 3, 1748, 262, 1787, 1786, 282, 123, 1783, 285, 430, 431, 287, 441, 437, 425, 296, 424, 1065, 479, 1078, 1720, 993, 737, 1788, 1054, 290, 322, 145, 1765]
    ] (by decide +kernel)

private theorem block1800 {env : Nat → Bool}
    (prior : PrefixSat database env 1800) : PrefixSat database env 1808 :=
  Rup.checkBlock_sound prior
    [
      [1786, 1748, 262, 3, 1079, 1066, 1798, 423, 438, 429, 1799, 426, 427, 428, 431, 441, 437, 1413, 424, 1065, 479, 1078, 993, 737, 109, 1755, 1418, 289, 300, 290, 283, 284, 81],
      [426, 1068, 1453, 439, 432, 431, 427, 438, 442, 485, 424, 462, 993, 1728, 446, 109],
      [3, 1748, 262, 1768, 724, 1082, 1786, 282, 1800, 731, 1702, 1726, 299, 1639, 296, 123, 283, 287, 289, 426, 284, 428, 1801, 1519, 78],
      [285, 288, 290, 286, 51],
      [422, 1803, 1750, 1752, 1751, 737, 1062, 1078],
      [422, 1079, 1076, 1803, 1804, 1720, 1062, 479, 1078, 434, 737, 431, 1759],
      [422, 1075, 1078, 1070, 1062, 1065, 456, 1751, 1179, 453, 447, 1559, 88, 1621, 509, 502, 516],
      [1049, 260, 276, 82, 85, 264, 447, 266, 269, 453, 279, 275, 100, 261, 322, 1150]
    ] (by decide +kernel)

private theorem block1808 {env : Nat → Bool}
    (prior : PrefixSat database env 1808) : PrefixSat database env 1816 :=
  Rup.checkBlock_sound prior
    [
      [422, 456, 1751, 445, 125, 1807, 290, 284, 55, 453, 447, 1559, 88, 1621, 509, 502, 516],
      [1049, 279, 1302, 422, 260, 261, 275, 126, 322, 281, 296],
      [1054, 263, 268, 271, 1809, 1464, 1647, 272, 148, 269, 264],
      [1185, 1302, 1802, 3, 1806, 737, 1810, 100, 40, 71, 281, 260, 205, 296, 1561, 211, 316, 214, 374, 1035],
      [1079, 1063, 1076, 3, 210, 422, 1805, 1185, 463, 1811, 444, 1720, 446, 460, 1062, 479, 1078, 615, 434, 1179, 737, 547, 1070, 431, 453, 536, 425, 1759, 447, 448, 1559, 504, 505, 113, 117, 138, 290, 533, 528, 284, 139],
      [437, 1065, 615, 1070, 519, 1079, 479, 993, 1593, 456, 1066, 438, 1642, 23, 88, 452, 453, 509, 510, 459, 1606, 448, 512, 504, 135, 552, 1226, 524, 538],
      [1079, 1066, 430, 1812, 438, 437, 431, 1065, 479, 425, 1078, 615, 1593, 737, 125, 260, 1772, 1813, 444, 459, 452, 764, 1023, 1031, 515, 505, 135, 92, 552, 525, 541],
      [422, 1054, 1752, 1809, 290, 266, 82, 264]
    ] (by decide +kernel)

private theorem blocks752 {env : Nat → Bool}
    (prior : PrefixSat database env 752) : PrefixSat database env 1008 :=
  block1000 (block992 (block984 (block976 (block968 (block960 (block952 (block944 (block936 (block928 (block920 (block912 (block904 (block896 (block888 (block880 (block872 (block864 (block856 (block848 (block840 (block832 (block824 (block816 (block808 (block800 (block792 (block784 (block776 (block768 (block760 (block752 (prior))))))))))))))))))))))))))))))))

private theorem blocks1008 {env : Nat → Bool}
    (prior : PrefixSat database env 1008) : PrefixSat database env 1264 :=
  block1256 (block1248 (block1240 (block1232 (block1224 (block1216 (block1208 (block1200 (block1192 (block1184 (block1176 (block1168 (block1160 (block1152 (block1144 (block1136 (block1128 (block1120 (block1112 (block1104 (block1096 (block1088 (block1080 (block1072 (block1064 (block1056 (block1048 (block1040 (block1032 (block1024 (block1016 (block1008 (prior))))))))))))))))))))))))))))))))

private theorem blocks1264 {env : Nat → Bool}
    (prior : PrefixSat database env 1264) : PrefixSat database env 1520 :=
  block1512 (block1504 (block1496 (block1488 (block1480 (block1472 (block1464 (block1456 (block1448 (block1440 (block1432 (block1424 (block1416 (block1408 (block1400 (block1392 (block1384 (block1376 (block1368 (block1360 (block1352 (block1344 (block1336 (block1328 (block1320 (block1312 (block1304 (block1296 (block1288 (block1280 (block1272 (block1264 (prior))))))))))))))))))))))))))))))))

private theorem blocks1520 {env : Nat → Bool}
    (prior : PrefixSat database env 1520) : PrefixSat database env 1776 :=
  block1768 (block1760 (block1752 (block1744 (block1736 (block1728 (block1720 (block1712 (block1704 (block1696 (block1688 (block1680 (block1672 (block1664 (block1656 (block1648 (block1640 (block1632 (block1624 (block1616 (block1608 (block1600 (block1592 (block1584 (block1576 (block1568 (block1560 (block1552 (block1544 (block1536 (block1528 (block1520 (prior))))))))))))))))))))))))))))))))

private theorem blocks1776 {env : Nat → Bool}
    (prior : PrefixSat database env 1776) : PrefixSat database env 1816 :=
  block1808 (block1800 (block1792 (block1784 (block1776 (prior)))))

theorem firstPart {env : Nat → Bool}
    (pref : PrefixSat database env 752) : PrefixSat database env 1816 := by
  have pref1 := blocks752 pref
  have pref2 := blocks1008 pref1
  have pref3 := blocks1264 pref2
  have pref4 := blocks1520 pref3
  have pref5 := blocks1776 pref4
  exact pref5

end Erdos142Kernel.Wave3R40Certificate

#print axioms Erdos142Kernel.Wave3R40Certificate.firstPart

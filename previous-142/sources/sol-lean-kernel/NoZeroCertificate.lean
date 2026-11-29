module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.NoZeroCertificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLLL (i : Nat) : Clause :=
  if i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  if i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  if i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  if i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  if i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  if i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  if i == 6 then [(6, false), (7, false), (8, false), (9, false), (10, false)] else
  if i == 7 then [(7, false), (8, false), (9, false), (10, false), (11, false)] else
  []

noncomputable def databaseLLLLLLLLRL (i : Nat) : Clause :=
  if i == 8 then [(8, false), (9, false), (10, false), (11, false), (12, false)] else
  if i == 9 then [(9, false), (10, false), (11, false), (12, false), (13, false)] else
  if i == 10 then [(10, false), (11, false), (12, false), (13, false), (14, false)] else
  if i == 11 then [(11, false), (12, false), (13, false), (14, false), (15, false)] else
  []

noncomputable def databaseLLLLLLLLRR (i : Nat) : Clause :=
  if i == 12 then [(12, false), (13, false), (14, false), (15, false), (16, false)] else
  if i == 13 then [(13, false), (14, false), (15, false), (16, false), (17, false)] else
  if i == 14 then [(14, false), (15, false), (16, false), (17, false), (18, false)] else
  if i == 15 then [(15, false), (16, false), (17, false), (18, false), (19, false)] else
  if i == 16 then [(16, false), (17, false), (18, false), (19, false), (20, false)] else
  []

noncomputable def databaseLLLLLLLLR (i : Nat) : Clause :=
  if i < 12 then databaseLLLLLLLLRL i else databaseLLLLLLLLRR i

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  if i < 8 then databaseLLLLLLLLL i else databaseLLLLLLLLR i

noncomputable def databaseLLLLLLLRLL (i : Nat) : Clause :=
  if i == 17 then [(17, false), (18, false), (19, false), (20, false), (21, false)] else
  if i == 18 then [(18, false), (19, false), (20, false), (21, false), (22, false)] else
  if i == 19 then [(19, false), (20, false), (21, false), (22, false), (23, false)] else
  if i == 20 then [(20, false), (21, false), (22, false), (23, false), (24, false)] else
  []

noncomputable def databaseLLLLLLLRLR (i : Nat) : Clause :=
  if i == 21 then [(21, false), (22, false), (23, false), (24, false), (25, false)] else
  if i == 22 then [(22, false), (23, false), (24, false), (25, false), (26, false)] else
  if i == 23 then [(23, false), (24, false), (25, false), (26, false), (27, false)] else
  if i == 24 then [(24, false), (25, false), (26, false), (27, false), (28, false)] else
  if i == 25 then [(25, false), (26, false), (27, false), (28, false), (29, false)] else
  []

noncomputable def databaseLLLLLLLRL (i : Nat) : Clause :=
  if i < 21 then databaseLLLLLLLRLL i else databaseLLLLLLLRLR i

noncomputable def databaseLLLLLLLRRL (i : Nat) : Clause :=
  if i == 26 then [(26, false), (27, false), (28, false), (29, false), (30, false)] else
  if i == 27 then [(27, false), (28, false), (29, false), (30, false), (31, false)] else
  if i == 28 then [(28, false), (29, false), (30, false), (31, false), (32, false)] else
  if i == 29 then [(29, false), (30, false), (31, false), (32, false), (33, false)] else
  []

noncomputable def databaseLLLLLLLRRR (i : Nat) : Clause :=
  if i == 30 then [(30, false), (31, false), (32, false), (33, false), (34, false)] else
  if i == 31 then [(31, false), (32, false), (33, false), (34, false), (35, false)] else
  if i == 32 then [(32, false), (33, false), (34, false), (35, false), (36, false)] else
  if i == 33 then [(33, false), (34, false), (35, false), (36, false), (37, false)] else
  if i == 34 then [(34, false), (35, false), (36, false), (37, false), (38, false)] else
  []

noncomputable def databaseLLLLLLLRR (i : Nat) : Clause :=
  if i < 30 then databaseLLLLLLLRRL i else databaseLLLLLLLRRR i

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  if i < 26 then databaseLLLLLLLRL i else databaseLLLLLLLRR i

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  if i < 17 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRLL (i : Nat) : Clause :=
  if i == 35 then [(35, false), (36, false), (37, false), (38, false), (39, false)] else
  if i == 36 then [(36, false), (37, false), (38, false), (39, false), (40, false)] else
  if i == 37 then [(37, false), (38, false), (39, false), (40, false), (41, false)] else
  if i == 38 then [(38, false), (39, false), (40, false), (41, false), (42, false)] else
  if i == 39 then [(39, false), (40, false), (41, false), (42, false), (43, false)] else
  if i == 40 then [(40, false), (41, false), (42, false), (43, false), (44, false)] else
  if i == 41 then [(41, false), (42, false), (43, false), (44, false), (45, false)] else
  if i == 42 then [(42, false), (43, false), (44, false), (45, false), (46, false)] else
  []

noncomputable def databaseLLLLLLRLRL (i : Nat) : Clause :=
  if i == 43 then [(43, false), (44, false), (45, false), (46, false), (47, false)] else
  if i == 44 then [(44, false), (45, false), (46, false), (47, false), (48, false)] else
  if i == 45 then [(45, false), (46, false), (47, false), (48, false), (49, false)] else
  if i == 46 then [(46, false), (47, false), (48, false), (49, false), (50, false)] else
  []

noncomputable def databaseLLLLLLRLRR (i : Nat) : Clause :=
  if i == 47 then [(47, false), (48, false), (49, false), (50, false), (51, false)] else
  if i == 48 then [(48, false), (49, false), (50, false), (51, false), (52, false)] else
  if i == 49 then [(49, false), (50, false), (51, false), (52, false), (53, false)] else
  if i == 50 then [(50, false), (51, false), (52, false), (53, false), (54, false)] else
  if i == 51 then [(51, false), (52, false), (53, false), (54, false), (55, false)] else
  []

noncomputable def databaseLLLLLLRLR (i : Nat) : Clause :=
  if i < 47 then databaseLLLLLLRLRL i else databaseLLLLLLRLRR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  if i < 43 then databaseLLLLLLRLL i else databaseLLLLLLRLR i

noncomputable def databaseLLLLLLRRLL (i : Nat) : Clause :=
  if i == 52 then [(52, false), (53, false), (54, false), (55, false), (56, false)] else
  if i == 53 then [(53, false), (54, false), (55, false), (56, false), (57, false)] else
  if i == 54 then [(54, false), (55, false), (56, false), (57, false), (58, false)] else
  if i == 55 then [(55, false), (56, false), (57, false), (58, false), (59, false)] else
  []

noncomputable def databaseLLLLLLRRLR (i : Nat) : Clause :=
  if i == 56 then [(56, false), (57, false), (58, false), (59, false), (60, false)] else
  if i == 57 then [(57, false), (58, false), (59, false), (60, false), (61, false)] else
  if i == 58 then [(58, false), (59, false), (60, false), (61, false), (62, false)] else
  if i == 59 then [(59, false), (60, false), (61, false), (62, false), (63, false)] else
  if i == 60 then [(60, false), (61, false), (62, false), (63, false), (64, false)] else
  []

noncomputable def databaseLLLLLLRRL (i : Nat) : Clause :=
  if i < 56 then databaseLLLLLLRRLL i else databaseLLLLLLRRLR i

noncomputable def databaseLLLLLLRRRL (i : Nat) : Clause :=
  if i == 61 then [(61, false), (62, false), (63, false), (64, false), (65, false)] else
  if i == 62 then [(62, false), (63, false), (64, false), (65, false), (66, false)] else
  if i == 63 then [(63, false), (64, false), (65, false), (66, false), (67, false)] else
  if i == 64 then [(64, false), (65, false), (66, false), (67, false), (68, false)] else
  []

noncomputable def databaseLLLLLLRRRR (i : Nat) : Clause :=
  if i == 65 then [(65, false), (66, false), (67, false), (68, false), (69, false)] else
  if i == 66 then [(66, false), (67, false), (68, false), (69, false), (70, false)] else
  if i == 67 then [(67, false), (68, false), (69, false), (70, false), (71, false)] else
  if i == 68 then [(68, false), (69, false), (70, false), (71, false), (72, false)] else
  if i == 69 then [(69, false), (70, false), (71, false), (72, false), (73, false)] else
  []

noncomputable def databaseLLLLLLRRR (i : Nat) : Clause :=
  if i < 65 then databaseLLLLLLRRRL i else databaseLLLLLLRRRR i

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  if i < 61 then databaseLLLLLLRRL i else databaseLLLLLLRRR i

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  if i < 52 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  if i < 35 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLLL (i : Nat) : Clause :=
  if i == 70 then [(70, false), (71, false), (72, false), (73, false), (74, false)] else
  if i == 71 then [(71, false), (72, false), (73, false), (74, false), (75, false)] else
  if i == 72 then [(72, false), (73, false), (74, false), (75, false), (76, false)] else
  if i == 73 then [(73, false), (74, false), (75, false), (76, false), (77, false)] else
  if i == 74 then [(74, false), (75, false), (76, false), (77, false), (78, false)] else
  if i == 75 then [(75, false), (76, false), (77, false), (78, false), (79, false)] else
  if i == 76 then [(76, false), (77, false), (78, false), (79, false), (80, false)] else
  if i == 77 then [(77, false), (78, false), (79, false), (80, false), (81, false)] else
  []

noncomputable def databaseLLLLLRLLRL (i : Nat) : Clause :=
  if i == 78 then [(78, false), (79, false), (80, false), (81, false), (82, false)] else
  if i == 79 then [(79, false), (80, false), (81, false), (82, false), (83, false)] else
  if i == 80 then [(80, false), (81, false), (82, false), (83, false), (84, false)] else
  if i == 81 then [(81, false), (82, false), (83, false), (84, false), (85, false)] else
  []

noncomputable def databaseLLLLLRLLRR (i : Nat) : Clause :=
  if i == 82 then [(82, false), (83, false), (84, false), (85, false), (86, false)] else
  if i == 83 then [(83, false), (84, false), (85, false), (86, false), (87, false)] else
  if i == 84 then [(84, false), (85, false), (86, false), (87, false), (88, false)] else
  if i == 85 then [(85, false), (86, false), (87, false), (88, false), (89, false)] else
  if i == 86 then [(86, false), (87, false), (88, false), (89, false), (90, false)] else
  []

noncomputable def databaseLLLLLRLLR (i : Nat) : Clause :=
  if i < 82 then databaseLLLLLRLLRL i else databaseLLLLLRLLRR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  if i < 78 then databaseLLLLLRLLL i else databaseLLLLLRLLR i

noncomputable def databaseLLLLLRLRLL (i : Nat) : Clause :=
  if i == 87 then [(87, false), (88, false), (89, false), (90, false), (91, false)] else
  if i == 88 then [(88, false), (89, false), (90, false), (91, false), (92, false)] else
  if i == 89 then [(89, false), (90, false), (91, false), (92, false), (93, false)] else
  if i == 90 then [(90, false), (91, false), (92, false), (93, false), (94, false)] else
  []

noncomputable def databaseLLLLLRLRLR (i : Nat) : Clause :=
  if i == 91 then [(91, false), (92, false), (93, false), (94, false), (95, false)] else
  if i == 92 then [(92, false), (93, false), (94, false), (95, false), (96, false)] else
  if i == 93 then [(93, false), (94, false), (95, false), (96, false), (97, false)] else
  if i == 94 then [(94, false), (95, false), (96, false), (97, false), (98, false)] else
  if i == 95 then [(95, false), (96, false), (97, false), (98, false), (99, false)] else
  []

noncomputable def databaseLLLLLRLRL (i : Nat) : Clause :=
  if i < 91 then databaseLLLLLRLRLL i else databaseLLLLLRLRLR i

noncomputable def databaseLLLLLRLRRL (i : Nat) : Clause :=
  if i == 96 then [(96, false), (97, false), (98, false), (99, false), (100, false)] else
  if i == 97 then [(97, false), (98, false), (99, false), (100, false), (101, false)] else
  if i == 98 then [(98, false), (99, false), (100, false), (101, false), (102, false)] else
  if i == 99 then [(99, false), (100, false), (101, false), (102, false), (103, false)] else
  []

noncomputable def databaseLLLLLRLRRR (i : Nat) : Clause :=
  if i == 100 then [(100, false), (101, false), (102, false), (103, false), (104, false)] else
  if i == 101 then [(101, false), (102, false), (103, false), (104, false), (105, false)] else
  if i == 102 then [(102, false), (103, false), (104, false), (105, false), (106, false)] else
  if i == 103 then [(103, false), (104, false), (105, false), (106, false), (107, false)] else
  if i == 104 then [(104, false), (105, false), (106, false), (107, false), (108, false)] else
  []

noncomputable def databaseLLLLLRLRR (i : Nat) : Clause :=
  if i < 100 then databaseLLLLLRLRRL i else databaseLLLLLRLRRR i

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  if i < 96 then databaseLLLLLRLRL i else databaseLLLLLRLRR i

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  if i < 87 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRLL (i : Nat) : Clause :=
  if i == 105 then [(105, false), (106, false), (107, false), (108, false), (109, false)] else
  if i == 106 then [(106, false), (107, false), (108, false), (109, false), (110, false)] else
  if i == 107 then [(107, false), (108, false), (109, false), (110, false), (111, false)] else
  if i == 108 then [(108, false), (109, false), (110, false), (111, false), (112, false)] else
  if i == 109 then [(109, false), (110, false), (111, false), (112, false), (113, false)] else
  if i == 110 then [(110, false), (111, false), (112, false), (113, false), (114, false)] else
  if i == 111 then [(111, false), (112, false), (113, false), (114, false), (115, false)] else
  if i == 112 then [(112, false), (113, false), (114, false), (115, false), (116, false)] else
  []

noncomputable def databaseLLLLLRRLRL (i : Nat) : Clause :=
  if i == 113 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  if i == 114 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  if i == 115 then [(2, false), (4, false), (6, false), (8, false), (10, false)] else
  if i == 116 then [(3, false), (5, false), (7, false), (9, false), (11, false)] else
  []

noncomputable def databaseLLLLLRRLRR (i : Nat) : Clause :=
  if i == 117 then [(4, false), (6, false), (8, false), (10, false), (12, false)] else
  if i == 118 then [(5, false), (7, false), (9, false), (11, false), (13, false)] else
  if i == 119 then [(6, false), (8, false), (10, false), (12, false), (14, false)] else
  if i == 120 then [(7, false), (9, false), (11, false), (13, false), (15, false)] else
  if i == 121 then [(8, false), (10, false), (12, false), (14, false), (16, false)] else
  []

noncomputable def databaseLLLLLRRLR (i : Nat) : Clause :=
  if i < 117 then databaseLLLLLRRLRL i else databaseLLLLLRRLRR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  if i < 113 then databaseLLLLLRRLL i else databaseLLLLLRRLR i

noncomputable def databaseLLLLLRRRLL (i : Nat) : Clause :=
  if i == 122 then [(9, false), (11, false), (13, false), (15, false), (17, false)] else
  if i == 123 then [(10, false), (12, false), (14, false), (16, false), (18, false)] else
  if i == 124 then [(11, false), (13, false), (15, false), (17, false), (19, false)] else
  if i == 125 then [(12, false), (14, false), (16, false), (18, false), (20, false)] else
  []

noncomputable def databaseLLLLLRRRLR (i : Nat) : Clause :=
  if i == 126 then [(13, false), (15, false), (17, false), (19, false), (21, false)] else
  if i == 127 then [(14, false), (16, false), (18, false), (20, false), (22, false)] else
  if i == 128 then [(15, false), (17, false), (19, false), (21, false), (23, false)] else
  if i == 129 then [(16, false), (18, false), (20, false), (22, false), (24, false)] else
  if i == 130 then [(17, false), (19, false), (21, false), (23, false), (25, false)] else
  []

noncomputable def databaseLLLLLRRRL (i : Nat) : Clause :=
  if i < 126 then databaseLLLLLRRRLL i else databaseLLLLLRRRLR i

noncomputable def databaseLLLLLRRRRL (i : Nat) : Clause :=
  if i == 131 then [(18, false), (20, false), (22, false), (24, false), (26, false)] else
  if i == 132 then [(19, false), (21, false), (23, false), (25, false), (27, false)] else
  if i == 133 then [(20, false), (22, false), (24, false), (26, false), (28, false)] else
  if i == 134 then [(21, false), (23, false), (25, false), (27, false), (29, false)] else
  []

noncomputable def databaseLLLLLRRRRR (i : Nat) : Clause :=
  if i == 135 then [(22, false), (24, false), (26, false), (28, false), (30, false)] else
  if i == 136 then [(23, false), (25, false), (27, false), (29, false), (31, false)] else
  if i == 137 then [(24, false), (26, false), (28, false), (30, false), (32, false)] else
  if i == 138 then [(25, false), (27, false), (29, false), (31, false), (33, false)] else
  if i == 139 then [(26, false), (28, false), (30, false), (32, false), (34, false)] else
  []

noncomputable def databaseLLLLLRRRR (i : Nat) : Clause :=
  if i < 135 then databaseLLLLLRRRRL i else databaseLLLLLRRRRR i

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  if i < 131 then databaseLLLLLRRRL i else databaseLLLLLRRRR i

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  if i < 122 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  if i < 105 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  if i < 70 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLLL (i : Nat) : Clause :=
  if i == 140 then [(27, false), (29, false), (31, false), (33, false), (35, false)] else
  if i == 141 then [(28, false), (30, false), (32, false), (34, false), (36, false)] else
  if i == 142 then [(29, false), (31, false), (33, false), (35, false), (37, false)] else
  if i == 143 then [(30, false), (32, false), (34, false), (36, false), (38, false)] else
  if i == 144 then [(31, false), (33, false), (35, false), (37, false), (39, false)] else
  if i == 145 then [(32, false), (34, false), (36, false), (38, false), (40, false)] else
  if i == 146 then [(33, false), (35, false), (37, false), (39, false), (41, false)] else
  if i == 147 then [(34, false), (36, false), (38, false), (40, false), (42, false)] else
  []

noncomputable def databaseLLLLRLLLRL (i : Nat) : Clause :=
  if i == 148 then [(35, false), (37, false), (39, false), (41, false), (43, false)] else
  if i == 149 then [(36, false), (38, false), (40, false), (42, false), (44, false)] else
  if i == 150 then [(37, false), (39, false), (41, false), (43, false), (45, false)] else
  if i == 151 then [(38, false), (40, false), (42, false), (44, false), (46, false)] else
  []

noncomputable def databaseLLLLRLLLRR (i : Nat) : Clause :=
  if i == 152 then [(39, false), (41, false), (43, false), (45, false), (47, false)] else
  if i == 153 then [(40, false), (42, false), (44, false), (46, false), (48, false)] else
  if i == 154 then [(41, false), (43, false), (45, false), (47, false), (49, false)] else
  if i == 155 then [(42, false), (44, false), (46, false), (48, false), (50, false)] else
  if i == 156 then [(43, false), (45, false), (47, false), (49, false), (51, false)] else
  []

noncomputable def databaseLLLLRLLLR (i : Nat) : Clause :=
  if i < 152 then databaseLLLLRLLLRL i else databaseLLLLRLLLRR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  if i < 148 then databaseLLLLRLLLL i else databaseLLLLRLLLR i

noncomputable def databaseLLLLRLLRLL (i : Nat) : Clause :=
  if i == 157 then [(44, false), (46, false), (48, false), (50, false), (52, false)] else
  if i == 158 then [(45, false), (47, false), (49, false), (51, false), (53, false)] else
  if i == 159 then [(46, false), (48, false), (50, false), (52, false), (54, false)] else
  if i == 160 then [(47, false), (49, false), (51, false), (53, false), (55, false)] else
  []

noncomputable def databaseLLLLRLLRLR (i : Nat) : Clause :=
  if i == 161 then [(48, false), (50, false), (52, false), (54, false), (56, false)] else
  if i == 162 then [(49, false), (51, false), (53, false), (55, false), (57, false)] else
  if i == 163 then [(50, false), (52, false), (54, false), (56, false), (58, false)] else
  if i == 164 then [(51, false), (53, false), (55, false), (57, false), (59, false)] else
  if i == 165 then [(52, false), (54, false), (56, false), (58, false), (60, false)] else
  []

noncomputable def databaseLLLLRLLRL (i : Nat) : Clause :=
  if i < 161 then databaseLLLLRLLRLL i else databaseLLLLRLLRLR i

noncomputable def databaseLLLLRLLRRL (i : Nat) : Clause :=
  if i == 166 then [(53, false), (55, false), (57, false), (59, false), (61, false)] else
  if i == 167 then [(54, false), (56, false), (58, false), (60, false), (62, false)] else
  if i == 168 then [(55, false), (57, false), (59, false), (61, false), (63, false)] else
  if i == 169 then [(56, false), (58, false), (60, false), (62, false), (64, false)] else
  []

noncomputable def databaseLLLLRLLRRR (i : Nat) : Clause :=
  if i == 170 then [(57, false), (59, false), (61, false), (63, false), (65, false)] else
  if i == 171 then [(58, false), (60, false), (62, false), (64, false), (66, false)] else
  if i == 172 then [(59, false), (61, false), (63, false), (65, false), (67, false)] else
  if i == 173 then [(60, false), (62, false), (64, false), (66, false), (68, false)] else
  if i == 174 then [(61, false), (63, false), (65, false), (67, false), (69, false)] else
  []

noncomputable def databaseLLLLRLLRR (i : Nat) : Clause :=
  if i < 170 then databaseLLLLRLLRRL i else databaseLLLLRLLRRR i

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  if i < 166 then databaseLLLLRLLRL i else databaseLLLLRLLRR i

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  if i < 157 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRLL (i : Nat) : Clause :=
  if i == 175 then [(62, false), (64, false), (66, false), (68, false), (70, false)] else
  if i == 176 then [(63, false), (65, false), (67, false), (69, false), (71, false)] else
  if i == 177 then [(64, false), (66, false), (68, false), (70, false), (72, false)] else
  if i == 178 then [(65, false), (67, false), (69, false), (71, false), (73, false)] else
  if i == 179 then [(66, false), (68, false), (70, false), (72, false), (74, false)] else
  if i == 180 then [(67, false), (69, false), (71, false), (73, false), (75, false)] else
  if i == 181 then [(68, false), (70, false), (72, false), (74, false), (76, false)] else
  if i == 182 then [(69, false), (71, false), (73, false), (75, false), (77, false)] else
  []

noncomputable def databaseLLLLRLRLRL (i : Nat) : Clause :=
  if i == 183 then [(70, false), (72, false), (74, false), (76, false), (78, false)] else
  if i == 184 then [(71, false), (73, false), (75, false), (77, false), (79, false)] else
  if i == 185 then [(72, false), (74, false), (76, false), (78, false), (80, false)] else
  if i == 186 then [(73, false), (75, false), (77, false), (79, false), (81, false)] else
  []

noncomputable def databaseLLLLRLRLRR (i : Nat) : Clause :=
  if i == 187 then [(74, false), (76, false), (78, false), (80, false), (82, false)] else
  if i == 188 then [(75, false), (77, false), (79, false), (81, false), (83, false)] else
  if i == 189 then [(76, false), (78, false), (80, false), (82, false), (84, false)] else
  if i == 190 then [(77, false), (79, false), (81, false), (83, false), (85, false)] else
  if i == 191 then [(78, false), (80, false), (82, false), (84, false), (86, false)] else
  []

noncomputable def databaseLLLLRLRLR (i : Nat) : Clause :=
  if i < 187 then databaseLLLLRLRLRL i else databaseLLLLRLRLRR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  if i < 183 then databaseLLLLRLRLL i else databaseLLLLRLRLR i

noncomputable def databaseLLLLRLRRLL (i : Nat) : Clause :=
  if i == 192 then [(79, false), (81, false), (83, false), (85, false), (87, false)] else
  if i == 193 then [(80, false), (82, false), (84, false), (86, false), (88, false)] else
  if i == 194 then [(81, false), (83, false), (85, false), (87, false), (89, false)] else
  if i == 195 then [(82, false), (84, false), (86, false), (88, false), (90, false)] else
  []

noncomputable def databaseLLLLRLRRLR (i : Nat) : Clause :=
  if i == 196 then [(83, false), (85, false), (87, false), (89, false), (91, false)] else
  if i == 197 then [(84, false), (86, false), (88, false), (90, false), (92, false)] else
  if i == 198 then [(85, false), (87, false), (89, false), (91, false), (93, false)] else
  if i == 199 then [(86, false), (88, false), (90, false), (92, false), (94, false)] else
  if i == 200 then [(87, false), (89, false), (91, false), (93, false), (95, false)] else
  []

noncomputable def databaseLLLLRLRRL (i : Nat) : Clause :=
  if i < 196 then databaseLLLLRLRRLL i else databaseLLLLRLRRLR i

noncomputable def databaseLLLLRLRRRL (i : Nat) : Clause :=
  if i == 201 then [(88, false), (90, false), (92, false), (94, false), (96, false)] else
  if i == 202 then [(89, false), (91, false), (93, false), (95, false), (97, false)] else
  if i == 203 then [(90, false), (92, false), (94, false), (96, false), (98, false)] else
  if i == 204 then [(91, false), (93, false), (95, false), (97, false), (99, false)] else
  []

noncomputable def databaseLLLLRLRRRR (i : Nat) : Clause :=
  if i == 205 then [(92, false), (94, false), (96, false), (98, false), (100, false)] else
  if i == 206 then [(93, false), (95, false), (97, false), (99, false), (101, false)] else
  if i == 207 then [(94, false), (96, false), (98, false), (100, false), (102, false)] else
  if i == 208 then [(95, false), (97, false), (99, false), (101, false), (103, false)] else
  if i == 209 then [(96, false), (98, false), (100, false), (102, false), (104, false)] else
  []

noncomputable def databaseLLLLRLRRR (i : Nat) : Clause :=
  if i < 205 then databaseLLLLRLRRRL i else databaseLLLLRLRRRR i

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  if i < 201 then databaseLLLLRLRRL i else databaseLLLLRLRRR i

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  if i < 192 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  if i < 175 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLLL (i : Nat) : Clause :=
  if i == 210 then [(97, false), (99, false), (101, false), (103, false), (105, false)] else
  if i == 211 then [(98, false), (100, false), (102, false), (104, false), (106, false)] else
  if i == 212 then [(99, false), (101, false), (103, false), (105, false), (107, false)] else
  if i == 213 then [(100, false), (102, false), (104, false), (106, false), (108, false)] else
  if i == 214 then [(101, false), (103, false), (105, false), (107, false), (109, false)] else
  if i == 215 then [(102, false), (104, false), (106, false), (108, false), (110, false)] else
  if i == 216 then [(103, false), (105, false), (107, false), (109, false), (111, false)] else
  if i == 217 then [(104, false), (106, false), (108, false), (110, false), (112, false)] else
  []

noncomputable def databaseLLLLRRLLRL (i : Nat) : Clause :=
  if i == 218 then [(105, false), (107, false), (109, false), (111, false), (113, false)] else
  if i == 219 then [(106, false), (108, false), (110, false), (112, false), (114, false)] else
  if i == 220 then [(107, false), (109, false), (111, false), (113, false), (115, false)] else
  if i == 221 then [(108, false), (110, false), (112, false), (114, false), (116, false)] else
  []

noncomputable def databaseLLLLRRLLRR (i : Nat) : Clause :=
  if i == 222 then [(0, false), (3, false), (6, false), (9, false), (12, false)] else
  if i == 223 then [(1, false), (4, false), (7, false), (10, false), (13, false)] else
  if i == 224 then [(2, false), (5, false), (8, false), (11, false), (14, false)] else
  if i == 225 then [(3, false), (6, false), (9, false), (12, false), (15, false)] else
  if i == 226 then [(4, false), (7, false), (10, false), (13, false), (16, false)] else
  []

noncomputable def databaseLLLLRRLLR (i : Nat) : Clause :=
  if i < 222 then databaseLLLLRRLLRL i else databaseLLLLRRLLRR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  if i < 218 then databaseLLLLRRLLL i else databaseLLLLRRLLR i

noncomputable def databaseLLLLRRLRLL (i : Nat) : Clause :=
  if i == 227 then [(5, false), (8, false), (11, false), (14, false), (17, false)] else
  if i == 228 then [(6, false), (9, false), (12, false), (15, false), (18, false)] else
  if i == 229 then [(7, false), (10, false), (13, false), (16, false), (19, false)] else
  if i == 230 then [(8, false), (11, false), (14, false), (17, false), (20, false)] else
  []

noncomputable def databaseLLLLRRLRLR (i : Nat) : Clause :=
  if i == 231 then [(9, false), (12, false), (15, false), (18, false), (21, false)] else
  if i == 232 then [(10, false), (13, false), (16, false), (19, false), (22, false)] else
  if i == 233 then [(11, false), (14, false), (17, false), (20, false), (23, false)] else
  if i == 234 then [(12, false), (15, false), (18, false), (21, false), (24, false)] else
  if i == 235 then [(13, false), (16, false), (19, false), (22, false), (25, false)] else
  []

noncomputable def databaseLLLLRRLRL (i : Nat) : Clause :=
  if i < 231 then databaseLLLLRRLRLL i else databaseLLLLRRLRLR i

noncomputable def databaseLLLLRRLRRL (i : Nat) : Clause :=
  if i == 236 then [(14, false), (17, false), (20, false), (23, false), (26, false)] else
  if i == 237 then [(15, false), (18, false), (21, false), (24, false), (27, false)] else
  if i == 238 then [(16, false), (19, false), (22, false), (25, false), (28, false)] else
  if i == 239 then [(17, false), (20, false), (23, false), (26, false), (29, false)] else
  []

noncomputable def databaseLLLLRRLRRR (i : Nat) : Clause :=
  if i == 240 then [(18, false), (21, false), (24, false), (27, false), (30, false)] else
  if i == 241 then [(19, false), (22, false), (25, false), (28, false), (31, false)] else
  if i == 242 then [(20, false), (23, false), (26, false), (29, false), (32, false)] else
  if i == 243 then [(21, false), (24, false), (27, false), (30, false), (33, false)] else
  if i == 244 then [(22, false), (25, false), (28, false), (31, false), (34, false)] else
  []

noncomputable def databaseLLLLRRLRR (i : Nat) : Clause :=
  if i < 240 then databaseLLLLRRLRRL i else databaseLLLLRRLRRR i

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  if i < 236 then databaseLLLLRRLRL i else databaseLLLLRRLRR i

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  if i < 227 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRLLL (i : Nat) : Clause :=
  if i == 245 then [(23, false), (26, false), (29, false), (32, false), (35, false)] else
  if i == 246 then [(24, false), (27, false), (30, false), (33, false), (36, false)] else
  if i == 247 then [(25, false), (28, false), (31, false), (34, false), (37, false)] else
  if i == 248 then [(26, false), (29, false), (32, false), (35, false), (38, false)] else
  []

noncomputable def databaseLLLLRRRLLR (i : Nat) : Clause :=
  if i == 249 then [(27, false), (30, false), (33, false), (36, false), (39, false)] else
  if i == 250 then [(28, false), (31, false), (34, false), (37, false), (40, false)] else
  if i == 251 then [(29, false), (32, false), (35, false), (38, false), (41, false)] else
  if i == 252 then [(30, false), (33, false), (36, false), (39, false), (42, false)] else
  if i == 253 then [(31, false), (34, false), (37, false), (40, false), (43, false)] else
  []

noncomputable def databaseLLLLRRRLL (i : Nat) : Clause :=
  if i < 249 then databaseLLLLRRRLLL i else databaseLLLLRRRLLR i

noncomputable def databaseLLLLRRRLRL (i : Nat) : Clause :=
  if i == 254 then [(32, false), (35, false), (38, false), (41, false), (44, false)] else
  if i == 255 then [(33, false), (36, false), (39, false), (42, false), (45, false)] else
  if i == 256 then [(34, false), (37, false), (40, false), (43, false), (46, false)] else
  if i == 257 then [(35, false), (38, false), (41, false), (44, false), (47, false)] else
  []

noncomputable def databaseLLLLRRRLRR (i : Nat) : Clause :=
  if i == 258 then [(36, false), (39, false), (42, false), (45, false), (48, false)] else
  if i == 259 then [(37, false), (40, false), (43, false), (46, false), (49, false)] else
  if i == 260 then [(38, false), (41, false), (44, false), (47, false), (50, false)] else
  if i == 261 then [(39, false), (42, false), (45, false), (48, false), (51, false)] else
  if i == 262 then [(40, false), (43, false), (46, false), (49, false), (52, false)] else
  []

noncomputable def databaseLLLLRRRLR (i : Nat) : Clause :=
  if i < 258 then databaseLLLLRRRLRL i else databaseLLLLRRRLRR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  if i < 254 then databaseLLLLRRRLL i else databaseLLLLRRRLR i

noncomputable def databaseLLLLRRRRLL (i : Nat) : Clause :=
  if i == 263 then [(41, false), (44, false), (47, false), (50, false), (53, false)] else
  if i == 264 then [(42, false), (45, false), (48, false), (51, false), (54, false)] else
  if i == 265 then [(43, false), (46, false), (49, false), (52, false), (55, false)] else
  if i == 266 then [(44, false), (47, false), (50, false), (53, false), (56, false)] else
  []

noncomputable def databaseLLLLRRRRLR (i : Nat) : Clause :=
  if i == 267 then [(45, false), (48, false), (51, false), (54, false), (57, false)] else
  if i == 268 then [(46, false), (49, false), (52, false), (55, false), (58, false)] else
  if i == 269 then [(47, false), (50, false), (53, false), (56, false), (59, false)] else
  if i == 270 then [(48, false), (51, false), (54, false), (57, false), (60, false)] else
  if i == 271 then [(49, false), (52, false), (55, false), (58, false), (61, false)] else
  []

noncomputable def databaseLLLLRRRRL (i : Nat) : Clause :=
  if i < 267 then databaseLLLLRRRRLL i else databaseLLLLRRRRLR i

noncomputable def databaseLLLLRRRRRL (i : Nat) : Clause :=
  if i == 272 then [(50, false), (53, false), (56, false), (59, false), (62, false)] else
  if i == 273 then [(51, false), (54, false), (57, false), (60, false), (63, false)] else
  if i == 274 then [(52, false), (55, false), (58, false), (61, false), (64, false)] else
  if i == 275 then [(53, false), (56, false), (59, false), (62, false), (65, false)] else
  []

noncomputable def databaseLLLLRRRRRR (i : Nat) : Clause :=
  if i == 276 then [(54, false), (57, false), (60, false), (63, false), (66, false)] else
  if i == 277 then [(55, false), (58, false), (61, false), (64, false), (67, false)] else
  if i == 278 then [(56, false), (59, false), (62, false), (65, false), (68, false)] else
  if i == 279 then [(57, false), (60, false), (63, false), (66, false), (69, false)] else
  if i == 280 then [(58, false), (61, false), (64, false), (67, false), (70, false)] else
  []

noncomputable def databaseLLLLRRRRR (i : Nat) : Clause :=
  if i < 276 then databaseLLLLRRRRRL i else databaseLLLLRRRRRR i

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  if i < 272 then databaseLLLLRRRRL i else databaseLLLLRRRRR i

noncomputable def databaseLLLLRRR (i : Nat) : Clause :=
  if i < 263 then databaseLLLLRRRL i else databaseLLLLRRRR i

noncomputable def databaseLLLLRR (i : Nat) : Clause :=
  if i < 245 then databaseLLLLRRL i else databaseLLLLRRR i

noncomputable def databaseLLLLR (i : Nat) : Clause :=
  if i < 210 then databaseLLLLRL i else databaseLLLLRR i

noncomputable def databaseLLLL (i : Nat) : Clause :=
  if i < 140 then databaseLLLLL i else databaseLLLLR i

noncomputable def databaseLLLRLLLLL (i : Nat) : Clause :=
  if i == 281 then [(59, false), (62, false), (65, false), (68, false), (71, false)] else
  if i == 282 then [(60, false), (63, false), (66, false), (69, false), (72, false)] else
  if i == 283 then [(61, false), (64, false), (67, false), (70, false), (73, false)] else
  if i == 284 then [(62, false), (65, false), (68, false), (71, false), (74, false)] else
  if i == 285 then [(63, false), (66, false), (69, false), (72, false), (75, false)] else
  if i == 286 then [(64, false), (67, false), (70, false), (73, false), (76, false)] else
  if i == 287 then [(65, false), (68, false), (71, false), (74, false), (77, false)] else
  if i == 288 then [(66, false), (69, false), (72, false), (75, false), (78, false)] else
  []

noncomputable def databaseLLLRLLLLRL (i : Nat) : Clause :=
  if i == 289 then [(67, false), (70, false), (73, false), (76, false), (79, false)] else
  if i == 290 then [(68, false), (71, false), (74, false), (77, false), (80, false)] else
  if i == 291 then [(69, false), (72, false), (75, false), (78, false), (81, false)] else
  if i == 292 then [(70, false), (73, false), (76, false), (79, false), (82, false)] else
  []

noncomputable def databaseLLLRLLLLRR (i : Nat) : Clause :=
  if i == 293 then [(71, false), (74, false), (77, false), (80, false), (83, false)] else
  if i == 294 then [(72, false), (75, false), (78, false), (81, false), (84, false)] else
  if i == 295 then [(73, false), (76, false), (79, false), (82, false), (85, false)] else
  if i == 296 then [(74, false), (77, false), (80, false), (83, false), (86, false)] else
  if i == 297 then [(75, false), (78, false), (81, false), (84, false), (87, false)] else
  []

noncomputable def databaseLLLRLLLLR (i : Nat) : Clause :=
  if i < 293 then databaseLLLRLLLLRL i else databaseLLLRLLLLRR i

noncomputable def databaseLLLRLLLL (i : Nat) : Clause :=
  if i < 289 then databaseLLLRLLLLL i else databaseLLLRLLLLR i

noncomputable def databaseLLLRLLLRLL (i : Nat) : Clause :=
  if i == 298 then [(76, false), (79, false), (82, false), (85, false), (88, false)] else
  if i == 299 then [(77, false), (80, false), (83, false), (86, false), (89, false)] else
  if i == 300 then [(78, false), (81, false), (84, false), (87, false), (90, false)] else
  if i == 301 then [(79, false), (82, false), (85, false), (88, false), (91, false)] else
  []

noncomputable def databaseLLLRLLLRLR (i : Nat) : Clause :=
  if i == 302 then [(80, false), (83, false), (86, false), (89, false), (92, false)] else
  if i == 303 then [(81, false), (84, false), (87, false), (90, false), (93, false)] else
  if i == 304 then [(82, false), (85, false), (88, false), (91, false), (94, false)] else
  if i == 305 then [(83, false), (86, false), (89, false), (92, false), (95, false)] else
  if i == 306 then [(84, false), (87, false), (90, false), (93, false), (96, false)] else
  []

noncomputable def databaseLLLRLLLRL (i : Nat) : Clause :=
  if i < 302 then databaseLLLRLLLRLL i else databaseLLLRLLLRLR i

noncomputable def databaseLLLRLLLRRL (i : Nat) : Clause :=
  if i == 307 then [(85, false), (88, false), (91, false), (94, false), (97, false)] else
  if i == 308 then [(86, false), (89, false), (92, false), (95, false), (98, false)] else
  if i == 309 then [(87, false), (90, false), (93, false), (96, false), (99, false)] else
  if i == 310 then [(88, false), (91, false), (94, false), (97, false), (100, false)] else
  []

noncomputable def databaseLLLRLLLRRR (i : Nat) : Clause :=
  if i == 311 then [(89, false), (92, false), (95, false), (98, false), (101, false)] else
  if i == 312 then [(90, false), (93, false), (96, false), (99, false), (102, false)] else
  if i == 313 then [(91, false), (94, false), (97, false), (100, false), (103, false)] else
  if i == 314 then [(92, false), (95, false), (98, false), (101, false), (104, false)] else
  if i == 315 then [(93, false), (96, false), (99, false), (102, false), (105, false)] else
  []

noncomputable def databaseLLLRLLLRR (i : Nat) : Clause :=
  if i < 311 then databaseLLLRLLLRRL i else databaseLLLRLLLRRR i

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  if i < 307 then databaseLLLRLLLRL i else databaseLLLRLLLRR i

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  if i < 298 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRLL (i : Nat) : Clause :=
  if i == 316 then [(94, false), (97, false), (100, false), (103, false), (106, false)] else
  if i == 317 then [(95, false), (98, false), (101, false), (104, false), (107, false)] else
  if i == 318 then [(96, false), (99, false), (102, false), (105, false), (108, false)] else
  if i == 319 then [(97, false), (100, false), (103, false), (106, false), (109, false)] else
  if i == 320 then [(98, false), (101, false), (104, false), (107, false), (110, false)] else
  if i == 321 then [(99, false), (102, false), (105, false), (108, false), (111, false)] else
  if i == 322 then [(100, false), (103, false), (106, false), (109, false), (112, false)] else
  if i == 323 then [(101, false), (104, false), (107, false), (110, false), (113, false)] else
  []

noncomputable def databaseLLLRLLRLRL (i : Nat) : Clause :=
  if i == 324 then [(102, false), (105, false), (108, false), (111, false), (114, false)] else
  if i == 325 then [(103, false), (106, false), (109, false), (112, false), (115, false)] else
  if i == 326 then [(104, false), (107, false), (110, false), (113, false), (116, false)] else
  if i == 327 then [(0, false), (4, false), (8, false), (12, false), (16, false)] else
  []

noncomputable def databaseLLLRLLRLRR (i : Nat) : Clause :=
  if i == 328 then [(1, false), (5, false), (9, false), (13, false), (17, false)] else
  if i == 329 then [(2, false), (6, false), (10, false), (14, false), (18, false)] else
  if i == 330 then [(3, false), (7, false), (11, false), (15, false), (19, false)] else
  if i == 331 then [(4, false), (8, false), (12, false), (16, false), (20, false)] else
  if i == 332 then [(5, false), (9, false), (13, false), (17, false), (21, false)] else
  []

noncomputable def databaseLLLRLLRLR (i : Nat) : Clause :=
  if i < 328 then databaseLLLRLLRLRL i else databaseLLLRLLRLRR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  if i < 324 then databaseLLLRLLRLL i else databaseLLLRLLRLR i

noncomputable def databaseLLLRLLRRLL (i : Nat) : Clause :=
  if i == 333 then [(6, false), (10, false), (14, false), (18, false), (22, false)] else
  if i == 334 then [(7, false), (11, false), (15, false), (19, false), (23, false)] else
  if i == 335 then [(8, false), (12, false), (16, false), (20, false), (24, false)] else
  if i == 336 then [(9, false), (13, false), (17, false), (21, false), (25, false)] else
  []

noncomputable def databaseLLLRLLRRLR (i : Nat) : Clause :=
  if i == 337 then [(10, false), (14, false), (18, false), (22, false), (26, false)] else
  if i == 338 then [(11, false), (15, false), (19, false), (23, false), (27, false)] else
  if i == 339 then [(12, false), (16, false), (20, false), (24, false), (28, false)] else
  if i == 340 then [(13, false), (17, false), (21, false), (25, false), (29, false)] else
  if i == 341 then [(14, false), (18, false), (22, false), (26, false), (30, false)] else
  []

noncomputable def databaseLLLRLLRRL (i : Nat) : Clause :=
  if i < 337 then databaseLLLRLLRRLL i else databaseLLLRLLRRLR i

noncomputable def databaseLLLRLLRRRL (i : Nat) : Clause :=
  if i == 342 then [(15, false), (19, false), (23, false), (27, false), (31, false)] else
  if i == 343 then [(16, false), (20, false), (24, false), (28, false), (32, false)] else
  if i == 344 then [(17, false), (21, false), (25, false), (29, false), (33, false)] else
  if i == 345 then [(18, false), (22, false), (26, false), (30, false), (34, false)] else
  []

noncomputable def databaseLLLRLLRRRR (i : Nat) : Clause :=
  if i == 346 then [(19, false), (23, false), (27, false), (31, false), (35, false)] else
  if i == 347 then [(20, false), (24, false), (28, false), (32, false), (36, false)] else
  if i == 348 then [(21, false), (25, false), (29, false), (33, false), (37, false)] else
  if i == 349 then [(22, false), (26, false), (30, false), (34, false), (38, false)] else
  if i == 350 then [(23, false), (27, false), (31, false), (35, false), (39, false)] else
  []

noncomputable def databaseLLLRLLRRR (i : Nat) : Clause :=
  if i < 346 then databaseLLLRLLRRRL i else databaseLLLRLLRRRR i

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  if i < 342 then databaseLLLRLLRRL i else databaseLLLRLLRRR i

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  if i < 333 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  if i < 316 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLLL (i : Nat) : Clause :=
  if i == 351 then [(24, false), (28, false), (32, false), (36, false), (40, false)] else
  if i == 352 then [(25, false), (29, false), (33, false), (37, false), (41, false)] else
  if i == 353 then [(26, false), (30, false), (34, false), (38, false), (42, false)] else
  if i == 354 then [(27, false), (31, false), (35, false), (39, false), (43, false)] else
  if i == 355 then [(28, false), (32, false), (36, false), (40, false), (44, false)] else
  if i == 356 then [(29, false), (33, false), (37, false), (41, false), (45, false)] else
  if i == 357 then [(30, false), (34, false), (38, false), (42, false), (46, false)] else
  if i == 358 then [(31, false), (35, false), (39, false), (43, false), (47, false)] else
  []

noncomputable def databaseLLLRLRLLRL (i : Nat) : Clause :=
  if i == 359 then [(32, false), (36, false), (40, false), (44, false), (48, false)] else
  if i == 360 then [(33, false), (37, false), (41, false), (45, false), (49, false)] else
  if i == 361 then [(34, false), (38, false), (42, false), (46, false), (50, false)] else
  if i == 362 then [(35, false), (39, false), (43, false), (47, false), (51, false)] else
  []

noncomputable def databaseLLLRLRLLRR (i : Nat) : Clause :=
  if i == 363 then [(36, false), (40, false), (44, false), (48, false), (52, false)] else
  if i == 364 then [(37, false), (41, false), (45, false), (49, false), (53, false)] else
  if i == 365 then [(38, false), (42, false), (46, false), (50, false), (54, false)] else
  if i == 366 then [(39, false), (43, false), (47, false), (51, false), (55, false)] else
  if i == 367 then [(40, false), (44, false), (48, false), (52, false), (56, false)] else
  []

noncomputable def databaseLLLRLRLLR (i : Nat) : Clause :=
  if i < 363 then databaseLLLRLRLLRL i else databaseLLLRLRLLRR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  if i < 359 then databaseLLLRLRLLL i else databaseLLLRLRLLR i

noncomputable def databaseLLLRLRLRLL (i : Nat) : Clause :=
  if i == 368 then [(41, false), (45, false), (49, false), (53, false), (57, false)] else
  if i == 369 then [(42, false), (46, false), (50, false), (54, false), (58, false)] else
  if i == 370 then [(43, false), (47, false), (51, false), (55, false), (59, false)] else
  if i == 371 then [(44, false), (48, false), (52, false), (56, false), (60, false)] else
  []

noncomputable def databaseLLLRLRLRLR (i : Nat) : Clause :=
  if i == 372 then [(45, false), (49, false), (53, false), (57, false), (61, false)] else
  if i == 373 then [(46, false), (50, false), (54, false), (58, false), (62, false)] else
  if i == 374 then [(47, false), (51, false), (55, false), (59, false), (63, false)] else
  if i == 375 then [(48, false), (52, false), (56, false), (60, false), (64, false)] else
  if i == 376 then [(49, false), (53, false), (57, false), (61, false), (65, false)] else
  []

noncomputable def databaseLLLRLRLRL (i : Nat) : Clause :=
  if i < 372 then databaseLLLRLRLRLL i else databaseLLLRLRLRLR i

noncomputable def databaseLLLRLRLRRL (i : Nat) : Clause :=
  if i == 377 then [(50, false), (54, false), (58, false), (62, false), (66, false)] else
  if i == 378 then [(51, false), (55, false), (59, false), (63, false), (67, false)] else
  if i == 379 then [(52, false), (56, false), (60, false), (64, false), (68, false)] else
  if i == 380 then [(53, false), (57, false), (61, false), (65, false), (69, false)] else
  []

noncomputable def databaseLLLRLRLRRR (i : Nat) : Clause :=
  if i == 381 then [(54, false), (58, false), (62, false), (66, false), (70, false)] else
  if i == 382 then [(55, false), (59, false), (63, false), (67, false), (71, false)] else
  if i == 383 then [(56, false), (60, false), (64, false), (68, false), (72, false)] else
  if i == 384 then [(57, false), (61, false), (65, false), (69, false), (73, false)] else
  if i == 385 then [(58, false), (62, false), (66, false), (70, false), (74, false)] else
  []

noncomputable def databaseLLLRLRLRR (i : Nat) : Clause :=
  if i < 381 then databaseLLLRLRLRRL i else databaseLLLRLRLRRR i

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  if i < 377 then databaseLLLRLRLRL i else databaseLLLRLRLRR i

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  if i < 368 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRLL (i : Nat) : Clause :=
  if i == 386 then [(59, false), (63, false), (67, false), (71, false), (75, false)] else
  if i == 387 then [(60, false), (64, false), (68, false), (72, false), (76, false)] else
  if i == 388 then [(61, false), (65, false), (69, false), (73, false), (77, false)] else
  if i == 389 then [(62, false), (66, false), (70, false), (74, false), (78, false)] else
  if i == 390 then [(63, false), (67, false), (71, false), (75, false), (79, false)] else
  if i == 391 then [(64, false), (68, false), (72, false), (76, false), (80, false)] else
  if i == 392 then [(65, false), (69, false), (73, false), (77, false), (81, false)] else
  if i == 393 then [(66, false), (70, false), (74, false), (78, false), (82, false)] else
  []

noncomputable def databaseLLLRLRRLRL (i : Nat) : Clause :=
  if i == 394 then [(67, false), (71, false), (75, false), (79, false), (83, false)] else
  if i == 395 then [(68, false), (72, false), (76, false), (80, false), (84, false)] else
  if i == 396 then [(69, false), (73, false), (77, false), (81, false), (85, false)] else
  if i == 397 then [(70, false), (74, false), (78, false), (82, false), (86, false)] else
  []

noncomputable def databaseLLLRLRRLRR (i : Nat) : Clause :=
  if i == 398 then [(71, false), (75, false), (79, false), (83, false), (87, false)] else
  if i == 399 then [(72, false), (76, false), (80, false), (84, false), (88, false)] else
  if i == 400 then [(73, false), (77, false), (81, false), (85, false), (89, false)] else
  if i == 401 then [(74, false), (78, false), (82, false), (86, false), (90, false)] else
  if i == 402 then [(75, false), (79, false), (83, false), (87, false), (91, false)] else
  []

noncomputable def databaseLLLRLRRLR (i : Nat) : Clause :=
  if i < 398 then databaseLLLRLRRLRL i else databaseLLLRLRRLRR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  if i < 394 then databaseLLLRLRRLL i else databaseLLLRLRRLR i

noncomputable def databaseLLLRLRRRLL (i : Nat) : Clause :=
  if i == 403 then [(76, false), (80, false), (84, false), (88, false), (92, false)] else
  if i == 404 then [(77, false), (81, false), (85, false), (89, false), (93, false)] else
  if i == 405 then [(78, false), (82, false), (86, false), (90, false), (94, false)] else
  if i == 406 then [(79, false), (83, false), (87, false), (91, false), (95, false)] else
  []

noncomputable def databaseLLLRLRRRLR (i : Nat) : Clause :=
  if i == 407 then [(80, false), (84, false), (88, false), (92, false), (96, false)] else
  if i == 408 then [(81, false), (85, false), (89, false), (93, false), (97, false)] else
  if i == 409 then [(82, false), (86, false), (90, false), (94, false), (98, false)] else
  if i == 410 then [(83, false), (87, false), (91, false), (95, false), (99, false)] else
  if i == 411 then [(84, false), (88, false), (92, false), (96, false), (100, false)] else
  []

noncomputable def databaseLLLRLRRRL (i : Nat) : Clause :=
  if i < 407 then databaseLLLRLRRRLL i else databaseLLLRLRRRLR i

noncomputable def databaseLLLRLRRRRL (i : Nat) : Clause :=
  if i == 412 then [(85, false), (89, false), (93, false), (97, false), (101, false)] else
  if i == 413 then [(86, false), (90, false), (94, false), (98, false), (102, false)] else
  if i == 414 then [(87, false), (91, false), (95, false), (99, false), (103, false)] else
  if i == 415 then [(88, false), (92, false), (96, false), (100, false), (104, false)] else
  []

noncomputable def databaseLLLRLRRRRR (i : Nat) : Clause :=
  if i == 416 then [(89, false), (93, false), (97, false), (101, false), (105, false)] else
  if i == 417 then [(90, false), (94, false), (98, false), (102, false), (106, false)] else
  if i == 418 then [(91, false), (95, false), (99, false), (103, false), (107, false)] else
  if i == 419 then [(92, false), (96, false), (100, false), (104, false), (108, false)] else
  if i == 420 then [(93, false), (97, false), (101, false), (105, false), (109, false)] else
  []

noncomputable def databaseLLLRLRRRR (i : Nat) : Clause :=
  if i < 416 then databaseLLLRLRRRRL i else databaseLLLRLRRRRR i

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  if i < 412 then databaseLLLRLRRRL i else databaseLLLRLRRRR i

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  if i < 403 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  if i < 386 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  if i < 351 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLLL (i : Nat) : Clause :=
  if i == 421 then [(94, false), (98, false), (102, false), (106, false), (110, false)] else
  if i == 422 then [(95, false), (99, false), (103, false), (107, false), (111, false)] else
  if i == 423 then [(96, false), (100, false), (104, false), (108, false), (112, false)] else
  if i == 424 then [(97, false), (101, false), (105, false), (109, false), (113, false)] else
  if i == 425 then [(98, false), (102, false), (106, false), (110, false), (114, false)] else
  if i == 426 then [(99, false), (103, false), (107, false), (111, false), (115, false)] else
  if i == 427 then [(100, false), (104, false), (108, false), (112, false), (116, false)] else
  if i == 428 then [(0, false), (5, false), (10, false), (15, false), (20, false)] else
  []

noncomputable def databaseLLLRRLLLRL (i : Nat) : Clause :=
  if i == 429 then [(1, false), (6, false), (11, false), (16, false), (21, false)] else
  if i == 430 then [(2, false), (7, false), (12, false), (17, false), (22, false)] else
  if i == 431 then [(3, false), (8, false), (13, false), (18, false), (23, false)] else
  if i == 432 then [(4, false), (9, false), (14, false), (19, false), (24, false)] else
  []

noncomputable def databaseLLLRRLLLRR (i : Nat) : Clause :=
  if i == 433 then [(5, false), (10, false), (15, false), (20, false), (25, false)] else
  if i == 434 then [(6, false), (11, false), (16, false), (21, false), (26, false)] else
  if i == 435 then [(7, false), (12, false), (17, false), (22, false), (27, false)] else
  if i == 436 then [(8, false), (13, false), (18, false), (23, false), (28, false)] else
  if i == 437 then [(9, false), (14, false), (19, false), (24, false), (29, false)] else
  []

noncomputable def databaseLLLRRLLLR (i : Nat) : Clause :=
  if i < 433 then databaseLLLRRLLLRL i else databaseLLLRRLLLRR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  if i < 429 then databaseLLLRRLLLL i else databaseLLLRRLLLR i

noncomputable def databaseLLLRRLLRLL (i : Nat) : Clause :=
  if i == 438 then [(10, false), (15, false), (20, false), (25, false), (30, false)] else
  if i == 439 then [(11, false), (16, false), (21, false), (26, false), (31, false)] else
  if i == 440 then [(12, false), (17, false), (22, false), (27, false), (32, false)] else
  if i == 441 then [(13, false), (18, false), (23, false), (28, false), (33, false)] else
  []

noncomputable def databaseLLLRRLLRLR (i : Nat) : Clause :=
  if i == 442 then [(14, false), (19, false), (24, false), (29, false), (34, false)] else
  if i == 443 then [(15, false), (20, false), (25, false), (30, false), (35, false)] else
  if i == 444 then [(16, false), (21, false), (26, false), (31, false), (36, false)] else
  if i == 445 then [(17, false), (22, false), (27, false), (32, false), (37, false)] else
  if i == 446 then [(18, false), (23, false), (28, false), (33, false), (38, false)] else
  []

noncomputable def databaseLLLRRLLRL (i : Nat) : Clause :=
  if i < 442 then databaseLLLRRLLRLL i else databaseLLLRRLLRLR i

noncomputable def databaseLLLRRLLRRL (i : Nat) : Clause :=
  if i == 447 then [(19, false), (24, false), (29, false), (34, false), (39, false)] else
  if i == 448 then [(20, false), (25, false), (30, false), (35, false), (40, false)] else
  if i == 449 then [(21, false), (26, false), (31, false), (36, false), (41, false)] else
  if i == 450 then [(22, false), (27, false), (32, false), (37, false), (42, false)] else
  []

noncomputable def databaseLLLRRLLRRR (i : Nat) : Clause :=
  if i == 451 then [(23, false), (28, false), (33, false), (38, false), (43, false)] else
  if i == 452 then [(24, false), (29, false), (34, false), (39, false), (44, false)] else
  if i == 453 then [(25, false), (30, false), (35, false), (40, false), (45, false)] else
  if i == 454 then [(26, false), (31, false), (36, false), (41, false), (46, false)] else
  if i == 455 then [(27, false), (32, false), (37, false), (42, false), (47, false)] else
  []

noncomputable def databaseLLLRRLLRR (i : Nat) : Clause :=
  if i < 451 then databaseLLLRRLLRRL i else databaseLLLRRLLRRR i

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  if i < 447 then databaseLLLRRLLRL i else databaseLLLRRLLRR i

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  if i < 438 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRLL (i : Nat) : Clause :=
  if i == 456 then [(28, false), (33, false), (38, false), (43, false), (48, false)] else
  if i == 457 then [(29, false), (34, false), (39, false), (44, false), (49, false)] else
  if i == 458 then [(30, false), (35, false), (40, false), (45, false), (50, false)] else
  if i == 459 then [(31, false), (36, false), (41, false), (46, false), (51, false)] else
  if i == 460 then [(32, false), (37, false), (42, false), (47, false), (52, false)] else
  if i == 461 then [(33, false), (38, false), (43, false), (48, false), (53, false)] else
  if i == 462 then [(34, false), (39, false), (44, false), (49, false), (54, false)] else
  if i == 463 then [(35, false), (40, false), (45, false), (50, false), (55, false)] else
  []

noncomputable def databaseLLLRRLRLRL (i : Nat) : Clause :=
  if i == 464 then [(36, false), (41, false), (46, false), (51, false), (56, false)] else
  if i == 465 then [(37, false), (42, false), (47, false), (52, false), (57, false)] else
  if i == 466 then [(38, false), (43, false), (48, false), (53, false), (58, false)] else
  if i == 467 then [(39, false), (44, false), (49, false), (54, false), (59, false)] else
  []

noncomputable def databaseLLLRRLRLRR (i : Nat) : Clause :=
  if i == 468 then [(40, false), (45, false), (50, false), (55, false), (60, false)] else
  if i == 469 then [(41, false), (46, false), (51, false), (56, false), (61, false)] else
  if i == 470 then [(42, false), (47, false), (52, false), (57, false), (62, false)] else
  if i == 471 then [(43, false), (48, false), (53, false), (58, false), (63, false)] else
  if i == 472 then [(44, false), (49, false), (54, false), (59, false), (64, false)] else
  []

noncomputable def databaseLLLRRLRLR (i : Nat) : Clause :=
  if i < 468 then databaseLLLRRLRLRL i else databaseLLLRRLRLRR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  if i < 464 then databaseLLLRRLRLL i else databaseLLLRRLRLR i

noncomputable def databaseLLLRRLRRLL (i : Nat) : Clause :=
  if i == 473 then [(45, false), (50, false), (55, false), (60, false), (65, false)] else
  if i == 474 then [(46, false), (51, false), (56, false), (61, false), (66, false)] else
  if i == 475 then [(47, false), (52, false), (57, false), (62, false), (67, false)] else
  if i == 476 then [(48, false), (53, false), (58, false), (63, false), (68, false)] else
  []

noncomputable def databaseLLLRRLRRLR (i : Nat) : Clause :=
  if i == 477 then [(49, false), (54, false), (59, false), (64, false), (69, false)] else
  if i == 478 then [(50, false), (55, false), (60, false), (65, false), (70, false)] else
  if i == 479 then [(51, false), (56, false), (61, false), (66, false), (71, false)] else
  if i == 480 then [(52, false), (57, false), (62, false), (67, false), (72, false)] else
  if i == 481 then [(53, false), (58, false), (63, false), (68, false), (73, false)] else
  []

noncomputable def databaseLLLRRLRRL (i : Nat) : Clause :=
  if i < 477 then databaseLLLRRLRRLL i else databaseLLLRRLRRLR i

noncomputable def databaseLLLRRLRRRL (i : Nat) : Clause :=
  if i == 482 then [(54, false), (59, false), (64, false), (69, false), (74, false)] else
  if i == 483 then [(55, false), (60, false), (65, false), (70, false), (75, false)] else
  if i == 484 then [(56, false), (61, false), (66, false), (71, false), (76, false)] else
  if i == 485 then [(57, false), (62, false), (67, false), (72, false), (77, false)] else
  []

noncomputable def databaseLLLRRLRRRR (i : Nat) : Clause :=
  if i == 486 then [(58, false), (63, false), (68, false), (73, false), (78, false)] else
  if i == 487 then [(59, false), (64, false), (69, false), (74, false), (79, false)] else
  if i == 488 then [(60, false), (65, false), (70, false), (75, false), (80, false)] else
  if i == 489 then [(61, false), (66, false), (71, false), (76, false), (81, false)] else
  if i == 490 then [(62, false), (67, false), (72, false), (77, false), (82, false)] else
  []

noncomputable def databaseLLLRRLRRR (i : Nat) : Clause :=
  if i < 486 then databaseLLLRRLRRRL i else databaseLLLRRLRRRR i

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  if i < 482 then databaseLLLRRLRRL i else databaseLLLRRLRRR i

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  if i < 473 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  if i < 456 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLLL (i : Nat) : Clause :=
  if i == 491 then [(63, false), (68, false), (73, false), (78, false), (83, false)] else
  if i == 492 then [(64, false), (69, false), (74, false), (79, false), (84, false)] else
  if i == 493 then [(65, false), (70, false), (75, false), (80, false), (85, false)] else
  if i == 494 then [(66, false), (71, false), (76, false), (81, false), (86, false)] else
  if i == 495 then [(67, false), (72, false), (77, false), (82, false), (87, false)] else
  if i == 496 then [(68, false), (73, false), (78, false), (83, false), (88, false)] else
  if i == 497 then [(69, false), (74, false), (79, false), (84, false), (89, false)] else
  if i == 498 then [(70, false), (75, false), (80, false), (85, false), (90, false)] else
  []

noncomputable def databaseLLLRRRLLRL (i : Nat) : Clause :=
  if i == 499 then [(71, false), (76, false), (81, false), (86, false), (91, false)] else
  if i == 500 then [(72, false), (77, false), (82, false), (87, false), (92, false)] else
  if i == 501 then [(73, false), (78, false), (83, false), (88, false), (93, false)] else
  if i == 502 then [(74, false), (79, false), (84, false), (89, false), (94, false)] else
  []

noncomputable def databaseLLLRRRLLRR (i : Nat) : Clause :=
  if i == 503 then [(75, false), (80, false), (85, false), (90, false), (95, false)] else
  if i == 504 then [(76, false), (81, false), (86, false), (91, false), (96, false)] else
  if i == 505 then [(77, false), (82, false), (87, false), (92, false), (97, false)] else
  if i == 506 then [(78, false), (83, false), (88, false), (93, false), (98, false)] else
  if i == 507 then [(79, false), (84, false), (89, false), (94, false), (99, false)] else
  []

noncomputable def databaseLLLRRRLLR (i : Nat) : Clause :=
  if i < 503 then databaseLLLRRRLLRL i else databaseLLLRRRLLRR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  if i < 499 then databaseLLLRRRLLL i else databaseLLLRRRLLR i

noncomputable def databaseLLLRRRLRLL (i : Nat) : Clause :=
  if i == 508 then [(80, false), (85, false), (90, false), (95, false), (100, false)] else
  if i == 509 then [(81, false), (86, false), (91, false), (96, false), (101, false)] else
  if i == 510 then [(82, false), (87, false), (92, false), (97, false), (102, false)] else
  if i == 511 then [(83, false), (88, false), (93, false), (98, false), (103, false)] else
  []

noncomputable def databaseLLLRRRLRLR (i : Nat) : Clause :=
  if i == 512 then [(84, false), (89, false), (94, false), (99, false), (104, false)] else
  if i == 513 then [(85, false), (90, false), (95, false), (100, false), (105, false)] else
  if i == 514 then [(86, false), (91, false), (96, false), (101, false), (106, false)] else
  if i == 515 then [(87, false), (92, false), (97, false), (102, false), (107, false)] else
  if i == 516 then [(88, false), (93, false), (98, false), (103, false), (108, false)] else
  []

noncomputable def databaseLLLRRRLRL (i : Nat) : Clause :=
  if i < 512 then databaseLLLRRRLRLL i else databaseLLLRRRLRLR i

noncomputable def databaseLLLRRRLRRL (i : Nat) : Clause :=
  if i == 517 then [(89, false), (94, false), (99, false), (104, false), (109, false)] else
  if i == 518 then [(90, false), (95, false), (100, false), (105, false), (110, false)] else
  if i == 519 then [(91, false), (96, false), (101, false), (106, false), (111, false)] else
  if i == 520 then [(92, false), (97, false), (102, false), (107, false), (112, false)] else
  []

noncomputable def databaseLLLRRRLRRR (i : Nat) : Clause :=
  if i == 521 then [(93, false), (98, false), (103, false), (108, false), (113, false)] else
  if i == 522 then [(94, false), (99, false), (104, false), (109, false), (114, false)] else
  if i == 523 then [(95, false), (100, false), (105, false), (110, false), (115, false)] else
  if i == 524 then [(96, false), (101, false), (106, false), (111, false), (116, false)] else
  if i == 525 then [(0, false), (6, false), (12, false), (18, false), (24, false)] else
  []

noncomputable def databaseLLLRRRLRR (i : Nat) : Clause :=
  if i < 521 then databaseLLLRRRLRRL i else databaseLLLRRRLRRR i

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  if i < 517 then databaseLLLRRRLRL i else databaseLLLRRRLRR i

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  if i < 508 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRLLL (i : Nat) : Clause :=
  if i == 526 then [(1, false), (7, false), (13, false), (19, false), (25, false)] else
  if i == 527 then [(2, false), (8, false), (14, false), (20, false), (26, false)] else
  if i == 528 then [(3, false), (9, false), (15, false), (21, false), (27, false)] else
  if i == 529 then [(4, false), (10, false), (16, false), (22, false), (28, false)] else
  []

noncomputable def databaseLLLRRRRLLR (i : Nat) : Clause :=
  if i == 530 then [(5, false), (11, false), (17, false), (23, false), (29, false)] else
  if i == 531 then [(6, false), (12, false), (18, false), (24, false), (30, false)] else
  if i == 532 then [(7, false), (13, false), (19, false), (25, false), (31, false)] else
  if i == 533 then [(8, false), (14, false), (20, false), (26, false), (32, false)] else
  if i == 534 then [(9, false), (15, false), (21, false), (27, false), (33, false)] else
  []

noncomputable def databaseLLLRRRRLL (i : Nat) : Clause :=
  if i < 530 then databaseLLLRRRRLLL i else databaseLLLRRRRLLR i

noncomputable def databaseLLLRRRRLRL (i : Nat) : Clause :=
  if i == 535 then [(10, false), (16, false), (22, false), (28, false), (34, false)] else
  if i == 536 then [(11, false), (17, false), (23, false), (29, false), (35, false)] else
  if i == 537 then [(12, false), (18, false), (24, false), (30, false), (36, false)] else
  if i == 538 then [(13, false), (19, false), (25, false), (31, false), (37, false)] else
  []

noncomputable def databaseLLLRRRRLRR (i : Nat) : Clause :=
  if i == 539 then [(14, false), (20, false), (26, false), (32, false), (38, false)] else
  if i == 540 then [(15, false), (21, false), (27, false), (33, false), (39, false)] else
  if i == 541 then [(16, false), (22, false), (28, false), (34, false), (40, false)] else
  if i == 542 then [(17, false), (23, false), (29, false), (35, false), (41, false)] else
  if i == 543 then [(18, false), (24, false), (30, false), (36, false), (42, false)] else
  []

noncomputable def databaseLLLRRRRLR (i : Nat) : Clause :=
  if i < 539 then databaseLLLRRRRLRL i else databaseLLLRRRRLRR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  if i < 535 then databaseLLLRRRRLL i else databaseLLLRRRRLR i

noncomputable def databaseLLLRRRRRLL (i : Nat) : Clause :=
  if i == 544 then [(19, false), (25, false), (31, false), (37, false), (43, false)] else
  if i == 545 then [(20, false), (26, false), (32, false), (38, false), (44, false)] else
  if i == 546 then [(21, false), (27, false), (33, false), (39, false), (45, false)] else
  if i == 547 then [(22, false), (28, false), (34, false), (40, false), (46, false)] else
  []

noncomputable def databaseLLLRRRRRLR (i : Nat) : Clause :=
  if i == 548 then [(23, false), (29, false), (35, false), (41, false), (47, false)] else
  if i == 549 then [(24, false), (30, false), (36, false), (42, false), (48, false)] else
  if i == 550 then [(25, false), (31, false), (37, false), (43, false), (49, false)] else
  if i == 551 then [(26, false), (32, false), (38, false), (44, false), (50, false)] else
  if i == 552 then [(27, false), (33, false), (39, false), (45, false), (51, false)] else
  []

noncomputable def databaseLLLRRRRRL (i : Nat) : Clause :=
  if i < 548 then databaseLLLRRRRRLL i else databaseLLLRRRRRLR i

noncomputable def databaseLLLRRRRRRL (i : Nat) : Clause :=
  if i == 553 then [(28, false), (34, false), (40, false), (46, false), (52, false)] else
  if i == 554 then [(29, false), (35, false), (41, false), (47, false), (53, false)] else
  if i == 555 then [(30, false), (36, false), (42, false), (48, false), (54, false)] else
  if i == 556 then [(31, false), (37, false), (43, false), (49, false), (55, false)] else
  []

noncomputable def databaseLLLRRRRRRR (i : Nat) : Clause :=
  if i == 557 then [(32, false), (38, false), (44, false), (50, false), (56, false)] else
  if i == 558 then [(33, false), (39, false), (45, false), (51, false), (57, false)] else
  if i == 559 then [(34, false), (40, false), (46, false), (52, false), (58, false)] else
  if i == 560 then [(35, false), (41, false), (47, false), (53, false), (59, false)] else
  if i == 561 then [(36, false), (42, false), (48, false), (54, false), (60, false)] else
  []

noncomputable def databaseLLLRRRRRR (i : Nat) : Clause :=
  if i < 557 then databaseLLLRRRRRRL i else databaseLLLRRRRRRR i

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  if i < 553 then databaseLLLRRRRRL i else databaseLLLRRRRRR i

noncomputable def databaseLLLRRRR (i : Nat) : Clause :=
  if i < 544 then databaseLLLRRRRL i else databaseLLLRRRRR i

noncomputable def databaseLLLRRR (i : Nat) : Clause :=
  if i < 526 then databaseLLLRRRL i else databaseLLLRRRR i

noncomputable def databaseLLLRR (i : Nat) : Clause :=
  if i < 491 then databaseLLLRRL i else databaseLLLRRR i

noncomputable def databaseLLLR (i : Nat) : Clause :=
  if i < 421 then databaseLLLRL i else databaseLLLRR i

noncomputable def databaseLLL (i : Nat) : Clause :=
  if i < 281 then databaseLLLL i else databaseLLLR i

noncomputable def databaseLLRLLLLLL (i : Nat) : Clause :=
  if i == 562 then [(37, false), (43, false), (49, false), (55, false), (61, false)] else
  if i == 563 then [(38, false), (44, false), (50, false), (56, false), (62, false)] else
  if i == 564 then [(39, false), (45, false), (51, false), (57, false), (63, false)] else
  if i == 565 then [(40, false), (46, false), (52, false), (58, false), (64, false)] else
  if i == 566 then [(41, false), (47, false), (53, false), (59, false), (65, false)] else
  if i == 567 then [(42, false), (48, false), (54, false), (60, false), (66, false)] else
  if i == 568 then [(43, false), (49, false), (55, false), (61, false), (67, false)] else
  if i == 569 then [(44, false), (50, false), (56, false), (62, false), (68, false)] else
  []

noncomputable def databaseLLRLLLLLRL (i : Nat) : Clause :=
  if i == 570 then [(45, false), (51, false), (57, false), (63, false), (69, false)] else
  if i == 571 then [(46, false), (52, false), (58, false), (64, false), (70, false)] else
  if i == 572 then [(47, false), (53, false), (59, false), (65, false), (71, false)] else
  if i == 573 then [(48, false), (54, false), (60, false), (66, false), (72, false)] else
  []

noncomputable def databaseLLRLLLLLRR (i : Nat) : Clause :=
  if i == 574 then [(49, false), (55, false), (61, false), (67, false), (73, false)] else
  if i == 575 then [(50, false), (56, false), (62, false), (68, false), (74, false)] else
  if i == 576 then [(51, false), (57, false), (63, false), (69, false), (75, false)] else
  if i == 577 then [(52, false), (58, false), (64, false), (70, false), (76, false)] else
  if i == 578 then [(53, false), (59, false), (65, false), (71, false), (77, false)] else
  []

noncomputable def databaseLLRLLLLLR (i : Nat) : Clause :=
  if i < 574 then databaseLLRLLLLLRL i else databaseLLRLLLLLRR i

noncomputable def databaseLLRLLLLL (i : Nat) : Clause :=
  if i < 570 then databaseLLRLLLLLL i else databaseLLRLLLLLR i

noncomputable def databaseLLRLLLLRLL (i : Nat) : Clause :=
  if i == 579 then [(54, false), (60, false), (66, false), (72, false), (78, false)] else
  if i == 580 then [(55, false), (61, false), (67, false), (73, false), (79, false)] else
  if i == 581 then [(56, false), (62, false), (68, false), (74, false), (80, false)] else
  if i == 582 then [(57, false), (63, false), (69, false), (75, false), (81, false)] else
  []

noncomputable def databaseLLRLLLLRLR (i : Nat) : Clause :=
  if i == 583 then [(58, false), (64, false), (70, false), (76, false), (82, false)] else
  if i == 584 then [(59, false), (65, false), (71, false), (77, false), (83, false)] else
  if i == 585 then [(60, false), (66, false), (72, false), (78, false), (84, false)] else
  if i == 586 then [(61, false), (67, false), (73, false), (79, false), (85, false)] else
  if i == 587 then [(62, false), (68, false), (74, false), (80, false), (86, false)] else
  []

noncomputable def databaseLLRLLLLRL (i : Nat) : Clause :=
  if i < 583 then databaseLLRLLLLRLL i else databaseLLRLLLLRLR i

noncomputable def databaseLLRLLLLRRL (i : Nat) : Clause :=
  if i == 588 then [(63, false), (69, false), (75, false), (81, false), (87, false)] else
  if i == 589 then [(64, false), (70, false), (76, false), (82, false), (88, false)] else
  if i == 590 then [(65, false), (71, false), (77, false), (83, false), (89, false)] else
  if i == 591 then [(66, false), (72, false), (78, false), (84, false), (90, false)] else
  []

noncomputable def databaseLLRLLLLRRR (i : Nat) : Clause :=
  if i == 592 then [(67, false), (73, false), (79, false), (85, false), (91, false)] else
  if i == 593 then [(68, false), (74, false), (80, false), (86, false), (92, false)] else
  if i == 594 then [(69, false), (75, false), (81, false), (87, false), (93, false)] else
  if i == 595 then [(70, false), (76, false), (82, false), (88, false), (94, false)] else
  if i == 596 then [(71, false), (77, false), (83, false), (89, false), (95, false)] else
  []

noncomputable def databaseLLRLLLLRR (i : Nat) : Clause :=
  if i < 592 then databaseLLRLLLLRRL i else databaseLLRLLLLRRR i

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  if i < 588 then databaseLLRLLLLRL i else databaseLLRLLLLRR i

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  if i < 579 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRLL (i : Nat) : Clause :=
  if i == 597 then [(72, false), (78, false), (84, false), (90, false), (96, false)] else
  if i == 598 then [(73, false), (79, false), (85, false), (91, false), (97, false)] else
  if i == 599 then [(74, false), (80, false), (86, false), (92, false), (98, false)] else
  if i == 600 then [(75, false), (81, false), (87, false), (93, false), (99, false)] else
  if i == 601 then [(76, false), (82, false), (88, false), (94, false), (100, false)] else
  if i == 602 then [(77, false), (83, false), (89, false), (95, false), (101, false)] else
  if i == 603 then [(78, false), (84, false), (90, false), (96, false), (102, false)] else
  if i == 604 then [(79, false), (85, false), (91, false), (97, false), (103, false)] else
  []

noncomputable def databaseLLRLLLRLRL (i : Nat) : Clause :=
  if i == 605 then [(80, false), (86, false), (92, false), (98, false), (104, false)] else
  if i == 606 then [(81, false), (87, false), (93, false), (99, false), (105, false)] else
  if i == 607 then [(82, false), (88, false), (94, false), (100, false), (106, false)] else
  if i == 608 then [(83, false), (89, false), (95, false), (101, false), (107, false)] else
  []

noncomputable def databaseLLRLLLRLRR (i : Nat) : Clause :=
  if i == 609 then [(84, false), (90, false), (96, false), (102, false), (108, false)] else
  if i == 610 then [(85, false), (91, false), (97, false), (103, false), (109, false)] else
  if i == 611 then [(86, false), (92, false), (98, false), (104, false), (110, false)] else
  if i == 612 then [(87, false), (93, false), (99, false), (105, false), (111, false)] else
  if i == 613 then [(88, false), (94, false), (100, false), (106, false), (112, false)] else
  []

noncomputable def databaseLLRLLLRLR (i : Nat) : Clause :=
  if i < 609 then databaseLLRLLLRLRL i else databaseLLRLLLRLRR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  if i < 605 then databaseLLRLLLRLL i else databaseLLRLLLRLR i

noncomputable def databaseLLRLLLRRLL (i : Nat) : Clause :=
  if i == 614 then [(89, false), (95, false), (101, false), (107, false), (113, false)] else
  if i == 615 then [(90, false), (96, false), (102, false), (108, false), (114, false)] else
  if i == 616 then [(91, false), (97, false), (103, false), (109, false), (115, false)] else
  if i == 617 then [(92, false), (98, false), (104, false), (110, false), (116, false)] else
  []

noncomputable def databaseLLRLLLRRLR (i : Nat) : Clause :=
  if i == 618 then [(0, false), (7, false), (14, false), (21, false), (28, false)] else
  if i == 619 then [(1, false), (8, false), (15, false), (22, false), (29, false)] else
  if i == 620 then [(2, false), (9, false), (16, false), (23, false), (30, false)] else
  if i == 621 then [(3, false), (10, false), (17, false), (24, false), (31, false)] else
  if i == 622 then [(4, false), (11, false), (18, false), (25, false), (32, false)] else
  []

noncomputable def databaseLLRLLLRRL (i : Nat) : Clause :=
  if i < 618 then databaseLLRLLLRRLL i else databaseLLRLLLRRLR i

noncomputable def databaseLLRLLLRRRL (i : Nat) : Clause :=
  if i == 623 then [(5, false), (12, false), (19, false), (26, false), (33, false)] else
  if i == 624 then [(6, false), (13, false), (20, false), (27, false), (34, false)] else
  if i == 625 then [(7, false), (14, false), (21, false), (28, false), (35, false)] else
  if i == 626 then [(8, false), (15, false), (22, false), (29, false), (36, false)] else
  []

noncomputable def databaseLLRLLLRRRR (i : Nat) : Clause :=
  if i == 627 then [(9, false), (16, false), (23, false), (30, false), (37, false)] else
  if i == 628 then [(10, false), (17, false), (24, false), (31, false), (38, false)] else
  if i == 629 then [(11, false), (18, false), (25, false), (32, false), (39, false)] else
  if i == 630 then [(12, false), (19, false), (26, false), (33, false), (40, false)] else
  if i == 631 then [(13, false), (20, false), (27, false), (34, false), (41, false)] else
  []

noncomputable def databaseLLRLLLRRR (i : Nat) : Clause :=
  if i < 627 then databaseLLRLLLRRRL i else databaseLLRLLLRRRR i

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  if i < 623 then databaseLLRLLLRRL i else databaseLLRLLLRRR i

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  if i < 614 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  if i < 597 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLLL (i : Nat) : Clause :=
  if i == 632 then [(14, false), (21, false), (28, false), (35, false), (42, false)] else
  if i == 633 then [(15, false), (22, false), (29, false), (36, false), (43, false)] else
  if i == 634 then [(16, false), (23, false), (30, false), (37, false), (44, false)] else
  if i == 635 then [(17, false), (24, false), (31, false), (38, false), (45, false)] else
  if i == 636 then [(18, false), (25, false), (32, false), (39, false), (46, false)] else
  if i == 637 then [(19, false), (26, false), (33, false), (40, false), (47, false)] else
  if i == 638 then [(20, false), (27, false), (34, false), (41, false), (48, false)] else
  if i == 639 then [(21, false), (28, false), (35, false), (42, false), (49, false)] else
  []

noncomputable def databaseLLRLLRLLRL (i : Nat) : Clause :=
  if i == 640 then [(22, false), (29, false), (36, false), (43, false), (50, false)] else
  if i == 641 then [(23, false), (30, false), (37, false), (44, false), (51, false)] else
  if i == 642 then [(24, false), (31, false), (38, false), (45, false), (52, false)] else
  if i == 643 then [(25, false), (32, false), (39, false), (46, false), (53, false)] else
  []

noncomputable def databaseLLRLLRLLRR (i : Nat) : Clause :=
  if i == 644 then [(26, false), (33, false), (40, false), (47, false), (54, false)] else
  if i == 645 then [(27, false), (34, false), (41, false), (48, false), (55, false)] else
  if i == 646 then [(28, false), (35, false), (42, false), (49, false), (56, false)] else
  if i == 647 then [(29, false), (36, false), (43, false), (50, false), (57, false)] else
  if i == 648 then [(30, false), (37, false), (44, false), (51, false), (58, false)] else
  []

noncomputable def databaseLLRLLRLLR (i : Nat) : Clause :=
  if i < 644 then databaseLLRLLRLLRL i else databaseLLRLLRLLRR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  if i < 640 then databaseLLRLLRLLL i else databaseLLRLLRLLR i

noncomputable def databaseLLRLLRLRLL (i : Nat) : Clause :=
  if i == 649 then [(31, false), (38, false), (45, false), (52, false), (59, false)] else
  if i == 650 then [(32, false), (39, false), (46, false), (53, false), (60, false)] else
  if i == 651 then [(33, false), (40, false), (47, false), (54, false), (61, false)] else
  if i == 652 then [(34, false), (41, false), (48, false), (55, false), (62, false)] else
  []

noncomputable def databaseLLRLLRLRLR (i : Nat) : Clause :=
  if i == 653 then [(35, false), (42, false), (49, false), (56, false), (63, false)] else
  if i == 654 then [(36, false), (43, false), (50, false), (57, false), (64, false)] else
  if i == 655 then [(37, false), (44, false), (51, false), (58, false), (65, false)] else
  if i == 656 then [(38, false), (45, false), (52, false), (59, false), (66, false)] else
  if i == 657 then [(39, false), (46, false), (53, false), (60, false), (67, false)] else
  []

noncomputable def databaseLLRLLRLRL (i : Nat) : Clause :=
  if i < 653 then databaseLLRLLRLRLL i else databaseLLRLLRLRLR i

noncomputable def databaseLLRLLRLRRL (i : Nat) : Clause :=
  if i == 658 then [(40, false), (47, false), (54, false), (61, false), (68, false)] else
  if i == 659 then [(41, false), (48, false), (55, false), (62, false), (69, false)] else
  if i == 660 then [(42, false), (49, false), (56, false), (63, false), (70, false)] else
  if i == 661 then [(43, false), (50, false), (57, false), (64, false), (71, false)] else
  []

noncomputable def databaseLLRLLRLRRR (i : Nat) : Clause :=
  if i == 662 then [(44, false), (51, false), (58, false), (65, false), (72, false)] else
  if i == 663 then [(45, false), (52, false), (59, false), (66, false), (73, false)] else
  if i == 664 then [(46, false), (53, false), (60, false), (67, false), (74, false)] else
  if i == 665 then [(47, false), (54, false), (61, false), (68, false), (75, false)] else
  if i == 666 then [(48, false), (55, false), (62, false), (69, false), (76, false)] else
  []

noncomputable def databaseLLRLLRLRR (i : Nat) : Clause :=
  if i < 662 then databaseLLRLLRLRRL i else databaseLLRLLRLRRR i

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  if i < 658 then databaseLLRLLRLRL i else databaseLLRLLRLRR i

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  if i < 649 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRLL (i : Nat) : Clause :=
  if i == 667 then [(49, false), (56, false), (63, false), (70, false), (77, false)] else
  if i == 668 then [(50, false), (57, false), (64, false), (71, false), (78, false)] else
  if i == 669 then [(51, false), (58, false), (65, false), (72, false), (79, false)] else
  if i == 670 then [(52, false), (59, false), (66, false), (73, false), (80, false)] else
  if i == 671 then [(53, false), (60, false), (67, false), (74, false), (81, false)] else
  if i == 672 then [(54, false), (61, false), (68, false), (75, false), (82, false)] else
  if i == 673 then [(55, false), (62, false), (69, false), (76, false), (83, false)] else
  if i == 674 then [(56, false), (63, false), (70, false), (77, false), (84, false)] else
  []

noncomputable def databaseLLRLLRRLRL (i : Nat) : Clause :=
  if i == 675 then [(57, false), (64, false), (71, false), (78, false), (85, false)] else
  if i == 676 then [(58, false), (65, false), (72, false), (79, false), (86, false)] else
  if i == 677 then [(59, false), (66, false), (73, false), (80, false), (87, false)] else
  if i == 678 then [(60, false), (67, false), (74, false), (81, false), (88, false)] else
  []

noncomputable def databaseLLRLLRRLRR (i : Nat) : Clause :=
  if i == 679 then [(61, false), (68, false), (75, false), (82, false), (89, false)] else
  if i == 680 then [(62, false), (69, false), (76, false), (83, false), (90, false)] else
  if i == 681 then [(63, false), (70, false), (77, false), (84, false), (91, false)] else
  if i == 682 then [(64, false), (71, false), (78, false), (85, false), (92, false)] else
  if i == 683 then [(65, false), (72, false), (79, false), (86, false), (93, false)] else
  []

noncomputable def databaseLLRLLRRLR (i : Nat) : Clause :=
  if i < 679 then databaseLLRLLRRLRL i else databaseLLRLLRRLRR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  if i < 675 then databaseLLRLLRRLL i else databaseLLRLLRRLR i

noncomputable def databaseLLRLLRRRLL (i : Nat) : Clause :=
  if i == 684 then [(66, false), (73, false), (80, false), (87, false), (94, false)] else
  if i == 685 then [(67, false), (74, false), (81, false), (88, false), (95, false)] else
  if i == 686 then [(68, false), (75, false), (82, false), (89, false), (96, false)] else
  if i == 687 then [(69, false), (76, false), (83, false), (90, false), (97, false)] else
  []

noncomputable def databaseLLRLLRRRLR (i : Nat) : Clause :=
  if i == 688 then [(70, false), (77, false), (84, false), (91, false), (98, false)] else
  if i == 689 then [(71, false), (78, false), (85, false), (92, false), (99, false)] else
  if i == 690 then [(72, false), (79, false), (86, false), (93, false), (100, false)] else
  if i == 691 then [(73, false), (80, false), (87, false), (94, false), (101, false)] else
  if i == 692 then [(74, false), (81, false), (88, false), (95, false), (102, false)] else
  []

noncomputable def databaseLLRLLRRRL (i : Nat) : Clause :=
  if i < 688 then databaseLLRLLRRRLL i else databaseLLRLLRRRLR i

noncomputable def databaseLLRLLRRRRL (i : Nat) : Clause :=
  if i == 693 then [(75, false), (82, false), (89, false), (96, false), (103, false)] else
  if i == 694 then [(76, false), (83, false), (90, false), (97, false), (104, false)] else
  if i == 695 then [(77, false), (84, false), (91, false), (98, false), (105, false)] else
  if i == 696 then [(78, false), (85, false), (92, false), (99, false), (106, false)] else
  []

noncomputable def databaseLLRLLRRRRR (i : Nat) : Clause :=
  if i == 697 then [(79, false), (86, false), (93, false), (100, false), (107, false)] else
  if i == 698 then [(80, false), (87, false), (94, false), (101, false), (108, false)] else
  if i == 699 then [(81, false), (88, false), (95, false), (102, false), (109, false)] else
  if i == 700 then [(82, false), (89, false), (96, false), (103, false), (110, false)] else
  if i == 701 then [(83, false), (90, false), (97, false), (104, false), (111, false)] else
  []

noncomputable def databaseLLRLLRRRR (i : Nat) : Clause :=
  if i < 697 then databaseLLRLLRRRRL i else databaseLLRLLRRRRR i

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  if i < 693 then databaseLLRLLRRRL i else databaseLLRLLRRRR i

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  if i < 684 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  if i < 667 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  if i < 632 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLLL (i : Nat) : Clause :=
  if i == 702 then [(84, false), (91, false), (98, false), (105, false), (112, false)] else
  if i == 703 then [(85, false), (92, false), (99, false), (106, false), (113, false)] else
  if i == 704 then [(86, false), (93, false), (100, false), (107, false), (114, false)] else
  if i == 705 then [(87, false), (94, false), (101, false), (108, false), (115, false)] else
  if i == 706 then [(88, false), (95, false), (102, false), (109, false), (116, false)] else
  if i == 707 then [(0, false), (8, false), (16, false), (24, false), (32, false)] else
  if i == 708 then [(1, false), (9, false), (17, false), (25, false), (33, false)] else
  if i == 709 then [(2, false), (10, false), (18, false), (26, false), (34, false)] else
  []

noncomputable def databaseLLRLRLLLRL (i : Nat) : Clause :=
  if i == 710 then [(3, false), (11, false), (19, false), (27, false), (35, false)] else
  if i == 711 then [(4, false), (12, false), (20, false), (28, false), (36, false)] else
  if i == 712 then [(5, false), (13, false), (21, false), (29, false), (37, false)] else
  if i == 713 then [(6, false), (14, false), (22, false), (30, false), (38, false)] else
  []

noncomputable def databaseLLRLRLLLRR (i : Nat) : Clause :=
  if i == 714 then [(7, false), (15, false), (23, false), (31, false), (39, false)] else
  if i == 715 then [(8, false), (16, false), (24, false), (32, false), (40, false)] else
  if i == 716 then [(9, false), (17, false), (25, false), (33, false), (41, false)] else
  if i == 717 then [(10, false), (18, false), (26, false), (34, false), (42, false)] else
  if i == 718 then [(11, false), (19, false), (27, false), (35, false), (43, false)] else
  []

noncomputable def databaseLLRLRLLLR (i : Nat) : Clause :=
  if i < 714 then databaseLLRLRLLLRL i else databaseLLRLRLLLRR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  if i < 710 then databaseLLRLRLLLL i else databaseLLRLRLLLR i

noncomputable def databaseLLRLRLLRLL (i : Nat) : Clause :=
  if i == 719 then [(12, false), (20, false), (28, false), (36, false), (44, false)] else
  if i == 720 then [(13, false), (21, false), (29, false), (37, false), (45, false)] else
  if i == 721 then [(14, false), (22, false), (30, false), (38, false), (46, false)] else
  if i == 722 then [(15, false), (23, false), (31, false), (39, false), (47, false)] else
  []

noncomputable def databaseLLRLRLLRLR (i : Nat) : Clause :=
  if i == 723 then [(16, false), (24, false), (32, false), (40, false), (48, false)] else
  if i == 724 then [(17, false), (25, false), (33, false), (41, false), (49, false)] else
  if i == 725 then [(18, false), (26, false), (34, false), (42, false), (50, false)] else
  if i == 726 then [(19, false), (27, false), (35, false), (43, false), (51, false)] else
  if i == 727 then [(20, false), (28, false), (36, false), (44, false), (52, false)] else
  []

noncomputable def databaseLLRLRLLRL (i : Nat) : Clause :=
  if i < 723 then databaseLLRLRLLRLL i else databaseLLRLRLLRLR i

noncomputable def databaseLLRLRLLRRL (i : Nat) : Clause :=
  if i == 728 then [(21, false), (29, false), (37, false), (45, false), (53, false)] else
  if i == 729 then [(22, false), (30, false), (38, false), (46, false), (54, false)] else
  if i == 730 then [(23, false), (31, false), (39, false), (47, false), (55, false)] else
  if i == 731 then [(24, false), (32, false), (40, false), (48, false), (56, false)] else
  []

noncomputable def databaseLLRLRLLRRR (i : Nat) : Clause :=
  if i == 732 then [(25, false), (33, false), (41, false), (49, false), (57, false)] else
  if i == 733 then [(26, false), (34, false), (42, false), (50, false), (58, false)] else
  if i == 734 then [(27, false), (35, false), (43, false), (51, false), (59, false)] else
  if i == 735 then [(28, false), (36, false), (44, false), (52, false), (60, false)] else
  if i == 736 then [(29, false), (37, false), (45, false), (53, false), (61, false)] else
  []

noncomputable def databaseLLRLRLLRR (i : Nat) : Clause :=
  if i < 732 then databaseLLRLRLLRRL i else databaseLLRLRLLRRR i

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  if i < 728 then databaseLLRLRLLRL i else databaseLLRLRLLRR i

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  if i < 719 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRLL (i : Nat) : Clause :=
  if i == 737 then [(30, false), (38, false), (46, false), (54, false), (62, false)] else
  if i == 738 then [(31, false), (39, false), (47, false), (55, false), (63, false)] else
  if i == 739 then [(32, false), (40, false), (48, false), (56, false), (64, false)] else
  if i == 740 then [(33, false), (41, false), (49, false), (57, false), (65, false)] else
  if i == 741 then [(34, false), (42, false), (50, false), (58, false), (66, false)] else
  if i == 742 then [(35, false), (43, false), (51, false), (59, false), (67, false)] else
  if i == 743 then [(36, false), (44, false), (52, false), (60, false), (68, false)] else
  if i == 744 then [(37, false), (45, false), (53, false), (61, false), (69, false)] else
  []

noncomputable def databaseLLRLRLRLRL (i : Nat) : Clause :=
  if i == 745 then [(38, false), (46, false), (54, false), (62, false), (70, false)] else
  if i == 746 then [(39, false), (47, false), (55, false), (63, false), (71, false)] else
  if i == 747 then [(40, false), (48, false), (56, false), (64, false), (72, false)] else
  if i == 748 then [(41, false), (49, false), (57, false), (65, false), (73, false)] else
  []

noncomputable def databaseLLRLRLRLRR (i : Nat) : Clause :=
  if i == 749 then [(42, false), (50, false), (58, false), (66, false), (74, false)] else
  if i == 750 then [(43, false), (51, false), (59, false), (67, false), (75, false)] else
  if i == 751 then [(44, false), (52, false), (60, false), (68, false), (76, false)] else
  if i == 752 then [(45, false), (53, false), (61, false), (69, false), (77, false)] else
  if i == 753 then [(46, false), (54, false), (62, false), (70, false), (78, false)] else
  []

noncomputable def databaseLLRLRLRLR (i : Nat) : Clause :=
  if i < 749 then databaseLLRLRLRLRL i else databaseLLRLRLRLRR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  if i < 745 then databaseLLRLRLRLL i else databaseLLRLRLRLR i

noncomputable def databaseLLRLRLRRLL (i : Nat) : Clause :=
  if i == 754 then [(47, false), (55, false), (63, false), (71, false), (79, false)] else
  if i == 755 then [(48, false), (56, false), (64, false), (72, false), (80, false)] else
  if i == 756 then [(49, false), (57, false), (65, false), (73, false), (81, false)] else
  if i == 757 then [(50, false), (58, false), (66, false), (74, false), (82, false)] else
  []

noncomputable def databaseLLRLRLRRLR (i : Nat) : Clause :=
  if i == 758 then [(51, false), (59, false), (67, false), (75, false), (83, false)] else
  if i == 759 then [(52, false), (60, false), (68, false), (76, false), (84, false)] else
  if i == 760 then [(53, false), (61, false), (69, false), (77, false), (85, false)] else
  if i == 761 then [(54, false), (62, false), (70, false), (78, false), (86, false)] else
  if i == 762 then [(55, false), (63, false), (71, false), (79, false), (87, false)] else
  []

noncomputable def databaseLLRLRLRRL (i : Nat) : Clause :=
  if i < 758 then databaseLLRLRLRRLL i else databaseLLRLRLRRLR i

noncomputable def databaseLLRLRLRRRL (i : Nat) : Clause :=
  if i == 763 then [(56, false), (64, false), (72, false), (80, false), (88, false)] else
  if i == 764 then [(57, false), (65, false), (73, false), (81, false), (89, false)] else
  if i == 765 then [(58, false), (66, false), (74, false), (82, false), (90, false)] else
  if i == 766 then [(59, false), (67, false), (75, false), (83, false), (91, false)] else
  []

noncomputable def databaseLLRLRLRRRR (i : Nat) : Clause :=
  if i == 767 then [(60, false), (68, false), (76, false), (84, false), (92, false)] else
  if i == 768 then [(61, false), (69, false), (77, false), (85, false), (93, false)] else
  if i == 769 then [(62, false), (70, false), (78, false), (86, false), (94, false)] else
  if i == 770 then [(63, false), (71, false), (79, false), (87, false), (95, false)] else
  if i == 771 then [(64, false), (72, false), (80, false), (88, false), (96, false)] else
  []

noncomputable def databaseLLRLRLRRR (i : Nat) : Clause :=
  if i < 767 then databaseLLRLRLRRRL i else databaseLLRLRLRRRR i

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  if i < 763 then databaseLLRLRLRRL i else databaseLLRLRLRRR i

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  if i < 754 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  if i < 737 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLLL (i : Nat) : Clause :=
  if i == 772 then [(65, false), (73, false), (81, false), (89, false), (97, false)] else
  if i == 773 then [(66, false), (74, false), (82, false), (90, false), (98, false)] else
  if i == 774 then [(67, false), (75, false), (83, false), (91, false), (99, false)] else
  if i == 775 then [(68, false), (76, false), (84, false), (92, false), (100, false)] else
  if i == 776 then [(69, false), (77, false), (85, false), (93, false), (101, false)] else
  if i == 777 then [(70, false), (78, false), (86, false), (94, false), (102, false)] else
  if i == 778 then [(71, false), (79, false), (87, false), (95, false), (103, false)] else
  if i == 779 then [(72, false), (80, false), (88, false), (96, false), (104, false)] else
  []

noncomputable def databaseLLRLRRLLRL (i : Nat) : Clause :=
  if i == 780 then [(73, false), (81, false), (89, false), (97, false), (105, false)] else
  if i == 781 then [(74, false), (82, false), (90, false), (98, false), (106, false)] else
  if i == 782 then [(75, false), (83, false), (91, false), (99, false), (107, false)] else
  if i == 783 then [(76, false), (84, false), (92, false), (100, false), (108, false)] else
  []

noncomputable def databaseLLRLRRLLRR (i : Nat) : Clause :=
  if i == 784 then [(77, false), (85, false), (93, false), (101, false), (109, false)] else
  if i == 785 then [(78, false), (86, false), (94, false), (102, false), (110, false)] else
  if i == 786 then [(79, false), (87, false), (95, false), (103, false), (111, false)] else
  if i == 787 then [(80, false), (88, false), (96, false), (104, false), (112, false)] else
  if i == 788 then [(81, false), (89, false), (97, false), (105, false), (113, false)] else
  []

noncomputable def databaseLLRLRRLLR (i : Nat) : Clause :=
  if i < 784 then databaseLLRLRRLLRL i else databaseLLRLRRLLRR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  if i < 780 then databaseLLRLRRLLL i else databaseLLRLRRLLR i

noncomputable def databaseLLRLRRLRLL (i : Nat) : Clause :=
  if i == 789 then [(82, false), (90, false), (98, false), (106, false), (114, false)] else
  if i == 790 then [(83, false), (91, false), (99, false), (107, false), (115, false)] else
  if i == 791 then [(84, false), (92, false), (100, false), (108, false), (116, false)] else
  if i == 792 then [(0, false), (9, false), (18, false), (27, false), (36, false)] else
  []

noncomputable def databaseLLRLRRLRLR (i : Nat) : Clause :=
  if i == 793 then [(1, false), (10, false), (19, false), (28, false), (37, false)] else
  if i == 794 then [(2, false), (11, false), (20, false), (29, false), (38, false)] else
  if i == 795 then [(3, false), (12, false), (21, false), (30, false), (39, false)] else
  if i == 796 then [(4, false), (13, false), (22, false), (31, false), (40, false)] else
  if i == 797 then [(5, false), (14, false), (23, false), (32, false), (41, false)] else
  []

noncomputable def databaseLLRLRRLRL (i : Nat) : Clause :=
  if i < 793 then databaseLLRLRRLRLL i else databaseLLRLRRLRLR i

noncomputable def databaseLLRLRRLRRL (i : Nat) : Clause :=
  if i == 798 then [(6, false), (15, false), (24, false), (33, false), (42, false)] else
  if i == 799 then [(7, false), (16, false), (25, false), (34, false), (43, false)] else
  if i == 800 then [(8, false), (17, false), (26, false), (35, false), (44, false)] else
  if i == 801 then [(9, false), (18, false), (27, false), (36, false), (45, false)] else
  []

noncomputable def databaseLLRLRRLRRR (i : Nat) : Clause :=
  if i == 802 then [(10, false), (19, false), (28, false), (37, false), (46, false)] else
  if i == 803 then [(11, false), (20, false), (29, false), (38, false), (47, false)] else
  if i == 804 then [(12, false), (21, false), (30, false), (39, false), (48, false)] else
  if i == 805 then [(13, false), (22, false), (31, false), (40, false), (49, false)] else
  if i == 806 then [(14, false), (23, false), (32, false), (41, false), (50, false)] else
  []

noncomputable def databaseLLRLRRLRR (i : Nat) : Clause :=
  if i < 802 then databaseLLRLRRLRRL i else databaseLLRLRRLRRR i

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  if i < 798 then databaseLLRLRRLRL i else databaseLLRLRRLRR i

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  if i < 789 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRLLL (i : Nat) : Clause :=
  if i == 807 then [(15, false), (24, false), (33, false), (42, false), (51, false)] else
  if i == 808 then [(16, false), (25, false), (34, false), (43, false), (52, false)] else
  if i == 809 then [(17, false), (26, false), (35, false), (44, false), (53, false)] else
  if i == 810 then [(18, false), (27, false), (36, false), (45, false), (54, false)] else
  []

noncomputable def databaseLLRLRRRLLR (i : Nat) : Clause :=
  if i == 811 then [(19, false), (28, false), (37, false), (46, false), (55, false)] else
  if i == 812 then [(20, false), (29, false), (38, false), (47, false), (56, false)] else
  if i == 813 then [(21, false), (30, false), (39, false), (48, false), (57, false)] else
  if i == 814 then [(22, false), (31, false), (40, false), (49, false), (58, false)] else
  if i == 815 then [(23, false), (32, false), (41, false), (50, false), (59, false)] else
  []

noncomputable def databaseLLRLRRRLL (i : Nat) : Clause :=
  if i < 811 then databaseLLRLRRRLLL i else databaseLLRLRRRLLR i

noncomputable def databaseLLRLRRRLRL (i : Nat) : Clause :=
  if i == 816 then [(24, false), (33, false), (42, false), (51, false), (60, false)] else
  if i == 817 then [(25, false), (34, false), (43, false), (52, false), (61, false)] else
  if i == 818 then [(26, false), (35, false), (44, false), (53, false), (62, false)] else
  if i == 819 then [(27, false), (36, false), (45, false), (54, false), (63, false)] else
  []

noncomputable def databaseLLRLRRRLRR (i : Nat) : Clause :=
  if i == 820 then [(28, false), (37, false), (46, false), (55, false), (64, false)] else
  if i == 821 then [(29, false), (38, false), (47, false), (56, false), (65, false)] else
  if i == 822 then [(30, false), (39, false), (48, false), (57, false), (66, false)] else
  if i == 823 then [(31, false), (40, false), (49, false), (58, false), (67, false)] else
  if i == 824 then [(32, false), (41, false), (50, false), (59, false), (68, false)] else
  []

noncomputable def databaseLLRLRRRLR (i : Nat) : Clause :=
  if i < 820 then databaseLLRLRRRLRL i else databaseLLRLRRRLRR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  if i < 816 then databaseLLRLRRRLL i else databaseLLRLRRRLR i

noncomputable def databaseLLRLRRRRLL (i : Nat) : Clause :=
  if i == 825 then [(33, false), (42, false), (51, false), (60, false), (69, false)] else
  if i == 826 then [(34, false), (43, false), (52, false), (61, false), (70, false)] else
  if i == 827 then [(35, false), (44, false), (53, false), (62, false), (71, false)] else
  if i == 828 then [(36, false), (45, false), (54, false), (63, false), (72, false)] else
  []

noncomputable def databaseLLRLRRRRLR (i : Nat) : Clause :=
  if i == 829 then [(37, false), (46, false), (55, false), (64, false), (73, false)] else
  if i == 830 then [(38, false), (47, false), (56, false), (65, false), (74, false)] else
  if i == 831 then [(39, false), (48, false), (57, false), (66, false), (75, false)] else
  if i == 832 then [(40, false), (49, false), (58, false), (67, false), (76, false)] else
  if i == 833 then [(41, false), (50, false), (59, false), (68, false), (77, false)] else
  []

noncomputable def databaseLLRLRRRRL (i : Nat) : Clause :=
  if i < 829 then databaseLLRLRRRRLL i else databaseLLRLRRRRLR i

noncomputable def databaseLLRLRRRRRL (i : Nat) : Clause :=
  if i == 834 then [(42, false), (51, false), (60, false), (69, false), (78, false)] else
  if i == 835 then [(43, false), (52, false), (61, false), (70, false), (79, false)] else
  if i == 836 then [(44, false), (53, false), (62, false), (71, false), (80, false)] else
  if i == 837 then [(45, false), (54, false), (63, false), (72, false), (81, false)] else
  []

noncomputable def databaseLLRLRRRRRR (i : Nat) : Clause :=
  if i == 838 then [(46, false), (55, false), (64, false), (73, false), (82, false)] else
  if i == 839 then [(47, false), (56, false), (65, false), (74, false), (83, false)] else
  if i == 840 then [(48, false), (57, false), (66, false), (75, false), (84, false)] else
  if i == 841 then [(49, false), (58, false), (67, false), (76, false), (85, false)] else
  if i == 842 then [(50, false), (59, false), (68, false), (77, false), (86, false)] else
  []

noncomputable def databaseLLRLRRRRR (i : Nat) : Clause :=
  if i < 838 then databaseLLRLRRRRRL i else databaseLLRLRRRRRR i

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  if i < 834 then databaseLLRLRRRRL i else databaseLLRLRRRRR i

noncomputable def databaseLLRLRRR (i : Nat) : Clause :=
  if i < 825 then databaseLLRLRRRL i else databaseLLRLRRRR i

noncomputable def databaseLLRLRR (i : Nat) : Clause :=
  if i < 807 then databaseLLRLRRL i else databaseLLRLRRR i

noncomputable def databaseLLRLR (i : Nat) : Clause :=
  if i < 772 then databaseLLRLRL i else databaseLLRLRR i

noncomputable def databaseLLRL (i : Nat) : Clause :=
  if i < 702 then databaseLLRLL i else databaseLLRLR i

noncomputable def databaseLLRRLLLLL (i : Nat) : Clause :=
  if i == 843 then [(51, false), (60, false), (69, false), (78, false), (87, false)] else
  if i == 844 then [(52, false), (61, false), (70, false), (79, false), (88, false)] else
  if i == 845 then [(53, false), (62, false), (71, false), (80, false), (89, false)] else
  if i == 846 then [(54, false), (63, false), (72, false), (81, false), (90, false)] else
  if i == 847 then [(55, false), (64, false), (73, false), (82, false), (91, false)] else
  if i == 848 then [(56, false), (65, false), (74, false), (83, false), (92, false)] else
  if i == 849 then [(57, false), (66, false), (75, false), (84, false), (93, false)] else
  if i == 850 then [(58, false), (67, false), (76, false), (85, false), (94, false)] else
  []

noncomputable def databaseLLRRLLLLRL (i : Nat) : Clause :=
  if i == 851 then [(59, false), (68, false), (77, false), (86, false), (95, false)] else
  if i == 852 then [(60, false), (69, false), (78, false), (87, false), (96, false)] else
  if i == 853 then [(61, false), (70, false), (79, false), (88, false), (97, false)] else
  if i == 854 then [(62, false), (71, false), (80, false), (89, false), (98, false)] else
  []

noncomputable def databaseLLRRLLLLRR (i : Nat) : Clause :=
  if i == 855 then [(63, false), (72, false), (81, false), (90, false), (99, false)] else
  if i == 856 then [(64, false), (73, false), (82, false), (91, false), (100, false)] else
  if i == 857 then [(65, false), (74, false), (83, false), (92, false), (101, false)] else
  if i == 858 then [(66, false), (75, false), (84, false), (93, false), (102, false)] else
  if i == 859 then [(67, false), (76, false), (85, false), (94, false), (103, false)] else
  []

noncomputable def databaseLLRRLLLLR (i : Nat) : Clause :=
  if i < 855 then databaseLLRRLLLLRL i else databaseLLRRLLLLRR i

noncomputable def databaseLLRRLLLL (i : Nat) : Clause :=
  if i < 851 then databaseLLRRLLLLL i else databaseLLRRLLLLR i

noncomputable def databaseLLRRLLLRLL (i : Nat) : Clause :=
  if i == 860 then [(68, false), (77, false), (86, false), (95, false), (104, false)] else
  if i == 861 then [(69, false), (78, false), (87, false), (96, false), (105, false)] else
  if i == 862 then [(70, false), (79, false), (88, false), (97, false), (106, false)] else
  if i == 863 then [(71, false), (80, false), (89, false), (98, false), (107, false)] else
  []

noncomputable def databaseLLRRLLLRLR (i : Nat) : Clause :=
  if i == 864 then [(72, false), (81, false), (90, false), (99, false), (108, false)] else
  if i == 865 then [(73, false), (82, false), (91, false), (100, false), (109, false)] else
  if i == 866 then [(74, false), (83, false), (92, false), (101, false), (110, false)] else
  if i == 867 then [(75, false), (84, false), (93, false), (102, false), (111, false)] else
  if i == 868 then [(76, false), (85, false), (94, false), (103, false), (112, false)] else
  []

noncomputable def databaseLLRRLLLRL (i : Nat) : Clause :=
  if i < 864 then databaseLLRRLLLRLL i else databaseLLRRLLLRLR i

noncomputable def databaseLLRRLLLRRL (i : Nat) : Clause :=
  if i == 869 then [(77, false), (86, false), (95, false), (104, false), (113, false)] else
  if i == 870 then [(78, false), (87, false), (96, false), (105, false), (114, false)] else
  if i == 871 then [(79, false), (88, false), (97, false), (106, false), (115, false)] else
  if i == 872 then [(80, false), (89, false), (98, false), (107, false), (116, false)] else
  []

noncomputable def databaseLLRRLLLRRR (i : Nat) : Clause :=
  if i == 873 then [(0, false), (10, false), (20, false), (30, false), (40, false)] else
  if i == 874 then [(1, false), (11, false), (21, false), (31, false), (41, false)] else
  if i == 875 then [(2, false), (12, false), (22, false), (32, false), (42, false)] else
  if i == 876 then [(3, false), (13, false), (23, false), (33, false), (43, false)] else
  if i == 877 then [(4, false), (14, false), (24, false), (34, false), (44, false)] else
  []

noncomputable def databaseLLRRLLLRR (i : Nat) : Clause :=
  if i < 873 then databaseLLRRLLLRRL i else databaseLLRRLLLRRR i

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  if i < 869 then databaseLLRRLLLRL i else databaseLLRRLLLRR i

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  if i < 860 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRLL (i : Nat) : Clause :=
  if i == 878 then [(5, false), (15, false), (25, false), (35, false), (45, false)] else
  if i == 879 then [(6, false), (16, false), (26, false), (36, false), (46, false)] else
  if i == 880 then [(7, false), (17, false), (27, false), (37, false), (47, false)] else
  if i == 881 then [(8, false), (18, false), (28, false), (38, false), (48, false)] else
  if i == 882 then [(9, false), (19, false), (29, false), (39, false), (49, false)] else
  if i == 883 then [(10, false), (20, false), (30, false), (40, false), (50, false)] else
  if i == 884 then [(11, false), (21, false), (31, false), (41, false), (51, false)] else
  if i == 885 then [(12, false), (22, false), (32, false), (42, false), (52, false)] else
  []

noncomputable def databaseLLRRLLRLRL (i : Nat) : Clause :=
  if i == 886 then [(13, false), (23, false), (33, false), (43, false), (53, false)] else
  if i == 887 then [(14, false), (24, false), (34, false), (44, false), (54, false)] else
  if i == 888 then [(15, false), (25, false), (35, false), (45, false), (55, false)] else
  if i == 889 then [(16, false), (26, false), (36, false), (46, false), (56, false)] else
  []

noncomputable def databaseLLRRLLRLRR (i : Nat) : Clause :=
  if i == 890 then [(17, false), (27, false), (37, false), (47, false), (57, false)] else
  if i == 891 then [(18, false), (28, false), (38, false), (48, false), (58, false)] else
  if i == 892 then [(19, false), (29, false), (39, false), (49, false), (59, false)] else
  if i == 893 then [(20, false), (30, false), (40, false), (50, false), (60, false)] else
  if i == 894 then [(21, false), (31, false), (41, false), (51, false), (61, false)] else
  []

noncomputable def databaseLLRRLLRLR (i : Nat) : Clause :=
  if i < 890 then databaseLLRRLLRLRL i else databaseLLRRLLRLRR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  if i < 886 then databaseLLRRLLRLL i else databaseLLRRLLRLR i

noncomputable def databaseLLRRLLRRLL (i : Nat) : Clause :=
  if i == 895 then [(22, false), (32, false), (42, false), (52, false), (62, false)] else
  if i == 896 then [(23, false), (33, false), (43, false), (53, false), (63, false)] else
  if i == 897 then [(24, false), (34, false), (44, false), (54, false), (64, false)] else
  if i == 898 then [(25, false), (35, false), (45, false), (55, false), (65, false)] else
  []

noncomputable def databaseLLRRLLRRLR (i : Nat) : Clause :=
  if i == 899 then [(26, false), (36, false), (46, false), (56, false), (66, false)] else
  if i == 900 then [(27, false), (37, false), (47, false), (57, false), (67, false)] else
  if i == 901 then [(28, false), (38, false), (48, false), (58, false), (68, false)] else
  if i == 902 then [(29, false), (39, false), (49, false), (59, false), (69, false)] else
  if i == 903 then [(30, false), (40, false), (50, false), (60, false), (70, false)] else
  []

noncomputable def databaseLLRRLLRRL (i : Nat) : Clause :=
  if i < 899 then databaseLLRRLLRRLL i else databaseLLRRLLRRLR i

noncomputable def databaseLLRRLLRRRL (i : Nat) : Clause :=
  if i == 904 then [(31, false), (41, false), (51, false), (61, false), (71, false)] else
  if i == 905 then [(32, false), (42, false), (52, false), (62, false), (72, false)] else
  if i == 906 then [(33, false), (43, false), (53, false), (63, false), (73, false)] else
  if i == 907 then [(34, false), (44, false), (54, false), (64, false), (74, false)] else
  []

noncomputable def databaseLLRRLLRRRR (i : Nat) : Clause :=
  if i == 908 then [(35, false), (45, false), (55, false), (65, false), (75, false)] else
  if i == 909 then [(36, false), (46, false), (56, false), (66, false), (76, false)] else
  if i == 910 then [(37, false), (47, false), (57, false), (67, false), (77, false)] else
  if i == 911 then [(38, false), (48, false), (58, false), (68, false), (78, false)] else
  if i == 912 then [(39, false), (49, false), (59, false), (69, false), (79, false)] else
  []

noncomputable def databaseLLRRLLRRR (i : Nat) : Clause :=
  if i < 908 then databaseLLRRLLRRRL i else databaseLLRRLLRRRR i

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  if i < 904 then databaseLLRRLLRRL i else databaseLLRRLLRRR i

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  if i < 895 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  if i < 878 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLLL (i : Nat) : Clause :=
  if i == 913 then [(40, false), (50, false), (60, false), (70, false), (80, false)] else
  if i == 914 then [(41, false), (51, false), (61, false), (71, false), (81, false)] else
  if i == 915 then [(42, false), (52, false), (62, false), (72, false), (82, false)] else
  if i == 916 then [(43, false), (53, false), (63, false), (73, false), (83, false)] else
  if i == 917 then [(44, false), (54, false), (64, false), (74, false), (84, false)] else
  if i == 918 then [(45, false), (55, false), (65, false), (75, false), (85, false)] else
  if i == 919 then [(46, false), (56, false), (66, false), (76, false), (86, false)] else
  if i == 920 then [(47, false), (57, false), (67, false), (77, false), (87, false)] else
  []

noncomputable def databaseLLRRLRLLRL (i : Nat) : Clause :=
  if i == 921 then [(48, false), (58, false), (68, false), (78, false), (88, false)] else
  if i == 922 then [(49, false), (59, false), (69, false), (79, false), (89, false)] else
  if i == 923 then [(50, false), (60, false), (70, false), (80, false), (90, false)] else
  if i == 924 then [(51, false), (61, false), (71, false), (81, false), (91, false)] else
  []

noncomputable def databaseLLRRLRLLRR (i : Nat) : Clause :=
  if i == 925 then [(52, false), (62, false), (72, false), (82, false), (92, false)] else
  if i == 926 then [(53, false), (63, false), (73, false), (83, false), (93, false)] else
  if i == 927 then [(54, false), (64, false), (74, false), (84, false), (94, false)] else
  if i == 928 then [(55, false), (65, false), (75, false), (85, false), (95, false)] else
  if i == 929 then [(56, false), (66, false), (76, false), (86, false), (96, false)] else
  []

noncomputable def databaseLLRRLRLLR (i : Nat) : Clause :=
  if i < 925 then databaseLLRRLRLLRL i else databaseLLRRLRLLRR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  if i < 921 then databaseLLRRLRLLL i else databaseLLRRLRLLR i

noncomputable def databaseLLRRLRLRLL (i : Nat) : Clause :=
  if i == 930 then [(57, false), (67, false), (77, false), (87, false), (97, false)] else
  if i == 931 then [(58, false), (68, false), (78, false), (88, false), (98, false)] else
  if i == 932 then [(59, false), (69, false), (79, false), (89, false), (99, false)] else
  if i == 933 then [(60, false), (70, false), (80, false), (90, false), (100, false)] else
  []

noncomputable def databaseLLRRLRLRLR (i : Nat) : Clause :=
  if i == 934 then [(61, false), (71, false), (81, false), (91, false), (101, false)] else
  if i == 935 then [(62, false), (72, false), (82, false), (92, false), (102, false)] else
  if i == 936 then [(63, false), (73, false), (83, false), (93, false), (103, false)] else
  if i == 937 then [(64, false), (74, false), (84, false), (94, false), (104, false)] else
  if i == 938 then [(65, false), (75, false), (85, false), (95, false), (105, false)] else
  []

noncomputable def databaseLLRRLRLRL (i : Nat) : Clause :=
  if i < 934 then databaseLLRRLRLRLL i else databaseLLRRLRLRLR i

noncomputable def databaseLLRRLRLRRL (i : Nat) : Clause :=
  if i == 939 then [(66, false), (76, false), (86, false), (96, false), (106, false)] else
  if i == 940 then [(67, false), (77, false), (87, false), (97, false), (107, false)] else
  if i == 941 then [(68, false), (78, false), (88, false), (98, false), (108, false)] else
  if i == 942 then [(69, false), (79, false), (89, false), (99, false), (109, false)] else
  []

noncomputable def databaseLLRRLRLRRR (i : Nat) : Clause :=
  if i == 943 then [(70, false), (80, false), (90, false), (100, false), (110, false)] else
  if i == 944 then [(71, false), (81, false), (91, false), (101, false), (111, false)] else
  if i == 945 then [(72, false), (82, false), (92, false), (102, false), (112, false)] else
  if i == 946 then [(73, false), (83, false), (93, false), (103, false), (113, false)] else
  if i == 947 then [(74, false), (84, false), (94, false), (104, false), (114, false)] else
  []

noncomputable def databaseLLRRLRLRR (i : Nat) : Clause :=
  if i < 943 then databaseLLRRLRLRRL i else databaseLLRRLRLRRR i

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  if i < 939 then databaseLLRRLRLRL i else databaseLLRRLRLRR i

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  if i < 930 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRLLL (i : Nat) : Clause :=
  if i == 948 then [(75, false), (85, false), (95, false), (105, false), (115, false)] else
  if i == 949 then [(76, false), (86, false), (96, false), (106, false), (116, false)] else
  if i == 950 then [(0, false), (11, false), (22, false), (33, false), (44, false)] else
  if i == 951 then [(1, false), (12, false), (23, false), (34, false), (45, false)] else
  []

noncomputable def databaseLLRRLRRLLR (i : Nat) : Clause :=
  if i == 952 then [(2, false), (13, false), (24, false), (35, false), (46, false)] else
  if i == 953 then [(3, false), (14, false), (25, false), (36, false), (47, false)] else
  if i == 954 then [(4, false), (15, false), (26, false), (37, false), (48, false)] else
  if i == 955 then [(5, false), (16, false), (27, false), (38, false), (49, false)] else
  if i == 956 then [(6, false), (17, false), (28, false), (39, false), (50, false)] else
  []

noncomputable def databaseLLRRLRRLL (i : Nat) : Clause :=
  if i < 952 then databaseLLRRLRRLLL i else databaseLLRRLRRLLR i

noncomputable def databaseLLRRLRRLRL (i : Nat) : Clause :=
  if i == 957 then [(7, false), (18, false), (29, false), (40, false), (51, false)] else
  if i == 958 then [(8, false), (19, false), (30, false), (41, false), (52, false)] else
  if i == 959 then [(9, false), (20, false), (31, false), (42, false), (53, false)] else
  if i == 960 then [(10, false), (21, false), (32, false), (43, false), (54, false)] else
  []

noncomputable def databaseLLRRLRRLRR (i : Nat) : Clause :=
  if i == 961 then [(11, false), (22, false), (33, false), (44, false), (55, false)] else
  if i == 962 then [(12, false), (23, false), (34, false), (45, false), (56, false)] else
  if i == 963 then [(13, false), (24, false), (35, false), (46, false), (57, false)] else
  if i == 964 then [(14, false), (25, false), (36, false), (47, false), (58, false)] else
  if i == 965 then [(15, false), (26, false), (37, false), (48, false), (59, false)] else
  []

noncomputable def databaseLLRRLRRLR (i : Nat) : Clause :=
  if i < 961 then databaseLLRRLRRLRL i else databaseLLRRLRRLRR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  if i < 957 then databaseLLRRLRRLL i else databaseLLRRLRRLR i

noncomputable def databaseLLRRLRRRLL (i : Nat) : Clause :=
  if i == 966 then [(16, false), (27, false), (38, false), (49, false), (60, false)] else
  if i == 967 then [(17, false), (28, false), (39, false), (50, false), (61, false)] else
  if i == 968 then [(18, false), (29, false), (40, false), (51, false), (62, false)] else
  if i == 969 then [(19, false), (30, false), (41, false), (52, false), (63, false)] else
  []

noncomputable def databaseLLRRLRRRLR (i : Nat) : Clause :=
  if i == 970 then [(20, false), (31, false), (42, false), (53, false), (64, false)] else
  if i == 971 then [(21, false), (32, false), (43, false), (54, false), (65, false)] else
  if i == 972 then [(22, false), (33, false), (44, false), (55, false), (66, false)] else
  if i == 973 then [(23, false), (34, false), (45, false), (56, false), (67, false)] else
  if i == 974 then [(24, false), (35, false), (46, false), (57, false), (68, false)] else
  []

noncomputable def databaseLLRRLRRRL (i : Nat) : Clause :=
  if i < 970 then databaseLLRRLRRRLL i else databaseLLRRLRRRLR i

noncomputable def databaseLLRRLRRRRL (i : Nat) : Clause :=
  if i == 975 then [(25, false), (36, false), (47, false), (58, false), (69, false)] else
  if i == 976 then [(26, false), (37, false), (48, false), (59, false), (70, false)] else
  if i == 977 then [(27, false), (38, false), (49, false), (60, false), (71, false)] else
  if i == 978 then [(28, false), (39, false), (50, false), (61, false), (72, false)] else
  []

noncomputable def databaseLLRRLRRRRR (i : Nat) : Clause :=
  if i == 979 then [(29, false), (40, false), (51, false), (62, false), (73, false)] else
  if i == 980 then [(30, false), (41, false), (52, false), (63, false), (74, false)] else
  if i == 981 then [(31, false), (42, false), (53, false), (64, false), (75, false)] else
  if i == 982 then [(32, false), (43, false), (54, false), (65, false), (76, false)] else
  if i == 983 then [(33, false), (44, false), (55, false), (66, false), (77, false)] else
  []

noncomputable def databaseLLRRLRRRR (i : Nat) : Clause :=
  if i < 979 then databaseLLRRLRRRRL i else databaseLLRRLRRRRR i

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  if i < 975 then databaseLLRRLRRRL i else databaseLLRRLRRRR i

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  if i < 966 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  if i < 948 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  if i < 913 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLLL (i : Nat) : Clause :=
  if i == 984 then [(34, false), (45, false), (56, false), (67, false), (78, false)] else
  if i == 985 then [(35, false), (46, false), (57, false), (68, false), (79, false)] else
  if i == 986 then [(36, false), (47, false), (58, false), (69, false), (80, false)] else
  if i == 987 then [(37, false), (48, false), (59, false), (70, false), (81, false)] else
  if i == 988 then [(38, false), (49, false), (60, false), (71, false), (82, false)] else
  if i == 989 then [(39, false), (50, false), (61, false), (72, false), (83, false)] else
  if i == 990 then [(40, false), (51, false), (62, false), (73, false), (84, false)] else
  if i == 991 then [(41, false), (52, false), (63, false), (74, false), (85, false)] else
  []

noncomputable def databaseLLRRRLLLRL (i : Nat) : Clause :=
  if i == 992 then [(42, false), (53, false), (64, false), (75, false), (86, false)] else
  if i == 993 then [(43, false), (54, false), (65, false), (76, false), (87, false)] else
  if i == 994 then [(44, false), (55, false), (66, false), (77, false), (88, false)] else
  if i == 995 then [(45, false), (56, false), (67, false), (78, false), (89, false)] else
  []

noncomputable def databaseLLRRRLLLRR (i : Nat) : Clause :=
  if i == 996 then [(46, false), (57, false), (68, false), (79, false), (90, false)] else
  if i == 997 then [(47, false), (58, false), (69, false), (80, false), (91, false)] else
  if i == 998 then [(48, false), (59, false), (70, false), (81, false), (92, false)] else
  if i == 999 then [(49, false), (60, false), (71, false), (82, false), (93, false)] else
  if i == 1000 then [(50, false), (61, false), (72, false), (83, false), (94, false)] else
  []

noncomputable def databaseLLRRRLLLR (i : Nat) : Clause :=
  if i < 996 then databaseLLRRRLLLRL i else databaseLLRRRLLLRR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  if i < 992 then databaseLLRRRLLLL i else databaseLLRRRLLLR i

noncomputable def databaseLLRRRLLRLL (i : Nat) : Clause :=
  if i == 1001 then [(51, false), (62, false), (73, false), (84, false), (95, false)] else
  if i == 1002 then [(52, false), (63, false), (74, false), (85, false), (96, false)] else
  if i == 1003 then [(53, false), (64, false), (75, false), (86, false), (97, false)] else
  if i == 1004 then [(54, false), (65, false), (76, false), (87, false), (98, false)] else
  []

noncomputable def databaseLLRRRLLRLR (i : Nat) : Clause :=
  if i == 1005 then [(55, false), (66, false), (77, false), (88, false), (99, false)] else
  if i == 1006 then [(56, false), (67, false), (78, false), (89, false), (100, false)] else
  if i == 1007 then [(57, false), (68, false), (79, false), (90, false), (101, false)] else
  if i == 1008 then [(58, false), (69, false), (80, false), (91, false), (102, false)] else
  if i == 1009 then [(59, false), (70, false), (81, false), (92, false), (103, false)] else
  []

noncomputable def databaseLLRRRLLRL (i : Nat) : Clause :=
  if i < 1005 then databaseLLRRRLLRLL i else databaseLLRRRLLRLR i

noncomputable def databaseLLRRRLLRRL (i : Nat) : Clause :=
  if i == 1010 then [(60, false), (71, false), (82, false), (93, false), (104, false)] else
  if i == 1011 then [(61, false), (72, false), (83, false), (94, false), (105, false)] else
  if i == 1012 then [(62, false), (73, false), (84, false), (95, false), (106, false)] else
  if i == 1013 then [(63, false), (74, false), (85, false), (96, false), (107, false)] else
  []

noncomputable def databaseLLRRRLLRRR (i : Nat) : Clause :=
  if i == 1014 then [(64, false), (75, false), (86, false), (97, false), (108, false)] else
  if i == 1015 then [(65, false), (76, false), (87, false), (98, false), (109, false)] else
  if i == 1016 then [(66, false), (77, false), (88, false), (99, false), (110, false)] else
  if i == 1017 then [(67, false), (78, false), (89, false), (100, false), (111, false)] else
  if i == 1018 then [(68, false), (79, false), (90, false), (101, false), (112, false)] else
  []

noncomputable def databaseLLRRRLLRR (i : Nat) : Clause :=
  if i < 1014 then databaseLLRRRLLRRL i else databaseLLRRRLLRRR i

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  if i < 1010 then databaseLLRRRLLRL i else databaseLLRRRLLRR i

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  if i < 1001 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRLL (i : Nat) : Clause :=
  if i == 1019 then [(69, false), (80, false), (91, false), (102, false), (113, false)] else
  if i == 1020 then [(70, false), (81, false), (92, false), (103, false), (114, false)] else
  if i == 1021 then [(71, false), (82, false), (93, false), (104, false), (115, false)] else
  if i == 1022 then [(72, false), (83, false), (94, false), (105, false), (116, false)] else
  if i == 1023 then [(0, false), (12, false), (24, false), (36, false), (48, false)] else
  if i == 1024 then [(1, false), (13, false), (25, false), (37, false), (49, false)] else
  if i == 1025 then [(2, false), (14, false), (26, false), (38, false), (50, false)] else
  if i == 1026 then [(3, false), (15, false), (27, false), (39, false), (51, false)] else
  []

noncomputable def databaseLLRRRLRLRL (i : Nat) : Clause :=
  if i == 1027 then [(4, false), (16, false), (28, false), (40, false), (52, false)] else
  if i == 1028 then [(5, false), (17, false), (29, false), (41, false), (53, false)] else
  if i == 1029 then [(6, false), (18, false), (30, false), (42, false), (54, false)] else
  if i == 1030 then [(7, false), (19, false), (31, false), (43, false), (55, false)] else
  []

noncomputable def databaseLLRRRLRLRR (i : Nat) : Clause :=
  if i == 1031 then [(8, false), (20, false), (32, false), (44, false), (56, false)] else
  if i == 1032 then [(9, false), (21, false), (33, false), (45, false), (57, false)] else
  if i == 1033 then [(10, false), (22, false), (34, false), (46, false), (58, false)] else
  if i == 1034 then [(11, false), (23, false), (35, false), (47, false), (59, false)] else
  if i == 1035 then [(12, false), (24, false), (36, false), (48, false), (60, false)] else
  []

noncomputable def databaseLLRRRLRLR (i : Nat) : Clause :=
  if i < 1031 then databaseLLRRRLRLRL i else databaseLLRRRLRLRR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  if i < 1027 then databaseLLRRRLRLL i else databaseLLRRRLRLR i

noncomputable def databaseLLRRRLRRLL (i : Nat) : Clause :=
  if i == 1036 then [(13, false), (25, false), (37, false), (49, false), (61, false)] else
  if i == 1037 then [(14, false), (26, false), (38, false), (50, false), (62, false)] else
  if i == 1038 then [(15, false), (27, false), (39, false), (51, false), (63, false)] else
  if i == 1039 then [(16, false), (28, false), (40, false), (52, false), (64, false)] else
  []

noncomputable def databaseLLRRRLRRLR (i : Nat) : Clause :=
  if i == 1040 then [(17, false), (29, false), (41, false), (53, false), (65, false)] else
  if i == 1041 then [(18, false), (30, false), (42, false), (54, false), (66, false)] else
  if i == 1042 then [(19, false), (31, false), (43, false), (55, false), (67, false)] else
  if i == 1043 then [(20, false), (32, false), (44, false), (56, false), (68, false)] else
  if i == 1044 then [(21, false), (33, false), (45, false), (57, false), (69, false)] else
  []

noncomputable def databaseLLRRRLRRL (i : Nat) : Clause :=
  if i < 1040 then databaseLLRRRLRRLL i else databaseLLRRRLRRLR i

noncomputable def databaseLLRRRLRRRL (i : Nat) : Clause :=
  if i == 1045 then [(22, false), (34, false), (46, false), (58, false), (70, false)] else
  if i == 1046 then [(23, false), (35, false), (47, false), (59, false), (71, false)] else
  if i == 1047 then [(24, false), (36, false), (48, false), (60, false), (72, false)] else
  if i == 1048 then [(25, false), (37, false), (49, false), (61, false), (73, false)] else
  []

noncomputable def databaseLLRRRLRRRR (i : Nat) : Clause :=
  if i == 1049 then [(26, false), (38, false), (50, false), (62, false), (74, false)] else
  if i == 1050 then [(27, false), (39, false), (51, false), (63, false), (75, false)] else
  if i == 1051 then [(28, false), (40, false), (52, false), (64, false), (76, false)] else
  if i == 1052 then [(29, false), (41, false), (53, false), (65, false), (77, false)] else
  if i == 1053 then [(30, false), (42, false), (54, false), (66, false), (78, false)] else
  []

noncomputable def databaseLLRRRLRRR (i : Nat) : Clause :=
  if i < 1049 then databaseLLRRRLRRRL i else databaseLLRRRLRRRR i

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  if i < 1045 then databaseLLRRRLRRL i else databaseLLRRRLRRR i

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  if i < 1036 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  if i < 1019 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLLL (i : Nat) : Clause :=
  if i == 1054 then [(31, false), (43, false), (55, false), (67, false), (79, false)] else
  if i == 1055 then [(32, false), (44, false), (56, false), (68, false), (80, false)] else
  if i == 1056 then [(33, false), (45, false), (57, false), (69, false), (81, false)] else
  if i == 1057 then [(34, false), (46, false), (58, false), (70, false), (82, false)] else
  if i == 1058 then [(35, false), (47, false), (59, false), (71, false), (83, false)] else
  if i == 1059 then [(36, false), (48, false), (60, false), (72, false), (84, false)] else
  if i == 1060 then [(37, false), (49, false), (61, false), (73, false), (85, false)] else
  if i == 1061 then [(38, false), (50, false), (62, false), (74, false), (86, false)] else
  []

noncomputable def databaseLLRRRRLLRL (i : Nat) : Clause :=
  if i == 1062 then [(39, false), (51, false), (63, false), (75, false), (87, false)] else
  if i == 1063 then [(40, false), (52, false), (64, false), (76, false), (88, false)] else
  if i == 1064 then [(41, false), (53, false), (65, false), (77, false), (89, false)] else
  if i == 1065 then [(42, false), (54, false), (66, false), (78, false), (90, false)] else
  []

noncomputable def databaseLLRRRRLLRR (i : Nat) : Clause :=
  if i == 1066 then [(43, false), (55, false), (67, false), (79, false), (91, false)] else
  if i == 1067 then [(44, false), (56, false), (68, false), (80, false), (92, false)] else
  if i == 1068 then [(45, false), (57, false), (69, false), (81, false), (93, false)] else
  if i == 1069 then [(46, false), (58, false), (70, false), (82, false), (94, false)] else
  if i == 1070 then [(47, false), (59, false), (71, false), (83, false), (95, false)] else
  []

noncomputable def databaseLLRRRRLLR (i : Nat) : Clause :=
  if i < 1066 then databaseLLRRRRLLRL i else databaseLLRRRRLLRR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  if i < 1062 then databaseLLRRRRLLL i else databaseLLRRRRLLR i

noncomputable def databaseLLRRRRLRLL (i : Nat) : Clause :=
  if i == 1071 then [(48, false), (60, false), (72, false), (84, false), (96, false)] else
  if i == 1072 then [(49, false), (61, false), (73, false), (85, false), (97, false)] else
  if i == 1073 then [(50, false), (62, false), (74, false), (86, false), (98, false)] else
  if i == 1074 then [(51, false), (63, false), (75, false), (87, false), (99, false)] else
  []

noncomputable def databaseLLRRRRLRLR (i : Nat) : Clause :=
  if i == 1075 then [(52, false), (64, false), (76, false), (88, false), (100, false)] else
  if i == 1076 then [(53, false), (65, false), (77, false), (89, false), (101, false)] else
  if i == 1077 then [(54, false), (66, false), (78, false), (90, false), (102, false)] else
  if i == 1078 then [(55, false), (67, false), (79, false), (91, false), (103, false)] else
  if i == 1079 then [(56, false), (68, false), (80, false), (92, false), (104, false)] else
  []

noncomputable def databaseLLRRRRLRL (i : Nat) : Clause :=
  if i < 1075 then databaseLLRRRRLRLL i else databaseLLRRRRLRLR i

noncomputable def databaseLLRRRRLRRL (i : Nat) : Clause :=
  if i == 1080 then [(57, false), (69, false), (81, false), (93, false), (105, false)] else
  if i == 1081 then [(58, false), (70, false), (82, false), (94, false), (106, false)] else
  if i == 1082 then [(59, false), (71, false), (83, false), (95, false), (107, false)] else
  if i == 1083 then [(60, false), (72, false), (84, false), (96, false), (108, false)] else
  []

noncomputable def databaseLLRRRRLRRR (i : Nat) : Clause :=
  if i == 1084 then [(61, false), (73, false), (85, false), (97, false), (109, false)] else
  if i == 1085 then [(62, false), (74, false), (86, false), (98, false), (110, false)] else
  if i == 1086 then [(63, false), (75, false), (87, false), (99, false), (111, false)] else
  if i == 1087 then [(64, false), (76, false), (88, false), (100, false), (112, false)] else
  if i == 1088 then [(65, false), (77, false), (89, false), (101, false), (113, false)] else
  []

noncomputable def databaseLLRRRRLRR (i : Nat) : Clause :=
  if i < 1084 then databaseLLRRRRLRRL i else databaseLLRRRRLRRR i

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  if i < 1080 then databaseLLRRRRLRL i else databaseLLRRRRLRR i

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  if i < 1071 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRLLL (i : Nat) : Clause :=
  if i == 1089 then [(66, false), (78, false), (90, false), (102, false), (114, false)] else
  if i == 1090 then [(67, false), (79, false), (91, false), (103, false), (115, false)] else
  if i == 1091 then [(68, false), (80, false), (92, false), (104, false), (116, false)] else
  if i == 1092 then [(0, false), (13, false), (26, false), (39, false), (52, false)] else
  []

noncomputable def databaseLLRRRRRLLR (i : Nat) : Clause :=
  if i == 1093 then [(1, false), (14, false), (27, false), (40, false), (53, false)] else
  if i == 1094 then [(2, false), (15, false), (28, false), (41, false), (54, false)] else
  if i == 1095 then [(3, false), (16, false), (29, false), (42, false), (55, false)] else
  if i == 1096 then [(4, false), (17, false), (30, false), (43, false), (56, false)] else
  if i == 1097 then [(5, false), (18, false), (31, false), (44, false), (57, false)] else
  []

noncomputable def databaseLLRRRRRLL (i : Nat) : Clause :=
  if i < 1093 then databaseLLRRRRRLLL i else databaseLLRRRRRLLR i

noncomputable def databaseLLRRRRRLRL (i : Nat) : Clause :=
  if i == 1098 then [(6, false), (19, false), (32, false), (45, false), (58, false)] else
  if i == 1099 then [(7, false), (20, false), (33, false), (46, false), (59, false)] else
  if i == 1100 then [(8, false), (21, false), (34, false), (47, false), (60, false)] else
  if i == 1101 then [(9, false), (22, false), (35, false), (48, false), (61, false)] else
  []

noncomputable def databaseLLRRRRRLRR (i : Nat) : Clause :=
  if i == 1102 then [(10, false), (23, false), (36, false), (49, false), (62, false)] else
  if i == 1103 then [(11, false), (24, false), (37, false), (50, false), (63, false)] else
  if i == 1104 then [(12, false), (25, false), (38, false), (51, false), (64, false)] else
  if i == 1105 then [(13, false), (26, false), (39, false), (52, false), (65, false)] else
  if i == 1106 then [(14, false), (27, false), (40, false), (53, false), (66, false)] else
  []

noncomputable def databaseLLRRRRRLR (i : Nat) : Clause :=
  if i < 1102 then databaseLLRRRRRLRL i else databaseLLRRRRRLRR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  if i < 1098 then databaseLLRRRRRLL i else databaseLLRRRRRLR i

noncomputable def databaseLLRRRRRRLL (i : Nat) : Clause :=
  if i == 1107 then [(15, false), (28, false), (41, false), (54, false), (67, false)] else
  if i == 1108 then [(16, false), (29, false), (42, false), (55, false), (68, false)] else
  if i == 1109 then [(17, false), (30, false), (43, false), (56, false), (69, false)] else
  if i == 1110 then [(18, false), (31, false), (44, false), (57, false), (70, false)] else
  []

noncomputable def databaseLLRRRRRRLR (i : Nat) : Clause :=
  if i == 1111 then [(19, false), (32, false), (45, false), (58, false), (71, false)] else
  if i == 1112 then [(20, false), (33, false), (46, false), (59, false), (72, false)] else
  if i == 1113 then [(21, false), (34, false), (47, false), (60, false), (73, false)] else
  if i == 1114 then [(22, false), (35, false), (48, false), (61, false), (74, false)] else
  if i == 1115 then [(23, false), (36, false), (49, false), (62, false), (75, false)] else
  []

noncomputable def databaseLLRRRRRRL (i : Nat) : Clause :=
  if i < 1111 then databaseLLRRRRRRLL i else databaseLLRRRRRRLR i

noncomputable def databaseLLRRRRRRRL (i : Nat) : Clause :=
  if i == 1116 then [(24, false), (37, false), (50, false), (63, false), (76, false)] else
  if i == 1117 then [(25, false), (38, false), (51, false), (64, false), (77, false)] else
  if i == 1118 then [(26, false), (39, false), (52, false), (65, false), (78, false)] else
  if i == 1119 then [(27, false), (40, false), (53, false), (66, false), (79, false)] else
  []

noncomputable def databaseLLRRRRRRRR (i : Nat) : Clause :=
  if i == 1120 then [(28, false), (41, false), (54, false), (67, false), (80, false)] else
  if i == 1121 then [(29, false), (42, false), (55, false), (68, false), (81, false)] else
  if i == 1122 then [(30, false), (43, false), (56, false), (69, false), (82, false)] else
  if i == 1123 then [(31, false), (44, false), (57, false), (70, false), (83, false)] else
  if i == 1124 then [(32, false), (45, false), (58, false), (71, false), (84, false)] else
  []

noncomputable def databaseLLRRRRRRR (i : Nat) : Clause :=
  if i < 1120 then databaseLLRRRRRRRL i else databaseLLRRRRRRRR i

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  if i < 1116 then databaseLLRRRRRRL i else databaseLLRRRRRRR i

noncomputable def databaseLLRRRRR (i : Nat) : Clause :=
  if i < 1107 then databaseLLRRRRRL i else databaseLLRRRRRR i

noncomputable def databaseLLRRRR (i : Nat) : Clause :=
  if i < 1089 then databaseLLRRRRL i else databaseLLRRRRR i

noncomputable def databaseLLRRR (i : Nat) : Clause :=
  if i < 1054 then databaseLLRRRL i else databaseLLRRRR i

noncomputable def databaseLLRR (i : Nat) : Clause :=
  if i < 984 then databaseLLRRL i else databaseLLRRR i

noncomputable def databaseLLR (i : Nat) : Clause :=
  if i < 843 then databaseLLRL i else databaseLLRR i

noncomputable def databaseLL (i : Nat) : Clause :=
  if i < 562 then databaseLLL i else databaseLLR i

noncomputable def databaseLRLLLLLLL (i : Nat) : Clause :=
  if i == 1125 then [(33, false), (46, false), (59, false), (72, false), (85, false)] else
  if i == 1126 then [(34, false), (47, false), (60, false), (73, false), (86, false)] else
  if i == 1127 then [(35, false), (48, false), (61, false), (74, false), (87, false)] else
  if i == 1128 then [(36, false), (49, false), (62, false), (75, false), (88, false)] else
  if i == 1129 then [(37, false), (50, false), (63, false), (76, false), (89, false)] else
  if i == 1130 then [(38, false), (51, false), (64, false), (77, false), (90, false)] else
  if i == 1131 then [(39, false), (52, false), (65, false), (78, false), (91, false)] else
  if i == 1132 then [(40, false), (53, false), (66, false), (79, false), (92, false)] else
  []

noncomputable def databaseLRLLLLLLRL (i : Nat) : Clause :=
  if i == 1133 then [(41, false), (54, false), (67, false), (80, false), (93, false)] else
  if i == 1134 then [(42, false), (55, false), (68, false), (81, false), (94, false)] else
  if i == 1135 then [(43, false), (56, false), (69, false), (82, false), (95, false)] else
  if i == 1136 then [(44, false), (57, false), (70, false), (83, false), (96, false)] else
  []

noncomputable def databaseLRLLLLLLRR (i : Nat) : Clause :=
  if i == 1137 then [(45, false), (58, false), (71, false), (84, false), (97, false)] else
  if i == 1138 then [(46, false), (59, false), (72, false), (85, false), (98, false)] else
  if i == 1139 then [(47, false), (60, false), (73, false), (86, false), (99, false)] else
  if i == 1140 then [(48, false), (61, false), (74, false), (87, false), (100, false)] else
  if i == 1141 then [(49, false), (62, false), (75, false), (88, false), (101, false)] else
  []

noncomputable def databaseLRLLLLLLR (i : Nat) : Clause :=
  if i < 1137 then databaseLRLLLLLLRL i else databaseLRLLLLLLRR i

noncomputable def databaseLRLLLLLL (i : Nat) : Clause :=
  if i < 1133 then databaseLRLLLLLLL i else databaseLRLLLLLLR i

noncomputable def databaseLRLLLLLRLL (i : Nat) : Clause :=
  if i == 1142 then [(50, false), (63, false), (76, false), (89, false), (102, false)] else
  if i == 1143 then [(51, false), (64, false), (77, false), (90, false), (103, false)] else
  if i == 1144 then [(52, false), (65, false), (78, false), (91, false), (104, false)] else
  if i == 1145 then [(53, false), (66, false), (79, false), (92, false), (105, false)] else
  []

noncomputable def databaseLRLLLLLRLR (i : Nat) : Clause :=
  if i == 1146 then [(54, false), (67, false), (80, false), (93, false), (106, false)] else
  if i == 1147 then [(55, false), (68, false), (81, false), (94, false), (107, false)] else
  if i == 1148 then [(56, false), (69, false), (82, false), (95, false), (108, false)] else
  if i == 1149 then [(57, false), (70, false), (83, false), (96, false), (109, false)] else
  if i == 1150 then [(58, false), (71, false), (84, false), (97, false), (110, false)] else
  []

noncomputable def databaseLRLLLLLRL (i : Nat) : Clause :=
  if i < 1146 then databaseLRLLLLLRLL i else databaseLRLLLLLRLR i

noncomputable def databaseLRLLLLLRRL (i : Nat) : Clause :=
  if i == 1151 then [(59, false), (72, false), (85, false), (98, false), (111, false)] else
  if i == 1152 then [(60, false), (73, false), (86, false), (99, false), (112, false)] else
  if i == 1153 then [(61, false), (74, false), (87, false), (100, false), (113, false)] else
  if i == 1154 then [(62, false), (75, false), (88, false), (101, false), (114, false)] else
  []

noncomputable def databaseLRLLLLLRRR (i : Nat) : Clause :=
  if i == 1155 then [(63, false), (76, false), (89, false), (102, false), (115, false)] else
  if i == 1156 then [(64, false), (77, false), (90, false), (103, false), (116, false)] else
  if i == 1157 then [(0, false), (14, false), (28, false), (42, false), (56, false)] else
  if i == 1158 then [(1, false), (15, false), (29, false), (43, false), (57, false)] else
  if i == 1159 then [(2, false), (16, false), (30, false), (44, false), (58, false)] else
  []

noncomputable def databaseLRLLLLLRR (i : Nat) : Clause :=
  if i < 1155 then databaseLRLLLLLRRL i else databaseLRLLLLLRRR i

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  if i < 1151 then databaseLRLLLLLRL i else databaseLRLLLLLRR i

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  if i < 1142 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRLL (i : Nat) : Clause :=
  if i == 1160 then [(3, false), (17, false), (31, false), (45, false), (59, false)] else
  if i == 1161 then [(4, false), (18, false), (32, false), (46, false), (60, false)] else
  if i == 1162 then [(5, false), (19, false), (33, false), (47, false), (61, false)] else
  if i == 1163 then [(6, false), (20, false), (34, false), (48, false), (62, false)] else
  if i == 1164 then [(7, false), (21, false), (35, false), (49, false), (63, false)] else
  if i == 1165 then [(8, false), (22, false), (36, false), (50, false), (64, false)] else
  if i == 1166 then [(9, false), (23, false), (37, false), (51, false), (65, false)] else
  if i == 1167 then [(10, false), (24, false), (38, false), (52, false), (66, false)] else
  []

noncomputable def databaseLRLLLLRLRL (i : Nat) : Clause :=
  if i == 1168 then [(11, false), (25, false), (39, false), (53, false), (67, false)] else
  if i == 1169 then [(12, false), (26, false), (40, false), (54, false), (68, false)] else
  if i == 1170 then [(13, false), (27, false), (41, false), (55, false), (69, false)] else
  if i == 1171 then [(14, false), (28, false), (42, false), (56, false), (70, false)] else
  []

noncomputable def databaseLRLLLLRLRR (i : Nat) : Clause :=
  if i == 1172 then [(15, false), (29, false), (43, false), (57, false), (71, false)] else
  if i == 1173 then [(16, false), (30, false), (44, false), (58, false), (72, false)] else
  if i == 1174 then [(17, false), (31, false), (45, false), (59, false), (73, false)] else
  if i == 1175 then [(18, false), (32, false), (46, false), (60, false), (74, false)] else
  if i == 1176 then [(19, false), (33, false), (47, false), (61, false), (75, false)] else
  []

noncomputable def databaseLRLLLLRLR (i : Nat) : Clause :=
  if i < 1172 then databaseLRLLLLRLRL i else databaseLRLLLLRLRR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  if i < 1168 then databaseLRLLLLRLL i else databaseLRLLLLRLR i

noncomputable def databaseLRLLLLRRLL (i : Nat) : Clause :=
  if i == 1177 then [(20, false), (34, false), (48, false), (62, false), (76, false)] else
  if i == 1178 then [(21, false), (35, false), (49, false), (63, false), (77, false)] else
  if i == 1179 then [(22, false), (36, false), (50, false), (64, false), (78, false)] else
  if i == 1180 then [(23, false), (37, false), (51, false), (65, false), (79, false)] else
  []

noncomputable def databaseLRLLLLRRLR (i : Nat) : Clause :=
  if i == 1181 then [(24, false), (38, false), (52, false), (66, false), (80, false)] else
  if i == 1182 then [(25, false), (39, false), (53, false), (67, false), (81, false)] else
  if i == 1183 then [(26, false), (40, false), (54, false), (68, false), (82, false)] else
  if i == 1184 then [(27, false), (41, false), (55, false), (69, false), (83, false)] else
  if i == 1185 then [(28, false), (42, false), (56, false), (70, false), (84, false)] else
  []

noncomputable def databaseLRLLLLRRL (i : Nat) : Clause :=
  if i < 1181 then databaseLRLLLLRRLL i else databaseLRLLLLRRLR i

noncomputable def databaseLRLLLLRRRL (i : Nat) : Clause :=
  if i == 1186 then [(29, false), (43, false), (57, false), (71, false), (85, false)] else
  if i == 1187 then [(30, false), (44, false), (58, false), (72, false), (86, false)] else
  if i == 1188 then [(31, false), (45, false), (59, false), (73, false), (87, false)] else
  if i == 1189 then [(32, false), (46, false), (60, false), (74, false), (88, false)] else
  []

noncomputable def databaseLRLLLLRRRR (i : Nat) : Clause :=
  if i == 1190 then [(33, false), (47, false), (61, false), (75, false), (89, false)] else
  if i == 1191 then [(34, false), (48, false), (62, false), (76, false), (90, false)] else
  if i == 1192 then [(35, false), (49, false), (63, false), (77, false), (91, false)] else
  if i == 1193 then [(36, false), (50, false), (64, false), (78, false), (92, false)] else
  if i == 1194 then [(37, false), (51, false), (65, false), (79, false), (93, false)] else
  []

noncomputable def databaseLRLLLLRRR (i : Nat) : Clause :=
  if i < 1190 then databaseLRLLLLRRRL i else databaseLRLLLLRRRR i

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  if i < 1186 then databaseLRLLLLRRL i else databaseLRLLLLRRR i

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  if i < 1177 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  if i < 1160 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLLL (i : Nat) : Clause :=
  if i == 1195 then [(38, false), (52, false), (66, false), (80, false), (94, false)] else
  if i == 1196 then [(39, false), (53, false), (67, false), (81, false), (95, false)] else
  if i == 1197 then [(40, false), (54, false), (68, false), (82, false), (96, false)] else
  if i == 1198 then [(41, false), (55, false), (69, false), (83, false), (97, false)] else
  if i == 1199 then [(42, false), (56, false), (70, false), (84, false), (98, false)] else
  if i == 1200 then [(43, false), (57, false), (71, false), (85, false), (99, false)] else
  if i == 1201 then [(44, false), (58, false), (72, false), (86, false), (100, false)] else
  if i == 1202 then [(45, false), (59, false), (73, false), (87, false), (101, false)] else
  []

noncomputable def databaseLRLLLRLLRL (i : Nat) : Clause :=
  if i == 1203 then [(46, false), (60, false), (74, false), (88, false), (102, false)] else
  if i == 1204 then [(47, false), (61, false), (75, false), (89, false), (103, false)] else
  if i == 1205 then [(48, false), (62, false), (76, false), (90, false), (104, false)] else
  if i == 1206 then [(49, false), (63, false), (77, false), (91, false), (105, false)] else
  []

noncomputable def databaseLRLLLRLLRR (i : Nat) : Clause :=
  if i == 1207 then [(50, false), (64, false), (78, false), (92, false), (106, false)] else
  if i == 1208 then [(51, false), (65, false), (79, false), (93, false), (107, false)] else
  if i == 1209 then [(52, false), (66, false), (80, false), (94, false), (108, false)] else
  if i == 1210 then [(53, false), (67, false), (81, false), (95, false), (109, false)] else
  if i == 1211 then [(54, false), (68, false), (82, false), (96, false), (110, false)] else
  []

noncomputable def databaseLRLLLRLLR (i : Nat) : Clause :=
  if i < 1207 then databaseLRLLLRLLRL i else databaseLRLLLRLLRR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  if i < 1203 then databaseLRLLLRLLL i else databaseLRLLLRLLR i

noncomputable def databaseLRLLLRLRLL (i : Nat) : Clause :=
  if i == 1212 then [(55, false), (69, false), (83, false), (97, false), (111, false)] else
  if i == 1213 then [(56, false), (70, false), (84, false), (98, false), (112, false)] else
  if i == 1214 then [(57, false), (71, false), (85, false), (99, false), (113, false)] else
  if i == 1215 then [(58, false), (72, false), (86, false), (100, false), (114, false)] else
  []

noncomputable def databaseLRLLLRLRLR (i : Nat) : Clause :=
  if i == 1216 then [(59, false), (73, false), (87, false), (101, false), (115, false)] else
  if i == 1217 then [(60, false), (74, false), (88, false), (102, false), (116, false)] else
  if i == 1218 then [(0, false), (15, false), (30, false), (45, false), (60, false)] else
  if i == 1219 then [(1, false), (16, false), (31, false), (46, false), (61, false)] else
  if i == 1220 then [(2, false), (17, false), (32, false), (47, false), (62, false)] else
  []

noncomputable def databaseLRLLLRLRL (i : Nat) : Clause :=
  if i < 1216 then databaseLRLLLRLRLL i else databaseLRLLLRLRLR i

noncomputable def databaseLRLLLRLRRL (i : Nat) : Clause :=
  if i == 1221 then [(3, false), (18, false), (33, false), (48, false), (63, false)] else
  if i == 1222 then [(4, false), (19, false), (34, false), (49, false), (64, false)] else
  if i == 1223 then [(5, false), (20, false), (35, false), (50, false), (65, false)] else
  if i == 1224 then [(6, false), (21, false), (36, false), (51, false), (66, false)] else
  []

noncomputable def databaseLRLLLRLRRR (i : Nat) : Clause :=
  if i == 1225 then [(7, false), (22, false), (37, false), (52, false), (67, false)] else
  if i == 1226 then [(8, false), (23, false), (38, false), (53, false), (68, false)] else
  if i == 1227 then [(9, false), (24, false), (39, false), (54, false), (69, false)] else
  if i == 1228 then [(10, false), (25, false), (40, false), (55, false), (70, false)] else
  if i == 1229 then [(11, false), (26, false), (41, false), (56, false), (71, false)] else
  []

noncomputable def databaseLRLLLRLRR (i : Nat) : Clause :=
  if i < 1225 then databaseLRLLLRLRRL i else databaseLRLLLRLRRR i

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  if i < 1221 then databaseLRLLLRLRL i else databaseLRLLLRLRR i

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  if i < 1212 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRLL (i : Nat) : Clause :=
  if i == 1230 then [(12, false), (27, false), (42, false), (57, false), (72, false)] else
  if i == 1231 then [(13, false), (28, false), (43, false), (58, false), (73, false)] else
  if i == 1232 then [(14, false), (29, false), (44, false), (59, false), (74, false)] else
  if i == 1233 then [(15, false), (30, false), (45, false), (60, false), (75, false)] else
  if i == 1234 then [(16, false), (31, false), (46, false), (61, false), (76, false)] else
  if i == 1235 then [(17, false), (32, false), (47, false), (62, false), (77, false)] else
  if i == 1236 then [(18, false), (33, false), (48, false), (63, false), (78, false)] else
  if i == 1237 then [(19, false), (34, false), (49, false), (64, false), (79, false)] else
  []

noncomputable def databaseLRLLLRRLRL (i : Nat) : Clause :=
  if i == 1238 then [(20, false), (35, false), (50, false), (65, false), (80, false)] else
  if i == 1239 then [(21, false), (36, false), (51, false), (66, false), (81, false)] else
  if i == 1240 then [(22, false), (37, false), (52, false), (67, false), (82, false)] else
  if i == 1241 then [(23, false), (38, false), (53, false), (68, false), (83, false)] else
  []

noncomputable def databaseLRLLLRRLRR (i : Nat) : Clause :=
  if i == 1242 then [(24, false), (39, false), (54, false), (69, false), (84, false)] else
  if i == 1243 then [(25, false), (40, false), (55, false), (70, false), (85, false)] else
  if i == 1244 then [(26, false), (41, false), (56, false), (71, false), (86, false)] else
  if i == 1245 then [(27, false), (42, false), (57, false), (72, false), (87, false)] else
  if i == 1246 then [(28, false), (43, false), (58, false), (73, false), (88, false)] else
  []

noncomputable def databaseLRLLLRRLR (i : Nat) : Clause :=
  if i < 1242 then databaseLRLLLRRLRL i else databaseLRLLLRRLRR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  if i < 1238 then databaseLRLLLRRLL i else databaseLRLLLRRLR i

noncomputable def databaseLRLLLRRRLL (i : Nat) : Clause :=
  if i == 1247 then [(29, false), (44, false), (59, false), (74, false), (89, false)] else
  if i == 1248 then [(30, false), (45, false), (60, false), (75, false), (90, false)] else
  if i == 1249 then [(31, false), (46, false), (61, false), (76, false), (91, false)] else
  if i == 1250 then [(32, false), (47, false), (62, false), (77, false), (92, false)] else
  []

noncomputable def databaseLRLLLRRRLR (i : Nat) : Clause :=
  if i == 1251 then [(33, false), (48, false), (63, false), (78, false), (93, false)] else
  if i == 1252 then [(34, false), (49, false), (64, false), (79, false), (94, false)] else
  if i == 1253 then [(35, false), (50, false), (65, false), (80, false), (95, false)] else
  if i == 1254 then [(36, false), (51, false), (66, false), (81, false), (96, false)] else
  if i == 1255 then [(37, false), (52, false), (67, false), (82, false), (97, false)] else
  []

noncomputable def databaseLRLLLRRRL (i : Nat) : Clause :=
  if i < 1251 then databaseLRLLLRRRLL i else databaseLRLLLRRRLR i

noncomputable def databaseLRLLLRRRRL (i : Nat) : Clause :=
  if i == 1256 then [(38, false), (53, false), (68, false), (83, false), (98, false)] else
  if i == 1257 then [(39, false), (54, false), (69, false), (84, false), (99, false)] else
  if i == 1258 then [(40, false), (55, false), (70, false), (85, false), (100, false)] else
  if i == 1259 then [(41, false), (56, false), (71, false), (86, false), (101, false)] else
  []

noncomputable def databaseLRLLLRRRRR (i : Nat) : Clause :=
  if i == 1260 then [(42, false), (57, false), (72, false), (87, false), (102, false)] else
  if i == 1261 then [(43, false), (58, false), (73, false), (88, false), (103, false)] else
  if i == 1262 then [(44, false), (59, false), (74, false), (89, false), (104, false)] else
  if i == 1263 then [(45, false), (60, false), (75, false), (90, false), (105, false)] else
  if i == 1264 then [(46, false), (61, false), (76, false), (91, false), (106, false)] else
  []

noncomputable def databaseLRLLLRRRR (i : Nat) : Clause :=
  if i < 1260 then databaseLRLLLRRRRL i else databaseLRLLLRRRRR i

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  if i < 1256 then databaseLRLLLRRRL i else databaseLRLLLRRRR i

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  if i < 1247 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  if i < 1230 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  if i < 1195 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLLL (i : Nat) : Clause :=
  if i == 1265 then [(47, false), (62, false), (77, false), (92, false), (107, false)] else
  if i == 1266 then [(48, false), (63, false), (78, false), (93, false), (108, false)] else
  if i == 1267 then [(49, false), (64, false), (79, false), (94, false), (109, false)] else
  if i == 1268 then [(50, false), (65, false), (80, false), (95, false), (110, false)] else
  if i == 1269 then [(51, false), (66, false), (81, false), (96, false), (111, false)] else
  if i == 1270 then [(52, false), (67, false), (82, false), (97, false), (112, false)] else
  if i == 1271 then [(53, false), (68, false), (83, false), (98, false), (113, false)] else
  if i == 1272 then [(54, false), (69, false), (84, false), (99, false), (114, false)] else
  []

noncomputable def databaseLRLLRLLLRL (i : Nat) : Clause :=
  if i == 1273 then [(55, false), (70, false), (85, false), (100, false), (115, false)] else
  if i == 1274 then [(56, false), (71, false), (86, false), (101, false), (116, false)] else
  if i == 1275 then [(0, false), (16, false), (32, false), (48, false), (64, false)] else
  if i == 1276 then [(1, false), (17, false), (33, false), (49, false), (65, false)] else
  []

noncomputable def databaseLRLLRLLLRR (i : Nat) : Clause :=
  if i == 1277 then [(2, false), (18, false), (34, false), (50, false), (66, false)] else
  if i == 1278 then [(3, false), (19, false), (35, false), (51, false), (67, false)] else
  if i == 1279 then [(4, false), (20, false), (36, false), (52, false), (68, false)] else
  if i == 1280 then [(5, false), (21, false), (37, false), (53, false), (69, false)] else
  if i == 1281 then [(6, false), (22, false), (38, false), (54, false), (70, false)] else
  []

noncomputable def databaseLRLLRLLLR (i : Nat) : Clause :=
  if i < 1277 then databaseLRLLRLLLRL i else databaseLRLLRLLLRR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  if i < 1273 then databaseLRLLRLLLL i else databaseLRLLRLLLR i

noncomputable def databaseLRLLRLLRLL (i : Nat) : Clause :=
  if i == 1282 then [(7, false), (23, false), (39, false), (55, false), (71, false)] else
  if i == 1283 then [(8, false), (24, false), (40, false), (56, false), (72, false)] else
  if i == 1284 then [(9, false), (25, false), (41, false), (57, false), (73, false)] else
  if i == 1285 then [(10, false), (26, false), (42, false), (58, false), (74, false)] else
  []

noncomputable def databaseLRLLRLLRLR (i : Nat) : Clause :=
  if i == 1286 then [(11, false), (27, false), (43, false), (59, false), (75, false)] else
  if i == 1287 then [(12, false), (28, false), (44, false), (60, false), (76, false)] else
  if i == 1288 then [(13, false), (29, false), (45, false), (61, false), (77, false)] else
  if i == 1289 then [(14, false), (30, false), (46, false), (62, false), (78, false)] else
  if i == 1290 then [(15, false), (31, false), (47, false), (63, false), (79, false)] else
  []

noncomputable def databaseLRLLRLLRL (i : Nat) : Clause :=
  if i < 1286 then databaseLRLLRLLRLL i else databaseLRLLRLLRLR i

noncomputable def databaseLRLLRLLRRL (i : Nat) : Clause :=
  if i == 1291 then [(16, false), (32, false), (48, false), (64, false), (80, false)] else
  if i == 1292 then [(17, false), (33, false), (49, false), (65, false), (81, false)] else
  if i == 1293 then [(18, false), (34, false), (50, false), (66, false), (82, false)] else
  if i == 1294 then [(19, false), (35, false), (51, false), (67, false), (83, false)] else
  []

noncomputable def databaseLRLLRLLRRR (i : Nat) : Clause :=
  if i == 1295 then [(20, false), (36, false), (52, false), (68, false), (84, false)] else
  if i == 1296 then [(21, false), (37, false), (53, false), (69, false), (85, false)] else
  if i == 1297 then [(22, false), (38, false), (54, false), (70, false), (86, false)] else
  if i == 1298 then [(23, false), (39, false), (55, false), (71, false), (87, false)] else
  if i == 1299 then [(24, false), (40, false), (56, false), (72, false), (88, false)] else
  []

noncomputable def databaseLRLLRLLRR (i : Nat) : Clause :=
  if i < 1295 then databaseLRLLRLLRRL i else databaseLRLLRLLRRR i

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  if i < 1291 then databaseLRLLRLLRL i else databaseLRLLRLLRR i

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  if i < 1282 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRLL (i : Nat) : Clause :=
  if i == 1300 then [(25, false), (41, false), (57, false), (73, false), (89, false)] else
  if i == 1301 then [(26, false), (42, false), (58, false), (74, false), (90, false)] else
  if i == 1302 then [(27, false), (43, false), (59, false), (75, false), (91, false)] else
  if i == 1303 then [(28, false), (44, false), (60, false), (76, false), (92, false)] else
  if i == 1304 then [(29, false), (45, false), (61, false), (77, false), (93, false)] else
  if i == 1305 then [(30, false), (46, false), (62, false), (78, false), (94, false)] else
  if i == 1306 then [(31, false), (47, false), (63, false), (79, false), (95, false)] else
  if i == 1307 then [(32, false), (48, false), (64, false), (80, false), (96, false)] else
  []

noncomputable def databaseLRLLRLRLRL (i : Nat) : Clause :=
  if i == 1308 then [(33, false), (49, false), (65, false), (81, false), (97, false)] else
  if i == 1309 then [(34, false), (50, false), (66, false), (82, false), (98, false)] else
  if i == 1310 then [(35, false), (51, false), (67, false), (83, false), (99, false)] else
  if i == 1311 then [(36, false), (52, false), (68, false), (84, false), (100, false)] else
  []

noncomputable def databaseLRLLRLRLRR (i : Nat) : Clause :=
  if i == 1312 then [(37, false), (53, false), (69, false), (85, false), (101, false)] else
  if i == 1313 then [(38, false), (54, false), (70, false), (86, false), (102, false)] else
  if i == 1314 then [(39, false), (55, false), (71, false), (87, false), (103, false)] else
  if i == 1315 then [(40, false), (56, false), (72, false), (88, false), (104, false)] else
  if i == 1316 then [(41, false), (57, false), (73, false), (89, false), (105, false)] else
  []

noncomputable def databaseLRLLRLRLR (i : Nat) : Clause :=
  if i < 1312 then databaseLRLLRLRLRL i else databaseLRLLRLRLRR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  if i < 1308 then databaseLRLLRLRLL i else databaseLRLLRLRLR i

noncomputable def databaseLRLLRLRRLL (i : Nat) : Clause :=
  if i == 1317 then [(42, false), (58, false), (74, false), (90, false), (106, false)] else
  if i == 1318 then [(43, false), (59, false), (75, false), (91, false), (107, false)] else
  if i == 1319 then [(44, false), (60, false), (76, false), (92, false), (108, false)] else
  if i == 1320 then [(45, false), (61, false), (77, false), (93, false), (109, false)] else
  []

noncomputable def databaseLRLLRLRRLR (i : Nat) : Clause :=
  if i == 1321 then [(46, false), (62, false), (78, false), (94, false), (110, false)] else
  if i == 1322 then [(47, false), (63, false), (79, false), (95, false), (111, false)] else
  if i == 1323 then [(48, false), (64, false), (80, false), (96, false), (112, false)] else
  if i == 1324 then [(49, false), (65, false), (81, false), (97, false), (113, false)] else
  if i == 1325 then [(50, false), (66, false), (82, false), (98, false), (114, false)] else
  []

noncomputable def databaseLRLLRLRRL (i : Nat) : Clause :=
  if i < 1321 then databaseLRLLRLRRLL i else databaseLRLLRLRRLR i

noncomputable def databaseLRLLRLRRRL (i : Nat) : Clause :=
  if i == 1326 then [(51, false), (67, false), (83, false), (99, false), (115, false)] else
  if i == 1327 then [(52, false), (68, false), (84, false), (100, false), (116, false)] else
  if i == 1328 then [(0, false), (17, false), (34, false), (51, false), (68, false)] else
  if i == 1329 then [(1, false), (18, false), (35, false), (52, false), (69, false)] else
  []

noncomputable def databaseLRLLRLRRRR (i : Nat) : Clause :=
  if i == 1330 then [(2, false), (19, false), (36, false), (53, false), (70, false)] else
  if i == 1331 then [(3, false), (20, false), (37, false), (54, false), (71, false)] else
  if i == 1332 then [(4, false), (21, false), (38, false), (55, false), (72, false)] else
  if i == 1333 then [(5, false), (22, false), (39, false), (56, false), (73, false)] else
  if i == 1334 then [(6, false), (23, false), (40, false), (57, false), (74, false)] else
  []

noncomputable def databaseLRLLRLRRR (i : Nat) : Clause :=
  if i < 1330 then databaseLRLLRLRRRL i else databaseLRLLRLRRRR i

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  if i < 1326 then databaseLRLLRLRRL i else databaseLRLLRLRRR i

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  if i < 1317 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  if i < 1300 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLLL (i : Nat) : Clause :=
  if i == 1335 then [(7, false), (24, false), (41, false), (58, false), (75, false)] else
  if i == 1336 then [(8, false), (25, false), (42, false), (59, false), (76, false)] else
  if i == 1337 then [(9, false), (26, false), (43, false), (60, false), (77, false)] else
  if i == 1338 then [(10, false), (27, false), (44, false), (61, false), (78, false)] else
  if i == 1339 then [(11, false), (28, false), (45, false), (62, false), (79, false)] else
  if i == 1340 then [(12, false), (29, false), (46, false), (63, false), (80, false)] else
  if i == 1341 then [(13, false), (30, false), (47, false), (64, false), (81, false)] else
  if i == 1342 then [(14, false), (31, false), (48, false), (65, false), (82, false)] else
  []

noncomputable def databaseLRLLRRLLRL (i : Nat) : Clause :=
  if i == 1343 then [(15, false), (32, false), (49, false), (66, false), (83, false)] else
  if i == 1344 then [(16, false), (33, false), (50, false), (67, false), (84, false)] else
  if i == 1345 then [(17, false), (34, false), (51, false), (68, false), (85, false)] else
  if i == 1346 then [(18, false), (35, false), (52, false), (69, false), (86, false)] else
  []

noncomputable def databaseLRLLRRLLRR (i : Nat) : Clause :=
  if i == 1347 then [(19, false), (36, false), (53, false), (70, false), (87, false)] else
  if i == 1348 then [(20, false), (37, false), (54, false), (71, false), (88, false)] else
  if i == 1349 then [(21, false), (38, false), (55, false), (72, false), (89, false)] else
  if i == 1350 then [(22, false), (39, false), (56, false), (73, false), (90, false)] else
  if i == 1351 then [(23, false), (40, false), (57, false), (74, false), (91, false)] else
  []

noncomputable def databaseLRLLRRLLR (i : Nat) : Clause :=
  if i < 1347 then databaseLRLLRRLLRL i else databaseLRLLRRLLRR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  if i < 1343 then databaseLRLLRRLLL i else databaseLRLLRRLLR i

noncomputable def databaseLRLLRRLRLL (i : Nat) : Clause :=
  if i == 1352 then [(24, false), (41, false), (58, false), (75, false), (92, false)] else
  if i == 1353 then [(25, false), (42, false), (59, false), (76, false), (93, false)] else
  if i == 1354 then [(26, false), (43, false), (60, false), (77, false), (94, false)] else
  if i == 1355 then [(27, false), (44, false), (61, false), (78, false), (95, false)] else
  []

noncomputable def databaseLRLLRRLRLR (i : Nat) : Clause :=
  if i == 1356 then [(28, false), (45, false), (62, false), (79, false), (96, false)] else
  if i == 1357 then [(29, false), (46, false), (63, false), (80, false), (97, false)] else
  if i == 1358 then [(30, false), (47, false), (64, false), (81, false), (98, false)] else
  if i == 1359 then [(31, false), (48, false), (65, false), (82, false), (99, false)] else
  if i == 1360 then [(32, false), (49, false), (66, false), (83, false), (100, false)] else
  []

noncomputable def databaseLRLLRRLRL (i : Nat) : Clause :=
  if i < 1356 then databaseLRLLRRLRLL i else databaseLRLLRRLRLR i

noncomputable def databaseLRLLRRLRRL (i : Nat) : Clause :=
  if i == 1361 then [(33, false), (50, false), (67, false), (84, false), (101, false)] else
  if i == 1362 then [(34, false), (51, false), (68, false), (85, false), (102, false)] else
  if i == 1363 then [(35, false), (52, false), (69, false), (86, false), (103, false)] else
  if i == 1364 then [(36, false), (53, false), (70, false), (87, false), (104, false)] else
  []

noncomputable def databaseLRLLRRLRRR (i : Nat) : Clause :=
  if i == 1365 then [(37, false), (54, false), (71, false), (88, false), (105, false)] else
  if i == 1366 then [(38, false), (55, false), (72, false), (89, false), (106, false)] else
  if i == 1367 then [(39, false), (56, false), (73, false), (90, false), (107, false)] else
  if i == 1368 then [(40, false), (57, false), (74, false), (91, false), (108, false)] else
  if i == 1369 then [(41, false), (58, false), (75, false), (92, false), (109, false)] else
  []

noncomputable def databaseLRLLRRLRR (i : Nat) : Clause :=
  if i < 1365 then databaseLRLLRRLRRL i else databaseLRLLRRLRRR i

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  if i < 1361 then databaseLRLLRRLRL i else databaseLRLLRRLRR i

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  if i < 1352 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRLLL (i : Nat) : Clause :=
  if i == 1370 then [(42, false), (59, false), (76, false), (93, false), (110, false)] else
  if i == 1371 then [(43, false), (60, false), (77, false), (94, false), (111, false)] else
  if i == 1372 then [(44, false), (61, false), (78, false), (95, false), (112, false)] else
  if i == 1373 then [(45, false), (62, false), (79, false), (96, false), (113, false)] else
  []

noncomputable def databaseLRLLRRRLLR (i : Nat) : Clause :=
  if i == 1374 then [(46, false), (63, false), (80, false), (97, false), (114, false)] else
  if i == 1375 then [(47, false), (64, false), (81, false), (98, false), (115, false)] else
  if i == 1376 then [(48, false), (65, false), (82, false), (99, false), (116, false)] else
  if i == 1377 then [(0, false), (18, false), (36, false), (54, false), (72, false)] else
  if i == 1378 then [(1, false), (19, false), (37, false), (55, false), (73, false)] else
  []

noncomputable def databaseLRLLRRRLL (i : Nat) : Clause :=
  if i < 1374 then databaseLRLLRRRLLL i else databaseLRLLRRRLLR i

noncomputable def databaseLRLLRRRLRL (i : Nat) : Clause :=
  if i == 1379 then [(2, false), (20, false), (38, false), (56, false), (74, false)] else
  if i == 1380 then [(3, false), (21, false), (39, false), (57, false), (75, false)] else
  if i == 1381 then [(4, false), (22, false), (40, false), (58, false), (76, false)] else
  if i == 1382 then [(5, false), (23, false), (41, false), (59, false), (77, false)] else
  []

noncomputable def databaseLRLLRRRLRR (i : Nat) : Clause :=
  if i == 1383 then [(6, false), (24, false), (42, false), (60, false), (78, false)] else
  if i == 1384 then [(7, false), (25, false), (43, false), (61, false), (79, false)] else
  if i == 1385 then [(8, false), (26, false), (44, false), (62, false), (80, false)] else
  if i == 1386 then [(9, false), (27, false), (45, false), (63, false), (81, false)] else
  if i == 1387 then [(10, false), (28, false), (46, false), (64, false), (82, false)] else
  []

noncomputable def databaseLRLLRRRLR (i : Nat) : Clause :=
  if i < 1383 then databaseLRLLRRRLRL i else databaseLRLLRRRLRR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  if i < 1379 then databaseLRLLRRRLL i else databaseLRLLRRRLR i

noncomputable def databaseLRLLRRRRLL (i : Nat) : Clause :=
  if i == 1388 then [(11, false), (29, false), (47, false), (65, false), (83, false)] else
  if i == 1389 then [(12, false), (30, false), (48, false), (66, false), (84, false)] else
  if i == 1390 then [(13, false), (31, false), (49, false), (67, false), (85, false)] else
  if i == 1391 then [(14, false), (32, false), (50, false), (68, false), (86, false)] else
  []

noncomputable def databaseLRLLRRRRLR (i : Nat) : Clause :=
  if i == 1392 then [(15, false), (33, false), (51, false), (69, false), (87, false)] else
  if i == 1393 then [(16, false), (34, false), (52, false), (70, false), (88, false)] else
  if i == 1394 then [(17, false), (35, false), (53, false), (71, false), (89, false)] else
  if i == 1395 then [(18, false), (36, false), (54, false), (72, false), (90, false)] else
  if i == 1396 then [(19, false), (37, false), (55, false), (73, false), (91, false)] else
  []

noncomputable def databaseLRLLRRRRL (i : Nat) : Clause :=
  if i < 1392 then databaseLRLLRRRRLL i else databaseLRLLRRRRLR i

noncomputable def databaseLRLLRRRRRL (i : Nat) : Clause :=
  if i == 1397 then [(20, false), (38, false), (56, false), (74, false), (92, false)] else
  if i == 1398 then [(21, false), (39, false), (57, false), (75, false), (93, false)] else
  if i == 1399 then [(22, false), (40, false), (58, false), (76, false), (94, false)] else
  if i == 1400 then [(23, false), (41, false), (59, false), (77, false), (95, false)] else
  []

noncomputable def databaseLRLLRRRRRR (i : Nat) : Clause :=
  if i == 1401 then [(24, false), (42, false), (60, false), (78, false), (96, false)] else
  if i == 1402 then [(25, false), (43, false), (61, false), (79, false), (97, false)] else
  if i == 1403 then [(26, false), (44, false), (62, false), (80, false), (98, false)] else
  if i == 1404 then [(27, false), (45, false), (63, false), (81, false), (99, false)] else
  if i == 1405 then [(28, false), (46, false), (64, false), (82, false), (100, false)] else
  []

noncomputable def databaseLRLLRRRRR (i : Nat) : Clause :=
  if i < 1401 then databaseLRLLRRRRRL i else databaseLRLLRRRRRR i

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  if i < 1397 then databaseLRLLRRRRL i else databaseLRLLRRRRR i

noncomputable def databaseLRLLRRR (i : Nat) : Clause :=
  if i < 1388 then databaseLRLLRRRL i else databaseLRLLRRRR i

noncomputable def databaseLRLLRR (i : Nat) : Clause :=
  if i < 1370 then databaseLRLLRRL i else databaseLRLLRRR i

noncomputable def databaseLRLLR (i : Nat) : Clause :=
  if i < 1335 then databaseLRLLRL i else databaseLRLLRR i

noncomputable def databaseLRLL (i : Nat) : Clause :=
  if i < 1265 then databaseLRLLL i else databaseLRLLR i

noncomputable def databaseLRLRLLLLL (i : Nat) : Clause :=
  if i == 1406 then [(29, false), (47, false), (65, false), (83, false), (101, false)] else
  if i == 1407 then [(30, false), (48, false), (66, false), (84, false), (102, false)] else
  if i == 1408 then [(31, false), (49, false), (67, false), (85, false), (103, false)] else
  if i == 1409 then [(32, false), (50, false), (68, false), (86, false), (104, false)] else
  if i == 1410 then [(33, false), (51, false), (69, false), (87, false), (105, false)] else
  if i == 1411 then [(34, false), (52, false), (70, false), (88, false), (106, false)] else
  if i == 1412 then [(35, false), (53, false), (71, false), (89, false), (107, false)] else
  if i == 1413 then [(36, false), (54, false), (72, false), (90, false), (108, false)] else
  []

noncomputable def databaseLRLRLLLLRL (i : Nat) : Clause :=
  if i == 1414 then [(37, false), (55, false), (73, false), (91, false), (109, false)] else
  if i == 1415 then [(38, false), (56, false), (74, false), (92, false), (110, false)] else
  if i == 1416 then [(39, false), (57, false), (75, false), (93, false), (111, false)] else
  if i == 1417 then [(40, false), (58, false), (76, false), (94, false), (112, false)] else
  []

noncomputable def databaseLRLRLLLLRR (i : Nat) : Clause :=
  if i == 1418 then [(41, false), (59, false), (77, false), (95, false), (113, false)] else
  if i == 1419 then [(42, false), (60, false), (78, false), (96, false), (114, false)] else
  if i == 1420 then [(43, false), (61, false), (79, false), (97, false), (115, false)] else
  if i == 1421 then [(44, false), (62, false), (80, false), (98, false), (116, false)] else
  if i == 1422 then [(0, false), (19, false), (38, false), (57, false), (76, false)] else
  []

noncomputable def databaseLRLRLLLLR (i : Nat) : Clause :=
  if i < 1418 then databaseLRLRLLLLRL i else databaseLRLRLLLLRR i

noncomputable def databaseLRLRLLLL (i : Nat) : Clause :=
  if i < 1414 then databaseLRLRLLLLL i else databaseLRLRLLLLR i

noncomputable def databaseLRLRLLLRLL (i : Nat) : Clause :=
  if i == 1423 then [(1, false), (20, false), (39, false), (58, false), (77, false)] else
  if i == 1424 then [(2, false), (21, false), (40, false), (59, false), (78, false)] else
  if i == 1425 then [(3, false), (22, false), (41, false), (60, false), (79, false)] else
  if i == 1426 then [(4, false), (23, false), (42, false), (61, false), (80, false)] else
  []

noncomputable def databaseLRLRLLLRLR (i : Nat) : Clause :=
  if i == 1427 then [(5, false), (24, false), (43, false), (62, false), (81, false)] else
  if i == 1428 then [(6, false), (25, false), (44, false), (63, false), (82, false)] else
  if i == 1429 then [(7, false), (26, false), (45, false), (64, false), (83, false)] else
  if i == 1430 then [(8, false), (27, false), (46, false), (65, false), (84, false)] else
  if i == 1431 then [(9, false), (28, false), (47, false), (66, false), (85, false)] else
  []

noncomputable def databaseLRLRLLLRL (i : Nat) : Clause :=
  if i < 1427 then databaseLRLRLLLRLL i else databaseLRLRLLLRLR i

noncomputable def databaseLRLRLLLRRL (i : Nat) : Clause :=
  if i == 1432 then [(10, false), (29, false), (48, false), (67, false), (86, false)] else
  if i == 1433 then [(11, false), (30, false), (49, false), (68, false), (87, false)] else
  if i == 1434 then [(12, false), (31, false), (50, false), (69, false), (88, false)] else
  if i == 1435 then [(13, false), (32, false), (51, false), (70, false), (89, false)] else
  []

noncomputable def databaseLRLRLLLRRR (i : Nat) : Clause :=
  if i == 1436 then [(14, false), (33, false), (52, false), (71, false), (90, false)] else
  if i == 1437 then [(15, false), (34, false), (53, false), (72, false), (91, false)] else
  if i == 1438 then [(16, false), (35, false), (54, false), (73, false), (92, false)] else
  if i == 1439 then [(17, false), (36, false), (55, false), (74, false), (93, false)] else
  if i == 1440 then [(18, false), (37, false), (56, false), (75, false), (94, false)] else
  []

noncomputable def databaseLRLRLLLRR (i : Nat) : Clause :=
  if i < 1436 then databaseLRLRLLLRRL i else databaseLRLRLLLRRR i

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  if i < 1432 then databaseLRLRLLLRL i else databaseLRLRLLLRR i

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  if i < 1423 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRLL (i : Nat) : Clause :=
  if i == 1441 then [(19, false), (38, false), (57, false), (76, false), (95, false)] else
  if i == 1442 then [(20, false), (39, false), (58, false), (77, false), (96, false)] else
  if i == 1443 then [(21, false), (40, false), (59, false), (78, false), (97, false)] else
  if i == 1444 then [(22, false), (41, false), (60, false), (79, false), (98, false)] else
  if i == 1445 then [(23, false), (42, false), (61, false), (80, false), (99, false)] else
  if i == 1446 then [(24, false), (43, false), (62, false), (81, false), (100, false)] else
  if i == 1447 then [(25, false), (44, false), (63, false), (82, false), (101, false)] else
  if i == 1448 then [(26, false), (45, false), (64, false), (83, false), (102, false)] else
  []

noncomputable def databaseLRLRLLRLRL (i : Nat) : Clause :=
  if i == 1449 then [(27, false), (46, false), (65, false), (84, false), (103, false)] else
  if i == 1450 then [(28, false), (47, false), (66, false), (85, false), (104, false)] else
  if i == 1451 then [(29, false), (48, false), (67, false), (86, false), (105, false)] else
  if i == 1452 then [(30, false), (49, false), (68, false), (87, false), (106, false)] else
  []

noncomputable def databaseLRLRLLRLRR (i : Nat) : Clause :=
  if i == 1453 then [(31, false), (50, false), (69, false), (88, false), (107, false)] else
  if i == 1454 then [(32, false), (51, false), (70, false), (89, false), (108, false)] else
  if i == 1455 then [(33, false), (52, false), (71, false), (90, false), (109, false)] else
  if i == 1456 then [(34, false), (53, false), (72, false), (91, false), (110, false)] else
  if i == 1457 then [(35, false), (54, false), (73, false), (92, false), (111, false)] else
  []

noncomputable def databaseLRLRLLRLR (i : Nat) : Clause :=
  if i < 1453 then databaseLRLRLLRLRL i else databaseLRLRLLRLRR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  if i < 1449 then databaseLRLRLLRLL i else databaseLRLRLLRLR i

noncomputable def databaseLRLRLLRRLL (i : Nat) : Clause :=
  if i == 1458 then [(36, false), (55, false), (74, false), (93, false), (112, false)] else
  if i == 1459 then [(37, false), (56, false), (75, false), (94, false), (113, false)] else
  if i == 1460 then [(38, false), (57, false), (76, false), (95, false), (114, false)] else
  if i == 1461 then [(39, false), (58, false), (77, false), (96, false), (115, false)] else
  []

noncomputable def databaseLRLRLLRRLR (i : Nat) : Clause :=
  if i == 1462 then [(40, false), (59, false), (78, false), (97, false), (116, false)] else
  if i == 1463 then [(0, false), (20, false), (40, false), (60, false), (80, false)] else
  if i == 1464 then [(1, false), (21, false), (41, false), (61, false), (81, false)] else
  if i == 1465 then [(2, false), (22, false), (42, false), (62, false), (82, false)] else
  if i == 1466 then [(3, false), (23, false), (43, false), (63, false), (83, false)] else
  []

noncomputable def databaseLRLRLLRRL (i : Nat) : Clause :=
  if i < 1462 then databaseLRLRLLRRLL i else databaseLRLRLLRRLR i

noncomputable def databaseLRLRLLRRRL (i : Nat) : Clause :=
  if i == 1467 then [(4, false), (24, false), (44, false), (64, false), (84, false)] else
  if i == 1468 then [(5, false), (25, false), (45, false), (65, false), (85, false)] else
  if i == 1469 then [(6, false), (26, false), (46, false), (66, false), (86, false)] else
  if i == 1470 then [(7, false), (27, false), (47, false), (67, false), (87, false)] else
  []

noncomputable def databaseLRLRLLRRRR (i : Nat) : Clause :=
  if i == 1471 then [(8, false), (28, false), (48, false), (68, false), (88, false)] else
  if i == 1472 then [(9, false), (29, false), (49, false), (69, false), (89, false)] else
  if i == 1473 then [(10, false), (30, false), (50, false), (70, false), (90, false)] else
  if i == 1474 then [(11, false), (31, false), (51, false), (71, false), (91, false)] else
  if i == 1475 then [(12, false), (32, false), (52, false), (72, false), (92, false)] else
  []

noncomputable def databaseLRLRLLRRR (i : Nat) : Clause :=
  if i < 1471 then databaseLRLRLLRRRL i else databaseLRLRLLRRRR i

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  if i < 1467 then databaseLRLRLLRRL i else databaseLRLRLLRRR i

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  if i < 1458 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  if i < 1441 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLLL (i : Nat) : Clause :=
  if i == 1476 then [(13, false), (33, false), (53, false), (73, false), (93, false)] else
  if i == 1477 then [(14, false), (34, false), (54, false), (74, false), (94, false)] else
  if i == 1478 then [(15, false), (35, false), (55, false), (75, false), (95, false)] else
  if i == 1479 then [(16, false), (36, false), (56, false), (76, false), (96, false)] else
  if i == 1480 then [(17, false), (37, false), (57, false), (77, false), (97, false)] else
  if i == 1481 then [(18, false), (38, false), (58, false), (78, false), (98, false)] else
  if i == 1482 then [(19, false), (39, false), (59, false), (79, false), (99, false)] else
  if i == 1483 then [(20, false), (40, false), (60, false), (80, false), (100, false)] else
  []

noncomputable def databaseLRLRLRLLRL (i : Nat) : Clause :=
  if i == 1484 then [(21, false), (41, false), (61, false), (81, false), (101, false)] else
  if i == 1485 then [(22, false), (42, false), (62, false), (82, false), (102, false)] else
  if i == 1486 then [(23, false), (43, false), (63, false), (83, false), (103, false)] else
  if i == 1487 then [(24, false), (44, false), (64, false), (84, false), (104, false)] else
  []

noncomputable def databaseLRLRLRLLRR (i : Nat) : Clause :=
  if i == 1488 then [(25, false), (45, false), (65, false), (85, false), (105, false)] else
  if i == 1489 then [(26, false), (46, false), (66, false), (86, false), (106, false)] else
  if i == 1490 then [(27, false), (47, false), (67, false), (87, false), (107, false)] else
  if i == 1491 then [(28, false), (48, false), (68, false), (88, false), (108, false)] else
  if i == 1492 then [(29, false), (49, false), (69, false), (89, false), (109, false)] else
  []

noncomputable def databaseLRLRLRLLR (i : Nat) : Clause :=
  if i < 1488 then databaseLRLRLRLLRL i else databaseLRLRLRLLRR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  if i < 1484 then databaseLRLRLRLLL i else databaseLRLRLRLLR i

noncomputable def databaseLRLRLRLRLL (i : Nat) : Clause :=
  if i == 1493 then [(30, false), (50, false), (70, false), (90, false), (110, false)] else
  if i == 1494 then [(31, false), (51, false), (71, false), (91, false), (111, false)] else
  if i == 1495 then [(32, false), (52, false), (72, false), (92, false), (112, false)] else
  if i == 1496 then [(33, false), (53, false), (73, false), (93, false), (113, false)] else
  []

noncomputable def databaseLRLRLRLRLR (i : Nat) : Clause :=
  if i == 1497 then [(34, false), (54, false), (74, false), (94, false), (114, false)] else
  if i == 1498 then [(35, false), (55, false), (75, false), (95, false), (115, false)] else
  if i == 1499 then [(36, false), (56, false), (76, false), (96, false), (116, false)] else
  if i == 1500 then [(0, false), (21, false), (42, false), (63, false), (84, false)] else
  if i == 1501 then [(1, false), (22, false), (43, false), (64, false), (85, false)] else
  []

noncomputable def databaseLRLRLRLRL (i : Nat) : Clause :=
  if i < 1497 then databaseLRLRLRLRLL i else databaseLRLRLRLRLR i

noncomputable def databaseLRLRLRLRRL (i : Nat) : Clause :=
  if i == 1502 then [(2, false), (23, false), (44, false), (65, false), (86, false)] else
  if i == 1503 then [(3, false), (24, false), (45, false), (66, false), (87, false)] else
  if i == 1504 then [(4, false), (25, false), (46, false), (67, false), (88, false)] else
  if i == 1505 then [(5, false), (26, false), (47, false), (68, false), (89, false)] else
  []

noncomputable def databaseLRLRLRLRRR (i : Nat) : Clause :=
  if i == 1506 then [(6, false), (27, false), (48, false), (69, false), (90, false)] else
  if i == 1507 then [(7, false), (28, false), (49, false), (70, false), (91, false)] else
  if i == 1508 then [(8, false), (29, false), (50, false), (71, false), (92, false)] else
  if i == 1509 then [(9, false), (30, false), (51, false), (72, false), (93, false)] else
  if i == 1510 then [(10, false), (31, false), (52, false), (73, false), (94, false)] else
  []

noncomputable def databaseLRLRLRLRR (i : Nat) : Clause :=
  if i < 1506 then databaseLRLRLRLRRL i else databaseLRLRLRLRRR i

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  if i < 1502 then databaseLRLRLRLRL i else databaseLRLRLRLRR i

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  if i < 1493 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRLLL (i : Nat) : Clause :=
  if i == 1511 then [(11, false), (32, false), (53, false), (74, false), (95, false)] else
  if i == 1512 then [(12, false), (33, false), (54, false), (75, false), (96, false)] else
  if i == 1513 then [(13, false), (34, false), (55, false), (76, false), (97, false)] else
  if i == 1514 then [(14, false), (35, false), (56, false), (77, false), (98, false)] else
  []

noncomputable def databaseLRLRLRRLLR (i : Nat) : Clause :=
  if i == 1515 then [(15, false), (36, false), (57, false), (78, false), (99, false)] else
  if i == 1516 then [(16, false), (37, false), (58, false), (79, false), (100, false)] else
  if i == 1517 then [(17, false), (38, false), (59, false), (80, false), (101, false)] else
  if i == 1518 then [(18, false), (39, false), (60, false), (81, false), (102, false)] else
  if i == 1519 then [(19, false), (40, false), (61, false), (82, false), (103, false)] else
  []

noncomputable def databaseLRLRLRRLL (i : Nat) : Clause :=
  if i < 1515 then databaseLRLRLRRLLL i else databaseLRLRLRRLLR i

noncomputable def databaseLRLRLRRLRL (i : Nat) : Clause :=
  if i == 1520 then [(20, false), (41, false), (62, false), (83, false), (104, false)] else
  if i == 1521 then [(21, false), (42, false), (63, false), (84, false), (105, false)] else
  if i == 1522 then [(22, false), (43, false), (64, false), (85, false), (106, false)] else
  if i == 1523 then [(23, false), (44, false), (65, false), (86, false), (107, false)] else
  []

noncomputable def databaseLRLRLRRLRR (i : Nat) : Clause :=
  if i == 1524 then [(24, false), (45, false), (66, false), (87, false), (108, false)] else
  if i == 1525 then [(25, false), (46, false), (67, false), (88, false), (109, false)] else
  if i == 1526 then [(26, false), (47, false), (68, false), (89, false), (110, false)] else
  if i == 1527 then [(27, false), (48, false), (69, false), (90, false), (111, false)] else
  if i == 1528 then [(28, false), (49, false), (70, false), (91, false), (112, false)] else
  []

noncomputable def databaseLRLRLRRLR (i : Nat) : Clause :=
  if i < 1524 then databaseLRLRLRRLRL i else databaseLRLRLRRLRR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  if i < 1520 then databaseLRLRLRRLL i else databaseLRLRLRRLR i

noncomputable def databaseLRLRLRRRLL (i : Nat) : Clause :=
  if i == 1529 then [(29, false), (50, false), (71, false), (92, false), (113, false)] else
  if i == 1530 then [(30, false), (51, false), (72, false), (93, false), (114, false)] else
  if i == 1531 then [(31, false), (52, false), (73, false), (94, false), (115, false)] else
  if i == 1532 then [(32, false), (53, false), (74, false), (95, false), (116, false)] else
  []

noncomputable def databaseLRLRLRRRLR (i : Nat) : Clause :=
  if i == 1533 then [(0, false), (22, false), (44, false), (66, false), (88, false)] else
  if i == 1534 then [(1, false), (23, false), (45, false), (67, false), (89, false)] else
  if i == 1535 then [(2, false), (24, false), (46, false), (68, false), (90, false)] else
  if i == 1536 then [(3, false), (25, false), (47, false), (69, false), (91, false)] else
  if i == 1537 then [(4, false), (26, false), (48, false), (70, false), (92, false)] else
  []

noncomputable def databaseLRLRLRRRL (i : Nat) : Clause :=
  if i < 1533 then databaseLRLRLRRRLL i else databaseLRLRLRRRLR i

noncomputable def databaseLRLRLRRRRL (i : Nat) : Clause :=
  if i == 1538 then [(5, false), (27, false), (49, false), (71, false), (93, false)] else
  if i == 1539 then [(6, false), (28, false), (50, false), (72, false), (94, false)] else
  if i == 1540 then [(7, false), (29, false), (51, false), (73, false), (95, false)] else
  if i == 1541 then [(8, false), (30, false), (52, false), (74, false), (96, false)] else
  []

noncomputable def databaseLRLRLRRRRR (i : Nat) : Clause :=
  if i == 1542 then [(9, false), (31, false), (53, false), (75, false), (97, false)] else
  if i == 1543 then [(10, false), (32, false), (54, false), (76, false), (98, false)] else
  if i == 1544 then [(11, false), (33, false), (55, false), (77, false), (99, false)] else
  if i == 1545 then [(12, false), (34, false), (56, false), (78, false), (100, false)] else
  if i == 1546 then [(13, false), (35, false), (57, false), (79, false), (101, false)] else
  []

noncomputable def databaseLRLRLRRRR (i : Nat) : Clause :=
  if i < 1542 then databaseLRLRLRRRRL i else databaseLRLRLRRRRR i

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  if i < 1538 then databaseLRLRLRRRL i else databaseLRLRLRRRR i

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  if i < 1529 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  if i < 1511 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  if i < 1476 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLLL (i : Nat) : Clause :=
  if i == 1547 then [(14, false), (36, false), (58, false), (80, false), (102, false)] else
  if i == 1548 then [(15, false), (37, false), (59, false), (81, false), (103, false)] else
  if i == 1549 then [(16, false), (38, false), (60, false), (82, false), (104, false)] else
  if i == 1550 then [(17, false), (39, false), (61, false), (83, false), (105, false)] else
  if i == 1551 then [(18, false), (40, false), (62, false), (84, false), (106, false)] else
  if i == 1552 then [(19, false), (41, false), (63, false), (85, false), (107, false)] else
  if i == 1553 then [(20, false), (42, false), (64, false), (86, false), (108, false)] else
  if i == 1554 then [(21, false), (43, false), (65, false), (87, false), (109, false)] else
  []

noncomputable def databaseLRLRRLLLRL (i : Nat) : Clause :=
  if i == 1555 then [(22, false), (44, false), (66, false), (88, false), (110, false)] else
  if i == 1556 then [(23, false), (45, false), (67, false), (89, false), (111, false)] else
  if i == 1557 then [(24, false), (46, false), (68, false), (90, false), (112, false)] else
  if i == 1558 then [(25, false), (47, false), (69, false), (91, false), (113, false)] else
  []

noncomputable def databaseLRLRRLLLRR (i : Nat) : Clause :=
  if i == 1559 then [(26, false), (48, false), (70, false), (92, false), (114, false)] else
  if i == 1560 then [(27, false), (49, false), (71, false), (93, false), (115, false)] else
  if i == 1561 then [(28, false), (50, false), (72, false), (94, false), (116, false)] else
  if i == 1562 then [(0, false), (23, false), (46, false), (69, false), (92, false)] else
  if i == 1563 then [(1, false), (24, false), (47, false), (70, false), (93, false)] else
  []

noncomputable def databaseLRLRRLLLR (i : Nat) : Clause :=
  if i < 1559 then databaseLRLRRLLLRL i else databaseLRLRRLLLRR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  if i < 1555 then databaseLRLRRLLLL i else databaseLRLRRLLLR i

noncomputable def databaseLRLRRLLRLL (i : Nat) : Clause :=
  if i == 1564 then [(2, false), (25, false), (48, false), (71, false), (94, false)] else
  if i == 1565 then [(3, false), (26, false), (49, false), (72, false), (95, false)] else
  if i == 1566 then [(4, false), (27, false), (50, false), (73, false), (96, false)] else
  if i == 1567 then [(5, false), (28, false), (51, false), (74, false), (97, false)] else
  []

noncomputable def databaseLRLRRLLRLR (i : Nat) : Clause :=
  if i == 1568 then [(6, false), (29, false), (52, false), (75, false), (98, false)] else
  if i == 1569 then [(7, false), (30, false), (53, false), (76, false), (99, false)] else
  if i == 1570 then [(8, false), (31, false), (54, false), (77, false), (100, false)] else
  if i == 1571 then [(9, false), (32, false), (55, false), (78, false), (101, false)] else
  if i == 1572 then [(10, false), (33, false), (56, false), (79, false), (102, false)] else
  []

noncomputable def databaseLRLRRLLRL (i : Nat) : Clause :=
  if i < 1568 then databaseLRLRRLLRLL i else databaseLRLRRLLRLR i

noncomputable def databaseLRLRRLLRRL (i : Nat) : Clause :=
  if i == 1573 then [(11, false), (34, false), (57, false), (80, false), (103, false)] else
  if i == 1574 then [(12, false), (35, false), (58, false), (81, false), (104, false)] else
  if i == 1575 then [(13, false), (36, false), (59, false), (82, false), (105, false)] else
  if i == 1576 then [(14, false), (37, false), (60, false), (83, false), (106, false)] else
  []

noncomputable def databaseLRLRRLLRRR (i : Nat) : Clause :=
  if i == 1577 then [(15, false), (38, false), (61, false), (84, false), (107, false)] else
  if i == 1578 then [(16, false), (39, false), (62, false), (85, false), (108, false)] else
  if i == 1579 then [(17, false), (40, false), (63, false), (86, false), (109, false)] else
  if i == 1580 then [(18, false), (41, false), (64, false), (87, false), (110, false)] else
  if i == 1581 then [(19, false), (42, false), (65, false), (88, false), (111, false)] else
  []

noncomputable def databaseLRLRRLLRR (i : Nat) : Clause :=
  if i < 1577 then databaseLRLRRLLRRL i else databaseLRLRRLLRRR i

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  if i < 1573 then databaseLRLRRLLRL i else databaseLRLRRLLRR i

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  if i < 1564 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRLL (i : Nat) : Clause :=
  if i == 1582 then [(20, false), (43, false), (66, false), (89, false), (112, false)] else
  if i == 1583 then [(21, false), (44, false), (67, false), (90, false), (113, false)] else
  if i == 1584 then [(22, false), (45, false), (68, false), (91, false), (114, false)] else
  if i == 1585 then [(23, false), (46, false), (69, false), (92, false), (115, false)] else
  if i == 1586 then [(24, false), (47, false), (70, false), (93, false), (116, false)] else
  if i == 1587 then [(0, false), (24, false), (48, false), (72, false), (96, false)] else
  if i == 1588 then [(1, false), (25, false), (49, false), (73, false), (97, false)] else
  if i == 1589 then [(2, false), (26, false), (50, false), (74, false), (98, false)] else
  []

noncomputable def databaseLRLRRLRLRL (i : Nat) : Clause :=
  if i == 1590 then [(3, false), (27, false), (51, false), (75, false), (99, false)] else
  if i == 1591 then [(4, false), (28, false), (52, false), (76, false), (100, false)] else
  if i == 1592 then [(5, false), (29, false), (53, false), (77, false), (101, false)] else
  if i == 1593 then [(6, false), (30, false), (54, false), (78, false), (102, false)] else
  []

noncomputable def databaseLRLRRLRLRR (i : Nat) : Clause :=
  if i == 1594 then [(7, false), (31, false), (55, false), (79, false), (103, false)] else
  if i == 1595 then [(8, false), (32, false), (56, false), (80, false), (104, false)] else
  if i == 1596 then [(9, false), (33, false), (57, false), (81, false), (105, false)] else
  if i == 1597 then [(10, false), (34, false), (58, false), (82, false), (106, false)] else
  if i == 1598 then [(11, false), (35, false), (59, false), (83, false), (107, false)] else
  []

noncomputable def databaseLRLRRLRLR (i : Nat) : Clause :=
  if i < 1594 then databaseLRLRRLRLRL i else databaseLRLRRLRLRR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  if i < 1590 then databaseLRLRRLRLL i else databaseLRLRRLRLR i

noncomputable def databaseLRLRRLRRLL (i : Nat) : Clause :=
  if i == 1599 then [(12, false), (36, false), (60, false), (84, false), (108, false)] else
  if i == 1600 then [(13, false), (37, false), (61, false), (85, false), (109, false)] else
  if i == 1601 then [(14, false), (38, false), (62, false), (86, false), (110, false)] else
  if i == 1602 then [(15, false), (39, false), (63, false), (87, false), (111, false)] else
  []

noncomputable def databaseLRLRRLRRLR (i : Nat) : Clause :=
  if i == 1603 then [(16, false), (40, false), (64, false), (88, false), (112, false)] else
  if i == 1604 then [(17, false), (41, false), (65, false), (89, false), (113, false)] else
  if i == 1605 then [(18, false), (42, false), (66, false), (90, false), (114, false)] else
  if i == 1606 then [(19, false), (43, false), (67, false), (91, false), (115, false)] else
  if i == 1607 then [(20, false), (44, false), (68, false), (92, false), (116, false)] else
  []

noncomputable def databaseLRLRRLRRL (i : Nat) : Clause :=
  if i < 1603 then databaseLRLRRLRRLL i else databaseLRLRRLRRLR i

noncomputable def databaseLRLRRLRRRL (i : Nat) : Clause :=
  if i == 1608 then [(0, false), (25, false), (50, false), (75, false), (100, false)] else
  if i == 1609 then [(1, false), (26, false), (51, false), (76, false), (101, false)] else
  if i == 1610 then [(2, false), (27, false), (52, false), (77, false), (102, false)] else
  if i == 1611 then [(3, false), (28, false), (53, false), (78, false), (103, false)] else
  []

noncomputable def databaseLRLRRLRRRR (i : Nat) : Clause :=
  if i == 1612 then [(4, false), (29, false), (54, false), (79, false), (104, false)] else
  if i == 1613 then [(5, false), (30, false), (55, false), (80, false), (105, false)] else
  if i == 1614 then [(6, false), (31, false), (56, false), (81, false), (106, false)] else
  if i == 1615 then [(7, false), (32, false), (57, false), (82, false), (107, false)] else
  if i == 1616 then [(8, false), (33, false), (58, false), (83, false), (108, false)] else
  []

noncomputable def databaseLRLRRLRRR (i : Nat) : Clause :=
  if i < 1612 then databaseLRLRRLRRRL i else databaseLRLRRLRRRR i

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  if i < 1608 then databaseLRLRRLRRL i else databaseLRLRRLRRR i

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  if i < 1599 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  if i < 1582 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLLL (i : Nat) : Clause :=
  if i == 1617 then [(9, false), (34, false), (59, false), (84, false), (109, false)] else
  if i == 1618 then [(10, false), (35, false), (60, false), (85, false), (110, false)] else
  if i == 1619 then [(11, false), (36, false), (61, false), (86, false), (111, false)] else
  if i == 1620 then [(12, false), (37, false), (62, false), (87, false), (112, false)] else
  if i == 1621 then [(13, false), (38, false), (63, false), (88, false), (113, false)] else
  if i == 1622 then [(14, false), (39, false), (64, false), (89, false), (114, false)] else
  if i == 1623 then [(15, false), (40, false), (65, false), (90, false), (115, false)] else
  if i == 1624 then [(16, false), (41, false), (66, false), (91, false), (116, false)] else
  []

noncomputable def databaseLRLRRRLLRL (i : Nat) : Clause :=
  if i == 1625 then [(0, false), (26, false), (52, false), (78, false), (104, false)] else
  if i == 1626 then [(1, false), (27, false), (53, false), (79, false), (105, false)] else
  if i == 1627 then [(2, false), (28, false), (54, false), (80, false), (106, false)] else
  if i == 1628 then [(3, false), (29, false), (55, false), (81, false), (107, false)] else
  []

noncomputable def databaseLRLRRRLLRR (i : Nat) : Clause :=
  if i == 1629 then [(4, false), (30, false), (56, false), (82, false), (108, false)] else
  if i == 1630 then [(5, false), (31, false), (57, false), (83, false), (109, false)] else
  if i == 1631 then [(6, false), (32, false), (58, false), (84, false), (110, false)] else
  if i == 1632 then [(7, false), (33, false), (59, false), (85, false), (111, false)] else
  if i == 1633 then [(8, false), (34, false), (60, false), (86, false), (112, false)] else
  []

noncomputable def databaseLRLRRRLLR (i : Nat) : Clause :=
  if i < 1629 then databaseLRLRRRLLRL i else databaseLRLRRRLLRR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  if i < 1625 then databaseLRLRRRLLL i else databaseLRLRRRLLR i

noncomputable def databaseLRLRRRLRLL (i : Nat) : Clause :=
  if i == 1634 then [(9, false), (35, false), (61, false), (87, false), (113, false)] else
  if i == 1635 then [(10, false), (36, false), (62, false), (88, false), (114, false)] else
  if i == 1636 then [(11, false), (37, false), (63, false), (89, false), (115, false)] else
  if i == 1637 then [(12, false), (38, false), (64, false), (90, false), (116, false)] else
  []

noncomputable def databaseLRLRRRLRLR (i : Nat) : Clause :=
  if i == 1638 then [(0, false), (27, false), (54, false), (81, false), (108, false)] else
  if i == 1639 then [(1, false), (28, false), (55, false), (82, false), (109, false)] else
  if i == 1640 then [(2, false), (29, false), (56, false), (83, false), (110, false)] else
  if i == 1641 then [(3, false), (30, false), (57, false), (84, false), (111, false)] else
  if i == 1642 then [(4, false), (31, false), (58, false), (85, false), (112, false)] else
  []

noncomputable def databaseLRLRRRLRL (i : Nat) : Clause :=
  if i < 1638 then databaseLRLRRRLRLL i else databaseLRLRRRLRLR i

noncomputable def databaseLRLRRRLRRL (i : Nat) : Clause :=
  if i == 1643 then [(5, false), (32, false), (59, false), (86, false), (113, false)] else
  if i == 1644 then [(6, false), (33, false), (60, false), (87, false), (114, false)] else
  if i == 1645 then [(7, false), (34, false), (61, false), (88, false), (115, false)] else
  if i == 1646 then [(8, false), (35, false), (62, false), (89, false), (116, false)] else
  []

noncomputable def databaseLRLRRRLRRR (i : Nat) : Clause :=
  if i == 1647 then [(0, false), (28, false), (56, false), (84, false), (112, false)] else
  if i == 1648 then [(1, false), (29, false), (57, false), (85, false), (113, false)] else
  if i == 1649 then [(2, false), (30, false), (58, false), (86, false), (114, false)] else
  if i == 1650 then [(3, false), (31, false), (59, false), (87, false), (115, false)] else
  if i == 1651 then [(4, false), (32, false), (60, false), (88, false), (116, false)] else
  []

noncomputable def databaseLRLRRRLRR (i : Nat) : Clause :=
  if i < 1647 then databaseLRLRRRLRRL i else databaseLRLRRRLRRR i

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  if i < 1643 then databaseLRLRRRLRL i else databaseLRLRRRLRR i

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  if i < 1634 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRLLL (i : Nat) : Clause :=
  if i == 1652 then [(0, false), (29, false), (58, false), (87, false), (116, false)] else
  if i == 1653 then [(57, true), (59, true)] else
  if i == 1654 then [(117, false), (57, true)] else
  if i == 1655 then [(117, false), (59, true)] else
  []

noncomputable def databaseLRLRRRRLLR (i : Nat) : Clause :=
  if i == 1656 then [(57, false), (59, false), (117, true)] else
  if i == 1657 then [(56, true), (60, true)] else
  if i == 1658 then [(118, false), (56, true)] else
  if i == 1659 then [(118, false), (60, true)] else
  if i == 1660 then [(56, false), (60, false), (118, true)] else
  []

noncomputable def databaseLRLRRRRLL (i : Nat) : Clause :=
  if i < 1656 then databaseLRLRRRRLLL i else databaseLRLRRRRLLR i

noncomputable def databaseLRLRRRRLRL (i : Nat) : Clause :=
  if i == 1661 then [(55, true), (61, true)] else
  if i == 1662 then [(119, false), (55, true)] else
  if i == 1663 then [(119, false), (61, true)] else
  if i == 1664 then [(55, false), (61, false), (119, true)] else
  []

noncomputable def databaseLRLRRRRLRR (i : Nat) : Clause :=
  if i == 1665 then [(54, true), (62, true)] else
  if i == 1666 then [(120, false), (54, true)] else
  if i == 1667 then [(120, false), (62, true)] else
  if i == 1668 then [(54, false), (62, false), (120, true)] else
  if i == 1669 then [(53, true), (63, true)] else
  []

noncomputable def databaseLRLRRRRLR (i : Nat) : Clause :=
  if i < 1665 then databaseLRLRRRRLRL i else databaseLRLRRRRLRR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  if i < 1661 then databaseLRLRRRRLL i else databaseLRLRRRRLR i

noncomputable def databaseLRLRRRRRLL (i : Nat) : Clause :=
  if i == 1670 then [(121, false), (53, true)] else
  if i == 1671 then [(121, false), (63, true)] else
  if i == 1672 then [(53, false), (63, false), (121, true)] else
  if i == 1673 then [(52, true), (64, true)] else
  []

noncomputable def databaseLRLRRRRRLR (i : Nat) : Clause :=
  if i == 1674 then [(122, false), (52, true)] else
  if i == 1675 then [(122, false), (64, true)] else
  if i == 1676 then [(52, false), (64, false), (122, true)] else
  if i == 1677 then [(51, true), (65, true)] else
  if i == 1678 then [(123, false), (51, true)] else
  []

noncomputable def databaseLRLRRRRRL (i : Nat) : Clause :=
  if i < 1674 then databaseLRLRRRRRLL i else databaseLRLRRRRRLR i

noncomputable def databaseLRLRRRRRRL (i : Nat) : Clause :=
  if i == 1679 then [(123, false), (65, true)] else
  if i == 1680 then [(51, false), (65, false), (123, true)] else
  if i == 1681 then [(50, true), (66, true)] else
  if i == 1682 then [(124, false), (50, true)] else
  []

noncomputable def databaseLRLRRRRRRR (i : Nat) : Clause :=
  if i == 1683 then [(124, false), (66, true)] else
  if i == 1684 then [(50, false), (66, false), (124, true)] else
  if i == 1685 then [(49, true), (67, true)] else
  if i == 1686 then [(125, false), (49, true)] else
  if i == 1687 then [(125, false), (67, true)] else
  []

noncomputable def databaseLRLRRRRRR (i : Nat) : Clause :=
  if i < 1683 then databaseLRLRRRRRRL i else databaseLRLRRRRRRR i

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  if i < 1679 then databaseLRLRRRRRL i else databaseLRLRRRRRR i

noncomputable def databaseLRLRRRR (i : Nat) : Clause :=
  if i < 1670 then databaseLRLRRRRL i else databaseLRLRRRRR i

noncomputable def databaseLRLRRR (i : Nat) : Clause :=
  if i < 1652 then databaseLRLRRRL i else databaseLRLRRRR i

noncomputable def databaseLRLRR (i : Nat) : Clause :=
  if i < 1617 then databaseLRLRRL i else databaseLRLRRR i

noncomputable def databaseLRLR (i : Nat) : Clause :=
  if i < 1547 then databaseLRLRL i else databaseLRLRR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  if i < 1406 then databaseLRLL i else databaseLRLR i

noncomputable def databaseLRRLLLLLL (i : Nat) : Clause :=
  if i == 1688 then [(49, false), (67, false), (125, true)] else
  if i == 1689 then [(48, true), (68, true)] else
  if i == 1690 then [(126, false), (48, true)] else
  if i == 1691 then [(126, false), (68, true)] else
  if i == 1692 then [(48, false), (68, false), (126, true)] else
  if i == 1693 then [(47, true), (69, true)] else
  if i == 1694 then [(127, false), (47, true)] else
  if i == 1695 then [(127, false), (69, true)] else
  []

noncomputable def databaseLRRLLLLLRL (i : Nat) : Clause :=
  if i == 1696 then [(47, false), (69, false), (127, true)] else
  if i == 1697 then [(46, true), (70, true)] else
  if i == 1698 then [(128, false), (46, true)] else
  if i == 1699 then [(128, false), (70, true)] else
  []

noncomputable def databaseLRRLLLLLRR (i : Nat) : Clause :=
  if i == 1700 then [(46, false), (70, false), (128, true)] else
  if i == 1701 then [(45, true), (71, true)] else
  if i == 1702 then [(129, false), (45, true)] else
  if i == 1703 then [(129, false), (71, true)] else
  if i == 1704 then [(45, false), (71, false), (129, true)] else
  []

noncomputable def databaseLRRLLLLLR (i : Nat) : Clause :=
  if i < 1700 then databaseLRRLLLLLRL i else databaseLRRLLLLLRR i

noncomputable def databaseLRRLLLLL (i : Nat) : Clause :=
  if i < 1696 then databaseLRRLLLLLL i else databaseLRRLLLLLR i

noncomputable def databaseLRRLLLLRLL (i : Nat) : Clause :=
  if i == 1705 then [(44, true), (72, true)] else
  if i == 1706 then [(130, false), (44, true)] else
  if i == 1707 then [(130, false), (72, true)] else
  if i == 1708 then [(44, false), (72, false), (130, true)] else
  []

noncomputable def databaseLRRLLLLRLR (i : Nat) : Clause :=
  if i == 1709 then [(43, true), (73, true)] else
  if i == 1710 then [(131, false), (43, true)] else
  if i == 1711 then [(131, false), (73, true)] else
  if i == 1712 then [(43, false), (73, false), (131, true)] else
  if i == 1713 then [(42, true), (74, true)] else
  []

noncomputable def databaseLRRLLLLRL (i : Nat) : Clause :=
  if i < 1709 then databaseLRRLLLLRLL i else databaseLRRLLLLRLR i

noncomputable def databaseLRRLLLLRRL (i : Nat) : Clause :=
  if i == 1714 then [(132, false), (42, true)] else
  if i == 1715 then [(132, false), (74, true)] else
  if i == 1716 then [(42, false), (74, false), (132, true)] else
  if i == 1717 then [(41, true), (75, true)] else
  []

noncomputable def databaseLRRLLLLRRR (i : Nat) : Clause :=
  if i == 1718 then [(133, false), (41, true)] else
  if i == 1719 then [(133, false), (75, true)] else
  if i == 1720 then [(41, false), (75, false), (133, true)] else
  if i == 1721 then [(40, true), (76, true)] else
  if i == 1722 then [(134, false), (40, true)] else
  []

noncomputable def databaseLRRLLLLRR (i : Nat) : Clause :=
  if i < 1718 then databaseLRRLLLLRRL i else databaseLRRLLLLRRR i

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  if i < 1714 then databaseLRRLLLLRL i else databaseLRRLLLLRR i

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  if i < 1705 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRLL (i : Nat) : Clause :=
  if i == 1723 then [(134, false), (76, true)] else
  if i == 1724 then [(40, false), (76, false), (134, true)] else
  if i == 1725 then [(39, true), (77, true)] else
  if i == 1726 then [(135, false), (39, true)] else
  if i == 1727 then [(135, false), (77, true)] else
  if i == 1728 then [(39, false), (77, false), (135, true)] else
  if i == 1729 then [(38, true), (78, true)] else
  if i == 1730 then [(136, false), (38, true)] else
  []

noncomputable def databaseLRRLLLRLRL (i : Nat) : Clause :=
  if i == 1731 then [(136, false), (78, true)] else
  if i == 1732 then [(38, false), (78, false), (136, true)] else
  if i == 1733 then [(37, true), (79, true)] else
  if i == 1734 then [(137, false), (37, true)] else
  []

noncomputable def databaseLRRLLLRLRR (i : Nat) : Clause :=
  if i == 1735 then [(137, false), (79, true)] else
  if i == 1736 then [(37, false), (79, false), (137, true)] else
  if i == 1737 then [(36, true), (80, true)] else
  if i == 1738 then [(138, false), (36, true)] else
  if i == 1739 then [(138, false), (80, true)] else
  []

noncomputable def databaseLRRLLLRLR (i : Nat) : Clause :=
  if i < 1735 then databaseLRRLLLRLRL i else databaseLRRLLLRLRR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  if i < 1731 then databaseLRRLLLRLL i else databaseLRRLLLRLR i

noncomputable def databaseLRRLLLRRLL (i : Nat) : Clause :=
  if i == 1740 then [(36, false), (80, false), (138, true)] else
  if i == 1741 then [(35, true), (81, true)] else
  if i == 1742 then [(139, false), (35, true)] else
  if i == 1743 then [(139, false), (81, true)] else
  []

noncomputable def databaseLRRLLLRRLR (i : Nat) : Clause :=
  if i == 1744 then [(35, false), (81, false), (139, true)] else
  if i == 1745 then [(34, true), (82, true)] else
  if i == 1746 then [(140, false), (34, true)] else
  if i == 1747 then [(140, false), (82, true)] else
  if i == 1748 then [(34, false), (82, false), (140, true)] else
  []

noncomputable def databaseLRRLLLRRL (i : Nat) : Clause :=
  if i < 1744 then databaseLRRLLLRRLL i else databaseLRRLLLRRLR i

noncomputable def databaseLRRLLLRRRL (i : Nat) : Clause :=
  if i == 1749 then [(33, true), (83, true)] else
  if i == 1750 then [(141, false), (33, true)] else
  if i == 1751 then [(141, false), (83, true)] else
  if i == 1752 then [(33, false), (83, false), (141, true)] else
  []

noncomputable def databaseLRRLLLRRRR (i : Nat) : Clause :=
  if i == 1753 then [(32, true), (84, true)] else
  if i == 1754 then [(142, false), (32, true)] else
  if i == 1755 then [(142, false), (84, true)] else
  if i == 1756 then [(32, false), (84, false), (142, true)] else
  if i == 1757 then [(31, true), (85, true)] else
  []

noncomputable def databaseLRRLLLRRR (i : Nat) : Clause :=
  if i < 1753 then databaseLRRLLLRRRL i else databaseLRRLLLRRRR i

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  if i < 1749 then databaseLRRLLLRRL i else databaseLRRLLLRRR i

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  if i < 1740 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  if i < 1723 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLLL (i : Nat) : Clause :=
  if i == 1758 then [(143, false), (31, true)] else
  if i == 1759 then [(143, false), (85, true)] else
  if i == 1760 then [(31, false), (85, false), (143, true)] else
  if i == 1761 then [(30, true), (86, true)] else
  if i == 1762 then [(144, false), (30, true)] else
  if i == 1763 then [(144, false), (86, true)] else
  if i == 1764 then [(30, false), (86, false), (144, true)] else
  if i == 1765 then [(29, true), (87, true)] else
  []

noncomputable def databaseLRRLLRLLRL (i : Nat) : Clause :=
  if i == 1766 then [(145, false), (29, true)] else
  if i == 1767 then [(145, false), (87, true)] else
  if i == 1768 then [(29, false), (87, false), (145, true)] else
  if i == 1769 then [(28, true), (88, true)] else
  []

noncomputable def databaseLRRLLRLLRR (i : Nat) : Clause :=
  if i == 1770 then [(146, false), (28, true)] else
  if i == 1771 then [(146, false), (88, true)] else
  if i == 1772 then [(28, false), (88, false), (146, true)] else
  if i == 1773 then [(27, true), (89, true)] else
  if i == 1774 then [(147, false), (27, true)] else
  []

noncomputable def databaseLRRLLRLLR (i : Nat) : Clause :=
  if i < 1770 then databaseLRRLLRLLRL i else databaseLRRLLRLLRR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  if i < 1766 then databaseLRRLLRLLL i else databaseLRRLLRLLR i

noncomputable def databaseLRRLLRLRLL (i : Nat) : Clause :=
  if i == 1775 then [(147, false), (89, true)] else
  if i == 1776 then [(27, false), (89, false), (147, true)] else
  if i == 1777 then [(26, true), (90, true)] else
  if i == 1778 then [(148, false), (26, true)] else
  []

noncomputable def databaseLRRLLRLRLR (i : Nat) : Clause :=
  if i == 1779 then [(148, false), (90, true)] else
  if i == 1780 then [(26, false), (90, false), (148, true)] else
  if i == 1781 then [(25, true), (91, true)] else
  if i == 1782 then [(149, false), (25, true)] else
  if i == 1783 then [(149, false), (91, true)] else
  []

noncomputable def databaseLRRLLRLRL (i : Nat) : Clause :=
  if i < 1779 then databaseLRRLLRLRLL i else databaseLRRLLRLRLR i

noncomputable def databaseLRRLLRLRRL (i : Nat) : Clause :=
  if i == 1784 then [(25, false), (91, false), (149, true)] else
  if i == 1785 then [(24, true), (92, true)] else
  if i == 1786 then [(150, false), (24, true)] else
  if i == 1787 then [(150, false), (92, true)] else
  []

noncomputable def databaseLRRLLRLRRR (i : Nat) : Clause :=
  if i == 1788 then [(24, false), (92, false), (150, true)] else
  if i == 1789 then [(23, true), (93, true)] else
  if i == 1790 then [(151, false), (23, true)] else
  if i == 1791 then [(151, false), (93, true)] else
  if i == 1792 then [(23, false), (93, false), (151, true)] else
  []

noncomputable def databaseLRRLLRLRR (i : Nat) : Clause :=
  if i < 1788 then databaseLRRLLRLRRL i else databaseLRRLLRLRRR i

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  if i < 1784 then databaseLRRLLRLRL i else databaseLRRLLRLRR i

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  if i < 1775 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRLL (i : Nat) : Clause :=
  if i == 1793 then [(22, true), (94, true)] else
  if i == 1794 then [(152, false), (22, true)] else
  if i == 1795 then [(152, false), (94, true)] else
  if i == 1796 then [(22, false), (94, false), (152, true)] else
  if i == 1797 then [(21, true), (95, true)] else
  if i == 1798 then [(153, false), (21, true)] else
  if i == 1799 then [(153, false), (95, true)] else
  if i == 1800 then [(21, false), (95, false), (153, true)] else
  []

noncomputable def databaseLRRLLRRLRL (i : Nat) : Clause :=
  if i == 1801 then [(20, true), (96, true)] else
  if i == 1802 then [(154, false), (20, true)] else
  if i == 1803 then [(154, false), (96, true)] else
  if i == 1804 then [(20, false), (96, false), (154, true)] else
  []

noncomputable def databaseLRRLLRRLRR (i : Nat) : Clause :=
  if i == 1805 then [(19, true), (97, true)] else
  if i == 1806 then [(155, false), (19, true)] else
  if i == 1807 then [(155, false), (97, true)] else
  if i == 1808 then [(19, false), (97, false), (155, true)] else
  if i == 1809 then [(18, true), (98, true)] else
  []

noncomputable def databaseLRRLLRRLR (i : Nat) : Clause :=
  if i < 1805 then databaseLRRLLRRLRL i else databaseLRRLLRRLRR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  if i < 1801 then databaseLRRLLRRLL i else databaseLRRLLRRLR i

noncomputable def databaseLRRLLRRRLL (i : Nat) : Clause :=
  if i == 1810 then [(156, false), (18, true)] else
  if i == 1811 then [(156, false), (98, true)] else
  if i == 1812 then [(18, false), (98, false), (156, true)] else
  if i == 1813 then [(17, true), (99, true)] else
  []

noncomputable def databaseLRRLLRRRLR (i : Nat) : Clause :=
  if i == 1814 then [(157, false), (17, true)] else
  if i == 1815 then [(157, false), (99, true)] else
  if i == 1816 then [(17, false), (99, false), (157, true)] else
  if i == 1817 then [(16, true), (100, true)] else
  if i == 1818 then [(158, false), (16, true)] else
  []

noncomputable def databaseLRRLLRRRL (i : Nat) : Clause :=
  if i < 1814 then databaseLRRLLRRRLL i else databaseLRRLLRRRLR i

noncomputable def databaseLRRLLRRRRL (i : Nat) : Clause :=
  if i == 1819 then [(158, false), (100, true)] else
  if i == 1820 then [(16, false), (100, false), (158, true)] else
  if i == 1821 then [(15, true), (101, true)] else
  if i == 1822 then [(159, false), (15, true)] else
  []

noncomputable def databaseLRRLLRRRRR (i : Nat) : Clause :=
  if i == 1823 then [(159, false), (101, true)] else
  if i == 1824 then [(15, false), (101, false), (159, true)] else
  if i == 1825 then [(14, true), (102, true)] else
  if i == 1826 then [(160, false), (14, true)] else
  if i == 1827 then [(160, false), (102, true)] else
  []

noncomputable def databaseLRRLLRRRR (i : Nat) : Clause :=
  if i < 1823 then databaseLRRLLRRRRL i else databaseLRRLLRRRRR i

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  if i < 1819 then databaseLRRLLRRRL i else databaseLRRLLRRRR i

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  if i < 1810 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  if i < 1793 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  if i < 1758 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLLL (i : Nat) : Clause :=
  if i == 1828 then [(14, false), (102, false), (160, true)] else
  if i == 1829 then [(13, true), (103, true)] else
  if i == 1830 then [(161, false), (13, true)] else
  if i == 1831 then [(161, false), (103, true)] else
  if i == 1832 then [(13, false), (103, false), (161, true)] else
  if i == 1833 then [(12, true), (104, true)] else
  if i == 1834 then [(162, false), (12, true)] else
  if i == 1835 then [(162, false), (104, true)] else
  []

noncomputable def databaseLRRLRLLLRL (i : Nat) : Clause :=
  if i == 1836 then [(12, false), (104, false), (162, true)] else
  if i == 1837 then [(11, true), (105, true)] else
  if i == 1838 then [(163, false), (11, true)] else
  if i == 1839 then [(163, false), (105, true)] else
  []

noncomputable def databaseLRRLRLLLRR (i : Nat) : Clause :=
  if i == 1840 then [(11, false), (105, false), (163, true)] else
  if i == 1841 then [(10, true), (106, true)] else
  if i == 1842 then [(164, false), (10, true)] else
  if i == 1843 then [(164, false), (106, true)] else
  if i == 1844 then [(10, false), (106, false), (164, true)] else
  []

noncomputable def databaseLRRLRLLLR (i : Nat) : Clause :=
  if i < 1840 then databaseLRRLRLLLRL i else databaseLRRLRLLLRR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  if i < 1836 then databaseLRRLRLLLL i else databaseLRRLRLLLR i

noncomputable def databaseLRRLRLLRLL (i : Nat) : Clause :=
  if i == 1845 then [(9, true), (107, true)] else
  if i == 1846 then [(165, false), (9, true)] else
  if i == 1847 then [(165, false), (107, true)] else
  if i == 1848 then [(9, false), (107, false), (165, true)] else
  []

noncomputable def databaseLRRLRLLRLR (i : Nat) : Clause :=
  if i == 1849 then [(8, true), (108, true)] else
  if i == 1850 then [(166, false), (8, true)] else
  if i == 1851 then [(166, false), (108, true)] else
  if i == 1852 then [(8, false), (108, false), (166, true)] else
  if i == 1853 then [(7, true), (109, true)] else
  []

noncomputable def databaseLRRLRLLRL (i : Nat) : Clause :=
  if i < 1849 then databaseLRRLRLLRLL i else databaseLRRLRLLRLR i

noncomputable def databaseLRRLRLLRRL (i : Nat) : Clause :=
  if i == 1854 then [(167, false), (7, true)] else
  if i == 1855 then [(167, false), (109, true)] else
  if i == 1856 then [(7, false), (109, false), (167, true)] else
  if i == 1857 then [(6, true), (110, true)] else
  []

noncomputable def databaseLRRLRLLRRR (i : Nat) : Clause :=
  if i == 1858 then [(168, false), (6, true)] else
  if i == 1859 then [(168, false), (110, true)] else
  if i == 1860 then [(6, false), (110, false), (168, true)] else
  if i == 1861 then [(5, true), (111, true)] else
  if i == 1862 then [(169, false), (5, true)] else
  []

noncomputable def databaseLRRLRLLRR (i : Nat) : Clause :=
  if i < 1858 then databaseLRRLRLLRRL i else databaseLRRLRLLRRR i

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  if i < 1854 then databaseLRRLRLLRL i else databaseLRRLRLLRR i

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  if i < 1845 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRLL (i : Nat) : Clause :=
  if i == 1863 then [(169, false), (111, true)] else
  if i == 1864 then [(5, false), (111, false), (169, true)] else
  if i == 1865 then [(4, true), (112, true)] else
  if i == 1866 then [(170, false), (4, true)] else
  if i == 1867 then [(170, false), (112, true)] else
  if i == 1868 then [(4, false), (112, false), (170, true)] else
  if i == 1869 then [(3, true), (113, true)] else
  if i == 1870 then [(171, false), (3, true)] else
  []

noncomputable def databaseLRRLRLRLRL (i : Nat) : Clause :=
  if i == 1871 then [(171, false), (113, true)] else
  if i == 1872 then [(3, false), (113, false), (171, true)] else
  if i == 1873 then [(2, true), (114, true)] else
  if i == 1874 then [(172, false), (2, true)] else
  []

noncomputable def databaseLRRLRLRLRR (i : Nat) : Clause :=
  if i == 1875 then [(172, false), (114, true)] else
  if i == 1876 then [(2, false), (114, false), (172, true)] else
  if i == 1877 then [(1, true), (115, true)] else
  if i == 1878 then [(173, false), (1, true)] else
  if i == 1879 then [(173, false), (115, true)] else
  []

noncomputable def databaseLRRLRLRLR (i : Nat) : Clause :=
  if i < 1875 then databaseLRRLRLRLRL i else databaseLRRLRLRLRR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  if i < 1871 then databaseLRRLRLRLL i else databaseLRRLRLRLR i

noncomputable def databaseLRRLRLRRLL (i : Nat) : Clause :=
  if i == 1880 then [(1, false), (115, false), (173, true)] else
  if i == 1881 then [(0, true), (116, true)] else
  if i == 1882 then [(174, false), (0, true)] else
  if i == 1883 then [(174, false), (116, true)] else
  []

noncomputable def databaseLRRLRLRRLR (i : Nat) : Clause :=
  if i == 1884 then [(0, false), (116, false), (174, true)] else
  if i == 1885 then [(175, false), (117, true)] else
  if i == 1886 then [(117, false), (175, true)] else
  if i == 1887 then [(176, false), (175, true), (118, true)] else
  if i == 1888 then [(175, false), (176, true)] else
  []

noncomputable def databaseLRRLRLRRL (i : Nat) : Clause :=
  if i < 1884 then databaseLRRLRLRRLL i else databaseLRRLRLRRLR i

noncomputable def databaseLRRLRLRRRL (i : Nat) : Clause :=
  if i == 1889 then [(118, false), (176, true)] else
  if i == 1890 then [(177, false), (176, true), (119, true)] else
  if i == 1891 then [(176, false), (177, true)] else
  if i == 1892 then [(119, false), (177, true)] else
  []

noncomputable def databaseLRRLRLRRRR (i : Nat) : Clause :=
  if i == 1893 then [(178, false), (177, true), (120, true)] else
  if i == 1894 then [(177, false), (178, true)] else
  if i == 1895 then [(120, false), (178, true)] else
  if i == 1896 then [(179, false), (178, true), (121, true)] else
  if i == 1897 then [(178, false), (179, true)] else
  []

noncomputable def databaseLRRLRLRRR (i : Nat) : Clause :=
  if i < 1893 then databaseLRRLRLRRRL i else databaseLRRLRLRRRR i

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  if i < 1889 then databaseLRRLRLRRL i else databaseLRRLRLRRR i

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  if i < 1880 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  if i < 1863 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLLL (i : Nat) : Clause :=
  if i == 1898 then [(121, false), (179, true)] else
  if i == 1899 then [(180, false), (179, true), (122, true)] else
  if i == 1900 then [(179, false), (180, true)] else
  if i == 1901 then [(122, false), (180, true)] else
  if i == 1902 then [(181, false), (180, true), (123, true)] else
  if i == 1903 then [(180, false), (181, true)] else
  if i == 1904 then [(123, false), (181, true)] else
  if i == 1905 then [(182, false), (181, true), (124, true)] else
  []

noncomputable def databaseLRRLRRLLRL (i : Nat) : Clause :=
  if i == 1906 then [(181, false), (182, true)] else
  if i == 1907 then [(124, false), (182, true)] else
  if i == 1908 then [(183, false), (182, true), (125, true)] else
  if i == 1909 then [(182, false), (183, true)] else
  []

noncomputable def databaseLRRLRRLLRR (i : Nat) : Clause :=
  if i == 1910 then [(125, false), (183, true)] else
  if i == 1911 then [(184, false), (183, true), (126, true)] else
  if i == 1912 then [(183, false), (184, true)] else
  if i == 1913 then [(126, false), (184, true)] else
  if i == 1914 then [(185, false), (184, true), (127, true)] else
  []

noncomputable def databaseLRRLRRLLR (i : Nat) : Clause :=
  if i < 1910 then databaseLRRLRRLLRL i else databaseLRRLRRLLRR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  if i < 1906 then databaseLRRLRRLLL i else databaseLRRLRRLLR i

noncomputable def databaseLRRLRRLRLL (i : Nat) : Clause :=
  if i == 1915 then [(184, false), (185, true)] else
  if i == 1916 then [(127, false), (185, true)] else
  if i == 1917 then [(186, false), (185, true), (128, true)] else
  if i == 1918 then [(185, false), (186, true)] else
  []

noncomputable def databaseLRRLRRLRLR (i : Nat) : Clause :=
  if i == 1919 then [(128, false), (186, true)] else
  if i == 1920 then [(187, false), (186, true), (129, true)] else
  if i == 1921 then [(186, false), (187, true)] else
  if i == 1922 then [(129, false), (187, true)] else
  if i == 1923 then [(188, false), (187, true), (130, true)] else
  []

noncomputable def databaseLRRLRRLRL (i : Nat) : Clause :=
  if i < 1919 then databaseLRRLRRLRLL i else databaseLRRLRRLRLR i

noncomputable def databaseLRRLRRLRRL (i : Nat) : Clause :=
  if i == 1924 then [(187, false), (188, true)] else
  if i == 1925 then [(130, false), (188, true)] else
  if i == 1926 then [(189, false), (188, true), (131, true)] else
  if i == 1927 then [(188, false), (189, true)] else
  []

noncomputable def databaseLRRLRRLRRR (i : Nat) : Clause :=
  if i == 1928 then [(131, false), (189, true)] else
  if i == 1929 then [(190, false), (189, true), (132, true)] else
  if i == 1930 then [(189, false), (190, true)] else
  if i == 1931 then [(132, false), (190, true)] else
  if i == 1932 then [(191, false), (190, true), (133, true)] else
  []

noncomputable def databaseLRRLRRLRR (i : Nat) : Clause :=
  if i < 1928 then databaseLRRLRRLRRL i else databaseLRRLRRLRRR i

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  if i < 1924 then databaseLRRLRRLRL i else databaseLRRLRRLRR i

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  if i < 1915 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRLLL (i : Nat) : Clause :=
  if i == 1933 then [(190, false), (191, true)] else
  if i == 1934 then [(133, false), (191, true)] else
  if i == 1935 then [(192, false), (191, true), (134, true)] else
  if i == 1936 then [(191, false), (192, true)] else
  []

noncomputable def databaseLRRLRRRLLR (i : Nat) : Clause :=
  if i == 1937 then [(134, false), (192, true)] else
  if i == 1938 then [(193, false), (192, true), (135, true)] else
  if i == 1939 then [(192, false), (193, true)] else
  if i == 1940 then [(135, false), (193, true)] else
  if i == 1941 then [(194, false), (193, true), (136, true)] else
  []

noncomputable def databaseLRRLRRRLL (i : Nat) : Clause :=
  if i < 1937 then databaseLRRLRRRLLL i else databaseLRRLRRRLLR i

noncomputable def databaseLRRLRRRLRL (i : Nat) : Clause :=
  if i == 1942 then [(193, false), (194, true)] else
  if i == 1943 then [(136, false), (194, true)] else
  if i == 1944 then [(195, false), (194, true), (137, true)] else
  if i == 1945 then [(194, false), (195, true)] else
  []

noncomputable def databaseLRRLRRRLRR (i : Nat) : Clause :=
  if i == 1946 then [(137, false), (195, true)] else
  if i == 1947 then [(196, false), (195, true), (138, true)] else
  if i == 1948 then [(195, false), (196, true)] else
  if i == 1949 then [(138, false), (196, true)] else
  if i == 1950 then [(197, false), (196, true), (139, true)] else
  []

noncomputable def databaseLRRLRRRLR (i : Nat) : Clause :=
  if i < 1946 then databaseLRRLRRRLRL i else databaseLRRLRRRLRR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  if i < 1942 then databaseLRRLRRRLL i else databaseLRRLRRRLR i

noncomputable def databaseLRRLRRRRLL (i : Nat) : Clause :=
  if i == 1951 then [(196, false), (197, true)] else
  if i == 1952 then [(139, false), (197, true)] else
  if i == 1953 then [(198, false), (197, true), (140, true)] else
  if i == 1954 then [(197, false), (198, true)] else
  []

noncomputable def databaseLRRLRRRRLR (i : Nat) : Clause :=
  if i == 1955 then [(140, false), (198, true)] else
  if i == 1956 then [(199, false), (198, true), (141, true)] else
  if i == 1957 then [(198, false), (199, true)] else
  if i == 1958 then [(141, false), (199, true)] else
  if i == 1959 then [(200, false), (199, true), (142, true)] else
  []

noncomputable def databaseLRRLRRRRL (i : Nat) : Clause :=
  if i < 1955 then databaseLRRLRRRRLL i else databaseLRRLRRRRLR i

noncomputable def databaseLRRLRRRRRL (i : Nat) : Clause :=
  if i == 1960 then [(199, false), (200, true)] else
  if i == 1961 then [(142, false), (200, true)] else
  if i == 1962 then [(201, false), (200, true), (143, true)] else
  if i == 1963 then [(200, false), (201, true)] else
  []

noncomputable def databaseLRRLRRRRRR (i : Nat) : Clause :=
  if i == 1964 then [(143, false), (201, true)] else
  if i == 1965 then [(202, false), (201, true), (144, true)] else
  if i == 1966 then [(201, false), (202, true)] else
  if i == 1967 then [(144, false), (202, true)] else
  if i == 1968 then [(203, false), (202, true), (145, true)] else
  []

noncomputable def databaseLRRLRRRRR (i : Nat) : Clause :=
  if i < 1964 then databaseLRRLRRRRRL i else databaseLRRLRRRRRR i

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  if i < 1960 then databaseLRRLRRRRL i else databaseLRRLRRRRR i

noncomputable def databaseLRRLRRR (i : Nat) : Clause :=
  if i < 1951 then databaseLRRLRRRL i else databaseLRRLRRRR i

noncomputable def databaseLRRLRR (i : Nat) : Clause :=
  if i < 1933 then databaseLRRLRRL i else databaseLRRLRRR i

noncomputable def databaseLRRLR (i : Nat) : Clause :=
  if i < 1898 then databaseLRRLRL i else databaseLRRLRR i

noncomputable def databaseLRRL (i : Nat) : Clause :=
  if i < 1828 then databaseLRRLL i else databaseLRRLR i

noncomputable def databaseLRRRLLLLL (i : Nat) : Clause :=
  if i == 1969 then [(202, false), (203, true)] else
  if i == 1970 then [(145, false), (203, true)] else
  if i == 1971 then [(204, false), (203, true), (146, true)] else
  if i == 1972 then [(203, false), (204, true)] else
  if i == 1973 then [(146, false), (204, true)] else
  if i == 1974 then [(205, false), (204, true), (147, true)] else
  if i == 1975 then [(204, false), (205, true)] else
  if i == 1976 then [(147, false), (205, true)] else
  []

noncomputable def databaseLRRRLLLLRL (i : Nat) : Clause :=
  if i == 1977 then [(206, false), (205, true), (148, true)] else
  if i == 1978 then [(205, false), (206, true)] else
  if i == 1979 then [(148, false), (206, true)] else
  if i == 1980 then [(207, false), (206, true), (149, true)] else
  []

noncomputable def databaseLRRRLLLLRR (i : Nat) : Clause :=
  if i == 1981 then [(206, false), (207, true)] else
  if i == 1982 then [(149, false), (207, true)] else
  if i == 1983 then [(208, false), (207, true), (150, true)] else
  if i == 1984 then [(207, false), (208, true)] else
  if i == 1985 then [(150, false), (208, true)] else
  []

noncomputable def databaseLRRRLLLLR (i : Nat) : Clause :=
  if i < 1981 then databaseLRRRLLLLRL i else databaseLRRRLLLLRR i

noncomputable def databaseLRRRLLLL (i : Nat) : Clause :=
  if i < 1977 then databaseLRRRLLLLL i else databaseLRRRLLLLR i

noncomputable def databaseLRRRLLLRLL (i : Nat) : Clause :=
  if i == 1986 then [(209, false), (208, true), (151, true)] else
  if i == 1987 then [(208, false), (209, true)] else
  if i == 1988 then [(151, false), (209, true)] else
  if i == 1989 then [(210, false), (209, true), (152, true)] else
  []

noncomputable def databaseLRRRLLLRLR (i : Nat) : Clause :=
  if i == 1990 then [(209, false), (210, true)] else
  if i == 1991 then [(152, false), (210, true)] else
  if i == 1992 then [(211, false), (210, true), (153, true)] else
  if i == 1993 then [(210, false), (211, true)] else
  if i == 1994 then [(153, false), (211, true)] else
  []

noncomputable def databaseLRRRLLLRL (i : Nat) : Clause :=
  if i < 1990 then databaseLRRRLLLRLL i else databaseLRRRLLLRLR i

noncomputable def databaseLRRRLLLRRL (i : Nat) : Clause :=
  if i == 1995 then [(212, false), (211, true), (154, true)] else
  if i == 1996 then [(211, false), (212, true)] else
  if i == 1997 then [(154, false), (212, true)] else
  if i == 1998 then [(213, false), (212, true), (155, true)] else
  []

noncomputable def databaseLRRRLLLRRR (i : Nat) : Clause :=
  if i == 1999 then [(212, false), (213, true)] else
  if i == 2000 then [(155, false), (213, true)] else
  if i == 2001 then [(214, false), (213, true), (156, true)] else
  if i == 2002 then [(213, false), (214, true)] else
  if i == 2003 then [(156, false), (214, true)] else
  []

noncomputable def databaseLRRRLLLRR (i : Nat) : Clause :=
  if i < 1999 then databaseLRRRLLLRRL i else databaseLRRRLLLRRR i

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  if i < 1995 then databaseLRRRLLLRL i else databaseLRRRLLLRR i

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  if i < 1986 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRLL (i : Nat) : Clause :=
  if i == 2004 then [(215, false), (214, true), (157, true)] else
  if i == 2005 then [(214, false), (215, true)] else
  if i == 2006 then [(157, false), (215, true)] else
  if i == 2007 then [(216, false), (215, true), (158, true)] else
  if i == 2008 then [(215, false), (216, true)] else
  if i == 2009 then [(158, false), (216, true)] else
  if i == 2010 then [(217, false), (216, true), (159, true)] else
  if i == 2011 then [(216, false), (217, true)] else
  []

noncomputable def databaseLRRRLLRLRL (i : Nat) : Clause :=
  if i == 2012 then [(159, false), (217, true)] else
  if i == 2013 then [(218, false), (217, true), (160, true)] else
  if i == 2014 then [(217, false), (218, true)] else
  if i == 2015 then [(160, false), (218, true)] else
  []

noncomputable def databaseLRRRLLRLRR (i : Nat) : Clause :=
  if i == 2016 then [(219, false), (218, true), (161, true)] else
  if i == 2017 then [(218, false), (219, true)] else
  if i == 2018 then [(161, false), (219, true)] else
  if i == 2019 then [(220, false), (219, true), (162, true)] else
  if i == 2020 then [(219, false), (220, true)] else
  []

noncomputable def databaseLRRRLLRLR (i : Nat) : Clause :=
  if i < 2016 then databaseLRRRLLRLRL i else databaseLRRRLLRLRR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  if i < 2012 then databaseLRRRLLRLL i else databaseLRRRLLRLR i

noncomputable def databaseLRRRLLRRLL (i : Nat) : Clause :=
  if i == 2021 then [(162, false), (220, true)] else
  if i == 2022 then [(221, false), (220, true), (163, true)] else
  if i == 2023 then [(220, false), (221, true)] else
  if i == 2024 then [(163, false), (221, true)] else
  []

noncomputable def databaseLRRRLLRRLR (i : Nat) : Clause :=
  if i == 2025 then [(222, false), (221, true), (164, true)] else
  if i == 2026 then [(221, false), (222, true)] else
  if i == 2027 then [(164, false), (222, true)] else
  if i == 2028 then [(223, false), (222, true), (165, true)] else
  if i == 2029 then [(222, false), (223, true)] else
  []

noncomputable def databaseLRRRLLRRL (i : Nat) : Clause :=
  if i < 2025 then databaseLRRRLLRRLL i else databaseLRRRLLRRLR i

noncomputable def databaseLRRRLLRRRL (i : Nat) : Clause :=
  if i == 2030 then [(165, false), (223, true)] else
  if i == 2031 then [(224, false), (223, true), (166, true)] else
  if i == 2032 then [(223, false), (224, true)] else
  if i == 2033 then [(166, false), (224, true)] else
  []

noncomputable def databaseLRRRLLRRRR (i : Nat) : Clause :=
  if i == 2034 then [(225, false), (224, true), (167, true)] else
  if i == 2035 then [(224, false), (225, true)] else
  if i == 2036 then [(167, false), (225, true)] else
  if i == 2037 then [(226, false), (225, true), (168, true)] else
  if i == 2038 then [(225, false), (226, true)] else
  []

noncomputable def databaseLRRRLLRRR (i : Nat) : Clause :=
  if i < 2034 then databaseLRRRLLRRRL i else databaseLRRRLLRRRR i

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  if i < 2030 then databaseLRRRLLRRL i else databaseLRRRLLRRR i

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  if i < 2021 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  if i < 2004 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLLL (i : Nat) : Clause :=
  if i == 2039 then [(168, false), (226, true)] else
  if i == 2040 then [(227, false), (226, true), (169, true)] else
  if i == 2041 then [(226, false), (227, true)] else
  if i == 2042 then [(169, false), (227, true)] else
  if i == 2043 then [(228, false), (227, true), (170, true)] else
  if i == 2044 then [(227, false), (228, true)] else
  if i == 2045 then [(170, false), (228, true)] else
  if i == 2046 then [(229, false), (228, true), (171, true)] else
  []

noncomputable def databaseLRRRLRLLRL (i : Nat) : Clause :=
  if i == 2047 then [(228, false), (229, true)] else
  if i == 2048 then [(171, false), (229, true)] else
  if i == 2049 then [(230, false), (229, true), (172, true)] else
  if i == 2050 then [(229, false), (230, true)] else
  []

noncomputable def databaseLRRRLRLLRR (i : Nat) : Clause :=
  if i == 2051 then [(172, false), (230, true)] else
  if i == 2052 then [(231, false), (230, true), (173, true)] else
  if i == 2053 then [(230, false), (231, true)] else
  if i == 2054 then [(173, false), (231, true)] else
  if i == 2055 then [(232, false), (231, true), (174, true)] else
  []

noncomputable def databaseLRRRLRLLR (i : Nat) : Clause :=
  if i < 2051 then databaseLRRRLRLLRL i else databaseLRRRLRLLRR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  if i < 2047 then databaseLRRRLRLLL i else databaseLRRRLRLLR i

noncomputable def databaseLRRRLRLRLL (i : Nat) : Clause :=
  if i == 2056 then [(231, false), (232, true)] else
  if i == 2057 then [(174, false), (232, true)] else
  if i == 2058 then [(233, false), (117, true)] else
  if i == 2059 then [(233, false), (118, true)] else
  []

noncomputable def databaseLRRRLRLRLR (i : Nat) : Clause :=
  if i == 2060 then [(117, false), (118, false), (233, true)] else
  if i == 2061 then [(234, false), (233, true), (176, true)] else
  if i == 2062 then [(234, false), (233, true), (119, true)] else
  if i == 2063 then [(233, false), (234, true)] else
  if i == 2064 then [(176, false), (119, false), (234, true)] else
  []

noncomputable def databaseLRRRLRLRL (i : Nat) : Clause :=
  if i < 2060 then databaseLRRRLRLRLL i else databaseLRRRLRLRLR i

noncomputable def databaseLRRRLRLRRL (i : Nat) : Clause :=
  if i == 2065 then [(289, true)] else
  if i == 2066 then [(235, false), (234, true), (177, true)] else
  if i == 2067 then [(235, false), (234, true), (120, true)] else
  if i == 2068 then [(234, false), (235, true)] else
  []

noncomputable def databaseLRRRLRLRRR (i : Nat) : Clause :=
  if i == 2069 then [(177, false), (120, false), (235, true)] else
  if i == 2070 then [(289, true)] else
  if i == 2071 then [(236, false), (235, true), (178, true)] else
  if i == 2072 then [(236, false), (235, true), (121, true)] else
  if i == 2073 then [(235, false), (236, true)] else
  []

noncomputable def databaseLRRRLRLRR (i : Nat) : Clause :=
  if i < 2069 then databaseLRRRLRLRRL i else databaseLRRRLRLRRR i

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  if i < 2065 then databaseLRRRLRLRL i else databaseLRRRLRLRR i

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  if i < 2056 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRLLL (i : Nat) : Clause :=
  if i == 2074 then [(178, false), (121, false), (236, true)] else
  if i == 2075 then [(289, true)] else
  if i == 2076 then [(237, false), (236, true), (179, true)] else
  if i == 2077 then [(237, false), (236, true), (122, true)] else
  []

noncomputable def databaseLRRRLRRLLR (i : Nat) : Clause :=
  if i == 2078 then [(236, false), (237, true)] else
  if i == 2079 then [(179, false), (122, false), (237, true)] else
  if i == 2080 then [(289, true)] else
  if i == 2081 then [(238, false), (237, true), (180, true)] else
  if i == 2082 then [(238, false), (237, true), (123, true)] else
  []

noncomputable def databaseLRRRLRRLL (i : Nat) : Clause :=
  if i < 2078 then databaseLRRRLRRLLL i else databaseLRRRLRRLLR i

noncomputable def databaseLRRRLRRLRL (i : Nat) : Clause :=
  if i == 2083 then [(237, false), (238, true)] else
  if i == 2084 then [(180, false), (123, false), (238, true)] else
  if i == 2085 then [(289, true)] else
  if i == 2086 then [(239, false), (238, true), (181, true)] else
  []

noncomputable def databaseLRRRLRRLRR (i : Nat) : Clause :=
  if i == 2087 then [(239, false), (238, true), (124, true)] else
  if i == 2088 then [(238, false), (239, true)] else
  if i == 2089 then [(181, false), (124, false), (239, true)] else
  if i == 2090 then [(289, true)] else
  if i == 2091 then [(240, false), (239, true), (182, true)] else
  []

noncomputable def databaseLRRRLRRLR (i : Nat) : Clause :=
  if i < 2087 then databaseLRRRLRRLRL i else databaseLRRRLRRLRR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  if i < 2083 then databaseLRRRLRRLL i else databaseLRRRLRRLR i

noncomputable def databaseLRRRLRRRLL (i : Nat) : Clause :=
  if i == 2092 then [(240, false), (239, true), (125, true)] else
  if i == 2093 then [(239, false), (240, true)] else
  if i == 2094 then [(182, false), (125, false), (240, true)] else
  if i == 2095 then [(289, true)] else
  []

noncomputable def databaseLRRRLRRRLR (i : Nat) : Clause :=
  if i == 2096 then [(241, false), (240, true), (183, true)] else
  if i == 2097 then [(241, false), (240, true), (126, true)] else
  if i == 2098 then [(240, false), (241, true)] else
  if i == 2099 then [(183, false), (126, false), (241, true)] else
  if i == 2100 then [(289, true)] else
  []

noncomputable def databaseLRRRLRRRL (i : Nat) : Clause :=
  if i < 2096 then databaseLRRRLRRRLL i else databaseLRRRLRRRLR i

noncomputable def databaseLRRRLRRRRL (i : Nat) : Clause :=
  if i == 2101 then [(242, false), (241, true), (184, true)] else
  if i == 2102 then [(242, false), (241, true), (127, true)] else
  if i == 2103 then [(241, false), (242, true)] else
  if i == 2104 then [(184, false), (127, false), (242, true)] else
  []

noncomputable def databaseLRRRLRRRRR (i : Nat) : Clause :=
  if i == 2105 then [(289, true)] else
  if i == 2106 then [(243, false), (242, true), (185, true)] else
  if i == 2107 then [(243, false), (242, true), (128, true)] else
  if i == 2108 then [(242, false), (243, true)] else
  if i == 2109 then [(185, false), (128, false), (243, true)] else
  []

noncomputable def databaseLRRRLRRRR (i : Nat) : Clause :=
  if i < 2105 then databaseLRRRLRRRRL i else databaseLRRRLRRRRR i

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  if i < 2101 then databaseLRRRLRRRL i else databaseLRRRLRRRR i

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  if i < 2092 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  if i < 2074 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  if i < 2039 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLLL (i : Nat) : Clause :=
  if i == 2110 then [(289, true)] else
  if i == 2111 then [(244, false), (243, true), (186, true)] else
  if i == 2112 then [(244, false), (243, true), (129, true)] else
  if i == 2113 then [(243, false), (244, true)] else
  if i == 2114 then [(186, false), (129, false), (244, true)] else
  if i == 2115 then [(289, true)] else
  if i == 2116 then [(245, false), (244, true), (187, true)] else
  if i == 2117 then [(245, false), (244, true), (130, true)] else
  []

noncomputable def databaseLRRRRLLLRL (i : Nat) : Clause :=
  if i == 2118 then [(244, false), (245, true)] else
  if i == 2119 then [(187, false), (130, false), (245, true)] else
  if i == 2120 then [(289, true)] else
  if i == 2121 then [(246, false), (245, true), (188, true)] else
  []

noncomputable def databaseLRRRRLLLRR (i : Nat) : Clause :=
  if i == 2122 then [(246, false), (245, true), (131, true)] else
  if i == 2123 then [(245, false), (246, true)] else
  if i == 2124 then [(188, false), (131, false), (246, true)] else
  if i == 2125 then [(289, true)] else
  if i == 2126 then [(247, false), (246, true), (189, true)] else
  []

noncomputable def databaseLRRRRLLLR (i : Nat) : Clause :=
  if i < 2122 then databaseLRRRRLLLRL i else databaseLRRRRLLLRR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  if i < 2118 then databaseLRRRRLLLL i else databaseLRRRRLLLR i

noncomputable def databaseLRRRRLLRLL (i : Nat) : Clause :=
  if i == 2127 then [(247, false), (246, true), (132, true)] else
  if i == 2128 then [(246, false), (247, true)] else
  if i == 2129 then [(189, false), (132, false), (247, true)] else
  if i == 2130 then [(289, true)] else
  []

noncomputable def databaseLRRRRLLRLR (i : Nat) : Clause :=
  if i == 2131 then [(248, false), (247, true), (190, true)] else
  if i == 2132 then [(248, false), (247, true), (133, true)] else
  if i == 2133 then [(247, false), (248, true)] else
  if i == 2134 then [(190, false), (133, false), (248, true)] else
  if i == 2135 then [(289, true)] else
  []

noncomputable def databaseLRRRRLLRL (i : Nat) : Clause :=
  if i < 2131 then databaseLRRRRLLRLL i else databaseLRRRRLLRLR i

noncomputable def databaseLRRRRLLRRL (i : Nat) : Clause :=
  if i == 2136 then [(249, false), (248, true), (191, true)] else
  if i == 2137 then [(249, false), (248, true), (134, true)] else
  if i == 2138 then [(248, false), (249, true)] else
  if i == 2139 then [(191, false), (134, false), (249, true)] else
  []

noncomputable def databaseLRRRRLLRRR (i : Nat) : Clause :=
  if i == 2140 then [(289, true)] else
  if i == 2141 then [(250, false), (249, true), (192, true)] else
  if i == 2142 then [(250, false), (249, true), (135, true)] else
  if i == 2143 then [(249, false), (250, true)] else
  if i == 2144 then [(192, false), (135, false), (250, true)] else
  []

noncomputable def databaseLRRRRLLRR (i : Nat) : Clause :=
  if i < 2140 then databaseLRRRRLLRRL i else databaseLRRRRLLRRR i

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  if i < 2136 then databaseLRRRRLLRL i else databaseLRRRRLLRR i

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  if i < 2127 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRLL (i : Nat) : Clause :=
  if i == 2145 then [(289, true)] else
  if i == 2146 then [(251, false), (250, true), (193, true)] else
  if i == 2147 then [(251, false), (250, true), (136, true)] else
  if i == 2148 then [(250, false), (251, true)] else
  if i == 2149 then [(193, false), (136, false), (251, true)] else
  if i == 2150 then [(289, true)] else
  if i == 2151 then [(252, false), (251, true), (194, true)] else
  if i == 2152 then [(252, false), (251, true), (137, true)] else
  []

noncomputable def databaseLRRRRLRLRL (i : Nat) : Clause :=
  if i == 2153 then [(251, false), (252, true)] else
  if i == 2154 then [(194, false), (137, false), (252, true)] else
  if i == 2155 then [(289, true)] else
  if i == 2156 then [(253, false), (252, true), (195, true)] else
  []

noncomputable def databaseLRRRRLRLRR (i : Nat) : Clause :=
  if i == 2157 then [(253, false), (252, true), (138, true)] else
  if i == 2158 then [(252, false), (253, true)] else
  if i == 2159 then [(195, false), (138, false), (253, true)] else
  if i == 2160 then [(289, true)] else
  if i == 2161 then [(254, false), (253, true), (196, true)] else
  []

noncomputable def databaseLRRRRLRLR (i : Nat) : Clause :=
  if i < 2157 then databaseLRRRRLRLRL i else databaseLRRRRLRLRR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  if i < 2153 then databaseLRRRRLRLL i else databaseLRRRRLRLR i

noncomputable def databaseLRRRRLRRLL (i : Nat) : Clause :=
  if i == 2162 then [(254, false), (253, true), (139, true)] else
  if i == 2163 then [(253, false), (254, true)] else
  if i == 2164 then [(196, false), (139, false), (254, true)] else
  if i == 2165 then [(289, true)] else
  []

noncomputable def databaseLRRRRLRRLR (i : Nat) : Clause :=
  if i == 2166 then [(255, false), (254, true), (197, true)] else
  if i == 2167 then [(255, false), (254, true), (140, true)] else
  if i == 2168 then [(254, false), (255, true)] else
  if i == 2169 then [(197, false), (140, false), (255, true)] else
  if i == 2170 then [(289, true)] else
  []

noncomputable def databaseLRRRRLRRL (i : Nat) : Clause :=
  if i < 2166 then databaseLRRRRLRRLL i else databaseLRRRRLRRLR i

noncomputable def databaseLRRRRLRRRL (i : Nat) : Clause :=
  if i == 2171 then [(256, false), (255, true), (198, true)] else
  if i == 2172 then [(256, false), (255, true), (141, true)] else
  if i == 2173 then [(255, false), (256, true)] else
  if i == 2174 then [(198, false), (141, false), (256, true)] else
  []

noncomputable def databaseLRRRRLRRRR (i : Nat) : Clause :=
  if i == 2175 then [(289, true)] else
  if i == 2176 then [(257, false), (256, true), (199, true)] else
  if i == 2177 then [(257, false), (256, true), (142, true)] else
  if i == 2178 then [(256, false), (257, true)] else
  if i == 2179 then [(199, false), (142, false), (257, true)] else
  []

noncomputable def databaseLRRRRLRRR (i : Nat) : Clause :=
  if i < 2175 then databaseLRRRRLRRRL i else databaseLRRRRLRRRR i

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  if i < 2171 then databaseLRRRRLRRL i else databaseLRRRRLRRR i

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  if i < 2162 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  if i < 2145 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLLL (i : Nat) : Clause :=
  if i == 2180 then [(289, true)] else
  if i == 2181 then [(258, false), (257, true), (200, true)] else
  if i == 2182 then [(258, false), (257, true), (143, true)] else
  if i == 2183 then [(257, false), (258, true)] else
  if i == 2184 then [(200, false), (143, false), (258, true)] else
  if i == 2185 then [(289, true)] else
  if i == 2186 then [(259, false), (258, true), (201, true)] else
  if i == 2187 then [(259, false), (258, true), (144, true)] else
  []

noncomputable def databaseLRRRRRLLRL (i : Nat) : Clause :=
  if i == 2188 then [(258, false), (259, true)] else
  if i == 2189 then [(201, false), (144, false), (259, true)] else
  if i == 2190 then [(289, true)] else
  if i == 2191 then [(260, false), (259, true), (202, true)] else
  []

noncomputable def databaseLRRRRRLLRR (i : Nat) : Clause :=
  if i == 2192 then [(260, false), (259, true), (145, true)] else
  if i == 2193 then [(259, false), (260, true)] else
  if i == 2194 then [(202, false), (145, false), (260, true)] else
  if i == 2195 then [(289, true)] else
  if i == 2196 then [(261, false), (260, true), (203, true)] else
  []

noncomputable def databaseLRRRRRLLR (i : Nat) : Clause :=
  if i < 2192 then databaseLRRRRRLLRL i else databaseLRRRRRLLRR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  if i < 2188 then databaseLRRRRRLLL i else databaseLRRRRRLLR i

noncomputable def databaseLRRRRRLRLL (i : Nat) : Clause :=
  if i == 2197 then [(261, false), (260, true), (146, true)] else
  if i == 2198 then [(260, false), (261, true)] else
  if i == 2199 then [(203, false), (146, false), (261, true)] else
  if i == 2200 then [(289, true)] else
  []

noncomputable def databaseLRRRRRLRLR (i : Nat) : Clause :=
  if i == 2201 then [(262, false), (261, true), (204, true)] else
  if i == 2202 then [(262, false), (261, true), (147, true)] else
  if i == 2203 then [(261, false), (262, true)] else
  if i == 2204 then [(204, false), (147, false), (262, true)] else
  if i == 2205 then [(289, true)] else
  []

noncomputable def databaseLRRRRRLRL (i : Nat) : Clause :=
  if i < 2201 then databaseLRRRRRLRLL i else databaseLRRRRRLRLR i

noncomputable def databaseLRRRRRLRRL (i : Nat) : Clause :=
  if i == 2206 then [(263, false), (262, true), (205, true)] else
  if i == 2207 then [(263, false), (262, true), (148, true)] else
  if i == 2208 then [(262, false), (263, true)] else
  if i == 2209 then [(205, false), (148, false), (263, true)] else
  []

noncomputable def databaseLRRRRRLRRR (i : Nat) : Clause :=
  if i == 2210 then [(289, true)] else
  if i == 2211 then [(264, false), (263, true), (206, true)] else
  if i == 2212 then [(264, false), (263, true), (149, true)] else
  if i == 2213 then [(263, false), (264, true)] else
  if i == 2214 then [(206, false), (149, false), (264, true)] else
  []

noncomputable def databaseLRRRRRLRR (i : Nat) : Clause :=
  if i < 2210 then databaseLRRRRRLRRL i else databaseLRRRRRLRRR i

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  if i < 2206 then databaseLRRRRRLRL i else databaseLRRRRRLRR i

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  if i < 2197 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRLLL (i : Nat) : Clause :=
  if i == 2215 then [(289, true)] else
  if i == 2216 then [(265, false), (264, true), (207, true)] else
  if i == 2217 then [(265, false), (264, true), (150, true)] else
  if i == 2218 then [(264, false), (265, true)] else
  []

noncomputable def databaseLRRRRRRLLR (i : Nat) : Clause :=
  if i == 2219 then [(207, false), (150, false), (265, true)] else
  if i == 2220 then [(289, true)] else
  if i == 2221 then [(266, false), (265, true), (208, true)] else
  if i == 2222 then [(266, false), (265, true), (151, true)] else
  if i == 2223 then [(265, false), (266, true)] else
  []

noncomputable def databaseLRRRRRRLL (i : Nat) : Clause :=
  if i < 2219 then databaseLRRRRRRLLL i else databaseLRRRRRRLLR i

noncomputable def databaseLRRRRRRLRL (i : Nat) : Clause :=
  if i == 2224 then [(208, false), (151, false), (266, true)] else
  if i == 2225 then [(289, true)] else
  if i == 2226 then [(267, false), (266, true), (209, true)] else
  if i == 2227 then [(267, false), (266, true), (152, true)] else
  []

noncomputable def databaseLRRRRRRLRR (i : Nat) : Clause :=
  if i == 2228 then [(266, false), (267, true)] else
  if i == 2229 then [(209, false), (152, false), (267, true)] else
  if i == 2230 then [(289, true)] else
  if i == 2231 then [(268, false), (267, true), (210, true)] else
  if i == 2232 then [(268, false), (267, true), (153, true)] else
  []

noncomputable def databaseLRRRRRRLR (i : Nat) : Clause :=
  if i < 2228 then databaseLRRRRRRLRL i else databaseLRRRRRRLRR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  if i < 2224 then databaseLRRRRRRLL i else databaseLRRRRRRLR i

noncomputable def databaseLRRRRRRRLL (i : Nat) : Clause :=
  if i == 2233 then [(267, false), (268, true)] else
  if i == 2234 then [(210, false), (153, false), (268, true)] else
  if i == 2235 then [(289, true)] else
  if i == 2236 then [(269, false), (268, true), (211, true)] else
  []

noncomputable def databaseLRRRRRRRLR (i : Nat) : Clause :=
  if i == 2237 then [(269, false), (268, true), (154, true)] else
  if i == 2238 then [(268, false), (269, true)] else
  if i == 2239 then [(211, false), (154, false), (269, true)] else
  if i == 2240 then [(289, true)] else
  if i == 2241 then [(270, false), (269, true), (212, true)] else
  []

noncomputable def databaseLRRRRRRRL (i : Nat) : Clause :=
  if i < 2237 then databaseLRRRRRRRLL i else databaseLRRRRRRRLR i

noncomputable def databaseLRRRRRRRRL (i : Nat) : Clause :=
  if i == 2242 then [(270, false), (269, true), (155, true)] else
  if i == 2243 then [(269, false), (270, true)] else
  if i == 2244 then [(212, false), (155, false), (270, true)] else
  if i == 2245 then [(289, true)] else
  []

noncomputable def databaseLRRRRRRRRR (i : Nat) : Clause :=
  if i == 2246 then [(271, false), (270, true), (213, true)] else
  if i == 2247 then [(271, false), (270, true), (156, true)] else
  if i == 2248 then [(270, false), (271, true)] else
  if i == 2249 then [(213, false), (156, false), (271, true)] else
  if i == 2250 then [(289, true)] else
  []

noncomputable def databaseLRRRRRRRR (i : Nat) : Clause :=
  if i < 2246 then databaseLRRRRRRRRL i else databaseLRRRRRRRRR i

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  if i < 2242 then databaseLRRRRRRRL i else databaseLRRRRRRRR i

noncomputable def databaseLRRRRRR (i : Nat) : Clause :=
  if i < 2233 then databaseLRRRRRRL i else databaseLRRRRRRR i

noncomputable def databaseLRRRRR (i : Nat) : Clause :=
  if i < 2215 then databaseLRRRRRL i else databaseLRRRRRR i

noncomputable def databaseLRRRR (i : Nat) : Clause :=
  if i < 2180 then databaseLRRRRL i else databaseLRRRRR i

noncomputable def databaseLRRR (i : Nat) : Clause :=
  if i < 2110 then databaseLRRRL i else databaseLRRRR i

noncomputable def databaseLRR (i : Nat) : Clause :=
  if i < 1969 then databaseLRRL i else databaseLRRR i

noncomputable def databaseLR (i : Nat) : Clause :=
  if i < 1688 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  if i < 1125 then databaseLL i else databaseLR i

noncomputable def databaseRLLLLLLLL (i : Nat) : Clause :=
  if i == 2251 then [(272, false), (271, true), (214, true)] else
  if i == 2252 then [(272, false), (271, true), (157, true)] else
  if i == 2253 then [(271, false), (272, true)] else
  if i == 2254 then [(214, false), (157, false), (272, true)] else
  if i == 2255 then [(289, true)] else
  if i == 2256 then [(273, false), (272, true), (215, true)] else
  if i == 2257 then [(273, false), (272, true), (158, true)] else
  if i == 2258 then [(272, false), (273, true)] else
  []

noncomputable def databaseRLLLLLLLRL (i : Nat) : Clause :=
  if i == 2259 then [(215, false), (158, false), (273, true)] else
  if i == 2260 then [(289, true)] else
  if i == 2261 then [(274, false), (273, true), (216, true)] else
  if i == 2262 then [(274, false), (273, true), (159, true)] else
  []

noncomputable def databaseRLLLLLLLRR (i : Nat) : Clause :=
  if i == 2263 then [(273, false), (274, true)] else
  if i == 2264 then [(216, false), (159, false), (274, true)] else
  if i == 2265 then [(289, true)] else
  if i == 2266 then [(275, false), (274, true), (217, true)] else
  if i == 2267 then [(275, false), (274, true), (160, true)] else
  []

noncomputable def databaseRLLLLLLLR (i : Nat) : Clause :=
  if i < 2263 then databaseRLLLLLLLRL i else databaseRLLLLLLLRR i

noncomputable def databaseRLLLLLLL (i : Nat) : Clause :=
  if i < 2259 then databaseRLLLLLLLL i else databaseRLLLLLLLR i

noncomputable def databaseRLLLLLLRLL (i : Nat) : Clause :=
  if i == 2268 then [(274, false), (275, true)] else
  if i == 2269 then [(217, false), (160, false), (275, true)] else
  if i == 2270 then [(289, true)] else
  if i == 2271 then [(276, false), (275, true), (218, true)] else
  []

noncomputable def databaseRLLLLLLRLR (i : Nat) : Clause :=
  if i == 2272 then [(276, false), (275, true), (161, true)] else
  if i == 2273 then [(275, false), (276, true)] else
  if i == 2274 then [(218, false), (161, false), (276, true)] else
  if i == 2275 then [(289, true)] else
  if i == 2276 then [(277, false), (276, true), (219, true)] else
  []

noncomputable def databaseRLLLLLLRL (i : Nat) : Clause :=
  if i < 2272 then databaseRLLLLLLRLL i else databaseRLLLLLLRLR i

noncomputable def databaseRLLLLLLRRL (i : Nat) : Clause :=
  if i == 2277 then [(277, false), (276, true), (162, true)] else
  if i == 2278 then [(276, false), (277, true)] else
  if i == 2279 then [(219, false), (162, false), (277, true)] else
  if i == 2280 then [(289, true)] else
  []

noncomputable def databaseRLLLLLLRRR (i : Nat) : Clause :=
  if i == 2281 then [(278, false), (277, true), (220, true)] else
  if i == 2282 then [(278, false), (277, true), (163, true)] else
  if i == 2283 then [(277, false), (278, true)] else
  if i == 2284 then [(220, false), (163, false), (278, true)] else
  if i == 2285 then [(289, true)] else
  []

noncomputable def databaseRLLLLLLRR (i : Nat) : Clause :=
  if i < 2281 then databaseRLLLLLLRRL i else databaseRLLLLLLRRR i

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  if i < 2277 then databaseRLLLLLLRL i else databaseRLLLLLLRR i

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  if i < 2268 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRLL (i : Nat) : Clause :=
  if i == 2286 then [(279, false), (278, true), (221, true)] else
  if i == 2287 then [(279, false), (278, true), (164, true)] else
  if i == 2288 then [(278, false), (279, true)] else
  if i == 2289 then [(221, false), (164, false), (279, true)] else
  if i == 2290 then [(289, true)] else
  if i == 2291 then [(280, false), (279, true), (222, true)] else
  if i == 2292 then [(280, false), (279, true), (165, true)] else
  if i == 2293 then [(279, false), (280, true)] else
  []

noncomputable def databaseRLLLLLRLRL (i : Nat) : Clause :=
  if i == 2294 then [(222, false), (165, false), (280, true)] else
  if i == 2295 then [(289, true)] else
  if i == 2296 then [(281, false), (280, true), (223, true)] else
  if i == 2297 then [(281, false), (280, true), (166, true)] else
  []

noncomputable def databaseRLLLLLRLRR (i : Nat) : Clause :=
  if i == 2298 then [(280, false), (281, true)] else
  if i == 2299 then [(223, false), (166, false), (281, true)] else
  if i == 2300 then [(289, true)] else
  if i == 2301 then [(282, false), (281, true), (224, true)] else
  if i == 2302 then [(282, false), (281, true), (167, true)] else
  []

noncomputable def databaseRLLLLLRLR (i : Nat) : Clause :=
  if i < 2298 then databaseRLLLLLRLRL i else databaseRLLLLLRLRR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  if i < 2294 then databaseRLLLLLRLL i else databaseRLLLLLRLR i

noncomputable def databaseRLLLLLRRLL (i : Nat) : Clause :=
  if i == 2303 then [(281, false), (282, true)] else
  if i == 2304 then [(224, false), (167, false), (282, true)] else
  if i == 2305 then [(289, true)] else
  if i == 2306 then [(283, false), (282, true), (225, true)] else
  []

noncomputable def databaseRLLLLLRRLR (i : Nat) : Clause :=
  if i == 2307 then [(283, false), (282, true), (168, true)] else
  if i == 2308 then [(282, false), (283, true)] else
  if i == 2309 then [(225, false), (168, false), (283, true)] else
  if i == 2310 then [(289, true)] else
  if i == 2311 then [(284, false), (283, true), (226, true)] else
  []

noncomputable def databaseRLLLLLRRL (i : Nat) : Clause :=
  if i < 2307 then databaseRLLLLLRRLL i else databaseRLLLLLRRLR i

noncomputable def databaseRLLLLLRRRL (i : Nat) : Clause :=
  if i == 2312 then [(284, false), (283, true), (169, true)] else
  if i == 2313 then [(283, false), (284, true)] else
  if i == 2314 then [(226, false), (169, false), (284, true)] else
  if i == 2315 then [(289, true)] else
  []

noncomputable def databaseRLLLLLRRRR (i : Nat) : Clause :=
  if i == 2316 then [(285, false), (284, true), (227, true)] else
  if i == 2317 then [(285, false), (284, true), (170, true)] else
  if i == 2318 then [(284, false), (285, true)] else
  if i == 2319 then [(227, false), (170, false), (285, true)] else
  if i == 2320 then [(289, true)] else
  []

noncomputable def databaseRLLLLLRRR (i : Nat) : Clause :=
  if i < 2316 then databaseRLLLLLRRRL i else databaseRLLLLLRRRR i

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  if i < 2312 then databaseRLLLLLRRL i else databaseRLLLLLRRR i

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  if i < 2303 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  if i < 2286 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLLL (i : Nat) : Clause :=
  if i == 2321 then [(286, false), (285, true), (228, true)] else
  if i == 2322 then [(286, false), (285, true), (171, true)] else
  if i == 2323 then [(285, false), (286, true)] else
  if i == 2324 then [(228, false), (171, false), (286, true)] else
  if i == 2325 then [(289, true)] else
  if i == 2326 then [(287, false), (286, true), (229, true)] else
  if i == 2327 then [(287, false), (286, true), (172, true)] else
  if i == 2328 then [(286, false), (287, true)] else
  []

noncomputable def databaseRLLLLRLLRL (i : Nat) : Clause :=
  if i == 2329 then [(229, false), (172, false), (287, true)] else
  if i == 2330 then [(289, true)] else
  if i == 2331 then [(288, false), (287, true), (230, true)] else
  if i == 2332 then [(288, false), (287, true), (173, true)] else
  []

noncomputable def databaseRLLLLRLLRR (i : Nat) : Clause :=
  if i == 2333 then [(287, false), (288, true)] else
  if i == 2334 then [(230, false), (173, false), (288, true)] else
  if i == 2335 then [(289, true)] else
  if i == 2336 then [(289, false), (288, true), (231, true)] else
  if i == 2337 then [(289, false), (288, true), (174, true)] else
  []

noncomputable def databaseRLLLLRLLR (i : Nat) : Clause :=
  if i < 2333 then databaseRLLLLRLLRL i else databaseRLLLLRLLRR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  if i < 2329 then databaseRLLLLRLLL i else databaseRLLLLRLLR i

noncomputable def databaseRLLLLRLRLL (i : Nat) : Clause :=
  if i == 2338 then [(288, false), (289, true)] else
  if i == 2339 then [(231, false), (174, false), (289, true)] else
  if i == 2340 then [(289, true)] else
  if i == 2341 then [(288, true), (174, true)] else
  []

noncomputable def databaseRLLLLRLRLR (i : Nat) : Clause :=
  if i == 2342 then [(50, false), (38, false), (44, false), (46, false), (42, false), (56, false)] else
  if i == 2343 then [(64, false), (80, false), (72, false), (118, false)] else
  if i == 2344 then [(68, false), (76, false), (32, false), (44, false), (116, false), (56, false)] else
  if i == 2345 then [(36, false), (76, false), (28, false), (32, false), (24, false), (116, false), (56, false)] else
  if i == 2346 then [(54, false), (64, false), (48, false), (84, false), (40, false), (44, false), (60, false)] else
  []

noncomputable def databaseRLLLLRLRL (i : Nat) : Clause :=
  if i < 2342 then databaseRLLLLRLRLL i else databaseRLLLLRLRLR i

noncomputable def databaseRLLLLRLRRL (i : Nat) : Clause :=
  if i == 2347 then [(42, false), (48, false), (28, false), (84, false), (40, false), (44, false), (56, false)] else
  if i == 2348 then [(62, false), (48, false), (20, false), (92, false), (52, false), (76, false), (72, false)] else
  if i == 2349 then [(54, false), (48, false), (52, false), (72, false), (118, false)] else
  if i == 2350 then [(62, false), (32, false), (80, false), (52, false), (68, false), (72, false), (56, false)] else
  []

noncomputable def databaseRLLLLRLRRR (i : Nat) : Clause :=
  if i == 2351 then [(74, false), (18, false), (76, false), (32, false), (68, false), (72, false), (60, false)] else
  if i == 2352 then [(51, false), (50, false), (54, false), (52, false), (233, false)] else
  if i == 2353 then [(24, false), (84, false), (48, false), (36, false), (64, false), (44, false), (0, false)] else
  if i == 2354 then [(62, false), (68, false), (64, false), (44, false), (118, false)] else
  if i == 2355 then [(65, false), (66, false), (62, false), (64, false), (233, false)] else
  []

noncomputable def databaseRLLLLRLRR (i : Nat) : Clause :=
  if i < 2351 then databaseRLLLLRLRRL i else databaseRLLLLRLRRR i

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  if i < 2347 then databaseRLLLLRLRL i else databaseRLLLLRLRR i

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  if i < 2338 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRLL (i : Nat) : Clause :=
  if i == 2356 then [(61, false), (76, false), (54, false), (48, false), (233, false)] else
  if i == 2357 then [(55, false), (67, false), (65, false), (54, false), (233, false)] else
  if i == 2358 then [(65, false), (61, false), (54, false), (72, false), (233, false)] else
  if i == 2359 then [(61, false), (54, false), (72, false), (233, false)] else
  if i == 2360 then [(73, false), (54, false), (72, false), (233, false)] else
  if i == 2361 then [(54, false), (72, false), (233, false)] else
  if i == 2362 then [(50, false), (43, false), (49, false), (71, false), (55, false), (65, false), (233, false)] else
  if i == 2363 then [(43, false), (71, false), (65, false), (62, false), (233, false)] else
  []

noncomputable def databaseRLLLLRRLRL (i : Nat) : Clause :=
  if i == 2364 then [(71, false), (65, false), (72, false), (233, false)] else
  if i == 2365 then [(65, false), (72, false), (233, false)] else
  if i == 2366 then [(55, false), (45, false), (51, false), (117, false)] else
  if i == 2367 then [(45, false), (72, false), (233, false)] else
  []

noncomputable def databaseRLLLLRRLRR (i : Nat) : Clause :=
  if i == 2368 then [(61, false), (72, false), (233, false)] else
  if i == 2369 then [(72, false), (233, false)] else
  if i == 2370 then [(51, false), (63, false), (55, false), (233, false)] else
  if i == 2371 then [(62, false), (65, false), (71, false), (233, false)] else
  if i == 2372 then [(63, false), (55, false), (71, false), (233, false)] else
  []

noncomputable def databaseRLLLLRRLR (i : Nat) : Clause :=
  if i < 2368 then databaseRLLLLRRLRL i else databaseRLLLLRRLRR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  if i < 2364 then databaseRLLLLRRLL i else databaseRLLLLRRLR i

noncomputable def databaseRLLLLRRRLL (i : Nat) : Clause :=
  if i == 2373 then [(55, false), (71, false), (233, false)] else
  if i == 2374 then [(65, false), (61, false), (71, false), (117, false)] else
  if i == 2375 then [(53, false), (71, false), (233, false)] else
  if i == 2376 then [(71, false), (233, false)] else
  []

noncomputable def databaseRLLLLRRRLR (i : Nat) : Clause :=
  if i == 2377 then [(63, false), (51, false), (233, false)] else
  if i == 2378 then [(47, false), (54, false), (51, false), (233, false)] else
  if i == 2379 then [(54, false), (51, false), (233, false)] else
  if i == 2380 then [(69, false), (51, false), (233, false)] else
  if i == 2381 then [(51, false), (233, false)] else
  []

noncomputable def databaseRLLLLRRRL (i : Nat) : Clause :=
  if i < 2377 then databaseRLLLLRRRLL i else databaseRLLLLRRRLR i

noncomputable def databaseRLLLLRRRRL (i : Nat) : Clause :=
  if i == 2382 then [(61, false), (233, false)] else
  if i == 2383 then [(53, false), (233, false)] else
  if i == 2384 then [(233, false)] else
  if i == 2385 then [(44, false), (47, false), (49, false), (54, false), (60, false), (56, false), (59, false), (61, false)] else
  []

noncomputable def databaseRLLLLRRRRR (i : Nat) : Clause :=
  if i == 2386 then [(52, false), (72, false), (47, false), (65, false), (54, false), (118, false), (59, false), (61, false)] else
  if i == 2387 then [(47, false), (49, false), (65, false), (54, false), (118, false), (59, false), (119, false)] else
  if i == 2388 then [(72, false), (69, false), (65, false), (60, false), (56, false), (63, false), (59, false), (119, false)] else
  if i == 2389 then [(65, false), (118, false), (63, false), (59, false), (119, false)] else
  if i == 2390 then [(44, false), (51, false), (60, false), (56, false), (63, false), (59, false), (119, false)] else
  []

noncomputable def databaseRLLLLRRRR (i : Nat) : Clause :=
  if i < 2386 then databaseRLLLLRRRRL i else databaseRLLLLRRRRR i

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  if i < 2382 then databaseRLLLLRRRL i else databaseRLLLLRRRR i

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  if i < 2373 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  if i < 2356 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  if i < 2321 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLLL (i : Nat) : Clause :=
  if i == 2391 then [(77, false), (75, false), (73, false), (72, false), (49, false), (69, false), (54, false), (60, false), (56, false), (63, false), (55, false)] else
  if i == 2392 then [(46, false), (51, false), (60, false), (56, false), (63, false), (59, false), (119, false)] else
  if i == 2393 then [(63, false), (59, false), (234, false)] else
  if i == 2394 then [(54, false), (49, false), (69, false), (56, false), (53, false), (59, false), (55, false)] else
  if i == 2395 then [(49, false), (69, false), (56, false), (53, false), (59, false), (119, false)] else
  if i == 2396 then [(62, false), (69, false), (56, false), (53, false), (59, false), (119, false)] else
  if i == 2397 then [(51, false), (64, false), (54, false), (67, false), (69, false), (60, false), (56, false), (59, false), (119, false)] else
  if i == 2398 then [(66, false), (65, false), (42, false), (54, false), (67, false), (69, false), (60, false)] else
  []

noncomputable def databaseRLLLRLLLRL (i : Nat) : Clause :=
  if i == 2399 then [(69, false), (60, false), (56, false), (53, false), (59, false), (119, false)] else
  if i == 2400 then [(65, false), (54, false), (118, false), (53, false), (59, false), (119, false)] else
  if i == 2401 then [(54, false), (118, false), (53, false), (59, false), (119, false)] else
  if i == 2402 then [(59, false), (234, false)] else
  []

noncomputable def databaseRLLLRLLLRR (i : Nat) : Clause :=
  if i == 2403 then [(52, false), (70, false), (66, false), (67, false), (62, false), (234, false)] else
  if i == 2404 then [(69, false), (48, false), (53, false), (45, false), (66, false), (62, false), (234, false)] else
  if i == 2405 then [(66, false), (67, false), (51, false), (62, false), (234, false)] else
  if i == 2406 then [(47, false), (67, false), (51, false), (62, false), (234, false)] else
  if i == 2407 then [(45, false), (39, false), (67, false), (51, false), (62, false), (234, false)] else
  []

noncomputable def databaseRLLLRLLLR (i : Nat) : Clause :=
  if i < 2403 then databaseRLLLRLLLRL i else databaseRLLLRLLLRR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  if i < 2399 then databaseRLLLRLLLL i else databaseRLLLRLLLR i

noncomputable def databaseRLLLRLLRLL (i : Nat) : Clause :=
  if i == 2408 then [(39, false), (53, false), (67, false), (51, false), (62, false), (234, false)] else
  if i == 2409 then [(53, false), (67, false), (51, false), (62, false), (234, false)] else
  if i == 2410 then [(67, false), (51, false), (62, false), (234, false)] else
  if i == 2411 then [(42, false), (51, false), (62, false), (234, false)] else
  []

noncomputable def databaseRLLLRLLRLR (i : Nat) : Clause :=
  if i == 2412 then [(50, false), (74, false), (52, false), (49, false), (51, false), (62, false), (56, false)] else
  if i == 2413 then [(51, false), (62, false), (234, false)] else
  if i == 2414 then [(66, false), (74, false), (49, false), (52, false), (62, false), (234, false)] else
  if i == 2415 then [(74, false), (49, false), (52, false), (62, false), (234, false)] else
  if i == 2416 then [(49, false), (52, false), (62, false), (234, false)] else
  []

noncomputable def databaseRLLLRLLRL (i : Nat) : Clause :=
  if i < 2412 then databaseRLLLRLLRLL i else databaseRLLLRLLRLR i

noncomputable def databaseRLLLRLLRRL (i : Nat) : Clause :=
  if i == 2417 then [(52, false), (62, false), (234, false)] else
  if i == 2418 then [(46, false), (42, false), (62, false), (234, false)] else
  if i == 2419 then [(77, false), (41, false), (47, false), (67, false), (53, false), (65, false), (57, false)] else
  if i == 2420 then [(42, false), (62, false), (234, false)] else
  []

noncomputable def databaseRLLLRLLRRR (i : Nat) : Clause :=
  if i == 2421 then [(62, false), (234, false)] else
  if i == 2422 then [(47, false), (234, false)] else
  if i == 2423 then [(234, false)] else
  if i == 2424 then [(177, true), (235, false)] else
  if i == 2425 then [(120, true), (235, false)] else
  []

noncomputable def databaseRLLLRLLRR (i : Nat) : Clause :=
  if i < 2421 then databaseRLLLRLLRRL i else databaseRLLLRLLRRR i

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  if i < 2417 then databaseRLLLRLLRL i else databaseRLLLRLLRR i

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  if i < 2408 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRLL (i : Nat) : Clause :=
  if i == 2426 then [(60, false), (48, false), (65, false), (61, false), (57, false), (66, false), (46, false), (54, false)] else
  if i == 2427 then [(49, false), (73, false), (63, false), (57, false), (65, false), (56, false), (66, false), (62, false), (71, false)] else
  if i == 2428 then [(67, false), (52, false), (63, false), (57, false), (65, false), (62, false), (71, false)] else
  if i == 2429 then [(63, false), (57, false), (65, false), (56, false), (66, false), (46, false), (62, false), (71, false)] else
  if i == 2430 then [(47, false), (67, false), (63, false), (57, false), (55, false), (71, false)] else
  if i == 2431 then [(40, false), (84, false), (44, false), (42, false), (41, false), (51, false), (62, false)] else
  if i == 2432 then [(75, false), (72, false), (49, false), (64, false), (63, false), (57, false), (55, false), (51, false), (56, false), (46, false), (62, false), (71, false)] else
  if i == 2433 then [(72, false), (49, false), (71, false), (64, false), (63, false), (57, false), (55, false), (51, false), (56, false), (46, false), (62, false)] else
  []

noncomputable def databaseRLLLRLRLRL (i : Nat) : Clause :=
  if i == 2434 then [(67, false), (78, false), (59, false), (43, false), (45, false), (56, false), (65, false), (75, false), (52, false), (63, false), (54, false)] else
  if i == 2435 then [(91, false), (35, false), (65, false), (63, false), (78, false), (49, false), (52, false)] else
  if i == 2436 then [(61, false), (25, false), (75, false), (68, false), (43, false), (52, false), (54, false)] else
  if i == 2437 then [(76, false), (68, false), (60, false), (52, false), (70, false), (62, false)] else
  []

noncomputable def databaseRLLLRLRLRR (i : Nat) : Clause :=
  if i == 2438 then [(68, false), (82, false), (92, false), (80, false), (44, false), (40, false), (60, false), (54, false)] else
  if i == 2439 then [(110, false), (88, false), (44, false), (78, false), (62, false), (66, false), (46, false)] else
  if i == 2440 then [(49, false), (34, false), (40, false), (28, false), (68, false), (64, false), (42, false), (56, false), (46, false)] else
  if i == 2441 then [(92, false), (53, false), (78, false), (36, false), (79, false), (64, false), (40, false)] else
  if i == 2442 then [(31, false), (47, false), (39, false), (63, false), (65, false), (64, false), (56, false), (59, false), (35, false)] else
  []

noncomputable def databaseRLLLRLRLR (i : Nat) : Clause :=
  if i < 2438 then databaseRLLLRLRLRL i else databaseRLLLRLRLRR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  if i < 2434 then databaseRLLLRLRLL i else databaseRLLLRLRLR i

noncomputable def databaseRLLLRLRRLL (i : Nat) : Clause :=
  if i == 2443 then [(61, false), (49, false), (33, false), (74, false), (78, false), (85, false), (47, false), (63, false), (65, false), (64, false), (59, false)] else
  if i == 2444 then [(49, false), (33, false), (74, false), (78, false), (41, false), (85, false), (47, false), (39, false), (63, false), (65, false), (64, false), (59, false), (35, false)] else
  if i == 2445 then [(74, false), (78, false), (41, false), (47, false), (39, false), (63, false), (65, false), (64, false), (56, false), (59, false), (35, false)] else
  if i == 2446 then [(78, false), (41, false), (35, false), (47, false), (39, false), (63, false), (65, false), (64, false), (56, false), (59, false)] else
  []

noncomputable def databaseRLLLRLRRLR (i : Nat) : Clause :=
  if i == 2447 then [(41, false), (47, false), (39, false), (63, false), (65, false), (64, false), (56, false), (59, false), (35, false)] else
  if i == 2448 then [(35, false), (67, false), (38, false), (47, false), (63, false), (65, false), (64, false), (59, false)] else
  if i == 2449 then [(41, false), (77, false), (81, false), (87, false), (50, false), (55, false), (67, false), (38, false), (47, false), (63, false), (59, false)] else
  if i == 2450 then [(77, false), (81, false), (50, false), (67, false), (42, false), (38, false), (47, false), (63, false), (65, false), (59, false)] else
  if i == 2451 then [(67, false), (42, false), (38, false), (47, false), (63, false), (65, false), (64, false), (59, false)] else
  []

noncomputable def databaseRLLLRLRRL (i : Nat) : Clause :=
  if i < 2447 then databaseRLLLRLRRLL i else databaseRLLLRLRRLR i

noncomputable def databaseRLLLRLRRRL (i : Nat) : Clause :=
  if i == 2452 then [(66, false), (73, false), (45, false), (65, false), (81, false), (49, false), (63, false), (59, false)] else
  if i == 2453 then [(56, false), (81, false), (62, false), (47, false), (59, false), (65, false), (45, false), (49, false), (63, false)] else
  if i == 2454 then [(81, false), (62, false), (55, false), (47, false), (59, false), (65, false), (45, false), (49, false), (63, false)] else
  if i == 2455 then [(62, false), (55, false), (78, false), (47, false), (59, false), (65, false), (45, false), (49, false), (63, false)] else
  []

noncomputable def databaseRLLLRLRRRR (i : Nat) : Clause :=
  if i == 2456 then [(55, false), (60, false), (35, false), (54, false), (47, false), (59, false), (65, false), (45, false), (49, false), (63, false)] else
  if i == 2457 then [(64, false), (66, false), (61, false), (60, false), (54, false), (47, false), (59, false), (45, false), (49, false), (63, false)] else
  if i == 2458 then [(66, false), (60, false), (35, false), (54, false), (47, false), (59, false), (65, false), (45, false), (49, false), (63, false)] else
  if i == 2459 then [(41, false), (52, false), (69, false), (51, false), (68, false), (50, false), (60, false), (59, false), (49, false)] else
  if i == 2460 then [(73, false), (30, false), (77, false), (79, false), (40, false), (75, false), (69, false), (50, false)] else
  []

noncomputable def databaseRLLLRLRRR (i : Nat) : Clause :=
  if i < 2456 then databaseRLLLRLRRRL i else databaseRLLLRLRRRR i

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  if i < 2452 then databaseRLLLRLRRL i else databaseRLLLRLRRR i

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  if i < 2443 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  if i < 2426 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLLL (i : Nat) : Clause :=
  if i == 2461 then [(64, false), (34, false), (25, false), (49, false), (51, false), (81, false), (77, false), (79, false), (50, false)] else
  if i == 2462 then [(70, false), (71, false), (76, false), (69, false), (68, false), (63, false), (52, false), (49, false), (77, false)] else
  if i == 2463 then [(37, false), (61, false), (57, false), (50, false), (67, false), (60, false), (76, false), (68, false), (47, false), (52, false)] else
  if i == 2464 then [(61, false), (50, false), (67, false), (41, false), (73, false), (60, false), (76, false), (68, false), (47, false), (52, false)] else
  if i == 2465 then [(80, false), (81, false), (46, false), (55, false), (54, false), (50, false), (67, false), (41, false), (32, false), (72, false), (60, false), (68, false)] else
  if i == 2466 then [(79, false), (55, false), (54, false), (50, false), (67, false), (41, false), (73, false), (32, false), (72, false), (60, false), (76, false), (68, false), (47, false)] else
  if i == 2467 then [(50, false), (67, false), (41, false), (73, false), (60, false), (76, false), (68, false), (47, false), (52, false)] else
  if i == 2468 then [(47, false), (42, false), (77, false), (46, false), (55, false), (57, false), (67, false), (68, false)] else
  []

noncomputable def databaseRLLLRRLLRL (i : Nat) : Clause :=
  if i == 2469 then [(72, false), (83, false), (64, false), (51, false), (42, false), (77, false), (53, false), (54, false), (41, false), (66, false), (67, false), (60, false), (68, false)] else
  if i == 2470 then [(54, false), (41, false), (46, false), (55, false), (57, false), (66, false), (67, false), (60, false), (68, false)] else
  if i == 2471 then [(62, false), (46, false), (57, false), (66, false), (67, false), (60, false), (68, false)] else
  if i == 2472 then [(46, false), (55, false), (57, false), (66, false), (67, false), (60, false), (68, false)] else
  []

noncomputable def databaseRLLLRRLLRR (i : Nat) : Clause :=
  if i == 2473 then [(60, false), (61, false), (74, false), (64, false), (62, false), (67, false), (46, false)] else
  if i == 2474 then [(67, false), (31, false), (43, false), (47, false), (77, false), (57, false), (55, false)] else
  if i == 2475 then [(49, false), (85, false), (43, false), (47, false), (55, false), (45, false)] else
  if i == 2476 then [(46, false), (60, false), (57, false), (51, false), (45, false), (67, false), (43, false), (47, false), (55, false)] else
  if i == 2477 then [(60, false), (75, false), (45, false), (67, false), (85, false), (43, false), (47, false), (55, false)] else
  []

noncomputable def databaseRLLLRRLLR (i : Nat) : Clause :=
  if i < 2473 then databaseRLLLRRLLRL i else databaseRLLLRRLLRR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  if i < 2469 then databaseRLLLRRLLL i else databaseRLLLRRLLR i

noncomputable def databaseRLLLRRLRLL (i : Nat) : Clause :=
  if i == 2478 then [(70, false), (56, false), (25, false), (57, false), (77, false), (75, false), (45, false), (67, false), (85, false), (47, false), (55, false)] else
  if i == 2479 then [(75, false), (45, false), (67, false), (85, false), (43, false), (47, false), (55, false)] else
  if i == 2480 then [(54, false), (46, false), (56, false), (77, false), (57, false), (51, false), (45, false), (67, false), (47, false), (55, false)] else
  if i == 2481 then [(46, false), (56, false), (77, false), (57, false), (51, false), (45, false), (67, false), (47, false), (55, false)] else
  []

noncomputable def databaseRLLLRRLRLR (i : Nat) : Clause :=
  if i == 2482 then [(77, false), (57, false), (51, false), (45, false), (67, false), (47, false), (55, false), (66, false), (44, false), (48, false), (62, false), (70, false)] else
  if i == 2483 then [(57, false), (51, false), (45, false), (67, false), (47, false), (55, false), (64, false), (66, false), (44, false), (48, false), (62, false), (70, false)] else
  if i == 2484 then [(51, false), (45, false), (67, false), (47, false), (55, false), (64, false), (66, false), (44, false), (48, false), (62, false), (70, false), (56, false)] else
  if i == 2485 then [(41, false), (73, false), (53, false), (57, false), (65, false), (45, false), (67, false), (47, false), (55, false), (48, false), (62, false)] else
  if i == 2486 then [(73, false), (57, false), (65, false), (45, false), (67, false), (47, false), (55, false), (66, false), (48, false), (62, false), (70, false)] else
  []

noncomputable def databaseRLLLRRLRL (i : Nat) : Clause :=
  if i < 2482 then databaseRLLLRRLRLL i else databaseRLLLRRLRLR i

noncomputable def databaseRLLLRRLRRL (i : Nat) : Clause :=
  if i == 2487 then [(75, false), (43, false), (57, false), (65, false), (45, false), (67, false), (47, false), (55, false), (66, false), (48, false)] else
  if i == 2488 then [(57, false), (65, false), (45, false), (67, false), (47, false), (55, false), (66, false), (48, false), (62, false), (70, false)] else
  if i == 2489 then [(62, false), (78, false), (66, false), (41, false), (43, false), (45, false), (67, false), (47, false), (55, false), (48, false)] else
  if i == 2490 then [(82, false), (70, false), (54, false), (78, false), (66, false), (63, false), (41, false), (43, false), (45, false), (67, false), (47, false)] else
  []

noncomputable def databaseRLLLRRLRRR (i : Nat) : Clause :=
  if i == 2491 then [(60, false), (54, false), (52, false), (66, false), (77, false), (41, false), (67, false), (55, false), (48, false)] else
  if i == 2492 then [(66, false), (41, false), (43, false), (59, false), (65, false), (45, false), (67, false), (47, false), (55, false), (48, false)] else
  if i == 2493 then [(52, false), (55, false), (48, false), (54, false), (50, false), (67, false)] else
  if i == 2494 then [(70, false), (60, false), (55, false), (48, false), (88, false), (23, false), (80, false), (72, false), (54, false), (50, false), (41, false)] else
  if i == 2495 then [(51, false), (55, false), (48, false), (80, false), (72, false), (54, false), (77, false), (50, false), (41, false), (67, false)] else
  []

noncomputable def databaseRLLLRRLRR (i : Nat) : Clause :=
  if i < 2491 then databaseRLLLRRLRRL i else databaseRLLLRRLRRR i

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  if i < 2487 then databaseRLLLRRLRL i else databaseRLLLRRLRR i

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  if i < 2478 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRLLL (i : Nat) : Clause :=
  if i == 2496 then [(55, false), (48, false), (80, false), (72, false), (54, false), (77, false), (50, false), (41, false), (67, false)] else
  if i == 2497 then [(77, false), (78, false), (81, false), (20, false), (67, false), (88, false), (80, false), (72, false), (41, false), (65, false), (61, false), (54, false)] else
  if i == 2498 then [(46, false), (67, false), (88, false), (80, false), (72, false), (41, false), (65, false), (60, false), (61, false), (48, false), (54, false), (50, false)] else
  if i == 2499 then [(41, false), (46, false), (50, false), (61, false), (68, false), (54, false), (59, false), (80, false), (72, false)] else
  []

noncomputable def databaseRLLLRRRLLR (i : Nat) : Clause :=
  if i == 2500 then [(33, false), (88, false), (75, false), (46, false), (54, false), (59, false), (80, false), (72, false)] else
  if i == 2501 then [(39, false), (75, false), (46, false), (50, false), (61, false), (54, false), (59, false), (80, false), (72, false)] else
  if i == 2502 then [(88, false), (59, false), (70, false), (42, false), (56, false), (47, false), (76, false), (66, false), (54, false), (80, false), (72, false)] else
  if i == 2503 then [(43, false), (55, false), (32, false), (59, false), (47, false), (76, false), (54, false)] else
  if i == 2504 then [(64, false), (56, false), (76, false), (80, false), (72, false)] else
  []

noncomputable def databaseRLLLRRRLL (i : Nat) : Clause :=
  if i < 2500 then databaseRLLLRRRLLL i else databaseRLLLRRRLLR i

noncomputable def databaseRLLLRRRLRL (i : Nat) : Clause :=
  if i == 2505 then [(59, false), (70, false), (42, false), (56, false), (47, false), (76, false), (66, false), (54, false), (80, false), (72, false)] else
  if i == 2506 then [(78, false), (76, false), (66, false), (75, false), (54, false), (80, false), (72, false)] else
  if i == 2507 then [(42, false), (70, false), (47, false), (73, false), (63, false), (57, false), (52, false), (56, false), (76, false)] else
  if i == 2508 then [(70, false), (47, false), (73, false), (63, false), (57, false), (54, false), (52, false), (56, false), (76, false), (72, false)] else
  []

noncomputable def databaseRLLLRRRLRR (i : Nat) : Clause :=
  if i == 2509 then [(74, false), (30, false), (73, false), (63, false), (52, false), (76, false), (72, false)] else
  if i == 2510 then [(66, false), (46, false), (73, false), (63, false), (54, false), (56, false), (76, false), (80, false), (72, false)] else
  if i == 2511 then [(66, false), (54, false), (73, false), (63, false), (46, false), (56, false), (76, false), (72, false)] else
  if i == 2512 then [(76, false), (84, false), (37, false), (68, false), (50, false), (80, false), (56, false), (63, false)] else
  if i == 2513 then [(44, false), (81, false), (84, false), (68, false), (47, false), (75, false), (50, false), (42, false), (46, false), (56, false)] else
  []

noncomputable def databaseRLLLRRRLR (i : Nat) : Clause :=
  if i < 2509 then databaseRLLLRRRLRL i else databaseRLLLRRRLRR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  if i < 2505 then databaseRLLLRRRLL i else databaseRLLLRRRLR i

noncomputable def databaseRLLLRRRRLL (i : Nat) : Clause :=
  if i == 2514 then [(52, false), (79, false), (63, false), (62, false), (75, false), (42, false), (46, false), (72, false), (50, false), (56, false)] else
  if i == 2515 then [(38, false), (25, false), (51, false), (61, false), (64, false), (63, false), (75, false), (42, false), (46, false), (68, false), (50, false)] else
  if i == 2516 then [(82, false), (59, false), (78, false), (81, false), (61, false), (64, false), (79, false), (63, false), (62, false), (75, false), (46, false), (68, false), (50, false)] else
  if i == 2517 then [(71, false), (79, false), (63, false), (62, false), (47, false), (75, false), (42, false), (46, false), (72, false), (68, false), (50, false), (56, false)] else
  []

noncomputable def databaseRLLLRRRRLR (i : Nat) : Clause :=
  if i == 2518 then [(62, false), (64, false), (51, false), (39, false), (61, false), (68, false), (63, false), (75, false), (50, false)] else
  if i == 2519 then [(59, false), (62, false), (51, false), (39, false), (61, false), (68, false), (63, false), (75, false), (50, false)] else
  if i == 2520 then [(62, false), (51, false), (39, false), (61, false), (68, false), (63, false), (75, false), (50, false)] else
  if i == 2521 then [(44, false), (45, false), (33, false), (59, false), (69, false), (34, false), (29, false), (89, false), (51, false), (39, false), (68, false)] else
  if i == 2522 then [(51, false), (39, false), (61, false), (68, false), (63, false), (75, false), (50, false)] else
  []

noncomputable def databaseRLLLRRRRL (i : Nat) : Clause :=
  if i < 2518 then databaseRLLLRRRRLL i else databaseRLLLRRRRLR i

noncomputable def databaseRLLLRRRRRL (i : Nat) : Clause :=
  if i == 2523 then [(63, false), (73, false), (39, false), (56, false), (61, false), (66, false), (45, false), (51, false), (69, false), (72, false)] else
  if i == 2524 then [(49, false), (41, false), (79, false), (53, false), (39, false), (45, false), (69, false)] else
  if i == 2525 then [(67, false), (79, false), (53, false), (73, false), (39, false), (70, false), (56, false), (66, false), (45, false), (51, false), (69, false)] else
  if i == 2526 then [(73, false), (39, false), (56, false), (61, false), (66, false), (45, false), (51, false), (69, false), (72, false)] else
  []

noncomputable def databaseRLLLRRRRRR (i : Nat) : Clause :=
  if i == 2527 then [(66, false), (79, false), (49, false), (53, false), (39, false), (45, false), (69, false)] else
  if i == 2528 then [(64, false), (40, false), (62, false), (56, false), (50, false), (31, false), (75, false), (79, false), (53, false), (69, false)] else
  if i == 2529 then [(79, false), (49, false), (53, false), (39, false), (45, false), (69, false)] else
  if i == 2530 then [(44, false), (62, false), (40, false), (52, false), (56, false), (50, false)] else
  if i == 2531 then [(62, false), (40, false), (31, false), (52, false), (42, false), (56, false), (50, false), (37, false), (69, false)] else
  []

noncomputable def databaseRLLLRRRRR (i : Nat) : Clause :=
  if i < 2527 then databaseRLLLRRRRRL i else databaseRLLLRRRRRR i

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  if i < 2523 then databaseRLLLRRRRL i else databaseRLLLRRRRR i

noncomputable def databaseRLLLRRR (i : Nat) : Clause :=
  if i < 2514 then databaseRLLLRRRL i else databaseRLLLRRRR i

noncomputable def databaseRLLLRR (i : Nat) : Clause :=
  if i < 2496 then databaseRLLLRRL i else databaseRLLLRRR i

noncomputable def databaseRLLLR (i : Nat) : Clause :=
  if i < 2461 then databaseRLLLRL i else databaseRLLLRR i

noncomputable def databaseRLLL (i : Nat) : Clause :=
  if i < 2391 then databaseRLLLL i else databaseRLLLR i

noncomputable def databaseRLLRLLLLL (i : Nat) : Clause :=
  if i == 2532 then [(37, false), (84, false), (24, false), (54, false), (44, false), (76, false), (56, false), (52, false), (50, false)] else
  if i == 2533 then [(53, false), (77, false), (69, false), (54, false), (68, false), (82, false), (56, false), (52, false), (50, false)] else
  if i == 2534 then [(69, false), (79, false), (84, false), (24, false), (80, false), (54, false), (68, false), (82, false), (76, false), (56, false), (52, false), (50, false)] else
  if i == 2535 then [(80, false), (68, false), (82, false), (44, false), (76, false), (56, false), (52, false), (50, false)] else
  if i == 2536 then [(68, false), (44, false), (50, false), (82, false), (76, false), (56, false), (80, false)] else
  if i == 2537 then [(44, false), (70, false), (42, false), (38, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  if i == 2538 then [(38, false), (44, false), (74, false), (48, false), (56, false), (50, false)] else
  if i == 2539 then [(79, false), (30, false), (16, false), (88, false), (46, false), (64, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  []

noncomputable def databaseRLLRLLLLRL (i : Nat) : Clause :=
  if i == 2540 then [(88, false), (46, false), (54, false), (44, false), (74, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  if i == 2541 then [(46, false), (54, false), (44, false), (74, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  if i == 2542 then [(69, false), (54, false), (78, false), (44, false), (100, false), (70, false), (64, false), (74, false), (76, false), (82, false), (56, false), (50, false)] else
  if i == 2543 then [(54, false), (44, false), (100, false), (70, false), (64, false), (74, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  []

noncomputable def databaseRLLRLLLLRR (i : Nat) : Clause :=
  if i == 2544 then [(71, false), (35, false), (59, false), (63, false), (47, false), (78, false), (48, false)] else
  if i == 2545 then [(20, false), (24, false), (36, false), (44, false), (28, false), (64, false)] else
  if i == 2546 then [(44, false), (100, false), (70, false), (64, false), (74, false), (48, false), (76, false), (82, false), (56, false), (50, false)] else
  if i == 2547 then [(60, false), (34, false), (76, false), (62, false), (42, false), (80, false), (50, false), (70, false), (64, false)] else
  if i == 2548 then [(34, false), (76, false), (64, false), (62, false), (42, false), (80, false), (50, false), (70, false)] else
  []

noncomputable def databaseRLLRLLLLR (i : Nat) : Clause :=
  if i < 2544 then databaseRLLRLLLLRL i else databaseRLLRLLLLRR i

noncomputable def databaseRLLRLLLL (i : Nat) : Clause :=
  if i < 2540 then databaseRLLRLLLLL i else databaseRLLRLLLLR i

noncomputable def databaseRLLRLLLRLL (i : Nat) : Clause :=
  if i == 2549 then [(75, false), (69, false), (73, false), (81, false), (49, false), (63, false), (71, false), (59, false)] else
  if i == 2550 then [(69, false), (73, false), (81, false), (75, false), (63, false), (71, false)] else
  if i == 2551 then [(51, false), (60, false), (54, false), (52, false), (57, false), (47, false), (75, false)] else
  if i == 2552 then [(42, false), (71, false), (48, false), (65, false), (54, false), (53, false), (60, false), (64, false), (57, false), (75, false)] else
  []

noncomputable def databaseRLLRLLLRLR (i : Nat) : Clause :=
  if i == 2553 then [(71, false), (65, false), (54, false), (53, false), (61, false), (60, false), (64, false), (57, false), (75, false)] else
  if i == 2554 then [(70, false), (48, false), (67, false), (65, false), (54, false), (61, false), (60, false), (64, false), (57, false), (75, false)] else
  if i == 2555 then [(65, false), (54, false), (53, false), (61, false), (60, false), (64, false), (57, false), (75, false)] else
  if i == 2556 then [(67, false), (69, false), (61, false), (46, false), (53, false), (60, false), (64, false), (75, false)] else
  if i == 2557 then [(50, false), (35, false), (77, false), (45, false), (69, false), (53, false), (33, false), (73, false), (51, false), (62, false), (59, false), (55, false), (75, false)] else
  []

noncomputable def databaseRLLRLLLRL (i : Nat) : Clause :=
  if i < 2553 then databaseRLLRLLLRLL i else databaseRLLRLLLRLR i

noncomputable def databaseRLLRLLLRRL (i : Nat) : Clause :=
  if i == 2558 then [(77, false), (85, false), (69, false), (51, false), (62, false), (59, false), (67, false), (55, false), (64, false), (75, false)] else
  if i == 2559 then [(46, false), (39, false), (69, false), (51, false), (59, false), (67, false), (55, false), (64, false), (75, false)] else
  if i == 2560 then [(87, false), (45, false), (69, false), (33, false), (73, false), (51, false), (59, false)] else
  if i == 2561 then [(69, false), (51, false), (62, false), (59, false), (67, false), (55, false), (64, false), (75, false)] else
  []

noncomputable def databaseRLLRLLLRRR (i : Nat) : Clause :=
  if i == 2562 then [(42, false), (77, false), (34, false), (79, false), (53, false), (46, false), (67, false), (64, false), (75, false), (45, false), (73, false)] else
  if i == 2563 then [(33, false), (47, false), (31, false), (26, false), (51, false), (40, false), (34, false), (35, false), (73, false)] else
  if i == 2564 then [(47, false), (26, false), (91, false), (51, false), (40, false), (56, false), (34, false), (79, false), (77, false), (46, false), (67, false), (75, false), (45, false), (73, false)] else
  if i == 2565 then [(69, false), (40, false), (56, false), (74, false), (35, false), (79, false), (46, false), (64, false)] else
  if i == 2566 then [(34, false), (79, false), (77, false), (53, false), (46, false), (67, false), (64, false), (75, false), (45, false), (73, false)] else
  []

noncomputable def databaseRLLRLLLRR (i : Nat) : Clause :=
  if i < 2562 then databaseRLLRLLLRRL i else databaseRLLRLLLRRR i

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  if i < 2558 then databaseRLLRLLLRL i else databaseRLLRLLLRR i

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  if i < 2549 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRLL (i : Nat) : Clause :=
  if i == 2567 then [(33, false), (39, false), (45, false), (75, false), (51, false), (61, false), (47, false)] else
  if i == 2568 then [(68, false), (50, false), (61, false), (74, false), (56, false), (40, false), (47, false)] else
  if i == 2569 then [(51, false), (61, false), (74, false), (64, false), (56, false), (46, false), (40, false), (47, false), (73, false)] else
  if i == 2570 then [(73, false), (46, false), (84, false), (44, false), (64, false), (65, false), (62, false), (48, false), (56, false), (55, false), (47, false)] else
  if i == 2571 then [(79, false), (71, false), (84, false), (44, false), (33, false), (74, false), (56, false), (40, false), (55, false), (47, false)] else
  if i == 2572 then [(53, false), (67, false), (82, false), (88, false), (37, false), (46, false), (84, false), (44, false), (65, false), (62, false), (48, false), (56, false), (47, false)] else
  if i == 2573 then [(63, false), (67, false), (47, false), (71, false), (55, false)] else
  if i == 2574 then [(46, false), (64, false), (65, false), (62, false), (48, false), (74, false), (56, false), (40, false), (55, false), (47, false)] else
  []

noncomputable def databaseRLLRLLRLRL (i : Nat) : Clause :=
  if i == 2575 then [(64, false), (65, false), (62, false), (48, false), (74, false), (56, false), (40, false), (55, false), (47, false)] else
  if i == 2576 then [(82, false), (64, false), (67, false), (46, false), (65, false), (62, false), (72, false), (63, false), (55, false), (45, false), (47, false)] else
  if i == 2577 then [(64, false), (67, false), (46, false), (65, false), (62, false), (72, false), (56, false), (63, false), (55, false), (45, false), (47, false)] else
  if i == 2578 then [(56, false), (59, false), (67, false), (46, false), (65, false), (45, false), (47, false), (34, false), (52, false)] else
  []

noncomputable def databaseRLLRLLRLRR (i : Nat) : Clause :=
  if i == 2579 then [(67, false), (70, true), (51, true), (61, true), (71, true), (47, false), (140, true), (34, false), (64, true), (54, true), (44, true), (63, false)] else
  if i == 2580 then [(70, false), (64, false), (63, false), (57, false), (60, false), (43, false), (75, false), (65, false)] else
  if i == 2581 then [(62, false), (45, false), (63, false), (65, false), (64, false), (60, false)] else
  if i == 2582 then [(66, false), (63, false), (57, false), (65, false), (64, false), (60, false)] else
  if i == 2583 then [(45, false), (57, false), (54, false), (50, false), (53, false), (65, false), (64, false), (60, false)] else
  []

noncomputable def databaseRLLRLLRLR (i : Nat) : Clause :=
  if i < 2579 then databaseRLLRLLRLRL i else databaseRLLRLLRLRR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  if i < 2575 then databaseRLLRLLRLL i else databaseRLLRLLRLR i

noncomputable def databaseRLLRLLRRLL (i : Nat) : Clause :=
  if i == 2584 then [(61, false), (73, false), (57, false), (54, false), (53, false), (65, false), (64, false), (60, false)] else
  if i == 2585 then [(57, false), (54, false), (60, false), (50, false), (53, false), (65, false), (64, false)] else
  if i == 2586 then [(69, false), (79, false), (73, false), (55, false), (59, false), (54, false), (65, false), (64, false), (60, false)] else
  if i == 2587 then [(46, false), (73, false), (55, false), (59, false), (54, false), (53, false), (65, false), (64, false), (60, false)] else
  []

noncomputable def databaseRLLRLLRRLR (i : Nat) : Clause :=
  if i == 2588 then [(70, false), (55, false), (59, false), (54, false), (53, false), (65, false), (64, false), (60, false)] else
  if i == 2589 then [(69, false), (55, false), (59, false), (54, false), (65, false), (64, false), (60, false)] else
  if i == 2590 then [(39, false), (79, false), (38, false), (74, false), (72, false), (31, false), (46, false), (53, false), (47, false), (55, false), (54, false), (65, false), (64, false), (60, false)] else
  if i == 2591 then [(53, false), (55, false), (59, false), (54, false), (65, false), (64, false), (60, false)] else
  if i == 2592 then [(45, false), (63, false), (47, false), (55, false), (54, false), (65, false), (64, false), (60, false)] else
  []

noncomputable def databaseRLLRLLRRL (i : Nat) : Clause :=
  if i < 2588 then databaseRLLRLLRRLL i else databaseRLLRLLRRLR i

noncomputable def databaseRLLRLLRRRL (i : Nat) : Clause :=
  if i == 2593 then [(46, false), (37, false), (49, false), (71, false), (47, false), (55, false), (54, false), (65, false), (64, false)] else
  if i == 2594 then [(63, false), (47, false), (60, false), (55, false), (54, false), (65, false), (64, false)] else
  if i == 2595 then [(60, false), (64, false), (70, false), (72, false), (55, false), (54, false), (65, false)] else
  if i == 2596 then [(63, false), (56, false), (70, false), (71, false), (49, false), (47, false), (55, false)] else
  []

noncomputable def databaseRLLRLLRRRR (i : Nat) : Clause :=
  if i == 2597 then [(72, false), (54, false), (83, false), (57, false), (65, false), (53, false), (47, false), (60, false), (70, false), (55, false)] else
  if i == 2598 then [(39, false), (87, false), (44, false), (54, false), (71, false), (49, false), (60, false), (55, false)] else
  if i == 2599 then [(65, false), (63, false), (47, false), (70, false), (77, false), (71, false), (44, false), (62, false), (60, false), (55, false)] else
  if i == 2600 then [(66, false), (57, false), (47, false), (70, false), (77, false), (44, false), (62, false), (60, false), (55, false)] else
  if i == 2601 then [(36, false), (24, false), (28, false), (20, false), (44, false), (60, false)] else
  []

noncomputable def databaseRLLRLLRRR (i : Nat) : Clause :=
  if i < 2597 then databaseRLLRLLRRRL i else databaseRLLRLLRRRR i

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  if i < 2593 then databaseRLLRLLRRL i else databaseRLLRLLRRR i

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  if i < 2584 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  if i < 2567 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLLL (i : Nat) : Clause :=
  if i == 2602 then [(85, false), (51, false), (94, false), (78, false), (18, false), (108, false), (74, false), (76, false), (70, false), (24, false), (20, false), (64, false), (88, false), (44, false)] else
  if i == 2603 then [(32, false), (59, false), (31, false), (51, false), (55, false), (78, false), (30, false), (74, false), (50, false), (68, false), (62, false), (34, false), (76, false), (88, false)] else
  if i == 2604 then [(55, false), (94, false), (78, false), (30, false), (18, false), (108, false), (74, false), (76, false), (70, false), (24, false), (20, false), (64, false), (88, false), (44, false), (60, false)] else
  if i == 2605 then [(76, false), (70, false), (24, false), (20, false), (64, false), (80, false), (88, false), (44, false), (60, false)] else
  if i == 2606 then [(45, false), (61, false), (46, false), (77, false), (48, false), (53, false), (44, false)] else
  if i == 2607 then [(61, false), (46, false), (77, false), (66, false), (65, false), (60, false), (48, false), (53, false), (44, false), (52, false)] else
  if i == 2608 then [(71, false), (80, false), (83, false), (77, false), (66, false), (60, false), (48, false), (53, false), (44, false)] else
  if i == 2609 then [(64, false), (70, false), (80, false), (54, false), (66, false), (60, false), (48, false), (44, false)] else
  []

noncomputable def databaseRLLRLRLLRL (i : Nat) : Clause :=
  if i == 2610 then [(40, false), (41, false), (65, false), (79, false), (53, false), (26, false), (80, false), (52, false), (66, false)] else
  if i == 2611 then [(54, false), (79, false), (59, false), (53, false), (26, false), (80, false), (60, false), (52, false), (70, false), (66, false)] else
  if i == 2612 then [(79, false), (53, false), (26, false), (70, false), (66, false), (32, false), (80, false), (48, false), (76, false), (54, false), (60, false), (52, false)] else
  if i == 2613 then [(53, false), (2, false), (26, false), (70, false), (66, false), (32, false), (80, false), (44, false), (76, false), (54, false), (60, false), (52, false)] else
  []

noncomputable def databaseRLLRLRLLRR (i : Nat) : Clause :=
  if i == 2614 then [(26, false), (66, false), (80, false), (44, false), (92, false), (76, false), (54, false), (60, false), (52, false)] else
  if i == 2615 then [(66, false), (80, false), (44, false), (92, false), (76, false), (54, false), (60, false), (52, false)] else
  if i == 2616 then [(74, false), (78, false), (88, false), (2, false), (26, false), (70, false), (50, false), (80, false), (76, false), (52, false)] else
  if i == 2617 then [(34, false), (42, false), (88, false), (32, false), (26, false), (70, false), (50, false), (76, false), (54, false), (52, false)] else
  if i == 2618 then [(50, false), (90, false), (52, false), (48, false), (80, false), (54, false)] else
  []

noncomputable def databaseRLLRLRLLR (i : Nat) : Clause :=
  if i < 2614 then databaseRLLRLRLLRL i else databaseRLLRLRLLRR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  if i < 2610 then databaseRLLRLRLLL i else databaseRLLRLRLLR i

noncomputable def databaseRLLRLRLRLL (i : Nat) : Clause :=
  if i == 2619 then [(46, false), (54, false), (63, false), (74, false), (78, false), (48, false), (56, false), (76, false), (52, false)] else
  if i == 2620 then [(67, false), (59, false), (34, false), (66, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2621 then [(70, false), (54, false), (49, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2622 then [(54, false), (49, false), (66, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  []

noncomputable def databaseRLLRLRLRLR (i : Nat) : Clause :=
  if i == 2623 then [(64, false), (37, false), (77, false), (46, false), (62, false), (66, false), (63, false), (56, false), (76, false)] else
  if i == 2624 then [(90, false), (24, false), (68, false), (102, false), (46, false), (66, false), (78, false)] else
  if i == 2625 then [(84, false), (46, false), (62, false), (66, false), (34, false), (78, false), (56, false), (76, false)] else
  if i == 2626 then [(68, false), (32, false), (80, false), (62, false), (56, false), (76, false)] else
  if i == 2627 then [(46, false), (62, false), (66, false), (34, false), (78, false), (56, false), (76, false)] else
  []

noncomputable def databaseRLLRLRLRL (i : Nat) : Clause :=
  if i < 2623 then databaseRLLRLRLRLL i else databaseRLLRLRLRLR i

noncomputable def databaseRLLRLRLRRL (i : Nat) : Clause :=
  if i == 2628 then [(62, false), (66, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2629 then [(46, false), (66, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2630 then [(74, false), (66, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2631 then [(54, false), (66, false), (76, false), (34, false), (63, false), (78, false), (56, false)] else
  []

noncomputable def databaseRLLRLRLRRR (i : Nat) : Clause :=
  if i == 2632 then [(66, false), (34, false), (76, false), (63, false), (78, false), (56, false)] else
  if i == 2633 then [(55, false), (88, false), (90, false), (71, false), (67, false), (41, false), (42, false), (54, false), (50, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2634 then [(69, false), (61, false), (71, false), (67, false), (41, false), (54, false), (50, false), (63, false), (78, false), (56, false)] else
  if i == 2635 then [(59, false), (35, false), (51, false), (47, false), (88, false), (90, false), (15, false), (71, false), (41, false), (86, false), (42, false), (50, false), (63, false), (78, false)] else
  if i == 2636 then [(51, false), (47, false), (61, false), (88, false), (71, false), (41, false), (86, false), (42, false), (50, false), (63, false), (78, false), (56, false)] else
  []

noncomputable def databaseRLLRLRLRR (i : Nat) : Clause :=
  if i < 2632 then databaseRLLRLRLRRL i else databaseRLLRLRLRRR i

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  if i < 2628 then databaseRLLRLRLRL i else databaseRLLRLRLRR i

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  if i < 2619 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRLL (i : Nat) : Clause :=
  if i == 2637 then [(67, false), (41, false), (86, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2638 then [(71, false), (41, false), (86, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2639 then [(41, false), (86, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2640 then [(45, false), (75, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2641 then [(77, false), (81, false), (68, false), (71, false), (75, false), (86, false), (42, false), (50, false), (63, false), (78, false), (76, false)] else
  if i == 2642 then [(47, false), (39, false), (68, false), (71, false), (75, false), (54, false), (63, false)] else
  if i == 2643 then [(81, false), (68, false), (71, false), (75, false), (86, false), (42, false), (54, false), (50, false), (34, false), (63, false), (78, false), (76, false)] else
  if i == 2644 then [(67, false), (71, false), (75, false), (42, false), (50, false), (63, false), (78, false)] else
  []

noncomputable def databaseRLLRLRRLRL (i : Nat) : Clause :=
  if i == 2645 then [(46, false), (48, false), (81, false), (49, false), (75, false), (42, false), (50, false), (78, false)] else
  if i == 2646 then [(86, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2647 then [(69, false), (68, false), (81, false), (71, false), (75, false), (42, false), (54, false), (50, false), (34, false), (63, false), (78, false), (76, false)] else
  if i == 2648 then [(68, false), (81, false), (76, false), (71, false), (75, false), (42, false), (54, false), (50, false), (34, false), (63, false), (78, false)] else
  []

noncomputable def databaseRLLRLRRLRR (i : Nat) : Clause :=
  if i == 2649 then [(75, false), (42, false), (54, false), (34, false), (63, false), (78, false), (56, false), (76, false)] else
  if i == 2650 then [(32, false), (65, false), (49, false), (68, false), (41, false), (54, false), (50, false), (76, false)] else
  if i == 2651 then [(60, false), (88, false), (69, false), (78, false), (81, false), (51, false), (67, false)] else
  if i == 2652 then [(74, false), (76, false), (59, false), (60, false), (54, false), (45, false), (81, false), (63, false), (67, false), (41, false)] else
  if i == 2653 then [(52, false), (91, false), (21, false), (39, false), (69, false), (65, false), (73, false), (45, false), (53, false), (59, false), (67, false), (60, false)] else
  []

noncomputable def databaseRLLRLRRLR (i : Nat) : Clause :=
  if i < 2649 then databaseRLLRLRRLRL i else databaseRLLRLRRLRR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  if i < 2645 then databaseRLLRLRRLL i else databaseRLLRLRRLR i

noncomputable def databaseRLLRLRRRLL (i : Nat) : Clause :=
  if i == 2654 then [(65, false), (73, false), (45, false), (53, false), (59, false), (81, false), (67, false), (60, false), (41, false), (62, false)] else
  if i == 2655 then [(62, false), (48, false), (69, false), (55, false), (64, false), (51, false), (59, false), (67, false)] else
  if i == 2656 then [(48, false), (69, false), (55, false), (64, false), (51, false), (45, false), (59, false), (67, false)] else
  if i == 2657 then [(46, false), (54, false), (66, false), (60, false), (42, false), (73, false), (47, false), (55, false), (64, false)] else
  []

noncomputable def databaseRLLRLRRRLR (i : Nat) : Clause :=
  if i == 2658 then [(56, false), (76, false), (34, false), (46, false), (66, false), (42, false)] else
  if i == 2659 then [(60, false), (68, false), (46, false), (66, false), (73, false), (42, false), (47, false), (55, false), (64, false)] else
  if i == 2660 then [(62, false), (24, false), (53, false), (56, false), (68, false), (59, false), (34, false), (46, false), (66, false), (73, false), (42, false), (64, false)] else
  if i == 2661 then [(53, false), (68, false), (59, false), (46, false), (66, false), (73, false), (42, false), (47, false), (55, false), (64, false)] else
  if i == 2662 then [(68, false), (59, false), (46, false), (66, false), (73, false), (42, false), (47, false), (55, false), (64, false)] else
  []

noncomputable def databaseRLLRLRRRL (i : Nat) : Clause :=
  if i < 2658 then databaseRLLRLRRRLL i else databaseRLLRLRRRLR i

noncomputable def databaseRLLRLRRRRL (i : Nat) : Clause :=
  if i == 2663 then [(65, false), (63, false), (59, false), (48, false), (73, false), (64, false), (56, false), (46, false), (66, false)] else
  if i == 2664 then [(40, false), (48, false), (64, false), (56, false), (46, false), (42, false)] else
  if i == 2665 then [(59, false), (82, false), (76, false), (48, false), (73, false), (64, false), (56, false), (46, false), (66, false)] else
  if i == 2666 then [(48, false), (73, false), (64, false), (56, false), (46, false), (66, false), (42, false)] else
  []

noncomputable def databaseRLLRLRRRRR (i : Nat) : Clause :=
  if i == 2667 then [(34, false), (66, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2668 then [(74, false), (44, false), (80, false), (68, false), (64, false), (56, false)] else
  if i == 2669 then [(62, false), (65, false), (61, false), (66, false), (68, false), (64, false), (56, false)] else
  if i == 2670 then [(73, false), (82, false), (44, false), (66, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2671 then [(54, false), (55, false), (47, false), (43, false), (42, false), (24, false), (44, false), (30, false), (66, false), (68, false), (64, false), (46, false)] else
  []

noncomputable def databaseRLLRLRRRR (i : Nat) : Clause :=
  if i < 2667 then databaseRLLRLRRRRL i else databaseRLLRLRRRRR i

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  if i < 2663 then databaseRLLRLRRRL i else databaseRLLRLRRRR i

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  if i < 2654 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  if i < 2637 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  if i < 2602 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLLL (i : Nat) : Clause :=
  if i == 2672 then [(66, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2673 then [(43, false), (55, false), (36, false), (62, false), (50, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2674 then [(55, false), (36, false), (62, false), (50, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2675 then [(39, false), (57, false), (53, false), (61, false), (36, false), (72, false), (42, false), (50, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2676 then [(53, false), (73, false), (36, false), (62, false), (50, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2677 then [(49, false), (77, false), (75, false), (63, false), (73, false), (61, false), (42, false), (76, false), (56, false), (46, false)] else
  if i == 2678 then [(73, false), (62, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2679 then [(62, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLLLRL (i : Nat) : Clause :=
  if i == 2680 then [(75, false), (63, false), (78, false), (42, false), (61, false), (54, false), (76, false), (68, false), (56, false)] else
  if i == 2681 then [(43, false), (45, false), (57, false), (42, false), (50, false), (76, false), (64, false), (56, false), (46, false)] else
  if i == 2682 then [(77, false), (63, false), (42, false), (61, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2683 then [(80, false), (82, false), (50, false), (76, false), (68, false), (64, false), (56, false)] else
  []

noncomputable def databaseRLLRRLLLRR (i : Nat) : Clause :=
  if i == 2684 then [(33, false), (94, false), (36, false), (82, false), (39, false), (41, false), (78, false), (42, false), (56, false)] else
  if i == 2685 then [(82, false), (39, false), (65, false), (63, false), (78, false), (42, false), (61, false), (54, false), (50, false), (76, false), (68, false), (64, false), (56, false)] else
  if i == 2686 then [(36, false), (30, false), (34, false), (39, false), (78, false), (42, false), (61, false), (54, false), (50, false), (64, false)] else
  if i == 2687 then [(39, false), (65, false), (56, false), (63, false), (78, false), (42, false), (61, false), (54, false), (50, false), (76, false), (68, false), (64, false)] else
  if i == 2688 then [(63, false), (42, false), (61, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLLLR (i : Nat) : Clause :=
  if i < 2684 then databaseRLLRRLLLRL i else databaseRLLRRLLLRR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  if i < 2680 then databaseRLLRRLLLL i else databaseRLLRRLLLR i

noncomputable def databaseRLLRRLLRLL (i : Nat) : Clause :=
  if i == 2689 then [(80, false), (54, false), (50, false), (76, false), (68, false), (64, false), (56, false)] else
  if i == 2690 then [(44, false), (34, false), (36, false), (54, false), (50, false), (64, false), (46, false)] else
  if i == 2691 then [(61, false), (39, false), (12, false), (106, false), (32, false), (0, false), (100, false), (38, false), (72, false), (54, false), (50, false), (76, false), (68, false), (64, false), (46, false)] else
  if i == 2692 then [(39, false), (22, false), (86, false), (32, false), (0, false), (100, false), (96, false), (38, false), (72, false), (36, false), (54, false), (50, false), (76, false), (68, false), (64, false), (46, false)] else
  []

noncomputable def databaseRLLRRLLRLR (i : Nat) : Clause :=
  if i == 2693 then [(92, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2694 then [(57, false), (77, false), (38, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2695 then [(77, false), (38, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2696 then [(51, false), (39, false), (74, false), (72, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2697 then [(38, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLLRL (i : Nat) : Clause :=
  if i < 2693 then databaseRLLRRLLRLL i else databaseRLLRRLLRLR i

noncomputable def databaseRLLRRLLRRL (i : Nat) : Clause :=
  if i == 2698 then [(74, false), (65, false), (78, false), (72, false), (34, false), (54, false), (50, false), (76, false), (68, false), (64, false), (56, false)] else
  if i == 2699 then [(57, false), (73, false), (65, false), (78, false), (24, false), (34, false), (50, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2700 then [(45, false), (59, false), (78, false), (72, false), (34, false), (36, false), (54, false), (50, false), (64, false), (56, false)] else
  if i == 2701 then [(49, false), (59, false), (94, false), (24, false), (34, false), (54, false), (50, false), (76, false), (64, false), (56, false)] else
  []

noncomputable def databaseRLLRRLLRRR (i : Nat) : Clause :=
  if i == 2702 then [(73, false), (65, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2703 then [(65, false), (39, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2704 then [(39, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2705 then [(57, false), (34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2706 then [(34, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLLRR (i : Nat) : Clause :=
  if i < 2702 then databaseRLLRRLLRRL i else databaseRLLRRLLRRR i

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  if i < 2698 then databaseRLLRRLLRL i else databaseRLLRRLLRR i

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  if i < 2689 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRLL (i : Nat) : Clause :=
  if i == 2707 then [(41, false), (24, false), (69, false), (59, false), (54, false), (50, false), (68, false)] else
  if i == 2708 then [(53, false), (59, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2709 then [(69, false), (43, false), (75, false), (63, false), (59, false), (36, false), (54, false), (64, false), (46, false)] else
  if i == 2710 then [(75, false), (59, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2711 then [(43, false), (47, false), (59, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2712 then [(47, false), (59, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2713 then [(59, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2714 then [(42, false), (76, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRLRL (i : Nat) : Clause :=
  if i == 2715 then [(76, false), (68, false), (46, false), (64, false), (56, false)] else
  if i == 2716 then [(78, false), (50, false), (74, false), (36, false), (40, false), (68, false), (64, false), (56, false)] else
  if i == 2717 then [(32, false), (24, false), (38, false), (50, false), (36, false), (40, false), (56, false)] else
  if i == 2718 then [(24, false), (50, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRLRR (i : Nat) : Clause :=
  if i == 2719 then [(50, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2720 then [(88, false), (96, false), (38, false), (72, false), (84, false), (92, false), (90, false), (40, false), (64, false), (56, false), (46, false)] else
  if i == 2721 then [(82, false), (28, false), (96, false), (84, false), (90, false), (66, false), (74, false), (40, false), (68, false), (64, false), (46, false)] else
  if i == 2722 then [(47, false), (62, false), (38, false), (84, false), (90, false), (66, false), (74, false), (40, false), (64, false), (56, false), (46, false)] else
  if i == 2723 then [(72, false), (84, false), (92, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRLR (i : Nat) : Clause :=
  if i < 2719 then databaseRLLRRLRLRL i else databaseRLLRRLRLRR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  if i < 2715 then databaseRLLRRLRLL i else databaseRLLRRLRLR i

noncomputable def databaseRLLRRLRRLL (i : Nat) : Clause :=
  if i == 2724 then [(65, false), (77, false), (62, false), (44, false), (92, false), (66, false), (74, false), (68, false), (64, false), (56, false)] else
  if i == 2725 then [(77, false), (37, false), (62, false), (44, false), (92, false), (66, false), (74, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2726 then [(51, false), (37, false), (69, false), (62, false), (84, false), (92, false), (90, false), (66, false), (40, false), (64, false), (56, false), (46, false)] else
  if i == 2727 then [(69, false), (62, false), (84, false), (92, false), (90, false), (66, false), (74, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRRLR (i : Nat) : Clause :=
  if i == 2728 then [(65, false), (47, false), (62, false), (44, false), (90, false), (66, false), (74, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2729 then [(84, false), (92, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2730 then [(47, false), (43, false), (55, false), (51, false), (62, false), (32, false), (92, false)] else
  if i == 2731 then [(37, false), (51, false), (62, false), (32, false), (92, false), (66, false), (74, false), (36, false), (40, false), (64, false), (56, false), (46, false)] else
  if i == 2732 then [(51, false), (62, false), (92, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRRL (i : Nat) : Clause :=
  if i < 2728 then databaseRLLRRLRRLL i else databaseRLLRRLRRLR i

noncomputable def databaseRLLRRLRRRL (i : Nat) : Clause :=
  if i == 2733 then [(62, false), (92, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2734 then [(37, false), (55, false), (49, false), (40, false), (64, false), (46, false)] else
  if i == 2735 then [(55, false), (49, false), (54, false), (92, false), (90, false), (66, false), (74, false), (36, false), (40, false), (68, false), (64, false), (46, false)] else
  if i == 2736 then [(65, false), (54, false), (92, false), (90, false), (66, false), (74, false), (36, false), (40, false), (68, false), (64, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRRRR (i : Nat) : Clause :=
  if i == 2737 then [(82, false), (54, false), (32, false), (90, false), (66, false), (74, false), (36, false), (40, false), (68, false), (56, false)] else
  if i == 2738 then [(92, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2739 then [(72, false), (54, false), (24, false), (90, false), (36, false), (40, false), (56, false)] else
  if i == 2740 then [(54, false), (4, false), (24, false), (90, false), (66, false), (74, false), (36, false), (40, false), (68, false), (64, false), (56, false)] else
  if i == 2741 then [(51, false), (6, false), (96, false), (88, false), (62, false), (114, false), (66, false), (36, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRLRRR (i : Nat) : Clause :=
  if i < 2737 then databaseRLLRRLRRRL i else databaseRLLRRLRRRR i

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  if i < 2733 then databaseRLLRRLRRL i else databaseRLLRRLRRR i

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  if i < 2724 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  if i < 2707 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLLL (i : Nat) : Clause :=
  if i == 2742 then [(65, false), (62, false), (90, false), (66, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2743 then [(44, false), (74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2744 then [(74, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2745 then [(24, false), (72, false), (59, false), (28, false), (51, false), (66, false), (62, false), (42, false), (36, false), (40, false), (68, false), (56, false), (46, false)] else
  if i == 2746 then [(72, false), (79, false), (28, false), (51, false), (66, false), (62, false), (42, false), (36, false), (40, false), (68, false), (56, false), (46, false)] else
  if i == 2747 then [(28, false), (66, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2748 then [(69, false), (78, false), (44, false), (67, false), (75, false), (55, false), (51, false), (90, false), (62, false), (42, false), (68, false), (64, false), (46, false)] else
  if i == 2749 then [(44, false), (67, false), (88, false), (75, false), (55, false), (51, false), (90, false), (66, false), (62, false), (42, false), (40, false), (68, false), (64, false), (46, false)] else
  []

noncomputable def databaseRLLRRRLLRL (i : Nat) : Clause :=
  if i == 2750 then [(57, false), (47, false), (67, false), (55, false), (51, false), (90, false), (42, false), (68, false), (64, false), (46, false)] else
  if i == 2751 then [(47, false), (67, false), (75, false), (55, false), (51, false), (90, false), (66, false), (42, false), (68, false), (64, false), (46, false)] else
  if i == 2752 then [(66, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2753 then [(57, false), (69, false), (51, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRRLLRR (i : Nat) : Clause :=
  if i == 2754 then [(73, false), (30, false), (77, false), (63, false), (69, false), (75, false), (51, false), (50, false), (62, false), (40, false)] else
  if i == 2755 then [(69, false), (51, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2756 then [(43, false), (51, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2757 then [(51, false), (62, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2758 then [(50, false), (62, false), (36, false), (46, false), (68, false), (64, false), (56, false)] else
  []

noncomputable def databaseRLLRRRLLR (i : Nat) : Clause :=
  if i < 2754 then databaseRLLRRRLLRL i else databaseRLLRRRLLRR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  if i < 2750 then databaseRLLRRRLLL i else databaseRLLRRRLLR i

noncomputable def databaseRLLRRRLRLL (i : Nat) : Clause :=
  if i == 2759 then [(62, false), (36, false), (46, false), (68, false), (64, false), (56, false)] else
  if i == 2760 then [(61, false), (53, false), (73, false), (65, false), (78, false), (50, false), (54, false), (42, false), (36, false), (40, false), (68, false), (64, false)] else
  if i == 2761 then [(53, false), (73, false), (65, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2762 then [(55, false), (63, false), (94, false), (24, false), (50, false), (42, false), (40, false), (68, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRRLRLR (i : Nat) : Clause :=
  if i == 2763 then [(73, false), (65, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2764 then [(63, false), (65, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2765 then [(65, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2766 then [(59, false), (53, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2767 then [(53, false), (50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRRLRL (i : Nat) : Clause :=
  if i < 2763 then databaseRLLRRRLRLL i else databaseRLLRRRLRLR i

noncomputable def databaseRLLRRRLRRL (i : Nat) : Clause :=
  if i == 2768 then [(50, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2769 then [(63, false), (36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2770 then [(36, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2771 then [(49, false), (61, false), (54, false), (53, false), (68, false), (64, false), (56, false), (46, false)] else
  []

noncomputable def databaseRLLRRRLRRR (i : Nat) : Clause :=
  if i == 2772 then [(44, false), (34, false), (54, false), (80, false), (68, false), (64, false), (56, false)] else
  if i == 2773 then [(51, false), (61, false), (54, false), (53, false), (68, false), (64, false), (56, false), (46, false)] else
  if i == 2774 then [(55, false), (66, false), (46, false), (53, false), (34, false), (88, false), (36, false), (44, false), (62, false), (60, false), (48, false)] else
  if i == 2775 then [(46, false), (53, false), (34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2776 then [(66, false), (39, false), (57, false), (73, false), (61, false), (81, false), (96, false), (34, false), (36, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRLRR (i : Nat) : Clause :=
  if i < 2772 then databaseRLLRRRLRRL i else databaseRLLRRRLRRR i

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  if i < 2768 then databaseRLLRRRLRL i else databaseRLLRRRLRR i

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  if i < 2759 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRLLL (i : Nat) : Clause :=
  if i == 2777 then [(61, false), (53, false), (34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2778 then [(53, false), (34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2779 then [(55, false), (34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2780 then [(47, false), (65, false), (57, false), (63, false), (96, false), (26, false), (88, false), (36, false), (44, false), (62, false), (52, false)] else
  []

noncomputable def databaseRLLRRRRLLR (i : Nat) : Clause :=
  if i == 2781 then [(65, false), (34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2782 then [(69, false), (51, false), (57, false), (61, false), (63, false), (96, false), (44, false), (52, false), (60, false), (48, false)] else
  if i == 2783 then [(34, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2784 then [(31, false), (66, false), (49, false), (74, false), (57, false), (51, false), (82, false), (76, false), (88, false), (36, false), (44, false), (62, false), (60, false)] else
  if i == 2785 then [(57, false), (47, false), (51, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRLL (i : Nat) : Clause :=
  if i < 2781 then databaseRLLRRRRLLL i else databaseRLLRRRRLLR i

noncomputable def databaseRLLRRRRLRL (i : Nat) : Clause :=
  if i == 2786 then [(63, false), (59, false), (47, false), (51, false), (62, false), (60, false)] else
  if i == 2787 then [(41, false), (55, false), (53, false), (59, false), (47, false), (51, false), (88, false), (36, false), (44, false)] else
  if i == 2788 then [(46, false), (67, false), (55, false), (53, false), (88, false), (44, false), (52, false), (60, false), (48, false)] else
  if i == 2789 then [(55, false), (53, false), (59, false), (47, false), (51, false), (82, false), (76, false), (88, false), (44, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRLRR (i : Nat) : Clause :=
  if i == 2790 then [(70, false), (67, false), (61, false), (82, false), (76, false), (88, false), (52, false)] else
  if i == 2791 then [(46, false), (61, false), (53, false), (47, false), (76, false), (44, false), (62, false), (52, false), (48, false)] else
  if i == 2792 then [(47, false), (51, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2793 then [(53, false), (66, false), (37, false), (61, false), (69, false), (76, false), (44, false), (62, false)] else
  if i == 2794 then [(70, false), (51, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRLR (i : Nat) : Clause :=
  if i < 2790 then databaseRLLRRRRLRL i else databaseRLLRRRRLRR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  if i < 2786 then databaseRLLRRRRLL i else databaseRLLRRRRLR i

noncomputable def databaseRLLRRRRRLL (i : Nat) : Clause :=
  if i == 2795 then [(63, false), (66, false), (61, false), (69, false), (62, false), (60, false)] else
  if i == 2796 then [(51, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2797 then [(66, false), (69, false), (53, false), (61, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2798 then [(69, false), (53, false), (61, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRRLR (i : Nat) : Clause :=
  if i == 2799 then [(53, false), (61, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2800 then [(47, false), (61, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2801 then [(61, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2802 then [(70, false), (63, false), (47, false), (55, false), (65, false), (36, false), (44, false), (52, false), (60, false), (48, false)] else
  if i == 2803 then [(63, false), (47, false), (55, false), (65, false), (36, false), (44, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRRL (i : Nat) : Clause :=
  if i < 2799 then databaseRLLRRRRRLL i else databaseRLLRRRRRLR i

noncomputable def databaseRLLRRRRRRL (i : Nat) : Clause :=
  if i == 2804 then [(46, false), (36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2805 then [(36, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2806 then [(55, false), (71, false), (63, false), (47, false), (65, false), (70, false), (44, false), (62, false), (60, false)] else
  if i == 2807 then [(71, false), (47, false), (65, false), (88, false), (70, false), (80, false), (44, false), (62, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLLRRRRRRR (i : Nat) : Clause :=
  if i == 2808 then [(57, false), (45, false), (47, false), (41, false), (65, false), (62, false), (52, false)] else
  if i == 2809 then [(47, false), (65, false), (88, false), (70, false), (80, false), (44, false), (62, false), (52, false), (60, false)] else
  if i == 2810 then [(45, false), (37, false), (61, false), (69, false), (41, false), (65, false), (70, false), (44, false), (62, false), (52, false), (60, false)] else
  if i == 2811 then [(65, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2812 then [(61, false), (63, false), (69, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLLRRRRRR (i : Nat) : Clause :=
  if i < 2808 then databaseRLLRRRRRRL i else databaseRLLRRRRRRR i

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  if i < 2804 then databaseRLLRRRRRL i else databaseRLLRRRRRR i

noncomputable def databaseRLLRRRR (i : Nat) : Clause :=
  if i < 2795 then databaseRLLRRRRL i else databaseRLLRRRRR i

noncomputable def databaseRLLRRR (i : Nat) : Clause :=
  if i < 2777 then databaseRLLRRRL i else databaseRLLRRRR i

noncomputable def databaseRLLRR (i : Nat) : Clause :=
  if i < 2742 then databaseRLLRRL i else databaseRLLRRR i

noncomputable def databaseRLLR (i : Nat) : Clause :=
  if i < 2672 then databaseRLLRL i else databaseRLLRR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  if i < 2532 then databaseRLLL i else databaseRLLR i

noncomputable def databaseRLRLLLLLL (i : Nat) : Clause :=
  if i == 2813 then [(63, false), (69, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2814 then [(55, false), (69, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2815 then [(69, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2816 then [(67, false), (37, false), (47, false), (51, false), (70, false), (80, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2817 then [(45, false), (66, false), (49, false), (37, false), (61, false), (47, false), (51, false), (70, false), (80, false), (62, false), (52, false), (60, false)] else
  if i == 2818 then [(61, false), (88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2819 then [(49, false), (55, false), (47, false), (51, false), (88, false), (44, false), (62, false), (60, false), (48, false)] else
  if i == 2820 then [(88, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLLLRL (i : Nat) : Clause :=
  if i == 2821 then [(51, false), (59, false), (50, false), (47, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2822 then [(59, false), (50, false), (47, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2823 then [(50, false), (47, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2824 then [(65, false), (57, false), (47, false), (70, false), (80, false), (44, false), (62, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLRLLLLLRR (i : Nat) : Clause :=
  if i == 2825 then [(63, false), (41, false), (92, false), (74, false), (57, false), (70, false), (80, false), (44, false), (52, false)] else
  if i == 2826 then [(53, false), (51, false), (49, false), (47, false), (80, false), (44, false), (62, false)] else
  if i == 2827 then [(57, false), (47, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2828 then [(63, false), (43, false), (59, false), (66, false), (47, false), (70, false), (80, false), (44, false), (62, false), (60, false), (48, false)] else
  if i == 2829 then [(47, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLLLR (i : Nat) : Clause :=
  if i < 2825 then databaseRLRLLLLLRL i else databaseRLRLLLLLRR i

noncomputable def databaseRLRLLLLL (i : Nat) : Clause :=
  if i < 2821 then databaseRLRLLLLLL i else databaseRLRLLLLLR i

noncomputable def databaseRLRLLLLRLL (i : Nat) : Clause :=
  if i == 2830 then [(75, false), (59, false), (67, false), (51, false), (53, false), (69, false), (70, false), (80, false), (44, false), (62, false), (52, false), (60, false)] else
  if i == 2831 then [(59, false), (67, false), (51, false), (53, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2832 then [(61, false), (57, false), (67, false), (51, false), (45, false), (53, false), (69, false), (70, false), (44, false), (52, false)] else
  if i == 2833 then [(67, false), (51, false), (53, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLLRLR (i : Nat) : Clause :=
  if i == 2834 then [(57, false), (49, false), (51, false), (45, false), (53, false)] else
  if i == 2835 then [(51, false), (53, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2836 then [(53, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2837 then [(65, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2838 then [(57, false), (70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLLRL (i : Nat) : Clause :=
  if i < 2834 then databaseRLRLLLLRLL i else databaseRLRLLLLRLR i

noncomputable def databaseRLRLLLLRRL (i : Nat) : Clause :=
  if i == 2839 then [(37, false), (43, false), (75, false), (49, false), (55, false), (59, false), (70, false), (80, false), (48, false)] else
  if i == 2840 then [(70, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2841 then [(71, false), (67, false), (75, false), (59, false), (80, false), (44, false), (62, false)] else
  if i == 2842 then [(55, false), (75, false), (59, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLLRRR (i : Nat) : Clause :=
  if i == 2843 then [(61, false), (43, false), (59, false), (46, false), (80, false), (44, false), (62, false), (60, false), (48, false)] else
  if i == 2844 then [(59, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2845 then [(67, false), (44, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2846 then [(45, false), (49, false), (57, false), (46, false), (44, false), (52, false), (60, false), (48, false)] else
  if i == 2847 then [(55, false), (74, false), (47, false), (63, false), (71, false), (66, false), (80, false), (44, false)] else
  []

noncomputable def databaseRLRLLLLRR (i : Nat) : Clause :=
  if i < 2843 then databaseRLRLLLLRRL i else databaseRLRLLLLRRR i

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  if i < 2839 then databaseRLRLLLLRL i else databaseRLRLLLLRR i

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  if i < 2830 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRLL (i : Nat) : Clause :=
  if i == 2848 then [(75, false), (73, false), (33, false), (77, false), (61, false), (74, false), (47, false), (63, false), (57, false), (66, false), (46, false), (80, false), (62, false), (48, false)] else
  if i == 2849 then [(73, false), (77, false), (61, false), (47, false), (63, false), (71, false), (49, false), (57, false), (66, false), (46, false), (80, false), (62, false), (52, false), (48, false)] else
  if i == 2850 then [(77, false), (61, false), (47, false), (63, false), (71, false), (49, false), (57, false), (66, false), (46, false), (80, false), (62, false), (52, false), (48, false)] else
  if i == 2851 then [(44, false), (62, false), (48, false), (52, false), (60, false)] else
  if i == 2852 then [(46, false), (31, false), (39, false), (66, false), (49, false), (57, false), (47, false), (61, false), (52, false), (48, false)] else
  if i == 2853 then [(39, false), (80, false), (66, false), (63, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2854 then [(70, false), (77, false), (80, false), (66, false), (57, false), (63, false), (47, false), (61, false), (72, false), (62, false), (52, false), (48, false)] else
  if i == 2855 then [(80, false), (66, false), (63, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRLRL (i : Nat) : Clause :=
  if i == 2856 then [(66, false), (63, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2857 then [(39, false), (65, false), (70, false), (50, false), (49, false), (57, false), (61, false), (72, false), (62, false), (60, false)] else
  if i == 2858 then [(36, false), (77, false), (47, false), (72, false), (62, false), (60, false), (48, false)] else
  if i == 2859 then [(63, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRLRR (i : Nat) : Clause :=
  if i == 2860 then [(57, false), (50, false), (53, false), (61, false), (72, false), (62, false), (52, false)] else
  if i == 2861 then [(49, false), (59, false), (50, false), (80, false), (53, false), (47, false), (52, false), (60, false), (48, false)] else
  if i == 2862 then [(65, false), (34, false), (59, false), (50, false), (80, false), (53, false), (47, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2863 then [(84, false), (51, false), (34, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2864 then [(50, false), (77, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRLR (i : Nat) : Clause :=
  if i < 2860 then databaseRLRLLLRLRL i else databaseRLRLLLRLRR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  if i < 2856 then databaseRLRLLLRLL i else databaseRLRLLLRLR i

noncomputable def databaseRLRLLLRRLL (i : Nat) : Clause :=
  if i == 2865 then [(32, false), (51, false), (77, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2866 then [(51, false), (77, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2867 then [(84, false), (66, false), (80, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2868 then [(77, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRRLR (i : Nat) : Clause :=
  if i == 2869 then [(80, false), (66, false), (74, false), (70, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2870 then [(66, false), (32, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2871 then [(32, false), (47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2872 then [(47, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2873 then [(70, false), (80, false), (59, false), (50, false), (53, false), (69, false), (61, false), (72, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRRL (i : Nat) : Clause :=
  if i < 2869 then databaseRLRLLLRRLL i else databaseRLRLLLRRLR i

noncomputable def databaseRLRLLLRRRL (i : Nat) : Clause :=
  if i == 2874 then [(77, false), (59, false), (50, false), (53, false), (69, false), (61, false), (52, false), (48, false)] else
  if i == 2875 then [(46, false), (33, false), (39, false), (59, false), (53, false), (72, false), (60, false), (48, false)] else
  if i == 2876 then [(50, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2877 then [(74, false), (70, false), (59, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRRRR (i : Nat) : Clause :=
  if i == 2878 then [(84, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2879 then [(59, false), (53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2880 then [(46, false), (71, false), (51, false), (49, false), (32, false), (66, false), (53, false), (69, false), (61, false), (72, false), (52, false), (60, false), (48, false)] else
  if i == 2881 then [(53, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2882 then [(70, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLLRRR (i : Nat) : Clause :=
  if i < 2878 then databaseRLRLLLRRRL i else databaseRLRLLLRRRR i

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  if i < 2874 then databaseRLRLLLRRL i else databaseRLRLLLRRR i

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  if i < 2865 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  if i < 2848 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLLL (i : Nat) : Clause :=
  if i == 2883 then [(32, false), (61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2884 then [(61, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2885 then [(84, false), (63, false), (76, false), (50, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2886 then [(38, false), (63, false), (76, false), (50, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2887 then [(63, false), (76, false), (50, false), (43, false), (54, true), (64, true), (60, false), (48, false)] else
  if i == 2888 then [(34, false), (78, false), (53, false), (76, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2889 then [(78, false), (53, false), (76, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2890 then [(82, false), (38, false), (53, false), (47, false), (50, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRLLRL (i : Nat) : Clause :=
  if i == 2891 then [(76, false), (50, false), (43, false), (54, true), (64, true), (60, false), (48, false)] else
  if i == 2892 then [(42, false), (34, false), (38, false), (40, false), (50, false), (60, false)] else
  if i == 2893 then [(74, false), (38, false), (53, false), (40, false), (50, false), (43, false), (62, false), (52, false), (60, false)] else
  if i == 2894 then [(38, false), (53, false), (40, false), (50, false), (43, false), (72, false), (62, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLRLLRLLRR (i : Nat) : Clause :=
  if i == 2895 then [(42, false), (53, false), (40, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2896 then [(46, false), (74, false), (53, false), (40, false), (43, false), (52, false), (60, false)] else
  if i == 2897 then [(75, false), (70, false), (50, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2898 then [(53, false), (40, false), (50, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2899 then [(70, false), (63, false), (71, false), (50, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRLLR (i : Nat) : Clause :=
  if i < 2895 then databaseRLRLLRLLRL i else databaseRLRLLRLLRR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  if i < 2891 then databaseRLRLLRLLL i else databaseRLRLLRLLR i

noncomputable def databaseRLRLLRLRLL (i : Nat) : Clause :=
  if i == 2900 then [(50, false), (43, false), (54, true), (64, true), (60, false), (48, false)] else
  if i == 2901 then [(63, false), (46, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2902 then [(46, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2903 then [(76, false), (59, false), (53, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRLRLR (i : Nat) : Clause :=
  if i == 2904 then [(67, false), (53, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2905 then [(71, false), (38, false), (40, false), (49, false), (53, false), (72, false), (62, false), (60, false), (48, false)] else
  if i == 2906 then [(40, false), (53, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2907 then [(53, false), (66, false), (43, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2908 then [(78, false), (70, false), (66, false), (72, false), (62, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLRLLRLRL (i : Nat) : Clause :=
  if i < 2904 then databaseRLRLLRLRLL i else databaseRLRLLRLRLR i

noncomputable def databaseRLRLLRLRRL (i : Nat) : Clause :=
  if i == 2909 then [(42, false), (76, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2910 then [(24, false), (38, false), (66, false), (72, false), (52, false), (60, false), (48, false)] else
  if i == 2911 then [(43, false), (54, true), (64, true), (60, false), (48, false)] else
  if i == 2912 then [(84, false), (75, false), (66, false), (73, false), (72, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRLRRR (i : Nat) : Clause :=
  if i == 2913 then [(66, false), (38, false), (73, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2914 then [(75, false), (90, false), (30, false), (74, false), (73, false), (72, false), (60, false)] else
  if i == 2915 then [(74, false), (38, false), (73, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2916 then [(38, false), (73, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2917 then [(42, false), (73, false), (62, false), (52, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRLRR (i : Nat) : Clause :=
  if i < 2913 then databaseRLRLLRLRRL i else databaseRLRLLRLRRR i

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  if i < 2909 then databaseRLRLLRLRL i else databaseRLRLLRLRR i

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  if i < 2900 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRLL (i : Nat) : Clause :=
  if i == 2918 then [(75, false), (50, false), (74, false), (73, false), (55, false), (72, false), (60, false)] else
  if i == 2919 then [(50, false), (73, false), (62, false), (52, false), (60, false), (48, false)] else
  if i == 2920 then [(82, false), (98, false), (28, false), (46, false), (32, false), (66, false), (74, false), (72, false), (62, false), (52, false)] else
  if i == 2921 then [(54, true), (64, true), (60, false), (48, false)] else
  if i == 2922 then [(43, false), (32, false), (34, false), (76, false), (50, false), (54, false), (52, false), (48, false)] else
  if i == 2923 then [(55, false), (106, false), (41, false), (34, false), (38, false), (72, false), (48, false)] else
  if i == 2924 then [(27, false), (106, false), (28, false), (41, false), (32, false), (34, false), (76, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2925 then [(24, false), (89, false), (77, false), (28, false), (41, false), (45, false), (38, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRRLRL (i : Nat) : Clause :=
  if i == 2926 then [(106, false), (28, false), (32, false), (34, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2927 then [(89, false), (108, false), (28, false), (73, false), (32, false), (34, false), (76, false), (74, false), (70, false), (50, false), (72, false), (52, false), (60, false)] else
  if i == 2928 then [(28, false), (32, false), (34, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2929 then [(26, false), (18, false), (10, false), (34, false), (38, false), (74, false), (70, false), (54, false)] else
  []

noncomputable def databaseRLRLLRRLRR (i : Nat) : Clause :=
  if i == 2930 then [(32, false), (34, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2931 then [(114, false), (28, false), (26, false), (20, false), (34, false), (74, false), (70, false), (54, false), (48, false)] else
  if i == 2932 then [(34, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2933 then [(92, false), (102, false), (26, false), (82, false), (70, false), (72, false), (48, false)] else
  if i == 2934 then [(41, false), (80, false), (94, false), (30, false), (108, false), (2, false), (28, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRRLR (i : Nat) : Clause :=
  if i < 2930 then databaseRLRLLRRLRL i else databaseRLRLLRRLRR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  if i < 2926 then databaseRLRLLRRLL i else databaseRLRLLRRLR i

noncomputable def databaseRLRLLRRRLL (i : Nat) : Clause :=
  if i == 2935 then [(80, false), (94, false), (30, false), (108, false), (2, false), (28, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2936 then [(2, false), (28, false), (26, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2937 then [(22, false), (24, false), (28, false), (26, false), (38, false), (70, false), (54, false)] else
  if i == 2938 then [(75, false), (80, false), (28, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRRRLR (i : Nat) : Clause :=
  if i == 2939 then [(28, false), (26, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2940 then [(41, false), (32, false), (88, false), (82, false), (76, false), (74, false), (70, false), (50, false), (72, false), (54, false), (52, false), (60, false)] else
  if i == 2941 then [(80, false), (88, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2942 then [(26, false), (76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2943 then [(76, false), (74, false), (72, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLLRRRL (i : Nat) : Clause :=
  if i < 2939 then databaseRLRLLRRRLL i else databaseRLRLLRRRLR i

noncomputable def databaseRLRLLRRRRL (i : Nat) : Clause :=
  if i == 2944 then [(82, false), (98, false), (90, false), (86, false), (74, false), (70, false), (54, false)] else
  if i == 2945 then [(55, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2946 then [(74, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2947 then [(88, false), (34, false), (76, false), (26, false), (80, false), (42, false), (70, false), (50, false), (72, false), (54, false), (52, false)] else
  []

noncomputable def databaseRLRLLRRRRR (i : Nat) : Clause :=
  if i == 2948 then [(79, false), (77, false), (34, false), (26, false), (80, false), (42, false), (61, false), (70, false), (50, false), (52, false), (60, false), (48, false)] else
  if i == 2949 then [(34, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2950 then [(92, false), (82, false), (76, false), (26, false), (80, false), (70, false), (50, false), (72, false), (52, false), (48, false)] else
  if i == 2951 then [(28, false), (38, false), (29, false), (24, false), (82, false), (26, false), (80, false), (42, false), (61, false), (70, false), (50, false), (72, false), (54, false), (60, false)] else
  if i == 2952 then [(88, false), (24, false), (82, false), (76, false), (26, false), (61, false), (70, false), (50, false), (52, false), (48, false)] else
  []

noncomputable def databaseRLRLLRRRR (i : Nat) : Clause :=
  if i < 2948 then databaseRLRLLRRRRL i else databaseRLRLLRRRRR i

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  if i < 2944 then databaseRLRLLRRRL i else databaseRLRLLRRRR i

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  if i < 2935 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  if i < 2918 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  if i < 2883 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLLL (i : Nat) : Clause :=
  if i == 2953 then [(78, false), (72, false), (64, true), (60, false), (48, false)] else
  if i == 2954 then [(72, false), (64, true), (60, false), (48, false)] else
  if i == 2955 then [(37, false), (49, false), (65, false), (76, false), (24, false), (26, false), (61, false), (70, false), (50, false), (48, false)] else
  if i == 2956 then [(79, false), (82, false), (76, false), (61, false), (70, false), (52, false)] else
  if i == 2957 then [(82, false), (76, false), (24, false), (26, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2958 then [(37, false), (76, false), (24, false), (26, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2959 then [(76, false), (24, false), (26, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2960 then [(40, false), (50, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLLLRL (i : Nat) : Clause :=
  if i == 2961 then [(43, false), (36, false), (65, false), (57, false), (76, false), (50, false), (54, false)] else
  if i == 2962 then [(36, false), (26, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2963 then [(26, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2964 then [(34, false), (47, false), (73, false), (88, false), (90, false), (70, false), (50, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLRLRLLLRR (i : Nat) : Clause :=
  if i == 2965 then [(57, false), (73, false), (65, false), (88, false), (74, false), (90, false), (76, false), (61, false), (70, false), (50, false), (52, false), (60, false), (48, false)] else
  if i == 2966 then [(59, false), (88, false), (74, false), (36, false), (76, false), (61, false), (70, false), (44, false), (52, false), (48, false)] else
  if i == 2967 then [(65, false), (50, false), (64, true), (60, false), (48, false)] else
  if i == 2968 then [(50, false), (64, true), (60, false), (48, false)] else
  if i == 2969 then [(61, false), (57, false), (76, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLLLR (i : Nat) : Clause :=
  if i < 2965 then databaseRLRLRLLLRL i else databaseRLRLRLLLRR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  if i < 2961 then databaseRLRLRLLLL i else databaseRLRLRLLLR i

noncomputable def databaseRLRLRLLRLL (i : Nat) : Clause :=
  if i == 2970 then [(73, false), (39, false), (55, false), (65, false), (57, false), (76, false), (88, false), (70, false), (74, false), (44, false), (54, false), (52, false), (60, false)] else
  if i == 2971 then [(57, false), (76, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2972 then [(43, false), (41, false), (65, false), (35, false), (39, false), (55, false), (59, false), (76, false), (88, false), (74, false), (44, false), (54, false), (48, false)] else
  if i == 2973 then [(65, false), (55, false), (76, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLLRLR (i : Nat) : Clause :=
  if i == 2974 then [(55, false), (76, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2975 then [(76, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2976 then [(59, false), (37, false), (61, false), (80, false), (70, false), (74, false), (66, false), (52, false), (48, false)] else
  if i == 2977 then [(61, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2978 then [(37, false), (35, false), (41, false), (65, false), (57, false), (39, false), (55, false), (40, false), (70, false), (44, false), (52, false)] else
  []

noncomputable def databaseRLRLRLLRL (i : Nat) : Clause :=
  if i < 2974 then databaseRLRLRLLRLL i else databaseRLRLRLLRLR i

noncomputable def databaseRLRLRLLRRL (i : Nat) : Clause :=
  if i == 2979 then [(79, false), (41, false), (53, false), (65, false), (80, false), (40, false), (88, false), (70, false), (74, false), (66, false), (52, false), (60, false)] else
  if i == 2980 then [(57, false), (88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2981 then [(88, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2982 then [(63, false), (49, false), (41, false), (79, false), (80, false), (70, false), (74, false), (66, false), (44, false), (54, false), (52, false), (60, false)] else
  []

noncomputable def databaseRLRLRLLRRR (i : Nat) : Clause :=
  if i == 2983 then [(40, false), (53, false), (49, false), (41, false), (65, false), (79, false), (80, false), (70, false), (74, false), (66, false), (44, false), (54, false), (52, false)] else
  if i == 2984 then [(65, false), (79, false), (28, false), (70, false), (74, false), (66, false), (44, false), (54, false), (52, false), (60, false)] else
  if i == 2985 then [(79, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2986 then [(75, false), (70, false), (64, true), (60, false), (48, false)] else
  if i == 2987 then [(51, false), (70, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLLRR (i : Nat) : Clause :=
  if i < 2983 then databaseRLRLRLLRRL i else databaseRLRLRLLRRR i

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  if i < 2979 then databaseRLRLRLLRL i else databaseRLRLRLLRR i

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  if i < 2970 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRLL (i : Nat) : Clause :=
  if i == 2988 then [(59, false), (49, false), (41, false), (37, false), (80, false), (70, false), (74, false), (66, false), (44, false), (54, false), (52, false), (48, false)] else
  if i == 2989 then [(70, false), (64, true), (60, false), (48, false)] else
  if i == 2990 then [(57, false), (49, false), (41, false), (64, true), (60, false), (48, false)] else
  if i == 2991 then [(49, false), (80, false), (41, false), (37, false), (64, true), (60, false), (48, false)] else
  if i == 2992 then [(80, false), (41, false), (37, false), (64, true), (60, false), (48, false)] else
  if i == 2993 then [(67, false), (36, false), (41, false), (64, true), (60, false), (48, false)] else
  if i == 2994 then [(41, false), (37, false), (64, true), (60, false), (48, false)] else
  if i == 2995 then [(36, false), (77, false), (59, false), (75, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRLRL (i : Nat) : Clause :=
  if i == 2996 then [(59, false), (49, false), (37, false), (64, true), (60, false), (48, false)] else
  if i == 2997 then [(49, false), (37, false), (64, true), (60, false), (48, false)] else
  if i == 2998 then [(37, false), (64, true), (60, false), (48, false)] else
  if i == 2999 then [(75, false), (36, false), (59, false), (64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRLRR (i : Nat) : Clause :=
  if i == 3000 then [(36, false), (59, false), (64, true), (60, false), (48, false)] else
  if i == 3001 then [(49, false), (80, false), (59, false), (79, false), (46, false), (66, false), (44, false), (54, false), (52, false), (60, false)] else
  if i == 3002 then [(41, false), (59, false), (64, true), (60, false), (48, false)] else
  if i == 3003 then [(59, false), (64, true), (60, false), (48, false)] else
  if i == 3004 then [(64, true), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRLR (i : Nat) : Clause :=
  if i < 3000 then databaseRLRLRLRLRL i else databaseRLRLRLRLRR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  if i < 2996 then databaseRLRLRLRLL i else databaseRLRLRLRLR i

noncomputable def databaseRLRLRLRRLL (i : Nat) : Clause :=
  if i == 3005 then [(74, false), (73, false), (54, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3006 then [(42, false), (54, false), (44, false), (46, false), (60, false), (48, false)] else
  if i == 3007 then [(54, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3008 then [(32, false), (28, false), (82, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRRLR (i : Nat) : Clause :=
  if i == 3009 then [(36, false), (84, false), (82, false), (65, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3010 then [(66, false), (80, false), (84, false), (65, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3011 then [(50, false), (65, false), (43, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3012 then [(32, false), (82, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3013 then [(82, false), (65, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRRL (i : Nat) : Clause :=
  if i < 3009 then databaseRLRLRLRRLL i else databaseRLRLRLRRLR i

noncomputable def databaseRLRLRLRRRL (i : Nat) : Clause :=
  if i == 3014 then [(65, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3015 then [(36, false), (66, false), (34, false), (98, false), (28, false), (32, false), (74, false), (62, false), (44, false), (46, false), (48, false)] else
  if i == 3016 then [(80, false), (34, false), (32, false), (62, false), (60, false), (48, false)] else
  if i == 3017 then [(32, false), (43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRRRR (i : Nat) : Clause :=
  if i == 3018 then [(41, false), (34, false), (51, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3019 then [(45, false), (51, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3020 then [(53, false), (41, false), (71, false), (51, false), (74, false), (62, false), (44, false), (46, false), (57, false), (60, false)] else
  if i == 3021 then [(43, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3022 then [(63, false), (51, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRLRRR (i : Nat) : Clause :=
  if i < 3018 then databaseRLRLRLRRRL i else databaseRLRLRLRRRR i

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  if i < 3014 then databaseRLRLRLRRL i else databaseRLRLRLRRR i

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  if i < 3005 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  if i < 2988 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLLL (i : Nat) : Clause :=
  if i == 3023 then [(51, false), (74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3024 then [(53, false), (65, false), (73, false), (74, false), (62, false), (44, false), (46, false), (57, false), (60, false)] else
  if i == 3025 then [(74, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3026 then [(71, false), (53, false), (76, false), (66, false), (42, false), (62, false), (44, false), (57, false), (60, false), (48, false)] else
  if i == 3027 then [(65, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3028 then [(53, false), (44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3029 then [(44, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3030 then [(66, false), (62, false), (71, false), (63, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLLRL (i : Nat) : Clause :=
  if i == 3031 then [(62, false), (71, false), (63, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3032 then [(34, false), (47, false), (67, false), (41, false), (74, false), (38, false), (73, false), (54, false), (46, false), (64, false), (60, false)] else
  if i == 3033 then [(28, false), (82, false), (61, false), (47, false), (41, false), (73, false), (50, false), (65, false), (54, false), (72, false), (46, false), (57, false), (64, false)] else
  if i == 3034 then [(71, false), (63, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLLRR (i : Nat) : Clause :=
  if i == 3035 then [(54, false), (45, false), (63, false), (72, false), (57, false), (60, false), (48, false)] else
  if i == 3036 then [(63, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3037 then [(67, false), (62, false), (53, false), (72, false), (46, false), (57, false), (60, false)] else
  if i == 3038 then [(47, false), (77, false), (51, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3039 then [(77, false), (51, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLLR (i : Nat) : Clause :=
  if i < 3035 then databaseRLRLRRLLRL i else databaseRLRLRRLLRR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  if i < 3031 then databaseRLRLRRLLL i else databaseRLRLRRLLR i

noncomputable def databaseRLRLRRLRLL (i : Nat) : Clause :=
  if i == 3040 then [(51, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3041 then [(71, false), (80, false), (84, false), (49, false), (62, false), (53, false), (72, false), (57, false), (64, false), (60, false)] else
  if i == 3042 then [(39, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3043 then [(45, false), (77, false), (65, false), (49, false), (62, false), (53, false), (46, false), (57, false), (64, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLRLR (i : Nat) : Clause :=
  if i == 3044 then [(69, false), (75, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3045 then [(75, false), (62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3046 then [(62, false), (46, false), (57, false), (60, false), (48, false)] else
  if i == 3047 then [(46, false), (57, false), (60, false), (48, false)] else
  if i == 3048 then [(72, false), (54, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLRL (i : Nat) : Clause :=
  if i < 3044 then databaseRLRLRRLRLL i else databaseRLRLRRLRLR i

noncomputable def databaseRLRLRRLRRL (i : Nat) : Clause :=
  if i == 3049 then [(75, false), (63, false), (54, false), (57, false), (60, false), (48, false)] else
  if i == 3050 then [(43, false), (41, false), (50, false), (44, false), (65, false), (54, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3051 then [(63, false), (54, false), (57, false), (60, false), (48, false)] else
  if i == 3052 then [(54, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLRRR (i : Nat) : Clause :=
  if i == 3053 then [(73, false), (41, false), (66, false), (65, false), (62, false), (70, false), (57, false), (64, false), (48, false)] else
  if i == 3054 then [(40, false), (39, false), (47, false), (55, false), (67, false), (43, false), (41, false), (53, false), (66, false), (62, false), (70, false), (60, false)] else
  if i == 3055 then [(55, false), (67, false), (41, false), (66, false), (65, false), (57, false), (60, false), (48, false)] else
  if i == 3056 then [(35, false), (39, false), (47, false), (61, false), (43, false), (41, false), (53, false), (62, false), (57, false), (48, false)] else
  if i == 3057 then [(67, false), (41, false), (66, false), (65, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRLRR (i : Nat) : Clause :=
  if i < 3053 then databaseRLRLRRLRRL i else databaseRLRLRRLRRR i

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  if i < 3049 then databaseRLRLRRLRL i else databaseRLRLRRLRR i

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  if i < 3040 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRLLL (i : Nat) : Clause :=
  if i == 3058 then [(41, false), (66, false), (65, false), (57, false), (60, false), (48, false)] else
  if i == 3059 then [(66, false), (65, false), (57, false), (60, false), (48, false)] else
  if i == 3060 then [(65, false), (57, false), (60, false), (48, false)] else
  if i == 3061 then [(50, false), (39, false), (47, false), (61, false), (41, false), (51, false), (70, false), (57, false), (64, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRLLR (i : Nat) : Clause :=
  if i == 3062 then [(43, false), (39, false), (47, false), (61, false), (53, false), (41, false), (51, false), (62, false), (57, false), (48, false)] else
  if i == 3063 then [(39, false), (47, false), (61, false), (53, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3064 then [(73, false), (61, false), (53, false), (41, false), (51, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3065 then [(71, false), (77, false), (43, false), (61, false), (53, false), (41, false), (51, false), (62, false), (57, false), (64, false), (60, false)] else
  if i == 3066 then [(47, false), (61, false), (53, false), (41, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRLL (i : Nat) : Clause :=
  if i < 3062 then databaseRLRLRRRLLL i else databaseRLRLRRRLLR i

noncomputable def databaseRLRLRRRLRL (i : Nat) : Clause :=
  if i == 3067 then [(45, false), (69, false), (61, false), (53, false), (57, false), (60, false), (48, false)] else
  if i == 3068 then [(61, false), (53, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3069 then [(35, false), (71, false), (47, false), (82, false), (55, false), (53, false), (41, false), (51, false), (62, false), (70, false), (57, false), (64, false)] else
  if i == 3070 then [(73, false), (81, false), (47, false), (82, false), (55, false), (53, false), (51, false), (62, false), (70, false), (57, false), (64, false)] else
  []

noncomputable def databaseRLRLRRRLRR (i : Nat) : Clause :=
  if i == 3071 then [(71, false), (47, false), (82, false), (55, false), (53, false), (41, false), (51, false), (62, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3072 then [(81, false), (53, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3073 then [(53, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3074 then [(67, false), (107, false), (27, false), (73, false), (47, false), (51, false), (62, false), (70, false), (64, false)] else
  if i == 3075 then [(29, false), (73, false), (35, false), (47, false), (82, false), (63, false), (41, false), (51, false), (62, false), (70, false), (57, false), (64, false), (60, false)] else
  []

noncomputable def databaseRLRLRRRLR (i : Nat) : Clause :=
  if i < 3071 then databaseRLRLRRRLRL i else databaseRLRLRRRLRR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  if i < 3067 then databaseRLRLRRRLL i else databaseRLRLRRRLR i

noncomputable def databaseRLRLRRRRLL (i : Nat) : Clause :=
  if i == 3076 then [(77, false), (87, false), (66, false), (27, false), (25, false), (47, false), (55, false), (51, false), (62, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3077 then [(39, false), (47, false), (55, false), (63, false), (51, false), (57, false)] else
  if i == 3078 then [(71, false), (35, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3079 then [(87, false), (35, false), (41, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRRLR (i : Nat) : Clause :=
  if i == 3080 then [(35, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3081 then [(67, false), (78, false), (45, false), (81, false), (77, false), (47, false), (82, false), (55, false), (62, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3082 then [(25, false), (45, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3083 then [(45, false), (41, false), (57, false), (60, false), (48, false)] else
  if i == 3084 then [(41, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRRL (i : Nat) : Clause :=
  if i < 3080 then databaseRLRLRRRRLL i else databaseRLRLRRRRLR i

noncomputable def databaseRLRLRRRRRL (i : Nat) : Clause :=
  if i == 3085 then [(49, false), (71, false), (77, false), (55, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3086 then [(71, false), (77, false), (55, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3087 then [(67, false), (45, false), (77, false), (55, false), (47, false), (75, false), (62, false), (70, false), (57, false), (64, false), (60, false)] else
  if i == 3088 then [(77, false), (55, false), (47, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRRRR (i : Nat) : Clause :=
  if i == 3089 then [(55, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3090 then [(39, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3091 then [(50, false), (67, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3092 then [(81, false), (24, false), (79, false), (67, false), (77, false), (53, false), (75, false), (51, false), (60, false)] else
  if i == 3093 then [(67, false), (47, false), (57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRLRRRRR (i : Nat) : Clause :=
  if i < 3089 then databaseRLRLRRRRRL i else databaseRLRLRRRRRR i

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  if i < 3085 then databaseRLRLRRRRL i else databaseRLRLRRRRR i

noncomputable def databaseRLRLRRR (i : Nat) : Clause :=
  if i < 3076 then databaseRLRLRRRL i else databaseRLRLRRRR i

noncomputable def databaseRLRLRR (i : Nat) : Clause :=
  if i < 3058 then databaseRLRLRRL i else databaseRLRLRRR i

noncomputable def databaseRLRLR (i : Nat) : Clause :=
  if i < 3023 then databaseRLRLRL i else databaseRLRLRR i

noncomputable def databaseRLRL (i : Nat) : Clause :=
  if i < 2953 then databaseRLRLL i else databaseRLRLR i

noncomputable def databaseRLRRLLLLL (i : Nat) : Clause :=
  if i == 3094 then [(80, false), (47, false), (57, false), (60, false), (48, false)] else
  if i == 3095 then [(47, false), (57, false), (60, false), (48, false)] else
  if i == 3096 then [(66, false), (49, false), (57, false), (60, false), (48, false)] else
  if i == 3097 then [(49, false), (57, false), (60, false), (48, false)] else
  if i == 3098 then [(71, false), (50, false), (67, false), (69, false), (75, false), (57, false), (64, false)] else
  if i == 3099 then [(50, false), (57, false), (60, false), (48, false)] else
  if i == 3100 then [(55, false), (44, false), (32, false), (77, false), (66, false), (69, false), (62, false), (70, false), (57, false), (64, false), (48, false)] else
  if i == 3101 then [(57, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLLLRL (i : Nat) : Clause :=
  if i == 3102 then [(77, false), (53, false), (61, false), (69, false), (60, false), (48, false)] else
  if i == 3103 then [(49, false), (37, false), (74, false), (75, false), (71, false), (39, false), (61, false), (62, false), (69, false), (66, false), (59, false), (48, false)] else
  if i == 3104 then [(75, false), (71, false), (31, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3105 then [(35, false), (43, false), (41, false), (71, false), (31, false), (39, false), (53, false), (69, false), (59, false)] else
  []

noncomputable def databaseRLRRLLLLRR (i : Nat) : Clause :=
  if i == 3106 then [(67, false), (41, false), (71, false), (31, false), (39, false), (53, false), (61, false), (69, false), (66, false), (59, false), (60, false)] else
  if i == 3107 then [(81, false), (87, false), (37, false), (49, false), (41, false), (71, false), (31, false), (39, false), (53, false), (61, false), (66, false), (60, false), (48, false)] else
  if i == 3108 then [(71, false), (31, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3109 then [(31, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3110 then [(88, false), (72, false), (76, false), (80, false), (79, false), (85, false), (62, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLLLR (i : Nat) : Clause :=
  if i < 3106 then databaseRLRRLLLLRL i else databaseRLRRLLLLRR i

noncomputable def databaseRLRRLLLL (i : Nat) : Clause :=
  if i < 3102 then databaseRLRRLLLLL i else databaseRLRRLLLLR i

noncomputable def databaseRLRRLLLRLL (i : Nat) : Clause :=
  if i == 3111 then [(32, false), (24, false), (105, false), (20, false), (28, false), (72, false), (76, false), (70, false), (80, false), (65, false), (67, false), (79, false), (85, false), (53, false), (61, false), (60, false), (48, false)] else
  if i == 3112 then [(45, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3113 then [(84, false), (41, false), (76, false), (72, false), (43, false), (85, false), (53, false), (62, false), (66, false), (60, false), (48, false)] else
  if i == 3114 then [(92, false), (26, false), (82, false), (20, false), (32, false), (72, false), (71, false), (85, false), (62, false), (64, false)] else
  []

noncomputable def databaseRLRRLLLRLR (i : Nat) : Clause :=
  if i == 3115 then [(80, false), (70, false), (67, false), (42, false), (79, false), (71, false), (85, false), (61, false), (62, false), (66, false), (60, false), (48, false)] else
  if i == 3116 then [(72, false), (36, false), (67, false), (79, false), (71, false), (85, false), (39, false), (53, false), (61, false), (66, false), (60, false), (48, false)] else
  if i == 3117 then [(79, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3118 then [(44, false), (37, false), (71, false), (85, false), (39, false), (53, false), (61, false), (62, false), (69, false), (66, false), (59, false), (48, false)] else
  if i == 3119 then [(46, false), (43, false), (49, false), (72, false), (90, false), (37, false), (39, false), (53, false), (62, false), (69, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLLRL (i : Nat) : Clause :=
  if i < 3115 then databaseRLRRLLLRLL i else databaseRLRRLLLRLR i

noncomputable def databaseRLRRLLLRRL (i : Nat) : Clause :=
  if i == 3120 then [(49, false), (61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3121 then [(61, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3122 then [(67, false), (53, false), (55, false), (62, false), (69, false), (60, false), (48, false)] else
  if i == 3123 then [(79, false), (49, false), (53, false), (40, false), (69, false), (66, false), (59, false)] else
  []

noncomputable def databaseRLRRLLLRRR (i : Nat) : Clause :=
  if i == 3124 then [(78, false), (51, false), (70, false), (62, false), (69, false), (66, false), (60, false)] else
  if i == 3125 then [(53, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3126 then [(39, false), (49, false), (51, false), (63, false), (75, false), (69, false), (59, false)] else
  if i == 3127 then [(70, false), (62, false), (69, false), (66, false), (60, false), (48, false)] else
  if i == 3128 then [(62, false), (69, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLLRR (i : Nat) : Clause :=
  if i < 3124 then databaseRLRRLLLRRL i else databaseRLRRLLLRRR i

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  if i < 3120 then databaseRLRRLLLRL i else databaseRLRRLLLRR i

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  if i < 3111 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRLL (i : Nat) : Clause :=
  if i == 3129 then [(69, false), (66, false), (60, false), (48, false)] else
  if i == 3130 then [(71, false), (63, false), (51, false), (67, false), (44, false), (47, false), (59, false), (48, false)] else
  if i == 3131 then [(63, false), (51, false), (54, false), (66, false), (60, false), (48, false)] else
  if i == 3132 then [(51, false), (54, false), (66, false), (60, false), (48, false)] else
  if i == 3133 then [(54, false), (66, false), (60, false), (48, false)] else
  if i == 3134 then [(74, false), (44, false), (67, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3135 then [(44, false), (67, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3136 then [(36, false), (42, false), (72, false), (45, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRLRL (i : Nat) : Clause :=
  if i == 3137 then [(42, false), (67, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3138 then [(67, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3139 then [(72, false), (38, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3140 then [(35, false), (39, false), (44, false), (38, false), (28, false), (36, false), (45, false), (75, false), (53, false), (62, false), (60, false)] else
  []

noncomputable def databaseRLRRLLRLRR (i : Nat) : Clause :=
  if i == 3141 then [(81, false), (44, false), (28, false), (36, false), (70, false), (45, false), (62, false), (60, false), (48, false)] else
  if i == 3142 then [(74, false), (65, false), (66, false), (60, false), (48, false)] else
  if i == 3143 then [(65, false), (66, false), (60, false), (48, false)] else
  if i == 3144 then [(46, false), (45, false), (36, false), (66, false), (60, false), (48, false)] else
  if i == 3145 then [(72, false), (45, false), (36, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRLR (i : Nat) : Clause :=
  if i < 3141 then databaseRLRRLLRLRL i else databaseRLRRLLRLRR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  if i < 3137 then databaseRLRRLLRLL i else databaseRLRRLLRLR i

noncomputable def databaseRLRRLLRRLL (i : Nat) : Clause :=
  if i == 3146 then [(73, false), (44, false), (70, false), (67, false), (36, false), (51, false), (62, false), (64, false), (48, false)] else
  if i == 3147 then [(45, false), (36, false), (66, false), (60, false), (48, false)] else
  if i == 3148 then [(44, false), (67, false), (70, false), (36, false), (66, false), (60, false), (48, false)] else
  if i == 3149 then [(67, false), (70, false), (36, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRRLR (i : Nat) : Clause :=
  if i == 3150 then [(72, false), (49, false), (70, false), (71, false), (36, false), (47, false), (60, false), (48, false)] else
  if i == 3151 then [(70, false), (36, false), (66, false), (60, false), (48, false)] else
  if i == 3152 then [(44, false), (49, false), (71, false), (36, false), (53, false), (51, false), (62, false), (47, false), (66, false), (59, false), (48, false)] else
  if i == 3153 then [(72, false), (36, false), (66, false), (60, false), (48, false)] else
  if i == 3154 then [(36, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRRL (i : Nat) : Clause :=
  if i < 3150 then databaseRLRRLLRRLL i else databaseRLRRLLRRLR i

noncomputable def databaseRLRRLLRRRL (i : Nat) : Clause :=
  if i == 3155 then [(81, false), (44, false), (66, false), (60, false), (48, false)] else
  if i == 3156 then [(44, false), (66, false), (60, false), (48, false)] else
  if i == 3157 then [(35, false), (67, false), (72, false), (80, false), (53, false), (51, false), (62, false), (47, false), (66, false), (59, false), (64, false)] else
  if i == 3158 then [(77, false), (67, false), (66, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRRRR (i : Nat) : Clause :=
  if i == 3159 then [(67, false), (66, false), (60, false), (48, false)] else
  if i == 3160 then [(66, false), (60, false), (48, false)] else
  if i == 3161 then [(61, false), (35, false), (51, false), (49, false), (53, false), (72, false), (60, false), (48, false)] else
  if i == 3162 then [(55, false), (80, false), (51, false), (49, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3163 then [(61, false), (51, false), (49, false), (53, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLLRRR (i : Nat) : Clause :=
  if i < 3159 then databaseRLRRLLRRRL i else databaseRLRRLLRRRR i

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  if i < 3155 then databaseRLRRLLRRL i else databaseRLRRLLRRR i

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  if i < 3146 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  if i < 3129 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLLL (i : Nat) : Clause :=
  if i == 3164 then [(51, false), (49, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3165 then [(55, false), (65, false), (49, false), (53, false), (62, false), (60, false), (48, false)] else
  if i == 3166 then [(69, false), (49, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3167 then [(49, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3168 then [(36, false), (78, false), (72, false), (60, false), (48, false)] else
  if i == 3169 then [(39, false), (70, false), (61, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3170 then [(70, false), (47, false), (61, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3171 then [(47, false), (61, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLLRL (i : Nat) : Clause :=
  if i == 3172 then [(61, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3173 then [(46, false), (53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3174 then [(53, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3175 then [(70, false), (62, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLLRR (i : Nat) : Clause :=
  if i == 3176 then [(49, false), (62, false), (72, false), (60, false), (48, false)] else
  if i == 3177 then [(62, false), (72, false), (60, false), (48, false)] else
  if i == 3178 then [(65, false), (55, false), (60, false), (64, false), (59, false), (54, false)] else
  if i == 3179 then [(46, false), (80, false), (71, false), (73, false), (55, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3180 then [(80, false), (71, false), (73, false), (55, false), (67, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLLR (i : Nat) : Clause :=
  if i < 3176 then databaseRLRRLRLLRL i else databaseRLRRLRLLRR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  if i < 3172 then databaseRLRRLRLLL i else databaseRLRRLRLLR i

noncomputable def databaseRLRRLRLRLL (i : Nat) : Clause :=
  if i == 3181 then [(71, false), (73, false), (55, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3182 then [(73, false), (55, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3183 then [(55, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3184 then [(51, false), (42, false), (43, false), (61, false), (67, false), (54, false), (59, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLRLR (i : Nat) : Clause :=
  if i == 3185 then [(42, false), (70, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3186 then [(65, false), (70, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3187 then [(70, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3188 then [(63, false), (43, false), (61, false), (67, false), (54, false), (72, false), (59, false)] else
  if i == 3189 then [(43, false), (67, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLRL (i : Nat) : Clause :=
  if i < 3185 then databaseRLRRLRLRLL i else databaseRLRRLRLRLR i

noncomputable def databaseRLRRLRLRRL (i : Nat) : Clause :=
  if i == 3190 then [(65, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3191 then [(75, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3192 then [(33, false), (67, false), (72, false), (60, false), (48, false)] else
  if i == 3193 then [(74, false), (67, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLRRR (i : Nat) : Clause :=
  if i == 3194 then [(67, false), (72, false), (60, false), (48, false)] else
  if i == 3195 then [(96, false), (80, false), (72, false), (60, false), (48, false)] else
  if i == 3196 then [(28, false), (71, false), (24, false), (20, false), (79, false), (26, false), (76, false), (80, false), (61, false), (49, false), (72, false), (50, false), (64, false), (60, false)] else
  if i == 3197 then [(88, false), (79, false), (76, false), (61, false), (70, false), (49, false), (64, false)] else
  if i == 3198 then [(80, false), (63, false), (72, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRLRR (i : Nat) : Clause :=
  if i < 3194 then databaseRLRRLRLRRL i else databaseRLRRLRLRRR i

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  if i < 3190 then databaseRLRRLRLRL i else databaseRLRRLRLRR i

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  if i < 3181 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRLLL (i : Nat) : Clause :=
  if i == 3199 then [(63, false), (72, false), (60, false), (48, false)] else
  if i == 3200 then [(72, false), (60, false), (48, false)] else
  if i == 3201 then [(47, false), (53, false), (45, false), (36, false), (70, false), (49, false), (60, false), (48, false)] else
  if i == 3202 then [(61, false), (69, false), (53, false), (45, false), (49, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRLLR (i : Nat) : Clause :=
  if i == 3203 then [(53, false), (45, false), (36, false), (70, false), (49, false), (60, false), (48, false)] else
  if i == 3204 then [(45, false), (36, false), (70, false), (49, false), (60, false), (48, false)] else
  if i == 3205 then [(63, false), (36, false), (70, false), (49, false), (60, false), (48, false)] else
  if i == 3206 then [(36, false), (70, false), (49, false), (60, false), (48, false)] else
  if i == 3207 then [(88, false), (80, false), (70, false), (62, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRLL (i : Nat) : Clause :=
  if i < 3203 then databaseRLRRLRRLLL i else databaseRLRRLRRLLR i

noncomputable def databaseRLRRLRRLRL (i : Nat) : Clause :=
  if i == 3208 then [(70, false), (49, false), (60, false), (48, false)] else
  if i == 3209 then [(61, false), (80, false), (49, false), (60, false), (48, false)] else
  if i == 3210 then [(55, false), (37, false), (69, false), (46, false), (62, false), (49, false), (64, false), (48, false)] else
  if i == 3211 then [(40, false), (84, false), (87, false), (81, false), (39, false), (36, false), (61, false), (37, false), (46, false), (49, false)] else
  []

noncomputable def databaseRLRRLRRLRR (i : Nat) : Clause :=
  if i == 3212 then [(49, false), (60, false), (48, false)] else
  if i == 3213 then [(46, false), (61, false), (60, false), (48, false)] else
  if i == 3214 then [(63, false), (47, false), (54, false), (61, false), (60, false), (48, false)] else
  if i == 3215 then [(75, false), (54, false), (61, false), (60, false), (48, false)] else
  if i == 3216 then [(47, false), (54, false), (61, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRLR (i : Nat) : Clause :=
  if i < 3212 then databaseRLRRLRRLRL i else databaseRLRRLRRLRR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  if i < 3208 then databaseRLRRLRRLL i else databaseRLRRLRRLR i

noncomputable def databaseRLRRLRRRLL (i : Nat) : Clause :=
  if i == 3217 then [(54, false), (61, false), (60, false), (48, false)] else
  if i == 3218 then [(42, false), (41, false), (61, false), (60, false), (48, false)] else
  if i == 3219 then [(41, false), (61, false), (60, false), (48, false)] else
  if i == 3220 then [(74, false), (61, false), (60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRRLR (i : Nat) : Clause :=
  if i == 3221 then [(61, false), (60, false), (48, false)] else
  if i == 3222 then [(43, false), (42, false), (53, false), (60, false), (48, false)] else
  if i == 3223 then [(42, false), (53, false), (60, false), (48, false)] else
  if i == 3224 then [(53, false), (60, false), (48, false)] else
  if i == 3225 then [(60, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRRL (i : Nat) : Clause :=
  if i < 3221 then databaseRLRRLRRRLL i else databaseRLRRLRRRLR i

noncomputable def databaseRLRRLRRRRL (i : Nat) : Clause :=
  if i == 3226 then [(54, false), (27, false), (82, false), (74, false), (44, false), (45, false), (50, false), (63, false), (48, false)] else
  if i == 3227 then [(64, false), (73, false), (62, false), (82, false), (74, false), (45, false), (59, false), (55, false), (65, false), (67, false), (48, false)] else
  if i == 3228 then [(73, false), (74, false), (44, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3229 then [(52, false), (62, false), (27, false), (82, false), (74, false), (44, false), (50, false), (55, false), (65, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRLRRRRR (i : Nat) : Clause :=
  if i == 3230 then [(76, false), (64, false), (62, false), (27, false), (82, false), (74, false), (44, false), (45, false), (50, false), (55, false), (65, false), (48, false)] else
  if i == 3231 then [(74, false), (44, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3232 then [(40, false), (64, false), (82, false), (78, false), (70, false), (42, false), (45, false), (59, false), (50, false), (55, false), (63, false), (48, false)] else
  if i == 3233 then [(64, false), (62, false), (44, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3234 then [(79, false), (76, false), (70, false), (42, false), (44, false), (45, false), (55, false), (65, false), (67, false)] else
  []

noncomputable def databaseRLRRLRRRR (i : Nat) : Clause :=
  if i < 3230 then databaseRLRRLRRRRL i else databaseRLRRLRRRRR i

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  if i < 3226 then databaseRLRRLRRRL i else databaseRLRRLRRRR i

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  if i < 3217 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  if i < 3199 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  if i < 3164 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLLL (i : Nat) : Clause :=
  if i == 3235 then [(62, false), (44, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3236 then [(76, false), (64, false), (70, false), (42, false), (44, false), (45, false), (59, false), (55, false), (65, false), (67, false), (48, false)] else
  if i == 3237 then [(44, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3238 then [(69, false), (62, false), (81, false), (52, false), (72, false), (45, false), (59, false), (55, false), (65, false), (48, false)] else
  if i == 3239 then [(38, false), (47, false), (62, false), (52, false), (72, false), (45, false), (59, false), (55, false), (65, false), (48, false)] else
  if i == 3240 then [(40, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3241 then [(52, false), (59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3242 then [(78, false), (70, false), (62, false), (36, false), (76, false), (72, false), (45, false), (67, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLLRL (i : Nat) : Clause :=
  if i == 3243 then [(59, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3244 then [(62, false), (38, false), (45, false), (57, false), (50, false), (55, false), (65, false), (67, false), (48, false)] else
  if i == 3245 then [(72, false), (64, false), (54, false), (45, false), (63, false), (48, false)] else
  if i == 3246 then [(38, false), (45, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLLRR (i : Nat) : Clause :=
  if i == 3247 then [(76, false), (70, false), (80, false), (64, false), (54, false), (82, false), (78, false), (65, false), (67, false)] else
  if i == 3248 then [(54, false), (45, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3249 then [(40, false), (64, false), (80, false), (27, false), (82, false), (78, false), (45, false), (57, false), (50, false), (55, false), (63, false), (48, false)] else
  if i == 3250 then [(64, false), (80, false), (45, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3251 then [(52, false), (62, false), (57, false), (55, false), (67, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLLR (i : Nat) : Clause :=
  if i < 3247 then databaseRLRRRLLLRL i else databaseRLRRRLLLRR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  if i < 3243 then databaseRLRRRLLLL i else databaseRLRRRLLLR i

noncomputable def databaseRLRRRLLRLL (i : Nat) : Clause :=
  if i == 3252 then [(45, false), (50, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3253 then [(71, false), (55, false), (65, false), (67, false), (63, false)] else
  if i == 3254 then [(57, false), (40, false), (47, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3255 then [(40, false), (47, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLRLR (i : Nat) : Clause :=
  if i == 3256 then [(59, false), (47, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3257 then [(31, false), (57, false), (76, false), (47, false), (66, false), (55, false), (65, false), (67, false), (63, false), (56, false)] else
  if i == 3258 then [(82, false), (79, false), (42, false), (41, false), (85, false), (54, false), (76, false), (45, false), (67, false), (63, false)] else
  if i == 3259 then [(47, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3260 then [(43, false), (42, false), (41, false), (54, false), (76, false), (45, false), (65, false), (67, false), (63, false)] else
  []

noncomputable def databaseRLRRRLLRL (i : Nat) : Clause :=
  if i < 3256 then databaseRLRRRLLRLL i else databaseRLRRRLLRLR i

noncomputable def databaseRLRRRLLRRL (i : Nat) : Clause :=
  if i == 3261 then [(80, false), (41, false), (85, false), (54, false), (76, false), (52, false), (45, false), (65, false), (67, false), (63, false), (56, false)] else
  if i == 3262 then [(85, false), (76, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3263 then [(36, false), (57, false), (42, false), (31, false), (54, false), (76, false), (66, false), (45, false), (55, false), (63, false), (48, false)] else
  if i == 3264 then [(44, false), (82, false), (88, false), (57, false), (42, false), (76, false), (52, false), (66, false), (45, false), (55, false), (65, false), (67, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLRRR (i : Nat) : Clause :=
  if i == 3265 then [(42, false), (41, false), (76, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3266 then [(38, false), (20, false), (74, false), (31, false), (52, false), (45, false), (56, false)] else
  if i == 3267 then [(41, false), (76, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3268 then [(76, false), (55, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3269 then [(55, false), (65, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLLRR (i : Nat) : Clause :=
  if i < 3265 then databaseRLRRRLLRRL i else databaseRLRRRLLRRR i

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  if i < 3261 then databaseRLRRRLLRL i else databaseRLRRRLLRR i

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  if i < 3252 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRLL (i : Nat) : Clause :=
  if i == 3270 then [(41, false), (42, false), (35, false), (80, false), (83, false), (40, false), (52, false), (47, false), (57, false), (67, false), (48, false)] else
  if i == 3271 then [(40, false), (52, false), (45, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3272 then [(75, false), (76, false), (66, false), (47, false), (57, false), (65, false), (67, false), (48, false)] else
  if i == 3273 then [(29, false), (41, false), (54, false), (45, false), (47, false), (57, false), (65, false), (67, false), (63, false), (56, false)] else
  if i == 3274 then [(52, false), (45, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3275 then [(41, false), (43, false), (54, false), (45, false), (47, false), (57, false), (65, false), (67, false), (63, false), (56, false)] else
  if i == 3276 then [(45, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3277 then [(75, false), (65, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLRLRL (i : Nat) : Clause :=
  if i == 3278 then [(64, false), (50, false), (73, false), (71, false), (61, false), (65, false), (67, false), (63, false), (56, false)] else
  if i == 3279 then [(50, false), (73, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3280 then [(73, false), (65, false), (67, false), (63, false), (48, false)] else
  if i == 3281 then [(66, false), (43, false), (41, false), (71, false), (61, false), (65, false), (67, false), (63, false), (56, false)] else
  []

noncomputable def databaseRLRRRLRLRR (i : Nat) : Clause :=
  if i == 3282 then [(65, false), (67, false), (63, false), (48, false)] else
  if i == 3283 then [(52, false), (50, false), (57, false), (47, false), (67, false), (48, false)] else
  if i == 3284 then [(50, false), (43, false), (57, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3285 then [(45, false), (62, false), (64, false), (66, false), (57, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3286 then [(71, false), (66, false), (47, false), (51, false), (67, false), (63, false), (56, false)] else
  []

noncomputable def databaseRLRRRLRLR (i : Nat) : Clause :=
  if i < 3282 then databaseRLRRRLRLRL i else databaseRLRRRLRLRR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  if i < 3278 then databaseRLRRRLRLL i else databaseRLRRRLRLR i

noncomputable def databaseRLRRRLRRLL (i : Nat) : Clause :=
  if i == 3287 then [(66, false), (57, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3288 then [(45, false), (57, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3289 then [(57, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3290 then [(71, false), (47, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLRRLR (i : Nat) : Clause :=
  if i == 3291 then [(42, false), (52, false), (70, false), (37, false), (45, false), (47, false), (51, false), (63, false), (48, false)] else
  if i == 3292 then [(86, false), (94, false), (74, false), (62, false), (50, false), (70, false)] else
  if i == 3293 then [(70, false), (37, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3294 then [(37, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3295 then [(75, false), (79, false), (45, false), (61, false), (59, false), (47, false), (51, false), (67, false)] else
  []

noncomputable def databaseRLRRRLRRL (i : Nat) : Clause :=
  if i < 3291 then databaseRLRRRLRRLL i else databaseRLRRRLRRLR i

noncomputable def databaseRLRRRLRRRL (i : Nat) : Clause :=
  if i == 3296 then [(31, false), (41, false), (79, false), (61, false), (47, false), (51, false), (63, false)] else
  if i == 3297 then [(115, false), (47, false), (67, false), (63, false), (48, false)] else
  if i == 3298 then [(47, false), (67, false), (63, false), (48, false)] else
  if i == 3299 then [(75, false), (43, false), (69, false), (51, false), (67, false), (63, false)] else
  []

noncomputable def databaseRLRRRLRRRR (i : Nat) : Clause :=
  if i == 3300 then [(81, false), (43, false), (79, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3301 then [(43, false), (79, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3302 then [(41, false), (79, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3303 then [(79, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3304 then [(31, false), (75, false), (61, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRLRRR (i : Nat) : Clause :=
  if i < 3300 then databaseRLRRRLRRRL i else databaseRLRRRLRRRR i

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  if i < 3296 then databaseRLRRRLRRL i else databaseRLRRRLRRR i

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  if i < 3287 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  if i < 3270 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLLL (i : Nat) : Clause :=
  if i == 3305 then [(81, false), (85, false), (75, false), (37, false), (67, false), (63, false), (48, false)] else
  if i == 3306 then [(46, false), (89, false), (85, false), (29, false), (33, false), (59, false), (61, false), (51, false), (48, false)] else
  if i == 3307 then [(89, false), (75, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3308 then [(70, false), (103, false), (27, false), (35, false), (45, false), (73, false), (59, false), (37, false), (61, false), (69, false), (67, false), (48, false)] else
  if i == 3309 then [(75, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3310 then [(50, false), (110, false), (52, false), (35, false), (90, false), (59, false), (70, false), (41, false), (69, false), (48, false)] else
  if i == 3311 then [(66, false), (52, false), (73, false), (59, false), (61, false), (51, false), (56, false)] else
  if i == 3312 then [(59, false), (61, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLLRL (i : Nat) : Clause :=
  if i == 3313 then [(90, false), (21, false), (76, false), (44, false), (62, false), (52, false), (35, false), (37, false), (51, false), (67, false), (48, false)] else
  if i == 3314 then [(52, false), (61, false), (67, false), (63, false), (48, false)] else
  if i == 3315 then [(61, false), (67, false), (63, false), (48, false)] else
  if i == 3316 then [(70, false), (50, false), (64, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLLRR (i : Nat) : Clause :=
  if i == 3317 then [(50, false), (64, false), (67, false), (63, false), (48, false)] else
  if i == 3318 then [(46, false), (66, false), (64, false), (54, false), (71, false), (41, false), (57, false), (55, false), (51, false), (67, false), (48, false)] else
  if i == 3319 then [(74, false), (44, false), (70, false), (66, false), (64, false), (54, false), (71, false), (41, false), (69, false), (67, false), (48, false)] else
  if i == 3320 then [(30, false), (42, false), (44, false), (66, false), (54, false), (41, false), (57, false), (55, false), (67, false), (48, false)] else
  if i == 3321 then [(76, false), (88, false), (15, false), (86, false), (70, false), (66, false), (64, false), (54, false), (71, false), (57, false), (55, false), (67, false), (63, false), (56, false)] else
  []

noncomputable def databaseRLRRRRLLR (i : Nat) : Clause :=
  if i < 3317 then databaseRLRRRRLLRL i else databaseRLRRRRLLRR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  if i < 3313 then databaseRLRRRRLLL i else databaseRLRRRRLLR i

noncomputable def databaseRLRRRRLRLL (i : Nat) : Clause :=
  if i == 3322 then [(44, false), (64, false), (67, false), (63, false), (48, false)] else
  if i == 3323 then [(86, false), (76, false), (70, false), (66, false), (64, false), (54, false), (71, false), (41, false), (57, false), (55, false), (67, false), (63, false), (56, false)] else
  if i == 3324 then [(64, false), (67, false), (63, false), (48, false)] else
  if i == 3325 then [(30, false), (67, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLRLR (i : Nat) : Clause :=
  if i == 3326 then [(72, false), (70, false), (88, false), (15, false), (90, false), (86, false), (52, false), (54, false), (71, false), (41, false), (57, false), (55, false), (69, false), (63, false)] else
  if i == 3327 then [(70, false), (67, false), (63, false), (48, false)] else
  if i == 3328 then [(67, false), (63, false), (48, false)] else
  if i == 3329 then [(52, false), (88, false), (69, false), (35, false), (90, false), (41, false), (46, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3330 then [(64, false), (72, false), (41, false), (46, false), (71, false), (57, false), (86, false), (49, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLRL (i : Nat) : Clause :=
  if i < 3326 then databaseRLRRRRLRLL i else databaseRLRRRRLRLR i

noncomputable def databaseRLRRRRLRRL (i : Nat) : Clause :=
  if i == 3331 then [(69, false), (52, false), (35, false), (90, false), (41, false), (46, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3332 then [(72, false), (41, false), (46, false), (71, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3333 then [(52, false), (44, false), (46, false), (86, false), (54, false), (48, false)] else
  if i == 3334 then [(40, false), (64, false), (44, false), (46, false), (54, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLRRR (i : Nat) : Clause :=
  if i == 3335 then [(44, false), (46, false), (71, false), (57, false), (86, false), (54, false), (48, false)] else
  if i == 3336 then [(64, false), (75, false), (46, false), (71, false), (57, false), (86, false), (54, false), (48, false)] else
  if i == 3337 then [(46, false), (71, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3338 then [(43, false), (31, false), (15, false), (71, false), (55, false), (57, false), (49, false), (63, false)] else
  if i == 3339 then [(52, false), (71, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRLRR (i : Nat) : Clause :=
  if i < 3335 then databaseRLRRRRLRRL i else databaseRLRRRRLRRR i

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  if i < 3331 then databaseRLRRRRLRL i else databaseRLRRRRLRR i

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  if i < 3322 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRLLL (i : Nat) : Clause :=
  if i == 3340 then [(44, false), (64, false), (39, false), (74, false), (70, false), (71, false), (57, false), (86, false), (54, false), (49, false), (48, false)] else
  if i == 3341 then [(71, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3342 then [(64, false), (70, false), (45, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3343 then [(70, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRLLR (i : Nat) : Clause :=
  if i == 3344 then [(52, false), (55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3345 then [(55, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3346 then [(46, false), (50, false), (44, false), (64, false), (54, false), (48, false)] else
  if i == 3347 then [(70, false), (44, false), (64, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3348 then [(44, false), (64, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRLL (i : Nat) : Clause :=
  if i < 3344 then databaseRLRRRRRLLL i else databaseRLRRRRRLLR i

noncomputable def databaseRLRRRRRLRL (i : Nat) : Clause :=
  if i == 3349 then [(46, false), (71, false), (72, false), (64, false), (57, false), (86, false), (54, false), (49, false), (48, false)] else
  if i == 3350 then [(64, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3351 then [(71, false), (41, false), (39, false), (74, false), (70, false), (72, false), (52, false), (61, false), (86, false), (54, false), (63, false), (56, false)] else
  if i == 3352 then [(70, false), (72, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRLRR (i : Nat) : Clause :=
  if i == 3353 then [(72, false), (57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3354 then [(57, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3355 then [(44, false), (52, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3356 then [(41, false), (43, false), (45, false), (39, false), (59, false), (49, false)] else
  if i == 3357 then [(45, false), (39, false), (74, false), (70, false), (72, false), (66, false), (52, false), (59, false), (54, false), (49, false), (63, false)] else
  []

noncomputable def databaseRLRRRRRLR (i : Nat) : Clause :=
  if i < 3353 then databaseRLRRRRRLRL i else databaseRLRRRRRLRR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  if i < 3349 then databaseRLRRRRRLL i else databaseRLRRRRRLR i

noncomputable def databaseRLRRRRRRLL (i : Nat) : Clause :=
  if i == 3358 then [(47, false), (43, false), (71, false), (70, false), (66, false), (52, false), (86, false), (49, false), (63, false), (56, false)] else
  if i == 3359 then [(70, false), (52, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3360 then [(52, false), (86, false), (54, false), (63, false), (48, false)] else
  if i == 3361 then [(46, false), (76, false), (47, false), (86, false), (49, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRRLR (i : Nat) : Clause :=
  if i == 3362 then [(86, false), (54, false), (63, false), (48, false)] else
  if i == 3363 then [(47, false), (76, false), (50, false), (70, false), (54, false), (63, false), (48, false)] else
  if i == 3364 then [(44, false), (95, false), (69, false), (76, false), (50, false), (74, false), (70, false), (54, false), (48, false)] else
  if i == 3365 then [(76, false), (50, false), (70, false), (54, false), (63, false), (48, false)] else
  if i == 3366 then [(50, false), (70, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRRL (i : Nat) : Clause :=
  if i < 3362 then databaseRLRRRRRRLL i else databaseRLRRRRRRLR i

noncomputable def databaseRLRRRRRRRL (i : Nat) : Clause :=
  if i == 3367 then [(40, false), (70, false), (54, false), (63, false), (48, false)] else
  if i == 3368 then [(52, false), (76, false), (59, false), (66, false), (70, false), (30, false), (54, false), (49, false), (63, false), (56, false)] else
  if i == 3369 then [(70, false), (54, false), (63, false), (48, false)] else
  if i == 3370 then [(72, false), (76, false), (66, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRRRR (i : Nat) : Clause :=
  if i == 3371 then [(38, false), (52, false), (80, false), (66, false), (46, false), (30, false), (54, false)] else
  if i == 3372 then [(52, false), (76, false), (66, false), (54, false), (63, false), (48, false)] else
  if i == 3373 then [(78, false), (76, false), (66, false), (46, false), (30, false), (54, false), (63, false), (56, false)] else
  if i == 3374 then [(74, false), (94, false), (64, false), (44, false), (80, false), (76, false), (46, false), (54, false), (48, false)] else
  if i == 3375 then [(76, false), (66, false), (54, false), (63, false), (48, false)] else
  []

noncomputable def databaseRLRRRRRRR (i : Nat) : Clause :=
  if i < 3371 then databaseRLRRRRRRRL i else databaseRLRRRRRRRR i

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  if i < 3367 then databaseRLRRRRRRL i else databaseRLRRRRRRR i

noncomputable def databaseRLRRRRR (i : Nat) : Clause :=
  if i < 3358 then databaseRLRRRRRL i else databaseRLRRRRRR i

noncomputable def databaseRLRRRR (i : Nat) : Clause :=
  if i < 3340 then databaseRLRRRRL i else databaseRLRRRRR i

noncomputable def databaseRLRRR (i : Nat) : Clause :=
  if i < 3305 then databaseRLRRRL i else databaseRLRRRR i

noncomputable def databaseRLRR (i : Nat) : Clause :=
  if i < 3235 then databaseRLRRL i else databaseRLRRR i

noncomputable def databaseRLR (i : Nat) : Clause :=
  if i < 3094 then databaseRLRL i else databaseRLRR i

noncomputable def databaseRL (i : Nat) : Clause :=
  if i < 2813 then databaseRLL i else databaseRLR i

noncomputable def databaseRRLLLLLLL (i : Nat) : Clause :=
  if i == 3376 then [(42, false), (80, false), (40, false), (66, false), (46, false), (30, false), (54, false), (48, false)] else
  if i == 3377 then [(52, false), (74, false), (66, false), (54, false), (63, false), (48, false)] else
  if i == 3378 then [(64, false), (40, false), (46, false), (54, false), (48, false)] else
  if i == 3379 then [(66, false), (54, false), (63, false), (48, false)] else
  if i == 3380 then [(54, false), (63, false), (48, false)] else
  if i == 3381 then [(50, false), (74, false), (64, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3382 then [(74, false), (64, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3383 then [(66, false), (64, false), (76, false), (46, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLLLRL (i : Nat) : Clause :=
  if i == 3384 then [(64, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3385 then [(42, false), (77, false), (71, false), (50, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3386 then [(42, false), (36, false), (50, false), (52, false), (76, false), (46, false), (62, false), (48, false)] else
  if i == 3387 then [(26, false), (74, false), (36, false), (65, false), (50, false), (52, false), (76, false), (46, false), (62, false), (63, false)] else
  []

noncomputable def databaseRRLLLLLLRR (i : Nat) : Clause :=
  if i == 3388 then [(36, false), (50, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3389 then [(74, false), (80, false), (69, false), (72, false), (50, false), (52, false), (76, false), (63, false), (48, false)] else
  if i == 3390 then [(50, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3391 then [(69, false), (42, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3392 then [(42, false), (76, false), (46, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLLLR (i : Nat) : Clause :=
  if i < 3388 then databaseRRLLLLLLRL i else databaseRRLLLLLLRR i

noncomputable def databaseRRLLLLLL (i : Nat) : Clause :=
  if i < 3384 then databaseRRLLLLLLL i else databaseRRLLLLLLR i

noncomputable def databaseRRLLLLLRLL (i : Nat) : Clause :=
  if i == 3393 then [(47, false), (76, false), (46, false), (63, false), (48, false)] else
  if i == 3394 then [(73, false), (65, false), (61, false), (69, false), (80, false), (66, false), (52, false)] else
  if i == 3395 then [(76, false), (46, false), (63, false), (48, false)] else
  if i == 3396 then [(69, false), (57, false), (52, false), (66, false), (46, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLLRLR (i : Nat) : Clause :=
  if i == 3397 then [(57, false), (52, false), (66, false), (46, false), (63, false), (48, false)] else
  if i == 3398 then [(32, false), (77, false), (47, false), (40, false), (62, false), (48, false)] else
  if i == 3399 then [(55, false), (47, false), (90, false), (71, false), (36, false), (59, false), (52, false), (66, false), (40, false), (63, false), (48, false)] else
  if i == 3400 then [(38, false), (65, false), (47, false), (36, false), (72, false), (52, false), (40, false), (62, false), (56, false)] else
  if i == 3401 then [(47, false), (52, false), (66, false), (46, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLLRL (i : Nat) : Clause :=
  if i < 3397 then databaseRRLLLLLRLL i else databaseRRLLLLLRLR i

noncomputable def databaseRRLLLLLRRL (i : Nat) : Clause :=
  if i == 3402 then [(52, false), (66, false), (46, false), (63, false), (48, false)] else
  if i == 3403 then [(66, false), (46, false), (63, false), (48, false)] else
  if i == 3404 then [(64, false), (46, false), (63, false), (48, false)] else
  if i == 3405 then [(61, false), (65, false), (73, false), (72, false), (69, false), (50, false), (40, false), (49, false), (56, false)] else
  []

noncomputable def databaseRRLLLLLRRR (i : Nat) : Clause :=
  if i == 3406 then [(35, false), (75, false), (55, false), (73, false), (72, false), (50, false), (40, false), (49, false), (63, false), (56, false)] else
  if i == 3407 then [(46, false), (63, false), (48, false)] else
  if i == 3408 then [(72, false), (50, false), (73, false), (55, false), (40, false), (63, false), (48, false)] else
  if i == 3409 then [(81, false), (37, false), (65, false), (73, false), (63, false), (48, false)] else
  if i == 3410 then [(50, false), (73, false), (55, false), (40, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLLRR (i : Nat) : Clause :=
  if i < 3406 then databaseRRLLLLLRRL i else databaseRRLLLLLRRR i

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  if i < 3402 then databaseRRLLLLLRL i else databaseRRLLLLLRR i

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  if i < 3393 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRLL (i : Nat) : Clause :=
  if i == 3411 then [(65, false), (66, false), (55, false), (40, false), (63, false), (48, false)] else
  if i == 3412 then [(73, false), (55, false), (40, false), (63, false), (48, false)] else
  if i == 3413 then [(51, false), (43, false), (55, false), (63, false), (48, false)] else
  if i == 3414 then [(32, false), (52, false), (35, false), (75, false), (65, false), (40, false), (63, false), (48, false)] else
  if i == 3415 then [(85, false), (57, false), (75, false), (65, false), (55, false), (39, false), (70, false), (62, false), (49, false)] else
  if i == 3416 then [(57, false), (69, false), (75, false), (55, false), (40, false), (63, false), (48, false)] else
  if i == 3417 then [(69, false), (75, false), (55, false), (40, false), (63, false), (48, false)] else
  if i == 3418 then [(75, false), (55, false), (40, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRLRL (i : Nat) : Clause :=
  if i == 3419 then [(55, false), (40, false), (63, false), (48, false)] else
  if i == 3420 then [(65, false), (47, false), (41, false), (61, false), (63, false), (48, false)] else
  if i == 3421 then [(45, false), (47, false), (41, false), (40, false), (63, false), (48, false)] else
  if i == 3422 then [(47, false), (41, false), (40, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRLRR (i : Nat) : Clause :=
  if i == 3423 then [(65, false), (57, false), (79, false), (69, false), (61, false), (70, false), (62, false), (63, false)] else
  if i == 3424 then [(66, false), (69, false), (41, false), (61, false), (40, false), (70, false), (62, false), (49, false), (63, false), (56, false)] else
  if i == 3425 then [(51, false), (41, false), (40, false), (63, false), (48, false)] else
  if i == 3426 then [(41, false), (40, false), (63, false), (48, false)] else
  if i == 3427 then [(65, false), (69, false), (40, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRLR (i : Nat) : Clause :=
  if i < 3423 then databaseRRLLLLRLRL i else databaseRRLLLLRLRR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  if i < 3419 then databaseRRLLLLRLL i else databaseRRLLLLRLR i

noncomputable def databaseRRLLLLRRLL (i : Nat) : Clause :=
  if i == 3428 then [(69, false), (40, false), (63, false), (48, false)] else
  if i == 3429 then [(51, false), (40, false), (63, false), (48, false)] else
  if i == 3430 then [(40, false), (63, false), (48, false)] else
  if i == 3431 then [(47, false), (61, false), (75, false), (65, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRRLR (i : Nat) : Clause :=
  if i == 3432 then [(78, false), (52, false), (65, false), (63, false), (48, false)] else
  if i == 3433 then [(66, false), (38, false), (52, false), (61, false), (75, false), (63, false), (48, false)] else
  if i == 3434 then [(61, false), (75, false), (65, false), (63, false), (48, false)] else
  if i == 3435 then [(75, false), (65, false), (63, false), (48, false)] else
  if i == 3436 then [(55, false), (65, false), (63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRRL (i : Nat) : Clause :=
  if i < 3432 then databaseRRLLLLRRLL i else databaseRRLLLLRRLR i

noncomputable def databaseRRLLLLRRRL (i : Nat) : Clause :=
  if i == 3437 then [(65, false), (63, false), (48, false)] else
  if i == 3438 then [(31, false), (41, false), (38, false), (45, false), (61, false), (63, false), (48, false)] else
  if i == 3439 then [(41, false), (38, false), (45, false), (61, false), (63, false), (48, false)] else
  if i == 3440 then [(75, false), (45, false), (51, false), (76, false), (39, false), (74, false), (49, false), (63, false)] else
  []

noncomputable def databaseRRLLLLRRRR (i : Nat) : Clause :=
  if i == 3441 then [(45, false), (61, false), (63, false), (48, false)] else
  if i == 3442 then [(41, false), (61, false), (63, false), (48, false)] else
  if i == 3443 then [(75, false), (69, false), (63, false), (39, false), (49, false), (51, false)] else
  if i == 3444 then [(61, false), (63, false), (48, false)] else
  if i == 3445 then [(63, false), (48, false)] else
  []

noncomputable def databaseRRLLLLRRR (i : Nat) : Clause :=
  if i < 3441 then databaseRRLLLLRRRL i else databaseRRLLLLRRRR i

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  if i < 3437 then databaseRRLLLLRRL i else databaseRRLLLLRRR i

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  if i < 3428 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  if i < 3411 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLLL (i : Nat) : Clause :=
  if i == 3446 then [(47, false), (51, false), (49, false), (48, false)] else
  if i == 3447 then [(70, false), (38, false), (73, false), (76, false), (50, false), (71, false), (69, false), (49, false), (39, false), (48, false)] else
  if i == 3448 then [(54, false), (75, false), (46, false), (38, false), (73, false), (76, false), (64, false), (50, false), (48, false)] else
  if i == 3449 then [(57, false), (76, false), (71, false), (61, false), (51, false), (49, false), (39, false), (48, false)] else
  if i == 3450 then [(59, false), (64, false), (50, false), (69, false), (49, false), (48, false)] else
  if i == 3451 then [(71, false), (119, true), (61, false), (51, false), (49, false), (39, false), (68, true)] else
  if i == 3452 then [(45, false), (61, false), (69, false), (49, false), (39, false), (53, false)] else
  if i == 3453 then [(119, false), (51, false), (49, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLLRL (i : Nat) : Clause :=
  if i == 3454 then [(71, false), (51, false), (49, false), (39, false), (68, true)] else
  if i == 3455 then [(52, false), (40, false), (66, false), (75, false), (59, false), (45, false), (69, false), (48, false)] else
  if i == 3456 then [(51, false), (49, false), (39, false), (68, true)] else
  if i == 3457 then [(45, false), (69, false), (65, false), (49, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLLRR (i : Nat) : Clause :=
  if i == 3458 then [(38, false), (40, false), (66, false), (61, false), (54, false), (59, false), (69, false), (49, false), (39, false), (56, false)] else
  if i == 3459 then [(59, false), (69, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3460 then [(43, false), (37, false), (75, false), (40, false), (62, false), (55, false), (57, false), (65, false), (49, false), (39, false)] else
  if i == 3461 then [(37, false), (69, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3462 then [(73, false), (75, false), (40, false), (57, false), (71, false), (65, false), (49, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLLR (i : Nat) : Clause :=
  if i < 3458 then databaseRRLLLRLLRL i else databaseRRLLLRLLRR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  if i < 3454 then databaseRRLLLRLLL i else databaseRRLLLRLLR i

noncomputable def databaseRRLLLRLRLL (i : Nat) : Clause :=
  if i == 3463 then [(35, false), (31, false), (43, false), (79, false), (75, false), (55, false), (71, false), (69, false), (39, false), (53, false)] else
  if i == 3464 then [(69, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3465 then [(71, false), (75, false), (43, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3466 then [(74, false), (30, false), (72, false), (93, false), (31, false), (81, false), (75, false), (47, false), (65, false), (49, false), (56, false)] else
  []

noncomputable def databaseRRLLLRLRLR (i : Nat) : Clause :=
  if i == 3467 then [(62, false), (93, false), (79, false), (31, false), (81, false), (75, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3468 then [(55, false), (81, false), (75, false), (43, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3469 then [(81, false), (75, false), (43, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3470 then [(75, false), (43, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3471 then [(43, false), (65, false), (49, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLRL (i : Nat) : Clause :=
  if i < 3467 then databaseRRLLLRLRLL i else databaseRRLLLRLRLR i

noncomputable def databaseRRLLLRLRRL (i : Nat) : Clause :=
  if i == 3472 then [(41, false), (73, false), (47, false), (65, false), (49, false), (53, false)] else
  if i == 3473 then [(59, false), (65, false), (49, false), (39, false), (48, false)] else
  if i == 3474 then [(49, false), (39, false), (68, true)] else
  if i == 3475 then [(57, false), (47, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLRRR (i : Nat) : Clause :=
  if i == 3476 then [(42, false), (64, false), (73, false), (66, false), (45, false), (65, false), (75, false), (39, false), (48, false)] else
  if i == 3477 then [(73, false), (47, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3478 then [(74, false), (47, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3479 then [(78, false), (42, false), (66, false), (54, false), (65, false), (75, false), (39, false), (53, false)] else
  if i == 3480 then [(47, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRLRR (i : Nat) : Clause :=
  if i < 3476 then databaseRRLLLRLRRL i else databaseRRLLLRLRRR i

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  if i < 3472 then databaseRRLLLRLRL i else databaseRRLLLRLRR i

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  if i < 3463 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRLL (i : Nat) : Clause :=
  if i == 3481 then [(66, false), (64, false), (38, false), (42, false), (69, false), (65, false), (75, false), (39, false), (48, false)] else
  if i == 3482 then [(54, false), (50, false), (30, false), (85, false), (38, false), (42, false), (65, false), (75, false), (48, false)] else
  if i == 3483 then [(64, false), (38, false), (42, false), (69, false), (65, false), (75, false), (39, false), (48, false)] else
  if i == 3484 then [(50, false), (52, false), (38, false), (65, false), (67, false), (48, false)] else
  if i == 3485 then [(38, false), (42, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3486 then [(66, false), (78, false), (42, false), (65, false), (75, false), (39, false), (48, false)] else
  if i == 3487 then [(62, false), (50, false), (78, false), (42, false), (69, false), (65, false), (75, false), (67, false), (48, false)] else
  if i == 3488 then [(42, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRLRL (i : Nat) : Clause :=
  if i == 3489 then [(54, false), (50, false), (74, false), (69, false), (65, false), (48, false)] else
  if i == 3490 then [(50, false), (78, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3491 then [(78, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3492 then [(66, false), (65, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRLRR (i : Nat) : Clause :=
  if i == 3493 then [(65, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3494 then [(38, false), (83, false), (69, false), (64, false), (74, false), (62, false), (50, false), (48, false)] else
  if i == 3495 then [(76, false), (45, false), (69, false), (64, false), (74, false), (62, false), (50, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3496 then [(69, false), (64, false), (74, false), (62, false), (50, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3497 then [(64, false), (74, false), (62, false), (50, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRLR (i : Nat) : Clause :=
  if i < 3493 then databaseRRLLLRRLRL i else databaseRRLLLRRLRR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  if i < 3489 then databaseRRLLLRRLL i else databaseRRLLLRRLR i

noncomputable def databaseRRLLLRRRLL (i : Nat) : Clause :=
  if i == 3498 then [(52, false), (62, false), (50, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3499 then [(62, false), (50, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3500 then [(57, false), (54, false), (50, false), (51, false), (75, false), (67, false), (48, false)] else
  if i == 3501 then [(50, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRRLR (i : Nat) : Clause :=
  if i == 3502 then [(72, false), (74, false), (64, false), (73, false), (75, false), (48, false)] else
  if i == 3503 then [(45, false), (64, false), (54, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3504 then [(74, false), (55, false), (64, false), (54, false), (73, false), (75, false), (67, false), (48, false)] else
  if i == 3505 then [(64, false), (54, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3506 then [(54, false), (75, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRRL (i : Nat) : Clause :=
  if i < 3502 then databaseRRLLLRRRLL i else databaseRRLLLRRRLR i

noncomputable def databaseRRLLLRRRRL (i : Nat) : Clause :=
  if i == 3507 then [(40, false), (42, false), (52, false), (62, false), (73, false), (51, false), (48, false)] else
  if i == 3508 then [(42, false), (36, false), (71, false), (52, false), (62, false), (33, false), (73, false), (66, false), (51, false), (39, false), (48, false)] else
  if i == 3509 then [(52, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3510 then [(71, false), (44, false), (62, false), (59, false), (66, false), (51, false), (75, false), (67, false), (39, false), (53, false)] else
  []

noncomputable def databaseRRLLLRRRRR (i : Nat) : Clause :=
  if i == 3511 then [(74, false), (75, false), (67, false), (39, false), (48, false)] else
  if i == 3512 then [(75, false), (67, false), (39, false), (48, false)] else
  if i == 3513 then [(80, false), (73, false), (55, false), (66, false), (62, false), (72, false), (67, false), (48, false)] else
  if i == 3514 then [(71, false), (66, false), (62, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3515 then [(64, false), (38, false), (70, false), (74, false), (45, false), (62, false), (72, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLLRRRR (i : Nat) : Clause :=
  if i < 3511 then databaseRRLLLRRRRL i else databaseRRLLLRRRRR i

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  if i < 3507 then databaseRRLLLRRRL i else databaseRRLLLRRRR i

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  if i < 3498 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  if i < 3481 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  if i < 3446 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLLL (i : Nat) : Clause :=
  if i == 3516 then [(70, false), (74, false), (45, false), (66, false), (62, false), (72, false), (67, false), (39, false), (48, false)] else
  if i == 3517 then [(66, false), (62, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3518 then [(62, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3519 then [(50, false), (70, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3520 then [(81, false), (36, false), (66, false), (51, false), (67, false), (39, false), (53, false)] else
  if i == 3521 then [(57, false), (66, false), (54, false), (51, false), (48, false)] else
  if i == 3522 then [(35, false), (61, false), (66, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3523 then [(61, false), (70, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLLRL (i : Nat) : Clause :=
  if i == 3524 then [(70, false), (72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3525 then [(72, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3526 then [(35, false), (66, false), (46, false), (64, false), (59, false), (54, false), (51, false), (41, false), (67, false), (48, false)] else
  if i == 3527 then [(46, false), (23, false), (54, false), (55, false), (51, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLLRR (i : Nat) : Clause :=
  if i == 3528 then [(81, false), (70, false), (54, false), (55, false), (44, false), (67, false), (39, false), (48, false)] else
  if i == 3529 then [(23, false), (54, false), (55, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3530 then [(54, false), (55, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3531 then [(64, false), (70, false), (73, false), (47, false), (62, false), (55, false), (44, false), (51, false), (67, false), (48, false)] else
  if i == 3532 then [(70, false), (73, false), (62, false), (55, false), (44, false), (51, false), (41, false), (67, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLLR (i : Nat) : Clause :=
  if i < 3528 then databaseRRLLRLLLRL i else databaseRRLLRLLLRR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  if i < 3524 then databaseRRLLRLLLL i else databaseRRLLRLLLR i

noncomputable def databaseRRLLRLLRLL (i : Nat) : Clause :=
  if i == 3533 then [(55, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3534 then [(73, false), (62, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3535 then [(45, false), (69, false), (62, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3536 then [(71, false), (62, false), (61, false), (44, false), (51, false), (41, false), (53, false)] else
  []

noncomputable def databaseRRLLRLLRLR (i : Nat) : Clause :=
  if i == 3537 then [(62, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3538 then [(69, false), (74, false), (45, false), (54, false), (70, false), (61, false), (51, false), (48, false)] else
  if i == 3539 then [(45, false), (51, false), (67, false), (39, false), (48, false)] else
  if i == 3540 then [(51, false), (67, false), (39, false), (48, false)] else
  if i == 3541 then [(40, false), (64, false), (43, false), (54, false), (41, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLRL (i : Nat) : Clause :=
  if i < 3537 then databaseRRLLRLLRLL i else databaseRRLLRLLRLR i

noncomputable def databaseRRLLRLLRRL (i : Nat) : Clause :=
  if i == 3542 then [(64, false), (43, false), (61, false), (71, false), (54, false), (65, false), (41, false), (39, false), (48, false)] else
  if i == 3543 then [(70, false), (40, false), (66, false), (52, false), (43, false), (61, false), (41, false), (39, false)] else
  if i == 3544 then [(37, false), (40, false), (52, false), (43, false), (65, false), (41, false), (67, false), (39, false), (53, false)] else
  if i == 3545 then [(43, false), (61, false), (71, false), (54, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLRRR (i : Nat) : Clause :=
  if i == 3546 then [(66, false), (47, false), (61, false), (71, false), (54, false), (65, false), (41, false), (39, false), (48, false)] else
  if i == 3547 then [(61, false), (71, false), (54, false), (67, false), (39, false), (48, false)] else
  if i == 3548 then [(71, false), (54, false), (67, false), (39, false), (48, false)] else
  if i == 3549 then [(55, false), (54, false), (67, false), (39, false), (48, false)] else
  if i == 3550 then [(73, false), (59, false), (54, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLLRR (i : Nat) : Clause :=
  if i < 3546 then databaseRRLLRLLRRL i else databaseRRLLRLLRRR i

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  if i < 3542 then databaseRRLLRLLRL i else databaseRRLLRLLRR i

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  if i < 3533 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRLL (i : Nat) : Clause :=
  if i == 3551 then [(64, false), (43, false), (69, false), (59, false), (45, false), (54, false), (41, false), (39, false), (48, false)] else
  if i == 3552 then [(59, false), (54, false), (67, false), (39, false), (48, false)] else
  if i == 3553 then [(74, false), (86, false), (52, false), (47, false), (45, false), (65, false), (67, false), (39, false), (56, false)] else
  if i == 3554 then [(52, false), (54, false), (67, false), (39, false), (48, false)] else
  if i == 3555 then [(54, false), (67, false), (39, false), (48, false)] else
  if i == 3556 then [(47, false), (74, false), (64, false), (45, false), (67, false), (39, false), (48, false)] else
  if i == 3557 then [(69, false), (62, false), (65, false), (41, false), (48, false)] else
  if i == 3558 then [(64, false), (45, false), (67, false), (39, false), (48, false)] else
  []

noncomputable def databaseRRLLRLRLRL (i : Nat) : Clause :=
  if i == 3559 then [(66, false), (73, false), (42, false), (64, false), (62, false), (65, false), (41, false), (48, false)] else
  if i == 3560 then [(73, false), (42, false), (67, false), (39, false), (48, false)] else
  if i == 3561 then [(42, false), (67, false), (39, false), (48, false)] else
  if i == 3562 then [(39, false), (68, true)] else
  []

noncomputable def databaseRRLLRLRLRR (i : Nat) : Clause :=
  if i == 3563 then [(65, false), (67, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3564 then [(67, false), (46, false), (66, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3565 then [(51, false), (49, false), (46, false), (66, false), (57, false), (48, false)] else
  if i == 3566 then [(46, false), (66, false), (74, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3567 then [(65, false), (38, false), (74, false), (62, false), (41, false), (48, false)] else
  []

noncomputable def databaseRRLLRLRLR (i : Nat) : Clause :=
  if i < 3563 then databaseRRLLRLRLRL i else databaseRRLLRLRLRR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  if i < 3559 then databaseRRLLRLRLL i else databaseRRLLRLRLR i

noncomputable def databaseRRLLRLRRLL (i : Nat) : Clause :=
  if i == 3568 then [(49, false), (51, false), (66, false), (57, false), (41, false), (48, false)] else
  if i == 3569 then [(55, false), (67, false), (91, false), (51, false), (70, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3570 then [(66, false), (74, false), (64, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3571 then [(44, false), (50, false), (64, false), (62, false), (57, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRLRRLR (i : Nat) : Clause :=
  if i == 3572 then [(51, false), (71, false), (73, false), (49, false), (36, false), (72, false), (41, false), (48, false)] else
  if i == 3573 then [(50, false), (64, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3574 then [(72, false), (64, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3575 then [(65, false), (64, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3576 then [(69, false), (51, false), (66, false), (62, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRLRRL (i : Nat) : Clause :=
  if i < 3572 then databaseRRLLRLRRLL i else databaseRRLLRLRRLR i

noncomputable def databaseRRLLRLRRRL (i : Nat) : Clause :=
  if i == 3577 then [(45, false), (47, false), (70, false), (67, false), (51, false), (44, false), (42, false), (66, false), (64, false), (62, false), (41, false), (48, false)] else
  if i == 3578 then [(64, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3579 then [(66, false), (51, false), (62, false), (57, false), (41, false), (68, true)] else
  if i == 3580 then [(51, false), (62, false), (57, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRLRRRR (i : Nat) : Clause :=
  if i == 3581 then [(62, false), (57, false), (41, false), (68, true)] else
  if i == 3582 then [(65, false), (57, false), (41, false), (68, true)] else
  if i == 3583 then [(57, false), (41, false), (68, true)] else
  if i == 3584 then [(78, false), (74, false), (45, false), (70, false), (67, false), (66, false), (56, false)] else
  if i == 3585 then [(64, false), (38, false), (61, false), (47, false), (51, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRLRRR (i : Nat) : Clause :=
  if i < 3581 then databaseRRLLRLRRRL i else databaseRRLLRLRRRR i

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  if i < 3577 then databaseRRLLRLRRL i else databaseRRLLRLRRR i

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  if i < 3568 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  if i < 3551 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLLL (i : Nat) : Clause :=
  if i == 3586 then [(38, false), (61, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3587 then [(61, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3588 then [(78, false), (45, false), (73, false), (55, false), (81, false), (67, false), (66, false), (59, false), (48, false)] else
  if i == 3589 then [(45, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3590 then [(64, false), (89, false), (38, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3591 then [(52, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3592 then [(38, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3593 then [(70, false), (54, false), (34, false), (64, false), (73, false), (81, false), (67, false), (59, false), (48, false)] else
  []

noncomputable def databaseRRLLRRLLRL (i : Nat) : Clause :=
  if i == 3594 then [(34, false), (47, false), (51, false), (41, false), (68, true)] else
  if i == 3595 then [(47, false), (51, false), (41, false), (68, true)] else
  if i == 3596 then [(46, false), (82, false), (73, false), (64, false), (51, false), (41, false), (56, false)] else
  if i == 3597 then [(67, false), (82, false), (73, false), (64, false), (51, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLLRR (i : Nat) : Clause :=
  if i == 3598 then [(49, false), (64, false), (51, false), (41, false), (68, true)] else
  if i == 3599 then [(66, false), (73, false), (64, false), (51, false), (41, false), (68, true)] else
  if i == 3600 then [(70, false), (73, false), (64, false), (51, false), (41, false), (68, true)] else
  if i == 3601 then [(73, false), (64, false), (51, false), (41, false), (68, true)] else
  if i == 3602 then [(46, false), (54, false), (64, false), (51, false), (41, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLLR (i : Nat) : Clause :=
  if i < 3598 then databaseRRLLRRLLRL i else databaseRRLLRRLLRR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  if i < 3594 then databaseRRLLRRLLL i else databaseRRLLRRLLR i

noncomputable def databaseRRLLRRLRLL (i : Nat) : Clause :=
  if i == 3603 then [(54, false), (64, false), (51, false), (41, false), (68, true)] else
  if i == 3604 then [(62, false), (51, false), (41, false), (68, true)] else
  if i == 3605 then [(51, false), (41, false), (68, true)] else
  if i == 3606 then [(41, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLRLR (i : Nat) : Clause :=
  if i == 3607 then [(55, false), (64, false), (69, false), (54, false), (65, false), (68, true)] else
  if i == 3608 then [(61, false), (69, false), (65, false), (68, true)] else
  if i == 3609 then [(69, false), (54, false), (65, false), (68, true)] else
  if i == 3610 then [(55, false), (54, false), (65, false), (68, true)] else
  if i == 3611 then [(74, false), (54, false), (65, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLRL (i : Nat) : Clause :=
  if i < 3607 then databaseRRLLRRLRLL i else databaseRRLLRRLRLR i

noncomputable def databaseRRLLRRLRRL (i : Nat) : Clause :=
  if i == 3612 then [(64, false), (54, false), (65, false), (68, true)] else
  if i == 3613 then [(29, false), (76, false), (54, false), (65, false), (68, true)] else
  if i == 3614 then [(76, false), (54, false), (65, false), (68, true)] else
  if i == 3615 then [(57, false), (87, false), (54, false), (65, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLRRR (i : Nat) : Clause :=
  if i == 3616 then [(70, false), (26, false), (43, false), (59, false), (52, false), (61, false), (48, false)] else
  if i == 3617 then [(87, false), (45, false), (54, false), (65, false), (68, true)] else
  if i == 3618 then [(45, false), (54, false), (65, false), (68, true)] else
  if i == 3619 then [(54, false), (65, false), (68, true)] else
  if i == 3620 then [(61, false), (65, false), (68, true)] else
  []

noncomputable def databaseRRLLRRLRR (i : Nat) : Clause :=
  if i < 3616 then databaseRRLLRRLRRL i else databaseRRLLRRLRRR i

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  if i < 3612 then databaseRRLLRRLRL i else databaseRRLLRRLRR i

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  if i < 3603 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRLLL (i : Nat) : Clause :=
  if i == 3621 then [(66, false), (40, false), (65, false), (68, true)] else
  if i == 3622 then [(32, false), (72, false), (69, false), (40, false), (65, false), (68, true)] else
  if i == 3623 then [(28, false), (31, false), (34, false), (38, false), (84, false), (52, false), (69, false), (50, false), (40, false), (62, false), (48, false)] else
  if i == 3624 then [(31, false), (34, false), (38, false), (84, false), (72, false), (69, false), (50, false), (40, false), (62, false), (48, false)] else
  []

noncomputable def databaseRRLLRRRLLR (i : Nat) : Clause :=
  if i == 3625 then [(85, false), (38, false), (69, false), (65, false), (68, true)] else
  if i == 3626 then [(38, false), (72, false), (69, false), (40, false), (65, false), (68, true)] else
  if i == 3627 then [(82, false), (70, false), (43, false), (78, false), (52, false), (72, false), (69, false), (62, false), (56, false)] else
  if i == 3628 then [(18, false), (27, false), (74, false), (70, false), (71, false), (35, false), (84, false), (49, false), (52, false), (69, false), (40, false), (55, false), (57, false), (62, false)] else
  if i == 3629 then [(98, false), (34, false), (70, false), (43, false), (35, false), (78, false), (84, false), (52, false), (40, false), (55, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRLL (i : Nat) : Clause :=
  if i < 3625 then databaseRRLLRRRLLL i else databaseRRLLRRRLLR i

noncomputable def databaseRRLLRRRLRL (i : Nat) : Clause :=
  if i == 3630 then [(72, false), (69, false), (40, false), (65, false), (68, true)] else
  if i == 3631 then [(69, false), (40, false), (65, false), (68, true)] else
  if i == 3632 then [(82, false), (78, false), (70, false), (74, false), (52, false), (72, false), (84, false), (40, false), (55, false), (57, false), (62, false), (56, false)] else
  if i == 3633 then [(40, false), (65, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRLRR (i : Nat) : Clause :=
  if i == 3634 then [(74, false), (65, false), (68, true)] else
  if i == 3635 then [(72, false), (87, false), (38, false), (21, false), (42, false), (55, false), (57, false)] else
  if i == 3636 then [(65, false), (68, true)] else
  if i == 3637 then [(57, false), (55, false), (42, false), (38, false), (68, true)] else
  if i == 3638 then [(54, false), (69, false), (59, false), (55, false), (42, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRLR (i : Nat) : Clause :=
  if i < 3634 then databaseRRLLRRRLRL i else databaseRRLLRRRLRR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  if i < 3630 then databaseRRLLRRRLL i else databaseRRLLRRRLR i

noncomputable def databaseRRLLRRRRLL (i : Nat) : Clause :=
  if i == 3639 then [(69, false), (44, false), (59, false), (55, false), (42, false), (68, true)] else
  if i == 3640 then [(44, false), (59, false), (55, false), (42, false), (68, true)] else
  if i == 3641 then [(62, false), (47, false), (55, false), (42, false), (38, false), (68, true)] else
  if i == 3642 then [(47, false), (55, false), (42, false), (38, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRRLR (i : Nat) : Clause :=
  if i == 3643 then [(55, false), (42, false), (38, false), (68, true)] else
  if i == 3644 then [(69, false), (42, false), (38, false), (68, true)] else
  if i == 3645 then [(50, false), (57, false), (47, false), (68, true)] else
  if i == 3646 then [(57, false), (42, false), (38, false), (68, true)] else
  if i == 3647 then [(42, false), (38, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRRL (i : Nat) : Clause :=
  if i < 3643 then databaseRRLLRRRRLL i else databaseRRLLRRRRLR i

noncomputable def databaseRRLLRRRRRL (i : Nat) : Clause :=
  if i == 3648 then [(61, false), (66, false), (59, false), (67, false), (68, true)] else
  if i == 3649 then [(59, false), (47, false), (38, false), (68, true)] else
  if i == 3650 then [(47, false), (38, false), (68, true)] else
  if i == 3651 then [(61, false), (66, false), (69, false), (68, true)] else
  []

noncomputable def databaseRRLLRRRRRR (i : Nat) : Clause :=
  if i == 3652 then [(66, false), (57, false), (69, false), (68, true)] else
  if i == 3653 then [(55, false), (72, false), (57, false), (68, true)] else
  if i == 3654 then [(57, false), (38, false), (68, true)] else
  if i == 3655 then [(61, false), (38, false), (68, true)] else
  if i == 3656 then [(54, false), (55, false), (59, false), (69, false), (74, false), (48, false)] else
  []

noncomputable def databaseRRLLRRRRR (i : Nat) : Clause :=
  if i < 3652 then databaseRRLLRRRRRL i else databaseRRLLRRRRRR i

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  if i < 3648 then databaseRRLLRRRRL i else databaseRRLLRRRRR i

noncomputable def databaseRRLLRRR (i : Nat) : Clause :=
  if i < 3639 then databaseRRLLRRRL i else databaseRRLLRRRR i

noncomputable def databaseRRLLRR (i : Nat) : Clause :=
  if i < 3621 then databaseRRLLRRL i else databaseRRLLRRR i

noncomputable def databaseRRLLR (i : Nat) : Clause :=
  if i < 3586 then databaseRRLLRL i else databaseRRLLRR i

noncomputable def databaseRRLL (i : Nat) : Clause :=
  if i < 3516 then databaseRRLLL i else databaseRRLLR i

noncomputable def databaseRRLRLLLLL (i : Nat) : Clause :=
  if i == 3657 then [(64, false), (38, false), (68, true)] else
  if i == 3658 then [(38, false), (68, true)] else
  if i == 3659 then [(69, false), (59, false), (62, false), (68, true)] else
  if i == 3660 then [(59, false), (62, false), (68, true)] else
  if i == 3661 then [(47, false), (62, false), (68, true)] else
  if i == 3662 then [(79, false), (67, false), (62, false), (68, true)] else
  if i == 3663 then [(40, false), (67, false), (62, false), (68, true)] else
  if i == 3664 then [(67, false), (62, false), (68, true)] else
  []

noncomputable def databaseRRLRLLLLRL (i : Nat) : Clause :=
  if i == 3665 then [(62, false), (68, true)] else
  if i == 3666 then [(50, false), (49, false), (69, false), (68, true)] else
  if i == 3667 then [(49, false), (69, false), (68, true)] else
  if i == 3668 then [(66, false), (69, false), (68, true)] else
  []

noncomputable def databaseRRLRLLLLRR (i : Nat) : Clause :=
  if i == 3669 then [(69, false), (68, true)] else
  if i == 3670 then [(50, false), (68, true)] else
  if i == 3671 then [(68, true)] else
  if i == 3672 then [(56, false), (53, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3673 then [(64, false), (60, false), (53, false), (49, false), (55, false), (54, false), (59, false)] else
  []

noncomputable def databaseRRLRLLLLR (i : Nat) : Clause :=
  if i < 3669 then databaseRRLRLLLLRL i else databaseRRLRLLLLRR i

noncomputable def databaseRRLRLLLL (i : Nat) : Clause :=
  if i < 3665 then databaseRRLRLLLLL i else databaseRRLRLLLLR i

noncomputable def databaseRRLRLLLRLL (i : Nat) : Clause :=
  if i == 3674 then [(47, false), (65, false), (52, false), (60, false), (53, false), (49, false), (55, false), (59, false), (66, false)] else
  if i == 3675 then [(46, false), (53, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3676 then [(71, false), (70, false), (69, false), (65, false), (53, false), (49, false), (54, false), (59, false)] else
  if i == 3677 then [(53, false), (49, false), (66, false), (55, false), (54, false), (59, false)] else
  []

noncomputable def databaseRRLRLLLRLR (i : Nat) : Clause :=
  if i == 3678 then [(44, false), (52, false), (45, false), (70, false), (65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3679 then [(52, false), (45, false), (70, false), (65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3680 then [(64, false), (70, false), (49, false), (54, false), (59, false), (66, false)] else
  if i == 3681 then [(72, false), (71, false), (52, false), (70, false), (63, false), (49, false), (55, false), (54, false), (66, false)] else
  if i == 3682 then [(70, false), (65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLLRL (i : Nat) : Clause :=
  if i < 3678 then databaseRRLRLLLRLL i else databaseRRLRLLLRLR i

noncomputable def databaseRRLRLLLRRL (i : Nat) : Clause :=
  if i == 3683 then [(44, false), (65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3684 then [(60, false), (42, false), (71, false), (73, false), (72, false), (46, false), (63, false), (49, false), (54, false), (66, false)] else
  if i == 3685 then [(42, false), (36, false), (71, false), (73, false), (72, false), (46, false), (63, false), (49, false), (54, false), (66, false)] else
  if i == 3686 then [(52, false), (65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLLRRR (i : Nat) : Clause :=
  if i == 3687 then [(65, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3688 then [(72, false), (70, false), (69, false), (63, false), (49, false), (66, false)] else
  if i == 3689 then [(45, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3690 then [(70, false), (49, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3691 then [(44, false), (36, false), (73, false), (46, false), (71, false), (69, false), (51, false), (49, false), (54, false), (59, false)] else
  []

noncomputable def databaseRRLRLLLRR (i : Nat) : Clause :=
  if i < 3687 then databaseRRLRLLLRRL i else databaseRRLRLLLRRR i

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  if i < 3683 then databaseRRLRLLLRL i else databaseRRLRLLLRR i

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  if i < 3674 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRLL (i : Nat) : Clause :=
  if i == 3692 then [(49, false), (55, false), (66, false), (59, false), (54, false)] else
  if i == 3693 then [(75, false), (42, false), (64, false), (53, false), (51, false), (72, false), (46, false), (67, false), (59, false)] else
  if i == 3694 then [(33, false), (41, false), (64, false), (51, false), (69, false), (72, false), (46, false), (67, false), (54, false), (59, false)] else
  if i == 3695 then [(69, false), (72, false), (46, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3696 then [(64, false), (72, false), (46, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3697 then [(51, false), (52, false), (67, false), (55, false), (54, false), (59, false)] else
  if i == 3698 then [(53, false), (52, false), (47, false), (72, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3699 then [(72, false), (46, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRLRL (i : Nat) : Clause :=
  if i == 3700 then [(45, false), (47, false), (52, false), (44, false), (46, false), (59, false), (66, false)] else
  if i == 3701 then [(52, false), (46, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3702 then [(47, false), (46, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3703 then [(73, false), (53, false), (64, false), (44, false), (46, false), (67, false), (55, false), (54, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRLRR (i : Nat) : Clause :=
  if i == 3704 then [(46, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3705 then [(53, false), (52, false), (65, false), (47, false), (70, false), (55, false), (54, false), (59, false)] else
  if i == 3706 then [(60, false), (45, false), (65, false), (43, false), (44, false), (70, false), (67, false), (55, false), (54, false), (66, false)] else
  if i == 3707 then [(43, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3708 then [(52, false), (73, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRLR (i : Nat) : Clause :=
  if i < 3704 then databaseRRLRLLRLRL i else databaseRRLRLLRLRR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  if i < 3700 then databaseRRLRLLRLL i else databaseRRLRLLRLR i

noncomputable def databaseRRLRLLRRLL (i : Nat) : Clause :=
  if i == 3709 then [(82, false), (78, false), (40, false), (70, false), (54, false), (66, false)] else
  if i == 3710 then [(78, false), (41, false), (56, false), (71, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3711 then [(34, false), (38, false), (56, false), (40, false), (64, false), (44, false), (54, false)] else
  if i == 3712 then [(41, false), (56, false), (71, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRRLR (i : Nat) : Clause :=
  if i == 3713 then [(82, false), (75, false), (56, false), (53, false), (40, false), (64, false), (73, false), (44, false), (70, false), (55, false), (54, false)] else
  if i == 3714 then [(56, false), (71, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3715 then [(34, false), (71, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3716 then [(71, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3717 then [(82, false), (44, false), (55, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRRL (i : Nat) : Clause :=
  if i < 3713 then databaseRRLRLLRRLL i else databaseRRLRLLRRLR i

noncomputable def databaseRRLRLLRRRL (i : Nat) : Clause :=
  if i == 3718 then [(60, false), (37, false), (42, false), (34, false), (45, false), (40, false), (51, false), (73, false), (44, false), (47, false), (67, false), (54, false), (66, false)] else
  if i == 3719 then [(44, false), (55, false), (54, false), (59, false), (66, false)] else
  if i == 3720 then [(55, false), (54, false), (66, false), (59, false)] else
  if i == 3721 then [(47, false), (78, false), (43, false), (72, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRRRR (i : Nat) : Clause :=
  if i == 3722 then [(51, false), (21, false), (69, false), (43, false), (72, false), (56, false), (41, false), (61, false), (59, false), (66, false)] else
  if i == 3723 then [(78, false), (43, false), (72, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3724 then [(69, false), (43, false), (72, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3725 then [(43, false), (72, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3726 then [(76, false), (73, false), (72, false), (56, false), (61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLLRRR (i : Nat) : Clause :=
  if i < 3722 then databaseRRLRLLRRRL i else databaseRRLRLLRRRR i

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  if i < 3718 then databaseRRLRLLRRL i else databaseRRLRLLRRR i

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  if i < 3709 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  if i < 3692 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLLL (i : Nat) : Clause :=
  if i == 3727 then [(64, false), (69, false), (72, false), (56, false), (41, false), (54, false), (59, false), (66, false)] else
  if i == 3728 then [(72, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3729 then [(73, false), (69, false), (52, false), (44, false), (56, false), (54, false), (59, false), (66, false)] else
  if i == 3730 then [(40, false), (77, false), (65, false), (86, false), (43, false), (52, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3731 then [(65, false), (69, false), (52, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3732 then [(69, false), (52, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3733 then [(52, false), (56, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3734 then [(56, false), (82, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLLRL (i : Nat) : Clause :=
  if i == 3735 then [(43, false), (51, false), (64, false), (44, false), (60, false), (41, false), (61, false), (54, false), (59, false)] else
  if i == 3736 then [(74, false), (64, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3737 then [(30, false), (47, false), (42, false), (64, false), (44, false), (41, false), (54, false), (66, false)] else
  if i == 3738 then [(106, false), (86, false), (76, false), (42, false), (46, false), (64, false), (61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLLRR (i : Nat) : Clause :=
  if i == 3739 then [(32, false), (10, false), (37, false), (85, false), (86, false), (47, false), (45, false), (42, false), (46, false), (73, false), (64, false), (44, false), (60, false), (82, false), (61, false), (54, false)] else
  if i == 3740 then [(47, false), (45, false), (64, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3741 then [(84, false), (88, false), (86, false), (83, false), (46, false), (51, false), (41, false), (82, false)] else
  if i == 3742 then [(86, false), (69, false), (64, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3743 then [(32, false), (63, false), (98, false), (30, false), (38, false), (45, false), (42, false), (51, false), (64, false), (44, false), (60, false), (82, false), (61, false), (54, false), (59, false)] else
  []

noncomputable def databaseRRLRLRLLR (i : Nat) : Clause :=
  if i < 3739 then databaseRRLRLRLLRL i else databaseRRLRLRLLRR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  if i < 3735 then databaseRRLRLRLLL i else databaseRRLRLRLLR i

noncomputable def databaseRRLRLRLRLL (i : Nat) : Clause :=
  if i == 3744 then [(45, false), (64, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3745 then [(30, false), (37, false), (85, false), (35, false), (42, false), (67, false), (64, false), (44, false), (41, false), (61, false), (54, false), (66, false)] else
  if i == 3746 then [(64, false), (44, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3747 then [(44, false), (82, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLRLR (i : Nat) : Clause :=
  if i == 3748 then [(65, false), (67, false), (71, false), (61, false), (59, false), (66, false)] else
  if i == 3749 then [(64, false), (69, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3750 then [(69, false), (82, false), (54, false), (59, false), (66, false)] else
  if i == 3751 then [(82, false), (54, false), (59, false), (66, false)] else
  if i == 3752 then [(60, false), (52, false), (47, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLRL (i : Nat) : Clause :=
  if i < 3748 then databaseRRLRLRLRLL i else databaseRRLRLRLRLR i

noncomputable def databaseRRLRLRLRRL (i : Nat) : Clause :=
  if i == 3753 then [(52, false), (47, false), (54, false), (59, false), (66, false)] else
  if i == 3754 then [(56, false), (47, false), (54, false), (59, false), (66, false)] else
  if i == 3755 then [(47, false), (54, false), (59, false), (66, false)] else
  if i == 3756 then [(76, false), (64, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLRRR (i : Nat) : Clause :=
  if i == 3757 then [(64, false), (54, false), (59, false), (66, false)] else
  if i == 3758 then [(80, false), (46, false), (53, false), (38, false), (40, false), (54, false), (59, false), (66, false)] else
  if i == 3759 then [(72, false), (40, false), (60, false), (54, false), (59, false), (66, false)] else
  if i == 3760 then [(40, false), (60, false), (54, false), (59, false), (66, false)] else
  if i == 3761 then [(60, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRLRR (i : Nat) : Clause :=
  if i < 3757 then databaseRRLRLRLRRL i else databaseRRLRLRLRRR i

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  if i < 3753 then databaseRRLRLRLRL i else databaseRRLRLRLRR i

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  if i < 3744 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRLLL (i : Nat) : Clause :=
  if i == 3762 then [(49, false), (53, false), (69, false), (61, false), (45, false)] else
  if i == 3763 then [(76, false), (54, false), (59, false), (66, false)] else
  if i == 3764 then [(45, false), (53, false), (54, false), (59, false), (66, false)] else
  if i == 3765 then [(53, false), (54, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRLLR (i : Nat) : Clause :=
  if i == 3766 then [(39, false), (78, false), (49, false), (65, false), (52, false), (69, false), (34, false), (61, false), (59, false)] else
  if i == 3767 then [(77, false), (49, false), (65, false), (63, false), (40, false), (56, false), (52, false), (69, false), (61, false)] else
  if i == 3768 then [(65, false), (54, false), (59, false), (66, false)] else
  if i == 3769 then [(54, false), (59, false), (66, false)] else
  if i == 3770 then [(56, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRLL (i : Nat) : Clause :=
  if i < 3766 then databaseRRLRLRRLLL i else databaseRRLRLRRLLR i

noncomputable def databaseRRLRLRRLRL (i : Nat) : Clause :=
  if i == 3771 then [(69, false), (37, false), (70, false), (82, false), (53, false), (60, false), (51, false), (61, false), (62, false), (66, false)] else
  if i == 3772 then [(49, false), (47, false), (70, false), (43, false), (82, false), (53, false), (60, false), (51, false), (52, false), (62, false), (66, false)] else
  if i == 3773 then [(70, false), (43, false), (82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3774 then [(67, false), (47, false), (43, false), (82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRLRR (i : Nat) : Clause :=
  if i == 3775 then [(47, false), (43, false), (82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3776 then [(49, false), (43, false), (82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3777 then [(43, false), (82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3778 then [(82, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3779 then [(41, false), (71, false), (73, false), (49, false), (53, false), (51, false), (61, false), (59, false)] else
  []

noncomputable def databaseRRLRLRRLR (i : Nat) : Clause :=
  if i < 3775 then databaseRRLRLRRLRL i else databaseRRLRLRRLRR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  if i < 3771 then databaseRRLRLRRLL i else databaseRRLRLRRLR i

noncomputable def databaseRRLRLRRRLL (i : Nat) : Clause :=
  if i == 3780 then [(73, false), (49, false), (46, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3781 then [(49, false), (46, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3782 then [(43, false), (46, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3783 then [(46, false), (51, false), (52, false), (61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRRLR (i : Nat) : Clause :=
  if i == 3784 then [(51, false), (52, false), (61, false), (59, false), (66, false)] else
  if i == 3785 then [(70, false), (78, false), (43, false), (45, false), (60, false), (65, false), (52, false), (62, false), (66, false)] else
  if i == 3786 then [(44, false), (46, false), (43, false), (53, false), (45, false), (60, false), (52, false)] else
  if i == 3787 then [(52, false), (61, false), (59, false), (66, false)] else
  if i == 3788 then [(61, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRRL (i : Nat) : Clause :=
  if i < 3784 then databaseRRLRLRRRLL i else databaseRRLRLRRRLR i

noncomputable def databaseRRLRLRRRRL (i : Nat) : Clause :=
  if i == 3789 then [(63, false), (83, false), (79, false), (72, false), (69, false), (51, false), (59, false), (66, false)] else
  if i == 3790 then [(20, false), (79, false), (72, false), (43, false), (42, false), (40, false), (64, false), (51, false), (46, false), (59, false), (66, false)] else
  if i == 3791 then [(53, false), (71, false), (79, false), (40, false), (80, false), (62, false), (66, false)] else
  if i == 3792 then [(72, false), (43, false), (64, false), (56, false), (46, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRLRRRRR (i : Nat) : Clause :=
  if i == 3793 then [(43, false), (64, false), (56, false), (46, false), (59, false), (66, false)] else
  if i == 3794 then [(64, false), (56, false), (46, false), (59, false), (66, false)] else
  if i == 3795 then [(80, false), (40, false), (56, false), (46, false), (59, false), (66, false)] else
  if i == 3796 then [(43, false), (75, false), (52, false), (51, false), (46, false), (55, false), (59, false)] else
  if i == 3797 then [(28, false), (32, false), (36, false), (40, false), (52, false), (46, false), (62, false)] else
  []

noncomputable def databaseRRLRLRRRR (i : Nat) : Clause :=
  if i < 3793 then databaseRRLRLRRRRL i else databaseRRLRLRRRRR i

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  if i < 3789 then databaseRRLRLRRRL i else databaseRRLRLRRRR i

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  if i < 3780 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  if i < 3762 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  if i < 3727 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLLL (i : Nat) : Clause :=
  if i == 3798 then [(40, false), (56, false), (46, false), (59, false), (66, false)] else
  if i == 3799 then [(56, false), (46, false), (59, false), (66, false)] else
  if i == 3800 then [(80, false), (76, false), (46, false), (59, false), (66, false)] else
  if i == 3801 then [(67, false), (76, false), (46, false), (59, false), (66, false)] else
  if i == 3802 then [(76, false), (46, false), (59, false), (66, false)] else
  if i == 3803 then [(73, false), (74, false), (46, false), (59, false), (66, false)] else
  if i == 3804 then [(74, false), (46, false), (59, false), (66, false)] else
  if i == 3805 then [(45, false), (46, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLLRL (i : Nat) : Clause :=
  if i == 3806 then [(43, false), (51, false), (42, false), (52, false), (60, false), (46, false), (55, false), (59, false)] else
  if i == 3807 then [(46, false), (59, false), (66, false)] else
  if i == 3808 then [(73, false), (60, false), (59, false), (66, false)] else
  if i == 3809 then [(51, false), (42, false), (60, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLLRR (i : Nat) : Clause :=
  if i == 3810 then [(65, false), (60, false), (59, false), (66, false)] else
  if i == 3811 then [(60, false), (59, false), (66, false)] else
  if i == 3812 then [(75, false), (36, false), (69, false), (71, false), (59, false), (66, false)] else
  if i == 3813 then [(63, false), (41, false), (74, false), (49, false), (69, false), (43, false), (56, false), (52, false), (70, false), (55, false), (59, false)] else
  if i == 3814 then [(74, false), (43, false), (71, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLLR (i : Nat) : Clause :=
  if i < 3810 then databaseRRLRRLLLRL i else databaseRRLRRLLLRR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  if i < 3806 then databaseRRLRRLLLL i else databaseRRLRRLLLR i

noncomputable def databaseRRLRRLLRLL (i : Nat) : Clause :=
  if i == 3815 then [(43, false), (71, false), (59, false), (66, false)] else
  if i == 3816 then [(20, false), (44, false), (36, false), (56, false), (52, false)] else
  if i == 3817 then [(69, false), (49, false), (71, false), (59, false), (66, false)] else
  if i == 3818 then [(49, false), (71, false), (59, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLRLR (i : Nat) : Clause :=
  if i == 3819 then [(44, false), (71, false), (59, false), (66, false)] else
  if i == 3820 then [(71, false), (59, false), (66, false)] else
  if i == 3821 then [(72, false), (59, false), (66, false)] else
  if i == 3822 then [(88, false), (59, false), (66, false)] else
  if i == 3823 then [(59, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLRL (i : Nat) : Clause :=
  if i < 3819 then databaseRRLRRLLRLL i else databaseRRLRRLLRLR i

noncomputable def databaseRRLRRLLRRL (i : Nat) : Clause :=
  if i == 3824 then [(42, false), (55, false), (49, false), (28, false), (52, false), (70, false), (62, false), (56, false)] else
  if i == 3825 then [(45, false), (39, false), (33, false), (96, false), (36, false), (38, false), (69, false), (28, false), (62, false), (57, false)] else
  if i == 3826 then [(55, false), (69, false), (28, false), (43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3827 then [(71, false), (61, false), (49, false), (70, false), (62, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRLLRRR (i : Nat) : Clause :=
  if i == 3828 then [(69, false), (28, false), (43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3829 then [(47, false), (43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3830 then [(74, false), (55, false), (71, false), (88, false), (49, false), (43, false), (52, false), (62, false), (56, false), (57, false)] else
  if i == 3831 then [(71, false), (43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3832 then [(53, false), (55, false), (45, false), (49, false), (69, false), (43, false), (57, false)] else
  []

noncomputable def databaseRRLRRLLRR (i : Nat) : Clause :=
  if i < 3828 then databaseRRLRRLLRRL i else databaseRRLRRLLRRR i

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  if i < 3824 then databaseRRLRRLLRL i else databaseRRLRRLLRR i

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  if i < 3815 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRLL (i : Nat) : Clause :=
  if i == 3833 then [(63, false), (43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3834 then [(43, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3835 then [(53, false), (49, false), (45, false), (73, false), (57, false)] else
  if i == 3836 then [(49, false), (45, false), (70, false), (62, false), (56, false), (66, false)] else
  if i == 3837 then [(67, false), (70, false), (62, false), (66, false)] else
  if i == 3838 then [(47, false), (55, false), (71, false), (49, false), (52, false), (70, false), (62, false), (56, false), (57, false)] else
  if i == 3839 then [(53, false), (44, false), (55, false), (71, false), (49, false), (73, false), (62, false), (57, false)] else
  if i == 3840 then [(70, false), (62, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRLRLRL (i : Nat) : Clause :=
  if i == 3841 then [(36, false), (55, false), (51, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3842 then [(73, false), (37, false), (55, false), (51, false), (63, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3843 then [(63, false), (71, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3844 then [(43, false), (55, false), (71, false), (49, false), (62, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRLRLRR (i : Nat) : Clause :=
  if i == 3845 then [(55, false), (71, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3846 then [(71, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3847 then [(73, false), (52, false), (63, false), (65, false), (61, false), (49, false), (46, false), (56, false), (57, false)] else
  if i == 3848 then [(61, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3849 then [(65, false), (63, false), (55, false), (45, false), (49, false), (46, false), (62, false), (66, false)] else
  []

noncomputable def databaseRRLRRLRLR (i : Nat) : Clause :=
  if i < 3845 then databaseRRLRRLRLRL i else databaseRRLRRLRLRR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  if i < 3841 then databaseRRLRRLRLL i else databaseRRLRRLRLR i

noncomputable def databaseRRLRRLRRLL (i : Nat) : Clause :=
  if i == 3850 then [(63, false), (49, false), (62, false), (56, false), (66, false)] else
  if i == 3851 then [(49, false), (62, false), (56, false), (66, false)] else
  if i == 3852 then [(65, false), (67, false), (62, false), (66, false)] else
  if i == 3853 then [(74, false), (43, false), (52, false), (62, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRLRRLR (i : Nat) : Clause :=
  if i == 3854 then [(71, false), (52, false), (53, false), (62, false), (56, false), (66, false)] else
  if i == 3855 then [(43, false), (45, false), (52, false), (62, false), (56, false), (66, false)] else
  if i == 3856 then [(36, false), (73, false), (52, false), (55, false), (62, false), (56, false), (66, false)] else
  if i == 3857 then [(52, false), (53, false), (55, false), (62, false), (56, false), (66, false)] else
  if i == 3858 then [(44, false), (40, false), (80, false), (53, false), (51, false), (46, false), (62, false), (56, false)] else
  []

noncomputable def databaseRRLRRLRRL (i : Nat) : Clause :=
  if i < 3854 then databaseRRLRRLRRLL i else databaseRRLRRLRRLR i

noncomputable def databaseRRLRRLRRRL (i : Nat) : Clause :=
  if i == 3859 then [(53, false), (55, false), (62, false), (56, false), (66, false)] else
  if i == 3860 then [(72, false), (55, false), (62, false), (56, false), (66, false)] else
  if i == 3861 then [(80, false), (55, false), (62, false), (56, false), (66, false)] else
  if i == 3862 then [(55, false), (62, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRLRRRR (i : Nat) : Clause :=
  if i == 3863 then [(62, false), (56, false), (66, false)] else
  if i == 3864 then [(36, false), (67, false), (46, false), (51, false), (56, false), (66, false)] else
  if i == 3865 then [(75, false), (67, false), (63, false), (55, false), (46, false), (51, false), (54, false), (57, false)] else
  if i == 3866 then [(47, false), (88, false), (67, false), (63, false), (55, false), (46, false), (51, false), (54, false), (66, false)] else
  if i == 3867 then [(79, false), (71, false), (88, false), (41, false), (80, false), (63, false), (55, false), (46, false), (56, false), (57, false)] else
  []

noncomputable def databaseRRLRRLRRR (i : Nat) : Clause :=
  if i < 3863 then databaseRRLRRLRRRL i else databaseRRLRRLRRRR i

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  if i < 3859 then databaseRRLRRLRRL i else databaseRRLRRLRRR i

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  if i < 3850 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  if i < 3833 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLLL (i : Nat) : Clause :=
  if i == 3868 then [(72, false), (90, false), (96, false), (88, false), (80, false), (63, false), (46, false), (54, false), (56, false), (57, false)] else
  if i == 3869 then [(67, false), (46, false), (51, false), (56, false), (66, false)] else
  if i == 3870 then [(39, false), (44, false), (49, false), (55, false), (46, false), (51, false), (54, false), (56, false), (57, false)] else
  if i == 3871 then [(80, false), (83, false), (44, false), (49, false), (55, false), (46, false), (56, false), (66, false)] else
  if i == 3872 then [(44, false), (46, false), (51, false), (56, false), (66, false)] else
  if i == 3873 then [(36, false), (46, false), (51, false), (56, false), (66, false)] else
  if i == 3874 then [(71, false), (47, false), (75, false), (73, false), (52, false), (72, false), (63, false), (55, false), (57, false)] else
  if i == 3875 then [(75, false), (40, false), (52, false), (80, false), (72, false), (49, false), (55, false), (46, false), (51, false), (54, false), (56, false), (57, false)] else
  []

noncomputable def databaseRRLRRRLLRL (i : Nat) : Clause :=
  if i == 3876 then [(35, false), (41, false), (52, false), (80, false), (49, false), (63, false), (46, false), (56, false), (57, false)] else
  if i == 3877 then [(52, false), (46, false), (51, false), (56, false), (66, false)] else
  if i == 3878 then [(46, false), (51, false), (56, false), (66, false)] else
  if i == 3879 then [(80, false), (64, false), (70, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLLRR (i : Nat) : Clause :=
  if i == 3880 then [(40, false), (82, false), (64, false), (70, false), (56, false), (66, false)] else
  if i == 3881 then [(74, false), (82, false), (64, false), (51, false), (56, false), (66, false)] else
  if i == 3882 then [(82, false), (49, false), (64, false), (51, false), (56, false), (66, false)] else
  if i == 3883 then [(49, false), (64, false), (51, false), (56, false), (66, false)] else
  if i == 3884 then [(61, false), (42, false), (64, false), (51, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLLR (i : Nat) : Clause :=
  if i < 3880 then databaseRRLRRRLLRL i else databaseRRLRRRLLRR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  if i < 3876 then databaseRRLRRRLLL i else databaseRRLRRRLLR i

noncomputable def databaseRRLRRRLRLL (i : Nat) : Clause :=
  if i == 3885 then [(55, false), (64, false), (51, false), (56, false), (66, false)] else
  if i == 3886 then [(64, false), (51, false), (56, false), (66, false)] else
  if i == 3887 then [(63, false), (37, false), (47, false), (45, false), (70, false), (51, false), (56, false), (57, false)] else
  if i == 3888 then [(47, false), (38, false), (82, false), (61, false), (44, false), (51, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLRLR (i : Nat) : Clause :=
  if i == 3889 then [(69, false), (45, false), (61, false), (70, false), (51, false), (66, false)] else
  if i == 3890 then [(53, false), (74, false), (61, false), (44, false), (51, false), (56, false), (66, false)] else
  if i == 3891 then [(74, false), (61, false), (44, false), (51, false), (56, false), (66, false)] else
  if i == 3892 then [(61, false), (44, false), (51, false), (56, false), (66, false)] else
  if i == 3893 then [(77, false), (55, false), (44, false), (70, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLRL (i : Nat) : Clause :=
  if i < 3889 then databaseRRLRRRLRLL i else databaseRRLRRRLRLR i

noncomputable def databaseRRLRRRLRRL (i : Nat) : Clause :=
  if i == 3894 then [(44, false), (51, false), (56, false), (66, false)] else
  if i == 3895 then [(41, false), (29, false), (35, false), (80, false), (47, false), (67, false), (54, false)] else
  if i == 3896 then [(90, false), (75, false), (80, false), (79, false), (47, false), (63, false), (70, false), (57, false)] else
  if i == 3897 then [(63, false), (51, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLRRR (i : Nat) : Clause :=
  if i == 3898 then [(51, false), (56, false), (66, false)] else
  if i == 3899 then [(53, false), (70, false), (47, false), (56, false), (66, false)] else
  if i == 3900 then [(49, false), (70, false), (47, false), (56, false), (66, false)] else
  if i == 3901 then [(74, false), (70, false), (47, false), (56, false), (66, false)] else
  if i == 3902 then [(34, false), (78, false), (70, false), (47, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRLRR (i : Nat) : Clause :=
  if i < 3898 then databaseRRLRRRLRRL i else databaseRRLRRRLRRR i

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  if i < 3894 then databaseRRLRRRLRL i else databaseRRLRRRLRR i

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  if i < 3885 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRLLL (i : Nat) : Clause :=
  if i == 3903 then [(78, false), (70, false), (47, false), (56, false), (66, false)] else
  if i == 3904 then [(76, false), (87, false), (42, false), (52, false), (63, false), (70, false), (47, false), (65, false), (54, false), (56, false), (57, false)] else
  if i == 3905 then [(70, false), (47, false), (56, false), (66, false)] else
  if i == 3906 then [(79, false), (42, false), (40, false), (63, false), (47, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRLLR (i : Nat) : Clause :=
  if i == 3907 then [(42, false), (40, false), (63, false), (47, false), (56, false), (66, false)] else
  if i == 3908 then [(49, false), (14, false), (90, false), (33, false), (55, false), (40, false), (46, false), (65, false), (57, false)] else
  if i == 3909 then [(40, false), (63, false), (47, false), (56, false), (66, false)] else
  if i == 3910 then [(63, false), (47, false), (56, false), (66, false)] else
  if i == 3911 then [(47, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRLL (i : Nat) : Clause :=
  if i < 3907 then databaseRRLRRRRLLL i else databaseRRLRRRRLLR i

noncomputable def databaseRRLRRRRLRL (i : Nat) : Clause :=
  if i == 3912 then [(53, false), (69, false), (65, false), (54, false), (56, false), (57, false)] else
  if i == 3913 then [(46, false), (76, false), (56, false), (66, false)] else
  if i == 3914 then [(80, false), (52, false), (70, false), (56, false), (66, false)] else
  if i == 3915 then [(52, false), (76, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRLRR (i : Nat) : Clause :=
  if i == 3916 then [(76, false), (56, false), (66, false)] else
  if i == 3917 then [(70, false), (64, false), (56, false), (66, false)] else
  if i == 3918 then [(44, false), (64, false), (56, false), (66, false)] else
  if i == 3919 then [(64, false), (56, false), (66, false)] else
  if i == 3920 then [(72, false), (56, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRLR (i : Nat) : Clause :=
  if i < 3916 then databaseRRLRRRRLRL i else databaseRRLRRRRLRR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  if i < 3912 then databaseRRLRRRRLL i else databaseRRLRRRRLR i

noncomputable def databaseRRLRRRRRLL (i : Nat) : Clause :=
  if i == 3921 then [(46, false), (44, false), (52, false), (40, false), (49, false), (69, false), (65, false), (54, false), (56, false), (57, false)] else
  if i == 3922 then [(56, false), (66, false)] else
  if i == 3923 then [(45, false), (92, false), (51, false), (47, false), (62, false), (63, false), (49, false), (40, false), (57, false)] else
  if i == 3924 then [(63, false), (49, false), (70, false), (44, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRRLR (i : Nat) : Clause :=
  if i == 3925 then [(51, false), (47, false), (53, false), (49, false), (80, false), (40, false), (44, false), (57, false)] else
  if i == 3926 then [(47, false), (49, false), (70, false), (44, false), (52, false), (66, false)] else
  if i == 3927 then [(65, false), (69, false), (53, false), (49, false), (70, false), (80, false), (44, false), (66, false)] else
  if i == 3928 then [(82, false), (54, false), (71, false), (49, false), (70, false), (40, false), (66, false)] else
  if i == 3929 then [(49, false), (70, false), (44, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRRL (i : Nat) : Clause :=
  if i < 3925 then databaseRRLRRRRRLL i else databaseRRLRRRRRLR i

noncomputable def databaseRRLRRRRRRL (i : Nat) : Clause :=
  if i == 3930 then [(70, false), (44, false), (52, false), (66, false)] else
  if i == 3931 then [(67, false), (46, false), (40, false), (44, false), (66, false)] else
  if i == 3932 then [(39, false), (69, false), (53, false), (54, false), (49, false), (46, false), (80, false), (40, false), (44, false), (60, false)] else
  if i == 3933 then [(51, false), (41, false), (77, false), (69, false), (71, false), (53, false), (49, false), (57, false)] else
  []

noncomputable def databaseRRLRRRRRRR (i : Nat) : Clause :=
  if i == 3934 then [(69, false), (54, false), (73, false), (46, false), (80, false), (40, false), (44, false), (66, false)] else
  if i == 3935 then [(54, false), (44, false), (52, false), (66, false)] else
  if i == 3936 then [(53, false), (62, false), (73, false), (49, false), (80, false), (44, false), (57, false)] else
  if i == 3937 then [(45, false), (74, false), (44, false), (52, false), (66, false)] else
  if i == 3938 then [(74, false), (44, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRLRRRRRR (i : Nat) : Clause :=
  if i < 3934 then databaseRRLRRRRRRL i else databaseRRLRRRRRRR i

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  if i < 3930 then databaseRRLRRRRRL i else databaseRRLRRRRRR i

noncomputable def databaseRRLRRRR (i : Nat) : Clause :=
  if i < 3921 then databaseRRLRRRRL i else databaseRRLRRRRR i

noncomputable def databaseRRLRRR (i : Nat) : Clause :=
  if i < 3903 then databaseRRLRRRL i else databaseRRLRRRR i

noncomputable def databaseRRLRR (i : Nat) : Clause :=
  if i < 3868 then databaseRRLRRL i else databaseRRLRRR i

noncomputable def databaseRRLR (i : Nat) : Clause :=
  if i < 3798 then databaseRRLRL i else databaseRRLRR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  if i < 3657 then databaseRRLL i else databaseRRLR i

noncomputable def databaseRRRLLLLLL (i : Nat) : Clause :=
  if i == 3939 then [(44, false), (52, false), (66, false)] else
  if i == 3940 then [(63, false), (40, false), (62, false), (80, false), (52, false), (66, false)] else
  if i == 3941 then [(74, false), (40, false), (62, false), (80, false), (52, false), (66, false)] else
  if i == 3942 then [(71, false), (38, false), (53, false), (49, false), (62, false), (80, false), (60, false)] else
  if i == 3943 then [(40, false), (62, false), (80, false), (52, false), (66, false)] else
  if i == 3944 then [(62, false), (80, false), (52, false), (66, false)] else
  if i == 3945 then [(45, false), (49, false), (80, false), (52, false), (66, false)] else
  if i == 3946 then [(70, false), (71, false), (80, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLLRL (i : Nat) : Clause :=
  if i == 3947 then [(51, false), (75, false), (42, false), (33, false), (54, false), (52, false), (66, false)] else
  if i == 3948 then [(65, false), (49, false), (80, false), (52, false), (66, false)] else
  if i == 3949 then [(49, false), (80, false), (52, false), (66, false)] else
  if i == 3950 then [(74, false), (67, false), (53, false), (72, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLLRR (i : Nat) : Clause :=
  if i == 3951 then [(70, false), (61, false), (80, false), (52, false), (66, false)] else
  if i == 3952 then [(47, false), (61, false), (42, false), (67, false), (92, false), (54, false), (80, false), (72, false), (52, false), (60, false)] else
  if i == 3953 then [(51, false), (80, false), (52, false), (66, false)] else
  if i == 3954 then [(80, false), (52, false), (66, false)] else
  if i == 3955 then [(55, false), (47, false), (67, false), (42, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLLR (i : Nat) : Clause :=
  if i < 3951 then databaseRRRLLLLLRL i else databaseRRRLLLLLRR i

noncomputable def databaseRRRLLLLL (i : Nat) : Clause :=
  if i < 3947 then databaseRRRLLLLLL i else databaseRRRLLLLLR i

noncomputable def databaseRRRLLLLRLL (i : Nat) : Clause :=
  if i == 3956 then [(70, false), (76, false), (61, false), (79, false), (67, false), (52, false)] else
  if i == 3957 then [(47, false), (67, false), (42, false), (52, false), (66, false)] else
  if i == 3958 then [(67, false), (42, false), (52, false), (66, false)] else
  if i == 3959 then [(69, false), (46, false), (61, false), (42, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLRLR (i : Nat) : Clause :=
  if i == 3960 then [(46, false), (61, false), (42, false), (52, false), (66, false)] else
  if i == 3961 then [(47, false), (61, false), (42, false), (52, false), (66, false)] else
  if i == 3962 then [(61, false), (42, false), (52, false), (66, false)] else
  if i == 3963 then [(70, false), (69, false), (55, false), (49, false), (72, false), (66, false)] else
  if i == 3964 then [(69, false), (42, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLRL (i : Nat) : Clause :=
  if i < 3960 then databaseRRRLLLLRLL i else databaseRRRLLLLRLR i

noncomputable def databaseRRRLLLLRRL (i : Nat) : Clause :=
  if i == 3965 then [(46, false), (65, false), (79, false), (55, false), (49, false), (52, false), (57, false)] else
  if i == 3966 then [(42, false), (52, false), (66, false)] else
  if i == 3967 then [(65, false), (73, false), (49, false), (55, false), (74, false), (72, false), (57, false)] else
  if i == 3968 then [(75, false), (62, false), (51, false), (73, false), (49, false), (46, false), (74, false), (36, false), (72, false), (52, false)] else
  []

noncomputable def databaseRRRLLLLRRR (i : Nat) : Clause :=
  if i == 3969 then [(55, false), (52, false), (66, false)] else
  if i == 3970 then [(41, false), (51, false), (49, false), (61, false), (46, false), (74, false), (36, false), (72, false), (52, false), (57, false)] else
  if i == 3971 then [(53, false), (76, false), (75, false), (49, false), (52, false), (66, false)] else
  if i == 3972 then [(43, false), (51, false), (49, false), (52, false), (66, false)] else
  if i == 3973 then [(51, false), (49, false), (52, false), (66, false)] else
  []

noncomputable def databaseRRRLLLLRR (i : Nat) : Clause :=
  if i < 3969 then databaseRRRLLLLRRL i else databaseRRRLLLLRRR i

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  if i < 3965 then databaseRRRLLLLRL i else databaseRRRLLLLRR i

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  if i < 3956 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRLL (i : Nat) : Clause :=
  if i == 3974 then [(49, false), (52, false), (66, false)] else
  if i == 3975 then [(52, false), (66, false)] else
  if i == 3976 then [(43, false), (45, false), (55, false), (75, false), (47, false), (51, false), (67, false), (57, false)] else
  if i == 3977 then [(73, false), (74, false), (67, false), (66, false)] else
  if i == 3978 then [(74, false), (67, false), (66, false)] else
  if i == 3979 then [(55, false), (43, false), (67, false), (66, false)] else
  if i == 3980 then [(47, false), (44, false), (43, false), (67, false), (66, false)] else
  if i == 3981 then [(44, false), (43, false), (67, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRLRL (i : Nat) : Clause :=
  if i == 3982 then [(43, false), (67, false), (66, false)] else
  if i == 3983 then [(72, false), (67, false), (66, false)] else
  if i == 3984 then [(69, false), (41, false), (67, false), (66, false)] else
  if i == 3985 then [(61, false), (41, false), (67, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRLRR (i : Nat) : Clause :=
  if i == 3986 then [(41, false), (67, false), (66, false)] else
  if i == 3987 then [(67, false), (66, false)] else
  if i == 3988 then [(42, false), (55, false), (75, false), (66, false)] else
  if i == 3989 then [(38, false), (31, false), (30, false), (74, false), (46, false), (66, false)] else
  if i == 3990 then [(44, false), (74, false), (46, false), (55, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRLR (i : Nat) : Clause :=
  if i < 3986 then databaseRRRLLLRLRL i else databaseRRRLLLRLRR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  if i < 3982 then databaseRRRLLLRLL i else databaseRRRLLLRLR i

noncomputable def databaseRRRLLLRRLL (i : Nat) : Clause :=
  if i == 3991 then [(55, false), (75, false), (66, false)] else
  if i == 3992 then [(74, false), (46, false), (75, false), (66, false)] else
  if i == 3993 then [(46, false), (75, false), (66, false)] else
  if i == 3994 then [(75, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRRLR (i : Nat) : Clause :=
  if i == 3995 then [(69, false), (77, false), (41, false), (71, false), (57, false), (53, false), (49, false)] else
  if i == 3996 then [(34, false), (42, false), (44, false), (66, false)] else
  if i == 3997 then [(42, false), (70, false), (66, false)] else
  if i == 3998 then [(70, false), (66, false)] else
  if i == 3999 then [(78, false), (74, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRRL (i : Nat) : Clause :=
  if i < 3995 then databaseRRRLLLRRLL i else databaseRRRLLLRRLR i

noncomputable def databaseRRRLLLRRRL (i : Nat) : Clause :=
  if i == 4000 then [(61, false), (31, false), (66, false)] else
  if i == 4001 then [(31, false), (74, false), (66, false)] else
  if i == 4002 then [(55, false), (74, false), (66, false)] else
  if i == 4003 then [(74, false), (66, false)] else
  []

noncomputable def databaseRRRLLLRRRR (i : Nat) : Clause :=
  if i == 4004 then [(61, false), (66, false)] else
  if i == 4005 then [(37, false), (66, false)] else
  if i == 4006 then [(66, false)] else
  if i == 4007 then [(50, true)] else
  if i == 4008 then [(54, false), (40, false), (56, false), (55, false), (80, false), (45, false), (26, false), (81, false), (64, false), (57, false)] else
  []

noncomputable def databaseRRRLLLRRR (i : Nat) : Clause :=
  if i < 4004 then databaseRRRLLLRRRL i else databaseRRRLLLRRRR i

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  if i < 4000 then databaseRRRLLLRRL i else databaseRRRLLLRRR i

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  if i < 3991 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  if i < 3974 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLLL (i : Nat) : Clause :=
  if i == 4009 then [(55, false), (79, false), (46, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4010 then [(79, false), (46, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4011 then [(43, false), (61, false), (46, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4012 then [(61, false), (46, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4013 then [(46, false), (64, false), (49, false), (65, false), (57, false)] else
  if i == 4014 then [(76, false), (80, false), (56, false), (64, false)] else
  if i == 4015 then [(62, false), (43, false), (56, false), (55, false), (70, false), (64, false), (57, false)] else
  if i == 4016 then [(43, false), (56, false), (55, false), (70, false), (64, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLLRL (i : Nat) : Clause :=
  if i == 4017 then [(54, false), (55, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4018 then [(55, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4019 then [(72, false), (74, false), (39, false), (56, false), (54, false), (61, false), (70, false), (64, false), (65, false), (57, false)] else
  if i == 4020 then [(56, false), (64, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLLRR (i : Nat) : Clause :=
  if i == 4021 then [(41, false), (44, false), (64, false), (65, false), (57, false), (49, false)] else
  if i == 4022 then [(75, false), (60, false), (63, false), (61, false), (70, false), (64, false), (65, false), (57, false)] else
  if i == 4023 then [(64, false), (65, false), (49, false), (57, false)] else
  if i == 4024 then [(80, false), (72, false), (60, false), (43, false), (70, false), (52, false), (65, false)] else
  if i == 4025 then [(72, false), (60, false), (83, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLLR (i : Nat) : Clause :=
  if i < 4021 then databaseRRRLLRLLRL i else databaseRRRLLRLLRR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  if i < 4017 then databaseRRRLLRLLL i else databaseRRRLLRLLR i

noncomputable def databaseRRRLLRLRLL (i : Nat) : Clause :=
  if i == 4026 then [(60, false), (83, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4027 then [(44, false), (83, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4028 then [(53, false), (55, false), (72, false), (56, false), (41, false), (70, false), (52, false), (57, false), (49, false)] else
  if i == 4029 then [(55, false), (72, false), (56, false), (41, false), (70, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLRLR (i : Nat) : Clause :=
  if i == 4030 then [(41, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4031 then [(61, false), (72, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4032 then [(71, false), (63, false), (56, false), (55, false), (72, false), (70, false), (49, false)] else
  if i == 4033 then [(63, false), (56, false), (55, false), (72, false), (70, false), (49, false)] else
  if i == 4034 then [(72, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLRL (i : Nat) : Clause :=
  if i < 4030 then databaseRRRLLRLRLL i else databaseRRRLLRLRLR i

noncomputable def databaseRRRLLRLRRL (i : Nat) : Clause :=
  if i == 4035 then [(69, false), (82, false), (74, false), (39, false), (63, false), (54, false), (56, false), (75, false), (43, false), (70, false), (52, false), (65, false), (57, false)] else
  if i == 4036 then [(55, false), (43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4037 then [(43, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4038 then [(60, false), (70, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLRRR (i : Nat) : Clause :=
  if i == 4039 then [(62, false), (56, false), (35, false), (73, false), (70, false), (52, false), (57, false), (49, false)] else
  if i == 4040 then [(53, false), (70, false), (65, false), (57, false), (49, false)] else
  if i == 4041 then [(61, false), (54, false), (75, false), (73, false), (65, false), (57, false)] else
  if i == 4042 then [(96, false), (82, false), (44, false), (39, false), (74, false), (63, false), (54, false), (35, false), (73, false), (70, false), (52, false), (57, false)] else
  if i == 4043 then [(70, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRLRR (i : Nat) : Clause :=
  if i < 4039 then databaseRRRLLRLRRL i else databaseRRRLLRLRRR i

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  if i < 4035 then databaseRRRLLRLRL i else databaseRRRLLRLRR i

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  if i < 4026 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRLL (i : Nat) : Clause :=
  if i == 4044 then [(74, false), (44, false), (63, false), (96, false), (71, false), (37, false), (92, false), (35, false), (54, false), (52, false), (65, false), (49, false)] else
  if i == 4045 then [(44, false), (63, false), (73, false), (54, false), (65, false), (57, false), (49, false)] else
  if i == 4046 then [(63, false), (73, false), (54, false), (65, false), (57, false), (49, false)] else
  if i == 4047 then [(72, false), (73, false), (54, false), (65, false), (57, false), (49, false)] else
  if i == 4048 then [(73, false), (54, false), (65, false), (57, false), (49, false)] else
  if i == 4049 then [(54, false), (65, false), (57, false), (49, false)] else
  if i == 4050 then [(61, false), (44, false), (65, false), (57, false), (49, false)] else
  if i == 4051 then [(44, false), (65, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRRLRL (i : Nat) : Clause :=
  if i == 4052 then [(55, false), (73, false), (65, false), (57, false), (49, false)] else
  if i == 4053 then [(73, false), (65, false), (57, false), (49, false)] else
  if i == 4054 then [(35, false), (65, false), (57, false), (49, false)] else
  if i == 4055 then [(80, false), (85, false), (92, false), (63, false), (76, false), (72, false), (62, false), (52, false), (65, false)] else
  []

noncomputable def databaseRRRLLRRLRR (i : Nat) : Clause :=
  if i == 4056 then [(37, false), (63, false), (76, false), (61, false), (43, false), (72, false), (62, false), (46, false), (52, false), (65, false), (57, false)] else
  if i == 4057 then [(36, false), (85, false), (65, false), (57, false), (49, false)] else
  if i == 4058 then [(80, false), (26, false), (76, false), (72, false), (62, false), (52, false)] else
  if i == 4059 then [(65, false), (57, false), (49, false)] else
  if i == 4060 then [(72, false), (76, false), (41, false), (71, false), (69, false), (42, false), (36, false), (62, false), (52, false), (51, false)] else
  []

noncomputable def databaseRRRLLRRLR (i : Nat) : Clause :=
  if i < 4056 then databaseRRRLLRRLRL i else databaseRRRLLRRLRR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  if i < 4052 then databaseRRRLLRRLL i else databaseRRRLLRRLR i

noncomputable def databaseRRRLLRRRLL (i : Nat) : Clause :=
  if i == 4061 then [(44, false), (36, false), (62, false), (52, false)] else
  if i == 4062 then [(42, false), (36, false), (62, false), (52, false), (57, false), (49, false)] else
  if i == 4063 then [(46, false), (40, false), (74, false), (36, false), (62, false), (52, false), (51, false), (49, false)] else
  if i == 4064 then [(40, false), (36, false), (62, false), (52, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRRRLR (i : Nat) : Clause :=
  if i == 4065 then [(36, false), (62, false), (52, false), (57, false), (49, false)] else
  if i == 4066 then [(76, false), (74, false), (62, false), (52, false), (57, false), (49, false)] else
  if i == 4067 then [(74, false), (62, false), (52, false), (57, false), (49, false)] else
  if i == 4068 then [(46, false), (40, false), (69, false), (42, false), (62, false), (52, false), (51, false), (49, false)] else
  if i == 4069 then [(40, false), (69, false), (42, false), (80, false), (62, false), (52, false), (51, false), (49, false)] else
  []

noncomputable def databaseRRRLLRRRL (i : Nat) : Clause :=
  if i < 4065 then databaseRRRLLRRRLL i else databaseRRRLLRRRLR i

noncomputable def databaseRRRLLRRRRL (i : Nat) : Clause :=
  if i == 4070 then [(56, false), (76, false), (80, false), (62, false)] else
  if i == 4071 then [(69, false), (42, false), (49, false), (80, false), (62, false), (52, false), (51, false)] else
  if i == 4072 then [(62, false), (52, false), (57, false), (49, false)] else
  if i == 4073 then [(69, false), (42, false), (52, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRRRRR (i : Nat) : Clause :=
  if i == 4074 then [(42, false), (80, false), (52, false), (57, false), (49, false)] else
  if i == 4075 then [(41, false), (78, false), (46, false), (47, false), (80, false), (52, false), (57, false), (49, false)] else
  if i == 4076 then [(78, false), (46, false), (47, false), (80, false), (52, false), (57, false), (49, false)] else
  if i == 4077 then [(75, false), (46, false), (47, false), (80, false), (52, false), (57, false), (49, false)] else
  if i == 4078 then [(46, false), (47, false), (80, false), (52, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLLRRRR (i : Nat) : Clause :=
  if i < 4074 then databaseRRRLLRRRRL i else databaseRRRLLRRRRR i

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  if i < 4070 then databaseRRRLLRRRL i else databaseRRRLLRRRR i

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  if i < 4061 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  if i < 4044 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  if i < 4009 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLLL (i : Nat) : Clause :=
  if i == 4079 then [(47, false), (80, false), (52, false), (57, false), (49, false)] else
  if i == 4080 then [(80, false), (52, false), (57, false), (49, false)] else
  if i == 4081 then [(69, false), (52, false), (57, false), (49, false)] else
  if i == 4082 then [(41, false), (52, false), (57, false), (49, false)] else
  if i == 4083 then [(90, false), (86, false), (92, false), (11, false), (88, false), (96, false), (44, false), (73, false), (55, false), (56, false), (63, false)] else
  if i == 4084 then [(26, false), (92, false), (88, false), (40, false), (96, false), (46, false), (36, false), (56, false), (54, false)] else
  if i == 4085 then [(71, false), (73, false), (46, false), (77, false), (75, false), (47, false), (36, false), (56, false), (54, false), (63, false), (52, false), (57, false)] else
  if i == 4086 then [(30, false), (103, false), (22, false), (81, false), (74, false), (37, false), (44, false), (73, false), (46, false), (55, false), (36, false), (54, false), (63, false), (51, false), (57, false)] else
  []

noncomputable def databaseRRRLRLLLRL (i : Nat) : Clause :=
  if i == 4087 then [(92, false), (90, false), (52, false), (57, false), (49, false)] else
  if i == 4088 then [(90, false), (52, false), (57, false), (49, false)] else
  if i == 4089 then [(52, false), (57, false), (49, false)] else
  if i == 4090 then [(55, false), (63, false), (54, false), (46, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLLRR (i : Nat) : Clause :=
  if i == 4091 then [(63, false), (54, false), (46, false), (57, false), (49, false)] else
  if i == 4092 then [(54, false), (46, false), (57, false), (49, false)] else
  if i == 4093 then [(60, false), (53, false), (46, false), (57, false), (49, false)] else
  if i == 4094 then [(53, false), (46, false), (57, false), (49, false)] else
  if i == 4095 then [(71, false), (56, false), (46, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLLR (i : Nat) : Clause :=
  if i < 4091 then databaseRRRLRLLLRL i else databaseRRRLRLLLRR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  if i < 4087 then databaseRRRLRLLLL i else databaseRRRLRLLLR i

noncomputable def databaseRRRLRLLRLL (i : Nat) : Clause :=
  if i == 4096 then [(56, false), (46, false), (57, false), (49, false)] else
  if i == 4097 then [(45, false), (46, false), (57, false), (49, false)] else
  if i == 4098 then [(46, false), (57, false), (49, false)] else
  if i == 4099 then [(79, false), (60, false), (55, false), (34, false), (71, false), (63, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLRLR (i : Nat) : Clause :=
  if i == 4100 then [(60, false), (55, false), (34, false), (71, false), (63, false), (57, false), (49, false)] else
  if i == 4101 then [(55, false), (34, false), (71, false), (63, false), (57, false), (49, false)] else
  if i == 4102 then [(56, false), (34, false), (73, false), (71, false), (63, false), (70, false), (49, false)] else
  if i == 4103 then [(34, false), (71, false), (63, false), (57, false), (49, false)] else
  if i == 4104 then [(71, false), (63, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLRL (i : Nat) : Clause :=
  if i < 4100 then databaseRRRLRLLRLL i else databaseRRRLRLLRLR i

noncomputable def databaseRRRLRLLRRL (i : Nat) : Clause :=
  if i == 4105 then [(82, false), (76, false), (60, false), (73, false), (63, false), (70, false), (64, false)] else
  if i == 4106 then [(63, false), (57, false), (49, false)] else
  if i == 4107 then [(79, false), (60, false), (34, false), (57, false), (49, false)] else
  if i == 4108 then [(60, false), (34, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLRRR (i : Nat) : Clause :=
  if i == 4109 then [(37, false), (34, false), (57, false), (49, false)] else
  if i == 4110 then [(34, false), (57, false), (49, false)] else
  if i == 4111 then [(31, false), (91, false), (57, false), (49, false)] else
  if i == 4112 then [(74, false), (56, false), (73, false), (38, false), (71, false), (70, false), (64, false)] else
  if i == 4113 then [(44, false), (40, false), (57, false), (49, false)] else
  []

noncomputable def databaseRRRLRLLRR (i : Nat) : Clause :=
  if i < 4109 then databaseRRRLRLLRRL i else databaseRRRLRLLRRR i

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  if i < 4105 then databaseRRRLRLLRL i else databaseRRRLRLLRR i

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  if i < 4096 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRLL (i : Nat) : Clause :=
  if i == 4114 then [(40, false), (57, false), (49, false)] else
  if i == 4115 then [(57, false), (49, false)] else
  if i == 4116 then [(51, false), (91, false), (31, false), (73, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4117 then [(73, false), (70, false), (76, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4118 then [(65, false), (70, false), (76, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4119 then [(41, false), (51, false), (43, false), (61, false), (71, false), (49, false)] else
  if i == 4120 then [(53, false), (62, false), (75, false), (51, false), (76, false), (82, false), (71, false), (49, false)] else
  if i == 4121 then [(70, false), (76, false), (82, false), (61, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRLRL (i : Nat) : Clause :=
  if i == 4122 then [(75, false), (51, false), (76, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4123 then [(51, false), (76, false), (49, false), (82, false), (61, false), (71, false)] else
  if i == 4124 then [(76, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4125 then [(54, false), (82, false), (61, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRLRR (i : Nat) : Clause :=
  if i == 4126 then [(41, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4127 then [(72, false), (84, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4128 then [(44, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4129 then [(53, false), (82, false), (61, false), (71, false), (49, false)] else
  if i == 4130 then [(82, false), (61, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRLR (i : Nat) : Clause :=
  if i < 4126 then databaseRRRLRLRLRL i else databaseRRRLRLRLRR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  if i < 4122 then databaseRRRLRLRLL i else databaseRRRLRLRLR i

noncomputable def databaseRRRLRLRRLL (i : Nat) : Clause :=
  if i == 4131 then [(63, false), (62, false), (75, false), (61, false), (71, false), (49, false)] else
  if i == 4132 then [(42, false), (78, false), (30, false), (64, false), (53, false), (62, false), (75, false), (34, false), (71, false), (59, false)] else
  if i == 4133 then [(78, false), (77, false), (64, false), (53, false), (62, false), (75, false), (34, false), (71, false), (59, false)] else
  if i == 4134 then [(77, false), (64, false), (53, false), (62, false), (75, false), (34, false), (71, false), (59, false)] else
  []

noncomputable def databaseRRRLRLRRLR (i : Nat) : Clause :=
  if i == 4135 then [(36, false), (62, false), (75, false), (61, false), (71, false), (49, false)] else
  if i == 4136 then [(62, false), (75, false), (61, false), (71, false), (49, false)] else
  if i == 4137 then [(53, false), (75, false), (61, false), (71, false), (49, false)] else
  if i == 4138 then [(39, false), (36, false), (63, false), (52, false), (69, false), (75, false), (34, false), (61, false), (49, false)] else
  if i == 4139 then [(43, false), (63, false), (52, false), (69, false), (75, false), (34, false), (61, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRRL (i : Nat) : Clause :=
  if i < 4135 then databaseRRRLRLRRLL i else databaseRRRLRLRRLR i

noncomputable def databaseRRRLRLRRRL (i : Nat) : Clause :=
  if i == 4140 then [(75, false), (61, false), (71, false), (49, false)] else
  if i == 4141 then [(70, false), (69, false), (52, false), (63, false), (61, false), (71, false), (49, false)] else
  if i == 4142 then [(73, false), (46, false), (69, false), (52, false), (61, false), (71, false), (49, false)] else
  if i == 4143 then [(69, false), (52, false), (63, false), (61, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRRRR (i : Nat) : Clause :=
  if i == 4144 then [(43, false), (46, false), (47, false), (52, false), (61, false), (71, false), (49, false)] else
  if i == 4145 then [(76, false), (46, false), (52, false), (61, false), (71, false), (49, false)] else
  if i == 4146 then [(46, false), (47, false), (52, false), (61, false), (71, false), (49, false)] else
  if i == 4147 then [(52, false), (63, false), (61, false), (71, false), (49, false)] else
  if i == 4148 then [(54, false), (40, false), (64, false), (61, false), (49, false)] else
  []

noncomputable def databaseRRRLRLRRR (i : Nat) : Clause :=
  if i < 4144 then databaseRRRLRLRRRL i else databaseRRRLRLRRRR i

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  if i < 4140 then databaseRRRLRLRRL i else databaseRRRLRLRRR i

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  if i < 4131 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  if i < 4114 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLLL (i : Nat) : Clause :=
  if i == 4149 then [(40, false), (64, false), (61, false), (71, false), (49, false)] else
  if i == 4150 then [(62, false), (70, false), (63, false), (61, false), (71, false), (49, false)] else
  if i == 4151 then [(70, false), (63, false), (61, false), (71, false), (49, false)] else
  if i == 4152 then [(63, false), (61, false), (71, false), (49, false)] else
  if i == 4153 then [(46, false), (54, false), (61, false), (71, false), (49, false)] else
  if i == 4154 then [(47, false), (53, false), (41, false), (61, false), (71, false), (59, false)] else
  if i == 4155 then [(51, false), (61, false), (71, false), (49, false)] else
  if i == 4156 then [(61, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLLRL (i : Nat) : Clause :=
  if i == 4157 then [(65, false), (53, false), (71, false), (49, false)] else
  if i == 4158 then [(39, false), (46, false), (51, false), (53, false), (55, false), (49, false)] else
  if i == 4159 then [(46, false), (53, false), (71, false), (49, false)] else
  if i == 4160 then [(77, false), (53, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLLRR (i : Nat) : Clause :=
  if i == 4161 then [(53, false), (71, false), (49, false)] else
  if i == 4162 then [(39, false), (62, false), (51, false), (71, false), (49, false)] else
  if i == 4163 then [(56, false), (43, false), (77, false), (62, false), (69, false), (63, false), (49, false)] else
  if i == 4164 then [(40, false), (62, false), (51, false), (71, false), (49, false)] else
  if i == 4165 then [(62, false), (51, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLLR (i : Nat) : Clause :=
  if i < 4161 then databaseRRRLRRLLRL i else databaseRRRLRRLLRR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  if i < 4157 then databaseRRRLRRLLL i else databaseRRRLRRLLR i

noncomputable def databaseRRRLRRLRLL (i : Nat) : Clause :=
  if i == 4166 then [(60, false), (51, false), (71, false), (49, false)] else
  if i == 4167 then [(75, false), (51, false), (71, false), (49, false)] else
  if i == 4168 then [(51, false), (71, false), (49, false)] else
  if i == 4169 then [(41, false), (69, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLRLR (i : Nat) : Clause :=
  if i == 4170 then [(39, false), (69, false), (71, false), (49, false)] else
  if i == 4171 then [(69, false), (71, false), (49, false)] else
  if i == 4172 then [(70, false), (71, false), (49, false)] else
  if i == 4173 then [(60, false), (84, false), (52, false), (78, false), (33, false), (30, false), (47, false), (54, false), (71, false)] else
  if i == 4174 then [(52, false), (71, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLRL (i : Nat) : Clause :=
  if i < 4170 then databaseRRRLRRLRLL i else databaseRRRLRRLRLR i

noncomputable def databaseRRRLRRLRRL (i : Nat) : Clause :=
  if i == 4175 then [(46, false), (54, false), (49, false), (37, false), (55, false), (47, false), (71, false), (65, false)] else
  if i == 4176 then [(71, false), (49, false)] else
  if i == 4177 then [(81, false), (73, false), (63, false), (65, false), (55, false), (54, false), (49, false)] else
  if i == 4178 then [(61, false), (46, false), (47, false), (54, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLRRR (i : Nat) : Clause :=
  if i == 4179 then [(53, false), (41, false), (55, false), (47, false), (49, false)] else
  if i == 4180 then [(41, false), (55, false), (47, false), (54, false), (49, false)] else
  if i == 4181 then [(63, false), (46, false), (47, false), (54, false), (49, false)] else
  if i == 4182 then [(46, false), (47, false), (54, false), (49, false)] else
  if i == 4183 then [(53, false), (55, false), (70, false), (47, false), (49, false)] else
  []

noncomputable def databaseRRRLRRLRR (i : Nat) : Clause :=
  if i < 4179 then databaseRRRLRRLRRL i else databaseRRRLRRLRRR i

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  if i < 4175 then databaseRRRLRRLRL i else databaseRRRLRRLRR i

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  if i < 4166 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRLLL (i : Nat) : Clause :=
  if i == 4184 then [(55, false), (47, false), (54, false), (49, false)] else
  if i == 4185 then [(47, false), (54, false), (49, false)] else
  if i == 4186 then [(41, false), (61, false), (54, false), (49, false)] else
  if i == 4187 then [(39, false), (73, false), (61, false), (69, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRLLR (i : Nat) : Clause :=
  if i == 4188 then [(70, false), (51, false), (77, false), (73, false), (34, false), (75, false), (63, false), (69, false), (49, false)] else
  if i == 4189 then [(76, false), (61, false), (54, false), (49, false)] else
  if i == 4190 then [(61, false), (54, false), (49, false)] else
  if i == 4191 then [(40, false), (73, false), (77, false), (54, false), (49, false)] else
  if i == 4192 then [(35, false), (63, false), (42, false), (76, false), (77, false), (55, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRLL (i : Nat) : Clause :=
  if i < 4188 then databaseRRRLRRRLLL i else databaseRRRLRRRLLR i

noncomputable def databaseRRRLRRRLRL (i : Nat) : Clause :=
  if i == 4193 then [(63, false), (73, false), (77, false), (54, false), (49, false)] else
  if i == 4194 then [(53, false), (54, false), (49, false)] else
  if i == 4195 then [(77, false), (54, false), (49, false)] else
  if i == 4196 then [(54, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRLRR (i : Nat) : Clause :=
  if i == 4197 then [(65, false), (55, false), (49, false)] else
  if i == 4198 then [(39, false), (55, false), (63, false), (49, false)] else
  if i == 4199 then [(40, false), (55, false), (63, false), (49, false)] else
  if i == 4200 then [(60, false), (33, false), (76, false), (77, false), (69, false), (51, false), (49, false)] else
  if i == 4201 then [(55, false), (63, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRLR (i : Nat) : Clause :=
  if i < 4197 then databaseRRRLRRRLRL i else databaseRRRLRRRLRR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  if i < 4193 then databaseRRRLRRRLL i else databaseRRRLRRRLR i

noncomputable def databaseRRRLRRRRLL (i : Nat) : Clause :=
  if i == 4202 then [(43, false), (63, false), (49, false)] else
  if i == 4203 then [(63, false), (49, false)] else
  if i == 4204 then [(51, false), (49, false)] else
  if i == 4205 then [(33, false), (85, false), (43, false), (39, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRRLR (i : Nat) : Clause :=
  if i == 4206 then [(85, false), (87, false), (76, false), (43, false), (39, false), (49, false)] else
  if i == 4207 then [(91, false), (31, false), (87, false), (76, false), (43, false), (49, false)] else
  if i == 4208 then [(87, false), (76, false), (43, false), (39, false), (49, false)] else
  if i == 4209 then [(29, false), (43, false), (39, false), (49, false)] else
  if i == 4210 then [(91, false), (97, false), (87, false), (43, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRRL (i : Nat) : Clause :=
  if i < 4206 then databaseRRRLRRRRLL i else databaseRRRLRRRRLR i

noncomputable def databaseRRRLRRRRRL (i : Nat) : Clause :=
  if i == 4211 then [(97, false), (40, false), (87, false), (43, false), (49, false)] else
  if i == 4212 then [(43, false), (39, false), (49, false)] else
  if i == 4213 then [(87, false), (39, false), (49, false)] else
  if i == 4214 then [(39, false), (49, false)] else
  []

noncomputable def databaseRRRLRRRRRR (i : Nat) : Clause :=
  if i == 4215 then [(49, false)] else
  if i == 4216 then [(67, true)] else
  if i == 4217 then [(77, false), (9, false), (27, false), (60, false), (45, false), (97, false), (87, false), (75, false), (43, false)] else
  if i == 4218 then [(59, false), (95, false), (65, false), (9, false), (27, false), (62, false), (60, false), (97, false), (75, false), (61, false), (43, false)] else
  if i == 4219 then [(33, false), (47, false), (60, false), (45, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRLRRRRR (i : Nat) : Clause :=
  if i < 4215 then databaseRRRLRRRRRL i else databaseRRRLRRRRRR i

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  if i < 4211 then databaseRRRLRRRRL i else databaseRRRLRRRRR i

noncomputable def databaseRRRLRRR (i : Nat) : Clause :=
  if i < 4202 then databaseRRRLRRRL i else databaseRRRLRRRR i

noncomputable def databaseRRRLRR (i : Nat) : Clause :=
  if i < 4184 then databaseRRRLRRL i else databaseRRRLRRR i

noncomputable def databaseRRRLR (i : Nat) : Clause :=
  if i < 4149 then databaseRRRLRL i else databaseRRRLRR i

noncomputable def databaseRRRL (i : Nat) : Clause :=
  if i < 4079 then databaseRRRLL i else databaseRRRLR i

noncomputable def databaseRRRRLLLLL (i : Nat) : Clause :=
  if i == 4220 then [(57, false), (47, false), (60, false), (45, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4221 then [(39, false), (25, false), (53, false), (65, false), (47, false), (45, false), (43, false)] else
  if i == 4222 then [(47, false), (60, false), (45, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4223 then [(53, false), (60, false), (45, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4224 then [(60, false), (45, false), (43, false), (97, false), (87, false), (75, false), (61, false)] else
  if i == 4225 then [(69, false), (63, false), (75, false), (61, false), (43, false)] else
  if i == 4226 then [(51, false), (63, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4227 then [(63, false), (56, false), (87, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLLLRL (i : Nat) : Clause :=
  if i == 4228 then [(47, false), (53, false), (56, false), (87, false), (75, false), (61, false)] else
  if i == 4229 then [(59, false), (1, false), (91, false), (53, false), (45, false), (97, false), (87, false), (75, false), (43, false)] else
  if i == 4230 then [(45, false), (97, false), (43, false), (61, false), (87, false), (75, false)] else
  if i == 4231 then [(69, false), (52, false), (39, false), (57, false), (53, false), (71, false), (61, false)] else
  []

noncomputable def databaseRRRRLLLLRR (i : Nat) : Clause :=
  if i == 4232 then [(57, false), (53, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4233 then [(53, false), (97, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4234 then [(97, false), (87, false), (43, false), (61, false), (75, false)] else
  if i == 4235 then [(63, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4236 then [(47, false), (57, false), (87, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLLLR (i : Nat) : Clause :=
  if i < 4232 then databaseRRRRLLLLRL i else databaseRRRRLLLLRR i

noncomputable def databaseRRRRLLLL (i : Nat) : Clause :=
  if i < 4228 then databaseRRRRLLLLL i else databaseRRRRLLLLR i

noncomputable def databaseRRRRLLLRLL (i : Nat) : Clause :=
  if i == 4237 then [(45, false), (69, false), (57, false), (53, false), (19, false), (87, false), (75, false), (61, false)] else
  if i == 4238 then [(62, false), (52, false), (71, false), (57, false), (53, false)] else
  if i == 4239 then [(57, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4240 then [(91, false), (71, false), (87, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLLRLR (i : Nat) : Clause :=
  if i == 4241 then [(71, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4242 then [(25, false), (88, false), (39, false), (79, false), (65, false), (53, false), (19, false), (87, false), (61, false), (43, false)] else
  if i == 4243 then [(69, false), (87, false), (75, false), (61, false), (43, false)] else
  if i == 4244 then [(87, false), (75, false), (43, false), (61, false)] else
  if i == 4245 then [(59, false), (65, false), (77, false), (19, false), (53, false), (29, false), (75, false), (61, false)] else
  []

noncomputable def databaseRRRRLLLRL (i : Nat) : Clause :=
  if i < 4241 then databaseRRRRLLLRLL i else databaseRRRRLLLRLR i

noncomputable def databaseRRRRLLLRRL (i : Nat) : Clause :=
  if i == 4246 then [(65, false), (77, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4247 then [(47, false), (57, false), (51, false), (77, false), (19, false), (75, false), (61, false)] else
  if i == 4248 then [(77, false), (19, false), (43, false), (53, false), (75, false), (61, false)] else
  if i == 4249 then [(71, false), (69, false), (57, false), (39, false), (53, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLLRRR (i : Nat) : Clause :=
  if i == 4250 then [(69, false), (51, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4251 then [(51, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4252 then [(47, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4253 then [(83, false), (92, false), (56, false), (46, false), (54, false), (59, false), (39, false), (75, false), (61, false), (43, false)] else
  if i == 4254 then [(25, false), (71, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLLRR (i : Nat) : Clause :=
  if i < 4250 then databaseRRRRLLLRRL i else databaseRRRRLLLRRR i

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  if i < 4246 then databaseRRRRLLLRL i else databaseRRRRLLLRR i

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  if i < 4237 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRLL (i : Nat) : Clause :=
  if i == 4255 then [(64, false), (56, false), (46, false), (54, false), (59, false), (39, false), (75, false), (61, false)] else
  if i == 4256 then [(71, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4257 then [(52, false), (54, false), (79, false), (45, false), (59, false), (65, false), (39, false), (75, false), (61, false), (43, false)] else
  if i == 4258 then [(54, false), (19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4259 then [(19, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4260 then [(59, false), (62, false), (39, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4261 then [(28, false), (26, false), (101, false), (1, false), (79, false), (30, false), (45, false), (62, false), (97, false), (29, false)] else
  if i == 4262 then [(64, false), (62, false), (39, false), (53, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRLRL (i : Nat) : Clause :=
  if i == 4263 then [(62, false), (39, false), (43, false), (53, false), (75, false), (61, false)] else
  if i == 4264 then [(52, false), (45, false), (39, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4265 then [(59, false), (45, false), (39, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4266 then [(45, false), (39, false), (53, false), (75, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRLRR (i : Nat) : Clause :=
  if i == 4267 then [(39, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4268 then [(59, false), (71, false), (77, false), (53, false), (75, false), (43, false)] else
  if i == 4269 then [(71, false), (53, false), (75, false), (61, false), (43, false)] else
  if i == 4270 then [(53, false), (75, false), (61, false), (43, false)] else
  if i == 4271 then [(57, false), (47, false), (63, false), (75, false), (61, false)] else
  []

noncomputable def databaseRRRRLLRLR (i : Nat) : Clause :=
  if i < 4267 then databaseRRRRLLRLRL i else databaseRRRRLLRLRR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  if i < 4263 then databaseRRRRLLRLL i else databaseRRRRLLRLR i

noncomputable def databaseRRRRLLRRLL (i : Nat) : Clause :=
  if i == 4272 then [(63, false), (75, false), (43, false), (61, false)] else
  if i == 4273 then [(75, false), (61, false), (43, false)] else
  if i == 4274 then [(62, false), (59, false), (63, false), (61, false), (43, false)] else
  if i == 4275 then [(59, false), (63, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRRLR (i : Nat) : Clause :=
  if i == 4276 then [(39, false), (70, false), (51, false), (63, false), (61, false), (43, false)] else
  if i == 4277 then [(71, false), (77, false), (70, false), (57, false), (61, false), (43, false)] else
  if i == 4278 then [(54, false), (51, false), (63, false), (61, false), (43, false)] else
  if i == 4279 then [(77, false), (51, false), (63, false), (61, false), (43, false)] else
  if i == 4280 then [(51, false), (63, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRRL (i : Nat) : Clause :=
  if i < 4276 then databaseRRRRLLRRLL i else databaseRRRRLLRRLR i

noncomputable def databaseRRRRLLRRRL (i : Nat) : Clause :=
  if i == 4281 then [(71, false), (63, false), (61, false), (43, false)] else
  if i == 4282 then [(63, false), (61, false), (43, false)] else
  if i == 4283 then [(47, false), (45, false), (57, false), (61, false), (43, false)] else
  if i == 4284 then [(54, false), (45, false), (57, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRRRR (i : Nat) : Clause :=
  if i == 4285 then [(45, false), (57, false), (61, false), (43, false)] else
  if i == 4286 then [(57, false), (61, false), (43, false)] else
  if i == 4287 then [(71, false), (61, false), (43, false)] else
  if i == 4288 then [(46, false), (54, false), (61, false), (43, false)] else
  if i == 4289 then [(54, false), (61, false), (43, false)] else
  []

noncomputable def databaseRRRRLLRRR (i : Nat) : Clause :=
  if i < 4285 then databaseRRRRLLRRRL i else databaseRRRRLLRRRR i

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  if i < 4281 then databaseRRRRLLRRL i else databaseRRRRLLRRR i

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  if i < 4272 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  if i < 4255 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLLL (i : Nat) : Clause :=
  if i == 4290 then [(61, false), (43, false)] else
  if i == 4291 then [(84, false), (33, false), (76, false), (25, false), (45, false), (62, false), (43, false)] else
  if i == 4292 then [(70, false), (69, false), (41, false), (39, false), (62, false), (43, false)] else
  if i == 4293 then [(76, false), (79, false), (45, false), (46, false), (69, false), (41, false), (62, false), (43, false)] else
  if i == 4294 then [(45, false), (69, false), (41, false), (39, false), (62, false), (43, false)] else
  if i == 4295 then [(74, false), (69, false), (41, false), (39, false), (62, false), (43, false)] else
  if i == 4296 then [(60, false), (33, false), (42, false), (71, false), (46, false), (69, false), (39, false), (55, false)] else
  if i == 4297 then [(69, false), (41, false), (39, false), (62, false), (43, false)] else
  []

noncomputable def databaseRRRRLRLLRL (i : Nat) : Clause :=
  if i == 4298 then [(41, false), (39, false), (62, false), (43, false)] else
  if i == 4299 then [(71, false), (65, false), (47, false), (62, false), (43, false)] else
  if i == 4300 then [(47, false), (39, false), (62, false), (43, false)] else
  if i == 4301 then [(65, false), (45, false), (69, false), (75, false), (62, false), (55, false)] else
  []

noncomputable def databaseRRRRLRLLRR (i : Nat) : Clause :=
  if i == 4302 then [(45, false), (39, false), (62, false), (43, false)] else
  if i == 4303 then [(51, false), (39, false), (62, false), (43, false)] else
  if i == 4304 then [(39, false), (62, false), (43, false)] else
  if i == 4305 then [(65, false), (71, false), (69, false), (62, false), (43, false)] else
  if i == 4306 then [(57, false), (71, false), (69, false), (62, false), (43, false)] else
  []

noncomputable def databaseRRRRLRLLR (i : Nat) : Clause :=
  if i < 4302 then databaseRRRRLRLLRL i else databaseRRRRLRLLRR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  if i < 4298 then databaseRRRRLRLLL i else databaseRRRRLRLLR i

noncomputable def databaseRRRRLRLRLL (i : Nat) : Clause :=
  if i == 4307 then [(71, false), (69, false), (62, false), (43, false)] else
  if i == 4308 then [(59, false), (51, false), (77, false), (43, false)] else
  if i == 4309 then [(51, false), (69, false), (62, false), (43, false)] else
  if i == 4310 then [(69, false), (62, false), (43, false)] else
  []

noncomputable def databaseRRRRLRLRLR (i : Nat) : Clause :=
  if i == 4311 then [(65, false), (62, false), (43, false)] else
  if i == 4312 then [(62, false), (43, false)] else
  if i == 4313 then [(47, false), (60, false), (57, false), (51, false), (43, false)] else
  if i == 4314 then [(41, false), (80, false), (45, false), (64, false), (53, false), (60, false), (43, false)] else
  if i == 4315 then [(74, false), (75, false), (76, false), (80, false), (64, false), (53, false), (60, false), (77, false), (54, false)] else
  []

noncomputable def databaseRRRRLRLRL (i : Nat) : Clause :=
  if i < 4311 then databaseRRRRLRLRLL i else databaseRRRRLRLRLR i

noncomputable def databaseRRRRLRLRRL (i : Nat) : Clause :=
  if i == 4316 then [(60, false), (77, false), (57, false), (51, false), (43, false)] else
  if i == 4317 then [(75, false), (63, false), (57, false), (51, false), (43, false)] else
  if i == 4318 then [(71, false), (56, false), (57, false), (51, false), (43, false)] else
  if i == 4319 then [(77, false), (57, false), (51, false), (43, false)] else
  []

noncomputable def databaseRRRRLRLRRR (i : Nat) : Clause :=
  if i == 4320 then [(63, false), (57, false), (51, false), (43, false)] else
  if i == 4321 then [(35, false), (44, false), (83, false), (26, false), (53, false), (51, false)] else
  if i == 4322 then [(57, false), (51, false), (43, false)] else
  if i == 4323 then [(59, false), (51, false), (55, false), (43, false)] else
  if i == 4324 then [(51, false), (43, false)] else
  []

noncomputable def databaseRRRRLRLRR (i : Nat) : Clause :=
  if i < 4320 then databaseRRRRLRLRRL i else databaseRRRRLRLRRR i

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  if i < 4316 then databaseRRRRLRLRL i else databaseRRRRLRLRR i

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  if i < 4307 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRLLL (i : Nat) : Clause :=
  if i == 4325 then [(71, false), (81, false), (53, false), (59, false), (43, false)] else
  if i == 4326 then [(75, false), (42, false), (45, false), (53, false), (43, false)] else
  if i == 4327 then [(81, false), (53, false), (59, false), (43, false)] else
  if i == 4328 then [(45, false), (35, false), (59, false), (43, false)] else
  []

noncomputable def databaseRRRRLRRLLR (i : Nat) : Clause :=
  if i == 4329 then [(53, false), (59, false), (43, false)] else
  if i == 4330 then [(52, false), (75, false), (59, false), (43, false)] else
  if i == 4331 then [(38, false), (75, false), (59, false), (43, false)] else
  if i == 4332 then [(75, false), (59, false), (43, false)] else
  if i == 4333 then [(59, false), (43, false)] else
  []

noncomputable def databaseRRRRLRRLL (i : Nat) : Clause :=
  if i < 4329 then databaseRRRRLRRLLL i else databaseRRRRLRRLLR i

noncomputable def databaseRRRRLRRLRL (i : Nat) : Clause :=
  if i == 4334 then [(31, false), (63, false), (41, false), (43, false)] else
  if i == 4335 then [(42, false), (63, false), (41, false), (43, false)] else
  if i == 4336 then [(63, false), (41, false), (43, false)] else
  if i == 4337 then [(41, false), (43, false)] else
  []

noncomputable def databaseRRRRLRRLRR (i : Nat) : Clause :=
  if i == 4338 then [(87, false), (80, false), (53, false), (43, false)] else
  if i == 4339 then [(29, false), (53, false), (43, false)] else
  if i == 4340 then [(53, false), (43, false)] else
  if i == 4341 then [(43, false)] else
  if i == 4342 then [(73, true)] else
  []

noncomputable def databaseRRRRLRRLR (i : Nat) : Clause :=
  if i < 4338 then databaseRRRRLRRLRL i else databaseRRRRLRRLRR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  if i < 4334 then databaseRRRRLRRLL i else databaseRRRRLRRLR i

noncomputable def databaseRRRRLRRRLL (i : Nat) : Clause :=
  if i == 4343 then [(75, false), (69, false), (57, false), (65, false), (55, false), (63, false)] else
  if i == 4344 then [(33, false), (69, false), (31, false), (39, false), (57, false), (45, false), (55, false)] else
  if i == 4345 then [(31, false), (39, false), (57, false), (65, false), (55, false), (63, false)] else
  if i == 4346 then [(35, false), (69, false), (85, false), (39, false), (45, false), (65, false), (55, false)] else
  []

noncomputable def databaseRRRRLRRRLR (i : Nat) : Clause :=
  if i == 4347 then [(69, false), (85, false), (39, false), (57, false), (45, false), (65, false), (55, false)] else
  if i == 4348 then [(81, false), (87, false), (47, false), (57, false), (45, false), (65, false), (63, false)] else
  if i == 4349 then [(35, false), (39, false), (57, false), (65, false), (55, false), (63, false)] else
  if i == 4350 then [(39, false), (57, false), (65, false), (55, false), (63, false)] else
  if i == 4351 then [(81, false), (57, false), (65, false), (55, false), (63, false)] else
  []

noncomputable def databaseRRRRLRRRL (i : Nat) : Clause :=
  if i < 4347 then databaseRRRRLRRRLL i else databaseRRRRLRRRLR i

noncomputable def databaseRRRRLRRRRL (i : Nat) : Clause :=
  if i == 4352 then [(79, false), (76, false), (35, false), (57, false)] else
  if i == 4353 then [(57, false), (65, false), (55, false), (63, false)] else
  if i == 4354 then [(37, false), (84, false), (76, false), (54, false), (56, false), (45, false), (63, false)] else
  if i == 4355 then [(35, false), (65, false), (55, false), (63, false)] else
  []

noncomputable def databaseRRRRLRRRRR (i : Nat) : Clause :=
  if i == 4356 then [(36, false), (84, false), (52, false), (76, false), (56, false)] else
  if i == 4357 then [(80, false), (52, false), (76, false), (44, false), (59, false), (45, false), (65, false), (55, false)] else
  if i == 4358 then [(76, false), (79, false), (65, false), (55, false), (63, false)] else
  if i == 4359 then [(36, false), (40, false), (79, false), (44, false), (54, false), (56, false), (45, false), (65, false), (63, false)] else
  if i == 4360 then [(69, false), (84, false), (24, false), (81, false), (54, false), (65, false)] else
  []

noncomputable def databaseRRRRLRRRR (i : Nat) : Clause :=
  if i < 4356 then databaseRRRRLRRRRL i else databaseRRRRLRRRRR i

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  if i < 4352 then databaseRRRRLRRRL i else databaseRRRRLRRRR i

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  if i < 4343 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  if i < 4325 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  if i < 4290 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLLL (i : Nat) : Clause :=
  if i == 4361 then [(41, false), (47, false), (80, false), (79, false), (44, false), (81, false), (54, false), (56, false), (45, false)] else
  if i == 4362 then [(79, false), (65, false), (55, false), (63, false)] else
  if i == 4363 then [(31, false), (47, false), (81, false), (59, false), (56, false), (45, false), (65, false), (63, false)] else
  if i == 4364 then [(80, false), (47, false), (65, false), (55, false), (63, false)] else
  if i == 4365 then [(47, false), (65, false), (55, false), (63, false)] else
  if i == 4366 then [(41, false), (39, false), (69, false), (37, false), (44, false), (54, false), (59, false), (56, false), (45, false), (63, false)] else
  if i == 4367 then [(65, false), (55, false), (63, false)] else
  if i == 4368 then [(54, false), (56, false), (69, false), (55, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLLRL (i : Nat) : Clause :=
  if i == 4369 then [(56, false), (69, false), (55, false), (63, false)] else
  if i == 4370 then [(72, false), (69, false), (55, false), (63, false)] else
  if i == 4371 then [(40, false), (69, false), (55, false), (63, false)] else
  if i == 4372 then [(69, false), (55, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLLRR (i : Nat) : Clause :=
  if i == 4373 then [(46, false), (44, false), (77, false), (47, false), (57, false), (51, false), (55, false)] else
  if i == 4374 then [(44, false), (55, false), (63, false)] else
  if i == 4375 then [(51, false), (55, false), (63, false)] else
  if i == 4376 then [(55, false), (63, false)] else
  if i == 4377 then [(31, false), (79, false), (47, false), (63, false), (51, false), (61, false)] else
  []

noncomputable def databaseRRRRRLLLR (i : Nat) : Clause :=
  if i < 4373 then databaseRRRRRLLLRL i else databaseRRRRRLLLRR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  if i < 4369 then databaseRRRRRLLLL i else databaseRRRRRLLLR i

noncomputable def databaseRRRRRLLRLL (i : Nat) : Clause :=
  if i == 4378 then [(79, false), (47, false), (51, false), (63, false)] else
  if i == 4379 then [(75, false), (29, false), (45, false), (59, false), (72, false), (47, false), (51, false), (63, false)] else
  if i == 4380 then [(45, false), (59, false), (31, false), (72, false), (47, false), (51, false), (63, false)] else
  if i == 4381 then [(59, false), (31, false), (72, false), (47, false), (51, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLRLR (i : Nat) : Clause :=
  if i == 4382 then [(31, false), (72, false), (47, false), (51, false), (63, false)] else
  if i == 4383 then [(57, false), (72, false), (47, false), (51, false), (63, false)] else
  if i == 4384 then [(71, false), (59, false), (72, false), (37, false), (51, false), (63, false)] else
  if i == 4385 then [(41, false), (59, false), (72, false), (37, false), (51, false), (63, false)] else
  if i == 4386 then [(72, false), (47, false), (51, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLRL (i : Nat) : Clause :=
  if i < 4382 then databaseRRRRRLLRLL i else databaseRRRRRLLRLR i

noncomputable def databaseRRRRRLLRRL (i : Nat) : Clause :=
  if i == 4387 then [(62, false), (59, false), (47, false), (51, false), (63, false)] else
  if i == 4388 then [(59, false), (47, false), (51, false), (63, false)] else
  if i == 4389 then [(47, false), (51, false), (63, false)] else
  if i == 4390 then [(57, false), (51, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLRRR (i : Nat) : Clause :=
  if i == 4391 then [(71, false), (38, false), (41, false), (51, false), (63, false)] else
  if i == 4392 then [(60, false), (76, false), (41, false), (51, false), (63, false)] else
  if i == 4393 then [(76, false), (45, false), (41, false), (44, false), (51, false), (63, false)] else
  if i == 4394 then [(38, false), (41, false), (44, false), (51, false), (63, false)] else
  if i == 4395 then [(41, false), (44, false), (51, false), (63, false)] else
  []

noncomputable def databaseRRRRRLLRR (i : Nat) : Clause :=
  if i < 4391 then databaseRRRRRLLRRL i else databaseRRRRRLLRRR i

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  if i < 4387 then databaseRRRRRLLRL i else databaseRRRRRLLRR i

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  if i < 4378 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRLL (i : Nat) : Clause :=
  if i == 4396 then [(44, false), (51, false), (63, false)] else
  if i == 4397 then [(60, false), (75, false), (51, false), (63, false)] else
  if i == 4398 then [(75, false), (51, false), (63, false)] else
  if i == 4399 then [(51, false), (63, false)] else
  if i == 4400 then [(79, false), (15, false), (63, false)] else
  if i == 4401 then [(37, false), (39, false), (33, false), (63, false)] else
  if i == 4402 then [(39, false), (72, false), (33, false), (63, false)] else
  if i == 4403 then [(72, false), (45, false), (33, false), (63, false)] else
  []

noncomputable def databaseRRRRRLRLRL (i : Nat) : Clause :=
  if i == 4404 then [(77, false), (45, false), (63, false)] else
  if i == 4405 then [(45, false), (33, false), (63, false)] else
  if i == 4406 then [(39, false), (33, false), (63, false)] else
  if i == 4407 then [(33, false), (63, false)] else
  []

noncomputable def databaseRRRRRLRLRR (i : Nat) : Clause :=
  if i == 4408 then [(65, false), (61, false), (63, false)] else
  if i == 4409 then [(63, false)] else
  if i == 4410 then [(53, true)] else
  if i == 4411 then [(61, false), (77, false), (41, false), (47, false)] else
  if i == 4412 then [(77, false), (41, false), (47, false)] else
  []

noncomputable def databaseRRRRRLRLR (i : Nat) : Clause :=
  if i < 4408 then databaseRRRRRLRLRL i else databaseRRRRRLRLRR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  if i < 4404 then databaseRRRRRLRLL i else databaseRRRRRLRLR i

noncomputable def databaseRRRRRLRRLL (i : Nat) : Clause :=
  if i == 4413 then [(54, false), (60, false), (55, false), (41, false), (47, false)] else
  if i == 4414 then [(40, false), (42, false), (62, false), (51, false), (60, false), (41, false), (47, false)] else
  if i == 4415 then [(76, false), (60, false), (41, false), (47, false)] else
  if i == 4416 then [(60, false), (55, false), (41, false), (47, false)] else
  []

noncomputable def databaseRRRRRLRRLR (i : Nat) : Clause :=
  if i == 4417 then [(40, false), (64, false), (57, false), (56, false), (55, false), (39, false), (41, false)] else
  if i == 4418 then [(55, false), (41, false), (47, false)] else
  if i == 4419 then [(79, false), (76, false), (57, false), (61, false), (39, false)] else
  if i == 4420 then [(37, false), (57, false), (41, false), (47, false)] else
  if i == 4421 then [(56, false), (41, false), (47, false)] else
  []

noncomputable def databaseRRRRRLRRL (i : Nat) : Clause :=
  if i < 4417 then databaseRRRRRLRRLL i else databaseRRRRRLRRLR i

noncomputable def databaseRRRRRLRRRL (i : Nat) : Clause :=
  if i == 4422 then [(41, false), (47, false)] else
  if i == 4423 then [(60, false), (40, false), (37, false), (39, false), (61, false), (47, false)] else
  if i == 4424 then [(56, false), (37, false), (39, false), (61, false), (47, false)] else
  if i == 4425 then [(37, false), (39, false), (61, false), (47, false)] else
  []

noncomputable def databaseRRRRRLRRRR (i : Nat) : Clause :=
  if i == 4426 then [(60, false), (39, false), (61, false), (47, false)] else
  if i == 4427 then [(39, false), (61, false), (47, false)] else
  if i == 4428 then [(56, false), (61, false), (47, false)] else
  if i == 4429 then [(57, false), (61, false), (47, false)] else
  if i == 4430 then [(44, false), (35, false), (30, false), (60, false), (62, false), (75, false)] else
  []

noncomputable def databaseRRRRRLRRR (i : Nat) : Clause :=
  if i < 4426 then databaseRRRRRLRRRL i else databaseRRRRRLRRRR i

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  if i < 4422 then databaseRRRRRLRRL i else databaseRRRRRLRRR i

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  if i < 4413 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  if i < 4396 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLLL (i : Nat) : Clause :=
  if i == 4431 then [(35, false), (64, false), (59, false), (60, false), (77, false), (62, false), (75, false)] else
  if i == 4432 then [(64, false), (61, false), (47, false)] else
  if i == 4433 then [(81, false), (61, false), (47, false)] else
  if i == 4434 then [(84, false), (61, false), (47, false)] else
  if i == 4435 then [(61, false), (75, false), (47, false)] else
  if i == 4436 then [(40, false), (32, false), (59, false), (30, false), (60, false), (62, false), (47, false)] else
  if i == 4437 then [(51, false), (42, false), (24, false), (59, false), (60, false), (75, false)] else
  if i == 4438 then [(65, false), (59, false), (60, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLLRL (i : Nat) : Clause :=
  if i == 4439 then [(42, false), (85, false), (115, false), (29, false), (32, false), (59, false), (60, false), (62, false), (47, false)] else
  if i == 4440 then [(45, false), (32, false), (59, false), (30, false), (60, false), (62, false), (47, false)] else
  if i == 4441 then [(74, false), (71, false), (60, false), (62, false), (47, false)] else
  if i == 4442 then [(32, false), (59, false), (30, false), (60, false), (62, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLLRR (i : Nat) : Clause :=
  if i == 4443 then [(59, false), (30, false), (60, false), (62, false), (47, false)] else
  if i == 4444 then [(76, false), (51, false), (64, false), (57, false), (60, false), (47, false)] else
  if i == 4445 then [(51, false), (30, false), (60, false), (62, false), (47, false)] else
  if i == 4446 then [(30, false), (60, false), (62, false), (47, false)] else
  if i == 4447 then [(65, false), (60, false), (62, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLLR (i : Nat) : Clause :=
  if i < 4443 then databaseRRRRRRLLRL i else databaseRRRRRRLLRR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  if i < 4439 then databaseRRRRRRLLL i else databaseRRRRRRLLR i

noncomputable def databaseRRRRRRLRLL (i : Nat) : Clause :=
  if i == 4448 then [(46, false), (86, false), (60, false), (47, false)] else
  if i == 4449 then [(42, false), (59, false), (70, false), (51, false), (82, false), (86, false), (60, false), (62, false), (75, false)] else
  if i == 4450 then [(74, false), (70, false), (82, false), (86, false), (62, false)] else
  if i == 4451 then [(60, false), (62, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLRLR (i : Nat) : Clause :=
  if i == 4452 then [(70, false), (85, false), (30, false), (64, false), (39, false), (42, false), (57, false), (72, false), (56, false), (55, false)] else
  if i == 4453 then [(85, false), (30, false), (55, false), (64, false), (39, false), (42, false), (57, false), (72, false), (56, false)] else
  if i == 4454 then [(62, false), (47, false)] else
  if i == 4455 then [(46, false), (57, false), (42, false), (47, false)] else
  if i == 4456 then [(57, false), (42, false), (30, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLRL (i : Nat) : Clause :=
  if i < 4452 then databaseRRRRRRLRLL i else databaseRRRRRRLRLR i

noncomputable def databaseRRRRRRLRRL (i : Nat) : Clause :=
  if i == 4457 then [(70, false), (64, false), (60, false), (30, false)] else
  if i == 4458 then [(59, false), (30, false), (47, false)] else
  if i == 4459 then [(30, false), (47, false)] else
  if i == 4460 then [(60, false), (47, false)] else
  []

noncomputable def databaseRRRRRRLRRR (i : Nat) : Clause :=
  if i == 4461 then [(75, false), (47, false)] else
  if i == 4462 then [(47, false)] else
  if i == 4463 then [(69, true)] else
  if i == 4464 then [(76, false), (64, false), (56, false)] else
  if i == 4465 then [(46, false), (54, false), (55, false), (56, false)] else
  []

noncomputable def databaseRRRRRRLRR (i : Nat) : Clause :=
  if i < 4461 then databaseRRRRRRLRRL i else databaseRRRRRRLRRR i

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  if i < 4457 then databaseRRRRRRLRL i else databaseRRRRRRLRR i

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  if i < 4448 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRLLL (i : Nat) : Clause :=
  if i == 4466 then [(54, false), (55, false), (56, false)] else
  if i == 4467 then [(55, false), (56, false)] else
  if i == 4468 then [(62, false), (64, false), (56, false)] else
  if i == 4469 then [(64, false), (56, false)] else
  []

noncomputable def databaseRRRRRRRLLR (i : Nat) : Clause :=
  if i == 4470 then [(54, false), (56, false)] else
  if i == 4471 then [(56, false)] else
  if i == 4472 then [(60, true)] else
  if i == 4473 then [(61, false), (70, false), (57, false), (62, false)] else
  if i == 4474 then [(39, false), (57, false), (62, false)] else
  []

noncomputable def databaseRRRRRRRLL (i : Nat) : Clause :=
  if i < 4470 then databaseRRRRRRRLLL i else databaseRRRRRRRLLR i

noncomputable def databaseRRRRRRRLRL (i : Nat) : Clause :=
  if i == 4475 then [(76, false), (51, false), (55, false), (44, false), (62, false)] else
  if i == 4476 then [(51, false), (55, false), (62, false), (44, false)] else
  if i == 4477 then [(65, false), (55, false)] else
  if i == 4478 then [(55, false), (44, false), (62, false)] else
  []

noncomputable def databaseRRRRRRRLRR (i : Nat) : Clause :=
  if i == 4479 then [(71, false), (61, false), (62, false), (44, false), (51, false)] else
  if i == 4480 then [(77, false), (57, false), (62, false)] else
  if i == 4481 then [(57, false), (62, false)] else
  if i == 4482 then [(77, false), (62, false)] else
  if i == 4483 then [(76, false), (72, false), (62, false)] else
  []

noncomputable def databaseRRRRRRRLR (i : Nat) : Clause :=
  if i < 4479 then databaseRRRRRRRLRL i else databaseRRRRRRRLRR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  if i < 4475 then databaseRRRRRRRLL i else databaseRRRRRRRLR i

noncomputable def databaseRRRRRRRRLL (i : Nat) : Clause :=
  if i == 4484 then [(44, false), (62, false)] else
  if i == 4485 then [(62, false)] else
  if i == 4486 then [(54, true)] else
  if i == 4487 then [(45, false), (61, false), (72, false)] else
  []

noncomputable def databaseRRRRRRRRLR (i : Nat) : Clause :=
  if i == 4488 then [(61, false), (72, false)] else
  if i == 4489 then [(46, false), (51, false)] else
  if i == 4490 then [(72, false)] else
  if i == 4491 then [(44, true)] else
  if i == 4492 then [(64, false), (70, false)] else
  []

noncomputable def databaseRRRRRRRRL (i : Nat) : Clause :=
  if i < 4488 then databaseRRRRRRRRLL i else databaseRRRRRRRRLR i

noncomputable def databaseRRRRRRRRRL (i : Nat) : Clause :=
  if i == 4493 then [(70, false)] else
  if i == 4494 then [(46, true)] else
  if i == 4495 then [(39, false)] else
  if i == 4496 then [(51, false)] else
  []

noncomputable def databaseRRRRRRRRRR (i : Nat) : Clause :=
  if i == 4497 then [(77, true)] else
  if i == 4498 then [(65, true)] else
  if i == 4499 then [(61, false)] else
  if i == 4500 then [(55, false)] else
  if i == 4501 then [] else
  []

noncomputable def databaseRRRRRRRRR (i : Nat) : Clause :=
  if i < 4497 then databaseRRRRRRRRRL i else databaseRRRRRRRRRR i

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  if i < 4493 then databaseRRRRRRRRL i else databaseRRRRRRRRR i

noncomputable def databaseRRRRRRR (i : Nat) : Clause :=
  if i < 4484 then databaseRRRRRRRL i else databaseRRRRRRRR i

noncomputable def databaseRRRRRR (i : Nat) : Clause :=
  if i < 4466 then databaseRRRRRRL i else databaseRRRRRRR i

noncomputable def databaseRRRRR (i : Nat) : Clause :=
  if i < 4431 then databaseRRRRRL i else databaseRRRRRR i

noncomputable def databaseRRRR (i : Nat) : Clause :=
  if i < 4361 then databaseRRRRL i else databaseRRRRR i

noncomputable def databaseRRR (i : Nat) : Clause :=
  if i < 4220 then databaseRRRL i else databaseRRRR i

noncomputable def databaseRR (i : Nat) : Clause :=
  if i < 3939 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  if i < 3376 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  if i < 2251 then databaseL i else databaseR i

private theorem input_count (cnf : CNF Nat) (h : cnf.clauses.size = 2341)
    (matching : Rup.inputsMatch database cnf) (env : Nat → Bool)
    (sat : cnf.eval env = true) : PrefixSat database env 2341 := by
  rw [← h]
  exact Rup.inputs_of_cnf matching sat

private theorem block2341 {env : Nat → Bool}
    (prior : PrefixSat database env 2341) : PrefixSat database env 2349 :=
  Rup.checkBlock_sound prior
    [
      [2065, 2337],
      [563, 365, 1665],
      [1659, 1658, 383, 755, 1689],
      [1055, 1043, 1737, 1801, 1499],
      [1499, 347, 1801],
      [917, 1713, 561, 153, 567, 1737, 1697, 1681, 913],
      [1185, 153, 1697],
      [925, 1177, 1745]
    ] (by decide +kernel)

private theorem block2349 {env : Nat → Bool}
    (prior : PrefixSat database env 2349) : PrefixSat database env 2357 :=
  Rup.checkBlock_sound prior
    [
      [1659, 1658, 573, 161, 1681],
      [905, 581, 1713],
      [181, 1175, 1697],
      [2059, 1659, 2058, 1654, 273, 50, 1669],
      [1487, 1023, 1833],
      [1659, 1658, 569, 173, 1681],
      [2059, 1658, 2058, 1655, 62, 275, 1669],
      [2059, 1659, 2058, 1654, 270, 1677, 1658, 1655, 170, 1669, 380, 1693, 269, 566, 1681, 1717, 567, 831, 1713, 1725, 830, 74, 1729]
    ] (by decide +kernel)

private theorem block2357 {env : Nat → Bool}
    (prior : PrefixSat database env 2357) : PrefixSat database env 2365 :=
  Rup.checkBlock_sound prior
    [
      [2059, 1659, 1658, 2058, 1655, 1654, 53, 1669, 276, 382, 1681, 1701, 473],
      [2059, 1659, 1658, 2058, 1655, 1654, 170, 1669, 380, 1693, 269, 566, 1681, 1717, 573, 665, 1689],
      [2059, 1659, 1658, 2058, 1655, 1654, 2358, 1677, 270, 1689, 383, 1673, 2352, 1681, 579, 479, 1729, 1701, 656],
      [2359, 1661, 2059, 1659, 2058, 1654, 1658, 53, 1669, 273, 1677, 2357, 1685, 276, 1681, 473, 1701, 748, 756, 1717, 1741, 71, 653, 1713],
      [2059, 1659, 1658, 2058, 1654, 2359, 1661, 53, 1669, 276, 273, 1681, 1677, 473, 478, 2357, 1701, 1697, 1685, 2360, 1709, 661, 265, 1673],
      [2059, 1659, 2058, 1654, 478, 661, 1697, 1673, 265],
      [2059, 1658, 2058, 1655, 275, 1669, 1659, 59, 1661, 382, 1685, 1654, 2362, 1681, 2355, 279, 1673, 1693, 265, 746, 1697, 1725, 667],
      [2361, 1665, 2059, 1659, 2058, 1655, 1658, 275, 1669, 59, 1661, 1654, 382, 1685, 2363, 1709, 748, 756, 1717, 1741, 71, 653, 1713]
    ] (by decide +kernel)

private theorem block2365 {env : Nat → Bool}
    (prior : PrefixSat database env 2365) : PrefixSat database env 2373 :=
  Rup.checkBlock_sound prior
    [
      [2361, 1665, 2059, 1659, 1658, 2058, 1655, 1654, 278, 275, 1689, 1669, 59, 1661, 2364, 1701, 473, 1681, 2355, 279, 1673, 1693, 480, 656, 470, 1685, 1729, 1713, 45, 389, 1697],
      [1655, 1654, 164, 1669, 570, 374, 1693],
      [2365, 1677, 2361, 1665, 2059, 1659, 1658, 2058, 1655, 1654, 2366, 1661, 59, 1669, 272, 372, 1681, 1685, 474, 480, 1697, 1673, 283, 383, 2343, 1709, 1689, 1737, 742, 1047, 1741, 1785, 998],
      [2367, 1701, 2365, 1677, 2361, 1665, 2059, 1659, 1658, 2058, 1655, 59, 479, 1669, 1681, 272],
      [2059, 1659, 1658, 2058, 1655, 1654, 2361, 1665, 2365, 1677, 2367, 1701, 2368, 1661, 164, 1669, 374, 1693, 282, 576, 1681, 1717, 659, 1689, 383, 575, 68, 1673, 1713, 1697, 915, 834, 1745, 1729, 361],
      [2369, 1705, 2059, 1659, 1658, 2058, 1655, 1654, 273, 374, 1665, 1693, 279, 576, 1681, 1717, 569, 659, 1689],
      [2369, 1705, 2059, 1659, 1658, 2058, 1655, 1654, 278, 1689, 371, 1673, 2355, 1681, 563, 668, 1729],
      [2369, 1705, 2059, 1659, 1658, 2058, 1655, 1654, 382, 1685, 2370, 1677, 2371, 1665, 276, 472, 467, 1681, 1673, 1725, 2362, 371, 1709, 1689, 756, 287, 1741, 1713, 653]
    ] (by decide +kernel)

private theorem block2373 {env : Nat → Bool}
    (prior : PrefixSat database env 2373) : PrefixSat database env 2381 :=
  Rup.checkBlock_sound prior
    [
      [2059, 1658, 2058, 1655, 1654, 2372, 1669, 53, 164, 1665, 1677, 2371],
      [1655, 1654, 170, 1669, 380, 572, 1693],
      [2373, 1661, 2059, 1658, 2058, 2374, 1677, 479, 1681, 2369, 1705, 1659, 1655, 1654, 272, 269, 1665, 1693, 270, 2352, 1689, 1673, 472, 668, 482, 1685, 1729, 1713, 67, 365, 1697],
      [2059, 1659, 2058, 1655, 1654, 2373, 1661, 2374, 1677, 2375, 1669, 59, 273, 1665],
      [2058, 2376, 1701, 2366, 1661, 2059, 1659, 1655, 1654, 59, 273, 1665],
      [2059, 1659, 2058, 1654, 270, 1689, 2376, 1701, 2366, 1661, 2377, 1669, 372, 1685, 2369, 1705, 1658, 1655, 269, 665, 658, 1681, 1717, 1721, 474, 560, 751, 1697, 1741, 1673, 283, 671, 1709, 1713, 41],
      [2058, 2376, 1701, 2366, 1661, 1654, 2377, 1669, 372, 1685, 2369, 1705, 2059, 1659, 1655, 270, 1689, 2378, 1693, 752, 744, 1725, 1733, 657, 558, 1697, 1749, 66, 1123, 758, 1681, 1757, 1717, 2352, 586, 1673, 1709, 482, 41, 1713],
      [2058, 2376, 1701, 2366, 1661, 2059, 1658, 2377, 1669, 1655, 2379, 1665, 272, 1681, 474, 1697, 1654, 372, 1685, 2369, 1705, 1659, 752, 744, 66, 1725, 1733, 1689, 261, 371, 1713, 1673, 487]
    ] (by decide +kernel)

private theorem block2381 {env : Nat → Bool}
    (prior : PrefixSat database env 2381) : PrefixSat database env 2389 :=
  Rup.checkBlock_sound prior
    [
      [2376, 1701, 2369, 1705, 2059, 1659, 1658, 2058, 1655, 1654, 2366, 1661, 2377, 1669, 372, 1685, 2379, 1665, 272, 1681, 474, 1697, 2380, 1693, 475, 1673, 283, 1709, 742, 750, 1741, 1717, 671, 41, 1713],
      [2381, 1677, 2369, 1705, 2059, 1659, 1658, 2058, 1655, 1654, 170, 1669, 275, 380, 1665, 1693, 269, 566, 1681, 1717, 665, 1689, 371, 2356, 840, 1673, 1721, 1753, 739],
      [2382, 1661, 2381, 1677, 2059, 1658, 2058, 1655, 1654, 275, 53, 1665],
      [2058, 2059, 1654, 1655, 1658, 1659, 2369, 1705, 2376, 1701, 2381, 1677, 2382, 1661, 473, 1681, 2383, 1669, 276, 1665, 278, 2355, 1689, 1673, 371],
      [472, 1673, 371, 1689, 658, 751, 1721],
      [1659, 1658, 2349, 1689, 665, 658, 1717, 1721, 759, 1753, 824, 982, 1681, 1709, 484, 663, 1701],
      [1659, 1658, 1663, 1662, 2385, 1705, 2386, 1673, 383, 1689, 573, 1681, 478, 46, 1697],
      [1663, 172, 1685, 59, 1665, 477, 1673, 1662, 282, 1681, 478, 1697, 265, 1709, 388, 1725, 978, 989, 912, 1769, 1749, 1733, 1125, 1048, 1757, 1781, 1434, 1249, 1833, 1721, 1315]
    ] (by decide +kernel)

private theorem block2389 {env : Nat → Bool}
    (prior : PrefixSat database env 2389) : PrefixSat database env 2397 :=
  Rup.checkBlock_sound prior
    [
      [1663, 1659, 59, 1665, 1658, 1662, 172, 1685, 2387, 1693, 477, 1673, 2388, 1705, 467, 1725, 667, 388, 1697, 1709, 265],
      [1662, 378, 1685, 1663, 59, 1665, 374, 1693, 477, 1673, 467, 371, 1725, 1689, 667, 751, 1697, 1721, 265, 469, 474, 1709, 1717, 1681, 182, 468, 1701],
      [282, 1681, 182, 1701, 837, 468, 1741, 1721, 653, 73, 1713],
      [2390, 1705, 1662, 378, 1685, 1663, 59, 1665, 374, 1693, 477, 1673, 265, 469, 1709, 1717, 2391, 1725, 902, 1062, 1765],
      [2384, 2062, 1663, 1662, 2061, 168, 1654, 1885, 1887, 1658, 1659, 59, 1665, 2389, 1677, 374, 378, 1693, 1685, 477, 1673, 2390, 1705, 282, 2349, 1681, 1689, 2392, 1697, 68, 660, 1701, 1713, 468, 181, 1721],
      [52, 477, 1673],
      [1663, 1662, 2394, 1665, 272, 275, 1681, 1677, 479, 1701, 752, 744, 1725, 1733, 912],
      [2395, 1685, 1663, 1662, 272, 275, 1681, 1677, 479, 474, 1701, 1697, 744, 66, 1733, 1689, 580, 659, 1709, 1717, 750]
    ] (by decide +kernel)

private theorem block2397 {env : Nat → Bool}
    (prior : PrefixSat database env 2397) : PrefixSat database env 2405 :=
  Rup.checkBlock_sound prior
    [
      [482, 1713, 1663, 1662, 825, 1749, 758, 1717, 469, 1184, 1198, 1697, 1773, 1805, 283, 1294, 1709, 1741, 1042, 914, 1757, 1701, 194, 264, 1765, 1689, 1121],
      [65, 567, 1689],
      [1662, 2395, 1685, 2396, 1665, 52, 1673, 482, 1713, 2397, 1677, 2398, 1681, 473, 478, 1701, 1697, 578, 657, 1725],
      [1658, 1662, 52, 1673, 1659, 2399, 1693, 269, 1681, 2387, 572, 566, 1685, 1701, 1717, 64, 483, 1689, 1697, 573, 44, 1705],
      [1658, 1659, 2399, 1693, 269, 1681, 1663, 1662, 52, 1673, 2400, 1677, 160, 370, 474, 1685, 1709, 1697, 283],
      [2384, 2062, 1663, 1662, 2061, 2393, 1669, 166, 1654, 1885, 1887, 1658, 1659, 2399, 1693, 269, 1681, 2401, 1665, 275, 1677, 160, 370, 479, 474, 1685, 1709, 1701, 1697, 663, 283, 1673],
      [2384, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 480, 475, 1705, 1693, 371, 66, 1689],
      [2384, 2402, 1653, 2062, 1663, 1662, 752, 659, 1725, 1717, 831]
    ] (by decide +kernel)

private theorem block2405 {env : Nat → Bool}
    (prior : PrefixSat database env 2405) : PrefixSat database env 2413 :=
  Rup.checkBlock_sound prior
    [
      [2384, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 479, 474, 1701, 1697, 2403, 1673, 60, 173, 283, 1669, 1689, 1709, 2404, 1693, 366, 1725, 485, 920, 910, 1705, 1765, 1733, 983, 1288, 1054, 1749, 1829, 1757, 190, 1143, 1741, 1777, 818],
      [2384, 2405, 1681, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 475, 1673, 60, 1669, 266, 1705, 485, 1725, 657, 366, 1697, 1709, 283],
      [2384, 2406, 1693, 2405, 1681, 2061, 2402, 1655, 1885, 1887, 1659, 1653, 2062, 1662, 468, 558, 1721, 1749, 673],
      [2384, 2406, 1693, 2405, 1681, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1662, 657, 1697, 2407, 1701, 67, 1689, 659, 1717, 180, 1709, 661, 1673, 480, 371, 1705],
      [2384, 2406, 1693, 2405, 1681, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 2408, 1725, 485, 752, 1705, 1701, 569, 563, 1689, 1729, 371, 668, 1673],
      [2384, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 2405, 1681, 2406, 1693, 2409, 1669, 60, 576, 1673, 1717, 480, 659, 1705, 1689, 569],
      [2384, 2062, 1663, 2061, 2402, 1655, 1885, 1887, 1659, 1653, 1662, 2410, 1685, 162, 1669, 60, 1673, 1658, 470, 660, 1693, 1697, 576, 469, 1717],
      [48, 575, 1689]
    ] (by decide +kernel)

private theorem block2413 {env : Nat → Bool}
    (prior : PrefixSat database env 2413) : PrefixSat database env 2421 :=
  Rup.checkBlock_sound prior
    [
      [2384, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 2410, 1685, 162, 1669, 60, 1673, 2411, 1713, 2412, 1681, 479, 474, 1701, 1697, 564, 667, 1725],
      [2384, 2062, 1663, 2413, 1677, 2402, 1653, 376, 1669, 2061, 1655, 1885, 1887, 1659, 1658, 1662, 279, 1693, 830, 839, 1729, 1749, 389, 740, 1697, 1717, 265, 1176, 1190, 1709, 1805, 1773, 756, 1072, 1741, 1757, 908, 738, 140, 1701, 1725, 1765, 287, 1127, 1689],
      [2384, 2413, 1677, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 2414, 1681, 478, 575, 1697, 1689, 265, 46, 1709, 1693, 384],
      [2384, 2413, 1677, 2061, 2402, 1655, 1885, 1887, 1658, 1653, 2062, 1663, 1662, 376, 1669, 2415, 1713, 470, 660, 1693, 1697, 384, 265, 1709],
      [2384, 2413, 1677, 2402, 1653, 2062, 1663, 2416, 1685, 475, 1693, 380, 174, 1669],
      [2384, 2413, 1677, 2062, 1663, 2402, 1653, 2061, 1655, 1885, 1887, 1659, 2417, 1673, 60, 1669, 380, 1693, 376, 1685, 1658, 657, 1725, 485, 920, 910, 1705, 1765, 1733, 2354, 821, 1052, 1689, 1729, 1717, 153, 75, 1721],
      [920, 1052, 1765],
      [2384, 2413, 1677, 2062, 1663, 2402, 1653, 2061, 1655, 1885, 1887, 1659, 2417, 1673, 60, 1669, 380, 1693, 376, 1685, 1658, 1662, 2418, 1697, 478, 483, 283, 1681, 1717, 1709, 2419, 1725, 152, 39, 1701, 1721, 484]
    ] (by decide +kernel)

private theorem block2421 {env : Nat → Bool}
    (prior : PrefixSat database env 2421) : PrefixSat database env 2429 :=
  Rup.checkBlock_sound prior
    [
      [2384, 2061, 2402, 1655, 1885, 1887, 1659, 1658, 1653, 2062, 1663, 1662, 2413, 1677, 2417, 1673, 60, 1669, 376, 380, 1685, 1693, 2420, 1713, 664, 830, 1697, 1729, 478, 389, 1681],
      [2384, 2421, 1665, 2061, 2402, 1655, 1885, 1887, 1659, 1653, 1658, 2062, 1662, 53, 1669, 273, 1677, 276, 1681, 478, 1697, 473, 1701, 1663, 746, 754, 1725, 1733, 910, 1685, 46, 562, 1689, 1709, 665, 748, 1717],
      [2384, 2061, 2062, 1662, 1663, 2402, 1653, 1655, 1885, 1887, 1658, 1659, 2421, 1665, 53, 1669, 276, 273, 1681, 1677, 473, 478, 1701, 1697, 2422, 1693, 384, 174, 1709, 1685, 265, 661, 1673],
      [2423, 2066],
      [2423, 2067],
      [276, 567, 1669, 1713, 376, 664, 1685],
      [62, 1673, 748, 756, 1717, 1741, 653, 1713, 71, 284, 1705, 1689, 367, 831, 1721, 1725, 73],
      [475, 176, 1693]
    ] (by decide +kernel)

private theorem block2429 {env : Nat → Bool}
    (prior : PrefixSat database env 2429) : PrefixSat database env 2437 :=
  Rup.checkBlock_sound prior
    [
      [62, 1673, 2428, 1685, 2427, 1709, 262, 265, 1721, 1661, 484],
      [746, 754, 1725, 1733, 910],
      [40, 1709, 990],
      [576, 1693, 754, 1733, 820, 1769, 763, 1128, 1737],
      [2432, 1717, 464, 1737, 755, 763, 1689, 1769, 581, 820, 1713, 1733, 653, 762, 1741, 1765, 1121],
      [172, 984, 995, 1661, 1745, 1773, 908, 918, 819, 1741, 1757, 1737, 78, 1042, 1733, 1805, 1255],
      [1131, 1192, 1725],
      [672, 817, 1745]
    ] (by decide +kernel)

private theorem block2437 {env : Nat → Bool}
    (prior : PrefixSat database env 2437) : PrefixSat database env 2445 :=
  Rup.checkBlock_sound prior
    [
      [751, 759, 1705, 1753, 181, 905, 1713],
      [1197, 1801, 1463, 1607, 1881],
      [1321, 1555, 1793],
      [547, 1793, 646, 1252, 1741, 1733, 1134, 259, 250, 1661, 1709, 1757, 1060],
      [1193, 1132, 1681],
      [738, 1661, 172, 61, 1685, 1665, 653, 472, 1713, 1705, 830, 839, 1729, 1749, 144, 651, 1733, 1721, 1306, 183, 185, 1797, 1697, 1737, 1164, 909, 1853, 1681, 1267, 1179, 1793],
      [61, 1665, 472, 651, 1705, 1721, 1125, 183, 1697],
      [146, 1733, 2443, 1661, 746, 1701, 152, 898, 1709, 1781, 847, 598, 1745, 1805, 1237]
    ] (by decide +kernel)

private theorem block2445 {env : Nat → Bool}
    (prior : PrefixSat database env 2445) : PrefixSat database env 2453 :=
  Rup.checkBlock_sound prior
    [
      [2442, 1757, 839, 1749, 146, 1733, 2444, 1685, 172, 1661, 382, 1701, 152, 898, 1709, 1781, 592],
      [2445, 1713, 653, 1685, 172, 1661, 382, 1701, 152, 984, 898, 1709, 1745, 1781, 847],
      [2442, 1757, 2446, 1729, 830, 1713, 653, 38, 1685, 1721, 172, 1661, 382, 1701, 152, 898, 1709, 1781, 286, 592, 1697, 1733, 829],
      [63, 1681, 172, 1661, 382, 1701, 473, 1657, 821, 1765, 908, 1717, 2447, 257, 1725, 1705, 833, 495, 1689, 1745, 755, 652, 1737, 1665, 828],
      [382, 1701, 260, 833, 1705, 1689, 495, 837, 1745, 1665, 652],
      [172, 1661, 382, 1701, 473, 1657, 821, 1765, 2449, 1717, 918, 1757, 1188, 1709, 1054, 1042, 1733, 1805, 940, 1845, 1386, 1773, 1129, 1721, 253, 1745, 495, 1705, 557, 2342, 1753, 1697, 674],
      [172, 63, 1661, 1681, 382, 1701, 2448, 1741, 2450, 1725, 738, 1757, 918, 1717, 152, 38, 1709, 1721, 286, 1697, 838, 361, 1745],
      [663, 1673, 62, 1665, 472, 837, 1705]
    ] (by decide +kernel)

private theorem block2453 {env : Nat → Bool}
    (prior : PrefixSat database env 2453) : PrefixSat database env 2461 :=
  Rup.checkBlock_sound prior
    [
      [278, 1689, 45, 1697, 667, 660, 987, 1725, 1713, 1733, 839, 1749, 1308, 1292, 1805, 1813, 1482],
      [2453, 1657, 473, 1681, 2452, 62, 1709, 1673, 154, 265, 1717, 1697, 483],
      [2454, 1741, 898, 908, 1781, 1717, 1192, 2435, 1725, 1673, 62, 2447, 1681, 1657, 473],
      [898, 908, 473, 1781, 1717, 1681, 1192, 154, 1725, 1709, 467, 663, 1705, 1673, 828, 573, 1737, 1689, 677, 177, 1765, 1697, 892, 1357, 1805],
      [472, 1705, 828, 573, 1737, 1689, 391, 658, 1721],
      [2456, 1661, 2457, 1673, 663, 656, 1709, 1729, 154, 2435, 579, 1717, 1781, 1705, 665, 817, 43, 1689, 1745, 1697, 567, 393, 1713],
      [824, 833, 1753, 1725, 759, 912, 902, 1721, 1733, 1765, 37, 843, 1729],
      [186, 182, 1741, 1701, 458]
    ] (by decide +kernel)

private theorem block2461 {env : Nat → Bool}
    (prior : PrefixSat database env 2461) : PrefixSat database env 2469 :=
  Rup.checkBlock_sound prior
    [
      [1117, 1252, 1729, 1793, 77, 1179, 1737],
      [667, 68, 1657, 1705, 751],
      [759, 1753, 751, 1705, 460, 910, 1713, 1725, 181, 978, 1697, 1769, 1189],
      [759, 1753, 824, 1653, 475, 1665, 2463, 1733, 586, 289, 1757, 1697, 996, 1249, 1777, 1781, 454, 1284, 1300, 1737, 1845, 1773, 1133, 1490, 1789, 1765, 136],
      [824, 1653, 1133, 1120, 1789, 1769, 806, 1189, 1825, 1713, 1260, 1121, 1765],
      [824, 1653, 289, 1697, 985, 996, 1741, 1777, 2465, 1737, 454, 1757, 592, 295, 1781, 1745, 1284, 1300, 1126, 1845, 1773, 1761, 1490, 139, 1765, 1769, 1121, 1189, 1713],
      [759, 1753, 751, 1705, 824, 1653, 475, 1665, 2464, 1661, 2466, 1733, 460, 900, 1713, 1773, 181, 1129, 1697, 1669, 664],
      [910, 920, 1733, 1765, 985, 1121, 1741]
    ] (by decide +kernel)

private theorem block2469 {env : Nat → Bool}
    (prior : PrefixSat database env 2469) : PrefixSat database env 2477 :=
  Rup.checkBlock_sound prior
    [
      [579, 1729, 387, 1130, 1241, 1721, 1777, 1789, 1183, 1133, 1745, 1737, 147],
      [276, 1669, 657, 664, 1725, 1713, 2468, 1693, 2398, 1677, 51, 825, 1673, 1749, 1198, 1184, 1805, 1773, 1294, 1741, 2469, 834, 1121, 1705, 1729, 1765, 994, 1130, 194, 1769, 1777, 1757, 1120, 454, 1737],
      [173, 1673, 475, 480, 1693, 1705, 65, 279, 751, 1677, 1669, 1721, 664, 1713, 834, 151, 1729],
      [2471, 1665, 276, 2470, 1669, 1717, 657, 664, 1725, 1713, 2468, 1693, 65, 1677, 51, 825, 834, 1673, 1749, 1729, 992, 1256, 1761, 1809, 1041],
      [60, 664, 1669],
      [910, 1054, 1733],
      [154, 156, 1717, 1677, 918],
      [366, 1725, 43, 1705, 485, 1665, 273, 267, 1669, 1689, 664, 2468, 1713]
    ] (by decide +kernel)

private theorem block2477 {env : Nat → Bool}
    (prior : PrefixSat database env 2477) : PrefixSat database env 2485 :=
  Rup.checkBlock_sound prior
    [
      [918, 1677, 366, 1725, 750, 1653, 910, 1733, 1066, 1781, 2476, 1697, 1243, 1721, 75, 1729, 1117, 1673, 475, 1665, 273, 51, 1669],
      [910, 1733, 920, 1765, 918, 1677, 1243, 1721, 75, 1729, 1117, 812, 1673, 1801, 475, 1665, 267, 51, 1689, 1669, 674, 1002, 1753, 1713, 1121, 1741, 248, 888, 1777, 1821, 1007],
      [918, 1677, 366, 750, 1725, 1653, 910, 1733, 1066, 1781, 2477, 1657, 2478, 1697, 43, 1705, 485, 1665, 267, 53, 1689, 1669, 985, 837, 1741],
      [910, 1733, 267, 53, 1689, 1669, 985, 1741, 837, 1705, 43, 1709, 186, 1717, 464, 1737, 1120, 77, 1769, 1729, 994, 260, 1681],
      [920, 1765, 2480, 1665, 485, 1705, 43, 44, 1709, 1689, 979, 2468, 569, 1721, 1713, 1681, 581, 909, 1737],
      [910, 920, 994, 983, 1733, 1765, 1769, 1749, 1339, 1123, 1837, 1757, 1451, 190, 1450, 1761, 1741, 1833, 1310, 1389, 1813, 1753, 1235],
      [2482, 1725, 366, 558, 831, 1709, 1749, 1717, 286, 1123, 652, 1721, 1757, 1745, 1243, 847, 1781],
      [2483, 1653, 370, 1709, 286, 1721, 739, 990, 1753]
    ] (by decide +kernel)

private theorem block2485 {env : Nat → Bool}
    (prior : PrefixSat database env 2485) : PrefixSat database env 2493 :=
  Rup.checkBlock_sound prior
    [
      [475, 1673, 652, 2419, 1745, 1725, 847, 1781, 1182, 898, 1741],
      [475, 1673, 63, 1669, 286, 1721, 2485, 1717, 483, 840, 1657, 1753, 739],
      [918, 831, 1757, 1725, 2474],
      [475, 1673, 63, 1669, 2486, 1709, 2487, 1717, 152, 2419, 1725],
      [152, 1725, 652, 1745, 490, 1705, 44, 41, 1697, 1713, 389],
      [152, 1725, 393, 1713, 41, 1705, 837, 828, 495, 1741, 1737, 1765, 548, 1133, 1789],
      [573, 1705, 994, 1769, 1120, 735, 1737],
      [566, 1669, 152, 1725, 63, 1673, 656, 1729, 2489, 1665, 2491, 1657, 984, 995, 1745, 1773, 2490, 819, 1697, 1737, 44, 1133, 1705, 1789, 837, 495, 1741, 1765, 548]
    ] (by decide +kernel)

private theorem block2493 {env : Nat → Bool}
    (prior : PrefixSat database env 2493) : PrefixSat database env 2501 :=
  Rup.checkBlock_sound prior
    [
      [159, 161, 1697, 1657, 478, 1677, 270, 51, 1653, 1669, 378],
      [478, 913, 1677, 1721, 270, 399, 1653, 1753, 815],
      [1133, 1789, 1120, 1769, 2493, 1673, 755, 1657, 2494, 1697, 771, 1801, 270, 1653, 378, 815, 1112, 1669, 1753, 1749, 664, 399, 1713, 1721, 365, 893, 1729, 1761, 299, 191, 1773, 1745, 638],
      [1120, 1769, 1133, 1789, 2493, 1673, 755, 771, 1657, 1801, 2494, 1697, 2495, 1677, 473, 1238, 1701, 1741, 1348, 678, 1733, 1713, 77, 365, 1729],
      [77, 1733, 1348, 1701, 837, 1669, 736, 752, 1765, 1693, 920, 566, 1653],
      [159, 1673, 771, 1801, 1238, 1741, 678, 1713, 365, 1729, 2497, 1725, 657, 1669, 172, 837, 1653, 1701, 668],
      [833, 824, 1725, 1753, 989, 978, 395, 1749, 1769, 1721, 1112, 1125, 658, 1801, 1757, 1693, 779, 1434, 1833],
      [1112, 1801, 779, 1512, 1833]
    ] (by decide +kernel)

private theorem block2501 {env : Nat → Bool}
    (prior : PrefixSat database env 2501) : PrefixSat database env 2509 :=
  Rup.checkBlock_sound prior
    [
      [989, 978, 1749, 1769, 2500],
      [399, 763, 1753, 1673, 670, 460, 1709, 1733, 982, 844, 1677, 1661, 370],
      [982, 370, 1677],
      [755, 391, 1689],
      [2504, 1673, 2502, 1769, 1185, 1753, 670, 460, 1709, 1733, 2503, 835, 1661],
      [288, 579, 185, 1693, 1657, 1713, 1053, 1065, 1761, 1777, 919, 1697, 2504, 1673, 2505, 1653, 465, 1733, 75, 1725, 831, 1118, 1689, 1677, 665, 1661, 52, 366, 1669, 1709, 660, 289, 1685],
      [465, 660, 1733, 1685, 289],
      [2507, 1713, 181, 70, 183, 1689, 1701, 1729, 267, 830, 1677]
    ] (by decide +kernel)

private theorem block2509 {env : Nat → Bool}
    (prior : PrefixSat database env 2509) : PrefixSat database env 2517 :=
  Rup.checkBlock_sound prior
    [
      [72, 980, 1717],
      [2504, 1673, 919, 1761, 2509, 1713, 1053, 1729, 1195, 729, 1793],
      [2510, 909, 1737],
      [395, 1116, 1705, 1785, 1067],
      [2342, 569, 1729, 1665, 297, 665, 1765, 1661, 1121],
      [905, 915, 1753, 1745, 361, 1729, 294, 1741, 653, 1685, 984, 390, 1701],
      [361, 1117, 1745, 1725, 679, 1050, 1773],
      [61, 1677, 679, 78, 1773, 1737, 1050, 1179, 1725, 1793, 842, 1305, 1761]
    ] (by decide +kernel)

private theorem block2517 {env : Nat → Bool}
    (prior : PrefixSat database env 2517) : PrefixSat database env 2525 :=
  Rup.checkBlock_sound prior
    [
      [2514, 1673, 754, 390, 1661, 1685, 61, 653, 1677, 1741, 924, 1781, 2515, 1729, 668, 1653, 2516, 1745, 1252, 2461, 1793, 1725, 1179, 978, 1737, 1769, 763],
      [1050, 1773, 60, 1657, 569, 575, 1705, 1713, 989, 978, 1749, 1769, 1190, 763, 1693, 1737, 576, 1128, 255, 1653, 1685, 1701, 386],
      [2518, 1673, 1062, 1765, 1050, 1773, 59, 1657, 569, 575, 1705, 1713, 989, 905, 1749, 1753, 1190, 1693, 902, 1685, 750, 386, 1709, 1701, 990, 255, 1721, 1737, 395],
      [1050, 1773, 679, 1745, 1062, 1765, 2518, 1673, 2519, 1653, 576, 1693, 1190, 475, 1749, 1685, 989, 457, 1705],
      [1247, 452, 1713, 1785, 825, 255, 1657, 1737, 1067],
      [1050, 1062, 1773, 1765, 679, 1745, 2520, 1665, 665, 1693, 576, 1653, 902, 1685, 750, 758, 386, 1709, 1749, 1701, 2521, 1705, 978, 828, 837, 1769, 1737, 1741, 2501, 1697, 283, 1673, 844, 1733, 144, 1129, 1757, 1721, 1345, 1362, 458, 1813, 1825, 1761, 1257, 1391, 1753],
      [474, 1697, 570, 1653, 663, 1673, 283, 177, 1685, 1689, 660, 902, 912, 1713, 1765, 1733, 1127, 987, 1741],
      [912, 368, 1653]
    ] (by decide +kernel)

private theorem block2525 {env : Nat → Bool}
    (prior : PrefixSat database env 2525) : PrefixSat database env 2533 :=
  Rup.checkBlock_sound prior
    [
      [66, 289, 1689, 1721, 261, 1132, 1119, 1713, 1785, 1773, 497, 731, 1753],
      [474, 1697, 2523, 1669, 744, 1733, 2525, 1685, 912, 372, 1653],
      [912, 1653, 2524, 1717, 372, 1661, 162, 1677, 908, 1741, 1056, 1749, 756, 1709, 1068, 1789, 918, 1757, 831, 1689, 1241, 1729, 291, 1705, 1123, 1697, 265, 996, 42, 1673, 1777, 1713, 492, 1753, 650, 1657, 1055, 899, 1737],
      [981, 1713, 575, 492, 1689, 1753, 739],
      [912, 2524, 1653, 1717, 372, 1661, 162, 1677, 918, 908, 1757, 1741, 1068, 756, 1056, 1789, 1709, 1749, 2527, 1681, 473, 1657, 53, 1665, 1115, 673, 1737, 1721, 79, 1745, 962, 1833, 2528, 1673, 265, 1697, 1123, 1705, 291, 1315, 1729, 1769, 642, 1785, 848, 1713, 905, 1185, 1753],
      [569, 367, 1689],
      [2530, 1705, 915, 1745, 250, 1769, 1434, 1315, 1833],
      [1116, 1669, 50, 52, 266, 1677, 1661, 1693, 744, 380, 1242, 1701, 1653, 1725, 578]
    ] (by decide +kernel)

private theorem block2533 {env : Nat → Bool}
    (prior : PrefixSat database env 2533) : PrefixSat database env 2541 :=
  Rup.checkBlock_sound prior
    [
      [50, 52, 1677, 1661, 380, 672, 1653, 1717, 833],
      [189, 1729, 1242, 1725, 2533, 1669, 674, 1697, 365, 1713, 290, 1701, 642, 1757, 295, 1709, 1122, 1135, 1761, 1797, 296, 842, 1749, 1653, 1044],
      [569, 1665, 1067, 1055, 1785, 1753, 189, 1729, 2532, 1733, 2534, 1693, 260, 266, 1717, 1669, 672, 1661, 754, 1701, 642, 1757, 295, 918, 1709, 1677, 2479, 156, 1685],
      [2535, 569, 1055, 1673, 1665, 1753, 189, 917, 1729, 1713, 2342, 1697, 589, 1185, 1769],
      [557, 563, 1753, 1665, 1185, 161, 1769, 1673, 589],
      [557, 563, 1753, 1665, 917, 161, 1673],
      [298, 1757, 1234, 1661, 838, 1709, 1122, 1054, 1693, 1685, 46],
      [2538, 1729, 187, 1737, 161, 1673, 1179, 1793, 1193, 1785, 917, 1753, 601, 1817, 1479, 889, 1801, 1777, 1031, 401, 1849, 1761, 1629, 1865, 2539, 1733, 1116, 634, 1348, 1669, 1789, 1701, 266, 1458, 1693, 1661, 744]
    ] (by decide +kernel)

private theorem block2541 {env : Nat → Bool}
    (prior : PrefixSat database env 2541) : PrefixSat database env 2549 :=
  Rup.checkBlock_sound prior
    [
      [2538, 1729, 187, 1737, 161, 1673, 1193, 1785, 917, 1753, 2540, 1769, 2345, 1405, 1881, 1817, 1275],
      [187, 1737, 589, 1769, 1193, 1785, 917, 1753, 347, 1801, 2345, 1881, 397, 1761, 482, 1122, 1653, 1709, 668, 1136, 856, 292, 286, 1701, 1749, 1781, 1733, 1685, 360, 1608, 1717],
      [2538, 1729, 187, 1737, 1193, 1785, 397, 1761, 589, 1769, 917, 1753, 347, 137, 1801, 1777, 1493, 1473, 1857, 1841, 1593, 781, 1825, 1809, 2542, 1693, 266, 1669, 1236, 1749, 839, 1136, 1677, 1653, 374, 1232, 1661, 1765, 1140],
      [1058, 1046, 1749, 1789, 1251],
      [347, 719, 1753, 1833, 1487],
      [589, 1769, 2538, 1729, 187, 397, 1737, 1761, 1193, 1785, 2543, 1665, 2545, 1801, 1499, 1881, 1023, 2353, 1833, 1753, 1205, 137, 1777],
      [923, 1777, 725, 1809, 1403, 1705, 391, 1689, 1177, 1801, 1071, 1307, 1753],
      [2547, 1657, 2504, 1705, 569, 1689, 1191, 1777, 725, 1403, 1809]
    ] (by decide +kernel)

private theorem block2549 {env : Nat → Bool}
    (prior : PrefixSat database env 2549) : PrefixSat database env 2557 :=
  Rup.checkBlock_sound prior
    [
      [588, 182, 1765, 1725, 902],
      [582, 180, 1653, 1685, 2549],
      [273, 270, 1669, 1689, 51, 665, 1661],
      [981, 561, 567, 1757, 1737, 1681, 675, 493, 1729, 1697, 365],
      [380, 1693, 665, 1689, 376, 1685, 2552, 1713, 664, 671, 1697, 1741, 488, 283, 1114, 1737, 1709, 1793, 661, 927, 1681, 1753, 573, 982, 1705, 1721, 359],
      [488, 283, 1737, 1709, 654, 1681, 840, 573, 1753, 1705, 982, 359, 1721],
      [380, 376, 1693, 1685, 665, 1689, 2553, 1701, 2554, 1697, 657, 2426, 664, 1725, 1681, 1713, 910, 365, 992, 561, 1733, 1729, 1761, 1737, 75, 77, 1721, 1741, 458],
      [657, 664, 1725, 1713, 760, 981, 1757]
    ] (by decide +kernel)

private theorem block2557 {env : Nat → Bool}
    (prior : PrefixSat database env 2557) : PrefixSat database env 2565 :=
  Rup.checkBlock_sound prior
    [
      [272, 463, 1657, 1721, 825, 73, 1713],
      [750, 1709, 180, 1701, 378, 1669, 758, 1749, 396, 1741, 2557, 1681, 983, 1705, 1125, 288, 1697, 1729, 175, 1117, 1130, 1689, 1781, 1777, 592, 976, 1733],
      [750, 1709, 180, 1701, 378, 1669, 829, 838, 657, 1733, 1745, 1657, 487, 984, 1713, 1729, 992, 357, 1761],
      [1202, 1392, 1821],
      [378, 1669, 758, 1749, 750, 1709, 180, 1701, 2560, 1765, 979, 1721, 286, 1697, 829, 2559, 1733, 1725, 487, 2558, 1713, 1757, 981],
      [186, 1741, 992, 981, 1761, 1757, 357, 592, 1729, 1781, 75, 453, 1721],
      [644, 31, 1665, 1753, 990],
      [592, 1757, 973, 1789, 186, 1741, 2563, 1749, 758, 402, 1653, 1765, 2481, 1304, 1661]
    ] (by decide +kernel)

private theorem block2565 {env : Nat → Bool}
    (prior : PrefixSat database env 2565) : PrefixSat database env 2573 :=
  Rup.checkBlock_sound prior
    [
      [487, 492, 1653, 1753, 985, 739, 1689],
      [186, 1741, 2562, 1713, 664, 73, 1657, 1721, 984, 1729, 2565, 1693, 830, 1677, 1117, 1130, 1781, 1777, 2564],
      [1190, 552, 1773],
      [658, 575, 1665],
      [474, 1681, 2568, 1689, 747, 739, 1705, 1753, 917, 990, 1665],
      [44, 1701, 829, 838, 1733, 1745, 754, 652, 1669, 1717, 275, 266, 1653, 1681, 840],
      [754, 1669, 266, 1681, 1119, 972, 1773, 1793, 502],
      [44, 1701, 275, 266, 836, 1653, 1681, 1737, 910, 899, 1725, 1777, 822, 195, 1761]
    ] (by decide +kernel)

private theorem block2573 {env : Nat → Bool}
    (prior : PrefixSat database env 2573) : PrefixSat database env 2581 :=
  Rup.checkBlock_sound prior
    [
      [2430, 382, 1653],
      [739, 1753, 747, 1705, 839, 1749, 44, 1701, 2570, 1709, 2571, 1733, 820, 256, 259, 1769, 1745, 1685, 2572, 1669, 2573],
      [839, 1749, 830, 1729, 747, 739, 1705, 1753, 2574, 1697, 389, 1681, 266, 1669, 1236, 674, 1809, 1725, 1073, 746, 1761, 1701, 1358, 458, 1741],
      [838, 490, 1709, 1725, 152, 738, 1717, 1757, 918],
      [62, 1681, 2576, 1745, 984, 1729, 361, 830, 1713],
      [984, 1729, 830, 656, 1713, 1681, 361],
      [1699, 1697, 1678, 1677, 1663, 1661, 1703, 1701, 1675, 1673, 1666, 2425, 1665, 1706, 1705, 475, 1653, 1654, 1885, 2578, 1657, 1658, 473, 1887, 1681, 1682, 1890, 282, 663, 656, 1893, 1695, 1709, 1711, 1729, 1730, 2071, 585, 2077, 1753, 1755, 2082, 905, 2087, 1713, 1714, 664, 1189, 1175, 1670, 1769, 1771, 1809, 1810, 1896, 553, 1138, 1899, 1721, 1722, 1757, 1759, 1902, 185, 1054, 1042, 738, 1905, 1737, 1739, 1733, 1735, 1805, 1806, 1725, 1726, 141, 247, 1513, 1235, 1250, 74, 1761, 1762, 1781, 1782, 1829, 1830, 1813, 1814, 1785, 1787, 1717, 1719, 1085, 1144, 1047, 347, 454, 1857, 1859, 1833, 1835, 1689, 1690, 1801, 1802, 1777, 1778, 851, 1535, 96, 504, 939, 1557, 1797, 1799, 1873, 1874, 1817, 1819, 1741, 1743, 1843, 1867, 1100, 1584, 1089, 1624, 33, 1849, 1850, 1793, 1794, 1825, 1827, 1881, 1883, 1749, 1750, 1524, 1371, 618, 2341, 1486, 1765, 1767, 1861, 1863, 1853, 1854, 1790, 1406, 1388, 1643, 616, 1821, 1823, 1838, 1869, 1871, 1879, 225, 2332, 1846, 2327, 2322, 2317, 2312, 2307, 2302, 2297, 2292, 2287, 2282, 2277, 2272, 2267, 2262, 2257, 2252, 2247, 2242, 2237, 2232, 265, 2091, 2097, 2227, 1686, 2102, 2222, 1908, 2107, 2217, 1911, 2112, 2212, 1914, 2117, 2207, 1917, 2122, 1920, 2127, 1923, 2132, 1926, 2137, 1929, 2142, 1932, 2147, 1935, 2152, 1938, 2157, 1941, 2162, 1944, 2167, 1947, 2172, 1950, 2177, 1953, 2182, 1956, 2187, 1959, 2192, 1962, 2197, 1965, 2201, 1968, 1971],
      [488, 483, 1737, 1661, 654, 61, 1681, 1665, 276]
    ] (by decide +kernel)

private theorem block2581 {env : Nat → Bool}
    (prior : PrefixSat database env 2581) : PrefixSat database env 2589 :=
  Rup.checkBlock_sound prior
    [
      [60, 62, 1661, 1681, 473],
      [62, 276, 1665],
      [473, 1661, 2555, 376, 380, 1717, 1685, 1693, 2419, 1725, 152, 657, 1709, 1697, 283],
      [2555, 376, 380, 1717, 1685, 1693, 2419, 283, 1725, 1697, 657],
      [2583, 1701, 661, 668, 1709, 1729, 2584, 1661, 478, 1697, 365, 838, 1713, 1745, 664, 907, 1685, 1705, 748, 71, 1717],
      [487, 477, 1713, 1685, 2398, 178, 1681, 1701, 473],
      [829, 838, 1733, 1745, 2586, 1693, 572, 1126, 1113, 566, 1701, 1761, 1797, 1717, 1233, 908, 918, 1821, 1741, 1757, 186, 1341, 1174, 1725, 1829, 1813, 1482, 208, 1805],
      [483, 478, 1717, 1681, 566, 1693, 482, 477, 1713, 1685, 2398]
    ] (by decide +kernel)

private theorem block2589 {env : Nat → Bool}
    (prior : PrefixSat database env 2589) : PrefixSat database env 2597 :=
  Rup.checkBlock_sound prior
    [
      [482, 477, 1713, 1685, 2398, 1681, 473, 478, 1701, 1697, 176, 1669, 578, 657, 1725],
      [650, 730, 1753, 1789, 927, 683, 1793, 1761, 729],
      [2589, 1693, 2588, 572, 566, 1697, 1701, 1717, 2587, 473, 918, 1709, 1681, 1757, 43, 981, 1705, 1713, 579, 573, 664, 1729, 1689, 1685, 387, 556, 1721, 1733, 1119, 1773, 1349, 1797, 2590, 1725, 1076, 851, 1821, 1761, 1233],
      [473, 1681, 63, 276, 1685, 1653, 472, 2458, 1705, 1741, 837],
      [820, 829, 1769, 1709, 1365, 259, 556, 1837, 1721, 1757, 993, 1765, 1388, 1186, 1749, 1653, 472, 1125, 1705],
      [2592, 1701, 2573, 754, 1685, 1733, 2593, 1697, 478, 1681, 276, 1653, 472, 1705, 573, 177, 1689],
      [478, 1681, 573, 177, 1689],
      [746, 667, 1725]
    ] (by decide +kernel)

private theorem block2597 {env : Nat → Bool}
    (prior : PrefixSat database env 2597) : PrefixSat database env 2605 :=
  Rup.checkBlock_sound prior
    [
      [478, 1681, 2595, 579, 573, 1673, 1729, 1689, 1241, 1256, 179, 1789, 1809, 1713, 1041, 465, 1761, 1733, 683],
      [462, 1745, 999, 1789, 1298],
      [754, 1733, 478, 1681, 983, 994, 62, 1749, 1769, 1673, 584, 735, 1653, 1737, 465, 293, 1713],
      [983, 994, 1749, 1769, 1136, 1123, 1801, 1757, 1431, 1450, 1845, 1833, 1265, 1287, 1785, 1721, 339, 1258, 1817],
      [735, 2545, 1673],
      [589, 1745, 897, 1665, 1177, 1689, 1362, 1825, 877, 1865, 1087, 868, 1817, 1829, 1578, 125, 1725, 1833, 74, 1487, 1717, 1753, 631, 1454, 1773],
      [824, 30, 1717, 1749, 74, 673, 496, 1725, 1693, 1709, 366],
      [589, 1745, 897, 1665, 1177, 1689, 175, 1681, 478, 1677, 2602, 1757, 1110, 1653, 2603, 1753, 1487, 1833, 1434, 1693, 374, 370, 1669, 1709, 160, 286, 1685]
    ] (by decide +kernel)

private theorem block2605 {env : Nat → Bool}
    (prior : PrefixSat database env 2605) : PrefixSat database env 2613 :=
  Rup.checkBlock_sound prior
    [
      [589, 1745, 897, 1665, 1177, 1689, 175, 1681, 923, 2548, 1777, 1713, 1385, 1403, 587, 1049, 1849, 1809, 1761, 1729, 131, 1793, 2604, 1661, 60, 1669, 836, 818, 1701, 1741, 671, 1685, 1252, 1733, 736, 364, 1765, 1717, 698, 1233, 1821],
      [44, 752, 1693],
      [2606, 1701, 578, 1653, 376, 2426, 380, 1685, 1665, 1693, 475],
      [293, 836, 1713, 1665, 567],
      [567, 1713, 917, 907, 1753, 1745, 1307, 1291, 393, 1801, 1817, 1729, 933, 545, 1777],
      [1132, 1119, 1785, 1773, 1181, 1064, 1729, 1725, 1118],
      [670, 1709, 835, 1661, 51, 1677, 483, 1717, 566, 1693, 2610, 1721, 982, 993, 1753, 1765, 1052, 1040, 1725, 1813, 1257],
      [2611, 1653, 270, 1677, 488, 982, 1717, 1709, 748, 289, 1685]
    ] (by decide +kernel)

private theorem block2613 {env : Nat → Bool}
    (prior : PrefixSat database env 2613) : PrefixSat database env 2621 :=
  Rup.checkBlock_sound prior
    [
      [751, 1689, 567, 1713, 2612, 1733, 976, 1653, 270, 1677, 488, 982, 1717, 1709, 748, 1685, 671, 1133, 1741, 1789, 254, 245, 1502, 1729, 1765, 1761, 187, 1004, 684, 1745, 1809, 1793, 345],
      [1303, 1769, 403, 1753, 751, 1689, 567, 1713, 1189, 1697, 1559, 1873, 2613, 1669, 276, 1653, 670, 976, 998, 1709, 1733, 1741, 835, 982, 1661, 1677, 994, 742, 1725, 1685, 467],
      [1303, 1769, 403, 1753, 751, 1689, 567, 1713, 1189, 1697, 2614, 1777, 933, 1817, 1393, 1745, 393, 595, 1729, 1793, 1281, 1555, 1857],
      [187, 1589, 1745, 1809, 1411, 709, 1841],
      [1411, 725, 1841, 1809, 1543],
      [159, 161, 1697, 1657, 923],
      [161, 1681, 909, 919, 1737, 1761, 185, 187, 980, 1705, 1745, 1717, 74, 1725, 831, 462, 1653, 1685, 386, 984, 1701],
      [984, 1701, 382, 484, 1661]
    ] (by decide +kernel)

private theorem block2621 {env : Nat → Bool}
    (prior : PrefixSat database env 2621) : PrefixSat database env 2629 :=
  Rup.checkBlock_sound prior
    [
      [667, 660, 1725, 1713, 462, 183, 1705],
      [2621, 1697, 909, 919, 1737, 1761, 1053, 1713, 185, 1705, 907, 462, 1673, 1725, 980, 74, 1717],
      [909, 1737, 2504, 62, 1705, 1677, 474, 1661, 994, 820, 1769],
      [1535, 1089, 1873],
      [919, 1761, 1289, 1825, 1305, 1793, 909, 1737, 1407, 1689, 395, 1705, 1067, 1785, 2624, 1777, 345, 1403, 1809],
      [1055, 1705, 391, 2350, 1673],
      [909, 919, 1737, 1761, 1305, 1793, 2625, 1753, 2626, 1689, 1177, 1191, 1801, 1777, 1307, 345, 1673, 1809, 895, 1403, 1713, 1705, 185],
      [2627, 1697, 389, 1713, 660, 1685, 984, 1701, 484, 1661, 2573, 1693, 666, 67, 1689]
    ] (by decide +kernel)

private theorem block2629 {env : Nat → Bool}
    (prior : PrefixSat database env 2629) : PrefixSat database env 2637 :=
  Rup.checkBlock_sound prior
    [
      [2628, 1665, 2622, 1685, 2620, 1653, 984, 1701, 484, 1661, 2573, 1693, 176, 1677, 576, 1717, 909, 919, 1737, 1761, 1053, 1713, 185, 980, 1705, 1673, 907],
      [2628, 1665, 2622, 1685, 2620, 1653, 984, 1701, 484, 1661, 2573, 1693, 176, 1677, 576, 1717, 2629, 1697, 67, 1689, 645, 1773, 1006, 1817, 183, 1705, 907, 1673, 980, 1393, 1761, 1769, 1259, 1107, 1821],
      [2622, 1685, 984, 2620, 1701, 1653, 484, 1661, 2573, 1693, 176, 1677, 576, 1717, 2630, 1713, 1053, 1065, 1761, 1777, 1244],
      [2628, 1665, 2631],
      [382, 2573, 1653, 1693, 668, 176, 1673, 1677, 2493, 1689, 67, 1697, 464, 996, 1737, 1733, 2512, 1348, 1129, 1116, 1753, 1801, 1773, 1785, 201, 450, 1793],
      [176, 1677, 469, 914, 1697, 1741, 67, 1689, 161, 1673, 283, 668, 1709, 1653, 742],
      [1058, 2544, 1749, 1689, 807, 824, 1785, 1753, 197],
      [1244, 1777, 1259, 1821, 469, 914, 1697, 1741, 2635, 1653, 668, 1673, 465, 844, 1733]
    ] (by decide +kernel)

private theorem block2637 {env : Nat → Bool}
    (prior : PrefixSat database env 2637) : PrefixSat database env 2645 :=
  Rup.checkBlock_sound prior
    [
      [2632, 1681, 984, 1701, 1259, 1244, 1821, 1777, 1107, 1769, 2633, 1661, 2634, 1693, 2636, 1677, 172, 1653, 668, 1673, 465, 161, 1733, 1689, 844, 996, 1697],
      [2637, 1685, 660, 1697, 653, 1741, 2632, 1681, 1244, 499, 1777, 1781, 846, 1705, 462, 155, 1725, 1689, 842, 1653, 668, 732, 1673, 1749, 491, 1709, 265, 817, 1661],
      [2632, 1681, 2637, 1685, 653, 660, 1741, 1697, 2638, 1701, 837, 1705, 462, 155, 42, 1725, 1689, 1709, 842, 491, 1653, 1749, 748, 360, 1677, 1733, 464, 77, 1737],
      [2632, 1681, 984, 1685, 653, 660, 1741, 1697, 837, 1705, 462, 155, 1725, 1689, 75, 1733, 1129, 1116, 1773, 1785, 819, 1067, 1737],
      [75, 842, 1733, 1653, 668, 582, 1673, 1693, 465],
      [746, 665, 1661],
      [2641, 1725, 2642, 1693, 291, 582, 1705, 1653, 462, 386, 1685],
      [386, 390, 1653, 1733, 668, 1673, 465, 1693, 576, 176, 1677]
    ] (by decide +kernel)

private theorem block2645 {env : Nat → Bool}
    (prior : PrefixSat database env 2645) : PrefixSat database env 2653 :=
  Rup.checkBlock_sound prior
    [
      [155, 46, 1705, 1693, 291],
      [2632, 1681, 2639, 1717, 2640, 1701, 2644, 1685, 653, 660, 1741, 2643, 1689, 2645, 1697],
      [2644, 1685, 2550, 291, 582, 588, 1709, 1705, 1653, 1765, 462, 472, 1121, 1725, 1673, 1661, 75, 817, 1733, 1781, 1129, 1302, 1773],
      [2647, 1693, 665, 1661, 1121, 754, 1765, 1733, 297, 1129, 1753, 1773, 455],
      [2632, 1681, 2640, 1701, 2644, 1685, 653, 660, 1741, 1697, 2645, 1689, 2648],
      [824, 982, 1653, 1709, 748],
      [834, 678, 1713],
      [837, 1705, 678, 1769, 1287, 1120, 1833, 1737, 1262, 819, 1773]
    ] (by decide +kernel)

private theorem block2653 {env : Nat → Bool}
    (prior : PrefixSat database env 2653) : PrefixSat database env 2661 :=
  Rup.checkBlock_sound prior
    [
      [657, 1697, 1131, 663, 1729, 1681, 649, 478, 1757, 1661, 586, 1296, 1733],
      [566, 1693, 392, 1725, 657, 1196, 1182, 1697, 1797, 1781, 2653, 1673, 283, 1661, 473, 659, 1681, 1689, 173],
      [2561, 659, 1717],
      [2655, 1665, 264, 482, 1713],
      [838, 1745, 1126, 1761, 1053, 357, 1729],
      [919, 1761, 357, 1729, 1053, 2627, 1665],
      [173, 2657, 1665],
      [2658, 1721, 275, 1677, 979, 1765, 677, 1737, 464, 899, 147, 1717, 1777, 1729, 992, 2624, 1761, 1825, 1289]
    ] (by decide +kernel)

private theorem block2661 {env : Nat → Bool}
    (prior : PrefixSat database env 2661) : PrefixSat database env 2669 :=
  Rup.checkBlock_sound prior
    [
      [838, 1745, 2659, 1657, 2658, 1721, 829, 1733, 1132, 1785, 2660, 1665, 897, 1705, 1299, 1769, 547, 2440, 1793, 1685, 1134, 64, 1741, 1677, 560, 1717, 758, 981, 1749, 1757, 1125],
      [829, 1733, 2659, 1657, 2661, 1669, 374, 754, 1677, 1701, 64, 1685, 653, 2452, 1741],
      [62, 63, 1665, 1685, 472, 1705, 747, 2511, 1721],
      [153, 747, 1705],
      [909, 1737, 2504, 1705, 838, 1661, 484, 1701, 44, 1693, 474, 1677, 2663, 1669, 744, 1733, 295, 1757, 1359, 1174, 1813],
      [2664, 1721, 2658, 909, 1745, 1737, 838, 2504, 1661, 1705, 484, 474, 1701, 1677, 44, 1693, 384, 2665, 1653],
      [909, 1737, 391, 1705, 1067, 1785, 2658, 897, 1713, 1665, 581],
      [1055, 1753, 917, 581, 1665]
    ] (by decide +kernel)

private theorem block2669 {env : Nat → Bool}
    (prior : PrefixSat database env 2669) : PrefixSat database env 2677 :=
  Rup.checkBlock_sound prior
    [
      [64, 1685, 278, 62, 1653, 1669, 376],
      [838, 1661, 474, 1677, 64, 1685, 2669, 1665, 472, 672, 1653, 1717, 748],
      [1041, 1809, 1358, 1741, 974, 1653, 472, 370, 1685, 1677, 64],
      [909, 919, 1737, 1761, 391, 1705, 1055, 1067, 1753, 1785, 1467, 1487, 1865, 1833, 2667, 1745, 2668, 1713, 2670, 1709, 1122, 42, 1693, 1701, 484, 1661, 2671, 1665, 836, 1669, 1340, 754, 1765, 1733, 1620],
      [575, 1713, 654, 1653, 278, 272, 1677, 1669, 370, 464, 378, 1693, 1717, 1685, 1115, 653, 1789, 1741, 1121, 594, 1765],
      [575, 1713, 2673, 1709, 829, 838, 1733, 1745, 361, 1729, 1193, 1179, 1785, 1793, 1134, 1252, 1741, 1685, 974, 984, 1653, 1701, 272, 382, 1669],
      [978, 989, 1769, 1749, 255, 252, 1701, 1761, 668, 992, 1729, 1717, 361, 464, 1244, 1745, 1677, 1777, 380, 195, 1693, 1753, 821, 1391, 1765, 1825, 1260],
      [2674, 1661, 569, 1705, 575, 1713, 272, 1653, 2675, 1725, 485, 1685, 372, 376, 1701, 1677, 469, 1717, 184, 981, 1733, 1757, 1060]
    ] (by decide +kernel)

private theorem block2677 {env : Nat → Bool}
    (prior : PrefixSat database env 2677) : PrefixSat database env 2685 :=
  Rup.checkBlock_sound prior
    [
      [653, 1741, 186, 1733, 1060, 1048, 1757, 1781, 1249],
      [2672, 1681, 569, 1705, 2504, 1737, 2674, 1661, 575, 1713, 2676, 1669, 61, 1677, 469, 1717, 2522, 1725, 2677, 1685, 485, 490, 1653, 1745, 386, 361, 1701, 1729, 984],
      [2672, 1681, 575, 569, 1713, 1705, 2504, 1737, 2674, 1661, 2678, 1709, 654, 1653, 278, 272, 1677, 1669, 469, 1717, 750, 2522, 1685, 1725, 1115, 842, 1789, 1761, 1353, 1509, 1781, 1845, 1318],
      [2649, 672, 1745],
      [42, 654, 1705, 1737, 2504],
      [2679, 1665, 2672, 1681, 365, 1729, 2680, 1717, 469, 1677, 833, 1653, 668, 1701, 2681, 1709, 388, 748, 1693, 1685, 910, 995, 1733, 1773, 76, 819, 1737],
      [391, 2536, 1705],
      [255, 252, 1701, 1761, 405, 1244, 1777]
    ] (by decide +kernel)

private theorem block2685 {env : Nat → Bool}
    (prior : PrefixSat database env 2685) : PrefixSat database env 2693 :=
  Rup.checkBlock_sound prior
    [
      [2680, 1717, 2683, 1737, 1179, 1793, 2684, 1749, 491, 989, 1709, 1705, 654, 1653, 472, 172, 1685],
      [1193, 252, 1785, 1749, 897, 989, 1705],
      [2685, 1745, 2646, 1761, 2686, 1737, 391, 1705, 1067, 897, 1785],
      [2672, 1681, 2679, 1665, 365, 1729, 2680, 1717, 469, 1677, 2682, 1725, 2687],
      [391, 2683, 1705, 1745, 1067, 897, 1785],
      [897, 907, 1785, 1713, 1193, 365, 1729],
      [1264, 978, 1781, 1769, 1104, 1608, 1087, 1677, 1717, 1865, 2650, 1504, 1685],
      [1165, 1849, 1391, 1825, 1409, 1833, 1377, 1809, 1543, 1841, 2691, 1661, 1366, 1773, 1638, 440, 1741, 1813, 35, 98, 96, 318, 1733, 1821, 1805, 1837, 690, 338, 1789]
    ] (by decide +kernel)

private theorem block2693 {env : Nat → Bool}
    (prior : PrefixSat database env 2693) : PrefixSat database env 2701 :=
  Rup.checkBlock_sound prior
    [
      [2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 1193, 1729, 365, 1713, 1397, 1801, 1479, 1499, 1817, 1881, 775, 1377, 1753, 1809, 143, 205, 1761, 1793, 1409, 1165, 1833, 1849, 1413, 1777, 2692, 1725, 842, 1653, 654, 1422, 1709, 1805, 72, 96, 1717, 1813, 464, 1244, 1480, 1677, 1701, 1733, 683, 962, 1789],
      [2672, 1681, 2679, 1665, 365, 1713, 2693, 1785, 2689, 1737, 2690, 1705, 974, 654, 1741, 1709, 72, 1717, 464, 1677, 830, 392, 1693],
      [2672, 1681, 2679, 1665, 365, 1713, 2689, 1737, 2690, 1705, 2694, 1653, 833, 482, 1717, 1693, 72, 830, 665, 1709, 1677, 1661, 370],
      [2672, 1681, 2679, 1665, 2689, 1737, 464, 1717, 72, 1709, 654, 1653, 482, 1693, 665, 366, 1661],
      [2693, 1785, 2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 365, 1713, 2695, 1725, 2696, 1677, 830, 1693, 482, 1653, 974, 654, 1741, 1709, 756, 764, 384, 1685, 1773, 1661, 178, 53, 1701, 1669, 819],
      [2689, 1737, 1179, 1793, 927, 1753, 982, 1709, 72, 1717, 824, 2650, 1653, 1685, 668, 984, 1701],
      [668, 974, 1701, 1741, 984, 756, 1685],
      [984, 828, 1685, 1669, 477, 269, 1693]
    ] (by decide +kernel)

private theorem block2701 {env : Nat → Bool}
    (prior : PrefixSat database env 2701) : PrefixSat database env 2709 :=
  Rup.checkBlock_sound prior
    [
      [477, 1252, 1693, 1733, 269, 1116, 1669],
      [2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 2697, 1729, 2698, 1713, 1179, 1793, 2693, 1785, 2699, 1653, 2700, 1701, 2701, 1685, 178, 1693, 269, 1669, 2688, 2573, 1661],
      [2672, 1681, 2679, 1665, 2689, 1737, 2697, 1729, 1179, 1793, 2693, 1785, 2690, 1705, 2698, 1713, 2702, 1709, 654, 982, 1653, 1753, 2700, 2701, 1242, 1701, 1685, 1693, 269, 1669, 2688, 2573, 1661],
      [2697, 1729, 2693, 1785, 2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 2703, 1677, 464, 2696, 1717, 1713, 2649, 1669, 992, 981, 1761, 1757, 2686, 543, 1661, 1809, 53, 1138, 1653],
      [2697, 1729, 2693, 1785, 2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 668, 654, 1701, 1709, 984, 828, 2699, 1685, 1669, 1677, 162, 372, 1661],
      [2672, 1681, 2679, 1665, 2689, 1737, 2690, 1705, 2693, 1785, 2697, 1729, 1179, 1793, 2704, 1725, 2705, 1653, 2700, 2701, 833, 842, 1701, 1685, 1717, 1761, 74, 386, 1713, 1669, 543, 981, 1809, 1757, 1138],
      [824, 833, 1753, 1725, 1242],
      [2706, 1745, 2672, 1681, 2679, 1665, 2689, 1737, 269, 1693, 482, 1713, 365, 1729, 1193, 1785, 2707, 1717, 672, 992, 1661, 1761, 838, 1122, 1709]
    ] (by decide +kernel)

private theorem block2709 {env : Nat → Bool}
    (prior : PrefixSat database env 2709) : PrefixSat database env 2717 :=
  Rup.checkBlock_sound prior
    [
      [482, 477, 1713, 1685, 386, 1701, 828, 42, 1705],
      [2708, 1669, 2706, 1745, 2672, 1681, 2679, 1665, 2689, 1737, 672, 1661, 838, 1709, 2709, 1693, 370, 2503, 1677, 1753, 993, 1765, 821, 640, 1729, 1793, 1193, 927, 1785, 1713, 1116, 1121, 1733, 1741, 754, 908, 1701],
      [2672, 1681, 2710, 1717, 833, 1725, 824, 1753, 2679, 1665, 2689, 1737, 464, 1677, 2708, 1669, 993, 152, 1765, 1701, 640, 746, 1793, 1661, 927, 2688, 1713],
      [2672, 1681, 2710, 1717, 824, 1753, 2679, 1665, 2689, 1737, 464, 1677, 2708, 1669, 2706, 1745, 2711, 1709, 838, 1661, 2688, 1713, 927, 830, 1793, 1729, 1179],
      [2672, 1681, 2679, 1665, 2689, 1737, 2710, 1717, 2712, 1693, 482, 2707, 1713, 1785, 365, 1193, 1729],
      [2706, 1745, 2672, 1681, 2679, 1665, 2689, 1737, 2713, 1653, 654, 1709, 838, 1661, 672, 1717, 464, 1677, 384, 1693, 748, 1685, 2688, 1669, 2419, 266, 1725, 1705, 2675],
      [2672, 1681, 2679, 1665, 2689, 1737, 2706, 1745, 2713, 1653, 654, 1709, 838, 1661, 672, 1717, 464, 1677, 748, 384, 1685, 1693, 2714, 1713, 830, 839, 1729, 1749, 1193, 1179, 668, 1785, 1793, 1701, 995, 1773, 810, 900, 246, 1809, 1733, 1761, 409, 295, 1777, 1757, 454],
      [575, 1665, 1193, 1179, 1785, 1793, 927, 1753, 351, 1769, 1299, 1705, 897, 1043, 1745, 1801, 1197]
    ] (by decide +kernel)

private theorem block2717 {env : Nat → Bool}
    (prior : PrefixSat database env 2717) : PrefixSat database env 2725 :=
  Rup.checkBlock_sound prior
    [
      [351, 557, 1769, 1705, 1299],
      [2715, 1721, 2716, 1729, 575, 1665, 2717, 1753, 927, 917, 1793, 1705, 1165, 1299, 1849, 1769, 1413, 547, 1777, 1745, 1183],
      [2715, 1721, 575, 1665, 2716, 1729, 2718, 1785, 1397, 1801, 1197, 1745, 2690, 145, 1705, 1753, 927, 1793, 1165, 547, 1849, 1769, 1413, 1315, 1777, 1833, 1169],
      [1315, 197, 411, 201, 1833, 1761, 1817, 1793, 1637, 1603, 721, 1881, 1865, 1825, 327, 609, 1849],
      [1197, 1387, 773, 1665, 1841, 1809, 1551],
      [830, 1677, 474, 990, 1130, 1661, 1709, 1725, 366],
      [2719, 1681, 899, 1777, 2715, 1721, 591, 1729, 1397, 1801, 2720, 1769, 2721, 1745, 547, 1793, 927, 1665, 2722, 1693, 492, 1733, 256, 36, 34, 250, 1709, 1725, 1741, 1757, 396],
      [2669, 848, 1661, 1749, 983]
    ] (by decide +kernel)

private theorem block2725 {env : Nat → Bool}
    (prior : PrefixSat database env 2725) : PrefixSat database env 2733 :=
  Rup.checkBlock_sound prior
    [
      [2724, 1677, 474, 1661, 820, 994, 1769],
      [474, 990, 1661, 1709, 820, 256, 1769, 1745, 197, 1122, 1761],
      [2715, 1721, 492, 1733, 2726, 1677, 2669, 64, 1661, 1685, 829, 259, 1709],
      [2669, 278, 284, 1661, 1653, 1701, 996, 43, 1733, 1709, 829],
      [2719, 1681, 899, 1777, 2715, 1721, 2723, 1705, 917, 1665, 2727, 1693, 2728, 1677, 474, 990, 1661, 1709, 370, 366, 1653, 1725, 996, 2725, 1733],
      [1250, 366, 1725],
      [474, 1661, 899, 1777, 829, 1709, 256, 1745, 2730, 1693, 1122, 1135, 1761, 1797, 401, 1224, 1729, 1857, 1415],
      [2729, 1753, 2719, 1681, 899, 1777, 2715, 1721, 474, 1661, 2731, 1733, 996, 1132, 1653, 1669, 487, 374, 1693]
    ] (by decide +kernel)

private theorem block2733 {env : Nat → Bool}
    (prior : PrefixSat database env 2733) : PrefixSat database env 2741 :=
  Rup.checkBlock_sound prior
    [
      [2719, 1681, 899, 1777, 2732, 1677, 2669, 278, 64, 848, 1661, 1653, 1685, 1749, 996, 740, 1733, 1717, 820, 1128, 1769],
      [829, 259, 1709],
      [2734, 1733, 996, 1132, 1653, 1669, 482, 472, 1693, 1705, 754, 828, 1701],
      [64, 1685, 2735, 1661, 658, 1693, 482, 1653, 996, 384, 1733, 1709, 259],
      [1197, 773, 1801, 1809, 1043, 1395, 1705],
      [2719, 1681, 899, 1777, 2715, 1721, 2729, 1753, 2733, 1665, 2736, 1677, 474, 464, 1661, 1717, 2735, 1685, 2737, 1745, 907, 145, 1705, 1729, 984, 1701, 71, 682, 1709, 1757, 256, 1054, 1733],
      [1283, 1413, 1849],
      [2739, 1705, 897, 1467, 1745, 1753, 2737]
    ] (by decide +kernel)

private theorem block2741 {env : Nat → Bool}
    (prior : PrefixSat database env 2741) : PrefixSat database env 2749 :=
  Rup.checkBlock_sound prior
    [
      [474, 464, 1254, 1224, 1661, 1717, 1741, 1797, 1154, 1478, 1821],
      [2715, 1721, 2669, 278, 64, 1661, 1653, 1685, 996, 2734, 1733],
      [2719, 1681, 899, 1777, 2715, 1721, 2738, 1785, 1557, 1865, 2740, 1665, 2742, 1677, 464, 1717, 474, 1661, 1535, 1873, 1467, 1753, 351, 1043, 1769, 1801, 1254, 2741, 1741, 1857, 1128, 974, 2439, 1685, 1653, 1729, 1504, 742, 145, 1781, 1709, 1745, 847],
      [2715, 1721, 2719, 1681, 899, 1777, 2738, 1785, 1557, 1865, 2740, 1665, 2742, 1677, 474, 1661, 2743, 1705, 1299, 1769, 351, 820, 1753, 1733, 591, 492, 1729, 1693, 2722],
      [474, 1661, 899, 1777, 1557, 351, 1865, 1753, 591, 990, 1729, 1709, 147, 1332, 370, 1745, 1797, 1693, 1135],
      [899, 1777, 996, 1653, 464, 1717, 474, 1661, 2745, 1785, 1132, 1669, 374, 285, 1693],
      [899, 1777, 2742, 1677, 464, 1717, 474, 1661, 2744, 1713, 2715, 1721, 820, 1733, 996, 1653, 2746, 1705, 355, 1753, 990, 1709, 750, 370, 1685, 1693, 2440, 646, 1745, 1741, 1135, 1239, 1797],
      [2561, 1653, 996, 576, 1733, 1669, 829, 981, 1709, 1757, 42, 675, 1701]
    ] (by decide +kernel)

private theorem block2749 {env : Nat → Bool}
    (prior : PrefixSat database env 2749) : PrefixSat database env 2757 :=
  Rup.checkBlock_sound prior
    [
      [151, 994, 1729, 1725, 2748, 1693, 366, 1709, 829, 2662, 1733, 1653, 996],
      [2468, 996, 1725, 1733, 366, 829, 1709],
      [2750, 1653, 750, 2662, 1709],
      [2744, 1713, 2715, 1721, 899, 1777, 2742, 1677, 474, 464, 1661, 1717, 2747, 1769, 1128, 1685, 2749, 1705, 2751, 1693, 2561, 288, 1653, 1729, 996, 485, 1733, 1725, 36],
      [464, 1717, 2752, 1681, 654, 576, 1709, 1669, 2676],
      [182, 979, 1701, 1765, 458, 588, 1741],
      [464, 1717, 2752, 1681, 2674, 1661, 2744, 1713, 2715, 1721, 2753, 1653, 272, 1669, 2522, 1725, 842, 1761, 2754, 1709, 750, 1122, 1685, 1745, 1128, 2440, 1769],
      [2755, 1693, 464, 1717, 2752, 1681, 569, 1705, 2744, 1713, 2715, 1721, 654, 1653, 272, 750, 1669, 1685, 156, 259, 1701, 1733, 2517]
    ] (by decide +kernel)

private theorem block2757 {env : Nat → Bool}
    (prior : PrefixSat database env 2757) : PrefixSat database env 2765 :=
  Rup.checkBlock_sound prior
    [
      [2752, 1681, 2674, 1661, 2715, 1721, 464, 1717, 2755, 1693, 2756, 1709, 2676, 990, 979, 1669, 1753, 1765, 2522, 1074, 1725, 1813, 1235],
      [2674, 1661, 2757, 1677, 278, 61, 1653, 1669, 654, 2676, 1709],
      [2752, 1681, 2758],
      [1193, 1785, 658, 1693, 384, 388, 1653, 1725, 2707, 1717, 992, 672, 1761, 1745, 2686],
      [2759, 1665, 2744, 1713, 365, 1729, 1179, 1793, 2715, 1721, 2760, 1661, 53, 1134, 838, 829, 1653, 1741, 1745, 1733, 269, 463, 1252, 1693, 1701, 1685, 178],
      [1134, 1741, 463, 974, 653, 1701, 1653, 1685, 382],
      [2759, 1665, 2744, 1713, 365, 1729, 1179, 1793, 1193, 1785, 2715, 1721, 2761, 1669, 2762, 1661, 658, 1693, 384, 174, 1653, 1685, 477],
      [2763, 1709, 654, 1653, 2759, 1665, 2744, 1713, 365, 1729, 1179, 1793, 1193, 1785, 2715, 1721, 2762, 1661, 658, 172, 1693, 1685, 477]
    ] (by decide +kernel)

private theorem block2765 {env : Nat → Bool}
    (prior : PrefixSat database env 2765) : PrefixSat database env 2773 :=
  Rup.checkBlock_sound prior
    [
      [2759, 1665, 2744, 1713, 365, 1729, 1193, 1785, 2763, 1709, 654, 1653, 2764, 1669, 269, 1693, 2707, 1717, 992, 981, 1761, 1757, 1122, 543, 1745, 1809, 2690, 1138, 1705],
      [2744, 1713, 2759, 1665, 365, 1729, 1193, 1785, 2765, 1677, 464, 1717, 992, 1761, 543, 1809, 981, 1757, 269, 1138, 1693, 1705, 477, 2690, 1685, 1745, 750, 672, 1709, 1661, 838],
      [2765, 1677, 464, 1717, 2759, 1665, 2744, 1713, 365, 1729, 2766, 1653, 668, 53, 1701, 1661, 372, 672, 1685, 1745, 984],
      [2759, 1665, 2744, 1713, 2715, 1721, 365, 1729, 1193, 1179, 1785, 1793, 2765, 1677, 464, 1717, 2767, 1669, 2762, 1661, 658, 672, 1693, 1745, 576, 2690, 1653, 1705, 477, 828, 1685, 1701, 386],
      [2744, 1713, 2715, 1721, 2759, 1665, 2768, 1681, 899, 1777, 1065, 1729, 149, 1705, 846, 1741, 653, 1685, 64, 1677, 474, 464, 1661, 1717, 2751, 285, 1693],
      [2715, 1721, 2744, 1713, 2759, 1665, 2768, 1681, 899, 1777, 1065, 1729, 149, 147, 1705, 1745, 2739, 1395, 1197, 1785, 1809, 1801, 2769, 1669, 1132, 1256, 1733, 1749, 36, 1112, 1725, 1653, 1130, 53, 1677, 1661, 64, 376, 1685],
      [2715, 1721, 658, 1693, 2770, 1737, 477, 1653, 376, 372, 1677, 1701, 474, 469, 1681, 1717, 668, 661, 1729, 1709, 365, 1713, 2668, 71, 1705],
      [897, 1067, 1785]
    ] (by decide +kernel)

private theorem block2773 {env : Nat → Bool}
    (prior : PrefixSat database env 2773) : PrefixSat database env 2781 :=
  Rup.checkBlock_sound prior
    [
      [2715, 1721, 658, 1693, 2770, 1737, 474, 469, 1681, 1717, 672, 1745, 2772, 1705, 763, 1769, 978, 1725, 760, 752, 1757, 1701, 981, 290, 1713],
      [652, 994, 1717, 1725, 1128, 657, 1685],
      [363, 1721, 1191, 1777, 818, 1741, 1177, 1801, 735, 1769, 157, 1681, 1254, 1677, 2774, 1661, 489, 2607, 1701, 1725, 44, 1118, 1693, 1729, 380, 656, 1653],
      [1254, 822, 1677, 1761, 384, 1126, 1693],
      [735, 1769, 2775, 1697, 1393, 1817, 363, 1721, 1191, 1777, 1411, 1841, 1635, 1873, 709, 1809, 1177, 1801, 1330, 1805, 96, 1813, 818, 1741, 826, 844, 1709, 1733, 976, 1653, 1136, 1480, 1749, 1725, 2776, 1681, 1589, 1713, 470, 1693, 825, 380, 1677],
      [363, 1721, 1177, 1801, 1191, 1777, 735, 1769, 818, 1741, 2775, 1697, 1411, 1393, 1841, 1817, 1635, 1873, 1330, 709, 1805, 1809, 96, 1813, 2777, 1661, 666, 652, 1693, 1717, 1220, 483, 1128, 1753, 1677, 1685, 411, 678, 475, 1785, 1713, 1653, 816, 758, 1749],
      [2778, 1669, 363, 1721, 735, 1769, 666, 652, 1693, 1717, 1128, 1685, 2573, 475, 1701, 1653, 44, 378, 1697, 1677, 483],
      [470, 475, 1713, 1685, 1002, 1128, 1757, 1717, 740, 454, 1749, 1697, 1136]
    ] (by decide +kernel)

private theorem block2781 {env : Nat → Bool}
    (prior : PrefixSat database env 2781) : PrefixSat database env 2789 :=
  Rup.checkBlock_sound prior
    [
      [2778, 1669, 2779, 1661, 59, 1653, 363, 1721, 1177, 1801, 1191, 1777, 735, 1769, 2780, 1693, 384, 279, 1709, 1681, 826, 157, 1697],
      [576, 570, 279, 1717, 1701, 1681, 904, 157, 1757, 1697, 1002, 1136, 1713, 1749, 825],
      [363, 1721, 735, 1769, 1177, 1801, 2778, 1669, 2779, 1661, 59, 1653, 2781, 1677, 2782, 1693, 470, 475, 1713, 1685, 1002, 1128, 1757, 1717, 459, 980, 1697, 1761, 826, 1126, 1709],
      [1128, 1717, 459, 1697, 595, 389, 1110, 1123, 1793, 1729, 1809, 1749, 1444, 988, 1733, 1701, 360],
      [2783, 1745, 363, 1721, 735, 1769, 470, 475, 1713, 1685, 48, 1128, 1681, 1717, 2784, 1757, 991, 1669, 160, 158, 1661, 1701, 914, 827, 1741],
      [59, 374, 1661],
      [160, 1685, 263, 560, 1681, 1741, 994, 1239, 1725, 1797, 1196],
      [157, 657, 1681, 1725, 994]
    ] (by decide +kernel)

private theorem block2789 {env : Nat → Bool}
    (prior : PrefixSat database env 2789) : PrefixSat database env 2797 :=
  Rup.checkBlock_sound prior
    [
      [160, 370, 1685, 1709, 2788, 1697, 595, 289, 1793, 1733, 1240],
      [595, 844, 1793, 1733, 1240],
      [157, 44, 1681, 1701, 489, 827, 1741],
      [2783, 1745, 363, 1721, 735, 1769, 2785, 1653, 2786, 1669, 2789, 1661, 2791, 1697, 844, 2790, 1733, 1685, 987, 158, 1741, 1701, 827],
      [744, 1701, 489, 827, 1741],
      [363, 1721, 2792, 1693, 666, 1661, 2783, 1745, 735, 1769, 844, 2790, 1733, 1685, 48, 1681, 2793, 1669, 59, 279, 1653],
      [59, 279, 1653],
      [2783, 1745, 363, 1721, 735, 1769, 2792, 1693, 666, 1661, 2794, 1697, 157, 1681, 2795, 1669, 2793, 1733, 298, 1757, 459, 1249, 1717, 1781, 1128, 1685, 657, 1525, 1725, 1853, 752, 1384, 1701, 1709, 180]
    ] (by decide +kernel)

private theorem block2797 {env : Nat → Bool}
    (prior : PrefixSat database env 2797) : PrefixSat database env 2805 :=
  Rup.checkBlock_sound prior
    [
      [2796, 1677, 380, 1653, 363, 1721, 735, 1769, 2793, 1733, 844, 1697, 2607, 1725, 657, 912, 1685],
      [2796, 1677, 735, 1769, 380, 1653, 2797, 1681, 157, 1697, 844, 1733, 744, 987, 1701, 1741, 827],
      [2796, 1677, 2783, 1745, 363, 1721, 735, 1769, 2798, 1693, 2791, 1697, 2790, 1685, 1128, 376, 1717, 1653, 566],
      [2799, 1669, 59, 1653, 2796, 1677, 2783, 1745, 735, 1769, 470, 475, 1713, 1685, 1128, 1717, 740, 991, 1749, 1757, 1123, 1342, 1697, 1825, 1203],
      [2796, 1677, 2783, 1745, 363, 1721, 735, 1769, 2799, 1669, 59, 1653, 2800, 1693, 2795, 174, 1681, 1685, 157, 1128, 1697, 1717, 595, 844, 740, 1793, 1733, 1749, 1116, 680, 1123, 1785, 1777, 1757, 1559, 991, 1873, 1713, 1465],
      [735, 1769, 478, 483, 1681, 1717, 994, 1725, 746, 738, 1701, 1757, 258, 991, 1713],
      [735, 1769, 2802, 1697, 157, 44, 1681, 1701, 994, 746, 1725],
      [2796, 1677, 2801, 1661, 363, 1721, 666, 1693, 2803, 1669, 735, 1769, 44, 2788, 1701, 1685, 827, 572, 265, 1741, 1653, 1709, 756]
    ] (by decide +kernel)

private theorem block2805 {env : Nat → Bool}
    (prior : PrefixSat database env 2805) : PrefixSat database env 2813 :=
  Rup.checkBlock_sound prior
    [
      [735, 363, 1769, 1721, 2783, 1745, 2796, 1677, 2801, 1661, 666, 1693, 2803, 1669, 2804, 1697, 595, 478, 483, 1793, 1681, 1717, 1533, 994, 566, 1881, 1725, 1653, 1376, 470, 475, 1813, 1713, 1685, 1439, 1040, 368, 1789, 1765, 1701, 1298],
      [2599, 746, 1725],
      [488, 1717, 836, 1669, 2806, 1661, 844, 59, 1733, 1653, 465, 475, 1713, 1685, 991, 740, 1757, 1749, 1123],
      [475, 1685, 748, 154, 1709],
      [488, 1717, 2807, 1701, 2808, 1653, 566, 1669, 59, 1661, 478, 1681, 670, 994, 1709, 1725, 152],
      [744, 1669, 59, 174, 1653, 1685, 384, 740, 1709, 1749, 41, 1123, 1713, 1757, 991],
      [2805, 1737, 488, 1717, 2809, 1693, 659, 1661, 844, 1733, 2810, 1701, 836, 1669, 2795, 1681, 913, 923, 1721, 1777, 1116, 1385, 1785, 1849, 1319],
      [2811, 1677, 2805, 1737, 59, 2795, 1653, 1681, 2782, 913, 48, 1801, 1721, 1685, 1177, 2790, 1745]
    ] (by decide +kernel)

private theorem block2813 {env : Nat → Bool}
    (prior : PrefixSat database env 2813) : PrefixSat database env 2821 :=
  Rup.checkBlock_sound prior
    [
      [2811, 1677, 2805, 1737, 2812, 1661, 659, 666, 1717, 1721, 576, 913, 1653, 1681, 378, 994, 1685, 1725, 1062, 902, 1765],
      [2805, 1737, 2813, 1669, 836, 1701, 2811, 1677, 659, 666, 1717, 1721, 913, 1681, 994, 1725, 831, 261, 1653, 1713, 656, 389, 1729],
      [2805, 1737, 2813, 1669, 836, 1701, 2814, 1661, 844, 744, 1733],
      [475, 1653, 987, 976, 1741, 1777, 742, 923, 1709, 1681, 670],
      [158, 156, 1669, 1709, 2786, 1048, 1653, 1781, 470, 564, 1713, 1725, 389, 681, 1729, 1753, 1181, 1250, 1785],
      [2815, 1693, 2811, 1677, 2805, 1737, 844, 1733, 2816, 1685, 47, 1681, 2817, 1701, 836, 1669, 2786, 1653, 470, 1713, 389, 1729, 1195, 988, 977, 1793, 1745, 1773, 1533, 1555, 1411, 854, 1881, 1857, 1841, 1809, 1217, 333, 1825],
      [160, 47, 1669, 1681, 2786, 994, 1653, 1725, 746, 564, 1701],
      [2805, 1737, 2811, 1677, 2815, 1693, 2818, 1661, 2819, 1685, 475, 2816, 1653, 1733, 370, 1709, 670, 289, 1681, 1721, 913]
    ] (by decide +kernel)

private theorem block2821 {env : Nat → Bool}
    (prior : PrefixSat database env 2821) : PrefixSat database env 2829 :=
  Rup.checkBlock_sound prior
    [
      [2805, 1737, 923, 1777, 976, 1733, 913, 1721, 48, 2786, 1685, 1669, 289, 263, 1709, 1717, 750],
      [2805, 1737, 2821, 1677, 488, 478, 1717, 1661, 263, 59, 1669],
      [2820, 1769, 2805, 1737, 913, 923, 1721, 1777, 1287, 1833, 2822, 1653, 470, 475, 1713, 1685, 1049, 47, 1729, 1677, 187, 1144, 488, 478, 1745, 1781, 1717, 1661, 817, 748, 1709],
      [475, 1685, 470, 1713, 488, 1717, 2808, 740, 1701, 1749, 836, 1123, 1669, 1757, 991],
      [991, 980, 1757, 1761, 1110, 599, 1809],
      [836, 158, 1701],
      [2823, 1681, 2805, 1737, 470, 475, 1713, 1685, 389, 1729, 1181, 1785, 2824, 1677, 2826, 1669, 2825, 1717, 840, 831, 1753, 1725, 1250],
      [2786, 59, 1677, 1661, 488, 2806, 1717, 1701, 154, 2492, 1685]
    ] (by decide +kernel)

private theorem block2829 {env : Nat → Bool}
    (prior : PrefixSat database env 2829) : PrefixSat database env 2837 :=
  Rup.checkBlock_sound prior
    [
      [2805, 1737, 2823, 1681, 2827, 1653, 670, 1709, 2828, 1669, 836, 1701, 656, 1729, 389, 1713, 41, 1717, 488, 1677, 2826, 750, 1685],
      [750, 758, 1709, 1749, 670, 825, 1681, 1713, 923, 671, 1777, 1741, 818],
      [2805, 1737, 836, 1701, 2829, 1693, 2830, 1717, 659, 1661, 744, 1733, 835, 1709, 670, 289, 1681, 1721, 913],
      [744, 752, 1733, 1725, 835, 558, 1709, 1749, 586, 1123, 1757],
      [2805, 1737, 836, 1701, 2829, 1693, 2831, 1653, 2832, 1661, 666, 659, 1721, 1717, 913, 1681, 831, 840, 1725, 1753, 983, 1749, 1123, 1136, 1757, 1801, 498, 1243, 1777, 1781, 1385, 545, 1849, 1729, 1368, 834, 1713],
      [372, 162, 1661],
      [2805, 1737, 836, 1701, 2829, 1693, 2833, 1685, 48, 1681, 2834, 1653, 656, 1729, 389, 834, 1713],
      [2829, 1693, 2820, 1769, 2805, 1737, 836, 1701, 2835, 1677, 488, 1717, 659, 1661, 380, 744, 752, 1653, 1733, 1725, 835, 1356, 912, 1709, 1801, 1685, 2654, 670, 1741, 1681, 1238]
    ] (by decide +kernel)

private theorem block2837 {env : Nat → Bool}
    (prior : PrefixSat database env 2837) : PrefixSat database env 2845 :=
  Rup.checkBlock_sound prior
    [
      [2836, 1669, 2829, 1693, 2820, 1769, 2805, 1737, 488, 1717, 659, 1661, 59, 2795, 1653, 1681, 384, 913, 1709, 1721, 835, 1303, 1733, 1785, 1116],
      [2837, 1677, 2836, 1669, 2829, 1693, 2820, 1769, 2805, 1737, 576, 279, 570, 1717, 1681, 1701, 659, 913, 1661, 1721, 2782, 904, 1287, 1801, 1757, 1833, 991, 1520, 1713, 1749, 825],
      [976, 556, 1777, 1757, 498],
      [2805, 1737, 2829, 1693, 2836, 1669, 2837, 1677, 2838, 1653, 59, 1661, 378, 659, 1685, 1717, 48, 1681, 670, 1709, 2839, 1733, 912, 922, 1725, 1773, 983, 734, 1749, 1741, 188],
      [836, 386, 1669],
      [2805, 1737, 2840, 1697, 157, 1681, 670, 1709, 265, 1685, 750, 1677, 2841, 1701, 44, 42, 918, 908, 1693, 1713, 1757, 1741, 666, 1054, 1042, 678, 1721, 1733, 1805, 1769, 553, 1255, 1745],
      [59, 1669, 836, 1701, 44, 42, 2606, 1693, 1713, 1725, 744, 664, 1733, 1685, 912],
      [2840, 1697, 157, 1681, 2805, 1737, 670, 1709, 2843, 1661, 265, 2842, 1685, 1717, 659, 1693, 44, 1701, 836, 382, 1669]
    ] (by decide +kernel)

private theorem block2845 {env : Nat → Bool}
    (prior : PrefixSat database env 2845) : PrefixSat database env 2853 :=
  Rup.checkBlock_sound prior
    [
      [2844, 1653, 2840, 1697, 157, 1681, 2805, 1737, 475, 1693, 279, 1669, 836, 657, 664, 1701, 1725, 1713, 2606, 153, 1661, 1721, 666],
      [157, 1681, 44, 1693, 279, 1669, 372, 368, 2834, 1661, 1717, 1677, 265, 908, 1709, 1741, 756],
      [746, 1725, 293, 983, 1749],
      [840, 73, 1176, 1753, 1721, 1805, 1250, 1357, 1785, 1765, 723, 1140, 1817],
      [470, 1713, 293, 1749, 2848, 1717, 748, 991, 1677, 1757, 904],
      [470, 1713, 2849, 1709, 262, 1721, 489, 1741, 1114, 1192, 1793, 1781, 1195, 817, 1729, 1745, 187],
      [2805, 1737, 2840, 1697, 157, 1681, 2844, 1653, 2845, 1685, 2846, 1701, 836, 1669, 279, 1693, 470, 1713, 2847, 1661, 2850, 1725, 831, 1717, 991, 1757, 904, 1677, 748, 1709, 262, 358, 1721, 1741, 489],
      [831, 1717, 45, 1701, 904, 1677, 748, 1709, 262, 358, 1721, 1741, 489]
    ] (by decide +kernel)

private theorem block2853 {env : Nat → Bool}
    (prior : PrefixSat database env 2853) : PrefixSat database env 2861 :=
  Rup.checkBlock_sound prior
    [
      [59, 1653, 470, 1713, 2851, 1705, 480, 1685, 831, 822, 1717, 1761, 991, 1757, 2852, 1697, 389, 1729, 1181, 1785, 925, 1745, 826, 1126, 1709],
      [470, 1713, 389, 1729, 1181, 1785, 925, 1265, 1250, 1745, 1845, 1753, 826, 840, 681, 1709, 1717, 1781, 1284],
      [2851, 1705, 59, 1653, 480, 1685, 2853, 1725, 2854, 1697, 45, 2850, 1701],
      [59, 1653, 470, 1713, 2851, 1705, 480, 1685, 2855, 1737, 1059, 1047, 1753, 1785, 925, 1250, 1745, 1725, 831, 822, 1717, 1761, 991, 1126, 1757, 1709, 2852, 826, 1697],
      [978, 989, 1769, 1749, 740, 1717, 1128, 488, 1737],
      [1059, 1047, 1753, 1785, 1250],
      [2851, 1705, 59, 1653, 480, 470, 1685, 1713, 2856, 1681, 46, 48, 1697, 1677, 2857, 1725, 2858, 1737, 913, 923, 1721, 1777, 183, 1049, 1729],
      [480, 1685, 49, 376, 1677]
    ] (by decide +kernel)

private theorem block2861 {env : Nat → Bool}
    (prior : PrefixSat database env 2861) : PrefixSat database env 2869 :=
  Rup.checkBlock_sound prior
    [
      [49, 46, 1677, 1697, 566, 488, 1717],
      [2861, 1685, 2851, 1705, 566, 1717, 488, 1697, 664, 1713, 905, 361, 1753, 1729, 294, 1071, 1741, 1801, 1238],
      [2851, 1705, 1071, 1801, 1177, 1163, 1721, 1857, 990, 1456, 1709, 1781, 817],
      [2851, 1705, 2858, 1737, 2859, 1669, 2860, 1653, 2861, 1685, 490, 1745, 2862, 1677, 2863, 1753, 905, 1713, 664, 671, 1697, 1741, 913, 826, 560, 1721, 1709, 1717, 73],
      [2864, 1681, 2851, 1705, 2858, 1737, 2859, 1669, 905, 1250, 1713, 1785, 1181, 1729, 389, 185, 1697, 1721, 664, 723, 1685, 1817, 262, 1140, 1709, 1765, 979],
      [2864, 1681, 2851, 1705, 2858, 1737, 2859, 1669, 2865, 1753, 585, 2863, 1729, 1745, 1181, 925, 1785],
      [2851, 1705, 585, 1071, 1729, 1801, 1181, 1785, 925, 2348, 1745, 1721, 1163, 1132, 1857, 1733, 1456, 1781, 817, 1709, 670, 1048, 1653, 1685, 480],
      [2859, 1669, 2851, 1705, 2858, 1737, 2864, 1681, 2866, 1677, 2867, 1753, 905, 1250, 1713, 1785, 1181, 1729, 389, 185, 1697, 1721, 664, 1685, 376, 262, 1653, 1709, 670]
    ] (by decide +kernel)

private theorem block2869 {env : Nat → Bool}
    (prior : PrefixSat database env 2869) : PrefixSat database env 2877 :=
  Rup.checkBlock_sound prior
    [
      [389, 1729, 2851, 1705, 1181, 1195, 1785, 1793, 925, 1114, 1745, 1741, 826, 671, 998, 1709, 1685, 1653, 70, 372, 1701],
      [2851, 1705, 905, 1713, 2859, 1669, 2868, 1725, 650, 1697, 389, 1729, 2869, 1737, 1047, 1785, 925, 1745, 826, 143, 1709, 1761, 1126],
      [2868, 1725, 2859, 1669, 2851, 1705, 650, 1697, 2870, 1681, 2860, 978, 989, 1653, 1769, 1749, 844, 1733, 987, 976, 1741, 1777, 560, 923, 1717, 1737, 1176, 1128, 32, 1805, 1685, 1745, 1255],
      [2851, 1705, 2859, 1669, 2868, 1725, 2871, 1753, 1059, 1071, 1737, 1801, 2867, 1681, 2860, 978, 989, 1653, 1769, 1749, 399, 1112, 1721, 1697, 913],
      [923, 1777, 976, 1733, 844, 835, 1769, 1709, 978, 69, 1725, 1701, 752],
      [760, 752, 1757, 1701, 578, 1677, 48, 904, 1685, 1717, 180, 750, 1709],
      [650, 1753, 1112, 1071, 1801],
      [2872, 1693, 2851, 1705, 2860, 1653, 2874, 1725, 978, 989, 1769, 1749, 2875, 1697, 2873, 844, 1737, 1733, 1059, 1047, 987, 1753, 1785, 1741, 925, 32, 1745]
    ] (by decide +kernel)

private theorem block2877 {env : Nat → Bool}
    (prior : PrefixSat database env 2877) : PrefixSat database env 2885 :=
  Rup.checkBlock_sound prior
    [
      [2876, 1681, 2872, 1693, 2851, 1705, 2869, 389, 1737, 1729, 1047, 656, 1785, 1701, 925, 69, 1745, 1709, 826],
      [2876, 1681, 2851, 1705, 1059, 2867, 1737],
      [2851, 1705, 2878, 1753, 905, 1713, 2876, 1681, 2872, 1693, 2877, 1697, 650, 664, 1725, 1685, 760, 752, 1757, 1701, 578, 1677, 904, 1717, 182, 288, 1709, 1729, 262, 461, 1721, 1749, 1234, 1360, 1817],
      [650, 1725, 760, 1757, 904, 1717, 182, 288, 1709, 1729, 262, 461, 1721, 1749, 1234, 1360, 1817],
      [2872, 1693, 2851, 1705, 2876, 1681, 2878, 1753, 905, 1713, 2879, 1653, 480, 380, 1685, 1677, 372, 1701, 2880, 1697, 389, 69, 1729, 1709, 988, 826, 1745],
      [2881, 1669, 59, 1653, 2872, 1693, 2795, 1681, 2851, 1705, 480, 1685, 48, 1677, 384, 1709, 826, 835, 1745, 1733, 925, 1785, 1047, 1116, 1737, 1721, 913],
      [2881, 1669, 59, 1653, 2872, 1693, 2795, 1681, 2851, 1705, 480, 1685, 48, 1677, 384, 1709, 2882, 1697, 262, 1721, 905, 1713, 1189, 1175, 1769, 1809, 978, 1073, 1725, 1761, 980, 1717, 582, 74, 1741, 1729, 1114, 456, 1793, 1749, 1000],
      [2851, 1705, 2872, 1693, 2881, 1669, 2795, 59, 1681, 1653, 480, 1685, 48, 1677, 384, 1709, 2882, 1697, 262, 1721, 2883, 1753, 1059, 1071, 1737, 1801, 399, 1177, 1238, 1769, 1745, 1741, 189, 80, 1729, 1749, 456]
    ] (by decide +kernel)

private theorem block2885 {env : Nat → Bool}
    (prior : PrefixSat database env 2885) : PrefixSat database env 2893 :=
  Rup.checkBlock_sound prior
    [
      [2884, 1661, 666, 1693, 2851, 1705, 1059, 1071, 1737, 1801, 1177, 2348, 1745, 1785, 915, 189, 1116, 1713, 1729, 1733, 1061, 1049, 754, 1761, 1777, 1701, 980, 1248, 1717],
      [2851, 1705, 2885, 1753, 905, 1713, 2884, 1661, 666, 1693, 1061, 1049, 1761, 1777, 980, 1191, 1717, 1745, 1248, 1701, 988, 2573, 1685],
      [1665, 1673, 2884, 1661, 666, 1693, 2851, 1705, 2885, 1753, 905, 1713, 2886, 1729, 185, 183, 1737, 1697, 1047, 2858, 46, 1785, 1725, 1685, 925, 2730, 746, 1745, 1747, 2579],
      [2884, 1661, 2851, 1705, 652, 1177, 1717, 1801, 1071, 1753, 905, 1713, 183, 74, 1697, 1725, 650],
      [2851, 1705, 2888, 1745, 915, 925, 1713, 1785, 185, 1047, 1737],
      [2851, 1705, 915, 925, 1713, 1785, 1049, 1047, 1777, 1737, 923, 1697, 46, 664, 1685],
      [1673, 1665, 2884, 1661, 2851, 1705, 666, 1693, 2887, 1669, 2889, 1729, 2890, 1745, 1191, 1177, 1777, 1801, 1049, 1071, 1713, 1753, 905],
      [361, 147, 1697, 1737, 913]
    ] (by decide +kernel)

private theorem block2893 {env : Nat → Bool}
    (prior : PrefixSat database env 2893) : PrefixSat database env 2901 :=
  Rup.checkBlock_sound prior
    [
      [1061, 1761, 903, 1697, 262, 664, 1685],
      [2893, 1713, 915, 2892, 1745],
      [2851, 1705, 905, 915, 1753, 1745, 1059, 1071, 1737, 1801, 1163, 1483, 1857, 1817, 1456, 808, 1781],
      [262, 664, 1685],
      [2884, 1661, 2851, 1705, 483, 1677, 48, 1685, 480, 750, 1653],
      [2851, 1705, 2894, 1729, 2895, 1713, 2896, 1697, 913, 903, 1737, 1761, 1059, 1047, 769, 1753, 1785, 1793, 1475, 640, 1833, 1765, 1364],
      [2884, 1661, 478, 2897, 1677, 1717, 48, 659, 1685, 1693, 2573],
      [1673, 1665, 2884, 1661, 2851, 1705, 2891, 1721, 468, 1701, 2898, 1669, 2899, 1697, 262, 1685, 480, 382, 1653]
    ] (by decide +kernel)

private theorem block2901 {env : Nat → Bool}
    (prior : PrefixSat database env 2901) : PrefixSat database env 2909 :=
  Rup.checkBlock_sound prior
    [
      [2851, 1705, 2884, 1661, 265, 1685, 480, 1653, 282, 382, 378, 1693, 1701, 1677, 656, 2492, 1729, 1717, 585, 2479, 1753, 1757, 905, 738, 1713, 1725, 1189, 490, 74, 1769, 1745, 1721, 553],
      [2884, 1661, 2851, 1705, 265, 1685, 2901, 1669, 657, 664, 1725, 1713, 490, 905, 2895, 1745, 1753, 1721, 1177, 1071, 1801],
      [2884, 1661, 666, 2889, 1693, 1729, 370, 656, 1677, 1701, 572],
      [2902, 1697, 2884, 1661, 2851, 1705, 480, 1653, 2903, 1721, 2895, 1713, 671, 389, 1741, 1729, 742, 656, 1677, 1701, 483, 572, 1717, 1693, 659],
      [977, 988, 1773, 1745, 845, 1737, 1059, 145, 1753],
      [2904, 1685, 2902, 1697, 2884, 1661, 2851, 1705, 2895, 1713, 389, 1729, 2905, 1701, 656, 1653, 2834, 368, 1677, 1717, 483],
      [2902, 1697, 2884, 1661, 2904, 1685, 2906, 1721, 666, 2889, 2903, 1693, 1729, 1653, 160, 1677, 483, 1717, 652, 368, 1745, 1701, 988],
      [389, 585, 1713, 1753, 905]
    ] (by decide +kernel)

private theorem block2909 {env : Nat → Bool}
    (prior : PrefixSat database env 2909) : PrefixSat database env 2917 :=
  Rup.checkBlock_sound prior
    [
      [2851, 1705, 905, 915, 1753, 1745, 1071, 1177, 1801],
      [1047, 1181, 1737],
      [1673, 1665, 2884, 1661, 2851, 1705, 2900, 1681, 2902, 1697, 2907, 1669, 282, 1693, 2908, 1729, 2910, 1785, 925, 1745, 652, 1717, 483, 1677, 374, 2730, 1653, 1753, 840],
      [1059, 840, 1737, 1653, 670],
      [2884, 1661, 2851, 1705, 2910, 1785, 925, 1745, 652, 1717, 2912, 1753, 905, 1713, 71, 1701, 656, 1653, 480, 831, 1685, 1725, 1250, 1693, 285, 1669, 162, 1677, 756, 908, 1741],
      [71, 1248, 1701],
      [2913, 1681, 2884, 1661, 2851, 1705, 1061, 1049, 1761, 1777, 2914, 1717, 659, 652, 980, 1693, 1745, 1669, 2890],
      [2851, 1705, 2913, 1681, 2915, 1713, 915, 2909, 1745, 1721, 2892]
    ] (by decide +kernel)

private theorem block2917 {env : Nat → Bool}
    (prior : PrefixSat database env 2917) : PrefixSat database env 2925 :=
  Rup.checkBlock_sound prior
    [
      [2916, 1729, 2884, 1661, 2851, 1705, 905, 915, 2909, 1753, 1745, 1721, 1059, 1071, 585, 652, 990, 1737, 1801, 1681, 1717, 1677, 1238, 294, 1741],
      [72, 71, 1721, 1701, 468],
      [2917, 1713, 2916, 1729, 2884, 1661, 2851, 1705, 2918, 1717, 659, 652, 1693, 1745, 925, 1785, 1047, 1737, 187, 1721, 468, 913, 1701, 1697, 46, 1685, 664, 2573, 1669],
      [925, 773, 1785, 1777, 137, 1761, 1085, 1469, 1857],
      [1673, 1665, 2851, 1705, 2884, 1661, 2911, 1709, 2916, 1729, 2917, 1713, 2919, 1681, 585, 2908, 1753, 1697, 1189, 1175, 1769, 1809, 2920, 1745, 652, 553, 1717, 1721, 72],
      [159, 1697, 982, 826, 1677, 1661, 48, 2493, 1685],
      [1366, 645, 1773],
      [1673, 2921, 573, 1681, 2922, 1709, 638, 1801, 1566, 1865, 1495, 1785, 1047, 1587, 1737, 1881, 2618, 949, 1777, 1761, 137]
    ] (by decide +kernel)

private theorem block2925 {env : Nat → Bool}
    (prior : PrefixSat database env 2925) : PrefixSat database env 2933 :=
  Rup.checkBlock_sound prior
    [
      [2921, 573, 1681, 1673, 1047, 642, 1737, 1757, 1120, 991, 1685, 1669, 48, 1064, 1677],
      [1673, 2921, 573, 1681, 2922, 1709, 72, 1717, 159, 1697, 70, 1701, 183, 1729, 2923, 1661, 978, 1725, 2924, 1773, 2925, 1785, 1495, 1865, 1591, 1537, 1817, 1777, 1438, 1741, 846, 1669, 50, 1064, 1677],
      [72, 1717, 1454, 1677, 478, 1661, 978, 1725, 388, 1064, 1693, 1669, 1126, 2509, 1761],
      [1673, 2921, 573, 1681, 2922, 1709, 72, 1717, 159, 1697, 70, 1701, 183, 1729, 2926, 1841, 1543, 1809, 881, 1849, 2927, 1773, 810, 638, 1737, 1801, 2618, 1120, 1566, 1777, 1685, 1865, 1495, 1528, 1785, 1781, 24],
      [709, 1873, 1497, 1793, 1297, 349, 1761],
      [1673, 2921, 573, 1681, 159, 1697, 183, 1729, 2928, 1769, 1411, 1841, 1543, 1809, 2929, 1777, 1395, 2618, 1737],
      [1559, 1497, 1785, 1793, 133],
      [1673, 2921, 573, 1681, 159, 1697, 183, 1729, 2930, 1753, 1059, 1071, 1737, 1801, 2618, 399, 1777, 1769, 2931, 1873, 1627, 1589, 1841, 1809, 2929]
    ] (by decide +kernel)

private theorem block2933 {env : Nat → Bool}
    (prior : PrefixSat database env 2933) : PrefixSat database env 2941 :=
  Rup.checkBlock_sound prior
    [
      [1537, 945, 1865],
      [1673, 2921, 573, 1681, 159, 1697, 1120, 1094, 980, 1685, 1821, 1669, 48, 698, 1677, 1765, 478, 1052, 1661, 1725, 978],
      [1673, 2921, 573, 1681, 159, 1697, 183, 1729, 2934, 1717, 72, 488, 1709, 1677, 456, 270, 48, 1749, 1653, 1685, 758],
      [2932, 1745, 1673, 2921, 573, 1681, 159, 1697, 183, 1729, 1589, 1025, 1809, 1825, 881, 1313, 1849, 1761, 2933, 1785, 1047, 1737, 135, 2935, 1793],
      [1297, 135, 1761],
      [1673, 2921, 573, 1681, 159, 1697, 183, 1729, 72, 488, 1709, 1677, 456, 270, 48, 1749, 1653, 1685, 758],
      [2932, 1745, 1673, 2921, 573, 1681, 159, 1697, 183, 1729, 2936, 1873, 1559, 1785, 1047, 1737, 2937, 1793, 1561, 1539, 1881, 1857, 1587, 1801, 2938, 1717, 1120, 1685, 48, 988, 1677, 1701, 478, 1238, 1268, 1661, 1741, 1797, 978, 1000, 837, 1484, 1725, 1749, 1669, 1821, 752, 1354, 1292, 1218, 1693, 1709, 1813, 1761, 1139],
      [183, 1729, 595, 1793, 1297, 1761, 980, 1669, 50, 1677, 478, 982, 1661, 1709, 844, 2790, 70, 1733, 1685, 1701, 364]
    ] (by decide +kernel)

private theorem block2941 {env : Nat → Bool}
    (prior : PrefixSat database env 2941) : PrefixSat database env 2949 :=
  Rup.checkBlock_sound prior
    [
      [2932, 1745, 1673, 2921, 573, 1681, 159, 1697, 399, 1753, 2940, 1717, 72, 488, 1709, 1677, 270, 48, 1653, 1685, 750],
      [1673, 2921, 573, 1681, 159, 1697, 2939, 1769, 2941, 1737, 1059, 1047, 1753, 1785, 1495, 1537, 1865],
      [2921, 573, 1681, 1673, 2932, 1745, 2942, 1777, 2618, 1737, 1059, 1395, 1753, 1809, 1543, 781, 1841],
      [397, 409, 1729, 1793, 1297],
      [1673, 2921, 159, 1697, 2493, 478, 1685, 1677, 48],
      [2921, 573, 1681, 2945, 1661, 1673, 159, 1697, 2943, 1721, 913, 903, 1737, 1761, 1059, 1047, 1753, 1785, 1475, 1495, 1833, 1865, 1537, 1777, 1395, 1809, 2944, 1745, 826, 1709, 70, 1126, 1701, 1693, 828, 1669, 1364, 744, 1765, 1733, 1612],
      [399, 2617, 1753],
      [826, 1709, 913, 1721, 76, 289, 1729, 1685, 353, 48, 1761, 1677, 1126, 388, 1693]
    ] (by decide +kernel)

private theorem block2949 {env : Nat → Bool}
    (prior : PrefixSat database env 2949) : PrefixSat database env 2957 :=
  Rup.checkBlock_sound prior
    [
      [1673, 2921, 573, 1681, 159, 1697, 2946, 1713, 561, 1737, 913, 1721, 2618, 1777, 2945, 1661, 826, 1709, 2947, 1769, 978, 1725, 2948, 1733, 976, 1653, 270, 465, 1677, 1693, 388],
      [1559, 1537, 2933, 1873, 1865, 1825, 1025, 1495, 1729, 1753, 189],
      [913, 1721, 978, 2937, 1725, 1793, 1000, 1354, 1749, 1709, 816, 292, 1677, 1733, 488, 1116, 1717, 1669, 1052],
      [844, 2790, 1733, 1685, 976, 1116, 48, 1653, 1669, 1677, 376],
      [2921, 573, 1681, 2945, 1661, 1673, 159, 1697, 2946, 1713, 561, 1737, 2618, 1777, 913, 1721, 2949, 1745, 2950, 1785, 2952, 1769, 978, 1725, 76, 189, 1733, 1753, 976, 1116, 460, 1653, 1669, 1693, 270, 380, 1677],
      [2921, 1673, 573, 1681, 159, 1697, 2945, 1661, 2946, 1713, 561, 1737, 2618, 913, 1777, 1721, 2949, 1745, 2950, 1785, 2952, 1769, 978, 1725, 2953, 1729, 2951, 2937, 1765, 1793, 495, 1000, 1354, 1685, 1749, 1709, 48, 988, 292, 1677, 1701, 1733, 488, 360, 1717],
      [976, 1116, 1653, 1669, 376],
      [835, 292, 1709]
    ] (by decide +kernel)

private theorem block2957 {env : Nat → Bool}
    (prior : PrefixSat database env 2957) : PrefixSat database env 2965 :=
  Rup.checkBlock_sound prior
    [
      [2945, 1661, 1673, 2921, 159, 1697, 2954, 1705, 2952, 1769, 735, 1737, 2956, 1733, 976, 1653, 270, 1677, 488, 2955, 1717, 1685, 1120],
      [2945, 1661, 1673, 2921, 159, 1697, 2954, 1705, 976, 1116, 1653, 1669, 270, 1677, 2955, 380, 1685, 1693, 900, 263, 910, 1773, 1717, 1725, 1204, 1105, 1829],
      [2945, 1661, 1673, 2921, 159, 1697, 2954, 1705, 2957, 1745, 826, 1709, 2958, 1733, 844, 289, 1769, 1685, 735, 48, 462, 1737, 1677, 1725, 488, 388, 76, 1717, 1693, 1729, 260],
      [1673, 2921, 159, 1697, 2954, 1705, 913, 363, 1737],
      [993, 647, 1765],
      [2921, 1673, 159, 1697, 2945, 1661, 2960, 1721, 2954, 1705, 2959, 1785, 1303, 1769, 844, 1733, 976, 1653, 270, 1677, 1559, 1873, 561, 1713, 1589, 1809, 1110, 1757, 2961, 1709, 384, 1060, 1693, 1685, 910, 2790, 678, 1725, 1745, 1741, 1118, 34, 1729],
      [2960, 1721, 2945, 1661, 1673, 2921, 159, 1697, 2954, 1705, 2959, 1785, 1559, 1303, 1873, 1769, 844, 1733, 976, 1653, 270, 1677, 2962, 1737, 403, 1753, 551, 982, 1729, 1709, 2616, 384, 1713, 1693, 465],
      [1411, 1126, 1841, 1761, 1473]
    ] (by decide +kernel)

private theorem block2965 {env : Nat → Bool}
    (prior : PrefixSat database env 2965) : PrefixSat database env 2973 :=
  Rup.checkBlock_sound prior
    [
      [384, 1693, 2964, 1745, 2790, 595, 1685, 1793, 756, 1114, 1741],
      [844, 1733, 987, 1741, 1114, 1127, 1793, 1765, 595, 1247, 1745, 1773, 1411, 34, 1841, 1729, 1338],
      [1673, 2954, 1705, 2921, 159, 1697, 2945, 1661, 2960, 1721, 2963, 1777, 2618, 1737, 561, 1713, 735, 1769, 2966, 1653, 2961, 2965, 1709],
      [2954, 1705, 2921, 1673, 159, 2945, 1697, 1661, 2960, 1721, 2963, 1777, 2618, 1737, 561, 735, 1713, 1769, 2966, 1653, 270, 2967, 1677],
      [2921, 2968, 1681, 276, 1669, 270, 1677, 1673, 844, 376, 380, 1733, 1685, 1693, 2790, 910, 1745, 1725, 826, 822, 1709, 1761, 1126],
      [483, 1717, 748, 1685, 289, 678, 1733, 1741, 146, 1749, 1136, 1801, 1348, 1701, 898, 1781, 1396, 1131, 1805, 1729, 1198, 257, 1693],
      [2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 270, 276, 1677, 1669, 2969, 1661, 483, 994, 1717, 1725, 822, 1761, 2970, 1709, 982, 993, 1753, 1765, 1040, 1813, 1257, 1693, 554, 152, 1741, 1701, 494],
      [467, 1685, 993, 148, 1765, 1733, 1247, 1054, 1773, 1757, 645, 298, 1745]
    ] (by decide +kernel)

private theorem block2973 {env : Nat → Bool}
    (prior : PrefixSat database env 2973) : PrefixSat database env 2981 :=
  Rup.checkBlock_sound prior
    [
      [2921, 2968, 1681, 567, 1713, 2954, 1705, 2971, 1653, 994, 1725, 467, 1685, 678, 1741, 1673, 483, 1717, 2972, 1709, 663, 1701, 178, 382, 1693, 1669, 566],
      [2971, 1653, 2968, 1681, 2954, 1705, 2921, 1673, 994, 1725, 467, 1685, 2973, 1677, 51, 378, 1669],
      [2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2971, 1653, 2974, 1661, 844, 2966, 1733, 1737, 987, 670, 1741, 1709, 1114, 826, 1793, 1745, 595],
      [670, 987, 1709, 1741, 826, 1114, 1745, 1793, 393, 1195, 1729],
      [1673, 2954, 1705, 2975, 1721, 363, 1737, 2921, 2968, 1681, 567, 1713, 844, 1733, 2976, 1653, 270, 276, 1677, 1669, 488, 376, 380, 1717, 1685, 1693, 678, 1741, 1127, 554, 1765],
      [37, 146, 1729, 1749, 1131, 1123, 1781, 1757, 1243],
      [2610, 1132, 1777, 1785, 933, 1181, 1817, 1729, 1393, 393, 1745],
      [2954, 1705, 2968, 1681, 2977, 1661, 994, 1725, 1673, 2975, 1721, 363, 1737, 2921, 567, 1713, 270, 276, 831, 1677, 1669, 1717, 2979, 1733, 37, 2978, 1729, 1741, 393, 671, 1745, 1685, 462]
    ] (by decide +kernel)

private theorem block2981 {env : Nat → Bool}
    (prior : PrefixSat database env 2981) : PrefixSat database env 2989 :=
  Rup.checkBlock_sound prior
    [
      [2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2975, 1721, 363, 1737, 2977, 1661, 994, 1725, 2980, 1653, 670, 467, 1709, 1685, 678, 1741, 742, 1677, 483, 1717, 148, 1733, 2979, 1054, 1669, 1757, 991],
      [276, 980, 1653, 1761, 670, 467, 1709, 1725, 835, 296, 1661, 1749, 983],
      [1132, 1119, 1785, 1773, 1181, 1064, 1729, 1725, 393, 462, 1745],
      [735, 1737, 488, 1717, 1120, 1685, 2982, 1669, 2983, 1721, 1303, 1785, 1181, 1729, 76, 393, 1725, 1745, 462],
      [2954, 1705, 1673, 2981, 1769, 735, 1737, 2921, 2968, 1681, 567, 1713, 2984, 1677, 270, 1653, 670, 1709, 835, 1661, 51, 370, 1669, 1693, 378, 1685, 2982, 467, 922, 1717, 1725, 1773, 983, 734, 1749, 1741, 188],
      [2985, 1733, 2954, 1705, 1673, 2981, 1769, 735, 1737, 2921, 2968, 1681, 567, 1713, 488, 1677, 270, 1653, 670, 2976, 1709, 1661, 2839, 750, 1685],
      [2981, 1769, 2954, 1705, 1673, 735, 1737, 2921, 2986, 1717, 1120, 1685, 2985, 1733, 2968, 1681, 567, 1713, 270, 1653, 670, 2976, 1709, 1661, 556, 51, 1757, 1669, 991],
      [670, 2976, 467, 1709, 1661, 1725, 556, 983, 1757, 1749, 991, 293, 1669, 1701, 364]
    ] (by decide +kernel)

private theorem block2989 {env : Nat → Bool}
    (prior : PrefixSat database env 2989) : PrefixSat database env 2997 :=
  Rup.checkBlock_sound prior
    [
      [2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2981, 1769, 735, 1737, 2985, 1733, 2986, 1717, 1120, 1685, 2987, 1677, 2988, 1653, 276, 748, 740, 1669, 1709, 1749, 364, 376, 1123, 1701, 1661, 1757, 2608, 1186, 1725, 1765, 2598],
      [2989, 1697, 2968, 1681, 2921, 1673, 270, 1677, 2426, 748, 1661, 1709, 265],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2990, 1653, 670, 1709, 265, 259, 1661, 1721, 2615, 1785, 1181, 1729, 187, 1745, 817, 887, 1781, 1825, 1264, 1203, 1841, 1769, 1338, 1287, 1773, 1833, 1262],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2991, 1685, 1120, 664, 1769, 1669, 1189, 1203, 276, 991, 980, 1753, 1825, 1653, 1757, 1761, 193, 670, 1745, 1709, 887, 253, 1785, 1721, 2615],
      [2921, 2968, 1681, 567, 1713, 2989, 1697, 2954, 1705, 1673, 735, 1769, 1203, 1825, 664, 678, 1669, 1741, 276, 991, 980, 1653, 1757, 1761, 1232, 459, 454, 1765, 1677, 1777, 1127, 1342, 86, 1661, 1745, 1773, 645],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2992, 1737, 363, 735, 1721, 1769, 1203, 1825, 2993, 1685, 2990, 1653, 467, 1232, 1725, 1765, 994, 1661, 1127, 1140, 1741, 1817, 489, 1234, 1701, 1757, 364, 991, 1669],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 363, 735, 1721, 1769, 74, 1203, 994, 1729, 1825, 1661, 656, 1232, 1701, 1765, 489, 1127, 1741],
      [2994, 1717, 2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 467, 1725, 2995, 1737, 670, 1709, 259, 1721, 2615, 74, 1785, 1729, 1181]
    ] (by decide +kernel)

private theorem block2997 {env : Nat → Bool}
    (prior : PrefixSat database env 2997) : PrefixSat database env 3005 :=
  Rup.checkBlock_sound prior
    [
      [2994, 1717, 2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2996, 1653, 270, 276, 2846, 840, 831, 1677, 1669, 1701, 1753, 1725, 2426, 1189, 1661, 1769, 983, 735, 1749, 1737, 2608],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 2994, 1717, 2997, 1685, 664, 1669, 276, 1653, 386, 1701, 44, 663, 1693, 1709, 750, 1677, 172, 1661, 918, 908, 1757, 1741, 1042, 678, 588, 1805, 1769, 1765, 735, 1357, 1737],
      [2954, 1705, 2921, 2968, 1681, 567, 1713, 2989, 1697, 1673, 735, 1769, 1203, 1825, 1232, 1765, 2995, 1725, 467, 1685, 664, 678, 1669, 1741, 386, 1062, 1127, 1701, 1677, 1661, 908],
      [2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 363, 735, 1721, 1769, 1203, 1825, 1232, 1765, 2999, 1717, 2993, 1685, 467, 1725, 994, 1661, 1127, 1140, 1741, 1817, 489, 1234, 1701, 1757, 2606, 991, 1669],
      [670, 1709, 467, 262, 1725, 1721, 76, 2615, 1729, 1785, 1181],
      [2921, 2968, 1681, 567, 1713, 2989, 1697, 1673, 2954, 1705, 2998, 1733, 3000, 1737, 3001, 1685, 664, 1669, 670, 1709, 1120, 1769, 1203, 678, 991, 1825, 1741, 1757, 1232, 1054, 1765, 1661, 1127],
      [2998, 1733, 2989, 1697, 2921, 2968, 1681, 567, 1713, 2954, 1705, 1673, 3000, 1737, 670, 1709, 3001, 1685, 664, 1669, 3002, 1717, 750, 386, 1677, 1701, 172, 1661, 918, 1054, 1757],
      [1673, 2921, 2954, 1705, 2968, 1681, 567, 1713, 2989, 1697, 2998, 1733, 3003, 1653, 270, 276, 1677, 1669, 2426, 664, 1661, 1685, 2990, 265, 2846, 1717, 1709, 1701, 831, 184, 1725]
    ] (by decide +kernel)

private theorem block3005 {env : Nat → Bool}
    (prior : PrefixSat database env 3005) : PrefixSat database env 3013 :=
  Rup.checkBlock_sound prior
    [
      [270, 1677, 3004, 907, 917, 1745, 1753, 838, 1189, 1175, 1661, 1769, 1809, 2426, 384, 1387, 1681, 1693, 1841, 44, 781, 1701, 1777, 668, 551, 1729],
      [155, 567, 1681],
      [3004, 270, 1677, 3006, 1713, 907, 917, 3005, 1745, 1753, 1709, 1189, 982, 1769, 1721, 1405, 359, 1817, 1737, 1291],
      [3004, 1405, 1817, 1387, 1841, 1175, 1291, 1809, 1737, 781, 355, 654, 1777, 1721, 1681, 1489, 1303, 1761, 1785, 137],
      [3007, 1665, 3004, 654, 1681, 2582, 840, 1669, 1717, 664, 1685, 740, 368, 1749, 1701, 827, 988, 1741, 1729, 81, 1757, 454, 1359, 1777, 1813, 300, 1040, 1765],
      [3007, 1665, 3004, 2582, 840, 1669, 1717, 836, 664, 1701, 1685, 368],
      [3007, 1665, 3004, 661, 1701, 44, 2581, 473, 1693, 1669, 1661, 380],
      [1189, 3008, 1769]
    ] (by decide +kernel)

private theorem block3013 {env : Nat → Bool}
    (prior : PrefixSat database env 3013) : PrefixSat database env 3021 :=
  Rup.checkBlock_sound prior
    [
      [3011, 1681, 3012, 1753, 3009, 3010, 1737],
      [3007, 1665, 3004, 3011, 1681, 2582, 1669, 664, 1685, 376, 1661, 3013, 1745, 652, 1717, 840, 831, 1753, 1725, 1189, 983, 1769, 1749, 820, 1360, 1733, 1817, 1237, 1291, 1805, 1737, 1003, 141, 1761],
      [355, 141, 1721, 1761, 1191, 1085, 1777, 1857, 1469],
      [3004, 1291, 1307, 1817, 1801, 1177, 1483, 1721],
      [3007, 1665, 3004, 1189, 1175, 3012, 1769, 1809, 1745, 3016, 1737, 654, 3015, 1681],
      [3007, 1665, 3004, 652, 1661, 2473, 60, 1685, 1669, 372, 1701, 827, 914, 1741],
      [44, 1693, 570, 1669, 664, 2834, 1685],
      [664, 827, 1685, 1741, 162, 914, 1661]
    ] (by decide +kernel)

private theorem block3021 {env : Nat → Bool}
    (prior : PrefixSat database env 3021) : PrefixSat database env 3029 :=
  Rup.checkBlock_sound prior
    [
      [3007, 1665, 3004, 3014, 1677, 3017, 1753, 3019, 1701, 661, 1681, 840, 1717, 3020, 1669, 60, 279, 1661, 1693, 366, 754, 1725, 1733, 994, 820, 1769],
      [3019, 1701, 3021, 1709, 3007, 1665, 3004, 60, 1661, 838, 829, 1745, 1733, 3018, 754, 1717, 1693, 576],
      [3021, 1709, 3007, 1665, 3004, 3019, 1701, 3022, 1669, 664, 836, 827, 3020, 1685, 1737, 1741, 1717, 162, 1115, 1128, 1661, 1789, 1769, 924, 999, 1781, 1745, 1048, 1733, 1252, 1237, 1793, 1805, 244, 1072, 1757],
      [664, 1685, 748, 376, 756, 1717, 1661, 1741, 827, 908, 1701],
      [3007, 1665, 3004, 3021, 1709, 3023, 1677, 3024, 1669, 60, 2581, 1661, 1701, 838, 829, 1745, 1733, 652, 762, 1717, 1765, 390, 184, 1685, 1725, 457],
      [836, 827, 1737, 1741, 494, 489, 1761, 1661, 549, 822, 1785, 1725, 1303, 994, 1769],
      [3025, 1713, 153, 1721, 155, 1681, 3007, 1665, 3004, 2582, 1669, 3026, 1701, 44, 1693, 380, 666, 1661],
      [3027, 1677, 3025, 1713, 153, 1721, 155, 1681, 3007, 1665, 3026, 1701, 44, 261, 1693, 1725, 666, 752, 1661]
    ] (by decide +kernel)

private theorem block3029 {env : Nat → Bool}
    (prior : PrefixSat database env 3029) : PrefixSat database env 3037 :=
  Rup.checkBlock_sound prior
    [
      [3004, 3007, 1665, 3025, 1713, 155, 1681, 3027, 1677, 3028, 1669, 60, 279, 1661, 1693, 44, 1701, 754, 2573, 1733, 1685, 820, 2819, 1769],
      [3004, 60, 1661, 3029, 1705, 279, 1693, 754, 2573, 746, 1733, 1685, 1725, 2734, 820, 2858, 1721, 1769, 1737, 1005, 399, 1813, 1753, 1235],
      [3029, 1705, 3004, 60, 1661, 3030, 1681, 661, 668, 1709, 1729, 838, 1745, 652, 361, 1717, 1713, 2918],
      [1126, 1761, 729, 1793, 927, 1753, 1189, 143, 1769, 1737, 1120],
      [748, 1685, 1405, 978, 1107, 1817, 1725, 1821, 495, 910, 1765, 1733, 1406, 586, 1749, 1757, 651, 1234, 1721],
      [3029, 1705, 3004, 3031, 1665, 270, 573, 1677, 1681, 661, 668, 1709, 1729, 365, 1713, 71, 1717, 748, 1685, 178, 1693, 2594, 1661, 3032, 1745, 3033, 1769, 1189, 2498, 1753, 1737, 1059],
      [3004, 270, 573, 828, 837, 1677, 1681, 1737, 1741, 1238, 1801, 1307, 1071, 1753],
      [3029, 1705, 3004, 3034, 1701, 3035, 1665, 2581, 1677, 564, 570, 1725, 1693, 485, 45, 1685]
    ] (by decide +kernel)

private theorem block3037 {env : Nat → Bool}
    (prior : PrefixSat database env 3037) : PrefixSat database env 3045 :=
  Rup.checkBlock_sound prior
    [
      [485, 657, 1725],
      [3036, 1669, 3029, 1705, 3037, 1685, 162, 1661, 2834, 1701, 3004, 46, 2858, 1681, 1737, 845, 1773, 977, 1729, 675, 585, 1757, 1753, 904, 1307, 1291, 1717, 1801, 1817, 981, 1483, 1713, 1721, 185],
      [3036, 1669, 3029, 1705, 3037, 1685, 162, 1661, 2834, 1701, 3004, 3038, 1693, 760, 1757, 904, 1717, 182, 1709, 661, 1681, 288, 1729, 1117, 2905, 1781, 1721, 1249],
      [3029, 1705, 3036, 1669, 3037, 1685, 3004, 2834, 1701, 3039, 1725, 650, 1753, 1059, 1737, 845, 1773, 977, 1729, 668, 585, 1681],
      [845, 1773, 977, 1729, 668, 585, 1681],
      [3029, 1705, 3036, 1669, 3037, 1685, 3040, 1677, 376, 1661, 3004, 650, 1753, 1059, 1737, 3041, 1701, 368, 473, 1717, 1681, 831],
      [376, 1661, 45, 368, 1693, 1717, 666, 908, 1721, 1741, 2734, 1056, 1733, 1749, 188],
      [3004, 3036, 1669, 3029, 1705, 3037, 1685, 3040, 1677, 3042, 1725, 3043, 1701, 376, 1661, 666, 182, 1721, 1709, 2905, 661, 1729, 1681, 288]
    ] (by decide +kernel)

private theorem block3045 {env : Nat → Bool}
    (prior : PrefixSat database env 3045) : PrefixSat database env 3053 :=
  Rup.checkBlock_sound prior
    [
      [3042, 1725, 3029, 1705, 3036, 1669, 3037, 1685, 3040, 1677, 376, 1661, 3004, 3044, 1693, 46, 2858, 1681, 1737, 840, 1753, 1235, 3016, 1291, 1813, 1745, 1817, 1005, 1405, 1769],
      [3036, 1669, 3029, 1705, 3004, 3037, 1685, 3040, 1677, 376, 1661, 3042, 1725, 3043, 1701, 3045, 1717, 740, 659, 1052, 1064, 1749, 1693, 1765, 1773, 2858, 1245, 1737, 1713, 293],
      [3004, 3029, 1705, 3036, 1669, 3046, 1665, 270, 573, 1677, 1681, 2585],
      [270, 1677, 3047, 1697, 3004, 573, 2595, 1681, 1661, 2585, 1669, 3035, 1701, 661, 1709, 70, 283, 1713, 1685, 561, 748, 1737, 1717, 488],
      [276, 1681, 3048, 1705, 270, 1677, 3047, 1697, 3004, 488, 2580, 1737, 1709, 561, 1713, 907, 917, 1745, 1753, 359, 1721, 292, 589, 1733, 1769, 1116, 1303, 1785],
      [661, 654, 1701, 1737, 41, 913, 1713, 1721, 917, 982, 1753],
      [3048, 1705, 270, 1677, 3047, 1697, 3004, 276, 1681, 478, 1661, 3049, 1717, 3050, 1709, 283, 748, 1685],
      [3047, 1697, 3004, 270, 1677, 3048, 1705, 3051, 1669, 2585, 1681, 2609, 567, 1737, 1713, 917, 1753, 359, 1721, 982, 1709, 2584, 286, 1661, 1685, 483, 748, 1717]
    ] (by decide +kernel)

private theorem block3053 {env : Nat → Bool}
    (prior : PrefixSat database env 3053) : PrefixSat database env 3061 :=
  Rup.checkBlock_sound prior
    [
      [62, 1669, 748, 1685, 283, 286, 1661, 1721, 652, 659, 1745, 1693, 847, 1781, 1300, 1773, 900, 1119, 1733],
      [39, 1713, 389, 671, 1729, 1741, 37, 358, 1733, 1757, 1066, 1243, 1781],
      [3004, 3047, 1697, 3052, 1665, 3053, 1709, 62, 1669, 659, 1693, 2488, 2419, 1701, 1725, 822, 1761, 3054, 1721, 494, 1741, 827, 554, 148, 1705, 1765, 1733, 1298, 683, 1789],
      [152, 1701, 827, 554, 358, 1705, 1765, 1757, 1127, 1200, 1713, 1813, 1245, 1394, 1773],
      [3004, 3047, 1697, 3052, 1665, 3053, 1709, 62, 1669, 3055, 1661, 380, 1693, 2419, 1725, 152, 1701, 3056, 1741, 671, 489, 1713, 1721, 39],
      [3004, 3052, 1665, 62, 1669, 3047, 1697, 3057, 1685, 376, 740, 368, 1661, 1749, 1701, 652, 659, 1745, 1693, 988, 999, 1729, 1789, 675, 389, 1757, 1713, 730, 1342, 1123, 1725, 1825, 1705, 1052, 1260, 1765],
      [3052, 1665, 3047, 1697, 3004, 62, 1669, 3058, 1717, 831, 483, 488, 840, 1725, 1661, 1737, 1753, 376, 380, 1685, 1693, 283, 485, 910, 1250, 1709, 1705, 1733, 1785, 359, 1035, 1721, 1833, 75, 1205, 1729, 1777, 461, 545, 1749, 1801, 1136],
      [3052, 1665, 3047, 1697, 3004, 3059, 1681, 478, 1661, 60, 1669, 376, 380, 1685, 1693, 283, 1709, 661, 654, 1701, 1737, 488, 1717, 2419, 152, 1725]
    ] (by decide +kernel)

private theorem block3061 {env : Nat → Bool}
    (prior : PrefixSat database env 3061) : PrefixSat database env 3069 :=
  Rup.checkBlock_sound prior
    [
      [47, 1685, 283, 1709, 661, 152, 1701],
      [152, 3056, 1701, 1741, 914],
      [3060, 1677, 3052, 1665, 3047, 1697, 3004, 3061, 1681, 822, 1761, 3062, 1709, 283, 1126, 1685, 1745, 372, 1701, 904, 988, 1757, 1729, 675],
      [283, 1685, 372, 1701, 904, 1757, 675, 1072, 1060, 1729, 1805, 1733, 988, 1237, 1745],
      [914, 904, 1741, 1757, 827, 675, 1200, 1705, 1729, 1813, 485, 1394, 1685, 1773, 977],
      [3004, 3047, 1697, 3060, 1677, 3064, 1709, 3052, 1665, 3063, 1725, 3065, 1701, 2834, 1685, 485, 920, 1705, 1765, 41, 554, 1713, 1741, 671],
      [3060, 1677, 3052, 1665, 3047, 1697, 2834, 752, 744, 1685, 1725, 1733, 558, 261, 1749, 1713, 671, 1741, 1310, 1294, 1813, 1805, 1550, 853, 1837, 1769, 1339],
      [3060, 1677, 3052, 1665, 3047, 1697, 3004, 3064, 1709, 3066, 1693, 3067, 1701, 914, 904, 1741, 1757, 827, 1186, 1200, 1705, 1765, 1813, 1127, 1394, 1713, 1773, 1245]
    ] (by decide +kernel)

private theorem block3069 {env : Nat → Bool}
    (prior : PrefixSat database env 3069) : PrefixSat database env 3077 :=
  Rup.checkBlock_sound prior
    [
      [162, 1685, 827, 554, 1705, 1765, 485, 1725, 366, 1709, 847, 70, 1781, 1713, 1300, 1245, 1773],
      [162, 1685, 286, 847, 1721, 1781, 979, 1182, 1765, 1725, 920],
      [162, 1685, 3069, 1741, 3070, 1709, 366, 661, 1725, 1681, 485, 2600, 1705],
      [3004, 3047, 1697, 3052, 1665, 3060, 1677, 3068, 1661, 652, 1745, 659, 1693, 3071, 1701, 162, 1685, 671, 3070, 1713, 1709, 261, 41, 1725, 1705, 485],
      [3060, 1677, 3052, 1665, 3004, 3068, 1661, 162, 652, 659, 1685, 1745, 1693, 3072, 1741, 554, 1765, 920, 1725, 366, 1709, 847, 1781, 1300, 1284, 1773, 1845, 1490],
      [286, 1490, 1721, 1765, 979],
      [60, 1661, 847, 1781, 1300, 1773, 1284, 1845, 3074, 1685, 732, 1749, 979, 548, 1721, 1789, 292, 589, 999, 936, 1733, 1769, 1701, 1829, 890, 564, 888, 720, 1813, 1725, 1821, 1797, 1139, 1001, 1540, 1761, 1753, 1853, 28, 784, 1757],
      [2600, 1117, 1705, 1729, 1245, 389, 1713]
    ] (by decide +kernel)

private theorem block3077 {env : Nat → Bool}
    (prior : PrefixSat database env 3077) : PrefixSat database env 3085 :=
  Rup.checkBlock_sound prior
    [
      [746, 564, 1701],
      [3060, 1677, 3073, 1669, 3052, 1665, 3004, 60, 1661, 659, 1693, 3077, 1725, 652, 1745, 3047, 1697, 2573, 1685, 47, 1192, 1178, 999, 1681, 1781, 1797, 1789, 732, 548, 1749, 1765, 596, 3076, 1773],
      [3078, 1701, 3060, 1677, 3073, 1669, 3052, 1665, 3004, 60, 1661, 659, 1693, 3077, 1725, 3047, 1697, 920, 1685, 47, 154, 1192, 1681, 1709, 1781, 3076, 1300, 1773],
      [3060, 1677, 3073, 1669, 3052, 1665, 3004, 60, 1661, 659, 1693, 3077, 1725, 652, 1745, 3047, 1697, 3078, 1701, 3079, 1765, 3075, 1709, 154, 1685, 485, 910, 1705, 1733, 1066, 1781, 888, 1447, 1821],
      [485, 910, 1705, 1733, 2600, 77, 1681, 1737, 468, 654, 1721, 1709, 292],
      [3080, 1741, 3060, 1677, 3073, 1669, 3052, 1665, 3004, 60, 1661, 659, 1693, 3077, 1725, 652, 1745, 3047, 1697, 1117, 1729, 3081, 1685, 47, 154, 1681, 1709, 2600, 1300, 1705, 1773, 585, 1404, 1753, 1813, 1235],
      [3060, 1677, 3073, 1669, 3052, 1665, 3004, 60, 1661, 659, 1693, 3077, 1725, 652, 1745, 3082, 1781, 847, 1709, 154, 1685, 910, 1066, 1733],
      [3060, 1677, 3052, 1665, 3047, 1697, 3004, 3073, 1669, 60, 1661, 652, 659, 1745, 1693, 3077, 1725, 3083, 1701, 2573, 754, 1685, 1733, 47, 988, 1681, 1729, 2600, 389, 675, 1705, 1713, 1757, 585, 556, 1753, 1709, 455, 847, 1773, 1781, 1300]
    ] (by decide +kernel)

private theorem block3085 {env : Nat → Bool}
    (prior : PrefixSat database env 3085) : PrefixSat database env 3093 :=
  Rup.checkBlock_sound prior
    [
      [3084, 1717, 3060, 1677, 3052, 1665, 3047, 1697, 3004, 160, 47, 1669, 1681, 2600, 840, 1705, 1753, 2858, 1235, 1737, 1813, 3016, 1307, 1291, 1074, 1745, 1801, 1817, 1765, 999, 933, 1789, 1777, 242],
      [3084, 1717, 3052, 1665, 3047, 1697, 3004, 3085, 1685, 2573, 485, 910, 1669, 1705, 1733, 836, 2600, 184, 1737, 1681, 1709, 654],
      [485, 1705, 2600, 1681, 468, 1721, 286, 1709, 2479, 2474, 1757],
      [3084, 1717, 3060, 1677, 3052, 1665, 3047, 1697, 3004, 3086, 1701, 3087, 1685, 47, 156, 1681, 1709, 2600, 840, 1705, 1753, 2858, 1235, 1250, 1737, 1813, 1785, 1291, 1005, 1139, 1817, 1769, 1761, 933, 137, 1777],
      [3084, 1717, 3060, 1677, 3052, 1665, 3047, 1697, 3004, 3088, 1725, 831, 366, 3077, 1681, 1709, 1669, 47, 1685, 286, 1721, 979, 913, 903, 1765, 1737, 1761, 1347, 1003, 1805],
      [3052, 1665, 3004, 3089, 1661, 60, 1669, 3084, 1717, 3060, 1677, 3047, 1697, 831, 1681, 47, 1685, 283, 1709, 362, 661, 1741, 1701, 671, 261, 1713],
      [3004, 3047, 1697, 3089, 1661, 283, 1709, 3090, 1725, 910, 1733, 3052, 1665, 485, 1705, 60, 1669, 3084, 1717, 654, 1737, 913, 923, 1721, 1777, 75, 818, 1729, 1741, 461, 188, 1749],
      [671, 188, 1713, 1749, 816]
    ] (by decide +kernel)

private theorem block3093 {env : Nat → Bool}
    (prior : PrefixSat database env 3093) : PrefixSat database env 3101 :=
  Rup.checkBlock_sound prior
    [
      [3090, 1725, 3052, 1665, 3004, 3089, 1661, 60, 1669, 3084, 1717, 3060, 1677, 485, 920, 910, 1705, 1765, 1733, 3091, 1681, 840, 1753, 1250, 1785, 3092, 1741, 827, 818, 1701, 1777, 1288, 1143, 1829],
      [3090, 1725, 3052, 1665, 3084, 1717, 3060, 1677, 3093, 1685, 47, 1681, 840, 1753, 1235, 1813, 3004, 3089, 1661, 60, 1669, 158, 1701, 3047, 1697, 845, 3016, 1773, 1745, 977, 999, 1729, 1789, 389, 1445, 1713],
      [3084, 1717, 3060, 1677, 3052, 1665, 3004, 3089, 1661, 60, 1669, 3090, 1725, 3093, 1685, 158, 47, 1701, 1681, 840, 1753, 1250, 1785, 3094, 1737, 1128, 2858, 1769, 1705, 351, 827, 1721, 1741, 489],
      [3084, 1717, 3060, 1677, 3095, 1693, 576, 1669, 162, 1661, 2834, 1701, 3052, 1665, 3047, 1697, 3004, 831, 1725, 760, 182, 1757, 1709, 981, 1713, 389, 1729, 1130, 1117, 1777, 1781, 1354, 924, 1793, 1741, 1114],
      [3084, 1717, 3060, 1677, 3095, 1693, 576, 1669, 3052, 1665, 3047, 1697, 3004, 2834, 1701, 3096, 1681, 661, 668, 1709, 1729, 182, 69, 988, 1725, 1705, 1745, 836, 827, 457, 1737, 1741, 1765, 1115, 594, 1789],
      [180, 661, 1709],
      [3097, 1685, 3084, 1717, 3060, 1677, 3095, 1693, 576, 1669, 3052, 1665, 3004, 3098, 1701, 3067, 1661, 666, 468, 1721],
      [666, 983, 1721, 1749, 359, 1123, 1737, 1757, 1291, 1258, 1817]
    ] (by decide +kernel)

private theorem block3101 {env : Nat → Bool}
    (prior : PrefixSat database env 3101) : PrefixSat database env 3109 :=
  Rup.checkBlock_sound prior
    [
      [3004, 3047, 1697, 3052, 1665, 3060, 1677, 3084, 1717, 3095, 1693, 576, 1669, 3097, 1685, 3099, 1681, 831, 840, 1725, 1753, 485, 1705, 3100, 1661, 3067, 760, 1701, 1757, 827, 981, 1741, 1713, 671],
      [3101, 1653, 3004, 752, 760, 1701, 1757, 578, 1677, 904, 1717, 182, 981, 1709, 1713, 750, 487, 1685, 1733, 550, 1781, 1318, 1302, 924, 1845, 1773, 1741, 1472, 1127, 1765],
      [902, 1765, 1127, 1741, 987, 489, 594, 1697, 1721, 1789, 259, 1115, 1709, 1737, 677],
      [3004, 60, 1669, 3102, 1725, 3101, 1653, 981, 1713, 487, 1733, 3103, 1685, 664, 180, 671, 1697, 1709, 1741, 389, 750, 1729, 1677, 35, 488, 1737],
      [354, 148, 1773, 1733, 1394, 932, 1813],
      [904, 1677, 178, 1709, 3105, 1741, 671, 489, 1713, 1721, 39],
      [3101, 1653, 987, 489, 1697, 1721, 650, 259, 37, 1753, 1709, 1729, 677, 300, 1737, 1777, 454],
      [3004, 60, 1669, 3102, 1725, 3101, 1653, 3104, 1717, 3106, 1685, 912, 902, 1733, 1765, 3107, 1741, 827, 148, 1705, 1709, 677, 69, 1737, 1697, 1059, 650, 1753]
    ] (by decide +kernel)

private theorem block3109 {env : Nat → Bool}
    (prior : PrefixSat database env 3109) : PrefixSat database env 3117 :=
  Rup.checkBlock_sound prior
    [
      [3004, 60, 1669, 3102, 1725, 3101, 1653, 3108, 1701, 744, 1733, 487, 2529, 1713, 1685, 981, 970, 258, 657, 1717, 1801, 1737, 1697, 1356, 283, 1769, 1709, 771, 41, 1705],
      [298, 399, 1745, 1753, 3016],
      [586, 1709, 3004, 1291, 1817, 933, 1777, 137, 133, 1761, 1793, 683, 859, 1011, 1789, 1829, 1749, 886],
      [3109, 1757, 3004, 60, 1669, 3102, 1725, 3101, 1653, 744, 1733, 487, 2529, 1713, 1685, 261, 258, 657, 586, 1677, 1737, 1697, 1709, 488, 1717, 39, 41, 1721, 1705, 3110, 1769, 1356, 1339, 1801, 1837, 1177, 1145, 1745, 1785, 3111, 1753, 585, 1729, 461, 1749, 82, 680, 1011, 1761, 1777, 1793, 135],
      [1071, 585, 1801, 1729, 1177, 461, 1745, 1749, 82, 1520, 1761, 1833, 1389],
      [935, 682, 1825, 1729, 539],
      [586, 1709, 3004, 60, 1669, 3101, 1653, 836, 845, 1705, 1773, 1119, 1721, 489, 3110, 1741, 1769, 742, 1677, 488, 1717, 3113, 1753, 1291, 1307, 3016, 1817, 1801, 1745, 933, 1777, 3114, 1785, 3111, 137, 133, 1837, 1761, 1793, 683, 859, 769, 1789, 1829, 1729, 1445, 886, 1813, 1749, 1517, 1598, 1821, 1845, 122],
      [586, 1709, 657, 1697, 3101, 1653, 3004, 1059, 1047, 1753, 1785, 998, 1145, 682, 1741, 1837, 1729, 742, 1168, 461, 1677, 1781, 1749, 766, 1598, 1717, 1845, 251, 1765, 406, 1364, 1347, 1634, 1797, 1833, 1805, 1869, 804, 1554, 1420, 1761, 1853, 1877, 1619, 114, 1861]
    ] (by decide +kernel)

private theorem block3117 {env : Nat → Bool}
    (prior : PrefixSat database env 3117) : PrefixSat database env 3125 :=
  Rup.checkBlock_sound prior
    [
      [3112, 1701, 3109, 1757, 3004, 60, 1669, 3102, 1725, 3101, 1653, 487, 912, 1713, 1685, 657, 1697, 3115, 1737, 3116, 1705, 827, 1741, 998, 489, 1785, 1721, 1035, 359, 1833, 1753, 1487],
      [1296, 1797, 827, 2793, 1741, 1721, 987, 1196, 1697, 1685, 259, 1060, 1709],
      [3101, 1653, 259, 2875, 1721, 1749, 680],
      [3101, 1653, 3004, 60, 1669, 3102, 1725, 3109, 1757, 3112, 1701, 3117, 1733, 3118, 1705, 1312, 1821, 965, 1777, 1060, 1709, 3119, 1697, 987, 1741, 148, 1717, 498, 288, 1737, 1729, 35],
      [3101, 1653, 3004, 60, 1669, 3102, 1725, 3109, 1757, 3112, 1701, 3117, 1733, 1296, 1797, 3118, 1705, 3120, 1685, 657, 1196, 1697, 1741, 283, 1709, 742, 148, 1677, 1717, 488, 288, 1737, 1729, 35],
      [659, 1717, 3101, 1653, 3004, 2655, 1677, 483, 1697, 657, 664, 1725, 1713, 578, 981, 1701, 1757, 918],
      [1119, 922, 1773],
      [834, 389, 1713]
    ] (by decide +kernel)

private theorem block3125 {env : Nat → Bool}
    (prior : PrefixSat database env 3125) : PrefixSat database env 3133 :=
  Rup.checkBlock_sound prior
    [
      [3121, 1661, 666, 1721, 659, 1717, 3101, 1653, 3004, 3122, 1685, 3123, 1733, 2734, 1697, 976, 987, 483, 1777, 1741, 1677, 3124, 1729, 1130, 1725, 902, 35, 1765, 1737, 677, 2839, 1709],
      [902, 1062, 1765],
      [3125, 1669, 282, 1705, 3121, 1661, 3101, 1653, 659, 1717, 3004, 62, 1677, 378, 1685, 3126, 1725, 983, 1749, 3124, 1729, 1130, 1117, 1777, 1781, 976, 1192, 1733, 1741, 188],
      [3101, 1653, 3004, 3121, 1661, 666, 1721, 3125, 1669, 62, 282, 1677, 1705, 378, 1685, 3127, 1697, 2734, 153, 1733, 1713, 487],
      [3101, 1653, 3004, 3128, 1665, 567, 482, 1713],
      [374, 1661, 386, 1717, 914, 1741, 257, 2544, 1729],
      [573, 1705, 3004, 567, 1713, 917, 1753, 3101, 1653, 472, 1685, 3129, 1693, 374, 1661, 3130, 1701, 44, 1697, 283, 2609, 1709, 1737, 742, 750, 359, 1741, 1717, 1721, 2652],
      [573, 1705, 3004, 567, 1713, 917, 1753, 3101, 1653, 472, 1685, 3131, 1669, 664, 671, 1697, 1741, 2609, 742, 1737, 1709, 359, 286, 1721]
    ] (by decide +kernel)

private theorem block3133 {env : Nat → Bool}
    (prior : PrefixSat database env 3133) : PrefixSat database env 3141 :=
  Rup.checkBlock_sound prior
    [
      [3101, 1653, 3004, 573, 567, 1705, 1713, 472, 917, 1685, 1753, 3132, 1677, 63, 1669, 664, 2591, 1697, 1661, 2609, 283, 1737, 1709, 359, 982, 1721],
      [3004, 3129, 1693, 3101, 1653, 3133, 1665, 62, 1669, 572, 1701, 44, 1697, 566, 1717, 483, 1661, 283, 1709, 671, 389, 1741, 1729, 818, 1127, 461, 1777, 1765, 1749, 1263, 1388, 1837],
      [3129, 1693, 3101, 1653, 3004, 3133, 1665, 62, 1669, 572, 1701, 566, 1717, 44, 1697, 488, 1737, 3134, 1713, 992, 1761, 1248, 549, 1777, 1785, 818, 998, 1741],
      [3133, 1665, 3129, 1693, 2858, 258, 1725],
      [3135, 1705, 3129, 1693, 3101, 1653, 3004, 3133, 1665, 62, 1669, 572, 1701, 566, 1717, 981, 992, 1757, 1761, 1248, 1777, 3136, 1737, 488, 1697, 657, 1125, 1725, 1749, 490, 1448, 1745, 1825, 357, 1289, 1729],
      [3129, 1693, 3101, 1653, 3004, 3133, 1665, 62, 1669, 566, 1717, 3135, 1705, 3137, 1713, 664, 671, 1697, 1741, 488, 483, 389, 1737, 1661, 1729, 2858, 1047, 283, 1127, 1725, 1785, 1709, 1765, 35, 461, 1733, 1749, 1145, 1388, 1837],
      [3138, 1685, 3133, 1665, 3129, 1693, 3101, 1653, 3004, 62, 1669, 566, 1717, 572, 1701, 45, 1697, 488, 1737, 1128, 1769, 2858, 1047, 1725, 1785, 998, 1741, 35, 1733, 1145, 1339, 1837],
      [35, 818, 1733, 1777, 1339, 1263, 1837]
    ] (by decide +kernel)

private theorem block3141 {env : Nat → Bool}
    (prior : PrefixSat database env 3141) : PrefixSat database env 3149 :=
  Rup.checkBlock_sound prior
    [
      [3101, 1653, 3004, 987, 998, 1733, 1785, 1356, 2545, 1801],
      [3138, 1685, 3133, 1665, 3129, 1693, 3101, 1653, 3004, 62, 1669, 566, 1717, 572, 1701, 45, 1697, 488, 1737, 1128, 1769, 1115, 1789, 483, 1661, 389, 1729, 3139, 1705, 3141, 1741, 1127, 3140, 1765, 1725, 1304],
      [3133, 1665, 3129, 1693, 3101, 1653, 3004, 62, 1669, 566, 572, 1717, 1701, 3138, 1685, 45, 1697, 488, 1737, 1128, 1769, 3142, 1713, 981, 992, 258, 1757, 1761, 1725, 1431, 549, 1845, 1785, 1265],
      [3129, 1693, 3133, 1665, 3101, 1653, 3143, 1677, 2786, 1669, 158, 1685, 664, 44, 1713, 1705, 3136],
      [3144, 1697, 3129, 1693, 3133, 1665, 3101, 1653, 3143, 1677, 2786, 1669, 158, 1685, 3004, 2858, 1047, 3136, 1725, 1785, 1713, 998, 389, 1741, 1729, 742, 35, 1709, 1733, 286, 1132, 1721],
      [286, 1721, 359, 990, 1753],
      [3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 158, 1685, 3144, 1697, 3145, 1705, 3146, 1709, 742, 750, 1741, 1717, 671, 41, 1713],
      [3147, 1701, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 3146, 827, 1709, 1741, 370, 750, 1661, 1717, 914]
    ] (by decide +kernel)

private theorem block3149 {env : Nat → Bool}
    (prior : PrefixSat database env 3149) : PrefixSat database env 3157 :=
  Rup.checkBlock_sound prior
    [
      [3147, 1701, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 3148, 1705, 2858, 1047, 1725, 1785, 998, 1741, 742, 1058, 1046, 1709, 1749, 1789, 283, 286, 1476, 1661, 1721, 1829, 979, 1314, 1765],
      [3101, 1653, 1059, 1047, 1753, 1785, 998, 1741, 1058, 1046, 1749, 1789, 32, 999, 1745],
      [3147, 1701, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3149, 1685, 160, 1661, 3150, 1705, 827, 1741, 998, 1254, 914, 1785, 1801, 1717, 2601, 1128, 1769],
      [160, 1661, 827, 1741, 1239, 489, 914, 1797, 1721, 1717, 1070, 359, 1115, 1749, 1753, 1789, 1190, 858, 1773, 1825, 1106],
      [3151, 1697, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 2858, 1059, 1725, 1753, 650],
      [3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3147, 1701, 3151, 1697, 3153, 1705, 827, 3152, 1741, 1685, 1239, 1254, 1797, 1801, 1070, 1210, 1749, 1853, 1099],
      [3129, 1693, 3133, 1665, 3154, 1737, 3101, 1653, 3143, 1677, 2786, 1669, 836, 1701, 44, 1697, 2826, 1685, 3004, 987, 998, 671, 1733, 1785, 1713, 816, 1749, 758, 79, 1717, 1745, 41, 652, 1709, 1661, 283],
      [3154, 1737, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 836, 2826, 1701, 1685, 44, 1697, 3155, 1741, 742, 1709, 286, 677, 1721, 1765, 979]
    ] (by decide +kernel)

private theorem block3157 {env : Nat → Bool}
    (prior : PrefixSat database env 3157) : PrefixSat database env 3165 :=
  Rup.checkBlock_sound prior
    [
      [560, 742, 1717, 1709, 758, 677, 1749, 1765, 979, 1721, 286, 72, 1697, 1713, 1125, 981, 1757],
      [3156, 1705, 3154, 1737, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 490, 1745, 3016, 1753, 1071, 585, 1801, 1729, 1163, 1117, 1857, 1781, 1456],
      [3156, 1705, 3154, 1737, 3133, 1665, 3129, 1693, 3101, 1653, 3143, 1677, 2786, 1669, 3004, 3157, 1741, 671, 1713, 3158, 1725, 657, 261, 1182, 1697, 1701, 1781, 987, 845, 924, 1733, 1773, 1661, 1119, 370, 1721, 1709, 286],
      [3101, 1653, 3004, 3129, 1693, 3133, 1665, 3143, 1677, 2786, 1669, 3154, 1737, 3156, 1705, 3159, 1685, 160, 158, 1661, 1701, 845, 1773, 977, 1729, 585, 1753, 3016, 1291, 1307, 1745, 1817, 1801, 999, 1483, 1789, 1721, 1046, 489, 1741],
      [3160, 1681, 47, 1693, 3101, 1653, 3102, 1725, 902, 989, 1765, 1749, 1127, 825, 1713],
      [3160, 1681, 47, 1693, 3101, 1653, 3004, 666, 1721, 468, 913, 1701, 1697, 2905, 2734, 1729, 1733, 834, 487, 1713],
      [3160, 1681, 47, 1693, 3101, 1653, 3102, 3161, 1725, 1741, 912, 989, 1733, 1749, 987, 2875, 1697],
      [3160, 1681, 3004, 47, 1693, 3163, 1661, 666, 3162, 1721, 1737, 468, 1047, 1701, 1785, 2905, 1193, 1729]
    ] (by decide +kernel)

private theorem block3165 {env : Nat → Bool}
    (prior : PrefixSat database env 3165) : PrefixSat database env 3173 :=
  Rup.checkBlock_sound prior
    [
      [3160, 1681, 3101, 1653, 3004, 478, 473, 1697, 1701, 46, 578, 1693, 1725, 666, 912, 1721, 1733, 2734],
      [3164, 1677, 3165, 1661, 3160, 1681, 3101, 1653, 3102, 1725, 978, 912, 989, 1769, 1733, 1749, 744, 2875, 1701, 1697, 69, 987, 976, 1709, 1741, 1777, 148, 923, 1717, 1737, 1128],
      [3160, 1681, 3101, 1653, 3164, 1677, 3165, 1661, 3166, 1693, 46, 566, 1697, 1717, 488, 1737, 2858, 1128, 1725, 1769, 978],
      [3160, 1681, 3004, 1047, 1193, 1785],
      [3004, 3167, 1685, 283, 1709, 3160, 1681, 978, 989, 1769, 1749, 461, 1729, 3168, 1737, 771, 913, 1801, 1721, 1177, 589, 1745],
      [3167, 1685, 3160, 1681, 3169, 1725, 2858, 490, 1737, 1745, 913, 3016, 1721, 1753, 1177, 1071, 1801],
      [3167, 1685, 3160, 1681, 3101, 1653, 3004, 3170, 1697, 664, 657, 1713, 1725, 2858, 490, 1737, 1745, 3016, 1753, 1071, 1801, 1177, 1112, 1721, 1749, 893, 1761, 992, 299, 1717, 1773, 638],
      [3167, 1685, 3171, 1693, 3102, 1725, 657, 3169, 1697]
    ] (by decide +kernel)

private theorem block3173 {env : Nat → Bool}
    (prior : PrefixSat database env 3173) : PrefixSat database env 3181 :=
  Rup.checkBlock_sound prior
    [
      [3167, 1685, 3172, 1661, 3122, 1693, 3160, 1681, 3004, 664, 657, 1713, 1725, 2858, 490, 1737, 1745, 3016, 652, 1753, 1717, 1071, 992, 1801, 1761, 1177, 893, 1721],
      [3160, 1681, 3101, 1653, 3004, 3167, 1685, 3172, 1661, 3122, 1693, 3173, 1697, 478, 1677, 370, 1709, 286, 1721, 913, 903, 468, 1737, 1761, 1701, 2858, 3168, 70, 1725, 1729, 1713, 38, 992, 1717],
      [3101, 1653, 3174, 1669, 59, 1661, 3160, 1681, 478, 1677, 378, 2786, 1685, 1693, 666, 1721, 913, 468, 1737, 1701, 1059, 3168, 1753, 1729, 145, 988, 1745],
      [3175, 1697, 3101, 1653, 3174, 1669, 59, 1661, 3160, 1681, 3004, 46, 1693, 659, 666, 1717, 1721, 468, 2734, 1701, 1733, 487, 912, 922, 1713, 1725, 1773, 977, 1729, 834, 3168, 291, 1677, 1737, 1741, 1253, 1178, 1797],
      [3101, 1653, 3004, 3174, 1669, 59, 1661, 3176, 1685, 382, 378, 1701, 1677, 2581],
      [2591, 2589, 1669, 1693, 2594],
      [3101, 1653, 3177, 1665, 3004, 3178, 1677, 378, 1669, 3160, 1681, 657, 829, 1725, 1733, 2496, 184, 1717],
      [3160, 1681, 3004, 3179, 1697, 286, 913, 1721]
    ] (by decide +kernel)

private theorem block3181 {env : Nat → Bool}
    (prior : PrefixSat database env 3181) : PrefixSat database env 3189 :=
  Rup.checkBlock_sound prior
    [
      [3101, 1653, 3177, 1665, 3004, 3178, 1677, 378, 1669, 3180, 1737, 561, 1713, 664, 70, 1697],
      [3101, 1653, 3177, 1665, 3004, 3178, 1677, 378, 1669, 3160, 1681, 3181, 1701, 468, 264, 1721, 1713, 286, 664, 1697],
      [3177, 1665, 3160, 1681, 3101, 1653, 3004, 3178, 1677, 3182, 1709, 370, 750, 1693, 1717, 482, 1713, 561, 834, 1737, 1729, 1120, 1133, 365, 1769, 1789, 1697, 2494],
      [750, 742, 264, 1717, 1741, 1701, 914],
      [3004, 3183, 1661, 283, 1709, 3177, 1665, 3160, 1681, 3101, 1653, 561, 1737, 913, 1721, 3184, 1677, 488, 982, 1717, 1753, 1120, 399, 1769],
      [3101, 1653, 3004, 3177, 1665, 3185, 1713, 482, 1693, 3183, 1661, 283, 1709, 3160, 1681, 172, 1669, 671, 566, 1741, 1717, 1114, 488, 1793, 1737, 1000, 3168, 1749, 1729, 461],
      [3183, 1661, 3177, 1665, 3101, 1653, 3004, 283, 1709, 3185, 1713, 3186, 1677, 750, 742, 1717, 1741, 671, 914, 1669, 1701, 837],
      [172, 1677, 750, 742, 1717, 1741, 914, 837, 1701]
    ] (by decide +kernel)

private theorem block3189 {env : Nat → Bool}
    (prior : PrefixSat database env 3189) : PrefixSat database env 3197 :=
  Rup.checkBlock_sound prior
    [
      [3187, 1697, 3183, 1661, 3177, 1665, 3101, 1653, 3004, 3188, 1669, 664, 657, 1713, 1725, 3184, 3102, 1677, 1693, 566, 572, 1717, 1701, 992, 981, 1761, 1757, 1248, 1125, 1138, 1777, 1749, 1809, 1354, 1448, 1793, 1825, 341],
      [3189, 1709, 3187, 1697, 3183, 1661, 3101, 1653, 3004, 172, 1669, 664, 657, 1713, 1725, 3102, 578, 1693, 1701, 566, 1717, 992, 981, 1761, 1757, 1233, 1125, 1821, 1749, 1202, 1406, 1765],
      [3190, 1677, 3189, 1709, 3187, 1697, 3183, 1661, 3177, 1665, 3101, 1653, 3004, 758, 1749, 1112, 1801, 1071, 1753, 1307, 1737, 561, 1713, 482, 72, 1693, 1721, 651],
      [3191, 1717, 3190, 1677, 3187, 1697, 3101, 1653, 3004, 1112, 1125, 1801, 1757, 1071, 459, 1753, 1737, 1307],
      [3160, 1681, 3183, 1661, 3192, 1749, 1000, 1793, 3191, 1717, 3190, 1677, 3187, 1697, 3177, 1665, 664, 1669, 1114, 1741, 914, 837, 1701],
      [3177, 1665, 3160, 1681, 3101, 1653, 3183, 1661, 3187, 1697, 3190, 1677, 3191, 1717, 3193, 1713, 561, 365, 264, 1737, 1729, 1701, 1133, 834, 914, 1789, 1693, 1741, 1046],
      [3004, 1071, 1307, 1753],
      [978, 133, 1725, 1793, 76, 1252, 1729, 1745, 988]
    ] (by decide +kernel)

private theorem block3197 {env : Nat → Bool}
    (prior : PrefixSat database env 3197) : PrefixSat database env 3205 :=
  Rup.checkBlock_sound prior
    [
      [589, 853, 1745, 1805, 1237],
      [3194, 1685, 3160, 1681, 3177, 1665, 3101, 1653, 3004, 477, 1693, 46, 1697, 47, 1677, 478, 1661, 913, 923, 1721, 1777, 976, 1733, 3195, 1801, 1238, 1741, 998, 1785, 3197, 837, 1769, 1701, 3196],
      [3194, 1685, 3160, 1681, 3177, 1665, 3101, 1653, 3004, 477, 1693, 46, 1697, 3198, 1737, 828, 3150, 1701],
      [3160, 1681, 3101, 1653, 3004, 3177, 1665, 3194, 1685, 477, 1693, 46, 47, 1697, 1677, 478, 1661, 3199, 1669, 566, 572, 1717, 1701, 488, 1737, 1047, 3168, 561, 1785, 1729, 1713, 998, 1741, 1127, 1114, 1765, 1793, 736, 1000, 1733, 1749, 1252, 651, 461, 1745, 1721, 1709, 292],
      [3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 47, 263, 1677, 1717, 478, 1128, 1661, 1769, 3141, 1741, 818, 1777, 1248, 1263, 1761, 1837, 992, 1339, 1713, 1733, 1127, 736, 1765],
      [3101, 1653, 3102, 744, 1725, 1733, 912],
      [3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 3201, 1693, 3202, 1661, 468, 666, 1721],
      [3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 3203, 1669, 59, 2581, 1661, 1677, 468, 374, 1721, 1693, 666]
    ] (by decide +kernel)

private theorem block3205 {env : Nat → Bool}
    (prior : PrefixSat database env 3205) : PrefixSat database env 3213 :=
  Rup.checkBlock_sound prior
    [
      [3204, 1701, 3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 59, 1661, 478, 1677, 374, 1693, 659, 666, 1717, 1721, 1115, 1128, 3126, 903, 359, 1789, 1769, 1725, 1761, 1753, 999, 681, 1745, 1781, 1243, 1117, 1757, 1729, 244, 769, 1793],
      [3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 3204, 1701, 3205, 1669, 827, 1741, 998, 987, 1785, 1733, 1035, 1833, 1487, 1753, 359, 1721, 1205, 1777, 551, 1729, 1179, 1793, 769, 1252, 1761, 1745, 137, 589, 1769],
      [3160, 1681, 913, 1721, 3200, 1705, 923, 1777, 1385, 1849, 1319, 1785, 3004, 589, 2605, 1745, 1801, 3016, 1323, 1753, 1865, 1467],
      [3004, 3200, 1705, 3101, 1653, 472, 1665, 3160, 1681, 3206, 1737, 913, 923, 1721, 1777, 1385, 1403, 1849, 1809, 1319, 1785, 3207, 1769, 1287, 1833, 1487, 1753, 551, 137, 1729, 1307, 1761, 1801, 769, 131, 1793],
      [3160, 1681, 3208, 1697, 46, 1693, 3004, 3200, 1705, 3101, 1653, 472, 1665, 60, 1669, 836, 3202, 1701],
      [666, 2734, 1721],
      [36, 259, 1729, 1709, 300, 297, 1060, 1777, 1717, 1757, 454],
      [3200, 1705, 3160, 1681, 3101, 1653, 3004, 472, 1665, 3208, 1697, 46, 155, 1693, 1713, 487, 1733, 3210, 1661, 60, 3209, 1669, 1737, 3202, 3102, 1701, 1725, 827, 902, 650, 1741, 1765, 1753, 1140, 1817, 3211, 1721, 1234, 1757, 1060, 1312, 1709, 1821, 965, 1548, 1777, 1829, 303, 680, 1789, 1749, 886]
    ] (by decide +kernel)

private theorem block3213 {env : Nat → Bool}
    (prior : PrefixSat database env 3213) : PrefixSat database env 3221 :=
  Rup.checkBlock_sound prior
    [
      [3212, 1685, 3200, 1705, 3160, 1681, 3101, 1653, 3004, 155, 1713, 664, 2473, 1669, 1665, 172, 482, 1677, 1693, 44, 3130, 1701],
      [3004, 3212, 1685, 3213, 1697, 283, 1709, 3200, 1705, 3160, 1681, 3101, 1653, 172, 1677, 750, 742, 3184, 3130, 1717, 1741, 1713, 1701, 152, 260, 987, 2652, 917, 1725, 1729, 1733, 1721, 1753, 77, 359, 1737],
      [3004, 3212, 1685, 3213, 1697, 283, 1709, 3200, 1705, 3101, 1653, 750, 1677, 488, 1737, 561, 1713, 917, 1753, 982, 359, 1721],
      [3215, 1717, 3200, 1705, 3160, 1681, 3214, 263, 1669],
      [3004, 3212, 1685, 3213, 1697, 283, 1709, 3200, 1705, 3101, 1653, 3215, 1717, 3216, 1693, 482, 1713, 561, 3184, 40, 1737, 1677, 1721, 1133, 172, 993, 1789, 1669, 1765, 1445, 1040, 1813],
      [3004, 3217, 1665, 60, 1669, 3160, 1681, 3200, 1705, 263, 1693, 3102, 1725, 3212, 1685, 3213, 1697, 283, 1709, 3101, 1653, 41, 40, 1701, 1721, 836, 827, 1737, 1741, 998, 1182, 1785, 1781, 549, 499, 1761],
      [3004, 3217, 1665, 60, 1669, 3212, 1685, 3213, 1697, 283, 1709, 3200, 1705, 3160, 1681, 3101, 1653, 263, 1693, 3102, 1725, 3218, 1713, 671, 487, 1741, 1733, 148],
      [3219, 1717, 3004, 3217, 1665, 60, 1669, 3212, 1685, 3213, 1697, 283, 1709, 3200, 1705, 3101, 1653, 671, 1741, 827, 818, 1127, 1701, 1777, 1765, 1263, 1247, 1837, 1773, 1286]
    ] (by decide +kernel)

private theorem block3221 {env : Nat → Bool}
    (prior : PrefixSat database env 3221) : PrefixSat database env 3229 :=
  Rup.checkBlock_sound prior
    [
      [3212, 1685, 3200, 1705, 3160, 1681, 3101, 1653, 3004, 3213, 1697, 283, 1709, 3217, 1665, 60, 1669, 3219, 1717, 750, 1677, 488, 1737, 3220, 1713, 992, 1761, 549, 903, 1785, 1721, 1193, 1319, 1729, 1849, 461, 1336, 1749, 1781, 766],
      [3221, 1661, 3160, 1681, 3200, 1705, 155, 1697, 478, 1677, 3212, 1685, 3101, 1653, 3004, 370, 742, 1693, 1741, 3122, 825, 998, 987, 1665, 1749, 1785, 1733, 561, 897, 1737, 1745, 79],
      [3221, 1661, 3212, 1685, 3200, 1705, 3160, 1681, 3004, 155, 1697, 478, 1677, 3222, 1709, 286, 1721, 913, 1737, 561, 3146, 1665],
      [3221, 1661, 3212, 1685, 3200, 1705, 3160, 1681, 3101, 1653, 3004, 3223, 1713, 664, 671, 1697, 1741, 478, 1677, 742, 1709, 286, 1721, 913, 1737, 3146, 359, 1665, 1753, 2346],
      [3101, 1653, 3160, 1681, 3212, 1685, 3221, 1661, 3224, 1669, 382, 378, 1701, 1677, 473],
      [3225, 1657, 2538, 1729, 161, 819, 1673, 1737, 917, 187, 1753, 1721, 739],
      [3225, 1657, 838, 847, 1697, 1781, 286, 898, 1721, 1741, 739, 2575, 987, 1753, 1693, 1733, 492],
      [382, 1701, 3225, 1657, 2538, 1729, 984, 1745, 995, 1773, 3226, 1665, 3227, 1673, 367, 157, 1721, 1697, 289, 397, 1733, 1761, 987, 980, 1741, 1717, 908]
    ] (by decide +kernel)

private theorem block3229 {env : Nat → Bool}
    (prior : PrefixSat database env 3229) : PrefixSat database env 3237 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 2538, 1729, 367, 157, 1721, 1697, 666, 187, 397, 1693, 1737, 1761, 839, 980, 1749, 1717, 249, 74, 1725],
      [3225, 1657, 2538, 1729, 666, 187, 1693, 1737, 44, 839, 1193, 1697, 1749, 1785, 397, 246, 1761],
      [382, 1701, 3225, 1657, 2538, 1729, 984, 995, 1745, 1773, 3226, 1665, 3228, 1709, 3229, 1673, 3230, 1721, 2575, 1693, 659, 1135, 1717, 1797, 918, 1443, 1757, 1805, 1042],
      [3225, 1657, 739, 463, 1753, 1741, 674, 987, 1725, 1733, 258, 78, 1737],
      [382, 1701, 3225, 1657, 563, 1729, 995, 1773, 984, 1745, 3231, 1713, 155, 1697, 3232, 1721, 666, 286, 589, 1693, 1709, 1769, 41, 1185, 1717, 1753, 918, 455, 1757, 1733, 1054],
      [289, 1709, 41, 1054, 1717, 1757, 918],
      [3231, 1713, 155, 1697, 382, 1701, 3225, 1657, 563, 1729, 984, 1745, 3233, 1673, 367, 1721, 666, 1693, 3234, 1733, 1240, 460, 1793, 1753, 595, 1185, 1769],
      [286, 3234, 1709, 1733, 41, 987, 1717, 1741, 908]
    ] (by decide +kernel)

private theorem block3237 {env : Nat → Bool}
    (prior : PrefixSat database env 3237) : PrefixSat database env 3245 :=
  Rup.checkBlock_sound prior
    [
      [382, 1701, 3225, 1657, 3231, 1713, 155, 1697, 3235, 1665, 161, 1673, 3236, 1721, 739, 463, 1753, 1741, 674, 998, 987, 1725, 1785, 1733, 258, 897, 1242, 1737, 1745, 1693, 78, 2451, 1729],
      [659, 1717, 918, 291, 1757, 1729, 649],
      [3225, 1657, 830, 649, 1713, 1757, 915, 918, 1745, 1717, 652],
      [3237, 1705, 382, 1701, 3225, 1657, 747, 463, 1673, 1741, 161, 1665, 3238, 1693, 3239, 1729, 984, 1745, 490, 915, 1725, 1713, 738, 1757, 991, 918, 1717],
      [3240, 1721, 3237, 1705, 382, 1701, 3225, 1657, 161, 1665, 666, 1693, 3239, 1729, 984, 1745, 490, 915, 1725, 1713, 738, 183, 839, 1757, 1697, 1749, 1125],
      [3225, 1657, 984, 183, 1745, 1713, 490, 258, 1725],
      [3225, 1657, 382, 1701, 3237, 1705, 3240, 1721, 3241, 1673, 755, 1737, 828, 1665, 666, 1693, 2577, 1697, 3242, 1729, 2451, 830, 1713],
      [3225, 1657, 563, 1705, 480, 485, 1673, 1725, 747, 755, 1721, 1737, 666, 258, 1693, 1713, 830]
    ] (by decide +kernel)

private theorem block3245 {env : Nat → Bool}
    (prior : PrefixSat database env 3245) : PrefixSat database env 3253 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 828, 755, 1737],
      [3243, 1653, 3225, 1657, 3244, 1665, 161, 1673, 3245, 1705, 2538, 557, 1713, 1753, 155, 1697, 674, 1199, 1725, 1809, 258, 1110, 1737, 1757, 493, 1717, 41, 38, 1709, 1721, 286],
      [189, 286, 1753, 1709, 982],
      [3225, 1657, 3246, 1729, 995, 1773, 984, 1745, 161, 819, 1673, 1737, 3245, 1705, 3226, 1713, 155, 1697, 3247, 1721, 463, 739, 1741, 1753, 80, 1199, 1749, 1809, 1236],
      [3225, 1657, 463, 739, 1741, 1753, 1404, 78, 80, 1813, 1733, 1749, 890, 1056, 1693],
      [3248, 1665, 3225, 1657, 3246, 1729, 995, 1773, 984, 1745, 3243, 1653, 755, 1705, 3249, 1721, 666, 187, 1693, 1713, 44, 900, 1697, 1733, 3234],
      [3225, 1657, 480, 475, 1705, 1693, 367, 666, 1721],
      [3243, 1653, 3225, 1657, 3246, 1729, 984, 995, 1745, 1773, 3248, 1665, 3251, 1673, 3250, 1737, 654, 1193, 1179, 1709, 1785, 1793, 847, 838, 1781, 1697, 286, 769, 1721, 1761, 747, 1243, 246, 1705, 1757, 1749, 1123]
    ] (by decide +kernel)

private theorem block3253 {env : Nat → Bool}
    (prior : PrefixSat database env 3253) : PrefixSat database env 3261 :=
  Rup.checkBlock_sound prior
    [
      [176, 2573, 1693],
      [3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 367, 1705, 480, 1665, 828, 837, 1737, 1741, 908, 898, 1717, 1781, 1133, 1120, 1789, 1769, 973, 1351, 548, 1745, 1713, 1765, 1260, 465, 1825, 1733, 1342, 301, 1757],
      [3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 367, 1705, 3254, 1653, 656, 663, 1729, 1709, 984, 2492, 1745, 1717, 918, 2434, 1757, 1665, 738, 490, 1725],
      [3255, 1721, 3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 656, 663, 1729, 1709, 2620, 2492, 1745, 1717, 918, 1757, 1054, 1042, 1733, 1805, 1255],
      [738, 1725, 910, 920, 2474, 1733, 1765, 1709, 821, 289, 1729, 1697, 76, 909, 1737],
      [298, 295, 1769, 1709, 1120, 41, 1737, 1705, 828],
      [3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 3255, 1721, 3256, 1653, 3251, 1665, 3257, 1757, 918, 1717, 991, 1713, 465, 1733, 3258, 1745, 984, 2658, 1729, 1697, 821, 2507, 1765, 1709, 993],
      [982, 41, 1753, 1705, 828, 1737, 1120, 399, 1769]
    ] (by decide +kernel)

private theorem block3261 {env : Nat → Bool}
    (prior : PrefixSat database env 3261) : PrefixSat database env 3269 :=
  Rup.checkBlock_sound prior
    [
      [991, 1713, 1133, 1120, 1789, 1769, 973, 1745, 3258, 1733, 1240, 1255, 1793, 1805, 304, 1581, 1781, 1861, 1468],
      [3259, 1693, 666, 1665, 3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 918, 1717, 991, 1713, 3260, 1709, 663, 1653, 3261, 1737, 828, 819, 909, 258, 1705, 1773, 1697, 1725, 995, 764, 674, 1729, 1741, 1753, 254],
      [3225, 1657, 828, 909, 258, 1705, 1697, 1725, 1123, 983, 1749],
      [3225, 1657, 994, 1725, 822, 1761, 919, 1697, 3234, 595, 1733, 1793, 1240],
      [3262, 1757, 3259, 1693, 666, 1665, 3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 3260, 1709, 663, 1653, 3263, 1737, 1133, 1120, 1789, 1769, 973, 1745, 1359, 1342, 1813, 1825, 3264, 1705, 837, 1260, 1741, 1765, 542],
      [642, 1397, 1785],
      [3262, 1757, 3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 3265, 1713, 980, 1761, 919, 929, 1697, 1801, 3266, 1729, 984, 397, 1745],
      [3259, 1693, 3253, 1701, 3252, 1681, 63, 1673, 3225, 1657, 666, 1665, 3267, 1717, 908, 1741, 582, 1653, 656, 663, 1729, 1709, 2434]
    ] (by decide +kernel)

private theorem block3269 {env : Nat → Bool}
    (prior : PrefixSat database env 3269) : PrefixSat database env 3277 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 3253, 1701, 3252, 1681, 63, 1673, 3259, 1693, 3268, 1721, 367, 1705, 285, 1717, 659, 1665, 828, 1737, 1133, 1120, 1789, 1769, 973, 1299, 1315, 1745, 1785, 1833, 1475, 1753, 193, 1389, 1761],
      [3225, 1657, 367, 1705, 475, 1665, 161, 1681, 1133, 1120, 1789, 1769, 548, 1299, 1765, 1785, 920, 1245, 1725, 1773, 822, 302, 1761],
      [3225, 1657, 3269, 1661, 172, 1653, 174, 1693, 475, 1665, 161, 1681, 367, 651, 1705, 1749, 828, 837, 839, 1737, 1741, 1713, 3270, 1717, 831, 840, 1725, 1753, 920, 731, 1765, 1785, 1304, 1495, 1789, 1865, 1426],
      [3225, 1657, 831, 1725, 910, 920, 1733, 1765, 75, 821, 1729],
      [821, 1729, 984, 995, 1745, 1773, 900, 819, 1733, 1737, 78, 1133, 1741, 1789, 548],
      [3269, 1661, 174, 1693, 172, 1653, 3225, 1657, 475, 1665, 161, 1681, 3271, 1721, 3272, 1717, 3273, 1765, 920, 993, 1004, 1725, 1709, 1809, 822, 1761, 919, 1697, 2507, 2508, 1713, 1705, 991, 1110, 1757],
      [3273, 152, 1765, 1725, 920],
      [3269, 1661, 174, 1693, 172, 1653, 3225, 1657, 3274, 1673, 63, 61, 1681, 1665, 3245, 1705, 44, 1697, 283, 1709, 654, 1737, 3275, 1717, 493, 1757, 1123, 1749, 1190, 651, 1773, 1721, 900, 982, 1733, 1753, 1290, 1361, 1821]
    ] (by decide +kernel)

private theorem block3277 {env : Nat → Bool}
    (prior : PrefixSat database env 3277) : PrefixSat database env 3285 :=
  Rup.checkBlock_sound prior
    [
      [3276, 1701, 3269, 1661, 174, 1693, 172, 1653, 3225, 1657, 390, 1733, 900, 910, 1773, 1725, 1190, 831, 1749, 1681, 839, 989, 1713, 1705, 465, 155, 1673, 1697, 661, 283, 1709],
      [174, 1693, 172, 1653, 61, 668, 283, 1665, 1729, 1697, 830, 365, 1713],
      [3276, 1701, 3269, 1661, 174, 1693, 172, 1653, 3225, 1657, 3278, 1673, 475, 161, 1665],
      [3277, 1717, 3276, 1701, 3269, 1661, 174, 1693, 172, 1653, 3225, 1657, 3279, 1681, 63, 484, 1673, 1721, 475, 1665, 651, 1749, 839, 1713, 465, 1733, 586, 1757, 1290, 1821, 1259, 1406, 1761, 1765, 822, 920, 1725],
      [174, 1693, 172, 1653, 63, 484, 1673, 1721, 475, 1665, 651, 1749, 839, 1713, 39, 1725, 920, 1765, 1172, 1406, 1821],
      [3225, 1657, 3269, 1661, 172, 174, 1653, 1693, 3276, 1701, 3277, 1717, 3280, 1709, 3281, 1681, 661, 1673, 475, 161, 1665],
      [3225, 1657, 475, 161, 1665],
      [3282, 1677, 3225, 1657, 3283, 1673, 661, 654, 1701, 1737, 267, 564, 755, 1665, 1725, 1705, 563, 910, 44, 1729, 1733, 1697, 76, 674, 1721, 1753, 739]
    ] (by decide +kernel)

private theorem block3285 {env : Nat → Bool}
    (prior : PrefixSat database env 3285) : PrefixSat database env 3293 :=
  Rup.checkBlock_sound prior
    [
      [3282, 1677, 3225, 1657, 564, 1725, 485, 910, 920, 1705, 1733, 1765, 44, 1697, 2484, 674, 1661, 1753, 1304, 1288, 739, 1789, 1829, 1721, 973, 1143, 1745, 1777, 589, 242, 1769, 1801, 1356],
      [479, 2573, 1661],
      [3282, 1677, 3225, 1657, 3286, 1701, 267, 1665, 475, 3285, 1673],
      [3287, 1681, 3284, 1709, 3282, 1677, 267, 564, 1665, 1725, 485, 910, 920, 1705, 1733, 1765, 44, 979, 1697, 1721, 289],
      [3282, 1677, 3225, 1657, 3287, 1681, 3283, 3284, 1673, 1709, 3288, 1701, 2573, 1661, 283, 1697, 469, 1717, 390, 1733, 900, 1773, 1129, 1721, 2569, 2664, 1713],
      [3282, 1677, 3289, 1653, 378, 1661, 3225, 1657, 3130, 386, 1705, 1717, 469, 914, 904, 1697, 1741, 1757, 742, 1058, 1709, 1749, 283, 70, 586, 1673, 1713, 1733, 460, 146, 1753, 1725, 674],
      [3225, 1657, 460, 261, 1753, 1725, 674],
      [1061, 769, 1729]
    ] (by decide +kernel)

private theorem block3293 {env : Nat → Bool}
    (prior : PrefixSat database env 3293) : PrefixSat database env 3301 :=
  Rup.checkBlock_sound prior
    [
      [3290, 1701, 3282, 1677, 3289, 1653, 378, 1661, 3225, 1657, 987, 1741, 742, 1709, 283, 1673, 663, 1681, 161, 1665, 3291, 1713, 1127, 1114, 1765, 1793, 979, 3292, 1721, 1761, 1129, 980, 1773, 1717, 1050, 73, 1725],
      [3290, 1701, 3282, 1677, 3289, 1653, 378, 1661, 3225, 1657, 3293, 1697, 469, 44, 1717, 1705, 750, 758, 1709, 1749, 1125, 1190, 1757, 1773, 1174, 1188, 1813, 1765, 1404, 142, 1741],
      [750, 758, 1709, 1749, 586, 1190, 2567, 1757, 1773, 1725, 1188, 186, 1765, 1741, 140],
      [894, 1306, 1797],
      [3294, 1733, 3289, 1653, 3282, 1677, 378, 1661, 3290, 1701, 3295, 1717, 3296, 1757, 586, 1709, 742, 1741, 152, 1725, 190, 1749, 3225, 1657, 469, 1697, 835, 1673, 1375, 1420, 1809, 1805, 1236, 1606, 1729, 1781, 1117],
      [3282, 1677, 3225, 1657, 3289, 1653, 378, 1661, 3290, 1701, 3294, 1733, 3295, 1717, 469, 1697, 3296, 1757, 586, 1709, 742, 152, 1741, 1725, 998, 1785, 3297, 1877, 1464, 1563, 1797, 1789, 1400],
      [576, 750, 1653],
      [3225, 1657, 3282, 1677, 3298, 1693, 3299, 1717, 469, 1697, 835, 1673, 914, 1701, 570, 1653, 487, 998, 1713, 1785, 41, 264, 261, 1705, 1665, 755, 1446, 1737, 1725, 747, 490, 1817, 1721, 1745, 1479, 1177, 1801]
    ] (by decide +kernel)

private theorem block3301 {env : Nat → Bool}
    (prior : PrefixSat database env 3301) : PrefixSat database env 3309 :=
  Rup.checkBlock_sound prior
    [
      [3298, 1693, 3282, 1677, 3225, 1657, 3299, 1717, 469, 1697, 835, 1673, 3300, 1741, 742, 1653, 570, 1701, 479, 661, 1681],
      [3301, 1709, 586, 1757, 3298, 1693, 3282, 1677, 3225, 1657, 469, 904, 1697, 1701, 283, 289, 570, 1673, 1721, 1653, 663, 1188, 1681, 1765, 161, 979, 1665],
      [3298, 1693, 3282, 1677, 3301, 1709, 586, 1757, 3302, 1717, 576, 390, 1653, 1701, 1174, 1188, 758, 1813, 1765, 1749, 932, 1773, 1404, 140, 1741],
      [3282, 1677, 3298, 1693, 3299, 1709, 576, 1653, 386, 1701, 758, 1749, 2560, 1765, 3303, 1733, 3225, 1657, 1174, 142, 1813, 1741, 987, 1404, 1697, 1773, 474, 995, 1681, 1729, 1129, 649, 1721, 1673, 747, 2664, 1705, 1713, 2538],
      [3282, 1677, 3298, 1693, 3299, 1709, 576, 1653, 386, 1701, 758, 1749, 2560, 1765, 987, 396, 1697, 1725, 1125, 1050, 261, 1705, 1773, 1713, 1247],
      [3225, 1657, 474, 1125, 1681, 1705, 155, 1247, 1713],
      [3304, 1757, 3282, 1677, 3298, 1693, 3299, 1709, 576, 1653, 386, 1701, 758, 1749, 2560, 1765, 3303, 1733, 3225, 1657, 3306, 1697, 283, 1673, 663, 1681, 1129, 161, 1721, 1665, 979],
      [283, 976, 1673, 1777, 663, 1363, 1506, 1681, 1761, 1857, 1493]
    ] (by decide +kernel)

private theorem block3309 {env : Nat → Bool}
    (prior : PrefixSat database env 3309) : PrefixSat database env 3317 :=
  Rup.checkBlock_sound prior
    [
      [3303, 1733, 3298, 1693, 3282, 1677, 3225, 1657, 576, 3299, 1653, 1709, 386, 758, 1701, 1749, 2560, 1765, 3304, 1757, 3305, 1741, 3307, 1773, 1050, 1725, 1288, 1829, 3308, 1697, 474, 1125, 1681, 1705, 157, 155, 1673, 1713, 482, 73, 1665, 1721, 979],
      [3225, 1657, 161, 1493, 1665, 1761, 1346, 1809, 1073, 1713, 1199, 1753, 815, 905, 1789, 1705, 1370, 2530, 1721],
      [479, 663, 1701],
      [3225, 1657, 3282, 1677, 3309, 1717, 469, 1697, 3303, 1733, 3298, 1693, 976, 987, 1777, 1741, 742, 1709, 283, 1673, 3311, 1681, 161, 3310, 1665, 1857, 1506, 1773, 1129, 1721, 367, 979, 990, 1705, 1765, 1753, 1127, 905, 1713],
      [1191, 1583, 1745, 1869, 1255, 1278, 1805],
      [3282, 1677, 3309, 1717, 3298, 1693, 3312, 1653, 570, 1701, 904, 1757, 914, 1741, 3225, 1657, 479, 1681, 3303, 1733, 161, 1665, 480, 1705, 2530, 563, 1721, 1729, 1116, 1129, 1785, 1773, 689, 1355, 1813, 1797, 3313, 1777, 1244, 800, 1761, 1849, 641, 1266, 1789],
      [3298, 1693, 3282, 1677, 3225, 1657, 3309, 1717, 469, 1697, 3312, 1653, 570, 1701, 479, 1681, 3314, 1673, 283, 661, 1709],
      [3282, 1677, 3315, 1661, 378, 1653, 3298, 1693, 570, 1701, 661, 1709, 668, 1729, 576, 1717, 3225, 1657, 69, 286, 1705, 1721, 557, 2538, 1753, 1713, 674, 38, 1725]
    ] (by decide +kernel)

private theorem block3317 {env : Nat → Bool}
    (prior : PrefixSat database env 3317) : PrefixSat database env 3325 :=
  Rup.checkBlock_sound prior
    [
      [3298, 1693, 3315, 1661, 3282, 1677, 378, 1653, 576, 1717, 659, 1665, 570, 1701, 3225, 1657, 668, 1729, 3316, 1697, 464, 365, 1737, 1713, 755, 2538, 1705],
      [3225, 1657, 464, 1737, 755, 1133, 1120, 1705, 1789, 1769, 994, 1725, 822, 1282, 1761, 1853, 919, 1525, 1721, 1781, 2664, 1351, 1713],
      [3225, 1657, 917, 907, 1753, 1745, 739, 393, 1721, 1729, 286, 254, 1709, 1741, 1122, 494, 1761],
      [822, 555, 1725, 1737, 994, 1120, 1769],
      [286, 1709, 929, 1801, 1172, 1765, 762, 1348, 1733],
      [3282, 1677, 3315, 1661, 378, 1653, 3298, 1693, 576, 1717, 570, 1701, 659, 1665, 3317, 1681, 3318, 1697, 3225, 1657, 3319, 1713, 3320, 1761, 1244, 1259, 1777, 1821, 1065, 1107, 1729, 1769, 1130, 1725, 3321, 38, 1721],
      [1259, 1821, 1107, 3321, 1769],
      [3298, 1693, 3315, 1661, 3282, 1677, 378, 1653, 576, 1717, 659, 1665, 570, 1701, 3225, 1657, 3317, 1681, 3318, 1697, 3322, 1705, 747, 755, 69, 1721, 1737, 1709, 3323, 1761, 1122, 822, 1745, 1725, 2631, 674, 1729, 1753, 143]
    ] (by decide +kernel)

private theorem block3325 {env : Nat → Bool}
    (prior : PrefixSat database env 3325) : PrefixSat database env 3333 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 3298, 1693, 3315, 1661, 3282, 1677, 378, 1653, 576, 1717, 659, 1665, 3324, 1673, 161, 1681, 570, 1701, 822, 980, 969, 1725, 1713, 1805, 3320, 555, 930, 1705, 1737, 1765, 1120, 1357, 1769, 1697, 1005, 69, 1813, 1709, 1109],
      [846, 69, 1741, 1709, 1363, 1172, 1829, 1765, 1170, 86, 1773],
      [3298, 1693, 3282, 1677, 3315, 1661, 378, 1653, 576, 1717, 659, 1665, 570, 1701, 3225, 1657, 3325, 1761, 1259, 1821, 1107, 1769, 1244, 1777, 3324, 1673, 161, 1681, 3326, 1705, 367, 994, 1721, 1725, 929, 1038, 1801, 1773, 1348, 86, 1733, 1765, 289, 1172, 1709],
      [3225, 1657, 3282, 1677, 3298, 1693, 3315, 1661, 378, 1653, 576, 570, 1717, 1701, 659, 1665, 3324, 1673, 161, 1681, 3325, 1761, 1244, 1259, 1777, 1821, 1107, 1769, 3327, 1697, 919, 1721, 367, 1705, 1315, 1299, 1833, 1785, 1475, 197, 1753],
      [3225, 1657, 3328, 1685, 653, 1713, 161, 991, 1363, 1681, 1757, 1829, 919, 963, 1721, 1785, 805, 199, 1793],
      [3225, 1657, 747, 755, 1721, 1737, 919, 464, 1681, 1677, 661, 748, 1709],
      [3225, 1657, 161, 1681, 919, 1721, 3328, 1685, 653, 1713, 1346, 3329, 1809, 1769, 773, 1745, 553],
      [3225, 1657, 1244, 1777, 3328, 1685, 846, 1741, 653, 1713, 3330, 1673, 265, 1709, 748, 1677, 3331, 464, 1693, 1737, 3077, 1725, 296, 1192, 1749, 1781, 732]
    ] (by decide +kernel)

private theorem block3333 {env : Nat → Bool}
    (prior : PrefixSat database env 3333) : PrefixSat database env 3341 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 161, 367, 1681, 1721, 919],
      [3225, 1657, 739, 2664, 1753, 1713, 917],
      [3225, 1657, 3333, 1673, 3334, 1721, 919, 1681, 668, 155, 1729, 1713, 2538],
      [3335, 1705, 3225, 1657, 747, 1721, 919, 1681, 668, 661, 1729, 1709, 365, 71, 1713],
      [3328, 1685, 3225, 1657, 3335, 1705, 3332, 1717, 3336, 1673, 161, 265, 1681, 1709, 285, 71, 1693, 1713, 754, 465, 1733],
      [1172, 556, 1765, 1733, 762],
      [3225, 1657, 3328, 1685, 3337, 1697, 667, 1725, 660, 1713, 2596, 1693, 161, 1681, 831, 1717, 1244, 1259, 991, 1777, 1821, 1757, 3338, 1709, 69, 1350, 1705, 1793, 462, 1110, 1510, 1745, 1809, 1841, 781],
      [3225, 1657, 462, 917, 1745, 1753, 397, 739, 1729, 1721, 557, 1681, 831, 494, 1717, 1741, 254]
    ] (by decide +kernel)

private theorem block3341 {env : Nat → Bool}
    (prior : PrefixSat database env 3341) : PrefixSat database env 3349 :=
  Rup.checkBlock_sound prior
    [
      [3328, 1685, 3225, 1657, 3337, 1697, 2596, 660, 667, 1693, 1713, 1725, 3339, 1673, 3340, 1705, 69, 747, 755, 1709, 1721, 1737, 661, 183, 1681, 1729, 831, 1313, 1297, 1717, 1825, 1793, 1244, 1477, 1777, 1745, 2944, 1395, 1809],
      [3225, 1657, 3328, 1685, 667, 1725, 660, 1713, 267, 1677, 3245, 1705, 462, 917, 1745, 1753, 397, 739, 1729, 1721, 557, 982, 1681, 1709, 831, 748, 1717],
      [3341, 1701, 267, 1677, 3328, 1685, 3225, 1657, 660, 667, 1713, 1725, 3342, 1673, 161, 1681, 831, 1717, 991, 740, 1757, 1749, 1123, 848, 1705, 1785, 837, 642, 1741, 1729, 898, 1131, 1781],
      [3328, 1685, 3341, 1701, 3343, 1697, 45, 1693, 267, 1677, 3225, 1657, 161, 265, 3333, 1681, 1709, 1705, 285, 748, 1717],
      [3225, 1657, 3341, 1701, 3343, 1697, 3344, 1673, 3245, 1705, 3334, 1721, 919, 1681, 155, 1713, 907, 2541, 1745],
      [3225, 1657, 3334, 155, 1721, 1713, 907, 2541, 1745],
      [3328, 1685, 3225, 1657, 660, 667, 3342, 1713, 1725, 1701, 3340],
      [3225, 1657, 3347, 1697, 3334, 3346, 1721, 1681, 919]
    ] (by decide +kernel)

private theorem block3349 {env : Nat → Bool}
    (prior : PrefixSat database env 3349) : PrefixSat database env 3357 :=
  Rup.checkBlock_sound prior
    [
      [3330, 3336, 1717],
      [3345, 1661, 3328, 1685, 3225, 1657, 3348, 1705, 3245, 747, 1701, 1721, 484, 1681, 661, 1709, 3349, 1697, 660, 70, 1713],
      [70, 1244, 1709, 1777, 835, 846, 1733, 1741, 148],
      [3225, 1657, 3350, 1673, 161, 1681, 3345, 1661, 3328, 1685, 660, 667, 1713, 1725, 831, 1717, 3351, 1701, 267, 1677, 748, 1709, 150, 835, 1733],
      [3225, 1657, 3350, 1673, 161, 1681, 3345, 1661, 3328, 1685, 3352, 1697, 919, 474, 1721, 1677, 262, 1709, 748, 384, 756, 1717, 1693, 1741, 45, 653, 1701, 1713, 71],
      [3328, 1685, 3225, 1657, 3345, 1661, 3350, 1673, 161, 1681, 3353, 1705, 3333, 367, 1697, 1721, 660, 667, 484, 1713, 1725, 1701, 831, 267, 1717, 1677, 991, 740, 1757, 1749, 1123],
      [3354, 1653, 3328, 1685, 3225, 1657, 3333, 467, 1697, 1725, 667],
      [150, 152, 1733, 1693, 912]
    ] (by decide +kernel)

private theorem block3357 {env : Nat → Bool}
    (prior : PrefixSat database env 3357) : PrefixSat database env 3365 :=
  Rup.checkBlock_sound prior
    [
      [837, 663, 656, 1741, 1709, 1729, 393, 1745, 826, 1661, 3356, 1717, 285, 908, 1693, 1677, 156],
      [660, 1713, 2596, 1661, 826, 479, 1745, 1677, 397, 830, 1729],
      [3355, 1705, 3225, 1657, 161, 1681, 3354, 1653, 3328, 1685, 660, 667, 1713, 1725, 3357, 1701, 70, 1709, 3358, 1693, 285, 912, 1717, 1733, 148, 987, 1741],
      [3354, 1653, 3328, 1685, 3225, 1657, 161, 1681, 3355, 1705, 3359, 1697, 919, 1721, 262, 1709, 670, 1737, 899, 1777, 846, 2739, 1395, 1413, 1741, 1785, 1809, 1849, 653, 1438, 1138, 1713, 1817, 1757, 773, 1570, 1745, 1725, 553, 1350, 1769, 1793, 199],
      [3225, 1657, 46, 919, 1681],
      [3328, 1685, 3225, 1657, 3354, 1653, 3360, 1673, 472, 477, 1705, 1693, 3245, 747, 1701, 1721, 3361, 1697, 660, 2596, 1713, 1661, 183, 484, 1729, 1681, 830, 47, 1677],
      [3225, 1657, 161, 1673, 3328, 1685, 660, 1713, 3362, 1761, 47, 1677, 830, 839, 1729, 1749, 183, 2621, 1251, 1705, 1745, 1789, 472, 187, 2546, 1653, 1737, 1817, 654, 634, 1709, 1733, 292],
      [3225, 1657, 161, 1673, 2538, 917, 907, 1729, 1753, 1745, 187, 2546, 1148, 1737, 1817, 1849, 1479, 1031, 1801]
    ] (by decide +kernel)

private theorem block3365 {env : Nat → Bool}
    (prior : PrefixSat database env 3365) : PrefixSat database env 3373 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 161, 1673, 3328, 1685, 667, 1725, 660, 1713, 3362, 1761, 3363, 1693, 477, 1653, 813, 1797, 3364, 1705, 3245, 1701, 661, 69, 1709],
      [3328, 1685, 3225, 1657, 660, 1713, 161, 1673, 3365, 1721, 747, 739, 1705, 1753, 917],
      [3328, 1685, 3225, 1657, 667, 1725, 3362, 1761, 3366, 1681, 822, 1653, 467, 1705, 660, 1713, 747, 1673, 980, 3357, 1717, 1701, 285, 1693, 2596, 1661, 479, 651, 1677, 1749, 839],
      [667, 1725, 467, 1705, 660, 1713, 980, 3357, 1717, 1701, 285, 484, 1693, 1661, 2596],
      [3362, 1761, 3328, 1685, 3225, 1657, 667, 1725, 3366, 1681, 822, 1653, 467, 1705, 3367, 1721, 3368, 1673, 477, 3245, 1693, 1701, 2596, 484, 1661],
      [3369, 1697, 3225, 1657, 909, 1737, 3362, 1761, 3328, 1685, 2511, 755, 1709, 1673, 265, 1661, 484, 1701, 45, 837, 1693, 1741, 285, 653, 1717, 1713, 980],
      [729, 1195, 1793],
      [3369, 1697, 3225, 1657, 909, 1737, 3362, 1761, 3371, 1729, 2619, 1053, 1713]
    ] (by decide +kernel)

private theorem block3373 {env : Nat → Bool}
    (prior : PrefixSat database env 3373) : PrefixSat database env 3381 :=
  Rup.checkBlock_sound prior
    [
      [909, 1737, 2629, 1053, 1745, 1713, 187],
      [917, 907, 1753, 1745, 1291, 1817, 1405, 601, 1769],
      [3369, 1697, 3362, 1761, 3328, 1685, 3225, 1657, 909, 1737, 3370, 1705, 3372, 1673, 3373, 1729, 729, 1793, 3374, 1713, 653, 2666, 2658, 1041, 1741, 1709, 1745, 1809, 1122, 1358, 1693],
      [3225, 1657, 2664, 1053, 1673, 1729, 3371],
      [3375, 1721, 3369, 1697, 3362, 1761, 3328, 1685, 3225, 1657, 367, 262, 980, 1705, 1709, 1717, 285, 71, 1693, 1701, 45],
      [3225, 1657, 747, 3334, 1705],
      [3369, 1697, 3362, 1761, 3375, 1721, 3378, 1673, 3377, 1713, 555, 3376, 1737],
      [3328, 1685, 3225, 1657, 3362, 1761, 3369, 1697, 3379, 1681, 161, 46, 1673, 1693, 3378, 3346, 477, 1721, 1705, 1653, 755, 1737, 555, 654, 1713, 1709, 72, 1717, 464, 748, 1677]
    ] (by decide +kernel)

private theorem block3381 {env : Nat → Bool}
    (prior : PrefixSat database env 3381) : PrefixSat database env 3389 :=
  Rup.checkBlock_sound prior
    [
      [3380, 1665, 3328, 1685, 3225, 1657, 46, 1693, 666, 1661, 61, 1677, 469, 1717, 576, 1653, 487, 3126, 1733, 1725, 1129, 73, 74, 1773, 1709, 1729, 1302, 1117, 1781],
      [3380, 1665, 3328, 1685, 3225, 1657, 3381, 1681, 909, 62, 1737, 1677, 755, 474, 1705, 1661, 666, 1693, 45, 2847, 1701],
      [3382, 1713, 3380, 1665, 3225, 1657, 919, 909, 62, 2666, 2658, 1761, 1737, 1677, 1709, 1745, 755, 474, 1122, 1705, 1661, 1693, 42, 366, 1701, 1725, 754, 2623, 1733],
      [3380, 1665, 3328, 1685, 3225, 1657, 3382, 1713, 653, 1741, 3383, 1681, 46, 155, 1693, 1705, 666, 755, 1661, 1737, 61, 1677, 464, 1717, 576, 588, 1115, 1653, 1765, 1789, 3126, 1353, 1725, 1781, 1304, 924, 1701],
      [3328, 1685, 3384, 1673, 48, 1677, 3380, 1665, 46, 1693, 666, 1661, 388, 1709, 157, 1705, 3225, 1657, 653, 915, 1741, 1745, 361, 1191, 817, 1729, 1777, 1781, 2645, 1206, 1717, 1837, 1229],
      [157, 1705, 3225, 1657, 915, 1745, 361, 1191, 1177, 1729, 1777, 1801, 889, 1499, 1817, 1881, 1545, 1625, 1833],
      [1049, 1729, 1118, 1725, 74, 1717, 454, 991, 1757],
      [3380, 1665, 3328, 1685, 46, 1693, 666, 1661, 3384, 1673, 157, 1705, 48, 1677, 3225, 1657, 3386, 1713, 3387, 1777, 1205, 1191, 680, 1833, 1745, 1749, 925, 1785, 1023, 1881, 1499, 1376, 1801, 1813, 1112, 1292, 1653, 1741, 384, 1127, 1709, 1765, 647]
    ] (by decide +kernel)

private theorem block3389 {env : Nat → Bool}
    (prior : PrefixSat database env 3389) : PrefixSat database env 3397 :=
  Rup.checkBlock_sound prior
    [
      [3380, 1665, 3225, 1657, 185, 1729, 1061, 1049, 1761, 1777, 2509, 1191, 1709, 1745, 1122],
      [3384, 1673, 3380, 1665, 3328, 1685, 3225, 1657, 48, 157, 46, 1677, 1705, 1693, 666, 1661, 3388, 1737, 3389, 1713, 653, 905, 915, 1741, 1753, 1745, 399, 361, 1177, 1769, 1729, 1801, 978, 1725, 388, 3385, 77, 1709, 1701, 1733, 817, 1129, 1781, 1773, 504, 1404, 1761, 1813, 1109],
      [3390, 1681, 3225, 1657, 2658, 1745, 3328, 1685, 653, 1741, 909, 1737, 919, 1761, 3384, 1673, 3380, 1665, 666, 1122, 1661, 1709, 474, 670, 1677, 1653, 756],
      [3225, 1657, 3390, 1681, 909, 1737, 3384, 1673, 3380, 1665, 3328, 1685, 3391, 1693, 45, 470, 1701, 1653, 484, 670, 1661, 1709, 265],
      [3392, 1713, 3225, 1657, 3390, 1681, 909, 1737, 919, 1761, 3384, 1673, 3328, 1685, 45, 1701, 484, 1661, 265, 2847, 1709, 1705, 2509],
      [670, 384, 1653],
      [3380, 1665, 3225, 1657, 3384, 1673, 3390, 1681, 919, 909, 1761, 1737, 3393, 1693, 666, 1661, 474, 1677, 3394, 1709, 1122, 1745, 2632, 1191, 1729, 1777, 1195, 349, 1793],
      [3328, 1685, 3395, 1721, 262, 1709, 3225, 1657, 367, 1705, 3380, 1665, 285, 1717, 659, 748, 1661, 1677, 474]
    ] (by decide +kernel)

private theorem block3397 {env : Nat → Bool}
    (prior : PrefixSat database env 3397) : PrefixSat database env 3405 :=
  Rup.checkBlock_sound prior
    [
      [3328, 1685, 3395, 1721, 262, 1709, 3380, 1665, 3225, 1657, 3396, 1693, 45, 1701, 2429, 1677, 474, 990, 1661, 1753, 746, 731, 1725, 1785, 1250],
      [3225, 1657, 731, 1250, 1785],
      [3225, 1657, 367, 1705, 3380, 1665, 746, 374, 1725, 1677, 3398, 1753, 591, 1729, 830, 1713, 915, 147, 1745],
      [830, 1713, 915, 147, 1745],
      [3225, 1657, 3328, 1685, 3395, 1721, 262, 1709, 3397, 1653, 670, 1737, 899, 1777, 663, 1701, 367, 1705, 3380, 1665, 3399, 1661, 474, 1677, 3400, 1729, 2544, 591, 1741, 1753, 855, 905, 1813, 1713, 1292, 839, 1749],
      [3395, 1721, 3380, 1665, 3328, 1685, 3225, 1657, 367, 262, 1705, 1709, 3397, 1653, 670, 1737, 3401, 1693, 285, 1717, 659, 464, 1661, 1677, 388, 1725, 912, 1733, 37, 1048, 1729, 1781, 1131],
      [3395, 1721, 3380, 1665, 3328, 1685, 3225, 1657, 3402, 1673, 739, 2664, 62, 1753, 1713, 1677, 474, 1661, 2734, 1733, 492, 1693, 45, 754, 1701],
      [3328, 1685, 3403, 1681, 46, 1693, 3395, 1721, 3380, 1665, 3225, 1657, 739, 2664, 1753, 1713, 492, 1733, 259, 2734, 1709, 1661, 990, 61, 1677]
    ] (by decide +kernel)

private theorem block3405 {env : Nat → Bool}
    (prior : PrefixSat database env 3405) : PrefixSat database env 3413 :=
  Rup.checkBlock_sound prior
    [
      [384, 388, 1653, 1725, 912, 978, 1733, 1769, 1060, 1315, 1757, 1833, 1434],
      [653, 463, 1713, 1701, 71],
      [3380, 1665, 3328, 1685, 3225, 1657, 3395, 1721, 3403, 1681, 46, 1693, 3404, 1673, 367, 262, 48, 1705, 1709, 1677, 3405, 1661, 659, 1717, 3406, 1741, 582, 2550, 1701, 1653, 3238],
      [3328, 1685, 3225, 1657, 3407, 1697, 660, 1713, 3380, 1665, 747, 70, 1673, 1701, 48, 463, 1677, 1741, 756, 1653, 3238, 2453, 1693],
      [3407, 1697, 3328, 1685, 756, 987, 1653],
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 3408, 1705, 367, 563, 1673, 1729, 739, 1753, 990, 1677, 2575, 1693, 659, 492, 1717, 1733, 3409, 1741, 463, 1701, 668, 1653, 902, 976, 1765, 1777, 1298, 1350, 1789, 1793, 1251, 1440, 1749, 1809, 848, 1213, 1785, 1865, 1467],
      [3328, 1685, 3225, 1657, 3407, 1697, 660, 1713, 3380, 1665, 389, 1729, 62, 830, 1673, 1693, 367, 659, 1705, 1717, 285],
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 3410, 1681, 3411, 1677, 990, 979, 1753, 1765, 739, 731, 1062, 1673, 1785, 1717, 367, 652, 1705, 1745, 925]
    ] (by decide +kernel)

private theorem block3413 {env : Nat → Bool}
    (prior : PrefixSat database env 3413) : PrefixSat database env 3421 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 366, 1693, 659, 1717, 576, 3126, 1653],
      [3225, 1657, 367, 1705, 3328, 1685, 3407, 1697, 660, 1713, 3380, 1665, 731, 1785, 848, 925, 1749, 1745, 31, 32, 1757, 1737, 493],
      [493, 928, 1737, 1797, 1115, 1398, 1789],
      [3412, 1709, 3413, 1677, 3411, 1681, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 582, 1741, 463, 1701, 661, 1673, 3414, 1753, 3415, 1757, 354, 1773, 497, 556, 1733],
      [3412, 1709, 3413, 1677, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3416, 1653, 912, 902, 1733, 1765, 556, 987, 1757, 1741, 928, 1797, 1554, 1164, 1853],
      [3412, 1709, 3413, 1677, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3417, 1693, 746, 738, 1701, 1757, 918],
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 3412, 1709, 3418, 1717, 659, 1693, 152, 746, 1701],
      [3328, 1685, 3225, 1657, 3407, 1697, 660, 1713, 3380, 1665, 61, 830, 839, 1673, 1729, 1749, 980, 389, 1236, 1761, 1681, 1809, 1073]
    ] (by decide +kernel)

private theorem block3421 {env : Nat → Bool}
    (prior : PrefixSat database env 3421) : PrefixSat database env 3429 :=
  Rup.checkBlock_sound prior
    [
      [3328, 1685, 3419, 1661, 3420, 1677, 47, 1681, 3225, 1657, 3407, 1697, 667, 1725, 3380, 1665, 154, 1709, 990, 564, 1753, 1653, 739, 663, 1673],
      [3419, 1661, 3328, 1685, 3225, 1657, 3420, 1677, 47, 1681, 3421, 479, 1701],
      [61, 384, 1673, 1709, 835],
      [667, 1725, 660, 1713, 389, 1729, 37, 1733, 912, 1653, 3423, 1677, 479, 564, 1701],
      [3225, 1657, 3328, 1685, 3380, 1665, 3407, 1697, 3419, 1661, 3422, 1693, 3424, 1681, 667, 1725, 660, 1713, 48, 1673, 739, 1753, 990, 492, 1709, 1733, 148, 150, 1741, 1701, 914],
      [3419, 1661, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 3422, 1693, 3424, 1681, 3425, 1677, 61, 1673, 367, 980, 1705, 1761, 989, 1061, 1073, 1749, 1729, 1809, 1236],
      [3426, 1717, 3419, 1661, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 61, 1673, 367, 1705, 285, 1681, 3405, 978, 1709, 1769, 826, 1299, 1745, 1785, 925],
      [3426, 1717, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3427, 1677, 576, 3126, 1653]
    ] (by decide +kernel)

private theorem block3429 {env : Nat → Bool}
    (prior : PrefixSat database env 3429) : PrefixSat database env 3437 :=
  Rup.checkBlock_sound prior
    [
      [3428, 1693, 3426, 1717, 3419, 1661, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 1062, 47, 1765, 1681, 979, 479, 1709, 1701, 156],
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 3419, 1661, 3426, 1717, 3428, 1693, 3429, 1677, 61, 830, 839, 1673, 1729, 1749, 1118, 1251, 1190, 1176, 1777, 1789, 1773, 1805, 1115, 1308, 1737, 1741, 498, 350, 1757],
      [3380, 1665, 61, 1673, 3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 830, 839, 1729, 1749, 389, 1118, 1236, 183, 1190, 1681, 1777, 1809, 1705, 1773, 1205, 1073, 1355, 1833, 1761, 1797, 804],
      [3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 389, 1118, 1131, 183, 1681, 1777, 1781, 1705, 1191, 1745, 401, 1428, 1761, 1857, 1493],
      [3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 831, 484, 1653, 1701, 656],
      [3430, 1721, 3328, 1685, 3225, 1657, 3407, 1697, 660, 1713, 3380, 1665, 61, 1673, 3431, 1693, 3432, 1729, 3433, 1681, 2538, 1061, 1049, 1705, 1761, 1777, 72, 1191, 1709, 1745, 1122],
      [3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3380, 1665, 3434, 1661, 666, 1693, 746, 738, 1701, 1757, 918],
      [3435, 1717, 3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 666, 1693, 830, 839, 746, 1729, 1749, 1701, 2455, 740, 1653]
    ] (by decide +kernel)

private theorem block3437 {env : Nat → Bool}
    (prior : PrefixSat database env 3437) : PrefixSat database env 3445 :=
  Rup.checkBlock_sound prior
    [
      [3430, 1721, 3328, 1685, 3225, 1657, 3407, 1697, 660, 1713, 3380, 1665, 3435, 1717, 3436, 1661, 61, 1673, 3432, 980, 991, 1729, 1761, 1757, 1061, 1681, 484, 929, 1701, 1801, 3266],
      [3328, 1685, 3225, 1657, 3407, 1697, 667, 1725, 3437, 1677, 564, 1653, 3356, 1709, 3380, 1665, 894, 1188, 1797, 1765, 1001, 902, 1753, 1693, 251, 3296, 1741, 1733, 987],
      [3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3437, 1677, 564, 1653, 3430, 1721, 660, 1713, 3356, 1709, 3438, 1757, 1060, 991, 1072, 1733, 1673, 1805, 292, 1237, 1745],
      [564, 1653, 1062, 1050, 3126, 1765, 1773, 1693, 1247, 156, 1705, 1709, 72],
      [3437, 1677, 3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 660, 1713, 3380, 1665, 564, 1653, 3440, 1717, 3439, 1729, 389, 1681, 47, 1693, 912, 902, 1733, 1765, 987, 1127, 1741],
      [3328, 1685, 3437, 1677, 3430, 1721, 3225, 1657, 3441, 1701, 484, 1681, 48, 1673, 47, 1693, 3407, 1697, 667, 1725, 660, 1713, 904, 914, 1757, 1741, 1127, 1765, 902, 1653, 675, 661, 1729, 1709, 2538, 70, 1705],
      [3126, 576, 1653],
      [3437, 1677, 3430, 1721, 3225, 1657, 3328, 1685, 3407, 1697, 667, 1725, 3441, 1701, 484, 1681, 47, 1693, 3442, 1717, 3443]
    ] (by decide +kernel)

private theorem block3445 {env : Nat → Bool}
    (prior : PrefixSat database env 3445) : PrefixSat database env 3453 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 3328, 1685, 3380, 1665, 3407, 1697, 667, 1725, 3430, 1721, 3437, 1677, 3444, 1661, 666, 1693, 374, 3077, 1653],
      [3445, 1669, 3225, 1657, 160, 47, 158, 1661, 1681, 1701, 479],
      [3225, 1657, 69, 1705, 563, 2538, 1665, 1713, 462, 2537, 1745],
      [3346, 365, 1705, 1713, 72],
      [3225, 1657, 479, 1681, 48, 1673, 3446, 1693, 661, 668, 1709, 1729, 3447, 1697, 469, 1717, 3448, 1665, 563, 1705, 978, 755, 1769, 1737, 1128],
      [3445, 1669, 3225, 1657, 272, 477, 1665],
      [1689, 3446, 1694, 1693, 3445, 1671, 1669, 3225, 1659, 1657, 1691, 479, 1681, 1683, 48, 1673, 1674, 3450, 1653, 1655, 376, 661, 668, 3449, 1885, 1679, 1709, 1710, 1729, 1731, 1721, 1723, 1887, 747, 739, 1890, 1705, 1707, 1753, 1754, 2424, 563, 2538, 2072, 1665, 1667, 1713, 1715, 2077, 3346, 462, 1242, 1257, 1893, 38, 149, 2347, 2082, 1697, 1698, 1745, 1746, 1785, 1786, 1813, 1815, 1896, 1717, 1718, 1737, 1738, 1769, 1770, 2087, 283, 1199, 407, 1899, 182, 981, 992, 1687, 1809, 1811, 1801, 1803, 1902, 1727, 1757, 1758, 1761, 1763, 2092, 1029, 883, 1348, 1905, 498, 1072, 813, 2097, 1857, 1858, 1842, 1733, 1734, 1908, 1777, 1779, 1805, 1807, 1797, 1798, 2102, 301, 1911, 809, 1559, 1537, 1519, 16, 1148, 2107, 1781, 1783, 1914, 1741, 1742, 1873, 1875, 1866, 1829, 1831, 1817, 1818, 1849, 1851, 1104, 1917, 79, 1025, 1564, 1608, 1508, 1833, 1834, 1749, 1751, 1825, 1826, 1793, 1795, 1882, 1765, 1766, 1410, 1476, 699, 1333, 2341, 1392, 1839, 1789, 1791, 1853, 1855, 1862, 1821, 1822, 431, 526, 1869, 1870, 1878, 323, 2332, 1847, 2327, 2322, 2317, 2312, 2307, 2302, 2297, 2292, 2287, 2282, 2277, 2272, 2267, 2262, 2257, 2252, 2247, 2242, 2237, 2834, 2111, 2232, 1702, 2117, 2227, 1920, 2122, 2222, 1923, 2127, 2217, 1926, 2132, 2212, 1929, 2137, 2207, 1932, 2142, 1935, 2147, 1938, 2152, 1941, 2157, 1944, 2162, 1947, 2167, 1950, 2172, 1953, 2177, 1956, 2182, 1959, 2187, 1962, 2192, 1965, 2197, 1968, 2201, 1971],
      [744, 2529, 1733]
    ] (by decide +kernel)

private theorem block3453 {env : Nat → Bool}
    (prior : PrefixSat database env 3453) : PrefixSat database env 3461 :=
  Rup.checkBlock_sound prior
    [
      [3446, 1693, 3445, 1669, 3225, 1657, 1662, 2395, 162, 1653],
      [1689, 3453, 3446, 1693, 3445, 1669, 3225, 1657, 3451, 1661, 162, 1653, 2394, 912, 902, 1665, 1733, 1765, 272, 666, 659, 1298, 1681, 1721, 1717, 1789, 594, 1741, 827, 1705, 747, 288, 1673, 1729, 36, 1737, 670, 845, 1709, 1773, 734],
      [3225, 1657, 367, 656, 1705, 1729, 288],
      [1689, 3445, 1669, 3225, 1657, 3446, 1693, 3454, 1701, 2834, 261, 2529, 3452, 1653, 1713, 1733, 1661, 2394, 364, 1665, 1717, 272, 666, 1681, 1721, 3455, 1673, 3210, 739, 1697, 1753, 389, 990, 1729, 1709, 36, 2839, 1737],
      [3445, 1669, 3225, 1657, 2529, 3452, 1733, 1661, 364, 1717, 918, 908, 1757, 1741, 556, 1709, 756, 1653, 2394, 275, 1665],
      [477, 1673, 912, 1733, 36, 1737, 670, 1195, 1709, 1793, 259, 1697, 826, 1297, 1745, 1761, 1122],
      [3457, 1701, 3445, 1669, 3225, 1657, 912, 902, 275, 1733, 1765, 1665, 477, 2394, 1673, 1661, 161, 1681, 484, 1721, 3458, 1729, 1118, 1131, 1777, 1781, 1077, 1065, 1048, 1825, 1713, 1709, 1106, 1436, 1127, 550, 1773, 1749, 1741, 1757, 194],
      [259, 556, 1697, 1757, 3415]
    ] (by decide +kernel)

private theorem block3461 {env : Nat → Bool}
    (prior : PrefixSat database env 3461) : PrefixSat database env 3469 :=
  Rup.checkBlock_sound prior
    [
      [3459, 1653, 3445, 1669, 376, 1661, 3225, 1657, 53, 1665, 659, 1717, 831, 1681, 666, 1721, 3457, 1701, 3460, 1709, 756, 1741, 827, 1705, 747, 71, 1673, 1713, 2531, 1757, 928, 1296, 1797],
      [3225, 1657, 3445, 1669, 376, 1661, 53, 1665, 756, 1741, 827, 1705, 71, 1713, 646, 1769, 1315, 1128, 1833, 1737, 1230, 845, 1773],
      [354, 1773, 1394, 1412, 1813, 1845, 942, 1542, 1853, 1805, 1030],
      [3445, 1669, 3225, 1657, 3457, 1701, 3459, 1653, 376, 1661, 53, 1665, 666, 659, 1721, 1717, 831, 1681, 3461, 1733, 3462, 1709, 661, 1673, 367, 265, 1705, 1697, 3415, 1757, 3463, 1741, 291, 1729, 461, 1749, 398, 1765, 1172, 647, 1821, 1737, 1141, 845, 1769, 1773, 27, 1761, 1061, 1713, 905, 1185, 1753],
      [3464, 1693, 3445, 1669, 3225, 1657, 572, 1653, 376, 831, 1661, 1681, 53, 46, 266, 661, 1665, 1697, 1705, 1673, 3415, 470, 1757, 1713, 556, 730, 358, 830, 839, 1733, 1789, 1741, 1729, 1749, 683, 294, 1292, 1761, 1753, 1813, 29, 600, 1765],
      [830, 839, 1729, 1749, 294, 1292, 1753, 1813, 29, 600, 1765],
      [3464, 1693, 3445, 1669, 3225, 1657, 275, 1653, 831, 1681, 266, 1705, 683, 1761, 3466, 1713, 470, 981, 1673],
      [3465, 1701, 3464, 1693, 3445, 1669, 3225, 1657, 2475, 1757, 556, 730, 1733, 1789, 3467, 1665, 53, 52, 1653, 1673, 467, 981, 1705, 1713, 683, 3466, 1761]
    ] (by decide +kernel)

private theorem block3469 {env : Nat → Bool}
    (prior : PrefixSat database env 3469) : PrefixSat database env 3477 :=
  Rup.checkBlock_sound prior
    [
      [3464, 1693, 3465, 1701, 45, 1697, 3445, 1669, 3225, 1657, 3468, 1661, 376, 1653, 275, 987, 1665, 1733, 467, 835, 1705, 1673, 747, 1721, 993, 982, 1765, 1753, 821, 294, 1729],
      [3464, 1693, 3445, 1669, 3225, 1657, 3465, 1701, 45, 1697, 3469, 1741, 908, 358, 1661, 1757, 376, 493, 1653, 1737, 275, 258, 1665, 1713, 467, 830, 839, 1705, 1729, 1749, 183, 651, 1721],
      [3464, 1693, 3445, 1669, 3225, 1657, 3470, 1717, 566, 152, 1653, 1701, 376, 740, 1661, 1749, 53, 839, 1665, 1713, 652, 39, 470, 1745, 1721, 1673, 661, 1681, 822, 1761, 3361, 494, 1697, 1741, 589, 646, 1769],
      [566, 748, 1653],
      [3445, 1669, 3464, 1693, 3471, 1709, 3472, 1717, 3225, 1657, 572, 275, 269, 1701, 1665, 1681, 467, 663, 1705, 1673, 755, 747, 1737, 1721, 258, 72, 1713],
      [1689, 3445, 1669, 3225, 1657, 3456, 1677, 3464, 1693, 3471, 1709, 3472, 1717, 3473, 1653, 376, 831, 756, 1661, 1681, 1741, 53, 46, 266, 908, 1665, 1697, 1705, 1701, 3415, 70, 1757, 1713, 470, 981, 1673],
      [3445, 1669, 3225, 1657, 831, 1681, 266, 3283, 1705, 1673, 747, 755, 1721, 1737, 654, 1709, 72, 1713, 981, 992, 1757, 1761, 813, 252, 1797, 1749, 928, 989, 1661],
      [3445, 1669, 3225, 1657, 2666, 258, 981, 1697, 1737, 1757, 493]
    ] (by decide +kernel)

private theorem block3477 {env : Nat → Bool}
    (prior : PrefixSat database env 3477) : PrefixSat database env 3485 :=
  Rup.checkBlock_sound prior
    [
      [3445, 1669, 3225, 1657, 3475, 1653, 269, 1681, 275, 1665, 572, 1701, 663, 1673, 3476, 1713, 830, 1729, 984, 1745, 393, 1697, 2665, 3378, 1721],
      [3477, 1709, 3445, 1669, 3475, 1653, 572, 1701, 3225, 1657, 830, 839, 1729, 1749, 995, 1773, 546, 1302, 1286, 1797, 1781, 1837, 1196, 1488, 1741, 1757, 358],
      [1065, 1053, 1777, 1761, 1118, 992, 1673],
      [3445, 1669, 3225, 1657, 3475, 1653, 572, 275, 269, 1701, 1665, 1681, 3477, 1709, 3478, 1713, 258, 1737, 3479, 1729, 656, 1673, 755, 981, 1705, 1757, 43, 493, 1697],
      [3445, 1669, 992, 1761, 981, 1757, 3225, 1657, 831, 1653, 275, 1665, 555, 1737, 493, 1697, 2666, 357, 1709, 1745, 1122],
      [555, 365, 1737, 1697, 493],
      [3445, 1669, 3225, 1657, 981, 992, 1757, 1761, 3481, 1681, 3482, 1665, 275, 1653, 380, 813, 1661, 1797, 928],
      [3445, 1669, 3225, 1657, 161, 1665, 275, 563, 1653, 1705, 480]
    ] (by decide +kernel)

private theorem block3485 {env : Nat → Bool}
    (prior : PrefixSat database env 3485) : PrefixSat database env 3493 :=
  Rup.checkBlock_sound prior
    [
      [3480, 1693, 3445, 1669, 3225, 1657, 3483, 1673, 3484, 1681, 831, 1653, 275, 656, 1665, 1701, 52, 178, 1661, 1709, 484, 461, 1721, 1749, 394, 766, 1733, 1781, 36, 817, 1737, 1745, 1195, 1240, 1793],
      [3445, 1669, 3225, 1657, 831, 3479, 1653, 1665, 275],
      [3445, 1669, 3225, 1657, 275, 1653, 380, 1661, 3251, 1673, 981, 668, 1757, 1701, 918],
      [3480, 1693, 3445, 1669, 3225, 1657, 3485, 1729, 3486, 1681, 3487, 1665, 161, 1673, 981, 992, 1757, 1761, 555, 1737, 755, 493, 1705, 1697, 155],
      [3445, 1669, 3225, 1657, 161, 1673, 482, 1653, 380, 53, 1661],
      [3488, 1713, 3480, 1693, 3445, 1669, 3225, 1657, 3489, 1665, 275, 1653, 380, 1661, 3251, 666, 1673, 1721, 668, 1701, 908, 1741, 1068, 1182, 1789, 1781, 1351],
      [3488, 1713, 3480, 1693, 3445, 1669, 3225, 1657, 3490, 1681, 831, 288, 1653, 1705, 275, 1665, 482, 1673, 1118, 1131, 52, 1777, 1781, 1661, 1077, 1182, 1825, 1741, 1232, 1127, 1765],
      [3491, 1729, 3488, 1713, 3480, 1693, 3445, 1669, 3225, 1657, 831, 1653, 275, 1665, 482, 1673, 656, 52, 1701, 1661, 178, 484, 1709, 1721, 461, 1749, 848, 1785, 1242, 731, 1753]
    ] (by decide +kernel)

private theorem block3493 {env : Nat → Bool}
    (prior : PrefixSat database env 3493) : PrefixSat database env 3501 :=
  Rup.checkBlock_sound prior
    [
      [3445, 1669, 3225, 1657, 3480, 1693, 3488, 1713, 3491, 1729, 3492, 1681, 2538, 3484, 3489, 1705, 1673, 1665, 755, 747, 275, 1737, 1721, 1653, 654, 72, 1709],
      [3225, 1657, 2538, 1049, 1705, 1777, 747, 680, 1721],
      [3225, 1657, 3445, 1669, 272, 1653, 558, 1749, 3494, 1729, 984, 1745, 666, 680, 187, 1661, 1777, 1737, 989, 744, 654, 1705, 1733, 1709, 3146, 818, 586, 1697, 1741, 1757, 1249, 1182, 1781],
      [3445, 1669, 3225, 1657, 272, 1653, 3493, 1677, 3098, 1701, 558, 1749, 3494, 1729, 984, 1745, 3495, 1721, 739, 1753, 990, 1709, 654, 1122, 1737, 1761, 191],
      [3445, 1669, 3225, 1657, 272, 1653, 3496, 1693, 266, 1705, 755, 747, 1737, 1721, 654, 72, 1709],
      [3445, 1669, 3225, 1657, 272, 1653, 475, 3251, 480, 1693, 1661, 1705, 157, 1697, 2832, 1701, 827, 1741, 924, 1182, 1781],
      [3493, 1677, 3445, 1669, 3225, 1657, 272, 1653, 3498, 1673, 3497, 1713, 261, 992, 1701, 1761, 668, 813, 1729, 1797, 563, 1196, 1705, 1741, 755, 1737, 252, 35, 1749, 1733, 394],
      [3445, 1669, 50, 1673, 3225, 1657, 267, 53, 1701, 1661, 661, 668, 3098, 1709, 1729, 1693, 283, 266, 1697, 1705, 365, 71, 1713]
    ] (by decide +kernel)

private theorem block3501 {env : Nat → Bool}
    (prior : PrefixSat database env 3501) : PrefixSat database env 3509 :=
  Rup.checkBlock_sound prior
    [
      [3493, 1677, 3445, 1669, 3225, 1657, 3499, 1665, 50, 1673, 3500, 1653, 269, 750, 1693, 1709, 482, 180, 1713, 1701, 261],
      [3225, 1657, 747, 72, 1721],
      [3493, 1677, 3501, 1681, 831, 1653, 758, 1749, 750, 1709, 3225, 1657, 261, 552, 1713, 1773, 482, 995, 1693, 1729, 2567, 1661, 3502, 1705, 907, 1262, 1745, 1833, 847, 1104, 1781],
      [3225, 1657, 3502, 1705, 907, 917, 1745, 1753, 838, 739, 1697, 1721, 286],
      [3493, 1677, 3501, 1681, 831, 1653, 758, 1749, 750, 1709, 3445, 1669, 3225, 1657, 3503, 1701, 180, 479, 1693, 1661, 3504, 1713, 981, 992, 2666, 1757, 1761, 1697, 555, 286, 1737, 1721, 498, 644, 1777],
      [3493, 1677, 3501, 1681, 831, 1653, 750, 1709, 3445, 1669, 3225, 1657, 3505, 1673, 51, 3311, 1661],
      [3225, 1657, 367, 990, 1705, 1753, 905],
      [3445, 1669, 3225, 1657, 252, 1761, 3507, 1721, 929, 494, 1801, 1741, 1177, 827, 1745, 1705, 915]
    ] (by decide +kernel)

private theorem block3509 {env : Nat → Bool}
    (prior : PrefixSat database env 3509) : PrefixSat database env 3517 :=
  Rup.checkBlock_sound prior
    [
      [3506, 1665, 3493, 1677, 3501, 1681, 831, 1653, 758, 1749, 750, 1709, 3445, 1669, 663, 670, 1701, 1737, 3508, 1713, 71, 1705, 827, 1741, 1196, 1239, 1797],
      [2841, 827, 1737, 1741, 1196, 1239, 1797],
      [3509, 1673, 3506, 1665, 3493, 1677, 3501, 1681, 831, 1653, 758, 1749, 750, 1709, 3445, 1669, 3502, 1705, 3510, 1701, 552, 1773, 1247, 1765, 2560, 677, 1693, 1737, 44, 3146, 1697],
      [3445, 1669, 3225, 1657, 3493, 1677, 3501, 1681, 831, 1653, 758, 1749, 3506, 1665, 3509, 1673, 3511, 1713, 261, 992, 1701, 1761, 3510, 252, 1705, 1737, 755],
      [3225, 1657, 755, 1673, 3251, 670, 1653],
      [3512, 1717, 3225, 1657, 479, 1661, 659, 652, 1693, 1745, 366, 1709, 3513, 1737, 464, 1697, 70, 1713, 915, 1673, 747, 286, 1721],
      [3512, 1717, 3445, 1669, 3225, 1657, 747, 1721, 286, 1709, 461, 152, 150, 1749, 1693, 1733, 680, 487, 492, 1777, 1653, 1753, 1429, 1448, 1853, 1825, 1149, 539, 1801],
      [389, 1729, 3515, 1673, 480, 656, 1653]
    ] (by decide +kernel)

private theorem block3517 {env : Nat → Bool}
    (prior : PrefixSat database env 3517) : PrefixSat database env 3525 :=
  Rup.checkBlock_sound prior
    [
      [3512, 1717, 3225, 1657, 3514, 1701, 261, 1713, 3516, 1697, 474, 464, 1661, 1737, 659, 3513, 1693, 1709, 152],
      [3512, 1717, 3445, 1669, 3225, 1657, 3517, 1681, 272, 3498, 1653, 1673, 755, 747, 1737, 1721, 464, 654, 1697, 1709, 286],
      [3518, 1665, 3445, 1669, 3225, 1657, 50, 1673, 755, 747, 1737, 1721, 286, 1709, 654, 1653, 269, 742, 1693, 1741, 482, 1182, 987, 1713, 1781, 1733, 3184, 1066, 1661],
      [1196, 1239, 1797],
      [3445, 1669, 3225, 1657, 53, 267, 1661, 1701, 479],
      [3225, 1657, 479, 1701, 3518, 1665, 3521, 1653, 3512, 1717, 3445, 1669, 742, 560, 1709, 1693, 2526],
      [3518, 1665, 3519, 1681, 3521, 1653, 3512, 1717, 3445, 1669, 3225, 1657, 3522, 1741, 987, 3520, 1733, 1737, 755, 1120, 1673, 1769, 844],
      [3518, 1665, 3445, 1669, 3225, 1657, 3519, 1681, 3521, 1653, 3523, 1661, 52, 1673, 755, 747, 1737, 1721, 3520, 286, 1741, 1709, 742]
    ] (by decide +kernel)

private theorem block3525 {env : Nat → Bool}
    (prior : PrefixSat database env 3525) : PrefixSat database env 3533 :=
  Rup.checkBlock_sound prior
    [
      [3512, 1717, 3445, 1669, 3225, 1657, 3518, 1665, 3524, 1697, 469, 464, 1661, 1737, 52, 755, 1673],
      [3445, 1669, 3225, 1657, 742, 560, 1709, 1693, 2666, 482, 1713],
      [3445, 1669, 3225, 1657, 52, 1673, 53, 1653, 3525, 1705, 3512, 1717, 3346, 3334, 1681, 1721, 919, 1761, 641, 1733, 3526, 1741, 1182, 1781, 1066, 1709, 838, 2666, 1745, 1713, 907],
      [3445, 1669, 3225, 1657, 52, 1673, 53, 1653, 1182, 987, 998, 1781, 1733, 1785, 1066, 897, 1709, 1745, 847],
      [3445, 1669, 3225, 1657, 52, 1673, 53, 1653, 3525, 1705, 3512, 1717, 3527, 1697, 3528, 1741, 742, 560, 1709, 1693, 286, 2656, 1721, 1701, 739, 1753, 1257, 1298, 1813, 1765, 542],
      [3525, 1705, 3512, 1717, 3445, 1669, 3225, 1657, 53, 52, 1653, 1673, 3529, 1789, 1133, 1737, 464, 1697, 3528, 1741, 742, 560, 1709, 1693, 286, 482, 2656, 1721, 1713, 1701, 739, 555, 1753, 1761, 1242, 2347, 1244, 1785, 1769, 1777, 197],
      [3225, 1657, 3445, 1669, 266, 1681, 2484, 3146, 1701, 1737, 836],
      [659, 1693, 3445, 1669, 3225, 1657, 3531, 1673, 475, 367, 1653, 1721, 560, 289, 1741, 1733, 987]
    ] (by decide +kernel)

private theorem block3533 {env : Nat → Bool}
    (prior : PrefixSat database env 3533) : PrefixSat database env 3541 :=
  Rup.checkBlock_sound prior
    [
      [3525, 1705, 3512, 1717, 3445, 1669, 3225, 1657, 3530, 1665, 659, 1693, 366, 1709, 3532, 1697, 464, 44, 1737, 1701, 836],
      [3225, 1657, 3512, 1717, 3533, 1661, 469, 1697, 3525, 1705, 3445, 1669, 283, 1673, 3498, 1681, 479, 3311, 1701, 1653, 475, 2832, 1693],
      [3534, 1709, 3225, 1657, 3512, 1717, 3533, 1661, 469, 1697, 3525, 1705, 261, 150, 1713, 1733, 835, 1673, 487, 492, 1653, 1753, 558, 739, 1749, 1721, 680, 1136, 3495, 1777, 1801, 1681, 545, 389, 1729],
      [914, 827, 1741],
      [3533, 1661, 3525, 1705, 3512, 1717, 3445, 1669, 3534, 1709, 3536, 1701, 152, 3535, 1693],
      [267, 1653, 3445, 1669, 3225, 1657, 744, 482, 1733, 1673, 50, 835, 1681, 1709, 3311],
      [3537, 1665, 3225, 1657, 3512, 1717, 3533, 1661, 469, 1697, 3525, 1705, 3445, 1669, 261, 267, 1713, 1653, 3538, 1693, 266, 152, 1681, 1709, 283, 663, 1673],
      [3512, 1717, 3445, 1669, 3225, 1657, 3533, 1661, 469, 1697, 3537, 1665, 3539, 1701, 479, 914, 1681, 1741, 50, 1673, 283, 1709, 742, 661, 1653]
    ] (by decide +kernel)

private theorem block3541 {env : Nat → Bool}
    (prior : PrefixSat database env 3541) : PrefixSat database env 3549 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 747, 739, 39, 1705, 1753, 1713, 917],
      [3445, 1669, 3225, 1657, 3541, 1721, 484, 993, 982, 1681, 1765, 1753, 661, 1040, 1653, 1813, 566, 1257, 1693],
      [39, 1713, 835, 826, 1733, 1745, 37, 1729, 393],
      [148, 37, 1741, 1729, 1182, 1131, 1781],
      [3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 3542, 1673, 161, 1681, 484, 1721, 367, 1705, 3543, 1697, 3544, 1733, 1132, 1785, 1299, 1283, 1769, 1849, 1120, 1737, 899, 1413, 1777],
      [3445, 1669, 572, 1653, 3225, 1657, 484, 822, 1721, 1761, 651, 1244, 1749, 1777, 839, 1713, 38, 1065, 1729],
      [3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 3545, 1709, 178, 1693, 572, 1653, 3546, 1681, 161, 1673, 283, 668, 1697, 1729, 365, 830, 1713],
      [3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 3547, 1661, 53, 52, 1653, 1673, 566, 1693, 178, 1709, 3541, 1721, 993, 982, 1765, 1753, 1040, 1257, 1813]
    ] (by decide +kernel)

private theorem block3549 {env : Nat → Bool}
    (prior : PrefixSat database env 3549) : PrefixSat database env 3557 :=
  Rup.checkBlock_sound prior
    [
      [3548, 1701, 3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 53, 52, 1653, 1673, 566, 1693, 482, 1713, 258, 1737, 755, 1133, 1705, 1789, 41, 973, 1709, 1745, 838, 847, 1697, 1781, 3528, 898, 1741],
      [3548, 1701, 3445, 1669, 3549, 1661, 3512, 1717, 3540, 1677, 566, 1693, 744, 1733, 3225, 1657, 586, 1757, 1174, 1813, 1359, 1745, 973, 984, 1789, 1729, 1133, 649, 1737, 1673, 258, 482, 1713],
      [3225, 1657, 482, 1713, 258, 41, 1737, 1705, 755],
      [3548, 1701, 3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 566, 1693, 3550, 1709, 3551, 1673, 161, 1681, 656, 1729, 1118, 984, 1777, 1745, 1065, 1122, 1713, 1761, 401],
      [830, 1729, 1118, 984, 1777, 1745, 401],
      [3512, 1717, 3548, 1701, 3549, 1661, 3445, 1669, 3540, 1677, 3552, 1653, 380, 1693, 152, 1709, 3225, 1657, 161, 1681, 822, 1761, 3553, 1713, 258, 465, 1737, 1733, 1133, 1120, 586, 1789, 1769, 1757, 1445, 973, 844, 1813, 1745, 1697, 1040, 1342, 44, 1765, 1825, 1705, 1260],
      [3540, 1677, 3512, 1717, 3445, 1669, 3225, 1657, 3548, 1701, 3549, 1661, 3552, 1653, 380, 1693, 152, 1709, 3554, 1673, 283, 1697, 44, 3378, 1705, 1721, 755, 1737, 258, 909, 1713, 1681, 830, 978, 1729, 1769, 984, 995, 1179, 1745, 1773, 1793, 900, 601, 1733, 1817, 586, 1234, 1757],
      [3540, 1677, 3225, 1657, 3445, 1669, 3555, 1665, 275, 1653, 3512, 1717, 152, 839, 830, 1709, 1749, 1729, 984, 995, 1745, 1773, 546, 1797, 1196, 1741, 554, 1765, 1490, 1127, 1845, 1661, 1284, 847, 1781]
    ] (by decide +kernel)

private theorem block3557 {env : Nat → Bool}
    (prior : PrefixSat database env 3557) : PrefixSat database env 3565 :=
  Rup.checkBlock_sound prior
    [
      [3225, 1657, 3445, 1669, 275, 1653, 659, 380, 1661],
      [3512, 1717, 3540, 1677, 3555, 1665, 3557, 1693, 152, 1709, 3225, 1657, 3445, 1669, 275, 1653, 3556, 1713, 258, 1737, 755, 1705, 263, 44, 1681, 1697, 3053],
      [3225, 1657, 3445, 1669, 275, 1653, 3053, 2666, 1697],
      [3540, 1677, 3225, 1657, 3445, 1669, 3555, 1665, 275, 1653, 3512, 1717, 3557, 1693, 475, 1673, 3558, 1701, 3559, 1681, 266, 668, 1705, 1729, 755, 747, 821, 1737, 1721, 1765, 286, 1245, 1260, 1697, 1773, 1825, 361, 764, 1745, 1741, 838, 1342, 35, 1661, 1757, 1733, 586],
      [3540, 1677, 3225, 1657, 3445, 1669, 3555, 1665, 275, 1653, 3512, 1717, 3557, 1693, 475, 1673, 3558, 1701, 3560, 1709, 661, 39, 1681, 1721, 822, 484, 1761, 1661, 1259, 919, 494, 652, 1821, 1697, 1741, 1745, 1172, 827, 589, 1765, 1705, 1769, 1260, 1171, 1825],
      [1689, 3445, 1669, 3225, 1657, 3474, 1685, 3512, 1717, 3540, 1677, 3555, 1665, 275, 1653, 3557, 1693, 475, 1673, 3558, 1701, 3561, 1713, 830, 1729, 668, 1681, 822, 389, 1761, 1697, 1244, 1259, 919, 1777, 1821, 1721, 747, 1623, 2575, 1705, 1877, 1661, 827, 1741, 1196, 1464, 1797],
      [3562, 1725, 1689, 3445, 1669, 2419, 3557, 1693],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 485, 1705, 3563, 1677, 474, 464, 1661, 1737, 659, 836, 1693, 1701, 44]
    ] (by decide +kernel)

private theorem block3565 {env : Nat → Bool}
    (prior : PrefixSat database env 3565) : PrefixSat database env 3573 :=
  Rup.checkBlock_sound prior
    [
      [3445, 1669, 3225, 1657, 474, 162, 1661],
      [1689, 3225, 1657, 3564, 1685, 3565, 1677, 3557, 740, 1693, 1749, 839],
      [3225, 1657, 3557, 830, 1693],
      [3445, 1669, 3225, 1657, 368, 1701, 479, 162, 1661],
      [3562, 1725, 485, 1705, 1689, 659, 3532, 1693, 1709, 910, 1066, 1733],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3566, 1697, 389, 1729, 3567, 1677, 1130, 1117, 3568, 1777, 1781, 1685, 485, 1705, 818, 1741, 3569, 1661, 479, 283, 1701, 1709, 752, 461, 1693, 1749, 910, 1123, 1733, 1757, 190],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 563, 266, 1729, 1693, 668, 659, 1701, 1661, 752],
      [3225, 1657, 464, 3446, 1697, 1693, 69]
    ] (by decide +kernel)

private theorem block3573 {env : Nat → Bool}
    (prior : PrefixSat database env 3573) : PrefixSat database env 3581 :=
  Rup.checkBlock_sound prior
    [
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3571, 1705, 755, 485, 1737, 1685, 654, 368, 1709, 1701, 3572, 748, 1677],
      [3573, 1681, 3570, 1713, 3562, 1725, 1689, 3445, 1669, 485, 1685, 3568, 1677, 1052, 1064, 1765, 1773, 1245],
      [3574, 1705, 3573, 1681, 3570, 1713, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 1052, 3563, 3559, 1765, 1685, 1709, 368, 376, 40, 1701, 1661, 1721, 836, 827, 652, 1737, 1741, 1745, 909, 494, 1697, 1761, 1347, 549, 1805, 1785, 505],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 659, 1661, 479, 752, 1701],
      [3225, 1657, 41, 2484, 1709, 1661, 283],
      [3562, 1725, 1689, 3225, 1657, 3573, 1681, 3570, 1713, 3574, 1705, 3575, 1677, 3568, 1685, 3564, 1697, 3576, 1693, 920, 1765, 3577, 1701, 479, 1661, 3532, 1709, 1186, 2474, 1757],
      [3578, 1673, 1689, 3568, 3576, 1685, 1693, 475],
      [3578, 1673, 3562, 1725, 1689, 3445, 1669, 3579, 1681, 49, 1685, 485, 475, 3251, 1705, 1693, 1661, 3536, 752, 1701]
    ] (by decide +kernel)

private theorem block3581 {env : Nat → Bool}
    (prior : PrefixSat database env 3581) : PrefixSat database env 3589 :=
  Rup.checkBlock_sound prior
    [
      [1689, 3225, 1657, 3578, 1673, 3580, 1677, 3557, 3563, 1693, 1685, 470, 740, 1713, 1749, 839],
      [1689, 3225, 1657, 3445, 1669, 3581, 1665, 53, 1661, 3562, 1725, 1052, 380, 376, 1765, 1693, 1685, 920],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3581, 1665, 53, 1661, 3582, 1677, 3521, 267, 469, 1681, 1701, 1697, 161, 904, 1673, 1757, 661, 760, 1709, 1693, 283, 47, 1685],
      [393, 984, 1745],
      [3583, 1653, 1689, 3445, 1669, 560, 1741, 3225, 1657, 469, 1697, 987, 1733, 269, 1681, 479, 1701, 3446, 1685, 3562, 1725, 283, 1709, 1130, 461, 1777, 1749, 1429, 190, 1853, 1757, 1210, 894, 1797],
      [1689, 3445, 1669, 3583, 1653, 3225, 1657, 269, 1681, 479, 1701, 3585, 656, 1673],
      [3583, 1653, 1689, 3445, 1669, 560, 1741, 3446, 1685, 3225, 1657, 269, 1681, 3562, 1725, 469, 479, 1697, 1701, 987, 1733, 3586, 1729, 77, 995, 3584, 1737, 1773, 1713, 1239, 1119, 264, 1797, 1721, 1665, 1355, 3242, 1705],
      [663, 1673, 3445, 1669, 3225, 1657, 984, 995, 1745, 1773, 838, 1697, 987, 286, 1733, 1721, 1119]
    ] (by decide +kernel)

private theorem block3589 {env : Nat → Bool}
    (prior : PrefixSat database env 3589) : PrefixSat database env 3597 :=
  Rup.checkBlock_sound prior
    [
      [3583, 1653, 3587, 1661, 370, 1709, 1689, 3445, 1669, 560, 1741, 3446, 1685, 3225, 1657, 269, 1681, 3562, 1725, 663, 1673, 3588, 1729, 1117, 1781, 847, 1745, 973, 652, 645, 1789, 1665, 1773, 1133, 400, 1737, 1757, 1254, 1188, 1801, 1765, 812],
      [3589, 1701, 3583, 1653, 3587, 1661, 370, 1709, 1689, 3445, 1669, 560, 1741, 3446, 1685, 3562, 1725, 3225, 1657, 1130, 1117, 1777, 1781, 1244, 1229, 1761, 1837, 1341, 780, 1829, 1805, 1078, 1396, 1733],
      [3583, 1653, 3587, 1661, 370, 1709, 1689, 3446, 1685, 3445, 1669, 3225, 1657, 269, 1681, 3562, 1725, 51, 670, 1665, 1737, 652, 464, 1745, 1697, 490, 3532, 1705],
      [3591, 1673, 3583, 1653, 3587, 1661, 370, 1709, 3562, 1725, 1689, 1117, 3590, 1781, 1773, 847, 645, 1745],
      [3225, 1657, 998, 286, 1785, 1721, 897, 747, 1705],
      [3592, 1729, 3591, 1673, 3583, 1653, 3587, 1661, 370, 1709, 1689, 3445, 1669, 560, 1741, 3446, 1685, 3562, 1725, 3225, 1657, 652, 1665, 3593, 1697, 464, 3378, 829, 1737, 1721, 1733, 76],
      [3583, 1653, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 269, 3446, 560, 1681, 1685, 1741, 3587, 1661, 370, 1709, 3591, 1673, 3592, 1729, 3594, 1745, 838, 847, 1697, 1781, 987, 286, 393, 1733, 1721, 1713, 77, 1243, 1737, 1757, 1254, 970, 1801],
      [469, 838, 1661]
    ] (by decide +kernel)

private theorem block3597 {env : Nat → Bool}
    (prior : PrefixSat database env 3597) : PrefixSat database env 3605 :=
  Rup.checkBlock_sound prior
    [
      [1689, 3225, 1657, 3596, 1697, 3595, 1693, 3562, 1725, 286, 283, 1721, 1661, 747, 739, 659, 847, 1705, 1753, 1665, 1781, 917, 1117, 1228, 1243, 1713, 1729, 1841, 1757, 1185, 1769, 994, 1681, 1434, 1207, 1833, 1785, 1487],
      [3595, 1693, 3583, 1653, 1689, 3450, 477, 1681, 1665, 3576],
      [3598, 1685, 3595, 1693, 3583, 1653, 3562, 1725, 1689, 3225, 1657, 3576, 1665, 482, 1713, 264, 2666, 1701, 1697, 479, 69, 286, 1661, 1705, 1721, 994, 739, 1769, 1753, 2347],
      [1689, 3445, 1669, 3225, 1657, 3583, 1653, 3599, 1681, 272, 1665, 3595, 1693, 482, 1713, 264, 1701, 3598, 1685, 3597, 1745, 3562, 1725, 286, 3593, 283, 69, 1721, 1741, 1661, 1705, 739, 645, 897, 1753, 1773, 1785, 1199, 1438, 1809, 1817, 725, 1006, 1777, 1729, 1130],
      [3595, 1693, 3583, 1653, 1689, 3445, 1669, 3225, 1657, 3599, 1681, 272, 1665, 482, 1713, 3600, 1697, 464, 155, 1737, 1705, 755],
      [1689, 3598, 1685, 3583, 1653, 3601, 1709, 3595, 1693, 482, 1713, 3184, 1661, 3562, 1725, 3225, 1657, 464, 1737, 755, 1120, 1705, 1769, 3346, 994, 1681],
      [3583, 1653, 3598, 1685, 3601, 1709, 742, 1741, 3595, 1693, 3562, 1725, 1689, 3225, 1657, 482, 1713, 264, 3184, 1701, 1661, 3602, 1697, 987, 998, 1733, 1785, 1066, 1054, 1781, 1757, 1117, 190, 1729, 1749, 77, 807, 1737, 1821, 549, 1259, 1761],
      [3595, 1693, 3583, 1653, 1689, 3445, 1669, 3225, 1657, 272, 3576, 1681]
    ] (by decide +kernel)

private theorem block3605 {env : Nat → Bool}
    (prior : PrefixSat database env 3605) : PrefixSat database env 3613 :=
  Rup.checkBlock_sound prior
    [
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3595, 1693, 3604, 1665, 3603, 1673, 161, 51, 1681, 1661, 479, 752, 1701],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3583, 1653, 3605, 1677, 1052, 1064, 275, 566, 578, 1765, 1773, 1665, 1693, 1701, 752, 1661, 52, 2394, 645, 1673, 1685, 1745, 482, 495, 1713, 1705, 41, 1709, 392, 847, 1741, 1781, 898],
      [3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 53, 1653, 578, 482, 1701, 1713, 918, 981, 1757],
      [3562, 1725, 1689, 3445, 1669, 752, 380, 1701, 1653, 578],
      [1689, 3445, 1669, 3225, 1657, 3608, 1661, 52, 3607, 1673],
      [3609, 1693, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 53, 52, 1653, 1673, 578, 269, 1701, 1681, 918, 1757, 981, 1713, 839, 830, 1749, 1729, 983, 74, 1705, 1721, 747],
      [3610, 1661, 3609, 1693, 3606, 1717, 3562, 1725, 1689, 3225, 1657, 839, 830, 1749, 1729, 651, 74, 1721],
      [3611, 1713, 3610, 1661, 3609, 1693, 3606, 1717, 1689, 3445, 1669, 3225, 1657, 981, 992, 1757, 1761, 555, 1737, 755, 493, 1705, 1697, 44, 266, 3378, 1701, 1681, 1721, 484]
    ] (by decide +kernel)

private theorem block3613 {env : Nat → Bool}
    (prior : PrefixSat database env 3613) : PrefixSat database env 3621 :=
  Rup.checkBlock_sound prior
    [
      [1689, 3225, 1657, 3612, 1673, 161, 1681, 3610, 1661, 484, 1701, 3609, 1693, 3606, 1717, 3562, 1725, 3445, 1669, 736, 821, 1733, 1729, 75],
      [1689, 3225, 1657, 3612, 1673, 161, 1681, 3610, 1661, 3609, 1693, 3606, 1717, 3445, 1669, 484, 1701, 3613, 1765, 993, 1709, 663, 1653, 376, 3272, 1685],
      [3610, 1661, 3609, 1693, 3562, 1725, 1689, 3445, 1669, 376, 920, 1685],
      [835, 976, 1733],
      [3612, 1673, 1689, 3225, 1657, 3614, 1721, 367, 1705, 161, 1681, 3611, 1713, 3610, 1661, 3562, 1725, 3615, 1653, 663, 656, 1709, 1729, 1065, 1777, 3616, 1697, 262, 1685, 984, 495, 1745],
      [3614, 1721, 1689, 3225, 1657, 3612, 1673, 161, 1681, 3610, 1661, 3609, 1693, 3606, 1717, 3562, 1725, 3445, 1669, 3617, 1765, 736, 1288, 1733, 1829, 1119, 1204, 1773],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3609, 1693, 3610, 1661, 3611, 1713, 3612, 1673, 161, 1681, 3614, 1721, 651, 1749, 3618, 1701, 572, 590, 1653, 1773, 465, 1119, 1733],
      [1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 380, 376, 1693, 1685, 485, 1705, 266, 1681, 840, 3272, 1753, 1721, 3398]
    ] (by decide +kernel)

private theorem block3621 {env : Nat → Bool}
    (prior : PrefixSat database env 3621) : PrefixSat database env 3629 :=
  Rup.checkBlock_sound prior
    [
      [3620, 1661, 1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 840, 1753, 3398, 739, 731, 1693, 1673, 1785, 367, 1132, 1705, 1733, 288, 1495, 925, 1475, 1729, 1865, 1745, 1833, 1332, 1315, 1797, 1769, 928, 250, 1757],
      [1689, 3225, 1657, 747, 1673, 3621, 1681, 3620, 1661, 3619, 1665, 3606, 1717, 731, 905, 1785, 1713, 925, 1475, 1495, 848, 1745, 1833, 1865, 1749, 1315, 1769, 553, 1027, 1697, 1817, 1258, 1757, 30, 31, 1761, 1741, 1061, 291, 1729],
      [3225, 1657, 553, 250, 1697, 1733, 1185, 1713, 497, 1061, 1049, 1773, 1761, 1777, 1506, 1493, 1857],
      [3225, 1657, 747, 1673, 3623, 1769, 1434, 1315, 1833],
      [3620, 1661, 1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 918, 928, 1701, 1797, 182, 1296, 1709, 1733, 461, 1186, 1749, 1765, 398],
      [3622, 1753, 1689, 3225, 1657, 747, 1673, 3621, 1681, 3619, 1665, 3606, 1717, 3562, 1725, 3625, 1757, 3624, 1745, 915, 925, 1713, 1785, 1061, 642, 1761, 1701, 1122, 182, 1709],
      [915, 1122, 1713, 1761, 397],
      [1551, 1329, 1841, 1877, 1228, 1560, 1781, 1789, 1351]
    ] (by decide +kernel)

private theorem block3629 {env : Nat → Bool}
    (prior : PrefixSat database env 3629) : PrefixSat database env 3637 :=
  Rup.checkBlock_sound prior
    [
      [3562, 1725, 1689, 3225, 1657, 688, 1514, 1781, 1825, 808, 1228, 1817, 1841, 1545, 211, 1833],
      [3621, 1681, 3620, 1661, 1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 747, 485, 1673, 1685, 3622, 1753, 3626, 1729, 291, 1741, 908, 1701, 182, 1709, 265, 1697, 3627, 1745, 3629, 1809, 1346, 1551, 1761, 1841, 1473, 1228, 1777, 1781, 725, 1437, 1713, 1821, 3628, 1773, 1076],
      [3621, 1681, 3620, 1661, 1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 3630, 1705, 367, 563, 1673, 1729, 739, 668, 1753, 1701, 908, 918, 1741, 1757, 392, 1056, 2528, 1709, 1749, 1733, 654, 253, 1737, 1745, 80],
      [925, 397, 1785, 1761, 1283, 1849, 1368, 1629, 1781, 1865, 1228, 1213, 1841, 1809, 1551],
      [3620, 1661, 1689, 3225, 1657, 3445, 1669, 3619, 1665, 275, 1653, 3606, 1717, 3562, 1725, 3621, 1681, 3631, 1693, 3398, 266, 1753, 1705, 747, 485, 1673, 1685, 470, 46, 1713, 1697, 830, 1729, 294, 1741, 908, 1701, 3462, 1709, 3632, 1745, 3629, 1809, 1551, 1841, 1228, 1781, 1144, 1437, 1456, 1368, 1833, 1821, 1857, 1849, 1141, 117, 1769, 1865, 1528],
      [3619, 1665, 1689, 3620, 1661, 3633, 1721, 666, 1693, 3606, 1717, 3562, 1725, 3225, 1657, 830, 74, 1729],
      [1349, 1245, 1773],
      [3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3619, 1665, 275, 1653, 3620, 1661, 3633, 1721, 666, 1693, 3634, 1713, 470, 1673, 981, 992, 1757, 1761, 918, 928, 1701, 1797, 675, 1729, 821, 1765, 3635, 1705, 266, 836, 1681, 1737, 840, 549, 1753, 1785, 1250]
    ] (by decide +kernel)

private theorem block3637 {env : Nat → Bool}
    (prior : PrefixSat database env 3637) : PrefixSat database env 3645 :=
  Rup.checkBlock_sound prior
    [
      [3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 53, 162, 1665, 1685, 485, 3251, 1705, 1673, 563, 992, 1130, 1117, 1681, 1761, 1777, 1781, 840, 994, 353, 1753, 1769, 1745, 739, 137, 847, 1721, 1785, 1709, 666, 2730, 1693],
      [3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 264, 2394, 1701, 1685, 182, 750, 1709],
      [3562, 1725, 1689, 3445, 1669, 3225, 1657, 3638, 1665, 272, 666, 1681, 1721, 994, 367, 1769, 1673, 2347, 739, 1753],
      [3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3639, 1693, 3446, 266, 1685, 1681, 758, 983, 1749],
      [3637, 1653, 3636, 1677, 370, 1709, 1689, 3445, 1669, 3225, 1657, 269, 1681, 3446, 1685, 3640, 1705, 3562, 1725, 3513, 490, 1737, 1745, 147, 1721, 909, 1191, 1697, 1777, 289, 976, 1733],
      [3637, 1653, 3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 269, 370, 1681, 1709, 3641, 1665, 264, 52, 1701, 1673, 184, 1130, 2666, 1733, 1777, 1697, 976],
      [3636, 1677, 3606, 1717, 1689, 3445, 1669, 3225, 1657, 3637, 1653, 3640, 1705, 3642, 1693, 3638, 1665, 272, 666, 1681, 1721, 747, 1673, 3507, 915, 1709, 1745, 750, 147, 1685, 1737, 3123, 265, 1733, 1697, 2839],
      [3643, 1661, 3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 760, 752, 1757, 1701, 981, 479, 1673, 1681, 49, 161, 2874, 1685, 1665, 1653, 485, 563, 1705]
    ] (by decide +kernel)

private theorem block3645 {env : Nat → Bool}
    (prior : PrefixSat database env 3645) : PrefixSat database env 3653 :=
  Rup.checkBlock_sound prior
    [
      [1689, 3636, 1677, 3446, 1685, 3606, 1717, 3562, 1725, 3445, 1669, 3225, 1657, 266, 3500, 1705, 1665, 485],
      [1689, 3636, 1677, 3644, 1693, 3446, 1685, 3643, 1661, 3606, 1717, 3562, 1725, 3225, 1657, 910, 920, 1733, 1765, 812, 1801, 3645, 1681, 3521, 840, 479, 1665, 1753, 1701, 1235, 1373, 1288, 1813, 1869, 1829, 1590, 1204, 1773],
      [3636, 1677, 3606, 1717, 1689, 3445, 1669, 3225, 1657, 3643, 1661, 3644, 1693, 3446, 1685, 3646, 1653, 750, 269, 1709, 1681, 3311, 474, 1673, 1697, 283],
      [3606, 1717, 3636, 1677, 750, 1709, 1689, 3225, 1657, 3311, 474, 1673, 1697, 283],
      [1689, 3636, 1677, 3446, 1685, 3647, 1713, 3606, 1717, 3562, 1725, 3445, 1669, 3225, 1657, 750, 269, 758, 1709, 1681, 1749, 73, 1721, 3648, 1661, 983, 1705, 747, 71, 1673, 1701, 656],
      [3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3446, 1685, 3649, 1653, 920, 3645, 1765, 1681, 812, 3521, 840, 1801, 1665, 1753, 475, 485, 1673, 1705, 1130, 1307, 1777, 1737, 818, 1254, 1741],
      [3636, 1677, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 479, 752, 1701],
      [3636, 1677, 3606, 1717, 1689, 3445, 1669, 3225, 1657, 3521, 840, 1665, 1753, 3651, 1661, 666, 162, 1721, 1685, 739, 3251, 1673]
    ] (by decide +kernel)

private theorem block3653 {env : Nat → Bool}
    (prior : PrefixSat database env 3653) : PrefixSat database env 3661 :=
  Rup.checkBlock_sound prior
    [
      [3636, 1677, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 53, 162, 1665, 1685, 485],
      [3650, 1693, 3647, 1713, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3652, 1681, 2538, 1705, 3653, 1661, 752, 1701, 182, 1709, 661, 1673, 161, 2860, 1665],
      [3654, 1653, 3650, 1693, 3647, 1713, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3651, 1681, 2874, 272, 1673, 1665, 482],
      [3445, 1669, 3225, 1657, 52, 482, 1673],
      [3650, 1693, 1689, 3655, 1661, 3647, 1713, 3654, 1653, 3656, 1665, 666, 1721, 3636, 1677, 3606, 1717, 3562, 1725, 1130, 2561, 487, 1777, 1685, 1733, 976, 2734, 1697],
      [3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 3647, 1713, 3650, 1693, 3654, 1653, 3655, 1661, 3656, 1665, 272, 666, 1681, 1721, 3657, 1673, 656, 1701, 182, 1709, 461, 750, 1749, 1685, 293, 3123, 265, 1737, 1733, 1697, 1115, 987, 556, 1789, 1741, 1757, 776, 1296, 1821, 1797, 1478],
      [1689, 3445, 1669, 3225, 1657, 272, 1681, 3658, 1729, 3636, 1677, 3606, 1717, 3562, 1725, 3651, 288, 1661, 1705, 666, 3640, 983, 1721, 1713, 1749, 367, 389, 758, 1673, 1697, 1685, 487, 2734, 1733],
      [3658, 1729, 3636, 1677, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 3225, 1657, 272, 1681, 3659, 1693, 3446, 1685, 750, 758, 3648, 1709, 1749, 1661, 983, 1705, 490, 3513, 1745, 1737, 984, 1701, 184, 1733, 33, 1741, 987, 1254, 1697, 1801, 1112]
    ] (by decide +kernel)

private theorem block3661 {env : Nat → Bool}
    (prior : PrefixSat database env 3661) : PrefixSat database env 3669 :=
  Rup.checkBlock_sound prior
    [
      [3660, 1653, 3658, 1729, 3636, 1677, 3606, 1717, 3562, 1725, 1689, 3446, 3645, 1685, 1681, 910, 840, 1733, 1753, 75, 3398, 1721],
      [3660, 1653, 3562, 1725, 485, 1705, 3661, 1693, 3652, 1681, 3658, 1729, 3636, 1677, 3606, 1717, 1689, 3445, 1669, 3225, 1657, 75, 1721, 367, 1673, 3098, 739, 1701, 1753, 984, 990, 492, 1745, 1709, 1713, 1122, 992, 1761],
      [3660, 1653, 3562, 1725, 485, 1705, 3661, 1693, 3652, 1681, 3658, 1729, 3636, 1677, 3606, 1717, 1689, 3225, 1657, 367, 1673, 3098, 739, 1701, 1753, 984, 990, 1745, 1709, 1122, 654, 1761, 1737, 191],
      [3660, 1653, 3661, 1693, 3652, 1681, 3658, 1729, 3606, 1717, 3562, 1725, 1689, 3445, 1669, 485, 1705, 3662, 1733, 3663, 1721, 666, 74, 1661, 1713, 760, 752, 155, 1757, 1701, 1697, 981, 182, 836, 1673, 1709, 1737, 826, 647, 1745, 1765, 1255, 1347, 1805],
      [3658, 1729, 3636, 1677, 1689, 3445, 1669, 3660, 1653, 3661, 1693, 3652, 1681, 3664, 1685, 2834, 48, 1701, 1673, 668],
      [3665, 1665, 3658, 1729, 3636, 1677, 1689, 3225, 1657, 161, 1673, 477, 1653, 267, 668, 1701],
      [3665, 1665, 1689, 3445, 1669, 3225, 1657, 3666, 1681, 3652, 3651, 1653, 1661, 2394],
      [3665, 1665, 1689, 3652, 3651, 1653, 1661, 3638, 3656, 1713]
    ] (by decide +kernel)

private theorem block3669 {env : Nat → Bool}
    (prior : PrefixSat database env 3669) : PrefixSat database env 3677 :=
  Rup.checkBlock_sound prior
    [
      [3665, 1665, 3636, 1677, 3606, 1717, 3562, 1725, 1689, 3225, 1657, 3667, 1685, 3668, 1681, 161, 3500, 1673, 1653, 482, 750, 1713, 1709, 264, 182, 1701],
      [1689, 3636, 1677, 3669, 1693, 3446, 1685, 3665, 1665, 3606, 1717, 3445, 1669, 3225, 1657, 3500, 269, 1653],
      [1689, 3225, 1657, 3445, 1669, 3562, 1725, 3606, 1717, 3636, 1677, 3665, 1665, 3669, 1693, 3446, 1685, 3670, 1681, 3521, 1653, 750, 758, 3648, 1709, 1749, 1661, 983, 52, 1705, 1673, 747, 755, 1721, 1737, 286, 909, 1697],
      [3671, 52, 2394, 1673, 1693, 472, 160, 1705, 1677, 177, 566, 572, 1697, 1717, 1701, 2715, 918, 908, 1721, 1757, 1741, 2734, 981, 1733, 1713, 1132, 839, 1785, 1749, 1283, 644, 1292, 1849, 1777, 1813, 864],
      [477, 3178, 1693, 1677, 160],
      [566, 572, 1717, 1701, 483, 663, 1697, 1709, 265],
      [3671, 3672, 1657, 3673, 1673, 51, 1677, 3674, 1693, 265, 1709, 663, 670, 1701, 1737, 578, 743, 1725, 1705, 912, 650, 579, 1733, 1753, 1729, 759, 36, 1721],
      [3671, 578, 68, 1725, 1705, 467]
    ] (by decide +kernel)

private theorem block3677 {env : Nat → Bool}
    (prior : PrefixSat database env 3677) : PrefixSat database env 3685 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3672, 1657, 3673, 1673, 51, 1677, 3674, 1693, 3675, 1697, 483, 1717, 3676, 1701, 656, 364, 1729, 1733, 579, 3123, 1705, 1721, 751],
      [3671, 663, 1709, 3677, 1669, 467, 1725, 667, 983, 1657, 1749, 483, 743, 1717, 1737, 41, 1713, 980, 296, 1761],
      [3671, 3677, 1669, 656, 1729, 3678, 1705, 579, 179, 1657, 1713, 660],
      [3671, 472, 177, 1705],
      [3671, 68, 179, 1693, 1713, 746, 2596, 754, 1725, 1657, 1733, 579, 460, 1729, 1753, 977, 759, 681, 1773, 1721, 1781, 1366, 1228, 1841],
      [3677, 1669, 3680, 1673, 3679, 1701, 3681, 1705, 467, 1725, 983, 584, 1749],
      [3682, 1697, 472, 467, 1673, 1725, 265, 983, 1709, 1749, 663, 584, 1701],
      [282, 579, 1693, 1729, 988, 1745, 357, 1126, 1761]
    ] (by decide +kernel)

private theorem block3685 {env : Nat → Bool}
    (prior : PrefixSat database env 3685) : PrefixSat database env 3693 :=
  Rup.checkBlock_sound prior
    [
      [3684, 1657, 899, 653, 1777, 1741, 846],
      [3671, 3683, 1705, 3682, 1697, 3677, 1669, 265, 1709, 663, 670, 1701, 1737, 3685, 1713, 71, 287, 1717, 1725, 991, 746, 1757, 1693, 454, 912, 1777, 1733, 846, 1741, 146, 35, 1749, 1729, 491],
      [3671, 3677, 1669, 3682, 1697, 3683, 1705, 3686, 1673, 477, 3178, 1693, 1657, 2715, 1721, 2734, 1733, 754, 1701, 837, 1741, 908, 898, 1717, 1781, 2447, 1192, 1725],
      [3671, 179, 282, 1713, 1657, 660],
      [3671, 3677, 1669, 3687, 1677, 374, 1693, 477, 1673, 656, 663, 1729, 1709, 265, 1697, 3688, 1705, 467, 1725, 667, 983, 994, 1657, 1749, 1769, 743, 834, 843, 1737, 1713, 1765, 296, 393, 1232, 1247, 1761, 1745, 1825, 1773, 1362, 27, 1757],
      [3671, 3689, 1701, 3677, 1669, 3687, 1677, 374, 1693, 477, 1673, 3688, 1705, 467, 1725, 667, 983, 994, 2462, 1657, 1749, 1769, 1721, 743, 1737, 670, 293, 1709, 1713, 834, 1729, 988, 977, 1195, 1745, 1773, 1793, 922, 541, 1733, 1817, 556, 1258, 1757],
      [3671, 477, 1673, 467, 743, 1725, 1657, 182, 464, 1717],
      [3677, 1669, 3687, 1677, 374, 1693, 477, 1673, 3689, 1701, 3690, 1697, 265, 1709, 670, 1737, 3691, 1705, 282, 285, 1657, 1717, 464]
    ] (by decide +kernel)

private theorem block3693 {env : Nat → Bool}
    (prior : PrefixSat database env 3693) : PrefixSat database env 3701 :=
  Rup.checkBlock_sound prior
    [
      [758, 981, 1749, 1757, 1125],
      [482, 1713, 1125, 825, 1757, 1657, 459, 1737, 763, 1120, 1769],
      [3671, 3692, 1685, 65, 1677, 378, 1669, 51, 1673, 482, 1713, 3693, 1717, 3694, 1749, 1198, 1184, 1805, 1773, 1294, 1741, 1121, 1765, 194, 1757, 459, 1042, 1737, 1709, 677],
      [3671, 3695, 1693, 3692, 1685, 64, 1677, 378, 370, 1669, 1709, 829, 838, 2662, 1733, 1745, 1713, 664, 1657, 2770, 2715, 1737, 1721, 763, 1132, 1769, 1785, 1120, 547, 1717, 1793, 758, 1497, 1749, 1873, 644, 1535, 1777],
      [378, 51, 1669],
      [3692, 1685, 3697, 1677, 572, 52, 1701, 1657, 656, 579, 1729],
      [3692, 1685, 3695, 1693, 3696, 1673, 3697, 1677, 3698, 1669, 2573, 1701, 656, 663, 828, 837, 1729, 1709, 1737, 1741, 579, 908, 1657, 1717, 984, 1133, 152, 1745, 1789, 1725, 548, 495, 1765],
      [663, 43, 1709]
    ] (by decide +kernel)

private theorem block3701 {env : Nat → Bool}
    (prior : PrefixSat database env 3701) : PrefixSat database env 3709 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3699, 1705, 3692, 1685, 3697, 1677, 65, 1693, 3700, 1701, 3253, 572, 1669],
      [3671, 3692, 1685, 3701, 1673, 64, 1677, 3699, 1705, 370, 1709, 838, 2662, 1745, 1713, 907],
      [3671, 829, 838, 1733, 1745, 897, 1785, 1132, 1721, 2715, 1657, 657, 1303, 1725, 1769, 994],
      [3671, 3692, 1685, 3699, 1705, 3701, 1673, 64, 1677, 378, 1669, 3702, 1693, 482, 1713, 3703, 1709, 750, 742, 42, 1717, 1741, 1701, 40, 1134, 1721, 1793, 2715, 494, 1657, 1761, 834, 729, 1729],
      [52, 566, 1657, 1717, 483],
      [3671, 64, 1673, 66, 1693, 743, 483, 1737, 1717, 1120, 152, 1769, 1725, 994],
      [3671, 3692, 1685, 3704, 1697, 66, 1693, 370, 1677, 64, 1673, 3705, 1669, 2573, 1701, 656, 1729, 3706, 1657, 984, 2434, 1745, 1717, 2490],
      [3671, 3692, 1685, 3704, 1697, 66, 1693, 3697, 663, 1677, 1701, 3705, 3253, 1669]
    ] (by decide +kernel)

private theorem block3709 {env : Nat → Bool}
    (prior : PrefixSat database env 3709) : PrefixSat database env 3717 :=
  Rup.checkBlock_sound prior
    [
      [3671, 393, 1183, 1713, 1777, 1065],
      [3671, 3692, 1685, 3707, 1709, 3708, 1673, 64, 1677, 378, 1669, 3704, 1697, 286, 1721, 66, 1693, 3709, 1745, 897, 2772, 1785, 1737, 1132, 682, 2787, 1733, 1757, 1769, 250],
      [3671, 907, 2772, 1713, 1737, 149],
      [3671, 3692, 1685, 3707, 1709, 3708, 1673, 64, 1677, 378, 1669, 3704, 1697, 286, 1721, 66, 1693, 560, 1741, 3710, 1729, 3711, 1745, 847, 1781, 1182, 1117, 1725],
      [3671, 847, 1197, 1781, 1801, 1243, 1043, 1757, 1753, 981, 917, 1713],
      [3671, 3692, 1685, 3707, 1709, 3708, 1673, 64, 1677, 378, 1669, 3704, 1697, 286, 1721, 66, 1693, 3712, 1717, 758, 1749, 644, 1777, 3713, 1745, 907, 3711, 1713, 1729, 1065],
      [3671, 3714, 1657, 3692, 1685, 3704, 1697, 3707, 1709, 3708, 1673, 286, 1721, 66, 1693, 897, 907, 1113, 1126, 1785, 1713, 1797, 1761, 1070, 1053, 1041, 1749, 1729, 1809, 644, 149, 1358, 1777, 1737, 1741, 933, 1438, 1817],
      [3671, 3692, 1685, 3704, 1697, 3707, 1709, 3708, 1673, 286, 1721, 64, 1677, 66, 1693, 3714, 1657, 3715, 1745, 847, 3709, 1781, 1729, 1117, 1104, 1243, 1725, 1833, 1757, 1010, 730, 1789]
    ] (by decide +kernel)

private theorem block3717 {env : Nat → Bool}
    (prior : PrefixSat database env 3717) : PrefixSat database env 3725 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3716, 1701, 3692, 1685, 3707, 1709, 3708, 1673, 64, 1677, 378, 1669, 3704, 1697, 286, 1721, 66, 1693, 847, 1197, 1183, 3709, 1781, 1801, 1777, 1729, 1117, 1243, 1725, 1757, 1182, 1168, 1188, 1741, 1837, 1765, 560, 812, 1717, 1657, 1263],
      [1126, 1761, 1053, 641, 1729, 1789, 353, 149, 1777, 1737, 1248, 1133, 1717],
      [3671, 3692, 1685, 3704, 1697, 66, 1693, 3707, 1709, 3708, 1673, 64, 286, 1677, 1721, 378, 1669, 3716, 1701, 3717, 1745, 897, 907, 1785, 1713, 1132, 1733, 3718, 1657, 984, 3711, 1729],
      [3671, 3692, 1685, 3704, 1697, 66, 1693, 3719, 1705, 177, 1673, 3697, 3708, 3698, 1677, 1709, 1669, 2573, 1701, 656, 837, 1729, 1741, 579, 908, 1657, 1717, 984, 2490, 1745],
      [3671, 3720, 1661, 672, 1717, 658, 1721, 484, 1701, 152, 154, 1725, 1685, 495, 3188, 1765, 1669, 736, 1304, 566, 560, 1733, 1789, 1677, 1741, 77, 1400, 1737, 1797, 1239],
      [3671, 479, 474, 894, 1701, 1697, 1757, 66, 1685, 3356, 3688, 1725, 1669, 760],
      [3671, 3720, 1661, 672, 1717, 3721, 1693, 1135, 1122, 1797, 1761, 3722, 1677, 65, 971, 1685, 1753, 477, 591, 191, 1673, 1777, 1737, 1183, 1295, 1721, 1801, 929],
      [3671, 3723, 1729, 3720, 1661, 672, 1717, 1135, 1797, 3722, 1677, 65, 1685, 477, 1673, 656, 1701, 484, 68, 1721, 1697, 262]
    ] (by decide +kernel)

private theorem block3725 {env : Nat → Bool}
    (prior : PrefixSat database env 3725) : PrefixSat database env 3733 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3720, 1661, 3723, 1729, 3724, 1693, 658, 1721, 484, 1701, 656, 1673, 177, 2715, 1697],
      [3671, 484, 1701, 663, 1673, 177, 2715, 1697],
      [3671, 3720, 1661, 177, 477, 1697, 1685, 469, 65, 1677],
      [3671, 3720, 1661, 672, 1717, 3725, 1709, 3726, 1721, 658, 1183, 1197, 1693, 1777, 1801, 3727, 1673, 670, 1737, 1295, 2739, 1279, 1753, 1785, 1865, 1495],
      [3671, 3720, 1661, 3311, 1677, 65, 388, 1685, 1725, 467],
      [3671, 3720, 1661, 672, 1717, 1183, 40, 1777, 1713, 287, 401, 1701, 1729, 656],
      [3671, 3728, 1705, 3729, 1709, 1122, 1761, 3720, 1661, 65, 1685, 467, 1725, 3730, 1721, 484, 919, 1701, 1697, 752, 667, 1669],
      [3671, 3728, 1705, 3720, 1661, 672, 1717, 3729, 1709, 1122, 1761, 3731, 1677, 479, 474, 1701, 1697, 41, 656, 1713, 1729, 397]
    ] (by decide +kernel)

private theorem block3733 {env : Nat → Bool}
    (prior : PrefixSat database env 3733) : PrefixSat database env 3741 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3728, 1705, 3720, 1661, 672, 1717, 3732, 1693, 658, 1721, 484, 1701, 663, 3700, 656, 1709, 1697, 1729, 41, 393, 1713],
      [3671, 3720, 1661, 672, 1717, 3728, 1705, 3733, 1673, 472, 1685, 64, 1677, 479, 474, 1701, 1697, 283, 1709, 41, 742, 1713, 1741, 917, 2668, 1753, 1737, 1043, 1254, 1801],
      [3671, 472, 1685, 742, 1741, 914, 1701, 41, 1713, 482, 671, 1693, 1669, 658, 2652, 1721],
      [3671, 472, 1685, 3720, 1661, 672, 1717, 3734, 1657, 64, 1677, 3735, 1709, 283, 1697, 482, 917, 1693, 1753, 658, 1175, 1189, 1721, 1809, 1769, 773, 1543, 1303, 1777, 1841, 1785, 137, 1489, 1761],
      [1053, 1041, 1729, 1809, 257, 1358, 1741],
      [1264, 939, 1781, 1801, 1336, 1553, 1849],
      [3671, 1387, 1769, 658, 1721, 672, 1717, 455, 1773, 1543, 1809, 85, 1161, 1765, 1865, 736, 356, 1087, 1669, 1749, 1817, 491, 1729, 257, 1549, 1741, 1833, 400, 123, 1725, 1825, 1518],
      [3671, 3736, 1713, 472, 1685, 3720, 1661, 672, 1717, 3734, 1657, 64, 1677, 3735, 1709, 283, 1697, 658, 1721, 3737, 1761, 1139, 1813, 1174, 1757, 586, 1733, 3738, 1841, 3739, 1753, 767, 82, 1785, 1749, 816]
    ] (by decide +kernel)

private theorem block3741 {env : Nat → Bool}
    (prior : PrefixSat database env 3741) : PrefixSat database env 3749 :=
  Rup.checkBlock_sound prior
    [
      [82, 193, 1757, 1737, 459],
      [3671, 472, 1685, 3720, 1661, 672, 1717, 3734, 1657, 64, 1677, 3735, 1709, 283, 1697, 3736, 1713, 834, 1729, 151, 1721, 825, 1749, 3738, 1841, 1387, 1769, 3741, 1753, 254, 1543, 1741, 1809, 1161, 1865, 1087, 1817, 1234, 1549, 1757, 1833, 396, 123, 1725, 1825, 1518],
      [3671, 472, 1685, 672, 1717, 3735, 1709, 283, 1697, 151, 1721, 1543, 1841, 1264, 1781, 1336, 1447, 1428, 1104, 1849, 1821, 1857, 1833, 1218, 1107, 217, 1881, 1769, 1865, 1651],
      [3671, 3736, 1713, 472, 1685, 3720, 1661, 672, 1717, 3734, 1657, 64, 1677, 3735, 1709, 283, 1697, 3740, 1693, 825, 834, 1749, 1729, 151, 1721, 3742, 1761, 1041, 729, 1809, 1793, 1256, 1669, 3743, 1753, 767, 1785, 1242, 1487, 1725, 1833, 1117, 1287, 1781, 1769, 1249, 304, 1757],
      [3671, 64, 1677, 1053, 3737, 641, 1729, 1693, 1789, 768, 1133, 1725, 1737, 35],
      [3671, 3734, 1657, 3720, 1661, 672, 1717, 472, 1685, 64, 1677, 3735, 1709, 3736, 1713, 3744, 1701, 914, 904, 1741, 1757, 586, 1733, 3745, 1761, 3742, 1693, 1058, 257, 1749, 1729, 816, 682, 1785],
      [3671, 3734, 1657, 3720, 1661, 672, 1717, 3746, 1673, 743, 751, 1737, 1721, 670, 2438, 1183, 1709, 1785, 1777, 40, 1181, 1713, 1729, 3709, 401, 1697, 1761, 2896, 980, 1669],
      [3671, 65, 172, 1693, 1669, 572]
    ] (by decide +kernel)

private theorem block3749 {env : Nat → Bool}
    (prior : PrefixSat database env 3749) : PrefixSat database env 3757 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3734, 1657, 3747, 1705, 282, 1669, 579, 1729, 387, 177, 482, 477, 1721, 1697, 1713, 1685, 1183, 657, 2398, 1777, 1725, 1677, 1130],
      [3671, 3734, 1657, 3747, 1705, 579, 1729, 3720, 1661, 672, 1717, 282, 1669, 3749, 1673, 656, 1701, 988, 68, 1685, 1697, 3748, 657, 1677, 1725, 904, 760, 1757],
      [3671, 3720, 1661, 672, 1717, 3734, 1657, 3747, 1705, 579, 1729, 3750, 1693, 658, 1721, 387, 1673, 656, 759, 1701, 1753, 988, 489, 1685, 1741, 3748, 1046, 251, 1677, 1789, 1765, 904, 742, 1133, 495, 1757, 1709, 1737, 1725, 295, 35, 1733],
      [3671, 3720, 1661, 658, 1721, 3751, 1745, 751, 759, 1705, 1753, 579, 1729, 656, 1701, 489, 1741, 1058, 1749, 32, 31, 1737, 1757, 670, 1125, 1709, 1697, 826],
      [3671, 3720, 1661, 658, 1721, 665, 1717, 3751, 1745, 3752, 1657, 484, 1701, 663, 656, 1709, 1729, 154, 984, 1685],
      [3671, 3753, 1673, 3720, 1661, 658, 1721, 665, 1717, 3751, 1745, 2706, 484, 1697, 1701, 177, 3680, 1705, 1685, 907, 286, 1713, 1709, 41],
      [3671, 3751, 1745, 3720, 1661, 665, 658, 1717, 1721, 3753, 1673, 3754, 1657, 387, 1705, 907, 472, 1713, 1685, 3737, 64, 1761, 1677, 1126, 3735, 1709],
      [3671, 3755, 1693, 482, 1713, 3751, 1745, 477, 1685, 66, 1697, 64, 1677, 3720, 1661, 474, 1657, 834, 1729, 357, 1761, 387, 3738, 1705, 1841, 897, 1785, 767, 1319, 1753, 1849, 1543, 1633, 1809, 1865, 1161]
    ] (by decide +kernel)

private theorem block3757 {env : Nat → Bool}
    (prior : PrefixSat database env 3757) : PrefixSat database env 3765 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3755, 1693, 3720, 1661, 482, 477, 1713, 1685, 64, 66, 1677, 1697, 474, 1657, 825, 834, 1749, 1729, 758, 1717, 3756, 1721, 151, 38, 1705, 1725, 282, 2469, 1669],
      [3757, 1673, 3751, 1745, 670, 1181, 1709, 1785, 256, 1132, 1733],
      [3671, 3757, 1673, 3755, 1693, 3751, 1745, 3720, 1661, 579, 282, 1729, 1669, 656, 1701, 68, 1697, 3758, 1737, 147, 1713, 664, 2896, 1685, 1709, 3123, 71, 1733, 1717, 1060, 37, 1757, 1725, 904, 388, 1677],
      [3671, 3757, 1673, 3755, 1693, 3751, 1745, 3720, 1661, 3759, 1705, 743, 1737, 670, 1709, 826, 1697, 553, 262, 1769, 1685, 65, 1677, 750, 742, 1717, 1741, 40, 678, 1713],
      [3671, 3757, 1673, 3755, 1693, 3720, 1661, 3760, 1721, 751, 759, 1705, 1753, 579, 282, 1729, 1669, 656, 1701, 68, 1697, 650, 1725, 578, 760, 1677, 1757, 904, 1249, 1717, 1781, 182, 2436, 1709],
      [3452, 752, 1725],
      [3761, 1657, 3757, 1673, 3755, 1693, 3751, 1745, 3720, 1661, 484, 1701, 656, 1729, 984, 2632, 1685, 1669, 3762],
      [3761, 1657, 3757, 1673, 3755, 1693, 3751, 1745, 3720, 1661, 656, 3762, 1729, 1685, 984]
    ] (by decide +kernel)

private theorem block3765 {env : Nat → Bool}
    (prior : PrefixSat database env 3765) : PrefixSat database env 3773 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3763, 1721, 3761, 1657, 3757, 1673, 3755, 1693, 3720, 1661, 3764, 1701, 479, 1677, 65, 578, 1685, 1725, 3123, 3676, 3458, 1733, 1697, 1729, 259, 1131, 1709, 1781, 1048],
      [912, 1131, 1733, 1781, 817, 1048, 1709],
      [667, 388, 1697, 1709, 262],
      [3671, 3765, 1669, 3763, 1721, 3761, 1657, 3757, 1673, 3755, 1693, 3751, 1745, 3720, 1661, 65, 1685, 3767, 1725, 3458, 3766, 1729],
      [3720, 1661, 3751, 1745, 3757, 1673, 3761, 1657, 3768, 1677, 474, 3311, 1697, 1709, 826],
      [3769, 1665, 474, 3311, 479, 1697, 1709, 1701, 835, 826, 656, 1733, 1745, 1729, 393, 1713, 915, 1705, 41, 1717, 750, 1685, 156, 660, 1693, 1669, 744],
      [3671, 66, 3124, 744, 1685, 1729, 1701, 988],
      [3671, 156, 1701, 988, 1729, 2908, 1705, 743, 2826, 1737]
    ] (by decide +kernel)

private theorem block3773 {env : Nat → Bool}
    (prior : PrefixSat database env 3773) : PrefixSat database env 3781 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3769, 1665, 3770, 1657, 59, 1669, 835, 2437, 1733, 1721, 3771, 1693, 3772, 1685, 742, 750, 1741, 1717, 671, 1713, 915, 40, 1705],
      [3773, 1697, 3769, 1665, 3770, 1657, 59, 1669, 664, 742, 750, 1713, 1741, 1717, 915, 914, 1705, 1701, 3700],
      [3773, 1697, 3770, 1657, 3774, 1685, 156, 262, 1701, 1721, 999, 489, 1789, 1741, 1046],
      [3775, 1693, 3773, 1697, 3769, 1665, 3770, 1657, 59, 1669, 3762, 262, 1701, 1721, 988, 489, 1729, 1741, 843, 734, 1765, 1773, 1472, 1412, 1845],
      [3769, 1665, 3770, 1657, 59, 1669, 3773, 1697, 3775, 1693, 3776, 1685, 657, 742, 750, 1725, 1741, 1717, 752, 914, 1701],
      [3671, 3769, 1665, 3770, 1657, 59, 1669, 3777, 1709, 663, 670, 1701, 1737, 743, 1705, 915, 1713, 179, 71, 1697, 1717, 664, 904, 1685, 1757, 988, 1138, 1729, 1809, 585, 1175, 1753],
      [914, 904, 1741, 1757, 560, 1060, 1693, 1733, 760, 912, 1725],
      [3671, 3778, 1745, 3769, 1665, 3770, 1657, 59, 1669, 663, 670, 1701, 1737, 743, 1705, 3779, 1717, 71, 1128, 1713, 1769, 905, 553, 1753, 1721, 759]
    ] (by decide +kernel)

private theorem block3781 {env : Nat → Bool}
    (prior : PrefixSat database env 3781) : PrefixSat database env 3789 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3778, 1745, 3770, 1657, 3769, 1665, 3780, 1709, 817, 262, 1781, 1721, 1249, 751, 759, 1757, 1705, 1753, 1138, 905, 1809, 1713, 2351],
      [3770, 1657, 3769, 1665, 59, 1669, 3781, 1685, 664, 1713, 3778, 1745, 817, 742, 1781, 1741, 924, 1701, 656, 42, 1729, 1705, 585, 905, 1753],
      [3671, 3769, 1665, 3770, 1657, 59, 1669, 3781, 1685, 664, 1713, 3782, 1709, 670, 1737, 743, 1705, 905, 1753, 759, 990, 1721],
      [3671, 3769, 1665, 3770, 1657, 3778, 1745, 3783, 1697, 2437, 826, 1721, 1709, 990, 670, 1753, 1737, 743, 145, 1705, 1729, 2908],
      [3671, 389, 2908, 1713, 1705, 41, 743, 1717, 1737, 488],
      [3671, 751, 42, 1721, 1713, 2896],
      [3671, 3769, 1665, 3784, 1677, 278, 281, 1657, 1701, 59, 663, 656, 1669, 1709, 1729, 3785, 1697, 3786, 1705, 585, 1753, 650, 905, 1725, 1713, 752, 2896, 1693, 1721, 566, 74, 1717],
      [3671, 3769, 1665, 3787, 1673, 173, 175, 1657, 1697, 278, 474, 1677]
    ] (by decide +kernel)

private theorem block3789 {env : Nat → Bool}
    (prior : PrefixSat database env 3789) : PrefixSat database env 3797 :=
  Rup.checkBlock_sound prior
    [
      [3788, 1661, 378, 285, 1685, 1717, 922, 1184, 1773],
      [3671, 3788, 1661, 370, 1693, 1112, 1749, 3789, 1669, 3123, 1119, 970, 1685, 1773, 1757, 742, 1741, 194, 1121, 1765],
      [845, 1119, 1773],
      [3671, 3769, 1665, 2770, 1737, 581, 1713, 2715, 1721, 278, 1677, 3788, 1661, 763, 1769, 820, 1733, 3790, 1801, 1356, 1701, 3791, 1669, 378, 762, 1685, 1765, 653, 1121, 1741],
      [3671, 3769, 1665, 2770, 1737, 581, 1713, 2715, 1721, 278, 1677, 3788, 1661, 370, 1693, 3792, 1705, 151, 42, 40, 1729, 1701, 1717, 836, 2561, 1669, 1685, 3443, 2734, 653, 1725, 1733, 1741, 77],
      [3671, 3769, 1665, 278, 1677, 2770, 2715, 1737, 1721, 3793, 1709, 677, 979, 1765],
      [3671, 3794, 1673, 3769, 1665, 278, 1677, 3788, 1661, 670, 581, 1709, 1713, 265, 1685, 742, 750, 378, 1741, 1717, 1669, 1121, 39, 40, 1765, 1725, 1705, 495, 1745, 553, 256, 1769, 1733, 1299, 1132, 1785],
      [265, 750, 1685]
    ] (by decide +kernel)

private theorem block3797 {env : Nat → Bool}
    (prior : PrefixSat database env 3797) : PrefixSat database env 3805 :=
  Rup.checkBlock_sound prior
    [
      [351, 553, 355, 1785, 1745, 1705, 925],
      [3671, 3794, 1673, 3769, 1665, 278, 1677, 3788, 1661, 3795, 1737, 464, 899, 1717, 1777, 3796, 1709, 663, 979, 990, 1701, 1765, 1753, 3797, 1769, 1128, 1685, 758, 180, 1749, 1693, 1455, 1853, 1470, 1099, 1773, 1801, 1254, 686, 1741, 1745, 32],
      [3671, 3788, 1661, 3769, 1665, 278, 1677, 3794, 1673, 3798, 1721, 909, 919, 1737, 1761, 670, 581, 1709, 1713, 370, 2658, 1693, 1745, 1122],
      [3671, 3799, 1657, 3769, 1665, 173, 1673, 759, 1753, 751, 1705, 905, 1713, 3788, 1661, 670, 185, 1709, 1729, 265, 656, 1685, 1701, 664, 382, 1669],
      [3671, 3769, 1665, 3799, 1657, 173, 1673, 759, 1753, 751, 1705, 905, 1713, 1189, 1769, 1175, 1809, 2920, 1747, 1745, 2437, 3788, 1661, 664, 1669, 378, 382, 282, 2579, 1693],
      [3671, 3769, 1665, 3799, 1657, 173, 1673, 3788, 1661, 751, 759, 1705, 1753, 905, 1713, 1175, 1809, 1138, 1757, 3800, 1737, 3801, 1685, 265, 1709, 663, 72, 1701, 1717, 281, 459, 1677],
      [3671, 3802, 1721, 3769, 1665, 3799, 1657, 173, 1673, 663, 670, 1701, 1737, 281, 1677, 990, 1753, 1189, 3797, 1769],
      [3671, 3802, 1721, 3769, 1665, 3799, 1657, 173, 1673, 3788, 1661, 3803, 1709, 265, 2896, 1685, 1669, 378, 382, 1677, 1701, 65, 656, 1693, 1729, 3700, 1705, 585, 1753, 1175, 1189, 1809, 1769, 2920, 553, 1745]
    ] (by decide +kernel)

private theorem block3805 {env : Nat → Bool}
    (prior : PrefixSat database env 3805) : PrefixSat database env 3813 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3804, 1713, 3769, 1665, 3799, 1657, 173, 1673, 663, 656, 1709, 1729, 42, 1705, 585, 905, 1753],
      [3671, 265, 370, 3796, 1685, 1693, 1717, 742, 825, 1741, 1749, 1121, 1198, 1184, 1765, 1805, 1773, 194, 1042, 1757],
      [3671, 3788, 1661, 3769, 1665, 3799, 1657, 173, 1673, 3802, 1721, 3804, 1713, 3805, 1701, 281, 1677, 3806, 1709, 670, 990, 1737, 1753, 743, 905, 1705],
      [3671, 3769, 1665, 3807, 1697, 175, 1673, 2437, 1721, 663, 670, 1701, 1737, 281, 743, 1677, 1705, 990, 179, 1753, 1713, 905],
      [3671, 3808, 1709, 3769, 1665, 3807, 1697, 175, 1673, 2437, 1721, 3788, 1661, 370, 1693, 66, 834, 1685, 1729, 656, 1701, 68, 988, 977, 1705, 1745, 1773, 743, 40, 922, 1737, 1717, 1733, 854, 845, 556, 1809, 1669, 1757, 968, 1345, 1765, 1813, 1074],
      [3671, 3808, 1709, 3769, 1665, 3807, 1697, 175, 1673, 281, 1701, 656, 3785, 1729],
      [3671, 3769, 1665, 3807, 1697, 175, 1673, 3788, 1661, 3808, 1709, 3810, 1677, 370, 3809, 1693, 1713, 66, 3124, 179, 1685, 1729, 1705, 656, 743, 1701, 1737, 587, 290, 836, 1761, 1725, 1669, 3443, 980, 1717],
      [3671, 3807, 1697, 68, 1705, 66, 1685, 3769, 1665, 3811, 1657, 278, 1677, 175, 1673, 1128, 1769, 727, 1801, 1254, 1741, 827, 1669, 3443, 667, 1725]
    ] (by decide +kernel)

private theorem block3813 {env : Nat → Bool}
    (prior : PrefixSat database env 3813) : PrefixSat database env 3821 :=
  Rup.checkBlock_sound prior
    [
      [991, 667, 1757, 1725, 556, 912, 1733],
      [3671, 3807, 1697, 3788, 1661, 3769, 1665, 3811, 1657, 278, 1677, 370, 1693, 68, 1705, 66, 1685, 175, 1673, 581, 1737, 3812, 1717, 3813, 1669, 827, 1741, 1254, 1801, 1043, 1295, 1753],
      [3671, 3769, 1665, 3811, 1657, 278, 1677, 3807, 1697, 175, 1673, 3788, 1661, 370, 1693, 66, 68, 1685, 1705, 3814, 1713, 660, 1669, 836, 827, 1737, 1741, 1134, 1254, 1793, 1801, 895, 1295, 1753],
      [3671, 1043, 1295, 1753],
      [3671, 3769, 1665, 3807, 1697, 175, 1673, 3815, 1709, 670, 1737, 3811, 1657, 278, 1677, 68, 1705, 3816, 1801, 1254, 1741, 827, 1669, 660, 667, 1713, 1725, 389, 912, 1729, 1733, 35],
      [3671, 3769, 1665, 3811, 1657, 278, 1677, 3788, 1661, 3817, 1693, 374, 160, 1669],
      [3671, 3788, 1661, 3818, 1685, 382, 1669, 3769, 1665, 3807, 1697, 175, 1673, 3815, 1709, 670, 1737, 3811, 1657, 278, 1677, 3816, 827, 1801, 1741, 1254],
      [3671, 3811, 1657, 3769, 1665, 3807, 1697, 175, 1673, 3815, 1709, 670, 1737, 3819, 1705, 179, 1713, 905, 915, 1753, 1745, 1311, 1185, 1817, 1769, 1393]
    ] (by decide +kernel)

private theorem block3821 {env : Nat → Bool}
    (prior : PrefixSat database env 3821) : PrefixSat database env 3829 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3807, 1697, 3769, 1665, 175, 1673, 3820, 1701, 656, 1729, 389, 1713, 3788, 1661, 3811, 1657, 278, 1677, 663, 1709, 370, 1693, 3627, 905, 1745, 1753, 1185, 1199, 591, 1769, 1809, 1777, 1411, 717, 1841],
      [3671, 3807, 1697, 3769, 1665, 175, 1673, 3820, 1701, 656, 1729, 389, 1713, 663, 1709, 3821, 1705, 41, 1717, 3788, 1661, 3811, 1657, 278, 1677, 370, 1693, 66, 1685, 1128, 994, 1737, 1725, 1067, 912, 902, 1785, 1733, 1765, 1524, 556, 1849, 1757, 1385, 498, 1777],
      [3671, 3769, 1665, 3788, 1661, 3807, 1697, 175, 1673, 3811, 1657, 278, 1677, 3820, 1701, 663, 656, 1709, 1729, 370, 389, 1693, 1713, 66, 1685, 3822, 1769, 1185, 646, 1753, 1741, 895, 1134, 1793],
      [3671, 1185, 646, 1753, 1741, 895, 1134, 1793],
      [1356, 1733, 1056, 1741, 35],
      [3671, 66, 1685, 175, 1673, 3823, 1653, 3824, 1713, 389, 179, 581, 1729, 1705, 1737, 3816, 1801, 1136, 1749, 451, 983, 1789, 1725, 3825, 1439, 1701, 1813, 284, 1200, 1677, 1757, 162, 1669, 3443, 3338, 1717, 1821, 980, 1259, 1761],
      [3671, 3823, 1653, 479, 1677, 376, 284, 1669, 1713, 660],
      [3671, 175, 1673, 3823, 1653, 66, 1685, 3826, 1661, 826, 1745, 1135, 1797, 3827, 1701, 3762, 1044, 1669, 1749, 660, 3688, 1713, 1705, 581, 1136, 1737, 1801, 3816]
    ] (by decide +kernel)

private theorem block3829 {env : Nat → Bool}
    (prior : PrefixSat database env 3829) : PrefixSat database env 3837 :=
  Rup.checkBlock_sound prior
    [
      [3671, 175, 1673, 3823, 1653, 470, 475, 1713, 1685, 389, 179, 581, 1729, 1705, 1737, 830, 3816, 1677, 1801, 156, 1254, 1701, 1741, 479, 827, 1661, 1669, 2596],
      [3671, 581, 284, 1737, 1677, 1128, 162, 1717, 1669, 980, 991, 1761, 1757, 1259, 3338, 1821],
      [3671, 3829, 1693, 3828, 1769, 66, 1685, 175, 1673, 3823, 1653, 68, 3827, 1705, 1661, 3830, 1713, 660, 1669, 827, 836, 1741, 1737, 1134, 3816, 1793, 1801, 972, 1136, 1749],
      [368, 162, 1717, 1677, 918, 908, 1757, 1741, 556, 1056, 1733, 1749, 2529, 188, 1725],
      [3671, 3831, 1701, 3829, 1693, 3828, 1769, 66, 1685, 175, 1673, 3823, 1653, 660, 3688, 570, 1713, 1705, 1677, 581, 1737, 3816, 1128, 1801, 1717, 1136, 740, 1749],
      [3671, 3823, 1653, 3829, 1693, 66, 1685, 3831, 1701, 3833, 1669, 3762, 3832, 1661],
      [368, 372, 2834, 1717, 1661, 1677, 908, 756, 1741],
      [3834, 1709, 3823, 1653, 3835, 1669, 660, 667, 1713, 1725, 389, 564, 1729, 1677, 830, 748, 756, 1693, 1717, 1741, 384, 908, 1661]
    ] (by decide +kernel)

private theorem block3837 {env : Nat → Bool}
    (prior : PrefixSat database env 3837) : PrefixSat database env 3845 :=
  Rup.checkBlock_sound prior
    [
      [3671, 175, 1673, 3823, 1653, 66, 475, 1693],
      [3671, 470, 2596, 1713, 1669, 284, 162, 1677],
      [162, 827, 1677, 1741, 756],
      [3671, 3823, 1653, 175, 1673, 3834, 1709, 3837, 1685, 3836, 1701, 3827, 1661, 3838, 1693, 69, 1705, 3839, 1669, 660, 667, 2427, 1713, 1725, 1677, 389, 581, 3443, 1729, 1737, 1717, 3816, 980, 1801, 1761, 1254, 929, 1741, 1721, 254, 990, 1753],
      [3671, 3840, 1697, 2770, 909, 464, 1673, 1721, 1717, 265, 1128, 1709, 1769, 990, 3797, 1753],
      [3671, 3841, 1737, 581, 1713, 653, 1741, 1134, 1793, 1121, 1765, 3840, 1697, 829, 1673, 895, 1753, 990, 1001, 1721, 1797, 919, 1521, 1761, 1837, 1433],
      [3671, 3840, 1697, 3823, 1653, 2429, 1677, 479, 1661, 3841, 1737, 581, 1713, 653, 1741, 1121, 1765, 762, 1733, 3842, 1709, 265, 259, 1673, 1721, 2715],
      [3671, 3843, 1669, 3840, 1697, 265, 1673, 2770, 2715, 1737, 1721, 259, 3791, 1733]
    ] (by decide +kernel)

private theorem block3845 {env : Nat → Bool}
    (prior : PrefixSat database env 3845) : PrefixSat database env 3853 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3843, 1669, 3840, 1697, 3823, 1653, 162, 1677, 284, 1713, 3844, 1709, 3839, 748, 756, 1705, 1717, 1741, 974, 646, 1785, 1769, 1128, 1737, 845, 1079, 1773, 1833, 1230],
      [3840, 1697, 3823, 1653, 3843, 1669, 3845, 1661, 474, 376, 1677],
      [3671, 756, 384, 1741, 1693, 653, 985, 1713, 1733, 830, 1048, 1729, 1781, 2435],
      [3671, 3846, 1701, 3840, 1697, 3823, 1653, 474, 372, 1677, 1669, 2669, 1673, 3847, 1709, 262, 1721, 909, 1737, 581, 2626, 1713, 1753, 42, 395, 1705],
      [3823, 1653, 62, 1673, 265, 1709, 748, 756, 1717, 1741, 908],
      [3671, 3848, 1661, 3846, 1701, 3840, 1697, 3823, 1653, 3849, 1677, 564, 570, 3841, 1725, 1693, 1737, 156, 581, 1709, 1713, 3842, 653, 470, 1733, 1741, 1673, 77, 2715, 838, 1729, 1721, 1745, 151, 2440, 1705, 1769, 763],
      [3671, 3840, 1697, 3823, 1653, 3846, 1701, 3848, 1661, 3850, 1669, 368, 2834, 3835, 1717, 1677, 1709, 918, 265, 1757, 1673, 2770, 981, 1737, 1713, 581],
      [3671, 3823, 1653, 64, 65, 1673, 1693, 475]
    ] (by decide +kernel)

private theorem block3853 {env : Nat → Bool}
    (prior : PrefixSat database env 3853) : PrefixSat database env 3861 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3823, 1653, 3851, 1685, 475, 1693, 480, 1705, 3852, 1677, 3840, 1697, 581, 1737, 909, 899, 3816, 1721, 1777, 1801, 996, 1254, 1733, 1741, 256, 1745, 1122, 773, 1761, 1809, 1346],
      [3823, 1653, 3851, 1685, 480, 1705, 3852, 1677, 836, 827, 1737, 1741, 3816, 1254, 1801],
      [3823, 1653, 3851, 1685, 480, 1705, 3840, 1697, 3853, 42, 1713],
      [3671, 3823, 1653, 3851, 1685, 480, 1705, 3852, 1677, 3840, 1697, 909, 899, 3816, 1721, 1777, 1801, 990, 1254, 1753, 1741, 3797, 974, 1769, 1785, 994, 201, 1725, 1793, 1350],
      [3671, 3851, 1685, 3852, 1677, 3823, 1653, 480, 475, 1705, 1693, 3854, 1701, 3855, 1709, 3856, 1737, 1055, 1753, 990, 1001, 1721, 1797, 673, 1044, 1749],
      [3671, 581, 1713, 836, 1055, 1701, 1753, 42, 990, 1709],
      [3671, 3851, 1685, 3852, 1677, 3840, 1697, 3823, 1653, 3857, 1673, 2770, 2715, 1737, 1721, 581, 1713, 3858, 1705, 763, 1769, 820, 1733, 985, 3791, 1132, 1741, 1701, 1785, 1121, 1283, 1765, 1849, 1524],
      [3671, 3859, 1669, 3851, 1685, 3852, 1677, 3840, 1697, 3823, 1653, 485, 480, 1725, 1673, 564, 3077, 2770, 2715, 1701, 1693, 1737, 1721, 285, 581, 763, 1717, 1713, 1769, 39, 820, 1709, 1733, 979, 762, 1765]
    ] (by decide +kernel)

private theorem block3861 {env : Nat → Bool}
    (prior : PrefixSat database env 3861) : PrefixSat database env 3869 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3860, 1705, 3851, 1685, 3852, 1677, 3840, 1697, 3823, 1653, 581, 1055, 1067, 1713, 1753, 1785, 974, 1741, 1121, 1134, 1765, 1793, 972, 1749, 80, 1745, 2658, 1721, 151, 2431, 1729, 1717, 297],
      [3671, 3851, 1685, 3852, 1677, 3840, 1697, 3823, 1653, 3859, 1669, 3861, 1737, 2770, 464, 1673, 1717, 475, 576, 1693],
      [3840, 1697, 3851, 1685, 3852, 1677, 474, 3862, 1661],
      [3671, 3863, 1665, 3823, 1653, 474, 1661, 53, 1669, 899, 464, 1777, 1717, 996, 576, 1733, 1693, 910, 3077, 1725],
      [3671, 576, 1693, 3077, 2573, 1725, 1701, 910, 1733, 985, 1741, 837, 186, 1705, 1709, 43],
      [3671, 3823, 1653, 3077, 2573, 1725, 1701, 910, 994, 1733, 1705, 985, 837, 1741],
      [3671, 985, 996, 762, 1741, 1777, 1765, 1244, 1121, 1761, 1713, 980, 1673, 2668, 763, 1705],
      [3671, 846, 763, 779, 1741, 1673, 1833, 974, 1785, 1475, 407, 1753]
    ] (by decide +kernel)

private theorem block3869 {env : Nat → Bool}
    (prior : PrefixSat database env 3869) : PrefixSat database env 3877 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3863, 1665, 3823, 1653, 474, 1661, 53, 1669, 3864, 1737, 3865, 1717, 1120, 1769, 3866, 1693, 570, 1701, 3867, 1733, 1348, 1365, 1801, 1837, 1229, 1777, 3868, 1705, 1055, 1067, 994, 1753, 1785, 1725, 1242],
      [3671, 53, 1669, 3077, 1693, 3443, 1717, 464, 1737, 1055, 1067, 1753, 1785, 1242],
      [3671, 3863, 1665, 3823, 1653, 53, 1669, 1055, 1067, 1753, 1785, 974, 1741, 80, 1745, 2772, 1673, 265, 1181, 1709, 1729, 491],
      [3671, 3869, 1685, 474, 1661, 3863, 1665, 3823, 1653, 3870, 1725, 994, 983, 1769, 1749, 3871, 1737, 2770, 909, 1673, 1721, 3816, 553, 1801, 1745, 1197],
      [3671, 3872, 1705, 3869, 1685, 3863, 1665, 3823, 1653, 474, 1661, 53, 1669, 2770, 464, 828, 1673, 1717, 1701, 265, 1709, 3685, 71, 1713],
      [754, 71, 1733, 1713, 465],
      [3671, 265, 1709, 53, 1669, 576, 1693, 3077, 1725, 3874, 1701, 837, 1741, 653, 974, 1192, 1713, 1785, 1781, 593, 453, 1761],
      [3671, 653, 974, 1713, 1785, 980, 593, 1761]
    ] (by decide +kernel)

private theorem block3877 {env : Nat → Bool}
    (prior : PrefixSat database env 3877) : PrefixSat database env 3885 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3873, 1737, 3872, 1705, 3869, 1685, 3863, 1665, 3823, 1653, 474, 1661, 53, 1669, 265, 1709, 2511, 1721, 3875, 1717, 3876, 1741, 846, 1777, 1183, 1169, 1745, 1833, 553, 1315, 1769],
      [3671, 3863, 1665, 3823, 1653, 474, 1661, 3869, 1685, 3872, 1705, 3873, 1737, 3877, 1673, 2715, 763, 1721, 1769, 2734, 1733, 996, 1777, 1183, 1745, 547, 1252, 1793],
      [3671, 177, 1705, 3863, 1665, 1055, 2668, 2772, 1753, 1713, 1745, 1185, 1199, 1769, 1809, 193, 1041, 1761],
      [3671, 3879, 1737, 177, 1705, 3863, 1665, 1197, 3709, 1801, 1729, 1043, 149, 1753, 1713, 917],
      [3671, 3878, 1697, 3880, 1721, 589, 1769, 3879, 1737, 177, 1705, 3863, 1665, 3823, 1653, 917, 393, 1753, 1729, 1043, 2344, 1801, 1881, 1136, 1211, 1422, 1749, 1857, 1805, 1224, 1281, 1797, 1793, 93, 94, 1789, 1809, 446],
      [3671, 3878, 1697, 3879, 1737, 177, 1705, 3880, 1721, 589, 1769, 3881, 1713, 646, 1185, 1741, 1753, 1254, 1043, 1801],
      [3671, 3878, 1697, 177, 1705, 3863, 1665, 3823, 1653, 3882, 1745, 462, 1725, 667, 1669, 53, 2834, 1661, 1701, 479],
      [3671, 3878, 1697, 3883, 1685, 66, 1693, 177, 1705, 3863, 1665, 479, 665, 283, 1701, 1717, 1709, 41]
    ] (by decide +kernel)

private theorem block3885 {env : Nat → Bool}
    (prior : PrefixSat database env 3885) : PrefixSat database env 3893 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3878, 1697, 3883, 1685, 66, 1693, 177, 1705, 3863, 1665, 3823, 1653, 53, 1669, 3077, 1725, 674, 983, 1753, 1749, 1043, 1136, 1801],
      [3671, 3878, 1697, 3863, 1665, 177, 1705, 3885, 1661, 3884, 1713, 907, 3881, 1745],
      [564, 1725, 667, 910, 1685],
      [3671, 3863, 1665, 672, 1717, 479, 1701, 3886, 1673, 3878, 1697, 3823, 1653, 658, 257, 1721, 1741, 2956, 1733, 3887, 1669, 2834, 1685, 2790, 910, 1769, 1725, 1120, 3520, 1737],
      [3671, 3823, 1653, 66, 570, 1685, 1669, 372],
      [3671, 3863, 1665, 3878, 1697, 479, 1701, 3889, 1693, 665, 1717, 658, 1721, 3886, 1673, 3823, 1653, 2834, 1685, 3584, 1729, 3888, 257, 1745, 1741, 826, 973, 1709, 1789, 289, 1133, 1733, 1737, 910, 3520, 1725],
      [3671, 3863, 1665, 3878, 1697, 479, 1701, 3889, 1693, 665, 1717, 3886, 1673, 3823, 1653, 3890, 1669, 991, 3887, 1757, 1733, 3296],
      [3671, 3886, 1673, 3878, 1697, 3863, 1665, 3823, 1653, 479, 1701, 3889, 1693, 658, 665, 1721, 1717, 3891, 1713, 465, 41, 1733, 1709, 289, 2507, 1685, 1669, 372]
    ] (by decide +kernel)

private theorem block3893 {env : Nat → Bool}
    (prior : PrefixSat database env 3893) : PrefixSat database env 3901 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3863, 1665, 3823, 1653, 53, 1669, 674, 983, 1753, 1749, 1043, 1136, 1801],
      [3671, 3886, 1673, 3878, 1697, 3863, 1665, 3823, 1653, 3892, 1661, 53, 1669, 3893, 1725, 564, 3077, 1701, 1693, 66, 576, 1685, 1717, 660, 462, 1713, 1745, 980, 991, 1761, 1757, 1244, 1110, 1777, 1809, 773],
      [1133, 548, 1789],
      [3671, 498, 1007, 1757, 1821, 1290],
      [3671, 3878, 1697, 3894, 1705, 179, 1713, 3886, 1673, 3863, 1665, 3823, 1653, 660, 1685, 66, 1693, 465, 3286, 1733, 1701, 564, 828, 837, 1725, 1737, 1741, 674, 920, 1753, 1765, 3895, 1717, 3896, 1777, 248, 1729, 984, 2506, 1745, 1721, 1183],
      [3671, 3863, 1665, 3823, 1653, 3878, 1697, 3886, 1673, 3894, 1705, 179, 1713, 3897, 1669, 53, 1661, 479, 1701, 3889, 2834, 1693, 1685, 465, 658, 1733, 1721, 835, 289, 1709],
      [3671, 3898, 1677, 3863, 1665, 3823, 1653, 53, 1661, 376, 658, 665, 1685, 1721, 1717, 64, 2419, 484, 1673, 1725, 1701, 152, 1709, 289, 1733, 465, 1713, 3584, 830, 1729],
      [3671, 3899, 1669, 3898, 1677, 3863, 1665, 667, 660, 1725, 1713, 179, 830, 1705, 1729, 462, 393, 1745]
    ] (by decide +kernel)

private theorem block3901 {env : Nat → Bool}
    (prior : PrefixSat database env 3901) : PrefixSat database env 3909 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3900, 1685, 3899, 1669, 3898, 1677, 3863, 1665, 830, 1729, 3584, 393, 1701, 1745, 2573, 2630, 1661, 1721, 658],
      [3671, 3900, 1685, 3899, 1669, 3863, 1665, 984, 2632, 1701, 1721, 2573, 658, 1661],
      [3671, 3901, 1713, 3898, 1677, 3900, 1685, 64, 1673, 3899, 1669, 3863, 1665, 3823, 1653, 1065, 1777, 1118, 1725, 674, 1753, 3902, 1745, 1183, 1721, 2507, 982, 1709],
      [2507, 993, 1709],
      [3671, 3898, 1677, 3863, 1665, 3823, 1653, 3899, 1669, 3900, 1685, 64, 1673, 3901, 1713, 3903, 1729, 821, 1765, 920, 1725, 3904, 1721, 658, 38, 1661, 1717, 2573, 738, 1701, 1757, 918],
      [3671, 3863, 1665, 658, 1661, 3905, 1697, 3823, 1653, 985, 996, 754, 1741, 1777, 1701, 837, 1183, 899, 644, 1705, 1745, 1737, 1749, 151, 3871, 1729, 1685, 984],
      [3671, 3863, 1665, 658, 1661, 3905, 1697, 3898, 1677, 3823, 1653, 3906, 1733, 465, 1673, 64, 2734, 1685],
      [3671, 996, 1733, 2734, 259, 740, 1673, 1709, 1717, 1436, 756, 1701, 1741, 908]
    ] (by decide +kernel)

private theorem block3909 {env : Nat → Bool}
    (prior : PrefixSat database env 3909) : PrefixSat database env 3917 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3905, 1697, 3898, 1677, 3863, 1665, 3823, 1653, 658, 1661, 3907, 1713, 839, 830, 1749, 1729, 644, 1777, 996, 1077, 1733, 1825, 3908, 1685, 2573, 900, 1701, 1773, 995],
      [3671, 3905, 1697, 3863, 1665, 3909, 1721, 2715, 909, 919, 1673, 1737, 1761, 3371, 3373, 1729],
      [3671, 3898, 1677, 3863, 1665, 3823, 1653, 3905, 1697, 3910, 1669, 53, 1661, 376, 658, 665, 1685, 1721, 1717, 64, 909, 919, 484, 1673, 1737, 1761, 1701, 1133, 3371, 1789, 1729, 973, 1053, 1745, 1713, 187],
      [53, 380, 1661],
      [3671, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 3912, 1669, 2715, 909, 919, 1673, 1737, 1761, 3371, 3373, 1729],
      [3671, 3898, 1677, 3911, 1693, 65, 1685, 3823, 1653, 3863, 1665, 3912, 1669, 660, 1713, 3688, 1705, 667, 1725, 462, 1745, 393, 1729, 1067, 1181, 1785],
      [3671, 3911, 1693, 3823, 1653, 3863, 1665, 3898, 1677, 3912, 1669, 65, 1685, 3913, 1697, 3688, 1705, 667, 1725, 462, 1745, 3914, 1737, 3816, 1801, 1136, 929, 1749, 1761, 740, 249, 1717, 1773, 686],
      [3671, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 3912, 1669, 65, 1685, 3913, 1697, 667, 660, 3688, 1725, 1713, 1705, 462, 1745, 393, 1729, 3915, 1673, 3879, 917, 1737, 1753, 982, 1709, 756, 292, 1741, 1733, 35]
    ] (by decide +kernel)

private theorem block3917 {env : Nat → Bool}
    (prior : PrefixSat database env 3917) : PrefixSat database env 3925 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3916, 1721, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 3912, 1669, 65, 1685, 667, 3688, 3880, 1725, 1705, 1745, 462],
      [3671, 3917, 1697, 2770, 1737, 3916, 1721, 3863, 1665, 2772, 2668, 1745, 1713, 1183, 151, 1777, 1729, 1065],
      [3671, 3916, 1721, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 3912, 1669, 65, 1685, 3917, 1697, 2770, 1737, 3918, 1705, 763, 285, 1769, 1717, 740, 748, 1749, 1709, 259, 1733, 985, 1741, 79, 1745, 547, 1252, 1793],
      [3671, 3919, 1673, 3916, 1721, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 3912, 1669, 65, 1685, 285, 3688, 1717, 1697, 748, 262, 1709],
      [3671, 3912, 1669, 262, 1709, 384, 748, 756, 1661, 1717, 1741, 653, 974, 908, 1713, 1785, 1701, 287, 1067, 1725, 1737, 462, 3816, 1745, 1801, 1197],
      [3671, 3823, 1653, 3863, 1665, 3898, 1677, 3911, 1693, 65, 1685, 3912, 1669, 3916, 1721, 3919, 1673, 3920, 1705, 3921, 1697, 667, 3914, 1725, 1737, 462, 3816, 1745, 1801, 1197],
      [564, 156, 1725, 1709, 1250, 990, 1753],
      [3671, 3922, 1657, 743, 1737, 751, 1721, 3823, 1653, 276, 279, 1665, 1693, 2824, 470, 1677, 1713, 389, 587, 1729, 1761, 1181, 980, 1785, 1717, 3923, 1701, 988, 290, 1745, 1725, 457, 1062, 1765]
    ] (by decide +kernel)

private theorem block3925 {env : Nat → Bool}
    (prior : PrefixSat database env 3925) : PrefixSat database env 3933 :=
  Rup.checkBlock_sound prior
    [
      [3671, 2826, 162, 1665, 1661, 658],
      [3671, 3924, 1669, 3922, 1657, 743, 1737, 751, 1721, 3823, 1653, 3925, 1677, 488, 2824, 376, 1717, 1665, 1661, 368, 740, 748, 1701, 1749, 1709, 1123, 40, 1757, 1713, 1186, 287, 1765, 1725, 2598],
      [3922, 1657, 3823, 1653, 488, 376, 1717, 1661, 368, 740, 748, 1701, 1749, 1709, 836, 1123, 1184, 1665, 1757, 1773, 1186, 590, 1765, 1725, 2598],
      [3922, 1657, 3709, 988, 1729],
      [3671, 3922, 1657, 743, 1737, 751, 1721, 3823, 1653, 3924, 1669, 3926, 1693, 3927, 1677, 162, 2834, 1661, 1701, 836, 1665, 3928, 1745, 462, 826, 1725, 1709, 760, 182, 1757, 1717, 904],
      [3671, 3922, 1657, 743, 1737, 751, 1721, 3823, 1653, 3929, 1685, 3837, 66, 1665, 1693, 276, 658, 1669, 1661, 51, 1677, 488, 1717, 1133, 2419, 1789, 1725, 730, 1757, 1243, 1781, 1351, 1131, 1713, 1729, 38],
      [3671, 3922, 1657, 3823, 1653, 2471, 2472, 1665, 1661, 276, 658, 1669, 1693, 664, 65, 1713, 1677, 834, 151, 1729],
      [3671, 650, 462, 1753, 1745, 1242, 2438, 1785]
    ] (by decide +kernel)

private theorem block3933 {env : Nat → Bool}
    (prior : PrefixSat database env 3933) : PrefixSat database env 3941 :=
  Rup.checkBlock_sound prior
    [
      [162, 1661, 760, 1757, 904],
      [3823, 1653, 3931, 1685, 3922, 1657, 276, 1669, 3835, 1701, 3932, 1725, 182, 1717, 3933, 748, 1677],
      [3671, 3922, 1657, 751, 1721, 3930, 1697, 3931, 1685, 262, 1709, 743, 1737, 3823, 1653, 276, 1669, 3835, 1701, 3934, 1693, 3925, 1677, 756, 1741, 974, 985, 1785, 1733, 2438, 465, 1745, 1713, 462, 287, 1725],
      [3835, 836, 1701],
      [3671, 3922, 1657, 743, 1737, 3935, 1665, 587, 1761, 3823, 1653, 751, 1721, 3930, 1697, 3931, 1685, 262, 1709, 3936, 1669, 980, 1717, 1248, 1233, 1777, 1821, 1385, 1141, 1849, 1769, 1368, 553, 1781, 1745, 1447],
      [3671, 3823, 1653, 3922, 1657, 743, 1737, 751, 1721, 3930, 1697, 3931, 1685, 262, 1709, 3935, 1665, 3936, 1669, 587, 1761, 980, 1717, 3937, 1701, 284, 290, 1677, 1725, 979, 1062, 1765],
      [3671, 3922, 1657, 3823, 1653, 751, 743, 1721, 1737, 3930, 1697, 3931, 1685, 262, 1709, 3935, 1665, 3936, 1669, 3938, 279, 1713, 1693, 470],
      [3671, 3823, 1653, 3939, 1705, 480, 1685, 3922, 1657, 279, 1693, 470, 1713, 587, 179, 1761, 1697, 980, 262, 1717, 1709, 71, 2914, 1701, 1777, 1233, 1821, 1141, 1769, 553, 1745, 925, 1785, 974, 137, 1181, 1741, 1753, 1729, 294]
    ] (by decide +kernel)

private theorem block3941 {env : Nat → Bool}
    (prior : PrefixSat database env 3941) : PrefixSat database env 3949 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3940, 1669, 3823, 1653, 3939, 1705, 480, 1685, 3922, 1657, 179, 1697, 262, 1709, 3835, 1701, 284, 290, 1677, 1725, 990, 650, 1753],
      [845, 977, 1773],
      [3823, 1653, 3939, 1705, 480, 1685, 3922, 1657, 3940, 1669, 3941, 1713, 470, 905, 1693, 1753, 585, 1729, 3942, 1701, 3835, 3762, 1709, 1661, 3832],
      [3671, 3939, 1705, 3922, 1657, 3823, 1653, 480, 1685, 3943, 1721, 2437, 759, 1697, 1753, 905, 1713, 587, 185, 1189, 1175, 1761, 1729, 1769, 1809, 1181, 1195, 2920, 1785, 1793, 1745, 1475, 1495, 349, 1833, 1865, 1777, 1091, 1591, 996, 1881, 1817, 1733, 1422, 966, 1805, 1773, 694, 854, 1749, 1701, 360, 1248, 1717],
      [3823, 1653, 3922, 1657, 3944, 1665, 276, 1669, 368, 3835, 2834, 372, 1717, 1709, 1677, 1661, 488, 265, 1697],
      [3671, 3922, 1657, 3939, 1705, 3944, 1665, 579, 1729, 1195, 1793, 3823, 1653, 179, 68, 1297, 1713, 1693, 1761, 465, 1041, 1733, 1809, 1444, 1717, 2551, 488, 1677],
      [3922, 1657, 3823, 1653, 2551, 825, 1693],
      [3922, 1657, 3939, 1705, 3944, 1665, 579, 1729, 3945, 1701, 3946, 1697, 3371, 1761, 988, 1745, 977, 1773, 1181, 1785, 3823, 1653, 276, 1669, 376, 1661, 265, 1349, 1709, 1797, 764, 1126, 308, 1741, 1693, 1809, 1346]
    ] (by decide +kernel)

private theorem block3949 {env : Nat → Bool}
    (prior : PrefixSat database env 3949) : PrefixSat database env 3957 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3922, 1657, 3939, 1705, 3944, 1665, 579, 1729, 1181, 1785, 3823, 1653, 276, 1669, 3945, 1701, 977, 1773, 3946, 1697, 3371, 1761, 302, 593, 1749, 1713, 3948, 1677, 162, 825, 3947, 1661, 1693, 1717, 914, 465, 1741, 1733, 985],
      [3671, 3922, 1657, 664, 179, 1697],
      [3671, 3939, 1705, 3823, 1653, 3922, 1657, 3944, 1665, 276, 1669, 3949, 1685, 3950, 1713, 579, 1729, 1195, 1793, 1297, 66, 1761, 1693, 1041, 665, 465, 1809, 1717, 1733, 1444],
      [3671, 665, 658, 1717, 1721, 1133, 759, 1789, 1753, 1426, 1495, 1865],
      [3671, 3939, 1705, 3823, 1653, 3922, 1657, 3944, 1665, 276, 1669, 3949, 1685, 3950, 1713, 579, 1729, 1195, 1793, 1181, 1785, 51, 1661, 3951, 1697, 3371, 657, 1761, 1725, 3952, 1693, 752, 825, 760, 1701, 1749, 1757, 1241, 302, 904, 1789, 1773, 1717, 849, 394, 1753, 1733, 450],
      [3671, 3939, 1705, 3922, 1657, 3823, 1653, 3944, 1665, 276, 579, 1669, 1729, 1181, 1785, 3949, 1685, 3950, 1713, 3953, 1677, 65, 1693, 465, 3952, 1733, 1661, 1132, 2472, 1721, 1697, 759, 289, 1753, 1709, 982],
      [3671, 3823, 1653, 465, 1733, 3922, 1657, 3939, 1705, 480, 1665, 579, 1729, 276, 1669, 51, 2472, 1677, 1697, 483, 1717, 2419, 1725, 38, 1721, 759, 289, 1753, 1709, 982],
      [835, 289, 1709]
    ] (by decide +kernel)

private theorem block3957 {env : Nat → Bool}
    (prior : PrefixSat database env 3957) : PrefixSat database env 3965 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3823, 1653, 3922, 1657, 3939, 1705, 480, 1665, 276, 1669, 3954, 1737, 465, 1733, 3955, 1661, 665, 658, 1717, 1721, 759, 1753, 3956, 1697, 657, 985, 996, 1725, 1741, 1777, 920, 2419, 489, 1765, 1677, 1701, 1304, 1254, 1789, 1801, 242],
      [3671, 3954, 1737, 3939, 1705, 3922, 1657, 3823, 1653, 480, 1665, 276, 579, 1669, 1729, 3957, 1693, 66, 65, 1697, 1677, 2472, 657, 825, 1661, 1725, 1749, 752, 760, 1256, 1701, 1757, 1809, 904, 1041, 1395, 1717, 1761, 1777, 672, 1489, 1745, 1841, 717],
      [3671, 3958, 1685, 3954, 1737, 3922, 1657, 3823, 1653, 279, 1669, 376, 372, 1677, 1701, 834, 825, 1729, 1749, 988, 1256, 1745, 1809, 147, 357, 1721, 1761, 489, 1346, 1741],
      [3671, 3958, 1685, 3922, 1657, 3823, 1653, 3959, 1693, 470, 465, 1665, 1733, 276, 658, 985, 1669, 1721, 1741, 372, 489, 1701],
      [3671, 3960, 1697, 3954, 1737, 3939, 1705, 3922, 1657, 3823, 1653, 470, 465, 1665, 1733, 579, 658, 835, 1729, 1721, 1709, 759, 2956, 1753, 1745, 143, 1126, 1761],
      [3671, 3958, 1685, 3939, 1705, 3922, 1657, 3823, 1653, 3960, 1697, 3961, 1693, 279, 68, 1669, 1701, 372],
      [3671, 3823, 1653, 3922, 1657, 279, 1669, 162, 1677, 483, 68, 1717, 1701, 368],
      [3671, 3962, 1661, 3958, 1685, 3954, 1737, 3939, 1705, 3922, 1657, 3823, 1653, 279, 1669, 162, 1677, 3963, 1697, 265, 1709, 3835, 756, 748, 1701, 1741, 1717, 985, 288, 182, 1733, 1729, 1725, 35]
    ] (by decide +kernel)

private theorem block3965 {env : Nat → Bool}
    (prior : PrefixSat database env 3965) : PrefixSat database env 3973 :=
  Rup.checkBlock_sound prior
    [
      [3671, 265, 985, 1709, 1741, 756],
      [3939, 1705, 3922, 1657, 3823, 1653, 3958, 1685, 3962, 1661, 3964, 1693, 470, 465, 1665, 1733, 276, 1669, 162, 1677, 3965, 1697, 483, 2597, 1717, 1749, 740],
      [756, 748, 1741, 1717, 908, 71, 1701],
      [72, 1128, 1721, 1769, 3797, 990, 1753],
      [3671, 3939, 1705, 3966, 1713, 179, 1697, 3954, 1737, 3922, 1657, 3823, 1653, 2472, 1685, 265, 1709, 3967, 1677, 162, 1669, 276, 1665, 3968, 1717, 991, 459, 1757],
      [3671, 459, 1757, 991, 1669, 372, 1701, 914, 1741, 974, 985, 1785, 1733, 1060, 1709, 1186, 148, 1200, 1765, 1725, 1813, 500, 1345, 1745],
      [3671, 3922, 1657, 759, 1753, 3969, 1661, 3939, 1705, 3966, 1713, 179, 1697, 3954, 1737, 3823, 1653, 372, 650, 1701, 1725, 489, 74, 1741, 1729, 985, 988, 1733, 1745, 34],
      [3671, 3823, 1653, 3939, 1705, 3954, 1737, 3966, 1713, 179, 1697, 3969, 1661, 3970, 1717, 3922, 1657, 262, 1721, 759, 1753, 1175, 1189, 1809, 1769, 3971, 1669, 276, 279, 1665, 1693, 2920, 156, 1745, 1701, 817, 489, 1781, 1741, 1192, 362, 1725]
    ] (by decide +kernel)

private theorem block3973 {env : Nat → Bool}
    (prior : PrefixSat database env 3973) : PrefixSat database env 3981 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3969, 1661, 3939, 1705, 3966, 1713, 179, 1697, 3954, 1737, 3823, 1653, 3970, 1717, 3972, 1709, 71, 3968, 1701, 1665, 828, 3835, 1669],
      [3671, 3969, 1661, 3939, 1705, 3966, 1713, 179, 1697, 3954, 1737, 3922, 1657, 3823, 1653, 3973, 1677, 376, 1669, 276, 279, 1665, 1693, 284, 1701, 2808, 1717, 1115, 1128, 1789, 1769, 849, 1753, 3797, 1175, 1721, 1809, 72, 2920, 1709, 1745, 141, 817, 1761, 1781, 1085, 683, 1249, 1857, 1733, 1757, 1568, 1002, 1450, 1765, 1801, 1833, 1620, 1279, 1865],
      [3671, 3922, 1657, 3823, 1653, 3939, 1705, 3966, 1713, 179, 1697, 3974, 1685, 480, 664, 1665, 1669, 276],
      [366, 2479, 1725, 1757, 2474],
      [3671, 3922, 1657, 3823, 1653, 3975, 1673, 173, 1665, 276, 1669, 664, 1697, 66, 1693, 3950, 1705, 671, 1741, 907, 1745, 393, 1729, 257, 1717, 665, 1661, 286, 847, 1721, 1781, 1183, 1243, 1777, 1757, 773, 1110, 1809],
      [3671, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 3950, 664, 671, 1705, 1697, 1741, 907, 66, 1745, 1693, 393, 1729, 257, 1717, 665, 1661, 3977, 1709, 366, 3976, 1725, 1701, 983, 910, 1749, 1733, 394],
      [3671, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 2472, 1697, 177, 66, 1705, 1693, 366, 1725, 983, 920, 910, 2474, 1749, 1765, 1733, 1757, 190, 1186, 1741, 1701, 554, 3976, 1717],
      [3671, 3979, 1661, 3978, 1713, 3975, 1673, 64, 1677, 3922, 1657, 173, 1665, 3823, 1653, 665, 1717, 41, 1701, 904, 914, 1757, 1741, 675, 257, 1729]
    ] (by decide +kernel)

private theorem block3981 {env : Nat → Bool}
    (prior : PrefixSat database env 3981) : PrefixSat database env 3989 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3979, 1661, 3978, 1713, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 3980, 1693, 66, 1697, 2556, 657, 42, 1717, 1725, 1701, 760, 904, 1757],
      [3671, 3978, 1713, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 3979, 1661, 3981, 1705, 387, 177, 1721, 1697, 658, 657, 1693, 1725, 825, 2556, 1749, 1717, 2469],
      [3671, 3978, 1713, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 387, 177, 1721, 1697, 2472, 657, 1661, 1725, 658, 1693, 825, 2556, 1749, 1717, 2469],
      [3671, 3978, 1713, 3975, 1673, 64, 1677, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 66, 825, 834, 1697, 1749, 1729, 2472, 657, 1241, 1661, 1725, 1789, 1130, 760, 1133, 1777, 1757, 1737, 454],
      [3671, 3984, 1693, 3982, 1709, 3922, 1657, 3975, 1673, 173, 1665, 3983, 1705, 3978, 1713, 3737, 1761, 1139, 1813, 64, 1677, 3823, 1653, 276, 1669, 283, 1697, 657, 1725, 920, 910, 1765, 1733, 554, 1028, 586, 1741, 1861, 1757, 1269, 970, 1801],
      [3671, 3983, 1705, 3982, 1709, 3978, 1713, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3984, 1693, 3737, 1761, 1126, 1745, 3985, 1661, 2472, 847, 1697, 1781, 286, 1300, 1721, 1773, 900, 1119, 1733],
      [3671, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 64, 1677, 3978, 1713, 3982, 1709, 3986, 1717, 981, 992, 1757, 1761, 1041, 1053, 1809, 1729, 1256, 1749, 816, 825, 1785, 1693, 665, 1358, 1661, 1741, 2472, 1438, 1697, 1817, 286, 1258, 1721],
      [3671, 3922, 1657, 3823, 1653, 3975, 1673, 173, 1665, 276, 1669, 3987, 1685, 162, 1677, 483, 1697, 981, 992, 1757, 1761, 918, 1053, 1701, 1729, 988, 357, 1745]
    ] (by decide +kernel)

private theorem block3989 {env : Nat → Bool}
    (prior : PrefixSat database env 3989) : PrefixSat database env 3997 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 729, 1793, 927, 1753, 1175, 1189, 1809, 1769, 1256, 28, 1749, 1765, 30, 1452, 1745, 1841, 1387],
      [3671, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3987, 1685, 162, 1677, 907, 917, 1745, 1753, 838, 1175, 1709, 1809, 982, 773, 1721, 1777, 1183],
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 162, 1677, 483, 1697, 3988, 1713, 3990, 1705, 387, 579, 3967, 1721, 1729, 1709, 259, 1733, 985, 996, 1119, 1741, 1777, 1773, 1183, 1349, 1745, 1797, 1237, 1565, 1805, 1869, 1324],
      [3671, 3922, 1657, 3975, 1673, 173, 1665, 3991, 1661, 672, 1745, 3823, 1653, 276, 1669, 3987, 1685, 372, 1701, 376, 1677, 907, 1705, 387, 71, 1721, 1709, 259, 1733, 985, 1237, 1741, 1805, 924, 1402, 1781],
      [3671, 3922, 1657, 3975, 1673, 173, 1665, 3991, 1661, 672, 1745, 665, 1693, 3823, 1653, 276, 1669, 3987, 1685, 376, 1677, 3992, 1713, 992, 834, 1761, 1729, 357],
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3991, 1661, 665, 672, 1693, 1745, 3993, 1697, 177, 1705, 907, 462, 1713, 1725, 981, 760, 1757],
      [3933, 1677, 376, 740, 1064, 1661, 1749, 1773, 1184],
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 462, 897, 1725, 1785, 3995, 1693, 3737, 1761, 1126, 1709, 40, 1721, 1303, 767, 494, 1769, 1753, 1741, 994, 982, 257, 1661, 1677, 1729, 904, 675, 1757]
    ] (by decide +kernel)

private theorem block3997 {env : Nat → Bool}
    (prior : PrefixSat database env 3997) : PrefixSat database env 4005 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3975, 1673, 177, 1705, 3987, 1685, 3823, 1653, 3922, 1657, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 3996, 1745, 988, 3928, 1729, 1721, 675, 589, 1757, 1769, 970, 1303, 1801, 1785, 1401],
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 177, 1705, 3997, 1713, 907, 1745, 988, 393, 1729],
      [3671, 3998, 1697, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 579, 675, 1705, 1757, 3990, 1661, 376, 904, 1677],
      [3671, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 376, 904, 1677],
      [3671, 3975, 1673, 3922, 1657, 173, 1665, 3987, 1685, 3823, 1653, 276, 1669, 3994, 1717, 368, 1701, 3999, 1729, 988, 1745, 907, 1705, 387, 1721, 3998, 1697, 3989, 1761, 4000, 1661, 162, 2734, 1677, 1733, 740, 683, 1749, 1789, 1241],
      [3671, 4001, 1757, 3975, 1673, 3922, 1657, 173, 1665, 3987, 1685, 3823, 1653, 276, 1669, 3994, 1717, 368, 1701, 3999, 1729, 988, 1745, 907, 1705, 387, 1721, 3998, 1697, 162, 2734, 1677, 1733, 748, 740, 985, 1709, 1749, 1741, 1186, 192, 1765],
      [3671, 3998, 1697, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 3999, 1729, 988, 1745, 907, 1705, 387, 1721, 4002, 1661, 376, 658, 1677, 1693, 914, 3995, 1741, 1725, 985, 37, 1733],
      [3671, 3998, 1697, 3987, 1685, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 3994, 1717, 368, 1701, 376, 4000, 1677, 1757, 914, 675, 1741, 1729, 985, 977, 1733, 1773, 1060, 1394, 1709, 1813, 1200]
    ] (by decide +kernel)

private theorem block4005 {env : Nat → Bool}
    (prior : PrefixSat database env 4005) : PrefixSat database env 4013 :=
  Rup.checkBlock_sound prior
    [
      [3671, 3987, 1685, 3823, 1653, 3994, 1717, 3922, 1657, 3975, 1673, 173, 1665, 276, 1669, 4004, 1661, 162, 1677, 748, 1709, 3998, 1697, 368, 1701, 556, 2734, 1757, 1721, 1186, 993, 1765],
      [3671, 3823, 1653, 3922, 1657, 3975, 1673, 173, 1665, 3994, 1717, 3998, 1697, 4003, 1713, 4004, 1661, 4005, 1733, 985, 996, 1741, 1777, 1134, 1121, 1793, 1765, 1444, 1809, 1041, 1580, 1761, 1857, 1469],
      [4006, 1681],
      [3671, 53, 1183, 1669, 1745, 837, 2772, 1705],
      [3671, 4007, 985, 1741, 756, 1709, 654, 1737, 661, 1701, 996, 1777, 473, 1657, 2715, 1721, 4008, 1665, 581, 569, 1713, 1705, 1121, 763, 1765, 1769, 1260, 2440, 1825, 1745, 1037, 78, 1729],
      [3671, 4007, 985, 1741, 756, 1709, 661, 654, 1701, 1737, 4009, 1661, 376, 1669, 61, 1665, 837, 1705, 42, 43, 1713, 1693, 907, 1056, 1745, 1749, 79],
      [4007, 3671, 376, 1669, 61, 1665, 4010, 1733, 654, 259, 1737, 1721, 2689, 982, 1116, 1657, 1753, 1785, 767],
      [3671, 376, 1669, 61, 1665, 4011, 1709, 748, 384, 1717, 1693, 665]
    ] (by decide +kernel)

private theorem block4013 {env : Nat → Bool}
    (prior : PrefixSat database env 4013) : PrefixSat database env 4021 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4010, 1733, 4012, 1661, 829, 2734, 1709, 1721, 661, 2715, 1701, 1657, 473],
      [4007, 3671, 2689, 2504, 1665, 1705, 569],
      [4007, 3671, 661, 1701, 654, 1737, 4014, 1721, 463, 1741, 581, 569, 1713, 1705, 1121, 763, 1765, 1769, 1260, 1171, 1825],
      [4007, 3671, 661, 654, 1701, 1737, 4014, 1721, 463, 1741, 4015, 1665, 53, 1669, 660, 837, 1713, 1705, 2668],
      [4007, 4013, 1697, 478, 1657, 4016, 1709, 756, 1741, 748, 1717, 908, 1701, 668, 1729, 53, 1669, 660, 1713, 3967, 1705, 557, 917, 1753],
      [3671, 4007, 4013, 1697, 478, 1657, 4016, 1709, 756, 748, 1741, 1717, 908, 1701, 4017, 1665, 284, 569, 1713, 1705, 646, 1769, 763, 1128, 1737],
      [3671, 4007, 181, 978, 1721, 1769, 658, 763, 1693, 1737, 384, 654, 1709],
      [4007, 3671, 4018, 1661, 376, 1669, 61, 1665, 4013, 1697, 667, 660, 1725, 1713, 4019, 1705, 2668, 462, 1737, 1745, 654, 672, 1709, 1717, 748]
    ] (by decide +kernel)

private theorem block4021 {env : Nat → Bool}
    (prior : PrefixSat database env 4021) : PrefixSat database env 4029 :=
  Rup.checkBlock_sound prior
    [
      [4007, 4020, 1657, 4018, 1661, 376, 1669, 61, 1665, 4013, 1697, 748, 3050, 1709],
      [3671, 61, 1665, 2580, 665, 1709, 1693, 384],
      [4007, 3671, 4013, 1697, 4018, 1661, 376, 1669, 4020, 1657, 4022, 1717, 748, 4021, 1709, 1705, 654, 387, 1737, 1721, 913],
      [4007, 3671, 913, 1721, 2437, 395, 1665, 1753, 982],
      [4007, 4023, 1673, 478, 1661, 826, 1745, 835, 1733, 376, 1669, 989, 1725, 4024, 1737, 647, 1765, 500, 1785, 1103, 1837, 1206, 1781, 550, 1036, 1757, 1829, 1488, 1486, 1701, 1789, 999],
      [3671, 4007, 4023, 1673, 4025, 1705, 751, 743, 1721, 1737, 913],
      [3671, 4007, 4026, 1657, 4023, 1673, 569, 1123, 1136, 1665, 1757, 1801, 1043, 3816, 1753, 1737, 1238, 1741, 81, 1745, 826, 462, 1661, 1725, 53, 667, 1669],
      [3671, 368, 53, 1701, 1665, 68, 3838, 1693]
    ] (by decide +kernel)

private theorem block4029 {env : Nat → Bool}
    (prior : PrefixSat database env 4029) : PrefixSat database env 4037 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 740, 1749, 4023, 1673, 4028, 1669, 660, 1713, 575, 839, 181, 1665, 1693, 1721, 68, 1701, 463, 837, 1741],
      [4007, 740, 1749, 4026, 1657, 4027, 1705, 4029, 1661, 376, 989, 1669, 1725, 667],
      [3671, 4007, 4030, 1717, 4023, 1673, 376, 835, 826, 1669, 1733, 1745, 672, 1665, 925, 915, 1785, 1713, 1116, 575, 1721, 1657, 903, 1761, 397, 1061, 1729],
      [3671, 2596, 68, 1693],
      [3671, 4007, 660, 1713, 575, 181, 1665, 1721, 4032, 1701, 463, 837, 1741],
      [4007, 3671, 4023, 1673, 4031, 1661, 478, 1657, 4033, 1669, 53, 1665, 575, 1713, 470, 1693, 3832, 68, 1701],
      [582, 1122, 1741, 1761, 1363, 1346, 1829, 1809, 1105, 2944, 1777],
      [4007, 3671, 4034, 1705, 4030, 1717, 4023, 1673, 478, 1657, 569, 1665, 53, 1669, 667, 660, 1725, 1713, 462, 1745, 4035, 1693, 2642, 738, 1701, 1757, 918]
    ] (by decide +kernel)

private theorem block4037 {env : Nat → Bool}
    (prior : PrefixSat database env 4037) : PrefixSat database env 4045 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4023, 1673, 4030, 1717, 4034, 1705, 4036, 1661, 826, 1745, 672, 1665, 569, 1657, 488, 743, 1737],
      [3671, 4007, 4037, 1709, 748, 1717, 756, 1741, 4023, 1673, 478, 488, 1661, 1737, 376, 384, 743, 1669, 1693, 1705, 665, 1665, 2437, 1115, 2857, 1721, 1789, 1725, 903, 1192, 1761, 1781, 683, 1048, 1733],
      [4007, 3671, 569, 575, 1705, 1713, 653, 470, 1669, 1693, 3835, 68, 1701],
      [4023, 1673, 4037, 1709, 756, 1741, 4038, 1657, 4039, 1665, 376, 53, 1661],
      [3671, 384, 665, 1693],
      [3671, 1136, 1197, 1002, 1749, 1721, 1757, 292, 144, 1733],
      [4007, 4023, 1673, 4037, 1709, 756, 748, 1741, 1717, 4038, 1657, 4039, 1665, 4040, 1669, 653, 667, 1713, 1725, 4041, 1661, 4033, 1705, 462, 1745, 4042, 1801, 3816, 1238, 1737],
      [3671, 287, 1002, 1725, 1757, 462, 144, 1745, 1749, 1197, 848, 1721, 1657, 751]
    ] (by decide +kernel)

private theorem block4045 {env : Nat → Bool}
    (prior : PrefixSat database env 4045) : PrefixSat database env 4053 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 756, 1741, 4043, 1697, 974, 1785, 1457, 1861, 1223, 1801, 748, 1717, 4041, 1661, 908, 1701, 985, 1733, 4023, 1673, 4044, 1713, 365, 653, 465, 1729, 1657, 1693, 491, 2435, 852, 743, 1749, 1781, 1765, 1737, 348, 1253, 1797],
      [3671, 4007, 756, 1741, 4043, 1697, 974, 1785, 1457, 1861, 1223, 1801, 748, 1717, 4041, 1661, 908, 1701, 1438, 1817, 4023, 1673, 4045, 1705, 3967, 3874, 1713, 1693, 365, 653, 1729, 1657, 491, 852, 1749, 1765, 1512, 1508, 1833, 1849, 419],
      [3671, 4007, 748, 1717, 4041, 1661, 4046, 1669, 53, 1657, 756, 1741, 4043, 1697, 974, 1785, 1457, 1861, 1223, 1801, 908, 1701, 985, 1733, 4023, 1673, 3967, 1713, 365, 465, 1729, 1693, 852, 182, 1765, 1725, 1508, 650, 1849, 1753, 1083],
      [3671, 4007, 4043, 1697, 4023, 1673, 756, 748, 1741, 1717, 974, 985, 4041, 1785, 1733, 1661, 1457, 1861, 4046, 1669, 53, 1657, 4047, 1705, 751, 743, 1721, 1737, 2438, 1253, 1745, 1797, 1113, 1280, 1693],
      [4007, 3671, 4043, 1697, 4023, 1673, 4048, 1709, 265, 262, 1661, 1721, 376, 2961, 993, 982, 1669, 1737, 1765, 1753, 1340, 759, 395, 1833, 1657, 1705, 1079, 2512, 2536, 1785, 1733, 1745, 887, 974, 462, 817, 1825, 1741, 1725, 1781, 1249, 1264, 1757, 1841, 190, 1572, 1749],
      [4007, 3671, 4023, 1673, 4043, 1697, 4049, 1665, 569, 1657, 751, 1721, 262, 1709, 748, 1717, 743, 1737, 756, 1741, 1253, 1797, 3936, 1669, 1178, 1725, 1398, 1789, 985, 1733, 384, 1048, 1693, 1781, 470, 1351, 1713],
      [3671, 4007, 4049, 1665, 4043, 1697, 4023, 1673, 569, 1657, 751, 743, 1721, 1737, 262, 1709, 756, 748, 3936, 1741, 1717, 1669, 974, 1253, 1785, 1797, 1178, 1725, 1398, 1380, 1789, 1869, 4050, 1661, 908, 1701, 1529, 1298, 1765],
      [3671, 4007, 4049, 1665, 4023, 1673, 4051, 1705, 4043, 1697, 756, 1741, 974, 1785, 925, 1745, 748, 1717, 908, 3967, 1701, 1713, 470, 905, 361, 1693, 1753, 1729, 182, 1725, 1118, 1777, 597, 1801, 1295, 1238, 1737]
    ] (by decide +kernel)

private theorem block4053 {env : Nat → Bool}
    (prior : PrefixSat database env 4053) : PrefixSat database env 4061 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4051, 1705, 4043, 1697, 756, 1741, 985, 1733, 4052, 1661, 376, 1060, 1048, 1669, 1757, 1781, 1192, 1725, 989, 144, 1749],
      [3671, 4007, 4043, 1697, 4023, 1673, 4053, 1709, 265, 1661, 376, 1669, 262, 1721, 4051, 1705, 4049, 1665, 974, 985, 1785, 1733, 925, 1745, 817, 1781, 1249, 2435, 1757, 1729, 361, 34, 1713, 1737, 1002, 1238, 1801],
      [3671, 4007, 395, 1753, 905, 2350, 1713, 1657, 284, 991, 593, 185, 1701, 1717, 1761, 1729, 1248, 1049, 1777],
      [4007, 3671, 1116, 1129, 1785, 1773, 925, 1745, 817, 1781, 1249, 1757, 4055, 1737, 647, 1765, 1245, 1713, 575, 1002, 1657, 1801, 759, 1279, 1753, 1865, 1495],
      [3671, 4007, 4043, 1697, 4023, 1673, 4049, 1665, 4051, 1705, 4053, 1709, 265, 1661, 262, 1721, 376, 1669, 4056, 1733, 996, 1777, 4054, 1741, 647, 3387, 1765, 1713, 192, 470, 1749, 1693, 740, 582, 1717],
      [3671, 4007, 395, 1753, 905, 1713, 185, 1049, 1729],
      [4007, 3671, 4023, 1673, 4043, 1697, 4049, 1665, 4051, 1705, 4053, 1709, 265, 262, 1661, 1721, 376, 1669, 4056, 1733, 996, 1777, 4058, 1737, 3387, 4057, 1713, 1757, 915, 1249, 1745, 1781, 817],
      [3671, 68, 905, 1697, 1753, 464, 759, 1657]
    ] (by decide +kernel)

private theorem block4061 {env : Nat → Bool}
    (prior : PrefixSat database env 4061) : PrefixSat database env 4069 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 569, 743, 1657],
      [4007, 3671, 4061, 1705, 4059, 1677, 49, 1669, 470, 1693, 570, 576, 1701, 1717, 68, 905, 4060, 1697, 1753, 1721, 262, 990, 1709],
      [4007, 4061, 1705, 49, 1669, 262, 1709, 3968, 1717, 991, 459, 1757],
      [4007, 3671, 4062, 1713, 575, 1657, 4059, 1677, 49, 1669, 4063, 1697, 903, 1761, 1073, 1061, 1809, 1729, 968, 397, 1765, 1745, 843, 1693, 1126, 1709, 826, 156, 1661, 1701, 754, 1733, 253, 1757, 1200, 1345, 1813],
      [3671, 4007, 4059, 1677, 49, 1669, 4061, 1705, 4062, 1713, 575, 1657, 4064, 1721, 181, 759, 1697, 1753, 1189, 1175, 1769, 1809, 1073, 1761, 2509, 980, 141, 1709, 1717, 1745, 1115, 576, 1789, 1693, 999, 156, 1701],
      [3671, 4007, 4059, 1677, 49, 1669, 4065, 1737, 587, 1761, 980, 1717, 575, 1657, 2437, 751, 1697, 1705, 185, 4058, 1729, 1777, 996, 1248, 1733, 1701, 1129, 977, 1773],
      [3671, 4007, 4065, 1737, 4059, 1677, 49, 1669, 575, 587, 1657, 1761, 980, 1717, 576, 1693, 4066, 1721, 913, 1697, 262, 1709, 990, 979, 1753, 1765, 1074, 1062, 1813, 1725, 1235],
      [3671, 4007, 262, 1709, 990, 1753, 905, 1705, 569, 151, 1657, 1729, 834]
    ] (by decide +kernel)

private theorem block4069 {env : Nat → Bool}
    (prior : PrefixSat database env 4069) : PrefixSat database env 4077 :=
  Rup.checkBlock_sound prior
    [
      [4007, 49, 1669, 4068, 1697, 660, 913, 1657],
      [4007, 3671, 569, 2626, 1705, 1753, 395],
      [3671, 4069, 1721, 4070, 1657, 759, 751, 1753, 1705, 905],
      [4059, 1677, 4065, 1737, 4067, 1713, 470, 1693, 4071],
      [4007, 3671, 4072, 1665, 4059, 1677, 49, 1669, 273, 1657, 660, 1697, 365, 1729, 653, 1741, 570, 576, 1701, 1717, 914, 1661, 265, 1121, 1709, 1765, 491, 1749, 1410, 1392, 1837, 1821, 1433, 1259, 1761],
      [4007, 3671, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 660, 653, 1697, 1741, 365, 1729, 4073, 1693, 465, 1733, 77, 1725, 564, 3077, 1701, 1661, 2642, 469, 1717],
      [4007, 3671, 4074, 1713, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 3876, 469, 1741, 1661, 265, 3077, 1709, 1725, 491, 77, 290, 1749, 1733, 1701, 360],
      [4007, 3671, 4074, 1713, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 4075, 1717, 665, 1661, 265, 3077, 1709, 1725, 491, 73, 290, 1749, 1721, 1701, 644, 3875, 463, 1777, 1705, 1741, 996, 1067, 1055, 1733, 1785, 1753, 1103, 297, 1837, 1765, 1206, 1596, 1340, 1781, 1845, 1833, 348, 1628, 1797, 1869, 860, 1540, 1761, 1853, 1613, 218, 1861]
    ] (by decide +kernel)

private theorem block4077 {env : Nat → Bool}
    (prior : PrefixSat database env 4077) : PrefixSat database env 4085 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4076, 1729, 4074, 1713, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 665, 1661, 265, 3077, 1709, 1725, 73, 290, 1721, 1701, 3875, 463, 1705, 1741, 1067, 186, 1785, 1733, 642, 1757, 400, 1773, 890, 1404, 1813],
      [4007, 3671, 4074, 1713, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 4076, 1729, 4077, 1717, 3876, 469, 260, 1741, 1661, 1705, 3077, 837, 1725, 1701, 290],
      [4007, 3671, 4074, 1713, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 4078, 1697, 667, 1725, 564, 3077, 1701, 1661, 2642, 1717, 991, 904, 1757],
      [4007, 3671, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 4074, 1713, 4079, 1693, 570, 576, 1701, 1717, 290, 991, 980, 1725, 1757, 1761, 904, 593, 1244, 1259, 1661, 1785, 1777, 1821, 1227, 3338, 1845, 1709, 1367],
      [4007, 3671, 4080, 1737, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 570, 576, 4073, 1701, 1717, 1713, 991, 980, 464, 1757, 1761, 1697, 1244, 68, 667, 1777, 1705, 1725, 462, 1110, 1745, 1809, 2944],
      [4007, 4081, 1693, 4080, 1737, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 464, 1697, 660, 667, 1713, 1725, 991, 564, 3077, 1757, 1701, 1661, 904],
      [4007, 3671, 201, 197, 1793, 1753, 961, 557, 1749, 1729, 491],
      [3671, 1169, 889, 1833, 1817, 415]
    ] (by decide +kernel)

private theorem block4085 {env : Nat → Bool}
    (prior : PrefixSat database env 4085) : PrefixSat database env 4093 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 665, 1661, 3874, 754, 1705, 1733, 3816, 465, 1801, 1713, 1002, 73, 1757, 1721, 1197, 1745, 250, 1769, 1365, 1837, 1103, 1785, 4084, 1777, 201, 4083, 1793, 1761, 961, 729, 1749, 1729, 491],
      [3671, 729, 641, 1729, 1789, 491, 1439, 1749, 1813, 961, 1515, 1837, 1821, 1596, 212, 1845],
      [4007, 3671, 4082, 1717, 4080, 1737, 4072, 1665, 4059, 1677, 49, 1669, 273, 1657, 4081, 1693, 665, 1661, 3077, 1725, 667, 1697, 265, 1709, 4085, 1701, 819, 1773, 828, 1705, 3816, 1801, 686, 1745, 996, 1733, 1129, 1721, 553, 1769, 463, 1741, 465, 1713, 1002, 1757, 201, 1793, 805, 1829, 4086, 1761, 197, 1753, 1409, 557, 1833, 1729, 1512, 491, 1749],
      [4007, 3671, 4082, 1717, 4080, 1737, 4072, 1665, 4059, 1677, 49, 1669, 273, 1657, 4081, 1693, 665, 1661, 3077, 1725, 667, 1697, 265, 1709, 4085, 1701, 819, 1773, 828, 1705, 3816, 1801, 686, 1745, 996, 1733, 465, 1129, 1713, 1721, 1002, 463, 553, 1757, 1741, 1769, 4087, 1785, 642, 1103, 887, 1535, 1729, 1837, 1825, 1873, 491, 1206, 692, 870, 1749, 1781, 1797, 1765, 348],
      [4007, 3671, 4059, 1677, 49, 1669, 4072, 1665, 273, 1657, 4080, 1737, 4081, 1693, 4082, 1717, 665, 1661, 3077, 1725, 667, 1697, 265, 1709, 4085, 1701, 828, 819, 1705, 1773, 3816, 1801, 686, 1745, 4088, 1777, 889, 1817, 1311, 1753, 557, 1729, 491, 1545, 1749, 1833, 644, 1625, 1721, 1881, 2344],
      [3671, 4089, 1673, 4059, 1677, 273, 1657, 2715, 1721, 2770, 1737, 2734, 1733, 985, 996, 1741, 1777, 1183, 4008, 1745, 1701, 1237, 762, 1805, 1765, 1357],
      [3671, 4089, 1673, 4059, 1677, 273, 1657, 2715, 1721, 4090, 1661, 658, 469, 1693, 1717, 576],
      [4007, 3671, 4089, 1673, 4059, 1677, 4091, 1669, 162, 2834, 1661, 1701, 2771, 668, 661, 1657, 1729, 1709, 365, 988, 1713, 1745, 907, 1705, 71, 1717, 914, 904, 1741, 1757, 985, 1060, 1733]
    ] (by decide +kernel)

private theorem block4093 {env : Nat → Bool}
    (prior : PrefixSat database env 4093) : PrefixSat database env 4101 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4089, 1673, 4059, 1677, 2834, 1701, 661, 1709, 668, 1729, 162, 1661, 4092, 1665, 988, 3942, 1745, 1737, 361, 1713, 1049, 1777, 1130, 996, 1725, 1733, 35, 1048, 1741, 1781, 924],
      [4007, 3671, 4092, 1665, 4089, 1673, 4059, 1677, 2834, 1701, 661, 1709, 4093, 1657, 2770, 2715, 569, 575, 1737, 1721, 1705, 1713, 845, 979, 1773, 1765, 1245],
      [3671, 4007, 4094, 1669, 4092, 1665, 575, 1713, 653, 1741, 4089, 1673, 569, 1705, 2770, 1737, 763, 1769, 4059, 1677, 668, 2433, 1729, 1661, 978, 924, 1725, 1781, 1117],
      [4007, 3671, 4094, 1669, 4092, 1665, 4089, 1673, 4059, 1677, 2770, 2715, 569, 575, 1737, 1721, 1705, 1713, 763, 1769, 2440, 1745, 4095, 1701, 570, 564, 1693, 1725, 156, 1709, 990, 979, 3596, 1753, 1765, 1717, 1235, 1074, 1813],
      [3671, 4092, 1665, 4094, 1669, 4089, 1673, 4096, 1657, 60, 1661, 4059, 1677, 570, 1693, 156, 1709, 838, 829, 1745, 1733, 1126, 985, 996, 1252, 1761, 1741, 1777, 1793, 345, 1358, 1809],
      [3671, 4007, 4089, 1673, 4092, 1665, 4094, 1669, 4096, 1657, 60, 1661, 4097, 1701, 668, 661, 1729, 1709, 988, 829, 1745, 1733, 361, 996, 1713, 1777, 1049],
      [4007, 4089, 1673, 668, 1729, 977, 1773, 4059, 1677, 273, 1665, 661, 1709, 4098, 1697, 762, 1252, 754, 1765, 1793, 1693, 979, 576, 69, 1721, 1717, 1705, 673, 1316, 1749, 1837, 961],
      [4007, 4089, 1673, 668, 1729, 4098, 1697, 4059, 1677, 273, 977, 1665, 1773, 4099, 1733, 1129, 1721, 2892, 903, 1713, 1761, 1061]
    ] (by decide +kernel)

private theorem block4101 {env : Nat → Bool}
    (prior : PrefixSat database env 4101) : PrefixSat database env 4109 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4098, 1697, 4100, 1657, 667, 660, 4033, 1725, 1713, 1705, 575, 462, 1665],
      [4007, 3671, 667, 660, 1725, 1713, 575, 70, 1665, 1705, 462],
      [4007, 4089, 1673, 661, 1709, 4098, 1697, 4059, 1677, 4101, 1661, 4102, 1657, 273, 60, 1665],
      [3671, 4007, 4098, 1697, 4089, 1673, 668, 661, 1729, 1709, 4103, 1745, 988, 1657, 660, 1713, 575, 70, 1665, 1705, 917, 557, 1753],
      [3671, 4007, 387, 1705, 589, 292, 1769, 1733, 1303, 1116, 1785],
      [4007, 4098, 1697, 4089, 1673, 4059, 1677, 4104, 1701, 570, 564, 1693, 1725, 156, 667, 1709, 1657, 273, 1665, 60, 1661, 468, 1721, 4105, 1745, 1113, 1797, 1001, 1753, 1235, 1250, 1813, 1785, 1116, 1733, 1237, 1306, 1805, 1757, 1513, 598, 1829, 1781, 208, 2461, 1821, 1741, 888],
      [4007, 4059, 1677, 4106, 1669, 2834, 1701, 4089, 1673, 668, 1729, 977, 1773, 661, 1709, 4098, 1697, 162, 1661, 3064, 1717, 1237, 1252, 1805, 1793, 853, 1072, 1769, 1757, 244, 1542, 1781, 1845, 924, 1412, 1741],
      [4007, 4089, 1673, 4059, 1677, 4106, 1669, 2834, 1701, 661, 1709, 162, 1661, 4098, 1697, 3064, 1717, 4107, 1733, 1060, 1048, 1757, 1781, 981, 924, 1713, 1741, 70, 1705, 907, 827, 1665]
    ] (by decide +kernel)

private theorem block4109 {env : Nat → Bool}
    (prior : PrefixSat database env 4109) : PrefixSat database env 4117 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4108, 1657, 4089, 1673, 4059, 1677, 4106, 1669, 2834, 1701, 661, 1709, 668, 1729, 162, 1661, 4098, 1697, 1060, 1048, 1757, 1781, 904, 924, 1717, 1741, 981, 34, 1713, 1737, 70, 2668, 1705],
      [4007, 4089, 1673, 4059, 1677, 4106, 1669, 2834, 1701, 661, 1709, 162, 1661, 4098, 1697, 4109, 1733, 1237, 1252, 1805, 1793, 853, 1072, 1769, 1757, 244, 904, 1781, 1717, 1494, 981, 1861, 1713, 1567],
      [4007, 3671, 4089, 1673, 4059, 1677, 4106, 1669, 2834, 1701, 661, 1709, 4110, 1745, 856, 1817, 668, 1729, 162, 1661, 904, 1494, 1717, 1861, 679, 955, 1773],
      [3671, 4007, 575, 70, 1665, 1705, 917, 557, 1753],
      [4007, 3671, 4089, 1673, 4098, 1697, 4059, 1677, 4106, 1669, 2834, 1701, 668, 1729, 661, 1709, 4110, 1745, 988, 1657, 4112, 1713, 162, 1661, 569, 266, 1665, 1693, 672, 1717, 3995, 38, 1725],
      [3671, 4007, 4089, 1673, 4098, 1697, 4059, 1677, 4106, 1669, 2834, 1701, 668, 1729, 661, 1709, 4110, 1745, 988, 1657, 4112, 1713, 162, 1661, 4113, 1705, 68, 1693, 658, 1665, 979, 1765, 1245, 1260, 1773, 1825, 679, 1037, 1717, 1777, 38, 1130, 1725],
      [4007, 4059, 1677, 4089, 1673, 4098, 1697, 4106, 1669, 162, 2834, 1661, 1701, 661, 1709, 4110, 1745, 4114, 1721, 292, 1733, 1060, 1048, 1757, 1781, 4111],
      [3671, 4115, 1653, 904, 1494, 924, 1717, 1861, 1741, 679, 1773, 1538, 1789, 350, 1046, 1725, 1693, 182]
    ] (by decide +kernel)

private theorem block4117 {env : Nat → Bool}
    (prior : PrefixSat database env 4117) : PrefixSat database env 4125 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4115, 1653, 292, 1733, 1060, 1048, 1757, 1781, 4116, 1677, 281, 1665, 672, 1717, 833, 824, 1725, 1753, 467, 1705, 70, 395, 978, 989, 1713, 1737, 1769, 1749, 1348, 144, 252, 1801, 1741, 1761, 504],
      [3671, 4007, 4117, 1709, 4115, 1653, 281, 1665, 672, 993, 982, 1717, 1765, 1753, 833, 1725, 467, 1705, 395, 978, 1737, 1769, 640, 595, 1793],
      [4007, 3671, 4115, 1653, 914, 833, 1741, 1725, 148, 734, 362, 1733, 1773, 1693, 922],
      [4007, 3671, 4115, 1653, 49, 272, 1673, 1657, 999, 387, 1789, 1705, 1115, 836, 1737],
      [3671, 4007, 4115, 1653, 4117, 1709, 4118, 1677, 4119, 1717, 672, 1665, 4120, 1669, 59, 2522, 1657, 1725, 667],
      [4007, 3671, 4121, 1697, 4115, 1653, 672, 1665, 4120, 1669, 59, 1657, 2713, 569, 575, 1673, 1705, 1713, 915],
      [4122, 1717, 904, 4119, 1757, 1709, 1060, 295, 1733],
      [3671, 4007, 4115, 1653, 4121, 1697, 4123, 1677, 281, 1665, 672, 1717, 833, 824, 1725, 1753, 467, 1705, 395, 978, 989, 1737, 1769, 1749, 1125, 1112, 1757, 1801, 1234, 454, 1817, 1777, 601, 195, 597, 1793, 1761, 1729, 729]
    ] (by decide +kernel)

private theorem block4125 {env : Nat → Bool}
    (prior : PrefixSat database env 4125) : PrefixSat database env 4133 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4124, 1721, 4115, 1653, 658, 672, 1197, 1693, 1717, 1801, 477, 833, 824, 1673, 1725, 1753, 467, 1295, 1705, 1737, 68, 2499, 1697],
      [3671, 4007, 4115, 1653, 4125, 1665, 281, 1677, 4124, 1721, 824, 4119, 1753, 1709, 990],
      [3671, 4007, 4115, 1653, 4126, 1717, 679, 1773, 4125, 1665, 281, 1677, 4124, 1721, 990, 1709, 1302, 1781, 734, 1741, 294, 1729, 988, 1657, 272, 575, 1669, 1713, 2522, 915, 1725, 1673, 1117],
      [3671, 4007, 4126, 1717, 4125, 1665, 4115, 1653, 569, 1657, 999, 59, 1789, 1669, 1115, 836, 1737],
      [4007, 3671, 4128, 1705, 4127, 1753, 4126, 1717, 4115, 1653, 4125, 1665, 281, 1677, 4124, 1721, 272, 1657, 988, 999, 1729, 1789, 1115, 1737, 913, 1697, 650, 1725, 290, 1713, 834, 1445, 1693, 1813, 1235],
      [4007, 3671, 4115, 1653, 4125, 1665, 281, 1677, 4126, 1717, 679, 1773, 4128, 1705, 4127, 1753, 4129, 1669, 59, 2522, 1657, 1725, 575, 667, 842, 1713, 1697, 1761, 653, 915, 1741, 1673, 924, 2770, 1781, 1737, 1117, 1729, 1305, 77, 1793, 1733, 450],
      [3671, 4007, 4115, 1653, 281, 1677, 4130, 1745, 59, 2522, 1657, 1725, 569, 575, 667, 842, 1705, 1713, 1697, 1761, 653, 361, 1741, 1729, 924, 1289, 291, 1781, 1825, 1693, 1362, 2517, 1757, 1733, 550, 1048, 1709],
      [3671, 4007, 272, 1657, 281, 1677, 981, 834, 1757, 1693, 682, 1362, 1785, 1825, 816, 1383, 1289, 1749, 1857, 1697, 1058, 1493, 1741, 1777, 1358, 725, 1809]
    ] (by decide +kernel)

private theorem block4133 {env : Nat → Bool}
    (prior : PrefixSat database env 4133) : PrefixSat database env 4141 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 842, 1761, 272, 1657, 4132, 1713, 74, 290, 1721, 1737, 903, 1179, 1697, 1793, 1305],
      [3671, 4007, 281, 1677, 842, 1761, 4133, 1729, 1130, 1777, 353, 1049, 1713],
      [3671, 4007, 4115, 1653, 4130, 1745, 4131, 1669, 281, 1677, 49, 1673, 4134, 1725, 1128, 1115, 1769, 1789, 967, 978, 1813, 1705, 827, 457, 1741, 1765, 600],
      [3671, 4007, 4130, 1745, 4115, 1653, 281, 1677, 4131, 1669, 49, 272, 1673, 1657, 4134, 1725, 4135, 1737, 836, 1705, 387, 978, 989, 1721, 1769, 1749, 913, 771, 1697, 1801, 1112],
      [3671, 4007, 4115, 1653, 4136, 1665, 665, 1693, 477, 1673, 4130, 1745, 49, 1677, 3676, 578, 1697, 1725, 467, 912, 902, 3766, 1705, 1733, 1765, 1729, 2501, 365, 1737, 1713, 36, 71, 1721, 1709, 993],
      [3671, 4007, 4115, 1653, 2522, 912, 902, 1677, 1733, 1765, 3766, 588, 1729, 1741, 34],
      [4007, 4115, 1653, 826, 817, 1697, 1781, 262, 1302, 1721, 1773, 922, 1129, 1733],
      [3671, 4007, 4130, 1745, 4115, 1653, 4136, 1665, 665, 1693, 477, 1673, 4137, 1669, 4139, 1709, 182, 1725, 467, 4138, 1705, 1737, 68, 2501, 1697]
    ] (by decide +kernel)

private theorem block4141 {env : Nat → Bool}
    (prior : PrefixSat database env 4141) : PrefixSat database env 4149 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4115, 1653, 4140, 1717, 833, 1725, 4130, 1745, 68, 826, 1705, 1709, 462, 4102, 1665, 1657, 59],
      [3671, 4007, 4115, 1653, 4140, 1717, 833, 1725, 912, 1733, 4130, 1745, 1048, 1060, 1781, 1757, 904, 1249, 1677, 1721, 3766, 37, 1729],
      [4007, 3671, 4115, 1653, 4140, 1717, 833, 1725, 912, 902, 1733, 1765, 4141, 1697, 4142, 1709, 4119, 259, 1677, 1721, 281, 993, 1665],
      [4007, 3671, 4115, 1653, 4140, 1717, 824, 1753, 833, 1725, 4130, 1745, 4119, 817, 262, 1677, 1781, 1721, 281, 1131, 759, 1665, 1729, 1657, 993, 821, 1765],
      [4007, 3671, 4115, 1653, 4140, 1717, 824, 1753, 833, 1725, 759, 1657, 469, 1677, 281, 1665, 467, 1705, 989, 2499, 1749, 1737, 1125, 1311, 1757, 1817, 1234],
      [4007, 3671, 4115, 1653, 4140, 1717, 824, 1753, 4144, 1709, 4145, 1721, 658, 1665, 281, 990, 1677],
      [4007, 3671, 4115, 1653, 4140, 1717, 824, 1753, 4130, 1745, 4143, 1693, 4146, 1697, 826, 1709, 4102, 1657, 759, 59, 1721, 1665, 658],
      [3671, 4115, 1653, 477, 658, 1693]
    ] (by decide +kernel)

private theorem block4149 {env : Nat → Bool}
    (prior : PrefixSat database env 4149) : PrefixSat database env 4157 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4115, 1653, 4140, 1717, 824, 1753, 4148, 1665, 281, 1677, 990, 4119, 1709],
      [3671, 4140, 1717, 4130, 1745, 4115, 1653, 281, 59, 1677, 1657, 4119, 4102, 1709],
      [4007, 3671, 4147, 1673, 4149, 1721, 4115, 1653, 4140, 1717, 833, 1725, 4150, 1665, 467, 1705, 387, 181, 1657, 1713, 660],
      [4007, 3671, 4115, 1653, 4140, 1717, 833, 1725, 4147, 1673, 4149, 1721, 4151, 1697, 2713, 1657, 59, 387, 1665, 1705, 467],
      [4007, 3671, 4115, 1653, 4140, 1717, 833, 1725, 467, 1705, 989, 1749, 4152, 1669, 824, 1753, 2499, 1125, 1112, 1737, 1757, 1801, 904, 454, 1677, 1777, 572, 597, 1413, 1693, 1729, 1849, 902, 1226, 1765, 1789, 306],
      [572, 560, 1677, 1741, 914],
      [4152, 1669, 4140, 1717, 4115, 1653, 4119, 3779, 1709],
      [3671, 4115, 1653, 4140, 1717, 4152, 1669, 4154, 1693, 4155, 1677, 281, 1665, 4153, 3676, 1697]
    ] (by decide +kernel)

private theorem block4157 {env : Nat → Bool}
    (prior : PrefixSat database env 4157) : PrefixSat database env 4165 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4156, 1661, 4115, 1653, 281, 578, 572, 1665, 1725, 1693, 477, 3676, 912, 902, 2394, 1673, 1697, 1733, 1765, 1657, 1298, 1314, 650, 1789, 1829, 1753, 999, 1105, 759, 1745, 1777, 1721, 306, 553, 1801, 1769, 1348],
      [4007, 4115, 1653, 160, 1693, 49, 1673, 477, 1665, 912, 902, 1733, 1765, 829, 2734, 1709, 1721, 556, 673, 1757, 1749, 1312, 1392, 1821],
      [4007, 3671, 4115, 1653, 4156, 1661, 4157, 1677, 160, 1693, 49, 1673, 477, 1665, 272, 1657, 4158, 1725, 833, 1717, 4134, 182, 1745, 1709, 4120, 988, 1721, 1729, 259, 834, 1733, 1713, 487],
      [3671, 4007, 4159, 1697, 4115, 1653, 4156, 1661, 4157, 1677, 160, 1693, 49, 1673, 477, 1665, 272, 1657, 833, 842, 1717, 1761, 4134, 903, 1745, 1721, 4120],
      [4007, 3671, 4156, 1661, 4115, 1653, 4157, 1677, 49, 160, 1673, 1693, 477, 1665, 272, 1657, 4159, 1697, 68, 1705, 836, 1737, 4160, 1725, 912, 902, 1733, 1765, 1298, 1314, 843, 1347, 1789, 1829, 1729, 1805, 999, 36, 1745, 1721, 1513],
      [4007, 3671, 4156, 1661, 4115, 1653, 4161, 1669, 374, 1693, 912, 902, 3443, 1733, 1765, 1717, 1314, 824, 1829, 1753, 1170, 1773, 1129, 1721, 990, 37, 1709, 1729, 39, 843, 1713, 1657, 575],
      [3671, 4007, 4115, 1653, 842, 1761, 833, 1717, 667, 1122, 569, 575, 1697, 1745, 1705, 1713, 653, 361, 1741, 1729, 291],
      [3671, 4007, 4161, 1669, 4156, 1661, 4115, 1653, 374, 1693, 4162, 1725, 833, 1717, 182, 1709, 4163, 1657, 842, 1761, 903, 1697, 3796, 259, 1673, 1733, 922, 487, 1773, 1713, 977, 834, 1729]
    ] (by decide +kernel)

private theorem block4165 {env : Nat → Bool}
    (prior : PrefixSat database env 4165) : PrefixSat database env 4173 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4156, 1661, 4115, 1653, 4161, 1669, 374, 1693, 4162, 1725, 833, 1717, 182, 1709, 4163, 1657, 4164, 1721, 673, 1749, 825, 1713, 74, 1729, 977, 1773, 922, 1129, 1733],
      [4007, 3671, 4115, 1653, 4156, 1661, 4161, 1669, 374, 1693, 4165, 1665, 477, 1673, 2459, 1717, 3443, 1725, 842, 182, 1761, 1709, 265, 1697, 903, 2462, 1721],
      [4166, 1657, 4115, 1653, 4156, 1661, 4161, 1669, 374, 1693, 4165, 1665, 477, 1673, 3443, 1725, 182, 667, 1709, 1697, 265],
      [4007, 3671, 4161, 1669, 4156, 1661, 4115, 1653, 374, 1693, 4165, 1665, 477, 1673, 4166, 1657, 4167, 1717, 833, 824, 2707, 1725, 1753, 1785, 912, 902, 467, 1733, 1765, 1705, 1314, 68, 1829, 1697, 1170, 265, 464, 1773, 1709, 1737, 1129, 1079, 1721, 1833, 37, 1169, 1729, 1777, 491, 300, 1749, 1741, 146],
      [3671, 4007, 4115, 1653, 4168, 1677, 281, 1665, 477, 1673, 4156, 1661, 833, 824, 1725, 1753, 912, 902, 1257, 1733, 1765, 1813, 1298, 1314, 1789, 1829, 1170, 1105, 1773, 1777, 1604, 306, 1869, 1801, 1331],
      [4007, 3671, 4169, 1717, 4115, 1653, 4168, 1677, 281, 1665, 477, 1673, 4161, 1669, 4156, 1661, 902, 467, 1765, 1705, 588, 68, 1741, 1697, 265, 1709, 71, 1713, 653, 365, 1657, 1729, 491, 852, 1749, 1801, 1112],
      [3671, 4007, 4115, 1653, 4168, 1677, 281, 1665, 4161, 1669, 4156, 1661, 477, 1673, 4169, 1717, 4170, 1725, 182, 1709, 265, 1697, 667, 478, 1657],
      [4007, 4156, 1661, 4161, 1669, 4171, 1693, 746, 1725, 4168, 1677, 667, 478, 1657]
    ] (by decide +kernel)

private theorem block4173 {env : Nat → Bool}
    (prior : PrefixSat database env 4173) : PrefixSat database env 4181 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 759, 1721, 893, 644, 1801, 1777, 603, 1436, 1825],
      [3671, 4007, 4168, 1677, 4156, 1661, 4161, 1669, 4171, 1693, 746, 1725, 287, 1713, 4115, 1653, 281, 1665, 4172, 1697, 365, 1729, 584, 1749, 842, 1761, 833, 1717, 754, 1733, 460, 1753, 4173, 1657, 653, 1741, 2513, 294, 1705],
      [2593, 4174, 1673],
      [3671, 4115, 1653, 4156, 1661, 4161, 1669, 4168, 1677, 281, 1665, 4171, 1693, 754, 1733, 4172, 1697, 4175],
      [4007, 3671, 4176, 1701, 4115, 1653, 837, 1705, 467, 1725, 833, 1717, 918, 1757, 1188, 1174, 1765, 1813, 1121, 1404, 1713, 1773, 1247],
      [4007, 3671, 4176, 1701, 4115, 1653, 665, 658, 1717, 1721, 833, 824, 154, 1725, 1753, 1709, 467, 1705, 989, 395, 1749, 1737, 1125, 828, 1757, 1669, 459, 3472, 1677],
      [4176, 1701, 154, 1709, 3472, 160, 1677],
      [4007, 3671, 4176, 1701, 4115, 1653, 833, 824, 1725, 1753, 467, 1705, 4179, 1669, 837, 828, 1741, 1737, 463, 395, 1721]
    ] (by decide +kernel)

private theorem block4181 {env : Nat → Bool}
    (prior : PrefixSat database env 4181) : PrefixSat database env 4189 :=
  Rup.checkBlock_sound prior
    [
      [4178, 1661, 4180, 1717, 4176, 1701, 4115, 1653, 374, 1677, 908, 1741, 837, 4177, 1705, 1709, 43],
      [4007, 4176, 1701, 4115, 1653, 4178, 1661, 4181, 1669, 269, 160, 1657, 1677, 473],
      [4007, 4115, 1653, 269, 160, 1657, 1677, 478],
      [4007, 4182, 1697, 4176, 1701, 4115, 1653, 4180, 1717, 4183, 1669, 374, 1677, 473, 918, 1657, 1757, 667, 738, 1725],
      [4007, 3671, 4176, 1701, 4115, 1653, 4182, 1697, 4184, 1661, 665, 658, 1717, 1721, 833, 824, 1725, 1753, 467, 1705, 989, 181, 395, 1749, 1713, 1737, 255],
      [3671, 4007, 4185, 1693, 4176, 1701, 4115, 1653, 833, 1725, 467, 912, 1705, 1733, 989, 360, 1749],
      [4176, 1701, 4115, 1653, 912, 902, 1733, 1765, 1060, 1188, 1757],
      [3671, 4007, 4115, 1653, 842, 1761, 4176, 1701, 667, 1657, 1248, 903, 1777, 1721, 73, 1713, 834, 353, 1729]
    ] (by decide +kernel)

private theorem block4189 {env : Nat → Bool}
    (prior : PrefixSat database env 4189) : PrefixSat database env 4197 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4185, 1693, 4176, 1701, 3762, 1669, 4186, 1717, 672, 1745, 4115, 1653, 477, 1673, 4139, 1709, 4187, 1725, 388, 1677, 4188, 1697, 73, 1713, 2677, 365, 1657, 1729, 834],
      [3671, 4007, 4115, 1653, 4185, 1693, 477, 1673, 4176, 1701, 3762, 1669, 4186, 1717, 672, 1745, 4139, 1709, 4187, 1725, 842, 388, 1761, 1677, 4189, 1721, 458, 2460, 1741, 1733, 837, 588, 1705, 1765, 641, 1304, 1789],
      [4007, 3671, 4190, 1661, 4185, 1693, 4176, 1701, 4115, 1653, 463, 468, 1741, 1657, 396, 2394, 1757, 1669, 1188, 1174, 837, 1765, 1813, 1705, 1121, 1404, 1713, 1773, 1247],
      [3671, 4007, 4115, 1653, 842, 1761, 833, 1717, 4176, 1701, 908, 653, 1178, 1677, 1657, 1797, 1248, 1233, 1498, 1777, 1821, 1877, 1609],
      [4007, 3671, 4115, 1653, 833, 1717, 4191, 1721, 73, 1713, 4190, 1661, 4185, 1693, 4192, 1741, 1121, 588, 1765],
      [4007, 4190, 1661, 4115, 1653, 4185, 1693, 477, 1673, 4176, 1701, 52, 49, 1657, 1677, 473],
      [4007, 3671, 4194, 1669, 4190, 1661, 4115, 1653, 4185, 1693, 477, 1673, 4176, 1701, 4193, 1709, 265, 1697, 667, 1657, 468, 1721, 751, 1705, 837, 181, 1741, 1713, 4192],
      [3671, 4007, 4176, 1701, 4115, 1653, 4185, 1693, 4190, 1661, 4194, 1669, 4195, 1725, 467, 1705, 837, 828, 1741, 1737, 463, 1721, 395, 1753, 824, 1717, 3443, 908, 1677]
    ] (by decide +kernel)

private theorem block4197 {env : Nat → Bool}
    (prior : PrefixSat database env 4197) : PrefixSat database env 4205 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4196, 1665, 4176, 1701, 4115, 1653, 473, 278, 1657],
      [3671, 4007, 4115, 1653, 4197, 1677, 374, 1693, 4196, 1665, 4176, 1701, 912, 3443, 1733, 1717, 360, 824, 3356, 1749, 1753, 1709, 673, 990, 1721],
      [3671, 4007, 4115, 1653, 4198, 1725, 842, 1761, 833, 1717, 4197, 1677, 374, 1693, 4196, 1665, 4176, 1701, 468, 2754, 1657, 1709, 4163],
      [3671, 4007, 4115, 1653, 842, 1761, 833, 1717, 4196, 1665, 4176, 1701, 1248, 825, 1777, 1713, 74, 1049, 1729],
      [4007, 3671, 4196, 1665, 4176, 1701, 4115, 1653, 4197, 1677, 374, 1693, 4198, 1725, 4199, 1721, 673, 1749, 4200, 1657, 4163, 575, 1709, 1713, 2560, 4192, 1765, 1741, 1121],
      [4007, 3671, 4115, 1653, 4196, 1665, 4201, 1661, 59, 1657, 278, 1677, 575, 1713, 660, 1697, 469, 1717, 2522, 1725, 4176, 1701, 156, 4163, 1693],
      [3671, 4007, 4196, 1665, 4176, 1701, 4115, 1653, 4201, 1661, 59, 1657, 278, 575, 1677, 1713, 653, 660, 1741, 1697, 469, 1717, 2522, 1725, 4202, 1709, 2677, 186, 1721, 1733, 979, 1060, 1765, 1757, 1188],
      [4007, 4196, 1665, 4115, 1653, 4203, 1669, 272, 1657, 4176, 1701, 158, 1693, 3762, 1661, 468, 1721, 673, 1749, 4200, 1725, 912, 902, 1733, 1765, 2560, 1392, 1709, 1821, 556, 1312, 1757]
    ] (by decide +kernel)

private theorem block4205 {env : Nat → Bool}
    (prior : PrefixSat database env 4205) : PrefixSat database env 4213 :=
  Rup.checkBlock_sound prior
    [
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 1190, 1773, 546, 1286, 1797, 1837, 938],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 4205, 1749, 989, 1705, 43, 1697, 493, 1737, 1128, 1364, 1769, 1833, 1287],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 1318, 1249, 1845, 1697, 1542, 488, 1805, 1737, 1347],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 4206, 1757, 4207, 1781, 550, 1733, 1402, 1805, 1482, 1176, 1813, 1749, 967, 989, 1769, 1705, 1128, 43, 1737, 1697, 488],
      [3671, 4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 736, 892, 1733, 1805, 1402, 1781, 1302, 1773, 679, 1190, 1745, 1749, 457, 989, 1705],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 1302, 1318, 1773, 1845, 1190, 1542, 1749, 1757, 196],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 4210, 1781, 1402, 1733, 259, 550, 1697, 1757, 903, 493, 1488, 1468, 1761, 1737, 1837, 1861, 1619],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 4209, 1765, 4208, 1721, 4211, 1805, 1176, 1749, 989, 1705, 43, 1697, 488, 1347, 1737]
    ] (by decide +kernel)

private theorem block4213 {env : Nat → Bool}
    (prior : PrefixSat database env 4213) : PrefixSat database env 4221 :=
  Rup.checkBlock_sound prior
    [
      [4007, 4212, 1709, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 1202, 1188, 1821, 1757, 1233, 1060, 1072, 1761, 1733, 1805, 1139, 1126, 1176, 1813, 1745, 1749, 1550, 295, 1837, 1721, 124, 1519, 1829],
      [4007, 4115, 1653, 4203, 1669, 4204, 1677, 4176, 1701, 4196, 1665, 272, 1657, 473, 1661, 3762, 1693, 566, 1717, 4212, 1709, 4213, 1765, 892, 1805, 1072, 1757, 1174, 1813, 1139, 1761, 1248, 1233, 1777, 1821, 1141, 1406, 1769, 1749, 26, 1190, 1773],
      [4007, 3671, 4115, 1653, 4176, 1701, 4196, 1665, 4203, 1669, 272, 1657, 4204, 1677, 473, 1661, 3762, 1693, 566, 1717, 4214, 1725, 842, 1761, 1248, 1233, 1777, 1821, 1141, 1076, 1769, 1773, 26, 1765, 1202, 1709, 1337, 1354, 1845, 1793, 1265, 135, 1785],
      [4215, 1685],
      [4216, 930, 1337, 1653, 1777, 1286, 1263, 1837],
      [59, 1286, 1669, 1837, 1542, 938, 1757],
      [3671, 4007, 4216, 665, 1665, 1190, 1773, 1490, 1470, 1845, 1853, 4217, 1725, 2567, 546, 1677, 1797, 4218, 1653, 475, 1673, 654, 2581, 1737, 1669, 1253, 1210, 1741],
      [3671, 4216, 4007, 4219, 1749, 665, 1665, 475, 920, 1673, 1725, 654, 60, 989, 1737, 1669, 1705, 657, 1003, 1697, 1761, 923, 1233, 1777, 1821, 1403, 1385, 1448, 1809, 1849, 1825, 698, 341, 1793]
    ] (by decide +kernel)

private theorem block4221 {env : Nat → Bool}
    (prior : PrefixSat database env 4221) : PrefixSat database env 4229 :=
  Rup.checkBlock_sound prior
    [
      [4216, 1182, 1168, 1741, 1837, 358, 1488, 1757],
      [4216, 4007, 3671, 665, 1665, 4219, 1749, 4220, 1653, 750, 59, 766, 1677, 1669, 1781, 4221, 1725, 940, 842, 1845, 1761, 1337, 1248, 1777],
      [4007, 4216, 4222, 1693, 744, 752, 1733, 1725, 1402, 657, 1781, 1697, 402, 835, 853, 1749, 1673, 1769, 1003, 978, 1761, 1705, 1248, 1233, 903, 1777, 1821, 1721, 1361, 1303, 1753, 1785, 137],
      [4216, 4222, 1693, 4223, 1669, 174, 3299, 1677],
      [4216, 174, 3299, 1677],
      [3671, 4007, 4216, 4225, 1693, 750, 2522, 1653, 1725, 920],
      [4007, 3671, 4225, 1693, 665, 1665, 575, 1713, 4226, 1677, 61, 278, 1673, 1653, 470],
      [3671, 4216, 4007, 665, 266, 269, 1665, 1705, 1653, 575, 920, 1713, 1725, 1245, 989, 1773, 1749, 1190]
    ] (by decide +kernel)

private theorem block4229 {env : Nat → Bool}
    (prior : PrefixSat database env 4229) : PrefixSat database env 4237 :=
  Rup.checkBlock_sound prior
    [
      [4216, 1302, 1318, 1773, 1845, 1534, 1542, 1789, 1757, 198],
      [4224, 1657, 4227, 1669, 4228, 1693, 744, 752, 1733, 1725, 1402, 1420, 1781, 1877, 402, 1749, 4229, 1653, 380, 558, 1677],
      [3671, 4007, 4216, 67, 380, 1697, 1677, 657, 50, 1657, 1665, 569, 480, 1705],
      [4007, 3671, 4216, 4230, 1701, 930, 661, 1725, 1673, 4231, 1693, 665, 475, 1665],
      [3671, 4216, 4007, 4230, 1701, 4232, 1653, 750, 1677, 578, 281, 572, 1725, 1665, 1693, 993, 672, 67, 1721, 1745, 1697, 256, 657, 1733, 1657, 1402, 1781, 1302, 1318, 1773, 1845, 932, 1542, 1813, 1757, 967, 1109, 1769, 1761, 85],
      [4216, 4007, 3671, 4230, 1701, 4233, 1669, 4225, 386, 1693, 1653, 665, 661, 1665, 1673, 475],
      [3671, 4216, 4225, 4226, 4227, 1693, 1677, 1657, 665, 172, 1665, 1653, 60, 475, 1673],
      [3671, 4007, 4216, 4235, 1669, 4234, 1805, 665, 4228, 1176, 920, 1665, 1657, 1749, 1725, 475, 657, 989, 1673, 1697, 1705, 654, 1123, 1737, 1757, 488, 1677, 362, 1741, 194, 192, 1773, 1733, 900]
    ] (by decide +kernel)

private theorem block4237 {env : Nat → Bool}
    (prior : PrefixSat database env 4237) : PrefixSat database env 4245 :=
  Rup.checkBlock_sound prior
    [
      [4216, 380, 1677, 744, 752, 1733, 1725, 558, 1749, 1294, 402, 1741, 1781, 1182],
      [4216, 480, 1705, 836, 4061, 1737],
      [4007, 4235, 1669, 4234, 1805, 4236, 1693, 380, 1677, 4237, 1701, 661, 1673, 4238, 50, 1665],
      [3671, 4216, 4239, 1653, 4234, 1805, 4235, 1669, 750, 1677, 578, 1725, 572, 1693, 67, 1697, 281, 1665, 993, 1721, 672, 1745, 256, 1733, 1482, 1813, 1302, 1773, 1394, 1741, 1196, 594, 934, 1797, 1789, 1821, 128],
      [3671, 4007, 4216, 4239, 1653, 750, 1677, 4235, 1669, 4234, 1805, 578, 281, 572, 1725, 1665, 1693, 993, 672, 67, 1721, 1745, 1697, 256, 1733, 1482, 1813, 967, 1769, 4240, 1781, 1525, 1384, 1853],
      [4216, 4007, 1182, 1384, 1741, 1853, 1554, 1525, 1797, 1697, 1253, 1347, 1737],
      [4007, 4216, 4241, 1701, 4239, 1653, 750, 1677, 4235, 1669, 4234, 1805, 744, 752, 1733, 1725, 1482, 1813, 967, 1769, 4242, 1781, 1302, 1318, 1606, 1773, 1845, 1877, 1534, 1789, 594, 198, 1741, 1757, 1634, 1160, 1869],
      [4216, 3671, 4007, 4234, 1805, 4235, 1669, 4239, 1653, 750, 1677, 4241, 1701, 4243, 1693, 269, 1176, 1657, 1749, 766, 1781, 4221, 1725, 842, 1761, 1248, 1233, 1777, 1821, 1337, 1076, 1845, 1773, 1490]
    ] (by decide +kernel)

private theorem block4245 {env : Nat → Bool}
    (prior : PrefixSat database env 4245) : PrefixSat database env 4253 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 842, 578, 1761, 1701, 752, 1693, 269, 1176, 1657, 1749, 1233, 1406, 1821],
      [3671, 4216, 4007, 4244, 1765, 4245, 1653, 647, 380, 1737, 1693, 665, 1176, 910, 1665, 1749, 1733, 485, 394, 1705, 1701, 266, 43, 1657, 1697, 488],
      [4216, 1176, 910, 1749, 1733, 188, 1294, 1741],
      [4007, 4216, 4246, 1677, 750, 1653, 4247, 1693, 752, 1701, 661, 1673, 50, 4238, 1665],
      [4007, 661, 4231, 1673],
      [3671, 4007, 4216, 4244, 1765, 750, 1653, 647, 1737, 4248, 1725, 4249, 1701, 736, 558, 1733, 1749, 1294, 1741, 1182, 79, 1068, 1781, 1745, 1789, 774, 973, 1241, 1813, 1657, 1729, 967, 2651, 1769],
      [3671, 4007, 4216, 4248, 1725, 4244, 1765, 750, 1653, 4250, 1693, 665, 1176, 362, 1665, 1749, 1741, 475, 989, 1182, 1196, 1673, 1705, 1781, 1797, 661, 1606, 1380, 1701, 1877, 1869, 43, 1648, 1697, 1757, 1123],
      [3671, 4007, 4216, 4251, 1677, 4248, 1725, 4244, 1765, 665, 1176, 1665, 1749, 1388, 989, 1837, 1705, 1550, 1813, 774, 1781, 4221, 1182, 1701, 1741, 827]
    ] (by decide +kernel)

private theorem block4253 {env : Nat → Bool}
    (prior : PrefixSat database env 4253) : PrefixSat database env 4261 :=
  Rup.checkBlock_sound prior
    [
      [4216, 3671, 4007, 672, 1745, 989, 766, 1705, 1781, 1067, 2436, 1737, 1673, 2690],
      [4216, 3671, 4248, 1725, 4252, 1693, 67, 1697, 657, 1657, 4251, 1677, 380, 1653, 281, 1665, 2436, 643, 1673, 1753, 482, 1257, 1713, 1813, 992, 1109, 1761],
      [4007, 3671, 672, 1745, 2770, 1737, 2501, 2772, 1705],
      [3671, 4216, 4007, 4251, 1677, 4252, 1693, 380, 1653, 4248, 1725, 4244, 1765, 281, 67, 1665, 1697, 672, 657, 1745, 1657, 447, 1785, 4253, 1749, 4254, 1781, 1302, 1606, 1773, 1877, 4255, 1673, 1131, 1729, 365, 1713, 1397, 1247, 1801, 1705, 1512, 978, 1125, 1833, 1769, 1757, 415, 1219, 1817],
      [3671, 4216, 4007, 4244, 1765, 2436, 835, 1781, 1697, 766, 1302, 1131, 1749, 1773, 1729, 649, 365, 1757, 1713, 1125, 1247, 1705],
      [4007, 4216, 4248, 1725, 4251, 1677, 4252, 1693, 380, 1653, 4244, 1765, 4256, 1701, 736, 1733, 1482, 1813, 967, 1769, 4257, 1673, 482, 1713, 981, 992, 1581, 1757, 1761, 1861, 1109, 1468, 1657, 1781, 657, 766, 1697, 1749, 488, 252, 1737],
      [4007, 4216, 4244, 1765, 4248, 1725, 4251, 1677, 4252, 1693, 380, 1653, 4256, 1701, 736, 1733, 1482, 1813, 967, 1769, 4258, 1665, 272, 1657, 657, 1697, 488, 835, 1737, 1673, 1330, 487, 1873, 1713, 1154, 992, 1821, 1761, 1233],
      [3671, 4216, 4007, 4259, 1805, 4244, 1765, 750, 272, 1677, 1657, 281, 657, 1701, 1697, 736, 488, 1733, 1737, 1402, 835, 853, 1781, 1673, 1769, 766, 1302, 1003, 978, 1749, 1773, 1761, 1705, 252, 1247, 1713]
    ] (by decide +kernel)

private theorem block4261 {env : Nat → Bool}
    (prior : PrefixSat database env 4261) : PrefixSat database env 4269 :=
  Rup.checkBlock_sound prior
    [
      [4216, 1339, 26, 1837, 1773, 416, 1534, 1789],
      [4216, 3671, 4007, 4244, 1765, 4260, 1653, 647, 1737, 4259, 1805, 661, 1003, 1701, 1761, 736, 1733, 1420, 1877, 1158, 1821, 1007, 1777, 4261, 1769, 853, 1697, 657, 1657, 569, 763, 1705],
      [4216, 4007, 3671, 4260, 1653, 4262, 1673, 475, 4238, 480, 1693, 1701, 1705, 380, 569, 1677, 1657, 2832, 657, 1697],
      [3671, 4007, 4244, 1765, 736, 1733, 4263, 1665, 665, 1693, 50, 1677, 380, 4257, 1653],
      [3671, 4007, 4264, 1673, 4259, 1805, 4244, 1765, 736, 1733, 1420, 1877, 1402, 1781, 4263, 1665, 665, 1693, 1302, 1318, 1773, 1845, 932, 1542, 1813, 1757, 967, 1501, 1769, 1793, 307],
      [4007, 4216, 3671, 4263, 1665, 672, 1745, 665, 1693, 4259, 1805, 4244, 1765, 736, 1733, 1402, 1781, 4264, 1673, 4265, 1653, 380, 1677, 558, 1749, 989, 774, 1705, 1813, 907, 1345, 1713, 1757, 981],
      [3671, 4216, 4007, 4259, 1805, 4244, 1765, 4263, 1665, 665, 1693, 4266, 1701, 67, 4249, 1697, 1653, 657, 750, 1657, 1677, 4255, 1673, 2436, 1781, 766, 1302, 1318, 1131, 1749, 1773, 1845, 1729, 1542, 365, 1757, 1713, 1125, 1247, 1705],
      [4216, 750, 578, 1677]
    ] (by decide +kernel)

private theorem block4269 {env : Nat → Bool}
    (prior : PrefixSat database env 4269) : PrefixSat database env 4277 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4267, 1725, 4268, 1653, 661, 1673, 4238, 1665, 665, 50, 1693, 1677, 380],
      [3671, 4216, 4244, 1765, 4259, 1805, 4267, 1725, 4269, 1701, 736, 752, 1288, 1733, 1693, 1829, 1402, 1420, 665, 1204, 1781, 1877, 1665, 1773, 1302, 1626, 1653, 1837, 485, 1339, 1705, 1769, 43, 853, 1697],
      [3671, 4007, 4216, 665, 1665, 475, 1673, 60, 61, 1657, 1677, 569, 2522, 1705, 1725, 485],
      [4216, 4225, 1693, 4271, 1653, 750, 172, 1677],
      [4270, 1669, 4272],
      [4216, 3671, 4007, 4273, 1717, 833, 1725, 172, 1677, 742, 1741, 914, 1701, 150, 1733, 59, 1657, 569, 575, 469, 1705, 1713, 1697, 989, 978, 835, 1749, 1769, 1673, 255, 763, 1737],
      [3671, 4007, 4216, 4273, 1717, 172, 833, 824, 1677, 1725, 1753, 742, 1741, 914, 1701, 150, 152, 1733, 1693, 4274, 1665, 3188, 1257, 1705, 1813, 41, 967, 1713, 1769, 482, 678, 1673, 1657, 835, 469, 1697],
      [4216, 3671, 4275, 1653, 4273, 1717, 564, 1701, 914, 67, 1741, 1693, 362]
    ] (by decide +kernel)

private theorem block4277 {env : Nat → Bool}
    (prior : PrefixSat database env 4277) : PrefixSat database env 4285 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4216, 661, 67, 1673, 1693, 835, 910, 1733],
      [3671, 4216, 4007, 4275, 1653, 4273, 1717, 273, 1657, 469, 1697, 4276, 1725, 4277, 1701, 570, 1693, 658, 920, 910, 1721, 1765, 1733, 3956, 647, 1673, 1737, 4014],
      [4007, 4216, 3671, 4278, 1665, 4275, 1653, 4273, 1717, 485, 1705, 569, 1657, 60, 1673, 475, 4061, 751, 1693, 1737, 1721, 570, 40, 1701, 1713, 290],
      [3671, 4275, 1653, 4273, 1717, 4279, 1725, 564, 4276, 1701, 1697, 914, 1741, 985, 148, 1733],
      [3671, 4007, 4216, 4280, 1677, 174, 1693, 4275, 1653, 661, 1673, 475, 1665, 658, 1721, 993, 982, 1765, 1753, 1172, 1821, 1361, 1406, 1749],
      [4007, 4216, 4273, 1717, 4275, 1653, 4280, 1677, 174, 1693, 4281, 1701, 152, 1725, 920, 910, 1765, 1733, 647, 1304, 1737, 1789, 548, 1741, 77, 1729, 260, 1705, 837, 485, 1665],
      [4216, 4007, 3671, 4282, 1669, 4273, 1717, 263, 152, 1705, 1725, 485, 920, 2419, 1665, 1765, 1677, 50, 658, 647, 1673, 1721, 1737, 391],
      [4007, 3671, 4216, 4273, 1717, 4282, 1669, 4283, 1693, 752, 1725, 380, 1677, 558, 1749, 989, 1705, 41, 1713, 744, 1733, 50, 1673, 654, 907, 1737, 1745, 1120, 2668, 79, 1769, 1657, 1741, 657, 1294, 1697, 1805, 853]
    ] (by decide +kernel)

private theorem block4285 {env : Nat → Bool}
    (prior : PrefixSat database env 4285) : PrefixSat database env 4293 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4216, 4007, 4282, 1669, 4273, 1717, 4283, 1693, 752, 380, 744, 1725, 1677, 1733, 558, 1749, 989, 1705, 41, 1713, 4284, 1665, 569, 1657, 657, 671, 1697, 1741, 835, 818, 1673, 1777, 654, 923, 1737],
      [3671, 4216, 4007, 4282, 1669, 4273, 1717, 4285, 1701, 661, 1673, 4238, 1665, 50, 1677, 380, 1693, 263, 658, 2419, 1705, 1721, 1725, 978, 982, 2961, 1769, 1753, 1737, 399],
      [4216, 3671, 4007, 4273, 1717, 4286, 1653, 824, 1753, 833, 1725, 4282, 1669, 4154, 1693, 67, 1697, 657, 1657, 272, 1665, 2707, 1257, 1785, 1813, 967, 1109, 1769, 1761, 1244, 197, 1777],
      [4216, 4007, 3671, 4273, 1717, 4286, 1653, 833, 1725, 824, 1753, 4287, 1701, 152, 1693, 1257, 1813, 967, 1769, 2707, 1785, 4282, 1669, 657, 1657, 469, 1109, 1677, 1761, 1040, 197, 1765, 1777, 84, 1757, 1434, 454, 1833, 1737, 1079],
      [4007, 3671, 4273, 1717, 4286, 1653, 833, 1725, 4287, 1701, 150, 1733, 152, 1693, 4288, 1697, 835, 1673, 482, 1713, 41, 39, 1705, 1721, 989, 391, 1749, 1737, 255],
      [3671, 4216, 4007, 4273, 1717, 4282, 1669, 4286, 1653, 833, 1725, 4287, 1701, 152, 150, 1693, 1733, 4289, 1665, 272, 1657, 657, 1697, 835, 1673, 487, 1713, 41, 39, 1705, 1721, 387],
      [4216, 4007, 3671, 4290, 1661, 1361, 1344, 1821, 1817, 888, 775, 1741, 1785, 1446],
      [4216, 3671, 4007, 4290, 1661, 67, 1701, 150, 1733, 1066, 1054, 1781, 1757, 1243, 1721, 673, 1749, 4291, 1753, 824, 1653, 558, 1056, 1677, 1741, 898]
    ] (by decide +kernel)

private theorem block4293 {env : Nat → Bool}
    (prior : PrefixSat database env 4293) : PrefixSat database env 4301 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4007, 3671, 4290, 1661, 1066, 1781, 673, 1749, 4291, 1753, 824, 1653, 1056, 985, 1741],
      [4007, 3671, 4292, 1697, 4290, 1661, 150, 1733, 4293, 1721, 468, 39, 1657, 1713, 575],
      [4007, 4216, 3671, 4294, 1701, 4292, 1697, 4290, 1661, 575, 1657, 657, 1669, 382, 1653, 661, 1673, 480, 980, 1705, 1761, 4061, 587, 1737],
      [4216, 657, 825, 1669, 1677, 3253],
      [4007, 4216, 3671, 4290, 1661, 4292, 1697, 4294, 1701, 4295, 1713, 39, 1721, 673, 1749, 4296, 1657, 569, 2679, 4070, 1705, 1673, 1737, 480, 464, 1653, 1677, 278],
      [4216, 3671, 4007, 4290, 1661, 4297, 1693, 152, 366, 1701, 1677, 2573, 281, 1669, 1653, 661, 4238, 1673],
      [4216, 3671, 4007, 4290, 1661, 2573, 281, 1669, 1653, 661, 4238, 1673],
      [4216, 4007, 3671, 4298, 1717, 4290, 1661, 366, 1677, 4299, 1701, 2479, 473, 1757, 1657, 738, 1054, 575, 278, 1669, 1733, 1713, 1653, 981, 465, 1673]
    ] (by decide +kernel)

private theorem block4301 {env : Nat → Bool}
    (prior : PrefixSat database env 4301) : PrefixSat database env 4309 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 473, 908, 1657, 1741, 569, 278, 1705, 1653, 291, 1068, 1056, 582, 1729, 1789, 1749, 1669, 1241],
      [4216, 4007, 3671, 4300, 1693, 4298, 1717, 4290, 1661, 4301, 1677, 3299, 750, 1669, 1653, 558, 1749, 673, 1721, 468, 463, 1657, 1741, 569, 1068, 1705, 1789, 291, 1241, 1729],
      [4216, 4007, 4302, 1701, 4300, 1693, 4298, 1717, 3299, 750, 1669, 1653, 4238, 661, 1673],
      [4007, 4216, 3671, 4300, 1693, 4302, 1701, 4303, 1677, 281, 176, 1653, 1669, 661, 4238, 1673],
      [3671, 4216, 4007, 281, 176, 1653, 1669, 661, 4238, 1673],
      [4007, 4216, 3671, 4305, 1677, 4304, 1725, 661, 485, 1673, 1705, 4238, 4061, 569, 1669, 1737, 1657, 3299, 290, 751, 1717, 1713, 1721, 40],
      [4007, 3671, 4216, 4304, 1725, 4305, 1677, 4306, 1653, 833, 750, 1717],
      [4007, 3671, 4216, 833, 750, 1717]
    ] (by decide +kernel)

private theorem block4309 {env : Nat → Bool}
    (prior : PrefixSat database env 4309) : PrefixSat database env 4317 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4216, 4007, 4307, 1701, 4304, 1725, 4290, 1661, 4308, 1653, 485, 570, 1705, 1669, 569, 1657, 468, 1721, 673, 751, 1749, 1673, 1056, 825, 654, 1741, 1713, 1737, 818, 664, 1777, 1697, 923],
      [3671, 4007, 4216, 4304, 1725, 4290, 1661, 4307, 1701, 4309, 1677, 4301, 473, 1717, 1657, 833, 569, 1653, 1705, 485],
      [4007, 3671, 4216, 4310, 1693, 4304, 1725, 4290, 1661, 4299, 1701, 473, 1657, 569, 278, 1705, 1653, 485],
      [3671, 4216, 4007, 4290, 1661, 4304, 1725, 4310, 1693, 4311, 1677, 4308, 1653, 485, 920, 910, 475, 1705, 1765, 1733, 1673, 569, 647, 1066, 661, 1657, 1737, 1781, 1701, 468, 1117, 1721, 1729, 76],
      [3671, 4216, 4007, 4312, 1665, 4290, 1661, 273, 1669, 51, 1673, 654, 1737, 661, 1701, 468, 1721, 391, 1705, 3976, 263, 1717],
      [4007, 3671, 4216, 4290, 1661, 468, 1721, 391, 1705, 4312, 1665, 41, 1120, 1713, 1769, 664, 907, 1697, 1745, 589],
      [3671, 4216, 4007, 391, 1705, 664, 917, 74, 1697, 1753, 1729, 923, 551, 1777],
      [4007, 3671, 4312, 1665, 4290, 1661, 273, 1669, 51, 1673, 661, 654, 1701, 1737, 468, 1721, 4313, 1693, 4314, 1717, 4315, 1713, 834, 825, 981, 992, 1729, 1749, 1757, 1761, 1241, 1233, 1789, 1821, 776]
    ] (by decide +kernel)

private theorem block4317 {env : Nat → Bool}
    (prior : PrefixSat database env 4317) : PrefixSat database env 4325 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4290, 1661, 3299, 1693, 3976, 2573, 1701],
      [4216, 4007, 3671, 4312, 1665, 4290, 1661, 53, 1669, 4317, 1717, 2573, 1693, 67, 1697, 464, 1737, 1120, 1769, 3867, 1733, 1365, 1348, 1837, 1801, 1103, 1229, 1785, 1777, 1067, 3868, 1705],
      [4216, 4007, 4312, 1665, 4290, 1661, 4316, 1657, 53, 1669, 4317, 1717, 4318, 1701, 570, 1693, 920, 910, 1765, 1733, 647, 1737, 3895, 1741, 837, 77, 1705, 1729, 260],
      [4319, 1725, 4312, 1665, 273, 564, 1657, 1701, 4318],
      [4216, 1310, 809, 1813],
      [4007, 4216, 3671, 4312, 1665, 4290, 1661, 4319, 1725, 366, 1693, 4320, 1669, 53, 51, 1657, 1673, 657, 661, 654, 1697, 1701, 1737, 913, 923, 558, 1721, 1777, 1749, 391, 1705, 4321, 1741, 671, 1068, 1713, 1789, 834, 1241, 1729],
      [4216, 370, 750, 742, 378, 4308, 1693, 1717, 1741, 1669, 1725, 1182, 1196, 1781, 1797, 1066, 1733, 150, 1296, 1280, 1701, 1757, 1861, 1494],
      [4290, 1661, 4322, 1653, 4323]
    ] (by decide +kernel)

private theorem block4325 {env : Nat → Bool}
    (prior : PrefixSat database env 4325) : PrefixSat database env 4333 :=
  Rup.checkBlock_sound prior
    [
      [4216, 3671, 4324, 1677, 4312, 1665, 4290, 1661, 578, 572, 1725, 1693, 1182, 1196, 67, 1781, 1797, 1697, 1066, 971, 657, 1733, 1753, 1657, 1296, 1257, 52, 1757, 1813, 1673, 1042, 1109, 482, 2713, 1805, 1761, 1713, 1721, 1003, 39, 1717],
      [4007, 4312, 1665, 4290, 1661, 4324, 1677, 473, 1657, 52, 1673, 918, 981, 1757],
      [4007, 3671, 4324, 1677, 4312, 1665, 4290, 1661, 4325, 1701, 473, 1657, 269, 52, 1693, 1673, 482, 1713, 1121, 1765, 993, 1721, 4326, 1717, 833, 39, 1725],
      [4007, 3671, 4216, 4324, 1677, 4290, 1661, 908, 898, 1717, 1781, 833, 1066, 1725, 1733, 150],
      [4216, 3671, 4007, 4324, 1677, 4312, 1665, 4290, 1661, 4327, 1741, 4328, 1701, 578, 572, 1725, 1693, 67, 1697, 657, 1657, 52, 1673, 482, 2715, 2770, 1713, 1721, 1737, 365, 39, 1253, 1729, 1717, 1797, 1424, 992, 971, 1873, 1761, 1753, 1272, 1109, 1813],
      [4007, 4216, 4290, 1661, 4329, 1669, 382, 1701, 4324, 1677, 918, 1757, 473, 1657, 4312, 1665, 2434, 649, 1729],
      [4007, 3671, 4216, 4330, 1673, 4312, 1665, 4290, 1661, 4329, 1669, 382, 1701, 4328, 1741, 837, 1705, 4324, 1677, 473, 1657, 557, 1753, 917, 1713, 1121, 2451, 1765, 1693, 588],
      [4216, 4007, 4312, 1665, 4290, 1661, 4329, 1669, 382, 1701, 4328, 1741, 837, 1705, 4324, 1677, 473, 1657, 918, 1757, 1042, 1805, 4330, 1673, 4331, 1729, 984, 995, 1745, 1773, 819, 1302, 1737, 1781, 4014, 1428, 1721, 1857, 1443, 1268, 1797]
    ] (by decide +kernel)

private theorem block4333 {env : Nat → Bool}
    (prior : PrefixSat database env 4333) : PrefixSat database env 4341 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4216, 4312, 1665, 4290, 1661, 4329, 1669, 382, 1701, 4328, 1741, 837, 1705, 4332, 1717, 833, 824, 41, 1725, 1753, 1713, 150, 917, 1733, 1673, 1054, 991, 1757],
      [4007, 4216, 4312, 1665, 4290, 1661, 4324, 1677, 3253, 1701, 4333, 1653, 473, 1657, 3275, 1693, 1054, 1042, 1733, 1805, 150, 1198, 1725, 1749, 930, 356, 1765],
      [4216, 4007, 4290, 1661, 4324, 1677, 3253, 1701, 4312, 1665, 3260, 41, 1721, 1705, 463, 837, 1741],
      [4007, 4216, 3671, 4333, 1653, 4324, 1677, 4312, 1665, 4290, 1661, 3253, 1701, 473, 1657, 4334, 1757, 4335, 1713, 991, 1673, 654, 1737, 1120, 2668, 1769, 1705, 763],
      [4007, 4216, 4333, 1653, 4324, 1677, 4312, 1665, 4290, 1661, 4336, 1669, 53, 1657, 478, 1697, 657, 664, 1725, 1713, 1052, 1064, 1765, 1773, 993, 1245, 1721, 1705, 40],
      [3671, 4216, 4007, 4290, 1661, 4324, 1677, 4312, 1665, 4333, 1653, 53, 1657, 478, 1697, 664, 1713, 365, 1729, 657, 1725, 2468, 1693, 4337, 1717, 930, 852, 1805, 1801, 1042, 1238, 1757, 1741, 928, 297, 1797, 1753, 971],
      [4007, 3671, 4216, 4333, 1653, 4290, 1661, 4324, 1677, 4312, 1665, 53, 1657, 478, 1697, 657, 1725, 664, 1713, 2468, 1693, 473, 1701, 1172, 1186, 1121, 1821, 1757, 1741, 1076, 1592, 1042, 1773, 1861, 1805, 140, 1212, 1749],
      [4007, 4216, 3671, 4337, 1717, 4333, 1653, 4324, 1677, 4312, 1665, 4290, 1661, 53, 1657, 478, 2585, 1697, 1673, 657, 664, 1725, 1713, 2468, 365, 1693, 1729, 4339, 1765, 930, 852, 4338, 1805, 1801, 1737, 1042, 1295, 1757, 1753, 928, 971, 1797]
    ] (by decide +kernel)

private theorem block4341 {env : Nat → Bool}
    (prior : PrefixSat database env 4341) : PrefixSat database env 4349 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4290, 1661, 4324, 1677, 4333, 1653, 4337, 1717, 4340, 1669, 3253, 1701, 908, 918, 1741, 1757, 582, 1693, 2474, 738, 1725],
      [4341, 1709],
      [4216, 3253, 1701, 908, 582, 1741],
      [4007, 4216, 4342, 3671, 1056, 1741, 463, 144, 1721, 1733, 289, 985, 1697],
      [4007, 4216, 4342, 3671, 3253, 1701, 738, 1693, 4343, 1717, 4344, 1749, 1198, 1184, 1805, 1773, 764, 1300, 1741, 1781, 463, 1396, 1721, 1733, 289, 985, 1697],
      [4216, 4342, 918, 1717, 898, 1781, 592, 1733, 146, 1396, 1749, 1805, 1198],
      [4342, 918, 1717, 4346, 1741, 764, 1056, 1773, 1749, 1184],
      [4342, 4216, 764, 1773, 1386, 1490, 1845]
    ] (by decide +kernel)

private theorem block4349 {env : Nat → Bool}
    (prior : PrefixSat database env 4349) : PrefixSat database env 4357 :=
  Rup.checkBlock_sound prior
    [
      [4342, 4007, 4216, 3253, 1701, 4345, 1757, 4347, 1693, 898, 463, 1781, 1721, 592, 1733, 1129, 900, 1773],
      [4216, 4007, 3671, 3253, 1701, 473, 1657, 4345, 1757, 918, 1717, 4347, 1693, 4349, 1741, 4348, 1765, 3273, 1121, 1665, 1713, 575],
      [4342, 4007, 3671, 4216, 4350, 1725, 3253, 1701, 473, 1657, 392, 1693, 920, 910, 1765, 1733, 1121, 186, 1713, 1717, 575, 3273, 1665],
      [3671, 4216, 4342, 985, 289, 1697],
      [4007, 4342, 4216, 3253, 1701, 4350, 1725, 4351, 1741, 908, 898, 463, 1717, 1781, 1721, 4352, 1733, 910, 1396, 1693, 1805, 930, 1198, 1765, 1749, 356],
      [4007, 3671, 1129, 2512, 1773, 1737, 819],
      [3671, 4007, 4216, 4342, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 908, 898, 463, 1717, 1781, 1721, 833, 824, 1725, 1753, 4354, 1733, 592, 1757, 1174, 738, 1813, 1693, 1257],
      [3671, 1295, 1311, 1801, 1817, 1479]
    ] (by decide +kernel)

private theorem block4357 {env : Nat → Bool}
    (prior : PrefixSat database env 4357) : PrefixSat database env 4365 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4216, 473, 1657, 278, 1665, 2536, 1745, 973, 984, 1789, 1729, 1133, 649, 1717, 1757, 918],
      [4342, 3671, 4216, 4007, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 4355, 1741, 837, 1705, 289, 1697, 2715, 1673, 4357, 1737, 819, 4356, 1773, 1753, 995, 557, 1729],
      [4216, 4007, 819, 1773, 995, 1729, 557, 149, 1753, 1713, 830, 497, 1693],
      [4342, 392, 1242, 1725],
      [4007, 4216, 1133, 260, 1789, 1729, 973, 78, 1745],
      [4216, 4007, 3671, 4342, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 4355, 1741, 837, 1705, 4358, 1721, 4359, 1737, 1067, 1055, 1785, 1753, 4360, 1693, 4361, 1717, 918, 186, 1757, 1725, 738],
      [4342, 4216, 1188, 1174, 1765, 1813, 821, 1404, 1729, 1773, 995],
      [3671, 4007, 4216, 4342, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 4355, 1741, 837, 1705, 4363, 1757, 918, 1717, 260, 1729, 833, 1725, 4362, 1733, 1067, 1785, 1103, 1837, 1488, 1781, 1133, 1789, 973, 1131, 1745, 1673, 847]
    ] (by decide +kernel)

private theorem block4365 {env : Nat → Bool}
    (prior : PrefixSat database env 4365) : PrefixSat database env 4373 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4216, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 4355, 1741, 837, 1705, 4363, 1757, 918, 1717, 260, 1729, 995, 1773, 4364, 819, 1737],
      [4007, 3671, 4216, 824, 2707, 1753, 1785, 4354, 1067, 1721, 1737, 36, 819, 1729, 1773, 995],
      [3671, 4342, 4007, 4216, 3253, 1701, 473, 1657, 4353, 1653, 278, 1665, 4355, 1741, 837, 1705, 4362, 1733, 4365, 1693, 392, 1725, 4366, 1717, 918, 588, 1757, 1765, 1174, 1121, 1813, 1713, 1404, 1247, 1773],
      [4216, 4007, 3671, 4367, 1677, 378, 1653, 570, 1701, 67, 1697, 576, 1717, 464, 1737, 1120, 1769, 3867, 1733, 1365, 1348, 1837, 1801, 1103, 1229, 1785, 1777, 1067, 3868, 1705],
      [3671, 4216, 4007, 4367, 1677, 378, 1653, 570, 1701, 67, 1697, 576, 1717, 464, 1737, 4368, 1665, 569, 575, 4070, 1705, 1713, 1721, 485, 480, 1725, 1673, 38, 668, 1729],
      [4216, 3671, 4342, 4367, 1677, 378, 1653, 4369, 1657, 273, 1665, 570, 1701, 67, 1697, 480, 1673, 829, 387, 1733, 1721, 762, 979, 1765],
      [4216, 4342, 3671, 4370, 1705, 4367, 1677, 378, 1653, 4369, 1657, 273, 1665, 570, 1701, 67, 1697, 576, 1717, 979, 1765, 762, 843, 1733, 1729, 829, 37, 151, 1673, 1725, 1713, 4061, 290, 1737],
      [4216, 4342, 3671, 4007, 4367, 1677, 378, 1653, 570, 1701, 67, 1697, 4369, 1657, 273, 1665, 4370, 1705, 4371, 1721, 751, 673, 1673, 1749, 829, 668, 825, 1733, 1729, 1713, 996, 1049, 1777]
    ] (by decide +kernel)

private theorem block4373 {env : Nat → Bool}
    (prior : PrefixSat database env 4373) : PrefixSat database env 4381 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4007, 4216, 4342, 910, 1733, 920, 1765, 2468, 985, 996, 1713, 1741, 1777, 186, 1717, 260, 1729, 77, 1737, 464, 459, 1657, 1757, 678, 592, 400, 1769, 1781, 1773, 25],
      [4342, 3671, 4007, 4216, 4367, 1677, 378, 1653, 4372, 1693, 3077, 1725, 910, 1733, 920, 1765, 2573, 1701, 4373, 1697, 289, 1721, 979, 468, 1665, 1657, 674, 1753, 1055, 557, 1737, 1729, 819, 995, 1773],
      [4007, 4216, 378, 1653, 4372, 1693, 2573, 3077, 1701, 1725, 910, 1733, 4374, 1705, 485, 1665, 837, 1741, 463, 4352, 1721],
      [4367, 1677, 4375],
      [4216, 3296, 1717, 4271, 390, 1653, 1701, 3295],
      [4342, 4216, 4376, 1661, 586, 1757, 4377],
      [4007, 3671, 4216, 4376, 1661, 2522, 665, 1725, 1665, 1304, 2786, 490, 1789, 1657, 1745, 973],
      [4342, 3671, 4007, 4378, 1733, 4376, 1661, 1188, 1765, 4379, 1717, 833, 356, 1725, 1749, 989]
    ] (by decide +kernel)

private theorem block4381 {env : Nat → Bool}
    (prior : PrefixSat database env 4381) : PrefixSat database env 4389 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4376, 1661, 4380, 1701, 386, 904, 1717],
      [4216, 4378, 1733, 4376, 1661, 4381, 1653, 4271, 910, 1717, 1725, 904, 564, 1701],
      [4216, 4007, 4378, 1733, 4376, 1661, 4271, 910, 1717, 1725, 564, 989, 1701, 1749, 914, 146, 1741],
      [4216, 3671, 4007, 4376, 1661, 386, 1717, 833, 914, 1725, 1741, 989, 146, 1749],
      [3671, 4007, 4342, 4384, 1701, 4376, 1661, 833, 824, 1725, 1753, 989, 1749, 146, 552, 1741, 1773, 837, 1129, 1665, 1721, 990],
      [4007, 4216, 3671, 4378, 1733, 4376, 1661, 4382, 1757, 4383, 1653, 4384, 1701, 4385, 1717, 2522, 665, 4379, 1725, 1665, 1765, 490, 1074, 1745, 1813, 1345],
      [3671, 4007, 4386, 1705, 569, 2786, 1657],
      [4342, 3671, 4007, 4216, 4386, 1705, 4378, 1733, 4376, 1661, 4387, 1665, 658, 665, 1721, 1717, 1129, 833, 260, 824, 1773, 1725, 1729, 1753, 1038, 491, 1749, 1361, 1821]
    ] (by decide +kernel)

private theorem block4389 {env : Nat → Bool}
    (prior : PrefixSat database env 4389) : PrefixSat database env 4397 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4007, 4342, 3671, 4376, 1661, 4378, 1733, 4386, 1705, 4388, 1653, 4271, 910, 1717, 1725, 260, 564, 1729, 1701, 491, 914, 1749, 1741, 146],
      [4216, 3671, 4389, 1693, 4376, 1661, 570, 576, 1701, 1717, 904, 67, 1757, 1697, 469, 1657, 273, 1665, 60, 1673, 480, 991, 1705, 1713, 751, 834, 1721, 1729, 151],
      [4342, 4216, 4007, 3671, 4390, 1653, 824, 1753, 833, 1725, 4389, 1693, 4376, 1661, 904, 67, 1757, 1697, 586, 469, 1733, 1657, 37, 1721, 1116, 767, 1785],
      [3671, 4007, 4390, 1653, 824, 1753, 4389, 1693, 4376, 1661, 59, 767, 1665, 1785, 2707],
      [3671, 4007, 4216, 4342, 4390, 1653, 833, 1725, 4389, 1693, 4376, 1661, 4392, 1657, 469, 569, 1697, 1665, 289, 4366, 1733],
      [4007, 3671, 4216, 4342, 4390, 1653, 824, 1753, 833, 1725, 4389, 1693, 4376, 1661, 4391, 1701, 4393, 1721, 990, 37, 1665, 1733, 1257, 586, 1813, 1757, 1174],
      [4342, 3671, 4007, 4216, 4390, 1653, 4389, 1693, 833, 824, 1725, 1753, 4394, 1729, 491, 1749, 1361, 1344, 1821, 1817, 1392, 1038, 1765, 1773, 1247, 1006, 1713, 1657, 834],
      [4007, 3671, 4216, 4342, 4390, 1653, 4389, 1693, 4376, 1661, 4395, 1717, 2522, 386, 758, 1725, 1701, 1749, 842, 2560, 1761, 1765, 1304, 1789, 641, 1733, 586, 186, 1757, 1741, 1174, 140, 1813, 1773, 932]
    ] (by decide +kernel)

private theorem block4397 {env : Nat → Bool}
    (prior : PrefixSat database env 4397) : PrefixSat database env 4405 :=
  Rup.checkBlock_sound prior
    [
      [4342, 3671, 4007, 4216, 4376, 1661, 2522, 1725, 4390, 1653, 386, 1701, 758, 1749, 4389, 1693, 2560, 1765, 1304, 1789, 842, 1761, 4396, 1705, 1233, 59, 1248, 1821, 1665, 1777, 1361, 837, 1753, 1741, 245],
      [4007, 4342, 3671, 4216, 4396, 1705, 4390, 1653, 4389, 1693, 4376, 1661, 2522, 386, 758, 1725, 1701, 1749, 2560, 1765, 1304, 1789, 4397, 1657, 973, 1745, 672, 490, 1665],
      [3671, 4007, 4216, 4342, 4376, 1661, 4389, 1693, 4390, 1653, 4396, 1705, 4398, 1717, 833, 824, 4385, 1725, 1753, 1733, 989, 586, 1749, 1757, 1361, 904, 1821, 1701, 1038, 1174, 1773, 1813, 932],
      [4342, 4216, 4376, 1661, 4399, 1677, 174, 1693, 586, 1290, 1757],
      [4216, 4342, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 900, 146, 1773, 1741, 764],
      [4342, 4216, 4007, 3671, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 978, 1769, 4401, 1733, 586, 4400, 1757, 1821, 1306, 1007, 1797, 1777, 449, 1484, 1737, 1741, 1238, 985, 1801, 1697, 771, 844, 1673],
      [4216, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 4402, 1725, 920, 485, 1765, 1665, 1304, 837, 1789, 1741, 548],
      [4342, 4216, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 920, 910, 1765, 1733, 1304, 586, 4400, 1789, 1757, 1821, 548, 1306, 1741, 1797, 1484]
    ] (by decide +kernel)

private theorem block4405 {env : Nat → Bool}
    (prior : PrefixSat database env 4405) : PrefixSat database env 4413 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4216, 4342, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 4403, 1705, 260, 1729, 4404, 1725, 4401, 1733, 586, 4400, 1757, 1821, 1306, 1007, 1797, 1777, 1484, 1118, 1741, 1673, 985, 283, 1697],
      [4216, 3671, 4007, 4405, 1701, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 4401, 4402, 1733, 1705, 4400, 260, 1821, 1729, 1007, 668, 1777, 1673, 1118],
      [4342, 4216, 3671, 4007, 4376, 1661, 4399, 1677, 174, 1693, 172, 1653, 4271, 1717, 4405, 1701, 4406, 1725, 920, 910, 1765, 1733, 586, 4400, 1757, 1821, 1306, 1007, 1361, 1797, 1777, 1753, 449, 1484, 29, 1737, 1741, 1761, 985, 4352, 1259, 1697, 1721, 1657, 913],
      [4216, 4007, 3671, 4342, 174, 172, 1693, 1653, 4271, 1717, 4407, 1749, 491, 1729, 260, 1705, 989, 1725, 920, 910, 1765, 1733, 1406, 4400, 1821],
      [4376, 1661, 4399, 1677, 4408],
      [4409, 1669],
      [4007, 4410, 4216, 4342, 3671, 833, 1653, 2419, 1677, 263, 1705, 485, 1665, 50, 1673, 658, 283, 1721, 1697, 387, 469, 1657],
      [4007, 3671, 4216, 4410, 263, 1705, 833, 1653, 920, 485, 1765, 1665, 554, 1741, 4411, 1661, 53, 1121, 1657, 1713, 671]
    ] (by decide +kernel)

private theorem block4413 {env : Nat → Bool}
    (prior : PrefixSat database env 4413) : PrefixSat database env 4421 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4410, 4342, 3671, 4007, 4412, 1725, 657, 1697, 478, 1677, 263, 1705, 50, 1673, 387, 1721, 468, 913, 903, 1701, 1737, 1761, 70, 1126, 1713, 1745, 38, 1183, 1729, 1777, 1179, 405, 1793],
      [4410, 4216, 4342, 3671, 4007, 4412, 1725, 657, 1697, 903, 990, 38, 1761, 1753, 1729, 1126, 769, 1391, 1745, 1793, 1825, 1485],
      [4410, 4342, 4216, 4007, 3671, 263, 1705, 2467, 387, 1673],
      [4216, 4410, 4007, 4342, 4412, 1725, 263, 1705, 657, 1697, 478, 1677, 4413, 1665, 4415, 1721, 468, 4414, 1701, 1713, 70],
      [3671, 4007, 4216, 4410, 4342, 53, 1665, 575, 1713, 38, 1729, 668, 1701, 463, 984, 1741, 1745, 1182, 847, 1781],
      [4410, 4007, 4216, 4342, 3671, 4412, 1725, 4416, 1657, 269, 1653, 53, 1665, 575, 475, 1713, 1673, 4417, 1721, 286, 2714, 1697],
      [4342, 4216, 4410, 289, 4352, 586, 1697, 1741, 1757, 1249, 1182, 1781],
      [4410, 4007, 4216, 4342, 263, 1705, 4412, 1725, 4418, 1661, 989, 1749, 900, 146, 1773, 1741, 1300, 764, 1781, 1677, 924, 558, 1701]
    ] (by decide +kernel)

private theorem block4421 {env : Nat → Bool}
    (prior : PrefixSat database env 4421) : PrefixSat database env 4429 :=
  Rup.checkBlock_sound prior
    [
      [4007, 3671, 4216, 4410, 263, 1705, 4412, 1725, 4418, 1661, 978, 1769, 269, 1653, 4420, 1733, 4419, 1721, 658, 2568, 1299, 1665, 1713, 1785, 475, 38, 1673, 1729, 763, 2441, 1737],
      [4410, 4216, 4342, 4007, 3671, 263, 1705, 4412, 1725, 4418, 1661, 989, 978, 1749, 1769, 4421, 1657, 657, 4415, 1697, 1721, 283, 658, 903, 1673, 1665, 1761, 844, 1126, 1733, 1745, 146, 915, 1741, 1713, 671],
      [3671, 4410, 4216, 4007, 4342, 4422, 1717, 665, 1665, 657, 1697, 283, 913, 903, 1673, 1737, 1761, 4061, 36, 1126, 1705, 1729, 1745, 397, 915, 1713],
      [3671, 4410, 4007, 4216, 4422, 1717, 665, 1665, 569, 269, 1705, 1653, 989, 900, 1749, 1773, 1190],
      [4410, 4216, 4342, 3671, 4422, 1717, 665, 1665, 4424, 1657, 657, 4423, 1697, 1721, 283, 2437, 1673],
      [4410, 4216, 4007, 4342, 4425, 1733, 657, 1697, 283, 289, 1673, 1721, 844, 903, 1769, 1761, 967, 1139, 1813],
      [4342, 4007, 3671, 4216, 4410, 4422, 1717, 665, 1665, 4425, 1733, 586, 1757, 4426, 1657, 269, 575, 1653, 1713, 475, 981, 1673],
      [3671, 4007, 4410, 4216, 4427, 1725, 4422, 1717, 665, 1665, 569, 269, 1705, 1653, 485]
    ] (by decide +kernel)

private theorem block4429 {env : Nat → Bool}
    (prior : PrefixSat database env 4429) : PrefixSat database env 4437 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4342, 3671, 4427, 1725, 4422, 1717, 665, 1665, 910, 475, 1733, 1673, 186, 283, 1741, 1697, 985],
      [4410, 827, 818, 1701, 1777, 1248],
      [4216, 3671, 4410, 4007, 842, 1761, 4430, 1705, 490, 387, 1745, 1721, 4134, 458, 1701],
      [3671, 4410, 4342, 4007, 4216, 4427, 1725, 4429, 1653, 842, 1761, 4428, 1657, 4422, 1717, 665, 1665, 283, 1697, 664, 1713, 981, 1757, 586, 1733, 4431, 1741, 1341, 400, 1829, 1773, 1548, 455, 1821, 1753, 1361, 1449, 1749, 1677, 758],
      [4007, 4216, 3671, 4410, 4342, 4432, 1673, 4427, 1725, 4429, 1653, 842, 1761, 4428, 1657, 4422, 1717, 665, 1665, 671, 186, 1713, 1733, 460, 1753, 759, 1721, 990, 1677, 572, 1701, 736, 1233, 1765, 1821, 1202],
      [4216, 3671, 4342, 4007, 4410, 4428, 1657, 4427, 1725, 4422, 1717, 665, 1665, 4429, 1653, 842, 1761, 4433, 1741, 4430, 1705, 490, 1745, 1113, 1797, 4432, 1673, 759, 1001, 1721, 1677, 458, 572, 1701],
      [4007, 4216, 4410, 4342, 3671, 665, 1665, 4427, 1725, 4428, 1657, 4429, 1653, 842, 1761, 4432, 1673, 4433, 1741, 4430, 1705, 4434, 1753, 905, 1713, 72, 664, 1721, 1697, 903],
      [4007, 4410, 4216, 4422, 1717, 4435, 1661, 903, 468, 1697, 1701, 657, 664, 572, 1725, 1713, 1677, 1250, 758, 1785, 1749, 816]
    ] (by decide +kernel)

private theorem block4437 {env : Nat → Bool}
    (prior : PrefixSat database env 4437) : PrefixSat database env 4445 :=
  Rup.checkBlock_sound prior
    [
      [4216, 758, 816, 1749],
      [4410, 4007, 4422, 1717, 4435, 1661, 572, 473, 1701],
      [3671, 4216, 4410, 4438, 1677, 4422, 1717, 4435, 1661, 4437, 1108, 1785, 1817, 1250, 1273, 1725, 1697, 657],
      [4342, 4007, 4216, 4410, 4436, 1721, 4422, 1717, 4438, 1677, 758, 1749, 4435, 1661, 1233, 1248, 1821, 1777, 1202, 1609, 1765, 1877, 29, 1757, 4439, 1713, 2918, 671, 1705, 1741, 818],
      [4342, 4007, 4216, 4410, 4422, 1717, 4435, 1661, 2918, 671, 1705, 1741, 827],
      [4410, 4216, 4342, 3671, 4438, 1677, 4422, 1717, 4436, 1721, 4440, 1701, 4441, 1713, 4437, 1785, 1250, 1725, 657, 1697, 286, 2437, 1673],
      [3671, 4216, 4342, 4422, 1717, 4435, 1661, 4438, 1677, 4442, 1753, 1001, 990, 1797, 1721, 1113, 759, 1745, 1673, 286, 838, 1697],
      [4342, 3671, 4216, 4410, 4422, 1717, 4435, 1661, 286, 387, 1697, 1705, 657, 4373, 1725]
    ] (by decide +kernel)

private theorem block4445 {env : Nat → Bool}
    (prior : PrefixSat database env 4445) : PrefixSat database env 4453 :=
  Rup.checkBlock_sound prior
    [
      [4007, 4342, 4410, 4216, 4443, 1653, 475, 1673, 4444, 1721, 903, 979, 1697, 1765, 657, 920, 1725],
      [4007, 4216, 4410, 4342, 4422, 1717, 4435, 1661, 4443, 1653, 475, 1673, 4445, 1677, 478, 473, 1697, 1701, 657, 829, 1725, 1733, 184],
      [4007, 4342, 4216, 4446, 1761, 1126, 1745, 4422, 1717, 4435, 1661, 478, 4438, 1697, 1653, 838, 475, 1673],
      [4410, 4007, 4216, 3671, 4422, 1717, 4435, 1661, 657, 664, 1725, 1713, 842, 2468, 1653],
      [4410, 3671, 4007, 4437, 992, 1785, 1673, 2437, 925, 1721, 1705, 913, 4061, 1737],
      [4007, 397, 1061, 1729],
      [4342, 4410, 4216, 4422, 1717, 4446, 1761, 1126, 1745, 4447, 1677, 4448, 1697, 4450, 1713, 992, 4449, 1673, 1653, 475],
      [4216, 4342, 3671, 286, 1721, 1258, 1243, 1817, 1781, 1108, 1765, 1260, 1245, 1825, 1773, 1171, 196, 1769, 1749, 763, 252, 1737]
    ] (by decide +kernel)

private theorem block4453 {env : Nat → Bool}
    (prior : PrefixSat database env 4453) : PrefixSat database env 4461 :=
  Rup.checkBlock_sound prior
    [
      [4410, 4216, 4342, 3671, 4452, 1697, 829, 1733, 985, 592, 1741, 1781, 1182],
      [4007, 3671, 4216, 4410, 4422, 1717, 4435, 1661, 4451, 1657, 569, 269, 575, 1705, 1653, 1713, 485, 475, 1725, 1673, 992, 981, 1761, 1757, 4453],
      [4410, 4216, 3671, 4454, 1665, 4422, 1717, 4435, 1661, 53, 1657, 657, 2468, 1725],
      [4216, 4342, 4410, 4007, 4454, 1665, 4422, 1717, 4435, 1661, 53, 1657, 4455, 1697, 903, 478, 1721, 1677, 286, 50, 1673],
      [4007, 4216, 4342, 903, 286, 1721],
      [4007, 4216, 4342, 4410, 4454, 1665, 4422, 1717, 4435, 1661, 269, 1657, 4438, 1677, 50, 1673, 4457, 1697, 657, 838, 829, 1725, 1745, 1733, 184, 2566, 1701],
      [4342, 4410, 4216, 4007, 3671, 4454, 1665, 4422, 1717, 4435, 1661, 4458, 1653, 53, 4456, 1657, 1713, 2918, 664, 1705, 1697, 903, 4457, 1721, 1673, 751],
      [4410, 4342, 3671, 4007, 4459, 1761, 4454, 1665, 4422, 1717, 4435, 1661, 1126, 4448, 1745, 1697, 478, 1677, 50, 1673, 992, 1713, 2918, 397, 1705, 1729, 917, 1313, 1753, 1825, 1391]
    ] (by decide +kernel)

private theorem block4461 {env : Nat → Bool}
    (prior : PrefixSat database env 4461) : PrefixSat database env 4469 :=
  Rup.checkBlock_sound prior
    [
      [4410, 4007, 4435, 1661, 4454, 1665, 4460, 1657, 269, 53, 1653],
      [4422, 1717, 4461],
      [4462, 1693],
      [4216, 4342, 3671, 286, 2715, 1697],
      [4410, 4007, 3671, 4463, 4342, 4216, 52, 1673, 53, 1653, 482, 1713, 838, 2770, 365, 1745, 1737, 1729, 2772, 984, 1705, 1701, 763, 180, 1769, 1717, 1120],
      [4463, 4410, 4216, 4342, 3671, 4007, 53, 52, 1653, 1673, 482, 1713, 4464, 1721, 4465, 1697, 67, 1701, 463, 1741, 1121, 1765, 1188, 1757, 1243, 396, 1781, 1725, 592, 1196, 1733, 1797, 1296],
      [4410, 4216, 3671, 4007, 4466, 1665, 569, 272, 575, 1705, 1653, 1713, 485, 480, 1725, 1673, 4464, 1721, 4417, 1717, 992, 981, 1761, 1757, 4453],
      [4342, 3671, 4410, 4216, 4007, 4467, 1661, 283, 1697, 2770, 1737, 569, 272, 1705, 1653, 485, 763, 1725, 1769, 978]
    ] (by decide +kernel)

private theorem block4469 {env : Nat → Bool}
    (prior : PrefixSat database env 4469) : PrefixSat database env 4477 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4410, 4342, 4463, 4007, 3671, 4467, 1661, 283, 1697, 2770, 1737, 4468, 1665, 2773, 1677, 384, 388, 1653, 1725, 4255, 1717, 2707, 2499, 1785, 1705, 1067],
      [4410, 4342, 4216, 4463, 3671, 4007, 4469, 1673, 4467, 1661, 50, 1677, 384, 388, 178, 1653, 1725, 1701, 744, 1733, 586, 1757, 649, 1174, 1729, 1813, 984, 1257, 1745, 1753, 672, 824, 1717],
      [3671, 4410, 4007, 4216, 4469, 1673, 4470, 1665, 569, 272, 1705, 1653, 480],
      [4471, 1657],
      [3671, 4342, 4216, 4463, 4410, 67, 1701, 384, 283, 1677, 1673, 480, 2832, 1705],
      [4410, 4216, 3671, 4007, 4472, 4463, 657, 1697, 67, 1701, 4473, 1661, 478, 468, 1677, 1721, 558, 673, 1749],
      [3671, 4342, 4463, 4472, 4410, 4216, 751, 673, 1673, 1749, 286, 825, 1697, 1713, 664],
      [4216, 4410, 4472, 4463, 3671, 4342, 4007, 4475, 1721, 468, 979, 1701, 1765, 67, 836, 843, 1697, 1737, 1729, 664, 149, 1713]
    ] (by decide +kernel)

private theorem block4477 {env : Nat → Bool}
    (prior : PrefixSat database env 4477) : PrefixSat database env 4485 :=
  Rup.checkBlock_sound prior
    [
      [4216, 4342, 4463, 4007, 4472, 473, 178, 1701],
      [4476, 1677, 4477],
      [4342, 4463, 4216, 4410, 3536, 180, 1717],
      [4410, 4463, 4342, 4216, 485, 1705, 4478, 1661, 384, 752, 1677, 1701, 4479],
      [4474, 1725, 4480],
      [3671, 4410, 4342, 4007, 4216, 4463, 4472, 4481, 1653, 833, 1717, 180, 1701, 752, 1661, 4478, 4477, 1705, 1677, 2918, 758, 1713, 1749, 825],
      [4410, 4216, 4472, 3671, 4482, 1725, 657, 1697, 387, 2437, 1673],
      [3671, 4410, 4463, 4216, 4342, 4472, 4007, 4482, 1725, 657, 1697, 67, 1701, 4478, 1661, 744, 283, 1733, 1673, 289, 4061, 1721, 1737, 913]
    ] (by decide +kernel)

private theorem block4485 {env : Nat → Bool}
    (prior : PrefixSat database env 4485) : PrefixSat database env 4493 :=
  Rup.checkBlock_sound prior
    [
      [3671, 4472, 4410, 4463, 4216, 4342, 4007, 4482, 1725, 657, 1697, 67, 1701, 4484, 1705, 4483, 1721, 468, 1661, 744, 283, 978, 1733, 1673, 1769, 844],
      [4485, 1665],
      [4463, 4472, 4410, 4007, 4216, 4342, 752, 744, 1725, 1733, 657, 978, 1697, 1769, 283, 844, 1673],
      [4410, 4463, 4216, 4472, 3671, 4342, 4487, 1701, 180, 178, 67, 1717, 1677, 1697, 904, 657, 1757, 1725, 760],
      [4410, 4216, 4486, 4007, 4472, 4463, 664, 1713, 365, 834, 1729],
      [4486, 4410, 4216, 3671, 4463, 4007, 4472, 4488, 1661, 4477, 1677, 50, 1673, 4489, 387, 1697, 1721, 67, 468, 1701],
      [4490, 1705],
      [4463, 3671, 4216, 4342, 4007, 4472, 67, 1701, 283, 286, 1661, 1721, 468]
    ] (by decide +kernel)

private theorem block4493 {env : Nat → Bool}
    (prior : PrefixSat database env 4493) : PrefixSat database env 4501 :=
  Rup.checkBlock_sound prior
    [
      [4491, 3671, 4472, 4007, 4492, 1673, 751, 743, 1721, 1737, 913],
      [4493, 1697],
      [4494, 4410, 4216, 4472, 657],
      [4494, 4489],
      [4495, 1725],
      [4496, 1677],
      [4498, 4463, 4497, 4342, 388],
      [4498, 4477]
    ] (by decide +kernel)

private theorem block4501 {env : Nat → Bool}
    (prior : PrefixSat database env 4501) : PrefixSat database env 4502 :=
  Rup.checkBlock_sound prior
    [
      [4500, 4499, 1661]
    ] (by decide +kernel)

private theorem blocks2341 {env : Nat → Bool}
    (prior : PrefixSat database env 2341) : PrefixSat database env 2597 :=
  block2589 (block2581 (block2573 (block2565 (block2557 (block2549 (block2541 (block2533 (block2525 (block2517 (block2509 (block2501 (block2493 (block2485 (block2477 (block2469 (block2461 (block2453 (block2445 (block2437 (block2429 (block2421 (block2413 (block2405 (block2397 (block2389 (block2381 (block2373 (block2365 (block2357 (block2349 (block2341 (prior))))))))))))))))))))))))))))))))

private theorem blocks2597 {env : Nat → Bool}
    (prior : PrefixSat database env 2597) : PrefixSat database env 2853 :=
  block2845 (block2837 (block2829 (block2821 (block2813 (block2805 (block2797 (block2789 (block2781 (block2773 (block2765 (block2757 (block2749 (block2741 (block2733 (block2725 (block2717 (block2709 (block2701 (block2693 (block2685 (block2677 (block2669 (block2661 (block2653 (block2645 (block2637 (block2629 (block2621 (block2613 (block2605 (block2597 (prior))))))))))))))))))))))))))))))))

private theorem blocks2853 {env : Nat → Bool}
    (prior : PrefixSat database env 2853) : PrefixSat database env 3109 :=
  block3101 (block3093 (block3085 (block3077 (block3069 (block3061 (block3053 (block3045 (block3037 (block3029 (block3021 (block3013 (block3005 (block2997 (block2989 (block2981 (block2973 (block2965 (block2957 (block2949 (block2941 (block2933 (block2925 (block2917 (block2909 (block2901 (block2893 (block2885 (block2877 (block2869 (block2861 (block2853 (prior))))))))))))))))))))))))))))))))

private theorem blocks3109 {env : Nat → Bool}
    (prior : PrefixSat database env 3109) : PrefixSat database env 3365 :=
  block3357 (block3349 (block3341 (block3333 (block3325 (block3317 (block3309 (block3301 (block3293 (block3285 (block3277 (block3269 (block3261 (block3253 (block3245 (block3237 (block3229 (block3221 (block3213 (block3205 (block3197 (block3189 (block3181 (block3173 (block3165 (block3157 (block3149 (block3141 (block3133 (block3125 (block3117 (block3109 (prior))))))))))))))))))))))))))))))))

private theorem blocks3365 {env : Nat → Bool}
    (prior : PrefixSat database env 3365) : PrefixSat database env 3621 :=
  block3613 (block3605 (block3597 (block3589 (block3581 (block3573 (block3565 (block3557 (block3549 (block3541 (block3533 (block3525 (block3517 (block3509 (block3501 (block3493 (block3485 (block3477 (block3469 (block3461 (block3453 (block3445 (block3437 (block3429 (block3421 (block3413 (block3405 (block3397 (block3389 (block3381 (block3373 (block3365 (prior))))))))))))))))))))))))))))))))

private theorem blocks3621 {env : Nat → Bool}
    (prior : PrefixSat database env 3621) : PrefixSat database env 3877 :=
  block3869 (block3861 (block3853 (block3845 (block3837 (block3829 (block3821 (block3813 (block3805 (block3797 (block3789 (block3781 (block3773 (block3765 (block3757 (block3749 (block3741 (block3733 (block3725 (block3717 (block3709 (block3701 (block3693 (block3685 (block3677 (block3669 (block3661 (block3653 (block3645 (block3637 (block3629 (block3621 (prior))))))))))))))))))))))))))))))))

private theorem blocks3877 {env : Nat → Bool}
    (prior : PrefixSat database env 3877) : PrefixSat database env 4133 :=
  block4125 (block4117 (block4109 (block4101 (block4093 (block4085 (block4077 (block4069 (block4061 (block4053 (block4045 (block4037 (block4029 (block4021 (block4013 (block4005 (block3997 (block3989 (block3981 (block3973 (block3965 (block3957 (block3949 (block3941 (block3933 (block3925 (block3917 (block3909 (block3901 (block3893 (block3885 (block3877 (prior))))))))))))))))))))))))))))))))

private theorem blocks4133 {env : Nat → Bool}
    (prior : PrefixSat database env 4133) : PrefixSat database env 4389 :=
  block4381 (block4373 (block4365 (block4357 (block4349 (block4341 (block4333 (block4325 (block4317 (block4309 (block4301 (block4293 (block4285 (block4277 (block4269 (block4261 (block4253 (block4245 (block4237 (block4229 (block4221 (block4213 (block4205 (block4197 (block4189 (block4181 (block4173 (block4165 (block4157 (block4149 (block4141 (block4133 (prior))))))))))))))))))))))))))))))))

private theorem blocks4389 {env : Nat → Bool}
    (prior : PrefixSat database env 4389) : PrefixSat database env 4502 :=
  block4501 (block4493 (block4485 (block4477 (block4469 (block4461 (block4453 (block4445 (block4437 (block4429 (block4421 (block4413 (block4405 (block4397 (block4389 (prior)))))))))))))))

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 2341)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 4501) (by decide +kernel)
  intro env sat
  have pref := input_count cnf h matching env sat
  have pref1 := blocks2341 pref
  have pref2 := blocks2597 pref1
  have pref3 := blocks2853 pref2
  have pref4 := blocks3109 pref3
  have pref5 := blocks3365 pref4
  have pref6 := blocks3621 pref5
  have pref7 := blocks3877 pref6
  have pref8 := blocks4133 pref7
  have pref9 := blocks4389 pref8
  exact pref9

end Erdos142Kernel.NoZeroCertificate

#print axioms Erdos142Kernel.NoZeroCertificate.unsat

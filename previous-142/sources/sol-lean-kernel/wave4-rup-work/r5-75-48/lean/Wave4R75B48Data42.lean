module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48Data42

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(309, true), (56, true), (49, false), (46, false), (410, true), (51, true), (53, true), (47, false), (36, false), (42, false), (44, false), (43, false)] else
  bif i == 1 then [(52, true), (50, true), (409, true), (310, true), (56, true), (49, false), (51, true), (53, true), (41, false), (436, true), (282, false), (39, false), (44, false), (281, false)] else
  bif i == 2 then [(409, true), (52, false), (29, false), (39, false), (42, false), (47, false), (49, false), (56, true)] else
  bif i == 3 then [(49, false), (46, false), (47, false), (41, false), (436, true), (29, false), (35, false), (28, false), (36, false), (282, false), (42, false), (39, false), (44, false), (43, false), (281, false)] else
  bif i == 4 then [(296, false), (51, true), (53, true), (47, false), (436, true), (282, false)] else
  bif i == 5 then [(45, true), (27, false), (436, true), (29, false), (35, false), (28, false), (36, false), (275, true), (282, false), (42, false), (39, false), (32, false), (44, false), (43, false), (281, false), (37, true)] else
  bif i == 6 then [(27, false), (436, true), (37, true), (29, false), (35, false), (28, false), (36, false), (275, true), (282, false), (42, false), (39, false), (32, false), (44, false), (43, false), (281, false)] else
  bif i == 7 then [(32, false), (33, true), (44, false), (43, false), (37, true), (38, true), (30, true), (34, true)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 8 then [(33, true), (44, false), (43, false), (37, true), (38, true), (30, true), (34, true)] else
  bif i == 9 then [(436, true), (42, false), (282, false), (45, false), (40, false), (39, true), (36, false), (44, false), (43, false), (37, true)] else
  bif i == 10 then [(207, true), (40, false), (36, false), (33, false), (44, false), (30, true), (34, true)] else
  bif i == 11 then [(39, true), (36, false), (44, false), (43, false), (37, true), (38, true), (30, true), (34, true)] else
  bif i == 12 then [(275, true), (282, false), (42, true), (436, true), (39, false), (44, false)] else
  bif i == 13 then [(26, true), (25, true), (23, true), (27, false), (29, false), (207, false), (36, false), (43, false), (435, false)] else
  bif i == 14 then [(57, false), (29, false), (331, true), (52, true), (47, true), (282, false), (436, true), (36, false), (43, false)] else
  bif i == 15 then [(51, false), (48, false), (52, true), (55, true), (50, false), (49, false), (189, true), (54, false), (57, true), (41, false), (45, false), (40, false), (436, true), (39, false), (36, false), (33, false), (44, false), (43, false), (281, false), (30, true)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 8 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 16 then [(23, true), (31, false), (109, false), (12, true), (13, true), (26, true), (70, false), (17, true), (61, false), (46, false), (53, false), (22, true), (28, false), (29, false), (35, false), (45, false), (207, false), (36, false), (435, false)] else
  bif i == 17 then [(15, false), (23, false), (31, false), (109, false), (25, false), (13, true), (17, true), (61, false), (46, false), (28, false), (54, false), (35, false), (41, false), (45, false), (140, true), (39, false)] else
  bif i == 18 then [(31, false), (109, false), (12, true), (13, true), (26, true), (70, false), (65, false), (61, false), (46, false), (53, false), (22, true), (50, false), (28, false), (54, false), (29, false), (35, false), (41, false), (45, false), (207, false), (39, false), (36, false), (435, false)] else
  bif i == 19 then [(53, false), (48, false), (52, true), (55, true), (50, false), (49, false), (189, true), (54, false), (57, true), (29, false), (35, false), (47, true), (41, false), (45, false), (207, false), (40, false), (436, true), (39, false), (36, false), (33, false), (44, false), (43, false), (281, false), (435, false), (30, true)] else
  bif i == 20 then [(18, true), (5, true), (19, false), (109, false), (13, true), (26, true), (31, false), (17, true), (61, false), (63, false), (46, false), (22, true), (49, false), (28, false), (54, false), (29, false), (35, false), (41, false), (45, false), (207, false), (39, false), (435, false)] else
  bif i == 21 then [(5, true), (19, false), (109, false), (13, true), (26, true), (31, false), (17, true), (61, false), (63, false), (46, false), (48, false), (22, true), (49, false), (28, false), (54, false), (29, false), (35, false), (41, false), (45, false), (207, false), (39, false), (33, false), (435, false)] else
  bif i == 22 then [(19, false), (109, false), (12, true), (13, true), (26, true), (31, false), (65, false), (61, false), (63, false), (46, false), (48, false), (22, true), (50, false), (49, false), (28, false), (54, false), (29, false), (35, false), (41, false), (45, false), (207, false), (39, false), (33, false), (435, false)] else
  bif i == 23 then [(48, false), (52, true), (55, true), (50, false), (49, false), (189, true), (54, false), (57, true), (29, false), (35, false), (47, true), (41, false), (45, false), (207, false), (40, false), (436, true), (39, false), (36, false), (33, false), (44, false), (43, false), (37, true), (38, true), (30, true)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 24 then [(52, true), (55, true), (50, false), (49, false), (189, true), (54, false), (57, true), (29, false), (35, false), (47, true), (41, false), (45, false), (207, false), (40, false), (436, true), (39, false), (36, false), (33, false), (44, false), (43, false), (37, true), (38, true), (30, true)] else
  bif i == 25 then [(50, false), (49, false), (189, true), (54, false), (57, true), (29, false), (35, false), (282, true), (42, true), (207, false), (40, false), (436, true), (39, false), (36, false), (33, false), (44, false), (43, false), (37, true), (38, true), (30, true)] else
  bif i == 26 then [(51, false), (46, false), (41, false), (45, false), (189, true), (39, false), (36, false), (33, false), (30, true)] else
  bif i == 27 then [(33, true), (30, true), (32, true), (28, true), (208, true), (40, false), (38, false), (264, true), (43, false)] else
  bif i == 28 then [(189, true), (39, false), (33, false), (26, true), (36, false), (197, true), (30, true), (28, true), (207, false), (435, false), (44, false), (43, false)] else
  bif i == 29 then [(39, false), (33, false), (26, true), (30, true), (32, true), (28, true), (207, false), (48, false), (435, false), (38, false), (264, true), (44, false), (43, false)] else
  bif i == 30 then [(39, true), (30, true), (208, true), (36, false), (28, true), (33, false), (32, true), (281, true)] else
  bif i == 31 then [(30, true), (435, false), (36, false), (33, false), (32, true), (48, false), (281, true), (46, false), (50, false), (44, false), (43, false)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 24 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 32 then [(435, false), (30, false), (36, true), (28, true), (32, true), (38, false), (48, false), (281, true), (50, false), (44, false), (43, false)] else
  bif i == 33 then [(34, false), (47, true), (45, true), (317, true), (46, true), (49, false), (40, true), (185, true), (53, true), (281, true), (43, false)] else
  bif i == 34 then [(45, true), (317, true), (46, true), (49, false), (40, true), (39, false), (185, true), (435, true), (30, false), (28, true), (53, true), (62, true), (32, true), (38, false), (281, true), (50, false), (43, false)] else
  bif i == 35 then [(54, false), (65, true), (305, false), (41, true), (49, false), (40, true), (435, true), (62, true), (56, false), (48, false), (281, true), (50, false), (44, false), (43, false)] else
  bif i == 36 then [(34, true), (45, false), (49, false), (40, true), (39, false), (435, true), (30, false), (33, false), (56, false), (38, false), (48, false), (281, true), (50, false), (44, false), (43, false)] else
  bif i == 37 then [(40, true), (208, false), (39, false), (185, true), (435, true), (30, false), (33, false), (56, false), (38, false), (48, false), (281, true), (50, false), (44, false), (43, false)] else
  bif i == 38 then [(56, false), (55, true), (54, true), (47, false), (42, false), (49, false), (53, true), (45, false), (40, false), (435, true), (39, false), (38, false), (48, false), (50, false), (44, false), (43, false)] else
  bif i == 39 then [(317, false), (27, false), (29, false), (329, true), (56, true), (47, false), (49, false), (435, true), (39, false), (50, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 40 then [(29, false), (329, true), (55, true), (54, true), (47, false), (42, false), (49, false), (53, true), (45, false), (40, false), (435, true), (39, false), (38, false), (48, false), (50, false), (44, false), (43, false)] else
  bif i == 41 then [(62, true), (55, true), (54, true), (47, false), (42, false), (49, false), (53, true), (45, false), (40, false), (435, true), (39, false), (38, false), (48, false), (50, false), (44, false), (43, false)] else
  bif i == 42 then [(52, false), (409, true), (29, true), (62, false), (56, true), (47, false), (42, false), (45, false), (40, false), (35, true), (38, false), (48, false), (50, false), (43, false)] else
  bif i == 43 then [(29, true), (62, false), (56, true), (316, false), (55, true), (54, true), (47, false), (51, true), (42, false), (49, false), (53, true), (45, false), (40, false), (435, true), (38, false), (48, false), (50, false), (43, false)] else
  bif i == 44 then [(55, true), (54, true), (47, false), (42, false), (49, false), (53, true), (45, false), (40, false), (435, true), (39, false), (38, false), (48, false), (50, false), (44, false), (43, false)] else
  bif i == 45 then [(409, true), (62, false), (29, false), (56, true), (60, true), (55, false), (47, false), (42, false), (49, false), (39, false), (50, false)] else
  bif i == 46 then [(37, false), (28, true), (27, false), (34, true), (35, true), (55, false), (47, false), (42, false), (49, false), (39, false), (43, false)] else
  bif i == 47 then [(280, true), (27, false), (34, true), (35, true), (55, false), (47, false), (42, false), (49, false), (39, false), (38, false), (48, false), (50, false), (43, false)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 48 then [(62, false), (410, true), (280, false), (29, false), (435, true), (56, true), (55, false), (305, false), (47, false), (46, true), (42, false), (49, false), (45, false), (40, false), (39, false), (50, false)] else
  bif i == 49 then [(29, false), (435, true), (56, true), (55, false), (305, false), (47, false), (42, false), (49, false), (45, false), (40, false), (39, false), (38, false), (48, false), (50, false), (44, false), (43, false)] else
  bif i == 50 then [(57, true), (309, true), (347, true), (56, true), (47, false), (49, false), (39, false), (38, false), (48, false), (44, false), (43, false)] else
  bif i == 51 then [(20, true), (22, false), (19, false), (164, false), (25, true), (24, false), (175, true), (16, true), (21, true), (27, false), (28, false), (30, false), (208, false)] else
  bif i == 52 then [(0, true), (7, false), (3, false), (80, true), (98, true), (13, false), (9, false), (10, false)] else
  bif i == 53 then [(60, true), (410, true), (62, true), (56, true), (61, true), (38, false), (28, false), (48, false)] else
  bif i == 54 then [(127, true), (10, true), (15, false), (12, true), (16, true), (17, false)] else
  bif i == 55 then [(173, true), (18, true), (26, true), (155, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 56 then [(45, true), (282, false), (44, true), (41, true), (33, false), (35, false), (436, true), (37, true), (29, false), (34, false), (24, false), (28, false)] else
  bif i == 57 then [(435, true), (37, true), (29, false), (34, false), (24, false), (207, true), (32, false)] else
  bif i == 58 then [(126, true), (12, true), (17, false), (16, true)] else
  bif i == 59 then [(97, false), (15, true), (139, true), (4, true), (140, true), (17, false), (14, false), (27, false), (34, false), (16, true), (20, false), (32, false), (22, false)] else
  bif i == 60 then [(11, false), (97, true), (4, true), (44, false), (33, false), (17, false), (14, false), (20, false), (22, false)] else
  bif i == 61 then [(15, true), (139, true), (4, true), (44, false), (33, false), (140, true), (17, false), (14, false), (27, false), (34, false), (16, true), (20, false), (32, false), (22, false)] else
  bif i == 62 then [(5, false), (9, false), (80, true), (7, false), (11, false), (10, false), (15, false), (20, false)] else
  bif i == 63 then [(189, false), (34, true), (281, false), (40, true), (33, true)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 48 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 32 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 64 then [(35, false), (435, true), (264, false), (37, true), (280, false), (44, false), (32, false)] else
  bif i == 65 then [(38, false), (34, true), (30, false), (28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 66 then [(34, true), (30, false), (28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 67 then [(29, false), (36, false), (48, true), (41, false), (39, false), (282, false), (34, false), (43, false), (44, false), (281, false), (35, false), (22, false)] else
  bif i == 68 then [(36, false), (48, true), (41, false), (31, true), (39, false), (282, false), (34, false), (33, true), (43, false), (46, false), (42, false), (44, false), (281, false), (35, false), (32, false), (22, false)] else
  bif i == 69 then [(30, false), (28, true), (33, true), (20, false), (43, false), (46, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 70 then [(38, true), (34, false), (30, true), (28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (281, false), (35, false), (208, true), (40, true), (32, false), (22, false)] else
  bif i == 71 then [(34, false), (30, true), (28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (281, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 72 then [(30, true), (28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (281, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 73 then [(38, false), (34, false), (30, false), (28, true), (33, true), (43, false), (45, true), (37, true), (27, false), (44, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 74 then [(28, true), (33, true), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (435, false), (40, true), (32, false), (22, false)] else
  bif i == 75 then [(46, true), (49, true), (48, true), (41, false), (39, false), (282, false), (43, false), (44, false), (281, false)] else
  bif i == 76 then [(33, true), (436, false), (23, true), (46, false), (36, true), (24, true), (29, false), (13, true), (39, false), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (40, true), (32, false), (22, false)] else
  bif i == 77 then [(21, false), (15, true), (26, true), (28, false), (18, true), (25, false), (33, false), (436, false), (23, true), (24, true), (29, false), (43, false), (42, false), (27, false), (35, false)] else
  bif i == 78 then [(15, true), (157, true), (26, true), (28, false), (18, true), (33, false), (436, false), (23, true), (24, true), (29, false), (13, true), (39, false), (43, false), (42, false), (27, false), (35, false), (32, false), (22, false)] else
  bif i == 79 then [(28, false), (18, true), (33, false), (436, false), (23, true), (36, true), (24, true), (29, false), (13, true), (39, false), (20, false), (43, false), (42, false), (27, false), (35, false), (32, false), (22, false)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 80 then [(47, false), (29, false), (38, true), (34, false), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (40, true), (32, false), (22, false)] else
  bif i == 81 then [(29, false), (38, true), (34, false), (20, false), (43, false), (45, true), (37, true), (27, false), (44, false), (264, false), (35, false), (40, true), (32, false), (22, false)] else
  bif i == 82 then [(49, true), (53, true), (25, false), (47, true), (46, false), (282, false), (48, true), (34, false), (43, false), (42, false), (27, false), (44, false), (281, false), (35, false), (32, false), (22, false)] else
  bif i == 83 then [(47, true), (46, false), (29, true), (282, false), (48, true), (39, false), (34, false), (20, false), (43, false), (42, false), (27, false), (44, false), (281, false), (35, false), (32, false), (22, false)] else
  bif i == 84 then [(436, false), (33, false), (49, false), (46, false), (188, false), (29, true), (39, false), (34, false), (137, false), (42, false), (27, false), (35, false), (32, false), (22, false)] else
  bif i == 85 then [(436, true), (54, true), (47, false), (46, false), (282, false), (48, true), (39, false), (41, false), (34, false), (43, false), (42, false), (44, false), (32, false)] else
  bif i == 86 then [(49, false), (47, false), (46, false), (29, true), (282, false), (48, true), (39, false), (41, false), (34, false), (137, false), (43, false), (42, false), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 87 then [(54, true), (310, true), (139, true), (53, true), (15, true), (25, false), (33, false), (51, true), (47, false), (13, true), (39, false), (34, false), (43, false), (44, false), (22, false)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 88 then [(52, false), (317, true), (50, false), (139, true), (53, true), (15, true), (25, false), (33, false), (296, false), (51, true), (47, false), (282, false), (13, true), (34, false), (43, false), (44, false), (22, false)] else
  bif i == 89 then [(46, false), (42, false), (29, true), (282, false), (39, false), (41, false), (34, false), (20, false), (43, false), (281, false), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 90 then [(41, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (40, true), (32, false), (22, false)] else
  bif i == 91 then [(29, true), (436, false), (33, false), (37, true), (39, false), (265, true), (34, false), (20, false), (43, false), (27, false), (35, false), (32, false), (22, false)] else
  bif i == 92 then [(28, false), (282, false), (38, false), (26, true), (25, false), (29, false), (436, false), (33, false), (281, false), (42, false), (46, true), (39, false), (34, false), (43, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 93 then [(16, true), (11, true), (23, false), (139, true), (15, true), (206, false), (164, false), (26, true), (167, false), (29, false), (436, false), (39, false), (34, false), (27, false), (32, false), (22, false)] else
  bif i == 94 then [(13, false), (16, false), (98, true), (11, true), (21, true), (23, false), (139, true), (157, true), (15, true), (206, false), (38, false), (25, false), (29, false), (436, false), (33, false), (34, false), (20, false), (43, false), (22, false)] else
  bif i == 95 then [(23, false), (139, true), (15, true), (206, false), (38, false), (164, false), (26, true), (25, false), (167, false), (29, false), (436, false), (33, false), (39, false), (34, false), (20, false), (43, false), (27, false), (35, false), (32, false), (22, false)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 80 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 96 then [(28, true), (38, false), (164, false), (26, true), (25, false), (173, false), (167, false), (29, false), (436, false), (33, false), (39, false), (34, false), (20, false), (43, false), (27, false), (35, false), (32, false), (22, false)] else
  bif i == 97 then [(38, false), (26, true), (25, false), (29, false), (436, false), (33, false), (42, false), (39, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 98 then [(26, true), (25, false), (29, false), (436, false), (33, false), (42, false), (39, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 99 then [(25, false), (29, false), (436, false), (33, false), (42, false), (39, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 100 then [(29, false), (436, false), (33, false), (42, false), (39, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 101 then [(436, false), (33, false), (42, false), (39, false), (34, false), (20, false), (43, false), (45, true), (27, false), (44, false), (35, false), (32, false), (22, false)] else
  bif i == 102 then [(4, true), (92, true), (6, true), (13, false), (18, false), (19, false), (98, true), (23, false), (25, false)] else
  bif i == 103 then [(13, false), (18, false), (19, false), (173, true), (16, true), (11, true), (23, false), (140, true), (24, false), (15, true), (44, false), (25, false), (33, false), (34, false), (20, false), (43, false), (27, false), (32, false), (22, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 104 then [(19, false), (13, true), (16, true), (18, false), (167, true), (10, true), (15, false), (189, true), (207, false), (29, false), (131, true), (435, false), (34, false), (21, true), (26, true), (23, false), (27, false)] else
  bif i == 105 then [(18, false), (28, false), (167, true), (15, false), (189, true), (33, false), (207, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false), (27, false)] else
  bif i == 106 then [(138, true), (43, false), (28, false), (10, true), (15, false), (33, false), (29, false), (34, false), (22, false), (24, false), (25, false), (20, false)] else
  bif i == 107 then [(221, true), (139, true), (18, true), (28, false), (201, false), (207, false), (29, false), (34, false), (21, true), (22, false), (24, false), (30, false), (25, false), (20, false), (27, false)] else
  bif i == 108 then [(201, false), (167, true), (15, false), (189, true), (33, false), (207, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false), (27, false)] else
  bif i == 109 then [(138, true), (27, false), (28, false), (15, false), (33, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 110 then [(18, true), (174, true), (27, false), (207, false), (28, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 111 then [(27, false), (28, false), (15, false), (33, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 104 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 112 then [(167, false), (174, true), (207, false), (28, false), (108, false), (33, false), (435, false), (23, false), (22, false), (24, false), (25, false), (20, false)] else
  bif i == 113 then [(139, true), (13, true), (18, false), (96, false), (15, false), (190, true), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 114 then [(18, false), (167, true), (28, false), (15, false), (33, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 115 then [(174, true), (28, false), (15, false), (33, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 116 then [(28, false), (15, false), (33, false), (29, false), (435, false), (34, false), (23, false), (22, false), (24, false), (30, false), (25, false), (20, false)] else
  bif i == 117 then [(138, true), (127, false), (29, false), (10, true), (23, false), (22, false)] else
  bif i == 118 then [(207, true), (32, true), (188, false), (28, true), (24, false)] else
  bif i == 119 then [(117, false), (122, true), (12, true), (18, false), (140, true), (22, false), (96, true), (23, false)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 120 then [(208, true), (435, true), (29, false), (185, false), (24, false), (30, true), (26, false), (20, false), (22, false)] else
  bif i == 121 then [(32, false), (276, true), (37, false), (27, false), (38, false), (29, false), (33, false), (26, false), (20, false), (22, false)] else
  bif i == 122 then [(40, true), (39, true), (208, false), (47, false), (44, true), (38, false), (282, true)] else
  bif i == 123 then [(50, true), (46, true), (34, false), (53, true), (42, false), (43, false), (297, true), (48, false), (263, false), (40, false), (44, true), (37, false), (27, false), (435, true)] else
  bif i == 124 then [(281, true), (39, true), (33, false), (44, true), (37, false), (29, false)] else
  bif i == 125 then [(275, true), (33, false), (44, true), (37, false), (29, false)] else
  bif i == 126 then [(296, false), (316, true), (51, false), (41, false), (54, true), (46, false), (47, false), (53, true), (48, false), (281, false), (435, true)] else
  bif i == 127 then [(52, true), (296, true), (310, true), (51, false), (45, true), (41, false), (49, true), (46, false), (50, false), (47, false), (53, true), (42, false), (43, false), (435, true), (29, false)] else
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
  bif i == 128 then [(51, false), (27, false), (45, true), (41, false), (50, false), (40, false), (53, true), (42, false), (43, false), (281, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 129 then [(55, false), (409, true), (65, true), (51, true), (272, false), (305, false), (317, true), (49, true), (46, false), (50, false), (47, false), (42, false), (44, true), (435, true)] else
  bif i == 130 then [(51, true), (272, false), (50, false), (39, true), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 131 then [(27, true), (189, true), (34, true), (43, false), (48, false), (39, true), (33, false), (38, false), (435, true)] else
  bif i == 132 then [(41, false), (50, false), (39, true), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 133 then [(50, false), (39, true), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 134 then [(272, true), (50, true), (40, false), (47, false), (42, false), (43, false), (48, false), (281, false), (263, false), (44, true), (38, false), (435, true)] else
  bif i == 135 then [(51, false), (41, false), (296, false), (40, false), (47, false), (42, false), (43, false), (48, false), (281, false), (33, false), (37, false), (435, true), (29, false)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 136 then [(51, true), (281, false), (280, false), (47, false), (435, true), (53, true), (296, false)] else
  bif i == 137 then [(39, true), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 138 then [(55, false), (409, true), (65, true), (56, false), (49, false), (42, false), (43, false), (47, false), (39, false), (37, false)] else
  bif i == 139 then [(61, true), (305, false), (409, true), (54, false), (56, false), (50, true), (49, false), (51, true), (44, true), (435, true)] else
  bif i == 140 then [(36, false), (176, true), (27, false), (30, true), (66, false), (52, false), (56, false), (46, false), (50, true), (49, false), (28, true), (43, false), (25, true), (40, true), (35, true), (47, false), (53, true), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 141 then [(26, true), (157, true), (175, true), (208, false), (31, false), (34, false), (224, true), (20, true), (25, true), (47, false), (39, false), (29, false)] else
  bif i == 142 then [(22, true), (175, true), (208, false), (31, false), (34, false), (27, false), (71, false), (74, false), (58, false), (20, true), (56, false), (42, false), (25, true), (41, false), (47, false), (39, false), (37, false), (29, false)] else
  bif i == 143 then [(27, false), (69, false), (30, true), (67, false), (71, false), (73, false), (74, false), (66, false), (58, false), (52, false), (54, false), (56, false), (46, false), (50, true), (49, false), (41, false), (47, false), (53, true), (48, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 144 then [(346, false), (52, false), (61, false), (409, true), (54, false), (56, false), (46, false), (50, true), (49, false), (41, false), (47, false), (53, true), (48, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 145 then [(26, false), (10, true), (5, true), (7, true), (139, true), (31, false), (74, false), (71, false), (59, false), (58, false), (61, false), (56, false), (46, false), (42, false), (41, false), (48, false), (37, false)] else
  bif i == 146 then [(36, true), (74, false), (67, false), (71, false), (73, false), (30, true), (59, false), (58, false), (52, false), (61, false), (56, false), (46, false), (49, false), (42, false), (28, true), (43, false), (41, false), (47, false), (48, false), (39, false), (33, false), (37, false), (38, false), (29, false)] else
  bif i == 147 then [(52, false), (61, false), (409, true), (54, false), (56, false), (46, false), (50, true), (49, false), (41, false), (47, false), (53, true), (48, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 148 then [(69, true), (185, false), (57, false), (375, true), (52, true), (55, true), (46, false), (49, false), (43, false), (41, false), (51, true), (47, false), (53, true), (48, false), (264, true), (44, true), (37, false), (38, false)] else
  bif i == 149 then [(185, false), (57, false), (408, true), (52, true), (409, true), (46, false), (49, false), (41, false), (51, true), (47, false), (53, true), (48, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 150 then [(59, true), (31, false), (408, true), (62, false), (61, false), (409, true), (54, false), (56, false), (46, false), (49, false), (41, false), (47, false), (48, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 151 then [(54, false), (50, true), (41, false), (51, true), (47, false), (53, true), (281, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 152 then [(50, true), (41, false), (51, true), (47, false), (53, true), (281, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 153 then [(41, false), (51, true), (47, false), (53, true), (281, false), (33, false), (44, true), (37, false), (435, true), (29, false)] else
  bif i == 154 then [(49, false), (46, false), (41, true), (435, true), (44, true)] else
  bif i == 155 then [(45, true), (48, false), (46, false), (51, true), (41, true), (39, false), (42, false), (435, true), (44, true), (37, false)] else
  bif i == 156 then [(272, false), (45, false), (48, false), (47, false), (41, true), (42, false), (435, true), (44, true), (37, false)] else
  bif i == 157 then [(281, false), (43, false), (45, false), (48, false), (46, false), (51, true), (42, false), (435, true), (44, true), (37, false)] else
  bif i == 158 then [(48, false), (46, false), (51, true), (41, true), (39, false), (42, false), (435, true), (44, true), (37, false)] else
  bif i == 159 then [(46, false), (51, true), (41, true), (39, false), (42, false), (435, true), (44, true), (37, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 152 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 144 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 160 then [(48, true), (47, false), (46, true), (51, true), (435, true), (280, false), (44, true)] else
  bif i == 161 then [(126, true), (99, true), (7, true), (3, true), (18, false), (20, false), (65, false), (16, true), (33, false), (49, false)] else
  bif i == 162 then [(139, true), (7, true), (3, true), (18, false), (20, false), (65, false), (16, true), (33, false), (49, false)] else
  bif i == 163 then [(25, true), (29, true), (19, true), (21, true), (139, false)] else
  bif i == 164 then [(174, false), (206, false), (29, true), (139, false)] else
  bif i == 165 then [(35, true), (201, true), (29, true), (22, false), (24, false), (17, false), (208, true), (31, true), (37, false)] else
  bif i == 166 then [(139, true), (121, false), (15, false), (12, true), (20, false)] else
  bif i == 167 then [(22, true), (29, false), (185, false), (208, true), (19, true), (21, true), (174, true), (37, false)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 168 then [(27, true), (29, true), (208, true), (15, false), (31, true), (20, false), (25, false)] else
  bif i == 169 then [(140, false), (219, false), (29, true), (173, false)] else
  bif i == 170 then [(27, true), (38, false), (208, true), (29, true), (31, true), (18, false), (23, false)] else
  bif i == 171 then [(122, false), (14, false), (140, true), (22, false), (12, true), (18, false)] else
  bif i == 172 then [(24, true), (208, true), (29, false), (31, true), (34, false), (19, true), (21, true), (174, true), (25, false), (37, false)] else
  bif i == 173 then [(139, true), (15, true), (13, true), (12, true), (16, true), (18, false), (23, false)] else
  bif i == 174 then [(44, false), (32, false), (42, true), (40, true), (35, false), (436, true), (24, false), (29, false), (34, false), (52, false), (45, false)] else
  bif i == 175 then [(174, true), (207, true), (24, false), (30, false), (32, false), (20, false), (42, true), (28, true), (33, false), (35, false), (34, false), (19, true), (21, true), (25, false), (52, false), (45, false), (37, false)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 176 then [(157, true), (23, false), (39, false), (436, true), (98, true), (139, true), (16, true), (43, false), (282, false), (29, false), (27, false), (24, false), (15, true), (32, false), (20, false), (33, false), (35, false), (19, true), (21, true), (25, false), (37, false)] else
  bif i == 177 then [(17, false), (157, false), (23, false), (436, true), (126, false), (16, true), (435, false), (282, false), (200, true), (29, false), (27, false), (24, false), (15, true), (20, false), (28, true), (36, true), (35, false), (37, false)] else
  bif i == 178 then [(44, true), (46, true), (97, true), (14, false), (17, true), (23, false), (436, true), (139, true), (16, true), (43, false), (282, false), (29, false), (27, false), (40, true), (15, true), (20, false), (42, true), (33, false), (25, false), (34, false), (37, false)] else
  bif i == 179 then [(157, false), (23, false), (436, true), (139, true), (435, false), (200, true), (29, false), (27, false), (24, false), (30, false), (20, false), (42, true), (28, true), (33, false), (35, false), (52, false), (25, false), (34, false), (37, false)] else
  bif i == 180 then [(39, true), (436, true), (38, false), (43, false), (282, false), (41, true), (29, false), (207, true), (24, false), (40, true), (42, true), (36, true), (33, false), (35, false), (52, false)] else
  bif i == 181 then [(23, false), (436, true), (207, true), (24, false), (30, false), (20, false), (42, true), (28, true), (33, false), (35, false), (52, false), (25, false), (34, false), (37, false)] else
  bif i == 182 then [(157, true), (23, true), (139, true), (45, false), (310, true), (19, true), (39, false), (436, true), (26, true), (16, true), (435, false), (38, false), (43, false), (282, false), (21, true), (32, false), (29, false), (27, false), (24, false), (30, false), (20, false), (206, false), (33, false), (35, false), (52, false), (25, false), (37, false)] else
  bif i == 183 then [(436, true), (207, true), (24, false), (30, false), (20, false), (42, true), (28, true), (33, false), (35, false), (52, false), (25, false), (34, false), (37, false)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 184 then [(207, true), (24, false), (30, false), (20, false), (42, true), (28, true), (33, false), (35, false), (52, false), (25, false), (34, false), (37, false)] else
  bif i == 185 then [(47, true), (45, false), (38, false), (43, false), (282, false), (436, true), (33, false), (35, false), (52, false)] else
  bif i == 186 then [(296, false), (51, true), (47, false), (38, false), (43, false), (282, false), (436, true), (33, false), (407, false)] else
  bif i == 187 then [(49, true), (53, true), (282, false), (45, false), (52, false), (55, true), (436, true)] else
  bif i == 188 then [(38, true), (282, false), (40, true), (436, true), (42, true), (35, false), (52, false)] else
  bif i == 189 then [(272, false), (40, true), (42, true), (33, false), (35, false), (37, false)] else
  bif i == 190 then [(43, true), (282, true), (40, true), (42, true), (33, false), (35, false), (37, false)] else
  bif i == 191 then [(297, false), (50, false), (51, true), (47, false), (53, true), (317, true), (281, false), (436, true)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 192 then [(71, true), (59, true), (397, true), (54, false), (410, true), (65, true), (61, true), (27, false), (47, false), (37, false)] else
  bif i == 193 then [(139, true), (15, true), (157, true), (174, true), (17, true), (16, true), (24, false), (21, true), (29, false), (25, false)] else
  bif i == 194 then [(282, false), (329, true), (54, true), (46, true), (44, false), (436, true), (45, false)] else
  bif i == 195 then [(23, true), (18, true), (25, false), (175, true), (435, false), (26, true), (28, false), (21, true), (29, false), (27, false), (207, false)] else
  bif i == 196 then [(138, true), (16, true), (22, false), (23, false), (15, false), (18, false), (12, false), (11, false), (29, false)] else
  bif i == 197 then [(8, true), (138, true), (22, false), (6, true), (18, false), (12, false), (24, false), (27, false)] else
  bif i == 198 then [(17, false), (98, true), (22, false), (23, false), (6, true), (12, false), (11, false), (29, false), (27, false)] else
  bif i == 199 then [(19, false), (22, false), (23, false), (15, true), (6, true), (36, true), (18, false), (12, false), (164, true), (188, true), (25, false), (202, true), (140, true), (31, true), (11, false), (24, false), (29, false), (27, false)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 200 then [(19, true), (174, true), (17, true), (15, true), (23, false), (18, false), (21, true), (435, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 201 then [(16, true), (201, true), (19, false), (17, true), (25, false), (15, true), (26, true), (23, false), (36, true), (18, false), (435, false), (30, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 202 then [(17, true), (15, true), (26, true), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (30, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 203 then [(15, true), (26, true), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (30, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 204 then [(16, true), (17, false), (26, true), (25, false), (139, true), (19, true), (15, false), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (207, false)] else
  bif i == 205 then [(17, false), (25, false), (15, false), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 206 then [(16, false), (120, false), (15, false), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 207 then [(10, true), (88, true), (16, true), (17, true), (128, true), (139, true), (15, false), (22, false), (18, false), (12, false), (11, false), (29, false)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 208 then [(17, true), (15, false), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 209 then [(15, false), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 210 then [(138, true), (5, true), (17, false), (15, true), (22, false), (23, false), (18, false), (12, false), (24, false), (27, false)] else
  bif i == 211 then [(25, true), (5, true), (17, false), (15, true), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 212 then [(174, true), (19, true), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 213 then [(138, true), (15, true), (22, false), (23, false), (18, false), (12, false), (11, false), (24, false), (29, false), (27, false)] else
  bif i == 214 then [(117, true), (22, false), (23, false), (18, false), (12, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 215 then [(17, false), (117, false), (19, false), (22, false), (23, false), (18, false), (12, false), (140, true), (435, false), (11, false), (24, false), (29, false), (27, false)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 216 then [(97, false), (17, true), (127, false), (19, false), (15, true), (21, true), (435, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 217 then [(14, true), (13, true), (17, true), (117, false), (15, true), (18, false), (21, true), (435, false), (24, false), (27, false), (207, false)] else
  bif i == 218 then [(32, true), (35, true), (34, true), (18, false), (12, false), (435, false), (24, false)] else
  bif i == 219 then [(5, true), (17, true), (117, false), (19, false), (15, true), (23, false), (129, true), (18, false), (21, true), (435, false), (11, false), (24, false), (29, false), (27, false), (207, false)] else
  bif i == 220 then [(22, false), (23, false), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 221 then [(117, false), (167, false), (15, true), (23, false), (21, true), (11, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 222 then [(23, false), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 223 then [(97, true), (17, false), (22, true), (23, true), (21, true), (11, false), (27, false), (207, false), (34, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 216 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 208 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 224 then [(20, true), (157, true), (97, false), (167, false), (21, true), (207, false), (435, false), (24, false), (29, false)] else
  bif i == 225 then [(17, false), (117, true), (22, true), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 226 then [(117, true), (22, true), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 227 then [(22, true), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 228 then [(117, false), (167, false), (17, true), (22, false), (139, true), (21, true), (11, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 229 then [(167, false), (17, true), (22, false), (139, true), (21, true), (11, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 230 then [(17, true), (21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 231 then [(167, true), (127, true), (22, false), (23, true), (14, false), (19, false), (18, false), (24, false), (29, false)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 232 then [(21, true), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 233 then [(117, true), (139, true), (22, false), (15, true), (21, false), (11, false), (27, false), (9, true), (14, false), (18, false), (12, false)] else
  bif i == 234 then [(139, true), (174, true), (22, false), (21, false), (11, false), (27, false), (14, false), (19, false), (18, false), (12, false), (24, false), (29, false)] else
  bif i == 235 then [(97, true), (6, true), (16, false), (21, false), (11, false), (14, false), (12, false)] else
  bif i == 236 then [(16, false), (98, true), (109, false), (173, true), (22, false), (15, true), (30, true), (21, false), (11, false), (27, false), (140, true), (34, true), (14, false), (19, false), (18, false), (12, false), (208, true), (29, false)] else
  bif i == 237 then [(128, true), (16, true), (109, false), (167, true), (22, false), (21, false), (11, false), (27, false), (140, true), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 238 then [(16, true), (109, false), (167, true), (22, false), (21, false), (11, false), (27, false), (140, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 239 then [(22, false), (11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 240 then [(17, false), (168, true), (139, true), (16, false), (164, true), (22, true), (30, true), (21, false), (11, false), (14, false), (19, false), (18, false), (208, true), (24, false), (29, false)] else
  bif i == 241 then [(16, false), (167, false), (22, true), (15, true), (30, true), (21, false), (11, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 242 then [(128, false), (167, false), (11, false), (27, false), (207, false), (34, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false)] else
  bif i == 243 then [(11, false), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 244 then [(15, true), (97, true), (155, false), (167, false), (22, true), (16, true), (11, true), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 245 then [(174, true), (26, false), (23, true), (15, false), (97, true), (139, true), (167, false), (11, true), (27, false), (9, true), (14, false), (19, false), (18, false), (12, false), (24, false)] else
  bif i == 246 then [(23, true), (97, true), (17, false), (22, true), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 247 then [(138, true), (23, false), (8, false), (16, true), (11, true), (9, true), (14, false), (19, false), (96, false), (18, false), (24, false)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 248 then [(23, false), (97, true), (139, true), (22, true), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 249 then [(97, true), (139, true), (22, true), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 250 then [(22, true), (23, true), (97, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 251 then [(139, true), (22, false), (23, true), (168, true), (174, true), (97, false), (16, true), (11, true), (27, false), (14, false), (19, false), (18, false), (12, false), (24, false), (29, false)] else
  bif i == 252 then [(23, true), (97, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 253 then [(15, true), (22, false), (23, false), (128, true), (16, true), (11, true), (27, false), (140, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 254 then [(98, true), (7, true), (173, true), (15, false), (22, false), (23, false), (11, true), (27, false), (140, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 255 then [(7, true), (173, true), (15, false), (22, false), (23, false), (16, true), (11, true), (27, false), (140, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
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
  bif i == 256 then [(173, true), (22, false), (23, false), (128, true), (16, true), (11, true), (27, false), (140, true), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 257 then [(22, false), (97, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 258 then [(97, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 259 then [(22, true), (23, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 260 then [(13, false), (17, true), (22, false), (23, false), (97, true), (16, true), (11, true), (129, true), (9, true), (18, false), (12, false), (24, false), (29, false)] else
  bif i == 261 then [(23, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 262 then [(173, true), (17, true), (155, false), (23, true), (16, true), (11, true), (27, false), (140, true), (14, false), (19, false), (18, false), (24, false), (29, false)] else
  bif i == 263 then [(22, false), (16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 264 then [(16, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 265 then [(22, true), (23, true), (1, false), (7, false), (174, true), (110, false), (20, true), (27, false), (207, false), (19, false), (96, false), (435, false), (24, false)] else
  bif i == 266 then [(23, true), (1, false), (97, true), (174, true), (10, true), (20, true), (11, true), (27, false), (207, false), (9, true), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 267 then [(22, false), (23, false), (97, true), (121, true), (10, true), (16, false), (11, true), (27, false), (140, true), (34, true), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 268 then [(97, true), (27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 269 then [(27, false), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false), (29, false)] else
  bif i == 270 then [(110, false), (22, false), (23, false), (97, false), (16, false), (27, true), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false)] else
  bif i == 271 then [(173, true), (33, true), (31, false), (201, true), (25, true), (23, false), (20, true), (16, false), (27, true), (208, true)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 272 then [(139, true), (8, true), (4, true), (91, false), (11, true), (22, false), (97, false), (10, true), (18, false), (12, false), (24, false)] else
  bif i == 273 then [(173, true), (25, true), (29, true), (22, false), (23, false), (20, true), (16, false), (27, true), (14, false), (19, false), (208, true)] else
  bif i == 274 then [(11, true), (22, false), (23, false), (97, false), (16, false), (27, true), (207, false), (14, false), (19, false), (18, false), (12, false), (435, false), (24, false)] else
  bif i == 275 then [(21, false), (13, true), (11, false), (23, false), (9, false), (24, false), (139, true), (22, false), (16, false), (14, false), (19, false), (18, false), (12, false)] else
  bif i == 276 then [(2, true), (98, true), (16, false), (9, false), (12, false), (80, true), (7, true)] else
  bif i == 277 then [(5, true), (4, true), (7, true), (98, true), (9, false), (12, false)] else
  bif i == 278 then [(200, true), (40, true), (8, false), (29, false), (34, true), (26, false), (17, false)] else
  bif i == 279 then [(49, true), (54, true), (42, false), (282, false), (50, false), (46, true), (436, true), (44, false)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 280 then [(305, false), (54, false), (56, true), (37, false), (52, true), (30, false), (282, false), (436, true), (44, false)] else
  bif i == 281 then [(296, false), (37, false), (436, true), (282, false), (44, false), (30, false), (52, true)] else
  bif i == 282 then [(54, true), (47, false), (42, false), (49, false), (35, false), (28, false), (46, false), (58, true), (51, false), (37, false), (52, true), (282, false), (436, true), (44, false)] else
  bif i == 283 then [(42, false), (49, false), (35, false), (28, false), (51, false), (37, false), (52, true), (30, false), (282, false), (436, true), (44, false)] else
  bif i == 284 then [(56, true), (48, false), (53, false), (410, true), (54, false), (49, false), (35, false), (46, false), (58, true), (51, false), (44, false)] else
  bif i == 285 then [(47, false), (272, true), (39, false), (48, false), (35, false), (46, false), (51, false)] else
  bif i == 286 then [(48, true), (56, false), (53, false), (296, true), (44, false)] else
  bif i == 287 then [(410, true), (50, false), (58, true), (54, false), (53, false), (61, true), (48, false), (51, false)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 272 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 288 then [(57, false), (305, true), (328, true), (42, true), (37, false), (35, false), (48, false), (49, false), (46, false), (51, false), (52, true)] else
  bif i == 289 then [(45, true), (282, true), (42, true), (37, false), (35, false), (49, false), (46, false)] else
  bif i == 290 then [(34, true), (33, false), (56, false), (54, false), (53, false), (32, true), (38, false), (41, false), (282, false), (37, false), (49, false), (46, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 291 then [(25, false), (31, true), (34, false), (33, false), (61, true), (54, false), (53, false), (200, false), (41, false), (282, false), (37, false), (49, false), (46, false), (50, false), (48, false), (51, false)] else
  bif i == 292 then [(29, true), (436, true), (31, true), (189, true), (34, false), (61, true), (54, false), (53, false), (41, false), (282, false), (46, false), (37, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 293 then [(185, false), (29, false), (25, true), (125, false), (35, false), (22, true), (28, false), (34, false), (200, false), (38, false), (33, false), (54, false), (53, false), (41, false), (435, false), (37, false), (49, false), (48, false), (44, false)] else
  bif i == 294 then [(28, false), (264, true), (38, false), (33, false), (56, false), (54, false), (53, false), (41, false), (39, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 295 then [(201, true), (28, true), (34, false), (32, true), (33, false), (56, false), (54, false), (53, false), (41, false), (282, false), (208, true), (46, false), (37, false), (50, false), (48, false), (51, false), (44, false)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 296 then [(38, false), (33, false), (56, false), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 297 then [(38, true), (39, true), (45, true), (42, true), (46, false), (49, false)] else
  bif i == 298 then [(43, false), (25, false), (34, false), (33, true), (61, true), (36, true), (54, false), (53, false), (38, false), (41, false), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false)] else
  bif i == 299 then [(56, false), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 300 then [(188, true), (34, false), (436, true), (40, false), (56, true), (54, false), (53, false), (38, false), (41, false), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 301 then [(34, false), (40, false), (33, true), (56, true), (54, false), (53, false), (38, false), (41, false), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 302 then [(33, true), (264, true), (201, true), (34, true), (48, false), (44, false)] else
  bif i == 303 then [(32, false), (40, false), (201, true), (34, true), (38, false), (41, false), (48, false), (44, false)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 304 then [(410, true), (35, false), (315, true), (56, true), (293, true), (54, false), (53, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 305 then [(35, false), (436, true), (56, true), (293, true), (54, false), (53, false), (41, false), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 306 then [(436, true), (201, true), (34, true), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 307 then [(436, false), (34, true), (38, false), (41, false), (46, false), (37, false), (51, false), (44, false)] else
  bif i == 308 then [(36, false), (188, true), (207, false), (35, true), (436, true), (34, true), (53, false), (39, true), (45, true), (282, false), (42, true), (46, false), (49, false), (50, false), (48, false), (51, false)] else
  bif i == 309 then [(34, true), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 310 then [(201, false), (436, true), (35, true), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 311 then [(410, true), (64, true), (32, false), (315, true), (363, false), (56, true), (293, true), (54, false), (53, false), (41, false), (46, false), (49, false), (50, false), (48, false), (51, false)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 312 then [(36, true), (436, true), (35, true), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 313 then [(314, true), (189, true), (31, true), (411, true), (34, false), (56, true), (54, false), (41, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 314 then [(58, true), (65, true), (57, false), (60, true), (410, true), (189, true), (40, false), (264, true), (34, false), (56, true), (54, false), (53, false), (38, false), (41, false), (46, false), (37, false), (49, false), (51, false), (44, false)] else
  bif i == 315 then [(436, true), (54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 316 then [(30, true), (33, false), (40, false), (436, false), (34, false), (41, false), (46, false), (37, false), (51, false)] else
  bif i == 317 then [(40, false), (436, false), (34, false), (56, true), (54, false), (53, false), (38, false), (41, false), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 318 then [(54, false), (53, false), (39, true), (45, true), (282, false), (46, false), (37, false), (49, false), (50, false), (48, false), (51, false), (44, false)] else
  bif i == 319 then [(33, true), (207, true), (37, false), (38, false), (41, false), (51, false), (46, false), (34, false), (44, false)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 304 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 288 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 320 then [(20, true), (29, false), (168, false), (25, true), (22, true), (28, false), (125, false), (36, false), (207, false), (33, false), (435, false), (38, false), (41, false), (53, false), (37, false), (46, false), (34, false), (48, false)] else
  bif i == 321 then [(28, false), (30, true), (36, false), (207, false), (264, true), (33, false), (435, false), (38, false), (41, false), (53, false), (37, false), (39, true), (46, false), (34, false), (48, false)] else
  bif i == 322 then [(30, true), (36, false), (207, false), (264, true), (33, false), (38, false), (282, false), (41, false), (53, false), (37, false), (39, true), (46, false), (49, false), (34, false), (48, false)] else
  bif i == 323 then [(22, false), (25, true), (28, true), (30, false), (36, false), (207, false), (40, false), (44, false), (33, false), (435, false), (38, false), (37, false), (46, false), (49, false), (34, false)] else
  bif i == 324 then [(25, true), (28, true), (30, false), (36, false), (207, false), (40, false), (44, false), (33, false), (435, false), (38, false), (41, false), (37, false), (46, false), (49, false), (34, false)] else
  bif i == 325 then [(28, true), (30, false), (36, false), (207, false), (40, false), (44, false), (33, false), (435, false), (38, false), (41, false), (37, false), (46, false), (49, false), (34, false)] else
  bif i == 326 then [(25, false), (22, true), (31, true), (28, false), (189, true), (36, false), (207, false), (44, false), (33, false), (435, false), (38, false), (41, false), (37, false), (39, true), (49, false), (34, false), (48, false)] else
  bif i == 327 then [(20, true), (29, false), (25, true), (125, false), (22, true), (28, false), (30, false), (36, false), (207, false), (44, false), (33, false), (435, false), (38, false), (41, false), (53, false), (37, false), (46, false), (34, false), (48, false)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 328 then [(23, false), (20, false), (223, true), (29, false), (26, false), (24, false), (167, false), (28, false), (296, true), (30, false), (207, false), (40, false), (44, false), (33, false), (38, false), (282, false), (37, false), (46, false), (49, false), (48, false)] else
  bif i == 329 then [(18, true), (168, false), (23, true), (12, true), (20, false), (176, true), (29, false), (26, false), (24, false), (25, true), (28, false), (207, false), (435, false), (37, false), (46, false), (34, false)] else
  bif i == 330 then [(19, false), (8, true), (18, false), (139, true), (12, true), (20, false), (29, false), (24, false), (28, false), (38, false), (37, false), (46, false), (34, false)] else
  bif i == 331 then [(20, false), (29, false), (25, true), (28, false), (30, false), (44, false), (40, false), (36, false), (207, false), (33, false), (38, false), (282, false), (37, false), (46, false), (49, false), (34, false), (48, false)] else
  bif i == 332 then [(168, false), (98, true), (176, true), (53, true), (20, true), (29, false), (25, true), (28, false), (296, true), (52, true), (435, false), (282, false), (40, false), (207, false), (33, false), (38, false), (37, false), (281, false), (46, false), (34, false)] else
  bif i == 333 then [(30, false), (40, false), (36, false), (207, false), (33, false), (38, false), (41, false), (37, false), (39, true), (46, false), (49, false), (34, false), (48, false)] else
  bif i == 334 then [(28, false), (53, true), (30, true), (264, true), (52, true), (435, false), (282, false), (40, false), (36, false), (207, false), (33, false), (38, false), (41, false), (37, false), (281, false), (39, true), (46, false), (34, false), (48, false)] else
  bif i == 335 then [(40, false), (36, false), (207, false), (33, false), (38, false), (41, false), (37, false), (39, true), (46, false), (49, false), (34, false), (48, false)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 328 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 336 then [(44, false), (138, true), (20, true), (29, false), (27, false), (25, true), (26, true), (31, false), (435, false), (206, false), (207, false), (33, false), (38, false)] else
  bif i == 337 then [(189, true), (31, false), (435, false), (28, true), (30, true), (276, true), (36, false), (206, false), (207, false), (45, true), (33, false), (38, false), (41, false), (46, false), (34, false), (48, false)] else
  bif i == 338 then [(15, true), (138, true), (20, true), (25, true), (29, false), (44, false), (26, true), (31, false), (435, false), (207, false), (33, false), (38, false)] else
  bif i == 339 then [(88, false), (138, true), (22, false), (44, false), (24, false), (31, false), (33, false), (38, false)] else
  bif i == 340 then [(20, true), (29, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false), (41, false), (37, false), (39, true), (46, false), (34, false), (48, false)] else
  bif i == 341 then [(21, true), (175, true), (23, true), (26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 342 then [(138, true), (18, false), (19, false), (17, true), (21, false), (25, false), (29, false), (24, false), (31, false)] else
  bif i == 343 then [(174, true), (19, true), (22, false), (17, true), (21, false), (139, true), (26, true), (28, false), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (435, false), (36, false)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 344 then [(22, false), (21, false), (175, true), (139, true), (26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false)] else
  bif i == 345 then [(175, true), (23, true), (26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 346 then [(23, true), (26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 347 then [(137, true), (23, false), (26, true), (28, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (207, false), (33, false), (38, false)] else
  bif i == 348 then [(22, true), (21, true), (175, true), (23, false), (26, true), (28, false), (197, false), (25, false), (15, false), (29, false), (223, true), (24, false), (44, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 349 then [(21, true), (26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 350 then [(19, true), (167, false), (17, true), (175, true), (18, true), (23, false), (26, true), (28, false), (223, true), (24, false), (435, false), (207, false)] else
  bif i == 351 then [(11, false), (10, true), (12, true), (20, false), (19, false), (17, true), (21, false), (139, true), (23, false), (15, false), (29, false), (24, false)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 344 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 352 then [(20, false), (19, false), (17, true), (21, false), (139, true), (23, false), (28, false), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (435, false), (36, false)] else
  bif i == 353 then [(11, true), (127, true), (7, true), (138, true), (19, false), (17, true), (21, false), (29, false), (24, false), (31, false), (38, false)] else
  bif i == 354 then [(26, true), (197, false), (25, false), (15, false), (29, false), (24, false), (44, false), (31, false), (435, false), (36, false), (207, false), (33, false), (38, false)] else
  bif i == 355 then [(37, true), (46, true), (42, true), (282, false), (39, true), (43, true), (26, false), (28, false), (44, false), (436, true), (33, false), (38, false)] else
  bif i == 356 then [(41, true), (42, true), (47, true), (43, true), (44, false), (36, false), (436, true), (33, false)] else
  bif i == 357 then [(11, true), (10, true), (20, false), (12, true), (19, false), (17, true), (139, true), (26, false), (24, false)] else
  bif i == 358 then [(410, true), (55, false), (62, true), (56, false), (51, false), (305, true), (364, false), (60, true), (57, true), (49, false), (48, false), (50, false)] else
  bif i == 359 then [(410, true), (305, true), (55, false), (56, false), (51, false), (57, true), (49, false), (48, false), (41, false), (29, false), (39, false), (45, false), (28, false), (50, false), (40, false), (44, false), (31, false), (38, false)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 360 then [(61, true), (53, false), (59, true), (54, false), (60, true), (55, false), (62, true), (56, false), (51, false), (57, true), (411, true), (45, false), (50, false)] else
  bif i == 361 then [(72, true), (71, true), (397, true), (59, true), (67, true), (60, true), (57, true), (48, false), (411, true), (28, false), (38, false)] else
  bif i == 362 then [(36, true), (435, false), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (33, false), (38, false)] else
  bif i == 363 then [(305, false), (410, true), (310, true), (281, false), (28, false), (57, true), (357, false), (48, false), (436, true), (60, true), (55, false), (46, true), (51, false), (49, false), (47, true), (50, false), (38, false)] else
  bif i == 364 then [(208, true), (33, false), (48, false), (55, false), (34, false), (46, true), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 365 then [(33, false), (48, false), (55, false), (34, false), (46, true), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 366 then [(53, true), (297, true), (435, true), (54, true), (48, false), (55, false), (46, true), (51, false), (49, false), (47, true), (41, false), (45, false), (50, false), (40, false)] else
  bif i == 367 then [(435, true), (54, true), (48, false), (55, false), (46, true), (51, false), (49, false), (41, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 360 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 368 then [(33, true), (208, true), (48, false), (35, true), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (40, false), (44, false), (38, false)] else
  bif i == 369 then [(53, false), (54, true), (48, false), (55, false), (46, true), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 370 then [(54, true), (48, false), (55, false), (46, true), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 371 then [(315, false), (328, true), (410, false), (197, false), (48, false), (35, true), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (40, false), (44, false), (38, false)] else
  bif i == 372 then [(208, true), (43, false), (197, false), (48, false), (35, true), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (40, false), (44, false), (38, false)] else
  bif i == 373 then [(281, true), (54, false), (48, false), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 374 then [(61, false), (31, false), (28, false), (397, true), (411, true), (57, true), (59, true), (48, false), (60, true), (55, false), (51, false), (49, false), (41, false), (39, false), (50, false), (38, false)] else
  bif i == 375 then [(54, false), (48, false), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 376 then [(48, false), (55, false), (51, false), (49, false), (41, false), (39, false), (45, false), (50, false), (40, false), (44, false), (38, false)] else
  bif i == 377 then [(46, false), (27, true), (208, true), (35, true), (51, false), (49, false), (41, false), (39, false), (40, false), (44, false)] else
  bif i == 378 then [(396, true), (56, false), (53, false), (57, true), (410, true), (60, true), (55, false), (51, false), (49, false), (50, false)] else
  bif i == 379 then [(61, true), (58, false), (410, true), (364, true), (56, false), (57, false), (55, false), (51, false), (49, false), (45, false), (50, false), (40, false)] else
  bif i == 380 then [(397, true), (69, true), (63, false), (61, false), (58, false), (358, true), (354, true), (56, false), (60, true), (55, false), (51, false), (49, false)] else
  bif i == 381 then [(63, false), (61, false), (58, false), (410, true), (358, true), (354, true), (56, false), (57, false), (60, true), (55, false), (51, false), (49, false), (45, false), (50, false)] else
  bif i == 382 then [(58, false), (410, true), (364, true), (56, false), (57, false), (55, false), (51, false), (49, false), (45, false), (50, false), (40, false)] else
  bif i == 383 then [(396, true), (66, true), (73, true)] else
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
  bif i == 384 then [(396, true), (73, true), (67, true)] else
  bif i == 385 then [(42, true), (281, true), (43, true)] else
  bif i == 386 then [(40, true), (50, false), (282, true), (42, true), (43, true), (47, false)] else
  bif i == 387 then [(50, false), (60, false), (282, true), (55, false), (42, true), (43, true), (45, false), (47, false)] else
  bif i == 388 then [(32, true), (207, true), (31, false), (27, true), (37, false), (40, false), (44, false)] else
  bif i == 389 then [(27, false), (36, true), (41, false), (436, false), (47, false), (30, false), (42, false), (37, false)] else
  bif i == 390 then [(28, true), (189, true), (32, true), (36, true), (29, true), (39, false), (208, true), (35, false), (37, false)] else
  bif i == 391 then [(21, true), (157, true), (175, true), (23, true), (22, true), (18, true), (30, false), (35, false), (40, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 392 then [(50, false), (43, false), (47, true), (41, false), (282, false), (39, false), (32, false), (48, true), (36, false), (29, false), (25, false), (26, false), (34, false), (42, false)] else
  bif i == 393 then [(35, false), (32, false), (37, true), (45, false), (36, false), (29, false), (24, false), (25, false), (26, false), (34, false), (30, false), (42, false)] else
  bif i == 394 then [(43, false), (41, false), (40, false), (47, true), (282, false), (35, true), (28, true), (45, false), (48, true), (36, false), (281, false), (29, false), (24, false), (25, false), (26, false)] else
  bif i == 395 then [(207, true), (39, false), (41, false), (47, true), (282, false), (35, true), (28, true), (45, false), (48, true), (36, false), (281, false), (29, false), (24, false), (25, false), (26, false), (34, false), (42, false)] else
  bif i == 396 then [(41, false), (40, false), (47, true), (44, true), (282, false), (35, true), (28, true), (32, false), (45, false), (37, true), (48, true), (36, false), (281, false), (29, false), (24, false), (25, false), (26, false), (34, false), (42, false)] else
  bif i == 397 then [(40, false), (47, true), (44, true), (282, false), (35, true), (28, true), (32, false), (37, true), (48, true), (36, false), (29, false), (24, false), (25, false), (38, true), (26, false), (34, false), (42, false)] else
  bif i == 398 then [(47, true), (44, true), (282, false), (35, true), (28, true), (32, false), (37, true), (48, true), (36, false), (29, false), (24, false), (25, false), (38, true), (26, false), (34, false), (42, false)] else
  bif i == 399 then [(54, true), (315, true), (56, true), (51, false), (49, false), (58, true), (50, false), (436, true), (40, false), (282, false), (45, false), (48, true)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 400 then [(51, false), (49, false), (58, true), (50, false), (27, false), (436, true), (41, false), (40, false), (47, false), (282, false), (45, false), (48, true), (36, false), (29, false), (42, false)] else
  bif i == 401 then [(410, true), (54, false), (27, false), (305, true), (309, true), (52, false), (49, false), (58, true), (50, false), (46, false), (39, false), (41, false), (47, false), (45, false), (36, false), (26, false)] else
  bif i == 402 then [(54, false), (27, false), (309, true), (52, false), (49, false), (51, true), (58, true), (50, false), (46, false), (39, false), (436, true), (41, false), (40, false), (47, false), (45, false), (282, false), (36, false), (26, false)] else
  bif i == 403 then [(54, true), (305, true), (315, true), (52, false), (49, false), (58, true), (50, false), (46, false), (436, true), (41, false), (47, false), (45, false), (282, false)] else
  bif i == 404 then [(52, false), (49, false), (51, true), (58, true), (50, false), (46, false), (33, true), (44, true), (39, false), (436, true), (41, false), (40, false), (47, false), (45, false), (38, true), (282, false), (37, true), (36, false), (29, false), (26, false), (34, false)] else
  bif i == 405 then [(51, true), (50, false), (44, true), (436, true), (41, false), (40, false), (47, false), (48, true), (45, false), (38, true), (282, false), (37, true), (36, false), (29, false), (26, false), (34, false), (42, false)] else
  bif i == 406 then [(52, true), (56, true), (331, true), (58, true), (436, true), (48, true), (282, false), (29, false)] else
  bif i == 407 then [(27, true), (28, true), (50, false), (31, true), (33, true), (40, false), (45, false), (208, true)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 408 then [(50, false), (44, true), (436, true), (41, false), (40, false), (47, false), (48, true), (45, false), (38, true), (282, false), (37, true), (36, false), (29, false), (26, false), (34, false), (42, false)] else
  bif i == 409 then [(51, false), (58, true), (52, false), (46, false), (296, false), (49, false), (436, true), (41, false), (282, false), (36, false)] else
  bif i == 410 then [(58, true), (46, false), (47, false), (296, false), (49, false), (436, true), (41, false), (282, false), (36, false), (26, false)] else
  bif i == 411 then [(50, true), (436, true), (41, false), (48, true), (282, false), (36, false), (29, false), (26, false), (34, false), (42, false)] else
  bif i == 412 then [(55, true), (57, false), (49, false), (52, false), (56, true), (51, false), (58, true), (46, false), (50, false), (436, true), (282, false)] else
  bif i == 413 then [(44, true), (42, false), (54, false), (57, false), (47, false), (49, false), (52, false), (56, true), (51, false), (58, true), (46, false), (50, false), (436, true), (48, true), (282, false)] else
  bif i == 414 then [(63, true), (30, false), (68, true), (40, false), (59, true), (44, false), (62, true), (42, false), (54, false), (55, false), (49, false), (52, false), (56, true), (58, true), (50, false), (411, true)] else
  bif i == 415 then [(63, false), (397, true), (347, false), (37, false), (54, false), (55, false), (57, false), (47, false), (49, false), (52, false), (51, false), (46, false), (39, false), (411, true), (41, false)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 400 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 416 then [(45, true), (42, true), (54, false), (55, false), (57, false), (47, false), (49, false), (52, false), (51, false), (58, true), (46, false), (50, false), (39, false), (411, true), (41, false), (208, true), (36, false)] else
  bif i == 417 then [(42, true), (54, false), (57, false), (47, false), (49, false), (52, false), (51, false), (58, true), (46, false), (50, false), (39, false), (436, true), (41, false), (282, false), (36, false)] else
  bif i == 418 then [(54, false), (57, false), (49, false), (52, false), (51, false), (58, true), (46, false), (50, false), (436, true), (41, false), (48, true), (282, false), (36, false)] else
  bif i == 419 then [(57, false), (49, false), (52, false), (51, false), (58, true), (46, false), (50, false), (436, true), (41, false), (48, true), (282, false), (36, false)] else
  bif i == 420 then [(54, true), (56, true), (57, true), (49, false), (52, false), (51, false), (58, true), (50, false), (436, true), (282, false)] else
  bif i == 421 then [(396, true), (60, false), (47, false), (61, false), (55, false), (314, true), (54, false), (56, true), (57, true), (39, false), (50, false), (411, true)] else
  bif i == 422 then [(56, true), (57, true), (49, false), (52, false), (51, false), (58, true), (46, false), (50, false), (436, true), (282, false)] else
  bif i == 423 then [(63, true), (357, true), (314, true), (55, false), (60, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (50, false), (411, true)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 424 then [(61, false), (63, false), (365, true), (314, true), (46, false), (55, false), (60, false), (47, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (58, true), (50, false), (411, true)] else
  bif i == 425 then [(357, true), (365, true), (314, true), (46, false), (55, false), (60, false), (47, false), (54, false), (56, false), (57, true), (39, false), (49, false), (52, false), (51, false), (58, true), (50, false), (411, true)] else
  bif i == 426 then [(61, true), (63, true), (397, true), (47, false), (46, false), (296, true), (55, false), (60, false), (54, false), (56, false), (57, true), (39, false), (49, false), (52, false), (50, false), (411, true)] else
  bif i == 427 then [(61, false), (397, true), (55, false), (60, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (50, false), (436, true), (282, false)] else
  bif i == 428 then [(357, false), (55, false), (60, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (50, false), (436, true), (282, false)] else
  bif i == 429 then [(55, false), (60, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (50, false), (436, true), (282, false)] else
  bif i == 430 then [(60, false), (54, false), (56, false), (57, true), (49, false), (52, false), (51, false), (50, false), (436, true), (282, false)] else
  bif i == 431 then [(282, false), (55, true), (60, true), (48, true), (58, true), (54, false), (57, true), (52, false), (50, false), (436, true)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 424 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 432 then [(315, true), (51, true), (46, false), (282, true), (55, true), (54, false), (56, false), (49, false), (52, false), (50, false)] else
  bif i == 433 then [(347, false), (41, false), (40, false), (281, false), (47, false), (46, false), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 434 then [(61, false), (59, false), (41, false), (40, false), (281, false), (47, false), (46, false), (282, true), (55, true), (60, true), (346, false), (54, false), (56, false), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 435 then [(44, true), (42, false), (43, true), (38, true), (47, false), (46, false), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 436 then [(44, false), (38, true), (47, false), (46, false), (282, true), (55, true), (60, true), (48, true), (58, true), (54, false), (56, false), (57, true), (49, false), (50, false), (436, true)] else
  bif i == 437 then [(38, true), (47, false), (46, false), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 438 then [(47, false), (46, false), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 439 then [(38, false), (315, false), (46, false), (282, true), (308, false), (60, true), (58, true), (54, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 440 then [(46, false), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 441 then [(44, true), (38, true), (46, true), (282, true), (55, true), (60, true), (329, true), (54, false), (56, false), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 442 then [(38, true), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 443 then [(316, true), (281, true), (347, false), (44, false), (38, false), (46, true), (55, true), (60, true), (48, true), (54, false), (56, false), (49, false), (50, false), (436, true)] else
  bif i == 444 then [(44, false), (38, false), (46, true), (55, true), (60, true), (48, true), (58, true), (54, false), (56, false), (57, true), (49, false), (50, false), (436, true)] else
  bif i == 445 then [(316, true), (435, false), (411, true), (45, false), (281, true), (44, true), (38, false), (46, true), (55, true), (60, true), (39, false), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false)] else
  bif i == 446 then [(281, true), (55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 447 then [(55, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 440 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 416 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 448 then [(410, true), (298, true), (281, false), (46, true), (55, false), (60, true), (48, true), (58, true), (54, false), (57, true), (49, false), (52, false), (436, true)] else
  bif i == 449 then [(59, true), (51, false), (411, true), (55, false), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false)] else
  bif i == 450 then [(281, false), (46, true), (60, true), (54, false), (56, false), (57, true), (49, false), (52, false), (50, false), (436, true)] else
  bif i == 451 then [(55, true), (50, false), (46, true), (327, true), (51, false), (47, false)] else
  bif i == 452 then [(280, true), (51, false), (47, false), (49, false)] else
  bif i == 453 then [(24, false), (11, true), (12, true), (28, false), (31, false), (29, false), (20, true), (66, false), (15, true), (69, false), (27, false), (208, false), (38, false), (41, false), (49, false), (52, false), (53, false), (54, false), (48, false), (39, false)] else
  bif i == 454 then [(435, true), (42, false), (411, true), (35, true), (51, false), (46, false), (59, true), (34, true), (37, true), (57, true), (45, true), (41, false), (52, false), (53, false), (54, false), (48, false), (308, true), (39, false), (43, false)] else
  bif i == 455 then [(42, false), (44, false), (37, true), (57, true), (41, false), (314, true), (39, false), (43, false), (47, false)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 456 then [(44, false), (37, true), (57, true), (41, false), (314, true), (39, false), (43, false), (47, false)] else
  bif i == 457 then [(411, true), (55, false), (50, false), (56, true), (58, true), (57, true), (49, false), (52, false), (54, false), (43, false)] else
  bif i == 458 then [(41, false), (27, false), (29, false), (201, true), (33, true), (38, false), (55, false), (48, false)] else
  bif i == 459 then [(168, false), (175, true), (16, true), (23, false), (22, false), (436, false), (206, false)] else
  bif i == 460 then [(24, false), (21, false), (175, true), (188, true), (26, true), (30, false), (25, true), (436, false), (206, false), (34, false), (29, false), (39, false), (43, false)] else
  bif i == 461 then [(21, false), (188, true), (28, false), (30, false), (25, true), (35, false), (436, false), (206, false), (34, false), (29, false), (38, false), (39, false), (43, false)] else
  bif i == 462 then [(168, false), (21, true), (157, true), (175, true), (28, false), (139, true), (23, false), (22, false), (436, false), (206, false)] else
  bif i == 463 then [(28, false), (30, false), (25, true), (35, false), (436, false), (33, true), (34, false), (29, false), (38, false), (39, false), (43, false)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 456 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 464 then [(30, false), (25, true), (35, false), (436, false), (33, true), (34, false), (29, false), (38, false), (39, false), (43, false)] else
  bif i == 465 then [(25, true), (35, false), (436, false), (33, true), (34, false), (29, false), (38, false), (39, false), (43, false)] else
  bif i == 466 then [(173, true), (26, true), (32, false), (34, false), (29, false), (39, false)] else
  bif i == 467 then [(27, true), (22, false), (30, true), (25, false), (207, true), (33, true)] else
  bif i == 468 then [(23, true), (25, false), (436, false), (164, false), (19, true), (206, false), (29, false)] else
  bif i == 469 then [(30, true), (23, false), (25, false), (22, false), (436, false), (167, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 470 then [(35, true), (23, false), (25, false), (22, false), (207, true), (33, true), (29, false)] else
  bif i == 471 then [(13, false), (38, true), (138, true), (32, false), (31, false), (21, false), (15, false), (18, false), (23, false), (25, false), (22, false), (29, false)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 472 then [(15, false), (18, false), (23, false), (25, false), (208, true), (139, true), (22, false), (436, false), (167, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 473 then [(13, true), (20, false), (21, false), (15, true), (18, false), (23, false), (139, true), (22, false), (29, false)] else
  bif i == 474 then [(25, false), (436, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 475 then [(20, false), (15, true), (436, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 476 then [(15, true), (436, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 477 then [(17, false), (16, false), (138, true), (21, false), (18, false), (15, false), (23, false), (25, true), (22, false), (436, false), (29, false)] else
  bif i == 478 then [(16, false), (20, true), (15, false), (25, true), (436, false), (164, false), (19, true), (206, false), (29, false)] else
  bif i == 479 then [(20, true), (15, false), (25, true), (436, false), (164, false), (19, true), (206, false), (29, false)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 480 then [(21, false), (108, false), (138, true), (18, false), (20, false), (175, true), (23, false), (25, true), (139, true), (22, false)] else
  bif i == 481 then [(138, true), (24, true), (18, false), (20, false), (15, false), (157, true), (175, true), (25, true), (139, true), (22, false), (436, false), (19, true), (206, false), (29, false)] else
  bif i == 482 then [(18, false), (436, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 483 then [(436, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 484 then [(17, true), (21, false), (138, true), (20, false), (96, false), (15, false), (23, false)] else
  bif i == 485 then [(108, true), (17, false), (98, true), (20, false), (15, false), (22, false)] else
  bif i == 486 then [(9, false), (17, false), (138, true), (20, false), (15, false), (23, false), (22, false)] else
  bif i == 487 then [(11, false), (16, false), (21, false), (138, true), (20, false), (15, false), (23, false), (22, false), (29, false)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 488 then [(21, false), (25, true), (138, true), (18, true), (20, false), (15, false), (23, false), (22, false), (206, false), (29, false)] else
  bif i == 489 then [(11, true), (17, false), (138, true), (20, false), (15, false), (22, false), (29, false)] else
  bif i == 490 then [(17, false), (138, true), (20, false), (15, false), (23, false), (22, false), (29, false)] else
  bif i == 491 then [(5, true), (168, true), (207, true), (38, true), (3, true), (9, false), (8, true), (10, false), (12, false), (25, true), (16, false), (98, true), (20, false), (23, false), (22, false), (29, false)] else
  bif i == 492 then [(126, true), (12, false), (11, false), (25, true), (138, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (29, false)] else
  bif i == 493 then [(32, false), (45, true), (168, true), (34, false), (277, true), (2, false), (4, false), (14, false), (5, false), (12, false), (25, true), (20, false), (23, false), (22, false), (29, false)] else
  bif i == 494 then [(12, false), (11, false), (25, true), (138, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 495 then [(7, true), (17, true), (98, true), (138, true), (20, false), (15, false), (22, false), (29, false)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 496 then [(11, false), (25, true), (138, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 497 then [(11, true), (17, true), (127, true), (138, true), (20, false), (15, false), (22, false)] else
  bif i == 498 then [(126, true), (13, true), (25, false), (138, true), (20, false), (15, false), (23, false), (22, false), (164, false), (29, false)] else
  bif i == 499 then [(9, false), (208, true), (25, false), (138, true), (20, false), (15, false), (23, false), (22, false), (436, true), (164, false), (33, true), (29, false)] else
  bif i == 500 then [(138, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 501 then [(126, true), (9, true), (17, true)] else
  bif i == 502 then [(175, false), (30, true), (25, false), (11, false), (138, false), (20, false), (23, false), (22, false), (206, false), (33, true), (29, false)] else
  bif i == 503 then [(25, false), (109, true), (97, false), (9, true), (11, false), (17, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (167, false), (19, true), (206, false), (33, true), (29, false)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 504 then [(207, false), (21, false), (25, true), (97, false), (9, true), (11, false), (17, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 505 then [(435, true), (207, true), (15, false), (23, false), (22, false), (29, false)] else
  bif i == 506 then [(21, false), (25, true), (10, false), (97, false), (9, true), (11, false), (17, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (206, false), (33, true), (29, false)] else
  bif i == 507 then [(175, false), (138, false), (15, false), (23, false), (22, false), (206, false), (29, false)] else
  bif i == 508 then [(127, true), (120, false), (97, false), (9, true), (11, false), (17, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (167, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 509 then [(139, false), (220, false), (174, false), (15, false), (23, false), (22, false), (29, false)] else
  bif i == 510 then [(97, false), (9, true), (11, false), (17, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 511 then [(9, true), (11, false), (17, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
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
  bif i == 512 then [(26, false), (28, true), (12, false), (207, true), (1, false), (21, false), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 513 then [(97, true), (9, false), (11, false), (17, true), (139, true), (21, false), (175, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 514 then [(25, false), (207, true), (21, false), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 515 then [(207, true), (127, true), (9, false), (11, false), (17, true), (139, true), (21, false), (168, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 516 then [(26, false), (435, true), (127, true), (9, false), (11, false), (17, true), (139, true), (21, false), (208, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 517 then [(35, true), (28, false), (27, true), (25, false), (208, true), (22, false), (33, true)] else
  bif i == 518 then [(28, false), (27, true), (25, false), (47, true), (435, true), (208, true), (20, false), (15, false), (22, false), (33, true), (29, false)] else
  bif i == 519 then [(36, false), (435, true), (15, false), (22, false), (29, false)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 520 then [(11, false), (17, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 521 then [(36, true), (27, true), (28, true), (24, true), (175, true), (208, true), (18, true), (20, false), (15, false), (23, false), (33, true), (29, false)] else
  bif i == 522 then [(27, true), (28, true), (21, false), (175, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 523 then [(435, false), (25, true), (28, true), (11, true), (17, true), (139, true), (21, false), (168, true), (138, false), (174, false), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 524 then [(28, true), (11, true), (17, true), (139, true), (21, false), (175, true), (138, false), (174, false), (18, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 525 then [(435, true), (32, true), (26, false), (27, false), (208, true), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 526 then [(27, false), (28, false), (11, true), (17, true), (139, true), (168, true), (157, true), (208, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (33, true), (29, false)] else
  bif i == 527 then [(207, true), (27, true), (28, false), (11, true), (17, true), (139, true), (21, false), (168, true), (20, false), (15, false), (23, false), (22, false), (33, true), (29, false)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 528 then [(25, true), (36, true), (38, false), (27, true), (24, true), (168, true), (208, true), (23, false), (33, true)] else
  bif i == 529 then [(17, true), (18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 530 then [(18, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 531 then [(208, true), (25, false), (36, true), (27, true), (20, false), (15, false), (23, false), (22, false), (33, true)] else
  bif i == 532 then [(138, true), (157, true), (18, false), (20, false), (15, false), (23, false), (22, false), (19, true), (29, false)] else
  bif i == 533 then [(17, true), (16, false), (21, false), (128, true), (139, true), (18, false), (20, false), (15, false), (23, false), (22, false)] else
  bif i == 534 then [(25, false), (435, true), (27, true), (18, false), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (33, true), (29, false)] else
  bif i == 535 then [(17, false), (25, true), (220, false), (435, true), (27, true), (18, false), (20, false), (15, false), (23, false), (22, false), (167, false), (19, true), (206, false), (33, true), (29, false)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 536 then [(120, true), (17, true), (18, false), (20, false), (22, false)] else
  bif i == 537 then [(174, false), (16, false), (175, true), (222, true), (17, true), (25, true), (220, false), (36, true), (38, false), (27, true), (18, false), (20, false), (15, false), (23, false), (22, false), (19, true), (33, true), (29, false)] else
  bif i == 538 then [(16, false), (175, true), (222, true), (17, true), (25, true), (220, false), (36, true), (38, false), (27, true), (18, false), (20, false), (15, false), (23, false), (22, false), (173, false), (19, true), (33, true), (29, false)] else
  bif i == 539 then [(174, true), (16, true), (13, false), (17, true), (25, true), (36, true), (38, false), (27, true), (18, false), (20, false), (23, false), (164, false), (19, true), (33, true)] else
  bif i == 540 then [(16, true), (13, false), (435, true), (27, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 541 then [(222, true), (16, false), (17, true), (25, true), (36, true), (207, false), (38, false), (27, true), (18, false), (20, false), (15, false), (23, false), (22, false), (173, false), (19, true), (33, true), (29, false)] else
  bif i == 542 then [(13, false), (435, true), (27, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 543 then [(127, true), (16, true), (121, false), (13, true), (126, false), (120, false), (25, true), (220, false), (18, false), (20, false), (15, false), (23, false), (22, false), (19, true), (29, false)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 536 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 544 then [(139, true), (108, false), (127, false), (16, true), (13, true), (17, true), (18, false), (20, false), (15, false), (22, false), (29, false)] else
  bif i == 545 then [(435, true), (27, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 546 then [(36, true), (221, true), (25, true), (435, false), (27, true), (23, false), (164, false), (19, true), (33, true), (29, false)] else
  bif i == 547 then [(207, false), (16, true), (25, true), (17, true), (435, false), (18, false), (20, false), (23, false), (22, false), (173, false), (19, true)] else
  bif i == 548 then [(174, true), (207, true), (25, true), (27, true), (20, false), (164, false), (19, true), (33, true), (29, false)] else
  bif i == 549 then [(26, false), (207, true), (27, true), (18, false), (20, false), (23, false), (22, false), (33, true), (29, false)] else
  bif i == 550 then [(12, true), (110, true), (88, true), (139, true), (8, true), (17, true), (18, false), (20, false), (15, false), (22, false)] else
  bif i == 551 then [(16, true), (25, true), (17, true), (27, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 552 then [(25, true), (17, true), (27, true), (20, false), (15, false), (23, false), (22, false), (164, false), (19, true), (206, false), (33, true), (29, false)] else
  bif i == 553 then [(207, true), (27, true), (25, false), (15, false), (20, false), (22, false), (33, true)] else
  bif i == 554 then [(9, true), (16, true), (25, false), (139, true), (15, false), (17, true), (20, false), (22, false), (29, false)] else
  bif i == 555 then [(13, true), (16, true), (139, true), (15, false), (17, true), (18, false), (20, false), (22, false), (29, false)] else
  bif i == 556 then [(8, true), (9, false), (88, true), (110, true), (139, true), (15, false), (17, true), (18, false), (20, false), (22, false)] else
  bif i == 557 then [(13, false), (1, true), (8, false), (139, true), (120, false), (17, true), (18, false), (23, false), (15, false), (20, false)] else
  bif i == 558 then [(8, false), (16, false), (139, true), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 559 then [(121, false), (8, true), (139, true), (17, true), (18, false), (15, false), (20, false), (22, false), (29, false)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 552 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 560 then [(25, false), (28, true), (207, true), (6, false), (13, false), (15, false), (20, false)] else
  bif i == 561 then [(28, true), (207, true), (156, false), (24, true), (6, false), (138, false), (13, false), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 562 then [(25, true), (33, true), (201, true), (156, false), (19, true), (24, true), (6, false), (138, false), (13, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 563 then [(127, false), (8, true), (220, false), (174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 564 then [(188, false), (33, true), (34, true), (28, false), (138, false), (174, false)] else
  bif i == 565 then [(25, false), (188, true), (10, false), (23, false), (15, false), (20, false)] else
  bif i == 566 then [(28, false), (436, true), (156, false), (19, true), (16, false), (10, false), (6, false), (13, false), (174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 567 then [(88, true), (8, true), (220, false), (174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 568 then [(8, true), (220, false), (174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 569 then [(220, false), (174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 570 then [(206, true), (15, false), (20, false)] else
  bif i == 571 then [(174, false), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 572 then [(139, true), (8, false), (13, true), (17, true), (18, false), (23, false), (15, false), (20, false), (22, false), (29, false)] else
  bif i == 573 then [(28, true), (208, true), (30, true), (32, true), (36, true)] else
  bif i == 574 then [(208, true), (30, true), (32, true), (38, false), (435, true), (36, true), (18, false), (23, false)] else
  bif i == 575 then [(27, false), (33, true), (39, false), (28, false), (173, true), (30, true), (32, true), (36, true), (23, false), (15, false), (29, false)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 576 then [(28, false), (435, true), (173, true), (30, true), (32, true), (36, true), (8, false), (18, false), (23, false), (15, false), (29, false)] else
  bif i == 577 then [(33, true), (202, true), (28, true), (173, true), (30, true), (32, true), (36, true), (23, false)] else
  bif i == 578 then [(25, true), (39, false), (34, false), (173, true), (29, false)] else
  bif i == 579 then [(27, true), (26, false), (35, false), (33, false), (28, true), (30, true), (32, true), (36, true), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 580 then [(47, true), (27, false), (35, false), (33, false), (435, true), (34, false), (29, false)] else
  bif i == 581 then [(19, false), (35, false), (28, true), (173, true), (30, true), (32, true), (36, true), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 582 then [(35, false), (28, true), (173, true), (30, true), (32, true), (36, true), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 583 then [(28, true), (173, true), (30, true), (32, true), (36, true), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 584 then [(27, true), (35, false), (208, true), (28, false), (173, true), (30, true), (32, true), (36, true), (18, false), (23, false), (22, false), (29, false)] else
  bif i == 585 then [(173, true), (30, true), (32, true), (8, false), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 586 then [(435, false), (16, true), (11, true), (19, false), (26, true), (27, false), (34, false), (13, true), (220, false), (207, false), (96, false), (22, false), (29, false)] else
  bif i == 587 then [(19, false), (25, false), (27, false), (34, false), (28, false), (30, true), (32, true), (8, false), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 588 then [(435, true), (19, true), (25, false), (27, false), (35, false), (28, false), (30, true), (32, true), (8, false), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 589 then [(138, true), (33, false), (24, false), (34, false), (120, false), (28, false), (1, true), (18, false), (23, false), (96, false), (22, false)] else
  bif i == 590 then [(25, false), (27, false), (197, true), (28, false), (30, true), (32, true), (8, false), (18, false), (23, false), (15, false), (22, false), (29, false)] else
  bif i == 591 then [(16, false), (38, true), (30, false), (200, false), (36, true), (39, true), (156, true), (207, true), (24, false), (34, false), (18, false), (28, false), (22, false)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 584 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 592 then [(23, false), (15, false), (140, true), (21, false), (19, false), (18, false), (14, true), (16, true), (13, true), (22, false), (29, false)] else
  bif i == 593 then [(97, true), (11, false), (1, true), (15, false), (19, false), (22, false), (29, false)] else
  bif i == 594 then [(33, true), (32, false), (265, true), (29, false), (31, false), (200, true), (207, true), (28, false), (27, true), (24, false), (26, false), (19, false)] else
  bif i == 595 then [(33, false), (41, true), (29, false), (31, false), (36, false), (17, false), (0, false), (11, false), (88, true), (24, false), (22, false), (15, false)] else
  bif i == 596 then [(30, true), (29, true), (31, false), (32, false), (26, false), (28, true), (27, true), (24, false)] else
  bif i == 597 then [(435, true), (36, false), (34, true), (201, true), (31, false), (26, false), (27, true), (24, false)] else
  bif i == 598 then [(139, true), (44, false), (33, false), (121, false), (19, false), (22, false), (12, true), (15, false)] else
  bif i == 599 then [(41, true), (281, true), (47, true), (48, false), (52, true), (263, false), (35, false), (435, true)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 600 then [(43, false), (29, false), (35, false), (30, false), (31, false), (435, true), (44, false), (22, false), (33, false), (27, true), (24, false), (21, false)] else
  bif i == 601 then [(43, true), (37, true), (35, false), (44, false), (435, true)] else
  bif i == 602 then [(33, false), (18, false), (21, false), (15, false), (42, true), (37, true), (38, false), (28, true), (36, true), (31, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 603 then [(32, false), (40, false), (42, true), (47, true), (48, false), (263, false), (52, true), (38, false), (35, false), (27, true), (435, true), (24, false)] else
  bif i == 604 then [(21, false), (15, false), (42, true), (37, true), (38, false), (28, true), (36, true), (31, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 605 then [(15, false), (42, true), (37, true), (38, false), (28, true), (36, true), (31, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 606 then [(21, true), (7, true), (117, false), (175, true), (63, false), (22, true), (9, true), (61, false), (46, false), (29, false), (25, true), (33, false), (30, false), (40, false), (48, false), (43, false), (17, true), (35, false), (28, true), (31, false), (27, true), (34, true), (24, false)] else
  bif i == 607 then [(18, true), (174, true), (12, true), (7, true), (22, true), (41, false), (71, false), (74, false), (56, false), (29, false), (25, true), (33, false), (30, false), (40, false), (43, false), (17, true), (38, false), (28, true), (27, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 600 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 592 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 608 then [(42, true), (37, true), (38, false), (28, true), (36, true), (31, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 609 then [(37, true), (38, false), (28, true), (36, true), (31, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 610 then [(31, false), (43, false), (38, false), (37, false), (35, false), (27, true), (435, true), (24, false)] else
  bif i == 611 then [(47, true), (43, false), (37, false), (35, false), (27, true), (435, true), (24, false)] else
  bif i == 612 then [(57, true), (409, true), (56, true), (52, true), (297, false), (51, true), (29, false), (37, false), (35, false), (435, true)] else
  bif i == 613 then [(318, false), (57, false), (53, true), (48, false), (139, true), (157, true), (40, false), (52, true), (51, true), (47, false), (33, false), (30, false), (29, false), (32, false), (37, false), (208, false), (35, false), (44, false), (435, true), (24, false)] else
  bif i == 614 then [(396, true), (11, true), (63, false), (55, false), (60, false), (62, false), (58, false), (54, false), (19, false), (57, false), (354, true), (16, true), (48, false), (167, false), (47, false), (33, false), (30, false), (43, false), (29, false), (32, false), (37, false), (45, false), (39, false), (208, false), (24, false)] else
  bif i == 615 then [(48, false), (99, true), (139, true), (157, true), (52, true), (297, false), (47, false), (33, false), (30, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (44, false), (435, true), (24, false)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 616 then [(409, true), (56, true), (305, true), (363, false), (21, true), (49, false), (139, true), (157, true), (25, true), (52, true), (297, false), (47, false), (33, false), (30, false), (43, false), (26, true), (29, false), (32, false), (45, false), (39, false), (208, false), (44, false), (435, true), (24, false)] else
  bif i == 617 then [(22, false), (6, true), (60, false), (53, false), (55, false), (9, true), (19, false), (21, true), (139, true), (167, false), (25, true), (40, false), (33, false), (30, false), (43, false), (29, false), (32, false), (45, false), (208, false), (44, false), (24, false)] else
  bif i == 618 then [(56, true), (363, false), (21, true), (49, false), (293, false), (139, true), (157, true), (167, false), (25, true), (52, true), (297, false), (51, true), (47, false), (33, false), (30, false), (43, false), (26, true), (29, false), (46, true), (32, false), (37, false), (45, false), (39, false), (208, false), (44, false), (435, true), (24, false)] else
  bif i == 619 then [(21, true), (49, false), (293, false), (139, true), (157, true), (52, true), (297, false), (47, false), (33, false), (30, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (44, false), (435, true), (24, false)] else
  bif i == 620 then [(56, false), (53, true), (49, false), (52, true), (297, false), (51, true), (47, false), (43, false), (29, false), (37, false), (39, false), (435, true)] else
  bif i == 621 then [(52, true), (297, false), (33, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (28, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 622 then [(297, false), (33, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (28, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 623 then [(21, false), (59, true), (54, false), (55, false), (56, true), (410, true), (52, false), (48, false), (30, false), (43, false), (32, false), (39, false)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 624 then [(57, true), (18, false), (22, false), (71, true), (9, true), (59, true), (54, false), (61, true), (139, true), (16, true), (56, true), (410, true), (52, false), (53, true), (49, false), (51, true), (47, false), (33, false), (30, false), (37, false), (35, false), (435, true)] else
  bif i == 625 then [(305, true), (139, true), (52, false), (48, false), (49, false), (47, false), (33, false), (30, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (44, false), (435, true), (24, false)] else
  bif i == 626 then [(52, false), (33, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (28, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 627 then [(56, true), (21, false), (52, true), (293, true), (49, false), (47, false), (33, false), (30, false), (43, false), (29, false), (46, true), (32, false), (35, false), (435, true)] else
  bif i == 628 then [(56, false), (316, false), (281, true), (52, true), (329, true), (53, true), (293, true), (49, false), (43, false), (32, false), (37, false), (35, false), (435, true), (24, false)] else
  bif i == 629 then [(409, true), (42, false), (354, true), (54, false), (55, false), (363, false), (61, true), (21, true), (56, true), (48, false), (49, false), (47, false), (33, false), (30, false), (43, false), (26, true), (29, false), (32, false), (37, false), (45, false), (39, false), (208, false), (35, false), (28, true), (44, false), (27, true), (34, true), (24, false)] else
  bif i == 630 then [(60, false), (23, false), (9, true), (139, true), (157, true), (19, false), (164, false), (16, true), (42, false), (54, false), (55, false), (21, true), (33, false), (224, true), (30, false), (29, false), (32, false), (45, false), (208, false), (44, false), (24, false)] else
  bif i == 631 then [(42, false), (305, true), (33, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (28, true), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 632 then [(305, true), (33, false), (43, false), (29, false), (32, false), (37, false), (208, false), (35, false), (28, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 633 then [(43, false), (37, false), (35, false), (28, true), (197, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 634 then [(49, false), (56, true), (21, true), (275, false), (43, true), (26, true), (29, false), (37, false), (208, false), (35, false), (28, true), (44, false), (27, true), (435, true)] else
  bif i == 635 then [(56, true), (21, true), (275, false), (43, true), (26, true), (29, false), (37, false), (208, false), (35, false), (28, true), (44, false), (27, true), (435, true)] else
  bif i == 636 then [(263, false), (52, true), (275, false), (41, true), (46, true), (35, false), (44, false), (435, true)] else
  bif i == 637 then [(37, false), (35, false), (28, true), (197, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 638 then [(52, true), (310, true), (293, true), (49, false), (139, true), (42, false), (25, true), (56, true), (224, true), (47, false), (53, true), (46, true), (16, true), (33, false), (26, true), (32, false), (30, false), (29, false), (280, false), (43, false), (208, false), (35, false), (44, false), (435, true), (24, false)] else
  bif i == 639 then [(28, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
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
  bif i == 640 then [(53, true), (316, true), (49, false), (52, false), (46, true), (42, false), (51, true), (40, false), (35, false), (37, true), (28, false), (44, false), (435, true), (34, true)] else
  bif i == 641 then [(49, false), (25, true), (52, false), (46, true), (42, false), (51, true), (26, true), (29, false), (56, true), (40, false), (208, false), (35, false), (37, true), (28, false), (44, false), (435, true), (34, true)] else
  bif i == 642 then [(52, false), (281, true), (26, true), (29, false), (32, false), (185, true), (208, false), (35, false), (37, true), (28, false), (44, false), (435, true), (34, true), (24, false)] else
  bif i == 643 then [(281, true), (26, true), (29, false), (32, false), (201, false), (208, false), (35, false), (37, true), (28, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 644 then [(281, false), (40, false), (43, false), (48, false), (35, false), (280, false), (44, false), (435, true)] else
  bif i == 645 then [(29, false), (32, false), (35, false), (37, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 646 then [(32, false), (35, false), (37, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 647 then [(46, true), (41, false), (47, true), (52, true), (45, false), (50, true), (280, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 648 then [(309, true), (164, false), (410, true), (49, false), (61, false), (51, true), (46, false), (25, true), (224, true), (29, false), (30, false), (52, true), (17, true), (208, false), (43, false), (48, false), (45, false), (39, false), (38, false), (28, false), (44, false), (435, true), (24, false)] else
  bif i == 649 then [(54, false), (409, true), (164, false), (46, false), (224, true), (30, false), (17, true), (208, false), (48, false), (38, false), (28, false)] else
  bif i == 650 then [(164, false), (305, true), (410, true), (46, false), (25, true), (41, false), (275, true), (224, true), (29, false), (30, false), (47, true), (52, true), (17, true), (318, true), (208, false), (43, false), (48, false), (45, false), (39, false), (50, true), (38, false), (28, false), (44, false), (435, true), (24, false)] else
  bif i == 651 then [(54, true), (305, true), (49, false), (51, true), (42, true), (275, true), (29, false), (47, true), (52, true), (43, false), (48, false), (39, false), (50, true), (38, false)] else
  bif i == 652 then [(58, true), (55, false), (59, true), (54, false), (22, true), (26, false), (410, true), (49, false), (61, false), (46, false), (25, true), (40, false), (41, false), (29, false), (30, false), (31, false), (208, false), (43, false), (48, false), (35, false), (38, false), (28, false), (435, true), (24, false)] else
  bif i == 653 then [(281, true), (188, true), (31, false), (208, false), (35, false), (37, true), (28, false), (27, true), (435, true), (24, false)] else
  bif i == 654 then [(35, false), (37, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 655 then [(37, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 648 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 656 then [(296, false), (47, false), (52, true), (281, false), (45, false), (39, false), (38, false), (33, false), (435, true)] else
  bif i == 657 then [(47, false), (52, true), (31, false), (48, false), (40, false), (42, true), (45, false), (39, false), (43, true), (38, false), (33, false), (44, false), (435, true)] else
  bif i == 658 then [(55, true), (305, true), (62, true), (51, true), (52, true), (48, false), (281, false), (435, true)] else
  bif i == 659 then [(31, false), (42, true), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 660 then [(47, true), (56, true), (32, false), (330, true), (48, false), (281, false), (39, false), (43, true), (38, false), (33, false), (44, false), (435, true)] else
  bif i == 661 then [(51, false), (46, true), (47, false), (32, false), (30, false), (48, false), (281, false), (40, false), (280, false), (45, false), (39, false), (43, true), (38, false), (33, false), (37, false), (436, true), (44, false), (435, true)] else
  bif i == 662 then [(57, true), (296, true), (49, false), (46, true), (47, false), (56, true), (29, false), (281, false), (40, false), (272, true), (45, false), (39, false), (38, false), (33, false), (44, false), (435, true)] else
  bif i == 663 then [(409, false), (51, true), (56, true), (32, false), (30, false), (29, false), (40, false), (42, true), (45, false), (43, true), (38, false), (33, false), (28, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 664 then [(42, true), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 665 then [(40, false), (51, true), (281, false), (47, false), (42, false), (45, false), (39, false), (43, true), (38, false), (37, false), (44, false), (435, true)] else
  bif i == 666 then [(32, false), (56, true), (46, true), (48, false), (49, false), (51, true), (281, false), (47, false), (42, false), (45, false), (39, false), (43, true), (38, false), (33, false), (37, false), (436, true), (44, false), (435, true)] else
  bif i == 667 then [(56, true), (46, true), (48, false), (49, false), (51, true), (281, false), (47, false), (42, false), (45, false), (39, false), (43, true), (38, false), (33, false), (35, true), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 668 then [(51, true), (281, false), (47, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 669 then [(48, true), (47, false), (42, false), (38, false), (208, false), (33, false), (28, false), (44, false), (435, true)] else
  bif i == 670 then [(56, false), (281, true), (48, false), (47, false), (42, false), (45, false), (43, true), (38, false), (33, false), (35, true), (37, false), (28, false), (36, true), (27, true), (435, true), (24, false)] else
  bif i == 671 then [(50, true), (380, true), (293, true), (54, true), (30, false), (52, true), (31, false), (29, false), (49, false), (56, true), (40, false), (280, false), (53, false), (48, false), (47, false), (42, false), (45, false), (39, false), (38, false), (28, false), (435, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 664 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 656 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 672 then [(32, true), (49, false), (47, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 673 then [(29, false), (60, false), (59, false), (409, true), (50, false), (49, false), (56, true), (40, false), (48, false), (42, false), (39, false), (38, false), (185, true), (28, false)] else
  bif i == 674 then [(409, true), (26, true), (50, false), (16, true), (49, false), (56, true), (40, false), (53, false), (48, false), (42, false), (45, false), (39, false), (38, false), (185, true), (208, false), (33, false), (35, true), (37, false), (28, false), (36, true), (27, true), (24, false)] else
  bif i == 675 then [(31, false), (397, true), (60, true), (61, true), (55, false), (50, false), (365, true), (49, false), (56, true), (40, false), (48, false), (47, false), (42, false), (39, false), (38, false), (28, false)] else
  bif i == 676 then [(50, false), (54, true), (32, false), (49, false), (56, true), (40, false), (280, false), (53, false), (47, false), (42, false), (45, false), (38, false), (185, true), (208, false), (33, false), (35, true), (37, false), (28, false), (36, true), (27, true), (435, true), (24, false)] else
  bif i == 677 then [(29, false), (59, false), (409, true), (61, true), (55, false), (49, false), (56, true), (48, false), (39, false), (38, false), (28, false)] else
  bif i == 678 then [(49, false), (47, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 679 then [(47, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 680 then [(49, true), (47, true), (42, false), (39, false), (43, true), (38, false), (208, false), (44, false), (435, true)] else
  bif i == 681 then [(55, false), (50, false), (57, true), (52, false), (56, true), (61, true), (32, false), (29, false), (40, false), (53, false), (46, true), (280, false), (49, false), (296, false), (42, false), (45, false), (39, false), (44, false), (435, true)] else
  bif i == 682 then [(57, true), (316, true), (52, false), (56, true), (61, true), (32, false), (29, false), (40, false), (53, false), (46, true), (51, true), (280, false), (49, false), (47, true), (42, false), (45, false), (39, false), (38, false), (44, false), (435, true)] else
  bif i == 683 then [(55, true), (316, true), (305, true), (52, false), (56, true), (61, true), (46, true), (51, true), (280, false), (49, false), (296, false), (44, false), (435, true)] else
  bif i == 684 then [(315, true), (55, false), (66, true), (57, false), (52, false), (56, true), (61, true), (40, false), (53, false), (46, true), (48, false), (411, true), (49, false), (47, true), (42, false), (45, false), (39, false), (38, false), (28, false), (44, false)] else
  bif i == 685 then [(52, false), (56, true), (32, false), (30, false), (29, false), (40, false), (53, false), (46, true), (48, false), (280, false), (49, false), (47, true), (42, false), (45, false), (39, false), (38, false), (37, false), (28, false), (44, false), (435, true)] else
  bif i == 686 then [(31, true), (281, true), (48, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 687 then [(32, false), (52, true), (40, false), (53, false), (48, false), (47, true), (42, false), (45, false), (38, false), (185, true), (208, false), (33, false), (35, true), (37, false), (28, false), (36, true), (27, true), (435, true), (24, false)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 680 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 688 then [(55, true), (52, true), (44, false), (280, false), (45, false), (49, false), (305, true), (435, true), (296, false), (51, true)] else
  bif i == 689 then [(281, true), (48, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 690 then [(48, false), (45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 691 then [(45, false), (38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 692 then [(47, true), (48, false), (50, true), (281, false), (272, false), (28, false), (435, true)] else
  bif i == 693 then [(46, true), (45, true), (39, false), (43, true), (38, false), (37, false), (28, false), (44, false), (435, true)] else
  bif i == 694 then [(38, false), (35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 695 then [(48, false), (45, true), (52, true), (47, false), (25, false), (30, false), (31, false), (40, false), (38, true), (37, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 696 then [(45, true), (52, true), (47, false), (25, false), (30, false), (31, false), (40, false), (38, true), (37, false), (44, false), (435, true)] else
  bif i == 697 then [(48, true), (45, false), (52, true), (47, false), (25, false), (31, false), (38, true), (37, false), (436, true), (44, false), (435, true)] else
  bif i == 698 then [(309, true), (61, true), (410, true), (50, false), (51, true), (39, false), (45, false), (52, true), (47, false), (31, false), (40, false)] else
  bif i == 699 then [(61, true), (305, true), (410, true), (50, false), (296, false), (51, true), (39, false), (275, true), (56, true), (45, false), (52, true), (47, false), (31, false), (280, false), (42, false), (40, false), (435, true)] else
  bif i == 700 then [(305, true), (410, true), (50, false), (296, false), (51, true), (19, true), (39, false), (275, true), (56, true), (45, false), (52, true), (47, false), (26, true), (31, false), (280, false), (42, false), (40, false), (208, false), (33, false), (28, false), (435, true), (24, false)] else
  bif i == 701 then [(281, true), (56, true), (48, false), (45, false), (52, true), (47, false), (26, true), (25, false), (31, false), (38, true), (208, false), (33, false), (37, false), (28, false), (44, false), (435, true), (24, false)] else
  bif i == 702 then [(47, false), (32, false), (30, false), (31, false), (38, true), (208, false), (33, false), (37, false), (28, false), (27, true), (435, true), (24, false)] else
  bif i == 703 then [(45, false), (47, true), (25, false), (31, false), (40, false), (38, true), (33, false), (37, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 696 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 688 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 672 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 704 then [(35, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 705 then [(47, true), (35, false), (37, false), (27, true), (435, true), (24, false)] else
  bif i == 706 then [(54, false), (99, true), (167, false), (29, false), (25, true), (32, false), (30, false), (208, false), (48, false), (410, true), (297, false), (52, true), (188, false), (51, true), (43, false), (40, false), (38, false), (42, false), (47, false), (45, false), (37, false), (28, false), (435, true), (34, true), (24, false)] else
  bif i == 707 then [(53, false), (23, false), (19, false), (57, false), (409, true), (54, true), (99, true), (139, true), (56, true), (16, true), (29, false), (32, false), (30, false), (48, false), (280, true), (47, false), (35, false), (37, false), (44, false), (435, true)] else
  bif i == 708 then [(48, false), (297, false), (52, true), (280, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 709 then [(54, true), (59, true), (310, true), (32, false), (56, true), (49, false), (293, false), (297, false), (52, true), (43, false), (47, false), (46, true), (435, true)] else
  bif i == 710 then [(58, true), (55, false), (53, false), (54, false), (99, true), (139, true), (9, true), (19, false), (59, true), (169, true), (208, false), (61, true), (25, true), (26, true), (30, false), (29, false), (32, false), (56, true), (49, false), (410, true), (280, true), (47, false), (45, false), (37, false), (44, false)] else
  bif i == 711 then [(16, true), (175, true), (60, false), (9, true), (169, true), (33, true), (208, false), (164, false), (167, false), (25, true), (26, true), (30, false), (29, false), (21, true), (188, false), (38, false), (47, false), (45, false), (28, false), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 712 then [(53, false), (54, false), (99, true), (9, true), (59, true), (169, true), (33, true), (208, false), (61, true), (167, false), (25, true), (26, true), (30, false), (29, false), (32, false), (21, true), (56, true), (49, false), (410, true), (297, false), (52, true), (188, false), (51, true), (280, true), (47, false), (45, false), (37, false), (28, false), (44, false), (435, true), (34, true), (24, false)] else
  bif i == 713 then [(208, false), (30, false), (29, false), (32, false), (49, false), (48, true), (297, false), (52, true), (188, false), (125, false), (280, true), (47, false), (35, false), (37, false), (28, false), (44, false), (435, true), (34, true), (24, false)] else
  bif i == 714 then [(53, true), (54, false), (33, false), (30, false), (29, false), (32, false), (49, false), (297, false), (52, true), (280, true), (35, false), (37, false), (28, false), (27, true), (435, true), (24, false)] else
  bif i == 715 then [(175, true), (9, true), (176, true), (16, true), (62, false), (55, false), (58, false), (60, false), (53, false), (397, true), (59, true), (139, true), (168, false), (33, false), (61, true), (26, true), (30, false), (29, false), (32, false), (21, true), (49, false), (410, true), (263, true), (47, false), (45, false), (35, false), (28, false), (44, false), (206, false)] else
  bif i == 716 then [(9, true), (16, true), (62, false), (55, false), (58, false), (60, false), (57, false), (53, false), (397, true), (59, true), (168, false), (33, false), (61, true), (26, true), (30, false), (29, false), (32, false), (21, true), (49, false), (410, true), (125, false), (43, false), (263, true), (47, false), (45, false), (35, false), (28, false), (44, false), (27, true), (24, false)] else
  bif i == 717 then [(16, true), (62, false), (55, false), (58, false), (60, false), (57, false), (53, false), (397, true), (54, false), (168, false), (33, false), (61, true), (26, true), (30, false), (29, false), (32, false), (21, true), (49, false), (410, true), (125, false), (43, false), (263, true), (47, false), (45, false), (39, false), (35, false), (28, false), (44, false), (27, true), (24, false)] else
  bif i == 718 then [(54, false), (168, false), (33, false), (30, false), (29, false), (32, false), (49, false), (297, false), (52, true), (125, false), (280, true), (35, false), (37, false), (28, false), (27, true), (435, true), (24, false)] else
  bif i == 719 then [(185, true), (32, false), (297, false), (52, true), (280, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 712 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 720 then [(185, false), (280, true), (47, false), (37, false), (28, false), (197, false)] else
  bif i == 721 then [(32, true), (202, true), (43, false), (38, false), (42, false), (39, false), (37, false), (28, false), (197, false), (27, true), (34, true)] else
  bif i == 722 then [(60, false), (9, true), (16, true), (33, true), (21, true), (208, false), (164, false), (167, false), (26, true), (25, true), (30, false), (29, false), (188, false), (38, false), (47, false), (45, false), (28, false), (34, true), (24, false)] else
  bif i == 723 then [(52, true), (280, true), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 724 then [(280, true), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 725 then [(40, false), (60, false), (29, false), (30, false), (208, false), (33, true), (21, true), (49, false), (188, false), (32, false), (38, false), (48, false), (47, false), (45, false), (39, false), (35, false), (28, false), (34, true), (24, false)] else
  bif i == 726 then [(164, false), (29, false), (26, true), (61, true), (30, false), (208, false), (43, false), (410, true), (293, true), (52, true), (188, false), (42, false), (38, false), (48, false), (280, false), (47, false), (35, false), (28, false), (44, false), (435, true), (34, true), (24, false)] else
  bif i == 727 then [(59, true), (347, true), (65, true), (30, false), (410, true), (49, false), (42, false), (38, false), (48, false), (39, false), (35, false), (28, false)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 728 then [(43, false), (32, false), (42, false), (38, false), (280, false), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 729 then [(65, true), (60, false), (66, true), (379, true), (354, true), (409, true), (40, false), (61, true), (55, false), (32, false), (38, false), (48, false), (47, false), (39, false), (28, false)] else
  bif i == 730 then [(185, false), (164, false), (21, true), (42, false), (47, false), (37, false), (28, false), (197, false)] else
  bif i == 731 then [(30, false), (29, true), (16, true), (40, false), (55, false), (21, true), (32, false), (42, false), (38, false), (47, false), (45, false), (39, false), (35, false), (37, false), (28, false), (197, false), (27, true), (34, true), (24, false)] else
  bif i == 732 then [(32, false), (42, false), (38, false), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 733 then [(30, true), (32, true), (35, false), (37, false), (197, false), (27, true)] else
  bif i == 734 then [(188, true), (49, false), (30, false), (42, false), (38, false), (280, false), (281, true), (35, false), (37, false), (28, false), (27, true), (435, true), (24, false)] else
  bif i == 735 then [(49, false), (42, false), (38, false), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 728 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 720 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 736 then [(42, false), (38, false), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 737 then [(49, true), (51, true), (280, false), (35, false), (37, false), (44, false), (435, true)] else
  bif i == 738 then [(52, true), (49, false), (30, false), (29, false), (32, false), (188, false), (208, false), (40, false), (43, false), (42, true), (38, false), (48, false), (280, false), (47, false), (35, false), (37, false), (28, false), (435, true), (34, true), (24, false)] else
  bif i == 739 then [(53, false), (61, true), (52, false), (49, false), (26, true), (30, false), (29, false), (32, false), (188, false), (208, false), (40, false), (43, false), (38, false), (411, true), (48, false), (47, false), (45, false), (39, false), (35, false), (37, false), (28, false), (34, true), (24, false)] else
  bif i == 740 then [(61, true), (52, false), (49, false), (30, false), (29, false), (32, false), (188, false), (208, false), (40, false), (43, false), (38, false), (48, false), (280, false), (47, false), (35, false), (37, false), (28, false), (435, true), (34, true), (24, false)] else
  bif i == 741 then [(38, false), (281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 742 then [(281, true), (36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 743 then [(43, false), (280, false), (281, false), (47, false), (35, false), (37, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 744 then [(52, true), (281, false), (47, false), (46, true), (45, false), (50, true), (435, true)] else
  bif i == 745 then [(36, true), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 746 then [(35, false), (37, false), (36, false), (27, true), (435, true), (24, false)] else
  bif i == 747 then [(50, true), (45, false), (281, false), (47, false), (37, false), (36, false), (44, false), (435, true)] else
  bif i == 748 then [(52, false), (45, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 749 then [(57, true), (305, true), (310, true), (49, false), (52, true), (50, false), (48, false), (46, true), (281, false), (47, false), (44, false), (435, true)] else
  bif i == 750 then [(38, false), (29, true), (41, true), (31, true), (48, false), (281, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 751 then [(49, false), (45, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 744 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 752 then [(45, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 753 then [(49, true), (46, true), (50, false), (45, true), (281, false), (47, false), (197, false), (36, false), (44, false), (27, true), (435, true)] else
  bif i == 754 then [(38, false), (52, true), (49, false), (46, true), (50, false), (45, true), (281, false), (47, false), (197, false), (37, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 755 then [(52, true), (49, false), (46, true), (50, false), (45, true), (281, false), (47, false), (197, false), (37, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 756 then [(38, true), (40, true), (52, false), (45, true), (47, false), (37, false), (27, true), (435, true), (34, true)] else
  bif i == 757 then [(46, true), (50, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 758 then [(42, true), (46, false), (50, false), (47, false), (276, true), (44, false), (435, true)] else
  bif i == 759 then [(50, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 760 then [(48, true), (46, false), (50, true), (281, false), (47, false), (43, false), (436, true), (435, true)] else
  bif i == 761 then [(408, true), (51, false), (49, false), (39, false), (38, false), (48, false), (37, false), (44, false), (27, true), (190, true)] else
  bif i == 762 then [(29, true), (30, true), (51, false), (38, false), (48, false), (46, false), (47, false), (35, true), (197, false), (37, false), (276, true), (43, false), (27, true), (190, true), (34, true)] else
  bif i == 763 then [(185, false), (40, true), (38, false), (48, false), (281, false), (43, false), (27, true), (190, true), (34, true)] else
  bif i == 764 then [(28, false), (58, false), (54, false), (354, true), (409, true), (53, true), (52, true), (316, true), (55, true), (49, false), (38, false), (48, false), (281, false), (47, false), (44, false), (435, true)] else
  bif i == 765 then [(61, true), (9, true), (10, true), (20, true), (56, false), (139, true), (157, true), (15, true), (32, false), (26, true), (25, true), (31, false), (65, true), (54, false), (409, true), (51, false), (49, false), (39, false), (208, false), (38, false), (48, false), (46, false), (47, false), (36, false), (44, false), (24, false)] else
  bif i == 766 then [(56, false), (139, true), (32, false), (26, true), (33, false), (42, false), (25, true), (31, false), (29, false), (65, true), (54, false), (409, true), (51, false), (185, true), (49, false), (39, false), (208, false), (38, false), (48, false), (46, false), (47, false), (43, false), (36, false), (44, false), (24, false)] else
  bif i == 767 then [(53, true), (52, true), (51, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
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
  bif i == 768 then [(28, true), (189, true), (33, true), (51, false), (49, false), (39, false), (38, false), (48, false), (46, false), (45, true), (37, false), (276, true), (36, false), (44, false), (27, true), (24, false)] else
  bif i == 769 then [(30, false), (28, false), (53, false), (52, true), (51, false), (185, true), (39, false), (38, false), (46, false), (50, true), (45, true), (281, false), (47, false), (197, false), (37, false), (36, false), (27, true), (435, true), (24, false)] else
  bif i == 770 then [(164, false), (15, true), (69, false), (66, false), (68, false), (64, false), (61, false), (62, false), (57, false), (54, false), (32, false), (20, true), (31, false), (29, false), (188, false), (28, false), (53, false), (51, false), (39, false), (208, false), (38, false), (48, false), (46, false), (47, false), (37, false), (43, false), (36, false), (207, false), (44, false), (34, true), (24, false)] else
  bif i == 771 then [(10, true), (139, true), (8, true), (9, true), (15, true), (69, false), (64, false), (61, false), (62, false), (57, false), (32, false), (20, true), (31, false), (188, false), (28, false), (33, true), (53, false), (48, false), (46, false), (47, false), (37, false), (44, false), (34, true)] else
  bif i == 772 then [(10, false), (26, false), (15, true), (54, false), (29, false), (188, false), (30, true), (28, false), (33, true), (185, true), (46, false), (37, false), (36, false), (435, true), (34, true), (24, false)] else
  bif i == 773 then [(56, true), (54, false), (30, true), (28, false), (53, false), (410, true), (293, true), (51, false), (185, true), (39, false), (38, false), (48, false), (46, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 774 then [(221, true), (8, true), (15, true), (72, false), (9, true), (69, false), (56, false), (62, false), (57, false), (54, false), (32, false), (20, true), (31, false), (28, false), (201, false), (53, false), (208, false), (38, false), (48, false), (46, false), (47, false), (37, false), (36, false), (44, false)] else
  bif i == 775 then [(61, false), (56, false), (54, false), (30, true), (28, false), (53, false), (410, true), (51, false), (185, true), (39, false), (38, false), (48, false), (46, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 776 then [(54, false), (30, true), (28, false), (53, false), (410, true), (293, true), (51, false), (185, true), (39, false), (38, false), (48, false), (46, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 777 then [(52, true), (51, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 778 then [(30, true), (33, true), (52, false), (51, false), (185, true), (46, false), (47, false), (197, false), (37, false), (276, true), (36, false), (27, true)] else
  bif i == 779 then [(53, false), (26, true), (32, false), (29, false), (56, true), (41, false), (23, true), (30, false), (60, true), (20, true), (52, false), (49, false), (39, false), (208, false), (38, false), (48, false), (46, false), (411, true), (43, false)] else
  bif i == 780 then [(28, false), (52, false), (51, false), (185, true), (39, false), (38, false), (48, false), (46, false), (45, true), (281, false), (47, false), (197, false), (37, false), (36, false), (27, true), (435, true), (24, false)] else
  bif i == 781 then [(33, true), (28, true), (51, false), (49, false), (39, false), (38, false), (48, false), (46, false), (45, true), (281, false), (37, false), (276, true), (36, false), (44, false), (27, true), (34, true), (24, false)] else
  bif i == 782 then [(51, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 783 then [(30, false), (52, false), (33, false), (51, true), (185, true), (49, false), (39, false), (38, false), (48, false), (46, false), (45, true), (281, false), (47, false), (36, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 776 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 784 then [(52, false), (33, false), (28, true), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 785 then [(33, false), (28, true), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 786 then [(28, true), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 787 then [(29, false), (139, true), (26, true), (31, false), (30, false), (28, false), (56, false), (39, false), (208, false), (38, false), (48, false), (46, false), (47, false), (37, false), (43, false), (36, false), (44, false), (24, false)] else
  bif i == 788 then [(31, false), (41, false), (272, true), (30, false), (28, false), (296, true), (56, false), (39, false), (208, false), (38, false), (48, false), (46, false), (47, false), (35, true), (37, false), (43, false), (36, false), (44, false), (27, true), (34, true), (24, false)] else
  bif i == 789 then [(22, false), (120, false), (21, false), (15, true), (164, false), (139, true), (20, true), (32, false), (29, false), (188, false), (30, false), (33, true), (28, false), (38, false), (46, false), (37, false), (36, false), (34, true), (24, false)] else
  bif i == 790 then [(16, true), (175, true), (21, false), (15, true), (164, false), (139, true), (20, true), (32, false), (29, false), (188, false), (30, false), (33, true), (28, false), (38, false), (46, false), (37, false), (36, false), (34, true), (24, false)] else
  bif i == 791 then [(21, false), (15, true), (164, false), (20, true), (32, false), (29, false), (188, false), (30, false), (33, true), (28, false), (39, false), (208, false), (38, false), (48, false), (46, false), (37, false), (36, false), (44, false), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 792 then [(15, true), (164, false), (25, true), (169, true), (20, true), (32, false), (29, false), (188, false), (30, false), (33, true), (28, false), (39, false), (208, false), (38, false), (48, false), (46, false), (37, false), (36, false), (44, false), (34, true), (24, false)] else
  bif i == 793 then [(25, true), (176, true), (169, true), (32, false), (29, false), (188, false), (41, false), (30, false), (28, false), (185, true), (39, false), (38, false), (48, false), (46, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 794 then [(164, false), (22, true), (18, true), (176, true), (20, true), (208, false)] else
  bif i == 795 then [(23, false), (138, true), (22, true), (18, true), (25, false), (176, true), (26, true), (20, true), (29, false), (30, false), (208, false), (37, false), (44, false), (24, false)] else
  bif i == 796 then [(168, false), (18, true), (176, true), (20, true), (30, false), (39, false), (208, false), (48, false)] else
  bif i == 797 then [(22, true), (168, true), (18, true), (25, false), (176, true), (26, true), (20, true), (29, false), (188, false), (30, false), (33, true), (28, false), (208, false), (37, false), (44, false), (34, true), (24, false)] else
  bif i == 798 then [(30, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 799 then [(26, true), (18, true), (15, true), (22, false), (32, false), (25, true), (20, true), (29, false), (31, false), (188, false), (33, true), (28, false), (39, false), (208, false), (47, false), (37, false), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 792 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 800 then [(18, true), (22, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 801 then [(26, false), (58, true), (32, false), (29, false), (31, false), (28, false), (51, true), (39, false), (208, false), (38, false), (48, false), (46, false), (45, true), (281, false), (47, false), (37, false), (36, false), (44, false), (435, true)] else
  bif i == 802 then [(22, false), (39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 803 then [(26, true), (22, true), (25, true), (20, true), (31, false), (28, false), (39, false), (208, false), (38, false), (47, false), (206, false)] else
  bif i == 804 then [(39, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 805 then [(58, false), (409, true), (51, true), (55, true), (52, true), (49, false), (28, false), (38, false), (48, false), (281, false), (43, false), (44, false), (435, true)] else
  bif i == 806 then [(53, true), (58, true), (51, true), (55, true), (31, false), (52, true), (41, false), (281, false), (36, false), (435, true)] else
  bif i == 807 then [(408, true), (32, false), (28, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 808 then [(126, false), (21, false), (72, false), (96, false), (15, true), (61, false), (62, false), (54, false), (139, true), (26, true), (25, true), (29, false), (31, false), (32, false), (28, false), (208, false), (38, false), (48, false), (46, false), (47, false), (36, false), (24, false)] else
  bif i == 809 then [(21, false), (396, true), (15, true), (61, false), (62, false), (54, false), (53, false), (164, false), (56, false), (25, true), (29, false), (31, false), (42, false), (32, false), (28, false), (41, false), (208, false), (38, false), (48, false), (46, false), (47, false), (37, false), (36, false), (24, false)] else
  bif i == 810 then [(21, true), (157, true), (223, true), (15, true), (61, false), (26, true), (25, true), (29, false), (31, false), (20, true), (32, false), (208, false), (46, false), (24, false)] else
  bif i == 811 then [(32, false), (28, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 812 then [(28, false), (38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 813 then [(32, true), (202, true), (39, true), (38, false), (48, false), (197, false), (43, false), (27, true), (435, true), (34, true)] else
  bif i == 814 then [(38, false), (46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 815 then [(46, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 808 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 816 then [(38, true), (296, false), (48, false), (45, true), (281, false), (47, false), (37, false), (36, false), (44, false), (27, true), (435, true), (34, true)] else
  bif i == 817 then [(39, false), (38, false), (54, false), (49, false), (296, false), (48, false), (281, false), (47, false), (37, false), (280, false), (43, false), (44, false), (435, true)] else
  bif i == 818 then [(42, false), (281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 819 then [(281, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 820 then [(39, true), (38, false), (281, true), (47, false), (36, false), (44, false), (435, true)] else
  bif i == 821 then [(157, true), (8, true), (15, true), (69, false), (21, true), (64, false), (62, false), (57, false), (53, false), (20, true), (139, true), (32, false), (31, false), (29, false), (48, false), (47, false), (37, false), (44, false), (24, false)] else
  bif i == 822 then [(364, true), (62, false), (56, false), (358, true), (397, true), (346, false), (57, false), (53, false), (51, false), (60, true), (59, true), (54, false), (20, true), (28, false), (32, false), (33, true), (25, true), (31, false), (29, false), (188, false), (41, false), (39, false), (208, false), (38, false), (48, false), (47, false), (37, false), (36, false), (44, false), (34, true), (24, false)] else
  bif i == 823 then [(21, true), (8, true), (9, true), (15, true), (64, false), (69, false), (71, false), (62, false), (56, false), (57, false), (53, false), (20, true), (28, false), (139, true), (32, false), (33, true), (25, true), (31, false), (29, false), (188, false), (41, false), (39, false), (208, false), (48, false), (47, false), (37, false), (44, false), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 824 then [(53, false), (51, false), (54, false), (296, false), (38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 825 then [(61, true), (354, true), (409, true), (53, true), (54, false), (310, true), (28, false), (55, true), (49, false), (38, false), (48, false), (44, false)] else
  bif i == 826 then [(51, false), (54, false), (310, true), (296, false), (38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 827 then [(54, false), (310, true), (296, false), (38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 828 then [(396, true), (56, false), (357, true), (57, false), (51, false)] else
  bif i == 829 then [(310, true), (296, false), (38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 830 then [(296, false), (38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 831 then [(38, false), (48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 824 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 800 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 832 then [(48, false), (47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 833 then [(47, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 834 then [(31, true), (30, true), (42, false), (38, false), (39, false), (48, false), (35, true), (197, false), (37, false), (36, false), (44, false), (27, true), (435, true)] else
  bif i == 835 then [(50, false), (365, true), (20, true), (29, false), (28, false), (32, false), (281, true), (176, true), (25, true), (45, true), (208, false), (38, false), (48, false), (43, false), (36, false), (44, false)] else
  bif i == 836 then [(52, true), (318, true), (20, true), (29, false), (46, true), (28, false), (32, false), (281, true), (176, true), (25, true), (55, true), (45, true), (42, false), (208, false), (38, false), (48, false), (47, true), (36, false), (44, false), (435, true)] else
  bif i == 837 then [(297, false), (52, false), (318, true), (29, false), (46, true), (281, true), (55, true), (45, true), (49, false), (38, false), (39, false), (48, false), (47, true), (280, false), (43, false), (44, false), (435, true)] else
  bif i == 838 then [(281, true), (42, false), (38, false), (39, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 839 then [(42, false), (38, false), (39, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 840 then [(38, false), (39, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 841 then [(39, false), (37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 842 then [(38, true), (39, true), (43, false), (435, true)] else
  bif i == 843 then [(281, false), (38, false), (297, true), (48, false), (47, true), (280, false), (43, false), (44, false), (435, true)] else
  bif i == 844 then [(46, true), (57, true), (31, false), (30, false), (40, false), (45, false), (41, false), (38, false), (48, false), (47, true), (37, false), (36, false), (44, false), (435, true)] else
  bif i == 845 then [(37, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 846 then [(39, true), (37, true), (36, false), (436, true), (44, false), (435, true)] else
  bif i == 847 then [(264, false), (42, true), (435, true)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 848 then [(297, false), (45, false), (48, false), (39, false), (37, true), (36, false), (44, false), (435, true)] else
  bif i == 849 then [(53, true), (57, true), (31, false), (55, true), (49, false), (46, true), (47, true), (52, true), (40, false), (45, false), (39, false), (38, false), (36, false), (44, false), (435, true)] else
  bif i == 850 then [(31, false), (51, false), (197, false), (50, false), (49, false), (46, true), (41, false), (281, true), (40, false), (45, false), (48, false), (39, false), (38, false), (36, false), (44, false), (27, true), (435, true)] else
  bif i == 851 then [(31, true), (197, false), (32, true), (48, false), (43, false), (27, true), (435, true)] else
  bif i == 852 then [(46, true), (281, true), (45, false), (48, false), (39, false), (37, true), (36, false), (44, false), (27, true), (435, true), (34, true)] else
  bif i == 853 then [(138, true), (109, false), (60, false), (30, false), (17, true), (31, false), (61, false), (46, false), (45, false)] else
  bif i == 854 then [(20, true), (174, true), (70, false), (22, true), (55, false), (30, false), (28, false), (208, false), (26, true), (17, true), (31, false), (40, false), (48, false), (39, false), (38, false), (43, false)] else
  bif i == 855 then [(25, true), (309, true), (29, false), (30, false), (28, false), (208, false), (224, true), (26, true), (17, true), (410, true), (49, false), (61, false), (51, true), (46, false), (52, true), (45, false), (48, false), (39, false), (38, false), (43, false), (44, false), (435, true), (24, false)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 856 then [(139, true), (98, true), (10, true), (2, true), (174, true), (109, false), (9, true), (68, false), (71, false), (60, false), (53, false), (55, false), (30, false), (28, false), (26, true), (17, true), (31, false), (61, false), (46, false), (45, false), (48, false), (39, false), (38, false)] else
  bif i == 857 then [(309, true), (57, true), (59, true), (55, false), (54, false), (29, false), (30, false), (28, false), (188, true), (208, false), (31, false), (410, true), (49, false), (61, false), (51, true), (46, false), (41, false), (40, false), (45, false), (48, false), (39, false), (38, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 858 then [(57, true), (59, true), (54, false), (29, false), (30, false), (28, false), (188, true), (208, false), (31, false), (50, true), (46, false), (47, true), (41, false), (40, false), (45, false), (48, false), (39, false), (38, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 859 then [(197, false), (31, false), (46, false), (41, false), (281, true), (40, false), (45, false), (48, false), (39, false), (38, false), (36, false), (27, true), (435, true), (24, false)] else
  bif i == 860 then [(54, false), (55, false), (139, true), (164, false), (208, false), (28, false), (30, false), (224, true), (17, true), (410, true), (46, false), (47, true), (281, true), (40, false), (48, false), (39, false), (38, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 861 then [(58, false), (164, false), (208, false), (28, false), (224, true), (17, true), (31, false), (49, false), (40, false), (48, false), (38, false)] else
  bif i == 862 then [(55, false), (139, true), (164, false), (208, false), (28, false), (30, false), (35, false), (31, false), (46, false), (41, false), (281, true), (318, true), (40, false), (45, false), (48, false), (39, false), (38, false), (36, false), (44, false), (435, true), (24, false)] else
  bif i == 863 then [(31, false), (281, true), (45, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 856 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 848 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 864 then [(185, false), (48, false), (38, false), (43, false), (27, true), (435, true), (34, true)] else
  bif i == 865 then [(31, true), (32, true), (185, true), (48, false), (43, false), (44, false), (27, true), (435, true), (34, true)] else
  bif i == 866 then [(45, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 867 then [(54, true), (310, true), (55, false), (46, false), (49, false), (47, false), (281, false), (52, true), (41, false), (48, false), (39, false), (43, false), (435, true)] else
  bif i == 868 then [(55, false), (58, true), (56, false), (51, true), (46, false), (49, false), (47, false), (281, false), (52, true), (31, false), (41, false), (48, false), (39, false), (38, false), (43, false), (44, false), (435, true)] else
  bif i == 869 then [(58, true), (46, false), (281, false), (40, false), (31, false), (41, false), (197, false), (48, false), (39, false), (38, false), (36, false), (44, false), (27, true), (435, true)] else
  bif i == 870 then [(40, false), (31, false), (330, true), (41, false), (197, false), (45, true), (48, false), (39, false), (272, true), (38, false), (36, false), (44, false), (27, true), (435, true)] else
  bif i == 871 then [(55, false), (52, true), (46, false), (317, true), (47, false), (42, false), (281, false), (49, false), (31, false), (41, false), (48, false), (39, false), (38, false), (36, false), (44, false), (435, true)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 872 then [(58, false), (54, false), (55, true), (52, true), (46, false), (30, true), (47, false), (281, false), (40, true), (31, false), (41, false), (197, false), (48, false), (39, false), (38, false), (36, false), (44, false), (27, true), (435, true), (34, true)] else
  bif i == 873 then [(54, false), (52, true), (46, false), (31, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 874 then [(52, true), (46, false), (31, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 875 then [(54, true), (316, true), (60, true), (55, true), (52, false), (65, true), (29, false), (281, false), (49, false), (31, false), (41, false), (48, false), (39, false), (38, false), (36, false), (435, true)] else
  bif i == 876 then [(53, false), (54, false), (60, true), (52, false), (410, true), (20, true), (26, true), (46, false), (29, false), (47, false), (42, false), (281, false), (40, true), (31, false), (197, false), (48, false), (39, false), (38, false), (43, false), (36, false), (207, false), (44, false), (27, true), (34, true), (24, false)] else
  bif i == 877 then [(57, false), (409, true), (54, false), (52, false), (56, false), (46, false), (47, false), (42, false), (281, false), (40, true), (31, false), (41, false), (197, false), (185, true), (48, false), (39, false), (38, false), (43, false), (36, false), (44, false), (27, true), (34, true), (24, false)] else
  bif i == 878 then [(46, false), (31, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 879 then [(31, false), (48, false), (27, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 880 then [(48, false), (27, true), (435, true), (34, true), (24, false)] else
  bif i == 881 then [(27, true), (435, true), (34, true), (24, false)] else
  bif i == 882 then [(37, true), (40, true), (44, false), (36, false), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 883 then [(42, false), (37, false), (40, true), (197, false), (44, false), (36, false), (38, false), (48, true), (27, false), (435, true)] else
  bif i == 884 then [(40, true), (44, false), (36, false), (38, false), (48, true), (27, false), (435, true), (34, true)] else
  bif i == 885 then [(44, false), (36, false), (38, false), (48, true), (27, false), (435, true), (34, true)] else
  bif i == 886 then [(297, false), (44, true), (263, false), (435, true)] else
  bif i == 887 then [(36, false), (38, false), (48, true), (27, false), (435, true), (34, true)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 888 then [(47, false), (44, true), (36, true), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 889 then [(47, true), (44, true), (48, true), (435, true)] else
  bif i == 890 then [(44, true), (36, true), (34, true), (38, false), (48, true), (435, true)] else
  bif i == 891 then [(37, true), (47, true), (44, false), (48, true), (435, true)] else
  bif i == 892 then [(263, false), (46, true), (47, true), (44, false), (48, true), (435, true)] else
  bif i == 893 then [(43, true), (46, true), (47, true), (36, true), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 894 then [(46, true), (47, true), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 895 then [(47, true), (38, false), (48, true), (435, true), (34, true), (24, false)] else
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
  bif i == 896 then [(281, true), (43, true), (46, false), (47, false), (36, true), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 897 then [(40, true), (37, false), (35, true), (39, false), (43, true), (46, false), (47, false), (36, true), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 898 then [(52, false), (185, true), (56, true), (51, false), (49, false), (40, false), (37, false), (39, false), (281, false), (45, false), (46, false), (44, false), (38, false), (48, true), (435, true), (24, false)] else
  bif i == 899 then [(49, false), (37, false), (35, true), (39, false), (43, true), (46, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 900 then [(37, false), (35, true), (39, false), (43, true), (46, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 901 then [(37, true), (39, false), (281, false), (43, true), (46, false), (47, false), (44, false), (38, false), (48, true), (435, true)] else
  bif i == 902 then [(39, false), (43, true), (46, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 903 then [(39, true), (36, true), (48, true), (435, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 904 then [(281, false), (43, false), (46, false), (47, false), (36, true), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 905 then [(46, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 906 then [(50, true), (317, true), (49, false), (45, true), (56, true), (29, false), (31, false), (40, false), (42, false), (43, false), (46, true), (47, false), (44, false), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 907 then [(45, true), (329, true), (139, true), (167, false), (20, false), (19, false), (29, false), (25, true), (21, true), (30, false), (31, false), (33, false), (208, false), (40, false), (42, false), (37, false), (43, false), (46, true), (39, false), (47, false), (44, false), (38, false), (48, true), (435, true), (34, true)] else
  bif i == 908 then [(50, false), (346, false), (55, true), (49, false), (52, true), (51, true), (45, false), (56, true), (20, false), (29, false), (30, false), (31, false), (40, false), (42, false), (37, false), (296, false), (39, false), (47, false), (27, false), (435, true)] else
  bif i == 909 then [(49, false), (52, true), (45, false), (20, false), (21, true), (42, false), (37, false), (35, true), (281, true), (43, false), (296, false), (47, false), (38, false), (48, true), (27, false), (435, true), (34, true)] else
  bif i == 910 then [(42, false), (37, false), (35, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 911 then [(37, false), (35, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 904 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 912 then [(35, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 913 then [(317, true), (61, true), (410, true), (52, true), (56, true), (49, false), (37, false), (280, true), (293, false), (281, true), (43, false), (46, true), (39, false), (47, false), (44, false), (38, false), (27, false)] else
  bif i == 914 then [(55, false), (410, true), (305, true), (52, true), (56, true), (49, false), (37, false), (280, true), (293, false), (45, false), (281, true), (43, false), (46, true), (39, false), (47, false), (44, false), (38, false), (27, false), (435, true)] else
  bif i == 915 then [(52, true), (56, true), (310, true), (37, false), (51, true), (45, false), (50, true), (43, false), (46, true), (39, false), (47, false), (44, false), (38, false), (48, true), (27, false), (435, true)] else
  bif i == 916 then [(55, true), (57, true), (56, true), (310, true), (49, false), (37, false), (297, false), (280, true), (51, true), (45, false), (281, true), (47, false), (38, false), (435, true)] else
  bif i == 917 then [(33, true), (9, true), (16, true), (73, false), (25, true), (58, false), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 918 then [(410, true), (54, false), (55, false), (52, false), (56, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 919 then [(396, true), (58, false), (60, false), (53, false), (358, true), (54, false), (55, false), (52, false), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 920 then [(33, false), (25, true), (26, true), (63, false), (60, false), (53, false), (55, false), (52, false), (176, true), (411, true), (40, false), (49, false), (42, false), (37, false), (31, true), (35, false), (43, false), (47, false), (44, false), (36, true), (38, false), (435, true), (34, true), (24, false)] else
  bif i == 921 then [(58, false), (60, false), (53, false), (347, false), (54, false), (55, false), (52, false), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 922 then [(60, false), (54, false), (55, false), (52, false), (56, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 923 then [(54, false), (55, false), (52, false), (56, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 924 then [(347, false), (60, false), (59, false), (53, false), (410, true), (61, true), (52, false), (49, false), (42, false), (37, false), (31, true), (45, false), (43, false), (39, false), (47, false), (197, false)] else
  bif i == 925 then [(63, false), (53, false), (410, true), (55, false), (52, false), (56, true), (411, true), (40, false), (49, false), (42, false), (37, false), (35, false), (43, false), (39, false), (47, false), (44, false), (36, true), (38, false), (435, true), (34, true), (24, false)] else
  bif i == 926 then [(185, false), (189, true), (37, false), (280, true), (47, false), (197, false)] else
  bif i == 927 then [(56, true), (310, true), (43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 920 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 912 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(56, false), (164, false), (29, false), (30, false), (223, true), (32, true), (49, false), (42, false), (31, true), (45, false), (35, false), (39, false), (47, false), (36, true), (38, false), (27, false), (34, true), (24, false)] else
  bif i == 929 then [(43, false), (38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 930 then [(38, false), (48, true), (435, true), (34, true), (24, false)] else
  bif i == 931 then [(45, false), (47, false), (38, true), (48, true), (27, false), (435, true), (34, true)] else
  bif i == 932 then [(47, false), (38, true), (48, true), (27, false), (435, true), (34, true)] else
  bif i == 933 then [(48, true), (435, true), (34, true), (24, false)] else
  bif i == 934 then [(52, true), (50, false), (55, true), (49, false), (51, true), (45, false), (47, true), (38, true), (435, true)] else
  bif i == 935 then [(52, false), (45, false), (47, true), (38, true), (48, false), (435, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 936 then [(45, false), (47, true), (38, true), (48, false), (435, true)] else
  bif i == 937 then [(50, true), (45, true), (47, true), (38, true), (435, true)] else
  bif i == 938 then [(47, true), (38, true), (48, false), (435, true)] else
  bif i == 939 then [(52, true), (53, false), (50, false), (45, true), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 940 then [(53, false), (50, false), (45, true), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 941 then [(50, false), (45, true), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 942 then [(46, true), (51, true), (50, true), (45, true), (47, false), (38, true), (435, true)] else
  bif i == 943 then [(208, true), (39, false), (35, true), (201, false), (47, false), (197, false), (37, false), (42, false), (29, true), (34, true)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(45, true), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 945 then [(281, false), (50, true), (51, true), (46, true), (45, false), (47, false), (280, false), (44, false), (37, false), (42, false), (435, true)] else
  bif i == 946 then [(52, false), (409, true), (55, true), (41, true), (50, true), (51, true), (40, false), (45, false), (47, false), (280, false), (44, false), (37, false), (42, false), (48, false), (435, true)] else
  bif i == 947 then [(49, false), (41, true), (43, false), (50, true), (164, true), (31, false), (33, false), (39, false), (40, false), (45, false), (47, false), (280, false), (44, false), (37, false), (42, false), (48, false), (435, true)] else
  bif i == 948 then [(50, true), (164, true), (31, false), (33, false), (39, false), (45, false), (38, true), (48, false), (435, true)] else
  bif i == 949 then [(55, true), (305, true), (57, true), (52, false), (49, true), (50, false), (33, false), (40, false), (45, false), (47, false), (280, false), (44, false), (435, true)] else
  bif i == 950 then [(52, false), (49, true), (50, false), (31, false), (33, false), (39, false), (45, false), (38, true), (48, false), (435, true)] else
  bif i == 951 then [(57, true), (52, true), (43, false), (49, true), (50, false), (39, false), (40, false), (45, false), (47, false), (280, false), (44, false), (42, false), (48, false), (435, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 952 then [(53, false), (409, true), (43, false), (50, false), (47, false), (44, false), (37, false), (48, false), (27, false)] else
  bif i == 953 then [(53, true), (52, true), (281, true), (296, false), (50, false), (51, true), (45, false), (38, true), (48, false), (435, true)] else
  bif i == 954 then [(49, true), (50, false), (31, false), (33, false), (30, false), (39, false), (45, false), (38, true), (48, false), (27, false), (435, true)] else
  bif i == 955 then [(328, true), (138, true), (22, true), (43, false), (49, false), (50, false), (164, true), (21, true), (31, false), (176, true), (33, false), (30, false), (45, false), (38, true), (48, false), (27, false), (435, true)] else
  bif i == 956 then [(52, false), (409, true), (138, true), (26, false), (28, false), (40, false), (47, false), (44, false), (37, false), (42, false), (48, false), (27, false)] else
  bif i == 957 then [(43, false), (188, true), (31, false), (33, false), (30, false), (208, false), (39, false), (45, false), (38, true), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 958 then [(35, true), (39, false), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 959 then [(316, true), (138, true), (310, true), (26, false), (33, false), (28, false), (30, false), (35, false), (39, false), (45, false), (38, true), (48, false), (435, true)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 960 then [(39, false), (38, true), (435, true), (34, true), (24, false)] else
  bif i == 961 then [(38, true), (435, true), (34, true), (24, false)] else
  bif i == 962 then [(52, true), (65, true), (46, false), (41, false), (31, false), (281, false), (208, false), (36, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 963 then [(53, false), (409, true), (57, true), (52, false), (15, true), (164, false), (56, false), (139, true), (46, false), (31, false), (29, false), (49, false), (43, false), (208, false), (36, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 964 then [(409, true), (46, false), (41, false), (28, false), (31, false), (29, false), (281, false), (208, false), (36, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 965 then [(33, true), (39, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 966 then [(36, false), (28, true), (33, false), (39, true), (189, true), (435, true), (24, false)] else
  bif i == 967 then [(40, true), (309, true), (45, true), (52, false), (208, false), (53, true), (43, false), (31, false), (30, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 968 then [(315, true), (45, true), (52, false), (208, false), (53, true), (43, false), (31, false), (30, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 969 then [(49, true), (281, false), (52, false), (208, false), (53, true), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 970 then [(40, false), (296, true), (49, false), (281, false), (52, false), (43, false), (280, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 971 then [(51, false), (46, false), (409, true), (57, true), (30, false), (37, false), (44, false)] else
  bif i == 972 then [(272, true), (55, true), (49, false), (409, true), (45, true), (52, false), (53, true), (43, false), (30, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 973 then [(272, false), (43, false), (39, true), (44, false), (282, true)] else
  bif i == 974 then [(52, false), (208, false), (53, true), (43, false), (31, false), (30, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 975 then [(41, false), (296, true), (55, true), (49, false), (364, true), (52, true), (272, true), (208, false), (53, true), (30, false), (33, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (27, false), (435, true), (24, false)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 968 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 976 then [(45, true), (55, true), (49, false), (364, true), (52, true), (272, true), (208, false), (53, true), (30, false), (33, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 977 then [(281, false), (51, true), (46, true), (45, false), (55, true), (272, true), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (435, true)] else
  bif i == 978 then [(49, false), (364, true), (208, false), (43, false), (31, false), (30, false), (33, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 979 then [(45, false), (293, true), (50, false), (40, false), (49, true), (409, true), (52, true), (53, true), (43, false), (280, false), (37, false), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 980 then [(409, true), (208, false), (43, false), (31, false), (30, false), (33, false), (39, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 981 then [(49, true), (316, true), (328, true), (52, true), (208, false), (53, true), (44, false), (42, false), (47, false), (38, false), (48, false)] else
  bif i == 982 then [(43, false), (39, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 983 then [(53, true), (52, true), (293, true), (46, true), (40, false), (43, true), (30, false), (280, false), (330, true), (37, false), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 984 then [(49, false), (53, false), (52, true), (46, true), (40, false), (43, true), (29, false), (30, false), (263, false), (330, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 985 then [(52, true), (46, true), (40, false), (43, true), (29, false), (30, false), (297, true), (263, false), (330, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 986 then [(39, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 987 then [(272, false), (410, true), (56, true), (280, false), (46, true), (281, false), (49, false), (33, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (24, false)] else
  bif i == 988 then [(40, false), (280, false), (46, true), (317, true), (281, false), (49, false), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 989 then [(45, false), (280, false), (46, true), (281, false), (49, false), (53, true), (33, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 990 then [(280, false), (46, true), (281, false), (49, false), (53, true), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 991 then [(280, true), (43, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 984 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 976 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 992 then [(281, false), (49, false), (53, true), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 993 then [(49, false), (53, true), (24, false), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 994 then [(53, true), (208, false), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 995 then [(281, false), (328, true), (46, true), (40, false), (49, true), (53, false), (280, false), (57, true), (52, false), (44, false), (42, false), (47, false), (435, true)] else
  bif i == 996 then [(49, true), (53, false), (185, true), (33, false), (43, true), (36, true), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 997 then [(281, true), (43, true), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 998 then [(296, false), (46, true), (281, false), (49, false), (53, false), (33, false), (43, true), (52, false), (39, false), (37, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 999 then [(46, true), (281, false), (49, false), (53, false), (185, true), (33, false), (43, true), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 1000 then [(54, false), (56, true), (58, true), (60, true), (45, true), (46, false), (366, true), (49, false), (43, true), (30, false), (57, true), (38, false), (282, true)] else
  bif i == 1001 then [(56, true), (315, true), (58, true), (60, true), (46, false), (281, false), (49, false), (43, true), (30, false), (57, true), (52, false), (39, false), (44, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1002 then [(43, true), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1003 then [(51, true), (310, true), (53, true), (55, true), (46, false), (281, false), (49, false), (30, false), (57, true), (52, false), (39, false), (44, false), (38, false), (48, false), (435, true)] else
  bif i == 1004 then [(46, false), (281, false), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1005 then [(296, true), (53, true), (38, false), (435, true), (281, false), (42, false), (37, false), (39, false), (47, false), (46, true), (43, false), (51, true)] else
  bif i == 1006 then [(53, true), (51, true), (46, true), (317, true), (281, false), (43, false), (57, true), (39, false), (37, false), (42, false), (47, false), (38, false), (435, true)] else
  bif i == 1007 then [(281, false), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 1008 then [(25, true), (21, true), (28, false), (26, true), (29, false), (35, false), (175, true), (49, false), (208, false), (43, false), (30, false), (39, false), (224, true), (37, false), (44, false), (27, false), (24, false)] else
  bif i == 1009 then [(55, false), (60, false), (396, true), (25, false), (354, true), (45, false), (35, false), (39, false), (47, false)] else
  bif i == 1010 then [(53, false), (59, true), (51, true), (46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1011 then [(33, true), (53, true), (59, true), (46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1012 then [(55, false), (58, false), (410, true), (25, false), (45, false), (35, false), (59, true), (49, false), (57, true), (52, false), (39, false), (47, false), (38, false)] else
  bif i == 1013 then [(25, false), (315, false), (296, false), (41, true), (35, false), (53, true), (59, true), (51, true), (49, false), (30, false), (57, true), (52, false), (39, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1014 then [(328, true), (55, true), (35, false), (29, false), (33, false), (53, true), (59, true), (51, true), (46, true), (49, false), (208, false), (43, false), (30, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1015 then [(409, true), (35, false), (29, false), (59, true), (49, false), (57, true), (52, false), (39, false), (42, false), (47, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 1016 then [(56, false), (61, true), (315, false), (35, false), (49, false), (57, true), (52, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1017 then [(63, true), (347, false), (56, true), (55, false), (139, true), (125, false), (315, false), (296, false), (35, false), (29, false), (33, false), (53, true), (51, true), (49, false), (208, false), (43, false), (30, false), (52, false), (39, false), (37, false), (42, false), (47, false), (38, false), (27, false), (435, true), (24, false)] else
  bif i == 1018 then [(327, true), (63, false), (55, false), (25, true), (315, false), (296, false), (35, false), (29, false), (33, false), (53, true), (51, true), (175, true), (49, false), (208, false), (43, false), (30, false), (39, false), (37, false), (44, false), (47, false), (48, false), (27, false), (24, false)] else
  bif i == 1019 then [(35, false), (29, false), (59, true), (51, true), (46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1020 then [(280, true), (45, true)] else
  bif i == 1021 then [(56, true), (410, true), (309, false), (45, true), (31, false), (29, false), (59, true), (46, true), (281, true), (49, false), (57, true), (52, false), (39, false), (42, false), (38, false), (435, true)] else
  bif i == 1022 then [(29, false), (59, true), (51, true), (46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1023 then [(59, true), (51, true), (46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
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
  bif i == 1024 then [(31, false), (59, false), (49, false), (43, false), (30, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1025 then [(30, false), (28, false), (35, true), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1026 then [(35, true), (31, true), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1027 then [(28, false), (59, false), (29, false), (208, false), (30, false), (35, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1028 then [(31, true), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1029 then [(46, true), (49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1030 then [(51, false), (41, false), (49, false), (25, true), (208, false), (33, false), (30, false), (125, false), (52, false), (37, false), (44, false), (42, false), (47, false), (38, false), (27, false), (24, false)] else
  bif i == 1031 then [(63, true), (354, true), (51, true), (46, false), (59, true), (55, true), (53, true), (30, false), (280, false), (57, true), (38, false), (435, true)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 1032 then [(49, false), (30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1033 then [(51, true), (310, true), (305, false), (40, false), (49, true), (53, true), (318, true), (45, true), (57, true), (52, false), (44, false), (42, false), (435, true)] else
  bif i == 1034 then [(30, false), (52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1035 then [(40, false), (30, true), (45, true), (39, false), (32, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1036 then [(49, true), (40, true), (35, true), (31, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1037 then [(208, true), (30, true), (35, true), (201, false), (37, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1038 then [(33, false), (317, true), (29, false), (36, false), (208, false), (49, false), (30, true), (31, false), (52, false), (39, false), (197, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1039 then [(26, true), (46, false), (20, true), (28, false), (29, false), (43, false), (36, false), (208, false), (49, false), (31, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 1040 then [(21, false), (139, true), (18, false), (174, true), (26, false), (28, false), (25, true), (36, false), (31, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1041 then [(19, false), (22, false), (15, true), (23, false), (139, true), (8, true), (18, false), (26, false), (46, false), (28, false), (29, false), (36, false), (49, false), (39, false), (37, false), (38, false), (27, false)] else
  bif i == 1042 then [(139, true), (18, false), (174, true), (26, false), (46, false), (20, true), (28, false), (29, false), (25, true), (36, false), (49, false), (31, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1043 then [(5, true), (98, true), (16, true), (15, true), (19, false), (8, true), (20, true), (28, false), (29, false), (208, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1044 then [(18, false), (174, true), (26, false), (46, false), (20, true), (28, false), (29, false), (25, true), (36, false), (208, false), (49, false), (31, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1045 then [(174, true), (46, false), (20, true), (28, false), (29, false), (36, false), (208, false), (49, false), (31, false), (52, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1046 then [(15, false), (168, true), (29, false), (25, true), (36, false), (31, false), (39, false), (47, false), (435, true)] else
  bif i == 1047 then [(15, false), (20, true), (29, false), (25, true), (36, false), (175, true), (31, false), (39, false), (47, false), (27, false), (435, true), (24, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 1048 then [(46, false), (20, true), (28, false), (29, false), (36, false), (208, false), (49, false), (31, false), (52, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1049 then [(281, false), (46, true), (55, true), (43, false), (49, false), (280, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1050 then [(56, true), (58, true), (310, true), (296, false), (41, false), (46, true), (60, true), (55, true), (43, false), (208, false), (49, false), (40, true), (45, true), (31, false), (57, true), (52, false), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1051 then [(51, false), (61, false), (397, true), (347, false), (54, false), (65, true), (56, false), (53, false), (411, true), (41, false), (15, true), (60, true), (20, true), (28, false), (25, true), (36, false), (208, false), (49, false), (31, false), (52, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1052 then [(410, true), (54, false), (56, false), (58, true), (53, false), (41, false), (15, true), (28, false), (25, true), (36, false), (208, false), (49, false), (31, false), (57, true), (52, false), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1053 then [(54, false), (65, true), (56, false), (53, false), (296, false), (41, false), (15, true), (28, false), (36, false), (208, false), (49, false), (31, false), (57, true), (52, false), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1054 then [(53, false), (28, false), (29, false), (36, false), (208, false), (49, false), (40, true), (31, false), (52, false), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1055 then [(58, true), (410, true), (53, true), (296, false), (41, false), (46, true), (29, false), (55, true), (49, false), (280, false), (57, true), (39, false), (37, false), (44, false), (47, false), (38, false), (27, false), (435, true)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1040 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 1056 then [(54, false), (58, false), (410, true), (53, true), (296, false), (281, true), (60, true), (28, false), (55, true), (49, false), (45, true), (57, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1057 then [(36, false), (208, false), (49, false), (40, true), (30, true), (31, false), (52, false), (39, false), (197, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (190, true), (435, true), (24, false)] else
  bif i == 1058 then [(52, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1059 then [(57, true), (310, true), (41, false), (56, true), (281, false), (46, false), (28, false), (31, false), (49, false), (52, true), (39, false), (37, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1060 then [(46, false), (33, false), (28, false), (208, false), (31, false), (49, false), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1061 then [(281, false), (57, false), (45, false), (46, true), (49, false), (43, true), (52, true), (39, false), (330, true), (37, false), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1062 then [(281, true), (275, false), (46, true), (33, false), (28, false), (49, false), (43, true), (52, true), (37, false), (47, false), (38, false), (27, false), (435, true)] else
  bif i == 1063 then [(33, false), (28, false), (208, false), (31, false), (49, false), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 1064 then [(28, false), (208, false), (31, false), (49, false), (43, true), (36, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1065 then [(33, true), (45, false), (46, true), (28, true), (49, false), (43, true), (36, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (34, true)] else
  bif i == 1066 then [(56, false), (40, false), (53, false), (25, true), (29, false), (21, true), (33, false), (51, true), (45, false), (46, true), (208, false), (31, false), (49, false), (280, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (27, false), (435, true), (206, false)] else
  bif i == 1067 then [(281, true), (25, true), (29, false), (21, true), (33, false), (45, false), (46, true), (208, false), (31, false), (49, false), (43, true), (36, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (206, false)] else
  bif i == 1068 then [(45, false), (46, true), (208, false), (31, false), (49, false), (43, true), (36, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1069 then [(46, true), (208, false), (31, false), (49, false), (43, true), (36, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1070 then [(51, false), (276, true), (41, false), (29, false), (281, false), (33, false), (50, true), (30, false), (208, false), (31, false), (49, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (27, false), (435, true), (24, false)] else
  bif i == 1071 then [(208, false), (31, false), (49, false), (43, true), (36, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 1072 then [(31, false), (49, false), (43, true), (36, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1073 then [(208, true), (49, false), (43, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1074 then [(35, false), (33, false), (49, false), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1075 then [(46, true), (275, false), (329, true), (28, false), (33, false), (49, false), (43, true), (52, true), (39, false), (436, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1076 then [(33, false), (208, false), (31, true), (49, false), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (34, true)] else
  bif i == 1077 then [(49, false), (43, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1078 then [(33, true), (49, true), (280, false), (36, true), (32, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1079 then [(35, false), (49, true), (280, false), (39, false), (37, false), (44, false), (42, false), (48, false), (435, true)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 1080 then [(45, false), (275, false), (46, true), (33, false), (49, true), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (435, true)] else
  bif i == 1081 then [(275, false), (46, true), (435, true), (33, false), (49, true), (43, true), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false)] else
  bif i == 1082 then [(43, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1083 then [(275, false), (33, false), (49, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1084 then [(280, false), (46, true), (275, true), (53, true), (28, true), (49, true), (43, false), (52, true), (39, false), (32, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1085 then [(65, true), (409, true), (57, true), (396, true), (50, false), (42, false)] else
  bif i == 1086 then [(409, true), (57, true), (396, true), (50, false), (29, false), (31, false), (51, true), (53, true), (296, false), (52, true), (39, false), (37, false), (42, false), (47, false), (38, false), (27, false), (435, true)] else
  bif i == 1087 then [(50, false), (29, false), (31, false), (30, false), (280, true), (46, true), (410, true), (53, true), (33, false), (296, false), (49, true), (52, true), (39, false), (37, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1056 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 1088 then [(26, false), (175, true), (25, true), (29, false), (31, false), (208, false), (21, true), (40, false), (30, false), (33, false), (43, false), (39, false), (37, false), (44, false), (47, false), (27, false)] else
  bif i == 1089 then [(35, true), (46, true), (33, false), (49, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1090 then [(175, true), (26, true), (409, true), (139, true), (29, false), (297, false), (25, true), (35, false), (208, false), (21, true), (30, false), (51, true), (33, false), (43, false), (52, true), (37, false), (44, false), (47, false), (38, false), (27, false), (435, true), (24, false)] else
  bif i == 1091 then [(26, true), (409, true), (139, true), (29, false), (297, false), (25, true), (35, false), (208, false), (21, true), (30, false), (51, true), (33, false), (43, false), (52, true), (32, true), (37, false), (44, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1092 then [(46, true), (33, false), (49, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1093 then [(33, false), (49, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1094 then [(17, true), (21, true), (139, true), (29, false), (26, true), (28, false), (25, true), (30, false), (35, false), (208, false), (43, false), (224, true), (37, false), (44, false), (27, false), (24, false)] else
  bif i == 1095 then [(20, true), (16, true), (175, true), (19, false), (21, true), (164, false), (28, false), (25, true), (30, false), (208, false), (27, false), (24, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 1096 then [(21, true), (139, true), (29, false), (26, true), (28, false), (25, true), (30, false), (35, false), (208, false), (43, false), (37, false), (44, false), (47, false), (27, false), (24, false)] else
  bif i == 1097 then [(49, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1098 then [(35, false), (33, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1099 then [(21, true), (15, true), (26, true), (25, true), (28, false), (29, false), (31, false), (36, false), (175, true), (208, false), (49, false), (39, false), (37, false), (44, false), (47, false), (38, false), (24, false)] else
  bif i == 1100 then [(20, false), (21, false), (26, true), (25, true), (28, false), (31, false), (208, false), (39, false), (47, false), (38, false), (24, false)] else
  bif i == 1101 then [(26, true), (28, false), (29, false), (31, false), (45, true), (36, false), (208, false), (49, false), (43, false), (52, true), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1102 then [(139, true), (174, true), (15, true), (21, false), (26, false), (25, true), (28, false), (29, false), (31, false), (36, false), (140, true), (49, false), (39, false), (37, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1103 then [(18, true), (23, false), (173, true), (27, false)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1096 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 1104 then [(22, true), (129, true), (9, true), (173, true), (15, true), (16, true), (26, false), (28, false), (29, false), (36, false), (44, false), (47, false), (38, false), (27, false)] else
  bif i == 1105 then [(15, true), (296, true), (21, false), (26, false), (28, false), (29, false), (31, false), (36, false), (208, false), (49, false), (43, false), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1106 then [(21, false), (28, false), (29, false), (31, false), (45, true), (36, false), (208, false), (49, false), (43, false), (52, true), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1107 then [(15, false), (21, true), (25, true), (28, false), (29, false), (31, false), (36, false), (175, true), (208, false), (39, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1108 then [(8, true), (12, true), (11, true), (15, true), (21, true), (25, true), (29, false), (31, false), (208, false), (49, false), (39, false), (37, false), (47, false), (38, false), (27, false), (24, false)] else
  bif i == 1109 then [(20, false), (15, true), (21, true), (26, false), (25, true), (28, false), (29, false), (31, false), (36, false), (208, false), (49, false), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1110 then [(18, true), (20, true), (15, true), (21, true), (25, true), (28, false), (29, false), (31, false), (208, false), (49, false), (39, false), (37, false), (47, false), (38, false), (27, false), (24, false)] else
  bif i == 1111 then [(33, true), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 1112 then [(30, true), (31, false), (208, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1113 then [(281, false), (296, true), (329, true), (59, true), (30, false), (55, true), (208, false), (53, true), (49, false), (43, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (27, false), (435, true)] else
  bif i == 1114 then [(46, false), (281, true), (59, true), (30, false), (55, true), (31, false), (208, false), (315, false), (53, true), (33, false), (49, false), (52, true), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1115 then [(56, true), (58, true), (410, true), (59, true), (37, false), (47, false), (27, false)] else
  bif i == 1116 then [(56, false), (50, false), (281, true), (29, false), (21, true), (30, false), (25, true), (31, false), (175, true), (208, false), (33, false), (185, true), (43, false), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (206, false)] else
  bif i == 1117 then [(409, true), (346, false), (56, true), (29, false), (49, false), (39, false), (37, false), (47, false), (27, false)] else
  bif i == 1118 then [(296, true), (29, false), (59, true), (30, false), (31, false), (208, false), (33, false), (49, false), (185, true), (43, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1119 then [(50, false), (296, false), (29, false), (21, true), (30, false), (31, false), (208, false), (33, false), (49, false), (185, true), (43, false), (52, true), (39, false), (37, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true), (206, false)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1112 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 1120 then [(56, true), (410, true), (296, false), (29, false), (59, true), (30, false), (305, false), (49, false), (52, true), (39, false), (37, false), (44, false), (47, false), (27, false), (435, true)] else
  bif i == 1121 then [(31, false), (208, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1122 then [(317, false), (65, true), (63, true), (59, true), (329, true), (296, false), (51, true), (53, true), (33, false), (49, false), (43, false), (52, true), (37, false), (47, false), (435, true)] else
  bif i == 1123 then [(56, false), (59, true), (329, true), (296, false), (29, false), (35, false), (33, false), (49, false), (43, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1124 then [(59, true), (296, false), (30, false), (29, false), (35, false), (208, false), (33, false), (176, true), (49, false), (43, false), (52, true), (39, false), (37, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1125 then [(208, false), (37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1126 then [(37, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1127 then [(57, false), (61, false), (409, true), (345, false), (52, false), (126, false), (9, true), (21, false), (65, true), (20, true), (56, false), (15, true), (139, true), (175, true), (49, false), (208, false), (26, true), (25, true), (36, false), (31, false), (185, true), (33, false), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 1128 then [(30, true), (32, true), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1129 then [(56, false), (310, true), (317, true), (40, false), (45, false), (39, false), (50, true), (53, true), (33, false), (43, false), (280, false), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1130 then [(52, true), (363, false), (310, true), (317, true), (35, false), (208, false), (53, true), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (48, false), (435, true), (34, true)] else
  bif i == 1131 then [(59, true), (35, false), (32, true), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1132 then [(35, false), (32, true), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1133 then [(409, true), (45, true), (52, false), (39, false), (56, true), (29, false), (208, false), (30, false), (53, true), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1134 then [(49, true), (45, true), (52, false), (208, false), (53, true), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1135 then [(281, true), (54, true), (49, false), (316, true), (45, true), (31, false), (53, true), (37, true), (42, false)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1128 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 1136 then [(54, true), (49, false), (328, true), (45, true), (52, false), (31, false), (53, true), (43, false), (37, true), (42, false), (38, false), (435, true)] else
  bif i == 1137 then [(46, false), (410, true), (346, false), (54, false), (49, false), (45, true), (56, true), (31, false), (30, false), (33, false), (37, true), (44, false), (42, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1138 then [(281, false), (346, false), (54, false), (49, false), (328, true), (52, false), (308, false), (56, true), (31, false), (30, false), (53, true), (33, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1139 then [(52, false), (39, false), (56, true), (29, false), (31, false), (208, false), (30, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1140 then [(328, true), (49, false), (45, true), (309, false), (52, true), (31, false), (53, true), (37, true), (42, false), (47, false), (38, false)] else
  bif i == 1141 then [(281, true), (45, true), (37, true), (47, false)] else
  bif i == 1142 then [(49, false), (45, true), (52, true), (39, false), (56, true), (29, false), (31, false), (30, false), (53, true), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1143 then [(45, true), (52, true), (39, false), (56, true), (29, false), (31, false), (30, false), (53, true), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 1144 then [(281, false), (46, true), (45, false), (52, true), (39, false), (53, true), (33, false), (44, false), (42, false), (47, false), (38, false), (435, true)] else
  bif i == 1145 then [(409, true), (50, false), (317, true), (49, false), (40, false), (45, false), (52, true), (39, false), (56, true), (29, false), (31, false), (53, true), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1146 then [(50, false), (49, false), (40, false), (45, false), (52, true), (39, false), (56, true), (188, true), (33, false), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1147 then [(49, false), (40, false), (45, false), (52, true), (39, false), (56, true), (188, true), (33, false), (43, false), (263, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1148 then [(39, false), (56, true), (188, true), (208, false), (30, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1149 then [(56, true), (188, true), (208, false), (30, false), (33, false), (436, true), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1150 then [(281, false), (50, false), (40, false), (296, false), (56, false), (53, true), (272, true), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1151 then [(49, true), (52, true), (45, false), (20, true), (56, false), (25, true), (31, false), (208, false), (21, true), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (206, false)] else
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
  bif i == 1152 then [(296, false), (49, false), (293, true), (52, true), (46, true), (45, false), (20, true), (25, true), (29, false), (31, false), (208, false), (21, true), (30, false), (53, true), (33, false), (43, false), (37, true), (42, false), (47, false), (48, false), (435, true), (206, false)] else
  bif i == 1153 then [(45, false), (56, false), (25, true), (29, false), (31, false), (208, false), (21, true), (30, false), (185, true), (33, false), (436, true), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1154 then [(50, false), (49, false), (281, false), (39, false), (56, false), (53, true), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1155 then [(157, true), (138, true), (54, false), (52, false), (41, false), (20, true), (29, false), (21, true), (30, false), (42, false), (24, false)] else
  bif i == 1156 then [(54, false), (52, false), (41, false), (46, false), (49, false), (410, true), (39, false), (56, false), (25, true), (29, false), (31, false), (208, false), (30, false), (33, false), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1157 then [(69, true), (52, false), (48, false), (47, false), (409, true), (51, false), (65, true), (46, false), (56, false)] else
  bif i == 1158 then [(52, false), (296, true), (49, false), (45, true), (56, false), (25, true), (29, false), (31, false), (208, false), (30, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1159 then [(52, true), (41, false), (46, false), (310, true), (49, false), (45, true), (65, true), (56, false), (31, false), (208, false), (30, false), (53, true), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (27, false), (435, true)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 1160 then [(49, false), (45, true), (56, false), (25, true), (29, false), (31, false), (208, false), (30, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (24, false)] else
  bif i == 1161 then [(32, true), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1162 then [(188, true), (30, false), (32, false), (28, true), (33, false)] else
  bif i == 1163 then [(52, true), (310, true), (208, false), (30, false), (41, false), (49, false), (46, false), (281, false), (39, false), (56, false), (53, true), (43, false), (44, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1164 then [(51, true), (55, true), (60, true), (52, false), (310, true), (30, false), (49, false), (46, false), (281, false), (39, false), (53, true), (44, false), (38, false), (48, false), (435, true)] else
  bif i == 1165 then [(54, false), (61, true), (293, true), (60, true), (52, false), (65, true), (30, false), (410, true), (41, false), (49, false), (39, false), (44, false), (42, false), (48, false)] else
  bif i == 1166 then [(29, false), (208, false), (30, false), (41, false), (49, false), (46, false), (281, false), (39, false), (56, false), (53, true), (43, false), (280, false), (272, true), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true)] else
  bif i == 1167 then [(57, false), (354, true), (409, true), (61, true), (52, false), (30, false), (41, false), (42, false), (47, false)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 1168 then [(65, true), (63, false), (57, true), (397, true), (409, true), (51, false), (52, false), (30, false), (41, false), (32, false), (42, false)] else
  bif i == 1169 then [(409, true), (51, false), (310, true), (55, true), (60, true), (52, false), (30, false), (41, false), (46, false), (56, false), (32, false), (53, true), (42, false), (47, false), (48, false)] else
  bif i == 1170 then [(52, false), (31, false), (185, true), (30, false), (41, false), (49, false), (46, false), (45, true), (281, false), (39, false), (56, false), (32, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1171 then [(52, true), (208, false), (435, true), (30, false), (41, false), (49, false), (46, false), (281, false), (39, false), (56, false), (53, true), (43, false), (44, false), (47, false), (38, false), (48, false), (27, false)] else
  bif i == 1172 then [(30, false), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1173 then [(29, true), (208, false), (52, true), (30, true), (41, false), (49, false), (46, false), (35, true), (281, false), (39, false), (56, false), (33, false), (436, true), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (435, true), (34, true)] else
  bif i == 1174 then [(55, false), (65, true), (409, true), (41, false), (49, false), (39, false), (56, false), (43, false), (42, false), (47, false), (48, false)] else
  bif i == 1175 then [(21, true), (9, true), (12, true), (74, false), (71, false), (64, false), (62, false), (25, true), (58, false), (31, false), (15, true), (20, true), (208, false), (41, false), (39, false), (56, false), (32, false), (42, false), (47, false), (38, false), (48, false), (24, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 1176 then [(208, false), (52, true), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1177 then [(21, false), (64, false), (63, false), (61, false), (9, true), (15, true), (12, true), (73, false), (57, false), (140, true), (62, false), (54, false), (164, false), (20, true), (31, false), (41, false), (46, false), (39, false), (56, false), (32, false), (33, false), (207, false), (43, false), (44, false), (47, false), (38, false), (48, false), (24, false)] else
  bif i == 1178 then [(52, true), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1179 then [(62, false), (54, false), (409, true), (52, false), (49, false), (32, false), (44, false), (42, false), (47, false)] else
  bif i == 1180 then [(139, true), (12, true), (15, true), (69, false), (66, false), (61, false), (54, false), (20, true), (26, true), (25, true), (29, false), (31, false), (52, false), (49, false), (46, false), (39, false), (32, false), (207, false), (38, false), (24, false)] else
  bif i == 1181 then [(208, true), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1182 then [(26, true), (12, true), (73, false), (64, false), (66, false), (61, false), (63, false), (57, false), (25, true), (31, false), (20, true), (208, false), (52, false), (41, false), (46, false), (39, false), (56, false), (32, false), (33, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (206, false)] else
  bif i == 1183 then [(54, false), (57, false), (31, false), (409, true), (29, false), (208, false), (52, false), (41, false), (49, false), (46, false), (39, false), (56, false), (32, false), (33, false), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1176 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 1184 then [(57, false), (31, false), (409, true), (310, true), (29, false), (208, false), (52, false), (41, false), (49, false), (46, false), (39, false), (56, false), (32, false), (33, false), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1185 then [(51, false), (57, true), (409, true), (65, true), (29, false), (52, false), (41, false), (49, false), (46, false), (39, false), (56, false), (47, false), (48, false)] else
  bif i == 1186 then [(57, true), (409, true), (310, true), (65, true), (29, false), (55, true), (52, false), (41, false), (49, false), (46, false), (39, false), (56, false), (32, false), (53, true), (44, false), (42, false), (47, false), (48, false)] else
  bif i == 1187 then [(409, true), (29, false), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1188 then [(26, true), (127, false), (223, true), (126, false), (10, true), (57, false), (224, true), (25, true), (31, false), (63, false), (20, true), (29, false), (208, false), (39, false), (33, false), (44, false), (47, false), (38, false), (48, false), (27, false)] else
  bif i == 1189 then [(57, false), (25, true), (70, true), (31, false), (59, true), (51, false), (54, false), (29, false), (208, false), (52, false), (410, true), (41, false), (46, false), (39, false), (56, false), (32, false), (33, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (24, false)] else
  bif i == 1190 then [(29, false), (56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1191 then [(57, true), (409, true), (36, false), (31, false), (52, false), (49, false), (39, false), (56, false), (32, false), (33, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 1192 then [(54, false), (57, false), (409, true), (26, true), (31, false), (208, false), (52, false), (41, false), (49, false), (46, false), (39, false), (56, false), (32, false), (33, false), (44, false), (42, false), (47, false), (38, false), (48, false), (27, false), (206, false)] else
  bif i == 1193 then [(56, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1194 then [(52, false), (54, true), (57, false), (208, false), (31, false), (56, true), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1195 then [(281, false), (49, false), (52, true), (54, true), (57, false), (31, false), (39, false), (56, true), (32, false), (53, true), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1196 then [(61, false), (66, true), (40, false), (49, false), (409, true), (57, false), (31, false), (56, true)] else
  bif i == 1197 then [(396, false), (62, false), (61, true), (51, true), (40, false), (45, false), (49, false), (409, true), (52, true), (54, true), (31, false), (345, false), (32, false), (53, true), (280, false), (48, false), (435, true)] else
  bif i == 1198 then [(396, true), (61, true), (66, true), (51, true), (40, false), (45, false), (49, false), (409, true), (57, false), (31, false), (345, false), (32, false), (53, true), (280, false), (48, false), (435, true)] else
  bif i == 1199 then [(49, false), (52, true), (54, true), (57, false), (35, true), (31, false), (29, true), (39, false), (56, true), (32, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1192 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 1200 then [(54, true), (57, false), (31, false), (29, true), (39, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1201 then [(52, true), (410, true), (61, true), (41, true), (40, false), (49, true), (54, false), (31, false), (39, false), (56, true), (43, false), (37, true), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1202 then [(49, true), (54, false), (208, false), (31, false), (39, false), (56, true), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1203 then [(52, false), (30, false), (346, false), (49, false), (54, false), (31, false), (308, false), (56, true), (53, true), (33, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1204 then [(281, false), (297, true), (52, true), (46, true), (49, false), (39, false), (53, true), (280, false), (272, true), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1205 then [(50, false), (45, false), (410, true), (52, true), (189, true), (61, true), (40, false), (363, false), (49, false), (54, false), (31, false), (39, false), (56, true), (53, true), (280, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1206 then [(40, false), (57, false), (31, false), (29, true), (39, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1207 then [(57, false), (31, false), (29, true), (39, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 1208 then [(57, true), (60, true), (51, false), (41, false), (46, false), (410, true), (59, true), (54, false), (31, false), (56, true)] else
  bif i == 1209 then [(61, true), (57, false), (60, true), (51, false), (45, true), (346, false), (54, false), (39, false), (49, false), (31, false), (56, true), (53, true), (43, false), (37, true), (42, false), (47, false), (38, false), (435, true)] else
  bif i == 1210 then [(264, false), (30, true), (45, true), (54, false), (39, false), (49, false), (31, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1211 then [(264, true), (281, false), (54, false), (39, false), (314, false), (49, false), (56, true), (53, true), (33, false), (37, true), (44, false), (42, false), (47, false), (48, false), (435, true)] else
  bif i == 1212 then [(45, true), (54, false), (39, false), (49, false), (31, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1213 then [(54, false), (39, false), (49, false), (31, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1214 then [(50, true), (61, true), (364, true), (51, true), (293, true), (52, true), (45, false), (305, false), (39, false), (31, false), (56, true), (53, true), (280, false), (42, false), (47, false), (435, true)] else
  bif i == 1215 then [(61, true), (364, true), (40, false), (52, true), (45, false), (54, true), (39, false), (49, false), (31, false), (56, true), (53, true), (43, false), (280, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1208 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1184 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 1216 then [(50, false), (61, false), (409, true), (40, false), (45, false), (54, true), (39, false), (49, false), (56, true), (53, true), (43, false), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1217 then [(45, false), (54, true), (39, false), (49, false), (31, false), (56, true), (32, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (24, false)] else
  bif i == 1218 then [(52, true), (281, false), (54, true), (39, false), (31, false), (56, true), (32, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true)] else
  bif i == 1219 then [(49, false), (52, false), (45, true), (54, true), (39, false), (35, true), (31, false), (56, true), (53, true), (43, false), (37, true), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1220 then [(45, true), (54, true), (39, false), (35, true), (31, false), (56, true), (32, false), (33, false), (43, false), (37, true), (44, false), (42, false), (47, false), (38, false), (48, false), (435, true), (34, true)] else
  bif i == 1221 then [(54, true), (39, false), (31, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1222 then [(39, false), (31, false), (33, false), (43, false), (44, false), (42, false), (47, false), (435, true), (34, true), (24, false)] else
  bif i == 1223 then [(139, true), (96, false), (110, false), (65, false), (60, false), (30, false), (49, false), (16, true), (45, false), (33, false)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 1224 then [(11, true), (139, true), (12, true), (9, true), (65, false), (60, false), (30, false), (49, false), (16, true), (45, false), (33, false), (42, false), (24, false)] else
  bif i == 1225 then [(65, false), (81, true), (62, false), (30, false), (138, true), (60, false), (49, false), (16, true), (32, false), (45, false), (33, false), (47, false)] else
  bif i == 1226 then [(30, false), (21, true), (138, true), (16, true), (40, false), (35, false), (435, false), (197, false), (24, false), (188, false), (27, true), (45, false), (33, false), (42, false)] else
  bif i == 1227 then [(282, false), (50, false), (55, true), (330, true), (54, true), (46, true), (49, false), (436, true), (45, false), (47, false)] else
  bif i == 1228 then [(174, true), (185, true), (207, false), (28, false), (435, false), (164, false), (25, true), (30, false), (16, true), (24, false), (32, false), (35, false), (33, false)] else
  bif i == 1229 then [(21, true), (138, true), (175, true), (207, false), (28, false), (435, false), (25, true), (16, true), (26, true), (33, false)] else
  bif i == 1230 then [(23, false), (21, false), (138, true), (175, true), (22, false), (28, false), (16, true), (24, false), (26, true), (33, false)] else
  bif i == 1231 then [(185, true), (207, false), (28, false), (435, false), (25, true), (30, false), (16, true), (24, false), (32, false), (26, true), (35, false), (33, false)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1224 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 1232 then [(25, true), (21, false), (22, false), (138, true), (207, false), (28, false), (435, false), (16, true), (24, false), (26, true), (33, false)] else
  bif i == 1233 then [(14, false), (11, false), (97, true), (117, true), (35, false), (21, false), (28, false)] else
  bif i == 1234 then [(175, true), (45, true), (18, true), (25, false), (24, false), (11, false), (14, false), (30, false), (208, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1235 then [(207, true), (36, true), (29, true), (27, true)] else
  bif i == 1236 then [(18, true), (25, false), (175, true), (24, false), (11, false), (14, false), (30, false), (208, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1237 then [(18, false), (11, false), (14, false), (17, false), (138, true), (22, false), (16, true)] else
  bif i == 1238 then [(435, false), (24, false), (11, false), (14, false), (30, false), (208, true), (207, false), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1239 then [(24, false), (11, false), (14, false), (30, false), (208, true), (207, false), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 1240 then [(97, true), (435, true), (24, true), (11, false), (14, false), (30, false), (208, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1241 then [(33, false), (168, true), (1, false), (20, true), (9, false), (98, true), (0, false), (12, false), (10, false), (435, true), (24, true), (11, false), (14, false), (30, false), (176, true), (17, false), (15, false), (21, true), (22, false), (28, false)] else
  bif i == 1242 then [(435, true), (11, false), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1243 then [(12, false), (33, false), (435, false), (24, true), (11, false), (14, false), (207, false), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1244 then [(11, false), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1245 then [(435, false), (24, true), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1246 then [(37, false), (168, true), (19, false), (26, false), (25, true), (97, true), (33, false), (435, true), (24, true), (10, false), (30, false), (208, true), (36, true), (29, true), (35, false), (17, false), (22, false), (28, false)] else
  bif i == 1247 then [(12, true), (33, false), (435, true), (24, true), (11, true), (14, false), (30, false), (208, true), (36, true), (176, true), (29, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1232 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 1248 then [(33, false), (435, true), (24, true), (11, true), (14, false), (30, false), (208, true), (36, true), (176, true), (29, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1249 then [(24, true), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1250 then [(18, false), (32, false), (44, false), (34, false), (435, true), (24, false), (11, true), (14, false), (35, false), (17, false), (138, true), (22, false), (16, true), (28, false)] else
  bif i == 1251 then [(12, false), (23, false), (19, false), (4, true), (45, false), (34, false), (13, false), (11, true), (14, false), (17, false), (138, true), (22, false)] else
  bif i == 1252 then [(6, false), (33, false), (435, true), (24, false), (14, false), (30, false), (15, false), (22, false)] else
  bif i == 1253 then [(435, true), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1254 then [(18, true), (42, true), (34, false), (32, false), (25, false), (33, false), (6, true), (38, false), (175, true), (26, true), (24, false), (11, true), (14, false), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1255 then [(18, false), (25, false), (127, true), (33, false), (175, true), (26, true), (24, false), (98, true), (120, true), (10, false), (14, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 1256 then [(38, false), (14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1257 then [(33, false), (127, true), (42, false), (435, false), (24, false), (11, true), (14, false), (30, false), (208, true), (207, false), (36, true), (27, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1258 then [(33, true), (435, false), (24, false), (20, true), (11, true), (208, true), (36, true), (29, true), (27, true), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1259 then [(42, false), (33, false), (435, false), (24, false), (11, true), (14, false), (30, false), (208, true), (207, false), (36, true), (27, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1260 then [(96, true), (25, false), (175, true), (26, true), (24, false), (20, true), (14, false), (138, true), (16, true)] else
  bif i == 1261 then [(14, false), (208, true), (36, true), (29, true), (27, true), (35, false), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1262 then [(435, false), (26, true), (24, false), (20, true), (13, false), (19, true), (120, false), (208, true), (207, false), (29, true), (27, true), (17, false), (138, true), (21, true), (137, false), (22, false)] else
  bif i == 1263 then [(0, true), (14, true), (17, false), (138, true), (22, false), (16, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 1264 then [(24, false), (44, true), (36, true), (29, true), (20, true), (13, false), (19, true), (120, false), (208, true), (27, true), (17, false), (138, true), (21, true), (137, false), (22, false), (28, false)] else
  bif i == 1265 then [(175, true), (24, true), (33, false), (20, true), (13, false), (19, true), (21, true), (28, false)] else
  bif i == 1266 then [(33, false), (5, false), (36, true), (29, true), (20, true), (0, false), (13, false), (19, true), (11, false), (120, false), (208, true), (27, true), (17, false), (15, false), (138, true), (21, true), (137, false), (22, false), (28, false)] else
  bif i == 1267 then [(12, true), (36, true), (29, true), (14, true), (208, true), (27, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1268 then [(36, true), (29, true), (14, true), (208, true), (27, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1269 then [(175, true), (12, false), (24, true), (97, true), (20, true), (13, false), (19, true), (17, false), (21, true), (22, false)] else
  bif i == 1270 then [(127, true), (24, true), (35, false), (197, true), (207, false), (36, false), (168, true), (97, true), (20, true), (19, true), (14, true), (121, true), (17, false), (15, false), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1271 then [(435, true), (10, false), (2, false), (5, false), (24, true), (35, false), (33, true), (176, true), (201, true), (20, true), (19, true), (15, false), (21, true), (28, false)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 1272 then [(24, true), (35, false), (207, false), (33, true), (36, false), (139, true), (176, true), (201, true), (14, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1273 then [(33, true), (29, true), (14, true), (208, true), (27, true), (17, false), (138, true), (21, true), (22, false), (16, true), (28, false)] else
  bif i == 1274 then [(208, true), (28, false), (27, true), (12, false), (24, false), (14, true), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1275 then [(28, false), (27, true), (12, false), (24, false), (14, true), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1276 then [(27, true), (12, false), (24, false), (14, true), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1277 then [(12, false), (24, false), (14, true), (17, false), (138, true), (21, true), (22, false), (16, true)] else
  bif i == 1278 then [(127, true), (167, true), (18, false), (12, true), (17, false), (138, true), (22, false), (16, true)] else
  bif i == 1279 then [(189, true), (31, true), (26, false), (24, false), (29, true), (22, false)] else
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
  bif i == 1280 then [(190, false), (27, false), (33, true)] else
  bif i == 1281 then [(32, false), (44, true), (24, false), (17, false), (22, false), (435, true), (27, false)] else
  bif i == 1282 then [(36, false), (46, true), (44, false), (197, true), (35, false), (435, true)] else
  bif i == 1283 then [(35, true), (201, true), (30, false), (34, false), (33, true), (22, false), (435, true), (27, false)] else
  bif i == 1284 then [(38, true), (35, false), (201, true), (33, true), (22, false), (435, true), (27, false)] else
  bif i == 1285 then [(37, true), (16, false), (44, false), (40, true), (25, false), (35, false), (34, false), (435, true)] else
  bif i == 1286 then [(37, false), (17, false), (38, false), (201, true), (34, false), (33, true), (22, false), (27, false)] else
  bif i == 1287 then [(44, false), (42, false), (281, false), (37, true), (280, false), (35, false), (435, true)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 1288 then [(37, true), (49, false), (40, true), (38, false), (35, false), (30, false), (34, false), (435, true)] else
  bif i == 1289 then [(24, true), (175, true), (26, true), (30, false), (25, true), (208, false), (48, false), (37, false), (44, false), (39, false), (22, false)] else
  bif i == 1290 then [(138, true), (23, false), (117, false), (16, true), (24, false), (175, true), (164, false), (26, true), (208, false), (32, false), (22, false), (27, false)] else
  bif i == 1291 then [(49, true), (42, true), (37, false), (44, false), (35, false), (435, true)] else
  bif i == 1292 then [(50, true), (52, true), (45, false), (43, false), (49, true), (280, false), (48, false), (39, false), (435, true), (44, false)] else
  bif i == 1293 then [(23, true), (16, true), (24, false), (17, true), (27, false), (164, false), (30, false), (208, false), (22, false)] else
  bif i == 1294 then [(24, false), (34, false), (45, false), (17, true), (32, false), (40, false), (27, false), (48, false), (26, true), (30, false), (25, true), (208, false), (22, false)] else
  bif i == 1295 then [(18, true), (117, false), (16, true), (23, false), (175, true), (24, false), (27, false), (164, false), (26, true), (208, false), (22, false)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 1296 then [(16, true), (23, false), (175, true), (24, false), (17, true), (27, false), (26, true), (30, false), (25, true), (208, false), (22, false)] else
  bif i == 1297 then [(20, true), (138, true), (18, true), (16, false), (23, false), (157, true), (24, false), (17, true), (27, false), (167, false), (208, false), (22, false)] else
  bif i == 1298 then [(18, true), (16, false), (23, false), (157, true), (24, false), (17, true), (27, false), (164, false), (208, false), (22, false)] else
  bif i == 1299 then [(12, true), (10, true), (14, false), (117, false), (13, false), (21, false), (19, false), (18, false), (16, false), (23, false), (24, false), (139, true)] else
  bif i == 1300 then [(11, false), (12, false), (80, true), (21, false), (15, true), (174, true), (19, false), (122, true), (139, true), (18, false), (164, false), (16, false), (23, false), (17, true), (22, false)] else
  bif i == 1301 then [(19, false), (18, false), (164, false), (16, false), (23, false), (24, false), (17, true), (27, false), (208, false), (22, false)] else
  bif i == 1302 then [(164, false), (16, false), (23, false), (175, true), (24, false), (17, true), (27, false), (208, false), (22, false)] else
  bif i == 1303 then [(11, true), (12, false), (117, false), (13, false), (26, false), (139, true), (18, false), (16, false), (23, false), (24, false), (17, true), (22, false)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 1304 then [(12, false), (26, false), (15, true), (21, false), (139, true), (18, false), (16, false), (23, false), (24, false), (17, true), (140, true), (22, false)] else
  bif i == 1305 then [(21, false), (139, true), (18, false), (164, true), (16, false), (23, false), (24, false), (17, true), (27, false), (140, true), (22, false)] else
  bif i == 1306 then [(139, true), (127, false), (13, false), (11, false), (12, true), (117, false), (18, false), (23, false)] else
  bif i == 1307 then [(98, true), (6, true), (27, false), (9, false), (208, true), (13, false), (11, false), (18, false), (16, false), (23, false), (24, false)] else
  bif i == 1308 then [(208, true), (156, false), (34, false), (31, false), (45, true), (36, false), (435, true), (29, false), (27, false), (24, false), (18, false)] else
  bif i == 1309 then [(296, false), (42, false), (55, true), (47, false), (281, false), (272, true), (44, false), (48, false), (37, false), (36, false), (38, false), (435, true), (27, false)] else
  bif i == 1310 then [(208, true), (45, true), (34, false), (31, false), (36, false), (435, true), (29, false), (27, false), (24, false), (18, false)] else
  bif i == 1311 then [(45, true), (34, false), (31, false), (36, false), (435, true), (29, false), (27, false), (24, false), (18, false)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1304 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 1312 then [(37, false), (45, false), (34, false), (31, false), (36, false), (435, true), (29, false), (24, false)] else
  bif i == 1313 then [(39, false), (44, true), (435, true), (36, false), (37, true)] else
  bif i == 1314 then [(37, true), (34, false), (36, false), (435, true), (29, false), (24, false)] else
  bif i == 1315 then [(34, false), (31, false), (36, false), (435, true), (29, false), (27, false), (24, false)] else
  bif i == 1316 then [(47, false), (45, false), (31, false), (39, true), (44, false), (37, false), (36, false), (435, true)] else
  bif i == 1317 then [(53, true), (345, false), (52, true), (51, true), (41, false), (55, true), (281, false), (34, false), (31, false), (44, false), (36, false), (435, true)] else
  bif i == 1318 then [(57, true), (409, true), (52, true), (46, false), (41, false), (55, true), (281, false), (34, false), (48, false), (31, false), (38, false), (44, false), (36, false), (435, true)] else
  bif i == 1319 then [(18, true), (157, true), (168, false), (14, true), (15, true), (20, true), (37, false), (29, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 1320 then [(177, false), (136, false), (27, true), (24, false)] else
  bif i == 1321 then [(137, true), (120, false), (126, false), (18, false), (24, false)] else
  bif i == 1322 then [(97, true), (13, false), (16, false), (25, false), (19, false), (12, false), (18, false), (24, false)] else
  bif i == 1323 then [(35, true), (26, false), (208, true), (435, true), (29, true), (27, true)] else
  bif i == 1324 then [(167, false), (25, false), (28, false), (208, false), (435, true), (137, false), (15, true), (21, true), (20, true), (18, false)] else
  bif i == 1325 then [(43, true), (35, false), (21, false), (28, true), (44, false), (435, true), (12, false), (29, true), (27, true)] else
  bif i == 1326 then [(190, false), (21, false), (28, false), (35, false), (44, false), (435, true)] else
  bif i == 1327 then [(30, true), (190, true), (28, false), (17, false), (43, false), (35, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1320 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 1328 then [(1, true), (2, true), (98, true), (8, true), (12, false), (18, false), (24, false)] else
  bif i == 1329 then [(138, false), (174, false), (156, false), (31, true), (28, false), (23, true), (25, true), (29, true), (27, true), (24, false)] else
  bif i == 1330 then [(138, true), (22, false), (98, true), (8, true), (17, false), (44, false), (34, false), (12, false), (15, true), (18, false), (24, false)] else
  bif i == 1331 then [(98, true), (5, true), (358, true), (16, false), (2, true), (46, false), (60, true), (48, false), (0, true), (18, false), (33, false), (31, false), (12, false)] else
  bif i == 1332 then [(21, false), (32, false), (30, false), (28, false), (35, false), (44, false), (435, true), (12, false)] else
  bif i == 1333 then [(280, true), (174, true), (21, true), (30, false), (28, false), (33, false), (35, false)] else
  bif i == 1334 then [(48, true), (280, false), (28, false), (35, false), (44, false), (435, true)] else
  bif i == 1335 then [(46, false), (280, false), (22, false), (32, false), (28, false), (35, false), (44, false), (34, false), (435, true)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 1336 then [(37, true), (48, false), (28, false), (33, false), (35, false), (44, false), (435, true)] else
  bif i == 1337 then [(40, false), (117, false), (15, true), (16, true), (98, false), (20, false), (21, true), (18, false), (208, true), (35, false), (31, true), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1338 then [(15, true), (16, true), (98, false), (21, true), (18, false), (208, true), (35, false), (31, true), (156, true), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1339 then [(40, true), (46, true), (54, true), (38, false), (32, false), (18, false), (28, false), (33, false), (35, false), (435, true), (27, true), (24, false)] else
  bif i == 1340 then [(38, false), (164, false), (22, false), (98, false), (32, false), (18, false), (125, false), (30, false), (28, false), (33, false), (35, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1341 then [(139, true), (91, false), (2, true), (37, false), (40, false), (98, false), (21, true), (125, false), (30, false), (28, false), (156, true)] else
  bif i == 1342 then [(126, true), (120, false), (13, true), (23, false), (16, true), (20, false)] else
  bif i == 1343 then [(91, false), (2, true), (37, false), (40, false), (164, false), (25, true), (22, false), (98, false), (21, true), (18, false), (125, false), (30, false), (28, false), (33, false), (45, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1336 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1328 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 1344 then [(22, false), (98, false), (18, false), (208, true), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1345 then [(98, false), (18, false), (208, true), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1346 then [(25, true), (22, true), (16, true), (19, false), (20, false), (21, true), (32, false), (18, false), (30, false), (28, false), (27, true), (24, false)] else
  bif i == 1347 then [(22, true), (16, true), (19, false), (20, false), (21, true), (32, false), (6, true), (18, false), (30, false), (28, false), (33, false), (35, false), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1348 then [(25, false), (20, false), (32, false), (18, false), (30, false), (28, false), (33, false), (35, false), (435, true), (27, true), (24, false)] else
  bif i == 1349 then [(40, true), (38, false), (22, false), (32, false), (18, false), (28, false), (33, false), (35, false), (435, true), (27, true), (24, false)] else
  bif i == 1350 then [(54, false), (47, false), (46, true), (40, false), (38, false), (32, false), (28, false), (33, false), (35, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1351 then [(8, true), (40, false), (139, true), (22, false), (98, true), (16, true), (20, false), (6, true), (30, false), (33, false), (44, false)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 1352 then [(88, false), (92, true), (13, false), (40, false), (139, true), (98, true), (16, true), (20, false), (30, false), (44, false), (34, false), (24, false)] else
  bif i == 1353 then [(0, false), (60, false), (11, true), (42, false), (40, false), (139, true), (22, false), (16, true), (19, false), (20, false), (32, false), (18, false), (30, false), (33, false), (45, false), (44, false), (12, false), (24, false)] else
  bif i == 1354 then [(38, false), (98, true), (19, false), (20, false), (32, false), (18, false), (125, false), (30, false), (28, false), (33, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1355 then [(0, true), (139, true), (2, true), (37, false), (98, true), (16, true), (19, false), (6, true), (28, false)] else
  bif i == 1356 then [(127, true), (121, true), (60, true), (10, true), (358, true), (2, true), (48, false), (22, false), (98, true), (16, true), (18, false), (33, false), (35, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1357 then [(139, true), (409, true), (66, true), (43, false), (57, false), (49, false), (48, false), (37, false), (42, false), (40, false), (22, false), (98, true), (19, false), (20, false), (32, false), (18, false), (30, false), (28, false), (33, false), (45, false), (35, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1358 then [(18, false), (208, true), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1359 then [(208, true), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1352 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 1360 then [(18, true), (28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1361 then [(21, false), (32, false), (28, false), (35, false), (31, true), (29, true), (44, false), (435, true), (12, false), (27, true)] else
  bif i == 1362 then [(38, true), (33, false), (19, false), (32, false), (28, false), (208, false), (35, false), (185, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1363 then [(33, false), (169, true), (19, false), (20, false), (21, true), (32, false), (18, false), (28, false), (175, true), (208, false), (35, false), (185, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1364 then [(8, true), (2, true), (139, true), (25, true), (40, false), (30, false), (16, true), (21, true), (18, false), (208, false), (45, false), (156, true), (34, false), (12, false), (24, false)] else
  bif i == 1365 then [(23, false), (60, false), (37, false), (8, false), (2, true), (139, true), (22, false), (6, true), (30, false), (16, true), (19, false), (20, false), (18, false), (28, false), (45, false)] else
  bif i == 1366 then [(40, false), (42, false), (38, false), (32, false), (28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1367 then [(42, false), (38, false), (32, false), (28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 1368 then [(40, true), (58, true), (48, false), (42, true), (38, false), (208, false), (35, false), (44, false), (34, false), (435, true)] else
  bif i == 1369 then [(52, true), (53, false), (293, true), (54, true), (51, true), (49, false), (47, false), (1, true), (23, false), (2, false), (139, true), (346, false), (56, true), (40, false), (91, false), (42, true), (30, false), (20, false), (32, false), (35, false), (435, true), (12, false)] else
  bif i == 1370 then [(11, true), (1, true), (23, false), (139, true), (22, false), (40, false), (8, true), (6, true), (30, false), (16, true), (20, false), (18, false), (28, false), (12, false)] else
  bif i == 1371 then [(37, false), (11, false), (23, false), (2, false), (139, true), (40, false), (91, false), (58, true), (48, false), (42, true), (30, false), (20, false), (32, false), (35, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1372 then [(38, false), (32, false), (28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1373 then [(1, true), (8, false), (2, true), (139, true), (22, false), (25, true), (40, false), (30, false), (21, true), (18, false), (28, false), (208, false), (156, true), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1374 then [(32, false), (28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1375 then [(40, false), (30, false), (19, false), (164, true), (33, false), (45, false), (35, false), (12, false)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1368 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1360 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 1376 then [(42, false), (32, true), (28, false), (208, false), (35, false), (31, true), (156, true), (29, true), (44, false), (34, false), (435, true), (12, false), (27, true)] else
  bif i == 1377 then [(21, true), (40, false), (48, false), (32, true), (28, false), (208, false), (35, false), (201, true), (156, true), (29, true), (44, false), (34, false), (435, true), (12, false), (27, true)] else
  bif i == 1378 then [(28, false), (35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1379 then [(36, false), (30, false), (35, false), (156, true), (44, false), (435, true), (12, false), (24, false)] else
  bif i == 1380 then [(37, true), (275, false), (280, false), (40, false), (48, false), (35, false), (44, false), (435, true)] else
  bif i == 1381 then [(58, true), (54, true), (49, false), (47, false), (46, true), (42, true), (56, true), (40, false), (48, false), (33, false), (35, false), (44, false), (435, true)] else
  bif i == 1382 then [(346, false), (1, true), (61, true), (55, false), (59, false), (52, false), (364, true), (43, false), (58, false), (49, false), (47, false), (38, false), (22, false), (26, true), (56, true), (16, true), (48, false), (6, true), (19, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (45, false), (35, false), (44, false), (34, false)] else
  bif i == 1383 then [(52, false), (409, true), (53, true), (43, false), (58, false), (49, false), (47, false), (37, false), (38, false), (280, false), (22, false), (26, true), (164, false), (25, true), (56, true), (16, true), (48, false), (19, false), (20, false), (18, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 1384 then [(42, true), (22, false), (40, false), (48, false), (19, false), (20, false), (18, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1385 then [(91, false), (1, true), (174, true), (11, true), (8, false), (2, true), (99, true), (139, true), (164, false), (16, true), (40, false), (20, false), (155, false), (30, false)] else
  bif i == 1386 then [(11, true), (8, false), (2, true), (99, true), (22, false), (164, false), (25, true), (16, true), (40, false), (19, false), (20, false), (18, false), (21, true), (30, false), (208, false), (45, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1387 then [(53, true), (55, true), (52, true), (51, true), (35, false), (44, false), (34, false), (435, true)] else
  bif i == 1388 then [(40, false), (48, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1389 then [(42, false), (47, false), (37, false), (26, true), (49, false), (38, false), (263, false), (48, false), (6, true), (19, false), (21, true), (125, false), (33, false), (32, false), (30, false), (175, true), (208, false), (35, false), (224, true), (436, true), (44, false), (34, false), (435, true)] else
  bif i == 1390 then [(48, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1391 then [(22, true), (164, false), (25, true), (26, true), (169, true), (20, false), (21, true), (206, false)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1384 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 1392 then [(21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1393 then [(35, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1394 then [(28, true), (33, false), (35, true), (31, true), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1395 then [(48, true), (40, false), (38, true), (30, false), (25, false), (36, true), (20, false), (18, false), (45, false), (32, false), (44, false), (34, false), (435, true)] else
  bif i == 1396 then [(63, true), (91, false), (65, false), (61, true), (55, false), (354, true), (60, true), (10, true), (410, true), (66, true), (11, true), (49, false), (345, false), (47, false), (37, false), (42, false), (26, true), (16, true), (19, false), (18, false), (28, false), (33, false), (32, false), (208, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1397 then [(53, false), (55, false), (60, true), (10, true), (50, false), (410, true), (66, true), (43, false), (57, false), (11, true), (49, false), (47, false), (48, false), (37, false), (42, false), (40, false), (30, false), (26, true), (16, true), (19, false), (18, false), (28, false), (33, false), (45, false), (32, false), (208, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1398 then [(55, false), (60, true), (10, true), (50, false), (39, false), (49, false), (52, true), (48, false), (38, true), (99, true), (30, false), (26, true), (16, true), (19, false), (18, false), (28, false), (33, false), (45, false), (32, false), (208, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1399 then [(50, false), (39, false), (49, false), (52, true), (38, true), (30, false), (26, true), (19, false), (20, false), (18, false), (28, false), (33, false), (45, false), (32, false), (208, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 1400 then [(55, true), (50, true), (54, true), (39, false), (293, true), (52, true), (47, false), (48, false), (280, false), (37, false), (42, false), (40, false), (45, false), (32, false), (435, true), (24, false)] else
  bif i == 1401 then [(53, false), (55, false), (409, true), (66, true), (43, false), (57, false), (11, true), (49, false), (47, false), (48, false), (37, false), (40, false), (99, true), (6, true), (30, false), (25, false), (129, true), (16, true), (19, false), (18, false), (28, false), (33, false), (45, false), (32, false), (140, true), (34, false), (24, false)] else
  bif i == 1402 then [(39, false), (49, false), (52, true), (38, true), (30, false), (26, true), (19, false), (20, false), (18, false), (28, false), (33, false), (45, false), (32, false), (208, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1403 then [(39, true), (38, true), (33, false), (44, false), (435, true)] else
  bif i == 1404 then [(55, false), (410, true), (60, true), (57, false), (43, false), (53, false), (50, false), (296, false), (39, false), (52, true), (56, true), (47, false), (280, false), (40, false), (33, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1405 then [(38, true), (30, false), (26, true), (19, false), (20, false), (18, false), (28, false), (33, false), (45, false), (32, false), (208, false), (35, true), (201, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1406 then [(40, false), (98, true), (139, true), (22, false), (43, true), (38, false), (6, true), (30, false), (16, true), (20, false), (18, false), (28, false), (33, false), (44, false), (435, true)] else
  bif i == 1407 then [(33, false), (45, false), (32, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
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
  bif i == 1408 then [(33, true), (32, false), (35, true), (31, true), (29, true), (34, false), (27, true)] else
  bif i == 1409 then [(43, true), (39, false), (435, true), (45, true), (46, true), (28, false), (38, false), (44, false)] else
  bif i == 1410 then [(38, false), (25, false), (18, false), (45, true), (28, false), (33, false), (32, false), (208, false), (44, false), (435, true)] else
  bif i == 1411 then [(32, false), (31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1412 then [(31, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1413 then [(38, true), (36, true), (208, false), (35, true), (32, true), (29, true), (435, true), (27, true)] else
  bif i == 1414 then [(45, true), (43, true), (39, false), (38, false), (189, true), (28, false), (35, true), (32, true), (29, true), (44, false), (435, true), (27, true)] else
  bif i == 1415 then [(208, false), (28, false), (35, true), (33, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 1416 then [(28, false), (35, true), (33, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1417 then [(35, true), (33, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1418 then [(33, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1419 then [(28, true), (35, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1420 then [(36, false), (35, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1421 then [(139, true), (128, true), (16, true), (24, false), (19, false), (12, false), (17, true), (15, true)] else
  bif i == 1422 then [(40, false), (19, false), (20, false), (18, false), (48, false), (30, false), (208, false), (28, false), (35, false), (31, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1423 then [(35, false), (32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1416 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 1424 then [(32, true), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1425 then [(17, true), (164, false), (127, true), (42, false), (139, true), (208, false), (20, true), (28, false), (32, false), (156, true), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1426 then [(48, false), (40, true), (280, false), (208, false), (30, false), (20, true), (28, false), (32, false), (31, false), (156, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1427 then [(43, false), (39, false), (48, true), (40, true), (276, true), (208, false), (435, true), (27, true), (24, false)] else
  bif i == 1428 then [(40, true), (276, true), (280, false), (208, false), (30, false), (20, true), (28, false), (32, false), (31, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1429 then [(17, true), (40, false), (139, true), (6, true), (20, true), (32, false), (156, true), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1430 then [(30, false), (35, true), (20, true), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1431 then [(48, true), (276, true), (43, false), (40, true), (208, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 1432 then [(88, false), (10, true), (17, false), (0, true), (139, true), (15, true), (21, false), (18, false), (44, false), (34, false), (24, false)] else
  bif i == 1433 then [(126, true), (4, true), (6, false), (10, true), (48, false), (99, true), (38, false), (21, false), (18, false), (28, false), (31, false), (12, false), (24, false)] else
  bif i == 1434 then [(4, true), (7, false), (6, false), (17, false), (48, false), (26, true), (208, false), (38, false), (21, false), (18, false), (20, true), (28, false), (31, false), (12, false), (24, false)] else
  bif i == 1435 then [(17, false), (0, true), (48, false), (26, true), (40, true), (197, true), (208, false), (38, false), (19, false), (21, false), (18, false), (20, true), (28, false), (31, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1436 then [(208, false), (38, false), (201, true), (35, true), (19, false), (21, false), (18, false), (20, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1437 then [(38, false), (201, true), (24, false), (35, true), (19, false), (21, false), (18, false), (20, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true)] else
  bif i == 1438 then [(139, true), (17, true), (73, false), (396, true), (363, true), (10, true), (46, false), (0, true), (43, false), (15, true), (20, true), (28, false), (32, false), (31, false), (156, true), (44, false), (34, false), (24, false)] else
  bif i == 1439 then [(17, true), (73, false), (396, true), (363, true), (56, false), (10, true), (46, false), (60, true), (164, false), (48, false), (0, true), (41, false), (43, false), (140, true), (33, false), (39, false), (42, false), (20, true), (28, false), (32, false), (31, false), (156, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1432 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1424 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 1440 then [(91, false), (99, true), (2, true), (120, false), (10, true), (0, true), (41, false), (140, true), (21, false), (31, false)] else
  bif i == 1441 then [(174, true), (358, true), (73, false), (49, false), (56, false), (10, true), (46, false), (60, true), (164, false), (0, true), (41, false), (197, true), (140, true), (33, false), (40, true), (39, false), (42, false), (19, false), (21, false), (18, false), (155, false), (28, false), (32, false), (31, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1442 then [(11, true), (110, true), (120, false), (13, true), (139, true), (10, true), (15, true), (19, false), (12, false), (24, false)] else
  bif i == 1443 then [(13, true), (139, true), (17, false), (354, true), (10, true), (48, false), (0, true), (41, false), (47, false), (33, false), (19, false), (21, false), (18, false), (32, false), (31, false), (12, false), (24, false)] else
  bif i == 1444 then [(281, false), (35, true), (20, true), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1445 then [(35, true), (20, true), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1446 then [(40, true), (38, false), (208, false), (35, false), (21, false), (18, false), (28, false), (44, false), (34, false), (435, true)] else
  bif i == 1447 then [(20, true), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 1448 then [(35, false), (38, false), (21, false), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1449 then [(48, false), (40, false), (280, false), (30, false), (140, true), (38, false), (21, false), (18, false), (16, true), (28, false), (32, false), (31, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1450 then [(40, false), (30, false), (263, false), (208, false), (38, false), (21, false), (18, false), (20, false), (28, false), (32, false), (31, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1451 then [(42, false), (39, false), (48, true), (40, true), (30, false), (263, false), (208, false), (38, false), (44, false), (34, false), (435, true)] else
  bif i == 1452 then [(48, true), (40, true), (30, false), (263, false), (208, false), (38, false), (36, true), (435, true), (27, true), (24, false)] else
  bif i == 1453 then [(38, false), (21, false), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1454 then [(38, true), (36, true), (28, false), (31, false), (29, true), (34, false), (435, true), (27, true)] else
  bif i == 1455 then [(15, true), (127, true), (88, false), (6, true), (22, false), (139, true), (21, true), (18, false), (38, false), (16, true), (20, false), (31, false), (156, true), (12, false), (24, false)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1448 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 1456 then [(25, true), (35, true), (40, true), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1457 then [(35, true), (40, true), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1458 then [(37, true), (35, false), (40, true), (32, false), (44, false), (435, true)] else
  bif i == 1459 then [(40, true), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1460 then [(35, false), (37, true), (40, false), (38, false), (28, false), (32, false), (31, false), (44, false), (435, true), (24, false)] else
  bif i == 1461 then [(17, true), (30, false), (208, false), (19, false), (21, true), (18, false), (26, true), (20, false), (28, false), (31, false), (436, true), (435, true), (12, false), (24, false)] else
  bif i == 1462 then [(48, true), (281, false), (39, false), (30, false), (43, false), (37, true), (40, false), (38, false), (44, false), (34, false), (435, true)] else
  bif i == 1463 then [(43, false), (18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 1464 then [(18, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1465 then [(43, true), (37, true), (40, false), (44, false), (435, true)] else
  bif i == 1466 then [(45, false), (30, false), (208, false), (21, false), (19, false), (18, true), (26, true), (38, false), (20, false), (28, false), (31, false), (34, false), (12, false), (24, false)] else
  bif i == 1467 then [(40, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1468 then [(45, true), (40, true), (21, false), (36, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1469 then [(30, false), (28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1470 then [(28, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1471 then [(30, true), (52, true), (38, false), (45, false), (28, true), (32, false), (31, false), (29, true), (44, false), (34, false), (435, true), (27, true)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1464 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 1456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 1472 then [(38, false), (21, false), (45, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1473 then [(21, false), (45, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1474 then [(38, true), (45, false), (28, true), (31, false), (29, true), (34, false), (435, true), (27, true)] else
  bif i == 1475 then [(43, true), (35, false), (41, true), (30, false), (17, true), (52, true), (26, true), (208, false), (19, false), (45, false), (32, false), (31, false), (435, true), (27, true), (24, false)] else
  bif i == 1476 then [(45, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1477 then [(52, true), (408, true), (296, true), (46, false), (281, false), (41, false), (264, false), (54, true), (33, false), (60, true), (48, false), (49, false), (38, false), (208, false), (36, false), (35, true), (31, false), (44, false), (435, true)] else
  bif i == 1478 then [(37, true), (38, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1479 then [(20, true), (18, false), (10, true), (354, true), (61, false), (64, false), (46, false), (41, false), (164, false), (37, false), (33, false), (48, false), (38, false), (208, false), (36, false), (32, false), (31, false), (156, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 1480 then [(20, false), (70, true), (59, false), (375, true), (397, true), (56, false), (46, false), (33, false), (32, false), (44, false)] else
  bif i == 1481 then [(52, false), (164, false), (37, false), (33, false), (48, false), (38, false), (208, false), (36, false), (45, true), (32, false), (31, false), (156, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1482 then [(41, false), (281, false), (52, true), (37, false), (33, false), (26, true), (38, false), (208, false), (36, false), (35, true), (28, true), (32, false), (31, false), (156, true), (435, true), (27, true), (24, false)] else
  bif i == 1483 then [(64, false), (92, true), (61, false), (10, true), (20, true), (5, true), (18, false), (23, false), (15, true), (51, false), (46, false), (408, true), (164, false), (47, false), (33, false), (0, true), (48, false), (49, false), (43, false), (208, false), (36, false), (32, false), (31, false), (156, true), (34, false), (24, false)] else
  bif i == 1484 then [(61, false), (10, true), (20, true), (5, true), (18, false), (23, false), (15, true), (51, false), (46, false), (408, true), (364, true), (99, true), (164, false), (47, false), (33, false), (60, true), (0, true), (48, false), (49, false), (43, false), (208, false), (36, false), (32, false), (31, false), (156, true), (34, false), (24, false)] else
  bif i == 1485 then [(10, true), (20, true), (18, false), (23, false), (15, true), (51, false), (46, false), (408, true), (364, true), (99, true), (164, false), (47, false), (33, false), (60, true), (0, true), (48, false), (49, false), (43, false), (208, false), (36, false), (32, false), (31, false), (156, true), (44, false), (34, false), (24, false)] else
  bif i == 1486 then [(20, true), (18, false), (23, false), (15, true), (51, false), (46, false), (408, true), (364, true), (164, false), (47, false), (33, false), (60, true), (0, true), (48, false), (38, false), (43, false), (208, false), (36, false), (32, false), (31, false), (156, true), (44, false), (34, false), (24, false)] else
  bif i == 1487 then [(20, false), (51, false), (46, false), (408, true), (33, false), (32, false), (44, false)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 1488 then [(281, false), (52, true), (37, false), (33, false), (60, true), (0, true), (26, true), (38, false), (208, false), (36, false), (45, true), (28, true), (32, false), (31, false), (156, true), (435, true), (27, true), (24, false)] else
  bif i == 1489 then [(38, false), (156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1490 then [(156, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1491 then [(23, false), (127, true), (3, true), (62, false), (61, false), (13, true), (18, false), (49, false), (139, true), (46, false), (32, false), (47, false), (39, false), (0, true), (36, false), (31, false)] else
  bif i == 1492 then [(53, true), (18, false), (396, true), (73, false), (55, true), (139, true), (52, true), (46, false), (32, false), (164, false), (33, false), (28, false), (41, false), (281, false), (47, false), (39, false), (48, false), (0, true), (36, false), (42, false), (31, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1493 then [(23, true), (58, false), (62, false), (5, true), (64, false), (61, false), (18, false), (358, true), (49, false), (139, true), (46, false), (32, false), (20, true), (25, true), (33, false), (26, true), (41, false), (47, false), (60, true), (48, false), (0, true), (42, false), (31, false), (156, false), (34, false), (12, false), (27, true), (24, false)] else
  bif i == 1494 then [(18, false), (396, true), (73, false), (55, true), (139, true), (52, true), (46, false), (32, false), (25, true), (33, false), (26, true), (28, false), (41, false), (281, false), (47, false), (39, false), (48, false), (0, true), (36, false), (42, false), (31, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1495 then [(13, true), (117, false), (81, true), (62, false), (92, true), (61, false), (10, true), (15, true), (23, false), (128, true), (139, true), (56, false), (46, false), (32, false), (28, false), (41, false), (47, false), (42, false), (31, false), (44, false), (34, false), (24, false)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(13, false), (23, false), (73, false), (408, true), (55, true), (51, true), (52, true), (33, false), (28, false), (281, false), (43, false), (435, true)] else
  bif i == 1497 then [(62, false), (61, false), (10, true), (13, true), (15, true), (23, false), (139, true), (56, false), (46, false), (32, false), (28, false), (41, false), (47, false), (0, true), (42, false), (31, false), (44, false), (34, false), (24, false)] else
  bif i == 1498 then [(62, true), (23, false), (354, true), (54, true), (55, true), (51, true), (52, true), (33, false), (281, false), (60, true), (43, false), (435, true)] else
  bif i == 1499 then [(61, true), (396, true), (363, true), (409, true), (54, true), (55, true), (51, true), (56, false), (52, true), (281, false), (60, true), (48, false), (435, true)] else
  bif i == 1500 then [(23, false), (61, false), (73, false), (55, true), (139, true), (52, true), (46, false), (32, false), (33, false), (28, false), (41, false), (281, false), (47, false), (60, true), (39, false), (0, true), (36, false), (42, false), (31, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1501 then [(10, true), (23, true), (18, true), (32, false), (164, false), (20, true), (41, false), (0, true), (42, false), (31, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1502 then [(36, false), (35, true), (38, true), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1503 then [(35, true), (38, true), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 1504 then [(38, true), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1505 then [(37, false), (35, false), (28, false), (38, false), (31, false), (435, true), (27, true), (24, false)] else
  bif i == 1506 then [(264, false), (37, true), (35, false), (44, false), (435, true)] else
  bif i == 1507 then [(36, true), (23, true), (41, false), (32, true), (40, false), (49, false), (33, true), (48, false), (43, false), (17, true), (45, false), (39, false), (35, false), (28, false), (224, true), (38, false), (156, false), (29, true), (44, false), (12, false)] else
  bif i == 1508 then [(35, false), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1509 then [(46, false), (208, false), (33, true), (48, false), (47, true), (17, true), (45, false), (43, false), (40, false), (35, true), (28, false), (31, false), (156, false), (202, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1510 then [(36, false), (21, true), (30, false), (208, false), (48, false), (45, false), (43, false), (28, false), (38, false), (31, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1511 then [(23, false), (50, false), (41, false), (16, true), (32, false), (139, true), (17, true), (45, false), (39, false), (31, false), (34, false), (12, false)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 1512 then [(23, true), (168, true), (26, true), (30, false), (28, false), (31, false), (34, false)] else
  bif i == 1513 then [(41, false), (23, false), (16, true), (32, false), (46, true), (139, true), (47, true), (17, true), (52, true), (45, false), (39, false), (280, false), (31, false), (44, false), (34, false), (435, true), (12, false)] else
  bif i == 1514 then [(47, true), (39, false), (275, true), (43, false), (40, false), (280, false), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1515 then [(23, false), (138, true), (32, false), (47, false), (17, true), (45, false), (39, false), (31, false), (34, false), (12, false), (24, false)] else
  bif i == 1516 then [(281, true), (43, false), (40, false), (263, false), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1517 then [(32, false), (39, false), (23, true), (281, false), (40, false), (37, true), (35, true), (28, false), (38, false), (31, false), (156, false), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1518 then [(33, true), (32, true), (39, false), (45, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1519 then [(39, false), (23, true), (45, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 1520 then [(23, true), (45, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1521 then [(39, true), (56, true), (33, true), (17, true), (52, true), (45, false), (281, false), (40, false), (37, true), (35, true), (28, false), (224, true), (38, false), (31, false), (29, true), (436, true), (44, false), (34, false), (435, true), (27, true)] else
  bif i == 1522 then [(45, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1523 then [(46, true), (54, true), (296, true), (52, true), (47, false), (48, false), (45, true), (43, false), (37, true), (38, false), (44, false), (435, true)] else
  bif i == 1524 then [(56, true), (164, true), (41, false), (46, false), (54, true), (52, true), (47, false), (48, false), (30, false), (33, true), (39, false), (281, false), (43, false), (35, true), (28, false), (38, false), (31, false), (202, true), (435, true)] else
  bif i == 1525 then [(52, false), (48, false), (23, false), (45, true), (281, false), (40, false), (37, true), (35, true), (28, false), (38, false), (31, false), (202, true), (44, false), (34, false), (435, true)] else
  bif i == 1526 then [(32, false), (41, false), (22, true), (46, false), (54, true), (52, true), (47, false), (21, true), (48, false), (30, false), (208, false), (33, true), (39, false), (281, false), (43, false), (40, false), (35, true), (28, false), (38, false), (31, false), (202, true), (435, true), (24, false)] else
  bif i == 1527 then [(23, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 1528 then [(48, false), (40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1529 then [(40, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1530 then [(25, true), (23, true), (26, true), (20, true), (208, false), (47, false), (39, false), (28, false), (38, false), (31, false), (206, false)] else
  bif i == 1531 then [(23, true), (317, true), (20, true), (32, false), (36, false), (208, false), (41, false), (46, false), (54, true), (49, false), (43, false), (281, false), (39, false), (28, false), (38, false), (31, false), (156, false), (34, false), (435, true), (24, false)] else
  bif i == 1532 then [(168, false), (23, false), (176, true), (32, false), (208, false), (125, false), (156, false), (24, false)] else
  bif i == 1533 then [(137, true), (15, true), (26, true), (0, true), (20, true), (208, false), (47, false), (43, false), (39, false), (31, false), (34, false), (206, false)] else
  bif i == 1534 then [(25, true), (15, true), (26, true), (20, true), (208, false), (47, false), (39, false), (28, false), (38, false), (31, false), (156, false), (206, false)] else
  bif i == 1535 then [(45, true), (43, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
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
  bif i == 1536 then [(43, false), (37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1537 then [(37, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1538 then [(264, false), (272, true), (42, false), (52, true), (45, false), (49, false), (43, true), (280, false), (38, false), (44, false), (435, true)] else
  bif i == 1539 then [(47, false), (281, false), (54, true), (39, false), (272, true), (42, false), (52, true), (45, false), (208, false), (43, true), (40, true), (38, false), (44, false), (435, true)] else
  bif i == 1540 then [(281, false), (39, false), (272, true), (42, false), (52, true), (45, false), (208, false), (43, true), (40, true), (38, false), (44, false), (34, false), (435, true)] else
  bif i == 1541 then [(272, true), (42, false), (52, true), (45, false), (208, false), (43, true), (37, false), (35, true), (28, false), (38, false), (31, false), (44, false), (34, false), (435, true), (27, true)] else
  bif i == 1542 then [(272, false), (52, true), (45, false), (49, false), (28, false), (44, false), (435, true)] else
  bif i == 1543 then [(45, false), (208, false), (43, true), (37, false), (35, true), (28, false), (38, false), (31, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1544 then [(43, true), (37, false), (35, true), (28, false), (38, false), (31, false), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1545 then [(41, false), (317, true), (281, false), (54, true), (39, false), (20, true), (36, false), (32, false), (49, false), (208, false), (46, false), (43, false), (25, true), (28, false), (38, false), (31, false), (156, false), (34, false), (435, true), (24, false)] else
  bif i == 1546 then [(56, false), (21, true), (26, false), (15, true), (23, false), (345, false), (59, false), (57, false), (53, false), (51, false), (409, true), (47, false), (79, false), (60, true), (36, false), (32, false), (139, true), (48, false), (49, false), (208, false), (46, false), (43, false), (25, true), (38, false), (34, false)] else
  bif i == 1547 then [(16, true), (10, true), (68, false), (62, false), (64, false), (21, true), (15, true), (51, false), (47, false), (79, false), (32, false), (139, true), (49, false), (208, false), (25, true), (34, false)] else
  bif i == 1548 then [(23, false), (53, false), (329, true), (264, true), (51, false), (409, true), (47, false), (39, false), (79, false), (60, true), (20, true), (36, false), (208, false), (185, false), (46, false), (45, true), (43, false), (37, false), (28, false), (38, false), (31, false), (156, false), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1549 then [(281, false), (39, false), (208, false), (46, false), (42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1550 then [(47, false), (26, true), (264, true), (39, false), (20, true), (36, false), (32, false), (33, true), (208, false), (185, false), (45, true), (25, true), (28, false), (38, false), (31, false), (156, false), (27, true), (206, false)] else
  bif i == 1551 then [(39, false), (208, false), (46, false), (42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1544 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1552 then [(175, true), (138, true), (164, false), (41, false), (0, true), (32, false), (42, false), (28, false), (38, false), (31, false), (156, false), (34, false), (12, false), (24, false)] else
  bif i == 1553 then [(208, false), (46, false), (42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1554 then [(208, true), (43, false), (37, false), (35, true), (28, false), (38, false), (31, false), (29, true), (435, true), (27, true)] else
  bif i == 1555 then [(137, true), (0, true), (38, false), (31, false), (44, false), (34, false), (24, false)] else
  bif i == 1556 then [(164, false), (41, false), (175, true), (32, false), (0, true), (42, false), (208, false), (28, false), (38, false), (31, false), (156, false), (34, false), (12, false), (24, false)] else
  bif i == 1557 then [(98, true), (2, true), (8, true), (0, true)] else
  bif i == 1558 then [(174, true), (10, true), (21, true), (32, false), (0, true), (42, false), (139, true), (48, false), (25, true), (28, false), (38, false), (31, false), (156, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1559 then [(22, false), (138, true), (21, true), (175, true), (32, false), (20, true), (0, true), (42, false), (48, false), (28, false), (38, false), (31, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1560 then [(10, true), (21, true), (41, false), (175, true), (32, false), (20, true), (0, true), (42, false), (48, false), (208, false), (25, true), (28, false), (38, false), (31, false), (156, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1561 then [(41, false), (175, true), (36, false), (42, false), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1562 then [(39, false), (36, false), (42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1563 then [(36, false), (42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1564 then [(168, true), (138, true), (30, false), (26, true), (164, false), (21, true), (169, true), (208, false), (37, false), (28, false), (31, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1565 then [(42, false), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1566 then [(36, true), (45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1567 then [(32, false), (20, true), (36, false), (54, true), (317, true), (39, false), (41, false), (281, false), (272, true), (49, false), (208, false), (43, false), (25, true), (28, false), (38, false), (31, false), (156, false), (34, false), (435, true), (24, false)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1560 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1568 then [(45, true), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1569 then [(30, false), (36, false), (45, false), (48, false), (208, false), (43, false), (28, false), (38, false), (31, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1570 then [(39, true), (41, true), (36, false), (45, false), (48, false), (43, false), (280, false), (37, false), (38, false), (31, false), (44, false), (435, true)] else
  bif i == 1571 then [(36, false), (28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1572 then [(168, false), (164, false), (32, false), (208, false), (224, true), (125, false), (156, false), (24, false)] else
  bif i == 1573 then [(28, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1574 then [(32, false), (175, true), (25, true), (35, true), (208, false), (28, true), (38, false), (31, false), (156, false), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1575 then [(43, false), (37, false), (208, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1576 then [(37, false), (208, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1577 then [(43, true), (37, true), (28, true), (29, true), (44, false), (435, true), (27, true)] else
  bif i == 1578 then [(32, false), (35, true), (208, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1579 then [(25, false), (64, false), (408, true), (54, true), (49, false), (53, true), (317, true), (52, true), (47, false), (36, false), (43, false), (38, false), (12, false)] else
  bif i == 1580 then [(35, true), (208, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1581 then [(36, false), (23, true), (61, false), (46, false), (41, false), (17, true), (48, false), (208, false), (31, false), (156, false), (12, false), (24, false)] else
  bif i == 1582 then [(208, false), (31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1583 then [(31, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1576 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1584 then [(28, true), (23, true), (208, false), (40, false), (48, false), (38, false), (36, false), (45, false), (39, false), (35, false), (31, true), (156, false), (29, true), (12, false), (27, true), (24, false)] else
  bif i == 1585 then [(36, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1586 then [(56, false), (281, true), (48, false), (38, false), (32, false), (28, false), (208, false), (35, false), (24, false)] else
  bif i == 1587 then [(40, true), (23, true), (281, true), (48, false), (41, true), (38, false), (43, false), (30, false), (155, false), (32, false), (28, false), (208, false), (35, false), (156, false), (435, true), (27, true), (24, false)] else
  bif i == 1588 then [(23, true), (281, true), (48, false), (41, true), (38, false), (43, false), (30, false), (155, false), (32, false), (28, false), (208, false), (35, false), (156, false), (435, true), (27, true), (24, false)] else
  bif i == 1589 then [(40, false), (23, false), (48, false), (30, false), (21, true), (32, false), (28, false), (208, false), (35, false), (156, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1590 then [(281, true), (48, false), (41, true), (38, false), (43, false), (30, false), (21, true), (32, false), (28, false), (208, false), (35, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1591 then [(281, false), (43, false), (32, false), (35, false), (44, false), (34, false), (435, true)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1592 then [(23, false), (164, false), (37, false), (30, false), (21, true), (32, false), (28, false), (208, false), (35, false), (156, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1593 then [(38, false), (43, false), (33, true), (28, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1594 then [(43, false), (33, true), (28, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1595 then [(33, true), (28, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1596 then [(40, true), (47, false), (37, false), (33, false), (28, false), (208, false), (35, false), (436, true), (44, false), (435, true)] else
  bif i == 1597 then [(30, false), (32, false), (40, false), (164, true), (28, false), (45, false), (35, false)] else
  bif i == 1598 then [(281, false), (32, false), (47, false), (37, false), (35, false), (44, false), (34, false), (435, true)] else
  bif i == 1599 then [(26, true), (23, true), (15, true), (175, true), (25, false), (16, true), (21, true), (33, false), (208, false), (156, false), (24, false)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1584 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1600 then [(26, false), (354, true), (59, false), (305, true), (409, true), (55, false), (53, false), (40, false), (47, false), (37, false), (48, false), (39, false), (35, false), (44, false), (34, false), (24, false)] else
  bif i == 1601 then [(43, true), (25, false), (169, true), (32, false), (40, false), (47, false), (48, false), (33, false), (28, false), (208, false), (35, false), (156, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1602 then [(25, false), (169, true), (32, false), (48, false), (33, false), (28, false), (208, false), (35, false), (156, false), (435, true), (27, true), (24, false)] else
  bif i == 1603 then [(43, false), (55, false), (26, false), (32, false), (48, false), (33, false), (28, false), (208, false), (35, false), (435, true), (27, true), (24, false)] else
  bif i == 1604 then [(43, true), (138, true), (26, false), (281, true), (16, true), (40, false), (47, false), (48, false), (33, false), (28, false), (35, false), (44, false), (435, true)] else
  bif i == 1605 then [(32, false), (48, false), (125, false), (33, false), (28, false), (208, false), (35, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1606 then [(43, false), (55, true), (54, true), (48, false), (33, false), (28, false), (208, false), (35, false), (435, true), (27, true), (24, false)] else
  bif i == 1607 then [(55, true), (30, false), (48, false), (33, false), (28, false), (208, false), (35, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1608 then [(43, true), (26, false), (30, false), (47, false), (37, false), (35, false), (34, false), (435, true)] else
  bif i == 1609 then [(48, false), (28, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1610 then [(28, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1611 then [(48, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1612 then [(280, true), (52, true), (38, false), (42, false), (21, true), (48, false), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1613 then [(40, false), (54, true), (280, false), (47, false), (37, false), (26, true), (42, false), (21, true), (48, false), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, false), (44, false), (435, true), (24, false)] else
  bif i == 1614 then [(37, false), (38, false), (42, false), (21, true), (48, false), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, false), (435, true), (27, true), (24, false)] else
  bif i == 1615 then [(38, false), (42, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1608 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1616 then [(42, false), (208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1617 then [(26, false), (16, true), (25, true), (40, false), (47, false), (38, false), (21, true), (125, false), (33, false), (32, false), (30, false), (208, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1618 then [(37, false), (42, true), (125, false), (33, false), (32, false), (30, false), (208, false), (35, false), (156, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1619 then [(208, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1620 then [(42, true), (281, true), (48, false), (28, false), (33, false), (435, true)] else
  bif i == 1621 then [(138, true), (17, false), (22, false), (11, true), (16, true), (21, true), (208, true), (36, true), (35, false), (29, true), (27, true)] else
  bif i == 1622 then [(91, false), (20, false), (2, true), (1, true), (99, true), (139, true), (16, true), (40, false), (30, false)] else
  bif i == 1623 then [(22, false), (11, true), (23, false), (19, false), (59, false), (409, true), (16, true), (40, false), (49, false), (53, false), (38, false), (42, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1624 then [(23, false), (19, false), (38, false), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1625 then [(169, false), (19, false), (16, true), (177, true), (28, false), (156, false), (29, true), (27, true), (24, false)] else
  bif i == 1626 then [(19, false), (38, false), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1627 then [(18, false), (138, true), (59, false), (409, true), (61, true), (57, false), (56, true), (40, false), (38, false), (47, false), (48, false), (32, false), (30, false), (28, false), (12, false), (24, false)] else
  bif i == 1628 then [(38, false), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1629 then [(18, true), (138, true), (19, true), (16, true), (164, false), (40, false), (42, false), (177, true), (21, true), (32, false), (30, false), (33, false), (45, false), (435, true), (27, true), (24, false)] else
  bif i == 1630 then [(168, true), (18, false), (138, true), (16, true), (164, false), (28, false), (33, false)] else
  bif i == 1631 then [(176, true), (168, false), (18, false), (138, true), (19, true), (55, false), (16, true), (25, true), (26, true), (21, true), (33, false), (44, false), (206, false)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1624 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1616 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1632 then [(138, true), (19, true), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1633 then [(19, true), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1634 then [(138, false), (48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1635 then [(20, false), (17, false), (138, true), (169, true), (55, false), (16, true), (164, false), (25, true), (26, true), (21, true), (33, false), (44, false), (206, false)] else
  bif i == 1636 then [(22, false), (17, false), (138, true), (55, false), (16, true), (21, true), (33, false), (208, true), (36, true), (35, false), (29, true), (44, false), (27, true)] else
  bif i == 1637 then [(137, true), (96, false), (16, true), (125, false), (44, false), (34, false), (24, false)] else
  bif i == 1638 then [(48, false), (35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1639 then [(16, true), (60, false), (138, true), (25, true), (55, false), (38, false), (26, true), (21, true), (33, false), (208, true), (36, true), (45, false), (35, false), (156, false), (29, true), (44, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1640 then [(35, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1641 then [(137, true), (25, false), (28, false), (125, false), (33, false), (32, false), (40, false), (16, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1642 then [(32, false), (40, false), (16, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1643 then [(40, false), (16, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1644 then [(32, true), (28, false), (38, false), (208, false), (35, true), (201, true), (435, true)] else
  bif i == 1645 then [(175, true), (26, true), (33, false), (32, false), (20, true), (28, false), (38, false), (16, false), (208, false)] else
  bif i == 1646 then [(16, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1647 then [(223, false), (25, false), (176, true), (26, true), (21, true), (125, false), (16, true), (44, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1640 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1648 then [(96, true), (138, true), (20, true), (175, true), (25, false), (21, true), (16, true), (12, false), (24, false)] else
  bif i == 1649 then [(19, true), (20, true), (175, true), (26, true), (33, false), (28, false), (38, false), (208, false)] else
  bif i == 1650 then [(20, true), (175, true), (30, false), (26, true), (33, false), (32, false), (28, false), (40, true), (16, true), (208, false), (156, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1651 then [(42, false), (37, false), (22, false), (19, false), (30, false), (33, false), (32, false), (28, false), (40, true), (208, false), (436, true), (44, false), (34, false), (435, true), (12, false)] else
  bif i == 1652 then [(19, false), (20, false), (30, false), (26, true), (33, false), (32, false), (28, false), (40, true), (16, true), (208, false), (156, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1653 then [(40, true), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1654 then [(38, false), (22, false), (175, true), (30, false), (19, true), (26, true), (28, false), (33, false), (40, false), (16, true), (208, false), (34, false), (12, false)] else
  bif i == 1655 then [(138, true), (126, false), (20, false), (96, false), (22, false), (23, false), (25, false), (28, false), (40, false), (16, true), (34, false), (12, false)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1656 then [(20, false), (96, false), (22, false), (23, false), (30, false), (197, false), (19, true), (25, false), (21, true), (28, false), (40, false), (16, true), (139, true), (208, false), (185, false), (34, false), (12, false), (27, true), (24, false)] else
  bif i == 1657 then [(32, false), (19, true), (26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1658 then [(32, true), (28, false), (33, false), (40, false), (208, false), (35, true), (201, true), (29, true), (435, true), (27, true), (24, false)] else
  bif i == 1659 then [(17, false), (120, false), (11, true), (13, true), (6, true), (2, true), (22, false), (37, false), (19, false), (28, false), (16, true), (139, true), (44, false), (34, false), (24, false)] else
  bif i == 1660 then [(18, false), (23, false), (22, false), (38, true), (26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1661 then [(138, true), (2, true), (22, false), (37, false), (42, false), (19, false), (25, false), (28, false), (125, false), (33, false), (16, true), (139, true), (44, false), (34, false), (24, false)] else
  bif i == 1662 then [(6, true), (4, true), (98, true), (20, false), (2, true), (37, false), (19, false), (30, false), (28, false), (40, false), (16, true), (139, true)] else
  bif i == 1663 then [(14, false), (11, true), (20, false), (2, true), (22, false), (37, false), (42, false), (19, false), (25, false), (30, false), (28, false), (33, false), (40, false), (16, true), (139, true), (44, false), (34, false), (24, false)] else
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
  bif i == 1664 then [(11, true), (20, false), (23, false), (2, true), (22, false), (37, false), (42, false), (19, false), (25, false), (30, false), (32, false), (28, false), (33, false), (40, false), (16, true), (139, true), (44, false), (34, false), (24, false)] else
  bif i == 1665 then [(23, false), (22, false), (38, true), (26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1666 then [(22, false), (38, true), (26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1667 then [(38, true), (26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1668 then [(22, true), (38, false), (168, true), (175, true), (169, true), (26, true), (28, false), (33, false), (16, true), (208, false)] else
  bif i == 1669 then [(11, false), (98, true), (1, true), (22, false), (19, false), (33, false), (16, true), (139, true), (44, false), (12, false), (24, false)] else
  bif i == 1670 then [(15, true), (11, true), (20, false), (128, true), (22, false), (37, false), (19, false), (25, false), (30, false), (28, false), (40, false), (16, true), (139, true), (12, false), (24, false)] else
  bif i == 1671 then [(14, false), (17, false), (92, true), (98, true), (20, false), (22, false), (37, false), (38, false), (19, false), (30, false), (28, false), (40, false), (16, true), (139, true), (44, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1672 then [(17, false), (11, true), (92, true), (20, false), (96, false), (22, false), (37, false), (38, false), (19, false), (25, false), (30, false), (28, false), (40, false), (16, true), (139, true), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1673 then [(20, false), (1, true), (23, false), (22, false), (37, false), (38, false), (19, false), (25, false), (30, false), (28, false), (33, false), (40, false), (16, true), (139, true), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1674 then [(23, false), (45, false), (22, false), (37, false), (38, false), (19, false), (26, true), (30, false), (28, false), (125, false), (33, false), (40, false), (16, true), (208, false), (156, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1675 then [(26, true), (33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1676 then [(33, false), (29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1677 then [(29, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1678 then [(11, true), (4, true), (109, true), (138, true), (120, false), (12, false)] else
  bif i == 1679 then [(17, false), (16, true), (14, true), (19, false), (22, true), (26, false), (18, true), (20, true), (37, false), (36, false), (208, false), (48, false), (29, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1672 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1680 then [(16, true), (14, true), (19, false), (22, true), (26, false), (18, true), (20, true), (37, false), (36, false), (28, false), (208, false), (48, false), (29, false), (12, false), (24, false)] else
  bif i == 1681 then [(17, true), (167, false), (14, true), (19, false), (18, true), (20, true), (37, false), (208, false), (29, false), (24, false)] else
  bif i == 1682 then [(175, true), (15, false), (17, false), (98, true), (138, true), (167, false), (23, true), (16, false), (22, true), (18, true), (0, true), (20, true), (197, true), (35, true), (435, true)] else
  bif i == 1683 then [(175, true), (17, false), (98, true), (138, true), (167, false), (23, true), (16, false), (14, true), (22, true), (18, true), (0, true), (20, true), (37, false), (197, true), (35, true), (29, false), (435, true), (24, false)] else
  bif i == 1684 then [(19, false), (26, false), (197, true), (28, false), (208, false), (30, false), (48, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1685 then [(137, true), (19, true), (176, true), (18, true), (0, true), (20, true), (37, false), (30, false), (38, false), (44, false), (34, false)] else
  bif i == 1686 then [(121, false), (127, true), (138, true), (36, false), (48, false), (24, false)] else
  bif i == 1687 then [(14, true), (121, true), (16, true), (25, false), (21, false), (138, true), (37, false), (29, false)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1688 then [(13, false), (25, false), (21, false), (138, true), (37, false), (28, false), (29, false)] else
  bif i == 1689 then [(26, false), (197, true), (28, false), (208, false), (30, false), (48, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1690 then [(168, false), (18, true), (0, true), (20, true), (208, false)] else
  bif i == 1691 then [(21, false), (26, true), (40, false), (18, true), (0, true), (20, true), (43, false), (37, false), (36, false), (28, false), (208, false), (29, false), (34, false), (24, false)] else
  bif i == 1692 then [(31, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1693 then [(36, false), (28, false), (22, true), (157, false), (31, false), (201, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1694 then [(28, false), (22, true), (21, true), (18, true), (20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1695 then [(28, true), (31, false), (32, true), (33, true), (35, true), (39, true), (38, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1680 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1696 then [(36, false), (22, false), (20, true), (28, false), (31, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1697 then [(21, true), (18, true), (20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1698 then [(22, false), (21, false), (18, true), (20, true), (31, false), (32, true), (33, true), (29, false), (435, true), (27, true), (24, false)] else
  bif i == 1699 then [(36, true), (22, true), (18, true), (20, true), (31, false), (32, true), (33, true), (29, false), (435, true), (27, true), (24, false)] else
  bif i == 1700 then [(18, true), (20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1701 then [(36, false), (22, true), (21, false), (18, false), (20, true), (28, false), (31, false), (201, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1702 then [(164, false), (175, true), (169, true), (208, false), (22, true), (21, false), (18, false), (20, true), (29, false), (34, false), (24, false)] else
  bif i == 1703 then [(22, true), (21, false), (20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1704 then [(21, false), (20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1705 then [(22, false), (21, true), (223, true), (20, true), (31, false), (32, true), (33, true), (29, false), (435, true), (27, true), (24, false)] else
  bif i == 1706 then [(167, false), (175, true), (208, false), (21, true), (97, false), (20, true), (29, false), (24, false)] else
  bif i == 1707 then [(167, true), (22, true), (28, false), (31, false), (32, true), (33, true), (39, true), (38, false), (34, false), (435, true), (27, true)] else
  bif i == 1708 then [(208, false), (167, false), (21, true), (223, true), (97, false), (20, true), (29, false), (24, false)] else
  bif i == 1709 then [(208, true), (42, false), (201, false), (33, true), (48, false), (35, true), (27, true), (24, false)] else
  bif i == 1710 then [(20, true), (32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1711 then [(174, true), (98, true), (139, true), (21, true), (26, true), (167, false), (30, false), (20, false), (28, false), (31, false), (29, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1704 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1712 then [(21, true), (26, true), (167, false), (30, false), (126, false), (11, true), (20, false), (208, false), (28, false), (224, true), (31, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1713 then [(138, true), (21, false), (126, false), (11, true), (16, true), (20, false), (208, false), (28, false), (31, false), (29, false), (24, false)] else
  bif i == 1714 then [(18, true), (156, true), (174, true), (21, false), (26, true), (30, false), (20, false), (208, false), (28, false), (31, false), (39, true), (38, false), (34, false), (282, true), (12, false), (24, false)] else
  bif i == 1715 then [(25, false), (46, true), (36, true), (28, false), (31, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1716 then [(32, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1717 then [(21, false), (164, false), (126, false), (11, true), (31, false), (208, false), (28, false), (20, false), (29, false), (12, false), (24, false)] else
  bif i == 1718 then [(25, true), (126, false), (11, true), (31, false), (208, false), (28, false), (26, true), (20, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1719 then [(31, false), (208, false), (28, false), (26, true), (20, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1720 then [(37, true), (272, true), (46, true), (42, false), (281, false), (25, false), (36, true), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1721 then [(43, false), (45, false), (37, false), (272, true), (46, true), (42, false), (281, false), (28, false), (32, false), (48, false), (297, true), (263, false), (38, false), (44, false), (34, false), (435, true)] else
  bif i == 1722 then [(45, false), (37, false), (46, true), (275, true), (42, false), (281, false), (28, false), (32, false), (48, false), (297, true), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1723 then [(264, false), (25, false), (30, false), (36, true), (28, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1724 then [(45, true), (42, false), (56, true), (40, false), (37, false), (30, false), (28, false), (32, false), (48, false), (39, true), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1725 then [(167, false), (127, false), (21, true), (174, true), (208, false), (28, false), (48, false), (38, false), (12, false), (24, false)] else
  bif i == 1726 then [(309, true), (51, true), (49, false), (47, false), (174, true), (109, false), (45, false), (42, false), (37, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1727 then [(173, true), (21, true), (109, false), (45, false), (42, false), (140, true), (28, false), (26, true), (32, false), (48, false), (38, false), (29, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1720 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1712 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1696 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1728 then [(120, false), (128, true), (139, true), (21, true), (174, true), (10, true), (42, false), (11, true), (208, false), (28, false), (26, true), (32, false), (48, false), (38, false), (12, false), (24, false)] else
  bif i == 1729 then [(21, true), (62, false), (49, false), (47, false), (10, true), (45, false), (42, false), (11, true), (40, false), (37, false), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1730 then [(139, true), (13, true), (96, false), (62, false), (47, false), (10, true), (11, true), (16, true), (20, false), (32, false), (12, false)] else
  bif i == 1731 then [(62, false), (49, false), (47, false), (10, true), (45, false), (42, false), (11, true), (40, false), (37, false), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1732 then [(296, true), (47, false), (50, false), (43, false), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1733 then [(61, false), (296, false), (52, true), (47, false), (60, true), (50, false), (281, true), (43, false), (45, false), (46, true), (42, false), (56, true), (40, false), (37, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1734 then [(53, true), (61, true), (296, false), (52, true), (47, false), (60, true), (50, false), (281, true), (43, false), (45, false), (46, true), (42, false), (56, true), (40, false), (28, false), (280, false), (48, false), (38, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1735 then [(47, false), (50, false), (43, false), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1736 then [(61, true), (410, true), (47, true), (60, true), (50, false), (43, false), (56, true), (40, false), (37, false), (25, false), (30, false), (28, false), (280, false), (48, false), (38, false), (44, false), (435, true), (12, false)] else
  bif i == 1737 then [(61, false), (49, false), (47, true), (60, true), (43, false), (45, false), (46, true), (37, false), (25, false), (29, false), (436, true), (34, false)] else
  bif i == 1738 then [(50, false), (43, false), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1739 then [(54, true), (55, false), (305, true), (60, true), (61, true), (51, true), (52, true), (296, false), (281, true), (41, true), (48, false), (39, true), (435, true)] else
  bif i == 1740 then [(60, true), (61, true), (410, true), (51, true), (52, true), (49, false), (296, false), (50, true), (281, true), (41, true), (45, false), (56, true), (28, false), (48, false), (39, true), (38, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1741 then [(54, false), (60, false), (410, true), (51, true), (49, false), (296, false), (47, false), (281, true), (41, true), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1742 then [(58, true), (55, false), (409, true), (61, true), (49, false), (47, false), (45, false), (42, false), (11, true), (40, false), (37, false), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1743 then [(58, false), (54, true), (51, true), (52, true), (49, false), (50, true), (281, true), (41, true), (28, false), (48, false), (39, true), (38, false), (435, true)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1744 then [(61, true), (51, true), (50, true), (281, true), (41, true), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1745 then [(43, false), (42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1746 then [(42, false), (11, true), (25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1747 then [(43, true), (46, true), (42, true), (56, true), (40, false), (276, true), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1748 then [(49, false), (45, false), (43, false), (46, true), (47, false), (42, true), (56, true), (40, false), (37, false), (30, false), (330, true), (20, false), (48, false), (263, false), (38, false), (44, false), (435, true)] else
  bif i == 1749 then [(45, false), (43, false), (46, true), (47, false), (42, true), (56, true), (40, false), (37, false), (30, false), (330, true), (20, false), (32, false), (48, false), (297, true), (263, false), (38, false), (44, false), (435, true)] else
  bif i == 1750 then [(46, true), (47, false), (42, true), (56, true), (40, false), (37, false), (30, false), (330, true), (20, false), (32, false), (48, false), (39, true), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1751 then [(47, false), (42, true), (56, true), (40, false), (37, false), (30, false), (330, true), (20, false), (32, false), (48, false), (39, true), (29, false), (44, false), (34, false), (435, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1752 then [(46, false), (47, true), (56, true), (435, true)] else
  bif i == 1753 then [(42, true), (56, true), (40, false), (37, false), (30, false), (330, true), (20, false), (32, false), (48, false), (39, true), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1754 then [(25, false), (30, false), (208, false), (28, false), (20, false), (32, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1755 then [(23, true), (108, false), (164, false), (25, true), (30, false), (208, false), (176, true), (16, true), (28, false), (26, true), (20, false), (29, false), (24, false)] else
  bif i == 1756 then [(47, true), (45, false), (37, false), (56, true), (40, false), (46, true), (42, false), (164, false), (25, true), (30, false), (208, false), (176, true), (16, true), (28, false), (26, true), (20, false), (48, false), (297, true), (263, false), (29, false), (44, false), (435, true), (24, false)] else
  bif i == 1757 then [(10, true), (23, false), (47, false), (164, false), (208, false), (28, false), (20, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1758 then [(174, true), (17, false), (15, false), (155, false), (23, false), (139, true), (164, false), (28, false), (20, false), (29, false), (24, false)] else
  bif i == 1759 then [(37, false), (40, false), (42, false), (25, true), (30, false), (208, false), (176, true), (28, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1752 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1760 then [(40, false), (42, false), (25, true), (30, false), (208, false), (176, true), (28, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1761 then [(42, false), (25, true), (30, false), (208, false), (176, true), (28, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1762 then [(28, false), (20, false), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1763 then [(42, true), (37, false), (30, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1764 then [(40, false), (42, false), (37, false), (31, false), (30, false), (32, false), (48, false), (297, true), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1765 then [(47, false), (317, true), (49, false), (40, true), (46, true), (42, false), (37, false), (31, false), (30, false), (32, false), (48, false), (39, true), (38, false), (44, false), (435, true)] else
  bif i == 1766 then [(37, false), (31, false), (208, false), (30, false), (20, false), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1767 then [(30, false), (28, true), (20, false), (32, false), (33, true), (29, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1768 then [(20, false), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1769 then [(46, true), (50, true), (52, true), (41, false), (47, false), (43, false), (264, false), (42, false), (32, false), (280, false), (48, false), (297, true), (38, false), (435, true)] else
  bif i == 1770 then [(28, true), (40, true), (42, false), (37, false), (30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1771 then [(208, false), (176, true), (223, true), (164, false), (22, true), (125, false), (224, true), (20, true), (32, false), (29, false), (34, false), (24, false)] else
  bif i == 1772 then [(21, true), (97, false), (157, true), (168, false), (20, true), (29, false), (27, true), (24, false)] else
  bif i == 1773 then [(138, true), (15, true), (21, false), (5, true), (8, true), (157, true), (125, false), (79, false), (37, false), (20, true), (29, false), (44, false), (34, false), (24, false)] else
  bif i == 1774 then [(18, false), (57, false), (139, true), (168, false), (31, false), (0, true), (41, false), (46, false), (28, false), (37, false), (20, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1775 then [(31, false), (36, false), (49, false), (43, false), (52, true), (41, false), (50, true), (46, false), (28, false), (281, false), (37, false), (20, true), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1768 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1776 then [(157, true), (57, false), (121, true), (138, true), (21, false), (18, true), (43, false), (46, false), (28, false), (37, false), (20, true), (32, false), (29, false), (34, false), (24, false)] else
  bif i == 1777 then [(15, false), (167, true), (57, false), (138, true), (21, false), (0, true), (36, false), (43, false), (41, false), (28, false), (37, false), (32, false), (48, false), (29, false), (435, true)] else
  bif i == 1778 then [(57, false), (138, true), (175, true), (21, false), (139, true), (18, true), (0, true), (36, false), (43, false), (41, false), (46, false), (28, false), (37, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1779 then [(15, true), (167, true), (57, true), (121, true), (138, true), (21, false), (36, false), (410, true), (47, false), (46, false), (29, false), (44, false)] else
  bif i == 1780 then [(167, true), (57, true), (121, true), (138, true), (21, false), (60, true), (36, false), (410, true), (47, false), (46, false), (28, false), (37, false), (48, false), (29, false), (44, false), (435, true)] else
  bif i == 1781 then [(138, true), (21, false), (18, true), (208, false), (60, true), (0, true), (36, false), (197, true), (410, true), (43, false), (47, false), (41, false), (46, false), (28, false), (37, false), (20, true), (32, false), (48, false), (35, true), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1782 then [(309, true), (55, true), (26, false), (208, false), (60, true), (36, false), (197, true), (410, true), (293, true), (49, false), (43, false), (52, true), (47, false), (41, false), (46, false), (28, false), (37, false), (32, false), (48, false), (38, false), (29, false), (44, false), (34, false)] else
  bif i == 1783 then [(54, false), (53, false), (409, true), (26, false), (36, false), (43, false), (47, false), (46, false), (28, false), (48, false), (38, false), (44, false), (34, false), (24, false)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1784 then [(56, false), (305, false), (362, false), (26, false), (36, false), (197, true), (49, false), (52, true), (47, false), (41, false), (46, false), (28, false), (281, false), (42, false), (38, false), (435, true)] else
  bif i == 1785 then [(53, false), (409, true), (99, true), (14, true), (26, false), (19, false), (21, false), (139, true), (79, false), (60, true), (36, false), (197, true), (49, false), (52, true), (47, false), (41, false), (46, false), (28, false), (272, true), (281, false), (42, false), (37, false), (48, false), (38, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1786 then [(21, false), (18, true), (208, false), (185, false), (60, true), (0, true), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (35, true), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1787 then [(56, true), (409, true), (54, true), (26, false), (167, true), (138, true), (36, false), (49, false), (43, false), (52, true), (41, false), (46, false), (28, false), (272, true), (281, false), (37, false), (32, false), (48, false), (39, true), (29, false), (44, false), (435, true), (12, false), (24, false)] else
  bif i == 1788 then [(54, true), (26, false), (167, true), (138, true), (36, false), (197, true), (49, false), (47, false), (41, false), (50, true), (46, false), (28, false), (272, true), (281, false), (42, false), (37, false), (32, false), (48, false), (39, true), (29, false), (44, false), (435, true), (12, false), (24, false)] else
  bif i == 1789 then [(26, false), (167, true), (21, true), (18, true), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1790 then [(167, true), (21, true), (18, true), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1791 then [(18, true), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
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
  bif i == 1792 then [(19, false), (167, false), (8, true), (18, false), (208, false), (0, true), (36, false), (46, false), (28, false), (37, false), (20, true), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1793 then [(167, false), (8, true), (18, false), (208, false), (0, true), (36, false), (46, false), (28, false), (37, false), (20, true), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1794 then [(13, false), (139, true), (10, true), (21, false), (167, true), (8, true), (18, false), (140, true), (0, true), (197, true), (37, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1795 then [(139, true), (10, true), (21, false), (167, true), (8, true), (18, false), (140, true), (0, true), (36, false), (197, true), (46, false), (37, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1796 then [(21, false), (167, true), (8, true), (18, false), (208, false), (0, true), (36, false), (197, true), (46, false), (42, false), (37, false), (32, false), (35, true), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1797 then [(16, false), (26, false), (21, true), (167, true), (8, true), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1798 then [(26, false), (10, true), (121, true), (21, true), (167, true), (97, false), (8, true), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1799 then [(26, true), (13, false), (99, true), (167, true), (8, true), (0, true), (49, false), (42, false), (37, false), (32, false), (12, false)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(13, false), (21, true), (18, false), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1801 then [(126, false), (21, true), (18, false), (208, false), (185, false), (36, false), (197, true), (46, false), (28, false), (40, true), (42, false), (37, false), (20, true), (32, false), (190, true), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1802 then [(201, true), (46, false), (40, true), (42, false), (37, false), (30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1803 then [(0, true), (21, true), (31, false), (25, true), (208, false), (41, false), (46, false), (28, false), (42, false), (37, false), (20, true), (32, false), (48, false), (38, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1804 then [(19, true), (18, true), (21, true), (176, true), (25, true), (208, false), (28, false), (20, true), (29, false), (34, false)] else
  bif i == 1805 then [(18, true), (21, true), (197, false), (31, false), (25, true), (208, false), (43, false), (47, false), (41, false), (46, false), (28, false), (42, false), (37, false), (20, true), (32, false), (33, true), (48, false), (38, false), (29, false), (34, false), (24, false)] else
  bif i == 1806 then [(19, false), (10, true), (22, false), (97, false), (6, true), (8, true), (18, false), (139, true), (28, false), (29, false), (34, false), (24, false)] else
  bif i == 1807 then [(21, true), (197, false), (31, false), (25, true), (208, false), (43, false), (47, false), (41, false), (46, false), (28, false), (42, false), (37, false), (20, true), (32, false), (33, true), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1808 then [(126, true), (26, false), (18, false), (21, false), (31, false), (38, false), (24, false)] else
  bif i == 1809 then [(22, false), (98, true), (139, true), (10, true), (8, true), (18, false), (21, false), (31, false), (41, false), (28, false), (42, false), (32, false), (12, false), (24, false)] else
  bif i == 1810 then [(19, true), (10, true), (8, true), (18, false), (21, false), (31, false), (25, true), (208, false), (41, false), (28, false), (42, false), (37, false), (20, true), (32, false), (38, false), (29, false), (12, false), (24, false)] else
  bif i == 1811 then [(139, true), (168, true), (14, true), (19, false), (10, true), (8, true), (18, false), (21, false), (31, false), (25, true), (41, false), (28, false), (42, false), (32, false), (12, false), (24, false)] else
  bif i == 1812 then [(98, true), (2, true), (22, false), (110, true), (14, true), (10, true), (128, true), (8, true), (18, false), (21, false), (31, false), (41, false), (12, false), (24, false)] else
  bif i == 1813 then [(10, true), (8, true), (18, false), (21, false), (31, false), (25, true), (208, false), (41, false), (28, false), (42, false), (37, false), (20, true), (32, false), (38, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1814 then [(18, false), (21, false), (31, false), (25, true), (208, false), (41, false), (46, false), (28, false), (42, false), (37, false), (20, true), (32, false), (48, false), (38, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1815 then [(10, false), (18, true), (21, false), (31, false), (25, true), (208, false), (46, false), (28, false), (37, false), (20, true), (38, false), (29, false), (24, false)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1816 then [(19, true), (10, true), (18, true), (21, false), (125, false), (31, false), (25, true), (208, false), (41, false), (28, false), (37, false), (20, true), (29, false), (12, false)] else
  bif i == 1817 then [(138, true), (126, false), (14, true), (19, false), (168, true), (21, false), (125, false), (31, false), (25, true), (41, false), (37, false), (29, false), (12, false)] else
  bif i == 1818 then [(17, false), (26, false), (128, true), (22, false), (23, false), (14, true), (19, false), (10, true), (139, true), (21, false), (31, false), (42, false), (32, false)] else
  bif i == 1819 then [(15, true), (17, true), (26, false), (128, true), (14, true), (19, false), (139, true), (21, false), (31, false), (12, false), (24, false)] else
  bif i == 1820 then [(26, false), (22, false), (23, false), (19, false), (10, true), (139, true), (21, false), (31, false), (42, false), (37, false), (32, false), (48, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1821 then [(46, false), (40, true), (42, false), (37, false), (30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1822 then [(40, true), (42, false), (37, false), (30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1823 then [(40, false), (37, false), (30, true), (33, true), (35, true), (38, false), (34, false), (27, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1816 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1824 then [(37, false), (30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1825 then [(30, true), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1826 then [(37, true), (189, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1827 then [(264, false), (45, false), (28, false), (46, true), (42, false), (37, false), (32, false), (48, false), (297, true), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1828 then [(281, false), (45, false), (28, false), (40, false), (42, false), (37, false), (30, false), (32, false), (48, false), (297, true), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1829 then [(54, false), (296, false), (49, true), (50, false), (52, true), (47, false), (43, false), (45, false), (28, false), (56, true), (40, false), (42, false), (37, false), (208, false), (280, false), (48, false), (38, false), (44, false), (435, true)] else
  bif i == 1830 then [(49, true), (50, false), (47, false), (43, false), (281, true), (45, false), (28, false), (56, true), (40, false), (46, true), (42, false), (37, false), (208, false), (32, false), (48, false), (39, true), (29, false), (44, false), (435, true)] else
  bif i == 1831 then [(18, false), (98, true), (73, false), (62, false), (64, false), (55, false), (49, false), (47, false), (28, false), (16, true), (26, true), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (38, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1832 then [(55, false), (58, true), (53, false), (410, true), (49, false), (50, false), (47, false), (43, false), (275, true), (45, false), (28, false), (40, false), (26, true), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1833 then [(53, false), (410, true), (54, true), (49, false), (50, false), (52, true), (47, false), (41, true), (43, false), (281, true), (45, false), (28, false), (40, false), (26, true), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1834 then [(408, true), (28, false), (56, true), (48, false), (38, false)] else
  bif i == 1835 then [(54, true), (50, false), (47, false), (43, false), (28, false), (40, false), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1836 then [(58, false), (64, true), (51, true), (49, false), (50, false), (52, true), (41, true), (281, true), (45, false), (28, false), (56, true), (40, false), (46, true), (42, false), (48, false), (39, true), (38, false), (34, false), (435, true)] else
  bif i == 1837 then [(157, false), (175, true), (14, true), (16, true), (26, true), (208, false), (30, false), (38, false), (29, false), (34, false)] else
  bif i == 1838 then [(309, true), (58, true), (61, true), (316, true), (64, true), (14, true), (54, false), (50, false), (411, true), (47, false), (275, true), (281, true), (45, false), (28, false), (40, false), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (38, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1839 then [(50, false), (47, false), (43, false), (28, false), (40, false), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1832 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1840 then [(54, false), (60, false), (410, true), (49, false), (296, false), (47, false), (41, true), (43, false), (281, true), (45, false), (28, false), (16, true), (56, true), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1841 then [(47, false), (43, false), (28, false), (40, false), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1842 then [(51, true), (52, true), (310, true), (49, false), (296, false), (47, true), (43, false), (45, false), (37, false), (280, false), (48, false), (44, false), (435, true)] else
  bif i == 1843 then [(25, true), (23, true), (169, true), (16, true), (26, true), (208, false), (20, true), (29, false)] else
  bif i == 1844 then [(52, true), (58, true), (169, true), (365, true), (310, true), (49, false), (296, false), (47, true), (41, true), (43, false), (45, false), (16, true), (56, true), (26, true), (37, false), (208, false), (30, false), (20, true), (48, false), (263, false), (29, false), (44, false), (435, true), (12, false)] else
  bif i == 1845 then [(58, true), (169, true), (410, true), (54, true), (310, true), (49, false), (296, false), (47, true), (41, true), (43, false), (45, false), (16, true), (56, true), (40, false), (26, true), (46, true), (37, false), (208, false), (30, false), (20, true), (48, false), (297, true), (263, false), (29, false), (44, false), (435, true), (12, false)] else
  bif i == 1846 then [(58, false), (54, true), (49, false), (296, false), (47, true), (281, true), (45, false), (46, true), (37, false), (30, false), (48, false), (39, true), (44, false), (435, true)] else
  bif i == 1847 then [(169, false), (28, false), (208, false), (30, false), (20, true), (32, false), (29, false), (34, false), (24, false)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1848 then [(410, true), (58, true), (310, true), (49, false), (296, false), (47, true), (41, true), (43, false), (169, true), (45, false), (16, true), (56, true), (40, false), (26, true), (46, true), (37, false), (208, false), (30, false), (20, true), (48, false), (297, true), (263, false), (29, false), (44, false), (435, true), (12, false)] else
  bif i == 1849 then [(315, true), (50, false), (49, false), (47, true), (43, false), (45, false), (42, false), (37, false), (280, false), (48, false), (38, false), (44, false), (435, true)] else
  bif i == 1850 then [(43, false), (28, false), (40, false), (42, false), (37, false), (208, false), (30, false), (20, true), (32, false), (48, false), (29, false), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1851 then [(40, false), (42, false), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1852 then [(45, true), (49, false), (264, false), (46, true), (42, false), (37, false), (32, false), (48, false), (39, true), (29, false), (44, false), (435, true)] else
  bif i == 1853 then [(42, false), (33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1854 then [(43, true), (56, true), (40, false), (42, true), (276, true), (48, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1855 then [(47, true), (43, false), (42, true), (37, false), (48, false), (39, true), (29, false), (44, false), (34, false), (435, true)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1848 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1840 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1856 then [(275, true), (47, false), (46, true), (42, true), (297, true), (38, false), (44, false)] else
  bif i == 1857 then [(49, true), (45, false), (281, false), (46, true), (43, false), (56, true), (264, true), (37, false), (30, false), (32, false), (48, false), (297, true), (44, false), (435, true)] else
  bif i == 1858 then [(45, false), (310, true), (281, false), (47, false), (43, false), (40, false), (272, true), (264, true), (37, false), (30, false), (32, false), (276, true), (280, false), (48, false), (297, true), (38, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1859 then [(33, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1860 then [(42, true), (43, false), (37, false), (40, false), (33, false), (29, false), (435, true), (27, true), (24, false)] else
  bif i == 1861 then [(275, false), (56, true), (32, false), (42, false), (46, true), (43, false), (37, false), (40, false), (33, false), (48, false), (297, true), (263, false), (38, false), (44, false), (435, true)] else
  bif i == 1862 then [(281, false), (49, false), (56, true), (32, false), (42, false), (46, true), (43, false), (37, false), (40, false), (33, false), (39, true), (38, false), (436, true), (44, false), (435, true)] else
  bif i == 1863 then [(47, false), (54, false), (50, false), (49, false), (45, false), (32, false), (42, false), (46, true), (43, false), (37, false), (40, false), (33, false), (39, true), (38, false), (436, true), (44, false)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(54, false), (50, false), (49, false), (45, false), (32, false), (42, false), (46, true), (43, false), (37, false), (40, false), (33, false), (39, true), (38, false), (436, true), (44, false), (435, true)] else
  bif i == 1865 then [(47, true), (54, true), (281, true), (49, false), (45, false), (42, false), (30, false), (46, true), (53, true), (43, false), (37, false), (33, false), (39, true), (436, true), (44, false), (435, true), (24, false)] else
  bif i == 1866 then [(55, false), (59, false), (409, true), (47, false), (50, false), (49, false), (275, true), (32, false), (42, false), (208, false), (30, false), (43, false), (37, false), (40, false), (33, false), (48, false), (38, false), (29, false), (44, false), (34, false), (24, false)] else
  bif i == 1867 then [(50, false), (49, false), (32, false), (42, false), (208, false), (30, false), (43, false), (37, false), (40, false), (33, false), (29, false), (436, true), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1868 then [(25, false), (14, true), (63, false), (65, false), (70, false), (21, true), (73, false), (62, false), (55, false), (47, false), (49, false), (16, true), (32, false), (42, false), (208, false), (30, false), (37, false), (40, false), (33, false), (48, false), (29, false), (34, false), (435, true)] else
  bif i == 1869 then [(408, true), (358, true), (61, true), (55, false), (47, false), (50, true), (49, false), (45, false), (32, false), (42, false), (208, false), (125, false), (30, false), (37, false), (40, false), (33, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1870 then [(49, false), (32, false), (42, false), (208, false), (30, false), (43, false), (37, false), (40, false), (33, false), (29, false), (436, true), (44, false), (34, false), (435, true), (12, false), (24, false)] else
  bif i == 1871 then [(43, false), (37, false), (40, false), (435, true), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1872 then [(49, true), (293, true), (42, false), (43, true), (40, false), (48, false), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1873 then [(50, false), (49, false), (46, true), (47, false), (43, true), (40, false), (48, false), (263, false), (29, false), (44, false), (34, false), (435, true)] else
  bif i == 1874 then [(53, true), (50, true), (49, false), (46, true), (47, false), (42, false), (43, true), (40, false), (33, false), (280, false), (48, false), (297, true), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1875 then [(37, false), (40, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1876 then [(40, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1877 then [(46, true), (49, false), (43, false), (264, false), (37, false), (42, false), (28, true), (33, false), (48, false), (297, true), (263, false), (35, true), (38, false), (435, true), (27, true), (24, false)] else
  bif i == 1878 then [(32, true), (30, true), (28, true), (33, false), (35, true), (39, true), (435, true), (27, true)] else
  bif i == 1879 then [(31, true), (51, true), (25, true), (46, false), (49, false), (43, false), (281, false), (37, false), (42, false), (33, false), (29, false), (435, true), (27, true), (24, false)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1880 then [(54, false), (23, false), (10, true), (175, true), (26, true), (208, false), (31, false), (71, false), (408, true), (20, true), (41, false), (49, false), (47, false), (43, false), (37, false), (33, false), (48, false), (29, false), (44, false), (34, false), (24, false)] else
  bif i == 1881 then [(54, true), (10, true), (175, true), (26, true), (169, true), (208, false), (31, false), (60, true), (58, false), (396, true), (55, true), (363, true), (56, false), (51, true), (52, true), (41, false), (47, false), (43, false), (281, false), (37, false), (33, false), (48, false), (29, false), (44, false), (435, true)] else
  bif i == 1882 then [(223, true), (26, true), (208, false), (31, false), (396, true), (51, true), (52, true), (32, false), (41, false), (46, false), (49, false), (43, false), (281, false), (37, false), (33, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1883 then [(26, true), (208, false), (31, false), (396, true), (51, true), (32, false), (41, false), (46, false), (49, false), (43, false), (281, false), (37, false), (42, false), (33, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1884 then [(54, false), (15, true), (139, true), (26, false), (31, false), (74, false), (71, false), (58, false), (408, true), (56, false), (32, false), (41, false), (46, false), (42, false), (44, false), (34, false), (24, false)] else
  bif i == 1885 then [(15, true), (139, true), (26, false), (31, false), (60, true), (74, false), (71, false), (396, true), (55, true), (408, true), (51, true), (52, true), (32, false), (41, false), (46, false), (53, true), (281, false), (42, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1886 then [(15, false), (26, false), (71, false), (346, true), (43, false), (37, false), (48, false), (29, false)] else
  bif i == 1887 then [(59, true), (98, true), (2, true), (18, false), (19, false), (60, true), (363, true), (56, false), (49, false), (33, false), (48, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1880 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1888 then [(345, false), (59, false), (55, true), (408, true), (51, true), (52, true), (53, true), (281, false), (435, true)] else
  bif i == 1889 then [(54, true), (57, false), (59, false), (26, false), (208, false), (60, true), (74, false), (58, false), (396, true), (55, true), (363, true), (51, true), (52, true), (25, true), (41, false), (30, true), (46, false), (53, true), (47, false), (281, false), (37, false), (42, false), (28, true), (48, false), (35, true), (38, false), (44, false), (435, true), (27, true)] else
  bif i == 1890 then [(51, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1891 then [(2, true), (4, true), (5, true), (3, true), (18, false), (99, true), (12, false), (24, false)] else
  bif i == 1892 then [(19, false), (5, true), (3, true), (18, false), (175, true), (14, true), (71, false), (31, false), (64, false), (62, false), (208, false), (56, false), (20, true), (15, true), (51, false), (32, false), (25, true), (41, false), (49, false), (47, false), (42, false), (34, false), (12, false), (24, false)] else
  bif i == 1893 then [(18, false), (14, true), (71, false), (31, false), (74, false), (64, false), (63, false), (62, false), (208, false), (56, false), (57, false), (58, false), (20, true), (51, false), (32, false), (25, true), (41, false), (49, false), (47, false), (42, false), (33, false), (48, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1894 then [(19, true), (139, true), (18, true), (175, true), (14, true), (71, false), (74, false), (64, false), (62, false), (56, false), (68, false), (58, false), (20, true), (15, true), (51, false), (32, false), (25, true), (41, false), (47, false), (43, false), (42, false), (33, false), (48, false), (34, false)] else
  bif i == 1895 then [(26, false), (4, true), (19, false), (139, true), (120, false), (71, false), (74, false), (64, false), (56, false), (408, true), (15, true), (51, false), (32, false), (41, false), (42, false), (33, false), (48, false), (34, false), (12, false)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1896 then [(56, false), (408, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1897 then [(19, false), (98, true), (139, true), (79, false), (64, false), (61, false), (62, false), (15, true), (32, false), (49, false), (47, false), (33, false), (48, false), (29, false), (34, false), (24, false)] else
  bif i == 1898 then [(18, true), (79, false), (36, false), (208, false), (126, false), (64, false), (66, false), (61, false), (62, false), (20, true), (15, true), (51, false), (32, false), (25, true), (49, false), (47, false), (33, false), (48, false), (29, false), (34, false), (24, false)] else
  bif i == 1899 then [(19, true), (10, true), (174, true), (18, false), (36, false), (208, false), (126, false), (64, false), (66, false), (62, false), (68, false), (20, true), (15, true), (51, false), (32, false), (25, true), (47, false), (42, false), (48, false), (29, false), (34, false), (12, false), (24, false)] else
  bif i == 1900 then [(408, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1901 then [(54, true), (310, true), (60, true), (52, true), (46, false), (49, false), (53, true), (47, false), (43, false), (281, false), (37, false), (435, true)] else
  bif i == 1902 then [(55, false), (64, true), (54, false), (60, true), (41, false), (410, true), (49, false), (43, false), (37, false), (48, false), (34, false)] else
  bif i == 1903 then [(109, false), (128, true), (3, true), (0, true), (140, true), (14, true), (62, false), (15, true), (32, false), (47, false)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1896 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1904 then [(18, false), (0, true), (31, false), (208, false), (74, false), (71, false), (20, true), (56, false), (224, true), (19, false), (63, false), (62, false), (58, false), (57, false), (15, true), (32, false), (41, false), (46, false), (47, false), (37, false), (42, false), (33, false), (48, false), (29, false), (44, false), (34, false), (24, false)] else
  bif i == 1905 then [(26, true), (168, true), (18, true), (31, false), (208, false), (20, true), (126, false), (224, true), (125, false), (15, true), (32, false), (25, true), (43, false), (37, false), (42, false), (33, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1906 then [(0, true), (31, false), (208, false), (74, false), (71, false), (68, false), (56, false), (224, true), (19, false), (63, false), (62, false), (58, false), (57, false), (51, false), (32, false), (41, false), (46, false), (47, false), (43, false), (37, false), (42, false), (33, false), (48, false), (38, false), (29, false), (44, false), (34, false), (12, false), (24, false)] else
  bif i == 1907 then [(18, true), (121, false), (17, true), (208, false), (20, true), (19, false), (58, false), (32, false), (25, true), (46, false), (37, false), (42, false), (33, false), (29, false), (44, false), (34, false), (24, false)] else
  bif i == 1908 then [(61, true), (19, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1909 then [(17, true), (122, true), (9, false), (11, false), (26, false), (128, true), (80, false), (140, true), (36, false), (14, true), (15, true), (46, false)] else
  bif i == 1910 then [(18, false), (0, true), (36, false), (20, true), (208, false), (74, false), (61, false), (19, false), (63, false), (62, false), (58, false), (15, true), (32, false), (25, true), (46, false), (47, false), (42, false), (33, false), (48, false), (29, false), (34, false), (24, false)] else
  bif i == 1911 then [(17, false), (156, false), (0, true), (36, false), (208, false), (68, false), (66, false), (5, true), (19, false), (62, false), (15, true), (51, false), (32, false), (47, false), (43, false), (33, false), (29, false), (34, false), (12, false), (24, false)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1912 then [(19, false), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1913 then [(17, true), (13, false), (10, true), (26, false), (128, true), (139, true), (36, false), (14, true), (15, true), (46, false)] else
  bif i == 1914 then [(36, false), (20, true), (0, true), (19, true), (409, true), (54, false), (51, false), (32, false), (41, false), (46, false), (49, false), (47, false), (43, false), (37, false), (42, false), (33, false), (48, false), (29, false), (44, false), (34, false), (435, true), (24, false)] else
  bif i == 1915 then [(2, true), (81, true), (208, false), (0, true), (126, false), (19, true), (63, false), (25, true), (33, false), (48, false)] else
  bif i == 1916 then [(20, true), (0, true), (435, true), (12, false), (27, true), (24, false)] else
  bif i == 1917 then [(20, false), (62, false), (346, true), (409, true), (54, false), (46, false), (49, false), (47, false), (33, false), (38, false), (29, false), (44, false)] else
  bif i == 1918 then [(56, true), (31, false), (63, false), (409, true), (54, false), (60, true), (51, false), (41, false), (49, false), (44, false)] else
  bif i == 1919 then [(435, true), (12, false), (27, true), (24, false)] else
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
  bif i == 1920 then [(51, false), (69, false), (72, false), (396, true), (60, true), (35, true), (56, false), (30, true), (64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (27, true), (24, false)] else
  bif i == 1921 then [(310, false), (317, true), (330, true), (35, true), (56, false), (30, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (27, true)] else
  bif i == 1922 then [(52, false), (346, true), (35, true), (30, true), (49, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (208, true), (27, true)] else
  bif i == 1923 then [(363, false), (60, true), (56, false), (354, true), (64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1924 then [(408, true), (25, true), (34, false), (31, false), (36, false), (207, false), (29, false), (59, false), (57, false), (56, false), (362, false), (46, false), (44, false), (43, false), (38, false), (47, false), (33, false), (435, false)] else
  bif i == 1925 then [(26, true), (15, true), (25, true), (34, false), (31, false), (36, false), (207, false), (20, true), (29, false), (44, false), (38, false), (33, false), (435, false)] else
  bif i == 1926 then [(173, true), (108, false), (16, true), (15, true), (32, false), (140, true), (14, true), (25, true), (0, true), (20, true), (29, false), (48, false), (61, false), (63, false), (62, false), (47, false), (33, false)] else
  bif i == 1927 then [(60, true), (56, false), (354, true), (64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1928 then [(56, false), (354, true), (64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1929 then [(139, true), (32, false), (10, true), (0, true), (31, false), (14, true), (15, true), (61, false), (62, false), (46, false), (47, false)] else
  bif i == 1930 then [(354, true), (64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1931 then [(57, false), (59, false), (30, true), (354, false), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (27, true), (24, false)] else
  bif i == 1932 then [(57, true), (62, false), (354, false), (409, true), (54, false)] else
  bif i == 1933 then [(62, false), (354, false), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (27, true), (24, false)] else
  bif i == 1934 then [(64, true), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1935 then [(354, false), (56, false), (358, true), (64, false), (409, true), (38, false), (47, false)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1928 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1936 then [(62, true), (34, true), (64, false), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (12, false), (27, true)] else
  bif i == 1937 then [(363, true), (56, false), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1938 then [(35, true), (66, false), (56, false), (30, true), (34, true), (49, false), (46, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (435, false), (12, false), (27, true)] else
  bif i == 1939 then [(56, false), (409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1940 then [(409, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1941 then [(396, true), (157, true), (65, true), (64, false), (61, false), (57, false), (53, false), (51, false), (410, true), (346, false), (26, false), (25, true), (20, true), (39, false), (31, false), (23, true), (28, false), (207, false), (46, false), (54, false), (44, false), (43, false), (42, false), (37, false), (33, false), (435, false), (24, false)] else
  bif i == 1942 then [(34, true), (35, true), (30, true), (56, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  bif i == 1943 then [(35, true), (30, true), (56, true), (49, false), (46, false), (54, false), (44, false), (43, false), (38, false), (42, false), (47, false), (37, false), (33, false), (12, false), (27, true), (24, false)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1944 then [(64, true), (358, true), (60, true), (53, false), (51, false), (410, true), (56, false), (46, false), (345, false), (43, false), (33, false)] else
  bif i == 1945 then [(70, false), (60, true), (364, true), (56, false), (46, false), (49, false), (42, false), (54, false), (44, false), (38, false)] else
  bif i == 1946 then [(21, true), (20, true), (125, false), (24, false), (176, true), (32, false), (207, false), (435, false), (36, false), (39, false), (23, true), (25, true), (29, false), (49, false), (37, false), (43, false), (44, false), (33, false)] else
  bif i == 1947 then [(17, false), (13, false), (19, false), (22, false), (138, true), (15, false), (31, false), (24, false), (38, false)] else
  bif i == 1948 then [(21, true), (22, false), (138, true), (23, true), (175, true), (15, false), (25, true), (20, true), (26, false), (31, false), (24, false), (38, false), (33, false)] else
  bif i == 1949 then [(19, false), (16, true), (21, false), (22, false), (138, true), (15, false), (26, false), (31, false), (24, false), (38, false)] else
  bif i == 1950 then [(22, false), (138, true), (221, true), (23, true), (175, true), (15, false), (36, false), (25, true), (20, true), (26, false), (31, false), (28, false), (24, false), (38, false), (33, false)] else
  bif i == 1951 then [(10, true), (120, false), (18, false), (19, false), (21, false), (139, true), (15, false), (28, false), (24, false)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1944 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1936 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1952 then [(27, true), (207, true), (30, true), (22, false), (1, true), (117, false), (19, false), (139, true), (15, false), (24, false)] else
  bif i == 1953 then [(5, true), (6, true), (13, false), (14, false), (9, false), (98, true), (1, true), (10, false), (21, false), (28, false)] else
  bif i == 1954 then [(97, true), (14, false), (1, true), (21, false), (28, false)] else
  bif i == 1955 then [(13, false), (117, true), (15, false), (7, false), (10, false), (19, false), (21, false)] else
  bif i == 1956 then [(176, false), (5, false), (138, false), (15, false)] else
  bif i == 1957 then [(435, true), (197, true), (25, false), (7, false), (5, false), (16, false), (15, false)] else
  bif i == 1958 then [(206, true), (164, true), (28, false), (33, true)] else
  bif i == 1959 then [(21, false), (16, true), (128, true), (27, false), (1, true), (97, true), (19, false), (15, false), (28, false)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1960 then [(23, true), (168, true), (30, false), (22, true), (27, false), (28, false)] else
  bif i == 1961 then [(70, true), (71, true), (66, true), (397, true), (365, true), (64, true), (49, false), (48, false), (61, true), (38, false), (42, false), (12, false), (35, false), (27, false), (28, false)] else
  bif i == 1962 then [(52, false), (410, true), (64, true), (49, false), (48, false), (61, true), (51, true), (40, false), (38, false), (42, false), (47, true), (281, false), (46, true), (12, false), (10, false), (436, true), (32, false), (25, false), (24, false), (35, false), (30, false), (27, false), (28, false)] else
  bif i == 1963 then [(52, true), (23, false), (14, false), (10, false), (8, false), (310, true), (54, true), (281, false), (40, false), (362, false), (296, false), (51, true), (38, false), (436, true), (25, false), (27, false)] else
  bif i == 1964 then [(55, false), (391, true), (68, true), (66, true), (52, false), (23, false), (10, false), (7, false), (410, true), (49, false), (40, false), (42, false), (39, false), (32, false), (35, false), (25, false)] else
  bif i == 1965 then [(55, true), (310, true), (54, true), (281, false), (296, false), (51, true), (47, true), (46, true), (436, true)] else
  bif i == 1966 then [(68, true), (55, false), (66, true), (52, false), (23, false), (398, true), (10, false), (7, false), (410, true), (49, false), (40, false), (42, false), (39, false), (32, false), (35, false), (25, false)] else
  bif i == 1967 then [(9, false), (1, true), (98, true), (4, true), (12, false), (6, false)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1960 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1968 then [(281, false), (53, true), (48, false), (297, false), (51, true), (436, true)] else
  bif i == 1969 then [(23, false), (31, false), (188, true), (34, false), (33, true), (435, true), (207, true), (19, false), (15, false)] else
  bif i == 1970 then [(32, true), (201, true), (435, true), (23, false), (33, true), (12, false), (1, false)] else
  bif i == 1971 then [(28, true), (27, true), (38, false), (207, true)] else
  bif i == 1972 then [(36, false), (33, false), (27, true), (207, true), (435, true), (26, false)] else
  bif i == 1973 then [(47, false), (35, false), (37, true), (29, false), (36, false), (33, false), (23, false), (20, false), (26, false), (11, false), (19, false)] else
  bif i == 1974 then [(30, true), (36, false), (43, true), (33, false), (27, true), (207, true), (32, true), (26, false), (19, false), (436, true)] else
  bif i == 1975 then [(37, false), (35, false), (34, false), (27, true), (207, true), (33, false), (32, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1976 then [(281, false), (48, true), (280, false), (38, false), (49, true), (52, true), (35, false), (47, true), (57, true), (20, false), (26, false), (5, false), (14, false), (436, true)] else
  bif i == 1977 then [(36, true), (39, false), (47, false), (43, false), (207, true), (32, true), (26, false)] else
  bif i == 1978 then [(39, true), (38, true), (40, true), (26, false), (4, false), (436, true), (15, false)] else
  bif i == 1979 then [(38, true), (47, true), (37, true), (31, false), (46, true), (36, false), (35, false), (30, false), (33, false), (436, true)] else
  bif i == 1980 then [(48, true), (298, true), (47, true), (435, true), (29, false), (9, false), (19, false), (436, true)] else
  bif i == 1981 then [(207, true), (200, false), (30, true), (32, true), (18, false), (0, false), (9, false)] else
  bif i == 1982 then [(38, true), (48, true), (49, true), (37, true), (46, true), (280, false), (35, false), (30, false), (436, true)] else
  bif i == 1983 then [(48, true), (281, false), (49, true), (37, true), (46, true), (280, false), (35, false), (30, false), (36, false), (436, true)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1952 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1984 then [(48, true), (37, true), (35, false), (435, true)] else
  bif i == 1985 then [(9, true), (20, false), (7, true), (11, false), (10, false), (138, true), (19, false), (15, false)] else
  bif i == 1986 then [(36, false), (6, false), (435, true), (197, true), (26, false), (35, false), (16, false)] else
  bif i == 1987 then [(36, true), (435, true), (27, true), (208, true), (26, false), (35, false), (33, true)] else
  bif i == 1988 then [(435, true), (27, true), (208, true), (26, false), (35, false), (33, true), (16, false)] else
  bif i == 1989 then [(35, true), (40, false), (44, false), (207, true), (27, true), (33, true)] else
  bif i == 1990 then [(298, false), (319, true), (52, true), (48, false), (281, false), (39, false), (37, true)] else
  bif i == 1991 then [(358, true), (67, true), (61, true), (397, true), (55, false), (54, false), (62, true), (50, false), (48, false), (44, false), (34, false)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1992 then [(43, true), (293, true), (42, false), (30, false), (281, false), (49, true), (39, false), (46, true), (47, true), (44, false), (37, true), (34, false), (36, false)] else
  bif i == 1993 then [(293, true), (42, false), (436, false), (30, false), (35, false), (281, false), (39, false), (46, true), (47, true), (44, false), (37, true), (29, false), (34, false), (36, false), (206, false)] else
  bif i == 1994 then [(298, false), (42, true), (35, false), (40, true), (49, true), (39, false), (46, true), (47, true), (37, true), (29, false), (36, false)] else
  bif i == 1995 then [(16, true), (17, true), (21, true), (38, false), (45, false), (22, true), (43, false), (48, false), (436, false), (167, false), (28, false), (35, false), (24, true), (39, false), (34, false), (31, false), (206, false)] else
  bif i == 1996 then [(364, true), (56, false), (65, true), (55, false), (54, false), (51, false), (398, true), (346, false), (62, true), (53, false), (57, true), (50, false), (48, false), (43, false)] else
  bif i == 1997 then [(67, true), (397, true), (56, false), (65, true), (55, false), (54, false), (51, false), (346, false), (62, true), (411, true), (50, false), (48, false), (44, false), (34, false)] else
  bif i == 1998 then [(364, false), (65, true), (56, false), (62, true), (297, false), (47, true), (52, true), (26, false), (57, true), (42, true), (281, false), (36, false), (25, false), (38, false), (53, true), (45, false), (50, false), (35, false), (34, false), (44, false)] else
  bif i == 1999 then [(65, true), (56, false), (62, true), (297, false), (41, false), (52, true), (26, false), (42, true), (29, false), (39, false), (281, false), (36, false), (25, false), (38, false), (53, true), (45, false), (50, false), (35, false), (43, false), (34, false), (44, false)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1992 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 2000 then [(51, true), (55, true), (297, false), (52, true), (345, false), (42, true), (319, true), (53, true), (34, false), (44, false)] else
  bif i == 2001 then [(56, false), (62, true), (297, false), (41, false), (52, true), (26, false), (39, false), (281, false), (36, false), (25, false), (38, false), (53, true), (45, false), (50, false), (48, false), (207, true), (35, false), (43, false), (34, false), (44, false)] else
  bif i == 2002 then [(62, true), (297, false), (41, false), (411, true), (52, true), (39, false), (36, false), (30, false), (25, false), (38, false), (53, true), (45, false), (50, false), (48, false), (436, false), (35, false), (43, false), (34, false), (44, false)] else
  bif i == 2003 then [(297, false), (41, false), (411, true), (52, true), (39, false), (36, false), (30, false), (25, false), (38, false), (53, true), (45, false), (50, false), (48, false), (436, false), (35, false), (43, false), (34, false), (44, false)] else
  bif i == 2004 then [(41, false), (52, true), (39, false), (36, false), (30, false), (25, false), (38, false), (53, true), (45, false), (50, false), (48, false), (49, true), (436, false), (35, false), (43, false), (34, false), (44, false)] else
  bif i == 2005 then [(27, false), (26, false), (39, false), (32, true), (36, false), (30, false), (207, true), (35, false), (43, false)] else
  bif i == 2006 then [(47, true), (275, false), (52, true), (28, false), (26, false), (29, false), (36, false), (30, false), (25, false), (38, false), (53, true), (45, false), (50, false), (48, false), (49, true), (35, false), (43, false), (34, false), (44, false)] else
  bif i == 2007 then [(50, false), (52, true), (53, true), (45, false), (47, true), (31, false), (29, false), (48, false), (25, false), (28, false), (30, false), (26, false), (38, false), (43, false), (39, false), (36, false), (35, false), (34, false), (44, false)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 2008 then [(52, true), (53, true), (45, false), (47, true), (31, false), (29, false), (48, false), (25, false), (28, false), (30, false), (26, false), (38, false), (43, false), (39, false), (36, false), (35, false), (34, false), (44, false)] else
  bif i == 2009 then [(46, false), (61, true), (60, true), (297, false), (52, false), (53, true), (281, false), (264, false), (45, false), (31, false), (48, false), (28, false), (26, false), (38, false), (39, false), (36, false)] else
  bif i == 2010 then [(53, true), (45, false), (47, true), (31, false), (29, false), (48, false), (25, false), (28, false), (30, false), (26, false), (38, false), (43, false), (39, false), (36, false), (35, false), (34, false), (44, false)] else
  bif i == 2011 then [(52, false), (25, false), (53, false), (45, false), (48, false), (207, true), (30, false), (26, false), (38, false), (43, false), (39, false), (36, false), (35, false), (34, false), (44, false)] else
  bif i == 2012 then [(297, false), (282, false), (52, true), (281, false), (58, true), (53, false)] else
  bif i == 2013 then [(61, true), (410, true), (55, false), (51, false), (57, true), (50, false), (46, false), (58, true), (53, false), (45, false)] else
  bif i == 2014 then [(60, false), (61, false), (397, true), (410, true), (65, true), (55, false), (51, false), (57, true), (50, false), (46, false), (53, false), (45, false), (39, false)] else
  bif i == 2015 then [(54, true), (51, false), (305, true), (363, false), (57, true), (50, false), (46, false), (282, false), (52, true), (25, false), (62, true), (58, true), (53, false), (45, false), (296, false), (39, false), (35, false)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2008 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2000 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 2016 then [(60, true), (72, true), (62, true), (65, true), (46, false), (411, true), (308, true), (55, false), (54, false), (51, false), (58, true), (53, false), (34, false), (44, false)] else
  bif i == 2017 then [(61, false), (25, false), (29, false), (46, false), (411, true), (207, true), (308, true), (50, false), (40, true), (282, false), (265, true), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (43, false), (36, false), (34, false), (44, false)] else
  bif i == 2018 then [(59, true), (38, false), (365, true), (61, true), (411, true), (50, false), (57, true), (55, false), (58, true), (44, false)] else
  bif i == 2019 then [(275, true), (48, false), (43, false), (36, false), (328, false), (25, false), (61, false), (46, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  bif i == 2020 then [(29, false), (40, true), (275, false), (43, false), (36, false), (328, false), (308, true), (25, false), (61, false), (46, false), (50, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  bif i == 2021 then [(37, true), (29, true), (40, true), (265, true), (48, false), (43, false), (207, true)] else
  bif i == 2022 then [(39, false), (37, false), (29, true), (43, false), (36, false), (207, true), (51, false), (45, false), (34, false)] else
  bif i == 2023 then [(40, true), (308, true), (50, false), (48, false), (43, false), (36, false), (328, false), (25, false), (61, false), (46, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 2024 then [(64, false), (72, true), (33, false), (40, false), (308, true), (50, false), (57, true), (43, false), (411, true), (61, false), (46, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  bif i == 2025 then [(308, true), (50, false), (48, false), (43, false), (36, false), (328, false), (25, false), (61, false), (46, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  bif i == 2026 then [(50, false), (48, false), (43, false), (36, false), (328, false), (25, false), (61, false), (46, false), (296, false), (55, false), (54, false), (51, false), (58, true), (53, false), (45, false), (34, false), (44, false)] else
  bif i == 2027 then [(39, true), (265, true), (40, false), (48, false), (43, false), (46, false), (436, false), (35, false), (25, false), (53, false), (45, false), (34, false)] else
  bif i == 2028 then [(26, true), (293, true), (276, true), (33, false), (22, true), (28, false), (36, false), (206, false), (29, false), (39, false), (30, true), (43, false), (436, false), (35, false), (25, false), (61, false), (45, false), (34, false)] else
  bif i == 2029 then [(275, false), (40, false), (48, false), (43, false), (46, false), (436, false), (37, true), (35, false), (25, false), (61, false), (53, false), (45, false), (34, false)] else
  bif i == 2030 then [(26, false), (39, false), (40, false), (48, false), (43, false), (46, false), (436, false), (35, false), (25, false), (53, false), (45, false), (34, false)] else
  bif i == 2031 then [(39, false), (40, false), (48, false), (43, false), (46, false), (436, false), (35, false), (25, false), (53, false), (45, false), (34, false)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 2032 then [(21, true), (17, true), (206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (436, false), (25, false), (34, false)] else
  bif i == 2033 then [(19, false), (45, false), (13, true), (18, false), (17, true), (206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (436, false), (35, false), (25, false), (34, false)] else
  bif i == 2034 then [(18, false), (23, false), (17, true), (206, false), (22, true), (28, false), (37, true), (26, true), (33, false), (29, false), (436, false), (35, false), (25, false), (34, false)] else
  bif i == 2035 then [(19, true), (18, true), (21, false), (17, true), (206, false), (167, false), (28, false), (436, false)] else
  bif i == 2036 then [(18, true), (23, false), (21, false), (17, true), (24, false), (206, false), (167, false), (22, true), (28, false), (33, false), (29, false), (436, false), (25, false), (34, false)] else
  bif i == 2037 then [(19, false), (12, true), (23, false), (17, true), (206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (46, false), (436, false), (25, false), (34, false)] else
  bif i == 2038 then [(23, false), (17, true), (206, false), (28, false), (26, true), (33, false), (29, false), (40, false), (46, false), (436, false), (25, false), (34, false)] else
  bif i == 2039 then [(17, true), (206, false), (28, false), (26, true), (33, false), (29, false), (40, false), (46, false), (436, false), (25, false), (34, false)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 2040 then [(23, false), (139, true), (21, true), (19, true), (24, false), (167, false), (28, false), (29, false), (436, false)] else
  bif i == 2041 then [(17, false), (206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (436, false), (25, false)] else
  bif i == 2042 then [(19, true), (206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (436, false), (25, false), (34, false)] else
  bif i == 2043 then [(206, false), (22, true), (28, false), (26, true), (33, false), (29, false), (436, false), (25, false), (34, false)] else
  bif i == 2044 then [(63, true), (14, false), (66, false), (54, false), (410, true), (62, true), (65, true), (55, false), (57, true), (50, false), (48, false), (44, false), (29, false)] else
  bif i == 2045 then [(14, false), (67, true), (54, false), (53, false), (410, true), (62, true), (65, true), (55, false), (57, true), (50, false), (48, false), (44, false), (45, false), (34, false), (36, false), (29, false)] else
  bif i == 2046 then [(14, true), (139, true), (19, false), (12, true), (15, true), (20, false), (17, true), (21, false), (25, false)] else
  bif i == 2047 then [(15, true), (139, true), (20, true), (12, true), (164, false), (28, false), (17, true), (33, false), (436, false), (14, true), (21, false), (25, false)] else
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

end Erdos142Kernel.Wave4R75B48Data42

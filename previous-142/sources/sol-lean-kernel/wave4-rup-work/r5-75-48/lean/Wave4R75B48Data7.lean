module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48Data7

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(330, true), (47, true), (345, false), (48, false), (46, true), (317, true), (265, false), (30, false), (31, false), (34, false), (29, false), (38, true), (33, false), (172, true), (436, true)] else
  bif i == 1 then [(46, true), (265, false), (30, false), (31, false), (34, false), (29, false), (38, true), (33, false), (172, true), (331, true), (436, true)] else
  bif i == 2 then [(343, false), (45, false), (408, true), (34, false), (33, false), (172, true)] else
  bif i == 3 then [(57, false), (45, false), (408, true), (34, false), (33, false), (172, true)] else
  bif i == 4 then [(283, true), (408, true), (46, false), (317, true), (265, false), (30, false), (39, true), (34, false), (37, true), (28, false), (33, false), (172, true), (436, true)] else
  bif i == 5 then [(408, true), (48, false), (46, false), (317, true), (265, false), (30, false), (39, true), (34, false), (37, true), (28, false), (33, false), (172, true), (436, true)] else
  bif i == 6 then [(55, true), (54, true), (110, true), (10, true), (42, false), (41, false), (309, true), (31, false), (153, true)] else
  bif i == 7 then [(54, true), (110, true), (10, true), (50, true), (61, true), (42, false), (63, true), (41, false), (272, true), (309, true), (283, false), (48, false), (46, false), (31, false), (34, false), (153, true), (436, true)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 8 then [(45, true), (275, true), (309, true), (141, true), (283, false), (48, false), (46, false), (30, false), (31, false), (14, true), (34, false), (13, true), (33, false), (172, true), (436, true)] else
  bif i == 9 then [(54, false), (45, false), (63, true), (275, true), (283, false), (48, false), (46, false), (34, false), (24, false), (436, true)] else
  bif i == 10 then [(296, false), (54, true), (63, true), (41, false), (283, false), (48, false), (46, false), (34, false), (436, true)] else
  bif i == 11 then [(283, false), (330, true), (48, false), (46, false), (30, false), (31, false), (14, true), (39, true), (34, false), (37, true), (28, false), (33, false), (172, true), (218, false), (436, true)] else
  bif i == 12 then [(309, true), (57, true), (49, false), (43, false), (60, true), (50, false), (63, true), (410, true), (54, true), (52, true), (40, false), (46, false), (29, false), (18, false)] else
  bif i == 13 then [(49, false), (43, false), (60, true), (50, false), (63, true), (54, true), (41, false), (52, true), (45, false), (40, false), (46, false), (282, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 14 then [(50, false), (63, true), (54, true), (52, true), (275, true), (45, false), (40, false), (316, true), (46, false), (282, false), (30, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 15 then [(63, true), (54, true), (52, true), (275, true), (45, false), (40, false), (316, true), (46, false), (282, false), (30, false), (31, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 8 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 16 then [(50, true), (63, false), (54, true), (41, false), (52, true), (45, false), (40, false), (316, true), (46, false), (282, false), (31, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 17 then [(54, true), (52, true), (275, true), (45, false), (40, false), (316, true), (46, false), (282, false), (30, false), (31, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 18 then [(309, false), (357, false), (362, false), (44, false), (60, true), (54, false), (41, false), (47, true), (316, true), (282, false), (33, false), (25, false), (436, true)] else
  bif i == 19 then [(50, false), (63, false), (54, false), (52, true), (275, true), (40, false), (316, true), (48, false), (46, false), (282, false), (30, false), (31, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 20 then [(271, true), (309, true), (296, false), (63, false), (54, false), (41, false), (52, true), (48, false), (282, false), (31, false), (34, false), (33, false), (172, true), (436, true)] else
  bif i == 21 then [(63, false), (52, true), (275, true), (272, true), (45, false), (40, false), (316, true), (48, false), (46, false), (282, false), (30, false), (31, false), (34, false), (29, false), (33, false), (172, true), (436, true)] else
  bif i == 22 then [(42, false), (309, true), (296, false), (63, true), (54, false), (41, false), (52, true), (45, false), (48, false), (282, false), (31, false), (34, false), (20, false), (436, true)] else
  bif i == 23 then [(51, true), (363, false), (309, true), (296, false), (63, true), (54, false), (41, false), (52, true), (48, false), (282, false), (34, false), (436, true)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 24 then [(296, false), (63, true), (54, false), (41, false), (52, true), (275, true), (45, false), (40, false), (316, true), (48, false), (282, false), (31, false), (34, false), (29, false), (172, true), (436, true)] else
  bif i == 25 then [(51, false), (64, true), (345, false), (60, true), (63, true), (41, false), (40, false), (366, true), (31, false), (29, false), (155, true)] else
  bif i == 26 then [(48, false), (46, false), (317, true), (30, false), (31, false), (34, false), (29, false), (28, false), (33, false), (172, true), (218, false), (436, true)] else
  bif i == 27 then [(51, true), (354, false), (271, true), (60, true), (50, false), (410, true), (316, true), (47, true), (52, true), (48, true)] else
  bif i == 28 then [(63, true), (64, true), (271, true), (60, true), (50, false), (410, true), (316, true), (47, true), (40, false), (52, true), (41, false), (48, true), (31, false), (29, false), (155, true)] else
  bif i == 29 then [(50, false), (410, true), (316, true), (275, true), (40, false), (52, true), (41, false), (54, false), (48, true), (30, false), (31, false), (34, false), (29, false), (33, false), (172, true)] else
  bif i == 30 then [(52, true), (41, false), (54, false), (48, true), (46, false), (317, true), (30, false), (31, false), (34, false), (29, false), (28, false), (33, false), (172, true), (436, true)] else
  bif i == 31 then [(50, true), (297, true), (283, false), (63, true), (41, false), (54, false), (48, true), (46, false), (33, false), (25, false), (436, true)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 24 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 32 then [(41, false), (54, false), (48, true), (46, false), (317, true), (30, false), (31, false), (34, false), (29, false), (28, false), (33, false), (172, true), (436, true)] else
  bif i == 33 then [(275, false), (46, false), (265, false), (39, true), (34, false), (37, true), (38, true), (28, false), (436, true)] else
  bif i == 34 then [(50, false), (283, false), (63, true), (52, false), (54, true), (275, true), (292, false), (46, false), (34, false), (172, true), (436, true)] else
  bif i == 35 then [(52, false), (54, true), (275, true), (48, true), (46, false), (30, false), (39, true), (34, false), (37, true), (38, true), (28, false), (172, true), (436, true)] else
  bif i == 36 then [(35, true), (172, true), (208, true), (27, true), (36, true), (173, true), (218, false), (331, true), (436, true)] else
  bif i == 37 then [(354, false), (305, false), (41, false), (52, true), (282, false), (46, false), (436, true)] else
  bif i == 38 then [(44, false), (64, false), (62, false), (305, true), (34, false), (35, false), (26, false), (24, false)] else
  bif i == 39 then [(305, false), (57, true), (296, false), (52, true), (282, false), (436, true)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 40 then [(56, true), (396, true), (61, true), (365, true), (54, false), (57, true), (63, true)] else
  bif i == 41 then [(358, true), (56, false), (396, true), (347, true), (61, true), (54, false), (57, true), (63, true)] else
  bif i == 42 then [(409, true), (61, true), (305, true), (57, true), (63, true)] else
  bif i == 43 then [(364, true), (61, true), (51, false), (57, true), (63, true), (41, false), (46, false)] else
  bif i == 44 then [(358, true), (56, false), (396, true), (347, true), (61, true), (305, true), (57, true), (52, false), (63, true), (46, false)] else
  bif i == 45 then [(292, true), (52, false), (275, true), (46, false), (34, false), (172, true)] else
  bif i == 46 then [(42, false), (293, true), (28, false), (34, false), (35, false), (172, true)] else
  bif i == 47 then [(54, false), (62, true), (53, false), (409, true), (44, false), (34, false), (24, false)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 48 then [(354, true), (305, true), (44, false), (63, true), (34, false), (35, false), (26, false), (24, false)] else
  bif i == 49 then [(51, true), (52, true), (310, true), (296, false), (304, false), (282, false), (436, true)] else
  bif i == 50 then [(314, true), (46, true), (52, true)] else
  bif i == 51 then [(208, true), (197, false), (188, false), (172, true)] else
  bif i == 52 then [(438, false), (207, false)] else
  bif i == 53 then [(408, true), (51, false), (46, false), (45, false), (39, false)] else
  bif i == 54 then [(275, true), (42, true), (46, false), (53, false), (49, false), (37, false)] else
  bif i == 55 then [(275, true), (57, false), (42, true), (53, false), (49, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 56 then [(20, true), (33, false), (28, false), (175, true), (164, false), (21, true), (38, false)] else
  bif i == 57 then [(176, true), (19, true), (167, false), (22, true), (21, true), (96, true), (12, false), (13, false), (20, true)] else
  bif i == 58 then [(28, true), (206, true), (38, false)] else
  bif i == 59 then [(26, false), (200, true), (19, false), (5, false), (12, false), (38, false), (29, false)] else
  bif i == 60 then [(174, true), (163, false), (20, true), (25, false), (18, true), (23, false), (24, false)] else
  bif i == 61 then [(127, true), (14, false), (10, true), (108, false), (117, false), (15, false)] else
  bif i == 62 then [(220, true), (22, true), (32, false), (174, false), (26, true), (20, true), (18, true)] else
  bif i == 63 then [(109, false), (128, true), (139, true), (8, true), (117, false), (25, false), (19, false)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 48 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 32 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 64 then [(196, true), (38, false), (32, false), (30, false)] else
  bif i == 65 then [(22, false), (8, false), (25, false), (1, false), (15, false), (19, false), (28, false), (185, true)] else
  bif i == 66 then [(39, true), (283, true), (25, false), (37, true), (35, false), (30, false), (38, true)] else
  bif i == 67 then [(50, true), (298, true), (317, true), (281, false), (46, true), (43, false), (435, true), (49, true), (39, false), (35, false)] else
  bif i == 68 then [(56, true), (55, false), (61, true), (48, false), (308, true), (409, true), (50, false)] else
  bif i == 69 then [(53, false), (38, false), (52, false), (305, true), (43, false), (48, false), (47, false), (409, true), (50, false)] else
  bif i == 70 then [(54, false), (42, false), (52, false), (47, false), (409, true), (50, false)] else
  bif i == 71 then [(42, false), (52, false), (305, true), (43, false), (48, false), (47, false), (409, true), (50, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 72 then [(60, true), (66, true), (56, true), (57, false), (54, false), (55, false), (409, true)] else
  bif i == 73 then [(57, true), (66, true), (58, true), (62, false), (56, false), (409, true)] else
  bif i == 74 then [(59, false), (66, true), (62, false), (60, false), (56, false), (345, false), (54, false), (409, true), (50, false)] else
  bif i == 75 then [(66, true), (62, false), (60, false), (56, false), (345, false), (54, false), (409, true), (50, false)] else
  bif i == 76 then [(207, false), (175, false), (164, false), (436, false)] else
  bif i == 77 then [(52, true), (44, true), (45, true), (329, true), (304, false), (43, true), (31, false), (36, false), (46, false)] else
  bif i == 78 then [(44, true), (45, true), (329, true), (304, false), (42, false), (43, true), (31, false), (47, false), (36, false), (34, false), (32, false), (46, false)] else
  bif i == 79 then [(283, true), (315, true), (37, true), (45, true), (42, false), (32, false), (43, true), (35, false), (34, false), (36, false), (54, false), (304, false), (31, false), (39, false)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 80 then [(314, true), (45, true), (42, false), (32, false), (196, true), (36, false), (54, false), (329, true), (304, false), (31, false), (47, false), (39, false)] else
  bif i == 81 then [(37, true), (283, true), (45, true), (42, false), (32, false), (43, true), (35, false), (34, false), (36, false), (54, false), (329, true), (304, false), (31, false), (39, false)] else
  bif i == 82 then [(44, false), (52, true), (272, false), (42, false), (32, false), (196, true), (36, false), (54, false), (329, true), (304, false), (31, false), (39, false)] else
  bif i == 83 then [(45, true), (42, false), (32, false), (196, true), (36, false), (54, false), (329, true), (304, false), (31, false), (47, false), (39, false)] else
  bif i == 84 then [(315, true), (283, true), (52, true), (37, false), (45, false), (42, false), (32, false), (43, true), (35, false), (34, false), (36, false), (54, false), (53, true), (31, false), (39, false)] else
  bif i == 85 then [(272, false), (282, true), (52, true), (38, true), (45, false), (42, false), (32, false), (196, true), (36, false), (54, false), (329, true), (53, true), (31, false), (39, false)] else
  bif i == 86 then [(275, false), (49, true), (44, false), (282, true), (52, true), (45, false), (42, false), (35, false), (36, false), (329, true), (53, true)] else
  bif i == 87 then [(51, true), (296, false), (49, true), (52, true), (48, true), (45, false), (35, false), (36, false), (329, true), (53, true)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 88 then [(37, false), (42, false), (32, false), (196, true), (36, false), (54, false), (329, true), (53, true), (31, false), (47, false), (39, false)] else
  bif i == 89 then [(358, false), (58, true), (61, false), (411, true), (59, true), (41, false), (51, false), (55, false), (49, false)] else
  bif i == 90 then [(67, true), (379, true), (65, true), (60, false), (64, false), (62, false)] else
  bif i == 91 then [(387, false), (397, true), (65, true)] else
  bif i == 92 then [(52, true), (293, false), (51, true), (330, true), (53, true), (40, true), (44, true), (38, false), (47, false), (50, false)] else
  bif i == 93 then [(437, false), (136, false), (207, false), (172, false)] else
  bif i == 94 then [(155, true), (14, true), (122, true), (15, true), (29, false), (37, false), (45, false)] else
  bif i == 95 then [(7, true), (17, false), (97, true), (13, true), (14, false), (116, false), (138, true)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 80 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 96 then [(97, true), (13, true), (2, true), (14, false), (15, true), (138, true)] else
  bif i == 97 then [(43, true), (47, false), (276, true), (272, true), (42, true), (35, false), (38, false)] else
  bif i == 98 then [(2, true), (3, true), (4, true), (99, true), (87, false), (15, false), (20, false), (10, false)] else
  bif i == 99 then [(208, true), (36, false), (32, true), (28, true), (31, true), (29, true), (24, false)] else
  bif i == 100 then [(28, true), (208, true), (32, true), (29, true), (31, true), (24, false)] else
  bif i == 101 then [(22, true), (169, true), (175, true), (164, false), (153, false), (33, false), (28, false), (38, false)] else
  bif i == 102 then [(14, false), (139, true), (12, true), (17, false), (120, false), (9, true), (10, false), (20, false), (18, false), (22, false)] else
  bif i == 103 then [(46, true), (317, true), (293, false), (50, true), (39, false), (38, false), (435, true), (276, true), (281, false), (42, true), (52, true), (35, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 104 then [(39, false), (37, true), (48, true), (38, false), (435, true), (276, true), (281, false), (42, true), (30, false), (52, true), (35, false), (34, false), (28, false), (6, false), (17, false), (10, false), (22, false)] else
  bif i == 105 then [(46, true), (297, true), (282, false), (58, true), (52, false), (48, true), (435, true)] else
  bif i == 106 then [(46, false), (50, false), (282, false), (54, false), (53, false), (56, true), (52, false), (305, true), (44, false), (37, false), (48, true), (276, true), (435, true)] else
  bif i == 107 then [(282, false), (55, false), (54, false), (53, false), (56, true), (51, true), (52, false), (305, true), (44, false), (37, false), (48, true), (276, true), (435, true)] else
  bif i == 108 then [(46, true), (50, true), (45, false), (275, true), (54, false), (53, false), (56, true), (298, true), (52, false), (37, false), (48, true), (435, true), (281, false)] else
  bif i == 109 then [(50, true), (45, false), (281, false), (275, true), (54, false), (53, false), (56, true), (298, true), (52, false), (37, false), (48, true), (435, true)] else
  bif i == 110 then [(51, true), (52, false), (308, true), (44, false), (37, false), (48, true), (435, true), (39, true), (35, false), (38, true)] else
  bif i == 111 then [(282, true), (55, false), (50, false), (39, true), (35, false), (38, true)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 104 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 112 then [(283, true), (37, true), (50, false), (308, true), (39, true), (35, false), (38, true)] else
  bif i == 113 then [(410, true), (364, false), (346, false), (57, true), (61, true), (63, true), (56, false), (54, false)] else
  bif i == 114 then [(265, false), (293, false), (41, true), (283, true), (329, true)] else
  bif i == 115 then [(42, false), (44, false), (314, true), (38, false), (39, false), (50, false), (34, false)] else
  bif i == 116 then [(29, true), (207, true), (28, true), (36, true)] else
  bif i == 117 then [(220, true), (167, false), (39, false), (200, false), (26, true), (29, false), (27, false), (30, false), (206, false), (28, true), (34, false)] else
  bif i == 118 then [(137, true), (32, false), (21, false), (17, true), (24, false)] else
  bif i == 119 then [(98, true), (7, true), (5, true), (3, true)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 120 then [(138, true), (3, true), (7, true), (16, false), (5, true), (21, false)] else
  bif i == 121 then [(126, true), (14, true), (11, true), (25, false), (21, false)] else
  bif i == 122 then [(48, true), (45, false), (282, true), (296, true), (271, false), (38, true), (43, false)] else
  bif i == 123 then [(37, true), (282, true), (44, true), (38, true)] else
  bif i == 124 then [(46, true), (409, true), (315, true), (305, true), (304, true), (52, true), (43, false)] else
  bif i == 125 then [(410, true), (347, false), (62, true), (50, false), (56, false), (55, false)] else
  bif i == 126 then [(396, true), (63, false), (64, false), (60, false), (357, true), (50, false), (56, false), (55, false)] else
  bif i == 127 then [(398, true), (375, false), (51, false), (65, true), (386, false), (61, false), (56, false)] else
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
  bif i == 128 then [(137, true), (30, false), (17, true), (45, false), (60, false)] else
  bif i == 129 then [(46, true), (47, true), (56, false), (316, true), (53, false), (48, true), (304, false)] else
  bif i == 130 then [(163, false), (197, false), (27, true), (28, false), (220, true), (38, false)] else
  bif i == 131 then [(19, false), (128, true), (24, false), (16, true), (29, false), (15, true), (17, true)] else
  bif i == 132 then [(172, true), (32, false), (26, false), (29, false)] else
  bif i == 133 then [(140, true), (7, true), (10, true), (122, false), (18, false), (24, false)] else
  bif i == 134 then [(19, true), (29, false), (32, false), (173, true), (26, false)] else
  bif i == 135 then [(297, false), (308, false), (282, false), (436, true)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 136 then [(48, false), (409, true), (50, false), (305, true), (304, true), (43, false)] else
  bif i == 137 then [(364, true), (354, false), (58, true), (304, true)] else
  bif i == 138 then [(354, false), (49, false), (58, true), (48, false), (50, false), (410, true), (304, true), (271, true)] else
  bif i == 139 then [(60, false), (48, false), (50, false), (45, false), (396, true), (304, true)] else
  bif i == 140 then [(346, false), (61, true), (60, true), (50, false), (396, true), (410, true), (58, true), (54, false)] else
  bif i == 141 then [(346, true), (343, false), (304, true)] else
  bif i == 142 then [(56, false), (365, true), (58, true), (60, true), (50, false), (396, true), (304, true)] else
  bif i == 143 then [(438, false), (197, false)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 144 then [(42, false), (408, true), (47, false), (49, false), (52, false), (35, false)] else
  bif i == 145 then [(207, false), (437, false)] else
  bif i == 146 then [(17, true), (139, true), (31, true), (173, true), (26, false), (437, false)] else
  bif i == 147 then [(409, true), (58, true), (65, true), (57, true), (50, false)] else
  bif i == 148 then [(396, true), (56, false), (357, true), (64, false), (65, true), (50, false)] else
  bif i == 149 then [(40, true), (47, false), (271, false), (44, false), (283, true), (39, true), (42, true), (35, false)] else
  bif i == 150 then [(36, true), (19, true), (31, false), (34, true), (437, false), (22, true), (29, true), (20, true), (33, false), (35, false)] else
  bif i == 151 then [(175, true), (167, false), (22, true), (20, true), (19, true), (24, true), (36, false), (31, false), (41, false)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 152 then [(297, true), (38, false), (44, false), (46, true), (49, true), (41, false)] else
  bif i == 153 then [(13, true), (127, true), (97, true), (18, false), (9, true), (12, false), (10, false), (17, false), (116, false)] else
  bif i == 154 then [(63, true), (343, false), (60, true), (409, true), (30, false), (17, false), (43, false)] else
  bif i == 155 then [(209, false), (96, false), (435, false), (19, true), (26, false)] else
  bif i == 156 then [(365, true), (60, true), (56, true), (57, true), (52, false), (59, true), (55, false)] else
  bif i == 157 then [(436, false), (136, false), (221, false), (208, false)] else
  bif i == 158 then [(54, false), (378, true), (53, false), (328, true), (58, false), (47, true), (271, false), (365, true), (55, false), (57, true), (60, true), (61, true), (50, false), (46, false)] else
  bif i == 159 then [(346, true), (65, false), (57, true), (62, false), (53, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 152 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 144 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 160 then [(210, false), (224, true), (26, true)] else
  bif i == 161 then [(5, true), (10, true), (14, true), (106, false), (138, true)] else
  bif i == 162 then [(127, true), (16, false), (10, true), (14, true), (106, false), (138, true)] else
  bif i == 163 then [(138, true), (127, false), (12, true), (15, false), (19, false), (20, false)] else
  bif i == 164 then [(45, true), (283, true), (41, true), (33, false), (36, false), (37, true), (23, false), (42, true), (28, false)] else
  bif i == 165 then [(68, true), (60, false), (59, false), (61, false), (397, true), (357, true), (63, false), (54, false)] else
  bif i == 166 then [(304, true), (409, true), (39, false), (45, false), (51, false)] else
  bif i == 167 then [(53, false), (68, false), (63, false), (57, true), (58, false), (56, false), (54, false), (409, true), (51, false)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 168 then [(73, true), (363, true), (64, false), (59, false), (63, false), (397, true), (345, false), (58, false), (54, false)] else
  bif i == 169 then [(69, false), (390, true), (73, false), (64, false), (59, false), (54, false)] else
  bif i == 170 then [(386, false), (61, false), (56, false), (51, false), (69, true), (390, true), (379, true), (64, false), (58, false)] else
  bif i == 171 then [(57, true), (409, true), (353, true), (51, false), (46, false), (54, false)] else
  bif i == 172 then [(66, true), (73, false), (59, false), (397, true), (65, true), (64, false), (54, false)] else
  bif i == 173 then [(43, false), (201, true), (35, true), (50, false), (37, false), (57, false), (64, false), (46, false), (40, false)] else
  bif i == 174 then [(60, false), (45, false), (69, true), (380, true), (67, true), (55, false), (50, false), (62, false), (64, false)] else
  bif i == 175 then [(283, true), (275, false), (40, true), (54, false), (47, false), (37, true), (46, false), (50, false)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 176 then [(357, true), (63, true), (66, false), (68, false), (64, false)] else
  bif i == 177 then [(386, true), (71, false), (70, false)] else
  bif i == 178 then [(304, true), (61, false), (54, false), (347, true), (308, true), (57, false), (49, false)] else
  bif i == 179 then [(25, false), (30, false), (35, false), (27, false), (174, true), (40, false), (18, true), (28, false)] else
  bif i == 180 then [(164, true), (30, false), (32, false), (25, true), (28, false)] else
  bif i == 181 then [(308, true), (409, true), (52, true), (58, false), (48, false)] else
  bif i == 182 then [(305, true), (40, false), (409, true), (49, false), (50, false), (54, true), (51, false), (48, false)] else
  bif i == 183 then [(56, false), (53, false), (408, true), (40, false), (50, false), (51, false), (48, false)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 184 then [(53, false), (408, true), (40, false), (50, false), (51, false), (48, false)] else
  bif i == 185 then [(62, true), (69, false), (357, true), (57, false), (408, true)] else
  bif i == 186 then [(68, true), (343, false), (409, true), (63, false), (378, true)] else
  bif i == 187 then [(136, true), (31, false), (176, true), (222, true)] else
  bif i == 188 then [(175, true), (25, true), (26, true), (22, true), (38, false), (24, true), (28, false), (33, false)] else
  bif i == 189 then [(25, true), (26, true), (22, true), (38, false), (176, true), (35, false), (24, true), (28, false), (27, false), (33, false), (31, false), (437, false)] else
  bif i == 190 then [(18, true), (137, true), (20, true), (157, true), (38, false), (49, false), (28, false), (27, false)] else
  bif i == 191 then [(164, false), (33, false), (31, false), (153, false), (175, true), (25, false), (38, false), (28, false)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 192 then [(24, false), (10, false), (16, false), (12, false), (116, true), (11, false), (222, true), (96, true)] else
  bif i == 193 then [(221, false), (12, false), (11, false), (176, true), (125, false), (116, true), (437, false)] else
  bif i == 194 then [(20, true), (21, true), (97, true), (19, true), (13, false), (175, true), (163, false), (12, false), (17, false)] else
  bif i == 195 then [(22, true), (164, false), (26, false), (137, true), (175, true), (106, true), (116, true)] else
  bif i == 196 then [(13, false), (23, false), (21, true), (157, true), (137, true), (11, false), (116, true)] else
  bif i == 197 then [(23, false), (21, true), (116, true), (157, true), (137, true), (11, false)] else
  bif i == 198 then [(164, false), (26, false), (137, true), (175, true), (106, true), (116, true)] else
  bif i == 199 then [(14, true), (19, false), (13, true), (6, false), (23, false), (137, true), (15, false)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 200 then [(21, true), (18, true), (19, true), (20, true), (209, false), (163, false)] else
  bif i == 201 then [(18, true), (19, true), (20, true), (137, true), (209, false), (26, false), (163, false), (12, false), (6, false), (116, true)] else
  bif i == 202 then [(20, true), (12, false), (19, true), (13, false), (137, true), (209, false), (26, false), (34, false), (163, false), (6, false), (23, false), (116, true)] else
  bif i == 203 then [(12, false), (19, true), (13, false), (137, true), (209, false), (26, false), (34, false), (163, false), (6, false), (23, false), (116, true)] else
  bif i == 204 then [(19, true), (13, false), (137, true), (209, false), (26, false), (34, false), (163, false), (6, false), (23, false), (116, true)] else
  bif i == 205 then [(282, true), (276, false), (31, false), (42, true), (25, false), (45, true), (19, false)] else
  bif i == 206 then [(305, false), (309, true), (48, false), (49, false), (50, false)] else
  bif i == 207 then [(54, false), (53, false), (292, true), (46, false), (58, true), (49, false), (56, true), (50, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 208 then [(58, false), (52, false), (55, false), (48, false), (46, false), (53, false), (409, true), (51, false), (56, false), (40, false), (50, false)] else
  bif i == 209 then [(49, true), (56, false), (40, false), (50, false), (47, true), (282, false), (435, true)] else
  bif i == 210 then [(308, true), (304, false), (46, false), (48, false), (49, false), (50, false)] else
  bif i == 211 then [(53, false), (58, true), (51, false), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false), (282, false), (435, true)] else
  bif i == 212 then [(396, false), (57, false), (53, true), (58, true), (51, false), (409, true), (46, false), (48, false), (49, false), (50, false), (282, false), (435, true)] else
  bif i == 213 then [(57, false), (53, true), (58, true), (51, false), (52, true), (409, true), (46, false), (48, false), (49, false), (56, false), (50, false), (282, false), (435, true)] else
  bif i == 214 then [(58, true), (304, false), (52, true), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false), (282, false), (435, true)] else
  bif i == 215 then [(57, true), (53, true), (304, false), (52, true), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 216 then [(309, true), (57, false), (53, true), (58, false), (51, false), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false)] else
  bif i == 217 then [(53, true), (304, false), (52, true), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false), (282, false), (435, true)] else
  bif i == 218 then [(304, false), (52, true), (409, true), (46, false), (48, false), (49, false), (56, false), (40, false), (50, false), (282, false), (435, true)] else
  bif i == 219 then [(52, true), (409, true), (46, false), (48, false), (56, false), (40, false), (50, false), (47, true), (282, false), (435, true)] else
  bif i == 220 then [(58, false), (53, false), (51, true), (54, true), (52, false), (46, false), (49, false), (40, false), (282, false), (435, true)] else
  bif i == 221 then [(409, true), (46, false), (48, false), (56, false), (40, false), (50, false), (47, true), (282, false), (435, true)] else
  bif i == 222 then [(354, false), (358, true), (58, true), (304, true), (46, false), (48, false), (50, false), (410, true)] else
  bif i == 223 then [(64, true), (354, true), (58, true), (304, true), (51, false), (296, true), (46, false), (48, false), (50, false), (47, true), (410, true)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 216 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 208 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 224 then [(264, true), (271, true), (41, false), (40, true)] else
  bif i == 225 then [(209, true), (34, true), (32, true), (184, false), (36, true), (31, false), (33, true), (39, false), (43, false)] else
  bif i == 226 then [(64, false), (396, true), (54, false), (34, false), (44, false)] else
  bif i == 227 then [(293, false), (47, true), (41, true), (263, false), (328, true)] else
  bif i == 228 then [(137, true), (20, false), (156, true), (15, true), (23, false), (17, false)] else
  bif i == 229 then [(14, false), (16, false), (9, true), (110, true), (18, false), (20, false), (23, false), (17, false)] else
  bif i == 230 then [(106, false), (14, true), (9, true), (18, false), (23, false), (116, false), (138, true)] else
  bif i == 231 then [(77, false), (11, false), (12, false), (16, false), (97, true), (21, false)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 232 then [(16, false), (9, true), (18, false), (21, false), (20, false), (23, false), (116, false), (138, true), (17, false)] else
  bif i == 233 then [(11, false), (106, false), (10, false), (77, true), (117, false), (138, true)] else
  bif i == 234 then [(10, true), (77, true), (3, false), (0, false), (117, false), (138, true)] else
  bif i == 235 then [(109, false), (11, true), (117, false), (138, true)] else
  bif i == 236 then [(173, true), (19, true), (8, false), (3, false), (13, false)] else
  bif i == 237 then [(16, false), (110, true), (4, false), (11, true), (0, false), (8, false), (7, false), (13, false)] else
  bif i == 238 then [(42, true), (276, true), (41, true), (35, false), (40, true), (31, false), (38, true), (283, true), (27, false)] else
  bif i == 239 then [(39, false), (45, false), (42, false), (46, true), (282, false), (435, true), (36, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 240 then [(48, true), (296, false), (52, false), (42, false), (46, true), (282, false), (435, true)] else
  bif i == 241 then [(296, false), (52, false), (37, false), (45, false), (42, false), (46, true), (282, false), (272, true), (435, true)] else
  bif i == 242 then [(52, false), (37, false), (44, false), (45, false), (43, false), (42, false), (46, true), (282, false), (272, true), (435, true), (31, false)] else
  bif i == 243 then [(37, false), (44, false), (31, false), (45, false), (43, false), (42, false), (46, true), (282, false), (272, true), (435, true)] else
  bif i == 244 then [(265, false), (38, true), (435, true), (40, true), (41, true), (36, false), (31, false)] else
  bif i == 245 then [(164, false), (168, true), (174, true), (16, false), (20, false), (14, false)] else
  bif i == 246 then [(29, true), (206, true), (9, false), (15, false), (21, false)] else
  bif i == 247 then [(66, true), (410, true), (62, true), (67, true), (53, false), (55, false), (48, false), (61, true), (51, false)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 248 then [(219, true), (184, false), (33, true), (27, true), (26, true), (36, false)] else
  bif i == 249 then [(206, true), (33, true), (27, true)] else
  bif i == 250 then [(305, false), (315, true), (31, false), (41, false), (36, false)] else
  bif i == 251 then [(55, true), (296, true), (45, false), (305, true), (51, false), (409, true), (48, false), (41, false)] else
  bif i == 252 then [(63, true), (343, false), (55, false), (50, false), (46, false), (45, false), (51, false), (409, true), (41, false)] else
  bif i == 253 then [(353, false), (63, false), (53, false), (57, false), (55, false), (46, false), (45, false), (51, false), (409, true), (41, false)] else
  bif i == 254 then [(57, false), (296, true), (45, false), (305, true), (51, false), (409, true), (48, false), (41, false)] else
  bif i == 255 then [(296, true), (45, false), (305, true), (51, false), (409, true), (48, false), (41, false)] else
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
  bif i == 256 then [(57, true), (363, true), (345, false), (305, true), (46, false), (51, false), (409, true), (41, false)] else
  bif i == 257 then [(54, true), (363, true), (55, false), (305, true), (46, false), (51, false), (41, false)] else
  bif i == 258 then [(363, true), (63, false), (55, false), (305, true), (46, false), (51, false), (409, true), (41, false)] else
  bif i == 259 then [(346, true), (61, false), (57, false), (56, true), (54, false), (396, true), (358, true), (55, false)] else
  bif i == 260 then [(61, false), (57, false), (56, true), (54, false), (396, true), (55, false), (46, false), (51, false), (409, true)] else
  bif i == 261 then [(56, true), (54, false), (396, true), (55, false), (305, true), (46, false), (51, false), (409, true)] else
  bif i == 262 then [(54, false), (396, true), (55, false), (305, true), (46, false), (51, false), (409, true), (41, false)] else
  bif i == 263 then [(62, false), (63, false), (59, false), (56, false), (53, false), (396, true), (55, false)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 264 then [(63, false), (59, false), (61, true), (56, false), (53, false), (396, true), (55, false), (409, true)] else
  bif i == 265 then [(59, false), (61, true), (56, false), (53, false), (396, true), (55, false), (409, true)] else
  bif i == 266 then [(61, true), (358, true), (364, true), (63, true), (59, true), (56, false)] else
  bif i == 267 then [(64, false), (58, false), (57, false), (61, false), (55, false), (53, false), (378, true)] else
  bif i == 268 then [(35, true), (42, false), (197, true), (38, false), (40, false)] else
  bif i == 269 then [(33, true), (35, true), (40, false), (38, false), (201, true)] else
  bif i == 270 then [(197, false), (43, false), (38, false), (23, false), (207, true)] else
  bif i == 271 then [(282, true), (33, false), (28, false), (23, false), (44, true), (37, true)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 272 then [(175, true), (167, false), (19, true), (25, true), (21, true), (23, true)] else
  bif i == 273 then [(281, true), (47, false), (37, true), (41, false)] else
  bif i == 274 then [(206, true), (31, true), (47, false), (41, false), (53, false)] else
  bif i == 275 then [(31, true), (27, true), (207, true), (47, false), (41, false), (53, false)] else
  bif i == 276 then [(208, true), (36, true), (29, true), (35, true), (27, true)] else
  bif i == 277 then [(208, false), (163, false), (221, false), (176, true), (436, false)] else
  bif i == 278 then [(208, true), (197, false), (23, false), (38, false), (27, true), (43, false)] else
  bif i == 279 then [(33, true), (27, true), (196, false), (207, true)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 280 then [(136, true), (188, true), (176, true), (222, true)] else
  bif i == 281 then [(164, false), (22, true), (175, true), (438, false), (23, true)] else
  bif i == 282 then [(137, true), (15, true), (156, true), (31, false), (36, false), (26, false)] else
  bif i == 283 then [(15, true), (156, true), (168, false), (31, false), (36, false), (26, false), (138, true), (438, false)] else
  bif i == 284 then [(168, false), (21, true), (175, true), (438, false)] else
  bif i == 285 then [(156, true), (22, false), (21, true), (24, false), (25, false), (29, false), (30, false), (34, false), (35, false), (138, true)] else
  bif i == 286 then [(25, true), (28, false), (30, false), (168, true), (23, true)] else
  bif i == 287 then [(36, false), (39, false), (282, true), (33, false), (44, true), (41, true)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 272 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 288 then [(25, true), (188, true), (34, false), (39, false), (168, true), (21, true), (175, true), (23, true)] else
  bif i == 289 then [(38, true), (282, true), (44, true), (69, false), (61, false), (53, false)] else
  bif i == 290 then [(163, false), (11, true), (206, false), (156, false), (168, true), (437, false), (23, true)] else
  bif i == 291 then [(137, true), (11, false), (21, false), (22, false), (26, false)] else
  bif i == 292 then [(30, true), (188, true), (25, false), (26, false)] else
  bif i == 293 then [(87, false), (272, true), (97, true), (15, false), (11, false), (33, false), (35, false), (25, false), (22, false)] else
  bif i == 294 then [(15, true), (128, true), (16, true), (9, true), (17, true)] else
  bif i == 295 then [(298, false), (308, false), (318, true), (282, false), (437, true)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 296 then [(409, true), (52, false), (308, true), (41, false), (57, true), (48, false), (53, false), (54, false), (51, false), (46, false)] else
  bif i == 297 then [(30, true), (207, true), (29, true), (41, false), (51, false), (46, false)] else
  bif i == 298 then [(31, false), (200, true), (41, false), (51, false), (46, false)] else
  bif i == 299 then [(357, true), (59, false), (44, false), (53, false), (34, false), (35, false), (397, true), (61, true), (56, false), (54, false)] else
  bif i == 300 then [(65, true), (66, false), (63, false), (396, true), (60, false)] else
  bif i == 301 then [(364, false), (59, false), (61, true), (56, false), (346, false), (57, true), (54, false), (410, true)] else
  bif i == 302 then [(357, true), (378, true), (65, false), (56, false), (61, true), (59, false)] else
  bif i == 303 then [(221, false), (176, true), (437, false)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 304 then [(163, false), (19, true), (20, true), (23, true), (12, false), (206, false), (437, false)] else
  bif i == 305 then [(21, true), (20, true), (163, false), (19, false), (23, true), (206, false), (437, false)] else
  bif i == 306 then [(137, true), (18, false), (22, false), (21, false), (157, true), (12, false)] else
  bif i == 307 then [(26, true), (17, true), (164, true), (18, false), (22, false), (21, false), (138, true), (19, false), (12, false)] else
  bif i == 308 then [(31, true), (30, true), (26, false), (17, true), (164, true), (18, false), (21, false), (138, true), (19, false), (34, false), (12, false), (189, true)] else
  bif i == 309 then [(24, false), (31, false), (26, false), (17, true), (18, false), (138, true), (21, false), (19, false), (12, false)] else
  bif i == 310 then [(34, false), (17, true), (164, true), (18, false), (22, false), (138, true), (21, false), (139, true), (19, false), (12, false), (207, true)] else
  bif i == 311 then [(25, false), (30, true), (196, false), (26, false), (17, true), (18, false), (22, false), (138, true), (19, false), (12, false), (207, true)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 312 then [(30, true), (196, false), (17, true), (164, true), (18, false), (22, false), (138, true), (21, false), (19, false), (12, false), (207, true)] else
  bif i == 313 then [(17, false), (109, true), (127, true), (97, true), (9, true), (15, false), (22, false), (116, false), (19, false), (12, false)] else
  bif i == 314 then [(137, true), (96, false), (12, false), (21, false), (157, true), (116, false), (18, false)] else
  bif i == 315 then [(126, true), (17, true), (7, false), (13, false)] else
  bif i == 316 then [(1, true), (10, true), (117, false), (80, true), (138, true)] else
  bif i == 317 then [(127, true), (10, true), (117, false), (16, false), (155, true)] else
  bif i == 318 then [(15, true), (138, true), (155, true), (7, false), (13, false)] else
  bif i == 319 then [(10, true), (106, false), (117, false), (15, false), (138, true), (155, true), (108, false)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 304 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 288 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 320 then [(117, false), (138, true), (155, true), (7, false), (13, false)] else
  bif i == 321 then [(14, false), (10, true), (16, false), (15, false), (138, true), (116, false), (7, false), (13, false)] else
  bif i == 322 then [(138, true), (155, true), (7, false), (13, false)] else
  bif i == 323 then [(44, true), (38, true), (283, true), (37, true), (45, true)] else
  bif i == 324 then [(56, true), (435, true), (52, true), (53, true), (48, false), (50, false), (46, false), (282, false), (41, false)] else
  bif i == 325 then [(45, true), (38, true), (39, true), (34, false), (283, true), (44, true), (46, false)] else
  bif i == 326 then [(265, true), (43, false), (38, true), (39, true), (34, false), (46, false)] else
  bif i == 327 then [(36, false), (42, false), (39, false), (33, false), (185, true), (26, false), (21, false), (41, false)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 328 then [(42, true), (40, true), (38, true), (283, true), (44, true), (271, false), (47, false), (41, false)] else
  bif i == 329 then [(24, false), (32, false), (31, true), (33, false), (36, false), (40, false), (189, true)] else
  bif i == 330 then [(31, true), (24, false), (33, false), (36, false), (40, false), (34, true), (207, true)] else
  bif i == 331 then [(54, false), (357, false), (64, false), (409, true), (46, false), (50, false), (42, false)] else
  bif i == 332 then [(61, true), (60, true), (58, true), (53, false), (364, true), (50, false)] else
  bif i == 333 then [(64, false), (386, false), (57, false), (63, false), (62, false), (43, false), (61, false), (397, true), (50, false)] else
  bif i == 334 then [(346, true), (62, false), (58, true), (53, false), (50, false)] else
  bif i == 335 then [(330, true), (43, true), (45, true), (49, true), (310, false)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 328 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 336 then [(65, false), (409, true), (57, false), (59, false), (56, true), (53, false), (61, false)] else
  bif i == 337 then [(208, false), (19, true), (26, false), (221, true), (436, false)] else
  bif i == 338 then [(174, true), (20, true), (30, false), (27, false), (19, true), (26, true), (33, false)] else
  bif i == 339 then [(17, true), (21, false), (137, true), (27, false), (33, false)] else
  bif i == 340 then [(97, true), (7, true), (21, false), (137, true)] else
  bif i == 341 then [(63, true), (60, true), (64, true), (409, true), (52, false)] else
  bif i == 342 then [(54, false), (47, false), (315, true), (52, false), (63, true), (50, false), (51, false), (409, true)] else
  bif i == 343 then [(58, false), (54, false), (52, false), (353, false), (50, false), (409, true)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 344 then [(357, false), (62, false), (59, false), (343, false), (52, false), (409, true), (45, false)] else
  bif i == 345 then [(54, false), (52, false), (63, true), (50, false), (51, false), (409, true), (45, false)] else
  bif i == 346 then [(43, true), (33, false), (36, false), (41, true), (276, true), (282, true), (45, false)] else
  bif i == 347 then [(64, true), (61, false), (378, true), (357, true), (52, false), (44, false), (36, false)] else
  bif i == 348 then [(436, true), (330, false), (298, false), (281, false), (407, false)] else
  bif i == 349 then [(437, false), (221, false), (164, false)] else
  bif i == 350 then [(308, true), (52, true), (49, false), (57, false)] else
  bif i == 351 then [(309, true), (52, true), (54, true), (57, false), (49, false)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 344 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 352 then [(58, false), (60, false), (51, false), (62, false), (64, false), (396, true), (44, false)] else
  bif i == 353 then [(60, false), (51, false), (53, false), (62, false), (64, false), (346, true), (396, true), (44, false)] else
  bif i == 354 then [(21, true), (174, true), (23, true), (18, true), (28, false)] else
  bif i == 355 then [(26, true), (174, true), (21, false), (23, true), (16, false), (18, true), (28, false)] else
  bif i == 356 then [(9, true), (20, false), (15, false), (13, true), (17, false), (138, true), (12, true)] else
  bif i == 357 then [(163, true), (19, false), (20, false), (206, true), (14, false), (28, false)] else
  bif i == 358 then [(357, false), (64, false), (54, false), (58, true), (410, true), (57, true)] else
  bif i == 359 then [(396, true), (56, false), (50, false), (304, true), (58, true), (365, true), (48, false), (46, false)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 360 then [(201, true), (197, false), (184, true), (29, false)] else
  bif i == 361 then [(65, true), (52, false), (379, true), (66, true), (63, false), (56, false), (48, false), (409, true), (53, false), (62, false)] else
  bif i == 362 then [(65, false), (346, true), (375, true), (61, false), (67, false), (63, false), (56, false), (48, false), (53, false), (62, false)] else
  bif i == 363 then [(54, false), (64, false), (397, true), (59, false), (69, false), (65, true), (66, true), (63, false)] else
  bif i == 364 then [(74, true), (390, true), (64, false), (397, true), (69, false), (63, false)] else
  bif i == 365 then [(208, false), (136, false), (173, false), (436, false)] else
  bif i == 366 then [(19, true), (116, false), (20, true), (207, false), (21, true), (163, false), (436, false)] else
  bif i == 367 then [(137, true), (15, true), (26, false), (20, true), (29, false), (175, true), (176, true), (21, true), (163, false)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 360 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 368 then [(197, false), (17, false), (22, false), (33, true), (37, false), (208, true)] else
  bif i == 369 then [(197, false), (24, false), (26, false), (33, true), (208, true), (29, true)] else
  bif i == 370 then [(164, false), (15, true), (156, false), (207, false), (436, false)] else
  bif i == 371 then [(17, true), (32, false), (36, false), (46, false), (15, true), (138, true), (24, false), (26, false)] else
  bif i == 372 then [(156, true), (29, false), (23, false), (21, true), (138, true), (15, true), (24, false), (26, false)] else
  bif i == 373 then [(38, false), (44, true), (39, true), (283, true), (31, false), (196, true), (17, false), (24, false)] else
  bif i == 374 then [(96, true), (109, true), (16, false), (13, false), (19, false)] else
  bif i == 375 then [(29, true), (36, false), (24, false), (206, true)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 376 then [(109, false), (139, true), (116, false), (16, false), (5, true), (120, false), (14, true), (19, false), (10, false)] else
  bif i == 377 then [(200, true), (188, true), (31, false), (18, false), (13, false), (196, false), (23, false), (34, false)] else
  bif i == 378 then [(10, true), (14, true), (126, true)] else
  bif i == 379 then [(47, true), (46, true), (45, false), (43, false), (41, false), (282, false), (435, true)] else
  bif i == 380 then [(46, true), (44, false), (45, false), (43, false), (41, false), (272, true), (282, false), (435, true)] else
  bif i == 381 then [(48, false), (293, true), (409, true), (308, true), (52, false), (46, false), (44, false), (45, false), (43, false), (41, false)] else
  bif i == 382 then [(52, false), (46, false), (41, false), (271, true), (282, false), (435, true)] else
  bif i == 383 then [(296, false), (46, false), (271, true), (41, false), (282, false), (435, true)] else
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
  bif i == 384 then [(51, false), (409, true), (46, false), (271, true), (41, false), (282, false), (435, true)] else
  bif i == 385 then [(409, true), (46, false), (271, true), (41, false), (282, false), (435, true)] else
  bif i == 386 then [(56, false), (57, true), (51, false), (304, true), (296, true), (46, false), (271, true), (41, false), (410, true), (435, true)] else
  bif i == 387 then [(46, false), (271, true), (41, false), (282, false), (435, true)] else
  bif i == 388 then [(271, true), (41, false), (282, false), (435, true)] else
  bif i == 389 then [(54, false), (51, false), (49, true), (293, true), (409, true), (52, false), (45, false)] else
  bif i == 390 then [(57, true), (56, false), (54, true), (55, false), (51, false), (47, false), (50, false), (48, false), (409, true), (305, true), (52, false)] else
  bif i == 391 then [(49, true), (409, true), (52, false), (308, true), (315, true), (46, true), (45, false), (41, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 392 then [(51, false), (49, false), (409, true), (305, true), (297, true), (52, false), (308, true), (46, true), (45, false)] else
  bif i == 393 then [(296, false), (46, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 394 then [(308, true), (52, false), (49, false), (48, false), (50, false), (51, true), (47, false), (45, false), (41, false), (410, true), (283, true)] else
  bif i == 395 then [(53, false), (57, true), (409, true), (52, false), (49, false), (48, false), (50, false), (47, false), (46, true), (282, false), (435, true)] else
  bif i == 396 then [(57, true), (409, true), (52, false), (50, false), (296, true), (46, true), (282, false), (435, true)] else
  bif i == 397 then [(52, false), (46, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 398 then [(46, true), (45, false), (435, true), (41, false), (282, false)] else
  bif i == 399 then [(47, false), (56, false), (53, false), (57, true), (52, true), (49, false), (50, false), (46, false), (45, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 400 then [(364, true), (314, true), (48, false), (47, true), (53, false), (57, true), (52, true), (50, false), (46, false), (45, false), (41, false), (410, true)] else
  bif i == 401 then [(328, true), (54, false), (48, false), (47, true), (56, false), (53, false), (57, true), (52, true), (50, false), (46, false), (45, false), (271, false), (41, false), (410, true), (282, false)] else
  bif i == 402 then [(54, false), (56, false), (53, false), (57, true), (52, true), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 403 then [(56, false), (53, false), (57, true), (52, true), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 404 then [(53, false), (57, true), (52, true), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 405 then [(57, true), (52, true), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 406 then [(54, false), (53, true), (57, false), (52, true), (49, false), (296, true), (46, false), (41, false), (282, false), (435, true)] else
  bif i == 407 then [(52, true), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 408 then [(54, true), (57, false), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 409 then [(346, true), (51, false), (55, false), (58, true), (47, false), (54, false), (57, false), (52, false), (46, false), (45, false), (41, false), (410, true)] else
  bif i == 410 then [(63, true), (346, false), (51, false), (55, false), (58, true), (308, true), (54, false), (57, false), (52, false), (49, false), (296, true), (46, false), (45, false), (410, true)] else
  bif i == 411 then [(57, false), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 412 then [(59, true), (65, true), (60, false), (51, false), (56, false), (55, false), (58, true), (57, true), (49, false), (50, false), (46, false), (41, false), (410, true)] else
  bif i == 413 then [(54, false), (49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 414 then [(51, false), (309, true), (54, true), (57, true), (52, false), (49, false), (296, true), (46, false), (45, false), (282, false), (435, true)] else
  bif i == 415 then [(58, true), (54, true), (57, true), (52, false), (49, false), (296, true), (46, false), (45, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 400 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 416 then [(49, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 417 then [(305, true), (409, true), (57, true), (54, true), (47, false), (50, false), (46, false)] else
  bif i == 418 then [(408, true), (345, false), (54, true), (52, false), (47, false), (48, false), (46, false), (45, false), (41, false), (310, true)] else
  bif i == 419 then [(346, true), (55, false), (309, true), (57, true), (52, false), (47, false), (48, false), (50, false), (46, false), (41, false), (282, false), (435, true)] else
  bif i == 420 then [(56, false), (58, false), (308, true), (396, true), (347, true), (346, false), (57, true), (52, false), (48, false), (50, false), (46, false), (41, false), (410, true)] else
  bif i == 421 then [(357, false), (346, false), (55, false), (57, true), (52, false), (47, false), (48, false), (50, false), (46, false), (41, false), (282, false), (435, true)] else
  bif i == 422 then [(58, false), (53, false), (378, true), (357, true), (55, false), (52, false), (48, false)] else
  bif i == 423 then [(51, false), (55, false), (57, true), (52, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 424 then [(51, true), (309, true), (57, true), (54, true), (47, false), (50, false), (46, false), (282, false), (435, true)] else
  bif i == 425 then [(57, true), (52, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 426 then [(56, false), (51, false), (53, false), (409, true), (57, false), (52, false), (47, false), (48, false), (50, false), (46, false), (45, false), (41, false)] else
  bif i == 427 then [(396, true), (65, true), (354, true), (58, false), (53, false), (57, false), (52, false)] else
  bif i == 428 then [(55, true), (52, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 429 then [(56, false), (374, false), (409, true), (51, false), (55, false), (52, false), (48, false), (50, false), (46, false), (45, false), (41, false)] else
  bif i == 430 then [(409, true), (51, false), (55, false), (57, false), (52, false), (47, false), (48, false), (50, false), (46, false), (45, false), (41, false)] else
  bif i == 431 then [(357, true), (58, false), (69, true), (379, true), (55, false), (57, false), (52, false), (47, false), (50, false), (45, false)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 424 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 432 then [(58, false), (69, true), (346, false), (379, true), (53, false), (51, false), (55, false), (57, false), (52, false), (47, false), (50, false), (45, false), (410, true)] else
  bif i == 433 then [(69, true), (56, true), (379, true), (53, false), (51, false), (55, false), (57, false), (52, false), (47, false), (48, false), (50, false), (46, false), (45, false), (41, false), (410, true)] else
  bif i == 434 then [(56, true), (379, true), (53, false), (51, false), (55, false), (57, false), (52, false), (47, false), (48, false), (50, false), (46, false), (45, false), (41, false), (410, true)] else
  bif i == 435 then [(69, false), (61, true), (56, false), (51, false), (359, true), (55, false), (57, false), (52, false), (48, false), (45, false), (41, false)] else
  bif i == 436 then [(63, true), (62, true), (61, true), (56, false), (359, true), (52, false), (48, false)] else
  bif i == 437 then [(354, false), (374, false), (61, true), (51, false), (55, false), (50, false), (46, false), (45, false), (41, false), (410, true)] else
  bif i == 438 then [(62, true), (354, true), (69, true), (61, true), (56, false), (343, false), (51, false), (345, false), (52, false), (48, false), (46, false), (41, false), (410, true)] else
  bif i == 439 then [(51, false), (52, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 440 then [(60, true), (58, false), (409, true), (55, false), (57, false), (52, false), (47, false)] else
  bif i == 441 then [(62, false), (375, true), (55, false), (57, false), (52, false), (47, false), (48, false), (41, false)] else
  bif i == 442 then [(52, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 443 then [(396, true), (53, false), (60, false), (65, true), (46, false)] else
  bif i == 444 then [(63, true), (67, false), (364, true), (53, false), (62, true), (55, false)] else
  bif i == 445 then [(53, true), (57, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 446 then [(397, false), (353, false), (362, false), (46, false), (41, false), (282, false), (435, true)] else
  bif i == 447 then [(304, false), (305, true), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 440 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 416 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 448 then [(57, false), (55, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 449 then [(308, true), (57, true), (55, false), (52, true), (47, false), (48, false), (50, false), (46, false), (45, false), (410, true)] else
  bif i == 450 then [(304, true), (409, true), (57, true), (55, false), (47, false), (48, false), (50, false), (46, false)] else
  bif i == 451 then [(55, false), (296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 452 then [(296, true), (45, false), (41, false), (282, false), (435, true)] else
  bif i == 453 then [(55, true), (57, false), (304, false), (297, true), (308, true), (45, false), (41, false)] else
  bif i == 454 then [(57, false), (304, false), (409, true), (297, true), (308, true), (46, false), (45, false), (41, false)] else
  bif i == 455 then [(304, false), (409, true), (297, true), (308, true), (46, false), (45, false), (41, false)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 456 then [(57, true), (58, false), (54, false), (53, false), (409, true), (308, true), (46, false), (41, false)] else
  bif i == 457 then [(409, true), (297, true), (41, false), (308, true), (46, false), (45, false)] else
  bif i == 458 then [(45, false), (41, false), (435, true), (282, false)] else
  bif i == 459 then [(304, true), (409, true), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 460 then [(62, false), (47, false), (49, false), (58, false), (54, false), (53, false), (57, false), (61, true), (56, false), (51, false), (52, false), (409, true), (46, false), (305, true), (41, false)] else
  bif i == 461 then [(62, true), (58, false), (54, false), (53, false), (51, false), (409, true), (46, false), (41, false)] else
  bif i == 462 then [(49, false), (58, false), (54, false), (53, false), (57, false), (61, true), (56, false), (51, false), (52, false), (409, true), (46, false), (297, true), (305, true), (41, false)] else
  bif i == 463 then [(58, false), (54, false), (53, false), (57, false), (61, true), (56, false), (51, false), (52, false), (409, true), (46, false), (297, true), (305, true), (41, false)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 456 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 464 then [(54, false), (53, false), (57, false), (61, true), (56, false), (51, false), (52, false), (409, true), (46, false), (297, true), (305, true), (41, false)] else
  bif i == 465 then [(53, false), (57, false), (61, true), (56, false), (51, false), (52, false), (409, true), (46, false), (297, true), (305, true), (41, false)] else
  bif i == 466 then [(57, false), (61, true), (41, false), (56, false), (51, false), (52, false), (409, true), (46, false), (297, true), (305, true)] else
  bif i == 467 then [(409, true), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 468 then [(364, true), (61, true), (55, false), (57, true), (47, false), (51, false), (46, false), (41, false)] else
  bif i == 469 then [(56, false), (53, true), (57, true), (47, false), (51, false), (52, false), (293, true), (46, false), (308, true), (41, false), (410, true)] else
  bif i == 470 then [(53, true), (57, true), (304, false), (314, true), (46, false), (308, true), (41, false), (410, true)] else
  bif i == 471 then [(55, false), (56, true), (48, false), (53, false), (57, true), (51, false), (52, false), (296, true), (46, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 472 then [(59, false), (396, true), (58, false), (54, false), (346, false), (53, false), (47, false), (46, false), (41, false), (410, true)] else
  bif i == 473 then [(396, true), (54, false), (56, true), (48, false), (53, false), (57, true), (47, false), (52, false), (46, false), (41, false), (410, true)] else
  bif i == 474 then [(56, true), (53, false), (57, true), (51, false), (52, false), (314, true), (46, false), (305, true), (41, false), (282, false), (435, true)] else
  bif i == 475 then [(364, true), (60, true), (58, false), (54, false), (49, false), (61, true), (56, false), (48, false), (53, false), (57, true), (47, false), (51, false), (380, true), (46, false), (41, false), (410, true)] else
  bif i == 476 then [(58, false), (54, false), (49, false), (61, true), (56, false), (48, false), (53, false), (57, true), (47, false), (51, false), (52, false), (380, true), (46, false), (41, false), (410, true)] else
  bif i == 477 then [(54, false), (49, false), (410, true), (61, true), (56, false), (48, false), (53, false), (57, true), (47, false), (51, false), (52, false), (380, true), (46, false), (41, false)] else
  bif i == 478 then [(55, true), (61, true), (56, false), (53, false), (57, true), (51, false), (52, false), (314, true), (46, false), (305, true), (41, false), (410, true)] else
  bif i == 479 then [(57, true), (304, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 480 then [(346, false), (55, false), (357, false), (61, true), (56, false), (48, false), (57, false), (47, false), (52, false), (41, false), (410, true)] else
  bif i == 481 then [(55, false), (61, true), (56, false), (53, false), (57, false), (51, false), (52, false), (314, true), (46, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 482 then [(343, false), (58, false), (364, true), (67, true), (60, true), (48, false), (53, false), (57, false), (47, false), (51, false), (52, false), (46, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 483 then [(63, false), (59, false), (58, false), (42, true), (54, false), (50, true), (49, false), (56, false), (48, false), (53, false), (57, false), (47, false), (52, false), (296, true), (45, true), (41, false), (283, true)] else
  bif i == 484 then [(58, false), (62, false), (54, false), (50, true), (49, false), (55, true), (56, false), (48, false), (53, false), (57, false), (51, false), (52, false), (296, true), (328, true), (46, false), (45, true), (271, false), (41, false), (410, true), (283, true)] else
  bif i == 485 then [(62, false), (346, true), (54, false), (50, true), (49, false), (55, true), (56, false), (48, false), (53, false), (57, false), (51, false), (52, false), (296, true), (328, true), (46, false), (45, true), (271, false), (41, false), (410, true), (283, true)] else
  bif i == 486 then [(58, true), (62, true), (346, true), (60, true), (54, false), (61, true), (51, false), (46, false), (41, false), (410, true)] else
  bif i == 487 then [(396, true), (65, true), (59, false), (58, false), (62, true), (60, true), (54, false), (61, true), (53, false), (365, true)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 488 then [(59, false), (379, true), (62, true), (54, false), (49, false), (61, true), (56, false), (48, false), (53, false), (57, false), (47, false), (51, false), (52, false), (46, false), (41, false), (410, true)] else
  bif i == 489 then [(56, false), (53, false), (304, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 490 then [(346, false), (58, false), (62, true), (48, false), (53, false), (57, false), (51, false), (52, false), (296, true), (305, true), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 491 then [(68, true), (375, true), (65, true), (59, false), (49, false), (54, false), (56, true), (57, false), (47, false), (52, false), (410, true)] else
  bif i == 492 then [(58, false), (379, true), (62, true), (56, true), (53, false), (57, false), (51, false), (52, false), (314, true), (308, true), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 493 then [(54, false), (346, false), (58, true), (62, true), (48, false), (57, false), (51, false), (46, false), (410, true)] else
  bif i == 494 then [(62, true), (53, false), (304, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 495 then [(55, false), (58, true), (62, false), (48, false), (53, false), (57, false), (47, false), (51, false), (52, false), (46, false), (41, false), (410, true)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 496 then [(58, true), (62, false), (56, true), (53, false), (57, false), (51, false), (52, false), (314, true), (46, false), (305, true), (41, false), (410, true)] else
  bif i == 497 then [(54, false), (58, false), (62, false), (56, true), (53, false), (57, false), (51, false), (52, false), (314, true), (328, true), (46, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 498 then [(53, false), (304, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 499 then [(58, false), (54, false), (55, false), (52, false), (314, true), (46, false)] else
  bif i == 500 then [(56, true), (62, true), (49, false), (58, true), (54, false), (55, false), (57, false), (51, false), (52, false), (410, true)] else
  bif i == 501 then [(62, true), (44, false), (49, false), (58, true), (54, false), (55, false), (57, false), (51, false), (52, false), (46, false), (308, true), (41, false), (410, true)] else
  bif i == 502 then [(50, false), (54, false), (55, false), (57, false), (51, false), (52, false), (314, true), (46, false), (308, true), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 503 then [(304, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 504 then [(52, false), (46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 505 then [(57, false), (58, true), (48, false), (51, false), (55, false), (54, false), (53, false), (46, false), (41, false), (410, true)] else
  bif i == 506 then [(58, true), (47, false), (48, false), (50, false), (51, false), (304, true), (46, false), (41, false), (410, true)] else
  bif i == 507 then [(47, false), (48, false), (50, false), (51, false), (304, true), (46, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 508 then [(396, true), (58, false), (57, true), (47, true), (48, false), (50, false), (51, false), (304, true), (328, true), (46, false), (271, false), (41, false), (410, true)] else
  bif i == 509 then [(58, false), (57, true), (50, false), (51, false), (304, true), (328, true), (46, false), (41, false), (282, false), (435, true)] else
  bif i == 510 then [(46, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 511 then [(52, true), (46, true), (308, true), (282, false), (435, true)] else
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
  bif i == 512 then [(57, true), (58, false), (54, false), (409, true), (48, false), (51, false), (53, false), (52, false), (305, true)] else
  bif i == 513 then [(353, true), (57, false), (49, false), (54, false), (409, true), (47, false), (48, false), (53, false), (52, false), (45, true), (41, false), (283, true)] else
  bif i == 514 then [(64, false), (375, true), (343, true), (57, false), (49, false), (54, false), (409, true), (47, false), (48, false), (53, false), (52, false)] else
  bif i == 515 then [(54, false), (409, true), (47, false), (51, false), (53, false), (52, false), (293, true), (308, true), (45, true), (41, false), (283, true)] else
  bif i == 516 then [(51, false), (53, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 517 then [(343, false), (63, true), (61, true), (58, false), (50, false), (47, false), (48, false), (56, true), (304, true), (52, false), (410, true)] else
  bif i == 518 then [(57, false), (61, true), (58, false), (50, false), (47, false), (48, false), (56, true), (304, true), (53, false), (52, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 519 then [(63, true), (59, false), (346, false), (57, true), (61, true), (58, false), (54, false), (56, true), (410, true)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 520 then [(59, false), (60, false), (57, true), (61, true), (58, false), (50, false), (47, false), (48, false), (54, false), (56, true), (53, false), (45, true), (277, true), (41, false), (410, true)] else
  bif i == 521 then [(58, false), (49, false), (50, false), (47, false), (48, false), (56, true), (304, true), (53, false), (52, false), (45, true), (41, false), (410, true), (283, true)] else
  bif i == 522 then [(347, false), (43, false), (58, true), (49, false), (55, false), (54, false), (56, true), (52, false), (41, false), (410, true)] else
  bif i == 523 then [(48, false), (53, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 524 then [(53, false), (308, true), (41, false), (282, false), (435, true)] else
  bif i == 525 then [(308, true), (41, false), (282, false), (435, true)] else
  bif i == 526 then [(63, true), (57, false), (58, false), (54, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 527 then [(345, false), (375, false), (64, false), (374, false), (62, false), (63, false), (60, true), (409, true)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 528 then [(62, false), (57, false), (48, false), (49, false), (54, false), (47, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 529 then [(57, false), (48, false), (49, false), (54, false), (47, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 530 then [(54, false), (47, false), (46, false), (51, false), (52, false), (409, true), (293, true), (41, false)] else
  bif i == 531 then [(57, true), (55, false), (47, false), (46, false), (51, false), (52, false), (364, true), (41, false)] else
  bif i == 532 then [(56, true), (57, false), (55, false), (51, false), (52, false), (409, true), (296, true)] else
  bif i == 533 then [(343, true), (56, false), (57, false), (55, false)] else
  bif i == 534 then [(58, false), (56, false), (55, false), (47, false), (46, false), (51, false), (52, false), (409, true), (293, true), (41, false)] else
  bif i == 535 then [(55, false), (51, false), (52, false), (409, true), (296, true), (45, true), (41, false), (283, true)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 536 then [(58, true), (57, false), (48, false), (53, false), (47, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 537 then [(396, true), (60, true), (58, false), (57, false), (53, false), (47, false), (46, false), (51, false), (52, false), (364, true), (41, false)] else
  bif i == 538 then [(363, true), (379, true), (56, false), (58, false), (57, false), (48, false), (53, false), (47, false), (46, false), (51, false), (52, false), (41, false)] else
  bif i == 539 then [(56, false), (57, false), (48, false), (53, false), (47, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 540 then [(57, false), (48, false), (53, false), (47, false), (46, false), (51, false), (52, false), (409, true), (41, false)] else
  bif i == 541 then [(51, false), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 542 then [(408, true), (53, false), (46, false), (345, false), (52, false)] else
  bif i == 543 then [(53, false), (47, false), (46, false), (57, true), (54, true), (51, true), (52, false), (308, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 536 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 544 then [(47, false), (46, false), (57, true), (54, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 545 then [(46, false), (57, true), (54, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 546 then [(57, true), (54, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 547 then [(46, true), (54, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 548 then [(309, true), (49, false), (50, false), (46, false), (54, true), (51, true), (52, false), (409, true)] else
  bif i == 549 then [(49, false), (50, false), (46, false), (54, true), (51, true), (52, false), (308, false), (282, false), (435, true)] else
  bif i == 550 then [(408, true), (47, false), (48, false), (50, false), (57, false), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 551 then [(50, false), (54, true), (52, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 552 then [(309, true), (53, false), (47, false), (48, false), (49, false), (46, false), (57, false), (54, true), (51, true), (52, false), (409, true), (293, true), (45, true), (41, false), (283, true)] else
  bif i == 553 then [(54, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 554 then [(56, false), (64, true), (375, true), (59, false), (57, false), (53, false), (58, false), (50, true), (54, false), (52, false), (409, true), (296, true), (45, true), (41, false), (283, true)] else
  bif i == 555 then [(57, false), (50, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 556 then [(50, true), (52, false), (41, false), (282, false), (435, true)] else
  bif i == 557 then [(58, false), (53, false), (50, false), (54, false), (52, false), (409, true)] else
  bif i == 558 then [(58, true), (54, false), (51, true), (52, false), (308, false), (282, false), (435, true)] else
  bif i == 559 then [(52, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 552 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 560 then [(55, false), (51, false), (54, false), (305, true), (41, false), (46, false), (409, true)] else
  bif i == 561 then [(53, true), (54, false), (41, false), (282, false), (435, true)] else
  bif i == 562 then [(62, false), (46, false), (51, false), (50, false), (53, false), (54, false), (409, true)] else
  bif i == 563 then [(51, false), (50, false), (53, false), (54, false), (409, true), (296, true), (41, false)] else
  bif i == 564 then [(46, false), (305, true), (304, true), (50, false), (53, false), (54, false), (409, true), (296, true), (45, true), (435, true)] else
  bif i == 565 then [(50, false), (54, false), (41, false), (282, false), (435, true)] else
  bif i == 566 then [(62, true), (304, true), (48, false), (53, false), (54, false), (409, true)] else
  bif i == 567 then [(304, true), (47, false), (48, false), (53, false), (54, false), (409, true)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 568 then [(57, true), (62, false), (58, false), (51, false), (46, false), (54, false), (409, true), (41, false)] else
  bif i == 569 then [(353, false), (58, false), (51, false), (46, false), (48, false), (53, false), (54, false), (409, true), (41, false)] else
  bif i == 570 then [(343, true), (68, true), (353, true), (51, false), (47, false), (46, false), (49, false), (53, false), (54, false), (409, true), (41, false)] else
  bif i == 571 then [(58, false), (51, false), (47, false), (46, false), (48, false), (49, false), (53, false), (54, false), (409, true), (41, false)] else
  bif i == 572 then [(54, false), (41, false), (282, false), (435, true)] else
  bif i == 573 then [(408, true), (343, false), (53, false), (51, false), (46, false)] else
  bif i == 574 then [(58, true), (53, false), (41, false), (282, false), (435, true)] else
  bif i == 575 then [(343, false), (53, false), (41, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 576 then [(363, false), (53, false), (41, false), (282, false), (435, true)] else
  bif i == 577 then [(305, true), (363, true), (51, false), (46, false), (54, true), (41, false)] else
  bif i == 578 then [(53, false), (41, false), (282, false), (435, true)] else
  bif i == 579 then [(41, false), (282, false), (435, true)] else
  bif i == 580 then [(47, false), (63, false), (57, false), (408, true), (55, false), (364, true), (51, false), (310, true)] else
  bif i == 581 then [(54, true), (52, true), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 582 then [(329, false), (54, false), (52, true), (304, false), (51, false), (282, false), (435, true)] else
  bif i == 583 then [(396, true), (353, true), (55, false), (305, true), (54, false), (409, true), (46, false), (51, false)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 584 then [(353, true), (55, false), (305, true), (54, false), (409, true), (46, false), (51, false)] else
  bif i == 585 then [(57, false), (60, false), (66, true), (357, true), (56, false), (61, false), (55, false), (54, false), (409, true), (293, true), (51, false)] else
  bif i == 586 then [(363, true), (353, false), (55, false), (54, false), (409, true), (293, true), (46, false), (51, false)] else
  bif i == 587 then [(61, false), (56, false), (396, true), (364, true), (46, false), (51, false)] else
  bif i == 588 then [(57, true), (60, false), (56, false), (396, true), (54, false), (409, true), (46, false), (51, false)] else
  bif i == 589 then [(52, true), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 590 then [(396, true), (358, true), (353, false), (409, true), (46, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 591 then [(409, true), (305, true), (55, false), (46, false), (56, false), (297, true), (54, false), (52, false), (51, false)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 584 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 592 then [(363, true), (314, true), (380, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 593 then [(346, true), (354, true), (397, true), (47, false), (58, true), (55, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 594 then [(57, false), (357, true), (60, false), (379, true), (47, false), (46, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 595 then [(63, true), (66, true), (61, false), (357, true), (60, false), (397, true), (49, false), (293, true), (55, false), (56, false), (52, false)] else
  bif i == 596 then [(61, false), (57, true), (357, true), (60, false), (397, true), (49, false), (47, false), (293, true), (58, true), (55, false), (46, false), (56, false), (52, false), (51, false), (410, true)] else
  bif i == 597 then [(357, true), (60, false), (314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 598 then [(63, false), (347, true), (60, false), (47, false), (58, true), (55, false), (54, false), (51, false)] else
  bif i == 599 then [(57, true), (63, true), (357, false), (49, false), (47, false), (58, true), (55, false), (56, false), (54, false), (51, false), (410, true)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 600 then [(64, true), (61, true), (57, false), (63, true), (47, false), (58, true), (359, true), (56, false), (52, false), (410, true)] else
  bif i == 601 then [(59, false), (64, false), (61, true), (57, false), (397, true), (47, false), (55, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 602 then [(61, true), (60, false), (314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 603 then [(60, false), (314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 604 then [(63, true), (357, false), (314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 605 then [(357, false), (314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 606 then [(314, true), (55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (410, true)] else
  bif i == 607 then [(55, false), (46, false), (56, false), (54, false), (52, false), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 600 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 592 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 608 then [(357, true), (45, true), (49, false), (409, true), (47, false), (46, false), (56, false), (54, false), (52, false), (51, false), (41, true), (283, true)] else
  bif i == 609 then [(61, false), (57, false), (63, false), (357, false), (49, false), (409, true), (46, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 610 then [(62, true), (64, false), (61, true), (57, false), (409, true), (54, false), (51, false)] else
  bif i == 611 then [(64, false), (61, true), (57, false), (346, true), (60, true), (49, false), (409, true), (47, false), (46, false), (54, false), (52, false), (51, false), (41, true), (283, true)] else
  bif i == 612 then [(57, false), (63, false), (357, false), (49, false), (409, true), (47, false), (46, false), (56, false), (54, false), (52, false), (51, false), (41, true), (283, true)] else
  bif i == 613 then [(57, true), (357, false), (409, true), (46, false), (56, false), (54, false), (52, false), (51, false)] else
  bif i == 614 then [(46, false), (56, false), (54, false), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 615 then [(56, false), (54, false), (53, true), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 616 then [(46, true), (54, false), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 617 then [(409, true), (54, false), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 618 then [(54, false), (53, true), (51, false), (282, false), (435, true)] else
  bif i == 619 then [(56, true), (55, false), (409, true), (296, true), (52, false), (51, false)] else
  bif i == 620 then [(57, true), (56, false), (55, false), (409, true), (47, false), (46, false), (52, false), (51, false)] else
  bif i == 621 then [(353, true), (60, false), (346, true), (56, false), (55, false), (47, false), (51, false)] else
  bif i == 622 then [(357, true), (55, false), (409, true), (296, true), (52, false), (51, false)] else
  bif i == 623 then [(59, false), (378, true), (354, true), (57, false), (56, false), (55, false), (47, false), (52, false), (51, false)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 624 then [(53, true), (51, false), (435, true), (282, false)] else
  bif i == 625 then [(363, true), (46, false), (397, true), (58, false), (55, false), (47, false), (57, false), (56, false), (52, false), (53, false), (51, false)] else
  bif i == 626 then [(46, false), (55, false), (47, false), (57, false), (409, true), (56, false), (52, false), (53, false), (51, false)] else
  bif i == 627 then [(55, false), (47, false), (57, false), (409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 628 then [(62, false), (43, true), (68, true), (63, false), (397, true), (58, false), (47, false), (57, false), (52, false), (51, false), (283, true)] else
  bif i == 629 then [(63, false), (397, true), (58, false), (48, false), (46, false), (47, false), (57, false), (409, true), (56, false), (52, false), (53, false), (51, false), (283, true)] else
  bif i == 630 then [(397, true), (58, false), (48, false), (46, false), (47, false), (57, false), (409, true), (56, false), (52, false), (53, false), (51, false), (283, true)] else
  bif i == 631 then [(58, false), (48, false), (46, false), (47, false), (57, false), (409, true), (56, false), (52, false), (53, false), (51, false), (283, true)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 632 then [(62, false), (63, false), (345, false), (59, false), (46, false), (47, false), (57, false), (409, true), (56, false), (52, false), (51, false)] else
  bif i == 633 then [(63, false), (58, true), (48, false), (46, false), (47, false), (57, false), (409, true), (56, false), (52, false), (51, false)] else
  bif i == 634 then [(47, false), (57, false), (409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 635 then [(58, true), (50, false), (48, false), (354, true), (55, false), (305, true), (57, false), (409, true), (56, false), (52, false), (53, false), (51, false)] else
  bif i == 636 then [(57, false), (409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 637 then [(48, false), (46, false), (357, true), (58, false), (379, true), (409, true), (56, false), (52, false), (53, false), (51, false)] else
  bif i == 638 then [(46, false), (58, false), (409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 639 then [(46, true), (409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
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
  bif i == 640 then [(409, true), (56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 641 then [(347, false), (48, false), (46, false), (56, false), (52, false), (51, false), (410, true)] else
  bif i == 642 then [(357, true), (58, false), (346, false), (55, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true)] else
  bif i == 643 then [(61, false), (396, true), (58, false), (358, true), (55, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false)] else
  bif i == 644 then [(57, true), (50, false), (55, false), (47, false), (305, true), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true)] else
  bif i == 645 then [(60, false), (396, true), (61, true), (58, false), (57, false), (359, true), (50, false), (55, false), (48, false), (46, false), (56, false), (52, false), (53, false)] else
  bif i == 646 then [(396, true), (397, true), (61, true), (58, false), (57, false), (359, true), (50, false), (55, false), (47, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (283, true)] else
  bif i == 647 then [(61, true), (58, false), (57, false), (50, false), (55, false), (47, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 648 then [(397, true), (378, false), (68, true), (60, false), (66, true), (61, false), (57, false), (46, false), (53, false)] else
  bif i == 649 then [(63, false), (60, false), (64, true), (66, true), (61, false), (58, false), (57, false), (380, true), (44, true), (47, false), (48, false), (46, false), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 650 then [(60, false), (61, false), (58, false), (57, false), (44, true), (55, false), (47, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 651 then [(58, false), (57, false), (50, false), (55, false), (47, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 652 then [(353, true), (63, false), (66, true), (61, false), (397, true), (57, false), (52, false)] else
  bif i == 653 then [(61, false), (346, false), (57, false), (47, false), (48, false), (46, false), (56, false), (52, false), (53, false), (51, false), (410, true)] else
  bif i == 654 then [(56, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 655 then [(357, false), (63, false), (50, false), (55, false), (48, false), (57, false), (56, true), (52, false), (53, false), (51, false), (410, true)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 648 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 656 then [(62, false), (353, true), (44, true), (50, false), (47, false), (397, true), (60, false), (55, false), (57, false), (52, false), (283, true)] else
  bif i == 657 then [(357, true), (44, true), (50, false), (47, false), (55, false), (61, true), (57, false), (56, true), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 658 then [(47, false), (55, false), (48, false), (61, true), (46, false), (57, false), (56, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 659 then [(296, false), (56, true), (54, true), (52, false), (282, false), (435, true)] else
  bif i == 660 then [(396, true), (58, false), (59, false), (358, true), (354, true), (61, true), (46, false), (57, false), (47, false), (52, false), (53, false)] else
  bif i == 661 then [(409, true), (61, true), (46, false), (57, false), (47, false), (56, true), (52, false), (53, false), (51, false)] else
  bif i == 662 then [(61, true), (46, false), (57, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 663 then [(58, false), (357, true), (63, false), (397, true), (55, false), (57, false), (296, true), (52, false), (53, false), (51, false), (283, true)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 664 then [(63, false), (397, true), (50, false), (55, false), (61, false), (57, false), (296, true), (56, true), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 665 then [(347, false), (63, true), (61, false), (57, false), (47, false), (52, false), (410, true)] else
  bif i == 666 then [(308, true), (61, false), (57, false), (296, true), (56, true), (54, true), (52, false), (53, false), (51, false), (410, true), (283, true)] else
  bif i == 667 then [(46, false), (57, false), (54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 668 then [(63, false), (55, false), (57, true), (48, false), (47, false), (56, true), (53, false), (51, false), (410, true)] else
  bif i == 669 then [(396, true), (62, false), (58, false), (353, false), (55, false), (57, true), (46, false), (48, false), (47, false), (56, true), (52, false), (53, false), (51, false), (365, true)] else
  bif i == 670 then [(364, true), (63, true), (50, false), (55, false), (57, true), (47, false), (52, false), (53, false), (51, false)] else
  bif i == 671 then [(58, false), (396, true), (63, true), (55, false), (57, true), (46, false), (48, false), (47, false), (56, true), (52, false), (53, false), (51, false), (365, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 664 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 656 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 672 then [(54, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 673 then [(59, false), (61, false), (396, true), (63, true), (358, true), (58, false), (56, true), (47, false), (54, false), (53, false), (410, true)] else
  bif i == 674 then [(396, true), (63, true), (46, false), (56, true), (57, true), (47, false), (54, false), (52, false), (53, false), (410, true)] else
  bif i == 675 then [(63, true), (46, false), (56, true), (57, true), (47, false), (54, false), (52, false), (53, false), (410, true)] else
  bif i == 676 then [(364, true), (68, true), (63, false), (49, false), (397, true), (56, true), (57, true), (54, false)] else
  bif i == 677 then [(56, true), (57, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 678 then [(58, false), (396, true), (63, false), (56, false), (359, true), (54, false), (52, false), (53, false)] else
  bif i == 679 then [(396, true), (63, false), (57, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 680 then [(58, true), (63, false), (57, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 681 then [(346, false), (68, true), (61, false), (66, true), (60, true), (58, false), (63, false), (53, false), (410, true)] else
  bif i == 682 then [(62, false), (346, true), (49, false), (48, false), (46, false), (61, false), (66, true), (58, false), (358, true), (63, false), (56, false), (57, true), (54, false), (53, false), (51, false), (410, true)] else
  bif i == 683 then [(314, true), (46, false), (61, false), (66, true), (58, false), (358, true), (63, false), (56, false), (57, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 684 then [(46, false), (61, false), (66, true), (58, false), (358, true), (63, false), (56, false), (57, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 685 then [(46, true), (58, false), (57, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 686 then [(66, true), (58, false), (364, true), (63, false), (56, false), (57, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 687 then [(63, false), (57, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 680 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 688 then [(61, true), (60, true), (63, true), (57, true), (54, false), (410, true)] else
  bif i == 689 then [(358, false), (66, true), (60, true), (63, true), (56, false), (57, true), (54, false), (410, true)] else
  bif i == 690 then [(58, false), (63, true), (56, false), (57, true), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 691 then [(57, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 692 then [(358, true), (397, true), (60, true), (49, false), (46, false), (63, true), (56, false), (57, false), (52, false), (53, false), (51, false)] else
  bif i == 693 then [(58, true), (63, true), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 694 then [(396, true), (61, true), (48, false), (58, false), (63, true), (56, false), (57, false), (54, false), (52, false), (365, true)] else
  bif i == 695 then [(61, true), (49, false), (48, false), (358, false), (58, false), (63, true), (56, false), (57, false), (47, false), (54, false), (52, false), (410, true)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 696 then [(314, true), (358, false), (46, false), (58, false), (63, true), (56, false), (57, false), (47, false), (54, false), (52, false), (53, false), (51, false), (410, true)] else
  bif i == 697 then [(358, false), (46, false), (63, true), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 698 then [(409, true), (358, true), (46, false), (60, true), (58, false), (63, true), (56, false), (57, false), (47, false), (297, true), (50, true), (52, false), (53, false), (51, false), (283, true)] else
  bif i == 699 then [(46, false), (63, true), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 700 then [(63, true), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 701 then [(44, true), (43, true), (45, true), (57, false), (47, false), (52, false), (41, true), (435, true)] else
  bif i == 702 then [(46, true), (58, false), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 703 then [(48, false), (58, false), (63, false), (56, false), (57, false), (47, false), (54, false), (52, false), (53, false), (51, false), (41, true), (435, true)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 696 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 688 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 672 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 704 then [(58, false), (56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 705 then [(43, true), (45, true), (48, false), (56, false), (57, false), (47, false), (52, false), (41, true), (435, true)] else
  bif i == 706 then [(346, false), (48, false), (46, false), (60, true), (56, false), (57, false), (47, false), (52, false), (53, false), (51, false), (410, true)] else
  bif i == 707 then [(39, true), (40, true), (46, false), (57, false), (47, false), (52, false), (41, true), (283, true)] else
  bif i == 708 then [(56, false), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 709 then [(44, true), (293, true), (49, false), (45, true), (46, false), (57, false), (47, false), (54, false), (52, false), (51, false), (41, true), (283, true)] else
  bif i == 710 then [(39, true), (44, false), (49, false), (45, true), (48, false), (46, false), (57, false), (47, false), (52, false), (41, true), (435, true)] else
  bif i == 711 then [(314, true), (47, false), (52, false), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 712 then [(47, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 713 then [(56, true), (346, true), (57, false), (296, false), (54, false), (52, false), (53, false), (282, false), (435, true)] else
  bif i == 714 then [(345, false), (343, true), (363, true), (60, true), (409, true), (54, false), (53, false)] else
  bif i == 715 then [(353, false), (363, true), (56, false), (60, true), (57, false), (409, true), (49, false), (46, false), (54, false), (52, false), (53, false), (51, false)] else
  bif i == 716 then [(58, false), (56, false), (57, false), (409, true), (305, true), (293, true), (46, false), (54, false), (52, false), (53, false), (51, false), (41, true), (435, true)] else
  bif i == 717 then [(57, false), (52, false), (51, false), (282, false), (435, true)] else
  bif i == 718 then [(52, false), (51, false), (282, false), (435, true)] else
  bif i == 719 then [(48, false), (409, true), (54, false), (57, true), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 712 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 720 then [(409, true), (54, false), (57, true), (51, false), (282, false), (435, true)] else
  bif i == 721 then [(357, true), (56, false), (60, false), (58, false), (55, false), (50, false), (48, false), (46, false), (54, false), (380, true), (53, false), (51, false), (41, true), (283, true)] else
  bif i == 722 then [(56, false), (60, false), (58, false), (54, false), (57, true), (51, false), (282, false), (435, true)] else
  bif i == 723 then [(60, false), (58, false), (54, false), (57, true), (51, false), (282, false), (435, true)] else
  bif i == 724 then [(66, true), (59, false), (60, true), (62, true), (58, false), (55, false), (48, false), (54, false), (57, true), (53, false), (51, false), (410, true)] else
  bif i == 725 then [(58, false), (54, false), (57, true), (51, false), (282, false), (435, true)] else
  bif i == 726 then [(54, false), (57, true), (51, false), (282, false), (435, true)] else
  bif i == 727 then [(57, true), (51, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 728 then [(63, false), (343, false), (345, false), (56, false), (58, false), (48, false), (409, true), (46, false), (53, false), (51, false)] else
  bif i == 729 then [(55, false), (56, false), (58, false), (48, false), (409, true), (46, false), (57, false), (53, false), (51, false)] else
  bif i == 730 then [(56, false), (58, false), (48, false), (54, true), (51, false), (282, false), (435, true)] else
  bif i == 731 then [(58, false), (48, false), (54, true), (51, false), (282, false), (435, true)] else
  bif i == 732 then [(58, true), (54, true), (51, false), (282, false), (435, true)] else
  bif i == 733 then [(54, true), (51, false), (282, false), (435, true)] else
  bif i == 734 then [(315, false), (48, true), (51, false), (282, false), (435, true)] else
  bif i == 735 then [(55, false), (409, true), (54, false), (57, false), (53, false), (51, false)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 728 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 720 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 736 then [(58, false), (296, true), (46, false), (409, true), (48, true), (54, false), (57, false), (53, false), (51, false), (41, true), (283, true)] else
  bif i == 737 then [(48, true), (51, false), (282, false), (435, true)] else
  bif i == 738 then [(62, true), (56, false), (58, true), (46, false), (409, true), (60, true), (54, false), (51, false)] else
  bif i == 739 then [(353, false), (56, false), (345, false), (46, false), (409, true), (60, true), (57, false), (51, false)] else
  bif i == 740 then [(56, false), (47, false), (58, true), (293, true), (46, false), (409, true), (60, true), (54, false), (57, false), (53, false), (51, false)] else
  bif i == 741 then [(56, true), (343, false), (409, true), (54, false), (53, false)] else
  bif i == 742 then [(58, true), (296, true), (46, false), (409, true), (60, true), (54, false), (57, false), (53, false), (51, false)] else
  bif i == 743 then [(343, false), (56, false), (58, false), (46, false), (409, true), (60, true), (48, false), (57, false), (53, false), (51, false)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 744 then [(375, false), (65, true), (56, false), (46, false), (409, true), (51, false)] else
  bif i == 745 then [(61, true), (375, true), (59, false), (358, true), (56, false), (49, false), (58, false), (60, true), (48, false), (54, false), (53, false)] else
  bif i == 746 then [(69, true), (66, true), (375, true), (65, true), (58, false), (409, true), (48, false), (53, false)] else
  bif i == 747 then [(56, false), (58, false), (305, true), (293, true), (46, false), (409, true), (48, false), (54, false), (57, false), (53, false), (51, false)] else
  bif i == 748 then [(409, true), (51, false), (282, false), (435, true)] else
  bif i == 749 then [(58, false), (346, false), (50, false), (46, false), (60, true), (54, false), (53, false), (410, true)] else
  bif i == 750 then [(51, false), (282, false), (435, true)] else
  bif i == 751 then [(58, true), (57, false), (48, false), (53, false), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 744 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 752 then [(52, false), (293, true), (57, false), (48, false), (53, false), (60, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 753 then [(52, true), (48, false), (56, true), (282, false), (435, true)] else
  bif i == 754 then [(296, false), (48, false), (282, false), (435, true)] else
  bif i == 755 then [(48, false), (53, false), (60, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 756 then [(308, false), (48, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 757 then [(53, false), (60, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 758 then [(53, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 759 then [(308, false), (52, false), (53, false), (56, true), (54, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 760 then [(48, false), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 761 then [(364, true), (353, false), (49, false), (346, false), (57, false), (304, true), (308, true), (54, false)] else
  bif i == 762 then [(396, true), (56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 763 then [(56, true), (46, false), (54, false), (282, false), (435, true)] else
  bif i == 764 then [(58, true), (308, false), (54, false), (282, false), (435, true)] else
  bif i == 765 then [(304, true), (53, false), (58, false), (409, true), (296, true), (56, false), (46, false), (54, false), (435, true)] else
  bif i == 766 then [(345, false), (47, false), (48, false), (49, false), (52, false), (53, false), (58, false), (409, true), (56, false), (54, false)] else
  bif i == 767 then [(53, false), (46, false), (54, false), (282, false), (435, true)] else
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
  bif i == 768 then [(46, false), (54, false), (282, false), (435, true)] else
  bif i == 769 then [(56, false), (54, false), (282, false), (435, true)] else
  bif i == 770 then [(52, true), (54, false), (282, false), (435, true)] else
  bif i == 771 then [(48, true), (54, false), (282, false), (435, true)] else
  bif i == 772 then [(261, false), (43, true), (45, true), (57, false), (47, false), (52, false), (41, true), (435, true)] else
  bif i == 773 then [(343, false), (57, false), (58, false), (308, true), (304, true), (49, false), (50, false), (47, false), (48, false), (52, false), (56, true), (54, false), (410, true)] else
  bif i == 774 then [(62, true), (354, true), (45, true), (59, false), (57, false), (58, false), (53, false), (49, false), (47, false), (48, false), (52, false), (54, false), (41, true), (435, true)] else
  bif i == 775 then [(43, true), (45, true), (59, false), (57, false), (49, false), (47, false), (52, false), (54, false), (41, true), (435, true)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 776 then [(354, true), (45, true), (59, false), (57, false), (58, false), (53, false), (49, false), (47, false), (48, false), (52, false), (54, false), (41, true), (435, true)] else
  bif i == 777 then [(45, true), (59, false), (57, false), (61, true), (58, false), (53, false), (54, false), (282, false), (435, true)] else
  bif i == 778 then [(396, true), (45, false), (57, false), (58, false), (304, true), (49, false), (50, false), (48, false), (52, false), (56, true), (54, false), (410, true)] else
  bif i == 779 then [(63, true), (358, true), (354, true), (45, false), (59, false), (57, false), (61, true), (55, false), (49, false), (50, false), (47, false), (52, false), (380, true), (54, false)] else
  bif i == 780 then [(62, false), (375, false), (68, true), (358, true), (45, false), (59, false), (57, false), (58, false), (55, false), (49, false), (50, false), (47, false), (52, false), (380, true), (54, false)] else
  bif i == 781 then [(57, false), (58, false), (304, true), (54, false), (282, false), (435, true)] else
  bif i == 782 then [(63, false), (60, false), (57, true), (58, false), (304, true), (49, false), (50, false), (48, false), (56, true), (54, false), (410, true)] else
  bif i == 783 then [(58, false), (304, true), (54, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 776 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 784 then [(347, false), (58, true), (53, false), (49, false), (47, false), (52, false), (56, true), (54, false), (410, true)] else
  bif i == 785 then [(304, true), (54, false), (282, false), (435, true)] else
  bif i == 786 then [(54, false), (282, false), (435, true)] else
  bif i == 787 then [(56, true), (49, false), (58, false), (57, false), (282, false), (435, true)] else
  bif i == 788 then [(55, false), (49, false), (58, false), (57, false), (282, false), (435, true)] else
  bif i == 789 then [(49, false), (58, false), (57, false), (282, false), (435, true)] else
  bif i == 790 then [(53, false), (56, false), (58, false), (57, false), (282, false), (435, true)] else
  bif i == 791 then [(56, false), (58, false), (57, false), (282, false), (435, true)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 792 then [(58, false), (57, false), (282, false), (435, true)] else
  bif i == 793 then [(56, true), (58, true), (282, false), (435, true)] else
  bif i == 794 then [(59, false), (329, true), (57, false), (282, false), (435, true)] else
  bif i == 795 then [(329, true), (57, false), (282, false), (435, true)] else
  bif i == 796 then [(57, false), (282, false), (435, true)] else
  bif i == 797 then [(58, true), (282, false), (435, true)] else
  bif i == 798 then [(305, true), (282, false), (435, true)] else
  bif i == 799 then [(282, false), (435, true)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 792 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 800 then [(408, true), (55, false), (57, true), (52, false)] else
  bif i == 801 then [(40, true), (281, true), (50, false), (62, false), (56, false)] else
  bif i == 802 then [(50, false), (316, false), (353, true), (363, false), (56, false), (435, true)] else
  bif i == 803 then [(296, true), (48, true), (55, false), (58, false), (52, false)] else
  bif i == 804 then [(62, false), (60, false), (63, false), (396, true), (343, true), (56, false)] else
  bif i == 805 then [(45, true), (328, true), (49, true), (309, false)] else
  bif i == 806 then [(327, true), (292, false), (309, false)] else
  bif i == 807 then [(22, true), (19, true), (30, false), (27, false), (25, true), (18, false), (24, true), (208, false), (26, true), (37, false), (47, false), (60, false), (45, false)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 808 then [(209, true), (25, true), (18, false), (24, true), (36, false), (31, true), (26, true), (43, false), (41, false), (28, true), (46, false), (48, false), (29, true), (37, false), (38, false), (32, true), (47, false), (67, false), (56, false), (60, false), (63, false), (45, false), (52, false)] else
  bif i == 809 then [(25, true), (18, false), (24, true), (36, false), (31, true), (26, true), (43, false), (41, false), (28, true), (46, false), (48, false), (29, true), (37, false), (38, false), (32, true), (47, false), (67, false), (56, false), (60, false), (63, false), (45, false), (52, false)] else
  bif i == 810 then [(209, false), (7, true), (174, false), (168, false), (125, false), (224, true)] else
  bif i == 811 then [(97, true), (209, true), (7, true), (25, true), (18, false), (19, true), (24, true), (26, true), (28, true), (46, false), (48, false), (29, true), (37, false), (38, false), (32, true), (47, false), (60, false), (63, false), (45, false)] else
  bif i == 812 then [(201, false), (14, true), (20, false), (97, false), (209, true), (7, true), (174, false), (125, false), (31, false), (28, true), (46, false), (29, true), (40, false), (61, false)] else
  bif i == 813 then [(138, true), (3, true), (14, true), (20, false), (7, true), (125, false), (31, false), (46, false), (61, false)] else
  bif i == 814 then [(98, true), (30, false), (3, true), (117, true), (91, false), (7, true), (31, false), (46, false), (60, false), (45, false), (61, false)] else
  bif i == 815 then [(14, true), (91, false), (20, false), (97, false), (209, true), (7, true), (139, true), (174, false), (18, false), (31, false), (28, true), (46, false), (48, false), (200, false), (29, true), (196, false), (40, false), (32, true), (60, false), (63, false), (45, false), (61, false)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 808 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 816 then [(175, true), (97, false), (7, true), (139, true), (25, true), (18, false), (36, false), (19, true), (31, false), (26, true), (28, true), (46, false), (48, false), (200, false), (29, true), (196, false), (38, false), (40, false), (32, true), (68, false), (60, false), (63, false), (45, false), (61, false), (52, false)] else
  bif i == 817 then [(7, true), (25, true), (18, false), (36, false), (19, true), (31, false), (26, true), (207, false), (28, true), (46, false), (48, false), (29, true), (37, false), (38, false), (40, false), (32, true), (47, false), (68, false), (60, false), (63, false), (45, false), (61, false), (52, false)] else
  bif i == 818 then [(189, true), (16, true), (138, true), (7, false), (31, false), (28, true), (46, false), (29, true), (37, false), (47, false), (60, false), (45, false), (61, false)] else
  bif i == 819 then [(208, false), (1, true), (22, true), (25, true), (18, false), (224, true), (19, true), (24, true), (26, true)] else
  bif i == 820 then [(138, true), (16, true), (10, true), (7, true), (11, true)] else
  bif i == 821 then [(138, true), (10, true), (7, true), (11, true)] else
  bif i == 822 then [(202, false), (210, true), (155, false), (25, true), (22, true), (7, false), (28, true), (29, true), (37, false), (38, false), (47, false), (60, false), (45, false), (52, false)] else
  bif i == 823 then [(223, true), (30, false), (164, false), (31, false), (138, true), (19, true), (22, true), (7, false), (201, false), (106, false), (28, true), (46, false), (29, true), (37, false), (40, false), (47, false), (60, false), (45, false), (61, false)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 824 then [(30, false), (164, false), (31, false), (138, true), (19, true), (22, true), (7, false), (201, false), (106, false), (26, false), (28, true), (46, false), (29, true), (37, false), (40, false), (47, false), (60, false), (45, false), (61, false)] else
  bif i == 825 then [(31, false), (33, false), (138, true), (19, true), (25, true), (22, true), (7, false), (201, false), (106, false), (26, false), (28, true), (46, false), (29, true), (37, false), (38, false), (40, false), (47, false), (60, false), (45, false), (61, false), (52, false)] else
  bif i == 826 then [(138, true), (19, true), (25, true), (22, true), (7, false), (106, false), (197, false), (26, false), (28, true), (46, false), (29, true), (37, false), (38, false), (40, false), (32, true), (47, false), (60, false), (45, false), (61, false), (52, false)] else
  bif i == 827 then [(19, false), (190, true), (41, false), (28, true), (29, true), (67, false), (43, false), (63, false), (55, false), (52, false)] else
  bif i == 828 then [(25, true), (125, false), (209, false), (24, true), (7, true), (26, true)] else
  bif i == 829 then [(27, false), (77, false), (36, false), (18, false), (138, true), (31, false), (7, false), (47, false), (46, false), (37, false), (45, false), (61, false)] else
  bif i == 830 then [(209, false), (168, false), (21, true), (224, true)] else
  bif i == 831 then [(224, false), (29, true), (49, false), (47, false), (28, true), (31, true), (65, false), (62, false), (38, false), (44, false), (37, false), (58, false)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 824 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 800 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 832 then [(138, true), (1, true), (30, false), (16, true), (7, true), (60, false), (45, false)] else
  bif i == 833 then [(3, true), (138, true), (98, true), (11, true), (116, false), (7, true)] else
  bif i == 834 then [(175, false), (224, true), (185, false), (38, false), (49, false), (47, false), (200, false), (28, true), (37, false)] else
  bif i == 835 then [(98, false), (24, true), (36, false), (45, false), (139, true), (58, false), (116, false), (27, false), (47, false), (208, false)] else
  bif i == 836 then [(120, true), (10, false), (18, false), (156, true), (0, false), (5, false), (17, false), (16, true)] else
  bif i == 837 then [(117, false), (21, false), (121, true), (5, false), (127, true), (17, false)] else
  bif i == 838 then [(282, true), (33, false), (200, true), (39, true), (40, true), (35, false), (28, false), (30, false), (23, false), (36, false)] else
  bif i == 839 then [(174, true), (24, true), (19, true), (31, false), (41, false), (18, true), (36, false)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 840 then [(22, true), (24, true), (27, false), (31, false), (19, true), (175, true), (20, true), (41, false), (36, false)] else
  bif i == 841 then [(120, false), (13, false), (19, true), (175, true), (16, false), (20, true), (137, true), (23, false)] else
  bif i == 842 then [(13, false), (19, true), (175, true), (17, true), (28, false), (20, true), (137, true), (23, false)] else
  bif i == 843 then [(19, true), (175, true), (17, true), (28, false), (20, true), (137, true), (23, false)] else
  bif i == 844 then [(175, true), (17, true), (29, false), (28, false), (20, true), (137, true), (23, false)] else
  bif i == 845 then [(71, true), (378, false), (70, true), (39, false), (353, false), (50, false), (410, true), (28, false)] else
  bif i == 846 then [(58, false), (61, true), (52, false), (71, true), (57, true), (409, true), (305, true)] else
  bif i == 847 then [(61, true), (52, false), (71, true), (57, true), (409, true), (305, true), (49, false)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 848 then [(53, true), (61, false), (52, false), (57, true), (409, true), (305, true), (49, false)] else
  bif i == 849 then [(58, true), (53, false), (71, true), (56, false), (57, true), (409, true)] else
  bif i == 850 then [(346, false), (54, false), (58, false), (53, false), (52, false), (56, false), (409, true)] else
  bif i == 851 then [(52, false), (71, true), (57, true), (409, true), (305, true), (49, false)] else
  bif i == 852 then [(378, true), (63, false), (357, true), (58, false), (53, false), (61, false), (71, true), (391, true)] else
  bif i == 853 then [(62, true), (67, true), (72, false), (63, false), (64, false), (363, true), (61, false), (345, false), (409, true)] else
  bif i == 854 then [(67, true), (72, false), (70, false), (363, true), (59, false), (58, false), (61, false), (56, false), (345, false), (409, true)] else
  bif i == 855 then [(54, false), (56, false), (63, true), (396, true), (58, false), (57, true), (364, true)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 856 then [(56, true), (63, true), (58, false), (57, true), (364, true)] else
  bif i == 857 then [(30, true), (28, false), (40, false), (209, true), (36, true), (29, true), (35, true), (27, true), (37, false)] else
  bif i == 858 then [(28, true), (209, true), (36, true), (29, true), (35, true), (27, true)] else
  bif i == 859 then [(155, true), (16, true), (18, false), (23, false), (138, true)] else
  bif i == 860 then [(16, true), (13, true), (164, false), (138, true), (26, false), (30, false), (174, true)] else
  bif i == 861 then [(11, true), (9, true), (16, false), (116, false), (18, false), (23, false), (138, true)] else
  bif i == 862 then [(17, false), (9, true), (16, false), (22, false), (116, false), (21, false), (18, false), (23, false), (138, true)] else
  bif i == 863 then [(121, false), (14, true), (108, false), (17, true), (19, false), (164, false), (138, true), (174, true)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 856 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 848 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 864 then [(14, true), (108, false), (97, true), (17, true), (11, false), (19, false), (164, false), (23, false), (138, true), (174, true)] else
  bif i == 865 then [(13, false), (14, false), (8, false), (97, true), (11, false), (18, false), (23, false)] else
  bif i == 866 then [(97, true), (17, true), (11, false), (21, false), (19, false), (16, false), (164, false), (23, false), (138, true), (174, true)] else
  bif i == 867 then [(17, true), (11, false), (21, false), (19, false), (16, false), (164, false), (23, false), (138, true), (174, true)] else
  bif i == 868 then [(1, true), (12, false), (5, true), (109, true), (22, false), (17, false), (98, true)] else
  bif i == 869 then [(126, true), (11, false), (13, false), (22, false), (17, false), (19, false), (98, true), (156, true), (18, false), (23, false)] else
  bif i == 870 then [(109, true), (106, false), (7, false), (97, true), (11, false), (13, false)] else
  bif i == 871 then [(11, false), (127, true), (13, false), (22, false), (17, false), (19, false), (156, true), (18, false), (23, false), (138, true)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 872 then [(77, true), (9, false), (18, false), (23, false), (97, true), (13, false)] else
  bif i == 873 then [(11, true), (18, false), (23, false), (12, true), (7, false), (97, true), (13, false), (138, true)] else
  bif i == 874 then [(9, false), (11, false), (18, false), (23, false), (7, false), (97, true), (13, false)] else
  bif i == 875 then [(35, true), (32, false), (31, false), (200, true), (197, true), (30, false)] else
  bif i == 876 then [(305, false), (309, true), (297, false), (47, false), (435, true), (32, false), (271, false), (37, false)] else
  bif i == 877 then [(47, false), (409, true), (60, true), (43, false), (35, false), (32, false), (30, false), (17, false), (11, false), (2, false), (23, false)] else
  bif i == 878 then [(298, false), (308, false), (407, false), (281, false), (436, true)] else
  bif i == 879 then [(38, false), (206, true), (30, false), (32, false), (23, false), (43, false)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 880 then [(36, true), (41, false), (200, true), (185, true), (197, true), (23, false), (17, false)] else
  bif i == 881 then [(22, true), (18, true), (19, true), (196, false), (33, false), (137, true), (220, true), (27, false), (188, true)] else
  bif i == 882 then [(18, true), (137, true), (17, false), (220, true), (24, true), (33, false), (19, true), (188, true), (196, false), (27, false), (32, false), (23, false)] else
  bif i == 883 then [(137, true), (17, false), (220, true), (24, true), (33, false), (19, true), (188, true), (196, false), (28, false), (35, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 884 then [(21, true), (13, true), (174, true), (17, false), (438, false), (24, true), (163, false), (31, false), (188, true), (35, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 885 then [(26, false), (15, true), (106, false), (206, true), (21, false), (13, true), (17, false), (438, false), (163, false), (155, false), (23, false)] else
  bif i == 886 then [(15, true), (106, false), (206, true), (21, false), (13, true), (174, true), (17, false), (438, false), (24, true), (163, false), (33, false), (19, true), (27, false), (30, false), (23, false)] else
  bif i == 887 then [(164, false), (9, true), (15, false), (12, true), (13, true), (174, true), (17, false), (438, false), (23, false)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 888 then [(12, true), (206, true), (21, false), (18, false), (174, true), (17, false), (438, false), (24, true), (163, false), (28, false), (33, false), (19, true), (35, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 889 then [(206, true), (21, false), (18, false), (174, true), (17, false), (438, false), (24, true), (163, false), (28, false), (33, false), (19, true), (35, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 890 then [(18, false), (17, false), (438, false), (33, false), (31, false), (188, true), (35, false), (36, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 891 then [(17, false), (438, false), (33, false), (31, false), (188, true), (35, false), (36, false), (27, false), (32, false), (30, false), (23, false)] else
  bif i == 892 then [(21, false), (19, true), (18, true), (17, true), (438, false), (33, false), (27, false), (30, false), (23, false)] else
  bif i == 893 then [(19, true), (18, true), (17, true), (438, false), (33, false), (27, false), (30, false), (23, false)] else
  bif i == 894 then [(137, true), (21, true), (18, true), (175, true), (17, true), (27, false), (23, false)] else
  bif i == 895 then [(15, false), (20, false), (19, false), (164, true), (206, true), (27, false), (23, false)] else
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
  bif i == 896 then [(31, true), (16, false), (22, false), (19, false), (188, true), (164, true)] else
  bif i == 897 then [(21, true), (18, true), (17, true), (438, false), (27, false), (23, false)] else
  bif i == 898 then [(284, true), (38, true), (271, false), (32, false), (41, true), (39, true), (40, true), (22, false), (27, false)] else
  bif i == 899 then [(35, false), (264, true), (50, false), (55, false), (45, false), (36, false)] else
  bif i == 900 then [(73, true), (69, false), (68, false), (390, true)] else
  bif i == 901 then [(40, false), (50, false), (185, true), (33, false), (32, false), (197, true), (38, false), (45, false), (37, false)] else
  bif i == 902 then [(19, true), (25, true), (21, true), (167, false), (175, true), (28, false), (36, false), (29, false), (32, false)] else
  bif i == 903 then [(137, true), (6, true), (21, true), (164, false), (175, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 904 then [(34, true), (29, false), (31, false), (200, true), (37, false)] else
  bif i == 905 then [(137, true), (96, false), (16, true), (21, false), (18, false)] else
  bif i == 906 then [(126, true), (116, false), (19, false), (24, false), (29, false)] else
  bif i == 907 then [(14, false), (12, true), (96, true), (128, true), (18, false)] else
  bif i == 908 then [(128, true), (12, true), (96, true), (120, false), (14, true), (16, true), (19, false)] else
  bif i == 909 then [(121, true), (14, true), (16, true), (21, false), (116, false), (19, false)] else
  bif i == 910 then [(117, true), (3, false), (7, false), (12, true), (9, true), (121, false), (130, true), (16, true), (19, false), (24, false), (31, false)] else
  bif i == 911 then [(34, true), (206, true), (31, false), (29, false), (200, true)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 904 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 912 then [(37, true), (282, true), (39, true), (34, false), (41, true), (36, false), (200, true)] else
  bif i == 913 then [(45, true), (282, true), (39, true), (41, true), (36, false)] else
  bif i == 914 then [(63, true), (62, true), (60, true), (46, false), (51, false), (64, true), (410, true)] else
  bif i == 915 then [(58, true), (364, true), (57, true), (64, true)] else
  bif i == 916 then [(57, true), (364, true), (56, true), (64, true)] else
  bif i == 917 then [(67, false), (69, false), (65, false), (390, true), (53, false), (46, false), (60, false)] else
  bif i == 918 then [(29, true), (188, true), (37, false), (40, false), (34, false), (207, true), (33, true)] else
  bif i == 919 then [(30, true), (188, true), (37, false), (40, false), (34, false)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 920 then [(206, true), (32, true), (39, false), (42, false)] else
  bif i == 921 then [(21, true), (168, false), (206, false), (437, false)] else
  bif i == 922 then [(155, true), (16, true), (138, true), (156, true), (25, false), (26, false), (31, false)] else
  bif i == 923 then [(24, true), (22, true), (23, true), (26, false), (206, false), (437, false), (31, false), (29, false), (36, false)] else
  bif i == 924 then [(206, true), (14, false), (24, false), (31, false), (36, false), (19, false)] else
  bif i == 925 then [(24, false), (26, false), (31, false), (36, false), (153, false), (174, false), (156, true), (21, false), (437, false)] else
  bif i == 926 then [(137, true), (25, false), (26, false), (31, false), (36, false), (153, false), (156, true), (21, false)] else
  bif i == 927 then [(12, false), (127, true), (97, true), (13, true), (17, false), (15, false), (116, false), (18, false), (21, false)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 920 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 912 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(206, true), (28, true), (22, false), (25, false), (26, false), (18, false)] else
  bif i == 929 then [(164, false), (169, true), (127, false), (120, false), (23, true), (17, false), (15, false), (19, false), (437, false)] else
  bif i == 930 then [(206, true), (17, false), (27, true), (21, false), (25, false), (24, false), (18, false)] else
  bif i == 931 then [(138, true), (127, false), (120, false), (12, true), (15, false), (19, false)] else
  bif i == 932 then [(31, true), (207, true), (17, false), (27, true), (21, false), (25, false)] else
  bif i == 933 then [(29, false), (207, true), (96, true), (219, false), (206, false), (16, true), (17, false), (12, true), (27, true), (15, false), (21, false), (23, true), (25, false), (24, false), (116, false), (19, false), (155, false)] else
  bif i == 934 then [(207, true), (96, true), (219, false), (206, false), (16, true), (17, false), (12, true), (27, true), (15, false), (21, false), (23, true), (25, false), (24, false), (116, false), (19, false), (155, false)] else
  bif i == 935 then [(35, true), (200, true), (30, false), (197, true), (31, false)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 936 then [(29, true), (168, true), (28, true), (282, true), (208, true), (14, false), (31, false), (96, true), (17, false), (27, true), (15, false), (23, true), (25, false), (24, false), (19, false), (18, false)] else
  bif i == 937 then [(31, false), (173, false), (207, false), (96, true), (16, true), (17, false), (15, false), (21, false), (23, true), (25, false), (24, false), (19, false), (18, false), (155, false)] else
  bif i == 938 then [(34, false), (26, false), (29, false), (130, true), (2, false), (11, true), (9, true), (16, true), (12, true), (21, false), (24, false), (19, false), (18, false)] else
  bif i == 939 then [(189, true), (196, false), (26, false), (33, true), (188, false), (31, true), (173, false), (7, false), (0, false), (110, false), (16, true), (27, true), (21, false), (24, false), (116, false), (19, false)] else
  bif i == 940 then [(26, false), (29, false), (188, false), (31, true), (130, true), (173, false), (96, true), (138, false), (16, true), (17, false), (15, false), (21, false), (25, false), (24, false), (19, false), (18, false)] else
  bif i == 941 then [(139, true), (2, false), (6, false), (110, false), (9, true), (16, true), (13, true), (12, true), (21, false), (19, false), (18, false)] else
  bif i == 942 then [(29, false), (188, false), (31, true), (130, true), (173, false), (168, true), (96, true), (138, false), (16, true), (17, false), (15, false), (21, false), (23, true), (25, false), (24, false), (19, false), (18, false)] else
  bif i == 943 then [(10, false), (45, true), (42, true), (200, true), (28, false), (30, false), (435, true), (168, true), (8, false), (6, false), (1, false), (5, false), (17, false), (15, false), (23, true), (19, false), (18, false)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(173, false), (207, false), (96, true), (138, false), (16, true), (17, false), (15, false), (21, false), (23, true), (25, false), (164, true), (24, false), (19, false), (18, false), (155, false)] else
  bif i == 945 then [(14, false), (31, true), (29, true), (22, false), (26, false), (209, true), (7, false), (0, false), (27, true), (21, false), (18, false)] else
  bif i == 946 then [(28, true), (34, true), (10, false), (31, true), (29, true), (26, false), (163, true), (139, false), (8, false), (5, false), (17, false), (15, false), (21, false), (24, false), (172, false), (18, false)] else
  bif i == 947 then [(10, false), (31, true), (29, true), (26, false), (167, true), (163, true), (139, false), (2, false), (8, false), (6, false), (5, false), (17, false), (15, false), (21, false), (23, true), (24, false), (172, false), (18, false)] else
  bif i == 948 then [(31, true), (29, true), (26, false), (167, true), (163, true), (139, false), (2, false), (8, false), (7, false), (6, false), (0, false), (11, true), (5, false), (9, true), (16, true), (17, false), (15, false), (21, false), (23, true), (24, false), (172, false), (19, false), (18, false)] else
  bif i == 949 then [(140, false), (28, true), (31, false), (29, true), (26, false), (163, true), (8, false), (5, false), (219, false), (17, false), (15, false), (21, false), (24, false), (172, false), (18, false)] else
  bif i == 950 then [(96, true), (219, false), (138, false), (16, true), (17, false), (15, false), (21, false), (23, true), (25, false), (164, true), (24, false), (19, false), (18, false), (155, false)] else
  bif i == 951 then [(9, false), (91, true), (14, false), (24, false), (19, false)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 952 then [(120, true), (16, true), (21, false), (15, false), (19, false), (18, false)] else
  bif i == 953 then [(207, true), (188, false), (30, true), (196, false), (28, true), (25, false)] else
  bif i == 954 then [(127, true), (117, false), (120, false), (15, false), (21, false), (18, false), (26, false), (22, false)] else
  bif i == 955 then [(45, true), (36, false), (41, true), (282, true), (37, true)] else
  bif i == 956 then [(46, false), (41, false), (283, false), (436, true), (271, true)] else
  bif i == 957 then [(296, true), (46, true), (41, false), (271, true)] else
  bif i == 958 then [(41, false), (40, true), (436, true), (38, true), (39, true), (37, true), (271, true)] else
  bif i == 959 then [(51, true), (293, true), (409, true), (308, true), (52, false)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 960 then [(47, true), (296, true), (50, false), (54, false), (52, false)] else
  bif i == 961 then [(220, true), (26, true), (207, false), (32, true), (36, true), (33, true), (31, true), (264, true), (40, true)] else
  bif i == 962 then [(28, true), (36, true), (40, false), (31, true), (208, true), (29, true), (25, false), (45, false)] else
  bif i == 963 then [(175, true), (138, true), (21, true), (27, false), (30, false), (35, false), (28, false), (23, true), (18, true), (163, false), (43, false), (32, false)] else
  bif i == 964 then [(20, false), (16, true), (137, true)] else
  bif i == 965 then [(20, false), (137, true), (28, false), (32, false), (24, false)] else
  bif i == 966 then [(136, true), (35, false), (23, true), (177, true), (26, true), (45, false), (33, false)] else
  bif i == 967 then [(21, false), (28, false), (97, true), (137, true), (25, false), (35, false), (45, false)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 968 then [(16, true), (25, false), (137, true), (35, false), (45, false)] else
  bif i == 969 then [(15, false), (25, false), (176, true), (21, true), (163, false), (18, false), (137, true), (20, true), (35, false), (45, false), (23, true)] else
  bif i == 970 then [(25, false), (176, true), (21, true), (163, false), (18, false), (137, true), (20, true), (35, false), (45, false), (23, true)] else
  bif i == 971 then [(42, true), (276, true), (38, true), (331, true), (304, false), (39, true), (271, false), (40, true), (30, false), (37, true), (8, false), (46, true), (19, false)] else
  bif i == 972 then [(3, true), (9, false), (4, true), (97, true)] else
  bif i == 973 then [(0, true), (4, true), (14, false), (97, true), (137, true)] else
  bif i == 974 then [(184, true), (35, false), (33, false), (37, false)] else
  bif i == 975 then [(435, true), (58, true), (297, false), (296, false), (51, true), (281, false)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 968 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 976 then [(138, true), (109, false), (126, false), (18, false), (9, false), (3, true), (11, false)] else
  bif i == 977 then [(35, true), (30, false), (29, true), (36, true), (207, true)] else
  bif i == 978 then [(30, true), (29, true), (36, true), (207, true)] else
  bif i == 979 then [(51, true), (55, true), (317, true), (70, false), (58, false), (53, true), (54, true), (64, false), (292, false)] else
  bif i == 980 then [(44, true), (329, true), (309, false), (43, true), (50, true)] else
  bif i == 981 then [(397, true), (69, true), (53, false), (67, true), (63, false), (64, false), (58, false)] else
  bif i == 982 then [(71, true), (375, false), (69, true), (398, true), (73, true), (70, false), (63, false), (64, false)] else
  bif i == 983 then [(397, true), (67, true), (378, false), (69, true), (73, true)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 984 then [(275, true), (35, false), (281, true), (45, true)] else
  bif i == 985 then [(73, true), (390, true), (66, false), (65, true), (58, false), (380, true), (61, false), (69, true), (64, false)] else
  bif i == 986 then [(281, true), (275, false), (45, true), (54, false), (49, false), (59, false)] else
  bif i == 987 then [(116, true), (174, true), (21, true), (27, false), (25, true), (188, true)] else
  bif i == 988 then [(19, true), (174, true), (21, true), (25, true)] else
  bif i == 989 then [(156, true), (121, true), (15, true), (116, false), (23, false), (138, true), (5, true), (21, true), (27, false), (36, false), (34, false)] else
  bif i == 990 then [(14, true), (138, true), (5, true), (34, false), (116, false), (23, false), (157, true), (21, true), (27, false)] else
  bif i == 991 then [(18, true), (14, false), (34, false), (188, true), (174, true), (21, true), (25, true)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 984 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 976 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 992 then [(24, false), (156, true), (18, false), (14, false), (138, true), (5, true), (36, false), (34, false), (116, false), (185, true), (19, false), (23, false), (21, true), (27, false)] else
  bif i == 993 then [(20, false), (138, true), (5, true), (36, false), (34, false), (188, true), (174, true), (21, true), (27, false), (25, true)] else
  bif i == 994 then [(138, true), (5, true), (36, false), (34, false), (188, true), (174, true), (21, true), (27, false), (25, true)] else
  bif i == 995 then [(167, true), (28, false), (31, false), (30, false), (34, false), (163, false)] else
  bif i == 996 then [(167, true), (26, false), (14, false), (34, false), (188, true), (19, false), (25, true)] else
  bif i == 997 then [(109, true), (7, false), (8, false), (12, true)] else
  bif i == 998 then [(7, false), (17, true), (116, false), (19, false), (121, true), (128, true), (3, false), (8, false), (12, true), (10, false), (16, false), (6, false)] else
  bif i == 999 then [(27, true), (32, false), (29, true), (200, true), (189, true), (34, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 1000 then [(41, true), (27, false), (36, false), (37, true), (33, false), (21, false), (282, true), (200, true), (34, false)] else
  bif i == 1001 then [(174, true), (21, true), (31, false), (167, false), (23, true), (28, false), (22, false)] else
  bif i == 1002 then [(23, true), (22, true), (174, true), (209, false), (163, false), (31, false), (24, false), (224, true), (18, false), (20, false), (41, false), (37, false), (36, false)] else
  bif i == 1003 then [(109, false), (96, false), (117, false), (21, false), (139, true), (23, false), (24, false), (28, false), (18, false)] else
  bif i == 1004 then [(139, true), (15, true), (13, true), (17, true), (21, false), (26, false), (23, false), (24, false), (18, false), (20, false)] else
  bif i == 1005 then [(48, true), (46, false), (293, true), (52, true), (45, false), (43, false), (57, true), (54, true), (47, true), (41, false), (44, false), (317, true), (281, false), (38, false), (39, false), (435, true), (14, false), (26, false)] else
  bif i == 1006 then [(48, false), (61, true), (52, true), (43, false), (54, true), (34, false), (33, false), (281, false), (38, false), (6, false), (3, false), (435, true), (18, false), (20, false)] else
  bif i == 1007 then [(46, true), (41, false), (271, true), (43, false), (52, true), (45, false), (281, false), (47, true), (38, false), (40, false), (435, true), (33, false), (25, false), (35, false)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 1008 then [(408, true), (55, true), (50, false), (44, false), (52, true), (45, false), (317, true), (34, false), (33, false), (172, true)] else
  bif i == 1009 then [(309, true), (409, true), (49, false), (48, false), (293, true), (53, true), (46, false), (51, false), (43, false), (52, true), (45, false)] else
  bif i == 1010 then [(57, true), (343, false), (52, false), (409, true), (62, true), (56, false), (50, false)] else
  bif i == 1011 then [(174, true), (25, false), (168, false), (164, false), (27, false)] else
  bif i == 1012 then [(174, true), (168, false), (24, true), (164, false), (27, false), (26, true)] else
  bif i == 1013 then [(281, true), (275, false), (46, false), (292, true)] else
  bif i == 1014 then [(282, true), (264, false), (261, false), (42, true), (31, false), (17, false), (23, false), (30, false), (16, false), (24, false)] else
  bif i == 1015 then [(44, false), (97, true), (11, false), (17, false), (26, false), (33, false), (22, false), (35, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 1016 then [(293, true), (58, false), (378, true), (409, true), (308, true), (56, true), (49, true), (46, false)] else
  bif i == 1017 then [(409, true), (308, true), (59, true), (56, true), (297, true), (49, true), (46, false), (305, true)] else
  bif i == 1018 then [(63, false), (57, false), (58, false), (357, true), (64, false), (379, true), (65, true), (53, false), (48, false), (55, false)] else
  bif i == 1019 then [(364, true), (64, false), (379, true), (51, false), (65, true), (53, false), (48, false), (47, false), (55, false), (56, true)] else
  bif i == 1020 then [(69, true), (73, true), (397, true), (67, true), (64, false)] else
  bif i == 1021 then [(63, true), (354, true), (378, true), (397, true), (73, true), (67, true)] else
  bif i == 1022 then [(74, true), (71, false), (69, false), (68, false), (391, true), (73, true)] else
  bif i == 1023 then [(315, true), (304, false), (52, true), (48, true), (53, false), (55, false)] else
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
  bif i == 1024 then [(275, true), (42, true), (47, false), (50, false), (53, false)] else
  bif i == 1025 then [(15, true), (14, true), (29, false), (20, false), (8, true), (17, false), (138, true), (163, true), (22, false), (21, false)] else
  bif i == 1026 then [(29, false), (8, true), (138, true), (19, false), (163, true), (173, true), (22, false), (21, false), (32, false), (196, true), (207, true)] else
  bif i == 1027 then [(163, true), (23, false), (22, false)] else
  bif i == 1028 then [(19, false), (35, false), (29, true), (173, true), (26, false), (25, false), (23, false), (22, false), (21, false), (207, true)] else
  bif i == 1029 then [(35, false), (29, true), (173, true), (26, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1030 then [(29, true), (173, true), (26, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1031 then [(35, true), (27, true), (18, false), (26, false), (25, false), (22, false), (438, false)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 1032 then [(28, false), (173, true), (26, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1033 then [(173, true), (26, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1034 then [(26, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1035 then [(196, false), (18, false), (25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1036 then [(31, true), (188, true), (25, false), (23, false), (21, false)] else
  bif i == 1037 then [(25, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1038 then [(31, false), (206, true), (27, false), (34, true), (28, false), (25, true), (23, false), (21, false), (438, false)] else
  bif i == 1039 then [(206, true), (27, false), (34, true), (28, false), (25, true), (23, false), (175, true), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 1040 then [(27, false), (34, true), (28, false), (25, true), (163, false), (23, false), (220, true), (21, false), (438, false)] else
  bif i == 1041 then [(34, true), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1042 then [(206, false), (34, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1043 then [(18, false), (27, true), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1044 then [(27, true), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1045 then [(24, true), (18, true), (206, true), (28, false), (25, true), (175, true), (21, false), (438, false)] else
  bif i == 1046 then [(137, true), (153, false), (18, true), (27, false), (25, true), (23, false), (175, true), (22, false), (21, false)] else
  bif i == 1047 then [(18, true), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 1048 then [(19, false), (117, false), (122, true), (24, false), (31, false), (18, false), (27, false), (206, true), (34, false), (23, false)] else
  bif i == 1049 then [(164, true), (31, false), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1050 then [(20, false), (15, true), (138, true), (174, true), (206, true), (25, true), (23, false), (22, false), (21, false)] else
  bif i == 1051 then [(16, true), (13, true), (196, false), (15, true), (138, true), (206, true), (22, false)] else
  bif i == 1052 then [(15, true), (138, true), (164, false), (174, true), (18, false), (27, false), (206, true), (34, false), (25, true), (23, false), (22, false), (21, false)] else
  bif i == 1053 then [(174, true), (28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1054 then [(28, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1055 then [(206, true), (15, false), (23, false), (22, false), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1040 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 1056 then [(206, false), (23, false), (22, false), (21, false), (438, false)] else
  bif i == 1057 then [(23, false), (22, false), (21, false), (438, false)] else
  bif i == 1058 then [(25, true), (15, true), (22, false), (21, false), (438, false)] else
  bif i == 1059 then [(138, true), (16, true), (29, false), (32, false), (27, false), (25, false), (15, true), (22, false), (21, false)] else
  bif i == 1060 then [(26, false), (28, true), (19, false), (206, true), (15, true), (22, false), (21, false), (438, false)] else
  bif i == 1061 then [(31, false), (19, false), (206, true), (15, true), (22, false), (21, false), (438, false)] else
  bif i == 1062 then [(31, true), (206, true), (164, true), (21, false)] else
  bif i == 1063 then [(26, true), (19, true), (206, true), (25, false), (164, true), (174, true), (22, false), (21, false)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 1064 then [(206, true), (15, true), (22, false), (21, false), (438, false)] else
  bif i == 1065 then [(31, false), (16, false), (28, true), (138, true), (19, false), (163, true), (15, true), (21, false), (438, false)] else
  bif i == 1066 then [(15, true), (22, false), (21, false), (438, false)] else
  bif i == 1067 then [(31, true), (19, false), (26, false), (22, false), (21, false), (438, false)] else
  bif i == 1068 then [(188, false), (8, true), (153, true), (173, true), (138, true), (28, true), (163, true), (19, false), (15, false), (22, false), (21, false), (207, true)] else
  bif i == 1069 then [(173, true), (138, true), (17, false), (163, true), (19, false), (26, false), (22, false), (21, false), (438, false)] else
  bif i == 1070 then [(138, true), (17, false), (163, true), (19, false), (26, false), (22, false), (21, false), (438, false)] else
  bif i == 1071 then [(218, true), (28, true), (25, false), (31, false), (26, false), (15, false), (172, false), (22, false), (197, true)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 1072 then [(163, true), (19, false), (26, false), (22, false), (21, false), (438, false)] else
  bif i == 1073 then [(137, true), (26, false), (22, false), (21, false)] else
  bif i == 1074 then [(25, false), (156, true), (206, true), (31, false), (19, false), (26, false), (15, false), (22, false)] else
  bif i == 1075 then [(19, false), (26, false), (22, false), (21, false), (438, false)] else
  bif i == 1076 then [(26, false), (22, false), (21, false), (438, false)] else
  bif i == 1077 then [(156, false), (36, false), (22, false), (21, false), (438, false)] else
  bif i == 1078 then [(137, true), (20, false), (18, false), (157, true), (22, false), (21, false)] else
  bif i == 1079 then [(156, true), (19, true), (22, false), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 1080 then [(156, false), (22, false), (21, false), (438, false)] else
  bif i == 1081 then [(164, true), (19, false), (156, true), (206, true), (26, true), (15, false), (22, false), (21, false)] else
  bif i == 1082 then [(22, false), (21, false), (438, false)] else
  bif i == 1083 then [(137, true), (17, true), (15, false), (116, false), (125, false), (19, false), (21, false)] else
  bif i == 1084 then [(15, false), (125, false), (23, false), (164, false), (19, false), (21, false), (438, false)] else
  bif i == 1085 then [(174, true), (15, true), (138, true), (23, false), (168, false), (164, false), (19, false), (21, false)] else
  bif i == 1086 then [(164, false), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1087 then [(137, true), (23, false), (15, true), (36, false), (31, false), (164, true), (19, false), (156, true), (21, false)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1056 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 1088 then [(17, false), (23, false), (15, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1089 then [(25, true), (28, false), (173, true), (16, true), (26, false), (17, true), (219, true), (164, true), (139, true)] else
  bif i == 1090 then [(18, false), (196, true), (25, false), (16, true), (26, false), (17, true), (23, false), (15, true), (206, true), (438, false)] else
  bif i == 1091 then [(26, false), (23, false), (15, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1092 then [(16, true), (14, true), (29, false), (24, false), (25, false), (17, true), (15, true), (19, false), (139, true)] else
  bif i == 1093 then [(122, false), (16, false), (88, true), (30, false), (28, false), (24, false), (25, false), (163, false), (174, true), (23, false), (21, false), (438, false)] else
  bif i == 1094 then [(23, false), (15, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1095 then [(26, true), (117, false), (23, true), (31, false), (164, true), (206, true), (19, false), (22, true), (438, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 1096 then [(17, true), (23, true), (15, true), (164, true), (206, true), (19, false), (21, false), (438, false)] else
  bif i == 1097 then [(26, false), (15, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1098 then [(15, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1099 then [(26, true), (17, false), (23, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1100 then [(24, false), (16, true), (138, true), (15, false), (31, false), (206, true), (19, false), (156, true), (21, false)] else
  bif i == 1101 then [(17, false), (23, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1102 then [(24, true), (16, true), (26, false), (174, true), (23, true), (31, false), (164, true), (156, true), (22, true), (438, false)] else
  bif i == 1103 then [(26, false), (23, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1096 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 1104 then [(23, true), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1105 then [(26, true), (174, true), (116, false), (23, false), (15, false), (31, false), (164, true), (206, true), (19, false), (438, false)] else
  bif i == 1106 then [(24, false), (206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1107 then [(206, true), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1108 then [(163, false), (206, false), (21, false), (438, false)] else
  bif i == 1109 then [(23, false), (138, true), (26, false), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1110 then [(173, true), (23, true), (138, true), (26, false), (25, false), (24, false), (19, false), (21, false), (438, false)] else
  bif i == 1111 then [(220, false), (25, false), (19, false), (438, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 1112 then [(155, false), (26, false), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1113 then [(12, false), (13, true), (122, true), (20, false), (18, false), (17, true), (24, false), (21, false)] else
  bif i == 1114 then [(13, true), (20, false), (18, false), (17, true), (26, false), (206, false), (21, false), (438, false)] else
  bif i == 1115 then [(138, true), (26, false), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1116 then [(26, false), (19, false), (156, true), (21, false), (438, false)] else
  bif i == 1117 then [(19, false), (156, true), (438, false), (21, false)] else
  bif i == 1118 then [(164, true), (27, false), (23, false), (188, true), (26, true), (18, false), (21, false)] else
  bif i == 1119 then [(13, false), (23, false), (26, true), (156, true), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1112 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 1120 then [(23, false), (26, true), (156, true), (21, false), (438, false)] else
  bif i == 1121 then [(26, true), (156, true), (21, false), (438, false)] else
  bif i == 1122 then [(23, true), (156, true), (21, false), (438, false)] else
  bif i == 1123 then [(206, true), (16, true), (24, false), (23, false), (26, false), (20, false), (18, false), (156, true), (21, false), (139, true)] else
  bif i == 1124 then [(206, false), (26, false), (220, true), (19, true), (438, false)] else
  bif i == 1125 then [(164, true), (138, true), (24, true), (206, true), (23, false), (26, false), (20, false), (18, false), (21, false)] else
  bif i == 1126 then [(156, true), (21, false), (438, false)] else
  bif i == 1127 then [(24, false), (18, false), (23, false), (26, false), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 1128 then [(18, false), (23, false), (26, false), (21, false), (438, false)] else
  bif i == 1129 then [(24, true), (23, false), (26, false), (21, false), (438, false)] else
  bif i == 1130 then [(137, true), (29, false), (31, false), (16, true), (24, false), (23, false), (21, false)] else
  bif i == 1131 then [(206, true), (23, false), (26, false), (21, false), (438, false)] else
  bif i == 1132 then [(23, false), (26, false), (21, false), (438, false)] else
  bif i == 1133 then [(206, false), (167, false), (21, false), (438, false)] else
  bif i == 1134 then [(24, false), (157, true), (153, false), (17, false), (15, false), (10, false), (12, false), (116, false), (31, false), (36, false), (206, true), (137, true), (21, false)] else
  bif i == 1135 then [(26, false), (21, false), (438, false)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1128 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 1136 then [(21, false), (438, false)] else
  bif i == 1137 then [(26, true), (23, false), (164, true), (137, true), (116, false), (18, false), (206, true)] else
  bif i == 1138 then [(20, true), (167, false), (206, true), (438, false)] else
  bif i == 1139 then [(15, true), (137, true), (163, false), (26, false), (20, false), (157, true), (168, true), (175, true), (21, true)] else
  bif i == 1140 then [(137, true), (24, true), (26, false), (20, false), (157, true), (168, true), (175, true), (206, true), (21, true)] else
  bif i == 1141 then [(23, true), (25, false), (174, true), (163, false), (26, false), (167, false), (168, true), (206, true), (21, true)] else
  bif i == 1142 then [(25, false), (24, true), (26, false), (167, false), (206, true), (438, false)] else
  bif i == 1143 then [(24, true), (26, false), (167, false), (206, true), (438, false)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 1144 then [(23, false), (25, true), (26, false), (167, false), (206, true), (438, false)] else
  bif i == 1145 then [(25, true), (26, false), (167, false), (206, true), (438, false)] else
  bif i == 1146 then [(137, true), (23, true), (15, true), (24, false), (31, false), (36, false), (20, false), (157, true), (175, true), (206, true), (21, true)] else
  bif i == 1147 then [(156, true), (15, true), (24, false), (31, false), (36, false), (138, true), (206, true), (21, true)] else
  bif i == 1148 then [(26, false), (167, false), (206, true), (438, false)] else
  bif i == 1149 then [(15, true), (31, false), (24, false), (167, false), (206, true), (438, false)] else
  bif i == 1150 then [(35, false), (15, false), (36, false), (25, false), (24, false), (20, false), (206, true)] else
  bif i == 1151 then [(31, false), (25, false), (24, false), (167, false), (206, true), (438, false)] else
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
  bif i == 1152 then [(25, false), (24, false), (167, false), (206, true), (438, false)] else
  bif i == 1153 then [(31, true), (24, false), (167, false), (206, true), (438, false)] else
  bif i == 1154 then [(27, false), (34, false), (15, false), (31, false), (23, false), (25, true), (20, false), (157, true), (438, false)] else
  bif i == 1155 then [(137, true), (125, false), (8, true), (23, false), (20, false)] else
  bif i == 1156 then [(24, false), (167, false), (206, true), (438, false)] else
  bif i == 1157 then [(167, false), (206, true), (438, false)] else
  bif i == 1158 then [(26, false), (22, false), (13, true), (23, false), (157, true), (20, false), (25, false), (206, true), (438, false)] else
  bif i == 1159 then [(22, false), (13, true), (23, false), (157, true), (20, false), (25, false), (206, true), (438, false)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 1160 then [(18, false), (121, false), (117, false), (31, false), (29, false), (36, false), (26, false), (24, false), (32, true), (27, true), (30, false), (23, false), (20, false), (25, false), (167, true), (438, false)] else
  bif i == 1161 then [(13, true), (23, false), (157, true), (20, false), (25, false), (206, true), (438, false)] else
  bif i == 1162 then [(22, true), (138, true), (19, false), (23, false), (20, false), (25, false), (167, true), (206, true)] else
  bif i == 1163 then [(23, false), (219, true), (20, false), (25, false), (206, true), (438, false)] else
  bif i == 1164 then [(219, true), (20, false), (25, false), (206, true), (438, false)] else
  bif i == 1165 then [(28, true), (12, false), (17, false), (25, false), (167, true), (206, true)] else
  bif i == 1166 then [(20, false), (25, false), (206, true), (438, false)] else
  bif i == 1167 then [(22, false), (137, true), (12, false), (17, false), (23, false), (25, false), (206, true)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 1168 then [(137, true), (12, false), (17, false), (23, false), (138, true), (20, true), (25, false), (167, true), (175, true), (206, true), (21, true)] else
  bif i == 1169 then [(22, true), (18, false), (12, false), (30, false), (167, true), (206, true)] else
  bif i == 1170 then [(12, false), (17, false), (23, false), (25, false), (206, true), (438, false)] else
  bif i == 1171 then [(196, true), (22, false), (28, false), (25, false), (164, true), (206, true)] else
  bif i == 1172 then [(36, false), (196, false), (17, false), (35, false), (33, false), (30, false), (23, false), (206, true), (438, false)] else
  bif i == 1173 then [(22, false), (17, false), (23, false), (25, false), (206, true), (438, false)] else
  bif i == 1174 then [(17, false), (23, false), (25, false), (206, true), (438, false)] else
  bif i == 1175 then [(22, true), (17, true), (30, false), (28, false), (23, false), (20, true), (206, true), (438, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 1176 then [(23, false), (25, false), (206, true), (438, false)] else
  bif i == 1177 then [(25, false), (206, true), (438, false)] else
  bif i == 1178 then [(17, true), (206, true), (438, false)] else
  bif i == 1179 then [(174, true), (18, false), (17, false), (34, false), (138, true), (36, false), (25, true), (167, true), (188, true), (21, true)] else
  bif i == 1180 then [(18, false), (206, true), (438, false)] else
  bif i == 1181 then [(206, true), (438, false)] else
  bif i == 1182 then [(25, true), (438, false)] else
  bif i == 1183 then [(163, false), (438, false)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1176 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 1184 then [(173, true), (438, false)] else
  bif i == 1185 then [(438, false)] else
  bif i == 1186 then [(334, false)] else
  bif i == 1187 then [(117, false), (31, false), (24, false), (138, true), (14, true), (17, false)] else
  bif i == 1188 then [(96, true), (106, false), (110, true), (31, false), (24, false), (17, false)] else
  bif i == 1189 then [(207, true), (185, true), (27, true), (24, false), (138, true), (29, true), (14, true), (20, false), (17, false), (25, false)] else
  bif i == 1190 then [(9, false), (11, false), (2, false), (7, false), (5, false), (121, true), (30, false), (20, false), (23, false)] else
  bif i == 1191 then [(208, true), (35, true), (189, false), (28, true), (30, false), (31, false), (27, true)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 1192 then [(200, true), (35, true), (30, false), (31, false)] else
  bif i == 1193 then [(34, false), (276, true), (282, true), (16, false), (12, false), (1, false), (7, false), (30, false), (23, false), (25, false)] else
  bif i == 1194 then [(7, true), (12, false), (88, true), (24, false), (138, true), (14, true), (20, false)] else
  bif i == 1195 then [(106, false), (10, true), (127, true), (14, true), (138, true)] else
  bif i == 1196 then [(208, true), (197, false), (30, false), (188, false), (27, true), (24, false), (26, false)] else
  bif i == 1197 then [(282, true), (38, true), (30, false), (16, false), (261, false), (43, true), (23, false)] else
  bif i == 1198 then [(209, false), (223, true), (435, false), (173, false)] else
  bif i == 1199 then [(96, true), (110, true), (16, false), (31, false), (24, false), (20, false), (17, false)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1192 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 1200 then [(283, false), (315, false), (296, false), (436, true)] else
  bif i == 1201 then [(293, false), (316, true), (37, false), (304, false), (32, false), (46, true), (42, false)] else
  bif i == 1202 then [(10, false), (97, true), (15, false), (31, false), (24, false), (20, false), (17, false), (25, false)] else
  bif i == 1203 then [(282, true), (37, true), (45, true), (39, true)] else
  bif i == 1204 then [(207, true), (29, true), (27, true), (20, false), (25, false), (15, false)] else
  bif i == 1205 then [(138, true), (120, false), (126, false), (16, true), (6, true), (20, false), (23, false), (15, false)] else
  bif i == 1206 then [(121, false), (128, true), (139, true), (15, false), (12, true), (20, false)] else
  bif i == 1207 then [(33, true), (24, false), (28, false), (200, true), (20, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 1208 then [(139, true), (106, false), (18, false), (19, false), (25, false), (11, false), (120, false), (126, false), (20, false), (13, false), (23, false), (15, false)] else
  bif i == 1209 then [(16, false), (26, false), (109, true), (19, false), (97, true), (11, false), (21, false), (15, false)] else
  bif i == 1210 then [(283, false), (293, true), (47, true), (50, false), (436, true), (48, true)] else
  bif i == 1211 then [(59, true), (63, false), (62, false), (409, true), (57, false), (58, true), (54, false), (50, false)] else
  bif i == 1212 then [(63, false), (61, true), (409, true), (57, false), (58, true), (45, false), (52, false), (54, false), (50, false)] else
  bif i == 1213 then [(61, true), (409, true), (57, false), (45, false), (42, false), (52, false), (54, false), (46, false), (50, false)] else
  bif i == 1214 then [(73, true), (56, false), (59, false), (64, false), (58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1215 then [(378, true), (73, false), (374, false), (61, false), (64, false), (57, false)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1208 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1184 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 1216 then [(390, true), (73, false), (56, false), (59, false), (357, true), (64, false), (63, false), (379, true), (62, false), (57, false), (52, false), (54, false)] else
  bif i == 1217 then [(59, false), (64, false), (63, false), (58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1218 then [(64, false), (63, false), (58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1219 then [(346, false), (353, false), (63, false), (409, true), (57, false), (54, false)] else
  bif i == 1220 then [(63, false), (58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1221 then [(59, false), (58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1222 then [(58, true), (409, true), (57, false), (52, false), (54, false)] else
  bif i == 1223 then [(20, true), (116, false), (24, false), (174, true), (127, true), (29, false), (34, false), (121, true), (164, false), (106, false)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 1224 then [(21, true), (34, false), (174, true), (24, false), (138, true), (116, false), (29, false), (25, true), (26, true)] else
  bif i == 1225 then [(155, true), (34, false), (23, false), (18, false), (24, false), (138, true), (29, false)] else
  bif i == 1226 then [(34, false), (174, true), (24, false), (138, true), (116, false), (29, false), (25, true), (26, true)] else
  bif i == 1227 then [(16, false), (22, false), (127, true), (13, false), (14, true), (97, true), (19, false), (23, false), (18, false)] else
  bif i == 1228 then [(12, true), (7, false), (109, true), (97, true), (16, false), (19, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1229 then [(12, false), (109, true), (97, true), (16, false), (14, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1230 then [(127, true), (13, true), (16, false), (14, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1231 then [(96, true), (16, false), (14, false), (116, false), (23, false), (18, false), (138, true)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1224 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 1232 then [(14, false), (11, true), (127, true), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1233 then [(11, true), (127, true), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1234 then [(7, false), (109, true), (97, true), (117, true), (11, false), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1235 then [(14, true), (127, true), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1236 then [(8, false), (0, false), (6, false), (126, true), (7, true), (13, false), (14, false), (11, false), (16, false), (98, true), (23, false), (18, false), (156, true)] else
  bif i == 1237 then [(3, true), (80, true), (6, false), (126, true), (7, true), (14, false), (11, false), (16, false), (98, true), (18, false), (156, true)] else
  bif i == 1238 then [(0, false), (6, false), (126, true), (7, true), (13, false), (14, false), (11, false), (16, false), (19, false), (98, true), (174, true), (164, false)] else
  bif i == 1239 then [(6, false), (126, true), (7, true), (13, false), (14, false), (11, false), (16, false), (19, false), (98, true), (174, true), (164, false)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 1240 then [(7, true), (127, true), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1241 then [(127, true), (16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1242 then [(16, false), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1243 then [(11, false), (96, true), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1244 then [(96, true), (19, false), (174, true), (138, true), (164, false)] else
  bif i == 1245 then [(13, true), (11, true), (16, true), (23, false), (156, true), (138, true)] else
  bif i == 1246 then [(12, false), (9, false), (20, false), (17, false), (15, false), (13, false), (7, false), (22, false), (19, false), (23, false), (18, false), (138, true)] else
  bif i == 1247 then [(12, true), (20, false), (17, false), (13, false), (11, true), (116, false), (23, false), (18, false), (138, true)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1232 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 1248 then [(117, true), (11, true), (127, true), (22, false), (16, true), (19, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1249 then [(11, true), (127, true), (22, false), (16, true), (19, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1250 then [(13, false), (127, true), (22, false), (16, true), (19, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1251 then [(17, true), (11, false), (127, true), (16, true), (19, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1252 then [(121, true), (17, false), (13, true), (11, false), (16, true), (23, false), (156, true)] else
  bif i == 1253 then [(127, true), (22, false), (138, true), (16, true), (19, false), (23, false), (18, false), (156, true)] else
  bif i == 1254 then [(19, false), (174, true), (138, true), (164, false)] else
  bif i == 1255 then [(17, false), (11, false), (127, true), (16, true), (22, false), (20, false), (23, false), (18, false), (138, true)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 1256 then [(11, false), (127, true), (16, true), (22, false), (20, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1257 then [(17, true), (11, true), (127, true), (16, true), (21, false), (20, false), (18, false), (138, true)] else
  bif i == 1258 then [(127, true), (16, true), (22, false), (21, false), (20, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1259 then [(16, true), (22, false), (21, false), (20, false), (23, false), (18, false), (156, true), (138, true)] else
  bif i == 1260 then [(96, true), (14, true), (16, false), (22, false), (21, false), (20, false), (23, false), (18, false), (138, true)] else
  bif i == 1261 then [(13, true), (121, true), (11, true), (127, true), (14, true), (21, false), (18, false)] else
  bif i == 1262 then [(109, false), (13, false), (11, true), (127, true), (14, true), (22, false), (23, false), (18, false), (138, true)] else
  bif i == 1263 then [(11, true), (127, true), (14, true), (22, false), (21, false), (23, false), (18, false), (138, true)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 1264 then [(15, true), (13, false), (117, true), (14, true), (16, false), (21, false), (20, false), (23, false), (18, false), (138, true)] else
  bif i == 1265 then [(116, false), (15, false), (11, false), (127, true), (14, true), (16, false), (21, false), (20, false), (23, false), (18, false), (138, true)] else
  bif i == 1266 then [(109, true), (5, false), (17, false), (15, false), (13, false), (11, false), (16, false), (22, false), (21, false), (20, false), (98, true), (23, false), (18, false), (174, true), (99, true)] else
  bif i == 1267 then [(5, false), (13, false), (14, true), (16, false), (22, false), (21, false), (20, false), (23, false), (18, false), (174, true), (138, true)] else
  bif i == 1268 then [(97, true), (5, true), (13, false), (11, false), (16, false), (21, false), (23, false), (18, false)] else
  bif i == 1269 then [(13, false), (174, true), (138, true), (164, false)] else
  bif i == 1270 then [(5, true), (120, false), (14, true), (16, false), (22, false), (21, false), (20, false), (23, false), (18, false), (138, true)] else
  bif i == 1271 then [(126, true), (120, false), (14, true), (21, false), (18, false)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 1272 then [(174, true), (138, true), (164, false)] else
  bif i == 1273 then [(121, false), (97, true), (21, false), (16, false), (138, true)] else
  bif i == 1274 then [(11, false), (15, false), (97, true), (120, false), (21, false), (20, false), (18, false), (16, false), (138, true)] else
  bif i == 1275 then [(14, true), (13, true), (21, false), (20, false), (18, false), (16, false), (138, true)] else
  bif i == 1276 then [(13, true), (21, false), (20, false), (18, false), (16, false), (138, true)] else
  bif i == 1277 then [(106, false), (17, false), (109, true), (11, false), (97, true), (13, false), (21, false)] else
  bif i == 1278 then [(30, false), (38, true), (265, true), (10, false), (3, false), (12, false), (0, false), (21, false), (20, false)] else
  bif i == 1279 then [(308, false), (292, false), (315, true), (329, true), (40, true), (38, true), (39, true), (27, false), (7, false), (17, false)] else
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
  bif i == 1280 then [(49, false), (37, false), (276, true), (44, true), (35, false), (28, false), (33, false), (21, false)] else
  bif i == 1281 then [(51, true), (343, false), (409, true), (308, true)] else
  bif i == 1282 then [(329, true), (47, true), (264, true), (54, true), (51, true), (45, false), (36, false), (35, false), (49, true), (48, true)] else
  bif i == 1283 then [(32, true), (31, false), (201, true), (27, false), (34, true), (29, false)] else
  bif i == 1284 then [(17, true), (126, true), (21, false), (27, false), (3, false)] else
  bif i == 1285 then [(7, true), (5, true), (11, false), (16, false), (98, true), (21, false)] else
  bif i == 1286 then [(12, true), (17, false), (16, false), (126, true), (116, false), (138, true), (21, false)] else
  bif i == 1287 then [(11, false), (7, true), (17, false), (16, false), (126, true), (98, true), (116, false), (21, false)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 1288 then [(126, true), (15, true), (138, true), (21, false), (22, false), (27, false)] else
  bif i == 1289 then [(5, true), (10, false), (7, true), (12, false), (116, false), (138, true)] else
  bif i == 1290 then [(7, true), (11, true), (12, false), (17, false), (116, false), (138, true), (21, false)] else
  bif i == 1291 then [(42, true), (39, true), (30, false), (44, true), (25, false), (282, true), (32, false), (35, false)] else
  bif i == 1292 then [(63, true), (364, true), (50, false), (56, true), (36, false), (43, false)] else
  bif i == 1293 then [(45, true), (435, true), (39, true), (43, true), (36, false), (35, false), (32, false)] else
  bif i == 1294 then [(281, false), (49, true), (45, false), (330, true), (435, true), (46, true), (35, false), (47, true), (40, false)] else
  bif i == 1295 then [(281, true), (271, false), (39, true), (31, false), (36, false), (25, false), (19, false)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 1296 then [(48, true), (317, true), (46, true), (40, false), (49, true), (45, false), (435, true), (281, false), (35, false)] else
  bif i == 1297 then [(297, false), (52, true), (48, false), (435, true), (281, false)] else
  bif i == 1298 then [(46, true), (40, false), (44, false), (49, true), (41, false), (45, false), (435, true), (281, false), (271, false), (261, false), (35, false), (31, false), (36, false)] else
  bif i == 1299 then [(48, false), (297, true), (51, true), (46, false), (40, false), (44, false), (49, true), (45, false), (435, true), (281, false), (35, false), (36, false)] else
  bif i == 1300 then [(297, true), (51, true), (46, false), (40, false), (44, false), (49, true), (41, false), (45, false), (435, true), (281, false), (35, false), (36, false)] else
  bif i == 1301 then [(40, false), (44, false), (49, true), (41, false), (45, false), (435, true), (281, false), (271, false), (39, true), (35, false), (31, false), (37, false), (36, false)] else
  bif i == 1302 then [(297, false), (51, true), (38, false), (45, false), (435, true), (281, false), (31, false)] else
  bif i == 1303 then [(46, false), (42, false), (47, true), (38, false), (44, false), (49, true), (41, false), (45, false), (435, true), (281, false), (31, false), (36, false)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 1304 then [(44, false), (49, true), (41, false), (45, false), (435, true), (281, false), (271, false), (39, true), (35, false), (31, false), (37, false), (36, false)] else
  bif i == 1305 then [(297, false), (48, false), (47, false), (38, false), (42, false), (45, false), (435, true), (281, false), (31, false), (37, false)] else
  bif i == 1306 then [(52, false), (54, true), (409, true), (55, true), (48, false), (47, false), (46, true), (38, false), (42, false), (45, false), (435, true), (281, false), (31, false), (37, false)] else
  bif i == 1307 then [(54, true), (409, true), (55, true), (50, false), (48, false), (310, true), (47, false), (46, true), (38, false), (42, false), (45, false), (435, true), (281, false), (31, false), (37, false)] else
  bif i == 1308 then [(46, true), (40, false), (38, false), (42, false), (49, true), (45, false), (435, true), (281, false), (35, false), (31, false), (37, false)] else
  bif i == 1309 then [(54, false), (52, true), (47, false), (48, false), (46, false), (38, false), (42, false), (41, false), (45, false), (435, true), (281, false), (31, false), (36, false)] else
  bif i == 1310 then [(52, true), (47, false), (48, false), (46, false), (40, false), (38, false), (42, false), (41, false), (45, false), (435, true), (281, false), (35, false), (31, false), (36, false)] else
  bif i == 1311 then [(55, true), (54, true), (310, true), (57, true), (59, true), (52, false), (48, false), (51, true), (41, false), (435, true), (281, false), (31, false), (36, false)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1304 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 1312 then [(54, true), (329, true), (57, true), (59, true), (52, false), (48, false), (46, false), (44, true), (41, false), (45, false), (435, true), (281, false), (43, true), (25, false), (35, false), (31, false), (36, false)] else
  bif i == 1313 then [(47, false), (48, false), (38, false), (42, false), (45, false), (435, true), (281, false), (43, true), (25, false), (35, false), (31, false), (37, false), (36, false), (33, false)] else
  bif i == 1314 then [(47, true), (297, true), (51, true), (46, false), (40, false), (38, false), (42, false), (49, true), (41, false), (45, false), (435, true), (281, false), (35, false), (37, false)] else
  bif i == 1315 then [(45, false), (435, true), (25, false), (35, false), (31, false), (37, false), (36, false), (33, false), (19, false)] else
  bif i == 1316 then [(435, true), (25, false), (35, false), (31, false), (37, false), (36, false), (33, false), (19, false)] else
  bif i == 1317 then [(282, true), (45, true), (43, true), (39, true), (36, false)] else
  bif i == 1318 then [(52, false), (50, false), (409, true), (57, true), (49, false), (55, false), (46, false)] else
  bif i == 1319 then [(308, true), (305, true), (51, true), (50, false), (52, false), (409, true), (46, false)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 1320 then [(308, true), (41, false), (50, false), (52, false), (36, false), (409, true), (46, false)] else
  bif i == 1321 then [(343, false), (57, false), (51, false), (44, false), (41, false), (52, false), (36, false), (409, true), (46, false)] else
  bif i == 1322 then [(57, false), (51, false), (40, false), (44, false), (41, false), (52, false), (36, false), (409, true), (46, false)] else
  bif i == 1323 then [(51, false), (40, false), (44, false), (41, false), (52, false), (36, false), (409, true), (46, false)] else
  bif i == 1324 then [(56, true), (64, true), (409, true), (69, true), (49, false), (41, false)] else
  bif i == 1325 then [(271, true), (47, false), (49, false), (41, false)] else
  bif i == 1326 then [(378, false), (386, false), (62, false), (59, true), (66, false), (65, false), (397, true), (409, true), (49, false), (41, false)] else
  bif i == 1327 then [(40, false), (185, true), (58, false), (70, false), (67, false), (50, false), (60, false), (49, false)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1320 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 1328 then [(409, true), (50, false), (44, false), (64, true), (56, false), (46, false), (61, true), (51, false)] else
  bif i == 1329 then [(58, false), (65, false), (272, true), (47, false), (396, true), (50, false), (44, false), (42, false), (51, false), (49, false)] else
  bif i == 1330 then [(315, true), (305, false), (47, true), (51, false)] else
  bif i == 1331 then [(365, true), (57, true), (272, true), (58, true), (43, true), (54, false), (296, true), (63, true), (61, true), (46, false)] else
  bif i == 1332 then [(74, true), (397, true), (68, true), (70, true)] else
  bif i == 1333 then [(39, true), (42, true), (40, true), (284, true), (45, false), (271, false), (49, false), (33, false), (38, true)] else
  bif i == 1334 then [(61, false), (379, true), (46, false), (51, false), (68, true), (63, false), (56, false)] else
  bif i == 1335 then [(261, false), (282, true), (271, false), (45, false), (49, false), (33, false), (38, true)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 1336 then [(208, true), (36, true), (34, true), (27, true), (35, true)] else
  bif i == 1337 then [(60, false), (397, true), (70, true), (68, true), (46, false), (53, false), (74, false), (63, false)] else
  bif i == 1338 then [(51, false), (50, false), (53, false), (54, false), (316, true), (328, true), (48, true), (38, true), (304, false), (47, true)] else
  bif i == 1339 then [(386, false), (397, true), (70, true), (68, true), (63, false)] else
  bif i == 1340 then [(69, false), (71, false), (60, false), (73, false), (72, false), (379, true), (68, true), (63, false)] else
  bif i == 1341 then [(207, true), (63, false), (34, true), (33, true), (45, false), (54, false)] else
  bif i == 1342 then [(378, true), (72, false), (60, false), (68, true), (63, false)] else
  bif i == 1343 then [(42, true), (45, true), (39, false), (38, true), (35, false), (282, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1336 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1328 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 1344 then [(411, true), (60, true), (58, true), (61, true), (59, true), (52, false), (56, true)] else
  bif i == 1345 then [(411, true), (58, true), (61, true), (59, true), (48, false), (52, false), (304, true), (56, true), (45, false), (42, false), (50, false)] else
  bif i == 1346 then [(208, false), (222, true), (164, false), (173, false), (435, false)] else
  bif i == 1347 then [(30, false), (138, true), (17, true), (16, true), (60, false), (45, false)] else
  bif i == 1348 then [(139, true), (13, true), (96, true), (17, true), (16, true), (15, true)] else
  bif i == 1349 then [(206, true), (18, false), (23, false), (19, false), (38, false)] else
  bif i == 1350 then [(96, true), (17, true), (16, true), (139, true), (18, false), (15, true), (23, false)] else
  bif i == 1351 then [(13, false), (109, true), (9, false), (97, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 1352 then [(17, true), (16, true), (15, true), (139, true), (18, false), (23, false)] else
  bif i == 1353 then [(7, false), (97, true), (10, false), (9, false), (109, true), (13, true), (22, false), (17, false), (117, false), (139, true), (18, false)] else
  bif i == 1354 then [(97, true), (10, false), (9, false), (109, true), (13, true), (22, false), (17, false), (117, false), (139, true), (18, false)] else
  bif i == 1355 then [(10, false), (9, false), (109, true), (13, true), (22, false), (17, false), (117, false), (139, true), (18, false)] else
  bif i == 1356 then [(10, true), (128, true), (13, true), (22, false), (17, false), (117, false), (139, true)] else
  bif i == 1357 then [(128, true), (13, true), (22, false), (17, false), (117, false), (139, true), (18, false)] else
  bif i == 1358 then [(13, true), (22, false), (17, false), (117, false), (116, false), (139, true), (18, false)] else
  bif i == 1359 then [(14, true), (9, true), (13, false), (22, false), (17, false), (117, false), (139, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1352 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 1360 then [(6, true), (11, false), (97, true), (14, false), (17, false)] else
  bif i == 1361 then [(9, true), (13, false), (22, false), (17, false), (117, false), (139, true), (18, false), (23, false)] else
  bif i == 1362 then [(97, true), (9, false), (13, false), (17, false), (18, false), (23, false)] else
  bif i == 1363 then [(12, true), (14, false), (127, true), (9, false), (13, false), (22, false), (17, false), (98, true), (117, false), (156, true), (18, false), (23, false)] else
  bif i == 1364 then [(10, false), (5, true), (12, false), (14, false), (13, false), (17, false), (98, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1365 then [(27, true), (11, false), (207, true), (13, false), (17, false), (18, false), (23, false)] else
  bif i == 1366 then [(5, true), (12, false), (14, false), (207, true), (109, true), (13, false), (17, false), (98, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1367 then [(7, true), (6, true), (1, true), (13, false), (98, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 1368 then [(14, false), (207, true), (127, true), (9, false), (13, false), (17, false), (98, true), (117, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1369 then [(207, true), (127, true), (23, false), (9, false), (13, false), (17, false), (98, true), (117, false), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1370 then [(16, true), (15, true), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1371 then [(117, false), (13, false), (17, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1372 then [(138, true), (127, true), (5, true), (97, false), (21, false), (13, false), (22, false), (17, false), (16, false), (116, false), (156, true), (18, false), (23, false)] else
  bif i == 1373 then [(6, true), (8, false), (27, false), (11, false), (98, true), (207, true), (9, false), (13, false), (16, false), (18, false), (23, false)] else
  bif i == 1374 then [(8, false), (27, false), (11, false), (98, true), (207, true), (5, true), (9, false), (21, false), (13, false), (16, false), (18, false), (23, false)] else
  bif i == 1375 then [(8, true), (12, false), (98, true), (5, true), (9, false), (17, false), (24, true), (175, true), (25, true), (26, true)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1368 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1360 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 1376 then [(12, false), (98, true), (5, true), (9, false), (13, false), (17, false), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1377 then [(11, true), (12, true), (127, true), (13, false), (22, false), (16, false), (116, false), (156, true), (18, false)] else
  bif i == 1378 then [(98, true), (207, true), (127, true), (9, false), (21, false), (13, false), (17, false), (16, false), (116, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1379 then [(8, true), (7, true), (11, false), (12, false), (5, true), (9, false), (21, false), (16, false), (99, true)] else
  bif i == 1380 then [(80, true), (3, true), (28, true), (27, false), (207, true), (9, false), (16, false), (18, false), (23, false)] else
  bif i == 1381 then [(9, false), (13, false), (17, false), (15, true), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1382 then [(0, true), (127, true), (91, true), (3, true), (8, false), (11, false), (81, true), (21, false), (17, false), (16, false), (116, false), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1383 then [(106, false), (127, true), (9, true), (13, false), (22, false), (17, false), (16, false), (116, false), (156, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 1384 then [(80, false), (8, false), (27, false), (11, false), (9, true), (21, false), (13, false), (17, false), (16, false), (116, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1385 then [(12, false), (6, true), (0, false), (92, true), (27, false), (22, false), (17, false), (16, false)] else
  bif i == 1386 then [(8, false), (27, false), (11, false), (9, true), (21, false), (13, false), (17, false), (16, false), (116, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1387 then [(11, false), (207, true), (9, true), (21, false), (13, false), (17, false), (16, false), (116, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1388 then [(13, false), (17, false), (15, true), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1389 then [(110, false), (10, false), (13, true), (22, false), (116, false), (139, true), (18, false)] else
  bif i == 1390 then [(207, true), (30, true), (28, true), (0, false), (9, false), (18, false)] else
  bif i == 1391 then [(11, true), (12, true), (21, false), (13, true), (22, false), (16, false), (116, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1384 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 1392 then [(7, false), (6, true), (207, true), (109, true), (9, false), (12, true), (98, true), (22, false), (16, false), (18, false), (23, false)] else
  bif i == 1393 then [(14, false), (9, false), (11, false), (12, true), (21, false), (126, false), (120, false), (22, false), (17, false), (16, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1394 then [(9, false), (12, true), (21, false), (13, true), (22, false), (17, false), (16, false), (116, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1395 then [(12, true), (21, false), (13, true), (22, false), (17, false), (16, false), (116, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1396 then [(121, false), (9, true), (12, false), (21, false), (22, false), (17, false), (16, false), (139, true)] else
  bif i == 1397 then [(9, true), (12, false), (21, false), (13, true), (22, false), (17, false), (16, false), (116, false), (139, true), (18, false)] else
  bif i == 1398 then [(1, true), (97, true), (9, false), (12, false), (22, false), (17, false)] else
  bif i == 1399 then [(7, true), (97, true), (9, false), (12, false)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 1400 then [(97, true), (9, false), (12, false), (17, false), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1401 then [(0, true), (77, false), (11, false), (9, false), (12, false), (98, true), (21, false), (22, false), (17, false), (16, false)] else
  bif i == 1402 then [(7, false), (11, false), (14, false), (207, true), (9, false), (12, false), (98, true), (21, false), (17, false), (16, false), (24, true), (175, true), (25, true), (26, true), (23, false)] else
  bif i == 1403 then [(11, false), (14, false), (23, false), (207, true), (9, false), (12, false), (98, true), (21, false), (17, false), (16, false), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1404 then [(14, false), (207, true), (109, true), (9, false), (12, false), (98, true), (21, false), (17, false), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1405 then [(7, true), (0, false), (11, false), (8, true), (9, false), (12, false), (98, true), (21, false), (16, false)] else
  bif i == 1406 then [(7, false), (11, false), (8, true), (9, false), (12, false), (98, true), (21, false), (17, false), (16, false), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1407 then [(11, false), (8, true), (26, true), (9, false), (12, false), (98, true), (21, false), (17, false), (16, false), (24, true), (175, true), (25, true)] else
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
  bif i == 1408 then [(17, false), (15, true), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1409 then [(8, true), (11, false), (21, false), (9, false), (12, false), (117, false), (16, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1410 then [(2, true), (3, true), (13, false), (11, false), (21, false), (9, false), (98, true), (16, false), (18, false), (23, false)] else
  bif i == 1411 then [(13, false), (11, false), (21, false), (9, false), (12, false), (117, false), (16, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1412 then [(11, false), (21, false), (9, false), (12, false), (117, false), (16, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1413 then [(13, true), (106, false), (12, false), (117, false), (16, false), (139, true), (18, false)] else
  bif i == 1414 then [(97, true), (8, false), (13, false), (11, true), (110, true), (9, false), (16, false), (18, false), (23, false)] else
  bif i == 1415 then [(127, true), (106, false), (12, false), (117, false), (16, false), (18, false)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 1416 then [(21, false), (9, false), (12, false), (117, false), (16, false), (139, true), (435, false), (174, false), (18, false), (23, false)] else
  bif i == 1417 then [(9, false), (12, false), (15, true), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1418 then [(283, true), (42, true), (44, true), (38, true), (45, true), (31, false), (34, false)] else
  bif i == 1419 then [(50, true), (49, true), (283, false), (33, false), (34, false), (19, false), (20, false), (3, false), (6, false), (436, true), (5, false), (18, false)] else
  bif i == 1420 then [(49, true), (39, false), (42, true), (44, true), (33, false), (38, true), (45, true), (29, false), (31, false), (27, false), (34, false), (36, false), (22, false), (19, false), (20, false), (2, false), (3, false), (6, false), (284, true), (436, true), (7, false), (5, false), (18, false), (23, false)] else
  bif i == 1421 then [(296, false), (343, false), (49, false), (39, false), (42, true), (44, true), (38, true), (45, true), (29, false), (31, false), (27, false), (34, false), (36, false), (22, false), (20, false), (284, true), (436, true), (7, false), (18, false), (23, false)] else
  bif i == 1422 then [(50, true), (296, true), (359, true), (62, true), (32, false), (33, false), (31, false), (79, true), (16, false), (18, false)] else
  bif i == 1423 then [(39, false), (42, true), (44, true), (32, false), (33, false), (38, true), (45, true), (29, false), (31, false), (27, false), (34, false), (36, false), (22, false), (19, false), (20, false), (8, false), (6, false), (79, true), (284, true), (10, false), (436, true), (7, false), (5, false), (16, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1416 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 1424 then [(28, true), (30, true), (22, false), (19, false), (20, false), (8, false), (6, false), (79, true), (284, true), (207, true), (10, false), (436, true), (7, false), (5, false), (11, false), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1425 then [(36, true), (29, false), (31, false), (33, false), (34, true), (207, true)] else
  bif i == 1426 then [(29, false), (40, false), (304, false), (43, false), (283, false), (31, false), (33, false), (34, true), (22, false), (207, true), (436, true), (7, false), (18, false)] else
  bif i == 1427 then [(29, true), (34, true), (30, true), (19, false), (207, true), (23, false)] else
  bif i == 1428 then [(197, false), (40, true), (283, false), (304, false), (50, true), (44, true), (38, true), (33, false), (37, true), (22, false), (2, false), (284, true), (207, true), (436, true), (12, false)] else
  bif i == 1429 then [(283, false), (43, false), (31, false), (44, true), (38, true), (33, false), (34, true), (37, true), (30, true), (22, false), (19, false), (2, false), (6, false), (284, true), (207, true), (436, true), (7, false), (12, false), (18, false), (23, false)] else
  bif i == 1430 then [(40, true), (45, false), (283, true), (36, false), (271, false), (38, true), (33, false), (37, true)] else
  bif i == 1431 then [(47, true), (364, true), (297, true), (50, true), (36, false), (31, false), (33, false), (3, false), (1, false), (10, false), (16, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 1432 then [(43, false), (31, false), (44, true), (33, false), (28, false), (30, true), (22, false), (19, false), (2, false), (3, false), (6, false), (1, false), (284, true), (207, true), (10, false), (436, true), (7, false), (5, false), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1433 then [(283, true), (45, false), (272, false), (36, false), (38, true), (33, false), (37, true)] else
  bif i == 1434 then [(39, true), (47, false), (409, true), (308, true), (52, false), (272, false), (38, true), (29, false), (37, true), (284, true), (7, false), (18, false)] else
  bif i == 1435 then [(50, true), (45, false), (272, false), (36, false), (31, false), (38, true), (33, false), (29, false), (37, true), (3, false), (1, false), (284, true), (10, false), (436, true), (7, false), (16, false), (18, false), (23, false)] else
  bif i == 1436 then [(39, false), (409, true), (315, true), (308, true), (50, false), (52, false), (45, false), (272, false), (36, false), (31, false), (277, true), (33, false), (23, false)] else
  bif i == 1437 then [(409, true), (315, true), (308, true), (50, false), (52, false), (45, false), (272, false), (36, false), (31, false), (38, true), (33, false), (29, false), (37, true), (284, true), (7, false), (18, false), (23, false)] else
  bif i == 1438 then [(314, true), (45, false), (272, false), (36, false), (31, false), (38, true), (29, false), (37, true), (3, false), (284, true), (16, false), (23, false)] else
  bif i == 1439 then [(296, true), (47, true), (364, true), (50, false), (283, false), (36, false), (31, false), (33, false), (3, false), (1, false), (10, false), (436, true), (16, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1432 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1424 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 1440 then [(296, false), (409, true), (50, false), (45, false), (272, false), (36, false), (31, false), (38, true), (33, false), (29, false), (37, true), (284, true), (436, true), (7, false), (18, false), (23, false)] else
  bif i == 1441 then [(45, false), (272, false), (36, false), (31, false), (38, true), (33, false), (29, false), (37, true), (22, false), (19, false), (3, false), (8, false), (1, false), (284, true), (10, false), (436, true), (7, false), (5, false), (16, false), (18, false), (23, false)] else
  bif i == 1442 then [(31, false), (44, true), (33, false), (28, false), (30, true), (22, false), (19, false), (2, false), (3, false), (8, false), (6, false), (1, false), (284, true), (207, true), (10, false), (436, true), (7, false), (5, false), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1443 then [(185, false), (34, true), (19, false), (3, false), (207, true), (11, false)] else
  bif i == 1444 then [(200, true), (31, false), (28, false), (30, true), (22, false), (19, false), (20, false), (2, false), (3, false), (8, false), (6, false), (1, false), (284, true), (207, true), (10, false), (436, true), (7, false), (5, false), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1445 then [(30, true), (22, false), (19, false), (20, false), (8, false), (6, false), (79, true), (284, true), (207, true), (10, false), (436, true), (7, false), (5, false), (11, false), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1446 then [(197, false), (36, false), (271, false), (38, true), (33, false), (37, true), (40, true), (30, false), (22, false), (2, false), (284, true), (207, true), (12, false)] else
  bif i == 1447 then [(42, true), (35, false), (36, false), (276, true), (271, false), (38, true), (28, false), (40, true), (30, false), (19, false), (20, false), (8, false), (436, true), (16, false), (23, false)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 1448 then [(39, true), (271, false), (38, true), (37, true), (40, true), (30, false), (19, false), (8, false), (284, true), (436, true)] else
  bif i == 1449 then [(36, false), (271, false), (38, true), (33, false), (34, true), (37, true), (28, false), (40, true), (30, false), (22, false), (19, false), (20, false), (2, false), (8, false), (284, true), (207, true), (436, true), (12, false), (16, false), (23, false)] else
  bif i == 1450 then [(36, true), (34, true), (31, false), (153, false), (207, true), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1451 then [(33, false), (36, false), (34, true), (37, true), (28, false), (40, true), (30, false), (22, false), (19, false), (20, false), (2, false), (8, false), (284, true), (207, true), (436, true), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1452 then [(28, false), (31, false), (40, true), (30, false), (20, false), (153, false), (2, false), (3, false), (8, false), (1, false), (284, true), (207, true), (10, false), (436, true), (11, false), (12, false), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1453 then [(34, true), (28, true), (31, false), (153, false), (207, true), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1454 then [(35, false), (37, true), (33, true), (271, false), (28, true), (31, false), (40, true), (30, false), (20, false), (153, false), (2, false), (8, false), (284, true), (207, true), (436, true), (11, false), (12, false), (16, false), (24, true), (175, true), (25, true), (26, true), (23, false)] else
  bif i == 1455 then [(37, true), (36, false), (33, true), (271, false), (28, true), (31, false), (40, true), (30, false), (20, false), (153, false), (2, false), (8, false), (284, true), (207, true), (436, true), (11, false), (12, false), (16, false), (24, true), (175, true), (25, true), (26, true), (23, false)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1448 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 1456 then [(35, true), (272, false), (44, true), (36, false), (33, true), (28, true), (40, true), (30, false), (22, false), (19, false), (2, false), (8, false), (284, true), (207, true), (436, true), (12, false), (16, false), (23, false)] else
  bif i == 1457 then [(36, false), (33, true), (45, true), (28, true), (31, false), (40, true), (30, false), (20, false), (153, false), (2, false), (8, false), (284, true), (207, true), (436, true), (11, false), (12, false), (16, false), (24, true), (175, true), (25, true), (26, true), (23, false)] else
  bif i == 1458 then [(36, true), (28, true), (31, false), (153, false), (207, true), (24, true), (175, true), (25, true), (26, true)] else
  bif i == 1459 then [(35, false), (272, false), (33, false), (36, false), (271, false), (34, false), (28, true), (40, true), (30, false), (19, false), (20, false), (2, false), (8, false), (189, true), (284, true), (436, true), (11, false), (23, false)] else
  bif i == 1460 then [(31, false), (30, false), (20, false), (153, false), (2, false), (3, false), (8, false), (0, false), (1, false), (284, true), (207, true), (10, false), (436, true), (11, false), (12, false), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1461 then [(28, true), (31, true), (40, true), (30, false), (22, false), (19, false), (20, false), (2, false), (3, false), (0, false), (1, false), (284, true), (207, true), (11, false), (12, false), (23, false)] else
  bif i == 1462 then [(35, true), (34, true), (37, true), (28, false), (40, true), (30, false), (22, false), (19, false), (20, false), (2, false), (8, false), (284, true), (207, true), (436, true), (12, false), (16, false), (18, false), (23, false)] else
  bif i == 1463 then [(122, false), (88, true), (11, false), (12, false), (15, true), (435, false), (24, true), (175, true), (25, true), (26, true), (220, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 1464 then [(14, true), (122, true), (97, true), (11, false), (9, true), (12, false), (117, false), (16, false), (139, true), (156, true), (18, false), (23, false)] else
  bif i == 1465 then [(122, true), (97, true), (23, false), (11, false), (9, true), (12, false), (117, false), (16, false), (139, true), (156, true), (18, false)] else
  bif i == 1466 then [(97, true), (11, false), (12, false), (15, true), (435, false), (24, true), (175, true), (25, true), (26, true), (220, false), (18, false), (23, false)] else
  bif i == 1467 then [(127, true), (9, true), (12, false), (117, false), (16, false), (18, false)] else
  bif i == 1468 then [(12, false), (15, true), (435, false), (24, true), (175, true), (25, true), (26, true), (220, false), (18, false), (23, false)] else
  bif i == 1469 then [(110, false), (117, false), (139, true), (18, false), (23, false)] else
  bif i == 1470 then [(96, true), (11, false), (122, true), (117, false), (18, false), (23, false)] else
  bif i == 1471 then [(9, true), (12, true), (117, false), (139, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1464 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 1456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 1472 then [(97, true), (13, false), (11, false), (9, false), (18, false), (23, false)] else
  bif i == 1473 then [(7, false), (14, false), (109, true), (13, false), (11, false), (9, false), (12, true), (98, true), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1474 then [(8, true), (7, true), (14, false), (10, false), (13, false), (11, false), (9, false), (98, true), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1475 then [(14, false), (109, true), (13, false), (11, false), (9, false), (12, true), (98, true), (16, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1476 then [(13, false), (11, false), (12, true), (117, false), (16, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1477 then [(7, true), (14, false), (121, false), (12, true), (16, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1478 then [(13, true), (9, false), (12, true), (117, false), (16, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1479 then [(15, true), (435, false), (24, true), (175, true), (25, true), (26, true), (220, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 1480 then [(7, false), (13, false), (117, false), (12, true), (15, false), (139, true), (18, false), (23, false)] else
  bif i == 1481 then [(153, false), (1, false), (10, false), (14, false), (207, true), (11, false), (13, false), (98, true), (9, false), (15, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1482 then [(20, false), (10, false), (14, false), (11, false), (7, true), (13, false), (98, true), (9, false), (15, false), (18, false), (23, false)] else
  bif i == 1483 then [(14, false), (207, true), (11, false), (127, true), (7, true), (13, false), (98, true), (9, false), (117, false), (108, false), (15, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1484 then [(207, true), (11, false), (23, false), (127, true), (7, true), (13, false), (98, true), (9, false), (117, false), (108, false), (15, false), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1485 then [(13, false), (117, false), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1486 then [(117, false), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1487 then [(1, true), (7, true), (97, true)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 1488 then [(21, true), (14, true), (128, true), (13, true), (12, true), (15, false), (139, true), (156, true), (18, false)] else
  bif i == 1489 then [(14, true), (1, false), (6, false), (11, false), (128, true), (13, true), (117, true), (12, true), (15, false), (139, true), (156, true), (18, false), (23, false)] else
  bif i == 1490 then [(7, true), (97, true), (11, false), (128, true), (13, true), (117, true), (12, true), (15, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1491 then [(6, false), (16, false), (21, false), (7, false), (97, true), (11, false), (9, false)] else
  bif i == 1492 then [(127, false), (11, false), (9, false), (13, true), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1493 then [(88, true), (6, true), (109, true), (12, true)] else
  bif i == 1494 then [(16, false), (8, false), (189, true), (27, true), (22, false), (116, false), (19, false), (88, false), (10, false), (127, true), (11, false), (98, true), (106, false), (15, false)] else
  bif i == 1495 then [(6, true), (109, true), (127, true), (11, false), (98, true), (126, false), (117, true), (12, true), (15, false), (435, false), (24, true), (175, true), (25, true), (26, true), (23, false)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(153, false), (6, false), (10, false), (121, true), (13, true), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1497 then [(16, false), (7, true), (21, false), (20, false), (6, false), (87, false), (10, false), (11, false), (98, true), (15, false)] else
  bif i == 1498 then [(11, false), (9, false), (13, true), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1499 then [(9, false), (13, true), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1500 then [(110, false), (10, false), (13, true), (15, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false)] else
  bif i == 1501 then [(96, true), (20, false), (10, false), (15, false)] else
  bif i == 1502 then [(20, false), (11, false), (10, false), (97, true), (13, true), (117, true), (12, true), (15, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1503 then [(10, false), (9, true), (13, true), (117, true), (12, true), (15, false), (139, true), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 1504 then [(13, true), (12, true), (15, false), (139, true), (435, false), (24, true), (175, true), (25, true), (26, true), (18, false), (23, false)] else
  bif i == 1505 then [(16, true), (120, true), (11, false), (20, false), (117, true), (23, false)] else
  bif i == 1506 then [(6, true), (5, false), (14, false), (9, false), (11, false), (98, true), (13, false), (18, false), (23, false)] else
  bif i == 1507 then [(88, false), (1, true), (77, false), (92, true), (20, false), (10, false), (15, false), (99, true)] else
  bif i == 1508 then [(8, true), (6, true), (80, true), (7, true), (20, false), (10, false), (15, false), (99, true)] else
  bif i == 1509 then [(98, true), (7, true), (21, false), (20, false), (15, false), (87, false), (10, false), (11, false), (16, false)] else
  bif i == 1510 then [(87, true), (81, true), (0, true), (21, false), (16, false), (11, false), (13, false), (18, false), (23, false)] else
  bif i == 1511 then [(87, false), (98, true), (5, true), (4, true), (13, false), (21, false), (16, false), (11, false), (20, false), (15, false), (10, false), (18, false), (23, false)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 1512 then [(87, false), (98, true), (13, false), (21, false), (16, false), (11, false), (20, false), (15, false), (10, false), (18, false), (23, false)] else
  bif i == 1513 then [(98, true), (13, false), (21, false), (16, false), (11, false), (20, false), (15, false), (10, false), (18, false), (23, false)] else
  bif i == 1514 then [(126, true), (2, false), (14, true), (22, false), (7, false), (13, false)] else
  bif i == 1515 then [(185, true), (200, true), (22, false), (30, true), (8, false), (15, false)] else
  bif i == 1516 then [(317, true), (46, true), (55, true), (54, true), (53, true), (47, true)] else
  bif i == 1517 then [(51, false), (408, true), (52, false), (45, false)] else
  bif i == 1518 then [(362, true), (408, true), (52, false), (45, false)] else
  bif i == 1519 then [(57, false), (61, false), (310, false), (408, true), (330, true), (52, false), (45, false), (37, false), (42, false)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 1520 then [(61, false), (310, false), (408, true), (330, true), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1521 then [(61, true), (408, true), (52, false)] else
  bif i == 1522 then [(310, false), (408, true), (42, false), (330, true), (52, false), (45, false), (37, false)] else
  bif i == 1523 then [(408, true), (330, true), (52, false), (45, false), (37, false), (42, false), (55, true), (54, true), (53, true)] else
  bif i == 1524 then [(357, false), (63, false), (66, false), (56, false), (57, true), (61, true), (409, true), (50, false), (316, false), (52, false), (45, false), (42, false), (435, true)] else
  bif i == 1525 then [(63, false), (66, false), (435, true), (56, false), (57, true), (61, true), (409, true), (50, false), (316, false), (52, false), (45, false), (42, false)] else
  bif i == 1526 then [(63, true), (56, false), (358, true), (61, true), (409, true), (52, false), (45, false)] else
  bif i == 1527 then [(58, true), (66, true), (56, false), (57, true), (409, true), (50, false), (52, false)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 1528 then [(56, false), (57, true), (61, true), (409, true), (50, false), (316, false), (52, false), (45, false), (42, false), (435, true)] else
  bif i == 1529 then [(5, true), (92, true), (157, true), (34, false), (7, true), (21, true), (27, false), (13, false), (49, false), (64, false)] else
  bif i == 1530 then [(5, false), (34, false), (35, false), (97, false), (16, true), (209, false), (25, false), (65, false), (50, false), (45, false), (42, false)] else
  bif i == 1531 then [(33, false), (17, false), (25, false), (13, false), (47, false), (49, false), (48, false), (70, false), (32, true), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1532 then [(38, false), (190, true), (31, true), (47, false), (292, true), (70, false), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1533 then [(197, true), (30, true), (41, false), (40, false), (39, false), (44, false), (201, false), (31, true), (17, false), (36, true), (1, true), (25, false), (125, false), (26, true), (47, false), (49, false), (48, false), (65, false), (64, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1534 then [(17, false), (25, false), (13, false), (47, false), (292, true), (70, false), (32, true), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1535 then [(38, true), (17, true), (210, true), (36, true), (1, true), (25, false), (49, false), (48, false), (67, false), (70, false), (69, false), (32, true), (60, false), (58, false), (59, false), (64, false), (50, false), (52, false), (45, false), (271, false), (281, true)] else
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
  bif i == 1536 then [(25, false), (13, false), (47, false), (67, false), (292, true), (70, false), (32, true), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1537 then [(38, false), (164, false), (47, false), (292, true), (200, false), (70, false), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1538 then [(164, false), (47, false), (67, false), (292, true), (70, false), (32, true), (60, false), (56, true), (57, true), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1539 then [(38, true), (13, true), (36, true), (11, true), (47, false), (49, false), (48, false), (67, false), (70, false), (69, false), (32, true), (60, false), (58, false), (59, false), (64, false), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1540 then [(138, true), (16, true), (27, false), (13, true), (11, true), (47, false), (37, false)] else
  bif i == 1541 then [(57, true), (61, true), (51, true), (310, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1542 then [(47, true), (296, true), (317, true), (271, false), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1543 then [(56, true), (40, false), (46, false), (57, true), (364, true), (52, false)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1544 then [(210, true), (25, false), (29, true), (30, true), (31, true), (28, true), (72, false), (66, false), (63, false), (58, false), (60, false), (56, false), (34, true), (40, false), (38, false), (46, false), (48, false), (61, false), (32, true), (47, false), (45, false), (37, false), (42, false)] else
  bif i == 1545 then [(27, false), (210, false), (190, false), (66, false), (56, false), (34, true), (40, false), (46, false), (32, true), (47, false), (37, false)] else
  bif i == 1546 then [(26, false), (138, true), (202, true), (210, false), (176, true), (66, false), (62, false), (56, false), (34, true), (40, false), (38, false), (46, false), (32, true), (47, false), (50, false), (52, false)] else
  bif i == 1547 then [(26, true), (210, false), (176, true)] else
  bif i == 1548 then [(210, false), (29, true), (30, true), (31, true), (28, true), (66, false), (62, false), (56, false), (34, true), (40, false), (38, false), (46, false), (32, true), (47, false), (50, false), (52, false), (37, false)] else
  bif i == 1549 then [(29, true), (30, true), (31, true), (67, false), (28, true), (72, false), (66, false), (63, false), (62, false), (58, false), (60, false), (56, false), (40, false), (38, false), (46, false), (48, false), (61, false), (47, false), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1550 then [(209, false), (35, false), (27, false), (26, true), (25, true), (224, true), (24, true), (31, false), (65, false), (50, false)] else
  bif i == 1551 then [(175, true), (33, false), (35, false), (36, false), (27, false), (138, true), (26, true), (25, true), (24, true), (31, false), (65, false), (63, false), (46, false), (48, false), (61, false), (47, false), (50, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1544 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1552 then [(153, true), (137, true), (35, false), (65, false), (50, false)] else
  bif i == 1553 then [(5, true), (137, true), (26, true), (25, true), (176, true), (24, true), (67, false), (52, false), (37, false)] else
  bif i == 1554 then [(35, false), (36, false), (27, false), (26, true), (25, true), (189, false), (31, false), (207, false), (29, true), (67, false), (28, true), (68, false), (65, false), (63, false), (60, false), (40, false), (38, false), (46, false), (48, false), (61, false), (32, true), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1555 then [(197, false), (27, false), (26, true), (25, true), (224, true), (189, false), (24, true), (32, true), (47, false), (37, false)] else
  bif i == 1556 then [(27, false), (26, true), (25, true), (189, false), (31, false), (29, true), (67, false), (28, true), (68, false), (65, false), (63, false), (60, false), (34, true), (40, false), (38, false), (46, false), (48, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1557 then [(26, true), (25, true), (185, false), (31, false), (29, true), (67, false), (28, true), (68, false), (65, false), (63, false), (60, false), (34, true), (40, false), (38, false), (46, false), (48, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1558 then [(25, true), (185, false), (31, false), (67, false), (71, false), (28, true), (66, false), (68, false), (65, false), (63, false), (62, false), (60, false), (56, false), (40, false), (38, false), (46, false), (48, false), (61, false), (47, false), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1559 then [(137, true), (27, false), (35, false), (125, false), (25, false), (31, false), (46, false), (61, false), (47, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1560 then [(109, false), (1, true), (7, true), (35, false), (139, true), (14, true), (25, false), (45, false)] else
  bif i == 1561 then [(1, true), (7, true), (174, true), (11, true), (35, false), (209, false), (14, true), (19, true), (25, false), (163, false), (48, false), (61, false), (45, false)] else
  bif i == 1562 then [(22, true), (116, false), (7, true), (174, true), (11, true), (209, false), (19, true), (163, false)] else
  bif i == 1563 then [(7, true), (174, true), (11, true), (35, false), (209, false), (14, true), (19, true), (25, false), (163, false), (31, false), (46, false), (48, false), (61, false), (45, false)] else
  bif i == 1564 then [(27, false), (11, true), (35, false), (209, false), (14, true), (26, false), (19, true), (25, false), (163, false), (31, false), (67, false), (46, false), (48, false), (61, false), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1565 then [(210, false), (26, false), (19, true), (172, false), (224, true)] else
  bif i == 1566 then [(26, false), (25, false), (185, false), (31, false), (67, false), (71, false), (28, true), (66, false), (62, false), (56, false), (34, true), (38, false), (46, false), (48, false), (61, false), (47, false), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1567 then [(35, false), (137, true), (157, true), (27, false), (19, true), (25, false), (31, false), (65, false), (46, false), (61, false), (47, false), (50, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1560 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1568 then [(201, false), (164, false), (210, true), (19, true), (25, false), (185, false), (31, false), (28, true), (65, false), (58, false), (34, true), (46, false), (61, false), (32, true), (47, false), (50, false), (45, false), (37, false)] else
  bif i == 1569 then [(209, false), (223, true), (164, false)] else
  bif i == 1570 then [(7, false), (138, true), (175, true), (27, false), (41, false), (14, true), (35, false), (36, false), (164, false), (19, true), (24, true), (31, false), (67, false), (65, false), (47, false), (50, false), (52, false), (37, false)] else
  bif i == 1571 then [(17, true), (117, true), (138, true), (14, true), (35, false), (25, false), (31, false), (46, false), (61, false), (45, false)] else
  bif i == 1572 then [(97, true), (117, true), (7, true), (35, false), (25, false), (31, false), (46, false), (61, false), (45, false)] else
  bif i == 1573 then [(138, true), (175, true), (27, false), (41, false), (14, true), (35, false), (36, false), (164, false), (19, true), (25, false), (24, true), (31, false), (67, false), (65, false), (46, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1574 then [(174, true), (41, false), (14, true), (35, false), (36, false), (33, false), (139, true), (164, false), (19, true), (25, false), (31, false), (67, false), (68, false), (65, false), (63, false), (48, false), (50, false), (52, false), (37, false)] else
  bif i == 1575 then [(223, true), (138, true), (41, false), (14, true), (35, false), (36, false), (164, false), (19, true), (25, false), (24, true), (185, false), (31, false), (67, false), (28, true), (65, false), (46, false), (61, false), (200, false), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1576 then [(5, true), (97, true), (137, true), (31, false), (46, false), (61, false)] else
  bif i == 1577 then [(60, false), (40, false), (38, false), (46, false), (48, false), (61, false), (47, false), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1578 then [(49, true), (61, false), (47, false), (409, true), (296, true), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1579 then [(60, true), (40, false), (38, false), (48, false), (56, false), (49, false), (57, true), (47, false), (409, true), (50, false), (52, false), (45, false), (42, false)] else
  bif i == 1580 then [(38, false), (292, true), (48, false), (56, false), (49, false), (47, false), (409, true), (50, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1581 then [(48, false), (56, false), (49, false), (47, false), (409, true), (296, true), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1582 then [(60, true), (40, false), (46, false), (56, false), (49, false), (57, true), (409, true), (50, false), (52, false), (42, false)] else
  bif i == 1583 then [(59, false), (58, false), (64, true), (60, false), (56, false), (49, false), (61, false), (345, false), (409, true), (52, false), (45, false), (42, false)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1576 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1584 then [(64, true), (60, false), (44, false), (56, false), (49, false), (61, false), (57, true), (409, true), (50, false), (52, false), (45, false), (42, false)] else
  bif i == 1585 then [(35, true), (197, true), (176, true), (190, false), (396, true), (357, true), (59, false), (33, true), (46, false), (56, false), (32, true)] else
  bif i == 1586 then [(25, false), (125, false), (5, false), (35, false), (137, true), (31, true), (30, true), (28, true), (29, true), (49, false), (61, false), (200, false), (47, false), (45, false), (37, false)] else
  bif i == 1587 then [(125, false), (5, false), (23, true), (137, true), (31, true), (30, true), (28, true), (67, false), (396, true), (357, true), (29, true), (59, false), (33, true), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1588 then [(5, false), (153, false), (137, true), (31, true), (30, true), (28, true), (71, false), (67, false), (396, true), (357, true), (29, true), (59, false), (41, false), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1589 then [(125, true), (7, false), (31, true), (30, true), (28, true), (71, false), (29, true), (41, false), (56, false), (200, false), (47, false), (37, false)] else
  bif i == 1590 then [(137, true), (31, true), (30, true), (28, true), (71, false), (67, false), (396, true), (357, true), (29, true), (65, false), (59, false), (41, false), (40, false), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1591 then [(26, false), (197, true), (167, false), (224, true), (190, false), (66, false), (33, true), (46, false), (56, false), (32, true), (50, false), (42, false)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1592 then [(23, true), (22, true), (7, false), (223, true), (224, true), (31, true), (30, true), (28, true), (29, true), (66, false), (33, true), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (50, false), (37, false), (42, false)] else
  bif i == 1593 then [(23, false), (223, true), (31, true), (30, true), (28, true), (71, false), (67, false), (72, false), (29, true), (66, false), (59, false), (33, true), (40, false), (46, false), (56, false), (32, true), (47, false), (45, false), (37, false)] else
  bif i == 1594 then [(22, true), (125, false), (5, true), (23, true), (223, true), (224, true), (31, true), (30, true), (28, true), (72, false), (29, true), (66, false), (33, true), (40, false), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (50, false), (37, false), (42, false)] else
  bif i == 1595 then [(163, false), (7, true), (125, false), (5, true), (197, true), (23, true), (164, true), (224, true), (209, false), (190, false), (72, false), (66, false), (33, true), (40, false), (46, false), (56, false), (32, true), (50, false), (42, false)] else
  bif i == 1596 then [(125, false), (5, true), (23, true), (223, true), (224, true), (31, true), (30, true), (28, true), (67, false), (72, false), (29, true), (66, false), (33, true), (40, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1597 then [(5, true), (23, true), (223, true), (224, true), (31, true), (30, true), (28, true), (71, false), (67, false), (72, false), (29, true), (66, false), (64, false), (33, true), (41, false), (40, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1598 then [(163, false), (7, true), (153, false), (35, false), (23, true), (223, true), (224, true), (190, false), (69, false), (66, false), (33, true), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1599 then [(36, true), (20, true), (197, true), (223, true), (190, false), (33, true), (32, true), (50, false), (42, false)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1584 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1600 then [(31, true), (30, true), (28, true), (67, false), (396, true), (357, true), (29, true), (66, false), (65, false), (59, false), (64, false), (41, false), (40, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1601 then [(153, false), (23, true), (35, false), (163, false), (190, false), (223, true), (224, true), (67, false), (69, false), (66, false), (33, true), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1602 then [(22, true), (20, false), (23, true), (36, false), (24, false), (163, false), (174, true), (209, false), (224, true), (31, false), (41, false), (37, false)] else
  bif i == 1603 then [(26, true), (190, false), (223, true), (31, false), (189, false), (71, false), (67, false), (69, false), (72, false), (396, true), (357, true), (66, false), (65, false), (59, false), (33, true), (41, false), (40, false), (44, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1604 then [(190, false), (223, true), (31, false), (189, false), (67, false), (396, true), (357, true), (66, false), (65, false), (59, false), (41, false), (40, false), (39, false), (44, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1605 then [(138, true), (7, true), (5, true), (11, true), (13, true), (27, false), (31, false), (46, false), (61, false), (47, false), (37, false)] else
  bif i == 1606 then [(34, false), (21, false), (19, false), (7, true), (5, true), (139, true), (11, true), (64, false), (60, false), (49, false), (47, false)] else
  bif i == 1607 then [(7, true), (5, true), (23, true), (11, true), (13, true), (36, true), (27, false), (31, false), (189, false), (64, false), (60, false), (33, true), (46, false), (49, false), (61, false), (32, true), (47, false), (37, false)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1608 then [(138, true), (17, true), (20, false), (11, true), (13, true)] else
  bif i == 1609 then [(35, false), (20, false), (11, true), (13, true), (36, true), (26, false), (27, false), (31, false), (189, false), (71, false), (67, false), (65, false), (59, false), (64, false), (60, false), (33, true), (46, false), (49, false), (61, false), (47, false), (50, false), (52, false), (37, false), (42, false)] else
  bif i == 1610 then [(20, false), (11, true), (13, true), (36, true), (26, false), (211, true), (27, false), (31, false), (189, false), (71, false), (67, false), (65, false), (59, false), (64, false), (60, false), (33, true), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1611 then [(138, true), (7, true), (11, true), (13, true), (27, false), (31, false), (59, false), (46, false), (61, false), (47, false), (45, false), (37, false)] else
  bif i == 1612 then [(222, true), (20, true), (36, true), (172, false), (189, false), (33, true), (32, true), (50, false), (42, false)] else
  bif i == 1613 then [(26, false), (27, false), (223, true), (31, false), (189, false), (71, false), (67, false), (66, false), (65, false), (59, false), (64, false), (60, false), (41, false), (39, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1614 then [(13, true), (138, true), (11, true), (26, true), (27, false), (175, true), (31, false), (67, false), (59, false), (46, false), (61, false), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1615 then [(13, false), (26, true), (27, false), (223, true), (31, false), (189, false), (67, false), (41, false), (40, false), (56, false), (49, false), (61, false), (32, true), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1608 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1616 then [(20, true), (222, true), (106, false), (13, true), (26, true), (27, false), (189, false), (67, false), (64, false), (33, true), (56, false), (32, true), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1617 then [(196, true), (7, true), (22, false), (20, false), (174, true), (11, true), (13, true), (163, false), (208, false), (67, false), (65, false), (64, false), (60, false), (56, false), (49, false), (47, false), (50, false), (45, false)] else
  bif i == 1618 then [(23, false), (197, true), (27, false), (31, false), (67, false), (39, false), (56, false), (45, false)] else
  bif i == 1619 then [(22, false), (196, true), (20, false), (174, true), (11, true), (13, true), (163, false), (208, false), (67, false), (65, false), (64, false), (60, false), (56, false), (49, false), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1620 then [(11, true), (23, true), (13, true), (26, true), (27, false), (175, true), (31, false), (189, false), (67, false), (72, false), (65, false), (59, false), (64, false), (60, false), (33, true), (40, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1621 then [(174, true), (5, true), (35, false), (36, false), (168, false), (20, false), (139, true), (23, true), (13, true), (26, true), (27, false), (69, false), (52, false), (45, false)] else
  bif i == 1622 then [(106, false), (138, true), (5, true), (20, false), (13, true), (27, false), (31, false), (59, false), (47, false), (45, false), (37, false)] else
  bif i == 1623 then [(17, false), (138, true), (5, true), (34, false), (22, true), (23, true), (26, true), (27, false), (175, true), (31, false), (72, false), (59, false), (40, false), (44, false), (56, false), (47, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1624 then [(7, true), (109, true), (0, false), (116, false), (12, false), (138, true), (5, true)] else
  bif i == 1625 then [(18, false), (98, true), (109, true), (5, true), (35, false), (34, false), (69, false), (66, false), (50, false), (52, false)] else
  bif i == 1626 then [(196, true), (22, true), (20, false), (11, false), (23, true), (13, true), (26, true), (27, false), (175, true), (31, false), (208, false), (69, false), (72, false), (66, false), (65, false), (59, false), (64, false), (41, false), (40, false), (44, false), (56, false), (49, false), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1627 then [(22, true), (20, false), (11, false), (23, true), (13, true), (26, true), (27, false), (223, true), (224, true), (31, false), (189, false), (69, false), (72, false), (66, false), (65, false), (59, false), (64, false), (41, false), (40, false), (44, false), (56, false), (49, false), (32, true), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1628 then [(18, false), (88, false), (24, false), (138, true), (7, true), (22, false), (20, false), (13, true)] else
  bif i == 1629 then [(3, true), (15, false), (1, true), (88, false), (138, true), (7, true), (20, false)] else
  bif i == 1630 then [(209, false), (138, true), (7, true), (22, false), (20, false), (11, false), (167, false), (13, true), (26, true), (27, false), (223, true), (31, false), (72, false), (59, false), (41, false), (40, false), (56, false), (45, false)] else
  bif i == 1631 then [(138, true), (7, true), (22, false), (20, false), (11, false), (167, false), (13, true), (26, true), (27, false), (223, true), (31, false), (189, false), (72, false), (65, false), (59, false), (64, false), (33, true), (41, false), (40, false), (46, false), (56, false), (61, false), (32, true), (47, false), (50, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1624 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1616 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1632 then [(3, true), (1, true), (5, true), (88, false), (34, false), (156, true), (100, true), (66, false), (64, false), (49, false), (50, false)] else
  bif i == 1633 then [(3, false), (126, true), (36, false), (25, false), (31, false), (59, false), (47, false), (45, false)] else
  bif i == 1634 then [(20, false), (11, false), (23, true), (26, true), (27, false), (223, true), (31, false), (189, false), (67, false), (69, false), (72, false), (66, false), (65, false), (59, false), (64, false), (41, false), (40, false), (44, false), (46, false), (56, false), (49, false), (61, false), (32, true), (47, false), (50, false), (52, false), (45, false), (37, false)] else
  bif i == 1635 then [(1, false), (20, true), (157, true), (11, false), (167, false), (223, true), (31, false), (189, false), (69, false), (33, true), (41, false), (32, true), (52, false)] else
  bif i == 1636 then [(209, false), (97, false), (20, true), (23, true), (26, true), (27, false), (223, true)] else
  bif i == 1637 then [(156, true), (35, false), (34, false), (91, false), (1, true), (153, false), (11, false), (139, true), (27, false), (66, false), (50, false)] else
  bif i == 1638 then [(88, false), (1, true), (20, true), (11, false), (23, true), (26, true), (27, false), (223, true), (31, false), (208, false), (189, false), (66, false), (59, false), (64, false), (33, true), (49, false), (32, true), (47, false), (50, false), (45, false)] else
  bif i == 1639 then [(168, true), (88, true), (23, true), (26, true), (67, false), (72, false), (40, false), (56, false), (52, false), (37, false)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1640 then [(223, true), (31, false), (185, false), (67, false), (396, true), (357, true), (66, false), (65, false), (59, false), (64, false), (60, false), (41, false), (40, false), (39, false), (44, false), (46, false), (56, false), (49, false), (61, false), (47, false), (50, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1641 then [(17, true), (116, false), (125, false), (19, false), (21, false), (137, true)] else
  bif i == 1642 then [(153, false), (156, true), (137, true), (31, false), (59, false), (45, false)] else
  bif i == 1643 then [(153, true), (137, true), (31, false), (185, false), (28, true), (396, true), (357, true), (65, false), (59, false), (33, true), (46, false), (56, false), (61, false), (32, true), (47, false), (50, false), (45, false), (37, false)] else
  bif i == 1644 then [(190, false), (156, false), (197, true), (137, true), (176, true), (31, false), (71, false), (67, false), (396, true), (357, true), (59, false), (33, true), (40, false), (46, false), (56, false), (61, false), (32, true), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1645 then [(17, false), (1, true), (27, false), (98, true), (31, false), (59, false), (47, false), (45, false), (37, false)] else
  bif i == 1646 then [(56, false), (61, false), (47, false), (409, true), (296, true), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1647 then [(61, false), (47, false), (409, true), (296, true), (52, false), (45, false), (271, false), (281, true)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1640 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1648 then [(310, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1649 then [(409, true), (46, false), (61, true), (56, true), (57, true), (51, false), (52, false), (281, true)] else
  bif i == 1650 then [(40, true), (50, false), (47, false), (271, false), (281, true)] else
  bif i == 1651 then [(58, false), (49, false), (44, false), (396, true), (50, false), (47, false), (51, false), (42, false), (272, true)] else
  bif i == 1652 then [(17, true), (137, true), (185, false), (201, false), (63, false), (64, false), (39, false), (40, false), (51, false), (52, false)] else
  bif i == 1653 then [(28, true), (31, true), (174, false), (201, false), (30, true), (29, true), (47, false), (37, false)] else
  bif i == 1654 then [(137, true), (30, true), (29, true), (73, false), (36, true), (63, false), (64, false), (59, false), (33, true), (39, false), (40, false), (46, false), (32, true), (47, false), (51, false), (52, false), (45, false), (37, false)] else
  bif i == 1655 then [(211, false), (223, true)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1656 then [(28, false), (31, true), (176, true), (223, true), (30, true), (65, false), (29, true), (36, true), (64, false), (59, false), (33, true), (49, false), (39, false), (40, false), (46, false), (47, false), (52, false), (37, false), (42, false)] else
  bif i == 1657 then [(190, false), (176, true), (223, true), (73, false), (36, true), (60, false), (33, true), (50, false), (32, true), (47, false), (42, false)] else
  bif i == 1658 then [(26, false), (138, true), (98, true), (157, true), (117, false), (15, true), (27, false), (21, true), (35, false), (34, false), (65, false), (39, false), (50, false), (47, false), (52, false), (37, false), (42, false)] else
  bif i == 1659 then [(197, true), (190, true), (223, true), (224, true), (201, false), (67, false), (30, true), (65, false), (29, true), (73, false), (36, true), (63, false), (60, false), (59, false), (49, false), (39, false), (40, false), (46, false), (50, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1660 then [(28, true), (202, false), (190, true), (176, true), (223, true), (30, true), (65, false), (29, true), (73, false), (63, false), (59, false), (39, false), (51, false), (52, false), (45, false)] else
  bif i == 1661 then [(15, false), (21, true), (31, false), (202, false), (223, true), (185, false), (63, false), (39, false), (47, false), (51, false)] else
  bif i == 1662 then [(21, true), (13, true), (17, true), (31, false), (16, true), (202, false), (223, true), (185, false), (65, false), (63, false), (39, false), (47, false), (51, false), (37, false)] else
  bif i == 1663 then [(13, true), (17, true), (31, false), (34, true), (16, true), (28, false), (202, false), (223, true), (185, false), (65, false), (36, true), (63, false), (33, true), (41, false), (49, false), (39, false), (32, true), (47, false), (51, false), (37, false), (42, false)] else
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
  bif i == 1664 then [(44, false), (396, true), (296, true), (61, true), (397, true), (56, true), (47, false), (51, false), (52, false), (45, false), (365, true), (271, false), (281, true)] else
  bif i == 1665 then [(59, true), (63, false), (28, false), (48, false), (38, false), (378, true), (56, true), (57, true), (365, true)] else
  bif i == 1666 then [(65, false), (31, true), (35, true), (69, false), (67, false), (59, false), (63, false), (36, true), (33, true), (41, false), (48, false), (34, true), (390, true), (32, true), (52, false), (37, false)] else
  bif i == 1667 then [(63, true), (40, false), (46, false), (61, true), (56, true), (57, true), (52, false), (365, true)] else
  bif i == 1668 then [(28, false), (63, false), (41, false), (48, false), (43, false), (38, false), (390, true), (378, true), (40, false), (61, true), (56, true), (47, false), (51, false), (52, false), (45, false), (365, true), (37, false), (42, false)] else
  bif i == 1669 then [(58, true), (63, false), (41, false), (43, false), (38, false), (390, true), (378, true), (40, false), (50, false), (61, true), (56, true), (57, true), (32, true), (51, false), (52, false), (45, false), (365, true), (42, false)] else
  bif i == 1670 then [(296, true), (61, true), (56, true), (47, false), (51, false), (52, false), (45, false), (410, true), (271, false), (281, true)] else
  bif i == 1671 then [(61, true), (56, true), (47, false), (51, false), (297, true), (52, false), (45, false), (271, false), (435, true), (281, true), (309, false)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1672 then [(33, true), (31, true), (28, true), (30, true), (29, true), (43, false), (40, false), (38, false), (32, true), (47, false), (51, false), (37, false), (42, false)] else
  bif i == 1673 then [(21, true), (174, true), (35, false), (27, false), (125, false), (19, true), (33, false), (209, false), (48, false), (67, false), (65, false), (50, false), (63, false), (52, false), (37, false)] else
  bif i == 1674 then [(153, false), (21, false), (25, false), (174, true), (35, false), (27, false), (125, false), (19, true), (33, false), (209, false), (48, false), (67, false), (63, false), (52, false), (45, false), (37, false)] else
  bif i == 1675 then [(79, false), (5, true), (4, true), (6, true), (36, false), (27, false), (99, true), (139, true), (24, true), (208, false), (58, false), (47, false), (45, false), (37, false)] else
  bif i == 1676 then [(174, true), (36, false), (35, false), (27, false), (125, false), (19, true), (24, true), (33, false), (209, false), (208, false), (48, false), (67, false), (65, false), (50, false), (58, false), (66, false), (68, false), (63, false), (47, false), (51, false), (52, false), (45, false), (37, false)] else
  bif i == 1677 then [(26, false), (24, true), (33, false), (31, true), (30, true), (48, false), (29, true), (67, false), (62, false), (65, false), (40, false), (50, false), (46, false), (58, false), (66, false), (68, false), (63, false), (38, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1678 then [(378, true), (63, false), (38, false), (56, true), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1679 then [(396, false), (56, true), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1672 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1680 then [(59, false), (63, true), (38, false), (390, true), (378, true), (61, false), (56, true), (57, true), (52, false), (45, false), (365, true)] else
  bif i == 1681 then [(38, false), (56, true), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1682 then [(66, true), (62, false), (64, false), (396, true), (61, false)] else
  bif i == 1683 then [(35, true), (31, true), (30, true), (67, false), (66, false), (60, false), (29, true), (28, true), (33, true), (50, false), (47, false), (51, false), (52, false), (37, false), (42, false)] else
  bif i == 1684 then [(125, true), (7, true), (93, true), (25, false), (99, true), (21, false), (174, true)] else
  bif i == 1685 then [(7, true), (25, false), (3, true), (21, false), (156, true), (138, true), (174, true), (35, false), (65, false), (69, false), (50, false), (52, false)] else
  bif i == 1686 then [(210, false), (27, false), (23, true), (35, false), (176, true), (65, false), (67, false), (69, false), (50, false), (39, false), (47, false), (51, false), (52, false), (37, false)] else
  bif i == 1687 then [(153, true), (167, false), (17, true), (36, false), (34, false), (27, false), (139, true), (35, false), (209, false), (65, false), (66, false), (60, false), (50, false), (41, false), (47, false), (51, false)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1688 then [(21, false), (153, false), (167, false), (17, true), (7, false), (196, true), (209, false), (66, false), (60, false), (50, false), (47, false), (51, false)] else
  bif i == 1689 then [(7, false), (196, true), (27, false), (23, true), (35, false), (209, false), (65, false), (67, false), (66, false), (60, false), (50, false), (41, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1690 then [(167, false), (156, false), (18, true), (21, true), (7, true), (175, true), (35, false), (209, false), (65, false), (50, false)] else
  bif i == 1691 then [(137, true), (26, false), (7, true), (36, false), (27, false), (46, false), (47, false), (37, false)] else
  bif i == 1692 then [(18, true), (21, true), (153, false), (7, true), (36, false), (34, false), (27, false), (23, true), (35, false), (209, false), (65, false), (67, false), (64, false), (49, false), (50, false), (46, false), (47, false), (51, false), (37, false)] else
  bif i == 1693 then [(21, true), (153, false), (7, true), (36, false), (34, false), (27, false), (23, true), (35, false), (209, false), (65, false), (67, false), (69, false), (64, false), (49, false), (50, false), (46, false), (61, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1694 then [(26, true), (6, true), (8, true), (7, true), (27, false), (23, true), (35, false), (209, false), (65, false), (50, false)] else
  bif i == 1695 then [(153, false), (7, true), (36, false), (34, false), (27, false), (23, true), (35, false), (209, false), (65, false), (67, false), (66, false), (60, false), (69, false), (64, false), (49, false), (50, false), (46, false), (61, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1680 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1696 then [(27, false), (23, true), (35, false), (190, false), (65, false), (67, false), (66, false), (60, false), (69, false), (64, false), (49, false), (50, false), (46, false), (41, false), (39, false), (61, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1697 then [(7, true), (26, false), (210, false), (23, true), (35, false), (65, false), (67, false), (69, false), (50, false), (51, false), (52, false)] else
  bif i == 1698 then [(173, true), (21, false), (167, false), (138, true), (13, true), (23, true)] else
  bif i == 1699 then [(136, true), (157, true), (13, true)] else
  bif i == 1700 then [(63, true), (357, true), (59, false), (49, false), (50, false), (46, false), (41, false), (40, false), (39, false), (396, true), (61, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1701 then [(46, false), (41, false), (40, false), (39, false), (44, false), (396, true), (61, false), (56, true), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false), (280, false), (435, true), (272, true), (309, false)] else
  bif i == 1702 then [(56, true), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1703 then [(396, true), (61, false), (409, true), (49, false), (44, false), (50, false), (56, false), (57, true), (47, false), (51, false), (52, false), (45, false), (42, false), (272, true)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1704 then [(46, true), (44, false), (50, false), (48, true), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false), (280, false), (435, true), (272, true), (55, true), (54, true), (53, true)] else
  bif i == 1705 then [(58, false), (70, true), (59, false), (63, false), (354, true), (61, true), (46, false), (44, false), (40, false), (50, false), (56, false), (345, false), (52, false), (410, true), (42, false)] else
  bif i == 1706 then [(364, true), (49, false), (46, false), (44, false), (41, false), (40, false), (50, false), (56, false), (57, true), (51, false), (52, false), (45, false), (410, true), (42, false)] else
  bif i == 1707 then [(210, true), (35, true), (185, false), (33, true), (36, true), (46, false), (40, false), (32, true), (52, false)] else
  bif i == 1708 then [(23, true), (138, true), (167, false), (173, true), (13, true)] else
  bif i == 1709 then [(210, false), (167, false), (11, true), (13, true)] else
  bif i == 1710 then [(20, false), (138, true), (27, false), (31, false), (35, false), (106, false), (13, true), (65, false), (59, false), (50, false), (47, false), (45, false), (37, false)] else
  bif i == 1711 then [(157, true), (97, true), (20, true), (18, true), (34, false), (35, false), (64, false), (67, false), (60, false), (49, false), (47, false), (51, false)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1704 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1712 then [(167, false), (11, true), (13, true), (26, false), (64, false), (30, true), (29, true), (67, false), (65, false), (60, false), (59, false), (33, true), (49, false), (36, true), (46, false), (40, false), (50, false), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1713 then [(138, true), (88, false), (25, false), (7, true), (35, false), (11, true), (13, true), (45, false)] else
  bif i == 1714 then [(210, true), (167, true), (11, true), (13, true), (185, false), (64, false), (67, false), (71, false), (65, false), (72, false), (60, false), (59, false), (33, true), (49, false), (36, true), (46, false), (40, false), (50, false), (56, false), (47, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1715 then [(172, true), (223, true), (139, true), (176, true), (64, false), (30, true), (29, true), (65, false), (59, false), (33, true), (49, false), (36, true), (46, false), (40, false), (39, false), (47, false), (52, false), (37, false), (42, false)] else
  bif i == 1716 then [(28, false), (121, true), (13, true), (64, false), (70, false), (40, false), (56, false), (52, false), (42, false)] else
  bif i == 1717 then [(116, true), (138, true), (19, false), (173, true), (167, true), (11, true), (67, false), (72, false), (40, false), (56, false), (52, false), (37, false)] else
  bif i == 1718 then [(26, false), (64, false), (29, true), (67, false), (71, false), (70, false), (65, false), (72, false), (60, false), (59, false), (49, false), (46, false), (41, false), (40, false), (50, false), (39, false), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1719 then [(106, false), (209, false), (31, false), (27, false), (23, true), (35, false), (120, false), (138, true), (13, true), (26, true), (67, false), (65, false), (72, false), (59, false), (40, false), (50, false), (56, false), (47, false), (52, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1720 then [(116, false), (138, true), (13, true), (26, true), (30, true), (29, true), (67, false), (71, false), (65, false), (72, false), (59, false), (49, false), (46, false), (41, false), (40, false), (50, false), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1721 then [(106, true), (126, true), (224, true), (7, true), (23, true), (31, false), (35, false), (209, false), (16, false), (138, true), (13, true), (26, true), (67, false), (65, false), (72, false), (41, false), (40, false), (50, false), (56, false), (51, false), (52, false), (45, false), (37, false)] else
  bif i == 1722 then [(138, true), (13, true), (26, true), (64, false), (30, true), (29, true), (67, false), (71, false), (65, false), (72, false), (59, false), (49, false), (46, false), (41, false), (40, false), (50, false), (39, false), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1723 then [(222, true), (163, false), (185, false), (71, false), (59, false), (33, true), (49, false), (36, true), (46, false), (40, false), (56, false), (32, true), (47, false), (52, false), (42, false)] else
  bif i == 1724 then [(210, true), (13, false), (26, true), (30, true), (29, true), (67, false), (71, false), (69, false), (66, false), (59, false), (33, true), (49, false), (46, false), (41, false), (40, false), (50, false), (56, false), (47, false), (51, false), (52, false), (37, false), (42, false)] else
  bif i == 1725 then [(13, false), (26, true), (42, false), (30, true), (29, true), (67, false), (71, false), (69, false), (66, false), (59, false), (33, true), (49, false), (46, false), (41, false), (40, false), (50, false), (56, false), (47, false), (51, false), (52, false), (37, false)] else
  bif i == 1726 then [(66, false), (354, true), (60, false), (59, false), (396, true), (49, false), (46, false), (41, false), (40, false), (50, false), (39, false), (56, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1727 then [(49, false), (46, false), (44, false), (41, false), (40, false), (50, false), (39, false), (56, false), (47, false), (51, false), (52, false), (45, false), (410, true), (37, false), (42, false), (272, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1720 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1712 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1696 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1728 then [(41, false), (50, false), (39, false), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1729 then [(46, false), (38, false), (50, false), (48, true), (56, false), (47, false), (51, false), (52, false), (45, false), (271, false), (435, true), (281, true), (309, false)] else
  bif i == 1730 then [(50, false), (39, false), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1731 then [(58, false), (66, true), (409, true), (61, true), (44, false), (56, false), (345, false), (51, false)] else
  bif i == 1732 then [(346, false), (409, true), (61, true), (56, false), (52, false)] else
  bif i == 1733 then [(39, false), (47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1734 then [(409, true), (46, false), (41, false), (38, false), (40, false), (56, false), (57, true), (47, false), (51, false), (52, false), (45, false)] else
  bif i == 1735 then [(74, false), (62, false), (66, true), (379, true), (50, false), (38, false), (56, false), (47, false)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1736 then [(364, true), (397, true), (48, false), (50, false), (46, false), (41, false), (38, false), (40, false), (56, false), (57, true), (47, false), (51, false), (52, false), (45, false)] else
  bif i == 1737 then [(66, true), (396, true), (38, false), (56, false), (47, false)] else
  bif i == 1738 then [(26, true), (28, true), (30, true), (63, false), (29, true), (65, false), (48, false), (50, false), (34, true), (43, false), (36, true), (38, false), (32, true), (47, false), (51, false), (52, false), (45, false), (37, false)] else
  bif i == 1739 then [(126, true), (98, true), (3, true), (27, false), (14, true), (11, true), (26, false), (48, false), (47, false), (37, false)] else
  bif i == 1740 then [(153, false), (3, true), (35, false), (27, false), (19, true), (24, true), (33, false), (14, true), (11, true), (26, false), (209, false), (67, false), (63, false), (65, false), (48, false), (50, false), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1741 then [(3, true), (35, false), (27, false), (19, true), (24, true), (33, false), (14, true), (11, true), (26, false), (209, false), (67, false), (63, false), (65, false), (48, false), (50, false), (47, false), (52, false), (45, false), (37, false)] else
  bif i == 1742 then [(153, true), (97, true), (156, false), (35, false), (163, false), (209, false), (67, false), (65, false), (50, false), (52, false), (37, false)] else
  bif i == 1743 then [(157, false), (163, false), (11, true), (209, false)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1744 then [(33, false), (14, true), (11, true), (26, false), (185, false), (28, true), (67, false), (63, false), (60, false), (65, false), (48, false), (50, false), (34, true), (36, true), (40, false), (47, false), (51, false), (52, false), (45, false), (37, false), (42, false)] else
  bif i == 1745 then [(46, false), (39, true), (56, false), (47, false), (51, false), (52, false), (45, false), (271, false), (435, true), (281, true), (309, false)] else
  bif i == 1746 then [(50, true), (293, true), (40, false), (56, false), (47, false), (51, false), (52, false), (272, true)] else
  bif i == 1747 then [(386, false), (48, false), (61, false), (409, true), (38, false), (56, false), (57, true), (47, false), (51, false), (52, false), (45, false)] else
  bif i == 1748 then [(47, false), (52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1749 then [(64, true), (62, false), (57, false), (354, true), (61, true), (38, false), (40, false), (48, false), (56, false), (409, true), (51, false), (52, false), (45, false)] else
  bif i == 1750 then [(62, false), (57, false), (357, false), (354, true), (61, true), (38, false), (40, false), (48, false), (56, false), (409, true), (46, false), (51, false), (52, false), (45, false)] else
  bif i == 1751 then [(48, false), (50, false), (56, false), (316, false), (46, false), (51, false), (52, false), (45, false), (271, false), (435, true), (281, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1752 then [(50, false), (56, false), (316, false), (46, false), (293, true), (51, false), (52, false), (45, false), (271, false), (435, true), (281, true)] else
  bif i == 1753 then [(50, true), (46, false), (293, true), (51, false), (45, false), (271, false), (281, true)] else
  bif i == 1754 then [(58, true), (62, false), (61, true), (41, false), (57, false), (48, false), (56, true), (409, true), (46, false), (51, false), (52, false), (45, false)] else
  bif i == 1755 then [(64, true), (61, true), (57, false), (38, false), (56, true), (409, true), (51, false), (52, false), (45, false)] else
  bif i == 1756 then [(61, true), (41, false), (38, false), (40, false), (48, false), (56, true), (409, true), (46, false), (51, false), (52, false), (45, false)] else
  bif i == 1757 then [(58, true), (61, false), (41, false), (57, false), (38, false), (48, false), (56, true), (409, true), (46, false), (51, false), (52, false), (45, false)] else
  bif i == 1758 then [(48, false), (56, true), (50, false), (409, true), (46, false), (51, false), (52, false), (45, false), (271, false), (281, true)] else
  bif i == 1759 then [(57, false), (41, false), (39, false), (49, false), (56, true), (409, true), (51, false), (52, false), (45, false)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1752 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1760 then [(52, false), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1761 then [(57, true), (293, true), (46, false), (51, false), (50, false), (56, true), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1762 then [(357, true), (59, false), (58, false), (378, true), (57, false), (51, false), (45, false)] else
  bif i == 1763 then [(69, true), (59, false), (58, false), (65, false), (396, true), (50, false), (354, true), (42, false)] else
  bif i == 1764 then [(59, false), (58, false), (65, false), (47, false), (396, true), (41, false), (38, false), (34, true), (40, false), (43, false), (48, false), (57, false), (51, false), (50, false), (56, true), (364, true), (45, false), (37, false), (42, false)] else
  bif i == 1765 then [(63, true), (357, true), (58, false), (396, true), (354, true)] else
  bif i == 1766 then [(32, true), (31, true), (30, true), (60, false), (27, true), (29, true), (28, true), (47, false), (38, false), (40, false), (43, false), (51, false), (37, false), (42, false)] else
  bif i == 1767 then [(164, false), (126, false), (157, true), (11, true), (35, false), (169, true), (14, true), (19, true), (209, false), (65, false), (50, false)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1768 then [(3, true), (97, true), (117, true), (25, false), (35, false), (32, false), (62, false), (47, false), (45, false)] else
  bif i == 1769 then [(138, true), (109, false), (25, false), (157, true), (11, true), (36, false), (35, false), (33, false), (19, true), (32, false), (62, false), (66, false), (63, false), (65, false), (47, false), (48, false), (51, false), (50, false), (45, false)] else
  bif i == 1770 then [(25, false), (11, true), (36, false), (35, false), (163, false), (33, false), (19, true), (32, false), (209, false), (60, false), (62, false), (66, false), (73, false), (63, false), (65, false), (47, false), (41, false), (40, false), (48, false), (57, false), (46, false), (51, false), (50, false), (45, false)] else
  bif i == 1771 then [(11, true), (36, false), (35, false), (14, true), (24, true), (33, false), (19, true), (32, false), (209, false), (60, false), (62, false), (66, false), (73, false), (63, false), (65, false), (47, false), (41, false), (40, false), (48, false), (57, false), (46, false), (51, false), (50, false), (45, false), (37, false)] else
  bif i == 1772 then [(126, true), (36, false), (35, false), (14, true), (26, false), (24, true), (19, true), (32, false), (209, false), (62, false), (73, false), (47, false), (41, false), (48, false), (57, false), (46, false), (45, false), (37, false)] else
  bif i == 1773 then [(173, true), (98, true), (36, false), (35, false), (163, false), (33, false), (19, true), (32, false), (60, false), (66, false), (63, false), (65, false), (47, false), (40, false), (48, false), (46, false), (51, false), (50, false)] else
  bif i == 1774 then [(3, true), (25, false), (97, true), (138, true), (35, false), (14, true), (32, false), (62, false), (47, false), (45, false)] else
  bif i == 1775 then [(153, true), (97, true), (36, false), (35, false), (66, false), (65, false), (51, false), (50, false)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1768 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1776 then [(3, false), (153, false), (11, false), (175, true), (26, false), (163, false), (33, false), (19, true), (209, false), (63, false), (43, false), (48, false)] else
  bif i == 1777 then [(26, false), (24, true), (33, false), (19, true), (32, false), (31, true), (30, true), (60, false), (27, true), (62, false), (66, false), (28, true), (73, false), (63, false), (65, false), (47, false), (41, false), (38, false), (40, false), (43, false), (48, false), (57, false), (46, false), (51, false), (50, false), (45, false), (37, false)] else
  bif i == 1778 then [(33, false), (19, true), (31, true), (30, true), (60, false), (27, true), (62, false), (66, false), (28, true), (73, false), (63, false), (65, false), (47, false), (41, false), (38, false), (40, false), (43, false), (48, false), (57, false), (46, false), (51, false), (50, false), (45, false), (37, false), (42, false)] else
  bif i == 1779 then [(58, false), (65, false), (47, false), (396, true), (41, false), (38, false), (40, false), (43, false), (48, false), (57, false), (46, false), (51, false), (50, false), (56, true), (364, true), (45, false), (37, false), (42, false)] else
  bif i == 1780 then [(65, false), (47, false), (396, true), (41, false), (38, false), (40, false), (43, false), (48, false), (57, false), (46, false), (51, false), (50, false), (56, true), (364, true), (45, false), (37, false), (42, false)] else
  bif i == 1781 then [(65, true), (396, true), (43, false), (57, false), (51, false), (50, false), (354, true), (45, false)] else
  bif i == 1782 then [(408, true), (57, false), (46, false), (51, false), (56, true), (45, false)] else
  bif i == 1783 then [(396, true), (41, false), (38, false), (40, false), (43, false), (48, false), (47, false), (57, false), (46, false), (51, false), (50, false), (56, true), (364, true), (45, false), (37, false), (42, false)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1784 then [(48, false), (47, false), (57, false), (46, false), (51, false), (50, false), (56, true), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1785 then [(34, true), (32, true), (31, true), (71, false), (28, true), (30, true), (27, true), (29, true), (59, false), (33, true), (47, false), (37, false)] else
  bif i == 1786 then [(201, false), (172, false), (31, true), (28, true), (30, true), (27, true), (29, true), (47, false), (37, false)] else
  bif i == 1787 then [(224, true), (23, true), (35, false), (36, false), (34, false), (26, false), (210, false), (65, false), (66, false), (60, false), (64, false), (49, false), (47, false), (51, false), (50, false), (42, false)] else
  bif i == 1788 then [(35, false), (36, false), (34, false), (210, false), (176, true), (71, false), (65, false), (66, false), (60, false), (59, false), (64, false), (49, false), (47, false), (51, false), (50, false), (45, false), (42, false)] else
  bif i == 1789 then [(32, true), (31, true), (71, false), (28, true), (30, true), (65, false), (66, false), (60, false), (27, true), (29, true), (59, false), (64, false), (33, true), (49, false), (47, false), (51, false), (50, false), (45, false), (37, false), (42, false)] else
  bif i == 1790 then [(35, true), (34, false), (201, true), (155, false), (23, true), (32, false), (31, true), (28, true), (30, true), (65, false), (66, false), (60, false), (27, true), (29, true), (64, false), (62, false), (33, true), (39, false), (49, false), (47, false), (46, false), (51, false)] else
  bif i == 1791 then [(196, false), (35, false), (34, false), (201, true), (155, false), (23, true), (31, true), (28, true), (30, true), (65, false), (60, false), (27, true), (29, true), (67, false), (64, false), (62, false), (33, true), (49, false), (47, false), (51, false), (50, false), (42, false)] else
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
  bif i == 1792 then [(173, true), (93, true), (8, true), (4, true), (36, false), (35, false), (34, false), (23, true), (65, false), (66, false), (51, false), (50, false), (42, false)] else
  bif i == 1793 then [(6, true), (138, true), (8, true), (22, false), (79, false), (4, true), (19, false)] else
  bif i == 1794 then [(138, true), (8, true), (25, false), (22, false), (4, true), (3, true), (19, false), (26, false), (36, false), (35, false), (34, false), (32, false), (209, false), (65, false), (62, false), (47, false), (46, false), (50, false), (45, false), (42, false)] else
  bif i == 1795 then [(167, true), (4, true), (3, true), (19, false), (26, false), (36, false), (35, false), (34, false), (23, true), (32, false), (209, false), (65, false), (66, false), (64, false), (62, false), (47, false), (46, false), (51, false), (50, false), (45, false), (42, false)] else
  bif i == 1796 then [(6, false), (157, true), (167, false), (26, false), (36, false), (18, true), (209, false), (66, false), (46, false), (51, false)] else
  bif i == 1797 then [(8, true), (6, true), (157, true), (167, false), (4, true), (3, true), (196, true), (35, false), (18, true), (32, false), (209, false), (65, false), (66, false), (60, false), (62, false), (47, false), (51, false), (50, false)] else
  bif i == 1798 then [(19, false), (175, true), (26, false), (196, true), (35, false), (34, false), (23, true), (18, true), (32, false), (209, false), (65, false), (66, false), (60, false), (67, false), (64, false), (62, false), (49, false), (47, false), (46, false), (51, false), (50, false), (45, false), (42, false)] else
  bif i == 1799 then [(167, false), (19, true), (175, true), (35, false), (18, true), (209, false), (65, false), (50, false)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(153, true), (8, true), (25, false), (138, true), (36, false), (35, false), (32, false), (65, false), (66, false), (62, false), (47, false), (51, false), (50, false)] else
  bif i == 1801 then [(175, true), (26, false), (196, true), (35, false), (34, false), (23, true), (18, true), (32, false), (209, false), (65, false), (66, false), (60, false), (67, false), (64, false), (62, false), (49, false), (47, false), (46, false), (51, false), (50, false), (45, false), (42, false)] else
  bif i == 1802 then [(136, true), (32, false), (62, false), (47, false)] else
  bif i == 1803 then [(156, false), (17, true), (26, true), (35, false), (175, true), (23, true), (209, false), (45, false)] else
  bif i == 1804 then [(17, true), (79, false), (4, true), (26, true), (35, false), (34, false), (175, true), (23, true), (18, true), (209, false), (65, false), (60, false), (47, false), (50, false), (45, false)] else
  bif i == 1805 then [(153, true), (92, true), (4, true), (35, false), (34, false), (65, false), (60, false), (47, false), (50, false)] else
  bif i == 1806 then [(34, false), (201, true), (23, true), (18, true), (32, false), (31, true), (28, true), (30, true), (65, false), (66, false), (60, false), (27, true), (29, true), (67, false), (64, false), (62, false), (33, true), (39, false), (49, false), (47, false), (46, false), (51, false), (50, false), (45, false), (42, false)] else
  bif i == 1807 then [(293, true), (46, false), (51, false), (50, false), (56, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1808 then [(46, false), (51, false), (50, false), (56, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1809 then [(51, false), (50, false), (56, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1810 then [(23, true), (11, true), (16, true), (24, false), (25, false), (174, true), (21, true), (33, false), (209, false), (163, false), (49, false), (48, false), (65, false), (63, false), (37, false), (42, false)] else
  bif i == 1811 then [(156, true), (3, true), (87, false), (108, false), (16, true), (25, false), (21, true), (34, false), (35, false), (33, false), (139, true), (49, false), (65, false), (64, false), (50, false), (37, false)] else
  bif i == 1812 then [(3, true), (87, false), (106, false), (16, true), (25, false), (157, true), (21, true), (34, false), (35, false), (33, false), (139, true), (209, false), (292, true), (65, false), (64, false), (63, false), (50, false), (45, false), (37, false), (42, false)] else
  bif i == 1813 then [(46, true), (67, false), (60, false), (70, false), (65, false), (73, false), (74, false), (58, false), (59, false), (68, false), (64, false), (63, false), (62, false), (57, false), (69, false), (296, true), (50, false), (45, false), (271, false), (281, true)] else
  bif i == 1814 then [(157, false), (175, true), (189, false), (223, true), (26, true), (40, false), (43, false), (46, false), (68, false), (64, false), (57, false), (50, false), (37, false)] else
  bif i == 1815 then [(33, true), (202, true), (189, false), (223, true), (26, true), (34, true), (36, true), (46, false), (68, false), (57, false)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1816 then [(32, false), (46, false), (67, false), (60, false), (72, false), (70, false), (74, false), (58, false), (59, false), (68, false), (64, false), (62, false), (57, false), (69, false), (296, true), (50, false), (45, false), (271, false), (281, true)] else
  bif i == 1817 then [(43, true), (38, false), (46, false), (296, true), (50, false), (271, false), (281, true)] else
  bif i == 1818 then [(28, true), (27, true), (30, true), (36, true), (34, true), (26, true), (32, true), (37, false)] else
  bif i == 1819 then [(38, false), (26, true), (32, true), (46, false), (67, false), (60, false), (70, false), (58, false), (68, false), (64, false), (57, false), (296, true), (50, false), (45, false), (271, false), (281, true)] else
  bif i == 1820 then [(38, true), (65, false), (73, false), (57, false), (296, true), (271, false), (281, true)] else
  bif i == 1821 then [(50, false), (56, true), (318, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1822 then [(56, true), (318, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1823 then [(296, false), (56, false), (318, true), (52, true), (45, false), (280, false), (435, true), (55, true), (54, true), (53, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1816 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1824 then [(64, false), (397, true), (43, false), (48, false), (40, false), (69, true), (57, false), (50, false), (56, false)] else
  bif i == 1825 then [(26, true), (190, false), (28, true), (58, false), (30, true), (71, false), (27, true), (65, false), (62, false), (36, true), (47, false), (34, true), (48, false), (40, false), (63, false), (50, false), (56, false), (45, false), (37, false)] else
  bif i == 1826 then [(137, true), (33, false), (35, false), (157, true), (19, true), (32, false), (106, false), (14, true), (65, false), (62, false), (47, false), (48, false), (63, false), (50, false)] else
  bif i == 1827 then [(18, false), (9, true), (25, false), (33, false), (35, false), (139, true), (32, false), (11, true), (14, true), (60, false), (62, false), (47, false), (48, false), (63, false), (46, false), (45, false)] else
  bif i == 1828 then [(32, false), (14, true), (26, false), (190, false), (58, false), (71, false), (60, false), (65, false), (73, false), (62, false), (36, true), (41, false), (47, false), (34, true), (43, false), (48, false), (40, false), (63, false), (46, false), (57, false), (50, false), (56, false), (45, false)] else
  bif i == 1829 then [(63, false), (51, false), (57, false), (296, true), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1830 then [(34, true), (32, true), (224, true), (185, false), (27, true), (36, true), (33, true), (49, false), (56, false), (42, false)] else
  bif i == 1831 then [(202, false), (155, false), (23, true), (34, false), (224, true), (185, false), (27, true), (50, false), (42, false)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1832 then [(32, true), (224, true), (125, false), (26, false), (185, false), (60, false), (27, true), (65, false), (67, false), (36, true), (33, true), (49, false), (47, false), (64, false), (51, false), (50, false), (56, false), (45, false), (42, false)] else
  bif i == 1833 then [(210, false), (35, false), (34, false), (172, false), (32, false), (11, true), (26, false), (67, false), (39, false), (47, false), (62, false), (46, false), (51, false), (57, false), (50, false), (42, false)] else
  bif i == 1834 then [(173, true), (139, true), (35, false), (34, false), (23, true), (18, true), (32, false), (11, true), (60, false), (65, false), (67, false), (49, false), (47, false), (64, false), (62, false), (51, false), (50, false)] else
  bif i == 1835 then [(126, false), (3, true), (138, true), (209, false), (35, false), (34, false), (18, true), (60, false), (65, false), (67, false), (49, false), (47, false), (64, false), (51, false), (50, false)] else
  bif i == 1836 then [(19, false), (138, true), (209, false), (35, false), (34, false), (18, true), (32, false), (11, true), (60, false), (65, false), (67, false), (49, false), (47, false), (64, false), (62, false), (51, false), (50, false)] else
  bif i == 1837 then [(35, false), (34, false), (23, true), (18, true), (32, false), (11, true), (26, false), (30, true), (29, true), (60, false), (27, true), (59, false), (65, false), (200, false), (67, false), (49, false), (39, false), (47, false), (40, false), (64, false), (62, false), (46, false), (51, false), (57, false), (50, false), (56, false), (45, false), (42, false)] else
  bif i == 1838 then [(190, true), (34, false), (30, true), (29, true), (27, true), (40, false), (37, false)] else
  bif i == 1839 then [(34, false), (23, true), (18, true), (11, true), (26, false), (30, true), (29, true), (60, false), (59, false), (65, false), (67, false), (36, true), (49, false), (39, false), (47, false), (40, false), (64, false), (62, false), (46, false), (51, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1832 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1840 then [(210, false), (201, false), (23, true), (18, true), (32, false), (11, true), (26, false), (30, true), (29, true), (27, true), (59, false), (39, false), (47, false), (62, false), (46, false), (45, false), (37, false)] else
  bif i == 1841 then [(26, false), (30, true), (29, true), (60, false), (74, false), (59, false), (65, false), (67, false), (41, false), (49, false), (39, false), (71, false), (47, false), (40, false), (64, false), (62, false), (46, false), (51, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1842 then [(190, true), (26, true), (30, true), (29, true), (27, true), (36, true), (33, true), (49, false), (40, false), (56, false), (37, false), (42, false)] else
  bif i == 1843 then [(71, false), (47, false), (51, false), (57, false), (296, true), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1844 then [(49, false), (47, false), (51, false), (57, false), (296, true), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1845 then [(51, false), (57, false), (318, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1846 then [(71, true), (74, true), (40, false), (48, false), (408, true), (56, false)] else
  bif i == 1847 then [(36, true), (41, false), (201, true), (27, true), (30, true), (28, true), (60, false), (73, false), (58, false), (63, false), (71, false), (65, false), (62, false), (34, true), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (57, false), (50, false), (56, false), (45, false), (37, false)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1848 then [(35, false), (14, true), (175, true), (209, false), (33, false), (19, true), (32, false), (24, true), (26, true), (63, false), (65, false), (62, false), (47, false), (48, false), (50, false), (45, false)] else
  bif i == 1849 then [(18, false), (97, true), (127, true), (31, false), (33, false), (32, false), (60, false), (61, false), (63, false), (62, false), (46, false), (47, false), (48, false)] else
  bif i == 1850 then [(18, true), (137, true), (175, true), (19, true), (164, false)] else
  bif i == 1851 then [(197, false), (19, true), (32, false), (164, false), (210, true), (27, true), (30, true), (28, true), (60, false), (61, false), (63, false), (29, true), (62, false), (46, false), (47, false), (48, false)] else
  bif i == 1852 then [(137, true), (4, true), (3, true), (125, false), (32, false), (62, false), (47, false)] else
  bif i == 1853 then [(97, true), (31, false), (18, false), (33, false), (35, false), (32, false), (24, true), (26, true), (208, false), (60, false), (61, false), (63, false), (62, false), (46, false), (47, false), (48, false), (45, false)] else
  bif i == 1854 then [(14, false), (169, true), (32, false), (24, true), (26, true), (36, false), (41, false), (58, false), (47, false), (50, false)] else
  bif i == 1855 then [(17, true), (14, true), (97, false), (31, false), (3, true), (35, false), (24, true), (26, true), (208, false), (61, false), (46, false), (45, false)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1848 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1840 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1856 then [(81, false), (9, true), (25, false), (99, true), (4, true), (35, false), (139, true), (45, false)] else
  bif i == 1857 then [(25, false), (2, true), (117, true), (14, true), (31, false), (99, true), (4, true), (3, true), (35, false), (139, true), (41, false), (73, false), (61, false), (46, false), (57, false), (45, false)] else
  bif i == 1858 then [(18, false), (33, false), (35, false), (19, true), (32, false), (24, true), (26, true), (36, false), (41, false), (27, true), (30, true), (28, true), (60, false), (73, false), (58, false), (61, false), (63, false), (29, true), (62, false), (46, false), (47, false), (48, false), (57, false), (50, false), (45, false)] else
  bif i == 1859 then [(25, true), (18, true), (35, false), (19, true), (24, true), (26, true), (208, false), (65, false), (50, false)] else
  bif i == 1860 then [(175, false), (25, false), (125, false), (35, false), (32, false), (224, true), (27, true), (30, true), (28, true), (61, false), (29, true), (62, false), (46, false), (47, false), (45, false)] else
  bif i == 1861 then [(1, true), (2, true), (5, true), (98, true), (138, true)] else
  bif i == 1862 then [(33, false), (35, false), (19, true), (32, false), (24, true), (26, true), (36, false), (41, false), (27, true), (30, true), (28, true), (60, false), (73, false), (58, false), (61, false), (63, false), (29, true), (65, false), (62, false), (43, false), (46, false), (47, false), (48, false), (57, false), (50, false), (45, false)] else
  bif i == 1863 then [(32, false), (24, true), (26, true), (36, false), (41, false), (210, true), (27, true), (30, true), (28, true), (60, false), (73, false), (58, false), (61, false), (63, false), (71, false), (29, true), (65, false), (62, false), (196, false), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (57, false), (50, false), (45, false)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(97, true), (137, true), (35, false), (31, false), (209, false), (33, false), (32, true), (224, true), (167, false), (24, true), (36, false), (41, false), (190, false), (61, false), (63, false), (65, false), (196, false), (46, false), (47, false), (48, false), (50, false)] else
  bif i == 1865 then [(41, false), (210, true), (27, true), (30, true), (72, false), (28, true), (60, false), (73, false), (58, false), (61, false), (66, false), (63, false), (71, false), (65, false), (62, false), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1866 then [(210, true), (27, true), (30, true), (72, false), (28, true), (60, false), (73, false), (58, false), (61, false), (66, false), (63, false), (71, false), (65, false), (62, false), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (57, false), (50, false), (56, false), (45, false), (271, false), (281, true)] else
  bif i == 1867 then [(163, false), (36, true), (210, false), (190, false), (60, false), (73, false), (58, false), (71, false), (40, false), (47, false), (50, false), (45, false), (42, false)] else
  bif i == 1868 then [(65, false), (62, false), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (408, true), (57, false), (50, false), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1869 then [(345, false), (65, true), (408, true), (50, false), (56, false), (42, false)] else
  bif i == 1870 then [(62, false), (43, false), (40, false), (38, false), (46, false), (47, false), (48, false), (408, true), (57, false), (50, false), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  bif i == 1871 then [(49, true), (408, true), (57, false), (296, true), (56, false), (409, true), (45, false), (271, false), (281, true)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1872 then [(62, true), (49, false), (408, true), (57, false), (50, false), (56, false), (42, false)] else
  bif i == 1873 then [(65, true), (396, true), (408, true), (50, false), (56, false), (42, false)] else
  bif i == 1874 then [(32, true), (11, true), (210, false), (36, true), (33, true), (28, true), (29, true), (30, true), (60, false), (65, false), (27, true), (67, false), (59, false), (64, false), (47, false), (49, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1875 then [(210, false), (36, true), (28, true), (41, false), (29, true), (39, false), (46, false), (30, true), (71, false), (60, false), (74, false), (65, false), (27, true), (61, false), (67, false), (59, false), (64, false), (47, false), (62, false), (49, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1876 then [(77, false), (92, false), (13, true), (108, false), (139, true), (31, false), (46, false), (61, false)] else
  bif i == 1877 then [(92, false), (13, true), (11, true), (139, true), (31, false), (46, false), (61, false), (59, false), (45, false)] else
  bif i == 1878 then [(163, true), (4, true), (19, false), (11, true), (23, true), (35, false), (34, false), (18, true), (31, false), (209, false), (46, false), (60, false), (72, false), (65, false), (61, false), (59, false), (40, false), (47, false), (57, false), (50, false), (56, false), (45, false)] else
  bif i == 1879 then [(156, false), (163, false), (11, true), (175, true), (23, true), (209, false)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1880 then [(19, false), (11, true), (175, true), (23, true), (35, false), (34, false), (18, true), (32, false), (31, false), (209, false), (46, false), (44, false), (60, false), (72, false), (65, false), (61, false), (59, false), (64, false), (40, false), (47, false), (62, false), (49, false), (57, false), (50, false), (56, false), (45, false)] else
  bif i == 1881 then [(11, true), (175, true), (23, true), (35, false), (34, false), (18, true), (32, false), (31, false), (209, false), (46, false), (44, false), (60, false), (72, false), (65, false), (61, false), (59, false), (64, false), (40, false), (47, false), (62, false), (49, false), (57, false), (50, false), (56, false), (45, false)] else
  bif i == 1882 then [(153, true), (4, true), (26, true), (11, false), (175, true), (23, true), (35, false), (34, false), (18, true), (32, false), (31, false), (209, false), (41, false), (60, false), (65, false), (47, false), (62, false), (50, false), (45, false)] else
  bif i == 1883 then [(36, true), (41, false), (29, true), (39, false), (46, false), (44, false), (71, false), (60, false), (70, false), (74, false), (72, false), (65, false), (61, false), (67, false), (59, false), (64, false), (40, false), (47, false), (62, false), (49, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1884 then [(209, false), (156, false), (224, true), (31, false), (4, true), (23, true), (35, false), (26, true), (36, false), (59, false), (64, false), (50, false), (45, false)] else
  bif i == 1885 then [(92, false), (25, false), (32, false), (138, true), (31, false), (36, false), (46, false), (61, false), (59, false), (47, false), (62, false), (45, false)] else
  bif i == 1886 then [(17, true), (21, false), (15, true), (8, true), (25, false), (22, false), (19, false), (138, true)] else
  bif i == 1887 then [(175, true), (32, false), (138, true), (18, true), (31, false), (4, true), (153, false), (23, true), (35, false), (26, true), (36, false), (46, false), (65, false), (61, false), (59, false), (64, false), (47, false), (62, false), (50, false), (45, false)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1880 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1888 then [(17, false), (137, true), (32, false), (31, false), (46, false), (61, false), (59, false), (47, false), (62, false), (45, false)] else
  bif i == 1889 then [(31, false), (4, true), (153, false), (23, true), (35, false), (26, true), (36, false), (190, false), (46, false), (44, false), (70, false), (65, false), (61, false), (59, false), (64, false), (47, false), (62, false), (57, false), (50, false), (45, false), (37, false)] else
  bif i == 1890 then [(4, true), (153, false), (23, true), (35, false), (26, true), (36, false), (28, true), (29, true), (46, false), (44, false), (30, true), (60, false), (70, false), (74, false), (65, false), (27, true), (61, false), (59, false), (64, false), (47, false), (62, false), (57, false), (50, false), (45, false), (37, false)] else
  bif i == 1891 then [(31, true), (19, true), (167, false), (35, false), (26, true), (28, true), (29, true), (46, false), (30, true), (60, false), (74, false), (65, false), (27, true), (47, false), (62, false), (50, false), (37, false)] else
  bif i == 1892 then [(153, false), (34, false), (23, true), (35, false), (26, true), (36, false), (28, true), (29, true), (46, false), (44, false), (30, true), (60, false), (70, false), (74, false), (65, false), (27, true), (61, false), (59, false), (64, false), (47, false), (62, false), (49, false), (57, false), (50, false), (45, false), (37, false)] else
  bif i == 1893 then [(4, false), (18, true), (31, false), (97, false), (175, true), (5, true), (21, false), (34, false), (23, true), (35, false), (26, true), (208, false), (41, false), (46, false), (44, false), (61, false), (64, false), (49, false), (45, false)] else
  bif i == 1894 then [(156, false), (32, false), (92, false), (31, false), (175, true), (23, true), (26, true), (36, false), (208, false), (46, false), (61, false), (59, false), (47, false), (62, false), (45, false)] else
  bif i == 1895 then [(25, false), (32, false), (92, false), (155, false), (31, false), (21, false), (23, true), (163, false), (36, false), (208, false), (41, false), (46, false), (61, false), (59, false), (47, false), (62, false), (49, false), (45, false), (37, false), (42, false)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1896 then [(32, false), (92, false), (4, true), (18, true), (31, false), (175, true), (5, true), (21, false), (20, false), (23, true), (35, false), (26, true), (36, false), (208, false), (41, false), (46, false), (61, false), (59, false), (47, false), (62, false), (49, false), (57, false), (45, false), (37, false), (42, false)] else
  bif i == 1897 then [(31, false), (153, true), (34, false), (23, true), (35, false), (26, true), (36, false), (190, false), (41, false), (46, false), (44, false), (60, false), (70, false), (65, false), (61, false), (59, false), (64, false), (47, false), (62, false), (49, false), (57, false), (50, false), (45, false), (37, false), (42, false)] else
  bif i == 1898 then [(34, false), (23, true), (35, false), (26, true), (36, false), (28, true), (41, false), (29, true), (46, false), (44, false), (30, true), (60, false), (70, false), (74, false), (65, false), (27, true), (61, false), (59, false), (64, false), (47, false), (62, false), (49, false), (57, false), (50, false), (45, false), (37, false), (42, false)] else
  bif i == 1899 then [(4, true), (175, true), (32, false), (31, false), (23, true), (35, false), (26, true), (36, false), (190, false), (41, false), (46, false), (44, false), (70, false), (65, false), (61, false), (59, false), (64, false), (47, false), (62, false), (49, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1900 then [(80, true), (3, true), (117, true), (32, false), (31, false), (46, false), (61, false), (47, false), (62, false)] else
  bif i == 1901 then [(153, true), (4, false), (19, false), (32, false), (31, false), (138, true), (209, false), (35, false), (26, true), (36, false), (46, false), (44, false), (65, false), (61, false), (59, false), (47, false), (62, false), (50, false), (56, false), (45, false)] else
  bif i == 1902 then [(35, false), (26, true), (36, false), (28, true), (41, false), (29, true), (46, false), (44, false), (30, true), (71, false), (60, false), (70, false), (74, false), (65, false), (27, true), (61, false), (59, false), (64, false), (47, false), (62, false), (49, false), (57, false), (50, false), (56, false), (45, false), (37, false), (42, false)] else
  bif i == 1903 then [(19, true), (157, true), (167, false), (18, true), (32, false), (31, false), (209, false), (46, false), (61, false), (59, false), (47, false), (62, false), (45, false)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1896 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1904 then [(137, true), (20, false), (32, false), (31, false), (46, false), (61, false), (59, false), (47, false), (62, false), (45, false)] else
  bif i == 1905 then [(17, true), (7, false), (5, false), (13, true), (22, false), (24, false), (25, false), (91, false), (8, true), (21, false), (20, false), (19, false), (138, true), (32, false), (31, false), (46, false), (61, false), (47, false), (62, false)] else
  bif i == 1906 then [(153, true), (4, true), (19, false), (138, true), (155, false), (23, true), (32, false), (31, false), (209, false), (26, true), (36, false), (41, false), (46, false), (44, false), (61, false), (59, false), (47, false), (62, false), (49, false), (56, false), (45, false), (37, false)] else
  bif i == 1907 then [(396, true), (64, false), (47, false), (49, false), (408, true), (57, false), (296, true), (56, false), (45, false), (271, false), (281, true)] else
  bif i == 1908 then [(68, true), (70, true), (58, false), (59, false), (63, false), (62, false), (397, true), (50, false), (56, false), (42, false)] else
  bif i == 1909 then [(64, false), (47, false), (49, false), (408, true), (57, false), (296, true), (56, false), (45, false), (271, false), (281, true)] else
  bif i == 1910 then [(64, true), (49, false), (408, true), (57, false), (50, false), (56, false), (42, false)] else
  bif i == 1911 then [(57, false), (318, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1912 then [(408, true), (397, true), (57, true), (50, false), (56, false), (42, false)] else
  bif i == 1913 then [(353, false), (63, false), (41, false), (61, true), (44, false), (49, false), (47, false), (51, false), (46, false), (358, true), (50, false), (56, false), (409, true), (42, false), (272, true)] else
  bif i == 1914 then [(49, false), (47, false), (51, false), (46, false), (57, true), (50, false), (56, false), (316, false), (45, false), (271, false), (435, true), (281, true)] else
  bif i == 1915 then [(363, true), (61, true), (57, true), (56, false)] else
  bif i == 1916 then [(318, true), (45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1917 then [(49, true), (46, false), (72, false), (64, false), (56, false), (297, true), (50, true), (45, false), (281, true)] else
  bif i == 1918 then [(30, false), (176, true), (32, true), (185, false), (38, false), (27, true), (33, true), (44, false), (49, false), (46, false), (407, true), (42, false)] else
  bif i == 1919 then [(32, true), (31, true), (38, false), (47, false), (33, true), (41, false), (29, true), (44, false), (49, false), (46, false), (74, false), (407, true), (37, false), (42, false)] else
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
  bif i == 1920 then [(190, false), (210, true), (156, false), (224, true), (38, false), (48, true), (33, true), (41, false), (44, false), (35, true), (297, true), (407, true), (45, false), (37, false)] else
  bif i == 1921 then [(31, true), (38, false), (47, false), (41, false), (29, true), (44, false), (49, false), (46, false), (74, false), (297, true), (407, true), (45, false), (37, false), (42, false)] else
  bif i == 1922 then [(164, true), (210, true), (34, true), (293, false), (27, true), (33, true), (29, true), (25, true), (35, true), (297, true), (407, true)] else
  bif i == 1923 then [(153, false), (19, true), (26, true), (36, false), (157, true), (175, true), (30, false), (25, true), (42, false)] else
  bif i == 1924 then [(164, false), (223, true), (34, true), (30, false), (188, false), (27, true), (33, true), (44, false), (25, true), (35, true), (46, false), (71, false), (58, false), (68, false), (56, false), (66, false), (45, false), (42, false)] else
  bif i == 1925 then [(30, false), (17, true), (38, false), (293, false), (27, true), (33, true), (41, false), (29, true), (44, false), (25, true), (35, true), (46, false), (74, false), (297, true), (407, true), (45, false), (42, false)] else
  bif i == 1926 then [(34, true), (223, true), (185, false), (224, true), (293, false), (27, true), (33, true), (29, true), (25, true), (49, false), (297, true), (407, true), (45, false), (42, false)] else
  bif i == 1927 then [(36, true), (202, true), (23, true), (223, true), (189, false), (38, false), (33, true), (41, false), (44, false), (25, true), (35, true), (71, false), (58, false), (45, false)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1928 then [(223, true), (185, false), (224, true), (38, false), (48, true), (27, true), (41, false), (29, true), (44, false), (49, false), (297, true), (407, true), (45, false), (37, false), (42, false)] else
  bif i == 1929 then [(38, false), (47, false), (41, false), (29, true), (44, false), (49, false), (46, false), (74, false), (297, true), (407, true), (45, false), (37, false), (42, false)] else
  bif i == 1930 then [(210, true), (30, true), (31, true), (40, false), (27, true), (33, true), (29, true), (44, false), (35, true)] else
  bif i == 1931 then [(30, true), (174, false), (31, true), (40, false), (27, true), (33, true), (163, false), (29, true), (44, false), (35, true)] else
  bif i == 1932 then [(32, false), (16, true), (137, true), (47, false), (62, false)] else
  bif i == 1933 then [(137, true), (31, true), (40, false), (27, true), (47, false), (33, true), (29, true), (39, false), (44, false), (25, true), (35, true), (46, false), (74, false), (72, false), (73, false), (58, false), (62, false), (56, false), (37, false), (42, false)] else
  bif i == 1934 then [(32, true), (202, true), (223, true), (189, false), (48, true), (33, true), (35, true), (297, true), (407, true), (37, false)] else
  bif i == 1935 then [(47, false), (41, false), (29, true), (39, false), (44, false), (49, false), (46, false), (74, false), (297, true), (407, true), (45, false), (37, false), (42, false), (264, true)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1928 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1936 then [(19, true), (137, false), (189, false), (36, true), (33, true), (25, true), (35, true), (67, false), (56, false), (45, false)] else
  bif i == 1937 then [(137, false), (189, false), (36, true), (33, true), (25, true), (35, true), (71, false), (67, false), (58, false), (56, false), (45, false)] else
  bif i == 1938 then [(41, false), (29, true), (39, false), (44, false), (49, false), (46, false), (74, false), (297, true), (407, true), (45, false), (37, false), (42, false), (264, true)] else
  bif i == 1939 then [(46, false), (74, false), (297, true), (407, true), (45, false), (271, false), (281, true)] else
  bif i == 1940 then [(45, false), (271, false), (435, true), (281, true), (55, true), (54, true), (53, true)] else
  bif i == 1941 then [(32, false), (80, true), (16, false), (17, false), (48, false), (47, false), (62, false), (64, false)] else
  bif i == 1942 then [(435, false), (137, false), (208, false), (164, false)] else
  bif i == 1943 then [(54, true), (53, true), (316, true), (55, true), (31, false), (200, true), (41, false)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1944 then [(138, true), (11, true), (0, true), (10, true), (22, false)] else
  bif i == 1945 then [(396, true), (67, true), (62, false), (346, true), (57, false), (54, false), (56, false), (52, false)] else
  bif i == 1946 then [(61, false), (51, false), (396, true), (57, false), (56, false)] else
  bif i == 1947 then [(40, true), (37, false), (282, true), (43, false), (45, false), (271, false), (42, true)] else
  bif i == 1948 then [(28, true), (29, true), (210, true), (32, true), (39, false), (36, true), (34, true), (33, true), (43, false)] else
  bif i == 1949 then [(25, true), (30, false), (173, true), (27, false)] else
  bif i == 1950 then [(409, true), (59, true), (58, true), (46, false), (51, false), (61, false)] else
  bif i == 1951 then [(24, true), (168, true), (25, true), (30, false), (34, false), (38, false)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1944 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1936 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1952 then [(52, true), (316, true), (49, true), (54, true), (47, true), (35, false), (40, false), (45, false)] else
  bif i == 1953 then [(46, false), (60, false), (61, false), (396, true), (57, false), (39, false), (53, false)] else
  bif i == 1954 then [(63, true), (52, false), (357, true), (396, true), (61, false), (57, false)] else
  bif i == 1955 then [(52, false), (60, false), (357, true), (396, true), (61, false), (57, false)] else
  bif i == 1956 then [(72, true), (65, false), (62, false), (68, false), (390, true)] else
  bif i == 1957 then [(31, false), (197, false), (209, true), (28, true), (39, false), (43, false), (37, false), (184, false), (35, false)] else
  bif i == 1958 then [(116, false), (18, false), (23, false), (138, true), (46, false), (14, true), (35, false), (24, false)] else
  bif i == 1959 then [(12, true), (16, false), (109, true), (98, true), (2, true), (13, false), (18, false), (23, false), (21, false)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1960 then [(28, true), (30, true), (29, true), (220, true), (36, false), (27, true), (16, false), (21, false)] else
  bif i == 1961 then [(91, true), (109, true), (3, false), (2, false), (12, true)] else
  bif i == 1962 then [(47, true), (45, false), (54, true), (40, false), (46, true), (317, true), (41, false), (281, false), (49, true), (38, false), (435, true), (31, false)] else
  bif i == 1963 then [(364, true), (60, true), (50, false), (55, false), (53, false), (346, false), (57, true), (52, false)] else
  bif i == 1964 then [(68, false), (390, true), (69, false), (53, false), (63, false), (58, false)] else
  bif i == 1965 then [(46, true), (51, false), (316, true), (48, true), (47, false), (54, true), (52, true)] else
  bif i == 1966 then [(315, true), (39, false), (293, false), (296, false), (43, false), (304, false), (55, false)] else
  bif i == 1967 then [(346, false), (410, true), (357, false), (62, true), (68, true), (46, false), (53, false)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1960 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1968 then [(396, true), (359, true), (354, false), (68, true), (46, false), (58, false), (63, false), (53, false)] else
  bif i == 1969 then [(346, false), (60, true), (353, false), (410, true), (58, false), (63, false), (53, false)] else
  bif i == 1970 then [(69, true), (67, true), (397, true), (73, true)] else
  bif i == 1971 then [(68, false), (67, true), (397, true), (62, false), (73, true)] else
  bif i == 1972 then [(67, true), (397, true), (57, false), (47, false), (62, false), (73, true), (61, true), (410, true), (53, false)] else
  bif i == 1973 then [(346, true), (53, false), (58, true), (65, false), (62, false)] else
  bif i == 1974 then [(364, true), (53, false), (58, true), (353, false), (69, false), (65, false), (62, false)] else
  bif i == 1975 then [(50, true), (47, true), (46, true), (52, true), (41, false), (317, true), (54, true), (62, false), (69, false)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1976 then [(65, true), (354, true), (397, true), (60, false), (58, false), (62, false), (69, false), (374, false)] else
  bif i == 1977 then [(396, true), (65, false), (58, false), (62, false), (69, false), (67, false), (68, true)] else
  bif i == 1978 then [(207, true), (188, false), (27, true), (40, false), (50, false), (38, false), (37, false), (45, false)] else
  bif i == 1979 then [(55, true), (317, true), (52, true), (47, true), (54, true), (53, true), (66, false), (61, false), (56, false)] else
  bif i == 1980 then [(55, false), (70, false), (65, false), (50, false), (354, false), (364, true)] else
  bif i == 1981 then [(281, true), (43, true), (30, false), (36, false), (35, false), (50, false)] else
  bif i == 1982 then [(55, false), (354, false), (364, true), (40, false), (45, false), (50, false)] else
  bif i == 1983 then [(51, false), (409, true), (354, false)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1952 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1984 then [(281, true), (38, true), (42, true)] else
  bif i == 1985 then [(30, true), (27, true), (43, false), (37, false), (40, false), (207, true)] else
  bif i == 1986 then [(27, true), (57, false), (43, false), (37, false), (40, false), (45, false), (207, true), (50, false)] else
  bif i == 1987 then [(127, true), (17, false), (11, true), (18, false), (25, false), (12, true), (21, false)] else
  bif i == 1988 then [(20, false), (137, true), (26, false), (21, false), (30, false), (25, false), (23, false)] else
  bif i == 1989 then [(126, true), (31, false), (17, true), (26, false), (21, false)] else
  bif i == 1990 then [(23, true), (26, true), (20, false), (168, true), (18, false), (16, false)] else
  bif i == 1991 then [(190, true), (28, true), (25, false), (30, true), (23, false), (31, true), (21, false)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1992 then [(173, true), (25, false), (155, false), (26, true), (21, false)] else
  bif i == 1993 then [(29, false), (117, true), (22, false), (8, false), (1, false), (5, false), (23, false), (11, false)] else
  bif i == 1994 then [(49, true), (47, true), (46, true), (52, true), (436, true), (282, false)] else
  bif i == 1995 then [(62, true), (354, true), (61, true), (54, false), (57, true), (58, true), (410, true)] else
  bif i == 1996 then [(346, false), (63, false), (56, false), (53, false), (409, true), (50, false), (33, false), (43, false)] else
  bif i == 1997 then [(265, true), (38, true), (39, true), (49, false), (46, false), (43, false)] else
  bif i == 1998 then [(56, false), (53, true), (50, false), (57, true), (409, true), (41, false), (51, false), (46, false), (310, true), (52, true)] else
  bif i == 1999 then [(53, true), (50, false), (57, true), (409, true), (41, false), (51, false), (296, true), (46, false), (310, true), (52, true)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1992 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 2000 then [(50, false), (57, true), (409, true), (41, false), (51, false), (296, true), (46, false), (310, true), (52, true)] else
  bif i == 2001 then [(409, true), (53, false), (47, false), (57, true), (41, false), (51, false), (46, false)] else
  bif i == 2002 then [(74, true), (69, false), (391, true), (60, false), (64, false), (70, true), (63, false), (398, true), (56, false)] else
  bif i == 2003 then [(275, false), (49, false), (281, true), (46, false)] else
  bif i == 2004 then [(35, true), (36, true), (39, false), (44, false), (49, false), (207, true)] else
  bif i == 2005 then [(36, true), (39, false), (44, false), (37, false), (41, false), (49, false), (207, true), (264, true)] else
  bif i == 2006 then [(28, true), (25, true), (206, false), (188, true), (29, false), (44, false), (39, false), (35, false), (37, false), (41, false), (36, false), (437, false), (201, true), (42, false), (46, false)] else
  bif i == 2007 then [(30, false), (200, false), (188, true), (29, false), (44, false), (39, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (201, true), (42, false), (46, false)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 2008 then [(30, true), (188, true), (29, false), (185, true), (44, false), (40, false), (37, false), (36, false), (201, true)] else
  bif i == 2009 then [(188, true), (29, false), (185, true), (44, false), (39, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (201, true), (42, false), (46, false)] else
  bif i == 2010 then [(26, true), (137, true), (157, true), (25, true), (30, false), (24, true), (206, false), (44, false), (37, false), (437, false)] else
  bif i == 2011 then [(30, false), (24, true), (196, true), (32, false), (206, false), (29, false), (33, true), (44, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2012 then [(29, false), (44, false), (39, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2013 then [(39, false), (40, false), (45, false), (35, false), (37, false), (275, true), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2014 then [(32, true), (23, true), (26, true), (25, true), (27, false), (34, true), (37, false), (437, false), (207, true)] else
  bif i == 2015 then [(23, true), (26, true), (25, true), (31, false), (27, false), (28, false), (29, true), (38, false), (40, false), (35, false), (37, false), (36, false), (437, false), (207, true), (42, false)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2008 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2000 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 2016 then [(188, true), (29, true), (43, false), (38, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2017 then [(28, true), (169, true), (26, true), (25, true), (33, false), (32, false), (29, true), (196, false), (37, false), (36, false), (207, true), (42, false)] else
  bif i == 2018 then [(26, true), (25, true), (33, false), (32, false), (206, false), (29, true), (43, false), (38, false), (40, false), (37, false), (36, false), (437, false), (207, true), (42, false)] else
  bif i == 2019 then [(25, true), (33, false), (32, false), (206, false), (29, true), (43, false), (38, false), (40, false), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2020 then [(29, true), (43, false), (38, false), (40, false), (45, false), (35, false), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2021 then [(35, false), (36, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2022 then [(32, true), (40, false), (45, false), (35, true), (36, false), (201, true), (264, true), (42, false)] else
  bif i == 2023 then [(38, true), (40, false), (45, false), (36, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 2024 then [(40, false), (45, false), (36, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2025 then [(45, false), (36, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2026 then [(33, true), (32, false), (39, false), (38, false), (44, false), (35, true), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2027 then [(22, false), (174, false), (29, false), (32, false), (43, false), (37, false), (36, false), (437, false), (42, false)] else
  bif i == 2028 then [(175, true), (22, true), (26, true), (25, true), (24, true), (33, false), (38, false), (437, false)] else
  bif i == 2029 then [(26, true), (25, true), (24, true), (29, false), (33, false), (32, false), (38, false), (43, false), (37, false), (36, false), (437, false), (42, false)] else
  bif i == 2030 then [(29, false), (34, false), (32, false), (39, false), (38, false), (43, false), (44, false), (35, true), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2031 then [(34, false), (32, false), (39, false), (38, false), (43, false), (44, false), (35, true), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 2032 then [(32, false), (39, false), (38, false), (43, false), (44, false), (35, true), (37, false), (41, false), (36, false), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2033 then [(36, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2034 then [(32, true), (36, true), (281, true), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2035 then [(29, true), (35, true), (36, true), (207, true)] else
  bif i == 2036 then [(33, false), (41, false), (45, false), (38, true), (36, true), (207, true), (264, true)] else
  bif i == 2037 then [(38, true), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2038 then [(29, false), (35, false), (38, false), (32, false), (36, true), (281, true), (437, false), (207, true), (42, false), (46, false)] else
  bif i == 2039 then [(275, false), (31, false), (27, false), (30, false), (36, true), (281, true), (201, true), (46, false)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 2040 then [(35, false), (281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2041 then [(41, false), (188, true), (206, false), (30, true), (33, false), (28, false), (27, false), (29, false), (34, false), (38, false), (32, false), (272, true), (437, false), (264, true), (42, false)] else
  bif i == 2042 then [(281, true), (437, false), (207, true), (264, true), (42, false), (46, false)] else
  bif i == 2043 then [(34, false), (30, false), (43, false), (264, true), (42, false), (46, false)] else
  bif i == 2044 then [(23, true), (22, true), (37, false), (26, true), (30, false), (163, false), (206, false), (33, false), (27, false), (29, false), (437, false)] else
  bif i == 2045 then [(37, false), (23, true), (26, true), (30, false), (163, false), (206, false), (33, false), (32, false), (27, false), (29, false), (437, false), (42, false)] else
  bif i == 2046 then [(22, true), (23, true), (26, true), (30, false), (163, false), (206, false), (33, false), (27, false), (437, false)] else
  bif i == 2047 then [(137, true), (21, true), (22, false), (36, true), (437, false)] else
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

end Erdos142Kernel.Wave4R75B48Data7

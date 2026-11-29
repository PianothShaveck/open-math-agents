module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48Data5

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLLLLLLL (i : Nat) : Clause :=
  bif i == 0 then [(192, true), (35, false), (175, true), (24, false), (11, true), (164, false), (30, true), (31, true), (27, true), (62, false), (57, false), (28, true), (29, true), (69, false), (65, false), (63, false), (64, false), (58, false), (49, false), (47, false), (40, false), (44, false), (36, true), (42, false), (45, false), (50, false), (48, false)] else
  bif i == 1 then [(5, false), (32, false), (21, true), (210, false), (35, false), (157, true), (125, false), (167, false), (62, false), (65, false), (58, false), (47, false), (45, false), (50, false)] else
  bif i == 2 then [(32, false), (138, true), (21, true), (34, false), (210, false), (35, false), (157, true), (24, false), (11, true), (167, false), (25, true), (74, false), (62, false), (57, false), (65, false), (58, false), (47, false), (40, false), (44, false), (45, false), (50, false), (48, false)] else
  bif i == 3 then [(6, false), (21, true), (34, false), (175, true), (164, false), (74, false), (62, false), (57, false), (40, false), (48, false)] else
  bif i == 4 then [(156, false), (210, false), (175, true), (11, true), (164, false)] else
  bif i == 5 then [(175, true), (11, true), (25, true), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (29, true), (69, false), (65, false), (63, false), (64, false), (58, false), (49, false), (47, false), (44, false), (42, false), (263, true), (45, false), (50, false), (48, false)] else
  bif i == 6 then [(25, true), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (69, false), (65, false), (63, false), (64, false), (58, false), (59, false), (49, false), (47, false), (44, false), (42, false), (263, true), (45, false), (50, false), (48, false)] else
  bif i == 7 then [(175, false), (25, false), (30, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (64, false), (49, false), (47, false), (196, false), (37, false), (36, true), (45, false), (48, false)] else
  []

noncomputable def databaseLLLLLLLR (i : Nat) : Clause :=
  bif i == 8 then [(125, true), (153, false), (35, false), (32, false), (175, true), (26, true), (59, false), (47, false), (40, false), (48, false)] else
  bif i == 9 then [(17, false), (81, true), (0, true), (33, false), (32, false), (62, false), (65, false), (49, false), (47, false)] else
  bif i == 10 then [(77, false), (116, false), (99, true), (139, true), (6, true), (7, true), (0, true), (25, false), (49, false), (37, false)] else
  bif i == 11 then [(16, false), (125, false), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (26, true), (74, false), (62, false), (57, false), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (40, false), (43, false), (50, false), (48, false)] else
  bif i == 12 then [(6, false), (18, true), (21, true), (34, false), (32, false), (175, true), (62, false), (58, false), (45, false), (48, false)] else
  bif i == 13 then [(19, true), (87, false), (18, true), (126, false), (21, true), (35, false), (175, true), (209, false), (65, false), (50, false)] else
  bif i == 14 then [(3, false), (17, true), (16, true), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (163, false), (62, false), (65, false), (63, false), (64, false), (58, false), (49, false), (47, false), (37, false), (43, false), (45, false), (50, false), (48, false)] else
  bif i == 15 then [(18, true), (6, true), (79, false), (17, true), (16, true), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (163, false), (62, false), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (43, false), (45, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLLLL (i : Nat) : Clause :=
  bif i.blt 8 then databaseLLLLLLLL i else databaseLLLLLLLR i

noncomputable def databaseLLLLLLRL (i : Nat) : Clause :=
  bif i == 16 then [(5, false), (97, false), (108, false), (17, true), (16, true), (34, false), (35, false), (25, false), (209, false), (65, false), (42, false), (45, false), (50, false)] else
  bif i == 17 then [(92, false), (108, false), (77, false), (99, true), (16, true), (33, false), (25, false), (140, true), (65, false), (49, false), (37, false)] else
  bif i == 18 then [(5, true), (92, true), (87, false), (117, false), (153, false), (34, false), (209, false), (26, true), (64, false), (49, false), (44, false)] else
  bif i == 19 then [(6, true), (77, false), (17, true), (16, true), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (26, true), (62, false), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (39, false), (44, false), (43, false), (42, false), (45, false), (50, false), (48, false)] else
  bif i == 20 then [(6, false), (21, true), (34, false), (32, false), (175, true), (163, false), (74, false), (62, false), (57, false), (58, false), (40, false), (45, false), (48, false)] else
  bif i == 21 then [(19, true), (20, true), (75, false), (2, true), (116, false), (21, true), (33, false), (32, false), (175, true), (25, false), (209, false), (163, false), (280, true)] else
  bif i == 22 then [(20, true), (17, false), (6, true), (16, true), (125, false), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (163, false), (62, false), (65, false), (63, false), (64, false), (49, false), (47, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 23 then [(4, true), (5, true), (75, false), (80, false), (2, true), (87, false), (16, true), (125, false), (21, true), (33, false), (34, false), (209, false), (163, false), (63, false), (42, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLLLRR (i : Nat) : Clause :=
  bif i == 24 then [(17, false), (6, true), (16, true), (125, false), (21, true), (33, false), (34, false), (35, false), (32, false), (175, true), (25, false), (209, false), (163, false), (62, false), (65, false), (63, false), (64, false), (49, false), (47, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 25 then [(200, true), (175, true), (25, false), (209, false), (73, false), (26, true), (74, false), (60, false), (62, false), (57, false), (65, false), (63, false), (64, false), (58, false), (59, false), (49, false), (47, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 26 then [(19, true), (32, false), (6, true), (117, false), (16, true), (33, false), (34, false), (153, false), (210, false), (25, false), (209, false), (26, true), (62, false), (65, false), (63, false), (49, false), (47, false), (37, false), (39, false), (271, true), (48, false)] else
  bif i == 27 then [(79, false), (121, false), (83, false), (6, true), (98, true), (139, true)] else
  bif i == 28 then [(32, false), (6, true), (117, false), (16, true), (33, false), (34, false), (153, false), (210, false), (25, false), (209, false), (26, true), (62, false), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (39, false), (271, true), (48, false)] else
  bif i == 29 then [(3, false), (121, false), (6, true), (98, true), (33, false), (210, false), (163, false), (63, false), (48, false)] else
  bif i == 30 then [(121, false), (192, false), (6, true), (20, false), (117, false), (33, false), (34, false), (153, false), (210, false), (30, true), (26, true), (31, true), (27, true), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (44, false), (36, true), (50, false), (48, false)] else
  bif i == 31 then [(17, true), (16, true), (33, false), (34, false), (21, true), (210, false), (25, false), (73, false), (30, true), (26, true), (31, true), (27, true), (60, false), (62, false), (28, true), (29, true), (69, false), (65, false), (63, false), (64, false), (58, false), (47, false), (292, true), (37, false), (39, false), (36, true), (42, false), (271, true), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLLLR (i : Nat) : Clause :=
  bif i.blt 24 then databaseLLLLLLRL i else databaseLLLLLLRR i

noncomputable def databaseLLLLLL (i : Nat) : Clause :=
  bif i.blt 16 then databaseLLLLLLL i else databaseLLLLLLR i

noncomputable def databaseLLLLLRLL (i : Nat) : Clause :=
  bif i == 32 then [(173, true), (98, true), (87, false), (75, false), (33, false), (34, false), (153, false), (163, false), (63, false), (64, false), (49, false), (48, false)] else
  bif i == 33 then [(80, false), (138, true), (98, true), (20, false), (87, false), (16, true), (25, false)] else
  bif i == 34 then [(83, true), (18, true), (192, false), (20, false), (34, false), (225, true), (153, false), (30, true), (31, true), (27, true), (28, true), (29, true), (65, false), (64, false), (49, false), (36, true), (50, false)] else
  bif i == 35 then [(98, true), (20, false), (6, true), (17, false), (16, true), (33, false), (34, false), (21, true), (210, false), (25, false), (163, false), (30, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (47, false), (43, false), (36, true), (50, false), (48, false)] else
  bif i == 36 then [(20, false), (6, true), (17, false), (16, true), (33, false), (34, false), (21, true), (210, false), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (47, false), (44, false), (43, false), (36, true), (42, false), (50, false), (48, false)] else
  bif i == 37 then [(6, true), (17, false), (16, true), (33, false), (34, false), (21, true), (210, false), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (64, false), (47, false), (292, true), (37, false), (44, false), (43, false), (36, true), (42, false), (50, false), (48, false)] else
  bif i == 38 then [(16, true), (33, false), (34, false), (21, true), (210, false), (175, true), (25, false), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (29, true), (69, false), (65, false), (63, false), (64, false), (58, false), (47, false), (292, true), (37, false), (40, false), (39, false), (36, true), (42, false), (271, true), (50, false), (48, false)] else
  bif i == 39 then [(6, false), (156, false), (34, false), (21, true), (210, false), (175, true), (26, true), (74, false), (62, false), (57, false), (63, false), (37, false), (40, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLLRLR (i : Nat) : Clause :=
  bif i == 40 then [(20, true), (7, true), (33, false), (34, false), (21, true), (210, false), (175, true), (26, true), (74, false), (62, false), (57, false), (63, false), (64, false), (49, false), (37, false), (40, false), (42, false), (50, false), (48, false)] else
  bif i == 41 then [(156, false), (6, true), (20, false), (7, true), (16, false), (210, false), (26, true), (63, false), (37, false), (50, false)] else
  bif i == 42 then [(22, false), (79, false), (83, false), (116, false), (19, false), (18, false), (6, true), (20, false), (16, false), (139, true), (25, false)] else
  bif i == 43 then [(33, false), (34, false), (21, true), (210, false), (175, true), (25, false), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (29, true), (69, false), (65, false), (63, false), (64, false), (58, false), (47, false), (292, true), (37, false), (40, false), (39, false), (36, true), (42, false), (271, true), (50, false), (48, false)] else
  bif i == 44 then [(98, false), (17, true), (18, false), (33, true), (139, true), (25, false), (163, false), (30, true), (31, true), (27, true), (28, true), (29, true), (196, false), (39, false)] else
  bif i == 45 then [(16, false), (6, true), (20, false), (33, true), (34, false), (153, false), (210, false), (25, false), (30, true), (26, true), (31, true), (27, true), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (196, false), (37, false), (39, false), (43, false), (36, true), (50, false), (48, false)] else
  bif i == 46 then [(88, false), (106, false), (17, true), (98, true), (16, true), (20, false), (139, true), (25, false)] else
  bif i == 47 then [(211, false), (224, true), (126, false), (83, false), (19, false), (18, false), (98, true), (6, true), (225, true), (21, true), (25, false), (26, true)] else
  []

noncomputable def databaseLLLLLRL (i : Nat) : Clause :=
  bif i.blt 40 then databaseLLLLLRLL i else databaseLLLLLRLR i

noncomputable def databaseLLLLLRRL (i : Nat) : Clause :=
  bif i == 48 then [(32, false), (1, false), (109, true), (5, true), (4, true), (18, false), (87, false), (34, false), (210, false), (25, false), (163, false), (62, false), (47, false), (39, false), (45, false)] else
  bif i == 49 then [(17, true), (19, false), (18, false), (98, true), (16, true), (6, true), (20, false), (33, true), (34, false), (21, true), (210, false), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (64, false), (49, false), (47, false), (196, false), (39, false), (44, false), (36, true), (45, false), (50, false)] else
  bif i == 50 then [(5, true), (17, false), (4, true), (19, false), (18, false), (98, true), (16, true), (6, true), (33, true), (225, true), (21, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (49, false), (47, false), (196, false), (37, false)] else
  bif i == 51 then [(212, false), (138, true), (83, false), (19, false), (18, false), (98, true), (6, true), (21, true), (176, true), (25, false), (26, true)] else
  bif i == 52 then [(19, false), (18, false), (98, true), (16, true), (6, true), (20, false), (33, true), (34, false), (21, true), (210, false), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (64, false), (49, false), (47, false), (196, false), (37, false), (39, false), (44, false), (36, true), (45, false), (50, false)] else
  bif i == 53 then [(5, false), (202, true), (173, false), (125, false), (6, true), (20, false), (33, true), (30, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (47, false), (36, true), (50, false)] else
  bif i == 54 then [(156, false), (98, true), (16, true), (6, true), (20, false), (33, true), (34, false), (225, true), (210, false), (175, true), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (47, false), (196, false), (44, false), (36, true), (50, false)] else
  bif i == 55 then [(98, true), (16, true), (6, true), (20, false), (33, true), (34, false), (21, true), (210, false), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (64, false), (49, false), (47, false), (196, false), (37, false), (39, false), (44, false), (36, true), (45, false), (50, false)] else
  []

noncomputable def databaseLLLLLRRR (i : Nat) : Clause :=
  bif i == 56 then [(20, false), (33, true), (34, false), (21, true), (210, false), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (64, false), (59, false), (49, false), (47, false), (196, false), (37, false), (39, false), (44, false), (43, false), (36, true), (45, false), (50, false), (48, false)] else
  bif i == 57 then [(98, false), (138, true), (33, true), (153, false), (175, true), (30, true), (26, true), (31, true), (27, true), (28, true), (29, true), (59, false), (47, false), (196, false), (40, false), (36, true), (48, false)] else
  bif i == 58 then [(16, false), (32, false), (6, true), (156, false), (34, false), (210, false), (25, false), (26, true), (280, true), (48, false)] else
  bif i == 59 then [(164, false), (35, false), (156, false), (210, false), (175, true), (59, false), (47, false)] else
  bif i == 60 then [(35, false), (16, true), (32, false), (87, false), (138, true), (156, false), (34, false), (210, false), (175, true), (25, false), (26, true), (62, false), (63, false), (59, false), (47, false), (37, false), (44, false), (45, false), (50, false)] else
  bif i == 61 then [(32, false), (6, true), (156, false), (173, false), (192, false), (34, false), (210, false), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (63, false), (59, false), (47, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 62 then [(34, false), (21, true), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (69, false), (65, false), (63, false), (64, false), (58, false), (59, false), (47, false), (292, true), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 63 then [(32, true), (202, true), (173, false), (34, true), (21, true), (30, true), (26, true), (31, true), (27, true), (28, true), (29, true), (65, false), (63, false), (292, true), (37, false), (36, true), (45, false)] else
  []

noncomputable def databaseLLLLLRR (i : Nat) : Clause :=
  bif i.blt 56 then databaseLLLLLRRL i else databaseLLLLLRRR i

noncomputable def databaseLLLLLR (i : Nat) : Clause :=
  bif i.blt 48 then databaseLLLLLRL i else databaseLLLLLRR i

noncomputable def databaseLLLLL (i : Nat) : Clause :=
  bif i.blt 32 then databaseLLLLLL i else databaseLLLLLR i

noncomputable def databaseLLLLRLLL (i : Nat) : Clause :=
  bif i == 64 then [(211, false), (137, true), (156, false), (21, true), (26, true), (63, false), (37, false), (50, false)] else
  bif i == 65 then [(137, true), (32, false), (156, false), (34, true), (21, true), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (59, false), (49, false), (47, false), (37, false), (40, false), (36, true), (45, false), (50, false), (48, false)] else
  bif i == 66 then [(20, true), (34, true), (21, true), (210, false), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (59, false), (47, false), (292, true), (37, false), (40, false), (39, false), (43, false), (36, true), (45, false), (50, false), (48, false)] else
  bif i == 67 then [(156, false), (20, false), (34, true), (21, true), (210, false), (175, true), (25, false), (30, true), (26, true), (31, true), (27, true), (62, false), (28, true), (29, true), (65, false), (63, false), (59, false), (47, false), (292, true), (37, false), (40, false), (36, true), (42, false), (45, false), (50, false), (48, false)] else
  bif i == 68 then [(201, true), (19, false), (18, false), (156, true), (20, false), (34, true), (210, false), (25, false), (26, true), (62, false), (57, false), (69, false), (65, false), (63, false), (58, false), (49, false), (47, false), (37, false), (40, false), (39, false), (36, true), (45, false), (50, false), (48, false)] else
  bif i == 69 then [(224, true), (211, false), (19, false), (18, false), (20, false), (34, true), (21, true), (25, false), (30, true), (26, true), (74, false), (31, true), (27, true), (57, false), (28, true), (29, true), (65, false), (63, false), (49, false), (37, false), (40, false), (36, true), (50, false), (48, false)] else
  bif i == 70 then [(21, true), (73, false), (30, true), (26, true), (74, false), (31, true), (27, true), (60, false), (62, false), (57, false), (28, true), (69, false), (65, false), (63, false), (64, false), (58, false), (59, false), (47, false), (292, true), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 71 then [(151, true), (11, true), (24, false), (20, false), (138, true), (34, true), (33, true), (21, false), (25, false), (30, true), (31, true), (28, true), (29, true), (65, false), (64, false), (49, false), (47, false), (37, false), (38, false), (36, true), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLRLLR (i : Nat) : Clause :=
  bif i == 72 then [(24, false), (20, false), (34, true), (33, true), (21, false), (25, false), (163, false), (30, true), (31, true), (27, true), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (38, false), (40, false), (36, true), (50, false), (48, false)] else
  bif i == 73 then [(20, false), (34, true), (33, true), (21, false), (176, true), (25, false), (30, true), (26, true), (31, true), (27, true), (28, true), (29, true), (65, false), (63, false), (64, false), (49, false), (47, false), (37, false), (38, false), (40, false), (36, true), (50, false), (48, false)] else
  bif i == 74 then [(164, false), (153, false), (34, true), (33, true), (210, false), (175, true), (25, false), (163, false), (30, true), (31, true), (27, true), (28, true), (29, true), (59, false), (47, false), (39, false), (36, true)] else
  bif i == 75 then [(173, true), (20, true), (26, true)] else
  bif i == 76 then [(56, true), (408, true), (47, false), (292, true), (341, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 77 then [(53, true), (45, false), (297, true), (50, false), (54, true), (434, true)] else
  bif i == 78 then [(288, false), (70, true), (53, false), (316, false), (50, false), (434, true)] else
  bif i == 79 then [(288, true), (53, false), (316, false), (50, false), (434, true)] else
  []

noncomputable def databaseLLLLRLL (i : Nat) : Clause :=
  bif i.blt 72 then databaseLLLLRLLL i else databaseLLLLRLLR i

noncomputable def databaseLLLLRLRL (i : Nat) : Clause :=
  bif i == 80 then [(21, false), (176, true), (31, true), (28, true), (68, false), (63, false), (163, false), (29, true), (49, false), (27, true), (47, false), (73, false), (74, false), (57, false), (30, true), (62, false), (60, false), (69, false), (33, true), (37, false), (38, false), (40, false), (36, true), (53, false)] else
  bif i == 81 then [(34, true), (21, true), (210, false), (31, true), (28, true), (65, false), (63, false), (26, true), (59, false), (29, true), (292, true), (47, false), (74, false), (67, false), (57, false), (30, true), (62, false), (192, false), (37, false), (40, false), (39, false), (43, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 82 then [(211, false), (34, false), (21, true), (31, true), (28, true), (65, false), (63, false), (26, true), (59, false), (29, true), (49, false), (27, true), (47, false), (67, false), (30, true), (62, false), (64, false), (33, true), (196, false), (37, false), (39, false), (44, false), (43, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 83 then [(137, true), (125, false), (34, false), (21, true), (31, true), (28, true), (65, false), (68, false), (63, false), (26, true), (59, false), (29, true), (49, false), (47, false), (74, false), (67, false), (57, false), (30, true), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (39, false), (44, false), (43, false), (36, true), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 84 then [(20, true), (35, false), (32, false), (34, false), (21, true), (31, true), (28, true), (63, false), (26, true), (59, false), (29, true), (27, true), (47, false), (74, false), (57, false), (30, true), (62, false), (192, false), (280, true), (45, false), (50, false), (48, false)] else
  bif i == 85 then [(31, true), (28, true), (65, false), (68, false), (63, false), (26, true), (59, false), (29, true), (292, true), (47, false), (73, false), (74, false), (67, false), (57, false), (30, true), (62, false), (60, false), (69, false), (64, false), (280, true), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 86 then [(28, true), (65, false), (68, false), (63, false), (59, false), (29, true), (292, true), (47, false), (73, false), (74, false), (67, false), (57, false), (62, false), (60, false), (69, false), (64, false), (280, true), (70, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 87 then [(31, false), (63, false), (26, true), (59, false), (189, false), (49, false), (47, false), (73, false), (57, false), (192, false), (64, false), (37, false), (40, false), (39, false), (44, false), (43, false), (36, true), (42, false), (70, false), (53, false), (45, false), (50, false)] else
  []

noncomputable def databaseLLLLRLRR (i : Nat) : Clause :=
  bif i == 88 then [(211, false), (25, true), (63, false), (26, true), (37, false), (50, false)] else
  bif i == 89 then [(25, true), (34, true), (190, false), (28, false), (65, false), (68, false), (63, false), (26, true), (59, false), (49, false), (47, false), (74, false), (57, false), (62, false), (64, false), (33, true), (37, false), (38, false), (40, false), (36, true), (42, false), (53, false), (50, false), (48, false)] else
  bif i == 90 then [(164, false), (11, true), (34, true), (190, false), (28, false), (65, false), (49, false), (47, false), (62, false), (33, true), (38, false), (36, true), (42, false), (50, false), (48, false)] else
  bif i == 91 then [(138, true), (151, true), (97, false), (20, false), (32, false), (11, true), (47, false), (62, false)] else
  bif i == 92 then [(151, true), (97, false), (5, true), (20, false), (16, true), (32, false), (24, false), (11, true), (210, false), (140, true), (28, false), (68, false), (163, false), (47, false), (74, false), (57, false), (62, false), (37, false), (38, false), (40, false), (53, false)] else
  bif i == 93 then [(20, false), (153, false), (32, false), (35, false), (24, false), (11, true), (210, false), (140, true), (28, false), (65, false), (68, false), (163, false), (47, false), (74, false), (57, false), (62, false), (37, false), (38, false), (40, false), (53, false), (50, false), (48, false)] else
  bif i == 94 then [(5, true), (98, true), (156, false), (16, true), (210, false), (68, false), (163, false), (74, false), (57, false), (38, false), (40, false), (53, false)] else
  bif i == 95 then [(202, true), (24, false), (11, true), (25, false), (210, false), (34, true), (140, true), (28, false), (65, false), (68, false), (26, true), (49, false), (47, false), (74, false), (57, false), (62, false), (33, true), (37, false), (38, false), (40, false), (39, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLRLR (i : Nat) : Clause :=
  bif i.blt 88 then databaseLLLLRLRL i else databaseLLLLRLRR i

noncomputable def databaseLLLLRL (i : Nat) : Clause :=
  bif i.blt 80 then databaseLLLLRLL i else databaseLLLLRLR i

noncomputable def databaseLLLLRRLL (i : Nat) : Clause :=
  bif i == 96 then [(20, true), (211, false), (11, true), (68, false), (26, true), (74, false), (57, false), (38, false), (40, false), (53, false)] else
  bif i == 97 then [(137, true), (174, true), (11, true), (34, true), (190, false), (28, false), (68, false), (163, false), (49, false), (47, false), (74, false), (57, false), (62, false), (69, false), (33, true), (37, false), (38, false), (40, false), (36, true), (42, false), (53, false)] else
  bif i == 98 then [(34, true), (140, true), (190, false), (28, false), (65, false), (68, false), (63, false), (26, true), (59, false), (49, false), (47, false), (74, false), (67, false), (57, false), (62, false), (69, false), (64, false), (33, true), (37, false), (38, false), (40, false), (39, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 99 then [(211, false), (83, false), (6, true), (24, false), (173, true), (25, false), (21, true), (163, false)] else
  bif i == 100 then [(98, true), (202, true), (92, false), (16, true), (19, false), (22, false), (88, false), (6, true), (24, false), (20, false), (23, false), (11, true), (8, true), (140, true), (28, false), (65, false), (47, false), (62, false), (33, true), (37, false), (44, false), (36, true), (42, false), (45, false), (50, false)] else
  bif i == 101 then [(35, true), (121, true), (202, true), (4, true), (22, false), (24, false), (151, true), (20, false), (23, false), (25, false), (11, true), (8, true), (140, true), (190, false), (28, false), (68, false), (163, false), (47, false), (74, false), (57, false), (62, false), (33, true), (37, false), (38, false), (40, false), (44, false), (36, true), (42, false), (53, false), (45, false)] else
  bif i == 102 then [(1, true), (5, true), (4, true), (16, true), (22, false), (88, false), (6, true), (20, false), (11, true), (8, true), (140, true)] else
  bif i == 103 then [(173, true), (25, false), (11, true), (8, true), (21, true), (34, false), (140, true), (190, false), (28, false), (65, false), (68, false), (26, true), (49, false), (47, false), (74, false), (57, false), (62, false), (64, false), (33, true), (37, false), (38, false), (40, false), (44, false), (36, true), (42, false), (53, false), (45, false), (50, false)] else
  []

noncomputable def databaseLLLLRRLR (i : Nat) : Clause :=
  bif i == 104 then [(5, true), (4, true), (88, false), (23, false), (139, true), (11, true), (34, false), (45, false)] else
  bif i == 105 then [(197, false), (97, false), (6, true), (202, true), (173, false), (11, true), (8, true), (190, false), (47, false), (62, false), (33, true)] else
  bif i == 106 then [(98, true), (117, true), (35, false), (88, false), (6, true), (25, false), (8, true), (34, false), (43, false), (45, false)] else
  bif i == 107 then [(126, true), (35, false), (88, false), (6, true), (23, false), (173, false), (25, false), (11, true), (8, true), (34, false), (190, false), (47, false), (62, false), (64, false), (33, true), (196, false), (43, false), (45, false), (48, false)] else
  bif i == 108 then [(23, false), (202, true), (173, false), (25, false), (11, true), (8, true), (157, true), (21, true), (34, false), (190, false), (65, false), (68, false), (26, true), (47, false), (74, false), (57, false), (62, false), (64, false), (196, false), (38, false), (40, false), (44, false), (43, false), (36, true), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 109 then [(25, false), (224, true), (11, true), (174, true), (21, true), (34, false), (190, false), (28, false), (65, false), (68, false), (26, true), (49, false), (47, false), (74, false), (57, false), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (44, false), (43, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 110 then [(224, true), (11, true), (174, true), (21, true), (34, false), (190, false), (28, false), (65, false), (68, false), (63, false), (26, true), (49, false), (47, false), (74, false), (57, false), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (44, false), (43, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 111 then [(174, true), (21, true), (34, false), (190, false), (28, false), (65, false), (68, false), (63, false), (26, true), (49, false), (47, false), (74, false), (67, false), (57, false), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (39, false), (44, false), (43, false), (36, true), (42, false), (53, false), (45, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLRRL (i : Nat) : Clause :=
  bif i.blt 104 then databaseLLLLRRLL i else databaseLLLLRRLR i

noncomputable def databaseLLLLRRRL (i : Nat) : Clause :=
  bif i == 112 then [(11, true), (97, false), (6, true), (8, true), (174, false), (190, false), (47, false), (62, false), (33, true), (196, false)] else
  bif i == 113 then [(23, false), (174, false), (21, true), (190, false), (68, false), (63, false), (26, true), (59, false), (47, false), (74, false), (67, false), (57, false), (62, false), (33, true), (263, true), (53, false), (50, false)] else
  bif i == 114 then [(11, false), (97, false), (23, true), (155, false), (34, false), (190, false), (28, false), (63, false), (26, true), (59, false), (47, false), (67, false), (192, false), (263, true), (53, false), (50, false)] else
  bif i == 115 then [(88, false), (23, true), (174, false), (155, false), (34, false), (190, false), (28, false), (63, false), (26, true), (59, false), (47, false), (67, false), (62, false), (33, true), (263, true), (53, false), (50, false)] else
  bif i == 116 then [(97, false), (11, true), (88, true), (167, false), (174, false), (21, true), (34, false), (190, false), (28, false), (65, false), (49, false), (47, false), (62, false), (64, false), (33, true), (196, false), (38, false), (39, false), (36, true), (50, false), (48, false)] else
  bif i == 117 then [(6, true), (35, false), (157, true), (97, true), (88, true), (21, true), (28, false), (65, false), (38, false), (50, false), (48, false)] else
  bif i == 118 then [(224, true), (97, true), (11, true), (88, true), (167, false), (174, false), (21, true), (34, false), (190, false), (28, false), (65, false), (26, true), (74, false), (57, false), (62, false), (33, true), (196, false), (38, false), (40, false), (39, false), (36, true), (50, false), (48, false)] else
  bif i == 119 then [(6, false), (137, true), (23, true), (21, true), (34, false), (190, false), (28, false), (63, false), (26, true), (208, false), (292, true), (74, false), (67, false), (57, false), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (39, false), (43, false), (53, false), (50, false), (48, false)] else
  []

noncomputable def databaseLLLLRRRR (i : Nat) : Clause :=
  bif i == 120 then [(11, true), (88, true), (23, true), (174, false), (21, true), (34, false), (190, false), (28, false), (65, false), (63, false), (26, true), (208, false), (292, true), (47, false), (74, false), (67, false), (57, false), (62, false), (64, false), (196, false), (37, false), (38, false), (40, false), (39, false), (43, false), (36, true), (53, false), (50, false), (48, false)] else
  bif i == 121 then [(63, false), (59, false), (29, true), (292, true), (47, false), (73, false), (74, false), (57, false), (62, false), (378, true), (357, true), (64, false), (280, true), (70, false), (53, false), (45, false), (50, false), (48, false)] else
  bif i == 122 then [(45, false), (297, true), (50, false), (54, true), (434, true)] else
  bif i == 123 then [(55, true), (53, true), (317, true), (46, true), (54, true), (52, true)] else
  bif i == 124 then [(297, true), (50, false), (54, true), (434, true)] else
  bif i == 125 then [(305, false), (297, false), (329, true), (434, true)] else
  bif i == 126 then [(50, false), (54, true), (434, true)] else
  bif i == 127 then [(30, true), (6, true), (211, true), (174, false), (28, true), (153, false), (26, true), (27, true), (65, false), (68, false), (62, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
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
  bif i == 128 then [(32, false), (137, true), (30, false), (6, true), (62, false), (60, false), (64, false), (47, false), (45, false), (48, false)] else
  bif i == 129 then [(137, true), (30, false), (6, true), (202, true), (28, true), (21, true), (23, true), (26, true), (65, false), (62, false), (60, false), (185, false), (64, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 130 then [(6, true), (174, false), (28, true), (34, false), (23, true), (26, true), (27, true), (65, false), (73, false), (68, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 131 then [(224, true), (6, false), (174, false), (190, false), (21, true), (34, false), (26, true), (65, false), (74, false), (57, false), (62, false), (192, false), (55, false), (280, true), (48, false)] else
  bif i == 132 then [(175, true), (30, false), (127, true), (6, false), (21, true), (34, false), (23, true), (26, true), (67, false), (74, false), (57, false), (62, false), (53, false), (263, true), (48, false)] else
  bif i == 133 then [(30, false), (137, true), (6, false), (28, true), (21, true), (34, false), (23, true), (26, true), (67, false), (65, false), (74, false), (57, false), (62, false), (185, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 134 then [(174, false), (28, true), (34, false), (23, true), (26, true), (67, false), (65, false), (73, false), (74, false), (57, false), (68, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 135 then [(28, true), (34, false), (23, true), (70, false), (67, false), (65, false), (73, false), (74, false), (57, false), (68, false), (63, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  []

noncomputable def databaseLLLRLLLR (i : Nat) : Clause :=
  bif i == 136 then [(174, true), (28, false), (21, true), (34, false), (23, true), (189, false), (163, false), (70, false), (65, false), (73, false), (68, false), (62, false), (64, false), (53, false), (55, false), (49, false), (280, true), (48, false)] else
  bif i == 137 then [(25, false), (201, false), (87, false), (174, false), (180, false), (70, false), (67, false), (65, false), (60, false), (29, true), (64, false), (31, true), (53, false), (55, false), (280, true), (48, false)] else
  bif i == 138 then [(126, false), (168, false), (138, true), (209, false), (6, true), (28, false), (153, false), (38, false), (48, false)] else
  bif i == 139 then [(156, true), (12, false), (16, false), (126, true), (21, true)] else
  bif i == 140 then [(176, false), (201, false), (87, false), (180, false), (60, false), (29, true), (31, true), (49, false), (47, false), (280, true)] else
  bif i == 141 then [(137, true), (176, true), (25, true), (6, true), (28, false), (153, false), (23, true), (26, true), (38, false), (48, false)] else
  bif i == 142 then [(201, false), (6, true), (174, false), (28, false), (34, false), (23, true), (180, false), (26, true), (70, false), (67, false), (65, false), (73, false), (62, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (47, false), (280, true), (48, false)] else
  bif i == 143 then [(151, true), (32, false), (6, true), (139, true), (28, false), (34, false), (73, false), (62, false), (64, false), (55, false), (49, false), (47, false), (259, true), (48, false)] else
  []

noncomputable def databaseLLLRLLL (i : Nat) : Clause :=
  bif i.blt 136 then databaseLLLRLLLL i else databaseLLLRLLLR i

noncomputable def databaseLLLRLLRL (i : Nat) : Clause :=
  bif i == 144 then [(125, false), (88, false), (151, false), (25, true), (32, false), (21, true), (159, false), (208, false), (26, true), (62, false), (47, false), (40, false), (48, false)] else
  bif i == 145 then [(16, false), (156, false), (25, true), (177, true), (32, false), (28, false), (34, false), (23, true), (26, true), (40, false), (48, false)] else
  bif i == 146 then [(24, true), (156, false), (25, true), (177, true), (6, true), (23, true), (208, false), (26, true)] else
  bif i == 147 then [(224, true), (18, true), (8, false), (98, true), (16, true), (168, false), (164, false), (87, false), (153, false), (34, false), (27, true), (73, false), (68, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (280, true), (48, false)] else
  bif i == 148 then [(6, true), (28, false), (34, false), (23, true), (26, true), (27, true), (70, false), (67, false), (65, false), (73, false), (68, false), (62, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 149 then [(2, true), (16, true), (137, true), (6, false)] else
  bif i == 150 then [(16, true), (137, true), (164, false), (156, false), (6, false), (23, true), (62, false), (185, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 151 then [(16, false), (177, true), (25, true), (20, true), (28, false), (21, true), (34, false), (23, true), (180, false), (26, true), (60, false), (29, true), (31, true), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  []

noncomputable def databaseLLLRLLRR (i : Nat) : Clause :=
  bif i == 152 then [(16, true), (164, false), (6, false), (174, false), (28, false), (21, true), (34, false), (23, true), (180, false), (26, true), (65, false), (73, false), (74, false), (57, false), (62, false), (192, false), (29, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 153 then [(25, true), (6, false), (174, false), (28, false), (34, false), (23, true), (180, false), (26, true), (65, false), (73, false), (74, false), (57, false), (62, false), (60, false), (192, false), (29, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 154 then [(34, false), (23, true), (70, false), (67, false), (65, false), (73, false), (74, false), (57, false), (68, false), (63, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 155 then [(25, false), (28, false), (34, true), (167, false), (173, false), (163, false), (180, false), (70, false), (67, false), (65, false), (73, false), (57, false), (68, false), (29, true), (31, true), (53, false), (55, false), (280, true), (48, false)] else
  bif i == 156 then [(21, false), (164, false), (28, false), (34, true), (173, false), (163, false), (180, false), (57, false), (69, false), (62, false), (60, false), (29, true), (31, true), (53, false), (49, false), (47, false), (280, true), (48, false)] else
  bif i == 157 then [(224, true), (174, false), (153, false), (164, false), (28, false), (6, false), (201, false), (23, true), (180, false), (73, false), (29, true), (31, true), (55, false), (259, true), (48, false)] else
  bif i == 158 then [(126, false), (137, true), (153, false), (168, false), (28, false), (201, false), (73, false), (185, false), (55, false), (49, false), (47, false), (259, true), (48, false)] else
  bif i == 159 then [(157, false), (16, false), (25, true), (197, false), (159, false), (189, false), (26, true), (33, true), (40, false), (48, false)] else
  []

noncomputable def databaseLLLRLLR (i : Nat) : Clause :=
  bif i.blt 152 then databaseLLLRLLRL i else databaseLLLRLLRR i

noncomputable def databaseLLLRLL (i : Nat) : Clause :=
  bif i.blt 144 then databaseLLLRLLL i else databaseLLLRLLR i

noncomputable def databaseLLLRLRLL (i : Nat) : Clause :=
  bif i == 160 then [(8, false), (30, false), (137, true), (21, true), (25, true), (28, false), (6, false), (197, false), (23, true), (189, false), (26, true), (73, false), (62, false), (185, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 161 then [(156, false), (225, true), (176, true), (137, true), (25, true), (6, false), (197, false), (23, true), (189, false), (26, true), (62, false), (185, false), (33, true), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 162 then [(8, true), (126, true), (137, true), (21, true), (25, true), (6, false), (197, false), (23, true), (180, false), (26, true), (62, false), (60, false), (29, true), (33, true), (31, true), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 163 then [(28, false), (6, false), (34, true), (23, true), (26, true), (70, false), (67, false), (65, false), (73, false), (57, false), (69, false), (68, false), (62, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 164 then [(175, false), (28, true), (201, false), (163, false), (27, true), (57, false), (29, true), (31, true), (49, false), (47, false), (263, true), (48, false)] else
  bif i == 165 then [(153, false), (164, false), (137, true), (175, true), (28, true), (6, false), (201, false), (23, true), (26, true), (27, true), (67, false), (29, true), (31, true), (53, false), (39, false)] else
  bif i == 166 then [(21, false), (176, true), (28, true), (163, false), (27, true), (73, false), (74, false), (57, false), (69, false), (68, false), (63, false), (62, false), (60, false), (29, true), (33, true), (31, true), (53, false), (49, false), (47, false), (263, true), (48, false)] else
  bif i == 167 then [(137, true), (153, false), (175, true), (28, true), (6, false), (201, false), (23, true), (26, true), (27, true), (70, false), (67, false), (29, true), (31, true), (53, false), (55, false), (261, true)] else
  []

noncomputable def databaseLLLRLRLR (i : Nat) : Clause :=
  bif i == 168 then [(6, false), (34, true), (23, true), (26, true), (70, false), (67, false), (65, false), (73, false), (74, false), (57, false), (69, false), (68, false), (63, false), (62, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 169 then [(224, true), (21, true), (190, false), (34, true), (173, false), (23, true), (65, false), (192, false), (55, false), (280, true)] else
  bif i == 170 then [(28, true), (6, true), (34, true), (23, true), (26, true), (70, false), (67, false), (65, false), (73, false), (74, false), (57, false), (69, false), (68, false), (63, false), (62, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (47, false), (280, true), (48, false)] else
  bif i == 171 then [(23, true), (70, false), (67, false), (65, false), (73, false), (74, false), (57, false), (69, false), (68, false), (63, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 172 then [(174, false), (224, true), (201, false), (197, false), (88, false), (6, true), (8, true), (23, false), (180, false), (62, false), (29, true), (33, true), (31, true), (47, false), (280, true)] else
  bif i == 173 then [(0, true), (11, true), (32, false), (1, true), (81, true), (139, true), (91, false), (62, false), (47, false)] else
  bif i == 174 then [(210, true), (1, true), (81, true), (20, false), (139, true), (167, false), (21, true), (201, false), (34, true), (97, false), (91, false), (23, false), (180, false), (62, false), (60, false), (29, true), (59, false), (33, true), (31, true), (47, false), (280, true)] else
  bif i == 175 then [(25, true), (174, true), (21, true), (201, false), (34, true), (88, false), (23, false), (180, false), (70, false), (73, false), (62, false), (60, false), (29, true), (59, false), (33, true), (31, true), (55, false), (47, false), (280, true), (48, false)] else
  []

noncomputable def databaseLLLRLRL (i : Nat) : Clause :=
  bif i.blt 168 then databaseLLLRLRLL i else databaseLLLRLRLR i

noncomputable def databaseLLLRLRRL (i : Nat) : Clause :=
  bif i == 176 then [(25, false), (21, true), (34, true), (28, false), (97, false), (91, false), (6, true), (8, true), (189, false), (163, false), (70, false), (67, false), (65, false), (68, false), (53, false), (55, false), (280, true), (48, false)] else
  bif i == 177 then [(21, true), (34, true), (28, false), (88, false), (6, true), (23, false), (180, false), (70, false), (67, false), (65, false), (73, false), (68, false), (62, false), (60, false), (29, true), (59, false), (31, true), (53, false), (55, false), (47, false), (280, true), (48, false)] else
  bif i == 178 then [(34, true), (28, false), (88, false), (6, true), (23, false), (70, false), (67, false), (65, false), (73, false), (57, false), (69, false), (68, false), (62, false), (60, false), (29, true), (59, false), (53, false), (55, false), (49, false), (47, false), (280, true), (48, false)] else
  bif i == 179 then [(25, true), (211, false), (21, true), (26, true)] else
  bif i == 180 then [(211, false), (21, true), (34, false), (97, false), (6, true), (8, true), (26, true), (70, false), (55, false), (280, true)] else
  bif i == 181 then [(25, false), (174, true), (80, true), (16, true), (30, false), (127, true), (210, false), (21, true), (70, false), (67, false), (73, false), (60, false), (53, false), (55, false), (49, false), (280, true)] else
  bif i == 182 then [(202, false), (21, true), (34, false), (88, false), (6, true), (8, true), (23, false), (180, false), (26, true), (70, false), (67, false), (73, false), (60, false), (29, true), (64, false), (53, false), (55, false), (49, false), (280, true)] else
  bif i == 183 then [(19, false), (98, true), (34, false), (88, false), (73, false), (64, false), (55, false), (49, false), (37, false)] else
  []

noncomputable def databaseLLLRLRRR (i : Nat) : Clause :=
  bif i == 184 then [(10, true), (11, true), (174, false), (156, false), (140, true), (25, true), (16, true), (34, false), (88, false), (6, true), (8, true), (23, false), (208, false), (189, false), (26, true), (49, false), (305, true), (280, true), (48, false)] else
  bif i == 185 then [(0, true), (98, true), (88, false)] else
  bif i == 186 then [(98, true), (25, true), (30, false), (34, false), (88, false), (6, true), (8, true), (23, false), (189, false), (26, true), (73, false), (62, false), (60, false), (59, false), (64, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 187 then [(20, true), (223, true), (167, false), (21, true), (34, false), (28, false), (6, true), (208, false), (189, false), (73, false), (62, false), (64, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 188 then [(174, false), (0, true), (98, false), (16, true), (34, false), (88, false), (6, true), (8, true), (23, false), (189, false), (62, false), (59, false), (33, true), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 189 then [(0, true), (20, false), (98, false), (173, false), (25, true), (16, true), (155, false), (34, false), (88, false), (6, true), (8, true), (23, false), (189, false), (26, true), (73, false), (62, false), (59, false), (64, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 190 then [(25, true), (30, false), (34, false), (28, false), (88, false), (6, true), (8, true), (23, false), (189, false), (26, true), (73, false), (62, false), (60, false), (59, false), (64, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 191 then [(167, false), (209, false), (32, false), (174, true), (153, false), (34, false), (28, false), (6, true), (73, false), (62, false), (64, false), (55, false), (49, false), (47, false), (259, true), (48, false)] else
  []

noncomputable def databaseLLLRLRR (i : Nat) : Clause :=
  bif i.blt 184 then databaseLLLRLRRL i else databaseLLLRLRRR i

noncomputable def databaseLLLRLR (i : Nat) : Clause :=
  bif i.blt 176 then databaseLLLRLRL i else databaseLLLRLRR i

noncomputable def databaseLLLRL (i : Nat) : Clause :=
  bif i.blt 160 then databaseLLLRLL i else databaseLLLRLR i

noncomputable def databaseLLLRRLLL (i : Nat) : Clause :=
  bif i == 192 then [(30, false), (202, true), (34, false), (28, false), (88, false), (6, true), (8, true), (23, false), (189, false), (70, false), (67, false), (65, false), (73, false), (62, false), (60, false), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 193 then [(167, true), (140, true), (202, true), (34, false), (28, false), (88, false), (6, true), (8, true), (23, false), (26, true), (70, false), (67, false), (65, false), (62, false), (33, true), (53, false), (55, false), (47, false), (280, true)] else
  bif i == 194 then [(126, false), (167, false), (209, false), (153, false), (34, false), (88, false), (73, false), (64, false), (55, false), (49, false), (37, false)] else
  bif i == 195 then [(174, true), (16, true), (167, false), (209, false), (190, false), (21, true), (34, false), (28, false), (88, false), (6, true), (26, true), (70, false), (73, false), (62, false), (64, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 196 then [(16, true), (167, false), (190, false), (21, true), (34, false), (28, false), (88, false), (6, true), (8, true), (23, false), (189, false), (70, false), (73, false), (62, false), (59, false), (64, false), (33, true), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 197 then [(197, false), (16, false), (139, true), (190, false), (202, true), (21, true), (34, false), (28, false), (225, true), (6, true), (26, true), (73, false), (62, false), (64, false), (33, true), (55, false), (49, false), (47, false), (280, true), (48, false)] else
  bif i == 198 then [(28, false), (88, false), (6, true), (23, false), (70, false), (67, false), (65, false), (73, false), (57, false), (69, false), (68, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 199 then [(16, false), (173, false), (211, true), (153, false), (28, true), (88, false), (23, false), (26, true), (27, true), (29, true), (59, false), (64, false), (33, true), (31, true), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  []

noncomputable def databaseLLLRRLLR (i : Nat) : Clause :=
  bif i == 200 then [(30, true), (25, true), (16, true), (139, true), (211, true), (34, false), (21, true), (28, true), (88, false), (6, true), (27, true), (70, false), (65, false), (73, false), (68, false), (62, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 201 then [(167, false), (34, false), (21, true), (28, true), (88, false), (6, true), (23, false), (27, true), (70, false), (65, false), (73, false), (68, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 202 then [(34, false), (21, true), (28, true), (88, false), (6, true), (23, false), (27, true), (70, false), (67, false), (65, false), (73, false), (68, false), (62, false), (60, false), (29, true), (59, false), (64, false), (53, false), (55, false), (49, false), (305, true), (47, false), (280, true), (48, false)] else
  bif i == 203 then [(16, false), (34, true), (21, true), (28, true), (88, false), (23, false), (26, true), (27, true), (65, false), (29, true), (64, false), (33, true), (31, true), (55, false), (280, true), (48, false)] else
  bif i == 204 then [(317, true), (280, true), (54, true), (434, true)] else
  bif i == 205 then [(33, true), (16, true), (21, true), (34, true), (88, false), (23, false), (190, false), (73, false), (180, false), (65, false), (62, false), (70, false), (29, true), (60, false), (31, true), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 206 then [(25, false), (33, false), (16, true), (34, true), (88, false), (27, true), (163, false), (65, false), (28, true), (70, false), (29, true), (60, false), (31, true), (63, false), (49, false), (55, false), (40, false), (45, false), (36, true), (48, false)] else
  bif i == 207 then [(35, true), (25, true), (33, false), (16, true), (21, true), (34, true), (97, false), (6, true), (190, false), (73, false), (26, true), (62, false), (70, false), (63, false), (47, false), (55, false), (37, false), (40, false), (36, true), (48, false)] else
  []

noncomputable def databaseLLLRRLL (i : Nat) : Clause :=
  bif i.blt 200 then databaseLLLRRLLL i else databaseLLLRRLLR i

noncomputable def databaseLLLRRLRL (i : Nat) : Clause :=
  bif i == 208 then [(201, false), (121, true), (139, true), (211, true), (164, false), (33, false), (224, true), (16, true), (21, true), (91, false), (27, true), (65, false), (28, true), (70, false), (29, true), (60, false), (31, true), (63, false), (49, false), (55, false), (40, false), (45, false), (48, false)] else
  bif i == 209 then [(210, false), (32, false), (11, true), (35, false), (25, true), (175, true), (224, true), (21, true), (97, false), (26, true), (62, false), (59, false), (47, false)] else
  bif i == 210 then [(174, true), (75, false), (30, false), (32, false), (121, true), (81, true), (25, true), (33, false), (16, true), (73, false), (26, true), (62, false), (60, false), (63, false), (47, false), (55, false), (37, false), (45, false), (48, false)] else
  bif i == 211 then [(16, true), (21, true), (34, true), (88, false), (6, true), (23, false), (27, true), (73, false), (65, false), (62, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 212 then [(25, true), (210, false), (30, true), (16, false), (21, true), (34, true), (97, false), (23, false), (27, true), (26, true), (28, true), (29, true), (31, true), (59, false), (47, false), (36, true)] else
  bif i == 213 then [(21, true), (34, true), (88, false), (6, true), (23, false), (27, true), (73, false), (72, false), (65, false), (62, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 214 then [(34, true), (88, false), (6, true), (23, false), (27, true), (73, false), (72, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (69, false), (63, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 215 then [(173, true), (210, false), (21, true), (34, false), (88, false), (73, false), (26, true), (70, false), (64, false), (49, false), (55, false), (37, false), (40, false)] else
  []

noncomputable def databaseLLLRRLRR (i : Nat) : Clause :=
  bif i == 216 then [(30, true), (197, false), (104, false), (21, true), (34, false), (88, false), (27, true), (73, false), (26, true), (28, true), (70, false), (29, true), (31, true), (64, false), (49, false), (55, false), (37, false), (40, false), (48, false)] else
  bif i == 217 then [(173, false), (126, false), (16, true), (30, false), (108, false), (197, false), (34, false), (88, false), (6, true), (190, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (271, true), (48, false)] else
  bif i == 218 then [(25, false), (34, false), (88, false), (6, true), (27, true), (73, false), (72, false), (26, true), (65, false), (62, false), (28, true), (70, false), (29, true), (60, false), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (37, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 219 then [(197, false), (201, true), (16, true), (30, false), (167, false), (173, false), (34, false), (88, false), (190, false), (73, false), (65, false), (62, false), (60, false), (64, false), (49, false), (47, false), (55, false), (37, false), (45, false)] else
  bif i == 220 then [(126, true), (192, true), (11, true), (100, true), (16, true), (30, false), (91, false), (23, false), (65, false), (62, false), (60, false), (49, false), (47, false), (45, false), (43, false)] else
  bif i == 221 then [(117, true), (81, true), (32, false), (33, false), (16, true), (30, false), (65, false), (62, false), (60, false), (49, false), (47, false), (45, false)] else
  bif i == 222 then [(17, false), (117, false), (81, true), (32, false), (33, false), (108, false), (140, true), (91, false), (23, false), (65, false), (62, false), (49, false), (47, false), (43, false)] else
  bif i == 223 then [(15, true), (17, true), (33, false), (11, true), (16, true), (128, true), (140, true), (34, false), (91, false), (23, false), (271, true)] else
  []

noncomputable def databaseLLLRRLR (i : Nat) : Clause :=
  bif i.blt 216 then databaseLLLRRLRL i else databaseLLLRRLRR i

noncomputable def databaseLLLRRL (i : Nat) : Clause :=
  bif i.blt 208 then databaseLLLRRLL i else databaseLLLRRLR i

noncomputable def databaseLLLRRRLL (i : Nat) : Clause :=
  bif i == 224 then [(192, true), (11, true), (16, true), (30, false), (25, true), (34, false), (88, false), (23, false), (208, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (49, false), (47, false), (55, false), (37, false), (271, true), (48, false)] else
  bif i == 225 then [(201, true), (16, true), (30, false), (25, true), (34, false), (88, false), (23, false), (190, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (196, false), (37, false), (36, true), (271, true), (48, false)] else
  bif i == 226 then [(30, false), (25, true), (34, false), (88, false), (23, false), (190, false), (189, false), (73, false), (72, false), (65, false), (62, false), (70, false), (60, false), (63, false), (64, false), (49, false), (58, false), (59, false), (47, false), (55, false), (196, false), (37, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 227 then [(210, false), (16, true), (139, true), (25, true), (21, true), (34, false), (88, false), (73, false), (26, true), (70, false), (64, false), (49, false), (55, false), (37, false), (40, false)] else
  bif i == 228 then [(16, true), (30, true), (25, true), (21, true), (34, false), (88, false), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (70, false), (29, true), (31, true), (63, false), (64, false), (49, false), (47, false), (55, false), (196, false), (37, false), (40, false), (48, false)] else
  bif i == 229 then [(200, true), (16, false), (126, true), (30, true), (25, true), (21, true), (23, false), (27, true), (26, true), (65, false), (62, false), (28, true), (29, true), (31, true), (63, false), (49, false), (58, false), (59, false), (47, false), (196, false), (37, false), (40, false), (45, false), (36, true), (48, false)] else
  bif i == 230 then [(32, false), (138, true), (175, true), (16, false), (21, true), (34, false), (88, false), (27, true), (73, false), (72, false), (26, true), (62, false), (28, true), (29, true), (31, true), (63, false), (64, false), (58, false), (59, false), (47, false), (55, false), (37, false), (40, false), (44, false), (43, false), (36, true), (48, false)] else
  bif i == 231 then [(88, false), (6, true), (23, false), (27, true), (73, false), (72, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (69, false), (63, false), (64, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  []

noncomputable def databaseLLLRRRLR (i : Nat) : Clause :=
  bif i == 232 then [(156, true), (210, false), (25, true), (21, true), (16, false), (6, true), (26, true)] else
  bif i == 233 then [(210, false), (25, true), (21, true), (16, false), (225, true), (6, true), (26, true)] else
  bif i == 234 then [(34, false), (30, true), (16, false), (225, true), (7, false), (6, true), (23, false), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (29, true), (60, false), (31, true), (63, false), (64, false), (49, false), (58, false), (59, false), (47, false), (196, false), (37, false), (40, false), (45, false), (43, false), (36, true), (48, false)] else
  bif i == 235 then [(25, true), (34, true), (30, true), (16, false), (225, true), (7, false), (6, true), (27, true), (26, true), (57, false), (28, true), (29, true), (69, false), (31, true), (63, false), (49, false), (45, false), (36, true)] else
  bif i == 236 then [(33, true), (35, true), (34, true), (16, false), (225, true), (27, true), (72, false), (26, true), (29, true), (68, false), (31, true), (49, false), (58, false), (47, false), (55, false), (37, false), (38, false), (40, false), (44, false), (36, true), (42, false), (48, false)] else
  bif i == 237 then [(16, false), (225, true), (7, false), (6, true), (23, false), (27, true), (73, false), (72, false), (65, false), (62, false), (57, false), (70, false), (29, true), (60, false), (68, false), (69, false), (63, false), (64, false), (49, false), (58, false), (59, false), (47, false), (55, false), (45, false), (44, false), (43, false), (42, false), (263, true), (48, false)] else
  bif i == 238 then [(30, true), (21, true), (224, true), (35, true), (34, true), (27, true), (163, false), (28, true), (70, false), (29, true), (31, true), (55, false), (280, true)] else
  bif i == 239 then [(32, true), (30, false), (224, true), (126, false), (35, true), (25, false), (34, true), (16, true), (225, true), (87, false), (190, false), (26, true), (65, false), (60, false), (63, false), (49, false), (45, false), (36, true), (48, false)] else
  []

noncomputable def databaseLLLRRRL (i : Nat) : Clause :=
  bif i.blt 232 then databaseLLLRRRLL i else databaseLLLRRRLR i

noncomputable def databaseLLLRRRRL (i : Nat) : Clause :=
  bif i == 240 then [(138, true), (30, false), (104, false), (16, true), (8, false), (87, false), (60, false), (45, false)] else
  bif i == 241 then [(21, true), (25, false), (34, true), (16, true), (8, false), (87, false), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 242 then [(25, false), (34, true), (16, true), (8, false), (87, false), (27, true), (73, false), (26, true), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (69, false), (63, false), (49, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 243 then [(21, false), (212, true), (34, true), (7, false), (27, true), (57, false), (28, true), (29, true), (69, false), (31, true), (63, false), (49, false), (39, false), (45, false), (36, true), (48, false)] else
  bif i == 244 then [(30, true), (211, true), (21, true), (164, false), (34, true), (16, true), (108, false), (96, false), (23, false), (27, true), (62, false), (28, true), (29, true), (31, true), (59, false), (47, false), (36, true)] else
  bif i == 245 then [(138, true), (192, true), (106, false), (30, false), (16, true), (108, false), (7, false), (96, false), (23, false), (65, false), (62, false), (60, false), (49, false), (47, false), (45, false), (43, false)] else
  bif i == 246 then [(192, true), (106, false), (30, false), (25, true), (209, false), (16, true), (108, false), (7, false), (87, false), (23, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (49, false), (47, false), (55, false), (37, false), (45, false), (43, false), (48, false)] else
  bif i == 247 then [(35, false), (30, false), (21, true), (25, true), (197, false), (16, true), (7, false), (8, false), (87, false), (23, false), (27, true), (73, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (59, false), (47, false), (55, false), (45, false), (43, false), (263, true), (48, false)] else
  []

noncomputable def databaseLLLRRRRR (i : Nat) : Clause :=
  bif i == 248 then [(34, true), (16, true), (7, false), (8, false), (6, true), (23, false), (27, true), (73, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (69, false), (63, false), (49, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 249 then [(138, true), (192, true), (30, false), (16, true), (7, false), (8, false), (87, false), (23, false), (65, false), (62, false), (60, false), (49, false), (47, false), (45, false), (43, false)] else
  bif i == 250 then [(11, false), (164, false), (223, true), (33, false), (155, false), (23, false), (190, false), (59, false), (47, false), (55, false), (44, false), (36, true)] else
  bif i == 251 then [(209, false), (106, false), (173, false), (167, false), (223, true), (192, true), (30, false), (34, false), (16, true), (108, false), (7, false), (6, true), (23, false), (73, false), (26, true), (65, false), (62, false), (70, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (40, false), (45, false), (43, false), (48, false)] else
  bif i == 252 then [(174, true), (25, true), (11, true), (140, true), (164, false), (192, true), (30, false), (34, false), (16, true), (108, false), (87, false), (23, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (45, false), (43, false), (48, false)] else
  bif i == 253 then [(151, true), (75, false), (139, true), (11, true), (100, true), (192, true), (30, false), (34, false), (16, true), (87, false), (23, false), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (45, false), (43, false), (48, false)] else
  bif i == 254 then [(98, true), (24, false), (121, true), (192, true), (30, false), (34, false), (16, true), (87, false), (23, false), (65, false), (62, false), (60, false), (49, false), (47, false), (45, false), (44, false), (43, false)] else
  bif i == 255 then [(121, true), (139, true), (25, true), (11, true), (100, true), (175, true), (192, true), (30, false), (153, false), (34, false), (16, true), (87, false), (23, false), (26, true), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (45, false), (44, false), (43, false), (48, false)] else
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
  bif i == 256 then [(164, false), (223, true), (192, true), (30, false), (34, false), (16, true), (108, false), (7, false), (6, true), (23, false), (190, false), (73, false), (65, false), (62, false), (70, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (40, false), (45, false), (44, false), (43, false), (36, true), (48, false)] else
  bif i == 257 then [(75, false), (98, true), (121, false), (157, true), (209, false), (10, true), (25, false), (32, false), (33, false), (153, false), (34, false), (16, true), (6, true), (163, false), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (43, false), (48, false)] else
  bif i == 258 then [(75, true), (140, true), (174, true), (25, false), (33, false), (30, false), (153, false), (34, false), (16, true), (6, true), (163, false), (73, false), (65, false), (60, false), (49, false), (55, false), (37, false), (45, false)] else
  bif i == 259 then [(121, false), (75, false), (157, true), (209, false), (10, true), (25, false), (32, false), (33, false), (153, false), (34, false), (16, true), (108, false), (6, true), (163, false), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (43, false), (48, false)] else
  bif i == 260 then [(192, true), (30, false), (34, false), (16, true), (7, false), (8, false), (6, true), (23, false), (190, false), (73, false), (65, false), (62, false), (70, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (40, false), (39, false), (45, false), (44, false), (43, false), (36, true), (42, false), (48, false)] else
  bif i == 261 then [(25, false), (75, false), (33, false), (192, false), (30, false), (153, false), (34, false), (16, true), (8, false), (87, false), (190, false), (163, false), (65, false), (70, false), (60, false), (63, false), (64, false), (49, false), (55, false), (40, false), (45, false), (36, true), (48, false)] else
  bif i == 262 then [(104, false), (25, true), (75, false), (33, false), (209, false), (30, false), (21, true), (16, true), (8, false), (87, false), (23, false), (190, false), (73, false), (26, true), (60, false), (63, false), (59, false), (47, false), (55, false), (37, false), (45, false), (44, false), (36, true), (48, false)] else
  bif i == 263 then [(174, true), (81, true), (10, false), (25, true), (33, false), (30, false), (21, true), (73, false), (26, true), (63, false), (55, false), (37, false), (40, false), (48, false)] else
  []

noncomputable def databaseLLRLLLLR (i : Nat) : Clause :=
  bif i == 264 then [(151, true), (138, true), (98, true), (11, true), (75, false), (33, false), (30, false), (34, false), (16, true), (108, false), (6, true), (23, false), (73, false), (60, false), (63, false), (64, false), (49, false), (55, false), (37, false), (45, false), (48, false)] else
  bif i == 265 then [(0, false), (151, false), (10, false), (167, false), (209, false), (30, false), (21, true), (16, true), (60, false), (40, false), (45, false)] else
  bif i == 266 then [(98, true), (11, true), (10, false), (25, true), (75, false), (33, false), (209, false), (30, false), (21, true), (34, false), (16, true), (108, false), (7, false), (6, true), (23, false), (73, false), (26, true), (60, false), (63, false), (64, false), (49, false), (55, false), (37, false), (40, false), (45, false), (43, false), (48, false)] else
  bif i == 267 then [(75, false), (33, false), (209, false), (192, false), (30, false), (34, false), (16, true), (7, false), (8, false), (6, true), (23, false), (190, false), (73, false), (65, false), (70, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (40, false), (45, false), (44, false), (43, false), (36, true), (48, false)] else
  bif i == 268 then [(33, false), (209, false), (192, false), (30, false), (34, false), (16, true), (7, false), (8, false), (6, true), (23, false), (190, false), (73, false), (65, false), (70, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (40, false), (45, false), (44, false), (43, false), (36, true), (48, false)] else
  bif i == 269 then [(223, true), (19, true), (209, false), (192, false), (21, true), (190, false), (65, false), (55, false), (45, false), (36, true)] else
  bif i == 270 then [(75, true), (209, false), (192, false), (30, false), (21, true), (34, false), (16, true), (7, false), (8, false), (87, false), (23, false), (190, false), (73, false), (65, false), (60, false), (55, false), (37, false), (45, false), (36, true)] else
  bif i == 271 then [(19, true), (167, false), (138, true), (209, false), (30, false), (21, true), (16, true), (8, false), (87, false), (23, false), (60, false), (40, false), (45, false)] else
  []

noncomputable def databaseLLRLLLL (i : Nat) : Clause :=
  bif i.blt 264 then databaseLLRLLLLL i else databaseLLRLLLLR i

noncomputable def databaseLLRLLLRL (i : Nat) : Clause :=
  bif i == 272 then [(138, true), (79, false), (209, false), (30, false), (21, true), (34, false), (16, true), (8, false), (87, false), (23, false), (73, false), (26, true), (70, false), (60, false), (64, false), (49, false), (55, false), (37, false), (40, false), (45, false)] else
  bif i == 273 then [(10, false), (0, false), (174, true), (30, false), (21, true), (26, true), (70, false), (55, false), (40, false)] else
  bif i == 274 then [(167, false), (104, false), (15, true), (122, true), (83, false), (174, true), (75, false), (209, false), (21, true), (16, true), (6, true), (23, false)] else
  bif i == 275 then [(0, false), (122, true), (83, false), (223, true), (75, false), (209, false), (192, false), (30, false), (21, true), (16, true), (6, true), (23, false), (190, false), (26, true), (65, false), (70, false), (60, false), (55, false), (40, false), (45, false), (36, true)] else
  bif i == 276 then [(222, true), (209, false), (192, false), (21, true), (190, false), (172, false), (65, false), (55, false), (45, false), (36, true)] else
  bif i == 277 then [(30, false), (34, false), (16, true), (7, false), (8, false), (6, true), (23, false), (190, false), (73, false), (65, false), (62, false), (70, false), (60, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (196, false), (37, false), (40, false), (39, false), (45, false), (44, false), (43, false), (36, true), (42, false), (48, false)] else
  bif i == 278 then [(35, false), (98, true), (210, false), (21, true), (34, false), (108, false), (6, true), (23, false), (73, false), (26, true), (65, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (45, false)] else
  bif i == 279 then [(211, false), (21, true), (34, false), (16, true), (225, true), (6, true), (26, true), (70, false), (64, false), (49, false), (55, false), (40, false)] else
  []

noncomputable def databaseLLRLLLRR (i : Nat) : Clause :=
  bif i == 280 then [(19, true), (126, false), (32, false), (33, false), (81, true), (210, false), (209, false), (21, true), (34, false), (16, true), (6, true), (26, true), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (37, false), (39, false), (271, true), (48, false)] else
  bif i == 281 then [(126, false), (32, false), (33, false), (81, true), (210, false), (209, false), (21, true), (34, false), (16, true), (6, true), (73, false), (26, true), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (39, false), (271, true), (48, false)] else
  bif i == 282 then [(210, false), (201, true), (209, false), (21, true), (34, false), (16, true), (108, false), (6, true), (23, false), (73, false), (65, false), (62, false), (70, false), (63, false), (64, false), (49, false), (59, false), (47, false), (55, false), (37, false), (40, false), (39, false), (36, true), (271, true), (48, false)] else
  bif i == 283 then [(126, true), (99, true), (11, true), (25, true), (33, false), (32, false), (209, false), (153, false), (34, false), (116, false), (108, false), (87, false), (23, false), (26, true), (65, false), (62, false), (63, false), (49, false), (47, false), (44, false), (43, false), (48, false)] else
  bif i == 284 then [(75, false), (126, false), (139, true), (33, false), (32, false), (209, false), (153, false), (34, false), (16, true), (6, true), (26, true), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (271, true), (48, false)] else
  bif i == 285 then [(23, false), (27, true), (73, false), (74, false), (72, false), (65, false), (62, false), (57, false), (70, false), (29, true), (60, false), (68, false), (69, false), (63, false), (64, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 286 then [(200, true), (126, false), (6, true), (16, true), (139, true), (209, false), (153, false), (34, false), (159, false), (73, false), (26, true), (65, false), (62, false), (63, false), (64, false), (49, false), (47, false), (55, false), (196, false), (37, false), (36, true), (271, true), (48, false)] else
  bif i == 287 then [(126, false), (201, true), (6, true), (16, true), (30, true), (21, true), (34, false), (23, true), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (29, true), (63, false), (64, false), (49, false), (47, false), (55, false), (196, false), (37, false), (36, true), (271, true), (48, false)] else
  []

noncomputable def databaseLLRLLLR (i : Nat) : Clause :=
  bif i.blt 280 then databaseLLRLLLRL i else databaseLLRLLLRR i

noncomputable def databaseLLRLLL (i : Nat) : Clause :=
  bif i.blt 272 then databaseLLRLLLL i else databaseLLRLLLR i

noncomputable def databaseLLRLLRLL (i : Nat) : Clause :=
  bif i == 288 then [(210, false), (174, false), (164, false), (6, true), (225, true), (155, false), (23, true)] else
  bif i == 289 then [(200, true), (168, false), (17, false), (125, false), (209, false), (153, false), (65, false), (62, false), (63, false), (49, false), (47, false), (196, false), (37, false), (48, false)] else
  bif i == 290 then [(6, true), (16, true), (30, true), (21, true), (34, false), (23, true), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (70, false), (29, true), (63, false), (64, false), (49, false), (47, false), (55, false), (196, false), (37, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 291 then [(210, false), (174, false), (6, false), (16, true), (21, true), (34, false), (74, false), (26, true), (62, false), (57, false), (70, false), (55, false), (40, false), (48, false)] else
  bif i == 292 then [(16, true), (30, true), (21, true), (34, false), (23, true), (27, true), (73, false), (74, false), (26, true), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (196, false), (37, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 293 then [(200, true), (16, false), (30, true), (155, false), (23, true), (27, true), (26, true), (65, false), (62, false), (28, true), (29, true), (31, true), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (196, false), (37, false), (40, false), (45, false), (44, false), (36, true), (48, false)] else
  bif i == 294 then [(25, true), (210, false), (16, false), (21, true), (34, false), (74, false), (26, true), (62, false), (57, false), (40, false), (48, false)] else
  bif i == 295 then [(30, true), (34, false), (23, true), (27, true), (73, false), (74, false), (72, false), (26, true), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (196, false), (37, false), (38, false), (40, false), (36, true), (271, true), (48, false)] else
  []

noncomputable def databaseLLRLLRLR (i : Nat) : Clause :=
  bif i == 296 then [(210, false), (88, true), (224, true), (104, false), (16, true), (30, false), (21, true), (34, false), (167, false), (173, false), (62, false), (60, false), (45, false), (48, false)] else
  bif i == 297 then [(25, false), (209, false), (16, true), (30, false), (34, false), (167, false), (173, false), (190, false), (73, false), (74, false), (26, true), (65, false), (62, false), (57, false), (70, false), (60, false), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (37, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 298 then [(104, false), (6, true), (138, true), (209, false), (16, true), (30, false), (153, false), (34, false), (167, false), (73, false), (60, false), (64, false), (49, false), (55, false), (37, false), (45, false)] else
  bif i == 299 then [(126, false), (10, false), (87, false), (138, true), (168, false), (209, false), (30, false), (21, true), (40, false)] else
  bif i == 300 then [(6, true), (201, true), (138, true), (168, false), (209, false), (16, true), (30, false), (34, false), (167, false), (73, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (196, false), (37, false), (40, false), (45, false), (48, false)] else
  bif i == 301 then [(6, false), (25, true), (176, true), (209, false), (16, true), (30, false), (21, true), (34, false), (159, false), (74, false), (26, true), (62, false), (57, false), (40, false), (48, false)] else
  bif i == 302 then [(200, false), (16, true), (30, false), (34, false), (23, true), (190, false), (73, false), (74, false), (26, true), (185, false), (65, false), (62, false), (57, false), (28, true), (70, false), (60, false), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (196, false), (37, false), (38, false), (40, false), (36, true), (271, true), (48, false)] else
  bif i == 303 then [(151, true), (87, false), (139, true), (33, false), (32, false), (16, true), (30, false), (34, false), (73, false), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (45, false), (48, false)] else
  []

noncomputable def databaseLLRLLRL (i : Nat) : Clause :=
  bif i.blt 296 then databaseLLRLLRLL i else databaseLLRLLRLR i

noncomputable def databaseLLRLLRRL (i : Nat) : Clause :=
  bif i == 304 then [(6, true), (25, true), (33, false), (32, false), (177, true), (16, true), (30, false), (34, false), (23, true), (208, false), (73, false), (26, true), (65, false), (62, false), (60, false), (63, false), (64, false), (49, false), (47, false), (55, false), (37, false), (45, false), (44, false), (42, false), (48, false)] else
  bif i == 305 then [(34, false), (23, true), (27, true), (73, false), (74, false), (72, false), (26, true), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (196, false), (37, false), (38, false), (40, false), (36, true), (42, false), (271, true), (48, false)] else
  bif i == 306 then [(224, true), (19, true), (151, false), (21, true), (34, true), (167, false), (23, true), (190, false), (65, false), (55, false), (45, false), (36, true)] else
  bif i == 307 then [(32, false), (151, false), (6, false), (16, true), (21, true), (34, true), (167, false), (23, true), (190, false), (65, false), (62, false), (58, false), (47, false), (55, false), (45, false), (36, true)] else
  bif i == 308 then [(151, false), (6, false), (16, true), (21, true), (34, true), (23, true), (27, true), (26, true), (65, false), (62, false), (57, false), (28, true), (29, true), (31, true), (49, false), (58, false), (59, false), (47, false), (55, false), (45, false), (263, true), (48, false)] else
  bif i == 309 then [(6, false), (16, true), (21, true), (34, true), (23, true), (27, true), (73, false), (26, true), (65, false), (62, false), (57, false), (28, true), (29, true), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 310 then [(137, true), (87, false), (16, true), (30, false), (60, false), (45, false)] else
  bif i == 311 then [(117, true), (3, true), (1, true), (32, false), (99, true), (16, true), (30, false), (62, false), (60, false), (47, false), (45, false)] else
  []

noncomputable def databaseLLRLLRRR (i : Nat) : Clause :=
  bif i == 312 then [(151, true), (6, true), (16, true), (21, true), (30, false), (34, true), (23, true), (27, true), (73, false), (26, true), (65, false), (62, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 313 then [(30, false), (34, true), (23, true), (27, true), (73, false), (72, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (60, false), (63, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 314 then [(156, false), (6, true), (175, true), (210, false), (23, true), (163, false)] else
  bif i == 315 then [(21, false), (16, true), (30, true), (34, true), (173, false), (27, true), (57, false), (28, true), (29, true), (69, false), (31, true), (63, false), (49, false), (39, false), (45, false), (36, true), (48, false)] else
  bif i == 316 then [(224, true), (21, true), (30, true), (34, true), (23, true), (27, true), (163, false), (65, false), (28, true), (70, false), (29, true), (31, true), (55, false), (280, true)] else
  bif i == 317 then [(6, true), (10, false), (97, true), (137, true), (21, true), (175, true), (210, false), (23, true), (163, false)] else
  bif i == 318 then [(16, true), (30, true), (34, true), (23, true), (27, true), (73, false), (65, false), (62, false), (57, false), (28, true), (70, false), (29, true), (69, false), (63, false), (49, false), (58, false), (59, false), (47, false), (55, false), (280, true), (48, false)] else
  bif i == 319 then [(25, true), (21, true), (16, false), (30, true), (197, false), (159, false), (27, true), (26, true), (28, true), (29, true), (31, true), (40, false), (48, false)] else
  []

noncomputable def databaseLLRLLRR (i : Nat) : Clause :=
  bif i.blt 312 then databaseLLRLLRRL i else databaseLLRLLRRR i

noncomputable def databaseLLRLLR (i : Nat) : Clause :=
  bif i.blt 304 then databaseLLRLLRL i else databaseLLRLLRR i

noncomputable def databaseLLRLL (i : Nat) : Clause :=
  bif i.blt 288 then databaseLLRLLL i else databaseLLRLLR i

noncomputable def databaseLLRLRLLL (i : Nat) : Clause :=
  bif i == 320 then [(21, true), (137, true), (16, false), (138, true), (30, true), (34, true), (159, false), (27, true), (72, false), (26, true), (65, false), (62, false), (70, false), (29, true), (68, false), (31, true), (64, false), (49, false), (58, false), (47, false), (55, false), (45, false), (44, false), (42, false), (263, true), (48, false)] else
  bif i == 321 then [(10, true), (21, false), (137, true), (16, false), (30, true), (34, true), (173, false), (27, true), (72, false), (26, true), (65, false), (57, false), (29, true), (68, false), (69, false), (31, true), (63, false), (49, false), (58, false), (47, false), (55, false), (37, false), (38, false), (40, false), (39, false), (45, false), (44, false), (36, true), (42, false), (48, false)] else
  bif i == 322 then [(137, true), (16, false), (30, true), (34, true), (173, false), (159, false), (27, true), (72, false), (26, true), (65, false), (62, false), (57, false), (70, false), (29, true), (68, false), (69, false), (31, true), (63, false), (64, false), (49, false), (58, false), (47, false), (55, false), (45, false), (44, false), (42, false), (263, true), (48, false)] else
  bif i == 323 then [(280, true), (54, true), (434, true)] else
  bif i == 324 then [(296, true), (41, true), (50, true), (281, true)] else
  bif i == 325 then [(59, false), (296, false), (55, false), (63, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 326 then [(53, false), (296, false), (49, false), (55, false), (62, false), (47, false), (60, false), (54, true), (434, true)] else
  bif i == 327 then [(51, false), (65, false), (49, false), (47, false), (72, false), (58, false), (272, true)] else
  []

noncomputable def databaseLLRLRLLR (i : Nat) : Clause :=
  bif i == 328 then [(53, false), (49, false), (55, false), (62, false), (63, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 329 then [(49, false), (55, false), (62, false), (63, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 330 then [(43, true), (293, false), (49, true), (55, false), (47, false), (308, false), (434, true)] else
  bif i == 331 then [(55, false), (62, false), (63, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 332 then [(49, true), (297, true), (55, true), (63, false), (47, false), (58, false), (317, true), (54, true), (434, true)] else
  bif i == 333 then [(46, false), (55, true), (63, false), (47, false), (72, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 334 then [(55, true), (63, false), (47, false), (72, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 335 then [(53, false), (288, false), (55, false), (63, false), (47, false), (58, false), (345, false), (54, true), (434, true)] else
  []

noncomputable def databaseLLRLRLL (i : Nat) : Clause :=
  bif i.blt 328 then databaseLLRLRLLL i else databaseLLRLRLLR i

noncomputable def databaseLLRLRLRL (i : Nat) : Clause :=
  bif i == 336 then [(46, true), (55, false), (63, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 337 then [(53, true), (42, false), (46, false), (55, false), (54, true), (434, true)] else
  bif i == 338 then [(63, false), (47, false), (72, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 339 then [(46, false), (55, false), (47, false), (58, false), (54, true), (434, true)] else
  bif i == 340 then [(53, false), (55, false), (47, false), (58, false), (345, false), (54, true), (434, true)] else
  bif i == 341 then [(55, false), (353, false), (47, false), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 342 then [(53, true), (55, true), (63, true), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 343 then [(47, false), (72, false), (58, false), (60, false), (54, true), (434, true)] else
  []

noncomputable def databaseLLRLRLRR (i : Nat) : Clause :=
  bif i == 344 then [(55, true), (47, true), (58, false), (345, false), (54, true), (434, true)] else
  bif i == 345 then [(53, false), (47, true), (58, false), (345, false), (54, true), (434, true)] else
  bif i == 346 then [(47, true), (58, false), (345, false), (54, true), (434, true)] else
  bif i == 347 then [(408, true), (53, true), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 348 then [(53, true), (58, false), (60, false), (54, true), (434, true)] else
  bif i == 349 then [(58, false), (60, false), (54, true), (434, true)] else
  bif i == 350 then [(363, true), (353, false), (51, false), (46, false), (41, false)] else
  bif i == 351 then [(396, true), (51, false), (67, true), (364, true), (46, false), (49, false), (41, false), (47, false), (53, false)] else
  []

noncomputable def databaseLLRLRLR (i : Nat) : Clause :=
  bif i.blt 344 then databaseLLRLRLRL i else databaseLLRLRLRR i

noncomputable def databaseLLRLRL (i : Nat) : Clause :=
  bif i.blt 336 then databaseLLRLRLL i else databaseLLRLRLR i

noncomputable def databaseLLRLRRLL (i : Nat) : Clause :=
  bif i == 352 then [(51, false), (67, true), (46, false), (49, false), (409, true), (41, false), (47, false), (53, false), (58, true), (60, false)] else
  bif i == 353 then [(363, true), (56, false), (61, true), (55, false), (67, true), (379, true), (43, false), (41, false), (53, false), (48, false)] else
  bif i == 354 then [(309, false), (328, true), (53, false), (60, false), (54, true), (434, true)] else
  bif i == 355 then [(341, false), (349, false), (354, true), (378, true), (41, false), (364, true), (55, false), (53, false), (343, false), (48, false)] else
  bif i == 356 then [(46, false), (378, true), (41, false), (358, true), (364, true), (55, false), (51, false), (297, true), (53, false), (58, true), (434, true)] else
  bif i == 357 then [(46, true), (55, false), (51, false), (297, true), (53, false), (50, true)] else
  bif i == 358 then [(346, true), (55, false), (51, false), (53, false), (58, true)] else
  bif i == 359 then [(328, true), (53, false), (60, false), (54, true), (434, true)] else
  []

noncomputable def databaseLLRLRRLR (i : Nat) : Clause :=
  bif i == 360 then [(53, false), (60, false), (54, true), (434, true)] else
  bif i == 361 then [(51, true), (60, false), (54, true), (434, true)] else
  bif i == 362 then [(408, true), (57, false), (56, false), (59, false), (363, true), (51, false), (60, false)] else
  bif i == 363 then [(316, true), (53, true), (54, true), (434, true)] else
  bif i == 364 then [(60, false), (54, true), (434, true)] else
  bif i == 365 then [(36, true), (34, true), (26, true), (173, false), (28, true), (27, true), (25, true), (29, true), (35, true), (42, false), (31, true), (47, false), (62, false), (51, false), (30, true)] else
  bif i == 366 then [(137, true), (21, false), (36, false), (210, false), (26, true), (23, true), (25, true), (66, false), (51, false), (48, false)] else
  bif i == 367 then [(174, true), (164, false), (23, true), (25, true)] else
  []

noncomputable def databaseLLRLRRL (i : Nat) : Clause :=
  bif i.blt 360 then databaseLLRLRRLL i else databaseLLRLRRLR i

noncomputable def databaseLLRLRRRL (i : Nat) : Clause :=
  bif i == 368 then [(34, true), (26, true), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (42, false), (31, true), (72, false), (66, false), (47, false), (59, false), (46, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 369 then [(21, true), (210, false), (16, false), (34, false), (168, false), (26, true), (25, true), (62, false), (48, false)] else
  bif i == 370 then [(210, false), (137, true), (16, false), (34, false), (26, true), (23, true), (28, true), (25, true), (29, true), (35, true), (38, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (59, false), (68, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 371 then [(137, true), (16, false), (34, false), (26, true), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (59, false), (68, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 372 then [(16, false), (34, false), (26, true), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 373 then [(175, true), (153, false), (33, false), (16, true), (138, true), (26, true), (159, false), (25, true), (42, false), (47, false), (61, false), (63, false), (51, false), (48, false)] else
  bif i == 374 then [(200, true), (16, true), (138, true), (26, true), (159, false), (209, false), (25, true), (196, false), (37, false), (42, false), (72, false), (47, false), (61, false), (59, false), (46, false), (63, false), (62, false), (51, false), (48, false)] else
  bif i == 375 then [(26, true), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRLRRRR (i : Nat) : Clause :=
  bif i == 376 then [(17, false), (200, false), (97, true), (157, true), (211, true), (224, true), (34, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 377 then [(17, true), (11, false), (138, true), (16, true), (108, false), (15, true)] else
  bif i == 378 then [(138, true), (157, true), (211, true), (224, true), (16, true), (34, false), (104, false), (15, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 379 then [(16, true), (34, false), (10, true), (26, false), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 380 then [(223, true), (16, false), (34, false), (99, true), (26, false), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (49, false), (44, false), (47, false), (61, false), (46, false), (63, false), (64, false), (30, true), (48, false)] else
  bif i == 381 then [(200, true), (157, true), (138, true), (16, false), (34, false), (15, true), (26, false), (35, true), (196, false), (38, false), (37, false), (49, false), (44, false), (47, false), (61, false), (46, false), (63, false), (64, false), (62, false), (48, false)] else
  bif i == 382 then [(6, true), (0, true), (4, true), (174, true), (138, true), (16, false), (15, true), (25, true), (42, false), (74, false), (58, false)] else
  bif i == 383 then [(6, false), (21, false), (200, false), (157, true), (211, true), (224, true), (138, true), (16, false), (34, false), (104, false), (15, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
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
  bif i == 384 then [(224, true), (34, false), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 385 then [(34, false), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 386 then [(36, true), (16, false), (34, true), (10, true), (173, false), (28, true), (27, true), (29, true), (35, true), (31, true), (47, false), (64, false), (62, false), (30, true), (48, false)] else
  bif i == 387 then [(0, true), (6, true), (16, false), (210, false), (10, true), (15, true), (23, true), (25, true), (42, false), (74, false), (58, false)] else
  bif i == 388 then [(16, false), (34, true), (15, true), (26, false), (23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (38, false), (37, false), (42, false), (31, true), (74, false), (49, false), (47, false), (61, false), (58, false), (68, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 389 then [(23, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 390 then [(33, false), (20, true), (210, false), (174, true), (97, true), (36, false), (117, false), (104, false), (25, true), (44, false), (66, false), (47, false), (61, false), (63, false), (51, false), (48, false)] else
  bif i == 391 then [(32, false), (34, true), (210, false), (174, true), (97, true), (36, false), (16, true), (10, true), (15, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (38, false), (39, false), (31, true), (44, false), (66, false), (41, false), (47, false), (61, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRLLLR (i : Nat) : Clause :=
  bif i == 392 then [(33, false), (210, false), (174, true), (97, true), (36, false), (117, false), (104, false), (25, true), (72, false), (44, false), (66, false), (47, false), (61, false), (59, false), (46, false), (63, false), (51, false), (48, false)] else
  bif i == 393 then [(32, true), (33, true), (200, false), (97, true), (36, false), (224, true), (16, true), (225, true), (104, false), (15, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (46, false), (64, false), (51, false), (30, true), (48, false)] else
  bif i == 394 then [(173, true), (34, false), (32, false), (139, true), (97, true), (36, false), (16, true), (10, true), (15, true), (25, true), (39, false), (66, false), (68, false), (46, false), (51, false), (48, false)] else
  bif i == 395 then [(200, false), (174, true), (97, true), (36, false), (16, true), (10, true), (26, false), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (39, false), (37, false), (31, true), (72, false), (49, false), (44, false), (66, false), (41, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 396 then [(174, true), (97, true), (36, false), (16, true), (10, true), (26, false), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (39, false), (37, false), (31, true), (72, false), (49, false), (44, false), (66, false), (41, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 397 then [(174, false), (224, true), (16, true), (104, false), (15, true), (23, false), (28, true), (27, true), (29, true), (35, true), (196, false), (37, false), (31, true), (43, false), (47, false), (68, false), (62, false), (51, false), (30, true)] else
  bif i == 398 then [(139, true), (2, true), (75, false), (33, false), (97, false), (126, false), (117, false), (108, false), (23, false), (43, false)] else
  bif i == 399 then [(2, true), (75, false), (33, false), (34, false), (97, false), (36, false), (126, false), (117, false), (108, false), (23, false), (209, false), (25, true), (49, false), (43, false), (66, false), (47, false), (61, false), (64, false), (51, false)] else
  []

noncomputable def databaseLLRRLLL (i : Nat) : Clause :=
  bif i.blt 392 then databaseLLRRLLLL i else databaseLLRRLLLR i

noncomputable def databaseLLRRLLRL (i : Nat) : Clause :=
  bif i == 400 then [(75, false), (33, false), (34, false), (32, false), (97, false), (36, false), (126, false), (16, true), (108, false), (15, true), (23, false), (209, false), (25, true), (49, false), (43, false), (66, false), (41, false), (47, false), (61, false), (64, false), (62, false), (51, false)] else
  bif i == 401 then [(200, true), (97, false), (36, false), (16, true), (104, false), (15, true), (23, false), (209, false), (25, true), (35, true), (196, false), (39, false), (37, false), (49, false), (43, false), (66, false), (41, false), (47, false), (61, false), (68, false), (46, false), (64, false), (62, false), (51, false), (48, false)] else
  bif i == 402 then [(36, false), (16, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 403 then [(97, false), (36, true), (126, false), (16, true), (108, false), (15, true), (23, false), (163, false), (28, true), (27, true), (29, true), (35, true), (39, false), (31, true), (72, false), (44, false), (41, false), (59, false), (68, false), (46, false), (63, false), (51, false), (30, true), (48, false)] else
  bif i == 404 then [(18, false), (122, true), (2, false), (3, false), (8, false), (197, false), (202, true), (16, true), (15, true), (23, false), (47, false), (63, false), (62, false), (48, false)] else
  bif i == 405 then [(75, false), (97, true), (197, false), (224, true), (16, true), (104, false), (15, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 406 then [(173, false), (36, true), (157, true), (224, true), (16, true), (104, false), (15, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 407 then [(16, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRLLRR (i : Nat) : Clause :=
  bif i == 408 then [(223, true), (19, false), (18, false), (36, true), (16, false), (15, true), (163, false), (28, true), (27, true), (29, true), (35, true), (31, true), (72, false), (49, false), (47, false), (61, false), (59, false), (46, false), (63, false), (64, false), (62, false), (30, true), (48, false)] else
  bif i == 409 then [(211, true), (224, true), (4, true), (34, false), (138, true), (21, false), (157, true), (197, false), (16, false), (15, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (74, false), (72, false), (49, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 410 then [(0, true), (211, false), (174, true), (4, true), (110, true), (138, true), (24, false), (21, false), (16, false), (15, true), (26, false), (25, true), (42, false), (74, false), (58, false)] else
  bif i == 411 then [(34, false), (110, true), (138, true), (24, false), (151, true), (21, false), (18, false), (157, true), (197, false), (16, false), (15, true), (26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (74, false), (72, false), (49, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 412 then [(32, true), (34, true), (151, true), (36, true), (225, true), (125, false), (172, false), (28, true), (27, true), (29, true), (35, true), (31, true), (47, false), (61, false), (63, false), (30, true), (48, false)] else
  bif i == 413 then [(137, true), (0, true), (32, false), (10, true), (47, false), (62, false)] else
  bif i == 414 then [(173, true), (36, true), (16, false), (15, true), (26, false), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 415 then [(192, true), (75, false), (138, true), (108, false), (15, true), (23, false), (43, false), (47, false), (62, false)] else
  []

noncomputable def databaseLLRRLLR (i : Nat) : Clause :=
  bif i.blt 408 then databaseLLRRLLRL i else databaseLLRRLLRR i

noncomputable def databaseLLRRLL (i : Nat) : Clause :=
  bif i.blt 400 then databaseLLRRLLL i else databaseLLRRLLR i

noncomputable def databaseLLRRLRLL (i : Nat) : Clause :=
  bif i == 416 then [(0, true), (173, false), (197, false), (10, true), (15, true), (23, false), (28, true), (27, true), (29, true), (31, true), (43, false), (47, false), (62, false), (30, true)] else
  bif i == 417 then [(36, true), (16, false), (15, true), (26, false), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 418 then [(224, true), (138, true), (197, false), (32, true), (0, false), (36, false), (104, false), (28, true), (27, true), (25, true), (29, true), (31, true), (47, false), (61, false), (63, false), (30, true), (48, false)] else
  bif i == 419 then [(137, true), (6, true), (16, false), (116, false), (10, true)] else
  bif i == 420 then [(106, true), (8, false), (97, true), (174, true), (32, true), (0, false), (87, false), (36, false), (16, false), (225, true), (116, false), (28, true), (27, true), (25, true), (29, true), (196, false), (31, true), (63, false), (30, true), (48, false)] else
  bif i == 421 then [(201, true), (97, true), (210, false), (174, true), (32, true), (0, false), (36, false), (104, false), (15, true), (25, true), (35, true), (196, false), (72, false), (44, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (51, false), (48, false)] else
  bif i == 422 then [(97, true), (174, true), (200, false), (0, false), (6, true), (36, false), (16, false), (10, true), (15, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (51, false), (30, true), (48, false)] else
  bif i == 423 then [(138, true), (97, false), (32, true), (0, false), (224, true), (36, false), (104, false), (15, true), (28, true), (27, true), (25, true), (29, true), (35, true), (31, true), (47, false), (61, false), (68, false), (63, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRLRLR (i : Nat) : Clause :=
  bif i == 424 then [(0, false), (6, true), (36, false), (16, false), (10, true), (15, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (72, false), (49, false), (44, false), (66, false), (41, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (51, false), (30, true), (48, false)] else
  bif i == 425 then [(223, true), (99, true), (210, false), (32, true), (75, false), (87, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (31, true), (49, false), (41, false), (47, false), (61, false), (63, false), (64, false), (30, true), (48, false)] else
  bif i == 426 then [(32, true), (0, true), (6, true), (16, false), (10, true), (15, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (49, false), (41, false), (47, false), (61, false), (58, false), (68, false), (63, false), (64, false), (51, false), (30, true), (48, false)] else
  bif i == 427 then [(138, true), (32, false), (97, false), (75, false), (87, false), (15, true), (23, false), (41, false), (47, false), (62, false)] else
  bif i == 428 then [(126, true), (92, true), (19, false), (24, false), (32, false), (87, false), (116, false), (10, true), (23, false), (41, false)] else
  bif i == 429 then [(2, true), (19, false), (24, false), (18, false), (139, true), (32, false), (0, true), (6, true), (116, false), (10, true), (23, false), (41, false)] else
  bif i == 430 then [(210, false), (155, false), (32, false), (0, true), (6, true), (10, true), (15, true), (23, false), (25, true), (39, false), (42, false), (41, false), (47, false), (46, false), (62, false)] else
  bif i == 431 then [(3, true), (92, false), (32, false), (75, false), (15, true), (140, true), (47, false), (62, false)] else
  []

noncomputable def databaseLLRRLRL (i : Nat) : Clause :=
  bif i.blt 424 then databaseLLRRLRLL i else databaseLLRRLRLR i

noncomputable def databaseLLRRLRRL (i : Nat) : Clause :=
  bif i == 432 then [(3, false), (33, false), (34, false), (174, true), (20, true), (97, false), (36, false), (104, false), (116, false), (23, false), (209, false), (25, true), (49, false), (43, false), (66, false), (47, false), (61, false), (63, false), (64, false), (51, false), (48, false)] else
  bif i == 433 then [(120, false), (22, false), (127, true), (139, true), (3, true), (32, false), (75, false), (104, false), (42, false)] else
  bif i == 434 then [(26, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 435 then [(120, true), (153, false), (33, false), (3, true), (34, false), (15, true), (32, false), (75, false), (26, true), (23, false), (209, false), (25, true), (44, false), (41, false), (47, false), (63, false), (62, false), (48, false)] else
  bif i == 436 then [(33, false), (3, true), (34, false), (104, false), (15, true), (32, false), (75, false), (26, true), (23, false), (209, false), (25, true), (42, false), (72, false), (44, false), (41, false), (47, false), (59, false), (46, false), (63, false), (62, false), (48, false)] else
  bif i == 437 then [(3, true), (224, true), (34, false), (104, false), (15, true), (32, false), (75, false), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (196, false), (42, false), (31, true), (72, false), (49, false), (44, false), (41, false), (47, false), (59, false), (46, false), (63, false), (64, false), (62, false), (30, true), (48, false)] else
  bif i == 438 then [(210, false), (224, true), (34, false), (36, false), (16, false), (15, true), (0, true), (26, true), (25, true), (42, false), (74, false), (49, false), (66, false), (58, false), (64, false), (62, false), (51, false), (48, false)] else
  bif i == 439 then [(10, true), (16, false), (15, true), (32, false), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (58, false), (59, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRLRRR (i : Nat) : Clause :=
  bif i == 440 then [(137, true), (125, false), (32, false), (0, true), (47, false), (62, false)] else
  bif i == 441 then [(10, false), (224, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (42, false), (31, true), (72, false), (49, false), (47, false), (58, false), (59, false), (46, false), (62, false), (51, false), (30, true)] else
  bif i == 442 then [(15, true), (32, false), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 443 then [(174, true), (36, false), (34, false), (104, false), (15, false), (0, true), (26, true), (28, true), (27, true), (25, true), (29, true), (196, false), (42, false), (31, true), (66, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 444 then [(36, false), (34, false), (104, false), (224, true), (15, false), (0, true), (26, true), (28, true), (27, true), (25, true), (29, true), (196, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 445 then [(197, false), (224, true), (15, false), (26, true), (28, true), (27, true), (25, true), (29, true), (42, false), (31, true), (51, false), (30, true)] else
  bif i == 446 then [(224, true), (15, false), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (58, false), (59, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 447 then [(32, false), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRLRR (i : Nat) : Clause :=
  bif i.blt 440 then databaseLLRRLRRL i else databaseLLRRLRRR i

noncomputable def databaseLLRRLR (i : Nat) : Clause :=
  bif i.blt 432 then databaseLLRRLRL i else databaseLLRRLRR i

noncomputable def databaseLLRRL (i : Nat) : Clause :=
  bif i.blt 416 then databaseLLRRLL i else databaseLLRRLR i

noncomputable def databaseLLRRRLLL (i : Nat) : Clause :=
  bif i == 448 then [(36, true), (15, false), (32, true), (202, true), (26, true), (28, true), (25, true), (29, true), (35, true), (38, false), (37, false), (42, false), (31, true), (49, false), (47, false), (68, false), (51, false), (30, true)] else
  bif i == 449 then [(15, false), (32, true), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 450 then [(137, true), (10, true), (15, true), (32, true), (164, false), (163, false), (28, true), (29, true), (35, true), (196, false), (38, false), (37, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (46, false), (63, false), (51, false), (30, true), (48, false)] else
  bif i == 451 then [(36, false), (32, true), (0, true), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (66, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 452 then [(0, true), (26, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (74, false), (72, false), (49, false), (43, false), (44, false), (66, false), (41, false), (47, false), (61, false), (58, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 453 then [(36, true), (15, true), (192, false), (0, false), (26, true), (28, true), (27, true), (25, true), (29, true), (35, true), (42, false), (31, true), (47, false), (68, false), (62, false), (51, false), (30, true)] else
  bif i == 454 then [(15, true), (32, true), (0, false), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 455 then [(201, true), (175, true), (36, false), (15, false), (200, false), (32, true), (0, false), (26, true), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (72, false), (66, false), (59, false), (68, false), (46, false), (51, false), (30, true)] else
  []

noncomputable def databaseLLRRRLLR (i : Nat) : Clause :=
  bif i == 456 then [(32, true), (0, false), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (38, false), (37, false), (42, false), (31, true), (72, false), (49, false), (44, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 457 then [(210, false), (117, false), (17, true), (224, true), (104, false), (36, false), (15, false), (16, true), (26, true), (23, false), (25, true), (66, false), (51, false)] else
  bif i == 458 then [(36, false), (15, false), (32, false), (0, false), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 459 then [(15, false), (32, false), (0, false), (26, true), (23, false), (28, true), (27, true), (25, true), (29, true), (35, true), (196, false), (42, false), (31, true), (72, false), (49, false), (66, false), (47, false), (61, false), (59, false), (68, false), (46, false), (63, false), (64, false), (62, false), (51, false), (30, true), (48, false)] else
  bif i == 460 then [(56, true), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 461 then [(40, true), (63, false), (61, false), (47, false), (56, false), (57, false), (51, false), (53, true), (54, true), (434, true)] else
  bif i == 462 then [(64, true), (61, false), (56, false), (317, true), (51, false), (53, true), (408, true), (54, true), (52, true)] else
  bif i == 463 then [(61, false), (32, false), (47, false), (56, false), (51, false), (53, true), (408, true), (54, true), (434, true)] else
  []

noncomputable def databaseLLRRRLL (i : Nat) : Clause :=
  bif i.blt 456 then databaseLLRRRLLL i else databaseLLRRRLLR i

noncomputable def databaseLLRRRLRL (i : Nat) : Clause :=
  bif i == 464 then [(26, true), (117, false), (15, true), (25, true), (31, true), (36, true), (20, true), (28, true), (35, true), (29, true), (68, false), (59, false), (49, false), (46, false), (27, true), (72, false), (42, false), (44, false), (62, false), (0, false), (47, false), (58, false), (51, false), (30, true)] else
  bif i == 465 then [(15, true), (25, true), (31, true), (71, false), (20, true), (28, true), (35, true), (29, true), (41, false), (68, false), (59, false), (49, false), (46, false), (27, true), (74, false), (72, false), (16, true), (42, false), (44, false), (62, false), (0, false), (47, false), (58, false), (56, false), (51, false), (30, true)] else
  bif i == 466 then [(25, true), (31, true), (71, false), (28, true), (35, true), (29, true), (41, false), (68, false), (59, false), (49, false), (46, false), (74, false), (72, false), (42, false), (64, false), (44, false), (32, false), (62, false), (0, false), (37, false), (47, false), (58, false), (56, false), (51, false), (30, true), (48, false)] else
  bif i == 467 then [(31, true), (71, false), (35, true), (29, true), (41, false), (68, false), (39, false), (59, false), (49, false), (46, false), (74, false), (72, false), (42, false), (64, false), (44, false), (32, false), (62, false), (0, false), (37, false), (38, false), (47, false), (58, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 468 then [(210, false), (173, false), (224, true), (25, true), (31, false), (71, false), (20, true), (41, false), (39, false), (59, false), (73, false), (74, false), (16, true), (42, false), (37, false), (47, false), (58, false), (56, false), (51, false), (48, false)] else
  bif i == 469 then [(104, false), (157, true), (164, false), (121, false), (33, false), (117, false), (139, true), (31, false), (209, false), (20, true), (41, false), (44, false), (63, false), (57, false), (51, false), (48, false)] else
  bif i == 470 then [(26, true), (121, false), (33, false), (117, false), (34, false), (139, true), (175, true), (25, true), (31, false), (209, false), (20, true), (41, false), (46, false), (44, false), (63, false), (58, false), (57, false), (51, false), (48, false)] else
  bif i == 471 then [(121, false), (33, false), (117, false), (34, false), (139, true), (175, true), (25, true), (31, false), (209, false), (71, false), (20, true), (41, false), (46, false), (74, false), (42, false), (44, false), (63, false), (58, false), (56, false), (57, false), (51, false), (48, false)] else
  []

noncomputable def databaseLLRRRLRR (i : Nat) : Clause :=
  bif i == 472 then [(173, false), (224, true), (25, true), (31, false), (190, false), (71, false), (35, true), (41, false), (68, false), (39, false), (59, false), (46, false), (73, false), (74, false), (42, false), (64, false), (44, false), (63, false), (32, false), (0, false), (37, false), (47, false), (58, false), (56, false), (57, false), (51, false), (48, false)] else
  bif i == 473 then [(97, false), (174, true), (109, false), (11, true), (15, true), (24, false), (25, true), (190, false), (36, true), (20, true), (35, true), (68, false), (59, false), (74, false), (16, true), (42, false), (0, false), (37, false), (58, false), (51, false), (48, false)] else
  bif i == 474 then [(173, true), (25, true), (31, false), (190, false), (71, false), (35, true), (41, false), (68, false), (39, false), (59, false), (46, false), (74, false), (16, true), (42, false), (44, false), (63, false), (32, false), (0, false), (37, false), (47, false), (58, false), (56, false), (57, false), (51, false), (48, false)] else
  bif i == 475 then [(32, false), (62, false), (0, false), (47, false), (58, false), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 476 then [(26, false), (121, false), (139, true), (74, false), (71, false), (41, false), (42, false), (58, false), (56, false)] else
  bif i == 477 then [(117, false), (164, false), (225, true), (31, false), (190, false), (197, false), (63, false), (44, false), (32, true), (57, false), (48, false)] else
  bif i == 478 then [(26, true), (175, true), (17, true), (25, true), (31, false), (190, false), (59, false), (197, false), (63, false), (39, false), (44, false), (42, false), (32, true), (37, false), (47, false), (57, false), (51, false), (48, false)] else
  bif i == 479 then [(17, true), (25, true), (31, false), (190, false), (185, false), (28, true), (59, false), (74, false), (71, false), (197, false), (63, false), (39, false), (44, false), (49, false), (41, false), (42, false), (32, true), (37, false), (38, false), (47, false), (58, false), (56, false), (57, false), (51, false), (48, false)] else
  []

noncomputable def databaseLLRRRLR (i : Nat) : Clause :=
  bif i.blt 472 then databaseLLRRRLRL i else databaseLLRRRLRR i

noncomputable def databaseLLRRRL (i : Nat) : Clause :=
  bif i.blt 464 then databaseLLRRRLL i else databaseLLRRRLR i

noncomputable def databaseLLRRRRLL (i : Nat) : Clause :=
  bif i == 480 then [(26, false), (138, true), (34, true), (163, false), (31, false), (190, false), (74, false), (71, false), (63, false), (35, true), (36, true), (44, false), (41, false), (42, false), (32, true), (58, false), (56, false), (57, false), (48, false)] else
  bif i == 481 then [(31, false), (27, true), (29, true), (59, false), (74, false), (68, false), (71, false), (63, false), (39, false), (36, true), (43, false), (44, false), (49, false), (41, false), (42, false), (32, true), (0, false), (37, false), (38, false), (47, false), (58, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 482 then [(26, true), (34, true), (17, false), (138, true), (31, true), (27, true), (29, true), (28, true), (64, false), (35, true), (36, true), (49, false), (41, false), (32, true), (38, false), (57, false), (51, false), (30, true)] else
  bif i == 483 then [(17, false), (138, true), (31, true), (27, true), (29, true), (28, true), (74, false), (68, false), (71, false), (64, false), (35, true), (36, true), (49, false), (41, false), (42, false), (32, true), (0, false), (38, false), (58, false), (56, false), (57, false), (51, false), (30, true)] else
  bif i == 484 then [(26, false), (17, true), (138, true), (59, false), (74, false), (71, false), (41, false), (42, false), (37, false), (58, false), (56, false), (48, false)] else
  bif i == 485 then [(11, true), (26, true), (17, true), (138, true), (211, false), (31, true), (29, true), (73, false), (74, false), (64, false), (35, true), (43, false), (49, false), (41, false), (42, false), (46, false), (32, true), (37, false), (38, false), (47, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 486 then [(117, true), (104, false), (110, true), (26, true), (17, true), (138, true), (31, true), (27, true), (29, true), (28, true), (73, false), (64, false), (35, true), (36, true), (43, false), (49, false), (41, false), (46, false), (32, true), (37, false), (38, false), (47, false), (58, false), (57, false), (51, false), (30, true)] else
  bif i == 487 then [(117, false), (26, true), (225, true), (31, true), (27, true), (29, true), (28, true), (197, false), (49, false), (41, false), (32, true), (57, false), (30, true)] else
  []

noncomputable def databaseLLRRRRLR (i : Nat) : Clause :=
  bif i == 488 then [(46, false), (62, false), (0, false), (47, false), (58, false), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 489 then [(46, true), (297, true), (317, true), (53, true), (408, true), (60, true), (50, true), (54, true), (52, true)] else
  bif i == 490 then [(47, false), (49, false), (0, false), (58, false), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 491 then [(47, true), (58, false), (46, false), (54, true), (434, true)] else
  bif i == 492 then [(0, false), (58, false), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 493 then [(31, true), (32, true), (26, true), (17, true), (27, true), (29, true), (28, true), (59, false), (73, false), (74, false), (72, false), (68, false), (64, false), (39, false), (35, true), (36, true), (43, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (57, false), (51, false), (30, true)] else
  bif i == 494 then [(32, true), (26, true), (17, true), (27, true), (29, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (63, false), (39, false), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 495 then [(126, true), (164, false), (31, false), (175, true), (20, true), (17, true), (39, false), (41, false), (47, false), (51, false)] else
  []

noncomputable def databaseLLRRRRL (i : Nat) : Clause :=
  bif i.blt 488 then databaseLLRRRRLL i else databaseLLRRRRLR i

noncomputable def databaseLLRRRRRL (i : Nat) : Clause :=
  bif i == 496 then [(15, false), (25, true), (31, false), (169, true), (224, true), (26, true), (190, false), (68, false), (197, false), (39, false), (44, false), (42, false), (47, false), (56, false), (51, false)] else
  bif i == 497 then [(138, true), (117, false), (126, false), (25, true), (31, false), (175, true), (20, true), (26, true), (17, true), (41, false), (0, true), (51, false)] else
  bif i == 498 then [(31, false), (32, false), (26, true), (17, true), (190, false), (59, false), (72, false), (68, false), (62, false), (63, false), (39, false), (35, true), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (47, false), (58, false), (46, false), (56, false), (51, false), (48, false)] else
  bif i == 499 then [(26, true), (17, true), (27, true), (29, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (62, false), (63, false), (39, false), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 500 then [(31, true), (127, false), (223, true), (27, true), (29, true), (28, true), (59, false), (73, false), (72, false), (68, false), (64, false), (39, false), (35, true), (36, true), (44, false), (49, false), (79, false), (46, false), (56, false), (30, true)] else
  bif i == 501 then [(173, true), (33, false), (34, false), (98, true), (20, true), (163, false), (31, false), (64, false), (63, false), (44, false), (49, false), (75, false), (57, false), (48, false)] else
  bif i == 502 then [(201, true), (20, true), (163, false), (31, false), (174, true), (117, false), (26, false), (209, false), (74, false), (71, false), (64, false), (63, false), (35, true), (36, true), (43, false), (44, false), (49, false), (41, false), (75, false), (42, false), (58, false), (56, false), (57, false), (48, false)] else
  bif i == 503 then [(17, true), (27, true), (29, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (62, false), (63, false), (39, false), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLLRRRRRR (i : Nat) : Clause :=
  bif i == 504 then [(173, true), (210, false), (80, false), (20, true), (32, false), (25, true), (31, false), (155, false), (59, false), (74, false), (71, false), (62, false), (39, false), (44, false), (41, false), (0, true), (42, false), (37, false), (47, false), (58, false), (46, false), (56, false), (57, false), (48, false)] else
  bif i == 505 then [(26, false), (109, true), (74, false), (71, false), (41, false), (42, false), (58, false), (56, false)] else
  bif i == 506 then [(10, true), (126, true), (210, false), (32, false), (25, true), (31, false), (155, false), (71, false), (62, false), (41, false), (0, true), (47, false), (56, false), (51, false)] else
  bif i == 507 then [(201, false), (20, true), (32, false), (25, true), (31, false), (17, false), (190, false), (185, false), (28, true), (59, false), (74, false), (71, false), (62, false), (39, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (48, false)] else
  bif i == 508 then [(10, false), (33, false), (34, false), (2, true), (20, true), (25, true), (31, false), (17, false), (209, false), (176, true), (74, false), (63, false), (75, false), (42, false), (38, false), (58, false), (46, false), (48, false)] else
  bif i == 509 then [(26, true), (169, true), (224, true), (104, false), (33, false), (34, false), (2, true), (32, false), (25, true), (31, false), (190, false), (59, false), (72, false), (68, false), (62, false), (197, false), (63, false), (39, false), (43, false), (44, false), (41, false), (75, false), (42, false), (47, false), (46, false), (56, false), (51, false), (48, false)] else
  bif i == 510 then [(164, false), (126, false), (33, false), (2, true), (209, false), (63, false), (75, false), (48, false)] else
  bif i == 511 then [(18, false), (24, false), (99, true), (106, false), (26, false), (33, false), (34, false), (2, true), (31, false), (140, true), (59, false), (74, false), (63, false), (44, false), (75, false), (42, false), (37, false), (58, false), (57, false), (48, false)] else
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
  bif i == 512 then [(32, false), (31, false), (17, false), (190, false), (185, false), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (62, false), (63, false), (39, false), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (48, false)] else
  bif i == 513 then [(26, false), (153, false), (33, false), (32, true), (25, true), (17, false), (27, true), (29, true), (28, true), (59, false), (73, false), (74, false), (68, false), (71, false), (64, false), (197, false), (63, false), (39, false), (35, true), (43, false), (49, false), (41, false), (75, false), (42, false), (37, false), (58, false), (56, false), (51, false), (30, true), (48, false)] else
  bif i == 514 then [(126, false), (138, true), (164, false), (33, false), (210, false), (31, false), (63, false), (96, false), (44, false), (57, false), (48, false)] else
  bif i == 515 then [(224, true), (126, true), (26, true), (20, true), (169, true), (210, false), (25, true), (31, false), (155, false), (190, false), (59, false), (73, false), (74, false), (68, false), (71, false), (197, false), (39, false), (44, false), (41, false), (42, false), (37, false), (47, false), (58, false), (56, false), (51, false), (48, false)] else
  bif i == 516 then [(174, true), (137, true), (164, false), (33, false), (25, true), (31, false), (59, false), (63, false), (44, false), (37, false), (57, false), (48, false)] else
  bif i == 517 then [(97, true), (109, true), (157, true), (20, true), (33, false), (31, false), (63, false), (44, false), (41, false), (0, true), (57, false), (51, false), (48, false)] else
  bif i == 518 then [(33, false), (175, true), (32, true), (31, false), (17, false), (176, true), (27, true), (29, true), (28, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (63, false), (39, false), (35, true), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 519 then [(97, false), (138, true), (174, true), (169, true), (210, false), (25, true), (31, false), (155, false), (190, false), (59, false), (73, false), (74, false), (68, false), (71, false), (197, false), (39, false), (44, false), (41, false), (42, false), (37, false), (47, false), (58, false), (56, false), (51, false), (48, false)] else
  []

noncomputable def databaseLRLLLLLR (i : Nat) : Clause :=
  bif i == 520 then [(31, false), (27, true), (29, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (62, false), (63, false), (39, false), (43, false), (44, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 521 then [(25, true), (138, true), (174, true), (153, false), (32, true), (2, false), (3, false), (7, false), (8, false), (31, true), (17, false), (27, true), (29, true), (28, true), (59, false), (73, false), (74, false), (71, false), (197, false), (63, false), (39, false), (225, true), (43, false), (79, false), (41, false), (42, false), (37, false), (58, false), (56, false), (30, true), (48, false)] else
  bif i == 522 then [(97, true), (31, true), (17, false), (27, true), (29, true), (59, false), (73, false), (74, false), (72, false), (68, false), (71, false), (64, false), (62, false), (63, false), (39, false), (35, true), (43, false), (49, false), (41, false), (0, true), (42, false), (37, false), (38, false), (47, false), (58, false), (46, false), (56, false), (57, false), (51, false), (30, true), (48, false)] else
  bif i == 523 then [(25, false), (97, false), (31, true), (172, false), (27, true), (29, true), (28, true), (73, false), (64, false), (197, false), (49, false), (41, false), (38, false), (57, false), (51, false), (30, true)] else
  bif i == 524 then [(223, true), (25, true), (110, true), (31, true), (172, false), (27, true), (29, true), (28, true), (74, false), (71, false), (64, false), (63, false), (35, true), (36, true), (49, false), (41, false), (75, false), (42, false), (58, false), (56, false), (30, true), (48, false)] else
  bif i == 525 then [(18, false), (2, true), (33, false), (138, true), (63, false), (75, false), (48, false)] else
  bif i == 526 then [(2, true), (20, true), (33, false), (164, false), (138, true), (210, false), (17, false), (63, false), (75, false), (48, false)] else
  bif i == 527 then [(192, false), (173, false), (25, true), (97, false), (31, true), (27, true), (29, true), (28, true), (59, false), (68, false), (35, true), (36, true), (49, false), (37, false), (38, false), (47, false), (51, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLLLLL (i : Nat) : Clause :=
  bif i.blt 520 then databaseLRLLLLLL i else databaseLRLLLLLR i

noncomputable def databaseLRLLLLRL (i : Nat) : Clause :=
  bif i == 528 then [(58, false), (51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 529 then [(51, false), (53, true), (408, true), (30, true), (54, true), (434, true)] else
  bif i == 530 then [(197, false), (164, false), (31, true), (2, true), (20, true), (17, false), (75, false), (25, true), (27, true), (74, false), (29, true), (28, true), (71, false), (58, false), (56, false), (63, false), (42, false), (41, false), (30, true), (48, false)] else
  bif i == 531 then [(137, true), (34, false), (164, false), (176, true), (20, true), (32, false), (0, true), (58, false), (62, false), (46, false), (47, false)] else
  bif i == 532 then [(210, false), (224, true), (26, true), (34, false), (164, false), (80, false), (155, false), (25, true), (73, false), (59, false), (56, false), (64, false), (39, false), (37, false), (49, false), (48, false)] else
  bif i == 533 then [(138, true), (108, false), (23, false), (33, false), (157, true), (2, true), (20, true), (75, false), (63, false), (43, false), (48, false)] else
  bif i == 534 then [(23, false), (33, false), (157, true), (26, true), (34, false), (36, false), (164, false), (209, false), (20, true), (32, false), (17, false), (75, false), (25, true), (63, false), (62, false), (43, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 535 then [(164, false), (31, true), (32, false), (17, false), (0, true), (25, true), (27, true), (73, false), (74, false), (28, true), (71, false), (58, false), (59, false), (56, false), (63, false), (64, false), (62, false), (357, true), (396, true), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLLLLRR (i : Nat) : Clause :=
  bif i == 536 then [(31, true), (32, false), (17, false), (0, true), (25, true), (27, true), (73, false), (74, false), (72, false), (28, true), (71, false), (58, false), (59, false), (56, false), (63, false), (64, false), (62, false), (357, true), (396, true), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 537 then [(110, false), (128, true), (140, true), (15, true), (31, false), (32, false), (0, true), (62, false), (61, false), (46, false), (47, false)] else
  bif i == 538 then [(127, false), (36, true), (15, true), (26, false), (31, false), (97, false), (20, true), (32, false), (0, true), (163, false), (190, false), (74, false), (71, false), (58, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 539 then [(164, true), (31, false), (97, false), (32, false), (0, true), (190, false), (27, true), (73, false), (74, false), (72, false), (66, false), (29, true), (71, false), (58, false), (59, false), (68, false), (63, false), (64, false), (62, false), (341, true), (61, false), (35, true), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (48, false)] else
  bif i == 540 then [(26, false), (173, false), (31, false), (97, false), (20, true), (32, false), (0, true), (163, false), (190, false), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 541 then [(209, false), (81, false), (116, false), (26, true), (164, false), (31, false), (17, false), (25, true), (57, false), (38, false), (44, false)] else
  bif i == 542 then [(174, true), (1, true), (33, false), (34, false), (100, true), (26, true), (164, false), (31, false), (2, true), (0, true), (25, true), (57, false), (63, false), (64, false), (44, false), (49, false), (48, false)] else
  bif i == 543 then [(1, true), (33, false), (34, false), (81, false), (116, false), (26, true), (164, false), (31, false), (153, false), (2, true), (0, true), (208, false), (25, true), (57, false), (63, false), (64, false), (61, false), (44, false), (49, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLLLR (i : Nat) : Clause :=
  bif i.blt 536 then databaseLRLLLLRL i else databaseLRLLLLRR i

noncomputable def databaseLRLLLL (i : Nat) : Clause :=
  bif i.blt 528 then databaseLRLLLLL i else databaseLRLLLLR i

noncomputable def databaseLRLLLRLL (i : Nat) : Clause :=
  bif i == 544 then [(81, false), (15, true), (127, true), (26, true), (164, false), (31, false), (153, false), (2, true), (17, false), (0, true), (190, false), (25, true), (57, false), (63, false), (64, false), (61, false), (35, true), (196, false), (38, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 545 then [(174, true), (109, true), (1, false), (26, true), (167, false), (31, false), (20, true), (17, false), (25, true), (38, false), (41, false)] else
  bif i == 546 then [(15, true), (127, true), (26, true), (164, false), (31, false), (20, true), (32, false), (17, false), (0, true), (190, false), (25, true), (57, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 547 then [(24, false), (16, true), (139, true), (168, false), (15, false), (110, true), (31, false), (77, false), (20, true), (17, false), (0, true), (208, false), (38, false), (41, false)] else
  bif i == 548 then [(16, true), (139, true), (168, false), (159, false), (15, false), (110, true), (26, true), (31, false), (2, true), (20, true), (17, false), (0, true), (190, false), (25, true), (63, false), (196, false), (38, false), (41, false), (48, false)] else
  bif i == 549 then [(169, false), (98, false), (153, false), (155, false), (208, false)] else
  bif i == 550 then [(127, true), (26, true), (164, false), (31, false), (20, true), (32, false), (17, false), (0, true), (190, false), (25, true), (59, false), (57, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 551 then [(32, false), (17, false), (0, true), (27, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (63, false), (64, false), (62, false), (341, true), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLLLRLR (i : Nat) : Clause :=
  bif i == 552 then [(174, true), (16, true), (1, false), (127, true), (31, false), (20, true), (26, true), (17, false), (25, true), (59, false), (38, false), (39, false), (37, false), (41, false), (47, false), (48, false)] else
  bif i == 553 then [(1, false), (97, false), (31, false), (20, true), (26, true), (176, true), (32, true), (17, false), (190, false), (25, true), (72, false), (58, false), (59, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (46, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 554 then [(10, false), (24, true), (2, false), (91, true), (31, false), (153, false), (26, true), (32, true), (225, true), (25, true), (185, false), (28, true), (57, false), (62, false), (35, true), (38, false), (37, false), (44, false), (49, false), (47, false)] else
  bif i == 555 then [(18, false), (174, false), (3, false), (97, false), (32, true), (190, false), (63, false), (196, false), (48, false)] else
  bif i == 556 then [(10, true), (18, true), (109, true), (2, false), (1, true), (98, true), (153, false), (164, false), (209, false), (32, true), (17, false), (185, false), (73, false), (28, true), (56, false), (61, false), (196, false), (38, false), (39, false), (37, false), (49, false), (47, false)] else
  bif i == 557 then [(10, false), (2, false), (91, true), (31, false), (153, false), (26, true), (32, true), (17, false), (225, true), (25, true), (185, false), (28, true), (57, false), (62, false), (35, true), (38, false), (37, false), (44, false), (49, false), (47, false)] else
  bif i == 558 then [(18, true), (10, true), (2, false), (1, true), (97, false), (98, true), (153, false), (164, false), (209, false), (32, true), (17, false), (185, false), (73, false), (28, true), (56, false), (61, false), (196, false), (38, false), (39, false), (37, false), (49, false), (47, false)] else
  bif i == 559 then [(97, false), (31, false), (98, true), (81, true), (20, true), (26, true), (32, true), (17, false), (0, true), (190, false), (185, false), (73, false), (72, false), (28, true), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLLRL (i : Nat) : Clause :=
  bif i.blt 552 then databaseLRLLLRLL i else databaseLRLLLRLR i

noncomputable def databaseLRLLLRRL (i : Nat) : Clause :=
  bif i == 560 then [(18, false), (202, true), (224, true), (91, true), (97, true), (31, false), (26, true), (32, true), (190, false), (25, true), (57, false), (63, false), (64, false), (35, true), (196, false), (44, false), (49, false), (48, false)] else
  bif i == 561 then [(31, false), (98, true), (81, true), (20, true), (26, true), (32, true), (17, false), (0, true), (190, false), (185, false), (73, false), (72, false), (28, true), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 562 then [(18, true), (210, false), (31, true), (20, true), (164, false), (32, true), (17, false), (225, true), (27, true), (29, true), (28, true), (61, false), (196, false), (47, false), (30, true)] else
  bif i == 563 then [(137, true), (18, false), (175, true), (164, false), (0, true)] else
  bif i == 564 then [(31, true), (20, true), (26, true), (32, true), (17, false), (0, true), (27, true), (73, false), (29, true), (28, true), (59, false), (56, false), (63, false), (64, false), (61, false), (35, true), (196, false), (39, false), (37, false), (49, false), (47, false), (30, true), (48, false)] else
  bif i == 565 then [(18, false), (98, false), (81, true), (31, false), (20, true), (26, true), (209, false), (32, true), (17, false), (0, true), (190, false), (25, true), (63, false), (196, false), (38, false), (41, false), (48, false)] else
  bif i == 566 then [(81, true), (31, false), (20, true), (26, true), (32, true), (17, false), (0, true), (190, false), (185, false), (73, false), (72, false), (28, true), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 567 then [(20, true), (26, true), (32, true), (17, false), (0, true), (27, true), (73, false), (72, false), (29, true), (28, true), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLLLRRR (i : Nat) : Clause :=
  bif i == 568 then [(98, false), (138, true), (210, false), (25, true), (59, false), (37, false), (48, false)] else
  bif i == 569 then [(31, false), (1, false), (117, true), (97, false), (210, false), (25, true), (59, false), (61, false), (39, false), (37, false), (46, false), (47, false), (48, false)] else
  bif i == 570 then [(26, true), (32, true), (17, false), (0, true), (27, true), (73, false), (74, false), (72, false), (29, true), (28, true), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 571 then [(31, true), (224, true), (126, false), (197, false), (32, true), (25, true), (27, true), (72, false), (29, true), (28, true), (59, false), (63, false), (61, false), (46, false), (47, false), (30, true), (48, false)] else
  bif i == 572 then [(97, true), (31, false), (210, false), (26, false), (17, false), (0, true), (163, false), (74, false), (71, false), (58, false), (59, false), (56, false), (61, false), (37, false), (42, false), (46, false), (41, false), (48, false)] else
  bif i == 573 then [(17, false), (0, true), (27, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (63, false), (64, false), (62, false), (341, true), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (30, true), (48, false)] else
  bif i == 574 then [(97, false), (31, false), (210, false), (17, true), (25, true), (74, false), (71, false), (58, false), (59, false), (56, false), (39, false), (37, false), (42, false), (41, false), (47, false), (48, false)] else
  bif i == 575 then [(31, false), (210, false), (17, true), (0, true), (25, true), (74, false), (71, false), (58, false), (59, false), (56, false), (61, false), (38, false), (39, false), (37, false), (42, false), (46, false), (41, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLLRR (i : Nat) : Clause :=
  bif i.blt 568 then databaseLRLLLRRL i else databaseLRLLLRRR i

noncomputable def databaseLRLLLR (i : Nat) : Clause :=
  bif i.blt 560 then databaseLRLLLRL i else databaseLRLLLRR i

noncomputable def databaseLRLLL (i : Nat) : Clause :=
  bif i.blt 544 then databaseLRLLLL i else databaseLRLLLR i

noncomputable def databaseLRLLRLLL (i : Nat) : Clause :=
  bif i == 576 then [(201, false), (17, true), (0, true), (25, true), (27, true), (74, false), (29, true), (28, true), (71, false), (58, false), (59, false), (56, false), (61, false), (38, false), (39, false), (37, false), (42, false), (46, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 577 then [(137, true), (17, true), (0, true)] else
  bif i == 578 then [(174, true), (155, false), (3, false), (8, false), (26, true), (138, true), (79, false), (25, true), (73, false), (56, false), (39, false)] else
  bif i == 579 then [(97, true), (26, true), (138, true), (31, true), (17, true), (0, true), (25, true), (27, true), (73, false), (74, false), (29, true), (28, true), (56, false), (63, false), (61, false), (196, false), (38, false), (39, false), (42, false), (47, false), (30, true), (48, false)] else
  bif i == 580 then [(200, true), (10, false), (164, false), (175, true), (58, false), (56, false), (68, false), (62, false), (35, true), (37, false), (46, false), (44, false), (49, false)] else
  bif i == 581 then [(138, true), (31, true), (17, true), (0, true), (27, true), (73, false), (74, false), (29, true), (71, false), (58, false), (59, false), (56, false), (68, false), (63, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 582 then [(210, false), (223, true), (31, true), (17, true), (25, true), (27, true), (74, false), (72, false), (66, false), (29, true), (28, true), (71, false), (58, false), (59, false), (56, false), (63, false), (64, false), (62, false), (61, false), (35, true), (37, false), (42, false), (46, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 583 then [(31, true), (17, true), (0, true), (27, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (56, false), (63, false), (64, false), (62, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLLRLLR (i : Nat) : Clause :=
  bif i == 584 then [(15, false), (5, true), (18, false), (223, true), (164, false), (31, false), (116, false), (75, false), (190, false), (25, true), (58, false), (59, false), (56, false), (68, false), (63, false), (64, false), (62, false), (35, true), (196, false), (39, false), (37, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 585 then [(200, true), (104, false), (98, true), (139, true), (120, false), (18, false), (175, true), (26, true), (31, false), (75, false), (25, true), (57, false), (56, false), (68, false), (63, false), (64, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 586 then [(3, true), (108, false), (139, true), (15, true), (5, true), (31, false), (17, true), (0, true), (61, false), (46, false)] else
  bif i == 587 then [(104, false), (139, true), (19, false), (15, true), (18, false), (223, true), (26, true), (31, false), (201, true), (17, true), (0, true), (190, false), (25, true), (57, false), (56, false), (68, false), (63, false), (64, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 588 then [(139, true), (19, false), (15, true), (18, false), (223, true), (26, true), (31, false), (201, true), (17, true), (0, true), (190, false), (25, true), (58, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 589 then [(19, false), (15, true), (18, false), (223, true), (26, true), (31, false), (201, true), (17, true), (0, true), (190, false), (25, true), (58, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 590 then [(18, false), (223, true), (26, true), (31, false), (201, true), (17, true), (0, true), (190, false), (25, true), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 591 then [(223, true), (26, true), (31, false), (201, true), (17, true), (0, true), (190, false), (25, true), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLRLL (i : Nat) : Clause :=
  bif i.blt 584 then databaseLRLLRLLL i else databaseLRLLRLLR i

noncomputable def databaseLRLLRLRL (i : Nat) : Clause :=
  bif i == 592 then [(15, true), (121, true), (138, true), (31, false), (17, true), (0, true), (61, false), (46, false)] else
  bif i == 593 then [(104, false), (138, true), (31, false), (17, true), (0, true), (61, false), (46, false)] else
  bif i == 594 then [(138, true), (31, false), (17, true), (0, true), (61, false), (46, false)] else
  bif i == 595 then [(0, true), (27, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (63, false), (64, false), (62, false), (341, true), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (30, true), (48, false)] else
  bif i == 596 then [(192, true), (209, false), (26, false), (15, true), (17, true), (0, false), (25, true), (74, false), (71, false), (58, false), (56, false), (63, false), (64, false), (61, false), (42, false), (41, false), (47, false), (48, false)] else
  bif i == 597 then [(26, false), (15, true), (223, true), (17, true), (31, false), (0, false), (190, false), (25, true), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (61, false), (35, true), (39, false), (37, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 598 then [(197, false), (139, true), (151, true), (201, true), (164, false), (15, true), (117, false), (17, true), (225, true), (31, false), (0, false), (190, false), (57, false), (63, false), (64, false), (61, false), (44, false), (47, false), (48, false)] else
  bif i == 599 then [(209, false), (26, true), (15, true), (117, false), (223, true), (17, true), (31, false), (0, false), (190, false), (25, true), (57, false), (63, false), (64, false), (62, false), (61, false), (35, true), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLRLRR (i : Nat) : Clause :=
  bif i == 600 then [(18, true), (121, false), (10, true), (36, false), (26, true), (175, true), (0, false), (208, false), (25, true), (48, false)] else
  bif i == 601 then [(15, true), (117, false), (223, true), (17, true), (31, false), (0, false), (190, false), (25, true), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 602 then [(117, false), (223, true), (17, true), (31, false), (0, false), (190, false), (25, true), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (432, false), (48, false)] else
  bif i == 603 then [(223, true), (17, true), (48, false), (31, false), (0, false), (190, false), (25, true), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (432, false)] else
  bif i == 604 then [(97, false), (32, true), (209, false), (23, true), (138, true), (17, true), (31, false), (0, false), (190, false), (25, true), (74, false), (72, false), (71, false), (58, false), (59, false), (56, false), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 605 then [(16, false), (209, false), (176, true), (23, true), (138, true), (17, true), (31, false), (0, false), (190, false), (25, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (64, false), (61, false), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 606 then [(33, false), (156, true), (97, true), (72, false), (59, false), (63, false), (61, false), (46, false), (47, false), (48, false)] else
  bif i == 607 then [(200, false), (15, false), (138, true), (17, true), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLRLR (i : Nat) : Clause :=
  bif i.blt 600 then databaseLRLLRLRL i else databaseLRLLRLRR i

noncomputable def databaseLRLLRL (i : Nat) : Clause :=
  bif i.blt 592 then databaseLRLLRLL i else databaseLRLLRLR i

noncomputable def databaseLRLLRRLL (i : Nat) : Clause :=
  bif i == 608 then [(15, false), (138, true), (17, true), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 609 then [(16, true), (15, true), (138, true), (17, true)] else
  bif i == 610 then [(17, true), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (432, false), (48, false)] else
  bif i == 611 then [(224, true), (153, false), (167, false), (18, true), (5, false), (209, false), (32, true), (190, false), (61, false), (196, false), (47, false)] else
  bif i == 612 then [(97, true), (1, true), (16, false), (116, false), (209, false), (32, true), (17, false), (31, false), (163, false), (190, false), (73, false), (74, false), (57, false), (56, false), (61, false), (196, false), (38, false), (39, false), (44, false), (47, false)] else
  bif i == 613 then [(18, true), (26, true), (175, true), (109, true), (224, true), (192, false), (17, false), (31, false), (0, false), (190, false), (25, true), (35, true), (38, false), (48, false)] else
  bif i == 614 then [(16, false), (116, false), (138, true), (209, false), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (73, false), (74, false), (71, false), (58, false), (57, false), (56, false), (63, false), (61, false), (35, true), (196, false), (38, false), (39, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 615 then [(18, false), (117, false), (138, true), (32, true), (17, false), (31, false), (190, false), (25, true), (59, false), (57, false), (56, false), (63, false), (357, true), (396, true), (35, true), (196, false), (46, false), (44, false), (48, false)] else
  []

noncomputable def databaseLRLLRRLR (i : Nat) : Clause :=
  bif i == 616 then [(109, true), (18, true), (175, true), (224, true), (192, false), (17, false), (31, false), (0, false), (190, false), (25, true), (74, false), (71, false), (58, false), (56, false), (35, true), (38, false), (42, false), (41, false), (48, false)] else
  bif i == 617 then [(117, false), (138, true), (209, false), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (74, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (357, true), (396, true), (35, true), (196, false), (38, false), (42, false), (46, false), (44, false), (41, false), (48, false)] else
  bif i == 618 then [(5, false), (18, true), (224, true), (209, false), (32, true), (155, false), (190, false), (25, true), (73, false), (72, false), (59, false), (56, false), (357, true), (61, false), (396, true), (35, true), (196, false), (39, false), (46, false), (47, false)] else
  bif i == 619 then [(18, true), (224, true), (117, true), (138, true), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (56, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (41, false), (47, false), (48, false)] else
  bif i == 620 then [(33, true), (159, false), (224, true), (32, true), (155, false), (190, false), (25, true), (59, false), (56, false), (357, true), (396, true), (35, true), (196, false), (46, false)] else
  bif i == 621 then [(33, false), (18, false), (138, true), (176, true), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 622 then [(15, true), (117, true), (138, true), (209, false), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (73, false), (74, false), (71, false), (58, false), (57, false), (56, false), (63, false), (61, false), (35, true), (196, false), (38, false), (39, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 623 then [(224, true), (138, true), (176, true), (32, true), (17, false), (31, false), (0, false), (190, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (62, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLLRRL (i : Nat) : Clause :=
  bif i.blt 616 then databaseLRLLRRLL i else databaseLRLLRRLR i

noncomputable def databaseLRLLRRRL (i : Nat) : Clause :=
  bif i == 624 then [(18, false), (1, true), (137, true), (31, false), (57, false), (44, false)] else
  bif i == 625 then [(97, true), (151, false), (1, true), (164, false), (23, true), (176, true), (73, false), (74, false), (56, false), (38, false), (39, false)] else
  bif i == 626 then [(16, false), (137, true), (23, true), (26, true), (138, true), (32, true), (17, false), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (28, true), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 627 then [(138, true), (32, true), (17, false), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (62, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 628 then [(23, true), (174, true), (223, true), (192, false), (190, false), (25, true), (66, false), (56, false), (35, true), (46, false)] else
  bif i == 629 then [(26, false), (117, false), (16, true), (223, true), (32, true), (31, false), (190, false), (25, true), (74, false), (72, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (61, false), (35, true), (37, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 630 then [(16, true), (15, true), (223, true), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (74, false), (72, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (61, false), (35, true), (196, false), (38, false), (37, false), (42, false), (46, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 631 then [(26, true), (97, false), (223, true), (209, false), (32, true), (17, false), (31, false), (0, false), (190, false), (25, true), (35, true), (196, false), (38, false), (44, false), (48, false)] else
  []

noncomputable def databaseLRLLRRRR (i : Nat) : Clause :=
  bif i == 632 then [(32, true), (17, false), (31, false), (0, false), (190, false), (185, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 633 then [(210, false), (127, false), (117, false), (26, false), (79, false), (32, false), (31, false), (25, true), (74, false), (71, false), (58, false), (57, false), (56, false), (39, false), (42, false), (46, false), (44, false), (41, false)] else
  bif i == 634 then [(173, true), (33, false), (34, false), (98, true), (2, true), (31, false), (25, true), (57, false), (63, false), (64, false), (44, false), (49, false), (48, false)] else
  bif i == 635 then [(26, false), (153, false), (2, true), (16, true), (32, false), (31, false), (190, false), (25, true), (74, false), (66, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (35, true), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (48, false)] else
  bif i == 636 then [(36, true), (223, true), (127, false), (201, true), (173, false), (164, false), (31, false), (190, false), (57, false), (63, false), (35, true), (44, false), (48, false)] else
  bif i == 637 then [(97, true), (33, false), (223, true), (164, false), (79, false), (153, false), (31, false), (190, false), (57, false), (63, false), (64, false), (61, false), (35, true), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 638 then [(33, false), (36, false), (127, false), (140, true), (26, true), (79, false), (153, false), (16, true), (17, false), (31, false), (0, false), (190, false), (25, true), (59, false), (57, false), (63, false), (64, false), (61, false), (35, true), (38, false), (39, false), (37, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 639 then [(127, false), (201, true), (173, false), (26, true), (79, false), (153, false), (16, true), (17, false), (31, false), (0, false), (190, false), (25, true), (59, false), (57, false), (63, false), (64, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (44, false), (49, false), (47, false), (48, false)] else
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
  bif i == 640 then [(174, true), (36, false), (127, true), (26, true), (16, true), (17, false), (31, false), (0, false), (25, true), (59, false), (38, false), (39, false), (37, false), (47, false), (48, false)] else
  bif i == 641 then [(117, false), (138, true), (34, false), (209, false), (192, false), (127, true), (26, true), (2, true), (17, false), (31, false), (0, false), (190, false), (25, true), (57, false), (35, true), (38, false), (44, false), (48, false)] else
  bif i == 642 then [(24, true), (117, true), (34, false), (209, false), (176, true), (26, true), (16, true), (32, false), (155, false), (31, false), (25, true), (73, false), (58, false), (56, false), (62, false), (39, false), (46, false), (47, false)] else
  bif i == 643 then [(192, false), (127, true), (201, true), (26, true), (16, true), (32, false), (17, false), (225, true), (31, false), (0, false), (190, false), (25, true), (185, false), (73, false), (28, true), (58, false), (59, false), (57, false), (56, false), (62, false), (35, true), (196, false), (38, false), (39, false), (37, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 644 then [(24, false), (109, true), (36, false), (17, false), (31, false), (0, false), (38, false), (48, false)] else
  bif i == 645 then [(10, false), (24, true), (176, true), (34, false), (36, false), (26, true), (155, false), (25, true), (58, false), (62, false), (46, false), (49, false)] else
  bif i == 646 then [(117, false), (139, true), (34, false), (36, false), (33, false), (127, true), (26, true), (2, true), (20, true), (32, false), (17, false), (31, false), (0, false), (208, false), (25, true), (58, false), (62, false), (38, false), (46, false), (44, false), (49, false), (41, false), (48, false)] else
  bif i == 647 then [(10, false), (24, true), (23, true), (34, false), (36, false), (33, false), (26, true), (125, false), (155, false), (177, true), (208, false), (25, true), (72, false), (58, false), (59, false), (63, false), (62, false), (61, false), (46, false), (49, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRLRLLLR (i : Nat) : Clause :=
  bif i == 648 then [(24, true), (23, true), (34, false), (36, false), (33, false), (26, true), (16, true), (155, false), (177, true), (208, false), (25, true), (72, false), (58, false), (59, false), (63, false), (62, false), (61, false), (46, false), (49, false), (47, false), (48, false)] else
  bif i == 649 then [(197, true), (33, false), (127, true), (26, true), (20, true), (16, true), (32, false), (17, false), (31, false), (0, false), (208, false), (25, true), (72, false), (58, false), (59, false), (63, false), (62, false), (61, false), (35, true), (38, false), (39, false), (37, false), (46, false), (44, false), (49, false), (41, false), (47, false), (48, false)] else
  bif i == 650 then [(10, true), (209, false), (33, false), (127, true), (26, true), (2, true), (20, true), (16, true), (17, false), (31, false), (0, false), (25, true), (59, false), (57, false), (63, false), (61, false), (38, false), (39, false), (37, false), (44, false), (41, false), (47, false), (48, false)] else
  bif i == 651 then [(126, false), (24, true), (209, false), (33, false), (26, true), (96, false), (31, false), (25, true), (57, false), (63, false), (44, false), (48, false)] else
  bif i == 652 then [(201, true), (32, false), (31, false), (0, false), (27, true), (185, false), (73, false), (74, false), (72, false), (66, false), (29, true), (71, false), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (48, false)] else
  bif i == 653 then [(24, true), (210, false), (175, true), (26, true), (16, true), (31, false), (25, true), (57, false), (44, false)] else
  bif i == 654 then [(31, false), (0, false), (27, true), (185, false), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (57, false), (56, false), (63, false), (64, false), (62, false), (357, true), (61, false), (396, true), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (43, false), (44, false), (49, false), (41, false), (47, false), (432, false), (48, false)] else
  bif i == 655 then [(211, false), (16, true), (155, false), (164, false), (25, true), (73, false), (74, false), (58, false), (56, false), (39, false), (42, false)] else
  []

noncomputable def databaseLRLRLLL (i : Nat) : Clause :=
  bif i.blt 648 then databaseLRLRLLLL i else databaseLRLRLLLR i

noncomputable def databaseLRLRLLRL (i : Nat) : Clause :=
  bif i == 656 then [(137, true), (2, true), (16, true), (32, false), (62, false), (47, false)] else
  bif i == 657 then [(5, false), (224, true), (153, false), (164, false), (31, true), (27, true), (73, false), (29, true), (28, true), (56, false), (61, false), (196, false), (39, false), (47, false), (30, true)] else
  bif i == 658 then [(174, false), (224, true), (96, false), (16, true), (164, false), (24, false), (31, true), (0, false), (27, true), (72, false), (29, true), (28, true), (58, false), (59, false), (56, false), (68, false), (63, false), (62, false), (61, false), (35, true), (196, false), (37, false), (46, false), (44, false), (49, false), (47, false), (30, true), (48, false)] else
  bif i == 659 then [(200, true), (22, false), (151, true), (175, true), (139, true), (164, false), (24, false), (0, false), (58, false), (56, false), (68, false), (63, false), (62, false), (61, false), (35, true), (196, false), (37, false), (46, false), (44, false), (49, false), (47, false), (48, false)] else
  bif i == 660 then [(33, false), (210, false), (22, false), (151, true), (174, true), (20, true), (16, true), (24, false), (0, false), (25, true), (74, false), (58, false), (59, false), (63, false), (61, false), (37, false), (42, false), (44, false), (47, false), (48, false)] else
  bif i == 661 then [(2, true), (32, false), (153, false), (26, true), (24, false), (31, true), (0, false), (27, true), (73, false), (74, false), (72, false), (29, true), (28, true), (58, false), (59, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (47, false), (30, true), (48, false)] else
  bif i == 662 then [(32, false), (153, false), (26, true), (24, false), (31, true), (0, false), (27, true), (73, false), (74, false), (72, false), (29, true), (28, true), (58, false), (59, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (47, false), (30, true), (48, false)] else
  bif i == 663 then [(224, true), (210, false), (32, true), (155, false), (164, false), (24, false), (31, true), (0, false), (25, true), (27, true), (29, true), (28, true), (62, false), (35, true), (196, false), (44, false), (49, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRLLRR (i : Nat) : Clause :=
  bif i == 664 then [(174, true), (137, true), (26, true), (24, false), (25, true)] else
  bif i == 665 then [(125, false), (174, false), (137, true), (210, false), (32, true), (164, false), (31, true), (0, false), (163, false), (27, true), (72, false), (29, true), (28, true), (59, false), (63, false), (61, false), (196, false), (46, false), (44, false), (47, false), (30, true), (48, false)] else
  bif i == 666 then [(153, false), (26, true), (24, false), (31, true), (0, false), (27, true), (73, false), (74, false), (72, false), (29, true), (28, true), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 667 then [(26, true), (24, false), (31, true), (0, false), (27, true), (73, false), (74, false), (72, false), (29, true), (58, false), (59, false), (57, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (38, false), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 668 then [(26, false), (31, true), (0, false), (27, true), (73, false), (74, false), (72, false), (66, false), (29, true), (28, true), (71, false), (58, false), (59, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (39, false), (37, false), (42, false), (46, false), (44, false), (49, false), (41, false), (47, false), (30, true), (48, false)] else
  bif i == 669 then [(224, true), (168, false), (174, false), (164, false), (31, true), (0, false), (27, true), (72, false), (29, true), (28, true), (58, false), (59, false), (56, false), (68, false), (63, false), (64, false), (62, false), (61, false), (35, true), (196, false), (37, false), (46, false), (44, false), (49, false), (47, false), (30, true), (48, false)] else
  bif i == 670 then [(32, false), (137, true), (0, false), (64, false), (62, false), (47, false), (48, false)] else
  bif i == 671 then [(53, true), (328, false), (30, true), (54, true), (434, true)] else
  []

noncomputable def databaseLRLRLLR (i : Nat) : Clause :=
  bif i.blt 664 then databaseLRLRLLRL i else databaseLRLRLLRR i

noncomputable def databaseLRLRLL (i : Nat) : Clause :=
  bif i.blt 656 then databaseLRLRLLL i else databaseLRLRLLR i

noncomputable def databaseLRLRLRLL (i : Nat) : Clause :=
  bif i == 672 then [(31, true), (24, true), (26, true), (201, false), (32, true), (0, false), (25, true), (74, false), (73, false), (62, false), (29, true), (69, false), (27, true), (33, true), (35, true), (38, false), (39, false), (44, false), (49, false), (137, true), (37, false), (42, false), (56, false), (53, false), (30, true), (48, false)] else
  bif i == 673 then [(210, false), (31, false), (24, true), (26, true), (25, true), (44, false), (61, false), (137, true), (57, false), (46, false)] else
  bif i == 674 then [(18, false), (97, true), (28, false), (31, false), (38, false), (44, false), (57, false), (48, false)] else
  bif i == 675 then [(28, false), (157, true), (20, true), (31, false), (0, false), (69, false), (38, false), (44, false), (61, false), (137, true), (37, false), (42, false), (57, false), (56, false), (46, false), (53, false), (48, false)] else
  bif i == 676 then [(24, true), (26, true), (201, false), (32, true), (0, false), (74, false), (73, false), (62, false), (29, true), (69, false), (27, true), (33, true), (35, true), (38, false), (39, false), (44, false), (49, false), (61, false), (137, true), (37, false), (42, false), (57, false), (56, false), (46, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 677 then [(36, false), (176, true), (31, false), (24, false), (164, false), (0, false), (74, false), (73, false), (62, false), (38, false), (39, false), (44, false), (49, false), (61, false), (137, true), (57, false), (56, false), (46, false), (48, false)] else
  bif i == 678 then [(31, false), (174, false), (24, false), (164, false), (209, false), (32, true), (0, false), (185, false), (74, false), (73, false), (62, false), (69, false), (27, true), (33, true), (35, true), (38, false), (39, false), (44, false), (49, false), (61, false), (137, true), (37, false), (42, false), (57, false), (56, false), (46, false), (64, false), (53, false), (48, false)] else
  bif i == 679 then [(225, true), (31, true), (174, false), (24, false), (164, false), (201, false), (32, true), (0, false), (74, false), (62, false), (29, true), (27, true), (33, true), (35, true), (38, false), (49, false), (137, true), (42, false), (56, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRLRLR (i : Nat) : Clause :=
  bif i == 680 then [(26, true), (201, false), (32, true), (0, false), (74, false), (73, false), (62, false), (29, true), (69, false), (27, true), (33, true), (35, true), (38, false), (39, false), (44, false), (49, false), (61, false), (137, true), (37, false), (42, false), (57, false), (56, false), (46, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 681 then [(26, false), (71, false), (41, false), (137, true), (37, false), (56, false), (59, false), (48, false)] else
  bif i == 682 then [(0, false), (26, true), (74, false), (73, false), (62, false), (29, true), (69, false), (33, true), (35, true), (196, false), (38, false), (39, false), (44, false), (49, false), (61, false), (137, true), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 683 then [(106, false), (10, false), (0, true), (137, true)] else
  bif i == 684 then [(97, true), (12, false), (10, false), (176, true), (75, false), (164, false), (74, false), (73, false), (69, false), (38, false), (39, false), (43, false), (37, false), (53, false), (408, true), (48, false)] else
  bif i == 685 then [(10, false), (176, true), (0, true), (164, false), (74, false), (73, false), (69, false), (38, false), (39, false), (43, false), (137, true), (37, false), (53, false), (408, true), (48, false)] else
  bif i == 686 then [(176, true), (0, true), (164, false), (74, false), (73, false), (69, false), (38, false), (39, false), (43, false), (137, true), (37, false), (53, false), (408, true), (48, false)] else
  bif i == 687 then [(49, false), (61, false), (137, true), (328, false), (30, true), (54, true), (434, true)] else
  []

noncomputable def databaseLRLRLRL (i : Nat) : Clause :=
  bif i.blt 680 then databaseLRLRLRLL i else databaseLRLRLRLR i

noncomputable def databaseLRLRLRRL (i : Nat) : Clause :=
  bif i == 688 then [(61, false), (137, true), (328, false), (30, true), (54, true), (434, true)] else
  bif i == 689 then [(61, true), (47, false), (53, false), (408, true), (60, true)] else
  bif i == 690 then [(58, false), (297, true), (46, false), (47, false), (53, false), (434, true)] else
  bif i == 691 then [(201, true), (125, true), (26, true), (0, true), (25, true), (29, true), (49, false), (35, true), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (63, false), (62, false), (27, true), (68, false), (224, true), (61, false), (37, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (30, true), (48, false)] else
  bif i == 692 then [(125, true), (26, true), (0, true), (25, true), (29, true), (49, false), (35, true), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (63, false), (62, false), (27, true), (68, false), (224, true), (61, false), (37, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (30, true), (48, false)] else
  bif i == 693 then [(116, true), (201, false), (26, true), (25, true), (29, true), (39, false), (180, false), (224, true), (42, false), (47, false), (64, false), (53, false), (30, true)] else
  bif i == 694 then [(15, false), (17, false), (174, false), (28, false), (20, true), (31, false), (175, true), (201, false), (26, true), (185, false), (25, true), (38, false), (39, false), (44, false), (224, true), (57, false), (47, false), (48, false)] else
  bif i == 695 then [(23, true), (15, true), (92, true), (138, true), (202, true), (28, false), (20, true), (31, false), (116, false), (175, true), (125, false), (26, true), (176, true), (25, true), (35, true), (33, true), (38, false), (39, false), (44, false), (73, false), (62, false), (69, false), (37, false), (57, false), (56, false), (47, false), (53, false), (48, false)] else
  []

noncomputable def databaseLRLRLRRR (i : Nat) : Clause :=
  bif i == 696 then [(174, false), (202, true), (28, false), (20, true), (31, false), (116, false), (209, false), (201, false), (125, false), (26, true), (0, true), (176, true), (185, false), (25, true), (35, true), (33, true), (38, false), (39, false), (44, false), (73, false), (62, false), (68, false), (69, false), (224, true), (61, false), (37, false), (57, false), (56, false), (46, false), (47, false), (53, false), (48, false)] else
  bif i == 697 then [(138, true), (17, false), (91, false), (97, false), (174, true), (20, true), (31, false), (125, false), (26, true), (0, true), (25, true), (38, false), (41, false)] else
  bif i == 698 then [(1, false), (17, false), (127, true), (174, true), (20, true), (31, false), (26, true), (25, true), (38, false), (39, false), (41, false), (61, false), (37, false), (46, false), (47, false), (59, false), (48, false)] else
  bif i == 699 then [(17, false), (127, true), (5, true), (87, false), (174, true), (202, true), (20, true), (31, false), (99, true), (26, true), (0, true), (25, true), (49, false), (35, true), (33, true), (38, false), (39, false), (41, false), (62, false), (61, false), (37, false), (46, false), (47, false), (64, false), (59, false), (48, false)] else
  bif i == 700 then [(202, true), (28, false), (20, true), (31, false), (116, false), (209, false), (201, false), (125, false), (26, true), (0, true), (176, true), (185, false), (49, false), (33, true), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (68, false), (69, false), (224, true), (61, false), (37, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (48, false)] else
  bif i == 701 then [(28, false), (20, true), (31, false), (116, false), (201, false), (125, false), (26, true), (0, true), (176, true), (189, false), (185, false), (49, false), (33, true), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (68, false), (69, false), (224, true), (61, false), (37, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (48, false)] else
  bif i == 702 then [(31, false), (116, false), (201, false), (125, false), (26, true), (0, true), (176, true), (185, false), (49, false), (33, true), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (48, false)] else
  bif i == 703 then [(201, false), (125, false), (26, true), (0, true), (176, true), (29, true), (49, false), (33, true), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRLRR (i : Nat) : Clause :=
  bif i.blt 696 then databaseLRLRLRRL i else databaseLRLRLRRR i

noncomputable def databaseLRLRLR (i : Nat) : Clause :=
  bif i.blt 688 then databaseLRLRLRL i else databaseLRLRLRR i

noncomputable def databaseLRLRL (i : Nat) : Clause :=
  bif i.blt 672 then databaseLRLRLL i else databaseLRLRLR i

noncomputable def databaseLRLRRLLL (i : Nat) : Clause :=
  bif i == 704 then [(174, true), (99, true), (139, true), (8, true), (34, false), (36, false), (20, true), (32, false), (26, true), (79, false), (25, true), (49, false), (62, false), (69, false), (37, false), (47, false), (64, false), (53, false)] else
  bif i == 705 then [(5, false), (14, false), (20, true), (32, false), (164, false), (176, true), (39, false), (41, false), (73, false), (69, false), (37, false), (56, false), (53, false)] else
  bif i == 706 then [(14, false), (92, true), (175, true), (87, false), (34, false), (20, true), (32, false), (26, true), (176, true), (25, true), (49, false), (39, false), (41, false), (44, false), (73, false), (69, false), (37, false), (56, false), (64, false), (53, false)] else
  bif i == 707 then [(31, true), (34, false), (36, false), (32, false), (125, false), (26, true), (0, true), (25, true), (200, false), (29, true), (49, false), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (37, false), (56, false), (47, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 708 then [(116, true), (31, false), (153, false), (32, false), (125, false), (164, false), (208, false), (39, false), (62, false), (61, false), (46, false), (47, false), (64, false), (48, false)] else
  bif i == 709 then [(151, false), (175, true), (98, false), (116, false), (31, false), (34, false), (20, true), (32, false), (100, true), (26, true), (0, true), (208, false), (25, true), (38, false), (39, false), (44, false), (62, false), (68, false), (69, false), (61, false), (37, false), (46, false), (47, false), (53, false)] else
  bif i == 710 then [(81, false), (4, true), (5, true), (125, false), (164, false), (208, false), (25, true), (38, false), (43, false), (53, false), (408, true), (48, false)] else
  bif i == 711 then [(174, false), (81, true), (19, false), (223, true), (98, false), (116, false), (31, false), (32, false), (0, true), (185, false), (200, false), (62, false), (27, true), (61, false), (37, false), (46, false), (47, false)] else
  []

noncomputable def databaseLRLRRLLR (i : Nat) : Clause :=
  bif i == 712 then [(98, false), (31, false), (34, false), (36, false), (32, false), (125, false), (26, true), (0, true), (185, false), (25, true), (200, false), (49, false), (38, false), (39, false), (41, false), (43, false), (44, false), (62, false), (27, true), (68, false), (69, false), (61, false), (37, false), (46, false), (47, false), (53, false), (408, true), (48, false)] else
  bif i == 713 then [(23, false), (92, true), (88, true), (81, true), (31, false), (34, false), (36, false), (32, false), (26, true), (0, true), (176, true), (208, false), (49, false), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (68, false), (69, false), (61, false), (37, false), (56, false), (46, false), (47, false), (64, false), (53, false)] else
  bif i == 714 then [(4, false), (159, false), (116, false), (31, false), (153, false), (34, false), (26, true), (185, false), (25, true), (200, false), (49, false), (38, false), (44, false), (27, true), (224, true), (57, false), (64, false), (48, false)] else
  bif i == 715 then [(26, true), (0, true), (29, true), (49, false), (196, false), (38, false), (39, false), (41, false), (43, false), (44, false), (73, false), (63, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 716 then [(23, true), (20, true), (31, false), (164, false), (197, false), (15, true), (176, true), (185, false), (25, true), (33, true), (38, false), (39, false), (44, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (37, false), (57, false), (56, false), (47, false), (53, false), (48, false)] else
  bif i == 717 then [(32, false), (23, false), (31, false), (34, false), (164, false), (209, false), (106, false), (15, true), (26, false), (0, true), (25, true), (49, false), (38, false), (41, false), (44, false), (62, false), (68, false), (61, false), (42, false), (57, false), (46, false), (47, false), (64, false), (53, false)] else
  bif i == 718 then [(31, false), (34, false), (164, false), (106, false), (197, false), (15, true), (26, false), (0, true), (176, true), (185, false), (49, false), (33, true), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (53, false), (48, false)] else
  bif i == 719 then [(31, true), (164, false), (197, false), (11, true), (15, true), (75, false), (29, true), (33, true), (38, false), (74, false), (62, false), (27, true), (69, false), (224, true), (37, false), (56, false), (47, false), (53, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRRLL (i : Nat) : Clause :=
  bif i.blt 712 then databaseLRLRRLLL i else databaseLRLRRLLR i

noncomputable def databaseLRLRRLRL (i : Nat) : Clause :=
  bif i == 720 then [(164, false), (11, true), (36, true), (15, true), (26, false), (0, true), (176, true), (29, true), (49, false), (35, true), (33, true), (38, false), (39, false), (41, false), (44, false), (74, false), (73, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 721 then [(138, true), (97, false), (32, false), (31, false), (15, true), (0, true), (62, false), (61, false), (46, false), (47, false)] else
  bif i == 722 then [(126, true), (31, false), (24, false), (11, true), (38, false)] else
  bif i == 723 then [(173, true), (10, false), (223, true), (36, true), (26, false), (25, true), (29, true), (192, false), (35, true), (41, false), (27, true), (37, false), (42, false), (46, false), (30, true)] else
  bif i == 724 then [(10, false), (223, true), (153, false), (36, true), (26, false), (25, true), (29, true), (192, false), (35, true), (41, false), (27, true), (37, false), (42, false), (46, false), (30, true)] else
  bif i == 725 then [(139, true), (109, false), (97, false), (32, false), (126, false), (31, false), (15, true), (0, true), (62, false), (61, false), (46, false), (47, false)] else
  bif i == 726 then [(97, false), (32, false), (126, false), (31, false), (11, true), (36, true), (15, true), (26, false), (0, true), (25, true), (29, true), (49, false), (192, false), (35, true), (38, false), (41, false), (62, false), (27, true), (68, false), (69, false), (61, false), (37, false), (42, false), (46, false), (47, false), (64, false), (53, false), (30, true)] else
  bif i == 727 then [(32, false), (126, false), (31, false), (11, true), (36, true), (26, false), (0, true), (25, true), (29, true), (49, false), (192, false), (38, false), (41, false), (43, false), (62, false), (27, true), (68, false), (69, false), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRRLRR (i : Nat) : Clause :=
  bif i == 728 then [(8, false), (174, true), (32, true), (153, false), (185, false), (25, true), (35, true), (33, true), (196, false), (38, false), (43, false), (27, true), (68, false), (396, true), (357, true), (224, true), (46, false), (53, false), (408, true), (48, false)] else
  bif i == 729 then [(31, false), (24, false), (11, true), (26, false), (0, true), (29, true), (49, false), (33, true), (196, false), (38, false), (41, false), (43, false), (62, false), (27, true), (68, false), (69, false), (396, true), (357, true), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 730 then [(211, false), (126, false), (75, false), (25, true), (38, false), (68, false), (224, true), (53, false)] else
  bif i == 731 then [(126, false), (31, true), (36, true), (75, false), (25, true), (29, true), (49, false), (35, true), (33, true), (38, false), (44, false), (27, true), (68, false), (69, false), (224, true), (37, false), (56, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 732 then [(0, true), (29, true), (49, false), (196, false), (38, false), (39, false), (71, false), (41, false), (43, false), (44, false), (63, false), (62, false), (27, true), (68, false), (69, false), (396, true), (357, true), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 733 then [(26, false), (202, true), (117, true), (0, false), (35, true), (33, true), (66, false), (37, false), (56, false), (46, false), (64, false), (59, false), (48, false)] else
  bif i == 734 then [(32, true), (190, false), (26, true), (202, true), (138, true), (211, true), (79, false), (126, true), (0, false), (25, true), (29, true), (35, true), (33, true), (196, false), (38, false), (39, false), (44, false), (27, true), (68, false), (224, true), (37, false), (42, false), (57, false), (56, false), (47, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  bif i == 735 then [(32, false), (164, false), (138, true), (75, false), (126, true), (0, false), (176, true), (39, false), (41, false), (44, false), (73, false), (62, false), (68, false), (69, false), (37, false), (56, false), (47, false), (64, false), (53, false), (48, false)] else
  []

noncomputable def databaseLRLRRLR (i : Nat) : Clause :=
  bif i.blt 728 then databaseLRLRRLRL i else databaseLRLRRLRR i

noncomputable def databaseLRLRRL (i : Nat) : Clause :=
  bif i.blt 720 then databaseLRLRRLL i else databaseLRLRRLR i

noncomputable def databaseLRLRRRLL (i : Nat) : Clause :=
  bif i == 736 then [(202, true), (138, true), (211, true), (75, false), (126, true), (0, false), (25, true), (29, true), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (66, false), (68, false), (69, false), (224, true), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  bif i == 737 then [(202, false), (211, true), (126, true), (0, false), (25, true), (29, true), (39, false), (27, true), (224, true), (37, false), (42, false), (56, false), (47, false), (59, false), (30, true), (48, false)] else
  bif i == 738 then [(190, true), (26, true), (126, true), (0, false), (25, true), (29, true), (33, true), (196, false), (39, false), (62, false), (27, true), (224, true), (61, false), (42, false), (56, false), (46, false), (47, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 739 then [(173, false), (75, false), (126, true), (0, false), (29, true), (49, false), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (73, false), (62, false), (27, true), (66, false), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  bif i == 740 then [(173, true), (126, true), (0, false), (25, true), (29, true), (35, true), (33, true), (38, false), (71, false), (41, false), (27, true), (66, false), (69, false), (224, true), (37, false), (56, false), (46, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  bif i == 741 then [(201, false), (31, true), (26, true), (211, true), (126, true), (0, false), (25, true), (29, true), (39, false), (27, true), (224, true), (42, false), (56, false), (47, false), (64, false), (53, false), (30, true)] else
  bif i == 742 then [(31, true), (26, true), (211, true), (126, true), (0, false), (25, true), (29, true), (49, false), (35, true), (33, true), (196, false), (39, false), (62, false), (27, true), (224, true), (42, false), (56, false), (47, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 743 then [(126, true), (0, false), (29, true), (49, false), (33, true), (196, false), (38, false), (39, false), (71, false), (41, false), (44, false), (73, false), (62, false), (27, true), (66, false), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRRRLR (i : Nat) : Clause :=
  bif i == 744 then [(104, true), (17, false), (5, true), (159, false), (155, false), (31, false), (26, true), (126, false), (208, false), (25, true), (38, false)] else
  bif i == 745 then [(169, false), (153, false), (31, false), (126, false), (185, false), (200, false), (38, false), (44, false), (27, true), (224, true), (57, false), (48, false)] else
  bif i == 746 then [(175, false), (108, false), (17, false), (15, false), (116, false), (157, true), (96, false), (20, true), (31, false), (126, false), (0, false), (185, false), (200, false), (38, false), (44, false), (27, true), (224, true), (42, false), (57, false), (56, false), (48, false)] else
  bif i == 747 then [(16, true), (139, true), (5, true), (159, false), (117, true), (20, true), (31, false), (26, true), (126, false), (0, false), (185, false), (25, true), (200, false), (38, false), (41, false), (44, false), (27, true), (224, true), (42, false), (57, false), (56, false), (48, false)] else
  bif i == 748 then [(23, true), (117, true), (31, false), (26, true), (126, false), (0, false), (185, false), (25, true), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (73, false), (27, true), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (64, false), (53, false), (48, false)] else
  bif i == 749 then [(117, true), (31, false), (26, true), (202, true), (126, false), (0, false), (185, false), (49, false), (35, true), (33, true), (196, false), (38, false), (39, false), (41, false), (44, false), (73, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (53, false), (48, false)] else
  bif i == 750 then [(201, false), (210, true), (97, false), (117, false), (173, false), (0, false), (185, false), (27, true), (42, false), (56, false)] else
  bif i == 751 then [(127, true), (36, false), (16, true), (223, true), (117, false), (31, false), (26, true), (0, false), (185, false), (25, true), (200, false), (49, false), (35, true), (38, false), (39, false), (44, false), (63, false), (62, false), (27, true), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (48, false)] else
  []

noncomputable def databaseLRLRRRL (i : Nat) : Clause :=
  bif i.blt 744 then databaseLRLRRRLL i else databaseLRLRRRLR i

noncomputable def databaseLRLRRRRL (i : Nat) : Clause :=
  bif i == 752 then [(97, false), (117, false), (31, false), (26, true), (126, false), (0, false), (185, false), (25, true), (49, false), (35, true), (33, true), (196, false), (38, false), (39, false), (44, false), (63, false), (62, false), (27, true), (68, false), (61, false), (37, false), (42, false), (57, false), (56, false), (46, false), (47, false), (64, false), (59, false), (53, false), (48, false)] else
  bif i == 753 then [(96, true), (20, true), (164, false), (176, true), (38, false), (39, false), (43, false), (73, false), (69, false), (37, false), (53, false), (408, true), (48, false)] else
  bif i == 754 then [(5, false), (157, true), (20, true), (31, false), (44, false), (69, false), (37, false), (57, false), (53, false)] else
  bif i == 755 then [(223, true), (97, true), (20, true), (31, false), (164, false), (185, false), (25, true), (200, false), (38, false), (43, false), (44, false), (27, true), (69, false), (37, false), (53, false), (408, true), (48, false)] else
  bif i == 756 then [(31, false), (26, true), (202, true), (126, false), (0, false), (185, false), (49, false), (196, false), (38, false), (39, false), (41, false), (43, false), (44, false), (73, false), (63, false), (62, false), (27, true), (68, false), (69, false), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (48, false)] else
  bif i == 757 then [(97, false), (20, true), (31, true), (26, true), (126, false), (0, false), (25, true), (29, true), (33, true), (196, false), (27, true), (42, false), (56, false), (64, false), (30, true), (48, false)] else
  bif i == 758 then [(20, true), (31, true), (26, true), (126, false), (0, false), (25, true), (29, true), (33, true), (196, false), (38, false), (39, false), (73, false), (27, true), (68, false), (69, false), (224, true), (37, false), (42, false), (56, false), (64, false), (53, false), (30, true), (48, false)] else
  bif i == 759 then [(26, true), (202, true), (126, false), (0, false), (29, true), (49, false), (196, false), (38, false), (39, false), (41, false), (43, false), (44, false), (74, false), (73, false), (63, false), (62, false), (27, true), (68, false), (69, false), (225, true), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  []

noncomputable def databaseLRLRRRRR (i : Nat) : Clause :=
  bif i == 760 then [(97, false), (31, true), (201, false), (117, false), (126, false), (0, false), (172, false), (29, true), (27, true), (42, false), (56, false), (30, true)] else
  bif i == 761 then [(31, true), (20, true), (32, false), (201, false), (117, false), (15, true), (126, false), (0, false), (25, true), (29, true), (38, false), (41, false), (43, false), (62, false), (27, true), (68, false), (69, false), (224, true), (37, false), (42, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 762 then [(174, true), (23, true), (8, false), (153, false), (34, false), (117, false), (11, true), (26, false), (185, false), (25, true), (192, false), (35, true), (38, false), (27, true), (66, false), (68, false), (42, false), (56, false), (46, false), (53, false), (48, false)] else
  bif i == 763 then [(8, false), (31, false), (20, true), (34, false), (117, false), (11, true), (26, false), (0, false), (185, false), (25, true), (192, false), (35, true), (38, false), (43, false), (44, false), (27, true), (66, false), (68, false), (69, false), (224, true), (37, false), (42, false), (46, false), (53, false), (408, true), (48, false)] else
  bif i == 764 then [(174, false), (96, false), (201, false), (117, false), (0, false), (185, false), (27, true), (224, true), (42, false), (56, false)] else
  bif i == 765 then [(202, true), (0, false), (29, true), (49, false), (196, false), (38, false), (39, false), (71, false), (41, false), (43, false), (44, false), (74, false), (73, false), (63, false), (62, false), (27, true), (66, false), (68, false), (69, false), (225, true), (224, true), (61, false), (37, false), (42, false), (46, false), (47, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 766 then [(223, true), (117, false), (106, false), (36, true), (26, false), (202, false), (0, false), (25, true), (29, true), (192, false), (35, true), (41, false), (27, true), (37, false), (42, false), (56, false), (46, false), (30, true)] else
  bif i == 767 then [(117, false), (11, true), (36, true), (26, false), (174, true), (202, false), (126, false), (0, false), (25, true), (29, true), (192, false), (35, true), (38, false), (39, false), (41, false), (74, false), (73, false), (27, true), (69, false), (37, false), (42, false), (56, false), (46, false), (53, false), (30, true)] else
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
  bif i == 768 then [(5, false), (138, true), (11, true), (174, true), (163, false), (38, false), (39, false), (74, false), (73, false), (69, false), (37, false), (56, false), (53, false)] else
  bif i == 769 then [(138, true), (155, false), (32, true), (16, false), (201, false), (11, true), (174, true), (126, false), (25, true), (29, true), (35, true), (33, true), (38, false), (39, false), (43, false), (180, false), (74, false), (73, false), (69, false), (396, true), (357, true), (224, true), (61, false), (37, false), (46, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 770 then [(26, false), (202, false), (126, false), (0, false), (25, true), (29, true), (35, true), (33, true), (38, false), (39, false), (71, false), (41, false), (43, false), (44, false), (74, false), (73, false), (27, true), (69, false), (396, true), (357, true), (224, true), (61, false), (37, false), (42, false), (46, false), (53, false), (408, true), (30, true), (48, false)] else
  bif i == 771 then [(328, false), (30, true), (54, true), (434, true)] else
  bif i == 772 then [(97, true), (8, true), (156, true), (74, false), (56, false), (38, false), (69, false), (37, false), (53, false)] else
  bif i == 773 then [(5, false), (23, false), (151, true), (174, true), (74, false), (73, false), (164, false), (138, true), (56, false), (163, false), (39, false), (68, false), (38, false), (69, false), (37, false), (53, false)] else
  bif i == 774 then [(21, true), (7, false), (117, true), (156, true), (23, false), (151, true), (74, false), (138, true), (56, false), (38, false)] else
  bif i == 775 then [(174, true), (74, false), (73, false), (25, true), (138, true), (71, false), (66, false), (56, false), (26, true), (41, false), (39, false), (46, false), (68, false), (38, false), (69, false), (44, false), (37, false), (30, true), (54, true), (434, true)] else
  []

noncomputable def databaseLRRLLLLR (i : Nat) : Clause :=
  bif i == 776 then [(15, true), (11, false), (5, true), (21, false), (126, true), (156, true), (8, true), (23, false), (138, true)] else
  bif i == 777 then [(151, true), (15, false), (11, false), (5, true), (8, true), (23, false), (138, true)] else
  bif i == 778 then [(11, false), (5, true), (21, false), (126, true), (156, true), (8, true), (23, false), (74, false), (138, true), (56, false), (38, false)] else
  bif i == 779 then [(21, false), (156, true), (8, true), (23, false), (74, false), (138, true), (56, false), (38, false), (69, false), (37, false), (53, false)] else
  bif i == 780 then [(156, true), (8, true), (23, false), (74, false), (138, true), (56, false), (38, false), (69, false), (37, false), (53, false)] else
  bif i == 781 then [(305, false), (202, true), (32, true), (56, false), (41, false), (46, false), (38, false), (44, false), (53, false), (316, true), (434, true)] else
  bif i == 782 then [(55, false), (73, false), (41, false), (46, false), (68, false), (69, false), (37, false), (53, false), (60, true), (365, true), (48, false)] else
  bif i == 783 then [(151, true), (87, false), (23, false), (210, true), (27, true), (57, false), (59, false), (64, false), (62, false), (49, false), (305, false), (138, true), (56, false), (41, false), (39, false), (46, false), (38, false), (44, false), (37, false), (53, false), (316, true), (30, true), (434, true)] else
  []

noncomputable def databaseLRRLLLL (i : Nat) : Clause :=
  bif i.blt 776 then databaseLRRLLLLL i else databaseLRRLLLLR i

noncomputable def databaseLRRLLLRL (i : Nat) : Clause :=
  bif i == 784 then [(23, false), (5, true), (32, false), (20, true), (31, false), (210, true), (157, true), (125, false), (27, true), (57, false), (59, false), (64, false), (62, false), (49, false), (305, false), (138, true), (56, false), (41, false), (39, false), (46, false), (68, false), (38, false), (44, false), (37, false), (53, false), (316, true), (30, true), (434, true)] else
  bif i == 785 then [(174, false), (27, true), (57, false), (59, false), (64, false), (62, false), (49, false), (305, false), (73, false), (25, true), (138, true), (224, true), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (53, false), (316, true), (30, true), (434, true)] else
  bif i == 786 then [(73, false), (25, true), (138, true), (71, false), (66, false), (224, true), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 787 then [(305, false), (396, false), (56, false), (41, false), (46, false), (316, true), (54, true), (434, true)] else
  bif i == 788 then [(396, false), (56, false), (41, false), (46, false), (68, false), (69, false), (316, true), (54, true), (434, true)] else
  bif i == 789 then [(138, true), (71, false), (66, false), (224, true), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 790 then [(25, false), (211, true), (180, false), (29, true), (49, false), (305, false), (56, false), (41, false), (39, false), (46, false), (38, false), (44, false), (37, false), (53, false), (316, true), (30, true), (434, true)] else
  bif i == 791 then [(223, true), (27, true), (74, false), (57, false), (29, true), (64, false), (49, false), (305, false), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (53, false), (316, true), (30, true), (434, true)] else
  []

noncomputable def databaseLRRLLLRR (i : Nat) : Clause :=
  bif i == 792 then [(66, false), (224, true), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 793 then [(66, true), (56, false), (41, false), (46, false), (68, false), (38, false), (69, false), (37, false), (316, true), (54, true), (434, true)] else
  bif i == 794 then [(32, false), (64, false), (62, false), (47, false), (137, true), (48, false)] else
  bif i == 795 then [(25, true), (56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 796 then [(56, false), (26, true), (46, false), (68, false), (38, false), (69, false), (44, false), (42, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 797 then [(73, false), (137, true), (64, false), (47, false), (56, true), (41, false), (39, false), (46, false), (68, false), (38, false), (69, false), (44, false), (37, false), (30, true), (54, true), (434, true)] else
  bif i == 798 then [(390, false), (343, false), (341, false), (41, false), (316, true), (54, true), (434, true)] else
  bif i == 799 then [(68, false), (137, true), (64, false), (47, false), (56, true), (38, false), (41, false), (39, false), (46, false), (69, false), (44, false), (37, false), (30, true), (54, true), (434, true)] else
  []

noncomputable def databaseLRRLLLR (i : Nat) : Clause :=
  bif i.blt 792 then databaseLRRLLLRL i else databaseLRRLLLRR i

noncomputable def databaseLRRLLL (i : Nat) : Clause :=
  bif i.blt 784 then databaseLRRLLLL i else databaseLRRLLLR i

noncomputable def databaseLRRLLRLL (i : Nat) : Clause :=
  bif i == 800 then [(396, false), (58, true), (56, true), (54, true), (434, true)] else
  bif i == 801 then [(47, false), (386, false), (316, true), (56, true), (46, false), (54, true), (434, true)] else
  bif i == 802 then [(47, true), (316, true), (56, true), (54, true), (434, true)] else
  bif i == 803 then [(68, true), (56, true), (46, false), (54, true), (434, true)] else
  bif i == 804 then [(57, true), (53, false), (47, false), (56, true), (46, false), (54, true), (434, true)] else
  bif i == 805 then [(347, false), (73, false), (37, false), (46, false), (54, true), (434, true)] else
  bif i == 806 then [(357, true), (53, false), (47, false), (56, true), (46, false), (54, true), (434, true)] else
  bif i == 807 then [(53, false), (47, false), (56, true), (46, false), (54, true), (434, true)] else
  []

noncomputable def databaseLRRLLRLR (i : Nat) : Clause :=
  bif i == 808 then [(47, false), (56, true), (46, false), (54, true), (434, true)] else
  bif i == 809 then [(56, true), (46, false), (54, true), (434, true)] else
  bif i == 810 then [(47, true), (46, false), (54, true), (434, true)] else
  bif i == 811 then [(51, true), (341, false), (316, true), (46, false), (54, true), (434, true)] else
  bif i == 812 then [(296, true), (51, false), (346, false), (53, false), (46, false), (54, true), (434, true)] else
  bif i == 813 then [(341, false), (316, true), (58, true), (46, false), (54, true), (434, true)] else
  bif i == 814 then [(296, false), (51, false), (316, true), (58, true), (46, false), (54, true), (434, true)] else
  bif i == 815 then [(31, true), (32, false), (25, true), (224, true), (64, false), (62, false), (26, false), (29, true), (27, true), (68, false), (69, false), (30, true), (66, false), (200, false), (192, false), (39, false), (59, false), (44, false), (49, false), (41, false), (38, false), (51, false), (53, false), (37, false), (42, false), (47, false), (46, false), (48, false)] else
  []

noncomputable def databaseLRRLLRL (i : Nat) : Clause :=
  bif i.blt 808 then databaseLRRLLRLL i else databaseLRRLLRLR i

noncomputable def databaseLRRLLRRL (i : Nat) : Clause :=
  bif i == 816 then [(164, false), (8, true), (210, false), (31, false), (20, true), (25, true), (176, true), (224, true), (62, false), (11, true), (15, true), (185, false), (27, true), (68, false), (69, false), (73, false), (74, false), (197, false), (33, true), (39, false), (44, false), (38, false), (57, false), (53, false), (37, false), (47, false), (56, false), (48, false)] else
  bif i == 817 then [(8, true), (210, false), (31, false), (32, false), (25, true), (176, true), (224, true), (62, false), (11, true), (15, true), (26, false), (29, true), (27, true), (68, false), (69, false), (30, true), (73, false), (74, false), (33, true), (39, false), (36, true), (44, false), (41, false), (38, false), (57, false), (53, false), (37, false), (42, false), (47, false), (56, false), (46, false), (48, false)] else
  bif i == 818 then [(202, false), (31, false), (32, false), (25, true), (176, true), (224, true), (62, false), (11, true), (15, true), (26, false), (29, true), (27, true), (68, false), (69, false), (30, true), (73, false), (74, false), (33, true), (39, false), (36, true), (44, false), (41, false), (38, false), (57, false), (53, false), (37, false), (42, false), (47, false), (56, false), (46, false), (48, false)] else
  bif i == 819 then [(190, false), (91, false), (174, true), (31, false), (32, false), (25, true), (176, true), (224, true), (64, false), (62, false), (11, true), (26, false), (29, true), (27, true), (68, false), (69, false), (66, false), (73, false), (74, false), (33, true), (39, false), (59, false), (36, true), (44, false), (41, false), (38, false), (57, false), (53, false), (37, false), (42, false), (47, false), (56, false), (46, false), (48, false)] else
  bif i == 820 then [(23, true), (28, false), (174, true), (34, false), (31, false), (20, true), (25, true), (176, true), (224, true), (64, false), (62, false), (11, true), (15, true), (185, false), (27, true), (68, false), (69, false), (73, false), (197, false), (33, true), (39, false), (44, false), (49, false), (38, false), (57, false), (53, false), (37, false), (47, false), (56, false), (46, false), (48, false)] else
  bif i == 821 then [(0, false), (121, true), (34, false), (32, false), (64, false), (15, true), (68, false), (51, false), (48, false)] else
  bif i == 822 then [(117, false), (24, false), (79, false), (109, false), (87, false), (5, true), (34, false), (140, true), (44, false)] else
  bif i == 823 then [(24, false), (75, false), (109, false), (87, false), (91, false), (5, true), (34, false), (32, false), (140, true), (62, false), (15, true), (44, false), (47, false)] else
  []

noncomputable def databaseLRRLLRRR (i : Nat) : Clause :=
  bif i == 824 then [(174, true), (32, false), (25, true), (176, true), (224, true), (64, false), (62, false), (11, true), (26, false), (27, true), (68, false), (69, false), (66, false), (73, false), (74, false), (33, true), (59, false), (305, false), (44, false), (49, false), (41, false), (51, false), (57, false), (53, false), (316, true), (47, false), (56, false), (46, false), (434, true)] else
  bif i == 825 then [(109, false), (75, false), (138, true), (32, false), (62, false), (15, true), (47, false)] else
  bif i == 826 then [(32, false), (25, true), (176, true), (224, true), (64, false), (62, false), (11, true), (26, false), (27, true), (68, false), (69, false), (66, false), (73, false), (74, false), (33, true), (59, false), (305, false), (44, false), (49, false), (41, false), (51, false), (57, false), (53, false), (316, true), (47, false), (56, false), (46, false), (434, true)] else
  bif i == 827 then [(109, true), (5, true), (153, false), (174, true), (31, false), (25, true), (11, true), (15, true), (26, false), (29, true), (27, true), (30, true), (192, false), (36, true), (35, true), (41, false), (38, false), (37, false), (42, false), (46, false)] else
  bif i == 828 then [(97, false), (109, false), (5, true), (210, false), (32, true), (25, true), (189, false), (63, false), (15, true), (68, false), (33, true), (36, true), (35, true), (44, false), (38, false), (51, false), (53, false), (48, false)] else
  bif i == 829 then [(25, true), (176, true), (224, true), (63, false), (64, false), (62, false), (11, true), (26, false), (27, true), (68, false), (69, false), (66, false), (73, false), (74, false), (33, true), (59, false), (305, false), (44, false), (49, false), (41, false), (51, false), (57, false), (53, false), (316, true), (47, false), (56, false), (46, false), (434, true)] else
  bif i == 830 then [(51, false), (316, true), (58, true), (46, false), (54, true), (434, true)] else
  bif i == 831 then [(316, true), (58, true), (46, false), (54, true), (434, true)] else
  []

noncomputable def databaseLRRLLRR (i : Nat) : Clause :=
  bif i.blt 824 then databaseLRRLLRRL i else databaseLRRLLRRR i

noncomputable def databaseLRRLLR (i : Nat) : Clause :=
  bif i.blt 816 then databaseLRRLLRL i else databaseLRRLLRR i

noncomputable def databaseLRRLL (i : Nat) : Clause :=
  bif i.blt 800 then databaseLRRLLL i else databaseLRRLLR i

noncomputable def databaseLRRLRLLL (i : Nat) : Clause :=
  bif i == 832 then [(58, true), (46, false), (54, true), (434, true)] else
  bif i == 833 then [(44, true), (46, false), (54, true), (434, true)] else
  bif i == 834 then [(30, false), (46, false), (54, true), (434, true)] else
  bif i == 835 then [(46, false), (54, true), (434, true)] else
  bif i == 836 then [(53, true), (54, true), (434, true)] else
  bif i == 837 then [(54, true), (434, true)] else
  bif i == 838 then [(60, true), (55, false), (409, true), (49, false), (47, false), (341, false), (53, false), (434, true)] else
  bif i == 839 then [(56, false), (40, false), (59, false), (60, false), (409, true), (49, false), (47, false), (341, false), (54, false)] else
  []

noncomputable def databaseLRRLRLLR (i : Nat) : Clause :=
  bif i == 840 then [(59, false), (304, true), (409, true), (49, false), (47, false), (341, false), (53, false), (434, true)] else
  bif i == 841 then [(297, true), (50, true), (53, false), (280, false), (46, true), (434, true)] else
  bif i == 842 then [(297, false), (316, true), (341, false), (53, false), (280, false), (434, true)] else
  bif i == 843 then [(51, false), (58, false), (53, false), (434, true)] else
  bif i == 844 then [(346, false), (63, true), (409, true), (341, false), (53, false), (54, false)] else
  bif i == 845 then [(43, false), (409, true), (53, false), (280, false), (46, true), (434, true)] else
  bif i == 846 then [(263, true), (304, true), (49, false), (292, true), (56, false), (44, false), (409, true), (50, false), (341, false), (54, false)] else
  bif i == 847 then [(409, true), (53, false), (280, false), (46, true), (434, true)] else
  []

noncomputable def databaseLRRLRLL (i : Nat) : Clause :=
  bif i.blt 840 then databaseLRRLRLLL i else databaseLRRLRLLR i

noncomputable def databaseLRRLRLRL (i : Nat) : Clause :=
  bif i == 848 then [(58, false), (346, false), (60, true), (40, false), (49, false), (56, true), (410, true), (47, false), (37, false), (42, false), (45, false), (50, false), (53, false), (54, false)] else
  bif i == 849 then [(43, true), (304, true), (315, true), (50, false), (53, false), (280, false), (288, false), (434, true)] else
  bif i == 850 then [(271, false), (267, false), (47, false), (365, true), (292, true), (43, false), (55, false), (341, false), (53, false), (434, true)] else
  bif i == 851 then [(58, false), (44, false), (365, true), (49, false), (43, false), (55, false), (50, false), (341, false), (53, false), (434, true)] else
  bif i == 852 then [(357, false), (45, false), (57, false), (58, true), (410, true), (49, false), (43, false), (55, false), (50, false), (341, false), (53, false), (434, true)] else
  bif i == 853 then [(45, false), (358, true), (396, true), (57, false), (58, true), (410, true), (292, true), (43, false), (55, false), (50, false), (341, false), (53, false), (434, true)] else
  bif i == 854 then [(44, false), (47, false), (410, true), (292, true), (43, false), (55, false), (50, false), (341, false), (53, false), (434, true)] else
  bif i == 855 then [(47, false), (410, true), (292, true), (43, false), (55, false), (50, false), (341, false), (53, false), (434, true)] else
  []

noncomputable def databaseLRRLRLRR (i : Nat) : Clause :=
  bif i == 856 then [(57, true), (410, true), (341, false), (54, false), (53, false), (50, false), (349, false), (58, true)] else
  bif i == 857 then [(292, true), (53, false), (280, false), (46, true), (434, true)] else
  bif i == 858 then [(53, false), (280, false), (46, true), (434, true)] else
  bif i == 859 then [(292, false), (43, false), (57, false), (50, false), (55, false), (316, true), (304, false), (46, true), (434, true)] else
  bif i == 860 then [(45, true), (47, false), (49, false), (43, false), (50, false), (55, false), (341, false), (409, true), (434, true)] else
  bif i == 861 then [(40, false), (45, false), (47, false), (49, false), (43, false), (375, true), (50, false), (55, false), (341, false), (409, true), (54, false)] else
  bif i == 862 then [(40, true), (292, true), (43, false), (57, false), (55, false), (341, false), (409, true), (434, true)] else
  bif i == 863 then [(47, false), (40, false), (49, false), (43, false), (375, true), (50, false), (55, false), (341, false), (409, true), (434, true)] else
  []

noncomputable def databaseLRRLRLR (i : Nat) : Clause :=
  bif i.blt 856 then databaseLRRLRLRL i else databaseLRRLRLRR i

noncomputable def databaseLRRLRL (i : Nat) : Clause :=
  bif i.blt 848 then databaseLRRLRLL i else databaseLRRLRLR i

noncomputable def databaseLRRLRRLL (i : Nat) : Clause :=
  bif i == 864 then [(43, false), (57, false), (50, false), (341, false), (280, false), (46, true), (434, true)] else
  bif i == 865 then [(57, false), (50, false), (341, false), (280, false), (46, true), (434, true)] else
  bif i == 866 then [(43, true), (50, false), (341, false), (280, false), (46, true), (434, true)] else
  bif i == 867 then [(37, true), (59, false), (49, false), (434, true)] else
  bif i == 868 then [(292, true), (43, false), (56, false), (50, false), (55, false), (341, false), (409, true), (434, true)] else
  bif i == 869 then [(50, false), (341, false), (280, false), (46, true), (434, true)] else
  bif i == 870 then [(341, false), (280, false), (46, true), (434, true)] else
  bif i == 871 then [(55, false), (292, false), (280, false), (46, true), (434, true)] else
  []

noncomputable def databaseLRRLRRLR (i : Nat) : Clause :=
  bif i == 872 then [(49, false), (408, true), (44, false), (60, true), (51, false), (56, false), (54, false)] else
  bif i == 873 then [(292, false), (280, false), (46, true), (434, true)] else
  bif i == 874 then [(280, false), (46, true), (434, true)] else
  bif i == 875 then [(55, true), (305, true), (316, true), (56, false), (51, true), (280, true), (52, true)] else
  bif i == 876 then [(60, true), (49, false), (56, false), (50, false), (46, true), (434, true)] else
  bif i == 877 then [(316, true), (55, true), (56, false), (51, true), (280, true), (46, true), (52, true)] else
  bif i == 878 then [(49, false), (56, false), (50, false), (46, true), (434, true)] else
  bif i == 879 then [(55, true), (305, true), (56, false), (46, true), (434, true)] else
  []

noncomputable def databaseLRRLRRL (i : Nat) : Clause :=
  bif i.blt 872 then databaseLRRLRRLL i else databaseLRRLRRLR i

noncomputable def databaseLRRLRRRL (i : Nat) : Clause :=
  bif i == 880 then [(409, true), (349, false), (62, true), (341, false), (54, false)] else
  bif i == 881 then [(56, false), (50, false), (46, true), (434, true)] else
  bif i == 882 then [(296, false), (55, false), (62, true), (60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 883 then [(55, false), (62, true), (60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 884 then [(62, true), (60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 885 then [(55, true), (60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 886 then [(410, true), (347, false), (53, false), (55, false), (60, true), (50, false), (46, true), (434, true)] else
  bif i == 887 then [(30, true), (70, false), (374, true), (386, true), (69, false), (57, false), (353, true), (292, true), (47, false), (33, true), (53, false), (55, false), (62, false), (50, false), (280, true), (54, false)] else
  []

noncomputable def databaseLRRLRRRR (i : Nat) : Clause :=
  bif i == 888 then [(189, false), (210, false), (16, true), (211, true), (29, false), (30, false), (70, false), (68, false), (67, false), (73, false), (74, false), (69, false), (63, false), (64, false), (57, false), (34, true), (292, true), (47, false), (33, true), (53, false), (35, true), (55, false), (62, false), (50, false), (263, true), (434, true)] else
  bif i == 889 then [(174, true), (28, false), (210, false), (16, true), (29, false), (21, true), (30, false), (26, true), (70, false), (68, false), (67, false), (73, false), (69, false), (63, false), (292, true), (53, false), (55, false), (50, false), (263, true), (434, true)] else
  bif i == 890 then [(210, false), (16, true), (211, true), (29, false), (30, false), (70, false), (68, false), (67, false), (73, false), (74, false), (69, false), (63, false), (64, false), (57, false), (184, false), (34, true), (292, true), (47, false), (33, true), (53, false), (35, true), (55, false), (62, false), (50, false), (263, true), (434, true)] else
  bif i == 891 then [(10, false), (174, false), (224, true), (16, true), (29, false), (21, true), (30, false), (209, false), (26, true), (70, false), (68, false), (74, false), (69, false), (57, false), (49, false), (53, false), (55, false), (50, false), (263, true), (54, false)] else
  bif i == 892 then [(174, false), (224, true), (32, false), (29, false), (21, true), (30, false), (209, false), (70, false), (68, false), (67, false), (74, false), (69, false), (63, false), (57, false), (49, false), (47, false), (53, false), (55, false), (62, false), (50, false), (280, true), (54, false)] else
  bif i == 893 then [(97, true), (174, true), (28, false), (30, false), (163, false), (68, false), (73, false), (74, false), (57, false), (53, false), (55, false), (263, true), (48, false)] else
  bif i == 894 then [(10, true), (97, false), (106, false), (9, true), (32, false), (16, true), (29, false), (21, true), (140, true), (209, false), (68, false), (74, false), (57, false), (47, false), (53, false), (62, false), (280, true)] else
  bif i == 895 then [(29, false), (30, false), (70, false), (68, false), (67, false), (73, false), (74, false), (69, false), (63, false), (64, false), (57, false), (292, true), (47, false), (53, false), (55, false), (62, false), (50, false), (280, true), (434, true)] else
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
  bif i == 896 then [(174, true), (185, false), (30, false), (65, false), (70, false), (68, false), (67, false), (73, false), (74, false), (63, false), (64, false), (57, false), (34, true), (292, true), (47, false), (53, false), (55, false), (62, false), (50, false), (280, true), (48, false)] else
  bif i == 897 then [(59, true), (53, false), (55, false), (62, false), (60, true), (50, false), (46, true), (434, true)] else
  bif i == 898 then [(53, false), (60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 899 then [(174, false), (33, true), (225, true), (189, false), (64, false), (34, true), (47, false), (35, true), (62, false), (36, true), (48, false)] else
  bif i == 900 then [(97, false), (9, true), (139, true), (210, false), (29, false), (16, true), (21, true), (74, false), (70, false), (58, false), (49, false), (55, false), (280, true)] else
  bif i == 901 then [(173, true), (88, true), (80, true), (104, false), (174, true), (210, false), (116, false), (29, false), (21, true), (26, true), (73, false), (74, false), (70, false), (69, false), (63, false), (57, false), (49, false), (47, false), (55, false), (50, false), (263, true), (54, false)] else
  bif i == 902 then [(32, false), (138, true), (97, true), (126, false), (174, true), (210, false), (16, true), (21, true), (30, false), (73, false), (74, false), (70, false), (63, false), (57, false), (58, false), (49, false), (47, false), (55, false), (62, false), (50, false), (280, true)] else
  bif i == 903 then [(33, true), (29, false), (16, true), (30, false), (189, false), (73, false), (74, false), (70, false), (69, false), (63, false), (64, false), (57, false), (58, false), (292, true), (47, false), (55, false), (62, false), (50, false), (280, true), (434, true)] else
  []

noncomputable def databaseLRRRLLLR (i : Nat) : Clause :=
  bif i == 904 then [(6, false), (168, true), (163, false), (74, false), (70, false), (57, false), (263, true), (54, false)] else
  bif i == 905 then [(23, true), (9, true), (174, true), (33, false), (16, true), (21, true), (209, false), (163, false), (70, false), (63, false), (65, false), (49, false), (55, false), (280, true), (48, false)] else
  bif i == 906 then [(128, true), (10, true), (7, false), (81, true), (11, true), (22, false), (9, true), (174, true), (33, false), (29, false), (153, false), (16, true), (163, false), (63, false), (57, false), (43, false), (48, false)] else
  bif i == 907 then [(97, true), (22, false), (6, true), (9, true), (174, true), (33, false), (29, false), (16, true), (30, false), (209, false), (26, true), (70, false), (63, false), (65, false), (57, false), (49, false), (55, false), (280, true), (48, false)] else
  bif i == 908 then [(222, true), (121, true), (128, true), (22, false), (9, true), (33, false), (16, true), (21, true), (189, false), (163, false), (70, false), (63, false), (65, false), (34, true), (49, false), (35, true), (55, false), (280, true), (48, false)] else
  bif i == 909 then [(22, false), (6, true), (104, false), (9, true), (174, true), (33, false), (29, false), (16, true), (30, false), (189, false), (26, true), (73, false), (70, false), (63, false), (65, false), (57, false), (34, true), (49, false), (35, true), (55, false), (280, true), (48, false)] else
  bif i == 910 then [(174, true), (33, false), (29, false), (16, true), (30, false), (189, false), (26, true), (73, false), (74, false), (70, false), (69, false), (63, false), (65, false), (57, false), (292, true), (35, true), (55, false), (280, true), (434, true)] else
  bif i == 911 then [(10, true), (9, true), (167, false), (138, true), (153, false), (16, true), (30, false), (209, false), (73, false), (55, false), (280, true), (54, false)] else
  []

noncomputable def databaseLRRRLLL (i : Nat) : Clause :=
  bif i.blt 904 then databaseLRRRLLLL i else databaseLRRRLLLR i

noncomputable def databaseLRRRLLRL (i : Nat) : Clause :=
  bif i == 912 then [(9, true), (159, false), (138, true), (33, false), (176, true), (16, true), (21, true), (30, false), (209, false), (26, true), (73, false), (70, false), (63, false), (55, false), (50, false), (280, true), (54, false)] else
  bif i == 913 then [(159, false), (138, true), (33, false), (176, true), (29, false), (16, true), (21, true), (30, false), (209, false), (26, true), (73, false), (70, false), (69, false), (63, false), (65, false), (292, true), (55, false), (50, false), (280, true), (54, false)] else
  bif i == 914 then [(9, false), (32, false), (175, true), (11, true), (138, true), (33, false), (29, false), (153, false), (16, true), (209, false), (26, true), (70, false), (69, false), (63, false), (65, false), (49, false), (47, false), (55, false), (62, false), (261, true), (434, true)] else
  bif i == 915 then [(30, false), (28, true), (27, true), (73, false), (74, false), (72, false), (70, false), (69, false), (63, false), (64, false), (65, false), (57, false), (58, false), (292, true), (47, false), (55, false), (62, false), (50, false), (280, true), (434, true)] else
  bif i == 916 then [(22, false), (138, true), (88, true), (80, true), (9, true), (16, true), (29, false), (21, true), (190, false), (73, false), (74, false), (70, false), (69, false), (63, false), (65, false), (57, false), (34, true), (49, false), (47, false), (35, true), (55, false), (62, false), (50, false), (263, true), (54, false)] else
  bif i == 917 then [(138, true), (88, true), (80, true), (9, true), (16, true), (29, false), (21, true), (190, false), (73, false), (74, false), (70, false), (69, false), (63, false), (64, false), (65, false), (57, false), (34, true), (49, false), (47, false), (35, true), (55, false), (62, false), (50, false), (263, true), (434, true)] else
  bif i == 918 then [(9, true), (16, true), (29, false), (21, true), (190, false), (209, false), (73, false), (74, false), (70, false), (69, false), (63, false), (64, false), (65, false), (57, false), (58, false), (49, false), (47, false), (55, false), (62, false), (50, false), (280, true), (434, true)] else
  bif i == 919 then [(21, true), (27, true), (68, false), (73, false), (74, false), (72, false), (70, false), (69, false), (63, false), (64, false), (65, false), (57, false), (58, false), (292, true), (47, false), (55, false), (62, false), (50, false), (280, true), (434, true)] else
  []

noncomputable def databaseLRRRLLRR (i : Nat) : Clause :=
  bif i == 920 then [(60, true), (316, true), (50, false), (46, true), (434, true)] else
  bif i == 921 then [(28, true), (212, true), (32, true), (21, false), (163, false), (27, true), (30, true), (68, false), (63, false), (62, false), (73, false), (74, false), (69, false), (34, true), (49, false), (57, false), (47, false), (33, true), (53, false), (60, false), (280, true)] else
  bif i == 922 then [(21, false), (27, true), (30, true), (68, false), (63, false), (62, false), (73, false), (74, false), (65, false), (69, false), (49, false), (57, false), (47, false), (33, true), (53, false), (60, false), (50, false), (280, true), (54, false)] else
  bif i == 923 then [(211, false), (97, false), (11, true), (21, true), (26, true), (69, false), (39, false), (54, false)] else
  bif i == 924 then [(9, true), (16, true), (88, false), (106, false), (210, false), (21, true), (26, true)] else
  bif i == 925 then [(9, false), (174, true), (190, true), (153, false), (180, false), (30, true), (26, true), (69, false), (49, false), (280, true), (54, false)] else
  bif i == 926 then [(35, true), (190, true), (189, false), (28, false), (21, true), (30, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (69, false), (64, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 927 then [(210, false), (88, false), (104, false), (35, false), (155, false), (26, true), (67, false), (63, false), (65, false), (53, false), (50, false), (263, true)] else
  []

noncomputable def databaseLRRRLLR (i : Nat) : Clause :=
  bif i.blt 920 then databaseLRRRLLRL i else databaseLRRRLLRR i

noncomputable def databaseLRRRLL (i : Nat) : Clause :=
  bif i.blt 912 then databaseLRRRLLL i else databaseLRRRLLR i

noncomputable def databaseLRRRLRLL (i : Nat) : Clause :=
  bif i == 928 then [(88, false), (104, false), (16, false), (35, false), (189, false), (21, true), (26, true), (67, false), (63, false), (65, false), (64, false), (197, false), (33, true), (53, false), (50, false), (263, true), (48, false)] else
  bif i == 929 then [(32, false), (23, true), (16, false), (209, false), (28, false), (153, false), (26, true), (62, false), (64, false), (47, false), (40, false), (48, false)] else
  bif i == 930 then [(104, false), (16, false), (29, false), (35, false), (189, false), (28, false), (21, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (64, false), (197, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 931 then [(23, true), (156, false), (164, false), (16, false), (189, false), (28, false), (21, true), (26, true), (62, false), (64, false), (197, false), (47, false), (33, true), (40, false), (48, false)] else
  bif i == 932 then [(210, false), (225, true), (6, true), (156, false), (164, false), (16, false), (21, true), (26, true), (67, false), (53, false), (39, false)] else
  bif i == 933 then [(16, false), (29, false), (35, false), (189, false), (28, false), (21, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (69, false), (64, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 934 then [(23, false), (98, true), (167, false), (16, true), (35, false), (189, false), (21, true), (68, false), (62, false), (74, false), (65, false), (197, false), (57, false), (47, false), (33, true), (53, false), (50, false), (263, true)] else
  bif i == 935 then [(164, false), (175, true), (32, false), (16, true), (29, false), (35, false), (189, false), (21, true), (68, false), (67, false), (63, false), (62, false), (74, false), (65, false), (197, false), (49, false), (57, false), (47, false), (33, true), (53, false), (50, false), (263, true)] else
  []

noncomputable def databaseLRRRLRLR (i : Nat) : Clause :=
  bif i == 936 then [(156, true), (98, true), (175, true), (16, true), (29, false), (35, false), (190, true), (209, false), (185, false), (28, false), (21, true), (163, false), (70, false), (74, false), (65, false), (49, false), (57, false), (47, false), (50, false), (263, true), (434, true)] else
  bif i == 937 then [(23, true), (24, false), (25, false), (175, true), (16, true), (29, false), (35, false), (190, true), (209, false), (185, false), (28, false), (21, true), (163, false), (70, false), (63, false), (74, false), (65, false), (69, false), (49, false), (57, false), (47, false), (50, false), (280, true), (434, true)] else
  bif i == 938 then [(139, true), (88, false), (109, false), (126, false), (25, false), (16, true), (35, false), (45, false)] else
  bif i == 939 then [(32, false), (29, false), (35, false), (190, true), (185, false), (28, false), (21, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (69, false), (64, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 940 then [(98, false), (210, false), (16, true), (190, true), (153, false), (180, false), (30, true), (26, true), (69, false), (49, false), (280, true), (54, false)] else
  bif i == 941 then [(190, true), (185, false), (28, false), (21, true), (30, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (69, false), (64, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 942 then [(174, true), (16, true), (190, false), (28, false), (21, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (69, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 943 then [(174, false), (190, false), (21, true), (163, false), (62, false), (64, false), (197, false), (47, false), (33, true), (48, false)] else
  []

noncomputable def databaseLRRRLRL (i : Nat) : Clause :=
  bif i.blt 936 then databaseLRRRLRLL i else databaseLRRRLRLR i

noncomputable def databaseLRRRLRRL (i : Nat) : Clause :=
  bif i == 944 then [(185, false), (28, false), (21, true), (30, true), (68, false), (67, false), (70, false), (63, false), (62, false), (74, false), (65, false), (69, false), (64, false), (49, false), (57, false), (47, false), (53, false), (50, false), (280, true), (434, true)] else
  bif i == 945 then [(31, false), (21, true), (188, false), (26, true), (70, false), (62, false), (64, false), (34, true), (49, false), (57, false), (47, false), (53, false), (280, true), (48, false)] else
  bif i == 946 then [(211, false), (6, true), (11, true), (168, true), (21, true), (26, true), (68, false), (74, false), (69, false), (57, false), (53, false), (263, true), (54, false)] else
  bif i == 947 then [(316, true), (50, false), (46, true), (434, true)] else
  bif i == 948 then [(138, true), (11, true), (104, false), (29, false), (32, false), (35, false), (87, false), (210, false), (157, true), (64, false), (65, false), (47, false), (21, true), (62, false), (58, false), (50, false), (45, false), (48, false)] else
  bif i == 949 then [(11, true), (104, false), (29, false), (32, false), (35, false), (6, true), (210, false), (157, true), (64, false), (65, false), (47, false), (26, true), (21, true), (62, false), (58, false), (50, false), (45, false), (48, false)] else
  bif i == 950 then [(11, false), (32, false), (168, true), (174, true), (63, false), (26, true), (50, false), (263, true)] else
  bif i == 951 then [(29, false), (11, true), (32, false), (35, false), (6, true), (210, false), (174, true), (69, false), (64, false), (65, false), (49, false), (47, false), (26, true), (21, true), (62, false), (58, false), (50, false), (280, true), (434, true)] else
  []

noncomputable def databaseLRRRLRRR (i : Nat) : Clause :=
  bif i == 952 then [(202, true), (6, true), (33, true), (30, true), (31, true), (27, true), (69, false), (63, false), (64, false), (65, false), (49, false), (28, true), (47, false), (26, true), (21, true), (62, false), (58, false), (50, false), (280, true), (434, true)] else
  bif i == 953 then [(11, true), (9, true), (211, false), (87, false), (69, false), (26, true), (21, true), (39, false), (54, false)] else
  bif i == 954 then [(33, true), (30, true), (31, true), (27, true), (70, false), (69, false), (63, false), (64, false), (65, false), (49, false), (28, true), (47, false), (74, false), (21, true), (57, false), (62, false), (58, false), (50, false), (280, true), (434, true)] else
  bif i == 955 then [(202, false), (30, true), (31, true), (27, true), (70, false), (69, false), (63, false), (49, false), (28, true), (47, false), (26, true), (74, false), (21, true), (57, false), (50, false), (263, true), (54, false)] else
  bif i == 956 then [(11, false), (174, true), (202, true), (30, true), (31, true), (27, true), (63, false), (65, false), (34, true), (292, true), (28, true), (47, false), (26, true), (21, true), (50, false), (280, true)] else
  bif i == 957 then [(192, false), (20, false), (173, false), (126, false), (87, false), (202, true), (190, false), (65, false), (34, true), (50, false), (36, true)] else
  bif i == 958 then [(138, true), (156, true), (25, false), (32, false), (104, false), (11, true), (87, false), (33, false), (63, false), (64, false), (292, true), (37, false), (48, false)] else
  bif i == 959 then [(24, true), (32, false), (20, false), (173, false), (104, false), (11, true), (6, true), (174, true), (33, false), (190, false), (63, false), (64, false), (65, false), (34, true), (292, true), (47, false), (26, true), (153, false), (62, false), (50, false), (280, true), (48, false)] else
  []

noncomputable def databaseLRRRLRR (i : Nat) : Clause :=
  bif i.blt 952 then databaseLRRRLRRL i else databaseLRRRLRRR i

noncomputable def databaseLRRRLR (i : Nat) : Clause :=
  bif i.blt 944 then databaseLRRRLRL i else databaseLRRRLRR i

noncomputable def databaseLRRRL (i : Nat) : Clause :=
  bif i.blt 928 then databaseLRRRLL i else databaseLRRRLR i

noncomputable def databaseLRRRRLLL (i : Nat) : Clause :=
  bif i == 960 then [(5, true), (32, false), (139, true), (104, false), (11, true), (87, false), (33, false), (65, false), (49, false), (47, false), (62, false)] else
  bif i == 961 then [(20, false), (173, false), (104, false), (11, true), (6, true), (174, true), (202, true), (33, false), (190, false), (63, false), (64, false), (65, false), (34, true), (292, true), (47, false), (26, true), (153, false), (62, false), (50, false), (280, true), (48, false)] else
  bif i == 962 then [(32, false), (22, false), (24, false), (25, false), (3, true), (121, true), (139, true), (104, false), (11, true), (33, false), (65, false), (49, false), (280, true), (48, false)] else
  bif i == 963 then [(138, true), (35, false), (33, false), (104, false), (157, true), (11, true), (65, false), (25, false), (292, true), (21, true), (63, false), (37, false), (45, false)] else
  bif i == 964 then [(173, false), (104, false), (11, true), (6, true), (174, true), (202, true), (33, false), (190, false), (63, false), (64, false), (65, false), (34, true), (292, true), (47, false), (26, true), (21, true), (62, false), (50, false), (280, true), (48, false)] else
  bif i == 965 then [(5, true), (223, true), (16, true), (22, false), (3, true), (25, false), (104, false), (11, true), (87, false), (33, false), (140, true), (190, false), (63, false), (65, false), (197, false), (49, false), (163, false), (280, true), (48, false)] else
  bif i == 966 then [(104, false), (11, true), (6, true), (174, true), (202, true), (33, false), (190, false), (63, false), (64, false), (65, false), (34, true), (292, true), (47, false), (26, true), (21, true), (62, false), (50, false), (280, true), (48, false)] else
  bif i == 967 then [(174, true), (33, false), (30, true), (31, true), (27, true), (70, false), (69, false), (63, false), (64, false), (65, false), (292, true), (28, true), (47, false), (74, false), (21, true), (57, false), (62, false), (50, false), (280, true), (434, true)] else
  []

noncomputable def databaseLRRRRLLR (i : Nat) : Clause :=
  bif i == 968 then [(32, false), (3, true), (35, false), (87, false), (167, false), (9, false), (11, true), (174, false), (30, true), (31, true), (27, true), (64, false), (65, false), (200, false), (49, false), (28, true), (47, false), (21, true), (62, false), (50, false), (39, false), (48, false)] else
  bif i == 969 then [(32, true), (164, false), (9, false), (11, true), (202, true), (30, true), (31, true), (27, true), (63, false), (65, false), (34, true), (292, true), (28, true), (47, false), (26, true), (21, true), (280, true)] else
  bif i == 970 then [(9, false), (11, true), (174, false), (202, true), (33, false), (30, true), (31, true), (27, true), (69, false), (63, false), (64, false), (65, false), (292, true), (28, true), (47, false), (26, true), (21, true), (62, false), (50, false), (280, true), (434, true)] else
  bif i == 971 then [(210, true), (80, true), (117, true), (33, false), (30, true), (31, true), (27, true), (64, false), (65, false), (197, false), (49, false), (28, true), (47, false), (57, false), (62, false), (43, false), (48, false)] else
  bif i == 972 then [(35, false), (157, true), (5, false), (159, false), (169, true), (210, false), (80, true), (117, true), (33, false), (69, false), (63, false), (65, false), (292, true), (26, true), (21, true), (280, true), (54, false)] else
  bif i == 973 then [(11, true), (174, false), (202, true), (33, false), (30, true), (31, true), (27, true), (69, false), (63, false), (64, false), (65, false), (292, true), (28, true), (47, false), (26, true), (21, true), (57, false), (62, false), (50, false), (280, true), (434, true)] else
  bif i == 974 then [(210, false), (164, false), (11, false), (174, false), (202, true), (30, true), (31, true), (27, true), (70, false), (63, false), (64, false), (65, false), (292, true), (28, true), (47, false), (26, true), (74, false), (21, true), (57, false), (62, false), (280, true), (434, true)] else
  bif i == 975 then [(68, false), (47, false), (74, false), (21, true), (50, false), (46, true), (434, true)] else
  []

noncomputable def databaseLRRRRLL (i : Nat) : Clause :=
  bif i.blt 968 then databaseLRRRRLLL i else databaseLRRRRLLR i

noncomputable def databaseLRRRRLRL (i : Nat) : Clause :=
  bif i == 976 then [(68, true), (74, false), (370, false), (409, true), (56, true), (341, false), (54, false)] else
  bif i == 977 then [(47, true), (50, false), (46, true), (434, true)] else
  bif i == 978 then [(74, false), (21, true), (50, false), (46, true), (434, true)] else
  bif i == 979 then [(386, false), (50, false), (46, true), (434, true)] else
  bif i == 980 then [(11, false), (13, true), (29, false), (211, false), (225, true), (69, false), (63, false), (49, false), (26, true), (47, false), (50, false), (263, true), (54, false)] else
  bif i == 981 then [(50, false), (46, true), (434, true)] else
  bif i == 982 then [(29, false), (104, false), (138, true), (106, false), (68, false), (21, false), (305, true), (37, false), (45, false), (42, false)] else
  bif i == 983 then [(202, false), (26, true), (11, true), (28, true), (31, true), (27, true), (30, true), (68, false), (69, false), (21, false), (305, true), (37, false), (39, false), (45, false), (42, false), (54, false)] else
  []

noncomputable def databaseLRRRRLRR (i : Nat) : Clause :=
  bif i == 984 then [(24, false), (16, false), (104, false), (29, true), (202, true), (163, false), (11, true), (28, true), (31, true), (30, true), (21, false), (63, false), (34, true), (49, false), (280, true), (48, false)] else
  bif i == 985 then [(138, true), (13, true), (104, false), (29, true), (202, true), (26, true), (11, true), (28, true), (31, true), (30, true), (47, false), (21, false), (353, true), (64, false), (34, true), (49, false), (280, true), (48, false)] else
  bif i == 986 then [(13, true), (104, false), (210, false), (29, true), (202, true), (26, true), (11, true), (28, true), (31, true), (30, true), (47, false), (21, false), (353, true), (64, false), (49, false), (280, true), (434, true)] else
  bif i == 987 then [(211, true), (29, true), (28, true), (31, true), (27, true), (30, true), (61, true), (378, true), (69, false), (21, false), (64, false), (49, false), (46, true), (434, true)] else
  bif i == 988 then [(104, false), (24, false), (25, false), (138, true), (174, true), (210, false), (29, true), (202, true), (26, true), (11, true), (28, true), (31, true), (30, true), (47, false), (21, false), (353, true), (64, false), (49, false), (280, true), (434, true)] else
  bif i == 989 then [(29, true), (26, true), (11, true), (28, true), (31, true), (27, true), (30, true), (378, true), (69, false), (47, false), (21, false), (353, true), (64, false), (49, false), (46, true), (434, true)] else
  bif i == 990 then [(26, true), (11, true), (28, true), (31, true), (27, true), (30, true), (378, true), (69, false), (47, false), (21, false), (353, true), (64, false), (49, false), (46, true), (434, true)] else
  bif i == 991 then [(11, true), (211, false), (116, false), (349, false), (409, true), (49, false), (47, false), (13, true), (46, true), (39, false), (28, true), (31, true), (27, true), (30, true), (69, false), (434, true), (21, false)] else
  []

noncomputable def databaseLRRRRLR (i : Nat) : Clause :=
  bif i.blt 984 then databaseLRRRRLRL i else databaseLRRRRLRR i

noncomputable def databaseLRRRRL (i : Nat) : Clause :=
  bif i.blt 976 then databaseLRRRRLL i else databaseLRRRRLR i

noncomputable def databaseLRRRRRLL (i : Nat) : Clause :=
  bif i == 992 then [(26, false), (138, true), (349, false), (59, true), (409, true), (305, true), (37, false), (40, false), (341, false), (45, false), (42, false), (54, false), (29, false), (21, false)] else
  bif i == 993 then [(46, true), (39, false), (28, true), (31, true), (27, true), (30, true), (69, false), (434, true), (29, false), (21, false)] else
  bif i == 994 then [(55, false), (31, true), (71, true), (67, false), (73, false), (64, false), (396, true), (297, true), (57, false), (358, true), (62, false), (60, false), (58, false), (68, false), (37, false), (434, true), (29, false), (21, false)] else
  bif i == 995 then [(310, false), (328, true), (45, false), (434, true)] else
  bif i == 996 then [(280, true), (55, false), (297, true), (370, false), (60, false), (341, false), (409, true), (68, false), (37, false), (349, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 997 then [(280, false), (53, true), (51, true), (45, false), (49, false), (434, true)] else
  bif i == 998 then [(37, false), (42, false), (45, false), (61, true), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 999 then [(42, false), (45, false), (61, true), (49, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseLRRRRRLR (i : Nat) : Clause :=
  bif i == 1000 then [(51, true), (37, true), (280, false), (49, false), (434, true)] else
  bif i == 1001 then [(349, false), (58, true), (55, false), (53, false), (378, true), (410, true), (41, false), (341, false), (43, false), (59, true), (434, true)] else
  bif i == 1002 then [(37, true), (280, false), (49, false), (434, true)] else
  bif i == 1003 then [(378, true), (55, false), (61, true), (358, true), (53, false), (42, false), (41, false), (39, false), (46, false), (434, true)] else
  bif i == 1004 then [(55, false), (61, true), (379, true), (347, false), (53, false), (42, false), (41, false), (39, false), (280, false), (434, true)] else
  bif i == 1005 then [(61, true), (347, false), (364, false), (53, false), (42, false), (41, false), (39, false), (280, false), (434, true)] else
  bif i == 1006 then [(211, false), (26, true), (225, true), (25, true)] else
  bif i == 1007 then [(9, true), (10, true), (32, false), (127, true), (138, true), (15, true), (62, false), (64, false), (47, false), (48, false)] else
  []

noncomputable def databaseLRRRRRL (i : Nat) : Clause :=
  bif i.blt 1000 then databaseLRRRRRLL i else databaseLRRRRRLR i

noncomputable def databaseLRRRRRRL (i : Nat) : Clause :=
  bif i == 1008 then [(26, true), (190, false), (225, true), (125, false), (25, true), (5, true), (68, false), (62, false), (64, false), (66, false), (47, false), (51, false), (33, true), (53, false), (35, true), (34, true), (38, false), (48, false), (21, false)] else
  bif i == 1009 then [(138, true), (127, true), (97, false), (174, true), (10, true), (32, false), (15, true), (25, true), (5, true), (68, false), (62, false), (64, false), (47, false), (53, false), (39, false), (38, false), (49, false), (48, false), (29, false), (21, false)] else
  bif i == 1010 then [(202, true), (190, false), (15, true), (25, true), (5, true), (68, false), (72, false), (62, false), (64, false), (66, false), (47, false), (51, false), (53, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1011 then [(32, false), (127, true), (138, true), (211, false), (15, true), (62, false), (69, false), (64, false), (47, false), (39, false), (43, false), (46, false), (434, true), (21, false)] else
  bif i == 1012 then [(224, true), (32, true), (88, true), (211, false), (190, false), (163, false), (68, false), (66, false), (51, false), (33, true), (53, false), (35, true), (34, true), (38, false), (21, false)] else
  bif i == 1013 then [(190, false), (15, true), (25, true), (68, false), (72, false), (62, false), (69, false), (64, false), (66, false), (47, false), (51, false), (53, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1014 then [(137, true), (125, false), (5, true), (21, false)] else
  bif i == 1015 then [(6, false), (32, true), (138, true), (174, true), (28, false), (116, false), (71, false), (27, true), (25, true), (68, false), (69, false), (66, false), (30, true), (47, false), (31, true), (51, false), (33, true), (53, false), (35, true), (34, true), (39, false), (38, false), (37, false), (46, false), (434, true), (21, false)] else
  []

noncomputable def databaseLRRRRRRR (i : Nat) : Clause :=
  bif i == 1016 then [(6, true), (138, true), (174, true), (15, true), (25, true), (5, true), (68, false), (53, false), (39, false), (38, false), (49, false), (29, false)] else
  bif i == 1017 then [(138, true), (174, true), (28, false), (15, true), (71, false), (27, true), (25, true), (68, false), (62, false), (69, false), (64, false), (66, false), (30, true), (47, false), (31, true), (51, false), (53, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1018 then [(210, false), (28, false), (15, true), (71, false), (27, true), (25, true), (68, false), (62, false), (69, false), (64, false), (66, false), (30, true), (47, false), (31, true), (51, false), (53, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1019 then [(9, true), (127, true), (92, false), (10, true), (32, false), (140, true), (15, true), (62, false), (64, false), (47, false), (48, false)] else
  bif i == 1020 then [(9, false), (174, true), (32, false), (25, true), (69, false), (39, false), (38, false), (44, false), (49, false), (54, false), (29, false)] else
  bif i == 1021 then [(127, true), (9, true), (174, true), (6, true), (10, true), (36, false), (32, false), (28, false), (140, true), (15, true), (163, false), (5, true), (68, false), (62, false), (64, false), (47, false), (53, false), (38, false), (48, false)] else
  bif i == 1022 then [(127, false), (6, true), (209, false), (163, false), (5, true), (68, false), (53, false), (38, false)] else
  bif i == 1023 then [(9, true), (6, true), (10, true), (36, false), (32, false), (28, false), (209, false), (15, true), (163, false), (5, true), (68, false), (62, false), (64, false), (47, false), (53, false), (38, false), (48, false)] else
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
  bif i == 1024 then [(53, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1025 then [(5, true), (87, false), (138, true), (32, false), (104, false), (62, false), (64, false), (15, true), (47, false), (48, false)] else
  bif i == 1026 then [(69, false), (32, false), (104, false), (62, false), (64, false), (9, false), (15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1027 then [(32, false), (104, false), (62, false), (64, false), (9, false), (15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1028 then [(378, false), (382, false), (64, false), (53, true), (363, false), (37, false), (280, false), (434, true)] else
  bif i == 1029 then [(5, false), (121, true), (210, false), (104, false), (25, true), (19, true), (15, true), (37, false), (29, false), (21, false)] else
  bif i == 1030 then [(104, false), (62, false), (64, false), (9, false), (15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1031 then [(62, false), (64, false), (9, false), (15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLLLLR (i : Nat) : Clause :=
  bif i == 1032 then [(60, true), (62, true), (365, true), (53, true), (310, true), (341, false), (343, false), (41, false), (43, false), (37, false), (49, false), (434, true)] else
  bif i == 1033 then [(51, true), (53, true), (341, false), (44, false), (280, false), (434, true)] else
  bif i == 1034 then [(10, false), (36, true), (225, true), (190, false), (25, true), (349, false), (409, true), (341, false), (35, true), (42, false), (34, true), (59, true), (43, false), (54, false), (21, false)] else
  bif i == 1035 then [(23, true), (211, false), (32, true), (36, true), (116, false), (25, true), (28, true), (185, false), (61, false), (47, false), (35, true), (34, true), (38, false), (37, false), (49, false), (21, false)] else
  bif i == 1036 then [(127, true), (6, false), (26, false), (10, true), (9, true), (21, false)] else
  bif i == 1037 then [(6, false), (23, false), (138, true), (26, false), (10, true), (9, true), (15, true), (37, false), (29, false), (21, false)] else
  bif i == 1038 then [(32, true), (10, true), (36, true), (9, true), (15, true), (190, false), (25, true), (28, true), (185, false), (61, false), (47, false), (35, true), (34, true), (38, false), (37, false), (49, false), (29, false), (21, false)] else
  bif i == 1039 then [(211, false), (32, false), (10, true), (9, true), (15, true), (25, true), (64, false), (62, false), (47, false), (37, false), (48, false), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLLLL (i : Nat) : Clause :=
  bif i.blt 1032 then databaseRLLLLLLL i else databaseRLLLLLLR i

noncomputable def databaseRLLLLLRL (i : Nat) : Clause :=
  bif i == 1040 then [(138, true), (96, false), (32, false), (10, true), (9, true), (15, true), (64, false), (62, false), (47, false), (48, false)] else
  bif i == 1041 then [(6, true), (155, false), (33, false), (32, false), (10, true), (210, false), (9, true), (15, true), (25, true), (63, false), (64, false), (61, false), (62, false), (47, false), (42, false), (41, false), (39, false), (46, false), (48, false)] else
  bif i == 1042 then [(26, false), (33, false), (32, false), (10, true), (210, false), (9, true), (15, true), (25, true), (63, false), (64, false), (61, false), (62, false), (47, false), (42, false), (41, false), (39, false), (38, false), (44, false), (37, false), (46, false), (48, false), (29, false), (21, false)] else
  bif i == 1043 then [(36, true), (15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1044 then [(127, true), (33, false), (81, true), (32, false), (174, true), (10, true), (9, true), (15, true), (163, false), (63, false), (64, false), (62, false), (47, false), (38, false), (43, false), (48, false), (29, false)] else
  bif i == 1045 then [(173, false), (32, false), (223, true), (10, true), (87, false), (36, false), (9, true), (15, true), (190, false), (25, true), (63, false), (64, false), (72, false), (61, false), (62, false), (47, false), (197, false), (38, false), (43, false), (434, true), (29, false), (21, false)] else
  bif i == 1046 then [(32, false), (223, true), (10, true), (6, true), (36, false), (9, true), (15, true), (190, false), (25, true), (63, false), (64, false), (72, false), (61, false), (62, false), (47, false), (197, false), (42, false), (41, false), (39, false), (38, false), (43, false), (44, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1047 then [(223, true), (10, true), (6, true), (36, false), (9, true), (15, true), (190, false), (25, true), (63, false), (64, false), (72, false), (61, false), (62, false), (47, false), (197, false), (42, false), (41, false), (39, false), (38, false), (43, false), (44, false), (46, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLLLRR (i : Nat) : Clause :=
  bif i == 1048 then [(10, true), (6, true), (36, false), (9, true), (15, true), (190, false), (25, true), (63, false), (64, false), (72, false), (61, false), (62, false), (47, false), (197, false), (42, false), (41, false), (39, false), (38, false), (43, false), (44, false), (37, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1049 then [(15, true), (47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1050 then [(47, false), (341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1051 then [(341, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1052 then [(296, false), (305, false), (41, false), (280, false), (49, false), (434, true)] else
  bif i == 1053 then [(126, true), (9, true), (116, false)] else
  bif i == 1054 then [(36, true), (126, false), (173, false), (26, true), (32, true), (225, true), (71, false), (189, false), (25, true), (73, false), (74, false), (63, false), (61, false), (47, false), (56, false), (35, true), (34, true), (39, false), (38, false), (37, false), (434, true)] else
  bif i == 1055 then [(210, false), (174, false), (159, false), (126, false), (26, true), (10, false), (15, true), (25, true), (73, false), (153, false), (56, false), (39, false), (21, false)] else
  []

noncomputable def databaseRLLLLLR (i : Nat) : Clause :=
  bif i.blt 1048 then databaseRLLLLLRL i else databaseRLLLLLRR i

noncomputable def databaseRLLLLL (i : Nat) : Clause :=
  bif i.blt 1040 then databaseRLLLLLL i else databaseRLLLLLR i

noncomputable def databaseRLLLLRLL (i : Nat) : Clause :=
  bif i == 1056 then [(9, true), (173, false), (26, true), (32, true), (10, false), (15, true), (62, false), (71, false), (349, false), (28, true), (73, false), (74, false), (63, false), (61, false), (328, false), (153, false), (47, false), (57, false), (56, false), (345, false), (35, true), (41, false), (39, false), (38, false), (280, false), (49, false), (434, true), (21, false)] else
  bif i == 1057 then [(10, false), (328, false), (58, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1058 then [(201, false), (168, false), (175, false), (19, true), (225, true), (125, false), (189, false), (28, true), (153, false), (47, false), (30, true), (57, false), (38, false), (44, false), (37, false), (49, false), (21, false)] else
  bif i == 1059 then [(26, true), (9, false), (15, true), (62, false), (25, true), (28, true), (64, false), (27, true), (72, false), (63, false), (61, false), (69, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1060 then [(9, false), (328, false), (58, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1061 then [(164, false), (174, true), (223, true), (127, false), (36, true), (189, false), (63, false), (61, false), (153, false), (47, false), (35, true), (34, true), (48, false)] else
  bif i == 1062 then [(210, true), (97, true), (19, false), (174, true), (11, true), (36, true), (9, true), (10, true), (71, false), (25, true), (28, true), (27, true), (74, false), (63, false), (61, false), (47, false), (30, true), (57, false), (56, false), (35, true), (34, true), (38, false), (43, false), (37, false), (46, false), (434, true), (29, false)] else
  bif i == 1063 then [(97, true), (19, false), (174, true), (223, true), (11, true), (36, true), (9, true), (10, true), (62, false), (71, false), (25, true), (28, true), (27, true), (73, false), (74, false), (63, false), (61, false), (47, false), (30, true), (57, false), (56, false), (35, true), (34, true), (39, false), (38, false), (43, false), (37, false), (46, false), (434, true), (29, false)] else
  []

noncomputable def databaseRLLLLRLR (i : Nat) : Clause :=
  bif i == 1064 then [(97, false), (110, false), (36, true), (15, true), (62, false), (28, true), (64, false), (27, true), (61, false), (172, false), (47, false), (30, true), (35, true), (34, true), (46, false), (48, false)] else
  bif i == 1065 then [(26, false), (9, true), (10, true), (62, false), (71, false), (25, true), (349, false), (28, true), (73, false), (74, false), (66, false), (63, false), (61, false), (328, false), (47, false), (57, false), (56, false), (345, false), (34, true), (41, false), (39, false), (38, false), (43, false), (44, false), (37, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1066 then [(32, false), (31, false), (138, true), (9, true), (10, true), (15, true), (62, false), (64, false), (47, false), (41, false), (37, false), (48, false), (29, false), (21, false)] else
  bif i == 1067 then [(19, true), (201, false), (9, true), (10, true), (28, true), (63, false), (61, false), (328, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1068 then [(5, true), (31, false), (97, true), (138, true), (9, true), (10, true), (61, false), (46, false)] else
  bif i == 1069 then [(31, false), (138, true), (174, false), (19, false), (9, true), (10, true), (15, true), (62, false), (189, false), (64, false), (61, false), (47, false), (197, false), (41, false), (37, false), (46, false), (48, false), (29, false), (21, false)] else
  bif i == 1070 then [(174, false), (19, false), (201, false), (211, true), (164, false), (9, true), (10, true), (15, true), (62, false), (71, false), (349, false), (28, true), (64, false), (73, false), (74, false), (63, false), (61, false), (328, false), (47, false), (57, false), (56, false), (197, false), (345, false), (41, false), (39, false), (38, false), (37, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1071 then [(190, false), (75, false), (151, true), (201, false), (173, false), (211, true), (109, false), (126, false), (15, true), (62, false), (63, false), (61, false), (47, false), (197, false), (48, false)] else
  []

noncomputable def databaseRLLLLRL (i : Nat) : Clause :=
  bif i.blt 1064 then databaseRLLLLRLL i else databaseRLLLLRLR i

noncomputable def databaseRLLLLRRL (i : Nat) : Clause :=
  bif i == 1072 then [(138, true), (31, false), (5, true), (126, false), (9, true), (10, true), (61, false), (46, false)] else
  bif i == 1073 then [(97, true), (202, true), (31, false), (75, false), (5, true), (18, false), (23, false), (122, true), (15, true), (62, false), (63, false), (61, false), (47, false), (197, false), (46, false), (48, false)] else
  bif i == 1074 then [(0, true), (5, true), (18, false), (23, false), (151, true), (201, false), (173, false), (211, true), (9, true), (10, true), (15, true), (62, false), (28, true), (27, true), (63, false), (61, false), (47, false), (30, true), (197, false), (46, false), (48, false)] else
  bif i == 1075 then [(201, false), (9, true), (10, true), (28, true), (63, false), (61, false), (328, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1076 then [(16, true), (121, true), (75, false), (3, true), (32, false), (140, true), (9, true), (10, true), (15, true), (62, false), (47, false)] else
  bif i == 1077 then [(98, true), (16, false), (128, true), (3, true), (0, true), (22, false), (83, false), (32, false), (9, true), (10, true), (42, false), (21, false)] else
  bif i == 1078 then [(174, true), (22, false), (83, false), (32, false), (33, false), (36, false), (140, true), (26, true), (9, true), (10, true), (15, true), (62, false), (25, true), (64, false), (72, false), (63, false), (61, false), (47, false), (42, false), (38, false), (43, false), (434, true), (29, false), (21, false)] else
  bif i == 1079 then [(0, true), (31, false), (139, true), (5, true), (32, false), (140, true), (9, true), (10, true), (15, true), (62, false), (61, false), (47, false), (41, false), (46, false), (21, false)] else
  []

noncomputable def databaseRLLLLRRR (i : Nat) : Clause :=
  bif i == 1080 then [(22, false), (5, true), (32, false), (33, false), (36, false), (140, true), (26, true), (9, true), (10, true), (15, true), (62, false), (25, true), (28, true), (64, false), (27, true), (72, false), (63, false), (61, false), (47, false), (30, true), (200, false), (42, false), (41, false), (38, false), (43, false), (44, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1081 then [(5, true), (32, false), (33, false), (36, false), (26, true), (9, true), (10, true), (15, true), (62, false), (71, false), (25, true), (28, true), (64, false), (27, true), (74, false), (72, false), (63, false), (61, false), (47, false), (30, true), (56, false), (200, false), (42, false), (41, false), (38, false), (43, false), (44, false), (37, false), (46, false), (434, true), (29, false), (21, false)] else
  bif i == 1082 then [(328, false), (58, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1083 then [(3, true), (80, true), (122, true), (112, false), (32, false), (15, true), (64, false), (62, false), (47, false), (48, false)] else
  bif i == 1084 then [(5, false), (25, true), (33, false), (32, false), (10, true), (9, true), (15, true), (73, false), (209, false), (64, false), (63, false), (62, false), (153, false), (47, false), (56, false), (39, false), (37, false), (48, false), (29, false), (21, false)] else
  bif i == 1085 then [(18, true), (96, false), (25, true), (33, false), (32, false), (10, true), (9, true), (15, true), (71, false), (209, false), (64, false), (63, false), (62, false), (47, false), (56, false), (42, false), (41, false), (38, false), (43, false), (48, false), (29, false)] else
  bif i == 1086 then [(97, true), (3, true), (5, true)] else
  bif i == 1087 then [(80, true), (121, true), (3, true), (32, false), (15, true), (64, false), (62, false), (47, false), (48, false)] else
  []

noncomputable def databaseRLLLLRR (i : Nat) : Clause :=
  bif i.blt 1080 then databaseRLLLLRRL i else databaseRLLLLRRR i

noncomputable def databaseRLLLLR (i : Nat) : Clause :=
  bif i.blt 1072 then databaseRLLLLRL i else databaseRLLLLRR i

noncomputable def databaseRLLLL (i : Nat) : Clause :=
  bif i.blt 1056 then databaseRLLLLL i else databaseRLLLLR i

noncomputable def databaseRLLLRLLL (i : Nat) : Clause :=
  bif i == 1088 then [(17, true), (80, false), (128, true), (77, false), (83, false), (32, false), (10, true), (9, true), (140, true), (15, true), (64, false), (48, false), (21, false)] else
  bif i == 1089 then [(75, false), (2, true), (3, true), (83, false), (25, true), (33, false), (10, true), (126, false), (9, true), (140, true), (209, false), (63, false), (48, false), (21, false)] else
  bif i == 1090 then [(33, false), (32, false), (10, true), (9, true), (71, false), (73, false), (209, false), (64, false), (63, false), (62, false), (47, false), (57, false), (56, false), (42, false), (41, false), (39, false), (38, false), (43, false), (37, false), (46, false), (49, false), (48, false), (29, false), (21, false)] else
  bif i == 1091 then [(3, true), (210, false), (32, false), (10, true), (9, true), (15, true), (71, false), (64, false), (62, false), (20, true), (47, false), (56, false), (41, false), (48, false)] else
  bif i == 1092 then [(127, true), (210, false), (32, false), (10, true), (9, true), (15, true), (71, false), (64, false), (62, false), (20, true), (47, false), (56, false), (41, false), (48, false)] else
  bif i == 1093 then [(106, true), (202, false), (32, false), (10, true), (9, true), (15, true), (28, true), (27, true), (64, false), (62, false), (51, false), (47, false), (30, true), (41, false), (38, false), (37, false), (48, false), (29, false), (21, false)] else
  bif i == 1094 then [(11, false), (110, false), (210, false), (116, false), (71, false), (20, true), (56, false), (41, false)] else
  bif i == 1095 then [(32, false), (10, true), (9, true), (71, false), (73, false), (28, true), (27, true), (64, false), (63, false), (62, false), (51, false), (47, false), (57, false), (56, false), (42, false), (34, true), (41, false), (39, false), (38, false), (43, false), (44, false), (37, false), (46, false), (49, false), (48, false), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLRLLR (i : Nat) : Clause :=
  bif i == 1096 then [(110, false), (32, true), (104, false), (116, false), (71, false), (28, true), (27, true), (63, false), (36, true), (20, true), (30, true), (57, false), (56, false), (35, true), (34, true), (41, false), (44, false), (37, false), (48, false), (29, false), (21, false)] else
  bif i == 1097 then [(10, true), (9, true), (71, false), (73, false), (28, true), (27, true), (64, false), (63, false), (62, false), (51, false), (47, false), (57, false), (56, false), (42, false), (34, true), (41, false), (39, false), (38, false), (43, false), (44, false), (37, false), (46, false), (49, false), (48, false), (29, false), (21, false)] else
  bif i == 1098 then [(106, true), (202, false), (26, true), (225, true), (28, true), (27, true), (64, false), (51, false), (30, true), (41, false), (38, false), (21, false)] else
  bif i == 1099 then [(9, true), (74, false), (71, false), (73, false), (28, true), (27, true), (64, false), (63, false), (62, false), (58, false), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1100 then [(10, false), (25, true), (9, false), (74, false), (28, true), (64, false), (69, false), (36, true), (51, false), (58, false), (153, false), (47, false), (30, true), (35, true), (42, false), (34, true), (39, false), (38, false), (43, false), (37, false), (49, false), (54, false), (29, false), (21, false)] else
  bif i == 1101 then [(202, false), (25, true), (9, false), (71, false), (189, false), (28, true), (64, false), (69, false), (51, false), (47, false), (30, true), (56, false), (41, false), (39, false), (38, false), (37, false), (49, false), (54, false), (29, false)] else
  bif i == 1102 then [(58, false), (409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1103 then [(28, true), (202, true), (409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLRLL (i : Nat) : Clause :=
  bif i.blt 1096 then databaseRLLLRLLL i else databaseRLLLRLLR i

noncomputable def databaseRLLLRLRL (i : Nat) : Clause :=
  bif i == 1104 then [(209, false), (9, true), (28, false), (164, false), (173, false), (10, true), (32, false), (36, false), (15, true), (163, false), (62, false), (53, false), (64, false), (68, false), (69, false), (74, false), (72, false), (153, false), (47, false), (56, false), (38, false), (37, false), (434, true), (21, false)] else
  bif i == 1105 then [(174, true), (31, false), (9, true), (28, false), (140, true), (164, false), (10, true), (32, false), (36, false), (83, false), (15, true), (163, false), (62, false), (53, false), (61, false), (68, false), (72, false), (153, false), (47, false), (57, false), (42, false), (41, false), (38, false), (44, false), (46, false), (434, true), (21, false)] else
  bif i == 1106 then [(9, true), (28, false), (164, false), (173, false), (10, true), (32, false), (36, false), (201, false), (15, true), (163, false), (62, false), (53, false), (180, false), (64, false), (61, false), (68, false), (69, false), (74, false), (72, false), (153, false), (47, false), (30, true), (57, false), (56, false), (42, false), (41, false), (38, false), (44, false), (37, false), (46, false), (434, true), (21, false)] else
  bif i == 1107 then [(202, true), (409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1108 then [(18, false), (36, false), (10, true), (88, true), (98, true), (139, true), (9, true), (28, false), (83, false), (72, false), (38, false), (434, true), (21, false)] else
  bif i == 1109 then [(174, false), (10, true), (126, false), (9, true), (202, false), (224, true), (5, true), (180, false), (61, false), (30, true), (46, false)] else
  bif i == 1110 then [(10, true), (126, false), (9, true), (164, false), (173, false), (28, false), (202, false), (224, true), (33, true), (53, false), (180, false), (25, true), (64, false), (61, false), (68, false), (69, false), (74, false), (72, false), (153, false), (30, true), (56, false), (35, true), (34, true), (38, false), (37, false), (46, false), (434, true), (21, false)] else
  bif i == 1111 then [(26, true), (28, false), (409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLRLRR (i : Nat) : Clause :=
  bif i == 1112 then [(10, false), (126, false), (36, true), (28, false), (224, true), (5, true), (188, false), (53, false), (25, true), (68, false), (153, false), (35, true), (34, true), (38, false), (43, false), (37, false), (46, false), (434, true), (21, false)] else
  bif i == 1113 then [(9, true), (106, false), (36, true), (28, false), (202, false), (5, true), (15, true), (62, false), (53, false), (180, false), (25, true), (64, false), (61, false), (68, false), (153, false), (47, false), (30, true), (35, true), (34, true), (38, false), (43, false), (37, false), (46, false), (434, true), (21, false)] else
  bif i == 1114 then [(28, false), (409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1115 then [(9, false), (174, true), (189, false), (224, true), (33, true), (25, true), (69, false), (66, false), (56, false), (35, true), (39, false), (38, false), (44, false), (46, false), (49, false), (54, false), (29, false)] else
  bif i == 1116 then [(211, false), (224, true), (53, false), (25, true), (68, false), (69, false), (74, false), (172, false), (56, false), (38, false), (37, false)] else
  bif i == 1117 then [(26, false), (31, false), (211, true), (9, true), (210, false), (189, false), (209, false), (5, true), (15, true), (63, false), (62, false), (53, false), (71, false), (25, true), (64, false), (61, false), (68, false), (66, false), (20, true), (47, false), (56, false), (35, true), (34, true), (41, false), (38, false), (43, false), (46, false), (434, true), (21, false)] else
  bif i == 1118 then [(409, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1119 then [(189, false), (25, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLRLR (i : Nat) : Clause :=
  bif i.blt 1112 then databaseRLLLRLRL i else databaseRLLLRLRR i

noncomputable def databaseRLLLRL (i : Nat) : Clause :=
  bif i.blt 1104 then databaseRLLLRLL i else databaseRLLLRLR i

noncomputable def databaseRLLLRRLL (i : Nat) : Clause :=
  bif i == 1120 then [(110, false), (28, false), (163, false), (188, false), (15, true), (5, true), (68, false), (64, false), (62, false), (33, true), (53, false), (36, true), (153, false), (47, false), (35, true), (34, true), (38, false), (48, false)] else
  bif i == 1121 then [(9, true), (110, true), (106, false), (28, false), (25, true), (188, false), (116, false), (5, true), (68, false), (53, false), (36, true), (153, false), (35, true), (34, true), (38, false), (43, false), (37, false), (46, false), (434, true), (21, false)] else
  bif i == 1122 then [(25, true), (43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1123 then [(43, false), (280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1124 then [(280, false), (49, false), (434, true), (29, false), (21, false)] else
  bif i == 1125 then [(49, false), (434, true), (29, false), (21, false)] else
  bif i == 1126 then [(280, true), (309, false), (51, true), (49, true), (434, true)] else
  bif i == 1127 then [(51, true), (53, true), (49, true), (434, true)] else
  []

noncomputable def databaseRLLLRRLR (i : Nat) : Clause :=
  bif i == 1128 then [(408, true), (41, false), (46, false), (51, false), (54, false)] else
  bif i == 1129 then [(42, false), (38, false), (53, true), (43, false), (49, true), (434, true)] else
  bif i == 1130 then [(53, true), (37, false), (43, false), (49, true), (434, true)] else
  bif i == 1131 then [(47, true), (316, true), (280, false), (44, false), (53, false), (49, true), (434, true)] else
  bif i == 1132 then [(51, false), (409, true), (41, false), (46, false), (58, true), (434, true)] else
  bif i == 1133 then [(37, false), (43, false), (434, true), (29, false), (21, false)] else
  bif i == 1134 then [(37, true), (49, true), (434, true)] else
  bif i == 1135 then [(434, true), (29, false), (21, false)] else
  []

noncomputable def databaseRLLLRRL (i : Nat) : Clause :=
  bif i.blt 1128 then databaseRLLLRRLL i else databaseRLLLRRLR i

noncomputable def databaseRLLLRRRL (i : Nat) : Clause :=
  bif i == 1136 then [(396, true), (70, true), (66, true), (62, false)] else
  bif i == 1137 then [(74, false), (71, false), (64, false), (59, false), (56, true), (66, true), (62, false), (341, false), (409, true), (54, false)] else
  bif i == 1138 then [(71, false), (63, false), (64, false), (59, false), (357, true), (382, false), (56, true), (66, true), (62, false), (341, false), (409, true), (54, false)] else
  bif i == 1139 then [(71, true), (64, false), (59, false), (70, true), (397, true), (54, false)] else
  bif i == 1140 then [(64, false), (63, false), (56, true), (70, true), (66, true), (62, false), (341, false), (409, true), (54, false)] else
  bif i == 1141 then [(61, true), (341, false), (58, false), (409, true), (38, false), (46, false), (54, false), (48, false), (42, false)] else
  bif i == 1142 then [(66, true), (70, true), (62, false), (61, false), (341, false), (58, false), (409, true), (54, false)] else
  bif i == 1143 then [(32, false), (157, true), (25, false), (56, false), (68, false), (71, false), (58, false), (39, false), (46, false), (45, false), (44, false)] else
  []

noncomputable def databaseRLLLRRRR (i : Nat) : Clause :=
  bif i == 1144 then [(201, true), (38, false), (33, true), (41, false), (36, true), (44, false)] else
  bif i == 1145 then [(137, true), (108, false), (25, false), (35, false), (13, true), (45, false), (21, false)] else
  bif i == 1146 then [(202, true), (34, true), (38, false), (33, true), (41, false), (36, true), (29, false)] else
  bif i == 1147 then [(68, true), (66, true), (62, true), (61, false), (379, true), (409, true)] else
  bif i == 1148 then [(137, true), (17, true), (13, true), (21, false)] else
  bif i == 1149 then [(139, true), (96, false), (26, false), (121, false), (16, false), (12, true), (21, false)] else
  bif i == 1150 then [(1, true), (97, true), (32, false), (24, false), (16, false)] else
  bif i == 1151 then [(3, true), (14, false), (98, true), (21, false), (1, true), (28, false)] else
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
  bif i == 1152 then [(8, true), (92, true), (98, true), (7, true), (77, true)] else
  bif i == 1153 then [(174, true), (25, true), (21, false), (27, false), (26, true), (15, false)] else
  bif i == 1154 then [(0, true), (98, true), (1, true), (7, true)] else
  bif i == 1155 then [(54, true), (305, true), (47, true), (436, true), (283, false), (46, true)] else
  bif i == 1156 then [(300, false), (47, true), (436, true), (283, false), (41, false), (46, true), (34, false)] else
  bif i == 1157 then [(47, true), (436, true), (283, false), (41, false), (46, true), (34, false)] else
  bif i == 1158 then [(53, false), (408, true), (47, false), (35, false), (41, false)] else
  bif i == 1159 then [(59, true), (52, false), (408, true), (47, false)] else
  []

noncomputable def databaseRLLRLLLR (i : Nat) : Clause :=
  bif i == 1160 then [(346, false), (62, false), (354, true), (58, false), (409, true), (54, false), (57, false), (52, false)] else
  bif i == 1161 then [(62, true), (349, false), (48, false), (53, false), (58, false), (345, false), (51, false), (54, false), (409, true), (57, false)] else
  bif i == 1162 then [(58, false), (345, false), (51, false), (54, false), (409, true), (57, false), (56, false), (52, false), (305, true), (293, true), (47, false)] else
  bif i == 1163 then [(345, true), (305, true), (47, false), (35, false), (41, false)] else
  bif i == 1164 then [(58, false), (62, true), (49, false), (48, false), (55, false), (358, true), (364, true), (56, false), (52, false)] else
  bif i == 1165 then [(343, false), (292, true), (62, true), (55, false), (341, false), (409, true)] else
  bif i == 1166 then [(346, false), (58, false), (59, false), (50, false), (49, false), (353, false), (55, false), (409, true)] else
  bif i == 1167 then [(349, true), (65, false), (56, false), (63, false), (64, false), (396, true), (50, false), (55, false)] else
  []

noncomputable def databaseRLLRLLL (i : Nat) : Clause :=
  bif i.blt 1160 then databaseRLLRLLLL i else databaseRLLRLLLR i

noncomputable def databaseRLLRLLRL (i : Nat) : Clause :=
  bif i == 1168 then [(60, false), (65, false), (56, false), (68, false), (64, false), (390, true), (50, false), (55, false)] else
  bif i == 1169 then [(67, true), (60, false), (63, false), (64, false), (396, true), (346, true), (50, false), (55, false)] else
  bif i == 1170 then [(354, false), (396, true), (292, true), (62, true), (55, false), (358, true), (364, true)] else
  bif i == 1171 then [(315, true), (304, false), (52, true), (56, false), (61, false), (41, false)] else
  bif i == 1172 then [(26, true), (36, false), (173, true), (138, true), (200, true), (28, false), (29, false)] else
  bif i == 1173 then [(63, true), (58, false), (60, false), (354, true), (56, false)] else
  bif i == 1174 then [(136, true), (207, false), (176, true), (222, true), (223, true)] else
  bif i == 1175 then [(207, false), (219, true), (439, false)] else
  []

noncomputable def databaseRLLRLLRR (i : Nat) : Clause :=
  bif i == 1176 then [(137, true), (106, false), (18, false), (23, false), (26, false), (34, false)] else
  bif i == 1177 then [(97, true), (13, false), (2, true), (18, false), (23, false)] else
  bif i == 1178 then [(138, true), (0, false), (8, true), (3, false), (97, false), (2, true), (11, true)] else
  bif i == 1179 then [(116, true), (156, true), (9, false), (12, false), (126, true), (18, false)] else
  bif i == 1180 then [(434, true), (43, true), (47, false)] else
  bif i == 1181 then [(197, true), (48, false), (44, false), (264, true), (32, false), (34, true)] else
  bif i == 1182 then [(173, true), (6, false), (11, false), (16, false), (25, true)] else
  bif i == 1183 then [(409, true), (63, true), (49, false), (57, true), (54, false), (341, false), (345, false), (46, false), (51, false), (41, false)] else
  []

noncomputable def databaseRLLRLLR (i : Nat) : Clause :=
  bif i.blt 1176 then databaseRLLRLLRL i else databaseRLLRLLRR i

noncomputable def databaseRLLRLL (i : Nat) : Clause :=
  bif i.blt 1168 then databaseRLLRLLL i else databaseRLLRLLR i

noncomputable def databaseRLLRLRLL (i : Nat) : Clause :=
  bif i == 1184 then [(17, true), (138, true), (13, true), (117, true), (106, false), (20, false), (108, false)] else
  bif i == 1185 then [(116, false), (12, true), (8, false), (106, false), (17, false), (138, true), (13, true), (20, false)] else
  bif i == 1186 then [(120, false), (127, true), (12, true), (138, true), (108, false), (15, false), (20, false)] else
  bif i == 1187 then [(22, false), (9, false), (4, true), (80, true), (7, false), (17, false), (106, false), (12, false), (138, true)] else
  bif i == 1188 then [(164, false), (175, true), (22, true), (16, false), (14, false), (18, true), (17, false), (12, false), (15, false)] else
  bif i == 1189 then [(3, false), (83, false), (7, false), (97, true), (15, false), (9, false), (12, false)] else
  bif i == 1190 then [(83, false), (7, false), (97, true), (15, false), (9, false), (12, false)] else
  bif i == 1191 then [(137, true), (15, true), (7, false), (106, false), (19, false)] else
  []

noncomputable def databaseRLLRLRLR (i : Nat) : Clause :=
  bif i == 1192 then [(120, false), (11, true), (138, true), (106, false), (14, false), (108, false), (7, true)] else
  bif i == 1193 then [(120, true), (25, false), (19, false), (22, false), (15, true)] else
  bif i == 1194 then [(138, true), (120, false), (106, false), (14, false), (17, false), (108, false), (7, true)] else
  bif i == 1195 then [(44, true), (48, false), (39, false), (43, true), (277, true), (36, false), (41, true)] else
  bif i == 1196 then [(57, true), (409, true), (53, false), (56, true)] else
  bif i == 1197 then [(63, false), (396, true), (58, false), (57, false), (53, false), (45, false), (51, false)] else
  bif i == 1198 then [(282, true), (40, false), (261, false), (41, true), (49, false), (46, false)] else
  bif i == 1199 then [(30, true), (190, true), (200, false), (31, true), (220, true), (29, true)] else
  []

noncomputable def databaseRLLRLRL (i : Nat) : Clause :=
  bif i.blt 1192 then databaseRLLRLRLL i else databaseRLLRLRLR i

noncomputable def databaseRLLRLRRL (i : Nat) : Clause :=
  bif i == 1200 then [(17, false), (12, false), (32, false), (173, true), (27, false)] else
  bif i == 1201 then [(156, true), (25, false), (10, false), (21, true), (117, true), (30, false)] else
  bif i == 1202 then [(15, true), (18, false), (13, true), (137, true)] else
  bif i == 1203 then [(18, false), (13, true), (21, true), (23, false), (137, true), (27, false), (175, true), (30, false)] else
  bif i == 1204 then [(120, false), (15, false), (18, true), (21, true), (23, false), (137, true), (27, false), (175, true)] else
  bif i == 1205 then [(20, true), (15, false), (18, true), (21, true), (23, false), (137, true), (27, false), (175, true)] else
  bif i == 1206 then [(15, false), (13, true), (21, true), (23, false), (137, true), (27, false), (175, true), (30, false)] else
  bif i == 1207 then [(13, true), (21, true), (23, false), (137, true), (27, false), (175, true), (30, false)] else
  []

noncomputable def databaseRLLRLRRR (i : Nat) : Clause :=
  bif i == 1208 then [(104, true), (12, false), (16, false), (97, true), (23, false), (30, false)] else
  bif i == 1209 then [(9, false), (15, true), (97, true), (23, false), (137, true), (30, false)] else
  bif i == 1210 then [(9, false), (13, false), (21, false), (23, false), (137, true), (30, false)] else
  bif i == 1211 then [(17, true), (9, true), (5, false), (21, false), (137, true)] else
  bif i == 1212 then [(16, true), (20, false), (97, true), (137, true)] else
  bif i == 1213 then [(10, true), (16, false), (9, true), (21, false), (137, true)] else
  bif i == 1214 then [(120, false), (16, false), (108, false), (21, false), (137, true)] else
  bif i == 1215 then [(16, true), (104, true), (13, true), (21, false), (137, true), (28, false)] else
  []

noncomputable def databaseRLLRLRR (i : Nat) : Clause :=
  bif i.blt 1208 then databaseRLLRLRRL i else databaseRLLRLRRR i

noncomputable def databaseRLLRLR (i : Nat) : Clause :=
  bif i.blt 1200 then databaseRLLRLRL i else databaseRLLRLRR i

noncomputable def databaseRLLRL (i : Nat) : Clause :=
  bif i.blt 1184 then databaseRLLRLL i else databaseRLLRLR i

noncomputable def databaseRLLRRLLL (i : Nat) : Clause :=
  bif i == 1216 then [(108, true), (13, true), (21, false), (137, true), (28, false)] else
  bif i == 1217 then [(3, true), (14, false), (97, true), (21, false), (28, false)] else
  bif i == 1218 then [(0, true), (10, false), (14, false), (97, true), (137, true)] else
  bif i == 1219 then [(9, true), (14, false), (13, false), (137, true)] else
  bif i == 1220 then [(9, false), (14, true), (13, false), (21, false), (137, true)] else
  bif i == 1221 then [(15, false), (96, true), (120, false), (21, true), (157, true), (137, true)] else
  bif i == 1222 then [(116, false), (9, true), (13, false), (21, true), (157, true), (23, true), (137, true), (163, false), (175, true)] else
  bif i == 1223 then [(116, true), (9, false), (13, false), (21, true), (157, true), (137, true)] else
  []

noncomputable def databaseRLLRRLLR (i : Nat) : Clause :=
  bif i == 1224 then [(15, false), (112, true), (116, false), (126, true), (97, true), (21, true), (157, true), (23, true), (137, true), (163, false), (175, true)] else
  bif i == 1225 then [(64, true), (62, true), (409, true), (41, false), (52, false), (11, false), (26, false), (30, false)] else
  bif i == 1226 then [(53, true), (310, true), (52, true), (64, true), (54, true), (436, true), (46, true), (282, false)] else
  bif i == 1227 then [(298, false), (317, true), (283, false), (54, true), (437, true)] else
  bif i == 1228 then [(315, true), (50, true), (54, true), (46, true)] else
  bif i == 1229 then [(77, false), (4, true), (10, false), (97, true), (20, false), (15, false)] else
  bif i == 1230 then [(436, true), (283, false), (66, true), (297, false), (300, true)] else
  bif i == 1231 then [(62, false), (59, false), (66, true), (61, false), (57, false), (56, false), (375, true), (397, true), (52, false)] else
  []

noncomputable def databaseRLLRRLL (i : Nat) : Clause :=
  bif i.blt 1224 then databaseRLLRRLLL i else databaseRLLRRLLR i

noncomputable def databaseRLLRRLRL (i : Nat) : Clause :=
  bif i == 1232 then [(59, false), (66, true), (57, false), (408, true), (52, false)] else
  bif i == 1233 then [(66, true), (57, false), (408, true), (52, false)] else
  bif i == 1234 then [(59, true), (408, true), (300, true)] else
  bif i == 1235 then [(396, true), (59, false), (66, false), (61, false), (354, true), (57, false), (56, false), (51, false)] else
  bif i == 1236 then [(408, true), (300, true)] else
  bif i == 1237 then [(18, false), (175, true), (22, true), (15, false), (12, false), (2, false), (10, false), (116, false), (6, false), (137, true), (21, true)] else
  bif i == 1238 then [(16, true), (438, false), (6, false), (137, true), (21, true), (196, false)] else
  bif i == 1239 then [(167, true), (12, false), (207, true), (220, true), (22, true), (151, false), (16, false), (21, true), (196, false)] else
  []

noncomputable def databaseRLLRRLRR (i : Nat) : Clause :=
  bif i == 1240 then [(157, false), (220, true), (22, true), (196, false)] else
  bif i == 1241 then [(167, true), (19, false), (207, true), (220, true), (22, true), (151, false), (16, false), (137, true), (21, true), (36, true)] else
  bif i == 1242 then [(220, true), (22, true), (18, true), (16, false), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1243 then [(22, true), (18, true), (438, false), (222, true), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1244 then [(136, true), (22, false), (176, true), (222, true)] else
  bif i == 1245 then [(97, true), (126, true), (12, false), (116, true), (220, true), (11, false), (22, false), (18, true), (21, true), (196, false)] else
  bif i == 1246 then [(12, false), (116, true), (220, true), (22, false), (18, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1247 then [(126, true), (12, true), (17, false), (15, false), (175, true), (11, false), (18, true), (137, true), (21, true)] else
  []

noncomputable def databaseRLLRRLR (i : Nat) : Clause :=
  bif i.blt 1240 then databaseRLLRRLRL i else databaseRLLRRLRR i

noncomputable def databaseRLLRRL (i : Nat) : Clause :=
  bif i.blt 1232 then databaseRLLRRLL i else databaseRLLRRLR i

noncomputable def databaseRLLRRRLL (i : Nat) : Clause :=
  bif i == 1248 then [(116, true), (220, true), (22, false), (18, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1249 then [(106, false), (116, false), (175, true), (22, false), (18, true), (16, false), (137, true), (21, true)] else
  bif i == 1250 then [(17, true), (116, false), (220, true), (22, false), (18, true), (16, false), (137, true), (21, true), (36, true)] else
  bif i == 1251 then [(18, true), (438, false), (222, true), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1252 then [(17, false), (116, false), (22, false), (97, true), (137, true)] else
  bif i == 1253 then [(12, false), (17, true), (116, false), (175, true), (18, false), (6, false), (137, true), (21, true)] else
  bif i == 1254 then [(116, false), (175, true), (22, false), (18, false), (6, false), (137, true), (21, true)] else
  bif i == 1255 then [(106, false), (14, true), (151, false), (17, false), (15, false), (220, true), (22, false), (18, false), (137, true), (21, true)] else
  []

noncomputable def databaseRLLRRRLR (i : Nat) : Clause :=
  bif i == 1256 then [(206, true), (12, false), (17, false), (22, false), (196, false)] else
  bif i == 1257 then [(22, false), (18, false), (438, false), (222, true), (6, false), (137, true), (21, true), (196, false)] else
  bif i == 1258 then [(220, true), (12, false), (116, true), (22, true), (18, false), (16, false), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1259 then [(12, false), (116, true), (438, false), (222, true), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1260 then [(116, true), (438, false), (222, true), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1261 then [(12, true), (157, true), (175, true), (116, false), (18, false), (6, false), (137, true), (21, true)] else
  bif i == 1262 then [(15, false), (17, false), (157, true), (116, false), (18, false), (16, false), (137, true), (21, true)] else
  bif i == 1263 then [(20, false), (15, true), (12, false), (175, true), (116, false), (22, true), (18, false), (16, false), (137, true), (153, false)] else
  []

noncomputable def databaseRLLRRRL (i : Nat) : Clause :=
  bif i.blt 1256 then databaseRLLRRRLL i else databaseRLLRRRLR i

noncomputable def databaseRLLRRRRL (i : Nat) : Clause :=
  bif i == 1264 then [(438, false), (222, true), (6, false), (137, true), (173, false), (21, true), (36, true)] else
  bif i == 1265 then [(15, false), (20, false), (19, false), (12, false), (116, false), (137, true)] else
  bif i == 1266 then [(87, true), (10, false), (16, false), (19, false), (116, false), (137, true)] else
  bif i == 1267 then [(87, false), (20, false), (19, false), (156, false), (12, false), (221, true), (116, false), (22, true), (137, true), (196, false)] else
  bif i == 1268 then [(157, true), (18, true), (12, false), (221, true), (116, false), (22, true), (137, true), (21, true), (196, false)] else
  bif i == 1269 then [(10, true), (20, false), (12, false), (116, false), (137, true)] else
  bif i == 1270 then [(24, true), (157, false), (221, true), (159, false), (36, true)] else
  bif i == 1271 then [(28, true), (157, false), (221, true), (22, true), (36, true)] else
  []

noncomputable def databaseRLLRRRRR (i : Nat) : Clause :=
  bif i == 1272 then [(20, false), (28, false), (24, false), (12, false), (97, true), (137, true)] else
  bif i == 1273 then [(206, true), (16, false), (20, true), (24, false), (18, true), (176, true), (116, false), (22, true), (137, true), (21, true), (36, true)] else
  bif i == 1274 then [(16, false), (20, true), (157, false), (18, true), (221, true), (116, false), (22, true), (137, true), (21, true), (36, true)] else
  bif i == 1275 then [(175, true), (15, false), (7, false), (20, true), (24, false), (207, true), (157, false), (18, true), (116, false), (22, true), (137, true), (21, true), (36, true)] else
  bif i == 1276 then [(18, true), (12, false), (221, true), (116, false), (22, true), (137, true), (21, true), (36, true)] else
  bif i == 1277 then [(157, false), (18, false), (12, false), (221, true), (116, false), (22, true), (6, false), (137, true), (36, true)] else
  bif i == 1278 then [(24, false), (19, false), (18, false), (12, false), (116, false), (6, false), (137, true)] else
  bif i == 1279 then [(14, false), (13, false), (8, false), (24, true), (19, false), (169, true), (18, false), (12, false), (97, true), (22, true), (6, false), (137, true)] else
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
  bif i == 1280 then [(14, true), (19, false), (157, true), (116, false), (137, true), (21, true)] else
  bif i == 1281 then [(8, false), (14, false), (19, false), (169, true), (18, false), (12, false), (116, false), (22, true), (6, false), (137, true)] else
  bif i == 1282 then [(20, true), (157, true), (18, false), (12, false), (176, true), (116, false), (22, true), (6, false), (137, true), (21, true)] else
  bif i == 1283 then [(12, false), (221, true), (116, false), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1284 then [(157, false), (23, true), (221, true), (22, true), (36, true)] else
  bif i == 1285 then [(18, false), (221, true), (116, false), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1286 then [(116, false), (22, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1287 then [(157, true), (13, false), (97, true), (18, true), (116, true), (137, true), (21, true)] else
  []

noncomputable def databaseRLRLLLLR (i : Nat) : Clause :=
  bif i == 1288 then [(20, false), (28, false), (24, false), (14, true), (97, true), (15, false), (137, true)] else
  bif i == 1289 then [(106, false), (20, true), (24, false), (157, false), (13, false), (92, true), (18, true), (221, true), (16, false), (17, false), (15, false), (159, false), (6, false), (137, true), (21, true), (196, false)] else
  bif i == 1290 then [(13, false), (97, true), (18, true), (221, true), (116, true), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1291 then [(19, true), (20, true), (18, true), (221, true), (22, true), (21, true), (196, false)] else
  bif i == 1292 then [(120, false), (19, false), (23, false), (97, true), (15, false), (6, false), (137, true)] else
  bif i == 1293 then [(11, false), (14, false), (19, false), (23, false), (97, true), (116, true)] else
  bif i == 1294 then [(7, true), (11, true), (13, true), (88, true), (16, false), (137, true)] else
  bif i == 1295 then [(109, true), (14, false), (19, false), (189, true), (23, false), (24, false), (97, true), (116, true)] else
  []

noncomputable def databaseRLRLLLL (i : Nat) : Clause :=
  bif i.blt 1288 then databaseRLRLLLLL i else databaseRLRLLLLR i

noncomputable def databaseRLRLLLRL (i : Nat) : Clause :=
  bif i == 1296 then [(19, false), (189, true), (23, false), (24, false), (13, true), (97, true), (116, true), (6, false), (137, true)] else
  bif i == 1297 then [(157, false), (97, true), (18, true), (221, true), (116, true), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1298 then [(11, false), (14, false), (20, false), (19, false), (97, true), (221, true), (156, false), (17, false), (15, false), (22, true), (137, true), (196, false)] else
  bif i == 1299 then [(97, true), (18, true), (221, true), (116, true), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1300 then [(20, false), (19, false), (77, false), (125, true), (221, true), (156, false), (15, false), (22, true), (98, true), (36, true)] else
  bif i == 1301 then [(19, false), (77, false), (125, true), (221, true), (151, false), (15, false), (22, true), (98, true), (21, true), (36, true)] else
  bif i == 1302 then [(18, true), (221, true), (116, true), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1303 then [(23, false), (9, true), (20, false), (14, true), (18, false), (15, false), (137, true)] else
  []

noncomputable def databaseRLRLLLRR (i : Nat) : Clause :=
  bif i == 1304 then [(24, true), (23, true), (221, true), (156, false), (22, true), (36, true)] else
  bif i == 1305 then [(20, false), (11, false), (18, false), (221, true), (156, false), (16, false), (17, false), (15, false), (22, true), (6, false), (137, true), (36, true)] else
  bif i == 1306 then [(87, false), (24, false), (11, false), (14, true), (18, false), (6, false), (137, true)] else
  bif i == 1307 then [(11, false), (18, false), (221, true), (151, false), (16, false), (17, false), (15, false), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1308 then [(12, false), (106, false), (18, false), (221, true), (151, false), (15, false), (159, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1309 then [(221, true), (116, true), (22, true), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1310 then [(24, true), (96, true), (136, true), (222, true), (36, true)] else
  bif i == 1311 then [(96, true), (221, false), (16, false), (17, false), (437, false), (36, true)] else
  []

noncomputable def databaseRLRLLLR (i : Nat) : Clause :=
  bif i.blt 1304 then databaseRLRLLLRL i else databaseRLRLLLRR i

noncomputable def databaseRLRLLL (i : Nat) : Clause :=
  bif i.blt 1296 then databaseRLRLLLL i else databaseRLRLLLR i

noncomputable def databaseRLRLLRLL (i : Nat) : Clause :=
  bif i == 1312 then [(22, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1313 then [(136, true), (22, false)] else
  bif i == 1314 then [(104, true), (26, true), (27, true), (34, false), (5, false), (12, false), (116, true), (221, true), (22, false), (6, false), (196, false)] else
  bif i == 1315 then [(26, true), (32, false), (34, false), (7, true), (12, false), (116, true), (221, true), (22, false), (6, false), (137, true), (21, true), (196, false)] else
  bif i == 1316 then [(200, true), (7, true), (12, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1317 then [(20, false), (7, true), (12, false), (116, true), (22, false), (137, true)] else
  bif i == 1318 then [(2, false), (12, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1319 then [(7, true), (12, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  []

noncomputable def databaseRLRLLRLR (i : Nat) : Clause :=
  bif i == 1320 then [(10, true), (7, false), (12, false), (17, false), (22, false), (137, true)] else
  bif i == 1321 then [(97, true), (20, false), (10, false), (77, false), (12, false), (116, true), (22, false), (6, false)] else
  bif i == 1322 then [(20, false), (10, false), (77, false), (12, false), (116, true), (22, false), (6, false), (137, true)] else
  bif i == 1323 then [(12, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1324 then [(2, true), (7, false), (106, false), (6, false), (137, true)] else
  bif i == 1325 then [(77, false), (7, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1326 then [(9, false), (77, true), (7, false), (97, true), (10, false), (6, false)] else
  bif i == 1327 then [(180, false), (207, true), (29, true), (36, true)] else
  []

noncomputable def databaseRLRLLRL (i : Nat) : Clause :=
  bif i.blt 1320 then databaseRLRLLRLL i else databaseRLRLLRLR i

noncomputable def databaseRLRLLRRL (i : Nat) : Clause :=
  bif i == 1328 then [(20, true), (29, true), (13, false), (96, true), (10, false), (151, false), (16, false), (15, false), (221, true), (22, false), (137, true), (21, true), (36, true)] else
  bif i == 1329 then [(7, false), (116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1330 then [(116, true), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1331 then [(106, false), (437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1332 then [(31, true), (180, false), (18, true), (104, true), (14, false), (9, false), (20, true), (12, false), (16, false), (97, true), (221, true), (21, true), (36, true)] else
  bif i == 1333 then [(126, true), (12, false), (116, false), (221, true), (22, false), (137, true), (21, true), (36, true)] else
  bif i == 1334 then [(437, false), (6, false), (137, true), (21, true), (36, true)] else
  bif i == 1335 then [(315, true), (53, true), (40, false), (46, true), (292, false), (26, false), (33, false)] else
  []

noncomputable def databaseRLRLLRRR (i : Nat) : Clause :=
  bif i == 1336 then [(49, true), (38, false), (34, false), (47, true), (42, false), (293, true), (297, true)] else
  bif i == 1337 then [(304, true), (409, true), (58, true)] else
  bif i == 1338 then [(54, false), (51, true), (46, false), (58, true), (282, false), (292, true), (435, true)] else
  bif i == 1339 then [(283, false), (58, true), (330, true), (288, false), (435, true)] else
  bif i == 1340 then [(47, false), (346, false), (52, false), (409, true), (53, false), (57, false)] else
  bif i == 1341 then [(47, false), (52, false), (57, false), (53, false), (50, false), (409, true), (58, true)] else
  bif i == 1342 then [(346, false), (52, false), (57, false), (55, false), (53, false), (49, false), (409, true)] else
  bif i == 1343 then [(57, false), (55, false), (53, false), (309, true), (49, false), (50, false), (409, true), (58, true)] else
  []

noncomputable def databaseRLRLLRR (i : Nat) : Clause :=
  bif i.blt 1336 then databaseRLRLLRRL i else databaseRLRLLRRR i

noncomputable def databaseRLRLLR (i : Nat) : Clause :=
  bif i.blt 1328 then databaseRLRLLRL i else databaseRLRLLRR i

noncomputable def databaseRLRLL (i : Nat) : Clause :=
  bif i.blt 1312 then databaseRLRLLL i else databaseRLRLLR i

noncomputable def databaseRLRLRLLL (i : Nat) : Clause :=
  bif i == 1344 then [(305, true), (309, true), (49, false), (50, false), (54, true), (409, true), (58, true)] else
  bif i == 1345 then [(343, true), (61, false), (357, true), (55, false), (52, false)] else
  bif i == 1346 then [(67, true), (396, true), (378, true), (61, false), (56, false), (51, false)] else
  bif i == 1347 then [(63, true), (364, true), (64, true), (341, false)] else
  bif i == 1348 then [(33, true), (34, true), (207, true), (43, false), (59, false), (51, false)] else
  bif i == 1349 then [(116, false), (20, false), (137, true), (15, false)] else
  bif i == 1350 then [(265, true), (38, true), (39, true), (28, false), (31, false), (259, false), (34, false)] else
  bif i == 1351 then [(46, false), (14, true), (12, false), (138, true), (109, false), (16, false), (97, true), (196, true), (26, false), (24, false)] else
  []

noncomputable def databaseRLRLRLLR (i : Nat) : Clause :=
  bif i == 1352 then [(281, false), (56, true), (48, false), (330, true), (435, true), (315, false), (53, true), (55, true), (296, false), (45, false)] else
  bif i == 1353 then [(364, true), (65, true), (38, false), (397, true), (57, true), (52, false), (54, false), (56, true), (45, false)] else
  bif i == 1354 then [(40, true), (281, true), (37, false), (42, true)] else
  bif i == 1355 then [(16, false), (22, false), (121, true), (116, false), (19, false), (20, false), (18, false), (25, false)] else
  bif i == 1356 then [(43, true), (276, true), (42, true), (33, false), (29, false), (37, false)] else
  bif i == 1357 then [(314, false), (435, true), (283, false), (43, false)] else
  bif i == 1358 then [(48, true), (300, true), (435, true), (46, false), (283, false), (43, false)] else
  bif i == 1359 then [(22, false), (137, true), (33, false), (44, false), (55, false)] else
  []

noncomputable def databaseRLRLRLL (i : Nat) : Clause :=
  bif i.blt 1352 then databaseRLRLRLLL i else databaseRLRLRLLR i

noncomputable def databaseRLRLRLRL (i : Nat) : Clause :=
  bif i == 1360 then [(157, false), (27, true), (35, false), (175, true), (221, true), (32, false), (22, true)] else
  bif i == 1361 then [(13, true), (137, true), (18, false), (20, false)] else
  bif i == 1362 then [(15, true), (137, true), (175, true), (18, false), (20, false), (153, false), (22, true)] else
  bif i == 1363 then [(24, false), (12, false), (15, false), (137, true), (18, false), (20, false)] else
  bif i == 1364 then [(137, true), (168, true), (175, true), (18, false), (20, false), (21, true), (157, true), (22, true)] else
  bif i == 1365 then [(10, false), (13, false), (97, true), (23, false), (25, false), (15, false), (18, false), (20, false)] else
  bif i == 1366 then [(434, true), (37, true), (280, false)] else
  bif i == 1367 then [(17, false), (24, true), (12, false), (25, true), (175, true), (26, true), (2, false), (7, false)] else
  []

noncomputable def databaseRLRLRLRR (i : Nat) : Clause :=
  bif i == 1368 then [(11, true), (127, true), (138, true), (12, false), (17, true), (104, false)] else
  bif i == 1369 then [(37, true), (434, true)] else
  bif i == 1370 then [(259, false), (434, true), (44, false)] else
  bif i == 1371 then [(409, true), (49, false), (47, false), (300, true), (57, false), (51, false), (56, false), (55, false), (362, false), (54, false), (46, false)] else
  bif i == 1372 then [(73, true), (74, true), (66, false), (67, true), (64, false), (397, true)] else
  bif i == 1373 then [(390, true), (73, false), (74, true), (69, false)] else
  bif i == 1374 then [(47, false), (397, true), (379, true), (354, true), (59, false), (52, false), (51, false), (57, false), (56, false), (55, false), (54, false)] else
  bif i == 1375 then [(378, true), (67, true), (62, false), (59, false), (56, false)] else
  []

noncomputable def databaseRLRLRLR (i : Nat) : Clause :=
  bif i.blt 1368 then databaseRLRLRLRL i else databaseRLRLRLRR i

noncomputable def databaseRLRLRL (i : Nat) : Clause :=
  bif i.blt 1360 then databaseRLRLRLL i else databaseRLRLRLR i

noncomputable def databaseRLRLRRLL (i : Nat) : Clause :=
  bif i == 1376 then [(136, true), (21, false), (20, false)] else
  bif i == 1377 then [(305, true), (408, true)] else
  bif i == 1378 then [(156, false), (219, true), (18, false), (10, false), (15, false), (20, false)] else
  bif i == 1379 then [(26, false), (188, true), (21, false), (11, false), (16, false)] else
  bif i == 1380 then [(188, true), (23, false), (24, true), (21, false), (168, true), (11, false), (10, false), (116, true), (20, false)] else
  bif i == 1381 then [(23, false), (24, true), (21, false), (219, true), (11, false), (10, false), (116, true), (20, false)] else
  bif i == 1382 then [(21, false), (219, true), (18, false), (106, true), (10, false), (116, true), (20, false)] else
  bif i == 1383 then [(219, true), (18, false), (106, true), (10, false), (116, true), (20, false)] else
  []

noncomputable def databaseRLRLRRLR (i : Nat) : Clause :=
  bif i == 1384 then [(296, true), (42, false), (44, false), (47, true)] else
  bif i == 1385 then [(58, true), (305, true), (52, false), (56, true), (409, true)] else
  bif i == 1386 then [(66, false), (65, true), (397, true), (61, false), (56, false), (42, false), (58, false), (51, false), (50, false)] else
  bif i == 1387 then [(62, true), (66, true), (60, false), (354, true), (379, true), (409, true), (52, false), (61, false), (56, false)] else
  bif i == 1388 then [(66, true), (60, false), (57, false), (354, true), (397, true), (409, true), (52, false), (61, false), (56, false), (50, false)] else
  bif i == 1389 then [(66, true), (73, false), (67, false), (396, true), (364, true), (61, false)] else
  bif i == 1390 then [(396, true), (409, true), (300, true), (61, false), (56, false)] else
  bif i == 1391 then [(200, false), (31, true), (219, true), (25, true)] else
  []

noncomputable def databaseRLRLRRL (i : Nat) : Clause :=
  bif i.blt 1384 then databaseRLRLRRLL i else databaseRLRLRRLR i

noncomputable def databaseRLRLRRRL (i : Nat) : Clause :=
  bif i == 1392 then [(47, true), (316, true), (284, false), (292, false), (46, true), (437, true)] else
  bif i == 1393 then [(19, false), (174, true), (164, false), (35, false), (31, false), (27, false)] else
  bif i == 1394 then [(108, false), (139, true), (14, true), (16, true), (17, true), (13, true), (20, false)] else
  bif i == 1395 then [(139, true), (14, true), (16, true), (17, true), (34, true), (13, true), (20, false), (18, false), (206, true)] else
  bif i == 1396 then [(286, false), (332, true), (437, true)] else
  bif i == 1397 then [(54, true), (50, false), (55, false), (314, true), (409, true)] else
  bif i == 1398 then [(409, true), (51, true), (50, false), (314, true)] else
  bif i == 1399 then [(16, true), (157, true), (137, true), (28, false), (18, true)] else
  []

noncomputable def databaseRLRLRRRR (i : Nat) : Clause :=
  bif i == 1400 then [(137, true), (20, false), (1, false), (125, false), (116, true), (6, true)] else
  bif i == 1401 then [(14, true), (21, false), (13, true), (137, true), (16, false), (6, true)] else
  bif i == 1402 then [(43, false), (263, true), (52, true), (315, true), (48, true), (47, false), (46, false)] else
  bif i == 1403 then [(58, true), (409, true), (357, false), (54, false), (64, false)] else
  bif i == 1404 then [(51, false), (62, true), (46, false), (57, false), (56, false), (358, true), (396, true), (54, false)] else
  bif i == 1405 then [(61, true), (58, false), (358, true), (353, false), (396, true), (64, false), (341, true)] else
  bif i == 1406 then [(66, true), (61, false), (396, true), (57, false)] else
  bif i == 1407 then [(125, true), (136, true), (175, true)] else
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
  bif i == 1408 then [(208, false), (174, false), (25, false), (436, false)] else
  bif i == 1409 then [(297, false), (52, true), (283, false), (408, true), (437, true)] else
  bif i == 1410 then [(436, false), (46, false), (188, false), (192, false), (96, true), (222, false)] else
  bif i == 1411 then [(436, true), (331, false), (283, false)] else
  bif i == 1412 then [(297, false), (283, false), (408, true), (437, true)] else
  bif i == 1413 then [(43, true), (44, true), (45, true), (42, true), (73, false), (74, false), (72, false), (71, false), (58, false), (59, false), (56, false), (69, false), (68, false), (64, false), (55, true), (284, true), (61, false), (50, true), (52, true), (54, true), (53, true), (51, true), (136, true), (223, true), (225, true), (333, true)] else
  bif i == 1414 then [(296, true), (43, false), (332, false), (222, false)] else
  bif i == 1415 then [(288, true), (43, false), (332, false), (222, false)] else
  []

noncomputable def databaseRLRRLLLR (i : Nat) : Clause :=
  bif i == 1416 then [(44, true), (45, true), (42, true), (332, false), (222, false)] else
  bif i == 1417 then [(163, true), (201, true), (14, false), (108, true), (32, true), (44, false), (136, true)] else
  bif i == 1418 then [(125, true), (32, true), (185, false), (43, false), (44, false), (436, false), (222, false)] else
  bif i == 1419 then [(125, false), (185, false), (43, false), (73, false), (58, false), (136, true), (223, true)] else
  bif i == 1420 then [(43, false), (44, false), (298, true), (332, false), (222, false)] else
  bif i == 1421 then [(32, false), (297, true), (64, false), (62, false), (16, false), (17, false), (0, false), (2, false), (50, true)] else
  bif i == 1422 then [(46, false), (32, true), (44, false), (332, false), (222, false)] else
  bif i == 1423 then [(45, true), (42, true), (332, false), (222, false)] else
  []

noncomputable def databaseRLRRLLL (i : Nat) : Clause :=
  bif i.blt 1416 then databaseRLRRLLLL i else databaseRLRRLLLR i

noncomputable def databaseRLRRLLRL (i : Nat) : Clause :=
  bif i == 1424 then [(125, true), (44, false), (32, true), (31, true), (332, false), (222, false)] else
  bif i == 1425 then [(44, false), (48, false), (32, true), (31, true), (332, false), (222, false)] else
  bif i == 1426 then [(29, false), (44, true), (293, true), (283, true), (267, false), (72, false), (59, false), (57, false), (56, false), (69, false), (64, false), (15, false), (1, false), (50, true)] else
  bif i == 1427 then [(207, true), (29, true), (265, true), (48, false), (192, false), (31, true), (407, true)] else
  bif i == 1428 then [(293, true), (32, true), (42, true), (332, false), (222, false)] else
  bif i == 1429 then [(43, false), (31, true), (332, false), (222, false)] else
  bif i == 1430 then [(288, false), (32, true), (42, true), (332, false), (222, false)] else
  bif i == 1431 then [(125, false), (297, true), (264, true), (288, true), (192, false), (184, false), (332, false), (222, false)] else
  []

noncomputable def databaseRLRRLLRR (i : Nat) : Clause :=
  bif i == 1432 then [(180, true), (5, false), (297, true), (264, true), (47, false), (58, false), (57, false), (68, false), (16, false), (17, false), (50, true)] else
  bif i == 1433 then [(259, false), (169, true), (6, false), (9, false), (272, false), (283, true), (42, true), (73, false), (74, false), (71, false), (57, false), (56, false), (11, false), (22, true)] else
  bif i == 1434 then [(32, true), (42, true), (332, false), (222, false)] else
  bif i == 1435 then [(8, true), (163, false), (42, true), (332, false), (222, false)] else
  bif i == 1436 then [(25, true), (42, true), (332, false), (222, false)] else
  bif i == 1437 then [(42, true), (332, false), (222, false)] else
  bif i == 1438 then [(31, true), (190, true), (30, true), (44, false), (180, false), (74, false), (59, false), (136, true), (223, true)] else
  bif i == 1439 then [(31, false), (293, false), (47, true), (259, false), (73, false), (59, false), (55, true), (61, false), (52, true), (54, true), (53, true), (51, true), (136, true), (333, true)] else
  []

noncomputable def databaseRLRRLLR (i : Nat) : Clause :=
  bif i.blt 1432 then databaseRLRRLLRL i else databaseRLRRLLRR i

noncomputable def databaseRLRRLL (i : Nat) : Clause :=
  bif i.blt 1424 then databaseRLRRLLL i else databaseRLRRLLR i

noncomputable def databaseRLRRLRLL (i : Nat) : Clause :=
  bif i == 1440 then [(32, false), (37, true), (25, false), (332, false), (222, false)] else
  bif i == 1441 then [(31, true), (44, false), (32, true), (332, false), (222, false)] else
  bif i == 1442 then [(44, false), (37, true), (25, false), (332, false), (222, false)] else
  bif i == 1443 then [(31, false), (44, true), (37, true), (25, false), (167, false), (180, false), (42, false), (73, false), (58, false), (59, false), (56, false), (69, false), (63, false), (55, true), (61, false), (50, true), (52, true), (54, true), (53, true), (51, true), (136, true), (223, true), (333, true)] else
  bif i == 1444 then [(125, true), (184, false), (32, true), (25, false), (27, true), (42, false), (56, false), (136, true), (223, true)] else
  bif i == 1445 then [(37, true), (25, false), (332, false), (222, false)] else
  bif i == 1446 then [(125, false), (188, false), (177, true), (37, false), (26, true), (136, true), (223, true)] else
  bif i == 1447 then [(184, false), (37, false), (332, false), (222, false)] else
  []

noncomputable def databaseRLRRLRLR (i : Nat) : Clause :=
  bif i == 1448 then [(25, false), (332, false), (222, false)] else
  bif i == 1449 then [(184, true), (73, false), (72, false), (58, false), (59, false), (57, false), (56, false), (69, false), (64, false), (55, true), (61, false), (50, true), (52, true), (54, true), (53, true), (51, true), (136, true), (333, true)] else
  bif i == 1450 then [(332, false), (222, false)] else
  bif i == 1451 then [(164, false), (177, true), (125, true), (136, true)] else
  bif i == 1452 then [(33, false), (23, true), (177, true), (125, true), (136, true)] else
  bif i == 1453 then [(23, false), (185, true), (125, true), (136, true)] else
  bif i == 1454 then [(18, false), (164, true), (34, false), (6, false), (136, true)] else
  bif i == 1455 then [(43, true), (282, true), (45, true), (30, false), (31, false), (29, false), (197, true), (33, false)] else
  []

noncomputable def databaseRLRRLRL (i : Nat) : Clause :=
  bif i.blt 1448 then databaseRLRRLRLL i else databaseRLRRLRLR i

noncomputable def databaseRLRRLRRL (i : Nat) : Clause :=
  bif i == 1456 then [(222, true), (167, false), (6, false), (19, true), (20, true), (136, true), (206, false)] else
  bif i == 1457 then [(297, false), (284, false), (283, false), (437, true)] else
  bif i == 1458 then [(55, true), (51, false), (50, false), (46, true), (315, true)] else
  bif i == 1459 then [(28, true), (188, true), (25, false), (33, false)] else
  bif i == 1460 then [(68, true), (396, true), (62, true), (53, false), (358, true), (46, false)] else
  bif i == 1461 then [(374, true), (73, false), (390, true), (60, false), (53, false), (46, false)] else
  bif i == 1462 then [(173, true), (35, false), (30, false), (116, true)] else
  bif i == 1463 then [(137, true), (21, false), (13, true), (35, false), (28, false), (116, true)] else
  []

noncomputable def databaseRLRRLRRR (i : Nat) : Clause :=
  bif i == 1464 then [(51, true), (52, true), (304, false), (435, true), (296, false), (281, false)] else
  bif i == 1465 then [(282, true), (271, false), (37, true), (196, true), (34, false), (41, true)] else
  bif i == 1466 then [(48, false), (52, false), (282, true), (271, true), (196, true), (41, true)] else
  bif i == 1467 then [(316, true), (305, true), (48, true), (304, false), (47, true), (46, true), (265, true), (271, true), (196, true), (34, false)] else
  bif i == 1468 then [(281, true), (37, true), (196, true), (41, true), (34, false)] else
  bif i == 1469 then [(54, false), (49, false), (51, false), (48, false), (282, true), (45, false), (259, false), (41, true), (34, false)] else
  bif i == 1470 then [(48, true), (47, true), (46, true), (265, true), (271, true), (316, true), (196, true), (34, false)] else
  bif i == 1471 then [(39, true), (282, true), (37, true), (196, true), (41, true), (34, false)] else
  []

noncomputable def databaseRLRRLRR (i : Nat) : Clause :=
  bif i.blt 1464 then databaseRLRRLRRL i else databaseRLRRLRRR i

noncomputable def databaseRLRRLR (i : Nat) : Clause :=
  bif i.blt 1456 then databaseRLRRLRL i else databaseRLRRLRR i

noncomputable def databaseRLRRL (i : Nat) : Clause :=
  bif i.blt 1440 then databaseRLRRLL i else databaseRLRRLR i

noncomputable def databaseRLRRRLLL (i : Nat) : Clause :=
  bif i == 1472 then [(304, true), (40, false), (293, true), (39, false), (271, true), (35, false), (34, false)] else
  bif i == 1473 then [(47, true), (46, true), (39, false), (282, true), (271, true), (316, true), (196, true), (41, true), (34, false)] else
  bif i == 1474 then [(73, true), (397, true), (63, false), (74, true), (64, false)] else
  bif i == 1475 then [(65, true), (70, false), (72, false), (69, true), (379, true), (64, false)] else
  bif i == 1476 then [(66, false), (70, false), (72, false), (69, true), (379, true), (63, false), (64, false)] else
  bif i == 1477 then [(293, false), (41, true), (309, false), (45, true), (329, true)] else
  bif i == 1478 then [(164, false), (202, false), (223, true), (30, true), (180, false), (70, false), (57, false), (44, false)] else
  bif i == 1479 then [(66, true), (61, false), (69, false), (378, true), (63, false)] else
  []

noncomputable def databaseRLRRRLLR (i : Nat) : Clause :=
  bif i == 1480 then [(293, false), (329, true), (309, false), (42, true)] else
  bif i == 1481 then [(137, true), (5, true), (21, false)] else
  bif i == 1482 then [(55, false), (297, true), (47, true), (37, false), (70, false), (65, false), (73, false), (60, false), (64, false)] else
  bif i == 1483 then [(33, true), (34, true), (35, true), (36, true), (27, true), (209, true)] else
  bif i == 1484 then [(38, true), (434, true)] else
  bif i == 1485 then [(46, true), (263, true), (59, true), (180, false), (15, false), (212, true), (58, true), (33, true), (28, false), (16, false), (24, false), (23, false), (21, false), (434, true)] else
  bif i == 1486 then [(42, false), (304, false), (316, true), (46, false), (41, true), (434, true)] else
  bif i == 1487 then [(42, true), (280, false), (434, true)] else
  []

noncomputable def databaseRLRRRLL (i : Nat) : Clause :=
  bif i.blt 1480 then databaseRLRRRLLL i else databaseRLRRRLLR i

noncomputable def databaseRLRRRLRL (i : Nat) : Clause :=
  bif i == 1488 then [(47, true), (44, false), (49, true), (316, true), (280, false), (434, true)] else
  bif i == 1489 then [(44, false), (49, true), (316, true), (263, false), (434, true)] else
  bif i == 1490 then [(49, true), (316, true), (263, false), (434, true)] else
  bif i == 1491 then [(304, true), (53, false), (49, false), (263, false), (434, true)] else
  bif i == 1492 then [(341, false), (304, false), (53, false), (49, false), (374, false), (41, false), (280, false), (434, true)] else
  bif i == 1493 then [(364, false), (56, false), (358, true), (304, false), (53, false), (39, false), (374, false), (41, false), (280, false), (434, true)] else
  bif i == 1494 then [(53, false), (49, false), (374, false), (263, false), (434, true)] else
  bif i == 1495 then [(396, true), (57, false), (49, false), (67, true), (41, false)] else
  []

noncomputable def databaseRLRRRLRR (i : Nat) : Clause :=
  bif i == 1496 then [(363, true), (341, true), (53, true), (59, true), (310, true), (263, false), (434, true)] else
  bif i == 1497 then [(341, true), (316, true), (67, true), (263, false), (434, true)] else
  bif i == 1498 then [(396, false), (346, false), (51, false), (53, true), (49, false), (263, false), (434, true)] else
  bif i == 1499 then [(316, true), (67, true), (263, false), (28, false), (434, true)] else
  bif i == 1500 then [(263, false), (15, false), (28, false), (434, true)] else
  bif i == 1501 then [(46, false), (263, true), (434, true)] else
  bif i == 1502 then [(316, true), (15, false), (28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1503 then [(15, false), (28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRLRRRLR (i : Nat) : Clause :=
  bif i.blt 1496 then databaseRLRRRLRL i else databaseRLRRRLRR i

noncomputable def databaseRLRRRL (i : Nat) : Clause :=
  bif i.blt 1488 then databaseRLRRRLL i else databaseRLRRRLR i

noncomputable def databaseRLRRRRLL (i : Nat) : Clause :=
  bif i == 1504 then [(409, true), (263, true), (28, false), (434, true)] else
  bif i == 1505 then [(263, true), (28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1506 then [(32, true), (20, true), (211, true), (189, false), (66, false), (56, false), (223, true), (33, true), (34, true), (35, true), (46, false)] else
  bif i == 1507 then [(98, true), (71, false), (25, true), (66, false), (64, false), (62, false), (74, false), (61, false), (27, true), (56, false), (47, false), (126, false), (8, true), (33, true), (68, false), (69, false), (53, false), (30, true), (34, true), (35, true), (49, false), (46, false), (15, true), (21, false), (16, false), (434, true)] else
  bif i == 1508 then [(51, true), (126, false), (8, true), (33, true), (68, false), (69, false), (370, false), (304, false), (53, false), (346, false), (30, true), (35, true), (67, false), (49, false), (328, true), (41, false), (280, false), (15, true), (21, false), (16, false), (434, true)] else
  bif i == 1509 then [(98, false), (210, false), (71, false), (64, false), (62, false), (36, true), (56, false), (47, false), (9, true), (33, true), (68, false), (43, false), (185, false), (34, true), (35, true), (44, false), (41, false), (15, true), (21, false), (434, true)] else
  bif i == 1510 then [(341, true), (47, false), (51, false), (410, true), (8, true), (9, true), (5, true), (68, false), (370, false), (60, true), (45, true), (185, false), (67, false), (49, false), (58, true), (41, false), (42, false), (46, false), (15, true), (28, false), (21, false), (434, true)] else
  bif i == 1511 then [(53, false), (58, true), (28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRLRRRRLR (i : Nat) : Clause :=
  bif i == 1512 then [(341, false), (43, false), (53, true), (49, false), (58, true), (280, false), (434, true)] else
  bif i == 1513 then [(51, false), (43, false), (53, true), (58, true), (263, false), (434, true)] else
  bif i == 1514 then [(43, false), (53, true), (58, true), (263, false), (28, false), (434, true)] else
  bif i == 1515 then [(58, true), (28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1516 then [(43, true), (280, false), (434, true)] else
  bif i == 1517 then [(51, true), (310, true), (58, false), (280, false), (434, true)] else
  bif i == 1518 then [(28, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1519 then [(172, false), (96, false), (224, true), (15, true), (33, true), (64, false), (69, false), (62, false), (190, false), (47, false), (36, true), (51, false), (21, false), (434, true)] else
  []

noncomputable def databaseRLRRRRL (i : Nat) : Clause :=
  bif i.blt 1512 then databaseRLRRRRLL i else databaseRLRRRRLR i

noncomputable def databaseRLRRRRRL (i : Nat) : Clause :=
  bif i == 1520 then [(96, false), (224, true), (10, true), (15, true), (33, true), (71, false), (9, true), (64, false), (69, false), (62, false), (190, false), (47, false), (56, false), (51, false), (21, false), (434, true)] else
  bif i == 1521 then [(10, true), (15, true), (33, true), (71, false), (74, false), (64, false), (69, false), (62, false), (190, false), (47, false), (57, false), (56, false), (30, true), (51, false), (28, true), (21, false), (16, false), (24, false), (434, true)] else
  bif i == 1522 then [(10, false), (164, true), (33, true), (225, true), (74, false), (47, false), (36, true), (58, false), (34, true), (49, false), (35, true), (30, true), (43, false), (42, false), (28, true), (21, false), (434, true)] else
  bif i == 1523 then [(10, true), (33, true), (71, false), (74, false), (64, false), (68, false), (69, false), (62, false), (27, true), (47, false), (57, false), (56, false), (51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1524 then [(33, true), (71, false), (74, false), (64, false), (68, false), (69, false), (62, false), (27, true), (47, false), (57, false), (56, false), (58, false), (51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1525 then [(10, false), (25, true), (225, true), (74, false), (190, false), (36, true), (58, false), (34, true), (35, true), (43, false), (42, false), (21, false), (54, false)] else
  bif i == 1526 then [(32, true), (212, true), (25, true), (225, true), (71, false), (74, false), (63, false), (27, true), (36, true), (57, false), (56, false), (58, false), (34, true), (35, true), (30, true), (44, false), (41, false), (42, false), (28, true), (29, true), (48, false)] else
  bif i == 1527 then [(341, true), (53, true), (51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRLRRRRRR (i : Nat) : Clause :=
  bif i == 1528 then [(36, true), (126, false), (33, false), (225, true), (63, false), (64, false), (27, true), (25, true), (31, true), (61, false), (47, false), (62, false), (74, false), (58, false), (34, true), (35, true), (30, true), (43, false), (42, false), (28, true), (21, false), (16, false), (434, true)] else
  bif i == 1529 then [(138, true), (224, true), (87, false), (10, true), (36, false), (15, true), (63, false), (64, false), (27, true), (25, true), (31, true), (61, false), (47, false), (9, true), (62, false), (197, false), (30, true), (28, true), (29, true), (48, false)] else
  bif i == 1530 then [(33, false), (53, true), (51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1531 then [(53, true), (51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1532 then [(36, false), (8, true), (53, false), (30, true), (51, false), (28, true), (21, false), (434, true)] else
  bif i == 1533 then [(25, true), (173, true), (27, true), (210, false), (97, false), (9, true), (192, false), (34, true), (35, true), (30, true), (41, false), (28, true), (29, true)] else
  bif i == 1534 then [(25, false), (36, true), (47, false), (225, true), (53, false), (34, true), (49, false), (35, true), (39, false), (30, true), (43, false), (46, false), (28, true), (29, true), (434, true)] else
  bif i == 1535 then [(27, true), (25, true), (202, false), (97, false), (224, true), (9, true), (192, false), (34, true), (35, true), (30, true), (41, false), (28, true), (29, true)] else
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
  bif i == 1536 then [(51, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1537 then [(53, false), (45, true), (263, false), (44, false), (27, false), (49, false), (51, true), (434, true)] else
  bif i == 1538 then [(41, false), (345, false), (44, false), (27, false), (42, false), (49, false), (51, true), (434, true)] else
  bif i == 1539 then [(45, true), (41, true), (434, true)] else
  bif i == 1540 then [(46, true), (309, false), (43, false), (41, true), (60, true), (49, false), (51, true), (434, true)] else
  bif i == 1541 then [(43, false), (41, true), (59, true), (44, false), (60, true), (42, false), (49, false), (51, true), (434, true)] else
  bif i == 1542 then [(43, true), (434, true)] else
  bif i == 1543 then [(304, true), (410, true), (32, true), (34, true), (27, true), (66, true), (40, false), (36, true), (59, true), (341, false), (45, false), (30, true), (44, false), (49, false), (28, true), (21, false), (16, false), (434, true)] else
  []

noncomputable def databaseRRLLLLLR (i : Nat) : Clause :=
  bif i == 1544 then [(41, true), (44, false), (42, false), (49, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1545 then [(53, false), (60, false), (39, false), (263, false), (49, false), (434, true)] else
  bif i == 1546 then [(67, true), (341, true), (345, false), (263, false), (434, true)] else
  bif i == 1547 then [(65, false), (387, true), (47, false), (57, false), (56, false), (41, false), (49, false), (38, false)] else
  bif i == 1548 then [(60, false), (41, false), (44, false), (42, false), (49, false), (51, true), (434, true)] else
  bif i == 1549 then [(396, false), (409, true), (341, true), (59, true), (263, false), (362, false), (434, true)] else
  bif i == 1550 then [(55, false), (409, true), (60, true), (46, false), (49, false), (434, true)] else
  bif i == 1551 then [(36, true), (110, true), (192, false), (25, true), (58, false), (71, false), (9, true), (74, false), (56, false), (190, false), (34, true), (35, true), (41, false), (42, false), (21, false), (434, true)] else
  []

noncomputable def databaseRRLLLLL (i : Nat) : Clause :=
  bif i.blt 1544 then databaseRRLLLLLL i else databaseRRLLLLLR i

noncomputable def databaseRRLLLLRL (i : Nat) : Clause :=
  bif i == 1552 then [(33, true), (62, false), (64, false), (25, true), (61, false), (58, false), (71, false), (9, true), (74, false), (66, false), (47, false), (56, false), (27, true), (34, true), (35, true), (39, false), (41, false), (30, true), (42, false), (49, false), (28, true), (21, false), (16, false), (23, false), (434, true)] else
  bif i == 1553 then [(201, false), (211, true), (224, true), (109, false), (26, true), (62, false), (63, false), (25, true), (61, false), (47, false), (27, true), (197, false), (46, false), (39, false), (30, true), (28, true), (29, true), (16, false), (23, false), (48, false)] else
  bif i == 1554 then [(31, false), (5, true), (0, true), (32, false), (139, true), (10, true), (140, true), (62, false), (61, false), (9, true), (47, false), (46, false), (39, false), (41, false), (21, false), (23, false)] else
  bif i == 1555 then [(36, false), (33, false), (62, false), (63, false), (64, false), (61, false), (9, true), (68, false), (73, false), (74, false), (72, false), (66, false), (47, false), (56, false), (27, true), (41, false), (44, false), (42, false), (49, false), (28, true), (21, false), (16, false), (23, false), (434, true)] else
  bif i == 1556 then [(408, true), (341, true), (44, false), (42, false), (49, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1557 then [(341, true), (44, false), (42, false), (49, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1558 then [(44, false), (42, false), (49, false), (21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1559 then [(44, true), (49, false), (434, true)] else
  []

noncomputable def databaseRRLLLLRR (i : Nat) : Clause :=
  bif i == 1560 then [(42, true), (434, true)] else
  bif i == 1561 then [(280, false), (328, true), (49, true), (434, true)] else
  bif i == 1562 then [(49, true), (51, true), (434, true)] else
  bif i == 1563 then [(21, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1564 then [(58, true), (280, true), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1565 then [(280, true), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1566 then [(29, true), (225, true), (32, true), (31, true), (25, true), (71, false), (74, false), (66, false), (28, true), (63, false), (57, false), (56, false), (58, false), (27, true), (34, true), (46, false), (30, true), (44, false), (21, true), (434, true)] else
  bif i == 1567 then [(32, true), (33, false), (31, true), (71, false), (73, false), (74, false), (66, false), (28, true), (9, true), (63, false), (61, false), (47, false), (57, false), (56, false), (58, false), (27, true), (46, false), (49, false), (30, true), (44, false), (21, true), (16, false), (434, true)] else
  []

noncomputable def databaseRRLLLLR (i : Nat) : Clause :=
  bif i.blt 1560 then databaseRRLLLLRL i else databaseRRLLLLRR i

noncomputable def databaseRRLLLL (i : Nat) : Clause :=
  bif i.blt 1552 then databaseRRLLLLL i else databaseRRLLLLR i

noncomputable def databaseRRLLLRLL (i : Nat) : Clause :=
  bif i == 1568 then [(36, false), (15, true), (156, false), (96, false), (32, false), (209, false), (25, true), (64, false), (62, false), (66, false), (9, true), (47, false), (56, false), (46, false), (49, false), (23, false), (48, false)] else
  bif i == 1569 then [(15, true), (75, false), (156, false), (96, false), (32, false), (190, false), (173, false), (25, true), (64, false), (62, false), (66, false), (9, true), (47, false), (56, false), (35, true), (34, true), (46, false), (49, false), (23, false), (434, true)] else
  bif i == 1570 then [(33, false), (31, true), (58, false), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1571 then [(32, false), (31, true), (58, false), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1572 then [(31, true), (58, false), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1573 then [(190, false), (32, true), (96, false), (126, false), (31, false), (173, false), (25, true), (66, false), (63, false), (57, false), (56, false), (35, true), (34, true), (46, false), (44, false), (48, false)] else
  bif i == 1574 then [(36, false), (168, true), (156, false), (201, false), (31, false), (73, false), (62, false), (66, false), (28, true), (9, true), (61, false), (47, false), (328, false), (57, false), (56, false), (349, false), (345, false), (39, false), (46, false), (49, false), (184, false), (23, false), (37, false)] else
  bif i == 1575 then [(32, true), (96, false), (31, false), (71, false), (73, false), (74, false), (66, false), (9, true), (47, false), (328, false), (57, false), (56, false), (58, false), (27, true), (349, false), (46, false), (49, false), (30, true), (44, false), (21, true), (23, false), (434, true)] else
  []

noncomputable def databaseRRLLLRLR (i : Nat) : Clause :=
  bif i == 1576 then [(201, false), (156, false), (97, false), (0, true), (32, false), (126, false), (15, true), (31, false), (173, false), (25, true), (71, false), (189, false), (74, false), (47, false), (328, false), (57, false), (56, false), (58, false), (349, false), (345, false), (41, false), (46, false), (184, false), (434, true)] else
  bif i == 1577 then [(58, false), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1578 then [(167, false), (223, true), (20, true), (1, true), (72, false), (126, false), (57, false), (208, false), (87, false), (69, false), (53, false), (31, false), (27, true), (35, true), (34, true), (44, false), (21, true), (434, true)] else
  bif i == 1579 then [(31, false), (51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1580 then [(36, true), (211, true), (126, false), (173, false), (64, false), (87, false), (33, true), (189, false), (35, true), (34, true), (16, false), (48, false)] else
  bif i == 1581 then [(20, true), (167, false), (10, true), (163, false), (71, false), (62, false), (64, false), (8, true), (47, false), (33, true), (9, true), (57, false), (209, false), (31, true), (180, false), (197, false), (30, true), (21, true), (24, false), (434, true)] else
  bif i == 1582 then [(36, false), (71, false), (25, true), (62, false), (64, false), (66, false), (56, false), (8, true), (47, false), (33, true), (9, true), (57, false), (209, false), (31, true), (180, false), (197, false), (46, false), (49, false), (30, true), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1583 then [(61, false), (9, true), (57, false), (209, false), (31, true), (58, true), (180, false), (349, false), (35, true), (41, false), (59, true), (39, false), (34, true), (280, false), (51, true), (362, false), (49, false), (30, true), (16, false), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLLRL (i : Nat) : Clause :=
  bif i.blt 1576 then databaseRRLLLRLL i else databaseRRLLLRLR i

noncomputable def databaseRRLLLRRL (i : Nat) : Clause :=
  bif i == 1584 then [(357, false), (58, true), (59, true), (280, false), (51, true), (434, true)] else
  bif i == 1585 then [(51, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1586 then [(116, true), (19, false), (202, false), (225, true), (31, true), (27, true), (71, false), (25, true), (57, false), (30, true), (21, true), (43, false)] else
  bif i == 1587 then [(126, false), (36, true), (189, false), (173, false), (87, false), (64, false), (33, true), (35, true), (34, true), (16, false), (48, false)] else
  bif i == 1588 then [(36, true), (31, true), (27, true), (71, false), (25, true), (87, false), (47, false), (64, false), (9, true), (33, true), (57, false), (35, true), (34, true), (263, false), (49, false), (30, true), (21, true), (16, false), (434, true)] else
  bif i == 1589 then [(15, false), (211, true), (31, true), (27, true), (71, false), (201, false), (57, false), (263, false), (30, true), (434, true)] else
  bif i == 1590 then [(190, false), (15, true), (10, true), (173, false), (96, false), (62, false), (47, false), (64, false), (9, true), (33, true), (197, false), (48, false)] else
  bif i == 1591 then [(32, false), (28, false), (10, true), (36, false), (180, false), (31, true), (71, false), (25, true), (62, false), (47, false), (64, false), (8, true), (9, true), (33, true), (57, false), (197, false), (46, false), (30, true), (21, true), (16, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLLRRR (i : Nat) : Clause :=
  bif i == 1592 then [(58, true), (61, false), (357, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1593 then [(87, false), (33, true), (10, true), (36, false), (190, false), (27, true), (31, true), (64, false), (57, false), (71, false), (9, true), (25, true), (62, false), (72, false), (47, false), (197, false), (30, true), (21, true), (16, false), (434, true)] else
  bif i == 1594 then [(33, true), (10, true), (36, false), (190, false), (27, true), (31, true), (64, false), (57, false), (71, false), (9, true), (25, true), (62, false), (72, false), (47, false), (197, false), (46, false), (30, true), (21, true), (16, false), (434, true)] else
  bif i == 1595 then [(175, false), (225, true), (209, false), (185, false), (64, false), (28, true), (62, false), (47, false), (197, false), (49, false), (434, true)] else
  bif i == 1596 then [(174, true), (26, true), (25, true), (21, true), (16, false)] else
  bif i == 1597 then [(26, true), (175, true), (15, true), (33, false), (10, true), (36, false), (190, false), (63, false), (64, false), (9, true), (25, true), (62, false), (72, false), (47, false), (61, false), (197, false), (21, true), (16, false), (434, true)] else
  bif i == 1598 then [(167, false), (87, false), (175, true), (15, true), (33, false), (126, false), (36, false), (27, true), (31, true), (63, false), (104, false), (173, false), (28, true), (72, false), (47, false), (61, false), (200, false), (30, true), (21, true), (434, true)] else
  bif i == 1599 then [(174, true), (167, true), (87, false), (15, true), (33, false), (10, true), (27, true), (31, true), (63, false), (64, false), (28, true), (9, true), (25, true), (62, false), (47, false), (61, false), (197, false), (30, true), (21, true), (434, true)] else
  []

noncomputable def databaseRRLLLRR (i : Nat) : Clause :=
  bif i.blt 1592 then databaseRRLLLRRL i else databaseRRLLLRRR i

noncomputable def databaseRRLLLR (i : Nat) : Clause :=
  bif i.blt 1584 then databaseRRLLLRL i else databaseRRLLLRR i

noncomputable def databaseRRLLL (i : Nat) : Clause :=
  bif i.blt 1568 then databaseRRLLLL i else databaseRRLLLR i

noncomputable def databaseRRLLRLLL (i : Nat) : Clause :=
  bif i == 1600 then [(36, false), (27, true), (63, false), (64, false), (57, false), (71, false), (28, true), (9, true), (25, true), (62, false), (72, false), (47, false), (61, false), (197, false), (51, false), (49, false), (30, true), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1601 then [(174, false), (210, false), (36, true), (185, false), (64, false), (163, false), (28, true), (62, false), (47, false), (35, true), (34, true), (49, false), (21, true), (434, true)] else
  bif i == 1602 then [(137, true), (97, true), (15, true), (22, false)] else
  bif i == 1603 then [(167, true), (157, true), (36, true), (27, true), (31, true), (64, false), (57, false), (71, false), (28, true), (9, true), (409, true), (25, true), (62, false), (349, false), (47, false), (341, false), (61, false), (59, true), (35, true), (34, true), (41, false), (30, true), (21, true), (16, false), (434, true)] else
  bif i == 1604 then [(61, false), (357, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1605 then [(357, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1606 then [(53, true), (315, true), (39, false), (51, false), (434, true)] else
  bif i == 1607 then [(57, true), (357, false), (59, true), (39, false), (51, false), (434, true)] else
  []

noncomputable def databaseRRLLRLLR (i : Nat) : Clause :=
  bif i == 1608 then [(31, false), (138, true), (64, false), (36, true), (188, false), (47, false), (87, false), (9, true), (69, false), (53, false), (57, false), (35, true), (39, false), (34, true), (44, false), (16, false), (23, false), (434, true)] else
  bif i == 1609 then [(25, false), (71, false), (64, false), (56, false), (74, false), (27, true), (47, false), (53, false), (39, false), (34, true), (51, false), (49, false), (30, true), (434, true)] else
  bif i == 1610 then [(58, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1611 then [(33, true), (225, true), (31, false), (25, true), (189, false), (9, true), (71, false), (56, false), (74, false), (47, false), (64, false), (62, false), (58, false), (35, true), (34, true), (51, false), (21, true), (16, false), (24, false), (434, true)] else
  bif i == 1612 then [(106, false), (10, true), (174, false), (138, true), (33, false), (15, true), (28, true), (36, true), (9, true), (47, false), (64, false), (62, false), (35, true), (34, true), (49, false), (184, false), (23, false), (24, false), (434, true)] else
  bif i == 1613 then [(164, false), (157, false), (97, true), (15, true), (209, false)] else
  bif i == 1614 then [(138, true), (33, false), (15, true), (31, false), (25, true), (209, false), (28, true), (36, true), (9, true), (71, false), (56, false), (74, false), (47, false), (63, false), (64, false), (62, false), (58, false), (57, false), (35, true), (34, true), (41, false), (49, false), (184, false), (44, false), (21, true), (23, false), (24, false), (434, true)] else
  bif i == 1615 then [(31, false), (25, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLRLL (i : Nat) : Clause :=
  bif i.blt 1608 then databaseRRLLRLLL i else databaseRRLLRLLR i

noncomputable def databaseRRLLRLRL (i : Nat) : Clause :=
  bif i == 1616 then [(25, true), (49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1617 then [(49, false), (44, false), (16, false), (23, false), (24, false), (434, true)] else
  bif i == 1618 then [(49, true), (434, true)] else
  bif i == 1619 then [(138, true), (11, true), (25, false), (126, false), (104, false), (8, true), (116, false), (434, true)] else
  bif i == 1620 then [(56, false), (211, true), (32, true), (25, false), (47, false), (67, false), (60, true), (30, true), (51, false), (434, true)] else
  bif i == 1621 then [(25, false), (172, false), (126, false), (104, false), (8, true), (30, true), (51, false), (58, true), (116, false), (434, true)] else
  bif i == 1622 then [(36, false), (110, true), (139, true), (62, false), (87, false), (9, true), (23, false), (24, false), (434, true)] else
  bif i == 1623 then [(56, true), (21, true), (51, false), (58, true), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLRLRR (i : Nat) : Clause :=
  bif i == 1624 then [(97, true), (73, false), (74, false), (175, true), (71, false), (180, false), (64, false), (62, false), (57, false), (36, true), (56, false), (163, false), (47, false), (8, true), (69, false), (53, false), (35, true), (39, false), (34, true), (30, true), (225, true), (434, true)] else
  bif i == 1625 then [(21, true), (51, false), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1626 then [(357, false), (25, true), (64, false), (202, false), (21, false), (224, true), (8, true), (9, true), (30, true), (51, false), (58, true), (434, true)] else
  bif i == 1627 then [(25, true), (64, false), (202, false), (223, true), (21, false), (224, true), (8, true), (9, true), (30, true), (51, false), (58, true), (434, true)] else
  bif i == 1628 then [(25, false), (36, true), (212, true), (29, true), (126, false), (104, false), (8, true), (30, true), (51, false), (58, true), (116, false), (434, true)] else
  bif i == 1629 then [(64, true), (346, false), (53, false), (51, false), (434, true)] else
  bif i == 1630 then [(25, true), (21, false), (8, true), (9, true), (30, true), (51, false), (58, true), (16, true), (434, true)] else
  bif i == 1631 then [(51, false), (58, true), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLRLR (i : Nat) : Clause :=
  bif i.blt 1624 then databaseRRLLRLRL i else databaseRRLLRLRR i

noncomputable def databaseRRLLRL (i : Nat) : Clause :=
  bif i.blt 1616 then databaseRRLLRLL i else databaseRRLLRLR i

noncomputable def databaseRRLLRRLL (i : Nat) : Clause :=
  bif i == 1632 then [(46, false), (59, true), (25, false), (53, false), (51, true), (58, true), (434, true)] else
  bif i == 1633 then [(64, false), (21, false), (185, false), (25, false), (53, false), (87, false), (51, true), (58, true), (16, true), (24, false), (434, true)] else
  bif i == 1634 then [(46, true), (64, true), (53, false), (51, true), (434, true)] else
  bif i == 1635 then [(46, false), (25, false), (53, false), (51, true), (58, true), (434, true)] else
  bif i == 1636 then [(185, false), (222, true), (25, false), (53, false), (87, false), (51, true), (58, true), (16, true), (24, false), (434, true)] else
  bif i == 1637 then [(25, false), (53, false), (87, false), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1638 then [(10, true), (75, false), (11, true), (9, true), (128, true), (91, false), (22, false), (140, true), (32, false), (16, true), (42, false)] else
  bif i == 1639 then [(188, false), (222, true), (29, false), (36, true), (30, false), (21, true), (59, true), (34, true), (25, true), (53, false), (8, true), (51, true), (58, true), (16, true), (434, true)] else
  []

noncomputable def databaseRRLLRRLR (i : Nat) : Clause :=
  bif i == 1640 then [(222, true), (29, false), (184, false), (36, true), (30, false), (21, true), (59, true), (34, true), (25, true), (53, false), (8, true), (51, true), (58, true), (16, true), (434, true)] else
  bif i == 1641 then [(27, false), (47, false), (29, false), (59, true), (51, true), (58, true), (434, true)] else
  bif i == 1642 then [(46, true), (47, false), (139, true), (29, false), (30, false), (64, false), (53, false), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1643 then [(46, false), (30, false), (59, true), (53, false), (51, true), (58, true), (434, true)] else
  bif i == 1644 then [(47, true), (46, true), (53, false), (308, false), (434, true)] else
  bif i == 1645 then [(30, false), (185, true), (21, true), (64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1646 then [(46, true), (309, false), (53, false), (51, true), (434, true)] else
  bif i == 1647 then [(222, true), (208, false), (35, true), (27, true), (66, false), (56, false), (46, false), (156, false), (173, false), (34, true), (25, true), (33, true)] else
  []

noncomputable def databaseRRLLRRL (i : Nat) : Clause :=
  bif i.blt 1640 then databaseRRLLRRLL i else databaseRRLLRRLR i

noncomputable def databaseRRLLRRRL (i : Nat) : Clause :=
  bif i == 1648 then [(47, false), (156, false), (29, false), (31, false), (30, true), (173, false), (64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1649 then [(185, true), (21, true), (64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1650 then [(36, true), (74, false), (71, false), (73, false), (57, false), (56, false), (62, false), (47, false), (126, false), (189, false), (180, false), (69, false), (35, true), (30, true), (39, false), (173, false), (34, true), (64, false), (163, false), (53, false), (8, true), (225, true), (434, true)] else
  bif i == 1651 then [(46, false), (21, true), (64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1652 then [(21, true), (64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1653 then [(46, true), (21, false), (34, true), (64, false), (163, false), (53, false), (51, true), (58, true), (125, false), (23, false), (434, true)] else
  bif i == 1654 then [(36, true), (74, false), (71, false), (73, false), (57, false), (56, false), (66, false), (63, false), (62, false), (47, false), (126, false), (9, true), (61, false), (27, true), (30, true), (46, false), (21, false), (34, true), (64, false), (25, true), (53, false), (8, true), (225, true), (434, true)] else
  bif i == 1655 then [(64, false), (53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLLRRRR (i : Nat) : Clause :=
  bif i == 1656 then [(53, false), (8, true), (58, true), (23, false), (24, false), (434, true)] else
  bif i == 1657 then [(46, false), (53, true), (51, true), (328, true), (434, true)] else
  bif i == 1658 then [(53, true), (51, true), (58, true), (434, true)] else
  bif i == 1659 then [(58, true), (23, false), (24, false), (434, true)] else
  bif i == 1660 then [(21, false), (224, true), (27, true), (57, false), (69, false), (65, false), (28, true), (55, false), (47, false), (39, false), (45, false), (36, true), (225, true), (434, true)] else
  bif i == 1661 then [(29, true), (173, false), (25, true), (30, true), (126, false), (104, false), (27, true), (6, true), (65, false), (62, false), (28, true), (47, false), (305, true), (280, true), (23, false), (24, false), (434, true)] else
  bif i == 1662 then [(80, true), (32, false), (164, false), (33, false), (29, false), (128, true), (175, true), (209, false), (21, true), (104, false), (63, false), (65, false), (62, false), (55, false), (47, false), (39, false), (16, true), (434, true)] else
  bif i == 1663 then [(80, false), (26, true), (33, false), (29, false), (25, true), (209, false), (21, true), (87, false), (63, false), (73, false), (69, false), (55, false), (47, false), (39, false), (16, true), (24, false), (434, true)] else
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
  bif i == 1664 then [(33, false), (29, false), (25, true), (190, false), (185, false), (21, true), (87, false), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (55, false), (47, false), (305, true), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1665 then [(25, true), (30, true), (21, true), (27, true), (6, true), (63, false), (73, false), (69, false), (65, false), (64, false), (62, false), (28, true), (47, false), (305, true), (280, true), (23, false), (24, false), (434, true)] else
  bif i == 1666 then [(30, true), (21, true), (27, true), (6, true), (70, false), (63, false), (73, false), (69, false), (65, false), (64, false), (62, false), (28, true), (47, false), (305, true), (280, true), (23, false), (24, false), (434, true)] else
  bif i == 1667 then [(33, false), (25, false), (8, false), (30, false), (27, true), (6, true), (57, false), (70, false), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (55, false), (47, false), (60, false), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1668 then [(25, false), (8, false), (30, false), (27, true), (6, true), (57, false), (70, false), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (55, false), (47, false), (60, false), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1669 then [(33, true), (25, true), (8, false), (30, false), (21, true), (87, false), (27, true), (9, true), (73, false), (62, false), (28, true), (55, false), (47, false), (34, true), (40, false), (60, false), (45, false), (36, true), (23, false), (24, false), (434, true)] else
  bif i == 1670 then [(201, false), (80, false), (26, true), (33, false), (210, true), (25, true), (21, true), (87, false), (27, true), (63, false), (73, false), (69, false), (28, true), (55, false), (47, false), (39, false), (16, true), (24, false), (434, true)] else
  bif i == 1671 then [(209, false), (120, false), (32, false), (75, false), (3, true), (164, false), (173, false), (223, true), (155, false), (104, false), (42, false)] else
  []

noncomputable def databaseRRLRLLLR (i : Nat) : Clause :=
  bif i == 1672 then [(156, true), (33, false), (25, true), (223, true), (30, false), (21, true), (87, false), (27, true), (63, false), (73, false), (69, false), (62, false), (28, true), (55, false), (47, false), (305, true), (60, false), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1673 then [(8, false), (30, false), (27, true), (6, true), (57, false), (70, false), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (47, false), (305, true), (60, false), (280, true), (23, false), (24, false), (434, true)] else
  bif i == 1674 then [(33, false), (81, true), (25, true), (97, false), (30, false), (21, true), (87, false), (27, true), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (55, false), (47, false), (305, true), (60, false), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1675 then [(25, true), (8, true), (30, false), (21, true), (27, true), (6, true), (70, false), (63, false), (73, false), (69, false), (65, false), (62, false), (28, true), (55, false), (47, false), (305, true), (60, false), (280, true), (16, true), (24, false), (434, true)] else
  bif i == 1676 then [(46, true), (51, true), (23, false), (24, false), (434, true)] else
  bif i == 1677 then [(127, false), (175, true), (20, true), (201, false), (139, true), (33, false), (21, true), (28, true), (63, false), (61, false), (349, false), (57, false), (56, false), (47, false), (328, false), (39, false), (434, true)] else
  bif i == 1678 then [(32, false), (201, false), (209, false), (33, false), (21, true), (9, true), (349, false), (57, false), (56, false), (47, false), (328, false), (39, false), (58, false), (16, true), (434, true)] else
  bif i == 1679 then [(10, false), (32, true), (173, false), (189, false), (126, false), (71, false), (74, false), (73, false), (62, false), (63, false), (61, false), (56, false), (47, false), (35, true), (39, false), (34, true), (58, false), (225, true), (23, false), (434, true)] else
  []

noncomputable def databaseRRLRLLL (i : Nat) : Clause :=
  bif i.blt 1672 then databaseRRLRLLLL i else databaseRRLRLLLR i

noncomputable def databaseRRLRLLRL (i : Nat) : Clause :=
  bif i == 1680 then [(201, false), (209, false), (33, false), (21, true), (189, false), (9, true), (349, false), (57, false), (56, false), (47, false), (35, true), (328, false), (39, false), (34, true), (58, false), (16, true), (23, false), (434, true)] else
  bif i == 1681 then [(209, false), (33, false), (21, true), (9, true), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (58, false), (16, true), (23, false), (434, true)] else
  bif i == 1682 then [(33, false), (21, true), (9, true), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (58, false), (16, true), (23, false), (434, true)] else
  bif i == 1683 then [(164, false), (127, false), (168, true), (156, false), (201, false), (184, false), (28, true), (73, false), (349, false), (345, false), (57, false), (56, false), (47, false), (328, false), (39, false), (37, false)] else
  bif i == 1684 then [(127, false), (32, false), (33, true), (21, true), (104, false), (25, true), (71, false), (28, true), (66, false), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (116, false), (23, false), (434, true)] else
  bif i == 1685 then [(32, false), (21, true), (9, true), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (58, false), (16, true), (23, false), (434, true)] else
  bif i == 1686 then [(21, true), (9, true), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (58, false), (16, true), (23, false), (434, true)] else
  bif i == 1687 then [(156, false), (164, false), (127, false), (175, true), (29, true), (126, false), (28, true), (9, true), (61, false), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (23, false), (434, true)] else
  []

noncomputable def databaseRRLRLLRR (i : Nat) : Clause :=
  bif i == 1688 then [(26, true), (20, true), (127, false), (21, false), (126, false), (28, true), (9, true), (72, false), (63, false), (61, false), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (225, true), (23, false), (434, true)] else
  bif i == 1689 then [(18, false), (201, false), (11, true), (127, false), (29, true), (104, false), (25, true), (28, true), (30, true), (63, false), (27, true), (57, false), (35, true), (41, false), (34, true), (116, false), (23, false), (434, true)] else
  bif i == 1690 then [(26, false), (127, false), (29, true), (104, false), (25, true), (71, false), (28, true), (66, false), (63, false), (27, true), (57, false), (56, false), (47, false), (46, false), (16, true), (23, false), (434, true)] else
  bif i == 1691 then [(127, false), (21, false), (28, true), (9, true), (72, false), (63, false), (61, false), (349, false), (57, false), (56, false), (47, false), (328, false), (46, false), (16, true), (23, false), (434, true)] else
  bif i == 1692 then [(51, true), (23, false), (24, false), (434, true)] else
  bif i == 1693 then [(21, false), (74, false), (71, false), (10, false), (126, false), (28, true), (9, true), (27, true), (36, true), (56, false), (110, true), (47, false), (57, false), (35, true), (34, true), (41, false), (30, true), (58, false), (225, true), (434, true)] else
  bif i == 1694 then [(25, false), (163, false), (28, true), (27, true), (36, true), (64, false), (57, false), (30, true), (51, false), (16, true), (434, true)] else
  bif i == 1695 then [(190, false), (211, true), (164, false), (21, true), (73, false), (126, false), (68, false), (36, true), (56, false), (35, true), (39, false), (34, true), (225, true), (44, false)] else
  []

noncomputable def databaseRRLRLLR (i : Nat) : Clause :=
  bif i.blt 1688 then databaseRRLRLLRL i else databaseRRLRLLRR i

noncomputable def databaseRRLRLL (i : Nat) : Clause :=
  bif i.blt 1680 then databaseRRLRLLL i else databaseRRLRLLR i

noncomputable def databaseRRLRLRLL (i : Nat) : Clause :=
  bif i == 1696 then [(56, false), (127, true), (23, false), (24, false), (434, true)] else
  bif i == 1697 then [(127, true), (23, false), (24, false), (434, true)] else
  bif i == 1698 then [(211, true), (36, true), (56, true), (23, false), (24, false), (434, true)] else
  bif i == 1699 then [(211, false), (25, true), (9, true), (341, false), (127, false), (349, false), (409, true), (59, true), (225, true), (23, false), (24, false), (42, false)] else
  bif i == 1700 then [(173, true), (36, false), (25, true), (31, true), (28, true), (27, true), (72, false), (66, false), (127, false), (30, true), (51, false), (434, true)] else
  bif i == 1701 then [(18, false), (122, true), (97, true), (36, false), (202, true), (211, true), (31, true), (27, true), (72, false), (71, false), (47, false), (63, false), (62, false), (57, false), (197, false), (263, false), (30, true), (16, true), (23, false), (434, true)] else
  bif i == 1702 then [(0, true), (151, false), (97, true), (36, false), (209, false), (71, false), (66, false), (127, false), (51, false), (434, true)] else
  bif i == 1703 then [(3, false), (13, false), (151, false), (211, true), (31, true), (28, true), (27, true), (71, false), (224, true), (197, false), (30, true), (23, false), (434, true)] else
  []

noncomputable def databaseRRLRLRLR (i : Nat) : Clause :=
  bif i == 1704 then [(56, true), (23, false), (24, false), (434, true)] else
  bif i == 1705 then [(190, false), (20, true), (18, true), (211, true), (71, false), (104, false), (66, false), (28, true), (27, true), (36, true), (56, false), (127, false), (47, false), (63, false), (57, false), (41, false), (46, false), (16, true), (23, false), (434, true)] else
  bif i == 1706 then [(20, true), (18, true), (211, true), (23, false), (24, false), (434, true)] else
  bif i == 1707 then [(18, true), (211, true), (23, false), (24, false), (434, true)] else
  bif i == 1708 then [(29, true), (25, true), (18, false), (211, true), (73, false), (71, false), (126, false), (104, false), (66, false), (28, true), (27, true), (68, false), (56, false), (127, false), (47, false), (63, false), (57, false), (51, false), (16, true), (23, false), (434, true)] else
  bif i == 1709 then [(25, false), (18, false), (211, true), (180, false), (36, true), (41, false), (46, false), (30, true), (434, true)] else
  bif i == 1710 then [(190, false), (21, true), (25, true), (18, false), (211, true), (73, false), (71, false), (126, false), (104, false), (68, false), (36, true), (56, false), (127, false), (35, true), (39, false), (34, true), (41, false), (116, false), (23, false), (44, false)] else
  bif i == 1711 then [(211, true), (23, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLRLRL (i : Nat) : Clause :=
  bif i.blt 1704 then databaseRRLRLRLL i else databaseRRLRLRLR i

noncomputable def databaseRRLRLRRL (i : Nat) : Clause :=
  bif i == 1712 then [(23, false), (24, false), (434, true)] else
  bif i == 1713 then [(127, false), (18, false), (211, false), (23, true), (24, false)] else
  bif i == 1714 then [(173, true), (104, false), (36, true), (56, false), (41, false), (71, false), (127, true), (18, false), (138, true), (23, true), (434, true)] else
  bif i == 1715 then [(1, true), (8, false), (116, false), (97, true), (137, true), (104, false), (127, true)] else
  bif i == 1716 then [(116, false), (137, true), (104, false), (56, false), (41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1717 then [(25, true), (19, true), (125, false), (211, false), (23, true)] else
  bif i == 1718 then [(136, true), (18, false), (24, false)] else
  bif i == 1719 then [(12, false), (151, false), (15, false), (137, true), (157, true), (18, false), (24, false)] else
  []

noncomputable def databaseRRLRLRRR (i : Nat) : Clause :=
  bif i == 1720 then [(104, false), (51, false), (56, false), (41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1721 then [(51, false), (56, false), (41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1722 then [(374, false), (51, true), (41, false), (434, true)] else
  bif i == 1723 then [(25, true), (56, false), (41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1724 then [(61, false), (25, false), (104, false), (51, true), (41, false), (127, true), (18, false), (434, true)] else
  bif i == 1725 then [(56, false), (41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1726 then [(53, false), (61, true), (341, false), (41, false), (434, true)] else
  bif i == 1727 then [(51, false), (53, true), (61, true), (341, false), (39, false), (263, false), (434, true)] else
  []

noncomputable def databaseRRLRLRR (i : Nat) : Clause :=
  bif i.blt 1720 then databaseRRLRLRRL i else databaseRRLRLRRR i

noncomputable def databaseRRLRLR (i : Nat) : Clause :=
  bif i.blt 1712 then databaseRRLRLRL i else databaseRRLRLRR i

noncomputable def databaseRRLRL (i : Nat) : Clause :=
  bif i.blt 1696 then databaseRRLRLL i else databaseRRLRLR i

noncomputable def databaseRRLRRLLL (i : Nat) : Clause :=
  bif i == 1728 then [(61, true), (341, false), (41, false), (434, true)] else
  bif i == 1729 then [(53, true), (61, false), (341, false), (59, true), (39, false), (263, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1730 then [(41, false), (71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1731 then [(53, false), (56, true), (60, false), (296, false), (45, false), (71, false), (434, true)] else
  bif i == 1732 then [(53, true), (305, true), (296, false), (46, true), (51, true), (71, false), (434, true)] else
  bif i == 1733 then [(71, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1734 then [(41, true), (341, false), (53, false), (56, false), (434, true)] else
  bif i == 1735 then [(341, false), (53, false), (56, false), (434, true)] else
  []

noncomputable def databaseRRLRRLLR (i : Nat) : Clause :=
  bif i == 1736 then [(315, true), (53, false), (56, false), (71, true), (434, true)] else
  bif i == 1737 then [(53, false), (56, false), (71, true), (434, true)] else
  bif i == 1738 then [(409, true), (41, false), (341, true), (56, false), (71, true), (434, true)] else
  bif i == 1739 then [(41, false), (341, true), (56, false), (71, true), (435, true), (434, true)] else
  bif i == 1740 then [(341, true), (56, false), (71, true), (435, true), (434, true)] else
  bif i == 1741 then [(41, true), (341, false), (53, true), (56, false), (434, true)] else
  bif i == 1742 then [(56, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1743 then [(41, false), (18, false), (211, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLRRLL (i : Nat) : Clause :=
  bif i.blt 1736 then databaseRRLRRLLL i else databaseRRLRRLLR i

noncomputable def databaseRRLRRLRL (i : Nat) : Clause :=
  bif i == 1744 then [(25, true), (180, false), (65, false), (31, true), (62, false), (57, false), (53, false), (39, false), (36, true), (225, true), (18, false), (211, false), (23, true), (434, true)] else
  bif i == 1745 then [(53, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1746 then [(25, false), (18, false), (211, false), (24, false), (434, true)] else
  bif i == 1747 then [(18, false), (211, false), (24, false), (434, true)] else
  bif i == 1748 then [(25, true), (9, true), (68, false), (409, true), (40, false), (59, true), (341, false), (349, false), (151, false), (211, false), (23, true), (434, true)] else
  bif i == 1749 then [(173, false), (10, true), (35, true), (27, true), (68, false), (72, false), (64, false), (62, false), (28, true), (34, true), (36, true), (47, false), (55, false), (58, false), (211, false), (434, true)] else
  bif i == 1750 then [(65, false), (55, false), (58, false), (211, false), (24, false), (434, true)] else
  bif i == 1751 then [(40, false), (65, true), (304, false), (434, true)] else
  []

noncomputable def databaseRRLRRLRR (i : Nat) : Clause :=
  bif i == 1752 then [(55, false), (58, false), (211, false), (24, false), (434, true)] else
  bif i == 1753 then [(25, false), (64, false), (36, true), (51, false), (104, false), (28, true), (74, false), (72, false), (71, false), (57, false), (56, false), (47, false), (35, true), (41, false), (39, false), (58, false), (151, false), (138, true), (211, false), (434, true)] else
  bif i == 1754 then [(51, false), (104, false), (28, true), (60, true), (74, false), (72, false), (71, false), (57, false), (56, false), (47, false), (364, true), (35, true), (41, false), (46, false), (343, false), (39, false), (58, false), (151, false), (211, false), (23, true), (434, true)] else
  bif i == 1755 then [(341, true), (65, true), (40, true), (58, false), (211, false), (24, false), (434, true)] else
  bif i == 1756 then [(21, false), (137, true), (9, true), (10, true)] else
  bif i == 1757 then [(341, false), (40, true), (58, false), (211, false), (24, false), (434, true)] else
  bif i == 1758 then [(40, true), (58, false), (211, false), (24, false), (434, true)] else
  bif i == 1759 then [(58, false), (211, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRLRRLR (i : Nat) : Clause :=
  bif i.blt 1752 then databaseRRLRRLRL i else databaseRRLRRLRR i

noncomputable def databaseRRLRRL (i : Nat) : Clause :=
  bif i.blt 1744 then databaseRRLRRLL i else databaseRRLRRLR i

noncomputable def databaseRRLRRRLL (i : Nat) : Clause :=
  bif i == 1760 then [(21, false), (137, true), (125, false), (69, false), (53, false), (37, false)] else
  bif i == 1761 then [(12, true), (168, true), (137, true), (104, false), (67, false), (74, false), (70, false), (57, false), (53, false), (263, true), (54, false)] else
  bif i == 1762 then [(137, true), (104, false), (68, false), (67, false), (74, false), (70, false), (69, false), (57, false), (53, false), (40, false), (151, false), (211, false), (159, false), (434, true)] else
  bif i == 1763 then [(40, false), (211, false), (24, false), (434, true)] else
  bif i == 1764 then [(51, true), (211, false), (24, false), (434, true)] else
  bif i == 1765 then [(137, true), (174, true), (104, false), (69, false), (67, false), (64, false), (53, false), (51, false), (39, false), (23, true), (434, true)] else
  bif i == 1766 then [(211, false), (24, false), (434, true)] else
  bif i == 1767 then [(173, true), (155, false), (190, true), (31, true), (29, true), (46, false), (23, true), (434, true)] else
  []

noncomputable def databaseRRLRRRLR (i : Nat) : Clause :=
  bif i == 1768 then [(210, true), (32, true), (31, true), (29, true), (33, true), (35, true), (34, true), (24, false), (434, true)] else
  bif i == 1769 then [(25, false), (21, false), (64, false), (53, false), (51, false), (24, false), (434, true)] else
  bif i == 1770 then [(210, true), (202, false), (31, true), (26, false), (29, true), (47, false), (33, true), (35, true), (34, true), (24, false), (434, true)] else
  bif i == 1771 then [(32, false), (190, true), (31, true), (26, false), (29, true), (47, false), (24, false), (434, true)] else
  bif i == 1772 then [(180, false), (32, true), (190, true), (31, true), (29, true), (33, true), (35, true), (34, true), (24, false), (434, true)] else
  bif i == 1773 then [(202, false), (31, true), (26, false), (19, false), (173, false), (96, false), (29, true), (47, false), (9, true), (33, true), (35, true), (46, false), (24, false), (434, true)] else
  bif i == 1774 then [(31, true), (174, true), (21, false), (224, true), (51, false), (58, true), (24, false), (434, true)] else
  bif i == 1775 then [(174, true), (21, false), (224, true), (51, false), (58, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRLRRRL (i : Nat) : Clause :=
  bif i.blt 1768 then databaseRRLRRRLL i else databaseRRLRRRLR i

noncomputable def databaseRRLRRRRL (i : Nat) : Clause :=
  bif i == 1776 then [(31, false), (210, true), (21, false), (47, false), (67, false), (192, false), (51, false), (434, true)] else
  bif i == 1777 then [(21, false), (224, true), (51, false), (58, true), (24, false), (434, true)] else
  bif i == 1778 then [(202, true), (31, true), (29, true), (21, true), (224, true), (47, false), (53, false), (35, true), (46, false), (24, false), (434, true)] else
  bif i == 1779 then [(210, true), (202, false), (31, true), (29, true), (47, false), (33, true), (35, true), (34, true), (24, false), (434, true)] else
  bif i == 1780 then [(31, true), (29, true), (21, true), (224, true), (47, false), (64, false), (53, false), (51, false), (24, false), (434, true)] else
  bif i == 1781 then [(57, true), (51, false), (58, true), (434, true)] else
  bif i == 1782 then [(29, true), (21, true), (224, true), (27, true), (47, false), (64, false), (53, false), (51, false), (24, false), (434, true)] else
  bif i == 1783 then [(31, false), (21, true), (224, true), (27, true), (57, false), (9, true), (64, false), (53, false), (51, false), (23, true), (434, true)] else
  []

noncomputable def databaseRRLRRRRR (i : Nat) : Clause :=
  bif i == 1784 then [(210, true), (169, true), (202, false), (31, true), (27, true), (53, false), (35, true), (46, false), (24, false), (434, true)] else
  bif i == 1785 then [(210, false), (29, false), (21, true), (224, true), (57, false), (104, false), (64, false), (53, false), (51, false), (23, true), (434, true)] else
  bif i == 1786 then [(202, false), (210, true), (31, true), (155, false), (224, true), (27, true), (53, false), (35, true), (46, false), (24, false), (434, true)] else
  bif i == 1787 then [(224, true), (51, false), (58, true), (24, false), (434, true)] else
  bif i == 1788 then [(202, true), (137, true), (51, false), (58, true), (434, true)] else
  bif i == 1789 then [(30, true), (31, true), (190, true), (137, true), (27, true), (9, true), (53, false), (263, false), (41, false), (434, true)] else
  bif i == 1790 then [(30, false), (57, false), (358, true), (410, true), (60, true), (51, false), (343, false), (434, true)] else
  bif i == 1791 then [(353, false), (410, true), (64, false), (346, false), (60, true), (46, false), (51, false), (58, true), (54, false)] else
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
  bif i == 1792 then [(51, false), (58, true), (24, false), (434, true)] else
  bif i == 1793 then [(36, true), (225, true), (156, false), (32, true), (97, true), (137, true), (184, false), (163, false), (27, true), (35, true), (34, true), (263, false), (33, true), (24, false), (434, true)] else
  bif i == 1794 then [(137, true), (73, false), (74, false), (66, false), (57, false), (56, false), (64, false), (62, false), (47, false), (61, false), (30, true), (27, true), (25, true), (46, false), (53, false), (24, false), (434, true)] else
  bif i == 1795 then [(202, false), (210, true), (168, false), (224, true), (56, false), (47, false), (180, false), (30, true), (434, true)] else
  bif i == 1796 then [(21, true), (20, true), (168, false), (224, true), (57, false), (201, false), (9, true), (30, true), (27, true), (434, true)] else
  bif i == 1797 then [(164, false), (224, true), (73, false), (57, false), (56, false), (62, false), (47, false), (9, true), (197, false), (30, true), (27, true), (25, true), (39, false), (263, false), (53, false), (23, true), (434, true)] else
  bif i == 1798 then [(21, false), (32, false), (126, false), (190, true), (36, true), (225, true), (224, true), (73, false), (74, false), (66, false), (57, false), (56, false), (63, false), (64, false), (62, false), (47, false), (61, false), (9, true), (30, true), (27, true), (25, true), (46, false), (53, false), (434, true)] else
  bif i == 1799 then [(32, false), (225, true), (73, false), (74, false), (66, false), (57, false), (56, false), (63, false), (64, false), (62, false), (47, false), (61, false), (30, true), (27, true), (25, true), (46, false), (53, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLLLR (i : Nat) : Clause :=
  bif i == 1800 then [(46, false), (58, true), (24, false), (434, true)] else
  bif i == 1801 then [(32, true), (30, true), (224, true), (58, true), (24, false), (434, true)] else
  bif i == 1802 then [(174, true), (16, true), (21, true), (189, false), (9, true), (67, false), (73, false), (70, false), (65, false), (40, false), (39, false), (55, false), (45, false), (36, true), (34, true), (53, false), (23, true), (434, true)] else
  bif i == 1803 then [(30, true), (137, false), (58, true), (24, false), (434, true)] else
  bif i == 1804 then [(209, false), (164, false), (167, false), (174, false), (16, true), (21, true), (30, false), (224, true), (9, true), (73, false), (70, false), (55, false), (280, true), (23, true), (434, true)] else
  bif i == 1805 then [(6, true), (138, true), (16, true), (30, false), (104, false), (60, false), (45, false)] else
  bif i == 1806 then [(6, false), (29, false), (164, false), (16, true), (21, true), (30, false), (176, true), (208, false), (104, false), (68, false), (70, false), (60, false), (45, false), (47, false), (53, false), (434, true)] else
  bif i == 1807 then [(164, false), (167, false), (174, false), (16, true), (21, true), (30, false), (224, true), (27, true), (9, true), (68, false), (73, false), (70, false), (201, false), (60, false), (55, false), (47, false), (280, true), (53, false), (23, true), (434, true)] else
  []

noncomputable def databaseRRRLLLL (i : Nat) : Clause :=
  bif i.blt 1800 then databaseRRRLLLLL i else databaseRRRLLLLR i

noncomputable def databaseRRRLLLRL (i : Nat) : Clause :=
  bif i == 1808 then [(26, false), (174, false), (32, false), (137, false), (58, true), (24, false), (434, true)] else
  bif i == 1809 then [(174, false), (32, false), (137, false), (58, true), (24, false), (434, true)] else
  bif i == 1810 then [(32, false), (137, false), (58, true), (24, false), (434, true)] else
  bif i == 1811 then [(25, false), (137, false), (58, true), (24, false), (434, true)] else
  bif i == 1812 then [(137, false), (58, true), (24, false), (434, true)] else
  bif i == 1813 then [(29, true), (26, true), (25, true), (190, true), (153, false), (137, true), (67, false), (68, false), (73, false), (74, false), (70, false), (69, false), (65, false), (63, false), (62, false), (57, false), (60, false), (55, false), (305, true), (34, true), (47, false), (64, false), (280, true), (53, false), (23, true), (434, true)] else
  bif i == 1814 then [(29, false), (30, false), (137, true), (104, false), (68, false), (57, false), (60, false), (55, false), (45, false), (434, true)] else
  bif i == 1815 then [(29, true), (58, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLLRR (i : Nat) : Clause :=
  bif i == 1816 then [(58, true), (24, false), (434, true)] else
  bif i == 1817 then [(29, false), (104, false), (201, false), (70, false), (57, false), (47, false), (40, false), (60, false), (45, false), (55, false), (28, true), (68, false), (137, true), (434, true)] else
  bif i == 1818 then [(280, true), (55, false), (68, false), (34, true), (137, true), (24, false), (434, true)] else
  bif i == 1819 then [(55, false), (68, false), (34, true), (137, true), (24, false), (434, true)] else
  bif i == 1820 then [(341, true), (51, false), (47, false), (409, true), (46, false), (28, true), (34, true), (137, true), (24, false), (434, true)] else
  bif i == 1821 then [(51, false), (280, false), (68, false), (34, true), (137, true), (24, false), (434, true)] else
  bif i == 1822 then [(29, false), (20, true), (209, false), (163, false), (9, true), (71, false), (57, false), (137, true), (24, false), (434, true)] else
  bif i == 1823 then [(280, false), (68, false), (34, true), (137, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLLR (i : Nat) : Clause :=
  bif i.blt 1816 then databaseRRRLLLRL i else databaseRRRLLLRR i

noncomputable def databaseRRRLLL (i : Nat) : Clause :=
  bif i.blt 1808 then databaseRRRLLLL i else databaseRRRLLLR i

noncomputable def databaseRRRLLRLL (i : Nat) : Clause :=
  bif i == 1824 then [(68, false), (34, true), (137, true), (24, false), (434, true)] else
  bif i == 1825 then [(280, true), (341, false), (374, false), (304, false), (434, true)] else
  bif i == 1826 then [(341, false), (374, false), (58, false), (434, true)] else
  bif i == 1827 then [(280, false), (315, false), (341, true), (374, false), (434, true)] else
  bif i == 1828 then [(374, false), (58, false), (434, true)] else
  bif i == 1829 then [(34, false), (434, true)] else
  bif i == 1830 then [(29, true), (280, true), (24, false), (434, true)] else
  bif i == 1831 then [(223, true), (163, false), (35, true), (16, true), (63, false), (189, false), (70, false), (21, true), (55, false), (65, false), (9, true), (280, true), (23, true), (434, true)] else
  []

noncomputable def databaseRRRLLRLR (i : Nat) : Clause :=
  bif i == 1832 then [(163, false), (25, false), (280, true), (24, false), (434, true)] else
  bif i == 1833 then [(25, false), (280, true), (24, false), (434, true)] else
  bif i == 1834 then [(30, false), (209, false), (280, true), (24, false), (434, true)] else
  bif i == 1835 then [(209, false), (280, true), (24, false), (434, true)] else
  bif i == 1836 then [(138, true), (280, true), (24, false), (434, true)] else
  bif i == 1837 then [(280, true), (24, false), (434, true)] else
  bif i == 1838 then [(30, false), (24, false), (434, true)] else
  bif i == 1839 then [(60, true), (353, false), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLRL (i : Nat) : Clause :=
  bif i.blt 1832 then databaseRRRLLRLL i else databaseRRRLLRLR i

noncomputable def databaseRRRLLRRL (i : Nat) : Clause :=
  bif i == 1840 then [(60, false), (24, false), (434, true)] else
  bif i == 1841 then [(396, false), (51, false), (24, false), (434, true)] else
  bif i == 1842 then [(223, true), (25, true), (31, true), (27, true), (24, false), (434, true)] else
  bif i == 1843 then [(21, false), (61, false), (51, false), (24, false), (434, true)] else
  bif i == 1844 then [(61, false), (51, false), (16, true), (24, false), (434, true)] else
  bif i == 1845 then [(21, true), (25, true), (20, true), (97, true), (36, true), (56, false), (73, false), (57, false), (225, true), (24, false), (434, true)] else
  bif i == 1846 then [(25, true), (138, true), (51, false), (16, true), (24, false), (434, true)] else
  bif i == 1847 then [(138, true), (51, false), (16, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLRRR (i : Nat) : Clause :=
  bif i == 1848 then [(25, false), (157, true), (36, true), (56, false), (27, true), (24, false), (434, true)] else
  bif i == 1849 then [(51, false), (16, true), (24, false), (434, true)] else
  bif i == 1850 then [(174, true), (190, false), (16, true), (24, false), (434, true)] else
  bif i == 1851 then [(190, false), (16, true), (24, false), (434, true)] else
  bif i == 1852 then [(168, false), (16, true), (24, false), (434, true)] else
  bif i == 1853 then [(16, true), (24, false), (434, true)] else
  bif i == 1854 then [(21, true), (223, true), (201, false), (27, true), (24, false), (434, true)] else
  bif i == 1855 then [(223, true), (201, false), (27, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLLRR (i : Nat) : Clause :=
  bif i.blt 1848 then databaseRRRLLRRL i else databaseRRRLLRRR i

noncomputable def databaseRRRLLR (i : Nat) : Clause :=
  bif i.blt 1840 then databaseRRRLLRL i else databaseRRRLLRR i

noncomputable def databaseRRRLL (i : Nat) : Clause :=
  bif i.blt 1824 then databaseRRRLLL i else databaseRRRLLR i

noncomputable def databaseRRRLRLLL (i : Nat) : Clause :=
  bif i == 1856 then [(21, false), (201, false), (164, true), (61, false), (27, true), (24, false), (434, true)] else
  bif i == 1857 then [(25, true), (201, false), (164, true), (61, false), (27, true), (24, false), (434, true)] else
  bif i == 1858 then [(201, false), (164, true), (61, false), (27, true), (24, false), (434, true)] else
  bif i == 1859 then [(164, true), (61, false), (27, true), (24, false), (434, true)] else
  bif i == 1860 then [(31, true), (201, true), (164, false), (27, true), (24, false), (434, true)] else
  bif i == 1861 then [(201, true), (61, false), (27, true), (24, false), (434, true)] else
  bif i == 1862 then [(21, true), (175, true), (164, false), (16, false), (23, true), (24, false)] else
  bif i == 1863 then [(61, false), (27, true), (24, false), (434, true)] else
  []

noncomputable def databaseRRRLRLLR (i : Nat) : Clause :=
  bif i == 1864 then [(164, false), (27, true), (24, false), (434, true)] else
  bif i == 1865 then [(29, true), (27, true), (24, false), (434, true)] else
  bif i == 1866 then [(27, true), (24, false), (434, true)] else
  bif i == 1867 then [(24, false), (434, true)] else
  bif i == 1868 then [(58, false), (41, false), (47, false), (27, false), (434, true)] else
  bif i == 1869 then [(41, false), (47, false), (27, false), (434, true)] else
  bif i == 1870 then [(58, true), (47, false), (27, false), (434, true)] else
  bif i == 1871 then [(47, false), (27, false), (434, true)] else
  []

noncomputable def databaseRRRLRLL (i : Nat) : Clause :=
  bif i.blt 1864 then databaseRRRLRLLL i else databaseRRRLRLLR i

noncomputable def databaseRRRLRLRL (i : Nat) : Clause :=
  bif i == 1872 then [(51, true), (53, true), (47, true), (434, true)] else
  bif i == 1873 then [(58, false), (47, true), (434, true)] else
  bif i == 1874 then [(51, false), (47, true), (434, true)] else
  bif i == 1875 then [(27, false), (434, true)] else
  bif i == 1876 then [(47, true), (434, true)] else
  bif i == 1877 then [(36, true), (28, true), (185, false), (64, false), (62, false), (164, false), (35, true), (33, true), (434, true)] else
  bif i == 1878 then [(28, true), (29, true), (66, false), (57, false), (56, false), (64, false), (62, false), (61, false), (30, true), (68, false), (25, true), (46, false), (33, true), (434, true)] else
  bif i == 1879 then [(190, false), (174, false), (168, false), (125, false), (56, false), (64, false), (62, false), (197, false), (68, false), (69, false), (53, false), (434, true)] else
  []

noncomputable def databaseRRRLRLRR (i : Nat) : Clause :=
  bif i == 1880 then [(137, true), (31, false), (26, true), (189, false), (57, false), (64, false), (62, false), (61, false), (25, true), (46, false), (33, true), (434, true)] else
  bif i == 1881 then [(26, true), (15, true), (29, true), (74, false), (73, false), (57, false), (56, false), (64, false), (62, false), (61, false), (30, true), (25, true), (46, false), (53, false), (434, true)] else
  bif i == 1882 then [(29, true), (74, false), (73, false), (66, false), (57, false), (56, false), (64, false), (62, false), (61, false), (30, true), (25, true), (46, false), (53, false), (434, true)] else
  bif i == 1883 then [(210, false), (11, true), (225, true), (156, false), (164, false)] else
  bif i == 1884 then [(97, false), (32, false), (31, false), (138, true), (28, false), (15, true), (56, false), (62, false), (61, false), (46, false), (434, true)] else
  bif i == 1885 then [(26, false), (15, true), (20, true), (21, true), (71, false), (66, false), (57, false), (56, false), (64, false), (62, false), (61, false), (30, true), (164, false), (46, false), (33, true), (434, true)] else
  bif i == 1886 then [(224, true), (168, false), (20, true), (29, false), (57, false), (201, false), (30, true), (39, false), (434, true)] else
  bif i == 1887 then [(46, false), (51, true), (58, true), (434, true)] else
  []

noncomputable def databaseRRRLRLR (i : Nat) : Clause :=
  bif i.blt 1880 then databaseRRRLRLRL i else databaseRRRLRLRR i

noncomputable def databaseRRRLRL (i : Nat) : Clause :=
  bif i.blt 1872 then databaseRRRLRLL i else databaseRRRLRLR i

noncomputable def databaseRRRLRRLL (i : Nat) : Clause :=
  bif i == 1888 then [(137, true), (26, true), (25, true), (30, true), (68, false), (73, false), (69, false), (63, false), (62, false), (39, false), (55, false), (36, true), (64, false), (33, true), (434, true)] else
  bif i == 1889 then [(26, true), (25, true), (30, true), (68, false), (73, false), (69, false), (63, false), (62, false), (39, false), (55, false), (36, true), (64, false), (33, true), (434, true)] else
  bif i == 1890 then [(25, true), (30, true), (51, true), (58, true), (434, true)] else
  bif i == 1891 then [(12, true), (210, false), (10, true), (11, true), (68, false), (74, false), (57, false), (40, false), (53, false), (434, true)] else
  bif i == 1892 then [(30, true), (51, true), (58, true), (434, true)] else
  bif i == 1893 then [(189, false), (211, true), (164, false), (10, true), (35, true), (25, false), (21, true), (62, false), (64, false), (280, true), (33, true), (434, true)] else
  bif i == 1894 then [(26, true), (11, true), (35, true), (25, false), (30, false), (68, false), (73, false), (74, false), (70, false), (69, false), (62, false), (57, false), (55, false), (60, false), (64, false), (280, true), (53, false), (434, true)] else
  bif i == 1895 then [(25, false), (30, false), (67, false), (68, false), (73, false), (74, false), (70, false), (69, false), (65, false), (62, false), (57, false), (55, false), (60, false), (64, false), (280, true), (53, false), (434, true)] else
  []

noncomputable def databaseRRRLRRLR (i : Nat) : Clause :=
  bif i == 1896 then [(20, true), (175, true), (16, true), (29, false), (209, false), (167, false), (30, false), (74, false), (70, false), (57, false), (60, false), (45, false), (263, true), (434, true)] else
  bif i == 1897 then [(29, false), (35, true), (26, false), (25, true), (30, false), (68, false), (74, false), (70, false), (57, false), (55, false), (60, false), (45, false), (263, true), (53, false), (434, true)] else
  bif i == 1898 then [(26, false), (25, true), (30, false), (68, false), (74, false), (70, false), (62, false), (57, false), (55, false), (60, false), (45, false), (263, true), (64, false), (53, false), (434, true)] else
  bif i == 1899 then [(209, false), (16, true), (29, false), (224, true), (26, true), (25, true), (30, false), (69, false), (57, false), (39, false), (60, false), (45, false), (434, true)] else
  bif i == 1900 then [(175, true), (28, false), (16, true), (29, false), (139, true), (26, true), (25, true), (21, true), (30, false), (69, false), (40, false), (39, false), (434, true)] else
  bif i == 1901 then [(117, true), (81, true), (16, true), (29, false), (32, false), (30, false), (62, false), (57, false), (60, false), (45, false), (434, true)] else
  bif i == 1902 then [(88, true), (29, false), (224, true), (26, true), (25, true), (30, false), (68, false), (73, false), (74, false), (70, false), (57, false), (60, false), (304, true), (280, true), (53, false), (434, true)] else
  bif i == 1903 then [(29, false), (224, true), (32, false), (26, true), (25, true), (30, false), (68, false), (73, false), (74, false), (70, false), (69, false), (62, false), (57, false), (60, false), (304, true), (280, true), (53, false), (434, true)] else
  []

noncomputable def databaseRRRLRRL (i : Nat) : Clause :=
  bif i.blt 1896 then databaseRRRLRRLL i else databaseRRRLRRLR i

noncomputable def databaseRRRLRRRL (i : Nat) : Clause :=
  bif i == 1904 then [(32, false), (25, true), (30, false), (68, false), (73, false), (74, false), (70, false), (69, false), (62, false), (57, false), (60, false), (304, true), (64, false), (280, true), (53, false), (434, true)] else
  bif i == 1905 then [(29, true), (202, false), (30, false), (67, false), (68, false), (73, false), (74, false), (70, false), (69, false), (65, false), (63, false), (62, false), (57, false), (55, false), (60, false), (305, true), (64, false), (280, true), (53, false), (434, true)] else
  bif i == 1906 then [(51, true), (58, true), (434, true)] else
  bif i == 1907 then [(137, true), (26, true), (341, false), (29, false), (58, true), (434, true)] else
  bif i == 1908 then [(26, true), (341, false), (29, false), (58, true), (434, true)] else
  bif i == 1909 then [(156, true), (117, true), (15, true), (21, true)] else
  bif i == 1910 then [(117, true), (224, true), (341, false), (29, false), (58, true), (434, true)] else
  bif i == 1911 then [(174, false), (87, false), (23, false), (117, false), (224, true), (189, false), (33, true), (197, false), (41, false)] else
  []

noncomputable def databaseRRRLRRRR (i : Nat) : Clause :=
  bif i == 1912 then [(224, true), (341, false), (29, false), (58, true), (434, true)] else
  bif i == 1913 then [(341, false), (29, false), (58, true), (434, true)] else
  bif i == 1914 then [(97, true), (31, false), (28, false), (164, false), (209, false), (15, true), (20, true), (21, true), (57, false), (434, true)] else
  bif i == 1915 then [(29, false), (58, true), (434, true)] else
  bif i == 1916 then [(56, false), (21, true), (58, true), (434, true)] else
  bif i == 1917 then [(21, true), (58, true), (434, true)] else
  bif i == 1918 then [(341, false), (58, true), (434, true)] else
  bif i == 1919 then [(58, true), (434, true)] else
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
  bif i == 1920 then [(174, true), (51, false), (25, true), (30, true), (164, false), (56, false), (29, true), (434, true)] else
  bif i == 1921 then [(51, false), (25, true), (30, true), (164, false), (56, false), (21, false), (434, true)] else
  bif i == 1922 then [(26, true), (201, false), (137, true), (210, false), (61, false), (57, false), (46, false), (25, true), (30, true), (29, true), (434, true)] else
  bif i == 1923 then [(210, false), (174, false), (62, false), (64, false), (61, false), (74, false), (71, false), (57, false), (41, false), (25, true), (30, true), (56, false), (29, true), (434, true)] else
  bif i == 1924 then [(174, false), (62, false), (64, false), (63, false), (61, false), (74, false), (72, false), (66, false), (71, false), (57, false), (41, false), (25, true), (30, true), (56, false), (21, false), (434, true)] else
  bif i == 1925 then [(41, false), (25, true), (30, true), (164, false), (56, false), (21, false), (434, true)] else
  bif i == 1926 then [(25, true), (30, true), (164, false), (56, false), (21, false), (434, true)] else
  bif i == 1927 then [(41, true), (56, false), (434, true)] else
  []

noncomputable def databaseRRRRLLLR (i : Nat) : Clause :=
  bif i == 1928 then [(30, true), (164, false), (56, false), (21, false), (434, true)] else
  bif i == 1929 then [(30, false), (41, false), (21, false), (434, true)] else
  bif i == 1930 then [(341, true), (25, false), (26, false), (30, true), (56, false), (29, true), (434, true)] else
  bif i == 1931 then [(56, false), (21, false), (434, true)] else
  bif i == 1932 then [(36, true), (10, true), (164, false), (64, false), (62, false), (31, true), (30, true), (35, true), (29, true), (434, true)] else
  bif i == 1933 then [(211, false), (36, false), (175, true), (225, true), (164, false), (72, false), (54, false)] else
  bif i == 1934 then [(26, false), (41, false), (21, false), (434, true)] else
  bif i == 1935 then [(41, false), (21, false), (434, true)] else
  []

noncomputable def databaseRRRRLLL (i : Nat) : Clause :=
  bif i.blt 1928 then databaseRRRRLLLL i else databaseRRRRLLLR i

noncomputable def databaseRRRRLLRL (i : Nat) : Clause :=
  bif i == 1936 then [(21, false), (434, true)] else
  bif i == 1937 then [(41, true), (26, false), (137, true), (434, true)] else
  bif i == 1938 then [(341, true), (164, true), (29, true), (30, true), (434, true)] else
  bif i == 1939 then [(137, true), (174, true), (29, true), (30, true), (434, true)] else
  bif i == 1940 then [(211, false), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1941 then [(263, true), (26, false), (201, true), (434, true)] else
  bif i == 1942 then [(51, true), (26, false), (201, true), (434, true)] else
  bif i == 1943 then [(26, false), (224, true), (31, true), (29, true), (30, true), (434, true)] else
  []

noncomputable def databaseRRRRLLRR (i : Nat) : Clause :=
  bif i == 1944 then [(35, true), (224, true), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1945 then [(224, true), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1946 then [(36, true), (26, true), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1947 then [(156, true), (137, true), (21, true)] else
  bif i == 1948 then [(26, true), (168, true), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1949 then [(175, true), (31, true), (29, true), (30, true), (434, true)] else
  bif i == 1950 then [(210, false), (175, false), (434, true)] else
  bif i == 1951 then [(200, true), (434, true)] else
  []

noncomputable def databaseRRRRLLR (i : Nat) : Clause :=
  bif i.blt 1944 then databaseRRRRLLRL i else databaseRRRRLLRR i

noncomputable def databaseRRRRLL (i : Nat) : Clause :=
  bif i.blt 1936 then databaseRRRRLLL i else databaseRRRRLLR i

noncomputable def databaseRRRRLRLL (i : Nat) : Clause :=
  bif i == 1952 then [(31, true), (29, true), (30, true), (434, true)] else
  bif i == 1953 then [(156, false), (32, false), (210, false), (25, true), (434, true)] else
  bif i == 1954 then [(32, false), (210, false), (25, true), (434, true)] else
  bif i == 1955 then [(210, false), (202, true), (31, false), (434, true)] else
  bif i == 1956 then [(29, true), (30, true), (434, true)] else
  bif i == 1957 then [(36, false), (138, true), (435, true), (168, false), (32, false), (31, false), (30, true), (434, true)] else
  bif i == 1958 then [(51, true), (137, true), (32, false), (31, false), (29, false), (434, true)] else
  bif i == 1959 then [(168, false), (156, false), (32, false), (202, true), (31, false), (30, true), (434, true)] else
  []

noncomputable def databaseRRRRLRLR (i : Nat) : Clause :=
  bif i == 1960 then [(51, false), (138, true), (116, false), (209, false), (33, false), (20, true), (32, false), (31, false), (29, false), (434, true)] else
  bif i == 1961 then [(156, false), (32, false), (202, true), (31, false), (30, true), (434, true)] else
  bif i == 1962 then [(156, true), (31, false), (29, false), (434, true)] else
  bif i == 1963 then [(202, true), (31, false), (30, true), (434, true)] else
  bif i == 1964 then [(31, false), (30, true), (434, true)] else
  bif i == 1965 then [(156, false), (202, false), (30, true), (434, true)] else
  bif i == 1966 then [(202, false), (30, true), (434, true)] else
  bif i == 1967 then [(164, true), (20, false), (202, true), (434, true)] else
  []

noncomputable def databaseRRRRLRL (i : Nat) : Clause :=
  bif i.blt 1960 then databaseRRRRLRLL i else databaseRRRRLRLR i

noncomputable def databaseRRRRLRRL (i : Nat) : Clause :=
  bif i == 1968 then [(36, true), (32, true), (26, false), (202, true), (434, true)] else
  bif i == 1969 then [(26, false), (156, true), (30, true), (434, true)] else
  bif i == 1970 then [(36, false), (192, false), (26, true), (224, true), (190, false), (434, true)] else
  bif i == 1971 then [(192, false), (156, true), (30, true), (434, true)] else
  bif i == 1972 then [(35, false), (156, true), (30, true), (434, true)] else
  bif i == 1973 then [(210, false), (32, false), (33, false), (26, true), (164, false), (224, true), (151, true), (20, false), (29, false), (434, true)] else
  bif i == 1974 then [(156, true), (30, true), (434, true)] else
  bif i == 1975 then [(11, true), (25, true), (26, true), (156, false), (209, false), (24, true)] else
  []

noncomputable def databaseRRRRLRRR (i : Nat) : Clause :=
  bif i == 1976 then [(169, false), (20, true), (156, false), (209, false), (21, true)] else
  bif i == 1977 then [(25, true), (33, false), (201, true), (26, true), (30, true), (434, true)] else
  bif i == 1978 then [(201, true), (197, false), (26, true), (30, true), (434, true)] else
  bif i == 1979 then [(201, false), (164, false), (30, true), (434, true)] else
  bif i == 1980 then [(197, true), (434, true)] else
  bif i == 1981 then [(26, true), (30, true), (434, true)] else
  bif i == 1982 then [(25, false), (30, true), (434, true)] else
  bif i == 1983 then [(30, true), (434, true)] else
  []

noncomputable def databaseRRRRLRR (i : Nat) : Clause :=
  bif i.blt 1976 then databaseRRRRLRRL i else databaseRRRRLRRR i

noncomputable def databaseRRRRLR (i : Nat) : Clause :=
  bif i.blt 1968 then databaseRRRRLRL i else databaseRRRRLRR i

noncomputable def databaseRRRRL (i : Nat) : Clause :=
  bif i.blt 1952 then databaseRRRRLL i else databaseRRRRLR i

noncomputable def databaseRRRRRLLL (i : Nat) : Clause :=
  bif i == 1984 then [(40, true), (434, true)] else
  bif i == 1985 then [(29, false), (164, false), (26, false), (434, true)] else
  bif i == 1986 then [(164, false), (26, false), (434, true)] else
  bif i == 1987 then [(26, false), (434, true)] else
  bif i == 1988 then [(210, false), (32, false), (434, true)] else
  bif i == 1989 then [(25, false), (32, false), (434, true)] else
  bif i == 1990 then [(223, true), (32, false), (434, true)] else
  bif i == 1991 then [(33, false), (32, false), (434, true)] else
  []

noncomputable def databaseRRRRRLLR (i : Nat) : Clause :=
  bif i == 1992 then [(32, false), (434, true)] else
  bif i == 1993 then [(33, true), (434, true)] else
  bif i == 1994 then [(137, true), (434, true)] else
  bif i == 1995 then [(25, true), (434, true)] else
  bif i == 1996 then [(434, true)] else
  bif i == 1997 then [(225, false)] else
  bif i == 1998 then [(28, true), (188, true), (29, false), (23, false), (25, false)] else
  bif i == 1999 then [(153, true), (201, true), (36, true), (29, false), (17, false), (15, false), (25, false), (30, false)] else
  []

noncomputable def databaseRRRRRLL (i : Nat) : Clause :=
  bif i.blt 1992 then databaseRRRRRLLL i else databaseRRRRRLLR i

noncomputable def databaseRRRRRLRL (i : Nat) : Clause :=
  bif i == 2000 then [(207, true), (35, true), (185, false), (30, false)] else
  bif i == 2001 then [(207, true), (34, false), (35, true), (29, true), (22, false), (25, false), (30, false)] else
  bif i == 2002 then [(20, true), (23, false), (17, false), (156, true), (25, false)] else
  bif i == 2003 then [(207, true), (188, false), (27, true), (35, true), (30, false)] else
  bif i == 2004 then [(2, true), (7, false), (9, false), (98, true), (87, false), (0, true)] else
  bif i == 2005 then [(98, true), (6, true), (12, false), (9, false), (87, false), (22, false), (0, true), (17, false)] else
  bif i == 2006 then [(1, true), (6, false), (98, true), (87, false), (0, true)] else
  bif i == 2007 then [(408, true), (51, true), (49, true), (46, true), (5, false), (317, true), (19, false), (33, false), (345, false)] else
  []

noncomputable def databaseRRRRRLRR (i : Nat) : Clause :=
  bif i == 2008 then [(56, false), (272, true), (4, false), (32, false), (8, false), (20, false), (17, false), (30, false)] else
  bif i == 2009 then [(9, false), (12, false), (98, true), (87, false), (22, false), (0, true), (17, false), (15, false), (18, false)] else
  bif i == 2010 then [(207, true), (27, true), (31, false), (35, true), (22, false), (25, false)] else
  bif i == 2011 then [(97, true), (29, false), (22, false), (0, true), (15, false)] else
  bif i == 2012 then [(127, true), (104, false), (15, false), (117, false)] else
  bif i == 2013 then [(23, true), (164, false), (174, true)] else
  bif i == 2014 then [(109, true), (10, true), (21, false), (15, false), (18, false)] else
  bif i == 2015 then [(11, true), (109, true), (21, false), (15, false), (18, false)] else
  []

noncomputable def databaseRRRRRLR (i : Nat) : Clause :=
  bif i.blt 2008 then databaseRRRRRLRL i else databaseRRRRRLRR i

noncomputable def databaseRRRRRL (i : Nat) : Clause :=
  bif i.blt 2000 then databaseRRRRRLL i else databaseRRRRRLR i

noncomputable def databaseRRRRRRLL (i : Nat) : Clause :=
  bif i == 2016 then [(5, true), (137, true), (156, true)] else
  bif i == 2017 then [(136, true), (175, true), (96, false)] else
  bif i == 2018 then [(439, false), (207, false), (136, false)] else
  bif i == 2019 then [(437, false), (209, false), (136, false)] else
  bif i == 2020 then [(283, false), (316, false), (436, true)] else
  bif i == 2021 then [(285, false), (436, true), (407, false)] else
  bif i == 2022 then [(285, false), (436, true), (283, false)] else
  bif i == 2023 then [(286, false), (437, true), (407, false)] else
  []

noncomputable def databaseRRRRRRLR (i : Nat) : Clause :=
  bif i == 2024 then [(408, true), (309, true)] else
  bif i == 2025 then [(407, true), (316, true)] else
  bif i == 2026 then [(407, true), (66, true)] else
  bif i == 2027 then [(407, true), (310, true)] else
  bif i == 2028 then [(136, true), (112, true)] else
  bif i == 2029 then [(212, false), (21, true)] else
  bif i == 2030 then [(212, false), (224, true)] else
  bif i == 2031 then [(212, false), (96, false)] else
  []

noncomputable def databaseRRRRRRL (i : Nat) : Clause :=
  bif i.blt 2024 then databaseRRRRRRLL i else databaseRRRRRRLR i

noncomputable def databaseRRRRRRRL (i : Nat) : Clause :=
  bif i == 2032 then [(212, false)] else
  bif i == 2033 then [(210, false), (175, false)] else
  bif i == 2034 then [(207, false), (178, false)] else
  bif i == 2035 then [(177, false), (208, false)] else
  bif i == 2036 then [(211, false), (174, false)] else
  bif i == 2037 then [(176, false), (209, false)] else
  bif i == 2038 then [(33, true), (35, true), (32, true), (34, true), (190, false), (36, true)] else
  bif i == 2039 then [(222, false), (138, false)] else
  []

noncomputable def databaseRRRRRRRR (i : Nat) : Clause :=
  bif i == 2040 then [(18, true), (23, true), (26, true), (21, true), (22, true), (19, true), (206, false), (24, true), (25, true), (20, true)] else
  bif i == 2041 then [(202, false), (30, true), (27, true), (29, true), (31, true), (28, true)] else
  bif i == 2042 then [(141, false), (219, false)] else
  bif i == 2043 then [(136, false), (224, false)] else
  bif i == 2044 then [(137, false), (223, false)] else
  bif i == 2045 then [(218, false), (142, false)] else
  bif i == 2046 then [(140, false), (220, false)] else
  bif i == 2047 then [(221, false), (139, false)] else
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

end Erdos142Kernel.Wave4R75B48Data5

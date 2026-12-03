import OMAReductions.R_oeis_a352503_R1_H2_R1

/-!
# A certificate through one billion for four weighted cubes and a sixth power

The additive-mask implication and its unpacking are adapted from @teeverc's
parent reduction (#130926). Each set bit has a natural-number witness.
The first three cube variables only need to range through 200. The larger
cube and the sixth power complete all positive values through one billion.
-/
namespace CubeWindows

private def Rep (n : ℕ) : Prop := ∃ w x y z t : ℕ, 0 < w ∧ n = w^3 + 2*x^3 + 4*y^3 + 5*z^3 + t^6

private def sums (term : ℕ → ℕ) (base : ℕ) : ℕ → ℕ :=
  Nat.rec 0 (fun i acc => acc ||| (base <<< term i))

private lemma unpack {term : ℕ → ℕ} {base count n : ℕ}
    (h : (sums term base count).testBit n = true) :
    ∃ i < count, ∃ r, base.testBit r = true ∧ term i + r = n := by
  induction count with
  | zero => simp [sums] at h
  | succ count ih =>
    change (sums term base count ||| (base <<< term count)).testBit n = true at h
    rw [Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with prev | last
    · obtain ⟨i, hi, r, hr, eq⟩ := ih prev
      exact ⟨i, by omega, r, hr, eq⟩
    · simp only [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at last
      exact ⟨count, Nat.lt_succ_self _, n-term count, last.2, by omega⟩


-- Window checker
private def firstCube := sums (fun w => (w+1)^3) 1 200
private def twoCubes := sums (fun x => 2*x^3) firstCube 201
private def threeCubes := sums (fun y => 4*y^3) twoCubes 201
private def base := sums (fun t => t^6) threeCubes 15

private theorem base_sound {k : ℕ} (h : base.testBit k = true) :
    ∃ w x y t : ℕ, 0 < w ∧ k = w^3 + 2*x^3 + 4*y^3 + t^6 := by
  obtain ⟨t, _, r3, h3, eq3⟩ := unpack (base := threeCubes) h
  obtain ⟨y, _, r2, h2, eq2⟩ := unpack (base := twoCubes) h3
  obtain ⟨x, _, r1, h1, eq1⟩ := unpack (base := firstCube) h2
  obtain ⟨w, _, r0, h0, eq0⟩ := unpack (base := 1) h1
  have zero := Nat.testBit_one_eq_true_iff_self_eq_zero.mp h0
  change t^6 + r3 = k at eq3
  change 4*y^3 + r2 = r3 at eq2
  change 2*x^3 + r1 = r2 at eq1
  change (w+1)^3 + r0 = r1 at eq0
  exact ⟨w+1,x,y,t,by omega,by omega⟩

private def clip (w : ℕ) := 2^w-1

private def piece (lo width shift : ℕ) : ℕ :=
  if lo + width ≤ shift ∨ shift + 64000000 ≤ lo then 0
  else if shift ≤ lo then (base >>> (lo-shift)) &&& clip width
  else (base &&& clip (width-(shift-lo))) <<< (shift-lo)

private theorem piece_sound {lo w z i : ℕ} (hit : (piece lo w (5*z^3)).testBit i = true) :
    Rep (lo+i) := by
  unfold piece at hit
  split at hit
  · simp at hit
  split at hit
  · simp only [Nat.testBit_land, Bool.and_eq_true, Nat.testBit_shiftRight] at hit
    obtain ⟨a,b,c,t,ha,eq⟩ := base_sound hit.1
    exact ⟨a,b,c,z,t,ha,by omega⟩
  · simp only [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_iff, Nat.testBit_land] at hit
    obtain ⟨a,b,c,t,ha,eq⟩ := base_sound hit.2.1
    exact ⟨a,b,c,z,t,ha,by omega⟩

private def merge (lo w : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => merge lo w j ||| piece lo w (5*j^3)

private theorem merge_sound (j : ℕ) {lo w i : ℕ}
    (hit : (merge lo w j).testBit i = true) : Rep (lo+i) := by
  induction j with
  | zero => simp [merge] at hit
  | succ j ih =>
    simp only [merge, Nat.testBit_lor, Bool.or_eq_true] at hit
    exact hit.elim ih piece_sound

def verifyWindow (lo w : ℕ) : Bool := (merge lo w 585 &&& clip w) == clip w

theorem verifyWindow_sound {lo w i : ℕ} (hi : i<w) (h : verifyWindow lo w = true) :
    Rep (lo+i) := by
  have cm : (clip w).testBit i = true := by simpa [clip, Nat.testBit_two_pow_sub_one] using hi
  have eq := congrArg (fun x : ℕ => x.testBit i) (eq_of_beq h)
  change (merge lo w 585 &&& clip w).testBit i = (clip w).testBit i at eq
  simp only [Nat.testBit_land, cm, Bool.and_true] at eq
  exact merge_sound 585 eq

private def Checked (a b : ℕ) := ∀ j, a ≤ j → j < b →
  verifyWindow (1 + j * 4000000) 4000000 = true
private theorem single (j : ℕ) (h : verifyWindow (1+j*4000000) 4000000 = true) :
    Checked j (j+1) := by
  intro k hk hk'
  have : k=j := by omega
  subst k
  exact h
private theorem joinChecked {a b c} (l : Checked a b) (r : Checked b c) :
    Checked a c := by
  intro j hj hj'
  by_cases h : j < b
  · exact l j hj h
  · exact r j (by omega) hj'

set_option maxRecDepth 20000 in
private def window0 : PLift (verifyWindow 1 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover0_1 : Checked 0 1 := single 0 window0.down

set_option maxRecDepth 20000 in
private def window1 : PLift (verifyWindow 4000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover1_2 : Checked 1 2 := single 1 window1.down

set_option maxRecDepth 20000 in
private def window2 : PLift (verifyWindow 8000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover2_3 : Checked 2 3 := single 2 window2.down

set_option maxRecDepth 20000 in
private def window3 : PLift (verifyWindow 12000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover3_4 : Checked 3 4 := single 3 window3.down

set_option maxRecDepth 20000 in
private def window4 : PLift (verifyWindow 16000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover4_5 : Checked 4 5 := single 4 window4.down

set_option maxRecDepth 20000 in
private def window5 : PLift (verifyWindow 20000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover5_6 : Checked 5 6 := single 5 window5.down

set_option maxRecDepth 20000 in
private def window6 : PLift (verifyWindow 24000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover6_7 : Checked 6 7 := single 6 window6.down

set_option maxRecDepth 20000 in
private def window7 : PLift (verifyWindow 28000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover7_8 : Checked 7 8 := single 7 window7.down

set_option maxRecDepth 20000 in
private def window8 : PLift (verifyWindow 32000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover8_9 : Checked 8 9 := single 8 window8.down

set_option maxRecDepth 20000 in
private def window9 : PLift (verifyWindow 36000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover9_10 : Checked 9 10 := single 9 window9.down

set_option maxRecDepth 20000 in
private def window10 : PLift (verifyWindow 40000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover10_11 : Checked 10 11 := single 10 window10.down

set_option maxRecDepth 20000 in
private def window11 : PLift (verifyWindow 44000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover11_12 : Checked 11 12 := single 11 window11.down

set_option maxRecDepth 20000 in
private def window12 : PLift (verifyWindow 48000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover12_13 : Checked 12 13 := single 12 window12.down

set_option maxRecDepth 20000 in
private def window13 : PLift (verifyWindow 52000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover13_14 : Checked 13 14 := single 13 window13.down

set_option maxRecDepth 20000 in
private def window14 : PLift (verifyWindow 56000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover14_15 : Checked 14 15 := single 14 window14.down

set_option maxRecDepth 20000 in
private def window15 : PLift (verifyWindow 60000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover15_16 : Checked 15 16 := single 15 window15.down

set_option maxRecDepth 20000 in
private def window16 : PLift (verifyWindow 64000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover16_17 : Checked 16 17 := single 16 window16.down

set_option maxRecDepth 20000 in
private def window17 : PLift (verifyWindow 68000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover17_18 : Checked 17 18 := single 17 window17.down

set_option maxRecDepth 20000 in
private def window18 : PLift (verifyWindow 72000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover18_19 : Checked 18 19 := single 18 window18.down

set_option maxRecDepth 20000 in
private def window19 : PLift (verifyWindow 76000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover19_20 : Checked 19 20 := single 19 window19.down

set_option maxRecDepth 20000 in
private def window20 : PLift (verifyWindow 80000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover20_21 : Checked 20 21 := single 20 window20.down

set_option maxRecDepth 20000 in
private def window21 : PLift (verifyWindow 84000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover21_22 : Checked 21 22 := single 21 window21.down

set_option maxRecDepth 20000 in
private def window22 : PLift (verifyWindow 88000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover22_23 : Checked 22 23 := single 22 window22.down

set_option maxRecDepth 20000 in
private def window23 : PLift (verifyWindow 92000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover23_24 : Checked 23 24 := single 23 window23.down

set_option maxRecDepth 20000 in
private def window24 : PLift (verifyWindow 96000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover24_25 : Checked 24 25 := single 24 window24.down

set_option maxRecDepth 20000 in
private def window25 : PLift (verifyWindow 100000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover25_26 : Checked 25 26 := single 25 window25.down

set_option maxRecDepth 20000 in
private def window26 : PLift (verifyWindow 104000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover26_27 : Checked 26 27 := single 26 window26.down

set_option maxRecDepth 20000 in
private def window27 : PLift (verifyWindow 108000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover27_28 : Checked 27 28 := single 27 window27.down

set_option maxRecDepth 20000 in
private def window28 : PLift (verifyWindow 112000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover28_29 : Checked 28 29 := single 28 window28.down

set_option maxRecDepth 20000 in
private def window29 : PLift (verifyWindow 116000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover29_30 : Checked 29 30 := single 29 window29.down

set_option maxRecDepth 20000 in
private def window30 : PLift (verifyWindow 120000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover30_31 : Checked 30 31 := single 30 window30.down

set_option maxRecDepth 20000 in
private def window31 : PLift (verifyWindow 124000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover31_32 : Checked 31 32 := single 31 window31.down

set_option maxRecDepth 20000 in
private def window32 : PLift (verifyWindow 128000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover32_33 : Checked 32 33 := single 32 window32.down

set_option maxRecDepth 20000 in
private def window33 : PLift (verifyWindow 132000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover33_34 : Checked 33 34 := single 33 window33.down

set_option maxRecDepth 20000 in
private def window34 : PLift (verifyWindow 136000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover34_35 : Checked 34 35 := single 34 window34.down

set_option maxRecDepth 20000 in
private def window35 : PLift (verifyWindow 140000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover35_36 : Checked 35 36 := single 35 window35.down

set_option maxRecDepth 20000 in
private def window36 : PLift (verifyWindow 144000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover36_37 : Checked 36 37 := single 36 window36.down

set_option maxRecDepth 20000 in
private def window37 : PLift (verifyWindow 148000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover37_38 : Checked 37 38 := single 37 window37.down

set_option maxRecDepth 20000 in
private def window38 : PLift (verifyWindow 152000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover38_39 : Checked 38 39 := single 38 window38.down

set_option maxRecDepth 20000 in
private def window39 : PLift (verifyWindow 156000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover39_40 : Checked 39 40 := single 39 window39.down

set_option maxRecDepth 20000 in
private def window40 : PLift (verifyWindow 160000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover40_41 : Checked 40 41 := single 40 window40.down

set_option maxRecDepth 20000 in
private def window41 : PLift (verifyWindow 164000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover41_42 : Checked 41 42 := single 41 window41.down

set_option maxRecDepth 20000 in
private def window42 : PLift (verifyWindow 168000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover42_43 : Checked 42 43 := single 42 window42.down

set_option maxRecDepth 20000 in
private def window43 : PLift (verifyWindow 172000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover43_44 : Checked 43 44 := single 43 window43.down

set_option maxRecDepth 20000 in
private def window44 : PLift (verifyWindow 176000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover44_45 : Checked 44 45 := single 44 window44.down

set_option maxRecDepth 20000 in
private def window45 : PLift (verifyWindow 180000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover45_46 : Checked 45 46 := single 45 window45.down

set_option maxRecDepth 20000 in
private def window46 : PLift (verifyWindow 184000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover46_47 : Checked 46 47 := single 46 window46.down

set_option maxRecDepth 20000 in
private def window47 : PLift (verifyWindow 188000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover47_48 : Checked 47 48 := single 47 window47.down

set_option maxRecDepth 20000 in
private def window48 : PLift (verifyWindow 192000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover48_49 : Checked 48 49 := single 48 window48.down

set_option maxRecDepth 20000 in
private def window49 : PLift (verifyWindow 196000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover49_50 : Checked 49 50 := single 49 window49.down

set_option maxRecDepth 20000 in
private def window50 : PLift (verifyWindow 200000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover50_51 : Checked 50 51 := single 50 window50.down

set_option maxRecDepth 20000 in
private def window51 : PLift (verifyWindow 204000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover51_52 : Checked 51 52 := single 51 window51.down

set_option maxRecDepth 20000 in
private def window52 : PLift (verifyWindow 208000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover52_53 : Checked 52 53 := single 52 window52.down

set_option maxRecDepth 20000 in
private def window53 : PLift (verifyWindow 212000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover53_54 : Checked 53 54 := single 53 window53.down

set_option maxRecDepth 20000 in
private def window54 : PLift (verifyWindow 216000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover54_55 : Checked 54 55 := single 54 window54.down

set_option maxRecDepth 20000 in
private def window55 : PLift (verifyWindow 220000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover55_56 : Checked 55 56 := single 55 window55.down

set_option maxRecDepth 20000 in
private def window56 : PLift (verifyWindow 224000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover56_57 : Checked 56 57 := single 56 window56.down

set_option maxRecDepth 20000 in
private def window57 : PLift (verifyWindow 228000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover57_58 : Checked 57 58 := single 57 window57.down

set_option maxRecDepth 20000 in
private def window58 : PLift (verifyWindow 232000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover58_59 : Checked 58 59 := single 58 window58.down

set_option maxRecDepth 20000 in
private def window59 : PLift (verifyWindow 236000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover59_60 : Checked 59 60 := single 59 window59.down

set_option maxRecDepth 20000 in
private def window60 : PLift (verifyWindow 240000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover60_61 : Checked 60 61 := single 60 window60.down

set_option maxRecDepth 20000 in
private def window61 : PLift (verifyWindow 244000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover61_62 : Checked 61 62 := single 61 window61.down

set_option maxRecDepth 20000 in
private def window62 : PLift (verifyWindow 248000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover62_63 : Checked 62 63 := single 62 window62.down

set_option maxRecDepth 20000 in
private def window63 : PLift (verifyWindow 252000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover63_64 : Checked 63 64 := single 63 window63.down

set_option maxRecDepth 20000 in
private def window64 : PLift (verifyWindow 256000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover64_65 : Checked 64 65 := single 64 window64.down

set_option maxRecDepth 20000 in
private def window65 : PLift (verifyWindow 260000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover65_66 : Checked 65 66 := single 65 window65.down

set_option maxRecDepth 20000 in
private def window66 : PLift (verifyWindow 264000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover66_67 : Checked 66 67 := single 66 window66.down

set_option maxRecDepth 20000 in
private def window67 : PLift (verifyWindow 268000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover67_68 : Checked 67 68 := single 67 window67.down

set_option maxRecDepth 20000 in
private def window68 : PLift (verifyWindow 272000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover68_69 : Checked 68 69 := single 68 window68.down

set_option maxRecDepth 20000 in
private def window69 : PLift (verifyWindow 276000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover69_70 : Checked 69 70 := single 69 window69.down

set_option maxRecDepth 20000 in
private def window70 : PLift (verifyWindow 280000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover70_71 : Checked 70 71 := single 70 window70.down

set_option maxRecDepth 20000 in
private def window71 : PLift (verifyWindow 284000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover71_72 : Checked 71 72 := single 71 window71.down

set_option maxRecDepth 20000 in
private def window72 : PLift (verifyWindow 288000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover72_73 : Checked 72 73 := single 72 window72.down

set_option maxRecDepth 20000 in
private def window73 : PLift (verifyWindow 292000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover73_74 : Checked 73 74 := single 73 window73.down

set_option maxRecDepth 20000 in
private def window74 : PLift (verifyWindow 296000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover74_75 : Checked 74 75 := single 74 window74.down

set_option maxRecDepth 20000 in
private def window75 : PLift (verifyWindow 300000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover75_76 : Checked 75 76 := single 75 window75.down

set_option maxRecDepth 20000 in
private def window76 : PLift (verifyWindow 304000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover76_77 : Checked 76 77 := single 76 window76.down

set_option maxRecDepth 20000 in
private def window77 : PLift (verifyWindow 308000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover77_78 : Checked 77 78 := single 77 window77.down

set_option maxRecDepth 20000 in
private def window78 : PLift (verifyWindow 312000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover78_79 : Checked 78 79 := single 78 window78.down

set_option maxRecDepth 20000 in
private def window79 : PLift (verifyWindow 316000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover79_80 : Checked 79 80 := single 79 window79.down

set_option maxRecDepth 20000 in
private def window80 : PLift (verifyWindow 320000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover80_81 : Checked 80 81 := single 80 window80.down

set_option maxRecDepth 20000 in
private def window81 : PLift (verifyWindow 324000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover81_82 : Checked 81 82 := single 81 window81.down

set_option maxRecDepth 20000 in
private def window82 : PLift (verifyWindow 328000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover82_83 : Checked 82 83 := single 82 window82.down

set_option maxRecDepth 20000 in
private def window83 : PLift (verifyWindow 332000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover83_84 : Checked 83 84 := single 83 window83.down

set_option maxRecDepth 20000 in
private def window84 : PLift (verifyWindow 336000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover84_85 : Checked 84 85 := single 84 window84.down

set_option maxRecDepth 20000 in
private def window85 : PLift (verifyWindow 340000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover85_86 : Checked 85 86 := single 85 window85.down

set_option maxRecDepth 20000 in
private def window86 : PLift (verifyWindow 344000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover86_87 : Checked 86 87 := single 86 window86.down

set_option maxRecDepth 20000 in
private def window87 : PLift (verifyWindow 348000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover87_88 : Checked 87 88 := single 87 window87.down

set_option maxRecDepth 20000 in
private def window88 : PLift (verifyWindow 352000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover88_89 : Checked 88 89 := single 88 window88.down

set_option maxRecDepth 20000 in
private def window89 : PLift (verifyWindow 356000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover89_90 : Checked 89 90 := single 89 window89.down

set_option maxRecDepth 20000 in
private def window90 : PLift (verifyWindow 360000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover90_91 : Checked 90 91 := single 90 window90.down

set_option maxRecDepth 20000 in
private def window91 : PLift (verifyWindow 364000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover91_92 : Checked 91 92 := single 91 window91.down

set_option maxRecDepth 20000 in
private def window92 : PLift (verifyWindow 368000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover92_93 : Checked 92 93 := single 92 window92.down

set_option maxRecDepth 20000 in
private def window93 : PLift (verifyWindow 372000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover93_94 : Checked 93 94 := single 93 window93.down

set_option maxRecDepth 20000 in
private def window94 : PLift (verifyWindow 376000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover94_95 : Checked 94 95 := single 94 window94.down

set_option maxRecDepth 20000 in
private def window95 : PLift (verifyWindow 380000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover95_96 : Checked 95 96 := single 95 window95.down

set_option maxRecDepth 20000 in
private def window96 : PLift (verifyWindow 384000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover96_97 : Checked 96 97 := single 96 window96.down

set_option maxRecDepth 20000 in
private def window97 : PLift (verifyWindow 388000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover97_98 : Checked 97 98 := single 97 window97.down

set_option maxRecDepth 20000 in
private def window98 : PLift (verifyWindow 392000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover98_99 : Checked 98 99 := single 98 window98.down

set_option maxRecDepth 20000 in
private def window99 : PLift (verifyWindow 396000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover99_100 : Checked 99 100 := single 99 window99.down

set_option maxRecDepth 20000 in
private def window100 : PLift (verifyWindow 400000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover100_101 : Checked 100 101 := single 100 window100.down

set_option maxRecDepth 20000 in
private def window101 : PLift (verifyWindow 404000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover101_102 : Checked 101 102 := single 101 window101.down

set_option maxRecDepth 20000 in
private def window102 : PLift (verifyWindow 408000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover102_103 : Checked 102 103 := single 102 window102.down

set_option maxRecDepth 20000 in
private def window103 : PLift (verifyWindow 412000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover103_104 : Checked 103 104 := single 103 window103.down

set_option maxRecDepth 20000 in
private def window104 : PLift (verifyWindow 416000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover104_105 : Checked 104 105 := single 104 window104.down

set_option maxRecDepth 20000 in
private def window105 : PLift (verifyWindow 420000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover105_106 : Checked 105 106 := single 105 window105.down

set_option maxRecDepth 20000 in
private def window106 : PLift (verifyWindow 424000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover106_107 : Checked 106 107 := single 106 window106.down

set_option maxRecDepth 20000 in
private def window107 : PLift (verifyWindow 428000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover107_108 : Checked 107 108 := single 107 window107.down

set_option maxRecDepth 20000 in
private def window108 : PLift (verifyWindow 432000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover108_109 : Checked 108 109 := single 108 window108.down

set_option maxRecDepth 20000 in
private def window109 : PLift (verifyWindow 436000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover109_110 : Checked 109 110 := single 109 window109.down

set_option maxRecDepth 20000 in
private def window110 : PLift (verifyWindow 440000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover110_111 : Checked 110 111 := single 110 window110.down

set_option maxRecDepth 20000 in
private def window111 : PLift (verifyWindow 444000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover111_112 : Checked 111 112 := single 111 window111.down

set_option maxRecDepth 20000 in
private def window112 : PLift (verifyWindow 448000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover112_113 : Checked 112 113 := single 112 window112.down

set_option maxRecDepth 20000 in
private def window113 : PLift (verifyWindow 452000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover113_114 : Checked 113 114 := single 113 window113.down

set_option maxRecDepth 20000 in
private def window114 : PLift (verifyWindow 456000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover114_115 : Checked 114 115 := single 114 window114.down

set_option maxRecDepth 20000 in
private def window115 : PLift (verifyWindow 460000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover115_116 : Checked 115 116 := single 115 window115.down

set_option maxRecDepth 20000 in
private def window116 : PLift (verifyWindow 464000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover116_117 : Checked 116 117 := single 116 window116.down

set_option maxRecDepth 20000 in
private def window117 : PLift (verifyWindow 468000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover117_118 : Checked 117 118 := single 117 window117.down

set_option maxRecDepth 20000 in
private def window118 : PLift (verifyWindow 472000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover118_119 : Checked 118 119 := single 118 window118.down

set_option maxRecDepth 20000 in
private def window119 : PLift (verifyWindow 476000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover119_120 : Checked 119 120 := single 119 window119.down

set_option maxRecDepth 20000 in
private def window120 : PLift (verifyWindow 480000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover120_121 : Checked 120 121 := single 120 window120.down

set_option maxRecDepth 20000 in
private def window121 : PLift (verifyWindow 484000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover121_122 : Checked 121 122 := single 121 window121.down

set_option maxRecDepth 20000 in
private def window122 : PLift (verifyWindow 488000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover122_123 : Checked 122 123 := single 122 window122.down

set_option maxRecDepth 20000 in
private def window123 : PLift (verifyWindow 492000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover123_124 : Checked 123 124 := single 123 window123.down

set_option maxRecDepth 20000 in
private def window124 : PLift (verifyWindow 496000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover124_125 : Checked 124 125 := single 124 window124.down

set_option maxRecDepth 20000 in
private def window125 : PLift (verifyWindow 500000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover125_126 : Checked 125 126 := single 125 window125.down

set_option maxRecDepth 20000 in
private def window126 : PLift (verifyWindow 504000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover126_127 : Checked 126 127 := single 126 window126.down

set_option maxRecDepth 20000 in
private def window127 : PLift (verifyWindow 508000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover127_128 : Checked 127 128 := single 127 window127.down

set_option maxRecDepth 20000 in
private def window128 : PLift (verifyWindow 512000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover128_129 : Checked 128 129 := single 128 window128.down

set_option maxRecDepth 20000 in
private def window129 : PLift (verifyWindow 516000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover129_130 : Checked 129 130 := single 129 window129.down

set_option maxRecDepth 20000 in
private def window130 : PLift (verifyWindow 520000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover130_131 : Checked 130 131 := single 130 window130.down

set_option maxRecDepth 20000 in
private def window131 : PLift (verifyWindow 524000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover131_132 : Checked 131 132 := single 131 window131.down

set_option maxRecDepth 20000 in
private def window132 : PLift (verifyWindow 528000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover132_133 : Checked 132 133 := single 132 window132.down

set_option maxRecDepth 20000 in
private def window133 : PLift (verifyWindow 532000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover133_134 : Checked 133 134 := single 133 window133.down

set_option maxRecDepth 20000 in
private def window134 : PLift (verifyWindow 536000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover134_135 : Checked 134 135 := single 134 window134.down

set_option maxRecDepth 20000 in
private def window135 : PLift (verifyWindow 540000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover135_136 : Checked 135 136 := single 135 window135.down

set_option maxRecDepth 20000 in
private def window136 : PLift (verifyWindow 544000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover136_137 : Checked 136 137 := single 136 window136.down

set_option maxRecDepth 20000 in
private def window137 : PLift (verifyWindow 548000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover137_138 : Checked 137 138 := single 137 window137.down

set_option maxRecDepth 20000 in
private def window138 : PLift (verifyWindow 552000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover138_139 : Checked 138 139 := single 138 window138.down

set_option maxRecDepth 20000 in
private def window139 : PLift (verifyWindow 556000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover139_140 : Checked 139 140 := single 139 window139.down

set_option maxRecDepth 20000 in
private def window140 : PLift (verifyWindow 560000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover140_141 : Checked 140 141 := single 140 window140.down

set_option maxRecDepth 20000 in
private def window141 : PLift (verifyWindow 564000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover141_142 : Checked 141 142 := single 141 window141.down

set_option maxRecDepth 20000 in
private def window142 : PLift (verifyWindow 568000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover142_143 : Checked 142 143 := single 142 window142.down

set_option maxRecDepth 20000 in
private def window143 : PLift (verifyWindow 572000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover143_144 : Checked 143 144 := single 143 window143.down

set_option maxRecDepth 20000 in
private def window144 : PLift (verifyWindow 576000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover144_145 : Checked 144 145 := single 144 window144.down

set_option maxRecDepth 20000 in
private def window145 : PLift (verifyWindow 580000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover145_146 : Checked 145 146 := single 145 window145.down

set_option maxRecDepth 20000 in
private def window146 : PLift (verifyWindow 584000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover146_147 : Checked 146 147 := single 146 window146.down

set_option maxRecDepth 20000 in
private def window147 : PLift (verifyWindow 588000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover147_148 : Checked 147 148 := single 147 window147.down

set_option maxRecDepth 20000 in
private def window148 : PLift (verifyWindow 592000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover148_149 : Checked 148 149 := single 148 window148.down

set_option maxRecDepth 20000 in
private def window149 : PLift (verifyWindow 596000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover149_150 : Checked 149 150 := single 149 window149.down

set_option maxRecDepth 20000 in
private def window150 : PLift (verifyWindow 600000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover150_151 : Checked 150 151 := single 150 window150.down

set_option maxRecDepth 20000 in
private def window151 : PLift (verifyWindow 604000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover151_152 : Checked 151 152 := single 151 window151.down

set_option maxRecDepth 20000 in
private def window152 : PLift (verifyWindow 608000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover152_153 : Checked 152 153 := single 152 window152.down

set_option maxRecDepth 20000 in
private def window153 : PLift (verifyWindow 612000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover153_154 : Checked 153 154 := single 153 window153.down

set_option maxRecDepth 20000 in
private def window154 : PLift (verifyWindow 616000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover154_155 : Checked 154 155 := single 154 window154.down

set_option maxRecDepth 20000 in
private def window155 : PLift (verifyWindow 620000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover155_156 : Checked 155 156 := single 155 window155.down

set_option maxRecDepth 20000 in
private def window156 : PLift (verifyWindow 624000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover156_157 : Checked 156 157 := single 156 window156.down

set_option maxRecDepth 20000 in
private def window157 : PLift (verifyWindow 628000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover157_158 : Checked 157 158 := single 157 window157.down

set_option maxRecDepth 20000 in
private def window158 : PLift (verifyWindow 632000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover158_159 : Checked 158 159 := single 158 window158.down

set_option maxRecDepth 20000 in
private def window159 : PLift (verifyWindow 636000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover159_160 : Checked 159 160 := single 159 window159.down

set_option maxRecDepth 20000 in
private def window160 : PLift (verifyWindow 640000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover160_161 : Checked 160 161 := single 160 window160.down

set_option maxRecDepth 20000 in
private def window161 : PLift (verifyWindow 644000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover161_162 : Checked 161 162 := single 161 window161.down

set_option maxRecDepth 20000 in
private def window162 : PLift (verifyWindow 648000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover162_163 : Checked 162 163 := single 162 window162.down

set_option maxRecDepth 20000 in
private def window163 : PLift (verifyWindow 652000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover163_164 : Checked 163 164 := single 163 window163.down

set_option maxRecDepth 20000 in
private def window164 : PLift (verifyWindow 656000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover164_165 : Checked 164 165 := single 164 window164.down

set_option maxRecDepth 20000 in
private def window165 : PLift (verifyWindow 660000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover165_166 : Checked 165 166 := single 165 window165.down

set_option maxRecDepth 20000 in
private def window166 : PLift (verifyWindow 664000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover166_167 : Checked 166 167 := single 166 window166.down

set_option maxRecDepth 20000 in
private def window167 : PLift (verifyWindow 668000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover167_168 : Checked 167 168 := single 167 window167.down

set_option maxRecDepth 20000 in
private def window168 : PLift (verifyWindow 672000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover168_169 : Checked 168 169 := single 168 window168.down

set_option maxRecDepth 20000 in
private def window169 : PLift (verifyWindow 676000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover169_170 : Checked 169 170 := single 169 window169.down

set_option maxRecDepth 20000 in
private def window170 : PLift (verifyWindow 680000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover170_171 : Checked 170 171 := single 170 window170.down

set_option maxRecDepth 20000 in
private def window171 : PLift (verifyWindow 684000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover171_172 : Checked 171 172 := single 171 window171.down

set_option maxRecDepth 20000 in
private def window172 : PLift (verifyWindow 688000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover172_173 : Checked 172 173 := single 172 window172.down

set_option maxRecDepth 20000 in
private def window173 : PLift (verifyWindow 692000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover173_174 : Checked 173 174 := single 173 window173.down

set_option maxRecDepth 20000 in
private def window174 : PLift (verifyWindow 696000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover174_175 : Checked 174 175 := single 174 window174.down

set_option maxRecDepth 20000 in
private def window175 : PLift (verifyWindow 700000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover175_176 : Checked 175 176 := single 175 window175.down

set_option maxRecDepth 20000 in
private def window176 : PLift (verifyWindow 704000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover176_177 : Checked 176 177 := single 176 window176.down

set_option maxRecDepth 20000 in
private def window177 : PLift (verifyWindow 708000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover177_178 : Checked 177 178 := single 177 window177.down

set_option maxRecDepth 20000 in
private def window178 : PLift (verifyWindow 712000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover178_179 : Checked 178 179 := single 178 window178.down

set_option maxRecDepth 20000 in
private def window179 : PLift (verifyWindow 716000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover179_180 : Checked 179 180 := single 179 window179.down

set_option maxRecDepth 20000 in
private def window180 : PLift (verifyWindow 720000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover180_181 : Checked 180 181 := single 180 window180.down

set_option maxRecDepth 20000 in
private def window181 : PLift (verifyWindow 724000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover181_182 : Checked 181 182 := single 181 window181.down

set_option maxRecDepth 20000 in
private def window182 : PLift (verifyWindow 728000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover182_183 : Checked 182 183 := single 182 window182.down

set_option maxRecDepth 20000 in
private def window183 : PLift (verifyWindow 732000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover183_184 : Checked 183 184 := single 183 window183.down

set_option maxRecDepth 20000 in
private def window184 : PLift (verifyWindow 736000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover184_185 : Checked 184 185 := single 184 window184.down

set_option maxRecDepth 20000 in
private def window185 : PLift (verifyWindow 740000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover185_186 : Checked 185 186 := single 185 window185.down

set_option maxRecDepth 20000 in
private def window186 : PLift (verifyWindow 744000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover186_187 : Checked 186 187 := single 186 window186.down

set_option maxRecDepth 20000 in
private def window187 : PLift (verifyWindow 748000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover187_188 : Checked 187 188 := single 187 window187.down

set_option maxRecDepth 20000 in
private def window188 : PLift (verifyWindow 752000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover188_189 : Checked 188 189 := single 188 window188.down

set_option maxRecDepth 20000 in
private def window189 : PLift (verifyWindow 756000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover189_190 : Checked 189 190 := single 189 window189.down

set_option maxRecDepth 20000 in
private def window190 : PLift (verifyWindow 760000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover190_191 : Checked 190 191 := single 190 window190.down

set_option maxRecDepth 20000 in
private def window191 : PLift (verifyWindow 764000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover191_192 : Checked 191 192 := single 191 window191.down

set_option maxRecDepth 20000 in
private def window192 : PLift (verifyWindow 768000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover192_193 : Checked 192 193 := single 192 window192.down

set_option maxRecDepth 20000 in
private def window193 : PLift (verifyWindow 772000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover193_194 : Checked 193 194 := single 193 window193.down

set_option maxRecDepth 20000 in
private def window194 : PLift (verifyWindow 776000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover194_195 : Checked 194 195 := single 194 window194.down

set_option maxRecDepth 20000 in
private def window195 : PLift (verifyWindow 780000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover195_196 : Checked 195 196 := single 195 window195.down

set_option maxRecDepth 20000 in
private def window196 : PLift (verifyWindow 784000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover196_197 : Checked 196 197 := single 196 window196.down

set_option maxRecDepth 20000 in
private def window197 : PLift (verifyWindow 788000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover197_198 : Checked 197 198 := single 197 window197.down

set_option maxRecDepth 20000 in
private def window198 : PLift (verifyWindow 792000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover198_199 : Checked 198 199 := single 198 window198.down

set_option maxRecDepth 20000 in
private def window199 : PLift (verifyWindow 796000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover199_200 : Checked 199 200 := single 199 window199.down

set_option maxRecDepth 20000 in
private def window200 : PLift (verifyWindow 800000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover200_201 : Checked 200 201 := single 200 window200.down

set_option maxRecDepth 20000 in
private def window201 : PLift (verifyWindow 804000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover201_202 : Checked 201 202 := single 201 window201.down

set_option maxRecDepth 20000 in
private def window202 : PLift (verifyWindow 808000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover202_203 : Checked 202 203 := single 202 window202.down

set_option maxRecDepth 20000 in
private def window203 : PLift (verifyWindow 812000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover203_204 : Checked 203 204 := single 203 window203.down

set_option maxRecDepth 20000 in
private def window204 : PLift (verifyWindow 816000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover204_205 : Checked 204 205 := single 204 window204.down

set_option maxRecDepth 20000 in
private def window205 : PLift (verifyWindow 820000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover205_206 : Checked 205 206 := single 205 window205.down

set_option maxRecDepth 20000 in
private def window206 : PLift (verifyWindow 824000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover206_207 : Checked 206 207 := single 206 window206.down

set_option maxRecDepth 20000 in
private def window207 : PLift (verifyWindow 828000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover207_208 : Checked 207 208 := single 207 window207.down

set_option maxRecDepth 20000 in
private def window208 : PLift (verifyWindow 832000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover208_209 : Checked 208 209 := single 208 window208.down

set_option maxRecDepth 20000 in
private def window209 : PLift (verifyWindow 836000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover209_210 : Checked 209 210 := single 209 window209.down

set_option maxRecDepth 20000 in
private def window210 : PLift (verifyWindow 840000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover210_211 : Checked 210 211 := single 210 window210.down

set_option maxRecDepth 20000 in
private def window211 : PLift (verifyWindow 844000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover211_212 : Checked 211 212 := single 211 window211.down

set_option maxRecDepth 20000 in
private def window212 : PLift (verifyWindow 848000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover212_213 : Checked 212 213 := single 212 window212.down

set_option maxRecDepth 20000 in
private def window213 : PLift (verifyWindow 852000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover213_214 : Checked 213 214 := single 213 window213.down

set_option maxRecDepth 20000 in
private def window214 : PLift (verifyWindow 856000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover214_215 : Checked 214 215 := single 214 window214.down

set_option maxRecDepth 20000 in
private def window215 : PLift (verifyWindow 860000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover215_216 : Checked 215 216 := single 215 window215.down

set_option maxRecDepth 20000 in
private def window216 : PLift (verifyWindow 864000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover216_217 : Checked 216 217 := single 216 window216.down

set_option maxRecDepth 20000 in
private def window217 : PLift (verifyWindow 868000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover217_218 : Checked 217 218 := single 217 window217.down

set_option maxRecDepth 20000 in
private def window218 : PLift (verifyWindow 872000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover218_219 : Checked 218 219 := single 218 window218.down

set_option maxRecDepth 20000 in
private def window219 : PLift (verifyWindow 876000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover219_220 : Checked 219 220 := single 219 window219.down

set_option maxRecDepth 20000 in
private def window220 : PLift (verifyWindow 880000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover220_221 : Checked 220 221 := single 220 window220.down

set_option maxRecDepth 20000 in
private def window221 : PLift (verifyWindow 884000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover221_222 : Checked 221 222 := single 221 window221.down

set_option maxRecDepth 20000 in
private def window222 : PLift (verifyWindow 888000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover222_223 : Checked 222 223 := single 222 window222.down

set_option maxRecDepth 20000 in
private def window223 : PLift (verifyWindow 892000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover223_224 : Checked 223 224 := single 223 window223.down

set_option maxRecDepth 20000 in
private def window224 : PLift (verifyWindow 896000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover224_225 : Checked 224 225 := single 224 window224.down

set_option maxRecDepth 20000 in
private def window225 : PLift (verifyWindow 900000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover225_226 : Checked 225 226 := single 225 window225.down

set_option maxRecDepth 20000 in
private def window226 : PLift (verifyWindow 904000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover226_227 : Checked 226 227 := single 226 window226.down

set_option maxRecDepth 20000 in
private def window227 : PLift (verifyWindow 908000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover227_228 : Checked 227 228 := single 227 window227.down

set_option maxRecDepth 20000 in
private def window228 : PLift (verifyWindow 912000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover228_229 : Checked 228 229 := single 228 window228.down

set_option maxRecDepth 20000 in
private def window229 : PLift (verifyWindow 916000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover229_230 : Checked 229 230 := single 229 window229.down

set_option maxRecDepth 20000 in
private def window230 : PLift (verifyWindow 920000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover230_231 : Checked 230 231 := single 230 window230.down

set_option maxRecDepth 20000 in
private def window231 : PLift (verifyWindow 924000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover231_232 : Checked 231 232 := single 231 window231.down

set_option maxRecDepth 20000 in
private def window232 : PLift (verifyWindow 928000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover232_233 : Checked 232 233 := single 232 window232.down

set_option maxRecDepth 20000 in
private def window233 : PLift (verifyWindow 932000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover233_234 : Checked 233 234 := single 233 window233.down

set_option maxRecDepth 20000 in
private def window234 : PLift (verifyWindow 936000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover234_235 : Checked 234 235 := single 234 window234.down

set_option maxRecDepth 20000 in
private def window235 : PLift (verifyWindow 940000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover235_236 : Checked 235 236 := single 235 window235.down

set_option maxRecDepth 20000 in
private def window236 : PLift (verifyWindow 944000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover236_237 : Checked 236 237 := single 236 window236.down

set_option maxRecDepth 20000 in
private def window237 : PLift (verifyWindow 948000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover237_238 : Checked 237 238 := single 237 window237.down

set_option maxRecDepth 20000 in
private def window238 : PLift (verifyWindow 952000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover238_239 : Checked 238 239 := single 238 window238.down

set_option maxRecDepth 20000 in
private def window239 : PLift (verifyWindow 956000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover239_240 : Checked 239 240 := single 239 window239.down

set_option maxRecDepth 20000 in
private def window240 : PLift (verifyWindow 960000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover240_241 : Checked 240 241 := single 240 window240.down

set_option maxRecDepth 20000 in
private def window241 : PLift (verifyWindow 964000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover241_242 : Checked 241 242 := single 241 window241.down

set_option maxRecDepth 20000 in
private def window242 : PLift (verifyWindow 968000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover242_243 : Checked 242 243 := single 242 window242.down

set_option maxRecDepth 20000 in
private def window243 : PLift (verifyWindow 972000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover243_244 : Checked 243 244 := single 243 window243.down

set_option maxRecDepth 20000 in
private def window244 : PLift (verifyWindow 976000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover244_245 : Checked 244 245 := single 244 window244.down

set_option maxRecDepth 20000 in
private def window245 : PLift (verifyWindow 980000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover245_246 : Checked 245 246 := single 245 window245.down

set_option maxRecDepth 20000 in
private def window246 : PLift (verifyWindow 984000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover246_247 : Checked 246 247 := single 246 window246.down

set_option maxRecDepth 20000 in
private def window247 : PLift (verifyWindow 988000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover247_248 : Checked 247 248 := single 247 window247.down

set_option maxRecDepth 20000 in
private def window248 : PLift (verifyWindow 992000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover248_249 : Checked 248 249 := single 248 window248.down

set_option maxRecDepth 20000 in
private def window249 : PLift (verifyWindow 996000001 4000000 = true) :=
  ⟨by decide +kernel⟩
private theorem cover249_250 : Checked 249 250 := single 249 window249.down
private theorem cover0_2 : Checked 0 2 := joinChecked cover0_1 cover1_2
private theorem cover2_4 : Checked 2 4 := joinChecked cover2_3 cover3_4
private theorem cover4_6 : Checked 4 6 := joinChecked cover4_5 cover5_6
private theorem cover6_8 : Checked 6 8 := joinChecked cover6_7 cover7_8
private theorem cover8_10 : Checked 8 10 := joinChecked cover8_9 cover9_10
private theorem cover10_12 : Checked 10 12 := joinChecked cover10_11 cover11_12
private theorem cover12_14 : Checked 12 14 := joinChecked cover12_13 cover13_14
private theorem cover14_16 : Checked 14 16 := joinChecked cover14_15 cover15_16
private theorem cover16_18 : Checked 16 18 := joinChecked cover16_17 cover17_18
private theorem cover18_20 : Checked 18 20 := joinChecked cover18_19 cover19_20
private theorem cover20_22 : Checked 20 22 := joinChecked cover20_21 cover21_22
private theorem cover22_24 : Checked 22 24 := joinChecked cover22_23 cover23_24
private theorem cover24_26 : Checked 24 26 := joinChecked cover24_25 cover25_26
private theorem cover26_28 : Checked 26 28 := joinChecked cover26_27 cover27_28
private theorem cover28_30 : Checked 28 30 := joinChecked cover28_29 cover29_30
private theorem cover30_32 : Checked 30 32 := joinChecked cover30_31 cover31_32
private theorem cover32_34 : Checked 32 34 := joinChecked cover32_33 cover33_34
private theorem cover34_36 : Checked 34 36 := joinChecked cover34_35 cover35_36
private theorem cover36_38 : Checked 36 38 := joinChecked cover36_37 cover37_38
private theorem cover38_40 : Checked 38 40 := joinChecked cover38_39 cover39_40
private theorem cover40_42 : Checked 40 42 := joinChecked cover40_41 cover41_42
private theorem cover42_44 : Checked 42 44 := joinChecked cover42_43 cover43_44
private theorem cover44_46 : Checked 44 46 := joinChecked cover44_45 cover45_46
private theorem cover46_48 : Checked 46 48 := joinChecked cover46_47 cover47_48
private theorem cover48_50 : Checked 48 50 := joinChecked cover48_49 cover49_50
private theorem cover50_52 : Checked 50 52 := joinChecked cover50_51 cover51_52
private theorem cover52_54 : Checked 52 54 := joinChecked cover52_53 cover53_54
private theorem cover54_56 : Checked 54 56 := joinChecked cover54_55 cover55_56
private theorem cover56_58 : Checked 56 58 := joinChecked cover56_57 cover57_58
private theorem cover58_60 : Checked 58 60 := joinChecked cover58_59 cover59_60
private theorem cover60_62 : Checked 60 62 := joinChecked cover60_61 cover61_62
private theorem cover62_64 : Checked 62 64 := joinChecked cover62_63 cover63_64
private theorem cover64_66 : Checked 64 66 := joinChecked cover64_65 cover65_66
private theorem cover66_68 : Checked 66 68 := joinChecked cover66_67 cover67_68
private theorem cover68_70 : Checked 68 70 := joinChecked cover68_69 cover69_70
private theorem cover70_72 : Checked 70 72 := joinChecked cover70_71 cover71_72
private theorem cover72_74 : Checked 72 74 := joinChecked cover72_73 cover73_74
private theorem cover74_76 : Checked 74 76 := joinChecked cover74_75 cover75_76
private theorem cover76_78 : Checked 76 78 := joinChecked cover76_77 cover77_78
private theorem cover78_80 : Checked 78 80 := joinChecked cover78_79 cover79_80
private theorem cover80_82 : Checked 80 82 := joinChecked cover80_81 cover81_82
private theorem cover82_84 : Checked 82 84 := joinChecked cover82_83 cover83_84
private theorem cover84_86 : Checked 84 86 := joinChecked cover84_85 cover85_86
private theorem cover86_88 : Checked 86 88 := joinChecked cover86_87 cover87_88
private theorem cover88_90 : Checked 88 90 := joinChecked cover88_89 cover89_90
private theorem cover90_92 : Checked 90 92 := joinChecked cover90_91 cover91_92
private theorem cover92_94 : Checked 92 94 := joinChecked cover92_93 cover93_94
private theorem cover94_96 : Checked 94 96 := joinChecked cover94_95 cover95_96
private theorem cover96_98 : Checked 96 98 := joinChecked cover96_97 cover97_98
private theorem cover98_100 : Checked 98 100 := joinChecked cover98_99 cover99_100
private theorem cover100_102 : Checked 100 102 := joinChecked cover100_101 cover101_102
private theorem cover102_104 : Checked 102 104 := joinChecked cover102_103 cover103_104
private theorem cover104_106 : Checked 104 106 := joinChecked cover104_105 cover105_106
private theorem cover106_108 : Checked 106 108 := joinChecked cover106_107 cover107_108
private theorem cover108_110 : Checked 108 110 := joinChecked cover108_109 cover109_110
private theorem cover110_112 : Checked 110 112 := joinChecked cover110_111 cover111_112
private theorem cover112_114 : Checked 112 114 := joinChecked cover112_113 cover113_114
private theorem cover114_116 : Checked 114 116 := joinChecked cover114_115 cover115_116
private theorem cover116_118 : Checked 116 118 := joinChecked cover116_117 cover117_118
private theorem cover118_120 : Checked 118 120 := joinChecked cover118_119 cover119_120
private theorem cover120_122 : Checked 120 122 := joinChecked cover120_121 cover121_122
private theorem cover122_124 : Checked 122 124 := joinChecked cover122_123 cover123_124
private theorem cover124_126 : Checked 124 126 := joinChecked cover124_125 cover125_126
private theorem cover126_128 : Checked 126 128 := joinChecked cover126_127 cover127_128
private theorem cover128_130 : Checked 128 130 := joinChecked cover128_129 cover129_130
private theorem cover130_132 : Checked 130 132 := joinChecked cover130_131 cover131_132
private theorem cover132_134 : Checked 132 134 := joinChecked cover132_133 cover133_134
private theorem cover134_136 : Checked 134 136 := joinChecked cover134_135 cover135_136
private theorem cover136_138 : Checked 136 138 := joinChecked cover136_137 cover137_138
private theorem cover138_140 : Checked 138 140 := joinChecked cover138_139 cover139_140
private theorem cover140_142 : Checked 140 142 := joinChecked cover140_141 cover141_142
private theorem cover142_144 : Checked 142 144 := joinChecked cover142_143 cover143_144
private theorem cover144_146 : Checked 144 146 := joinChecked cover144_145 cover145_146
private theorem cover146_148 : Checked 146 148 := joinChecked cover146_147 cover147_148
private theorem cover148_150 : Checked 148 150 := joinChecked cover148_149 cover149_150
private theorem cover150_152 : Checked 150 152 := joinChecked cover150_151 cover151_152
private theorem cover152_154 : Checked 152 154 := joinChecked cover152_153 cover153_154
private theorem cover154_156 : Checked 154 156 := joinChecked cover154_155 cover155_156
private theorem cover156_158 : Checked 156 158 := joinChecked cover156_157 cover157_158
private theorem cover158_160 : Checked 158 160 := joinChecked cover158_159 cover159_160
private theorem cover160_162 : Checked 160 162 := joinChecked cover160_161 cover161_162
private theorem cover162_164 : Checked 162 164 := joinChecked cover162_163 cover163_164
private theorem cover164_166 : Checked 164 166 := joinChecked cover164_165 cover165_166
private theorem cover166_168 : Checked 166 168 := joinChecked cover166_167 cover167_168
private theorem cover168_170 : Checked 168 170 := joinChecked cover168_169 cover169_170
private theorem cover170_172 : Checked 170 172 := joinChecked cover170_171 cover171_172
private theorem cover172_174 : Checked 172 174 := joinChecked cover172_173 cover173_174
private theorem cover174_176 : Checked 174 176 := joinChecked cover174_175 cover175_176
private theorem cover176_178 : Checked 176 178 := joinChecked cover176_177 cover177_178
private theorem cover178_180 : Checked 178 180 := joinChecked cover178_179 cover179_180
private theorem cover180_182 : Checked 180 182 := joinChecked cover180_181 cover181_182
private theorem cover182_184 : Checked 182 184 := joinChecked cover182_183 cover183_184
private theorem cover184_186 : Checked 184 186 := joinChecked cover184_185 cover185_186
private theorem cover186_188 : Checked 186 188 := joinChecked cover186_187 cover187_188
private theorem cover188_190 : Checked 188 190 := joinChecked cover188_189 cover189_190
private theorem cover190_192 : Checked 190 192 := joinChecked cover190_191 cover191_192
private theorem cover192_194 : Checked 192 194 := joinChecked cover192_193 cover193_194
private theorem cover194_196 : Checked 194 196 := joinChecked cover194_195 cover195_196
private theorem cover196_198 : Checked 196 198 := joinChecked cover196_197 cover197_198
private theorem cover198_200 : Checked 198 200 := joinChecked cover198_199 cover199_200
private theorem cover200_202 : Checked 200 202 := joinChecked cover200_201 cover201_202
private theorem cover202_204 : Checked 202 204 := joinChecked cover202_203 cover203_204
private theorem cover204_206 : Checked 204 206 := joinChecked cover204_205 cover205_206
private theorem cover206_208 : Checked 206 208 := joinChecked cover206_207 cover207_208
private theorem cover208_210 : Checked 208 210 := joinChecked cover208_209 cover209_210
private theorem cover210_212 : Checked 210 212 := joinChecked cover210_211 cover211_212
private theorem cover212_214 : Checked 212 214 := joinChecked cover212_213 cover213_214
private theorem cover214_216 : Checked 214 216 := joinChecked cover214_215 cover215_216
private theorem cover216_218 : Checked 216 218 := joinChecked cover216_217 cover217_218
private theorem cover218_220 : Checked 218 220 := joinChecked cover218_219 cover219_220
private theorem cover220_222 : Checked 220 222 := joinChecked cover220_221 cover221_222
private theorem cover222_224 : Checked 222 224 := joinChecked cover222_223 cover223_224
private theorem cover224_226 : Checked 224 226 := joinChecked cover224_225 cover225_226
private theorem cover226_228 : Checked 226 228 := joinChecked cover226_227 cover227_228
private theorem cover228_230 : Checked 228 230 := joinChecked cover228_229 cover229_230
private theorem cover230_232 : Checked 230 232 := joinChecked cover230_231 cover231_232
private theorem cover232_234 : Checked 232 234 := joinChecked cover232_233 cover233_234
private theorem cover234_236 : Checked 234 236 := joinChecked cover234_235 cover235_236
private theorem cover236_238 : Checked 236 238 := joinChecked cover236_237 cover237_238
private theorem cover238_240 : Checked 238 240 := joinChecked cover238_239 cover239_240
private theorem cover240_242 : Checked 240 242 := joinChecked cover240_241 cover241_242
private theorem cover242_244 : Checked 242 244 := joinChecked cover242_243 cover243_244
private theorem cover244_246 : Checked 244 246 := joinChecked cover244_245 cover245_246
private theorem cover246_248 : Checked 246 248 := joinChecked cover246_247 cover247_248
private theorem cover248_250 : Checked 248 250 := joinChecked cover248_249 cover249_250
private theorem cover0_4 : Checked 0 4 := joinChecked cover0_2 cover2_4
private theorem cover4_8 : Checked 4 8 := joinChecked cover4_6 cover6_8
private theorem cover8_12 : Checked 8 12 := joinChecked cover8_10 cover10_12
private theorem cover12_16 : Checked 12 16 := joinChecked cover12_14 cover14_16
private theorem cover16_20 : Checked 16 20 := joinChecked cover16_18 cover18_20
private theorem cover20_24 : Checked 20 24 := joinChecked cover20_22 cover22_24
private theorem cover24_28 : Checked 24 28 := joinChecked cover24_26 cover26_28
private theorem cover28_32 : Checked 28 32 := joinChecked cover28_30 cover30_32
private theorem cover32_36 : Checked 32 36 := joinChecked cover32_34 cover34_36
private theorem cover36_40 : Checked 36 40 := joinChecked cover36_38 cover38_40
private theorem cover40_44 : Checked 40 44 := joinChecked cover40_42 cover42_44
private theorem cover44_48 : Checked 44 48 := joinChecked cover44_46 cover46_48
private theorem cover48_52 : Checked 48 52 := joinChecked cover48_50 cover50_52
private theorem cover52_56 : Checked 52 56 := joinChecked cover52_54 cover54_56
private theorem cover56_60 : Checked 56 60 := joinChecked cover56_58 cover58_60
private theorem cover60_64 : Checked 60 64 := joinChecked cover60_62 cover62_64
private theorem cover64_68 : Checked 64 68 := joinChecked cover64_66 cover66_68
private theorem cover68_72 : Checked 68 72 := joinChecked cover68_70 cover70_72
private theorem cover72_76 : Checked 72 76 := joinChecked cover72_74 cover74_76
private theorem cover76_80 : Checked 76 80 := joinChecked cover76_78 cover78_80
private theorem cover80_84 : Checked 80 84 := joinChecked cover80_82 cover82_84
private theorem cover84_88 : Checked 84 88 := joinChecked cover84_86 cover86_88
private theorem cover88_92 : Checked 88 92 := joinChecked cover88_90 cover90_92
private theorem cover92_96 : Checked 92 96 := joinChecked cover92_94 cover94_96
private theorem cover96_100 : Checked 96 100 := joinChecked cover96_98 cover98_100
private theorem cover100_104 : Checked 100 104 := joinChecked cover100_102 cover102_104
private theorem cover104_108 : Checked 104 108 := joinChecked cover104_106 cover106_108
private theorem cover108_112 : Checked 108 112 := joinChecked cover108_110 cover110_112
private theorem cover112_116 : Checked 112 116 := joinChecked cover112_114 cover114_116
private theorem cover116_120 : Checked 116 120 := joinChecked cover116_118 cover118_120
private theorem cover120_124 : Checked 120 124 := joinChecked cover120_122 cover122_124
private theorem cover124_128 : Checked 124 128 := joinChecked cover124_126 cover126_128
private theorem cover128_132 : Checked 128 132 := joinChecked cover128_130 cover130_132
private theorem cover132_136 : Checked 132 136 := joinChecked cover132_134 cover134_136
private theorem cover136_140 : Checked 136 140 := joinChecked cover136_138 cover138_140
private theorem cover140_144 : Checked 140 144 := joinChecked cover140_142 cover142_144
private theorem cover144_148 : Checked 144 148 := joinChecked cover144_146 cover146_148
private theorem cover148_152 : Checked 148 152 := joinChecked cover148_150 cover150_152
private theorem cover152_156 : Checked 152 156 := joinChecked cover152_154 cover154_156
private theorem cover156_160 : Checked 156 160 := joinChecked cover156_158 cover158_160
private theorem cover160_164 : Checked 160 164 := joinChecked cover160_162 cover162_164
private theorem cover164_168 : Checked 164 168 := joinChecked cover164_166 cover166_168
private theorem cover168_172 : Checked 168 172 := joinChecked cover168_170 cover170_172
private theorem cover172_176 : Checked 172 176 := joinChecked cover172_174 cover174_176
private theorem cover176_180 : Checked 176 180 := joinChecked cover176_178 cover178_180
private theorem cover180_184 : Checked 180 184 := joinChecked cover180_182 cover182_184
private theorem cover184_188 : Checked 184 188 := joinChecked cover184_186 cover186_188
private theorem cover188_192 : Checked 188 192 := joinChecked cover188_190 cover190_192
private theorem cover192_196 : Checked 192 196 := joinChecked cover192_194 cover194_196
private theorem cover196_200 : Checked 196 200 := joinChecked cover196_198 cover198_200
private theorem cover200_204 : Checked 200 204 := joinChecked cover200_202 cover202_204
private theorem cover204_208 : Checked 204 208 := joinChecked cover204_206 cover206_208
private theorem cover208_212 : Checked 208 212 := joinChecked cover208_210 cover210_212
private theorem cover212_216 : Checked 212 216 := joinChecked cover212_214 cover214_216
private theorem cover216_220 : Checked 216 220 := joinChecked cover216_218 cover218_220
private theorem cover220_224 : Checked 220 224 := joinChecked cover220_222 cover222_224
private theorem cover224_228 : Checked 224 228 := joinChecked cover224_226 cover226_228
private theorem cover228_232 : Checked 228 232 := joinChecked cover228_230 cover230_232
private theorem cover232_236 : Checked 232 236 := joinChecked cover232_234 cover234_236
private theorem cover236_240 : Checked 236 240 := joinChecked cover236_238 cover238_240
private theorem cover240_244 : Checked 240 244 := joinChecked cover240_242 cover242_244
private theorem cover244_248 : Checked 244 248 := joinChecked cover244_246 cover246_248
private theorem cover0_8 : Checked 0 8 := joinChecked cover0_4 cover4_8
private theorem cover8_16 : Checked 8 16 := joinChecked cover8_12 cover12_16
private theorem cover16_24 : Checked 16 24 := joinChecked cover16_20 cover20_24
private theorem cover24_32 : Checked 24 32 := joinChecked cover24_28 cover28_32
private theorem cover32_40 : Checked 32 40 := joinChecked cover32_36 cover36_40
private theorem cover40_48 : Checked 40 48 := joinChecked cover40_44 cover44_48
private theorem cover48_56 : Checked 48 56 := joinChecked cover48_52 cover52_56
private theorem cover56_64 : Checked 56 64 := joinChecked cover56_60 cover60_64
private theorem cover64_72 : Checked 64 72 := joinChecked cover64_68 cover68_72
private theorem cover72_80 : Checked 72 80 := joinChecked cover72_76 cover76_80
private theorem cover80_88 : Checked 80 88 := joinChecked cover80_84 cover84_88
private theorem cover88_96 : Checked 88 96 := joinChecked cover88_92 cover92_96
private theorem cover96_104 : Checked 96 104 := joinChecked cover96_100 cover100_104
private theorem cover104_112 : Checked 104 112 := joinChecked cover104_108 cover108_112
private theorem cover112_120 : Checked 112 120 := joinChecked cover112_116 cover116_120
private theorem cover120_128 : Checked 120 128 := joinChecked cover120_124 cover124_128
private theorem cover128_136 : Checked 128 136 := joinChecked cover128_132 cover132_136
private theorem cover136_144 : Checked 136 144 := joinChecked cover136_140 cover140_144
private theorem cover144_152 : Checked 144 152 := joinChecked cover144_148 cover148_152
private theorem cover152_160 : Checked 152 160 := joinChecked cover152_156 cover156_160
private theorem cover160_168 : Checked 160 168 := joinChecked cover160_164 cover164_168
private theorem cover168_176 : Checked 168 176 := joinChecked cover168_172 cover172_176
private theorem cover176_184 : Checked 176 184 := joinChecked cover176_180 cover180_184
private theorem cover184_192 : Checked 184 192 := joinChecked cover184_188 cover188_192
private theorem cover192_200 : Checked 192 200 := joinChecked cover192_196 cover196_200
private theorem cover200_208 : Checked 200 208 := joinChecked cover200_204 cover204_208
private theorem cover208_216 : Checked 208 216 := joinChecked cover208_212 cover212_216
private theorem cover216_224 : Checked 216 224 := joinChecked cover216_220 cover220_224
private theorem cover224_232 : Checked 224 232 := joinChecked cover224_228 cover228_232
private theorem cover232_240 : Checked 232 240 := joinChecked cover232_236 cover236_240
private theorem cover240_248 : Checked 240 248 := joinChecked cover240_244 cover244_248
private theorem cover0_16 : Checked 0 16 := joinChecked cover0_8 cover8_16
private theorem cover16_32 : Checked 16 32 := joinChecked cover16_24 cover24_32
private theorem cover32_48 : Checked 32 48 := joinChecked cover32_40 cover40_48
private theorem cover48_64 : Checked 48 64 := joinChecked cover48_56 cover56_64
private theorem cover64_80 : Checked 64 80 := joinChecked cover64_72 cover72_80
private theorem cover80_96 : Checked 80 96 := joinChecked cover80_88 cover88_96
private theorem cover96_112 : Checked 96 112 := joinChecked cover96_104 cover104_112
private theorem cover112_128 : Checked 112 128 := joinChecked cover112_120 cover120_128
private theorem cover128_144 : Checked 128 144 := joinChecked cover128_136 cover136_144
private theorem cover144_160 : Checked 144 160 := joinChecked cover144_152 cover152_160
private theorem cover160_176 : Checked 160 176 := joinChecked cover160_168 cover168_176
private theorem cover176_192 : Checked 176 192 := joinChecked cover176_184 cover184_192
private theorem cover192_208 : Checked 192 208 := joinChecked cover192_200 cover200_208
private theorem cover208_224 : Checked 208 224 := joinChecked cover208_216 cover216_224
private theorem cover224_240 : Checked 224 240 := joinChecked cover224_232 cover232_240
private theorem cover240_250 : Checked 240 250 := joinChecked cover240_248 cover248_250
private theorem cover0_32 : Checked 0 32 := joinChecked cover0_16 cover16_32
private theorem cover32_64 : Checked 32 64 := joinChecked cover32_48 cover48_64
private theorem cover64_96 : Checked 64 96 := joinChecked cover64_80 cover80_96
private theorem cover96_128 : Checked 96 128 := joinChecked cover96_112 cover112_128
private theorem cover128_160 : Checked 128 160 := joinChecked cover128_144 cover144_160
private theorem cover160_192 : Checked 160 192 := joinChecked cover160_176 cover176_192
private theorem cover192_224 : Checked 192 224 := joinChecked cover192_208 cover208_224
private theorem cover224_250 : Checked 224 250 := joinChecked cover224_240 cover240_250
private theorem cover0_64 : Checked 0 64 := joinChecked cover0_32 cover32_64
private theorem cover64_128 : Checked 64 128 := joinChecked cover64_96 cover96_128
private theorem cover128_192 : Checked 128 192 := joinChecked cover128_160 cover160_192
private theorem cover192_250 : Checked 192 250 := joinChecked cover192_224 cover224_250
private theorem cover0_128 : Checked 0 128 := joinChecked cover0_64 cover64_128
private theorem cover128_250 : Checked 128 250 := joinChecked cover128_192 cover192_250
private theorem cover0_250 : Checked 0 250 := joinChecked cover0_128 cover128_250

theorem throughBillion (n : ℕ) (hn : 0 < n) (hN : n ≤ 1000000000) : Rep n := by
  let j := (n-1) / 4000000
  let i := (n-1) % 4000000
  have hj : j < 250 := by dsimp [j]; omega
  have hi : i < 4000000 := Nat.mod_lt _ (by decide)
  have hn' : n = 1+j*4000000+i := by dsimp [j,i]; omega
  simpa only [← hn'] using verifyWindow_sound hi (cover0_250 j (Nat.zero_le _) hj)

end CubeWindows

theorem OMA.solution : OMA.R_oeis_a352503_R1_H2_R1.H1 := by
  intro n hn hN _
  exact CubeWindows.throughBillion n (by omega) hN

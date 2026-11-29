module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

@[expose] public section

namespace Erdos142Wave3

open Finset

/-- A subset of `[1,N]` encoded by its membership bits. -/
def points (N mask : ℕ) : Finset ℕ :=
  (Icc 1 N).filter fun x => mask.testBit x

/-- The bit at `a` is set if `a, a+d, …, a+j*d` all belong to the mask. -/
def starts (mask d : ℕ) : ℕ → ℕ
  | 0 => mask
  | j + 1 => starts mask d j &&& (mask >>> ((j + 1) * d))

private theorem testBit_starts (mask d a j : ℕ)
    (all : ∀ i ≤ j, mask.testBit (a + i * d) = true) :
    (starts mask d j).testBit a = true := by
  induction j with
  | zero => simpa [starts] using all 0 (Nat.zero_le _)
  | succ j ih =>
    simp only [starts, Nat.testBit_and, Nat.testBit_shiftRight, Bool.and_eq_true]
    exact ⟨ih (fun i hi => all i (Nat.le_trans hi (Nat.le_succ _))),
      by simpa [Nat.add_comm] using all (j + 1) le_rfl⟩

/-- Check all possible nonzero differences, using one bit mask for all starts. -/
def valid (k N mask : ℕ) : Bool :=
  (List.range (N / (k - 1) + 1)).all fun d =>
    d == 0 || starts mask d (k - 1) == 0

private theorem free_of_certificate (k N mask : ℕ) (hk : 1 < k)
    (check : valid k N mask = true) : ((points N mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree k := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (i : ℕ) (hi : i < k) : a + i * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨i, by exact_mod_cast hi, by simp⟩
  have last := (mem_Icc.mp (inRange (mem (k - 1) (by omega)))).2
  have pos : d ≠ 0 := by
    rintro rfl
    have single : T = {a} := by
      rw [shape]
      ext x
      constructor
      · rintro ⟨i, _, rfl⟩
        simp
      · rintro rfl
        exact ⟨0, by exact_mod_cast (show 0 < k by omega), by simp⟩
    rw [single] at cardT
    have hcard : (1 : ℕ) = k := by
      exact_mod_cast (show ((1 : ℕ) : ℕ∞) = (k : ℕ∞) by simpa using cardT)
    omega
  have step : d ≤ N / (k - 1) :=
    (Nat.le_div_iff_mul_le (by omega)).2 (by rw [Nat.mul_comm]; omega)
  have zero : starts mask d (k - 1) = 0 := by
    have h := List.all_eq_true.mp check d (List.mem_range.mpr (Nat.lt_succ_of_le step))
    simpa [pos] using h
  have bit := testBit_starts mask d a (k - 1) fun i hi => (mem_filter.mp (mem i (by omega))).2
  simp [zero] at bit

/-- `Set.IsAPOfLengthFree.maxCard` is the definition abbreviated by `Erdos142.r`. -/
theorem bound_of_certificate (k N mask m : ℕ) (hk : 1 < k)
    (size : (points N mask).card = m) (check : valid k N mask = true) :
    m ≤ Set.IsAPOfLengthFree.maxCard k N := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  have free := free_of_certificate k N mask hk check
  rw [← size]
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · exact ⟨S, inRange, free, rfl⟩

theorem r_mono (k N M : ℕ) (h : N ≤ M) :
    Set.IsAPOfLengthFree.maxCard k N ≤ Set.IsAPOfLengthFree.maxCard k M := by
  apply csSup_le_csSup
  · refine ⟨M, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · refine ⟨0, ∅, empty_subset _, ?_, by simp⟩
    intro T hT hAP
    by_contra! hlarge
    have hempty : T = ∅ := Set.subset_empty_iff.mp (by simpa using hT)
    subst T
    exact Set.not_isAPOfLength_empty (lt_trans (by norm_num) hlarge) hAP
  · rintro _ ⟨A, hA, hfree, rfl⟩
    refine ⟨A, hA.trans ?_, hfree, rfl⟩
    intro x hx
    exact mem_Icc.mpr ⟨(mem_Icc.mp hx).1, (mem_Icc.mp hx).2.trans h⟩

-- Generated bounds follow.

theorem lower_4_151 : 60 ≤ Set.IsAPOfLengthFree.maxCard 4 151 := by
  apply bound_of_certificate 4 151 4108145996545075677209676283781012233391970106
  all_goals decide +kernel

theorem lower_4_173 : 66 ≤ Set.IsAPOfLengthFree.maxCard 4 173 := by
  apply bound_of_certificate 4 173 22178894208854489477578815912443168736085863696504550
  all_goals decide +kernel

theorem lower_4_205 : 74 ≤ Set.IsAPOfLengthFree.maxCard 4 205 := by
  apply bound_of_certificate 4 205 72786204362565271673127029063018408477899413833485315005770574
  all_goals decide +kernel

theorem lower_4_206 : 74 ≤ Set.IsAPOfLengthFree.maxCard 4 206 := by
  exact lower_4_205.trans (r_mono 4 205 206 (by decide +kernel))

theorem lower_4_207 : 74 ≤ Set.IsAPOfLengthFree.maxCard 4 207 := by
  exact lower_4_205.trans (r_mono 4 205 207 (by decide +kernel))

theorem lower_4_208 : 74 ≤ Set.IsAPOfLengthFree.maxCard 4 208 := by
  exact lower_4_205.trans (r_mono 4 205 208 (by decide +kernel))

theorem lower_4_209 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 209 := by
  apply bound_of_certificate 4 209 1113897096110864107769992707530748886402966254539395758543733562
  all_goals decide +kernel

theorem lower_4_210 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 210 := by
  exact lower_4_209.trans (r_mono 4 209 210 (by decide +kernel))

theorem lower_4_211 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 211 := by
  exact lower_4_209.trans (r_mono 4 209 211 (by decide +kernel))

theorem lower_4_212 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 212 := by
  exact lower_4_209.trans (r_mono 4 209 212 (by decide +kernel))

theorem lower_4_213 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 213 := by
  exact lower_4_209.trans (r_mono 4 209 213 (by decide +kernel))

theorem lower_4_214 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 214 := by
  exact lower_4_209.trans (r_mono 4 209 214 (by decide +kernel))

theorem lower_4_215 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 215 := by
  exact lower_4_209.trans (r_mono 4 209 215 (by decide +kernel))

theorem lower_4_216 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 216 := by
  exact lower_4_209.trans (r_mono 4 209 216 (by decide +kernel))

theorem lower_4_217 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 217 := by
  exact lower_4_209.trans (r_mono 4 209 217 (by decide +kernel))

theorem lower_4_218 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 218 := by
  exact lower_4_209.trans (r_mono 4 209 218 (by decide +kernel))

theorem lower_4_219 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 219 := by
  exact lower_4_209.trans (r_mono 4 209 219 (by decide +kernel))

theorem lower_4_220 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 220 := by
  exact lower_4_209.trans (r_mono 4 209 220 (by decide +kernel))

theorem lower_4_221 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 221 := by
  exact lower_4_209.trans (r_mono 4 209 221 (by decide +kernel))

theorem lower_4_222 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 222 := by
  exact lower_4_209.trans (r_mono 4 209 222 (by decide +kernel))

theorem lower_4_223 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 223 := by
  exact lower_4_209.trans (r_mono 4 209 223 (by decide +kernel))

theorem lower_4_224 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 224 := by
  exact lower_4_209.trans (r_mono 4 209 224 (by decide +kernel))

theorem lower_4_225 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 225 := by
  exact lower_4_209.trans (r_mono 4 209 225 (by decide +kernel))

theorem lower_4_226 : 75 ≤ Set.IsAPOfLengthFree.maxCard 4 226 := by
  exact lower_4_209.trans (r_mono 4 209 226 (by decide +kernel))

theorem lower_4_227 : 76 ≤ Set.IsAPOfLengthFree.maxCard 4 227 := by
  apply bound_of_certificate 4 227 341779023744846118560708986761629904698132396932493646157273378268526
  all_goals decide +kernel

theorem lower_4_228 : 76 ≤ Set.IsAPOfLengthFree.maxCard 4 228 := by
  exact lower_4_227.trans (r_mono 4 227 228 (by decide +kernel))

theorem lower_4_229 : 76 ≤ Set.IsAPOfLengthFree.maxCard 4 229 := by
  exact lower_4_227.trans (r_mono 4 227 229 (by decide +kernel))

theorem lower_4_230 : 77 ≤ Set.IsAPOfLengthFree.maxCard 4 230 := by
  apply bound_of_certificate 4 230 2685928827121373015021607345130551270501630818563167193010261667816814
  all_goals decide +kernel

theorem lower_4_231 : 77 ≤ Set.IsAPOfLengthFree.maxCard 4 231 := by
  exact lower_4_230.trans (r_mono 4 230 231 (by decide +kernel))

theorem lower_4_232 : 78 ≤ Set.IsAPOfLengthFree.maxCard 4 232 := by
  apply bound_of_certificate 4 232 11315294955604228908297867508625015734437372743335508486732735176945710
  all_goals decide +kernel

theorem lower_4_233 : 78 ≤ Set.IsAPOfLengthFree.maxCard 4 233 := by
  exact lower_4_232.trans (r_mono 4 232 233 (by decide +kernel))

theorem lower_4_234 : 79 ≤ Set.IsAPOfLengthFree.maxCard 4 234 := by
  apply bound_of_certificate 4 234 43747715039340303175770750305488627801360946807359186708130992418371350
  all_goals decide +kernel

theorem lower_4_235 : 79 ≤ Set.IsAPOfLengthFree.maxCard 4 235 := by
  exact lower_4_234.trans (r_mono 4 234 235 (by decide +kernel))

theorem lower_4_236 : 79 ≤ Set.IsAPOfLengthFree.maxCard 4 236 := by
  exact lower_4_234.trans (r_mono 4 234 236 (by decide +kernel))

theorem lower_4_237 : 80 ≤ Set.IsAPOfLengthFree.maxCard 4 237 := by
  apply bound_of_certificate 4 237 343798889871535745922765740176710562624208744776085400705313493480552214
  all_goals decide +kernel

theorem lower_4_238 : 80 ≤ Set.IsAPOfLengthFree.maxCard 4 238 := by
  exact lower_4_237.trans (r_mono 4 237 238 (by decide +kernel))

theorem lower_4_239 : 80 ≤ Set.IsAPOfLengthFree.maxCard 4 239 := by
  exact lower_4_237.trans (r_mono 4 237 239 (by decide +kernel))

theorem lower_4_240 : 80 ≤ Set.IsAPOfLengthFree.maxCard 4 240 := by
  exact lower_4_237.trans (r_mono 4 237 240 (by decide +kernel))

theorem lower_5_126 : 73 ≤ Set.IsAPOfLengthFree.maxCard 5 126 := by
  apply bound_of_certificate 5 126 126195803378636839645318383619577445342
  all_goals decide +kernel

theorem lower_5_130 : 74 ≤ Set.IsAPOfLengthFree.maxCard 5 130 := by
  apply bound_of_certificate 5 130 2370994979331172019797415068866631671542
  all_goals decide +kernel

theorem lower_5_201 : 113 ≤ Set.IsAPOfLengthFree.maxCard 5 201 := by
  apply bound_of_certificate 5 201 3262472960281707087889336348295321711275364341510058649025502
  all_goals decide +kernel

theorem lower_5_202 : 114 ≤ Set.IsAPOfLengthFree.maxCard 5 202 := by
  apply bound_of_certificate 5 202 9690225137317668190057184717659972121364176316641229990231006
  all_goals decide +kernel

theorem lower_5_203 : 115 ≤ Set.IsAPOfLengthFree.maxCard 5 203 := by
  apply bound_of_certificate 5 203 22545729491389590394392881456389272941541800266903572672642014
  all_goals decide +kernel

theorem lower_5_204 : 116 ≤ Set.IsAPOfLengthFree.maxCard 5 204 := by
  apply bound_of_certificate 5 204 48256738199533434803064274933847874581897048167428258037464030
  all_goals decide +kernel

theorem lower_5_205 : 116 ≤ Set.IsAPOfLengthFree.maxCard 5 205 := by
  exact lower_5_204.trans (r_mono 5 204 205 (by decide +kernel))

theorem lower_5_206 : 117 ≤ Set.IsAPOfLengthFree.maxCard 5 206 := by
  apply bound_of_certificate 5 206 151100773032108812437749848843682281143318039769526999496752094
  all_goals decide +kernel

theorem lower_5_207 : 118 ≤ Set.IsAPOfLengthFree.maxCard 5 207 := by
  apply bound_of_certificate 5 207 356788842697259567707120996663351094266160022973724482415328222
  all_goals decide +kernel

theorem lower_5_208 : 119 ≤ Set.IsAPOfLengthFree.maxCard 5 208 := by
  apply bound_of_certificate 5 208 768164982027561078245863292302688720511843989382119448252480478
  all_goals decide +kernel

theorem lower_5_209 : 120 ≤ Set.IsAPOfLengthFree.maxCard 5 209 := by
  apply bound_of_certificate 5 209 1590917260688164099323347883581363973003211922198909379926784990
  all_goals decide +kernel

theorem lower_5_210 : 120 ≤ Set.IsAPOfLengthFree.maxCard 5 210 := by
  exact lower_5_209.trans (r_mono 5 209 210 (by decide +kernel))

theorem lower_5_211 : 121 ≤ Set.IsAPOfLengthFree.maxCard 5 211 := by
  apply bound_of_certificate 5 211 4881926375330576183633286248696064982968683653466069106624003038
  all_goals decide +kernel

theorem lower_5_212 : 122 ≤ Set.IsAPOfLengthFree.maxCard 5 212 := by
  apply bound_of_certificate 5 212 11463944604615400352253162978925467002899627116000388560018439134
  all_goals decide +kernel

theorem lower_5_213 : 123 ≤ Set.IsAPOfLengthFree.maxCard 5 213 := by
  apply bound_of_certificate 5 213 24627981063185048689492916439384271042761514041069027466807311326
  all_goals decide +kernel

theorem lower_5_214 : 124 ≤ Set.IsAPOfLengthFree.maxCard 5 214 := by
  apply bound_of_certificate 5 214 50956053980324345363972423360301879122485287891206305280385055710
  all_goals decide +kernel

theorem lower_5_215 : 124 ≤ Set.IsAPOfLengthFree.maxCard 5 215 := by
  exact lower_5_214.trans (r_mono 5 214 215 (by decide +kernel))

theorem lower_5_216 : 125 ≤ Set.IsAPOfLengthFree.maxCard 5 216 := by
  apply bound_of_certificate 5 216 156268345648881532061890451043972311441380383291755416534696033246
  all_goals decide +kernel

theorem lower_5_217 : 126 ≤ Set.IsAPOfLengthFree.maxCard 5 217 := by
  apply bound_of_certificate 5 217 366892928985995905457726506411313176079170574092853639043317988318
  all_goals decide +kernel

theorem lower_5_218 : 127 ≤ Set.IsAPOfLengthFree.maxCard 5 218 := by
  apply bound_of_certificate 5 218 788142095660224652249398617145994905354750955695050084060561898462
  all_goals decide +kernel

theorem lower_5_219 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 219 := by
  apply bound_of_certificate 5 219 1630640429008682145832742838615358363905911718899442974095049718750
  all_goals decide +kernel

theorem lower_5_220 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 220 := by
  exact lower_5_219.trans (r_mono 5 219 220 (by decide +kernel))

theorem lower_5_221 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 221 := by
  exact lower_5_219.trans (r_mono 5 219 221 (by decide +kernel))

theorem lower_5_222 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 222 := by
  exact lower_5_219.trans (r_mono 5 219 222 (by decide +kernel))

theorem lower_5_223 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 223 := by
  exact lower_5_219.trans (r_mono 5 219 223 (by decide +kernel))

theorem lower_5_224 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 224 := by
  exact lower_5_219.trans (r_mono 5 219 224 (by decide +kernel))

theorem lower_5_225 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 225 := by
  exact lower_5_219.trans (r_mono 5 219 225 (by decide +kernel))

theorem lower_5_226 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 226 := by
  exact lower_5_219.trans (r_mono 5 219 226 (by decide +kernel))

theorem lower_5_227 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 227 := by
  exact lower_5_219.trans (r_mono 5 219 227 (by decide +kernel))

theorem lower_5_228 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 228 := by
  exact lower_5_219.trans (r_mono 5 219 228 (by decide +kernel))

theorem lower_5_229 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 229 := by
  exact lower_5_219.trans (r_mono 5 219 229 (by decide +kernel))

theorem lower_5_230 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 230 := by
  exact lower_5_219.trans (r_mono 5 219 230 (by decide +kernel))

theorem lower_5_231 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 231 := by
  exact lower_5_219.trans (r_mono 5 219 231 (by decide +kernel))

theorem lower_5_232 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 232 := by
  exact lower_5_219.trans (r_mono 5 219 232 (by decide +kernel))

theorem lower_5_233 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 233 := by
  exact lower_5_219.trans (r_mono 5 219 233 (by decide +kernel))

theorem lower_5_234 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 234 := by
  exact lower_5_219.trans (r_mono 5 219 234 (by decide +kernel))

theorem lower_5_235 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 235 := by
  exact lower_5_219.trans (r_mono 5 219 235 (by decide +kernel))

theorem lower_5_236 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 236 := by
  exact lower_5_219.trans (r_mono 5 219 236 (by decide +kernel))

theorem lower_5_237 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 237 := by
  exact lower_5_219.trans (r_mono 5 219 237 (by decide +kernel))

theorem lower_5_238 : 128 ≤ Set.IsAPOfLengthFree.maxCard 5 238 := by
  exact lower_5_219.trans (r_mono 5 219 238 (by decide +kernel))

theorem lower_5_239 : 129 ≤ Set.IsAPOfLengthFree.maxCard 5 239 := by
  apply bound_of_certificate 5 239 1268112942929642015946294842164593055385617163156473475589849108995522798
  all_goals decide +kernel

theorem lower_5_240 : 129 ≤ Set.IsAPOfLengthFree.maxCard 5 240 := by
  exact lower_5_239.trans (r_mono 5 239 240 (by decide +kernel))

theorem lower_5_241 : 129 ≤ Set.IsAPOfLengthFree.maxCard 5 241 := by
  exact lower_5_239.trans (r_mono 5 239 241 (by decide +kernel))

theorem lower_5_242 : 130 ≤ Set.IsAPOfLengthFree.maxCard 5 242 := by
  apply bound_of_certificate 5 242 12267865862167618376605959414921971771070907696109324289626016398307195870
  all_goals decide +kernel

theorem lower_5_243 : 131 ≤ Set.IsAPOfLengthFree.maxCard 5 243 := by
  apply bound_of_certificate 5 243 26444093258903291223813965028979079802380860150793536523414692320840219614
  all_goals decide +kernel

theorem lower_5_244 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 244 := by
  apply bound_of_certificate 5 244 54713646295357440497146725040865776055620602500803439853360391541522136030
  all_goals decide +kernel

theorem lower_5_245 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 245 := by
  exact lower_5_244.trans (r_mono 5 244 245 (by decide +kernel))

theorem lower_5_246 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 246 := by
  exact lower_5_244.trans (r_mono 5 244 246 (by decide +kernel))

theorem lower_5_247 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 247 := by
  exact lower_5_244.trans (r_mono 5 244 247 (by decide +kernel))

theorem lower_5_248 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 248 := by
  exact lower_5_244.trans (r_mono 5 244 248 (by decide +kernel))

theorem lower_5_249 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 249 := by
  exact lower_5_244.trans (r_mono 5 244 249 (by decide +kernel))

theorem lower_5_250 : 132 ≤ Set.IsAPOfLengthFree.maxCard 5 250 := by
  exact lower_5_244.trans (r_mono 5 244 250 (by decide +kernel))

theorem lower_5_251 : 133 ≤ Set.IsAPOfLengthFree.maxCard 5 251 := by
  apply bound_of_certificate 5 251 3673216434961488547483740006562362896470307623302071066086409891788807437278
  all_goals decide +kernel

theorem lower_5_252 : 134 ≤ Set.IsAPOfLengthFree.maxCard 5 252 := by
  apply bound_of_certificate 5 252 10910222012293750761456926569605357137299681664904606318552508892283378039774
  all_goals decide +kernel

theorem lower_5_253 : 135 ≤ Set.IsAPOfLengthFree.maxCard 5 253 := by
  apply bound_of_certificate 5 253 25384233166958275189403299695691345618958429748109676823484706893272519244766
  all_goals decide +kernel

theorem lower_5_254 : 136 ≤ Set.IsAPOfLengthFree.maxCard 5 254 := by
  apply bound_of_certificate 5 254 54332255476287324045296045947863322582275925914519817833349102895250801654750
  all_goals decide +kernel

theorem lower_5_255 : 136 ≤ Set.IsAPOfLengthFree.maxCard 5 255 := by
  exact lower_5_254.trans (r_mono 5 254 255 (by decide +kernel))

theorem lower_5_256 : 137 ≤ Set.IsAPOfLengthFree.maxCard 5 256 := by
  apply bound_of_certificate 5 256 170124344713603519468867030956551230435545910580160381872806686903163931294686
  all_goals decide +kernel

theorem lower_5_257 : 138 ≤ Set.IsAPOfLengthFree.maxCard 5 257 := by
  apply bound_of_certificate 5 257 401708523188235910316009000973927046142085879911441509951721854918990190574558
  all_goals decide +kernel

theorem lower_5_258 : 139 ≤ Set.IsAPOfLengthFree.maxCard 5 258 := by
  apply bound_of_certificate 5 258 864876880137500692010292941008678677555165818574003766109552190950642709134302
  all_goals decide +kernel

theorem lower_5_259 : 140 ≤ Set.IsAPOfLengthFree.maxCard 5 259 := by
  apply bound_of_certificate 5 259 1791213594036030255398860821078181940381325695899128278425212863013947746253790
  all_goals decide +kernel

theorem lower_5_260 : 140 ≤ Set.IsAPOfLengthFree.maxCard 5 260 := by
  exact lower_5_259.trans (r_mono 5 259 260 (by decide +kernel))

theorem lower_6_202 : 122 ≤ Set.IsAPOfLengthFree.maxCard 6 202 := by
  apply bound_of_certificate 6 202 7996620909503047436299289171340716896068239517099760173176766
  all_goals decide +kernel

theorem lower_6_203 : 123 ≤ Set.IsAPOfLengthFree.maxCard 6 203 := by
  apply bound_of_certificate 6 203 20852125263574969640634985910070017716245863467362102855587774
  all_goals decide +kernel

theorem lower_6_204 : 123 ≤ Set.IsAPOfLengthFree.maxCard 6 204 := by
  exact lower_6_203.trans (r_mono 6 203 204 (by decide +kernel))

theorem lower_6_205 : 123 ≤ Set.IsAPOfLengthFree.maxCard 6 205 := by
  exact lower_6_203.trans (r_mono 6 203 205 (by decide +kernel))

theorem lower_6_206 : 124 ≤ Set.IsAPOfLengthFree.maxCard 6 206 := by
  apply bound_of_certificate 6 206 128137490271931057786171093680629410091597180604664018152387558
  all_goals decide +kernel

theorem lower_6_207 : 124 ≤ Set.IsAPOfLengthFree.maxCard 6 207 := by
  exact lower_6_206.trans (r_mono 6 206 207 (by decide +kernel))

theorem lower_6_208 : 124 ≤ Set.IsAPOfLengthFree.maxCard 6 208 := by
  exact lower_6_206.trans (r_mono 6 206 208 (by decide +kernel))

theorem lower_6_209 : 124 ≤ Set.IsAPOfLengthFree.maxCard 6 209 := by
  exact lower_6_206.trans (r_mono 6 206 209 (by decide +kernel))

theorem lower_6_210 : 125 ≤ Set.IsAPOfLengthFree.maxCard 6 210 := by
  apply bound_of_certificate 6 210 2047134952832780143692618027863223525393469316377538600038284886
  all_goals decide +kernel

theorem lower_6_211 : 126 ≤ Set.IsAPOfLengthFree.maxCard 6 211 := by
  apply bound_of_certificate 6 211 5338144067475192228002556392977924535358941047644698326735502934
  all_goals decide +kernel

theorem lower_6_212 : 126 ≤ Set.IsAPOfLengthFree.maxCard 6 212 := by
  exact lower_6_211.trans (r_mono 6 211 212 (by decide +kernel))

theorem lower_6_213 : 126 ≤ Set.IsAPOfLengthFree.maxCard 6 213 := by
  exact lower_6_211.trans (r_mono 6 211 213 (by decide +kernel))

theorem lower_6_214 : 126 ≤ Set.IsAPOfLengthFree.maxCard 6 214 := by
  exact lower_6_211.trans (r_mono 6 211 214 (by decide +kernel))

theorem lower_6_215 : 126 ≤ Set.IsAPOfLengthFree.maxCard 6 215 := by
  exact lower_6_211.trans (r_mono 6 211 215 (by decide +kernel))

theorem lower_6_216 : 127 ≤ Set.IsAPOfLengthFree.maxCard 6 216 := by
  apply bound_of_certificate 6 216 110788318968590541851841959762304103843030274960844170706162742246
  all_goals decide +kernel

theorem lower_6_217 : 127 ≤ Set.IsAPOfLengthFree.maxCard 6 217 := by
  exact lower_6_216.trans (r_mono 6 216 217 (by decide +kernel))

theorem lower_6_218 : 127 ≤ Set.IsAPOfLengthFree.maxCard 6 218 := by
  exact lower_6_216.trans (r_mono 6 216 218 (by decide +kernel))

theorem lower_6_219 : 128 ≤ Set.IsAPOfLengthFree.maxCard 6 219 := by
  apply bound_of_certificate 6 219 1576190788043843116127546652120593346736736898628417757875667924926
  all_goals decide +kernel

theorem lower_6_220 : 129 ≤ Set.IsAPOfLengthFree.maxCard 6 220 := by
  apply bound_of_certificate 6 220 3261187454740758103294235095059320263839058425037203537944643565502
  all_goals decide +kernel

theorem lower_6_221 : 129 ≤ Set.IsAPOfLengthFree.maxCard 6 221 := by
  exact lower_6_220.trans (r_mono 6 220 221 (by decide +kernel))

theorem lower_6_222 : 130 ≤ Set.IsAPOfLengthFree.maxCard 6 222 := by
  apply bound_of_certificate 6 222 10001174121528418051960988866814227932248344530672346658220546127806
  all_goals decide +kernel

theorem lower_6_223 : 131 ≤ Set.IsAPOfLengthFree.maxCard 6 223 := by
  apply bound_of_certificate 6 223 23481147455103737949294496410324043269066916741942632898772351252414
  all_goals decide +kernel

theorem lower_6_224 : 132 ≤ Set.IsAPOfLengthFree.maxCard 6 224 := by
  apply bound_of_certificate 6 224 50441094122254377743961511497343673942704061164483205379875961501630
  all_goals decide +kernel

theorem lower_6_225 : 133 ≤ Set.IsAPOfLengthFree.maxCard 6 225 := by
  apply bound_of_certificate 6 225 104360987456555657333295541671382935289978350009564350342083182000062
  all_goals decide +kernel

theorem lower_6_226 : 134 ≤ Set.IsAPOfLengthFree.maxCard 6 226 := by
  apply bound_of_certificate 6 226 212200774125158216511963602019461457984526927699726640266497622996926
  all_goals decide +kernel

theorem lower_6_227 : 134 ≤ Set.IsAPOfLengthFree.maxCard 6 227 := by
  exact lower_6_226.trans (r_mono 6 226 227 (by decide +kernel))

theorem lower_6_228 : 134 ≤ Set.IsAPOfLengthFree.maxCard 6 228 := by
  exact lower_6_226.trans (r_mono 6 226 228 (by decide +kernel))

theorem lower_6_229 : 134 ≤ Set.IsAPOfLengthFree.maxCard 6 229 := by
  exact lower_6_226.trans (r_mono 6 226 229 (by decide +kernel))

theorem lower_6_230 : 134 ≤ Set.IsAPOfLengthFree.maxCard 6 230 := by
  exact lower_6_226.trans (r_mono 6 226 230 (by decide +kernel))

theorem lower_6_231 : 135 ≤ Set.IsAPOfLengthFree.maxCard 6 231 := by
  apply bound_of_certificate 6 231 6089469147563997691749372531695151588595716620867350883636786021463998
  all_goals decide +kernel

theorem lower_6_232 : 136 ≤ Set.IsAPOfLengthFree.maxCard 6 232 := by
  apply bound_of_certificate 6 232 12991215494354561479184128393972177041046825593037737438799310245263294
  all_goals decide +kernel

theorem lower_6_233 : 137 ≤ Set.IsAPOfLengthFree.maxCard 6 233 := by
  apply bound_of_certificate 6 233 26794708187935689054053640118526227945949043537378510549124358692861886
  all_goals decide +kernel

theorem lower_6_234 : 137 ≤ Set.IsAPOfLengthFree.maxCard 6 234 := by
  exact lower_6_233.trans (r_mono 6 233 234 (by decide +kernel))

theorem lower_6_235 : 138 ≤ Set.IsAPOfLengthFree.maxCard 6 235 := by
  apply bound_of_certificate 6 235 82008678962260199353531687016742431565557915314741602990424552483256254
  all_goals decide +kernel

theorem lower_6_236 : 139 ≤ Set.IsAPOfLengthFree.maxCard 6 236 := by
  apply bound_of_certificate 6 236 192436620510909219952487780813174838804775658869467787873024940064044990
  all_goals decide +kernel

theorem lower_6_237 : 140 ≤ Set.IsAPOfLengthFree.maxCard 6 237 := by
  apply bound_of_certificate 6 237 413292503608207261150399968406039653283211145978920157638225715225622462
  all_goals decide +kernel

theorem lower_6_238 : 141 ≤ Set.IsAPOfLengthFree.maxCard 6 238 := by
  apply bound_of_certificate 6 238 855004269802803343546224343591769282240082120197824897168627265548777406
  all_goals decide +kernel

theorem lower_6_239 : 141 ≤ Set.IsAPOfLengthFree.maxCard 6 239 := by
  exact lower_6_238.trans (r_mono 6 238 239 (by decide +kernel))

theorem lower_6_240 : 141 ≤ Set.IsAPOfLengthFree.maxCard 6 240 := by
  exact lower_6_238.trans (r_mono 6 238 240 (by decide +kernel))

theorem lower_7_60 : 47 ≤ Set.IsAPOfLengthFree.maxCard 7 60 := by
  apply bound_of_certificate 7 60 2233217231936798590
  all_goals decide +kernel

theorem lower_7_61 : 47 ≤ Set.IsAPOfLengthFree.maxCard 7 61 := by
  exact lower_7_60.trans (r_mono 7 60 61 (by decide +kernel))

theorem lower_7_62 : 48 ≤ Set.IsAPOfLengthFree.maxCard 7 62 := by
  apply bound_of_certificate 7 62 9150192906326228862
  all_goals decide +kernel

theorem lower_7_63 : 48 ≤ Set.IsAPOfLengthFree.maxCard 7 63 := by
  exact lower_7_62.trans (r_mono 7 62 63 (by decide +kernel))

theorem lower_7_64 : 49 ≤ Set.IsAPOfLengthFree.maxCard 7 64 := by
  apply bound_of_certificate 7 64 27596936980035780478
  all_goals decide +kernel

theorem lower_7_65 : 50 ≤ Set.IsAPOfLengthFree.maxCard 7 65 := by
  apply bound_of_certificate 7 65 64490425127454883710
  all_goals decide +kernel

theorem lower_7_66 : 51 ≤ Set.IsAPOfLengthFree.maxCard 7 66 := by
  apply bound_of_certificate 7 66 138277401422293090174
  all_goals decide +kernel

theorem lower_7_67 : 52 ≤ Set.IsAPOfLengthFree.maxCard 7 67 := by
  apply bound_of_certificate 7 67 285851354011969503102
  all_goals decide +kernel

theorem lower_7_68 : 53 ≤ Set.IsAPOfLengthFree.maxCard 7 68 := by
  apply bound_of_certificate 7 68 580999259191322328958
  all_goals decide +kernel

theorem lower_7_69 : 54 ≤ Set.IsAPOfLengthFree.maxCard 7 69 := by
  apply bound_of_certificate 7 69 1171295069550027980670
  all_goals decide +kernel

theorem lower_7_70 : 54 ≤ Set.IsAPOfLengthFree.maxCard 7 70 := by
  exact lower_7_69.trans (r_mono 7 69 70 (by decide +kernel))

theorem lower_7_71 : 55 ≤ Set.IsAPOfLengthFree.maxCard 7 71 := by
  apply bound_of_certificate 7 71 3532478310984850587518
  all_goals decide +kernel

theorem lower_7_72 : 56 ≤ Set.IsAPOfLengthFree.maxCard 7 72 := by
  apply bound_of_certificate 7 72 8254844793854495801214
  all_goals decide +kernel

theorem lower_7_73 : 57 ≤ Set.IsAPOfLengthFree.maxCard 7 73 := by
  apply bound_of_certificate 7 73 17699577759593786228606
  all_goals decide +kernel

theorem lower_7_74 : 58 ≤ Set.IsAPOfLengthFree.maxCard 7 74 := by
  apply bound_of_certificate 7 74 36589043691072367083390
  all_goals decide +kernel

theorem lower_7_75 : 59 ≤ Set.IsAPOfLengthFree.maxCard 7 75 := by
  apply bound_of_certificate 7 75 74367975554029528792958
  all_goals decide +kernel

theorem lower_7_76 : 60 ≤ Set.IsAPOfLengthFree.maxCard 7 76 := by
  apply bound_of_certificate 7 76 149925839279943852212094
  all_goals decide +kernel

theorem lower_7_77 : 60 ≤ Set.IsAPOfLengthFree.maxCard 7 77 := by
  exact lower_7_76.trans (r_mono 7 76 77 (by decide +kernel))

theorem lower_7_78 : 61 ≤ Set.IsAPOfLengthFree.maxCard 7 78 := by
  apply bound_of_certificate 7 78 452157294183601145888638
  all_goals decide +kernel

theorem lower_7_79 : 62 ≤ Set.IsAPOfLengthFree.maxCard 7 79 := by
  apply bound_of_certificate 7 79 1056620203990915733241726
  all_goals decide +kernel

theorem lower_7_80 : 63 ≤ Set.IsAPOfLengthFree.maxCard 7 80 := by
  apply bound_of_certificate 7 80 2265546023605544907947902
  all_goals decide +kernel

theorem lower_7_81 : 64 ≤ Set.IsAPOfLengthFree.maxCard 7 81 := by
  apply bound_of_certificate 7 81 4683397662834803257360254
  all_goals decide +kernel

theorem lower_7_82 : 65 ≤ Set.IsAPOfLengthFree.maxCard 7 82 := by
  apply bound_of_certificate 7 82 9519100941293319956184958
  all_goals decide +kernel

theorem lower_7_83 : 66 ≤ Set.IsAPOfLengthFree.maxCard 7 83 := by
  apply bound_of_certificate 7 83 19190507498210353353834366
  all_goals decide +kernel

theorem lower_7_84 : 66 ≤ Set.IsAPOfLengthFree.maxCard 7 84 := by
  exact lower_7_83.trans (r_mono 7 83 84 (by decide +kernel))

theorem lower_7_85 : 67 ≤ Set.IsAPOfLengthFree.maxCard 7 85 := by
  apply bound_of_certificate 7 85 57876133725878486944431998
  all_goals decide +kernel

theorem lower_7_86 : 68 ≤ Set.IsAPOfLengthFree.maxCard 7 86 := by
  apply bound_of_certificate 7 86 135247386181214754125627262
  all_goals decide +kernel

theorem lower_7_87 : 69 ≤ Set.IsAPOfLengthFree.maxCard 7 87 := by
  apply bound_of_certificate 7 87 289989891091887288488017790
  all_goals decide +kernel

theorem lower_7_88 : 70 ≤ Set.IsAPOfLengthFree.maxCard 7 88 := by
  apply bound_of_certificate 7 88 599474900913232357212798846
  all_goals decide +kernel

theorem lower_7_89 : 71 ≤ Set.IsAPOfLengthFree.maxCard 7 89 := by
  apply bound_of_certificate 7 89 1218444920555922494662360958
  all_goals decide +kernel

theorem lower_7_90 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 90 := by
  apply bound_of_certificate 7 90 2456384959841302769561485182
  all_goals decide +kernel

theorem lower_7_91 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 91 := by
  exact lower_7_90.trans (r_mono 7 90 91 (by decide +kernel))

theorem lower_7_92 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 92 := by
  exact lower_7_90.trans (r_mono 7 90 92 (by decide +kernel))

theorem lower_7_93 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 93 := by
  exact lower_7_90.trans (r_mono 7 90 93 (by decide +kernel))

theorem lower_7_94 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 94 := by
  exact lower_7_90.trans (r_mono 7 90 94 (by decide +kernel))

theorem lower_7_95 : 72 ≤ Set.IsAPOfLengthFree.maxCard 7 95 := by
  exact lower_7_90.trans (r_mono 7 90 95 (by decide +kernel))

theorem lower_7_96 : 73 ≤ Set.IsAPOfLengthFree.maxCard 7 96 := by
  apply bound_of_certificate 7 96 155958494200649680153701367678
  all_goals decide +kernel

theorem lower_7_97 : 73 ≤ Set.IsAPOfLengthFree.maxCard 7 97 := by
  exact lower_7_96.trans (r_mono 7 96 97 (by decide +kernel))

theorem lower_7_98 : 73 ≤ Set.IsAPOfLengthFree.maxCard 7 98 := by
  exact lower_7_96.trans (r_mono 7 96 98 (by decide +kernel))

theorem lower_7_99 : 73 ≤ Set.IsAPOfLengthFree.maxCard 7 99 := by
  exact lower_7_96.trans (r_mono 7 96 99 (by decide +kernel))

theorem lower_7_100 : 74 ≤ Set.IsAPOfLengthFree.maxCard 7 100 := by
  apply bound_of_certificate 7 100 1903932285302185405014616293246
  all_goals decide +kernel

theorem lower_7_101 : 75 ≤ Set.IsAPOfLengthFree.maxCard 7 101 := by
  apply bound_of_certificate 7 101 4439233485758644208008022703998
  all_goals decide +kernel

theorem lower_7_102 : 76 ≤ Set.IsAPOfLengthFree.maxCard 7 102 := by
  apply bound_of_certificate 7 102 9509835886671561813994835525502
  all_goals decide +kernel

theorem lower_7_103 : 77 ≤ Set.IsAPOfLengthFree.maxCard 7 103 := by
  apply bound_of_certificate 7 103 19651040688497397025968461168510
  all_goals decide +kernel

theorem lower_7_104 : 78 ≤ Set.IsAPOfLengthFree.maxCard 7 104 := by
  apply bound_of_certificate 7 104 39933450292149067449915712454526
  all_goals decide +kernel

theorem lower_7_105 : 78 ≤ Set.IsAPOfLengthFree.maxCard 7 105 := by
  exact lower_7_104.trans (r_mono 7 104 105 (by decide +kernel))

theorem lower_7_106 : 79 ≤ Set.IsAPOfLengthFree.maxCard 7 106 := by
  apply bound_of_certificate 7 106 121063088706755749145704717598590
  all_goals decide +kernel

theorem lower_7_107 : 80 ≤ Set.IsAPOfLengthFree.maxCard 7 107 := by
  apply bound_of_certificate 7 107 283322365535969112537282727886718
  all_goals decide +kernel

theorem lower_7_108 : 81 ≤ Set.IsAPOfLengthFree.maxCard 7 108 := by
  apply bound_of_certificate 7 108 607840919194395839320438748462974
  all_goals decide +kernel

theorem lower_7_109 : 82 ≤ Set.IsAPOfLengthFree.maxCard 7 109 := by
  apply bound_of_certificate 7 109 1256878026511249292886750789615486
  all_goals decide +kernel

theorem lower_7_110 : 83 ≤ Set.IsAPOfLengthFree.maxCard 7 110 := by
  apply bound_of_certificate 7 110 2554952241144956200019374871920510
  all_goals decide +kernel

theorem lower_7_111 : 84 ≤ Set.IsAPOfLengthFree.maxCard 7 111 := by
  apply bound_of_certificate 7 111 5151100670412370014284623036530558
  all_goals decide +kernel

theorem lower_7_112 : 84 ≤ Set.IsAPOfLengthFree.maxCard 7 112 := by
  exact lower_7_111.trans (r_mono 7 111 112 (by decide +kernel))

theorem lower_7_113 : 85 ≤ Set.IsAPOfLengthFree.maxCard 7 113 := by
  apply bound_of_certificate 7 113 15535694387482025271345615694970750
  all_goals decide +kernel

theorem lower_7_114 : 86 ≤ Set.IsAPOfLengthFree.maxCard 7 114 := by
  apply bound_of_certificate 7 114 36304881821621335785467601011851134
  all_goals decide +kernel

theorem lower_7_115 : 87 ≤ Set.IsAPOfLengthFree.maxCard 7 115 := by
  apply bound_of_certificate 7 115 77843256689899956813711571645611902
  all_goals decide +kernel

theorem lower_7_116 : 88 ≤ Set.IsAPOfLengthFree.maxCard 7 116 := by
  apply bound_of_certificate 7 116 160920006426457198870199512913133438
  all_goals decide +kernel

theorem lower_7_117 : 89 ≤ Set.IsAPOfLengthFree.maxCard 7 117 := by
  apply bound_of_certificate 7 117 327073505899571682983175395448176510
  all_goals decide +kernel

theorem lower_7_118 : 90 ≤ Set.IsAPOfLengthFree.maxCard 7 118 := by
  apply bound_of_certificate 7 118 659380504845800651209127160518262654
  all_goals decide +kernel

theorem lower_7_119 : 90 ≤ Set.IsAPOfLengthFree.maxCard 7 119 := by
  exact lower_7_118.trans (r_mono 7 118 119 (by decide +kernel))

theorem lower_7_120 : 91 ≤ Set.IsAPOfLengthFree.maxCard 7 120 := by
  apply bound_of_certificate 7 120 1988608500630716524112934220798607230
  all_goals decide +kernel

theorem lower_7_121 : 92 ≤ Set.IsAPOfLengthFree.maxCard 7 121 := by
  apply bound_of_certificate 7 121 4647064492200548269920548341359296382
  all_goals decide +kernel

theorem lower_7_122 : 93 ≤ Set.IsAPOfLengthFree.maxCard 7 122 := by
  apply bound_of_certificate 7 122 9963976475340211761535776582480674686
  all_goals decide +kernel

theorem lower_7_123 : 94 ≤ Set.IsAPOfLengthFree.maxCard 7 123 := by
  apply bound_of_certificate 7 123 20597800441619538744766233064723431294
  all_goals decide +kernel

theorem lower_7_124 : 95 ≤ Set.IsAPOfLengthFree.maxCard 7 124 := by
  apply bound_of_certificate 7 124 41865448374178192711227146029208944510
  all_goals decide +kernel

theorem lower_7_125 : 96 ≤ Set.IsAPOfLengthFree.maxCard 7 125 := by
  apply bound_of_certificate 7 125 84400744239295500644148971958179970942
  all_goals decide +kernel

theorem lower_7_126 : 96 ≤ Set.IsAPOfLengthFree.maxCard 7 126 := by
  exact lower_7_125.trans (r_mono 7 125 126 (by decide +kernel))

theorem lower_7_127 : 97 ≤ Set.IsAPOfLengthFree.maxCard 7 127 := by
  apply bound_of_certificate 7 127 254541927699764732375836275674064076670
  all_goals decide +kernel

theorem lower_7_128 : 98 ≤ Set.IsAPOfLengthFree.maxCard 7 128 := by
  apply bound_of_certificate 7 128 594824294620703195839210883105832288126
  all_goals decide +kernel

theorem lower_7_129 : 99 ≤ Set.IsAPOfLengthFree.maxCard 7 129 := by
  apply bound_of_certificate 7 129 1275389028462580122765960097969368711038
  all_goals decide +kernel

theorem lower_7_130 : 100 ≤ Set.IsAPOfLengthFree.maxCard 7 130 := by
  apply bound_of_certificate 7 130 2636518496146333976619458527696441556862
  all_goals decide +kernel

theorem lower_7_131 : 101 ≤ Set.IsAPOfLengthFree.maxCard 7 131 := by
  apply bound_of_certificate 7 131 5358777431513841684326455387150587248510
  all_goals decide +kernel

theorem lower_7_132 : 102 ≤ Set.IsAPOfLengthFree.maxCard 7 132 := by
  apply bound_of_certificate 7 132 10803295302248857099740449106058878631806
  all_goals decide +kernel

theorem lower_7_133 : 102 ≤ Set.IsAPOfLengthFree.maxCard 7 133 := by
  exact lower_7_132.trans (r_mono 7 132 133 (by decide +kernel))

theorem lower_7_134 : 103 ≤ Set.IsAPOfLengthFree.maxCard 7 134 := by
  apply bound_of_certificate 7 134 32581366785188918761396423981692044164990
  all_goals decide +kernel

theorem lower_7_135 : 104 ≤ Set.IsAPOfLengthFree.maxCard 7 135 := by
  apply bound_of_certificate 7 135 76137509751069042084708373732958375231358
  all_goals decide +kernel

theorem lower_7_136 : 105 ≤ Set.IsAPOfLengthFree.maxCard 7 136 := by
  apply bound_of_certificate 7 136 163249795682829288731332273235491037364094
  all_goals decide +kernel

theorem lower_7_137 : 106 ≤ Set.IsAPOfLengthFree.maxCard 7 137 := by
  apply bound_of_certificate 7 137 337474367546349782024580072240556361629566
  all_goals decide +kernel

theorem lower_7_138 : 107 ≤ Set.IsAPOfLengthFree.maxCard 7 138 := by
  apply bound_of_certificate 7 138 685923511273390768611075670250687010160510
  all_goals decide +kernel

theorem lower_7_139 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 139 := by
  apply bound_of_certificate 7 139 1382821798727472741784066866270948307222398
  all_goals decide +kernel

theorem lower_7_140 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 140 := by
  exact lower_7_139.trans (r_mono 7 139 140 (by decide +kernel))

theorem lower_7_141 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 141 := by
  exact lower_7_139.trans (r_mono 7 139 141 (by decide +kernel))

theorem lower_7_142 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 142 := by
  exact lower_7_139.trans (r_mono 7 139 142 (by decide +kernel))

theorem lower_7_143 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 143 := by
  exact lower_7_139.trans (r_mono 7 139 143 (by decide +kernel))

theorem lower_7_144 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 144 := by
  exact lower_7_139.trans (r_mono 7 139 144 (by decide +kernel))

theorem lower_7_145 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 145 := by
  exact lower_7_139.trans (r_mono 7 139 145 (by decide +kernel))

theorem lower_7_146 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 146 := by
  exact lower_7_139.trans (r_mono 7 139 146 (by decide +kernel))

theorem lower_7_147 : 108 ≤ Set.IsAPOfLengthFree.maxCard 7 147 := by
  exact lower_7_139.trans (r_mono 7 139 147 (by decide +kernel))

theorem lower_7_148 : 109 ≤ Set.IsAPOfLengthFree.maxCard 7 148 := by
  apply bound_of_certificate 7 148 358194744975217443006355559228644732402909054
  all_goals decide +kernel

theorem lower_7_149 : 110 ≤ Set.IsAPOfLengthFree.maxCard 7 149 := by
  apply bound_of_certificate 7 149 1071818591328197383535498543953392300594282366
  all_goals decide +kernel

theorem lower_7_150 : 111 ≤ Set.IsAPOfLengthFree.maxCard 7 150 := by
  apply bound_of_certificate 7 150 2499066284034157264593784513402887436977028990
  all_goals decide +kernel

theorem lower_7_151 : 112 ≤ Set.IsAPOfLengthFree.maxCard 7 151 := by
  apply bound_of_certificate 7 151 5353561669446077026710356452301877709742522238
  all_goals decide +kernel

theorem lower_7_152 : 113 ≤ Set.IsAPOfLengthFree.maxCard 7 152 := by
  apply bound_of_certificate 7 152 11062552440269916550943500330099858255273508734
  all_goals decide +kernel

theorem lower_7_153 : 114 ≤ Set.IsAPOfLengthFree.maxCard 7 153 := by
  apply bound_of_certificate 7 153 22480533981917595599409788085695819346335481726
  all_goals decide +kernel

theorem lower_7_154 : 114 ≤ Set.IsAPOfLengthFree.maxCard 7 154 := by
  exact lower_7_153.trans (r_mono 7 153 154 (by decide +kernel))

theorem lower_7_155 : 115 ≤ Set.IsAPOfLengthFree.maxCard 7 155 := by
  apply bound_of_certificate 7 155 68152460148508311793274939108079663710583373694
  all_goals decide +kernel

theorem lower_7_156 : 116 ≤ Set.IsAPOfLengthFree.maxCard 7 156 := by
  apply bound_of_certificate 7 156 159496312481689744181005241152847352439079157630
  all_goals decide +kernel

theorem lower_7_157 : 117 ≤ Set.IsAPOfLengthFree.maxCard 7 157 := by
  apply bound_of_certificate 7 157 342184017148052608956465845242382729896070725502
  all_goals decide +kernel

theorem lower_7_158 : 118 ≤ Set.IsAPOfLengthFree.maxCard 7 158 := by
  apply bound_of_certificate 7 158 707559426480778338507387053421453484810053861246
  all_goals decide +kernel

theorem lower_7_159 : 119 ≤ Set.IsAPOfLengthFree.maxCard 7 159 := by
  apply bound_of_certificate 7 159 1438310245146229797609229469779594994638020132734
  all_goals decide +kernel

theorem lower_7_160 : 120 ≤ Set.IsAPOfLengthFree.maxCard 7 160 := by
  apply bound_of_certificate 7 160 2899811882477132715812914302495878014293952675710
  all_goals decide +kernel

theorem lower_7_161 : 120 ≤ Set.IsAPOfLengthFree.maxCard 7 161 := by
  exact lower_7_160.trans (r_mono 7 160 161 (by decide +kernel))

theorem lower_7_162 : 121 ≤ Set.IsAPOfLengthFree.maxCard 7 162 := by
  apply bound_of_certificate 7 162 8745818431800744388627653633361010092917682847614
  all_goals decide +kernel

theorem lower_7_163 : 122 ≤ Set.IsAPOfLengthFree.maxCard 7 163 := by
  apply bound_of_certificate 7 163 20437831530447967734257132295091274250165143191422
  all_goals decide +kernel

theorem lower_7_164 : 123 ≤ Set.IsAPOfLengthFree.maxCard 7 164 := by
  apply bound_of_certificate 7 164 43821857727742414425516089618551802564660063879038
  all_goals decide +kernel

theorem lower_7_165 : 124 ≤ Set.IsAPOfLengthFree.maxCard 7 165 := by
  apply bound_of_certificate 7 165 90589910122331307808034004265472859193649905254270
  all_goals decide +kernel

theorem lower_7_166 : 125 ≤ Set.IsAPOfLengthFree.maxCard 7 166 := by
  apply bound_of_certificate 7 166 184126014911509094573069833559314972451629588004734
  all_goals decide +kernel

theorem lower_7_167 : 126 ≤ Set.IsAPOfLengthFree.maxCard 7 167 := by
  apply bound_of_certificate 7 167 371198224489864668103141492146999198967588953505662
  all_goals decide +kernel

theorem lower_7_168 : 126 ≤ Set.IsAPOfLengthFree.maxCard 7 168 := by
  exact lower_7_167.trans (r_mono 7 167 168 (by decide +kernel))

theorem lower_7_169 : 127 ≤ Set.IsAPOfLengthFree.maxCard 7 169 := by
  apply bound_of_certificate 7 169 1119487062803286962223428126497736105031426415509374
  all_goals decide +kernel

theorem lower_7_170 : 128 ≤ Set.IsAPOfLengthFree.maxCard 7 170 := by
  apply bound_of_certificate 7 170 2616064739430131550464001395199209917159101339516798
  all_goals decide +kernel

theorem lower_7_171 : 129 ≤ Set.IsAPOfLengthFree.maxCard 7 171 := by
  apply bound_of_certificate 7 171 5609220092683820726945147932602157541414451187531646
  all_goals decide +kernel

theorem lower_7_172 : 130 ≤ Set.IsAPOfLengthFree.maxCard 7 172 := by
  apply bound_of_certificate 7 172 11595530799191199079907441007408052789925150883561342
  all_goals decide +kernel

theorem lower_7_173 : 131 ≤ Set.IsAPOfLengthFree.maxCard 7 173 := by
  apply bound_of_certificate 7 173 23568152212205955785832027157019843286946550275620734
  all_goals decide +kernel

theorem lower_7_174 : 132 ≤ Set.IsAPOfLengthFree.maxCard 7 174 := by
  apply bound_of_certificate 7 174 47513395038235469197681199456243424280989349059739518
  all_goals decide +kernel

theorem lower_7_175 : 132 ≤ Set.IsAPOfLengthFree.maxCard 7 175 := by
  exact lower_7_174.trans (r_mono 7 174 175 (by decide +kernel))

theorem lower_7_176 : 133 ≤ Set.IsAPOfLengthFree.maxCard 7 176 := by
  apply bound_of_certificate 7 176 143294366342353522845077888653137748257160544196214654
  all_goals decide +kernel

theorem lower_7_177 : 134 ≤ Set.IsAPOfLengthFree.maxCard 7 177 := by
  apply bound_of_certificate 7 177 334856308950589630139871267046926396209502934469164926
  all_goals decide +kernel

theorem lower_7_178 : 135 ≤ Set.IsAPOfLengthFree.maxCard 7 178 := by
  apply bound_of_certificate 7 178 717980194167061844729458023834503692114187715015065470
  all_goals decide +kernel

theorem lower_7_179 : 136 ≤ Set.IsAPOfLengthFree.maxCard 7 179 := by
  apply bound_of_certificate 7 179 1484227964600006273908631537409658283923557276106866558
  all_goals decide +kernel

theorem lower_7_180 : 137 ≤ Set.IsAPOfLengthFree.maxCard 7 180 := by
  apply bound_of_certificate 7 180 3016723505465895132266978564559967467542296398290468734
  all_goals decide +kernel

theorem lower_7_181 : 138 ≤ Set.IsAPOfLengthFree.maxCard 7 181 := by
  apply bound_of_certificate 7 181 6081714587197672848983672618860585834779774642657673086
  all_goals decide +kernel

theorem lower_7_182 : 138 ≤ Set.IsAPOfLengthFree.maxCard 7 182 := by
  exact lower_7_181.trans (r_mono 7 181 182 (by decide +kernel))

theorem lower_7_183 : 139 ≤ Set.IsAPOfLengthFree.maxCard 7 183 := by
  apply bound_of_certificate 7 183 18341678914124783715850448836063059303729687620126490494
  all_goals decide +kernel

theorem lower_7_184 : 140 ≤ Set.IsAPOfLengthFree.maxCard 7 184 := by
  apply bound_of_certificate 7 184 42861607567979005449584001270468006241629513575064125310
  all_goals decide +kernel

theorem lower_7_185 : 141 ≤ Set.IsAPOfLengthFree.maxCard 7 185 := by
  apply bound_of_certificate 7 185 91901464875687448917051106139277900117429165484939394942
  all_goals decide +kernel

theorem lower_7_186 : 142 ≤ Set.IsAPOfLengthFree.maxCard 7 186 := by
  apply bound_of_certificate 7 186 189981179491104335851985315876897687869028469304689934206
  all_goals decide +kernel

theorem lower_7_187 : 143 ≤ Set.IsAPOfLengthFree.maxCard 7 187 := by
  apply bound_of_certificate 7 187 386140608721938109721853735352137263372227076944191012734
  all_goals decide +kernel

theorem lower_7_188 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 188 := by
  apply bound_of_certificate 7 188 778459467183605657461590574302616414378624292223193169790
  all_goals decide +kernel

theorem lower_7_189 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 189 := by
  exact lower_7_188.trans (r_mono 7 188 189 (by decide +kernel))

theorem lower_7_190 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 190 := by
  exact lower_7_188.trans (r_mono 7 188 190 (by decide +kernel))

theorem lower_7_191 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 191 := by
  exact lower_7_188.trans (r_mono 7 188 191 (by decide +kernel))

theorem lower_7_192 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 192 := by
  exact lower_7_188.trans (r_mono 7 188 192 (by decide +kernel))

theorem lower_7_193 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 193 := by
  exact lower_7_188.trans (r_mono 7 188 193 (by decide +kernel))

theorem lower_7_194 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 194 := by
  exact lower_7_188.trans (r_mono 7 188 194 (by decide +kernel))

theorem lower_7_195 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 195 := by
  exact lower_7_188.trans (r_mono 7 188 195 (by decide +kernel))

theorem lower_7_196 : 144 ≤ Set.IsAPOfLengthFree.maxCard 7 196 := by
  exact lower_7_188.trans (r_mono 7 188 196 (by decide +kernel))

theorem lower_7_197 : 145 ≤ Set.IsAPOfLengthFree.maxCard 7 197 := by
  apply bound_of_certificate 7 197 201645714999557390100206852116947941729653998515072297582462
  all_goals decide +kernel

theorem lower_7_198 : 146 ≤ Set.IsAPOfLengthFree.maxCard 7 198 := by
  apply bound_of_certificate 7 198 603380226064304958985697375202238592360204746960770506407806
  all_goals decide +kernel

theorem lower_7_199 : 147 ≤ Set.IsAPOfLengthFree.maxCard 7 199 := by
  apply bound_of_certificate 7 199 1406849248193800096756678421372819893621306243852166924058494
  all_goals decide +kernel

theorem lower_7_200 : 148 ≤ Set.IsAPOfLengthFree.maxCard 7 200 := by
  apply bound_of_certificate 7 200 3013787292452790372298640513713982496143509237634959759359870
  all_goals decide +kernel

theorem lower_7_201 : 149 ≤ Set.IsAPOfLengthFree.maxCard 7 201 := by
  apply bound_of_certificate 7 201 6227663380970770923382564698396307701187915225200545429962622
  all_goals decide +kernel

theorem lower_7_202 : 150 ≤ Set.IsAPOfLengthFree.maxCard 7 202 := by
  apply bound_of_certificate 7 202 12655415558006732025550413067760958111276727200331716771168126
  all_goals decide +kernel

theorem lower_7_203 : 150 ≤ Set.IsAPOfLengthFree.maxCard 7 203 := by
  exact lower_7_202.trans (r_mono 7 202 203 (by decide +kernel))

theorem lower_7_204 : 151 ≤ Set.IsAPOfLengthFree.maxCard 7 204 := by
  apply bound_of_certificate 7 204 38366424266150576434221806545219559751631975100856402135990142
  all_goals decide +kernel

theorem lower_7_205 : 152 ≤ Set.IsAPOfLengthFree.maxCard 7 205 := by
  apply bound_of_certificate 7 205 89788441682438265251564593500136763032342470901905772865634174
  all_goals decide +kernel

theorem lower_7_206 : 153 ≤ Set.IsAPOfLengthFree.maxCard 7 206 := by
  apply bound_of_certificate 7 206 192632476515013642886250167409971169593763462504004514324922238
  all_goals decide +kernel

theorem lower_7_207 : 154 ≤ Set.IsAPOfLengthFree.maxCard 7 207 := by
  apply bound_of_certificate 7 207 398320546180164398155621315229639982716605445708201997243498366
  all_goals decide +kernel

theorem lower_7_208 : 155 ≤ Set.IsAPOfLengthFree.maxCard 7 208 := by
  apply bound_of_certificate 7 208 809696685510465908694363610868977608962289412116596963080650622
  all_goals decide +kernel

theorem lower_7_209 : 156 ≤ Set.IsAPOfLengthFree.maxCard 7 209 := by
  apply bound_of_certificate 7 209 1632448964171068929771848202147652861453657344933386894754955134
  all_goals decide +kernel

theorem lower_7_210 : 156 ≤ Set.IsAPOfLengthFree.maxCard 7 210 := by
  exact lower_7_209.trans (r_mono 7 209 210 (by decide +kernel))

theorem lower_7_211 : 157 ≤ Set.IsAPOfLengthFree.maxCard 7 211 := by
  apply bound_of_certificate 7 211 4923458078813481014081786567262353871419129076200546621452173182
  all_goals decide +kernel

theorem lower_7_212 : 158 ≤ Set.IsAPOfLengthFree.maxCard 7 212 := by
  apply bound_of_certificate 7 212 11505476308098305182701663297491755891350072538734866074846609278
  all_goals decide +kernel

theorem lower_7_213 : 159 ≤ Set.IsAPOfLengthFree.maxCard 7 213 := by
  apply bound_of_certificate 7 213 24669512766667953519941416757950559931211959463803504981635481470
  all_goals decide +kernel

theorem lower_7_214 : 160 ≤ Set.IsAPOfLengthFree.maxCard 7 214 := by
  apply bound_of_certificate 7 214 50997585683807250194420923678868168010935733313940782795213225854
  all_goals decide +kernel

theorem lower_7_215 : 161 ≤ Set.IsAPOfLengthFree.maxCard 7 215 := by
  apply bound_of_certificate 7 215 103653731518085843543379937520703384170383281014215338422368714622
  all_goals decide +kernel

theorem lower_7_216 : 162 ≤ Set.IsAPOfLengthFree.maxCard 7 216 := by
  apply bound_of_certificate 7 216 208966023186643030241297965204373816489278376414764449676679692158
  all_goals decide +kernel

theorem lower_7_217 : 162 ≤ Set.IsAPOfLengthFree.maxCard 7 217 := by
  exact lower_7_216.trans (r_mono 7 216 217 (by decide +kernel))

theorem lower_7_218 : 163 ≤ Set.IsAPOfLengthFree.maxCard 7 218 := by
  apply bound_of_certificate 7 218 630215189860871777032970075939055545764858758016960894693923602302
  all_goals decide +kernel

theorem lower_7_219 : 164 ≤ Set.IsAPOfLengthFree.maxCard 7 219 := by
  apply bound_of_certificate 7 219 1472713523209329270616314297408419004316019521221353784728411422590
  all_goals decide +kernel

theorem lower_7_220 : 165 ≤ Set.IsAPOfLengthFree.maxCard 7 220 := by
  apply bound_of_certificate 7 220 3157710189906244257783002740347145921418341047630139564797387063166
  all_goals decide +kernel

theorem lower_7_221 : 166 ≤ Set.IsAPOfLengthFree.maxCard 7 221 := by
  apply bound_of_certificate 7 221 6527703523300074232116379626224599755622984100447711124935338344318
  all_goals decide +kernel

theorem lower_7_222 : 167 ≤ Set.IsAPOfLengthFree.maxCard 7 222 := by
  apply bound_of_certificate 7 222 13267690190087734180783133397979507424032270206082854245211240906622
  all_goals decide +kernel

theorem lower_7_223 : 168 ≤ Set.IsAPOfLengthFree.maxCard 7 223 := by
  apply bound_of_certificate 7 223 26747663523663054078116640941489322760850842417353140485763046031230
  all_goals decide +kernel

theorem lower_7_224 : 168 ≤ Set.IsAPOfLengthFree.maxCard 7 224 := by
  exact lower_7_223.trans (r_mono 7 223 224 (by decide +kernel))

theorem lower_7_225 : 169 ≤ Set.IsAPOfLengthFree.maxCard 7 225 := by
  apply bound_of_certificate 7 225 80667556857964333667450671115528584108125131262434285447970266529662
  all_goals decide +kernel

theorem lower_7_226 : 170 ≤ Set.IsAPOfLengthFree.maxCard 7 226 := by
  apply bound_of_certificate 7 226 188507343526566892846118731463607106802673708952596575372384707526526
  all_goals decide +kernel

theorem lower_7_227 : 171 ≤ Set.IsAPOfLengthFree.maxCard 7 227 := by
  apply bound_of_certificate 7 227 404186916863772011203454852159764152191770864332921155221213589520254
  all_goals decide +kernel

theorem lower_7_228 : 172 ≤ Set.IsAPOfLengthFree.maxCard 7 228 := by
  apply bound_of_certificate 7 228 835546063538182247918127093552078242969965175093570314918871353507710
  all_goals decide +kernel

theorem lower_7_229 : 173 ≤ Set.IsAPOfLengthFree.maxCard 7 229 := by
  apply bound_of_certificate 7 229 1698264356887002721347471576336706424526353796614868634314186881482622
  all_goals decide +kernel

theorem lower_7_230 : 174 ≤ Set.IsAPOfLengthFree.maxCard 7 230 := by
  apply bound_of_certificate 7 230 3423700943584643668206160541905962787639131039657465273104817937432446
  all_goals decide +kernel

theorem lower_7_231 : 174 ≤ Set.IsAPOfLengthFree.maxCard 7 231 := by
  exact lower_7_230.trans (r_mono 7 230 231 (by decide +kernel))

theorem lower_7_232 : 175 ≤ Set.IsAPOfLengthFree.maxCard 7 232 := by
  apply bound_of_certificate 7 232 10325447290375207455640916404182988240090240011827851828267342161231742
  all_goals decide +kernel

theorem lower_7_233 : 176 ≤ Set.IsAPOfLengthFree.maxCard 7 233 := by
  apply bound_of_certificate 7 233 24128939983956335030510428128737039144992457956168624938592390608830334
  all_goals decide +kernel

theorem lower_7_234 : 177 ≤ Set.IsAPOfLengthFree.maxCard 7 234 := by
  apply bound_of_certificate 7 234 51735925371118590180249451577845140954796893844850171159242487504027518
  all_goals decide +kernel

theorem lower_7_235 : 178 ≤ Set.IsAPOfLengthFree.maxCard 7 235 := by
  apply bound_of_certificate 7 235 106949896145443100479727498476061344574405765622213263600542681294421886
  all_goals decide +kernel

theorem lower_7_236 : 179 ≤ Set.IsAPOfLengthFree.maxCard 7 236 := by
  apply bound_of_certificate 7 236 217377837694092121078683592272493751813623509176939448483143068875210622
  all_goals decide +kernel

theorem lower_7_237 : 180 ≤ Set.IsAPOfLengthFree.maxCard 7 237 := by
  apply bound_of_certificate 7 237 438233720791390162276595779865358566292058996286391818248343844036788094
  all_goals decide +kernel

theorem lower_7_238 : 180 ≤ Set.IsAPOfLengthFree.maxCard 7 238 := by
  exact lower_7_237.trans (r_mono 7 237 238 (by decide +kernel))

theorem lower_7_239 : 180 ≤ Set.IsAPOfLengthFree.maxCard 7 239 := by
  exact lower_7_237.trans (r_mono 7 237 239 (by decide +kernel))

theorem lower_7_240 : 180 ≤ Set.IsAPOfLengthFree.maxCard 7 240 := by
  exact lower_7_237.trans (r_mono 7 237 240 (by decide +kernel))

theorem lower_8_60 : 48 ≤ Set.IsAPOfLengthFree.maxCard 8 60 := by
  apply bound_of_certificate 8 60 2231495114805206782
  all_goals decide +kernel

theorem lower_8_61 : 48 ≤ Set.IsAPOfLengthFree.maxCard 8 61 := by
  exact lower_8_60.trans (r_mono 8 60 61 (by decide +kernel))

theorem lower_8_62 : 49 ≤ Set.IsAPOfLengthFree.maxCard 8 62 := by
  apply bound_of_certificate 8 62 9036318647135469310
  all_goals decide +kernel

theorem lower_8_63 : 50 ≤ Set.IsAPOfLengthFree.maxCard 8 63 := by
  apply bound_of_certificate 8 63 18259690683990245118
  all_goals decide +kernel

theorem lower_8_64 : 51 ≤ Set.IsAPOfLengthFree.maxCard 8 64 := by
  apply bound_of_certificate 8 64 36706434757699796734
  all_goals decide +kernel

theorem lower_8_65 : 52 ≤ Set.IsAPOfLengthFree.maxCard 8 65 := by
  apply bound_of_certificate 8 65 73205970008453119742
  all_goals decide +kernel

theorem lower_8_66 : 52 ≤ Set.IsAPOfLengthFree.maxCard 8 66 := by
  exact lower_8_65.trans (r_mono 8 65 66 (by decide +kernel))

theorem lower_8_67 : 53 ≤ Set.IsAPOfLengthFree.maxCard 8 67 := by
  apply bound_of_certificate 8 67 276555887016738258686
  all_goals decide +kernel

theorem lower_8_68 : 54 ≤ Set.IsAPOfLengthFree.maxCard 8 68 := by
  apply bound_of_certificate 8 68 571703792196091084542
  all_goals decide +kernel

theorem lower_8_69 : 55 ≤ Set.IsAPOfLengthFree.maxCard 8 69 := by
  apply bound_of_certificate 8 69 1161999602554796736254
  all_goals decide +kernel

theorem lower_8_70 : 56 ≤ Set.IsAPOfLengthFree.maxCard 8 70 := by
  apply bound_of_certificate 8 70 2342591223272208039678
  all_goals decide +kernel

theorem lower_8_71 : 57 ≤ Set.IsAPOfLengthFree.maxCard 8 71 := by
  apply bound_of_certificate 8 71 4703774464707030646526
  all_goals decide +kernel

theorem lower_8_72 : 58 ≤ Set.IsAPOfLengthFree.maxCard 8 72 := by
  apply bound_of_certificate 8 72 9370364983158067134206
  all_goals decide +kernel

theorem lower_8_73 : 58 ≤ Set.IsAPOfLengthFree.maxCard 8 73 := by
  exact lower_8_72.trans (r_mono 8 72 73 (by decide +kernel))

theorem lower_8_74 : 58 ≤ Set.IsAPOfLengthFree.maxCard 8 74 := by
  exact lower_8_72.trans (r_mono 8 72 74 (by decide +kernel))

theorem lower_8_75 : 59 ≤ Set.IsAPOfLengthFree.maxCard 8 75 := by
  apply bound_of_certificate 8 75 73177946627064192794366
  all_goals decide +kernel

theorem lower_8_76 : 60 ≤ Set.IsAPOfLengthFree.maxCard 8 76 := by
  apply bound_of_certificate 8 76 148735810352978516213502
  all_goals decide +kernel

theorem lower_8_77 : 61 ≤ Set.IsAPOfLengthFree.maxCard 8 77 := by
  apply bound_of_certificate 8 77 299851537804807163051774
  all_goals decide +kernel

theorem lower_8_78 : 61 ≤ Set.IsAPOfLengthFree.maxCard 8 78 := by
  exact lower_8_77.trans (r_mono 8 77 78 (by decide +kernel))

theorem lower_8_79 : 62 ≤ Set.IsAPOfLengthFree.maxCard 8 79 := by
  apply bound_of_certificate 8 79 904314447612121750404862
  all_goals decide +kernel

theorem lower_8_80 : 63 ≤ Set.IsAPOfLengthFree.maxCard 8 80 := by
  apply bound_of_certificate 8 80 2113240267226750925111038
  all_goals decide +kernel

theorem lower_8_81 : 64 ≤ Set.IsAPOfLengthFree.maxCard 8 81 := by
  apply bound_of_certificate 8 81 4531091906456009274523390
  all_goals decide +kernel

theorem lower_8_82 : 65 ≤ Set.IsAPOfLengthFree.maxCard 8 82 := by
  apply bound_of_certificate 8 82 9366795184914525973348094
  all_goals decide +kernel

theorem lower_8_83 : 66 ≤ Set.IsAPOfLengthFree.maxCard 8 83 := by
  apply bound_of_certificate 8 83 19038201741831559370997502
  all_goals decide +kernel

theorem lower_8_84 : 67 ≤ Set.IsAPOfLengthFree.maxCard 8 84 := by
  apply bound_of_certificate 8 84 38381014855665626166296318
  all_goals decide +kernel

theorem lower_8_85 : 67 ≤ Set.IsAPOfLengthFree.maxCard 8 85 := by
  exact lower_8_84.trans (r_mono 8 84 85 (by decide +kernel))

theorem lower_8_86 : 68 ≤ Set.IsAPOfLengthFree.maxCard 8 86 := by
  apply bound_of_certificate 8 86 115752267311001893347491582
  all_goals decide +kernel

theorem lower_8_87 : 69 ≤ Set.IsAPOfLengthFree.maxCard 8 87 := by
  apply bound_of_certificate 8 87 270494772221674427709882110
  all_goals decide +kernel

theorem lower_8_88 : 70 ≤ Set.IsAPOfLengthFree.maxCard 8 88 := by
  apply bound_of_certificate 8 88 579979782043019496434663166
  all_goals decide +kernel

theorem lower_8_89 : 71 ≤ Set.IsAPOfLengthFree.maxCard 8 89 := by
  apply bound_of_certificate 8 89 1198949801685709633884225278
  all_goals decide +kernel

theorem lower_8_90 : 72 ≤ Set.IsAPOfLengthFree.maxCard 8 90 := by
  apply bound_of_certificate 8 90 2436889840971089908783349502
  all_goals decide +kernel

theorem lower_8_91 : 73 ≤ Set.IsAPOfLengthFree.maxCard 8 91 := by
  apply bound_of_certificate 8 91 4912769919541850458581597950
  all_goals decide +kernel

theorem lower_8_92 : 74 ≤ Set.IsAPOfLengthFree.maxCard 8 92 := by
  apply bound_of_certificate 8 92 9864530076708000206323416830
  all_goals decide +kernel

theorem lower_8_93 : 74 ≤ Set.IsAPOfLengthFree.maxCard 8 93 := by
  exact lower_8_92.trans (r_mono 8 92 93 (by decide +kernel))

theorem lower_8_94 : 75 ≤ Set.IsAPOfLengthFree.maxCard 8 94 := by
  apply bound_of_certificate 8 94 34623330862390977056160579326
  all_goals decide +kernel

theorem lower_8_95 : 76 ≤ Set.IsAPOfLengthFree.maxCard 8 95 := by
  apply bound_of_certificate 8 95 74237412119523145852932554494
  all_goals decide +kernel

theorem lower_8_96 : 77 ≤ Set.IsAPOfLengthFree.maxCard 8 96 := by
  apply bound_of_certificate 8 96 153465574633787483446476504830
  all_goals decide +kernel

theorem lower_8_97 : 78 ≤ Set.IsAPOfLengthFree.maxCard 8 97 := by
  apply bound_of_certificate 8 97 311921899662316158633564405502
  all_goals decide +kernel

theorem lower_8_98 : 79 ≤ Set.IsAPOfLengthFree.maxCard 8 98 := by
  apply bound_of_certificate 8 98 628834549719373509007740206846
  all_goals decide +kernel

theorem lower_8_99 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 99 := by
  apply bound_of_certificate 8 99 1262659849833537362323899907838
  all_goals decide +kernel

theorem lower_8_100 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 100 := by
  exact lower_8_99.trans (r_mono 8 99 100 (by decide +kernel))

theorem lower_8_101 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 101 := by
  exact lower_8_99.trans (r_mono 8 99 101 (by decide +kernel))

theorem lower_8_102 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 102 := by
  exact lower_8_99.trans (r_mono 8 99 102 (by decide +kernel))

theorem lower_8_103 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 103 := by
  exact lower_8_99.trans (r_mono 8 99 103 (by decide +kernel))

theorem lower_8_104 : 80 ≤ Set.IsAPOfLengthFree.maxCard 8 104 := by
  exact lower_8_99.trans (r_mono 8 99 104 (by decide +kernel))

theorem lower_8_105 : 81 ≤ Set.IsAPOfLengthFree.maxCard 8 105 := by
  apply bound_of_certificate 8 105 78534760131298120093591949778910
  all_goals decide +kernel

theorem lower_8_106 : 82 ≤ Set.IsAPOfLengthFree.maxCard 8 106 := by
  apply bound_of_certificate 8 106 159664398545904801789380954922974
  all_goals decide +kernel

theorem lower_8_107 : 83 ≤ Set.IsAPOfLengthFree.maxCard 8 107 := by
  apply bound_of_certificate 8 107 321923675375118165180958965211102
  all_goals decide +kernel

theorem lower_8_108 : 84 ≤ Set.IsAPOfLengthFree.maxCard 8 108 := by
  apply bound_of_certificate 8 108 646442229033544891964114985787358
  all_goals decide +kernel

theorem lower_8_109 : 84 ≤ Set.IsAPOfLengthFree.maxCard 8 109 := by
  exact lower_8_108.trans (r_mono 8 108 109 (by decide +kernel))

theorem lower_8_110 : 84 ≤ Set.IsAPOfLengthFree.maxCard 8 110 := by
  exact lower_8_108.trans (r_mono 8 108 110 (by decide +kernel))

theorem lower_8_111 : 85 ≤ Set.IsAPOfLengthFree.maxCard 8 111 := by
  apply bound_of_certificate 8 111 5069849462189479330465268063239934
  all_goals decide +kernel

theorem lower_8_112 : 86 ≤ Set.IsAPOfLengthFree.maxCard 8 112 := by
  apply bound_of_certificate 8 112 10262146320724306958995764392460030
  all_goals decide +kernel

theorem lower_8_113 : 86 ≤ Set.IsAPOfLengthFree.maxCard 8 113 := by
  exact lower_8_112.trans (r_mono 8 112 113 (by decide +kernel))

theorem lower_8_114 : 87 ≤ Set.IsAPOfLengthFree.maxCard 8 114 := by
  apply bound_of_certificate 8 114 31031333754863617473117749709340414
  all_goals decide +kernel

theorem lower_8_115 : 88 ≤ Set.IsAPOfLengthFree.maxCard 8 115 := by
  apply bound_of_certificate 8 115 72569708623142238501361720343101182
  all_goals decide +kernel

theorem lower_8_116 : 89 ≤ Set.IsAPOfLengthFree.maxCard 8 116 := by
  apply bound_of_certificate 8 116 155646458359699480557849661610622718
  all_goals decide +kernel

theorem lower_8_117 : 90 ≤ Set.IsAPOfLengthFree.maxCard 8 117 := by
  apply bound_of_certificate 8 117 321799957832813964670825544145665790
  all_goals decide +kernel

theorem lower_8_118 : 91 ≤ Set.IsAPOfLengthFree.maxCard 8 118 := by
  apply bound_of_certificate 8 118 654106956779042932896777309215751934
  all_goals decide +kernel

theorem lower_8_119 : 92 ≤ Set.IsAPOfLengthFree.maxCard 8 119 := by
  apply bound_of_certificate 8 119 1318720954671500869348680839355924222
  all_goals decide +kernel

theorem lower_8_120 : 93 ≤ Set.IsAPOfLengthFree.maxCard 8 120 := by
  apply bound_of_certificate 8 120 2647948950456416742252487899636268798
  all_goals decide +kernel

theorem lower_8_121 : 93 ≤ Set.IsAPOfLengthFree.maxCard 8 121 := by
  exact lower_8_120.trans (r_mono 8 120 121 (by decide +kernel))

theorem lower_8_122 : 93 ≤ Set.IsAPOfLengthFree.maxCard 8 122 := by
  exact lower_8_120.trans (r_mono 8 120 122 (by decide +kernel))

theorem lower_8_123 : 94 ≤ Set.IsAPOfLengthFree.maxCard 8 123 := by
  apply bound_of_certificate 8 123 19927873712614388944310162341276647166
  all_goals decide +kernel

theorem lower_8_124 : 95 ≤ Set.IsAPOfLengthFree.maxCard 8 124 := by
  apply bound_of_certificate 8 124 41195521645173042910771075305762160382
  all_goals decide +kernel

theorem lower_8_125 : 96 ≤ Set.IsAPOfLengthFree.maxCard 8 125 := by
  apply bound_of_certificate 8 125 83730817510290350843692901234733186814
  all_goals decide +kernel

theorem lower_8_126 : 97 ≤ Set.IsAPOfLengthFree.maxCard 8 126 := by
  apply bound_of_certificate 8 126 168801409240524966709536553092675239678
  all_goals decide +kernel

theorem lower_8_127 : 97 ≤ Set.IsAPOfLengthFree.maxCard 8 127 := by
  exact lower_8_126.trans (r_mono 8 126 127 (by decide +kernel))

theorem lower_8_128 : 98 ≤ Set.IsAPOfLengthFree.maxCard 8 128 := by
  apply bound_of_certificate 8 128 509083776161463430172911160524443451134
  all_goals decide +kernel

theorem lower_8_129 : 99 ≤ Set.IsAPOfLengthFree.maxCard 8 129 := by
  apply bound_of_certificate 8 129 1189648510003340357099660375387979874046
  all_goals decide +kernel

theorem lower_8_130 : 100 ≤ Set.IsAPOfLengthFree.maxCard 8 130 := by
  apply bound_of_certificate 8 130 2550777977687094210953158805115052719870
  all_goals decide +kernel

theorem lower_8_131 : 101 ≤ Set.IsAPOfLengthFree.maxCard 8 131 := by
  apply bound_of_certificate 8 131 5273036913054601918660155664569198411518
  all_goals decide +kernel

theorem lower_8_132 : 102 ≤ Set.IsAPOfLengthFree.maxCard 8 132 := by
  apply bound_of_certificate 8 132 10717554783789617334074149383477489794814
  all_goals decide +kernel

theorem lower_8_133 : 103 ≤ Set.IsAPOfLengthFree.maxCard 8 133 := by
  apply bound_of_certificate 8 133 21606590525259648164902136821294072561406
  all_goals decide +kernel

theorem lower_8_134 : 103 ≤ Set.IsAPOfLengthFree.maxCard 8 134 := by
  exact lower_8_133.trans (r_mono 8 133 134 (by decide +kernel))

theorem lower_8_135 : 104 ≤ Set.IsAPOfLengthFree.maxCard 8 135 := by
  apply bound_of_certificate 8 135 65162733491139771488214086572560403627774
  all_goals decide +kernel

theorem lower_8_136 : 105 ≤ Set.IsAPOfLengthFree.maxCard 8 136 := by
  apply bound_of_certificate 8 136 152275019422900018134837986075093065760510
  all_goals decide +kernel

theorem lower_8_137 : 106 ≤ Set.IsAPOfLengthFree.maxCard 8 137 := by
  apply bound_of_certificate 8 137 326499591286420511428085785080158390025982
  all_goals decide +kernel

theorem lower_8_138 : 107 ≤ Set.IsAPOfLengthFree.maxCard 8 138 := by
  apply bound_of_certificate 8 138 674948735013461498014581383090289038556926
  all_goals decide +kernel

theorem lower_8_139 : 108 ≤ Set.IsAPOfLengthFree.maxCard 8 139 := by
  apply bound_of_certificate 8 139 1371847022467543471187572579110550335618814
  all_goals decide +kernel

theorem lower_8_140 : 109 ≤ Set.IsAPOfLengthFree.maxCard 8 140 := by
  apply bound_of_certificate 8 140 2765643597375707417533554971151072929742590
  all_goals decide +kernel

theorem lower_8_141 : 109 ≤ Set.IsAPOfLengthFree.maxCard 8 141 := by
  exact lower_8_140.trans (r_mono 8 140 141 (by decide +kernel))

theorem lower_8_142 : 110 ≤ Set.IsAPOfLengthFree.maxCard 8 142 := by
  apply bound_of_certificate 8 142 8340829897008363202917484539313163306237694
  all_goals decide +kernel

theorem lower_8_143 : 111 ≤ Set.IsAPOfLengthFree.maxCard 8 143 := by
  apply bound_of_certificate 8 143 19491202496273674773685343675637344059227902
  all_goals decide +kernel

theorem lower_8_144 : 112 ≤ Set.IsAPOfLengthFree.maxCard 8 144 := by
  apply bound_of_certificate 8 144 41791947694804297915221061948285705565208318
  all_goals decide +kernel

theorem lower_8_145 : 113 ≤ Set.IsAPOfLengthFree.maxCard 8 145 := by
  apply bound_of_certificate 8 145 86393438091865544198292498493582428577169150
  all_goals decide +kernel

theorem lower_8_146 : 114 ≤ Set.IsAPOfLengthFree.maxCard 8 146 := by
  apply bound_of_certificate 8 146 175596418885988036764435371584175874601090814
  all_goals decide +kernel

theorem lower_8_147 : 115 ≤ Set.IsAPOfLengthFree.maxCard 8 147 := by
  apply bound_of_certificate 8 147 354002380474233021896721117765362766648934142
  all_goals decide +kernel

theorem lower_8_148 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 148 := by
  apply bound_of_certificate 8 148 710814303650722992161292610127736550744620798
  all_goals decide +kernel

theorem lower_8_149 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 149 := by
  exact lower_8_148.trans (r_mono 8 148 149 (by decide +kernel))

theorem lower_8_150 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 150 := by
  exact lower_8_148.trans (r_mono 8 148 150 (by decide +kernel))

theorem lower_8_151 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 151 := by
  exact lower_8_148.trans (r_mono 8 148 151 (by decide +kernel))

theorem lower_8_152 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 152 := by
  exact lower_8_148.trans (r_mono 8 148 152 (by decide +kernel))

theorem lower_8_153 : 116 ≤ Set.IsAPOfLengthFree.maxCard 8 153 := by
  exact lower_8_148.trans (r_mono 8 148 153 (by decide +kernel))

theorem lower_8_154 : 117 ≤ Set.IsAPOfLengthFree.maxCard 8 154 := by
  apply bound_of_certificate 8 154 44952683229507941344197851718359886482300729086
  all_goals decide +kernel

theorem lower_8_155 : 118 ≤ Set.IsAPOfLengthFree.maxCard 8 155 := by
  apply bound_of_certificate 8 155 90624609396098657538063002740743730846548621054
  all_goals decide +kernel

theorem lower_8_156 : 119 ≤ Set.IsAPOfLengthFree.maxCard 8 156 := by
  apply bound_of_certificate 8 156 181968461729280089925793304785511419575044404990
  all_goals decide +kernel

theorem lower_8_157 : 119 ≤ Set.IsAPOfLengthFree.maxCard 8 157 := by
  exact lower_8_156.trans (r_mono 8 156 157 (by decide +kernel))

theorem lower_8_158 : 119 ≤ Set.IsAPOfLengthFree.maxCard 8 158 := by
  exact lower_8_156.trans (r_mono 8 156 158 (by decide +kernel))

theorem lower_8_159 : 120 ≤ Set.IsAPOfLengthFree.maxCard 8 159 := by
  apply bound_of_certificate 8 159 1449993597954269853130167253861111204201728040702
  all_goals decide +kernel

theorem lower_8_160 : 120 ≤ Set.IsAPOfLengthFree.maxCard 8 160 := by
  exact lower_8_159.trans (r_mono 8 159 160 (by decide +kernel))

theorem lower_8_161 : 121 ≤ Set.IsAPOfLengthFree.maxCard 8 161 := by
  apply bound_of_certificate 8 161 5755016699370904473448905749938129752661883322110
  all_goals decide +kernel

theorem lower_8_162 : 122 ≤ Set.IsAPOfLengthFree.maxCard 8 162 := by
  apply bound_of_certificate 8 162 10219003421939687362352276250158809322137323298558
  all_goals decide +kernel

theorem lower_8_163 : 123 ≤ Set.IsAPOfLengthFree.maxCard 8 163 := by
  apply bound_of_certificate 8 163 21911016520586910707981754911889073479384783642366
  all_goals decide +kernel

theorem lower_8_164 : 124 ≤ Set.IsAPOfLengthFree.maxCard 8 164 := by
  apply bound_of_certificate 8 164 45295042717881357399240712235349601793879704329982
  all_goals decide +kernel

theorem lower_8_165 : 124 ≤ Set.IsAPOfLengthFree.maxCard 8 165 := by
  exact lower_8_164.trans (r_mono 8 164 165 (by decide +kernel))

theorem lower_8_166 : 125 ≤ Set.IsAPOfLengthFree.maxCard 8 166 := by
  apply bound_of_certificate 8 166 181135213179079254657891085675892092111373788479230
  all_goals decide +kernel

theorem lower_8_167 : 126 ≤ Set.IsAPOfLengthFree.maxCard 8 167 := by
  apply bound_of_certificate 8 167 368207422757434828187962744263576318627333153980158
  all_goals decide +kernel

theorem lower_8_168 : 127 ≤ Set.IsAPOfLengthFree.maxCard 8 168 := by
  apply bound_of_certificate 8 168 742351841914145975248106061438944771659251884982014
  all_goals decide +kernel

theorem lower_8_169 : 127 ≤ Set.IsAPOfLengthFree.maxCard 8 169 := by
  exact lower_8_168.trans (r_mono 8 168 169 (by decide +kernel))

theorem lower_8_170 : 128 ≤ Set.IsAPOfLengthFree.maxCard 8 170 := by
  apply bound_of_certificate 8 170 2238929518540990563488679330140418583786926808989438
  all_goals decide +kernel

theorem lower_8_171 : 129 ≤ Set.IsAPOfLengthFree.maxCard 8 171 := by
  apply bound_of_certificate 8 171 5232084871794679739969825867543366208042276657004286
  all_goals decide +kernel

theorem lower_8_172 : 130 ≤ Set.IsAPOfLengthFree.maxCard 8 172 := by
  apply bound_of_certificate 8 172 11218395578302058092932118942349261456552976353033982
  all_goals decide +kernel

theorem lower_8_173 : 131 ≤ Set.IsAPOfLengthFree.maxCard 8 173 := by
  apply bound_of_certificate 8 173 23191016991316814798856705091961051953574375745093374
  all_goals decide +kernel

theorem lower_8_174 : 132 ≤ Set.IsAPOfLengthFree.maxCard 8 174 := by
  apply bound_of_certificate 8 174 47136259817346328210705877391184632947617174529212158
  all_goals decide +kernel

theorem lower_8_175 : 133 ≤ Set.IsAPOfLengthFree.maxCard 8 175 := by
  apply bound_of_certificate 8 175 95026745469405355034404221989631794935702772097449726
  all_goals decide +kernel

theorem lower_8_176 : 134 ≤ Set.IsAPOfLengthFree.maxCard 8 176 := by
  apply bound_of_certificate 8 176 190807716773523408681800911186526118911873967233924862
  all_goals decide +kernel

theorem lower_8_177 : 134 ≤ Set.IsAPOfLengthFree.maxCard 8 177 := by
  exact lower_8_176.trans (r_mono 8 176 177 (by decide +kernel))

theorem lower_8_178 : 135 ≤ Set.IsAPOfLengthFree.maxCard 8 178 := by
  apply bound_of_certificate 8 178 669712573294113676918784357170997738792729942916300542
  all_goals decide +kernel

theorem lower_8_179 : 136 ≤ Set.IsAPOfLengthFree.maxCard 8 179 := by
  apply bound_of_certificate 8 179 1435960343727058106097957870746152330602099504008101630
  all_goals decide +kernel

theorem lower_8_180 : 137 ≤ Set.IsAPOfLengthFree.maxCard 8 180 := by
  apply bound_of_certificate 8 180 2968455884592946964456304897896461514220838626191703806
  all_goals decide +kernel

theorem lower_8_181 : 138 ≤ Set.IsAPOfLengthFree.maxCard 8 181 := by
  apply bound_of_certificate 8 181 6033446966324724681172998952197079881458316870558908158
  all_goals decide +kernel

theorem lower_8_182 : 139 ≤ Set.IsAPOfLengthFree.maxCard 8 182 := by
  apply bound_of_certificate 8 182 12163429129788280114606387060798316615933273359293316862
  all_goals decide +kernel

theorem lower_8_183 : 140 ≤ Set.IsAPOfLengthFree.maxCard 8 183 := by
  apply bound_of_certificate 8 183 24423393456715390981473163278000790084883186336762134270
  all_goals decide +kernel

theorem lower_8_184 : 140 ≤ Set.IsAPOfLengthFree.maxCard 8 184 := by
  exact lower_8_183.trans (r_mono 8 183 184 (by decide +kernel))

theorem lower_8_185 : 141 ≤ Set.IsAPOfLengthFree.maxCard 8 185 := by
  apply bound_of_certificate 8 185 85723215091350945315807044364013157429632751224106221310
  all_goals decide +kernel

theorem lower_8_186 : 142 ≤ Set.IsAPOfLengthFree.maxCard 8 186 := by
  apply bound_of_certificate 8 186 183802929706767832250741254101632945181232055043856760574
  all_goals decide +kernel

theorem lower_8_187 : 143 ≤ Set.IsAPOfLengthFree.maxCard 8 187 := by
  apply bound_of_certificate 8 187 379962358937601606120609673576872520684430662683357839102
  all_goals decide +kernel

theorem lower_8_188 : 144 ≤ Set.IsAPOfLengthFree.maxCard 8 188 := by
  apply bound_of_certificate 8 188 772281217399269153860346512527351671690827877962359996158
  all_goals decide +kernel

theorem lower_8_189 : 145 ≤ Set.IsAPOfLengthFree.maxCard 8 189 := by
  apply bound_of_certificate 8 189 1556918934322604249339820190428309973703622308520364310270
  all_goals decide +kernel

theorem lower_8_190 : 145 ≤ Set.IsAPOfLengthFree.maxCard 8 190 := by
  exact lower_8_189.trans (r_mono 8 189 190 (by decide +kernel))

theorem lower_8_191 : 146 ≤ Set.IsAPOfLengthFree.maxCard 8 191 := by
  apply bound_of_certificate 8 191 4695469802015944631257714902032143181754800030752381566718
  all_goals decide +kernel

theorem lower_8_192 : 147 ≤ Set.IsAPOfLengthFree.maxCard 8 192 := by
  apply bound_of_certificate 8 192 10972571537402625395093504325239809597857155475216416079614
  all_goals decide +kernel

theorem lower_8_193 : 148 ≤ Set.IsAPOfLengthFree.maxCard 8 193 := by
  apply bound_of_certificate 8 193 23526775008175986922765083171655142430061866364144485105406
  all_goals decide +kernel

theorem lower_8_194 : 149 ≤ Set.IsAPOfLengthFree.maxCard 8 194 := by
  apply bound_of_certificate 8 194 48635181949722709978108240864485808094471288142000623156990
  all_goals decide +kernel

theorem lower_8_195 : 150 ≤ Set.IsAPOfLengthFree.maxCard 8 195 := by
  apply bound_of_certificate 8 195 98851995832816156088794556250147139423290131697712899260158
  all_goals decide +kernel

theorem lower_8_196 : 151 ≤ Set.IsAPOfLengthFree.maxCard 8 196 := by
  apply bound_of_certificate 8 196 199285623599003048310167187021469802080927818809137451466494
  all_goals decide +kernel

theorem lower_8_197 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 197 := by
  apply bound_of_certificate 8 197 400152879131376832752912448564115127396203193031986555879166
  all_goals decide +kernel

theorem lower_8_198 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 198 := by
  exact lower_8_197.trans (r_mono 8 197 198 (by decide +kernel))

theorem lower_8_199 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 199 := by
  exact lower_8_197.trans (r_mono 8 197 199 (by decide +kernel))

theorem lower_8_200 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 200 := by
  exact lower_8_197.trans (r_mono 8 197 200 (by decide +kernel))

theorem lower_8_201 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 201 := by
  exact lower_8_197.trans (r_mono 8 197 201 (by decide +kernel))

theorem lower_8_202 : 152 ≤ Set.IsAPOfLengthFree.maxCard 8 202 := by
  exact lower_8_197.trans (r_mono 8 197 202 (by decide +kernel))

theorem lower_8_203 : 153 ≤ Set.IsAPOfLengthFree.maxCard 8 203 := by
  apply bound_of_certificate 8 203 25508559808503282435327198798888170739464406722062879833389046
  all_goals decide +kernel

theorem lower_8_204 : 154 ≤ Set.IsAPOfLengthFree.maxCard 8 204 := by
  apply bound_of_certificate 8 204 51219568516647126843998592276346772379819654622587565198211062
  all_goals decide +kernel

theorem lower_8_205 : 154 ≤ Set.IsAPOfLengthFree.maxCard 8 205 := by
  exact lower_8_204.trans (r_mono 8 204 205 (by decide +kernel))

theorem lower_8_206 : 154 ≤ Set.IsAPOfLengthFree.maxCard 8 206 := by
  exact lower_8_204.trans (r_mono 8 204 206 (by decide +kernel))

theorem lower_8_207 : 155 ≤ Set.IsAPOfLengthFree.maxCard 8 207 := by
  apply bound_of_certificate 8 207 404897689099255302171511603165891020765525762623547540317658878
  all_goals decide +kernel

theorem lower_8_208 : 156 ≤ Set.IsAPOfLengthFree.maxCard 8 208 := by
  apply bound_of_certificate 8 208 816273828429556812710253898805228647011209729031942506154811134
  all_goals decide +kernel

theorem lower_8_209 : 156 ≤ Set.IsAPOfLengthFree.maxCard 8 209 := by
  exact lower_8_208.trans (r_mono 8 208 209 (by decide +kernel))

theorem lower_8_210 : 157 ≤ Set.IsAPOfLengthFree.maxCard 8 210 := by
  apply bound_of_certificate 8 210 3239786382849723398540905745346805276486842163284919493419040510
  all_goals decide +kernel

theorem lower_8_211 : 158 ≤ Set.IsAPOfLengthFree.maxCard 8 211 := by
  apply bound_of_certificate 8 211 5752787500393174939175161446477280161959417325932682096200638206
  all_goals decide +kernel

theorem lower_8_212 : 159 ≤ Set.IsAPOfLengthFree.maxCard 8 212 := by
  apply bound_of_certificate 8 212 12334805729677999107795038176706682181890360788467001549595074302
  all_goals decide +kernel

theorem lower_8_213 : 160 ≤ Set.IsAPOfLengthFree.maxCard 8 213 := by
  apply bound_of_certificate 8 213 25498842188247647445034791637165486221752247713535640456383946494
  all_goals decide +kernel

theorem lower_8_214 : 161 ≤ Set.IsAPOfLengthFree.maxCard 8 214 := by
  apply bound_of_certificate 8 214 51826915105386944119514298558083094301476021563672918269961690878
  all_goals decide +kernel

theorem lower_8_215 : 162 ≤ Set.IsAPOfLengthFree.maxCard 8 215 := by
  apply bound_of_certificate 8 215 104483060939665537468473312399918310460923569263947473897117179646
  all_goals decide +kernel

theorem lower_8_216 : 163 ≤ Set.IsAPOfLengthFree.maxCard 8 216 := by
  apply bound_of_certificate 8 216 209795352608222724166391340083588742779818664664496585151428157182
  all_goals decide +kernel

theorem lower_8_217 : 163 ≤ Set.IsAPOfLengthFree.maxCard 8 217 := by
  exact lower_8_216.trans (r_mono 8 216 217 (by decide +kernel))

theorem lower_8_218 : 163 ≤ Set.IsAPOfLengthFree.maxCard 8 218 := by
  exact lower_8_216.trans (r_mono 8 216 218 (by decide +kernel))

theorem lower_8_219 : 164 ≤ Set.IsAPOfLengthFree.maxCard 8 219 := by
  apply bound_of_certificate 8 219 1260405268176251139604937361219162591083297043507339935091756334846
  all_goals decide +kernel

theorem lower_8_220 : 165 ≤ Set.IsAPOfLengthFree.maxCard 8 220 := by
  apply bound_of_certificate 8 220 2945401934873166126771625804157889508185618569916125715160731975422
  all_goals decide +kernel

theorem lower_8_221 : 166 ≤ Set.IsAPOfLengthFree.maxCard 8 221 := by
  apply bound_of_certificate 8 221 6315395268266996101105002690035343342390261622733697275298683256574
  all_goals decide +kernel

theorem lower_8_222 : 167 ≤ Set.IsAPOfLengthFree.maxCard 8 222 := by
  apply bound_of_certificate 8 222 13055381935054656049771756461790251010799547728368840395574585818878
  all_goals decide +kernel

theorem lower_8_223 : 168 ≤ Set.IsAPOfLengthFree.maxCard 8 223 := by
  apply bound_of_certificate 8 223 26535355268629975947105264005300066347618119939639126636126390943486
  all_goals decide +kernel

theorem lower_8_224 : 169 ≤ Set.IsAPOfLengthFree.maxCard 8 224 := by
  apply bound_of_certificate 8 224 53495301935780615741772279092319697021255264362179699117230001192702
  all_goals decide +kernel

theorem lower_8_225 : 169 ≤ Set.IsAPOfLengthFree.maxCard 8 225 := by
  exact lower_8_224.trans (r_mono 8 224 225 (by decide +kernel))

theorem lower_8_226 : 170 ≤ Set.IsAPOfLengthFree.maxCard 8 226 := by
  apply bound_of_certificate 8 226 161335088604383174920440339440398219715803842052341989041644442189566
  all_goals decide +kernel

theorem lower_8_227 : 171 ≤ Set.IsAPOfLengthFree.maxCard 8 227 := by
  apply bound_of_certificate 8 227 377014661941588293277776460136555265104900997432666568890473324183294
  all_goals decide +kernel

theorem lower_8_228 : 172 ≤ Set.IsAPOfLengthFree.maxCard 8 228 := by
  apply bound_of_certificate 8 228 808373808615998529992448701528869355883095308193315728588131088170750
  all_goals decide +kernel

theorem lower_8_229 : 173 ≤ Set.IsAPOfLengthFree.maxCard 8 229 := by
  apply bound_of_certificate 8 229 1671092101964819003421793184313497537439483929714614047983446616145662
  all_goals decide +kernel

theorem lower_8_230 : 174 ≤ Set.IsAPOfLengthFree.maxCard 8 230 := by
  apply bound_of_certificate 8 230 3396528688662459950280482149882753900552261172757210686774077672095486
  all_goals decide +kernel

theorem lower_8_231 : 175 ≤ Set.IsAPOfLengthFree.maxCard 8 231 := by
  apply bound_of_certificate 8 231 6847401862057741843997860081021266626777815658842403964355339783995134
  all_goals decide +kernel

theorem lower_8_232 : 176 ≤ Set.IsAPOfLengthFree.maxCard 8 232 := by
  apply bound_of_certificate 8 232 13749148208848305631432615943298292079228924631012790519517864007794430
  all_goals decide +kernel

theorem lower_8_233 : 176 ≤ Set.IsAPOfLengthFree.maxCard 8 233 := by
  exact lower_8_232.trans (r_mono 8 232 233 (by decide +kernel))

theorem lower_8_234 : 177 ≤ Set.IsAPOfLengthFree.maxCard 8 234 := by
  apply bound_of_certificate 8 234 48257879942801124568606395254683419341484469491864723295330485126790910
  all_goals decide +kernel

theorem lower_8_235 : 178 ≤ Set.IsAPOfLengthFree.maxCard 8 235 := by
  apply bound_of_certificate 8 235 103471850717125634868084442152899622961093341269227815736630678917185278
  all_goals decide +kernel

theorem lower_8_236 : 179 ≤ Set.IsAPOfLengthFree.maxCard 8 236 := by
  apply bound_of_certificate 8 236 213899792265774655467040535949332030200311084823954000619231066497974014
  all_goals decide +kernel

theorem lower_8_237 : 180 ≤ Set.IsAPOfLengthFree.maxCard 8 237 := by
  apply bound_of_certificate 8 237 434755675363072696664952723542196844678746571933406370384431841659551486
  all_goals decide +kernel

theorem lower_8_238 : 181 ≤ Set.IsAPOfLengthFree.maxCard 8 238 := by
  apply bound_of_certificate 8 238 876467441557668779060777098727926473635617546152311109914833391982706430
  all_goals decide +kernel

theorem lower_8_239 : 181 ≤ Set.IsAPOfLengthFree.maxCard 8 239 := by
  exact lower_8_238.trans (r_mono 8 238 239 (by decide +kernel))

theorem lower_8_240 : 182 ≤ Set.IsAPOfLengthFree.maxCard 8 240 := by
  apply bound_of_certificate 8 240 2643314506336053108644074599470844989463101443027930068036439593275326206
  all_goals decide +kernel

end Erdos142Wave3

#print axioms Erdos142Wave3.lower_4_151
#print axioms Erdos142Wave3.lower_4_173
#print axioms Erdos142Wave3.lower_4_205
#print axioms Erdos142Wave3.lower_4_206
#print axioms Erdos142Wave3.lower_4_207
#print axioms Erdos142Wave3.lower_4_208
#print axioms Erdos142Wave3.lower_4_209
#print axioms Erdos142Wave3.lower_4_210
#print axioms Erdos142Wave3.lower_4_211
#print axioms Erdos142Wave3.lower_4_212
#print axioms Erdos142Wave3.lower_4_213
#print axioms Erdos142Wave3.lower_4_214
#print axioms Erdos142Wave3.lower_4_215
#print axioms Erdos142Wave3.lower_4_216
#print axioms Erdos142Wave3.lower_4_217
#print axioms Erdos142Wave3.lower_4_218
#print axioms Erdos142Wave3.lower_4_219
#print axioms Erdos142Wave3.lower_4_220
#print axioms Erdos142Wave3.lower_4_221
#print axioms Erdos142Wave3.lower_4_222
#print axioms Erdos142Wave3.lower_4_223
#print axioms Erdos142Wave3.lower_4_224
#print axioms Erdos142Wave3.lower_4_225
#print axioms Erdos142Wave3.lower_4_226
#print axioms Erdos142Wave3.lower_4_227
#print axioms Erdos142Wave3.lower_4_228
#print axioms Erdos142Wave3.lower_4_229
#print axioms Erdos142Wave3.lower_4_230
#print axioms Erdos142Wave3.lower_4_231
#print axioms Erdos142Wave3.lower_4_232
#print axioms Erdos142Wave3.lower_4_233
#print axioms Erdos142Wave3.lower_4_234
#print axioms Erdos142Wave3.lower_4_235
#print axioms Erdos142Wave3.lower_4_236
#print axioms Erdos142Wave3.lower_4_237
#print axioms Erdos142Wave3.lower_4_238
#print axioms Erdos142Wave3.lower_4_239
#print axioms Erdos142Wave3.lower_4_240
#print axioms Erdos142Wave3.lower_5_126
#print axioms Erdos142Wave3.lower_5_130
#print axioms Erdos142Wave3.lower_5_201
#print axioms Erdos142Wave3.lower_5_202
#print axioms Erdos142Wave3.lower_5_203
#print axioms Erdos142Wave3.lower_5_204
#print axioms Erdos142Wave3.lower_5_205
#print axioms Erdos142Wave3.lower_5_206
#print axioms Erdos142Wave3.lower_5_207
#print axioms Erdos142Wave3.lower_5_208
#print axioms Erdos142Wave3.lower_5_209
#print axioms Erdos142Wave3.lower_5_210
#print axioms Erdos142Wave3.lower_5_211
#print axioms Erdos142Wave3.lower_5_212
#print axioms Erdos142Wave3.lower_5_213
#print axioms Erdos142Wave3.lower_5_214
#print axioms Erdos142Wave3.lower_5_215
#print axioms Erdos142Wave3.lower_5_216
#print axioms Erdos142Wave3.lower_5_217
#print axioms Erdos142Wave3.lower_5_218
#print axioms Erdos142Wave3.lower_5_219
#print axioms Erdos142Wave3.lower_5_220
#print axioms Erdos142Wave3.lower_5_221
#print axioms Erdos142Wave3.lower_5_222
#print axioms Erdos142Wave3.lower_5_223
#print axioms Erdos142Wave3.lower_5_224
#print axioms Erdos142Wave3.lower_5_225
#print axioms Erdos142Wave3.lower_5_226
#print axioms Erdos142Wave3.lower_5_227
#print axioms Erdos142Wave3.lower_5_228
#print axioms Erdos142Wave3.lower_5_229
#print axioms Erdos142Wave3.lower_5_230
#print axioms Erdos142Wave3.lower_5_231
#print axioms Erdos142Wave3.lower_5_232
#print axioms Erdos142Wave3.lower_5_233
#print axioms Erdos142Wave3.lower_5_234
#print axioms Erdos142Wave3.lower_5_235
#print axioms Erdos142Wave3.lower_5_236
#print axioms Erdos142Wave3.lower_5_237
#print axioms Erdos142Wave3.lower_5_238
#print axioms Erdos142Wave3.lower_5_239
#print axioms Erdos142Wave3.lower_5_240
#print axioms Erdos142Wave3.lower_5_241
#print axioms Erdos142Wave3.lower_5_242
#print axioms Erdos142Wave3.lower_5_243
#print axioms Erdos142Wave3.lower_5_244
#print axioms Erdos142Wave3.lower_5_245
#print axioms Erdos142Wave3.lower_5_246
#print axioms Erdos142Wave3.lower_5_247
#print axioms Erdos142Wave3.lower_5_248
#print axioms Erdos142Wave3.lower_5_249
#print axioms Erdos142Wave3.lower_5_250
#print axioms Erdos142Wave3.lower_5_251
#print axioms Erdos142Wave3.lower_5_252
#print axioms Erdos142Wave3.lower_5_253
#print axioms Erdos142Wave3.lower_5_254
#print axioms Erdos142Wave3.lower_5_255
#print axioms Erdos142Wave3.lower_5_256
#print axioms Erdos142Wave3.lower_5_257
#print axioms Erdos142Wave3.lower_5_258
#print axioms Erdos142Wave3.lower_5_259
#print axioms Erdos142Wave3.lower_5_260
#print axioms Erdos142Wave3.lower_6_202
#print axioms Erdos142Wave3.lower_6_203
#print axioms Erdos142Wave3.lower_6_204
#print axioms Erdos142Wave3.lower_6_205
#print axioms Erdos142Wave3.lower_6_206
#print axioms Erdos142Wave3.lower_6_207
#print axioms Erdos142Wave3.lower_6_208
#print axioms Erdos142Wave3.lower_6_209
#print axioms Erdos142Wave3.lower_6_210
#print axioms Erdos142Wave3.lower_6_211
#print axioms Erdos142Wave3.lower_6_212
#print axioms Erdos142Wave3.lower_6_213
#print axioms Erdos142Wave3.lower_6_214
#print axioms Erdos142Wave3.lower_6_215
#print axioms Erdos142Wave3.lower_6_216
#print axioms Erdos142Wave3.lower_6_217
#print axioms Erdos142Wave3.lower_6_218
#print axioms Erdos142Wave3.lower_6_219
#print axioms Erdos142Wave3.lower_6_220
#print axioms Erdos142Wave3.lower_6_221
#print axioms Erdos142Wave3.lower_6_222
#print axioms Erdos142Wave3.lower_6_223
#print axioms Erdos142Wave3.lower_6_224
#print axioms Erdos142Wave3.lower_6_225
#print axioms Erdos142Wave3.lower_6_226
#print axioms Erdos142Wave3.lower_6_227
#print axioms Erdos142Wave3.lower_6_228
#print axioms Erdos142Wave3.lower_6_229
#print axioms Erdos142Wave3.lower_6_230
#print axioms Erdos142Wave3.lower_6_231
#print axioms Erdos142Wave3.lower_6_232
#print axioms Erdos142Wave3.lower_6_233
#print axioms Erdos142Wave3.lower_6_234
#print axioms Erdos142Wave3.lower_6_235
#print axioms Erdos142Wave3.lower_6_236
#print axioms Erdos142Wave3.lower_6_237
#print axioms Erdos142Wave3.lower_6_238
#print axioms Erdos142Wave3.lower_6_239
#print axioms Erdos142Wave3.lower_6_240
#print axioms Erdos142Wave3.lower_7_60
#print axioms Erdos142Wave3.lower_7_61
#print axioms Erdos142Wave3.lower_7_62
#print axioms Erdos142Wave3.lower_7_63
#print axioms Erdos142Wave3.lower_7_64
#print axioms Erdos142Wave3.lower_7_65
#print axioms Erdos142Wave3.lower_7_66
#print axioms Erdos142Wave3.lower_7_67
#print axioms Erdos142Wave3.lower_7_68
#print axioms Erdos142Wave3.lower_7_69
#print axioms Erdos142Wave3.lower_7_70
#print axioms Erdos142Wave3.lower_7_71
#print axioms Erdos142Wave3.lower_7_72
#print axioms Erdos142Wave3.lower_7_73
#print axioms Erdos142Wave3.lower_7_74
#print axioms Erdos142Wave3.lower_7_75
#print axioms Erdos142Wave3.lower_7_76
#print axioms Erdos142Wave3.lower_7_77
#print axioms Erdos142Wave3.lower_7_78
#print axioms Erdos142Wave3.lower_7_79
#print axioms Erdos142Wave3.lower_7_80
#print axioms Erdos142Wave3.lower_7_81
#print axioms Erdos142Wave3.lower_7_82
#print axioms Erdos142Wave3.lower_7_83
#print axioms Erdos142Wave3.lower_7_84
#print axioms Erdos142Wave3.lower_7_85
#print axioms Erdos142Wave3.lower_7_86
#print axioms Erdos142Wave3.lower_7_87
#print axioms Erdos142Wave3.lower_7_88
#print axioms Erdos142Wave3.lower_7_89
#print axioms Erdos142Wave3.lower_7_90
#print axioms Erdos142Wave3.lower_7_91
#print axioms Erdos142Wave3.lower_7_92
#print axioms Erdos142Wave3.lower_7_93
#print axioms Erdos142Wave3.lower_7_94
#print axioms Erdos142Wave3.lower_7_95
#print axioms Erdos142Wave3.lower_7_96
#print axioms Erdos142Wave3.lower_7_97
#print axioms Erdos142Wave3.lower_7_98
#print axioms Erdos142Wave3.lower_7_99
#print axioms Erdos142Wave3.lower_7_100
#print axioms Erdos142Wave3.lower_7_101
#print axioms Erdos142Wave3.lower_7_102
#print axioms Erdos142Wave3.lower_7_103
#print axioms Erdos142Wave3.lower_7_104
#print axioms Erdos142Wave3.lower_7_105
#print axioms Erdos142Wave3.lower_7_106
#print axioms Erdos142Wave3.lower_7_107
#print axioms Erdos142Wave3.lower_7_108
#print axioms Erdos142Wave3.lower_7_109
#print axioms Erdos142Wave3.lower_7_110
#print axioms Erdos142Wave3.lower_7_111
#print axioms Erdos142Wave3.lower_7_112
#print axioms Erdos142Wave3.lower_7_113
#print axioms Erdos142Wave3.lower_7_114
#print axioms Erdos142Wave3.lower_7_115
#print axioms Erdos142Wave3.lower_7_116
#print axioms Erdos142Wave3.lower_7_117
#print axioms Erdos142Wave3.lower_7_118
#print axioms Erdos142Wave3.lower_7_119
#print axioms Erdos142Wave3.lower_7_120
#print axioms Erdos142Wave3.lower_7_121
#print axioms Erdos142Wave3.lower_7_122
#print axioms Erdos142Wave3.lower_7_123
#print axioms Erdos142Wave3.lower_7_124
#print axioms Erdos142Wave3.lower_7_125
#print axioms Erdos142Wave3.lower_7_126
#print axioms Erdos142Wave3.lower_7_127
#print axioms Erdos142Wave3.lower_7_128
#print axioms Erdos142Wave3.lower_7_129
#print axioms Erdos142Wave3.lower_7_130
#print axioms Erdos142Wave3.lower_7_131
#print axioms Erdos142Wave3.lower_7_132
#print axioms Erdos142Wave3.lower_7_133
#print axioms Erdos142Wave3.lower_7_134
#print axioms Erdos142Wave3.lower_7_135
#print axioms Erdos142Wave3.lower_7_136
#print axioms Erdos142Wave3.lower_7_137
#print axioms Erdos142Wave3.lower_7_138
#print axioms Erdos142Wave3.lower_7_139
#print axioms Erdos142Wave3.lower_7_140
#print axioms Erdos142Wave3.lower_7_141
#print axioms Erdos142Wave3.lower_7_142
#print axioms Erdos142Wave3.lower_7_143
#print axioms Erdos142Wave3.lower_7_144
#print axioms Erdos142Wave3.lower_7_145
#print axioms Erdos142Wave3.lower_7_146
#print axioms Erdos142Wave3.lower_7_147
#print axioms Erdos142Wave3.lower_7_148
#print axioms Erdos142Wave3.lower_7_149
#print axioms Erdos142Wave3.lower_7_150
#print axioms Erdos142Wave3.lower_7_151
#print axioms Erdos142Wave3.lower_7_152
#print axioms Erdos142Wave3.lower_7_153
#print axioms Erdos142Wave3.lower_7_154
#print axioms Erdos142Wave3.lower_7_155
#print axioms Erdos142Wave3.lower_7_156
#print axioms Erdos142Wave3.lower_7_157
#print axioms Erdos142Wave3.lower_7_158
#print axioms Erdos142Wave3.lower_7_159
#print axioms Erdos142Wave3.lower_7_160
#print axioms Erdos142Wave3.lower_7_161
#print axioms Erdos142Wave3.lower_7_162
#print axioms Erdos142Wave3.lower_7_163
#print axioms Erdos142Wave3.lower_7_164
#print axioms Erdos142Wave3.lower_7_165
#print axioms Erdos142Wave3.lower_7_166
#print axioms Erdos142Wave3.lower_7_167
#print axioms Erdos142Wave3.lower_7_168
#print axioms Erdos142Wave3.lower_7_169
#print axioms Erdos142Wave3.lower_7_170
#print axioms Erdos142Wave3.lower_7_171
#print axioms Erdos142Wave3.lower_7_172
#print axioms Erdos142Wave3.lower_7_173
#print axioms Erdos142Wave3.lower_7_174
#print axioms Erdos142Wave3.lower_7_175
#print axioms Erdos142Wave3.lower_7_176
#print axioms Erdos142Wave3.lower_7_177
#print axioms Erdos142Wave3.lower_7_178
#print axioms Erdos142Wave3.lower_7_179
#print axioms Erdos142Wave3.lower_7_180
#print axioms Erdos142Wave3.lower_7_181
#print axioms Erdos142Wave3.lower_7_182
#print axioms Erdos142Wave3.lower_7_183
#print axioms Erdos142Wave3.lower_7_184
#print axioms Erdos142Wave3.lower_7_185
#print axioms Erdos142Wave3.lower_7_186
#print axioms Erdos142Wave3.lower_7_187
#print axioms Erdos142Wave3.lower_7_188
#print axioms Erdos142Wave3.lower_7_189
#print axioms Erdos142Wave3.lower_7_190
#print axioms Erdos142Wave3.lower_7_191
#print axioms Erdos142Wave3.lower_7_192
#print axioms Erdos142Wave3.lower_7_193
#print axioms Erdos142Wave3.lower_7_194
#print axioms Erdos142Wave3.lower_7_195
#print axioms Erdos142Wave3.lower_7_196
#print axioms Erdos142Wave3.lower_7_197
#print axioms Erdos142Wave3.lower_7_198
#print axioms Erdos142Wave3.lower_7_199
#print axioms Erdos142Wave3.lower_7_200
#print axioms Erdos142Wave3.lower_7_201
#print axioms Erdos142Wave3.lower_7_202
#print axioms Erdos142Wave3.lower_7_203
#print axioms Erdos142Wave3.lower_7_204
#print axioms Erdos142Wave3.lower_7_205
#print axioms Erdos142Wave3.lower_7_206
#print axioms Erdos142Wave3.lower_7_207
#print axioms Erdos142Wave3.lower_7_208
#print axioms Erdos142Wave3.lower_7_209
#print axioms Erdos142Wave3.lower_7_210
#print axioms Erdos142Wave3.lower_7_211
#print axioms Erdos142Wave3.lower_7_212
#print axioms Erdos142Wave3.lower_7_213
#print axioms Erdos142Wave3.lower_7_214
#print axioms Erdos142Wave3.lower_7_215
#print axioms Erdos142Wave3.lower_7_216
#print axioms Erdos142Wave3.lower_7_217
#print axioms Erdos142Wave3.lower_7_218
#print axioms Erdos142Wave3.lower_7_219
#print axioms Erdos142Wave3.lower_7_220
#print axioms Erdos142Wave3.lower_7_221
#print axioms Erdos142Wave3.lower_7_222
#print axioms Erdos142Wave3.lower_7_223
#print axioms Erdos142Wave3.lower_7_224
#print axioms Erdos142Wave3.lower_7_225
#print axioms Erdos142Wave3.lower_7_226
#print axioms Erdos142Wave3.lower_7_227
#print axioms Erdos142Wave3.lower_7_228
#print axioms Erdos142Wave3.lower_7_229
#print axioms Erdos142Wave3.lower_7_230
#print axioms Erdos142Wave3.lower_7_231
#print axioms Erdos142Wave3.lower_7_232
#print axioms Erdos142Wave3.lower_7_233
#print axioms Erdos142Wave3.lower_7_234
#print axioms Erdos142Wave3.lower_7_235
#print axioms Erdos142Wave3.lower_7_236
#print axioms Erdos142Wave3.lower_7_237
#print axioms Erdos142Wave3.lower_7_238
#print axioms Erdos142Wave3.lower_7_239
#print axioms Erdos142Wave3.lower_7_240
#print axioms Erdos142Wave3.lower_8_60
#print axioms Erdos142Wave3.lower_8_61
#print axioms Erdos142Wave3.lower_8_62
#print axioms Erdos142Wave3.lower_8_63
#print axioms Erdos142Wave3.lower_8_64
#print axioms Erdos142Wave3.lower_8_65
#print axioms Erdos142Wave3.lower_8_66
#print axioms Erdos142Wave3.lower_8_67
#print axioms Erdos142Wave3.lower_8_68
#print axioms Erdos142Wave3.lower_8_69
#print axioms Erdos142Wave3.lower_8_70
#print axioms Erdos142Wave3.lower_8_71
#print axioms Erdos142Wave3.lower_8_72
#print axioms Erdos142Wave3.lower_8_73
#print axioms Erdos142Wave3.lower_8_74
#print axioms Erdos142Wave3.lower_8_75
#print axioms Erdos142Wave3.lower_8_76
#print axioms Erdos142Wave3.lower_8_77
#print axioms Erdos142Wave3.lower_8_78
#print axioms Erdos142Wave3.lower_8_79
#print axioms Erdos142Wave3.lower_8_80
#print axioms Erdos142Wave3.lower_8_81
#print axioms Erdos142Wave3.lower_8_82
#print axioms Erdos142Wave3.lower_8_83
#print axioms Erdos142Wave3.lower_8_84
#print axioms Erdos142Wave3.lower_8_85
#print axioms Erdos142Wave3.lower_8_86
#print axioms Erdos142Wave3.lower_8_87
#print axioms Erdos142Wave3.lower_8_88
#print axioms Erdos142Wave3.lower_8_89
#print axioms Erdos142Wave3.lower_8_90
#print axioms Erdos142Wave3.lower_8_91
#print axioms Erdos142Wave3.lower_8_92
#print axioms Erdos142Wave3.lower_8_93
#print axioms Erdos142Wave3.lower_8_94
#print axioms Erdos142Wave3.lower_8_95
#print axioms Erdos142Wave3.lower_8_96
#print axioms Erdos142Wave3.lower_8_97
#print axioms Erdos142Wave3.lower_8_98
#print axioms Erdos142Wave3.lower_8_99
#print axioms Erdos142Wave3.lower_8_100
#print axioms Erdos142Wave3.lower_8_101
#print axioms Erdos142Wave3.lower_8_102
#print axioms Erdos142Wave3.lower_8_103
#print axioms Erdos142Wave3.lower_8_104
#print axioms Erdos142Wave3.lower_8_105
#print axioms Erdos142Wave3.lower_8_106
#print axioms Erdos142Wave3.lower_8_107
#print axioms Erdos142Wave3.lower_8_108
#print axioms Erdos142Wave3.lower_8_109
#print axioms Erdos142Wave3.lower_8_110
#print axioms Erdos142Wave3.lower_8_111
#print axioms Erdos142Wave3.lower_8_112
#print axioms Erdos142Wave3.lower_8_113
#print axioms Erdos142Wave3.lower_8_114
#print axioms Erdos142Wave3.lower_8_115
#print axioms Erdos142Wave3.lower_8_116
#print axioms Erdos142Wave3.lower_8_117
#print axioms Erdos142Wave3.lower_8_118
#print axioms Erdos142Wave3.lower_8_119
#print axioms Erdos142Wave3.lower_8_120
#print axioms Erdos142Wave3.lower_8_121
#print axioms Erdos142Wave3.lower_8_122
#print axioms Erdos142Wave3.lower_8_123
#print axioms Erdos142Wave3.lower_8_124
#print axioms Erdos142Wave3.lower_8_125
#print axioms Erdos142Wave3.lower_8_126
#print axioms Erdos142Wave3.lower_8_127
#print axioms Erdos142Wave3.lower_8_128
#print axioms Erdos142Wave3.lower_8_129
#print axioms Erdos142Wave3.lower_8_130
#print axioms Erdos142Wave3.lower_8_131
#print axioms Erdos142Wave3.lower_8_132
#print axioms Erdos142Wave3.lower_8_133
#print axioms Erdos142Wave3.lower_8_134
#print axioms Erdos142Wave3.lower_8_135
#print axioms Erdos142Wave3.lower_8_136
#print axioms Erdos142Wave3.lower_8_137
#print axioms Erdos142Wave3.lower_8_138
#print axioms Erdos142Wave3.lower_8_139
#print axioms Erdos142Wave3.lower_8_140
#print axioms Erdos142Wave3.lower_8_141
#print axioms Erdos142Wave3.lower_8_142
#print axioms Erdos142Wave3.lower_8_143
#print axioms Erdos142Wave3.lower_8_144
#print axioms Erdos142Wave3.lower_8_145
#print axioms Erdos142Wave3.lower_8_146
#print axioms Erdos142Wave3.lower_8_147
#print axioms Erdos142Wave3.lower_8_148
#print axioms Erdos142Wave3.lower_8_149
#print axioms Erdos142Wave3.lower_8_150
#print axioms Erdos142Wave3.lower_8_151
#print axioms Erdos142Wave3.lower_8_152
#print axioms Erdos142Wave3.lower_8_153
#print axioms Erdos142Wave3.lower_8_154
#print axioms Erdos142Wave3.lower_8_155
#print axioms Erdos142Wave3.lower_8_156
#print axioms Erdos142Wave3.lower_8_157
#print axioms Erdos142Wave3.lower_8_158
#print axioms Erdos142Wave3.lower_8_159
#print axioms Erdos142Wave3.lower_8_160
#print axioms Erdos142Wave3.lower_8_161
#print axioms Erdos142Wave3.lower_8_162
#print axioms Erdos142Wave3.lower_8_163
#print axioms Erdos142Wave3.lower_8_164
#print axioms Erdos142Wave3.lower_8_165
#print axioms Erdos142Wave3.lower_8_166
#print axioms Erdos142Wave3.lower_8_167
#print axioms Erdos142Wave3.lower_8_168
#print axioms Erdos142Wave3.lower_8_169
#print axioms Erdos142Wave3.lower_8_170
#print axioms Erdos142Wave3.lower_8_171
#print axioms Erdos142Wave3.lower_8_172
#print axioms Erdos142Wave3.lower_8_173
#print axioms Erdos142Wave3.lower_8_174
#print axioms Erdos142Wave3.lower_8_175
#print axioms Erdos142Wave3.lower_8_176
#print axioms Erdos142Wave3.lower_8_177
#print axioms Erdos142Wave3.lower_8_178
#print axioms Erdos142Wave3.lower_8_179
#print axioms Erdos142Wave3.lower_8_180
#print axioms Erdos142Wave3.lower_8_181
#print axioms Erdos142Wave3.lower_8_182
#print axioms Erdos142Wave3.lower_8_183
#print axioms Erdos142Wave3.lower_8_184
#print axioms Erdos142Wave3.lower_8_185
#print axioms Erdos142Wave3.lower_8_186
#print axioms Erdos142Wave3.lower_8_187
#print axioms Erdos142Wave3.lower_8_188
#print axioms Erdos142Wave3.lower_8_189
#print axioms Erdos142Wave3.lower_8_190
#print axioms Erdos142Wave3.lower_8_191
#print axioms Erdos142Wave3.lower_8_192
#print axioms Erdos142Wave3.lower_8_193
#print axioms Erdos142Wave3.lower_8_194
#print axioms Erdos142Wave3.lower_8_195
#print axioms Erdos142Wave3.lower_8_196
#print axioms Erdos142Wave3.lower_8_197
#print axioms Erdos142Wave3.lower_8_198
#print axioms Erdos142Wave3.lower_8_199
#print axioms Erdos142Wave3.lower_8_200
#print axioms Erdos142Wave3.lower_8_201
#print axioms Erdos142Wave3.lower_8_202
#print axioms Erdos142Wave3.lower_8_203
#print axioms Erdos142Wave3.lower_8_204
#print axioms Erdos142Wave3.lower_8_205
#print axioms Erdos142Wave3.lower_8_206
#print axioms Erdos142Wave3.lower_8_207
#print axioms Erdos142Wave3.lower_8_208
#print axioms Erdos142Wave3.lower_8_209
#print axioms Erdos142Wave3.lower_8_210
#print axioms Erdos142Wave3.lower_8_211
#print axioms Erdos142Wave3.lower_8_212
#print axioms Erdos142Wave3.lower_8_213
#print axioms Erdos142Wave3.lower_8_214
#print axioms Erdos142Wave3.lower_8_215
#print axioms Erdos142Wave3.lower_8_216
#print axioms Erdos142Wave3.lower_8_217
#print axioms Erdos142Wave3.lower_8_218
#print axioms Erdos142Wave3.lower_8_219
#print axioms Erdos142Wave3.lower_8_220
#print axioms Erdos142Wave3.lower_8_221
#print axioms Erdos142Wave3.lower_8_222
#print axioms Erdos142Wave3.lower_8_223
#print axioms Erdos142Wave3.lower_8_224
#print axioms Erdos142Wave3.lower_8_225
#print axioms Erdos142Wave3.lower_8_226
#print axioms Erdos142Wave3.lower_8_227
#print axioms Erdos142Wave3.lower_8_228
#print axioms Erdos142Wave3.lower_8_229
#print axioms Erdos142Wave3.lower_8_230
#print axioms Erdos142Wave3.lower_8_231
#print axioms Erdos142Wave3.lower_8_232
#print axioms Erdos142Wave3.lower_8_233
#print axioms Erdos142Wave3.lower_8_234
#print axioms Erdos142Wave3.lower_8_235
#print axioms Erdos142Wave3.lower_8_236
#print axioms Erdos142Wave3.lower_8_237
#print axioms Erdos142Wave3.lower_8_238
#print axioms Erdos142Wave3.lower_8_239
#print axioms Erdos142Wave3.lower_8_240

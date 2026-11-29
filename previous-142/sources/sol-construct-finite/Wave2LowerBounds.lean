module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

@[expose] public section

namespace Erdos142Wave2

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

theorem lower_4_117 : 49 ≤ Set.IsAPOfLengthFree.maxCard 4 117 := by
  apply bound_of_certificate 4 117 308310084489150445357350830507247418
  all_goals decide +kernel

theorem lower_4_118 : 50 ≤ Set.IsAPOfLengthFree.maxCard 4 118 := by
  apply bound_of_certificate 4 118 616620168978300890714701661014494838
  all_goals decide +kernel

theorem lower_4_119 : 50 ≤ Set.IsAPOfLengthFree.maxCard 4 119 := by
  exact lower_4_118.trans (r_mono 4 118 119 (by decide +kernel))

theorem lower_4_120 : 51 ≤ Set.IsAPOfLengthFree.maxCard 4 120 := by
  apply bound_of_certificate 4 120 2466490817120331354517916455382249838
  all_goals decide +kernel

theorem lower_4_121 : 51 ≤ Set.IsAPOfLengthFree.maxCard 4 121 := by
  exact lower_4_120.trans (r_mono 4 120 121 (by decide +kernel))

theorem lower_4_122 : 51 ≤ Set.IsAPOfLengthFree.maxCard 4 122 := by
  exact lower_4_120.trans (r_mono 4 120 122 (by decide +kernel))

theorem lower_4_123 : 51 ≤ Set.IsAPOfLengthFree.maxCard 4 123 := by
  exact lower_4_120.trans (r_mono 4 120 123 (by decide +kernel))

theorem lower_4_124 : 52 ≤ Set.IsAPOfLengthFree.maxCard 4 124 := by
  apply bound_of_certificate 4 124 39320544356645486460447209405445244782
  all_goals decide +kernel

theorem lower_4_125 : 52 ≤ Set.IsAPOfLengthFree.maxCard 4 125 := by
  exact lower_4_124.trans (r_mono 4 124 125 (by decide +kernel))

theorem lower_4_126 : 52 ≤ Set.IsAPOfLengthFree.maxCard 4 126 := by
  exact lower_4_124.trans (r_mono 4 124 126 (by decide +kernel))

theorem lower_4_127 : 53 ≤ Set.IsAPOfLengthFree.maxCard 4 127 := by
  apply bound_of_certificate 4 127 316032888953380363650574115777807204790
  all_goals decide +kernel

theorem lower_4_128 : 53 ≤ Set.IsAPOfLengthFree.maxCard 4 128 := by
  exact lower_4_127.trans (r_mono 4 127 128 (by decide +kernel))

theorem lower_4_129 : 53 ≤ Set.IsAPOfLengthFree.maxCard 4 129 := by
  exact lower_4_127.trans (r_mono 4 127 129 (by decide +kernel))

theorem lower_4_130 : 54 ≤ Set.IsAPOfLengthFree.maxCard 4 130 := by
  apply bound_of_certificate 4 130 2528263111627043111025809206209225278318
  all_goals decide +kernel

theorem lower_4_131 : 54 ≤ Set.IsAPOfLengthFree.maxCard 4 131 := by
  exact lower_4_130.trans (r_mono 4 130 131 (by decide +kernel))

theorem lower_4_132 : 54 ≤ Set.IsAPOfLengthFree.maxCard 4 132 := by
  exact lower_4_130.trans (r_mono 4 130 132 (by decide +kernel))

theorem lower_4_133 : 55 ≤ Set.IsAPOfLengthFree.maxCard 4 133 := by
  apply bound_of_certificate 4 133 20226104893016344888206473649673802226546
  all_goals decide +kernel

theorem lower_4_134 : 56 ≤ Set.IsAPOfLengthFree.maxCard 4 134 := by
  apply bound_of_certificate 4 134 40452209786032686547273486819430471745974
  all_goals decide +kernel

theorem lower_4_135 : 56 ≤ Set.IsAPOfLengthFree.maxCard 4 135 := by
  exact lower_4_134.trans (r_mono 4 134 135 (by decide +kernel))

theorem lower_4_136 : 56 ≤ Set.IsAPOfLengthFree.maxCard 4 136 := by
  exact lower_4_134.trans (r_mono 4 134 136 (by decide +kernel))

theorem lower_4_137 : 56 ≤ Set.IsAPOfLengthFree.maxCard 4 137 := by
  exact lower_4_134.trans (r_mono 4 134 137 (by decide +kernel))

theorem lower_4_138 : 56 ≤ Set.IsAPOfLengthFree.maxCard 4 138 := by
  exact lower_4_134.trans (r_mono 4 134 138 (by decide +kernel))

theorem lower_4_139 : 57 ≤ Set.IsAPOfLengthFree.maxCard 4 139 := by
  apply bound_of_certificate 4 139 1195459396235118745142640782268481133631962
  all_goals decide +kernel

theorem lower_4_140 : 57 ≤ Set.IsAPOfLengthFree.maxCard 4 140 := by
  exact lower_4_139.trans (r_mono 4 139 140 (by decide +kernel))

theorem lower_4_141 : 57 ≤ Set.IsAPOfLengthFree.maxCard 4 141 := by
  exact lower_4_139.trans (r_mono 4 139 141 (by decide +kernel))

theorem lower_4_142 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 142 := by
  apply bound_of_certificate 4 142 10355786842101459147989950797319106170941806
  all_goals decide +kernel

theorem lower_4_143 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 143 := by
  exact lower_4_142.trans (r_mono 4 142 143 (by decide +kernel))

theorem lower_4_144 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 144 := by
  exact lower_4_142.trans (r_mono 4 142 144 (by decide +kernel))

theorem lower_4_145 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 145 := by
  exact lower_4_142.trans (r_mono 4 142 145 (by decide +kernel))

theorem lower_4_146 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 146 := by
  exact lower_4_142.trans (r_mono 4 142 146 (by decide +kernel))

theorem lower_4_147 : 58 ≤ Set.IsAPOfLengthFree.maxCard 4 147 := by
  exact lower_4_142.trans (r_mono 4 142 147 (by decide +kernel))

theorem lower_4_148 : 59 ≤ Set.IsAPOfLengthFree.maxCard 4 148 := by
  apply bound_of_certificate 4 148 645067108743750654212456032277500896724704150
  all_goals decide +kernel

theorem lower_4_149 : 59 ≤ Set.IsAPOfLengthFree.maxCard 4 149 := by
  exact lower_4_148.trans (r_mono 4 148 149 (by decide +kernel))

theorem lower_4_150 : 59 ≤ Set.IsAPOfLengthFree.maxCard 4 150 := by
  exact lower_4_148.trans (r_mono 4 148 150 (by decide +kernel))

theorem lower_4_152 : 60 ≤ Set.IsAPOfLengthFree.maxCard 4 152 := by
  apply bound_of_certificate 4 152 10604255837706707389285002287912067927946102586
  all_goals decide +kernel

theorem lower_4_153 : 60 ≤ Set.IsAPOfLengthFree.maxCard 4 153 := by
  exact lower_4_152.trans (r_mono 4 152 153 (by decide +kernel))

theorem lower_4_154 : 60 ≤ Set.IsAPOfLengthFree.maxCard 4 154 := by
  exact lower_4_152.trans (r_mono 4 152 154 (by decide +kernel))

theorem lower_4_155 : 61 ≤ Set.IsAPOfLengthFree.maxCard 4 155 := by
  apply bound_of_certificate 4 155 82515273587317529122563384195376379784422001270
  all_goals decide +kernel

theorem lower_4_156 : 61 ≤ Set.IsAPOfLengthFree.maxCard 4 156 := by
  exact lower_4_155.trans (r_mono 4 155 156 (by decide +kernel))

theorem lower_4_157 : 62 ≤ Set.IsAPOfLengthFree.maxCard 4 157 := by
  apply bound_of_certificate 4 157 314898492578471815227325926521176891637574145850
  all_goals decide +kernel

theorem lower_4_158 : 62 ≤ Set.IsAPOfLengthFree.maxCard 4 158 := by
  exact lower_4_157.trans (r_mono 4 157 158 (by decide +kernel))

theorem lower_4_159 : 62 ≤ Set.IsAPOfLengthFree.maxCard 4 159 := by
  exact lower_4_157.trans (r_mono 4 157 159 (by decide +kernel))

theorem lower_4_160 : 63 ≤ Set.IsAPOfLengthFree.maxCard 4 160 := by
  apply bound_of_certificate 4 160 2522042305306882335720382810426344231891346188406
  all_goals decide +kernel

theorem lower_4_161 : 63 ≤ Set.IsAPOfLengthFree.maxCard 4 161 := by
  exact lower_4_160.trans (r_mono 4 160 161 (by decide +kernel))

theorem lower_4_162 : 64 ≤ Set.IsAPOfLengthFree.maxCard 4 162 := by
  apply bound_of_certificate 4 162 10056093338072695825851337972460436686533860407770
  all_goals decide +kernel

theorem lower_4_163 : 64 ≤ Set.IsAPOfLengthFree.maxCard 4 163 := by
  exact lower_4_162.trans (r_mono 4 162 163 (by decide +kernel))

theorem lower_4_164 : 64 ≤ Set.IsAPOfLengthFree.maxCard 4 164 := by
  exact lower_4_162.trans (r_mono 4 162 164 (by decide +kernel))

theorem lower_4_165 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 165 := by
  apply bound_of_certificate 4 165 56824145732661589208369252619381493315523701783002
  all_goals decide +kernel

theorem lower_4_166 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 166 := by
  exact lower_4_165.trans (r_mono 4 165 166 (by decide +kernel))

theorem lower_4_167 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 167 := by
  exact lower_4_165.trans (r_mono 4 165 167 (by decide +kernel))

theorem lower_4_168 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 168 := by
  exact lower_4_165.trans (r_mono 4 165 168 (by decide +kernel))

theorem lower_4_169 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 169 := by
  exact lower_4_165.trans (r_mono 4 165 169 (by decide +kernel))

theorem lower_4_170 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 170 := by
  exact lower_4_165.trans (r_mono 4 165 170 (by decide +kernel))

theorem lower_4_171 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 171 := by
  exact lower_4_165.trans (r_mono 4 165 171 (by decide +kernel))

theorem lower_4_172 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 172 := by
  exact lower_4_165.trans (r_mono 4 165 172 (by decide +kernel))

theorem lower_4_173 : 65 ≤ Set.IsAPOfLengthFree.maxCard 4 173 := by
  exact lower_4_165.trans (r_mono 4 165 173 (by decide +kernel))

theorem lower_4_174 : 66 ≤ Set.IsAPOfLengthFree.maxCard 4 174 := by
  apply bound_of_certificate 4 174 44357788417012293344871846112033418908170484577349070
  all_goals decide +kernel

theorem lower_4_175 : 66 ≤ Set.IsAPOfLengthFree.maxCard 4 175 := by
  exact lower_4_174.trans (r_mono 4 174 175 (by decide +kernel))

theorem lower_4_176 : 66 ≤ Set.IsAPOfLengthFree.maxCard 4 176 := by
  exact lower_4_174.trans (r_mono 4 174 176 (by decide +kernel))

theorem lower_4_177 : 66 ≤ Set.IsAPOfLengthFree.maxCard 4 177 := by
  exact lower_4_174.trans (r_mono 4 174 177 (by decide +kernel))

theorem lower_4_178 : 67 ≤ Set.IsAPOfLengthFree.maxCard 4 178 := by
  apply bound_of_certificate 4 178 642371327500096519142565146167304682405947653165188022
  all_goals decide +kernel

theorem lower_4_179 : 68 ≤ Set.IsAPOfLengthFree.maxCard 4 179 := by
  apply bound_of_certificate 4 179 1284742655000193038285130292334609364811895306330376046
  all_goals decide +kernel

theorem lower_4_180 : 68 ≤ Set.IsAPOfLengthFree.maxCard 4 180 := by
  exact lower_4_179.trans (r_mono 4 179 180 (by decide +kernel))

theorem lower_4_181 : 68 ≤ Set.IsAPOfLengthFree.maxCard 4 181 := by
  exact lower_4_179.trans (r_mono 4 179 181 (by decide +kernel))

theorem lower_4_182 : 69 ≤ Set.IsAPOfLengthFree.maxCard 4 182 := by
  apply bound_of_certificate 4 182 10187238190783236427309867046896024522946935042668209518
  all_goals decide +kernel

theorem lower_4_183 : 69 ≤ Set.IsAPOfLengthFree.maxCard 4 183 := by
  exact lower_4_182.trans (r_mono 4 182 183 (by decide +kernel))

theorem lower_4_184 : 70 ≤ Set.IsAPOfLengthFree.maxCard 4 184 := by
  apply bound_of_certificate 4 184 34707166844637458161043419481300971460846760997605844334
  all_goals decide +kernel

theorem lower_4_185 : 70 ≤ Set.IsAPOfLengthFree.maxCard 4 185 := by
  exact lower_4_184.trans (r_mono 4 184 185 (by decide +kernel))

theorem lower_4_186 : 70 ≤ Set.IsAPOfLengthFree.maxCard 4 186 := by
  exact lower_4_184.trans (r_mono 4 184 186 (by decide +kernel))

theorem lower_4_187 : 70 ≤ Set.IsAPOfLengthFree.maxCard 4 187 := by
  exact lower_4_184.trans (r_mono 4 184 187 (by decide +kernel))

theorem lower_4_188 : 71 ≤ Set.IsAPOfLengthFree.maxCard 4 188 := by
  apply bound_of_certificate 4 188 479225255419526555246500265383149416053142550550109463914
  all_goals decide +kernel

theorem lower_4_189 : 71 ≤ Set.IsAPOfLengthFree.maxCard 4 189 := by
  exact lower_4_188.trans (r_mono 4 188 189 (by decide +kernel))

theorem lower_4_190 : 71 ≤ Set.IsAPOfLengthFree.maxCard 4 190 := by
  exact lower_4_188.trans (r_mono 4 188 190 (by decide +kernel))

theorem lower_4_191 : 71 ≤ Set.IsAPOfLengthFree.maxCard 4 191 := by
  exact lower_4_188.trans (r_mono 4 188 191 (by decide +kernel))

theorem lower_4_192 : 71 ≤ Set.IsAPOfLengthFree.maxCard 4 192 := by
  exact lower_4_188.trans (r_mono 4 188 192 (by decide +kernel))

theorem lower_4_193 : 72 ≤ Set.IsAPOfLengthFree.maxCard 4 193 := by
  apply bound_of_certificate 4 193 23318578947537815532906400259650567675969421993846527137582
  all_goals decide +kernel

theorem lower_4_194 : 72 ≤ Set.IsAPOfLengthFree.maxCard 4 194 := by
  exact lower_4_193.trans (r_mono 4 193 194 (by decide +kernel))

theorem lower_4_195 : 72 ≤ Set.IsAPOfLengthFree.maxCard 4 195 := by
  exact lower_4_193.trans (r_mono 4 193 195 (by decide +kernel))

theorem lower_4_196 : 72 ≤ Set.IsAPOfLengthFree.maxCard 4 196 := by
  exact lower_4_193.trans (r_mono 4 193 196 (by decide +kernel))

theorem lower_4_197 : 72 ≤ Set.IsAPOfLengthFree.maxCard 4 197 := by
  exact lower_4_193.trans (r_mono 4 193 197 (by decide +kernel))

theorem lower_4_198 : 73 ≤ Set.IsAPOfLengthFree.maxCard 4 198 := by
  apply bound_of_certificate 4 198 742308744442541631983980761592418130183441932537358289222106
  all_goals decide +kernel

theorem lower_4_199 : 73 ≤ Set.IsAPOfLengthFree.maxCard 4 199 := by
  exact lower_4_198.trans (r_mono 4 198 199 (by decide +kernel))

theorem lower_4_200 : 73 ≤ Set.IsAPOfLengthFree.maxCard 4 200 := by
  exact lower_4_198.trans (r_mono 4 198 200 (by decide +kernel))

theorem lower_5_127 : 73 ≤ Set.IsAPOfLengthFree.maxCard 5 127 := by
  apply bound_of_certificate 5 127 329300182101217002261283051145957023414
  all_goals decide +kernel

theorem lower_5_134 : 77 ≤ Set.IsAPOfLengthFree.maxCard 5 134 := by
  apply bound_of_certificate 5 134 42150986348663163533765098780633125058910
  all_goals decide +kernel

theorem lower_5_135 : 77 ≤ Set.IsAPOfLengthFree.maxCard 5 135 := by
  exact lower_5_134.trans (r_mono 5 134 135 (by decide +kernel))

theorem lower_5_136 : 78 ≤ Set.IsAPOfLengthFree.maxCard 5 136 := by
  apply bound_of_certificate 5 136 168601048914134217750944738329291122863994
  all_goals decide +kernel

theorem lower_5_158 : 89 ≤ Set.IsAPOfLengthFree.maxCard 5 158 := by
  apply bound_of_certificate 5 158 707088442393079536500414793375720256702133013998
  all_goals decide +kernel

theorem lower_5_159 : 89 ≤ Set.IsAPOfLengthFree.maxCard 5 159 := by
  exact lower_5_158.trans (r_mono 5 158 159 (by decide +kernel))

theorem lower_5_161 : 90 ≤ Set.IsAPOfLengthFree.maxCard 5 161 := by
  apply bound_of_certificate 5 161 5657420466156501194885927024862578968488933330810
  all_goals decide +kernel

theorem lower_5_162 : 91 ≤ Set.IsAPOfLengthFree.maxCard 5 162 := by
  apply bound_of_certificate 5 162 11314840932313002389771854049725157936977866661622
  all_goals decide +kernel

theorem lower_5_163 : 92 ≤ Set.IsAPOfLengthFree.maxCard 5 163 := by
  apply bound_of_certificate 5 163 22629681864626004779543708099450315873955733323246
  all_goals decide +kernel

theorem lower_5_164 : 93 ≤ Set.IsAPOfLengthFree.maxCard 5 164 := by
  apply bound_of_certificate 5 164 45259363729252009559087416198900631747911466646494
  all_goals decide +kernel

theorem lower_5_165 : 93 ≤ Set.IsAPOfLengthFree.maxCard 5 165 := by
  exact lower_5_164.trans (r_mono 5 164 165 (by decide +kernel))

theorem lower_5_166 : 94 ≤ Set.IsAPOfLengthFree.maxCard 5 166 := by
  apply bound_of_certificate 5 166 181037454917008038236349664795602526991645866585978
  all_goals decide +kernel

theorem lower_5_167 : 95 ≤ Set.IsAPOfLengthFree.maxCard 5 167 := by
  apply bound_of_certificate 5 167 362074909834016076472699329591205053983291733171958
  all_goals decide +kernel

theorem lower_5_168 : 96 ≤ Set.IsAPOfLengthFree.maxCard 5 168 := by
  apply bound_of_certificate 5 168 724149819668032152945398659182410107966583466343918
  all_goals decide +kernel

theorem lower_5_169 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 169 := by
  apply bound_of_certificate 5 169 1448299639336064305890797318364820215933166932687838
  all_goals decide +kernel

theorem lower_5_170 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 170 := by
  exact lower_5_169.trans (r_mono 5 169 170 (by decide +kernel))

theorem lower_5_171 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 171 := by
  exact lower_5_169.trans (r_mono 5 169 171 (by decide +kernel))

theorem lower_5_172 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 172 := by
  exact lower_5_169.trans (r_mono 5 169 172 (by decide +kernel))

theorem lower_5_173 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 173 := by
  exact lower_5_169.trans (r_mono 5 169 173 (by decide +kernel))

theorem lower_5_174 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 174 := by
  exact lower_5_169.trans (r_mono 5 169 174 (by decide +kernel))

theorem lower_5_175 : 97 ≤ Set.IsAPOfLengthFree.maxCard 5 175 := by
  exact lower_5_169.trans (r_mono 5 169 175 (by decide +kernel))

theorem lower_5_176 : 98 ≤ Set.IsAPOfLengthFree.maxCard 5 176 := by
  apply bound_of_certificate 5 176 185354391197387543183062683411163391489476813779739258
  all_goals decide +kernel

theorem lower_5_177 : 99 ≤ Set.IsAPOfLengthFree.maxCard 5 177 := by
  apply bound_of_certificate 5 177 370708782394775086366125366822326782978953627559478518
  all_goals decide +kernel

theorem lower_5_178 : 100 ≤ Set.IsAPOfLengthFree.maxCard 5 178 := by
  apply bound_of_certificate 5 178 741417564789550172732250733644653565957907255118957038
  all_goals decide +kernel

theorem lower_5_179 : 101 ≤ Set.IsAPOfLengthFree.maxCard 5 179 := by
  apply bound_of_certificate 5 179 1482835129579100345464501467289307131915814510237914078
  all_goals decide +kernel

theorem lower_5_180 : 101 ≤ Set.IsAPOfLengthFree.maxCard 5 180 := by
  exact lower_5_179.trans (r_mono 5 179 180 (by decide +kernel))

theorem lower_5_181 : 102 ≤ Set.IsAPOfLengthFree.maxCard 5 181 := by
  apply bound_of_certificate 5 181 5931340518316401381858005869157228527663258040951656314
  all_goals decide +kernel

theorem lower_5_182 : 103 ≤ Set.IsAPOfLengthFree.maxCard 5 182 := by
  apply bound_of_certificate 5 182 11862681036632802763716011738314457055326516081903312630
  all_goals decide +kernel

theorem lower_5_183 : 104 ≤ Set.IsAPOfLengthFree.maxCard 5 183 := by
  apply bound_of_certificate 5 183 23712313786258646113724958260086238415853549396295007726
  all_goals decide +kernel

theorem lower_5_184 : 105 ≤ Set.IsAPOfLengthFree.maxCard 5 184 := by
  apply bound_of_certificate 5 184 47424627572517292227449916520172476831707098792590015454
  all_goals decide +kernel

theorem lower_5_185 : 105 ≤ Set.IsAPOfLengthFree.maxCard 5 185 := by
  exact lower_5_184.trans (r_mono 5 184 185 (by decide +kernel))

theorem lower_5_186 : 106 ≤ Set.IsAPOfLengthFree.maxCard 5 186 := by
  apply bound_of_certificate 5 186 170831885709383976516126272866515920043252505125920816622
  all_goals decide +kernel

theorem lower_5_187 : 107 ≤ Set.IsAPOfLengthFree.maxCard 5 187 := by
  apply bound_of_certificate 5 187 341663771418767953032252545733031840086505010251841633246
  all_goals decide +kernel

theorem lower_5_188 : 107 ≤ Set.IsAPOfLengthFree.maxCard 5 188 := by
  exact lower_5_187.trans (r_mono 5 187 188 (by decide +kernel))

theorem lower_5_189 : 108 ≤ Set.IsAPOfLengthFree.maxCard 5 189 := by
  apply bound_of_certificate 5 189 1518652242616454275169130112906140819717448560764780575710
  all_goals decide +kernel

theorem lower_5_190 : 108 ≤ Set.IsAPOfLengthFree.maxCard 5 190 := by
  exact lower_5_189.trans (r_mono 5 189 190 (by decide +kernel))

theorem lower_5_191 : 109 ≤ Set.IsAPOfLengthFree.maxCard 5 191 := by
  apply bound_of_certificate 5 191 6074608970465817100676520451624563278869794243059122302842
  all_goals decide +kernel

theorem lower_5_192 : 110 ≤ Set.IsAPOfLengthFree.maxCard 5 192 := by
  apply bound_of_certificate 5 192 12149217940931634201353040903249126557739588486118244605686
  all_goals decide +kernel

theorem lower_5_193 : 111 ≤ Set.IsAPOfLengthFree.maxCard 5 193 := by
  apply bound_of_certificate 5 193 24298435881863268402706081806498253115479176972236489211374
  all_goals decide +kernel

theorem lower_5_194 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 194 := by
  apply bound_of_certificate 5 194 48596871763726536805412163612996506230958353944472978422750
  all_goals decide +kernel

theorem lower_5_195 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 195 := by
  exact lower_5_194.trans (r_mono 5 194 195 (by decide +kernel))

theorem lower_5_196 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 196 := by
  exact lower_5_194.trans (r_mono 5 194 196 (by decide +kernel))

theorem lower_5_197 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 197 := by
  exact lower_5_194.trans (r_mono 5 194 197 (by decide +kernel))

theorem lower_5_198 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 198 := by
  exact lower_5_194.trans (r_mono 5 194 198 (by decide +kernel))

theorem lower_5_199 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 199 := by
  exact lower_5_194.trans (r_mono 5 194 199 (by decide +kernel))

theorem lower_5_200 : 112 ≤ Set.IsAPOfLengthFree.maxCard 5 200 := by
  exact lower_5_194.trans (r_mono 5 194 200 (by decide +kernel))

theorem lower_6_121 : 82 ≤ Set.IsAPOfLengthFree.maxCard 6 121 := by
  apply bound_of_certificate 6 121 5231138224966700983767874138279966654
  all_goals decide +kernel

theorem lower_6_126 : 86 ≤ Set.IsAPOfLengthFree.maxCard 6 126 := by
  apply bound_of_certificate 6 126 167396894764971770144981184040534996926
  all_goals decide +kernel

theorem lower_6_138 : 92 ≤ Set.IsAPOfLengthFree.maxCard 6 138 := by
  apply bound_of_certificate 6 138 674519231679752483148219539303553252050910
  all_goals decide +kernel

theorem lower_6_139 : 92 ≤ Set.IsAPOfLengthFree.maxCard 6 139 := by
  exact lower_6_138.trans (r_mono 6 138 139 (by decide +kernel))

theorem lower_6_140 : 92 ≤ Set.IsAPOfLengthFree.maxCard 6 140 := by
  exact lower_6_138.trans (r_mono 6 138 140 (by decide +kernel))

theorem lower_6_142 : 93 ≤ Set.IsAPOfLengthFree.maxCard 6 142 := by
  apply bound_of_certificate 6 142 10792307706876039730371512628856851764379114
  all_goals decide +kernel

theorem lower_6_143 : 93 ≤ Set.IsAPOfLengthFree.maxCard 6 143 := by
  exact lower_6_142.trans (r_mono 6 142 143 (by decide +kernel))

theorem lower_6_144 : 93 ≤ Set.IsAPOfLengthFree.maxCard 6 144 := by
  exact lower_6_142.trans (r_mono 6 142 144 (by decide +kernel))

theorem lower_6_145 : 94 ≤ Set.IsAPOfLengthFree.maxCard 6 145 := by
  apply bound_of_certificate 6 145 77692884883207544635992939156354121499376606
  all_goals decide +kernel

theorem lower_6_146 : 95 ≤ Set.IsAPOfLengthFree.maxCard 6 146 := by
  apply bound_of_certificate 6 146 155385769766415089271985878312708242998753214
  all_goals decide +kernel

theorem lower_6_147 : 95 ≤ Set.IsAPOfLengthFree.maxCard 6 147 := by
  exact lower_6_146.trans (r_mono 6 146 147 (by decide +kernel))

theorem lower_6_148 : 95 ≤ Set.IsAPOfLengthFree.maxCard 6 148 := by
  exact lower_6_146.trans (r_mono 6 146 148 (by decide +kernel))

theorem lower_6_152 : 97 ≤ Set.IsAPOfLengthFree.maxCard 6 152 := by
  apply bound_of_certificate 6 152 10681330044146509920013658167392955519048021950
  all_goals decide +kernel

theorem lower_6_153 : 97 ≤ Set.IsAPOfLengthFree.maxCard 6 153 := by
  exact lower_6_152.trans (r_mono 6 152 153 (by decide +kernel))

theorem lower_6_154 : 98 ≤ Set.IsAPOfLengthFree.maxCard 6 154 := by
  apply bound_of_certificate 6 154 44060505814640789747662014671663652787644251630
  all_goals decide +kernel

theorem lower_6_155 : 98 ≤ Set.IsAPOfLengthFree.maxCard 6 155 := by
  exact lower_6_154.trans (r_mono 6 154 155 (by decide +kernel))

theorem lower_6_156 : 98 ≤ Set.IsAPOfLengthFree.maxCard 6 156 := by
  exact lower_6_154.trans (r_mono 6 154 156 (by decide +kernel))

theorem lower_6_157 : 99 ≤ Set.IsAPOfLengthFree.maxCard 6 157 := by
  apply bound_of_certificate 6 157 226748210481003654523122618761199030244635819502
  all_goals decide +kernel

theorem lower_6_158 : 99 ≤ Set.IsAPOfLengthFree.maxCard 6 158 := by
  exact lower_6_157.trans (r_mono 6 157 158 (by decide +kernel))

theorem lower_6_159 : 100 ≤ Set.IsAPOfLengthFree.maxCard 6 159 := by
  apply bound_of_certificate 6 159 1414344990427888335370015433321079445659995053886
  all_goals decide +kernel

theorem lower_6_160 : 100 ≤ Set.IsAPOfLengthFree.maxCard 6 160 := by
  exact lower_6_159.trans (r_mono 6 159 160 (by decide +kernel))

theorem lower_6_161 : 101 ≤ Set.IsAPOfLengthFree.maxCard 6 161 := by
  apply bound_of_certificate 6 161 5751693760473153202286618559137213391661983300574
  all_goals decide +kernel

theorem lower_6_162 : 101 ≤ Set.IsAPOfLengthFree.maxCard 6 162 := by
  exact lower_6_161.trans (r_mono 6 161 162 (by decide +kernel))

theorem lower_6_163 : 102 ≤ Set.IsAPOfLengthFree.maxCard 6 163 := by
  apply bound_of_certificate 6 163 22582848006830631111960033296306377153366740942318
  all_goals decide +kernel

theorem lower_6_164 : 103 ≤ Set.IsAPOfLengthFree.maxCard 6 164 := by
  apply bound_of_certificate 6 164 45165696013661262223920066592612754306733481884638
  all_goals decide +kernel

theorem lower_6_165 : 103 ≤ Set.IsAPOfLengthFree.maxCard 6 165 := by
  exact lower_6_164.trans (r_mono 6 164 165 (by decide +kernel))

theorem lower_6_166 : 103 ≤ Set.IsAPOfLengthFree.maxCard 6 166 := by
  exact lower_6_164.trans (r_mono 6 164 166 (by decide +kernel))

theorem lower_6_167 : 104 ≤ Set.IsAPOfLengthFree.maxCard 6 167 := by
  apply bound_of_certificate 6 167 368109804876721120934466348433677380951943214462910
  all_goals decide +kernel

theorem lower_6_168 : 104 ≤ Set.IsAPOfLengthFree.maxCard 6 168 := by
  exact lower_6_167.trans (r_mono 6 167 168 (by decide +kernel))

theorem lower_6_169 : 104 ≤ Set.IsAPOfLengthFree.maxCard 6 169 := by
  exact lower_6_167.trans (r_mono 6 167 169 (by decide +kernel))

theorem lower_6_170 : 105 ≤ Set.IsAPOfLengthFree.maxCard 6 170 := by
  apply bound_of_certificate 6 170 2939989985158814295821086567457469498347331999702846
  all_goals decide +kernel

theorem lower_6_171 : 105 ≤ Set.IsAPOfLengthFree.maxCard 6 171 := by
  exact lower_6_170.trans (r_mono 6 170 171 (by decide +kernel))

theorem lower_6_172 : 106 ≤ Set.IsAPOfLengthFree.maxCard 6 172 := by
  apply bound_of_certificate 6 172 11589473706676870175663929505877548336961149344333294
  all_goals decide +kernel

theorem lower_6_173 : 106 ≤ Set.IsAPOfLengthFree.maxCard 6 173 := by
  exact lower_6_172.trans (r_mono 6 172 173 (by decide +kernel))

theorem lower_6_174 : 107 ≤ Set.IsAPOfLengthFree.maxCard 6 174 := by
  apply bound_of_certificate 6 174 46341564823029392416123642090663633516548955744861150
  all_goals decide +kernel

theorem lower_6_175 : 107 ≤ Set.IsAPOfLengthFree.maxCard 6 175 := by
  exact lower_6_174.trans (r_mono 6 174 175 (by decide +kernel))

theorem lower_6_176 : 108 ≤ Set.IsAPOfLengthFree.maxCard 6 176 := by
  apply bound_of_certificate 6 176 188450928326012853543794101815831343673662775205028830
  all_goals decide +kernel

theorem lower_6_177 : 108 ≤ Set.IsAPOfLengthFree.maxCard 6 177 := by
  exact lower_6_176.trans (r_mono 6 176 177 (by decide +kernel))

theorem lower_6_178 : 109 ≤ Set.IsAPOfLengthFree.maxCard 6 178 := by
  apply bound_of_certificate 6 178 753888747742884270225600240332019049726939042041027550
  all_goals decide +kernel

theorem lower_6_179 : 109 ≤ Set.IsAPOfLengthFree.maxCard 6 179 := by
  exact lower_6_178.trans (r_mono 6 178 179 (by decide +kernel))

theorem lower_6_180 : 110 ≤ Set.IsAPOfLengthFree.maxCard 6 180 := by
  apply bound_of_certificate 6 180 3015214853216205656700705629053301498778604403280461286
  all_goals decide +kernel

theorem lower_6_181 : 111 ≤ Set.IsAPOfLengthFree.maxCard 6 181 := by
  apply bound_of_certificate 6 181 6031108920070759142823757346008725862360418461941692350
  all_goals decide +kernel

theorem lower_6_182 : 111 ≤ Set.IsAPOfLengthFree.maxCard 6 182 := by
  exact lower_6_181.trans (r_mono 6 181 182 (by decide +kernel))

theorem lower_6_183 : 112 ≤ Set.IsAPOfLengthFree.maxCard 6 183 := by
  apply bound_of_certificate 6 183 24121718825729645253605645032426411990228835226243690294
  all_goals decide +kernel

theorem lower_6_184 : 113 ≤ Set.IsAPOfLengthFree.maxCard 6 184 := by
  apply bound_of_certificate 6 184 48243437651459290507211290064852823980457670452487380590
  all_goals decide +kernel

theorem lower_6_185 : 113 ≤ Set.IsAPOfLengthFree.maxCard 6 185 := by
  exact lower_6_184.trans (r_mono 6 184 185 (by decide +kernel))

theorem lower_6_186 : 114 ≤ Set.IsAPOfLengthFree.maxCard 6 186 := by
  apply bound_of_certificate 6 186 192973750605837162028845160259411295921830681809949522362
  all_goals decide +kernel

theorem lower_6_187 : 114 ≤ Set.IsAPOfLengthFree.maxCard 6 187 := by
  exact lower_6_186.trans (r_mono 6 186 187 (by decide +kernel))

theorem lower_6_188 : 114 ≤ Set.IsAPOfLengthFree.maxCard 6 188 := by
  exact lower_6_186.trans (r_mono 6 186 188 (by decide +kernel))

theorem lower_6_189 : 114 ≤ Set.IsAPOfLengthFree.maxCard 6 189 := by
  exact lower_6_186.trans (r_mono 6 186 189 (by decide +kernel))

theorem lower_6_190 : 115 ≤ Set.IsAPOfLengthFree.maxCard 6 190 := by
  apply bound_of_certificate 6 190 3037306298974589039092878019482220403061085185871273981878
  all_goals decide +kernel

theorem lower_6_191 : 116 ≤ Set.IsAPOfLengthFree.maxCard 6 191 := by
  apply bound_of_certificate 6 191 6074612597949178078185756038964440806122170371742547963758
  all_goals decide +kernel

theorem lower_6_192 : 116 ≤ Set.IsAPOfLengthFree.maxCard 6 192 := by
  exact lower_6_191.trans (r_mono 6 191 192 (by decide +kernel))

theorem lower_6_193 : 117 ≤ Set.IsAPOfLengthFree.maxCard 6 193 := by
  apply bound_of_certificate 6 193 24703422136609829449006110089251741132228274020113155081950
  all_goals decide +kernel

theorem lower_6_194 : 117 ≤ Set.IsAPOfLengthFree.maxCard 6 194 := by
  exact lower_6_193.trans (r_mono 6 193 194 (by decide +kernel))

theorem lower_6_195 : 118 ≤ Set.IsAPOfLengthFree.maxCard 6 195 := by
  apply bound_of_certificate 6 195 98813688546439317796024440357006964528913096080452620327802
  all_goals decide +kernel

theorem lower_6_196 : 118 ≤ Set.IsAPOfLengthFree.maxCard 6 196 := by
  exact lower_6_195.trans (r_mono 6 195 196 (by decide +kernel))

theorem lower_6_197 : 119 ≤ Set.IsAPOfLengthFree.maxCard 6 197 := by
  apply bound_of_certificate 6 197 395210241239932502366961246418671930159002953165082448329678
  all_goals decide +kernel

theorem lower_6_198 : 120 ≤ Set.IsAPOfLengthFree.maxCard 6 198 := by
  apply bound_of_certificate 6 198 790420482479865004733922492837343860318005906330164896659358
  all_goals decide +kernel

theorem lower_6_199 : 121 ≤ Set.IsAPOfLengthFree.maxCard 6 199 := by
  apply bound_of_certificate 6 199 1568868732467086334131440801976066485979427541968588831971262
  all_goals decide +kernel

theorem lower_6_200 : 121 ≤ Set.IsAPOfLengthFree.maxCard 6 200 := by
  exact lower_6_199.trans (r_mono 6 199 200 (by decide +kernel))

end Erdos142Wave2

#print axioms Erdos142Wave2.lower_4_117
#print axioms Erdos142Wave2.lower_4_118
#print axioms Erdos142Wave2.lower_4_119
#print axioms Erdos142Wave2.lower_4_120
#print axioms Erdos142Wave2.lower_4_121
#print axioms Erdos142Wave2.lower_4_122
#print axioms Erdos142Wave2.lower_4_123
#print axioms Erdos142Wave2.lower_4_124
#print axioms Erdos142Wave2.lower_4_125
#print axioms Erdos142Wave2.lower_4_126
#print axioms Erdos142Wave2.lower_4_127
#print axioms Erdos142Wave2.lower_4_128
#print axioms Erdos142Wave2.lower_4_129
#print axioms Erdos142Wave2.lower_4_130
#print axioms Erdos142Wave2.lower_4_131
#print axioms Erdos142Wave2.lower_4_132
#print axioms Erdos142Wave2.lower_4_133
#print axioms Erdos142Wave2.lower_4_134
#print axioms Erdos142Wave2.lower_4_135
#print axioms Erdos142Wave2.lower_4_136
#print axioms Erdos142Wave2.lower_4_137
#print axioms Erdos142Wave2.lower_4_138
#print axioms Erdos142Wave2.lower_4_139
#print axioms Erdos142Wave2.lower_4_140
#print axioms Erdos142Wave2.lower_4_141
#print axioms Erdos142Wave2.lower_4_142
#print axioms Erdos142Wave2.lower_4_143
#print axioms Erdos142Wave2.lower_4_144
#print axioms Erdos142Wave2.lower_4_145
#print axioms Erdos142Wave2.lower_4_146
#print axioms Erdos142Wave2.lower_4_147
#print axioms Erdos142Wave2.lower_4_148
#print axioms Erdos142Wave2.lower_4_149
#print axioms Erdos142Wave2.lower_4_150
#print axioms Erdos142Wave2.lower_4_152
#print axioms Erdos142Wave2.lower_4_153
#print axioms Erdos142Wave2.lower_4_154
#print axioms Erdos142Wave2.lower_4_155
#print axioms Erdos142Wave2.lower_4_156
#print axioms Erdos142Wave2.lower_4_157
#print axioms Erdos142Wave2.lower_4_158
#print axioms Erdos142Wave2.lower_4_159
#print axioms Erdos142Wave2.lower_4_160
#print axioms Erdos142Wave2.lower_4_161
#print axioms Erdos142Wave2.lower_4_162
#print axioms Erdos142Wave2.lower_4_163
#print axioms Erdos142Wave2.lower_4_164
#print axioms Erdos142Wave2.lower_4_165
#print axioms Erdos142Wave2.lower_4_166
#print axioms Erdos142Wave2.lower_4_167
#print axioms Erdos142Wave2.lower_4_168
#print axioms Erdos142Wave2.lower_4_169
#print axioms Erdos142Wave2.lower_4_170
#print axioms Erdos142Wave2.lower_4_171
#print axioms Erdos142Wave2.lower_4_172
#print axioms Erdos142Wave2.lower_4_173
#print axioms Erdos142Wave2.lower_4_174
#print axioms Erdos142Wave2.lower_4_175
#print axioms Erdos142Wave2.lower_4_176
#print axioms Erdos142Wave2.lower_4_177
#print axioms Erdos142Wave2.lower_4_178
#print axioms Erdos142Wave2.lower_4_179
#print axioms Erdos142Wave2.lower_4_180
#print axioms Erdos142Wave2.lower_4_181
#print axioms Erdos142Wave2.lower_4_182
#print axioms Erdos142Wave2.lower_4_183
#print axioms Erdos142Wave2.lower_4_184
#print axioms Erdos142Wave2.lower_4_185
#print axioms Erdos142Wave2.lower_4_186
#print axioms Erdos142Wave2.lower_4_187
#print axioms Erdos142Wave2.lower_4_188
#print axioms Erdos142Wave2.lower_4_189
#print axioms Erdos142Wave2.lower_4_190
#print axioms Erdos142Wave2.lower_4_191
#print axioms Erdos142Wave2.lower_4_192
#print axioms Erdos142Wave2.lower_4_193
#print axioms Erdos142Wave2.lower_4_194
#print axioms Erdos142Wave2.lower_4_195
#print axioms Erdos142Wave2.lower_4_196
#print axioms Erdos142Wave2.lower_4_197
#print axioms Erdos142Wave2.lower_4_198
#print axioms Erdos142Wave2.lower_4_199
#print axioms Erdos142Wave2.lower_4_200
#print axioms Erdos142Wave2.lower_5_127
#print axioms Erdos142Wave2.lower_5_134
#print axioms Erdos142Wave2.lower_5_135
#print axioms Erdos142Wave2.lower_5_136
#print axioms Erdos142Wave2.lower_5_158
#print axioms Erdos142Wave2.lower_5_159
#print axioms Erdos142Wave2.lower_5_161
#print axioms Erdos142Wave2.lower_5_162
#print axioms Erdos142Wave2.lower_5_163
#print axioms Erdos142Wave2.lower_5_164
#print axioms Erdos142Wave2.lower_5_165
#print axioms Erdos142Wave2.lower_5_166
#print axioms Erdos142Wave2.lower_5_167
#print axioms Erdos142Wave2.lower_5_168
#print axioms Erdos142Wave2.lower_5_169
#print axioms Erdos142Wave2.lower_5_170
#print axioms Erdos142Wave2.lower_5_171
#print axioms Erdos142Wave2.lower_5_172
#print axioms Erdos142Wave2.lower_5_173
#print axioms Erdos142Wave2.lower_5_174
#print axioms Erdos142Wave2.lower_5_175
#print axioms Erdos142Wave2.lower_5_176
#print axioms Erdos142Wave2.lower_5_177
#print axioms Erdos142Wave2.lower_5_178
#print axioms Erdos142Wave2.lower_5_179
#print axioms Erdos142Wave2.lower_5_180
#print axioms Erdos142Wave2.lower_5_181
#print axioms Erdos142Wave2.lower_5_182
#print axioms Erdos142Wave2.lower_5_183
#print axioms Erdos142Wave2.lower_5_184
#print axioms Erdos142Wave2.lower_5_185
#print axioms Erdos142Wave2.lower_5_186
#print axioms Erdos142Wave2.lower_5_187
#print axioms Erdos142Wave2.lower_5_188
#print axioms Erdos142Wave2.lower_5_189
#print axioms Erdos142Wave2.lower_5_190
#print axioms Erdos142Wave2.lower_5_191
#print axioms Erdos142Wave2.lower_5_192
#print axioms Erdos142Wave2.lower_5_193
#print axioms Erdos142Wave2.lower_5_194
#print axioms Erdos142Wave2.lower_5_195
#print axioms Erdos142Wave2.lower_5_196
#print axioms Erdos142Wave2.lower_5_197
#print axioms Erdos142Wave2.lower_5_198
#print axioms Erdos142Wave2.lower_5_199
#print axioms Erdos142Wave2.lower_5_200
#print axioms Erdos142Wave2.lower_6_121
#print axioms Erdos142Wave2.lower_6_126
#print axioms Erdos142Wave2.lower_6_138
#print axioms Erdos142Wave2.lower_6_139
#print axioms Erdos142Wave2.lower_6_140
#print axioms Erdos142Wave2.lower_6_142
#print axioms Erdos142Wave2.lower_6_143
#print axioms Erdos142Wave2.lower_6_144
#print axioms Erdos142Wave2.lower_6_145
#print axioms Erdos142Wave2.lower_6_146
#print axioms Erdos142Wave2.lower_6_147
#print axioms Erdos142Wave2.lower_6_148
#print axioms Erdos142Wave2.lower_6_152
#print axioms Erdos142Wave2.lower_6_153
#print axioms Erdos142Wave2.lower_6_154
#print axioms Erdos142Wave2.lower_6_155
#print axioms Erdos142Wave2.lower_6_156
#print axioms Erdos142Wave2.lower_6_157
#print axioms Erdos142Wave2.lower_6_158
#print axioms Erdos142Wave2.lower_6_159
#print axioms Erdos142Wave2.lower_6_160
#print axioms Erdos142Wave2.lower_6_161
#print axioms Erdos142Wave2.lower_6_162
#print axioms Erdos142Wave2.lower_6_163
#print axioms Erdos142Wave2.lower_6_164
#print axioms Erdos142Wave2.lower_6_165
#print axioms Erdos142Wave2.lower_6_166
#print axioms Erdos142Wave2.lower_6_167
#print axioms Erdos142Wave2.lower_6_168
#print axioms Erdos142Wave2.lower_6_169
#print axioms Erdos142Wave2.lower_6_170
#print axioms Erdos142Wave2.lower_6_171
#print axioms Erdos142Wave2.lower_6_172
#print axioms Erdos142Wave2.lower_6_173
#print axioms Erdos142Wave2.lower_6_174
#print axioms Erdos142Wave2.lower_6_175
#print axioms Erdos142Wave2.lower_6_176
#print axioms Erdos142Wave2.lower_6_177
#print axioms Erdos142Wave2.lower_6_178
#print axioms Erdos142Wave2.lower_6_179
#print axioms Erdos142Wave2.lower_6_180
#print axioms Erdos142Wave2.lower_6_181
#print axioms Erdos142Wave2.lower_6_182
#print axioms Erdos142Wave2.lower_6_183
#print axioms Erdos142Wave2.lower_6_184
#print axioms Erdos142Wave2.lower_6_185
#print axioms Erdos142Wave2.lower_6_186
#print axioms Erdos142Wave2.lower_6_187
#print axioms Erdos142Wave2.lower_6_188
#print axioms Erdos142Wave2.lower_6_189
#print axioms Erdos142Wave2.lower_6_190
#print axioms Erdos142Wave2.lower_6_191
#print axioms Erdos142Wave2.lower_6_192
#print axioms Erdos142Wave2.lower_6_193
#print axioms Erdos142Wave2.lower_6_194
#print axioms Erdos142Wave2.lower_6_195
#print axioms Erdos142Wave2.lower_6_196
#print axioms Erdos142Wave2.lower_6_197
#print axioms Erdos142Wave2.lower_6_198
#print axioms Erdos142Wave2.lower_6_199
#print axioms Erdos142Wave2.lower_6_200

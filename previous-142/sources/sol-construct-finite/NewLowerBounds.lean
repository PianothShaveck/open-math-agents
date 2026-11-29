import FormalConjectures.ErdosProblems.«142»

/-! Kernel-checked finite lower bounds for Erdős Problem 142. Bit x records
membership of x. The certificate argument follows the existing FiniteBounds.lean. -/

namespace Erdos142NewFinite

open Finset

def points (N mask : ℕ) : Finset ℕ :=
  (Icc 1 N).filter fun x => mask.testBit x

def valid (k N mask : ℕ) : Prop :=
  ∀ a : Fin (N + 1), ∀ d : Fin (N / (k - 1) + 1), 0 < (d : ℕ) →
    ¬ ∀ i : Fin k, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true

instance (k N mask : ℕ) : Decidable (valid k N mask) :=
  inferInstanceAs (Decidable (∀ a : Fin (N + 1), ∀ d : Fin (N / (k - 1) + 1),
    0 < (d : ℕ) → ¬ ∀ i : Fin k,
    mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true))

theorem free_of_certificate (k N mask : ℕ) (hk : 1 < k)
    (check : valid k N mask) : ((points N mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree k := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (i : Fin k) : a + (i : ℕ) * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨i, by exact_mod_cast i.isLt, by simp⟩
  let iLast : Fin k := ⟨k - 1, by omega⟩
  have last := (mem_Icc.mp (inRange (mem iLast))).2
  change a + (k - 1) * d ≤ N at last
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
  exact False.elim <| (check ⟨a, by omega⟩ ⟨d, by omega⟩ (Nat.pos_of_ne_zero pos))
    (fun i => (mem_filter.mp (mem i)).2)

theorem bound_of_certificate (k N mask m : ℕ) (hk : 1 < k)
    (size : (points N mask).card = m) (check : valid k N mask) :
    m ≤ Erdos142.r k N := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  have free := free_of_certificate k N mask hk check
  rw [← size]
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · exact ⟨S, inRange, free, rfl⟩

theorem r_mono (k N M : ℕ) (h : N ≤ M) : Erdos142.r k N ≤ Erdos142.r k M := by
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

theorem control_positive : 4 ≤ Erdos142.r 5 5 := by
  apply bound_of_certificate 5 5 30
  all_goals decide +kernel

theorem control_negative : ¬ valid 5 5 62 := by decide +kernel

theorem lower_5_118 : 69 ≤ Erdos142.r 5 118 := by
  apply bound_of_certificate 5 118 632781369084264153640320061850790878
  all_goals decide +kernel

theorem lower_5_119 : 69 ≤ Erdos142.r 5 119 := by
  exact lower_5_118.trans (r_mono 5 118 119 (by decide))

theorem lower_5_120 : 70 ≤ Erdos142.r 5 120 := by
  apply bound_of_certificate 5 120 2530501633786170152883725610018438010
  all_goals decide +kernel

theorem lower_5_121 : 70 ≤ Erdos142.r 5 121 := by
  exact lower_5_120.trans (r_mono 5 120 121 (by decide))

theorem lower_5_122 : 70 ≤ Erdos142.r 5 122 := by
  exact lower_5_120.trans (r_mono 5 120 122 (by decide))

theorem lower_5_123 : 71 ≤ Erdos142.r 5 123 := by
  apply bound_of_certificate 5 123 20521883302568063626580504546022768110
  all_goals decide +kernel

theorem lower_5_124 : 72 ≤ Erdos142.r 5 124 := by
  apply bound_of_certificate 5 124 41124247283273068408371085092387257310
  all_goals decide +kernel

theorem lower_5_125 : 72 ≤ Erdos142.r 5 125 := by
  exact lower_5_124.trans (r_mono 5 124 125 (by decide))

theorem lower_5_126 : 72 ≤ Erdos142.r 5 126 := by
  exact lower_5_124.trans (r_mono 5 124 126 (by decide))

theorem lower_5_127 : 72 ≤ Erdos142.r 5 127 := by
  exact lower_5_124.trans (r_mono 5 124 127 (by decide))

theorem lower_5_128 : 73 ≤ Erdos142.r 5 128 := by
  apply bound_of_certificate 5 128 550911576521986417641192513723590751726
  all_goals decide +kernel

theorem lower_5_129 : 73 ≤ Erdos142.r 5 129 := by
  exact lower_5_128.trans (r_mono 5 128 129 (by decide))

theorem lower_5_130 : 73 ≤ Erdos142.r 5 130 := by
  exact lower_5_128.trans (r_mono 5 128 130 (by decide))

theorem lower_5_131 : 74 ≤ Erdos142.r 5 131 := by
  apply bound_of_certificate 5 131 3273167915741064706818647656101059214830
  all_goals decide +kernel

theorem lower_5_132 : 75 ≤ Erdos142.r 5 132 := by
  apply bound_of_certificate 5 132 9443478635629709288117386663551658195870
  all_goals decide +kernel

theorem lower_5_133 : 76 ≤ Erdos142.r 5 133 := by
  apply bound_of_certificate 5 133 20226799217496593235606657977118210751390
  all_goals decide +kernel

theorem lower_5_134 : 76 ≤ Erdos142.r 5 134 := by
  exact lower_5_133.trans (r_mono 5 133 134 (by decide))

theorem lower_5_135 : 76 ≤ Erdos142.r 5 135 := by
  exact lower_5_133.trans (r_mono 5 133 135 (by decide))

theorem lower_5_136 : 77 ≤ Erdos142.r 5 136 := by
  apply bound_of_certificate 5 136 168519276159108906056592028769545298505594
  all_goals decide +kernel

theorem lower_5_137 : 78 ≤ Erdos142.r 5 137 := by
  apply bound_of_certificate 5 137 336953564886979003531846284161738042236662
  all_goals decide +kernel

theorem lower_5_138 : 79 ≤ Erdos142.r 5 138 := by
  apply bound_of_certificate 5 138 673822142342719198482354794946123529698798
  all_goals decide +kernel

theorem lower_5_139 : 80 ≤ Erdos142.r 5 139 := by
  apply bound_of_certificate 5 139 1347559297254199588383371816514894504623070
  all_goals decide +kernel

theorem lower_5_140 : 80 ≤ Erdos142.r 5 140 := by
  exact lower_5_139.trans (r_mono 5 139 140 (by decide))

theorem lower_5_141 : 81 ≤ Erdos142.r 5 141 := by
  apply bound_of_certificate 5 141 5392874457841113763566483629343174563852154
  all_goals decide +kernel

theorem lower_5_142 : 82 ≤ Erdos142.r 5 142 := by
  apply bound_of_certificate 5 142 10788386184506542937165963621969945673064182
  all_goals decide +kernel

theorem lower_5_143 : 83 ≤ Erdos142.r 5 143 := by
  apply bound_of_certificate 5 143 21579409637837401284364923607223487891488238
  all_goals decide +kernel

theorem lower_5_144 : 84 ≤ Erdos142.r 5 144 := by
  apply bound_of_certificate 5 144 43161456544499117978762843577730572328336350
  all_goals decide +kernel

theorem lower_5_145 : 84 ≤ Erdos142.r 5 145 := by
  exact lower_5_144.trans (r_mono 5 144 145 (by decide))

theorem lower_5_146 : 84 ≤ Erdos142.r 5 146 := by
  exact lower_5_144.trans (r_mono 5 144 146 (by decide))

theorem lower_5_147 : 84 ≤ Erdos142.r 5 147 := by
  exact lower_5_144.trans (r_mono 5 144 147 (by decide))

theorem lower_5_148 : 84 ≤ Erdos142.r 5 148 := by
  exact lower_5_144.trans (r_mono 5 144 148 (by decide))

theorem lower_5_149 : 85 ≤ Erdos142.r 5 149 := by
  apply bound_of_certificate 5 149 1381206167877392874537922298804286606606826462
  all_goals decide +kernel

theorem lower_5_150 : 85 ≤ Erdos142.r 5 150 := by
  exact lower_5_149.trans (r_mono 5 149 150 (by decide))

theorem lower_5_151 : 85 ≤ Erdos142.r 5 151 := by
  exact lower_5_149.trans (r_mono 5 149 151 (by decide))

theorem lower_5_152 : 86 ≤ Erdos142.r 5 152 := by
  apply bound_of_certificate 5 152 10782048315080955526621544079955417962641088246
  all_goals decide +kernel

theorem lower_5_153 : 87 ≤ Erdos142.r 5 153 := by
  apply bound_of_certificate 5 153 21474896289295068867656810028991140196364303854
  all_goals decide +kernel

theorem lower_5_154 : 88 ≤ Erdos142.r 5 154 := by
  apply bound_of_certificate 5 154 42860592237723295549727341927062584663810735070
  all_goals decide +kernel

theorem lower_5_155 : 88 ≤ Erdos142.r 5 155 := by
  exact lower_5_154.trans (r_mono 5 154 155 (by decide))

theorem lower_5_156 : 88 ≤ Erdos142.r 5 156 := by
  exact lower_5_154.trans (r_mono 5 154 156 (by decide))

theorem lower_5_157 : 88 ≤ Erdos142.r 5 157 := by
  exact lower_5_154.trans (r_mono 5 154 157 (by decide))

theorem lower_5_158 : 88 ≤ Erdos142.r 5 158 := by
  exact lower_5_154.trans (r_mono 5 154 158 (by decide))

theorem lower_5_159 : 88 ≤ Erdos142.r 5 159 := by
  exact lower_5_154.trans (r_mono 5 154 159 (by decide))

theorem lower_5_160 : 89 ≤ Erdos142.r 5 160 := by
  apply bound_of_certificate 5 160 2417800752879172889698156541124561578640215473118
  all_goals decide +kernel

theorem lower_4_119 : 47 ≤ Erdos142.r 4 119 := by
  apply bound_of_certificate 4 119 1132350501048733567978848593938493018
  all_goals decide +kernel

theorem lower_4_120 : 48 ≤ Erdos142.r 4 120 := by
  apply bound_of_certificate 4 120 1924041762150360455804752799482709454
  all_goals decide +kernel

theorem lower_4_121 : 48 ≤ Erdos142.r 4 121 := by
  exact lower_4_120.trans (r_mono 4 120 121 (by decide))

theorem lower_4_122 : 49 ≤ Erdos142.r 4 122 := by
  apply bound_of_certificate 4 122 9817783179409959508715183100758802894
  all_goals decide +kernel

theorem lower_4_123 : 49 ≤ Erdos142.r 4 123 := by
  exact lower_4_122.trans (r_mono 4 122 123 (by decide))

theorem lower_4_124 : 49 ≤ Erdos142.r 4 124 := by
  exact lower_4_122.trans (r_mono 4 122 124 (by decide))

theorem lower_4_125 : 49 ≤ Erdos142.r 4 125 := by
  exact lower_4_122.trans (r_mono 4 122 125 (by decide))

theorem lower_4_126 : 50 ≤ Erdos142.r 4 126 := by
  apply bound_of_certificate 4 126 94888374909644575374558834958700855758
  all_goals decide +kernel

theorem lower_4_127 : 50 ≤ Erdos142.r 4 127 := by
  exact lower_4_126.trans (r_mono 4 126 127 (by decide))

theorem lower_4_128 : 51 ≤ Erdos142.r 4 128 := by
  apply bound_of_certificate 4 128 627998038189112908412887909509011435982
  all_goals decide +kernel

theorem lower_4_129 : 51 ≤ Erdos142.r 4 129 := by
  exact lower_4_128.trans (r_mono 4 128 129 (by decide))

theorem lower_4_130 : 51 ≤ Erdos142.r 4 130 := by
  exact lower_4_128.trans (r_mono 4 128 130 (by decide))

theorem lower_4_131 : 52 ≤ Erdos142.r 4 131 := by
  apply bound_of_certificate 4 131 3350256973556620616119884768963157127630
  all_goals decide +kernel

theorem lower_4_132 : 53 ≤ Erdos142.r 4 132 := by
  apply bound_of_certificate 4 132 8794774844291636031533878487871448510926
  all_goals decide +kernel

theorem lower_4_133 : 53 ≤ Erdos142.r 4 133 := by
  exact lower_4_132.trans (r_mono 4 132 133 (by decide))

theorem lower_4_134 : 53 ≤ Erdos142.r 4 134 := by
  exact lower_4_132.trans (r_mono 4 132 134 (by decide))

theorem lower_4_135 : 53 ≤ Erdos142.r 4 135 := by
  exact lower_4_132.trans (r_mono 4 132 135 (by decide))

theorem lower_4_136 : 53 ≤ Erdos142.r 4 136 := by
  exact lower_4_132.trans (r_mono 4 132 136 (by decide))

theorem lower_4_137 : 53 ≤ Erdos142.r 4 137 := by
  exact lower_4_132.trans (r_mono 4 132 137 (by decide))

theorem lower_4_138 : 54 ≤ Erdos142.r 4 138 := by
  apply bound_of_certificate 4 138 629353426773355625749820367459316448457166
  all_goals decide +kernel

theorem lower_4_139 : 54 ≤ Erdos142.r 4 139 := by
  exact lower_4_138.trans (r_mono 4 138 139 (by decide))

theorem lower_4_140 : 54 ≤ Erdos142.r 4 140 := by
  exact lower_4_138.trans (r_mono 4 138 140 (by decide))

theorem lower_4_141 : 55 ≤ Erdos142.r 4 141 := by
  apply bound_of_certificate 4 141 3416949235035534190548289592279984527995342
  all_goals decide +kernel

theorem lower_4_142 : 55 ≤ Erdos142.r 4 142 := by
  exact lower_4_141.trans (r_mono 4 141 142 (by decide))

theorem lower_4_143 : 56 ≤ Erdos142.r 4 143 := by
  apply bound_of_certificate 4 143 14557113363293217607412247490389939608187342
  all_goals decide +kernel

theorem lower_4_144 : 57 ≤ Erdos142.r 4 144 := by
  apply bound_of_certificate 4 144 36857858561823523836298203853593106291192270
  all_goals decide +kernel

theorem lower_4_145 : 57 ≤ Erdos142.r 4 145 := by
  exact lower_4_144.trans (r_mono 4 144 145 (by decide))

theorem lower_4_146 : 57 ≤ Erdos142.r 4 146 := by
  exact lower_4_144.trans (r_mono 4 144 146 (by decide))

theorem lower_4_147 : 57 ≤ Erdos142.r 4 147 := by
  exact lower_4_144.trans (r_mono 4 144 147 (by decide))

theorem lower_4_148 : 57 ≤ Erdos142.r 4 148 := by
  exact lower_4_144.trans (r_mono 4 144 148 (by decide))

theorem lower_4_149 : 58 ≤ Erdos142.r 4 149 := by
  apply bound_of_certificate 4 149 1099551028619726376422077134336578146035770262
  all_goals decide +kernel

theorem lower_4_150 : 58 ≤ Erdos142.r 4 150 := by
  exact lower_4_149.trans (r_mono 4 149 150 (by decide))

theorem lower_4_151 : 59 ≤ Erdos142.r 4 151 := by
  apply bound_of_certificate 4 151 3954046414031646138538649073235568418549572502
  all_goals decide +kernel

theorem lower_4_152 : 59 ≤ Erdos142.r 4 152 := by
  exact lower_4_151.trans (r_mono 4 151 152 (by decide))

theorem lower_4_153 : 59 ≤ Erdos142.r 4 153 := by
  exact lower_4_151.trans (r_mono 4 151 153 (by decide))

theorem lower_4_154 : 59 ≤ Erdos142.r 4 154 := by
  exact lower_4_151.trans (r_mono 4 151 154 (by decide))

theorem lower_4_155 : 59 ≤ Erdos142.r 4 155 := by
  exact lower_4_151.trans (r_mono 4 151 155 (by decide))

theorem lower_4_156 : 60 ≤ Erdos142.r 4 156 := by
  apply bound_of_certificate 4 156 106715880288860757574735238873022756970675067798
  all_goals decide +kernel

theorem lower_4_157 : 60 ≤ Erdos142.r 4 157 := by
  exact lower_4_156.trans (r_mono 4 156 157 (by decide))

theorem lower_4_158 : 60 ≤ Erdos142.r 4 158 := by
  exact lower_4_156.trans (r_mono 4 156 158 (by decide))

theorem lower_4_159 : 60 ≤ Erdos142.r 4 159 := by
  exact lower_4_156.trans (r_mono 4 156 159 (by decide))

theorem lower_4_160 : 60 ≤ Erdos142.r 4 160 := by
  exact lower_4_156.trans (r_mono 4 156 160 (by decide))

theorem lower_6_119 : 80 ≤ Erdos142.r 6 119 := by
  apply bound_of_certificate 6 119 1286349405945184712690448181789686750
  all_goals decide +kernel

theorem lower_6_120 : 81 ≤ Erdos142.r 6 120 := by
  apply bound_of_certificate 6 120 2615577401730100585594255242070031326
  all_goals decide +kernel

theorem lower_6_121 : 81 ≤ Erdos142.r 6 121 := by
  exact lower_6_120.trans (r_mono 6 120 121 (by decide))

theorem lower_6_122 : 82 ≤ Erdos142.r 6 122 := by
  apply bound_of_certificate 6 122 7889535270781865396524336806893647806
  all_goals decide +kernel

theorem lower_6_123 : 83 ≤ Erdos142.r 6 123 := by
  apply bound_of_certificate 6 123 18523359237061192379754793289136404414
  all_goals decide +kernel

theorem lower_6_124 : 84 ≤ Erdos142.r 6 124 := by
  apply bound_of_certificate 6 124 39791007169619846346215706253621917630
  all_goals decide +kernel

theorem lower_6_125 : 85 ≤ Erdos142.r 6 125 := by
  apply bound_of_certificate 6 125 82326303034737154279137532182592944062
  all_goals decide +kernel

theorem lower_6_126 : 85 ≤ Erdos142.r 6 126 := by
  exact lower_6_125.trans (r_mono 6 125 126 (by decide))

theorem lower_6_127 : 86 ≤ Erdos142.r 6 127 := by
  apply bound_of_certificate 6 127 334793907421452874956064670984964009790
  all_goals decide +kernel

theorem lower_6_128 : 87 ≤ Erdos142.r 6 128 := by
  apply bound_of_certificate 6 128 592749853416144849474199443330245261246
  all_goals decide +kernel

theorem lower_6_129 : 88 ≤ Erdos142.r 6 129 := by
  apply bound_of_certificate 6 129 1273314587258021776400948658193781684158
  all_goals decide +kernel

theorem lower_6_130 : 89 ≤ Erdos142.r 6 130 := by
  apply bound_of_certificate 6 130 2634444054941775630254447087920854529982
  all_goals decide +kernel

theorem lower_6_131 : 90 ≤ Erdos142.r 6 131 := by
  apply bound_of_certificate 6 131 5356702990309283337961443947375000221630
  all_goals decide +kernel

theorem lower_6_132 : 90 ≤ Erdos142.r 6 132 := by
  exact lower_6_131.trans (r_mono 6 131 132 (by decide))

theorem lower_6_133 : 90 ≤ Erdos142.r 6 133 := by
  exact lower_6_131.trans (r_mono 6 131 133 (by decide))

theorem lower_6_134 : 90 ≤ Erdos142.r 6 134 := by
  exact lower_6_131.trans (r_mono 6 131 134 (by decide))

theorem lower_6_135 : 90 ≤ Erdos142.r 6 135 := by
  exact lower_6_131.trans (r_mono 6 131 135 (by decide))

theorem lower_6_136 : 91 ≤ Erdos142.r 6 136 := by
  apply bound_of_certificate 6 136 92468988922069529984585343449907662354366
  all_goals decide +kernel

theorem lower_6_137 : 91 ≤ Erdos142.r 6 137 := by
  exact lower_6_136.trans (r_mono 6 136 137 (by decide))

theorem lower_6_138 : 91 ≤ Erdos142.r 6 138 := by
  exact lower_6_136.trans (r_mono 6 136 138 (by decide))

theorem lower_6_139 : 91 ≤ Erdos142.r 6 139 := by
  exact lower_6_136.trans (r_mono 6 136 139 (by decide))

theorem lower_6_140 : 91 ≤ Erdos142.r 6 140 := by
  exact lower_6_136.trans (r_mono 6 136 140 (by decide))

theorem lower_6_141 : 92 ≤ Erdos142.r 6 141 := by
  apply bound_of_certificate 6 141 5485263862076706138072518584097601717467218
  all_goals decide +kernel

theorem lower_6_142 : 92 ≤ Erdos142.r 6 142 := by
  exact lower_6_141.trans (r_mono 6 141 142 (by decide))

theorem lower_6_143 : 92 ≤ Erdos142.r 6 143 := by
  exact lower_6_141.trans (r_mono 6 141 143 (by decide))

theorem lower_6_144 : 92 ≤ Erdos142.r 6 144 := by
  exact lower_6_141.trans (r_mono 6 141 144 (by decide))

theorem lower_6_145 : 92 ≤ Erdos142.r 6 145 := by
  exact lower_6_141.trans (r_mono 6 141 145 (by decide))

theorem lower_6_146 : 93 ≤ Erdos142.r 6 146 := by
  apply bound_of_certificate 6 146 94688244656199198704215391674691047741388882
  all_goals decide +kernel

theorem lower_6_147 : 93 ≤ Erdos142.r 6 147 := by
  exact lower_6_146.trans (r_mono 6 146 147 (by decide))

theorem lower_6_148 : 94 ≤ Erdos142.r 6 148 := by
  apply bound_of_certificate 6 148 528763308676602501569905693872317046858905534
  all_goals decide +kernel

theorem lower_6_149 : 95 ≤ Erdos142.r 6 149 := by
  apply bound_of_certificate 6 149 1242387154364970345682491674785073688670566334
  all_goals decide +kernel

theorem lower_6_150 : 95 ≤ Erdos142.r 6 150 := by
  exact lower_6_149.trans (r_mono 6 149 150 (by decide))

theorem lower_6_151 : 96 ≤ Erdos142.r 6 151 := by
  apply bound_of_certificate 6 151 5616910194766547085386258292240120534170295258
  all_goals decide +kernel

theorem lower_6_152 : 96 ≤ Erdos142.r 6 152 := by
  exact lower_6_151.trans (r_mono 6 151 152 (by decide))

theorem lower_6_153 : 96 ≤ Erdos142.r 6 153 := by
  exact lower_6_151.trans (r_mono 6 151 153 (by decide))

theorem lower_6_154 : 96 ≤ Erdos142.r 6 154 := by
  exact lower_6_151.trans (r_mono 6 151 154 (by decide))

theorem lower_6_155 : 96 ≤ Erdos142.r 6 155 := by
  exact lower_6_151.trans (r_mono 6 151 155 (by decide))

theorem lower_6_156 : 97 ≤ Erdos142.r 6 156 := by
  apply bound_of_certificate 6 156 179741126232529506712553829186027580009650813762
  all_goals decide +kernel

theorem lower_6_157 : 98 ≤ Erdos142.r 6 157 := by
  apply bound_of_certificate 6 157 353661222119867722347559343293081020051311810294
  all_goals decide +kernel

theorem lower_6_158 : 98 ≤ Erdos142.r 6 158 := by
  exact lower_6_157.trans (r_mono 6 157 158 (by decide))

theorem lower_6_159 : 99 ≤ Erdos142.r 6 159 := by
  apply bound_of_certificate 6 159 1414644888479470889390237373172324080205247241178
  all_goals decide +kernel

theorem lower_6_160 : 99 ≤ Erdos142.r 6 160 := by
  exact lower_6_159.trans (r_mono 6 159 160 (by decide))

end Erdos142NewFinite

#print axioms Erdos142NewFinite.control_positive
#print axioms Erdos142NewFinite.control_negative
#print axioms Erdos142NewFinite.lower_5_118
#print axioms Erdos142NewFinite.lower_5_119
#print axioms Erdos142NewFinite.lower_5_120
#print axioms Erdos142NewFinite.lower_5_121
#print axioms Erdos142NewFinite.lower_5_122
#print axioms Erdos142NewFinite.lower_5_123
#print axioms Erdos142NewFinite.lower_5_124
#print axioms Erdos142NewFinite.lower_5_125
#print axioms Erdos142NewFinite.lower_5_126
#print axioms Erdos142NewFinite.lower_5_127
#print axioms Erdos142NewFinite.lower_5_128
#print axioms Erdos142NewFinite.lower_5_129
#print axioms Erdos142NewFinite.lower_5_130
#print axioms Erdos142NewFinite.lower_5_131
#print axioms Erdos142NewFinite.lower_5_132
#print axioms Erdos142NewFinite.lower_5_133
#print axioms Erdos142NewFinite.lower_5_134
#print axioms Erdos142NewFinite.lower_5_135
#print axioms Erdos142NewFinite.lower_5_136
#print axioms Erdos142NewFinite.lower_5_137
#print axioms Erdos142NewFinite.lower_5_138
#print axioms Erdos142NewFinite.lower_5_139
#print axioms Erdos142NewFinite.lower_5_140
#print axioms Erdos142NewFinite.lower_5_141
#print axioms Erdos142NewFinite.lower_5_142
#print axioms Erdos142NewFinite.lower_5_143
#print axioms Erdos142NewFinite.lower_5_144
#print axioms Erdos142NewFinite.lower_5_145
#print axioms Erdos142NewFinite.lower_5_146
#print axioms Erdos142NewFinite.lower_5_147
#print axioms Erdos142NewFinite.lower_5_148
#print axioms Erdos142NewFinite.lower_5_149
#print axioms Erdos142NewFinite.lower_5_150
#print axioms Erdos142NewFinite.lower_5_151
#print axioms Erdos142NewFinite.lower_5_152
#print axioms Erdos142NewFinite.lower_5_153
#print axioms Erdos142NewFinite.lower_5_154
#print axioms Erdos142NewFinite.lower_5_155
#print axioms Erdos142NewFinite.lower_5_156
#print axioms Erdos142NewFinite.lower_5_157
#print axioms Erdos142NewFinite.lower_5_158
#print axioms Erdos142NewFinite.lower_5_159
#print axioms Erdos142NewFinite.lower_5_160
#print axioms Erdos142NewFinite.lower_4_119
#print axioms Erdos142NewFinite.lower_4_120
#print axioms Erdos142NewFinite.lower_4_121
#print axioms Erdos142NewFinite.lower_4_122
#print axioms Erdos142NewFinite.lower_4_123
#print axioms Erdos142NewFinite.lower_4_124
#print axioms Erdos142NewFinite.lower_4_125
#print axioms Erdos142NewFinite.lower_4_126
#print axioms Erdos142NewFinite.lower_4_127
#print axioms Erdos142NewFinite.lower_4_128
#print axioms Erdos142NewFinite.lower_4_129
#print axioms Erdos142NewFinite.lower_4_130
#print axioms Erdos142NewFinite.lower_4_131
#print axioms Erdos142NewFinite.lower_4_132
#print axioms Erdos142NewFinite.lower_4_133
#print axioms Erdos142NewFinite.lower_4_134
#print axioms Erdos142NewFinite.lower_4_135
#print axioms Erdos142NewFinite.lower_4_136
#print axioms Erdos142NewFinite.lower_4_137
#print axioms Erdos142NewFinite.lower_4_138
#print axioms Erdos142NewFinite.lower_4_139
#print axioms Erdos142NewFinite.lower_4_140
#print axioms Erdos142NewFinite.lower_4_141
#print axioms Erdos142NewFinite.lower_4_142
#print axioms Erdos142NewFinite.lower_4_143
#print axioms Erdos142NewFinite.lower_4_144
#print axioms Erdos142NewFinite.lower_4_145
#print axioms Erdos142NewFinite.lower_4_146
#print axioms Erdos142NewFinite.lower_4_147
#print axioms Erdos142NewFinite.lower_4_148
#print axioms Erdos142NewFinite.lower_4_149
#print axioms Erdos142NewFinite.lower_4_150
#print axioms Erdos142NewFinite.lower_4_151
#print axioms Erdos142NewFinite.lower_4_152
#print axioms Erdos142NewFinite.lower_4_153
#print axioms Erdos142NewFinite.lower_4_154
#print axioms Erdos142NewFinite.lower_4_155
#print axioms Erdos142NewFinite.lower_4_156
#print axioms Erdos142NewFinite.lower_4_157
#print axioms Erdos142NewFinite.lower_4_158
#print axioms Erdos142NewFinite.lower_4_159
#print axioms Erdos142NewFinite.lower_4_160
#print axioms Erdos142NewFinite.lower_6_119
#print axioms Erdos142NewFinite.lower_6_120
#print axioms Erdos142NewFinite.lower_6_121
#print axioms Erdos142NewFinite.lower_6_122
#print axioms Erdos142NewFinite.lower_6_123
#print axioms Erdos142NewFinite.lower_6_124
#print axioms Erdos142NewFinite.lower_6_125
#print axioms Erdos142NewFinite.lower_6_126
#print axioms Erdos142NewFinite.lower_6_127
#print axioms Erdos142NewFinite.lower_6_128
#print axioms Erdos142NewFinite.lower_6_129
#print axioms Erdos142NewFinite.lower_6_130
#print axioms Erdos142NewFinite.lower_6_131
#print axioms Erdos142NewFinite.lower_6_132
#print axioms Erdos142NewFinite.lower_6_133
#print axioms Erdos142NewFinite.lower_6_134
#print axioms Erdos142NewFinite.lower_6_135
#print axioms Erdos142NewFinite.lower_6_136
#print axioms Erdos142NewFinite.lower_6_137
#print axioms Erdos142NewFinite.lower_6_138
#print axioms Erdos142NewFinite.lower_6_139
#print axioms Erdos142NewFinite.lower_6_140
#print axioms Erdos142NewFinite.lower_6_141
#print axioms Erdos142NewFinite.lower_6_142
#print axioms Erdos142NewFinite.lower_6_143
#print axioms Erdos142NewFinite.lower_6_144
#print axioms Erdos142NewFinite.lower_6_145
#print axioms Erdos142NewFinite.lower_6_146
#print axioms Erdos142NewFinite.lower_6_147
#print axioms Erdos142NewFinite.lower_6_148
#print axioms Erdos142NewFinite.lower_6_149
#print axioms Erdos142NewFinite.lower_6_150
#print axioms Erdos142NewFinite.lower_6_151
#print axioms Erdos142NewFinite.lower_6_152
#print axioms Erdos142NewFinite.lower_6_153
#print axioms Erdos142NewFinite.lower_6_154
#print axioms Erdos142NewFinite.lower_6_155
#print axioms Erdos142NewFinite.lower_6_156
#print axioms Erdos142NewFinite.lower_6_157
#print axioms Erdos142NewFinite.lower_6_158
#print axioms Erdos142NewFinite.lower_6_159
#print axioms Erdos142NewFinite.lower_6_160

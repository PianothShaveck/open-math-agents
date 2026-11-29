import Mathlib
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1

/-! Finite exclusion certificates for the 11² core. Each step removes one forced
prime from the support and cancels a common factor from the balance. -/

namespace Core121
open Finset

private structure Row (L R : ℕ) (used : List ℕ) : Prop where
  support : ∃ S : Finset ℕ, (∀ p ∈ S, p.Prime ∧ p ∉ used) ∧
    L * (∏ p ∈ S, (1+p)) = R * (∏ p ∈ S, p)

private theorem forced {L R p : ℕ} {S : Finset ℕ}
    (ps : ∀ r ∈ S, Nat.Prime r)
    (eqn : L * (∏ r ∈ S, (1+r)) = R * (∏ r ∈ S, r))
    (hp : p.Prime) (dl : p ∣ L) (dr : ¬p ∣ R) : p ∈ S := by
  have h := dl.trans (dvd_mul_right L (∏ r ∈ S, (1+r)))
  rw [eqn] at h
  obtain ⟨r,hr,hd⟩ := (Prime.dvd_finsetProd_iff hp.prime (fun x : ℕ => x)).mp ((hp.dvd_mul.mp h).resolve_left dr)
  exact ((Nat.prime_dvd_prime_iff_eq hp (ps r hr)).mp hd) ▸ hr

private theorem step {L R A B : ℕ} {u : List ℕ} (p g : ℕ) (hp : p.Prime)
    (dl : p ∣ L) (dr : ¬p ∣ R) (hg : 0 < g)
    (hl : g*A = L*(1+p)) (hr : g*B = R*p) (h : Row L R u) : Row A B (p::u) := by
  obtain ⟨⟨S,ps,eqn⟩⟩ := h
  have hm := forced (fun r hr => (ps r hr).1) eqn hp dl dr
  refine ⟨S.erase p, ?_, Nat.eq_of_mul_eq_mul_left hg ?_⟩
  · intro r hh
    obtain ⟨hn,hs⟩ := Finset.mem_erase.mp hh
    exact ⟨(ps r hs).1, by simp [hn,(ps r hs).2]⟩
  · rw [←mul_assoc, ←mul_assoc, hl, hr, mul_assoc, mul_assoc,
      Finset.mul_prod_erase _ _ hm, Finset.mul_prod_erase _ (fun x : ℕ => x) hm]
    exact eqn

private theorem repeated {L R : ℕ} {u : List ℕ} (p : ℕ) (hp : p.Prime)
    (dl : p ∣ L) (dr : ¬p ∣ R) (hu : p ∈ u) (h : Row L R u) : False := by
  obtain ⟨⟨S,ps,eqn⟩⟩ := h
  exact (ps p (forced (fun r hr => (ps r hr).1) eqn hp dl dr)).2 hu

private theorem excess {L R : ℕ} {u : List ℕ} (lt : R < L) (h : Row L R u) : False := by
  obtain ⟨⟨S,ps,eqn⟩⟩ := h
  have le : (∏ r ∈ S, r) ≤ ∏ r ∈ S, (1+r) := Finset.prod_le_prod'
    (fun r _ => Nat.le_add_left r 1)
  have pos : 0 < ∏ r ∈ S, r := Finset.prod_pos (fun r hr => (ps r hr).1.pos)
  exact (ne_of_lt ((Nat.mul_lt_mul_of_pos_right lt pos).trans_le (Nat.mul_le_mul_left L le))) eqn.symm


open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1 (prime_of_cert)
set_option maxRecDepth 24000
private theorem prime3 : Nat.Prime 3 := by norm_num

private theorem prime61 : Nat.Prime 61 := by norm_num

private theorem prime31 : Nat.Prime 31 := by norm_num

private theorem prime2 : Nat.Prime 2 := by norm_num

private theorem prime5 : Nat.Prime 5 := by norm_num

private theorem prime13 : Nat.Prime 13 := by norm_num

private theorem prime7 : Nat.Prime 7 := by norm_num

private theorem prime43 : Nat.Prime 43 := by norm_num

private theorem prime257 : Nat.Prime 257 := by norm_num

private theorem prime683 : Nat.Prime 683 := by norm_num

private theorem prime17 : Nat.Prime 17 := by norm_num

private theorem prime2731 : Nat.Prime 2731 := by norm_num

private theorem prime29 : Nat.Prime 29 := by norm_num

private theorem prime65537 : Nat.Prime 65537 := by
  apply prime_of_cert 65537 3 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2

private theorem prime43691 : Nat.Prime 43691 := by
  apply prime_of_cert 43691 6 [2, 5, 17, 257] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime5 | exact prime17 | exact prime257

private theorem prime37 : Nat.Prime 37 := by norm_num

private theorem prime19 : Nat.Prime 19 := by norm_num

private theorem prime73 : Nat.Prime 73 := by norm_num

private theorem prime174763 : Nat.Prime 174763 := by
  apply prime_of_cert 174763 17 [2, 3, 3, 7, 19, 73] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime19 | exact prime73

private theorem prime397 : Nat.Prime 397 := by norm_num

private theorem prime199 : Nat.Prime 199 := by norm_num

private theorem prime23 : Nat.Prime 23 := by norm_num

private theorem prime89 : Nat.Prime 89 := by norm_num

private theorem prime2796203 : Nat.Prime 2796203 := by
  apply prime_of_cert 2796203 5 [2, 23, 89, 683] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime23 | exact prime89 | exact prime683

private theorem prime97 : Nat.Prime 97 := by norm_num

private theorem prime251 : Nat.Prime 251 := by norm_num

private theorem prime53 : Nat.Prime 53 := by norm_num

private theorem prime59 : Nat.Prime 59 := by norm_num

private theorem prime11 : Nat.Prime 11 := by norm_num

private theorem prime151 : Nat.Prime 151 := by norm_num

private theorem prime331 : Nat.Prime 331 := by norm_num

private theorem prime715827883 : Nat.Prime 715827883 := by
  apply prime_of_cert 715827883 5 [2, 3, 7, 11, 31, 151, 331] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime11 | exact prime31 | exact prime151 | exact prime331

private theorem prime641 : Nat.Prime 641 := by norm_num

private theorem prime107 : Nat.Prime 107 := by norm_num

private theorem prime137 : Nat.Prime 137 := by norm_num

private theorem prime281 : Nat.Prime 281 := by norm_num

private theorem prime1777 : Nat.Prime 1777 := by norm_num

private theorem prime127 : Nat.Prime 127 := by norm_num

private theorem prime79 : Nat.Prime 79 := by norm_num

private theorem prime116131 : Nat.Prime 116131 := by
  apply prime_of_cert 116131 2 [2, 3, 5, 7, 7, 79] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime5 | exact prime7 | exact prime79

private theorem prime25781083 : Nat.Prime 25781083 := by
  apply prime_of_cert 25781083 5 [2, 3, 37, 116131] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime37 | exact prime116131

private theorem prime229 : Nat.Prime 229 := by norm_num

private theorem prime4278255361 : Nat.Prime 4278255361 := by
  apply prime_of_cert 4278255361 23 [2, 2, 2, 2, 2, 2, 2, 2, 3, 5, 17, 65537] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime5 | exact prime17 | exact prime65537

private theorem prime2139127681 : Nat.Prime 2139127681 := by
  apply prime_of_cert 2139127681 14 [2, 2, 2, 2, 2, 2, 2, 3, 5, 17, 65537] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime5 | exact prime17 | exact prime65537

private theorem prime101 : Nat.Prime 101 := by norm_num

private theorem prime83 : Nat.Prime 83 := by norm_num

private theorem prime337 : Nat.Prime 337 := by norm_num

private theorem prime5419 : Nat.Prime 5419 := by norm_num

private theorem prime2932031007403 : Nat.Prime 2932031007403 := by
  apply prime_of_cert 2932031007403 3 [2, 3, 7, 7, 43, 127, 337, 5419] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime43 | exact prime127 | exact prime337 | exact prime5419

private theorem prime277 : Nat.Prime 277 := by norm_num

private theorem prime139 : Nat.Prime 139 := by norm_num

private theorem prime283 : Nat.Prime 283 := by norm_num

private theorem prime71 : Nat.Prime 71 := by norm_num

private theorem prime193 : Nat.Prime 193 := by norm_num

private theorem prime4363953127297 : Nat.Prime 4363953127297 := by
  apply prime_of_cert 4363953127297 5 [2, 2, 2, 2, 2, 2, 2, 3, 7, 7, 127, 337, 5419] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime127 | exact prime337 | exact prime5419

private theorem prime5153 : Nat.Prime 5153 := by norm_num

private theorem prime113 : Nat.Prime 113 := by norm_num

private theorem prime8191 : Nat.Prime 8191 := by norm_num

private theorem prime107367629 : Nat.Prime 107367629 := by
  apply prime_of_cert 107367629 3 [2, 2, 29, 113, 8191] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime29 | exact prime113 | exact prime8191

private theorem prime2833 : Nat.Prime 2833 := by norm_num

private theorem prime109 : Nat.Prime 109 := by norm_num

private theorem prime41 : Nat.Prime 41 := by norm_num

private theorem prime1321 : Nat.Prime 1321 := by norm_num

private theorem prime768614336404564651 : Nat.Prime 768614336404564651 := by
  apply prime_of_cert 768614336404564651 3 [2, 3, 5, 5, 7, 11, 13, 31, 41, 61, 151, 331, 1321] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime5 | exact prime7 | exact prime11 | exact prime13 | exact prime31 | exact prime41 | exact prime61 | exact prime151 | exact prime331 | exact prime1321

private theorem prime5581 : Nat.Prime 5581 := by norm_num

private theorem prime2791 : Nat.Prime 2791 := by norm_num

private theorem prime349 : Nat.Prime 349 := by norm_num

private theorem row5 (h : Row 183 352 [2,11]) : False := by
  have h := step (A := 61) (B := 88) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 31) (B := 44) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 8) (B := 11) 31 124 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h

private theorem row6 (h : Row 3965 7744 [2,11]) : False := by
  have h := step (A := 2379) (B := 3872) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 793) (B := 968) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 427) (B := 484) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 122) (B := 121) 7 28 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row7 (h : Row 7869 15488 [2,11]) : False := by
  have h := step (A := 2623) (B := 3872) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 61) (B := 88) 43 1892 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 31) (B := 44) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 8) (B := 11) 31 124 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h

private theorem row8 (h : Row 15677 30976 [2,11]) : False := by
  have h := step (A := 7967) (B := 15488) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 257) (B := 484) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 129) (B := 242) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 86) (B := 121) 3 6 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h

private theorem row9 (h : Row 31293 61952 [2,11]) : False := by
  have h := step (A := 10431) (B := 15488) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row10 (h : Row 62525 123904 [2,11]) : False := by
  have h := step (A := 37515) (B := 61952) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row11 (h : Row 124989 247808 [2,11]) : False := by
  have h := step (A := 41663) (B := 61952) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 21173) (B := 30976) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 683) (B := 968) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 171) (B := 242) 683 2732 prime683 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row12 (h : Row 249917 495616 [2,11]) : False := by
  have h := step (A := 132309) (B := 247808) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 44103) (B := 61952) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row13 (h : Row 499773 991232 [2,11]) : False := by
  have h := step (A := 166591) (B := 247808) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 84661) (B := 123904) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2731) (B := 3872) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 683) (B := 968) 2731 10924 prime2731 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 171) (B := 242) 683 2732 prime683 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row14 (h : Row 999485 1982464 [2,11]) : False := by
  have h := step (A := 599691) (B := 991232) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 199897) (B := 247808) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 103395) (B := 123904) 29 58 prime29 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row15 (h : Row 181719 360448 [2,11]) : False := by
  have h := step (A := 60573) (B := 90112) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row16 (h : Row 3997757 7929856 [2,11]) : False := by
  have h := step (A := 2031647) (B := 3964928) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 65537) (B := 123904) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2979) (B := 5632) 65537 1441814 prime65537 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 993) (B := 1408) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row17 (h : Row 7995453 15859712 [2,11]) : False := by
  have h := step (A := 2665151) (B := 3964928) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1354421) (B := 1982464) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43691) (B := 61952) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 993) (B := 1408) 43691 1922404 prime43691 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row18 (h : Row 15990845 31719424 [2,11]) : False := by
  have h := step (A := 9594507) (B := 15859712) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3198169) (B := 3964928) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1722091) (B := 1982464) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 246013) (B := 247808) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 126331) (B := 123904) 37 74 prime37 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row19 (h : Row 31981629 63438848 [2,11]) : False := by
  have h := step (A := 10660543) (B := 15859712) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5417653) (B := 7929856) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 174763) (B := 247808) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43691) (B := 61952) 174763 699052 prime174763 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 993) (B := 1408) 43691 1922404 prime43691 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row20 (h : Row 63963197 126877696 [2,11]) : False := by
  have h := step (A := 33862869) (B := 63438848) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 11287623) (B := 15859712) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row21 (h : Row 127926333 253755392 [2,11]) : False := by
  have h := step (A := 42642111) (B := 63438848) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row22 (h : Row 255852605 507510784 [2,11]) : False := by
  have h := step (A := 153511563) (B := 253755392) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 51170521) (B := 63438848) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 26004691) (B := 31719424) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 838861) (B := 991232) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 420487) (B := 495616) 397 794 prime397 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 52825) (B := 61952) 199 1592 prime199 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row23 (h : Row 511705149 1015021568 [2,11]) : False := by
  have h := step (A := 170568383) (B := 253755392) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 86682293) (B := 126877696) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2796203) (B := 3964928) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 699051) (B := 991232) 2796203 11184812 prime2796203 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row24 (h : Row 1023410237 2030043136 [2,11]) : False := by
  have h := step (A := 520093727) (B := 1015021568) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 16777217) (B := 31719424) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 8475089) (B := 15859712) 97 194 prime97 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1210727) (B := 1982464) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h

private theorem row25 (h : Row 186074583 369098752 [2,11]) : False := by
  have h := step (A := 62024861) (B := 92274688) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 31520831) (B := 46137344) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1016801) (B := 1441792) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 255213) (B := 360448) 251 1004 prime251 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row26 (h : Row 4093640765 8120172544 [2,11]) : False := by
  have h := step (A := 2456184459) (B := 4060086272) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 818728153) (B := 1015021568) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 417087927) (B := 507510784) 53 106 prime53 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row27 (h : Row 8187281469 16240345088 [2,11]) : False := by
  have h := step (A := 2729093823) (B := 4060086272) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row28 (h : Row 16374562877 32480690176 [2,11]) : False := by
  have h := step (A := 8668886229) (B := 16240345088) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2889628743) (B := 4060086272) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row29 (h : Row 32749125693 64961380352 [2,11]) : False := by
  have h := step (A := 10916375231) (B := 16240345088) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2775349635) (B := 4060086272) 59 236 prime59 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row30 (h : Row 65498251325 129922760704 [2,11]) : False := by
  have h := step (A := 39298950795) (B := 64961380352) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row31 (h : Row 130996502589 259845521408 [2,11]) : False := by
  have h := step (A := 43665500863) (B := 64961380352) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22190664373) (B := 32480690176) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 715827883) (B := 1015021568) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 178956971) (B := 253755392) 715827883 2863311532 prime715827883 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 45497535) (B := 63438848) 59 236 prime59 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row32 (h : Row 261993005117 519691042816 [2,11]) : False := by
  have h := step (A := 133143986207) (B := 259845521408) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4294967297) (B := 8120172544) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2150833857) (B := 4060086272) 641 1282 prime641 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 716944619) (B := 1015021568) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 180911259) (B := 253755392) 107 428 prime107 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row33 (h : Row 523986010173 1039382085632 [2,11]) : False := by
  have h := step (A := 174662003391) (B := 259845521408) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row34 (h : Row 1047972020285 2078764171264 [2,11]) : False := by
  have h := step (A := 628783212171) (B := 1039382085632) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 209594404057) (B := 259845521408) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 106515188947) (B := 129922760704) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3435973837) (B := 4060086272) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1730526969) (B := 2030043136) 137 274 prime137 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row35 (h : Row 190540367319 377957122048 [2,11]) : False := by
  have h := step (A := 63513455773) (B := 94489280512) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1477057111) (B := 2147483648) 43 1892 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 750635581) (B := 1073741824) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 24214051) (B := 33554432) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12150111) (B := 16777216) 281 562 prime281 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row36 (h : Row 4191888080957 8315056685056 [2,11]) : False := by
  have h := step (A := 2219234866389) (B := 4157528342528) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 739744955463) (B := 1039382085632) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row37 (h : Row 8383776161853 16630113370112 [2,11]) : False := by
  have h := step (A := 2794592053951) (B := 4157528342528) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1420202519221) (B := 2078764171264) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 45812984491) (B := 64961380352) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22919382787) (B := 32480690176) 1777 3554 prime1777 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3274197541) (B := 4060086272) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 25781083) (B := 31719424) 127 16256 prime127 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 6445271) (B := 7929856) 25781083 103124332 prime25781083 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h

private theorem row38 (h : Row 16767552323645 33260226740224 [2,11]) : False := by
  have h := step (A := 10060531394187) (B := 16630113370112) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3353510464729) (B := 4157528342528) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1704243023059) (B := 2078764171264) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 54975581389) (B := 64961380352) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 27607824715) (B := 32480690176) 229 458 prime229 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row39 (h : Row 33535104647229 66520453480448 [2,11]) : False := by
  have h := step (A := 11178368215743) (B := 16630113370112) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row40 (h : Row 67070209294397 133040906960896 [2,11]) : False := by
  have h := step (A := 34084860461087) (B := 66520453480448) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1099511627777) (B := 2078764171264) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 551894941569) (B := 1039382085632) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 183964980523) (B := 259845521408) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4278255361) (B := 5905580032) 43 1892 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2139127681) (B := 2952790016) 4278255361 8556510722 prime4278255361 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1069563841) (B := 1476395008) 2139127681 4278255362 prime2139127681 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 540076791) (B := 738197504) 101 202 prime101 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row41 (h : Row 134140418588733 266081813921792 [2,11]) : False := by
  have h := step (A := 44713472862911) (B := 66520453480448) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22723240307381) (B := 33260226740224) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 733007751851) (B := 1039382085632) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 185459792637) (B := 259845521408) 83 332 prime83 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row42 (h : Row 268280837177405 532163627843584 [2,11]) : False := by
  have h := step (A := 160968502306443) (B := 266081813921792) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 53656167435481) (B := 66520453480448) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 28891782465259) (B := 33260226740224) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4127397495037) (B := 4157528342528) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2134860773295) (B := 2078764171264) 29 58 prime29 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row43 (h : Row 536561674354749 1064327255687168 [2,11]) : False := by
  have h := step (A := 178853891451583) (B := 266081813921792) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 90892961229493) (B := 133040906960896) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2932031007403) (B := 4157528342528) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 733007751851) (B := 1039382085632) 2932031007403 11728124029612 prime2932031007403 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 185459792637) (B := 259845521408) 83 332 prime83 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row44 (h : Row 1073123348709437 2128654511374336 [2,11]) : False := by
  have h := step (A := 568124125787349) (B := 1064327255687168) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 189374708595783) (B := 266081813921792) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row45 (h : Row 195113336128983 387028092977152 [2,11]) : False := by
  have h := step (A := 65037778709661) (B := 96757023244288) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row46 (h : Row 4292493394837565 8514618045497344 [2,11]) : False := by
  have h := step (A := 2575496036902539) (B := 4257309022748672) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 858498678967513) (B := 1064327255687168) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 436286213901523) (B := 532163627843584) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 14073748835533) (B := 16630113370112) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 7062278296531) (B := 8315056685056) 277 554 prime277 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1778271513515) (B := 2078764171264) 139 556 prime139 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row47 (h : Row 8584986789675069 17029236090994688 [2,11]) : False := by
  have h := step (A := 2861662263225023) (B := 4257309022748672) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1454287379671733) (B := 2128654511374336) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 46912496118443) (B := 66520453480448) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 11769566163991) (B := 16630113370112) 283 1132 prime283 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1491916837689) (B := 2078764171264) 71 568 prime71 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row48 (h : Row 17169973579350077 34058472181989376 [2,11]) : False := by
  have h := step (A := 8725724278030367) (B := 17029236090994688) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 281474976710657) (B := 532163627843584) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 141466698139553) (B := 266081813921792) 193 386 prime193 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 71462558854001) (B := 133040906960896) 97 194 prime97 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 10208936979143) (B := 16630113370112) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h

private theorem row49 (h : Row 34339947158700093 68116944363978752 [2,11]) : False := by
  have h := step (A := 11446649052900031) (B := 17029236090994688) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 266201140765117) (B := 387028092977152) 43 1892 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 135282546946207) (B := 193514046488576) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4363953127297) (B := 6047313952768) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2181976563649) (B := 3023656976384) 4363953127297 8727906254594 prime4363953127297 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 574204358855) (B := 755914244096) 19 76 prime19 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 19 prime19 (by decide) (by decide) (by decide) h

private theorem row50 (h : Row 68679894317400125 136233888727957504 [2,11]) : False := by
  have h := step (A := 41207936590440075) (B := 68116944363978752) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row51 (h : Row 137359788634800189 272467777455915008 [2,11]) : False := by
  have h := step (A := 45786596211600063) (B := 68116944363978752) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row52 (h : Row 274719577269600317 544935554911830016 [2,11]) : False := by
  have h := step (A := 145439776201553109) (B := 272467777455915008) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 48479925400517703) (B := 68116944363978752) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row53 (h : Row 549439154539200573 1089871109823660032 [2,11]) : False := by
  have h := step (A := 183146384846400191) (B := 272467777455915008) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 93074392298990261) (B := 136233888727957504) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3002399751580331) (B := 4257309022748672) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 757614890585691) (B := 1064327255687168) 107 428 prime107 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row54 (h : Row 1098878309078401085 2179742219647320064 [2,11]) : False := by
  have h := step (A := 659326985447040651) (B := 1089871109823660032) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 219775661815680217) (B := 272467777455915008) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 118340740977673963) (B := 136233888727957504) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 16905820139667709) (B := 17029236090994688) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 8681367098748283) (B := 8514618045497344) 37 74 prime37 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row55 (h : Row 18163277836006629 36028797018963968 [2,11]) : False := by
  have h := step (A := 6054425945335543) (B := 9007199254740992) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3076839414842653) (B := 4503599627370496) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 99252884349763) (B := 140737488355328) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 24849550840131) (B := 35184372088832) 683 2732 prime683 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row56 (h : Row 4395513236313604157 8718968878589280256 [2,11]) : False := by
  have h := step (A := 2233785415175766047) (B := 4359484439294640128) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 72057594037927937) (B := 136233888727957504) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 36168986890633089) (B := 68116944363978752) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12056328963544363) (B := 17029236090994688) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 280379743338241) (B := 387028092977152) 43 1892 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 140217077155569) (B := 193514046488576) 5153 10306 prime5153 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row57 (h : Row 8791026472627208253 17437937757178560512 [2,11]) : False := by
  have h := step (A := 2930342157542402751) (B := 4359484439294640128) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row58 (h : Row 17582052945254416445 34875875514357121024 [2,11]) : False := by
  have h := step (A := 10549231767152649867) (B := 17437937757178560512) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3516410589050883289) (B := 4359484439294640128) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1787028332140612819) (B := 2179742219647320064) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 57646075230342349) (B := 68116944363978752) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 28823037883623015) (B := 34058472181989376) 107367629 214735258 prime107367629 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row59 (h : Row 35164105890508832829 69751751028714242048 [2,11]) : False := by
  have h := step (A := 11721368630169610943) (B := 17437937757178560512) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5956761107135376053) (B := 8718968878589280256) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 192153584101141163) (B := 272467777455915008) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 96110705496405587) (B := 136233888727957504) 2833 5666 prime2833 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 51751918344218393) (B := 68116944363978752) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 7393131192031199) (B := 8514618045497344) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 339134458350055) (B := 387028092977152) 109 2398 prime109 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 203480675010033) (B := 193514046488576) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row60 (h : Row 70328211781017665597 139503502057428484096 [2,11]) : False := by
  have h := step (A := 37232582707597587669) (B := 69751751028714242048) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12410860902532529223) (B := 17437937757178560512) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

private theorem row61 (h : Row 140656423562035331133 279007004114856968192 [2,11]) : False := by
  have h := step (A := 46885474520678443711) (B := 69751751028714242048) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 23827044428541504181) (B := 34875875514357121024) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 768614336404564651) (B := 1089871109823660032) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 192153584101141163) (B := 272467777455915008) 768614336404564651 3074457345618258604 prime768614336404564651 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 96110705496405587) (B := 136233888727957504) 2833 5666 prime2833 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 51751918344218393) (B := 68116944363978752) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 7393131192031199) (B := 8514618045497344) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 339134458350055) (B := 387028092977152) 109 2398 prime109 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 203480675010033) (B := 193514046488576) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h

private theorem row62 (h : Row 281312847124070662205 558014008229713936384 [2,11]) : False := by
  have h := step (A := 168787708274442397323) (B := 279007004114856968192) 5 10 prime5 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 56262569424814132441) (B := 69751751028714242048) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 28592453314249805011) (B := 34875875514357121024) 61 122 prime61 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 922337203685477581) (B := 1089871109823660032) 31 992 prime31 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 461251233736994791) (B := 544935554911830016) 5581 11162 prime5581 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 57677062190688349) (B := 68116944363978752) 2791 22328 prime2791 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 28921162989600175) (B := 34058472181989376) 349 698 prime349 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h

private theorem row63 (h : Row 562625694248141324349 1116028016459427872768 [2,11]) : False := by
  have h := step (A := 187541898082713774783) (B := 279007004114856968192) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h

theorem finite_exclusion {a : ℕ} (lo : 5 ≤ a) (hi : a ≤ 63) {S : Finset ℕ}
    (ps : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 11)
    (eqn : (1+2^a)*122*(∏ p ∈ S, (1+p)) = 2^(a+1)*121*(∏ p ∈ S,p)) : False := by
  have start (L R g : ℕ) (hg : 0 < g) (hl : g*L = (1+2^a)*122)
      (hr : g*R = 2^(a+1)*121) : Row L R [2,11] := by
    refine ⟨S, fun p hp => ⟨(ps p hp).1, by simp [(ps p hp).2.1,(ps p hp).2.2]⟩, ?_⟩
    apply Nat.eq_of_mul_eq_mul_left hg
    rw [← mul_assoc, ← mul_assoc, hl, hr]
    exact eqn
  interval_cases a
  · exact row5 (start _ _ 22 (by decide) (by decide) (by decide))
  · exact row6 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row7 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row8 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row9 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row10 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row11 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row12 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row13 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row14 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row15 (start _ _ 22 (by decide) (by decide) (by decide))
  · exact row16 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row17 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row18 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row19 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row20 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row21 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row22 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row23 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row24 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row25 (start _ _ 22 (by decide) (by decide) (by decide))
  · exact row26 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row27 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row28 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row29 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row30 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row31 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row32 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row33 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row34 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row35 (start _ _ 22 (by decide) (by decide) (by decide))
  · exact row36 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row37 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row38 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row39 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row40 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row41 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row42 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row43 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row44 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row45 (start _ _ 22 (by decide) (by decide) (by decide))
  · exact row46 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row47 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row48 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row49 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row50 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row51 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row52 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row53 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row54 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row55 (start _ _ 242 (by decide) (by decide) (by decide))
  · exact row56 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row57 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row58 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row59 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row60 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row61 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row62 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row63 (start _ _ 2 (by decide) (by decide) (by decide))

end Core121
#print axioms Core121.finite_exclusion

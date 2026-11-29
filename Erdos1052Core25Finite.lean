import Mathlib
import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1

/-! Finite exclusion certificates for the 5² core. Each step removes one forced
prime from the support and cancels a common factor from the balance. -/

namespace Core25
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

private theorem prime2 : Nat.Prime 2 := by norm_num

private theorem prime3 : Nat.Prime 3 := by norm_num

private theorem prime5 : Nat.Prime 5 := by norm_num

private theorem prime7 : Nat.Prime 7 := by norm_num

private theorem prime11 : Nat.Prime 11 := by norm_num

private theorem prime13 : Nat.Prime 13 := by norm_num

private theorem prime17 : Nat.Prime 17 := by norm_num

private theorem prime23 : Nat.Prime 23 := by norm_num

private theorem prime29 : Nat.Prime 29 := by norm_num

private theorem prime41 : Nat.Prime 41 := by norm_num

private theorem prime43 : Nat.Prime 43 := by norm_num

private theorem prime53 : Nat.Prime 53 := by norm_num

private theorem prime59 : Nat.Prime 59 := by norm_num

private theorem prime71 : Nat.Prime 71 := by norm_num

private theorem prime83 : Nat.Prime 83 := by norm_num

private theorem prime97 : Nat.Prime 97 := by norm_num

private theorem prime107 : Nat.Prime 107 := by norm_num

private theorem prime113 : Nat.Prime 113 := by norm_num

private theorem prime137 : Nat.Prime 137 := by norm_num

private theorem prime139 : Nat.Prime 139 := by norm_num

private theorem prime193 : Nat.Prime 193 := by norm_num

private theorem prime199 : Nat.Prime 199 := by norm_num

private theorem prime211 : Nat.Prime 211 := by norm_num

private theorem prime229 : Nat.Prime 229 := by norm_num

private theorem prime257 : Nat.Prime 257 := by norm_num

private theorem prime277 : Nat.Prime 277 := by norm_num

private theorem prime283 : Nat.Prime 283 := by norm_num

private theorem prime349 : Nat.Prime 349 := by norm_num

private theorem prime397 : Nat.Prime 397 := by norm_num

private theorem prime421 : Nat.Prime 421 := by norm_num

private theorem prime457 : Nat.Prime 457 := by norm_num

private theorem prime641 : Nat.Prime 641 := by norm_num

private theorem prime683 : Nat.Prime 683 := by norm_num

private theorem prime1777 : Nat.Prime 1777 := by norm_num

private theorem prime2731 : Nat.Prime 2731 := by norm_num

private theorem prime2791 : Nat.Prime 2791 := by norm_num

private theorem prime2833 : Nat.Prime 2833 := by norm_num

private theorem prime5581 : Nat.Prime 5581 := by norm_num

private theorem prime43691 : Nat.Prime 43691 := by
  apply prime_of_cert 43691 6 [2, 5, 17, 257] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime5 | exact prime17 | exact prime257

private theorem prime65537 : Nat.Prime 65537 := by
  apply prime_of_cert 65537 3 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2

private theorem prime19 : Nat.Prime 19 := by norm_num

private theorem prime73 : Nat.Prime 73 := by norm_num

private theorem prime174763 : Nat.Prime 174763 := by
  apply prime_of_cert 174763 17 [2, 3, 3, 7, 19, 73] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime19 | exact prime73

private theorem prime89 : Nat.Prime 89 := by norm_num

private theorem prime2796203 : Nat.Prime 2796203 := by
  apply prime_of_cert 2796203 5 [2, 23, 89, 683] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime23 | exact prime89 | exact prime683

private theorem prime8191 : Nat.Prime 8191 := by norm_num

private theorem prime107367629 : Nat.Prime 107367629 := by
  apply prime_of_cert 107367629 3 [2, 2, 29, 113, 8191] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime29 | exact prime113 | exact prime8191

private theorem prime31 : Nat.Prime 31 := by norm_num

private theorem prime151 : Nat.Prime 151 := by norm_num

private theorem prime331 : Nat.Prime 331 := by norm_num

private theorem prime715827883 : Nat.Prime 715827883 := by
  apply prime_of_cert 715827883 5 [2, 3, 7, 11, 31, 151, 331] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime11 | exact prime31 | exact prime151 | exact prime331

private theorem prime127 : Nat.Prime 127 := by norm_num

private theorem prime337 : Nat.Prime 337 := by norm_num

private theorem prime5419 : Nat.Prime 5419 := by norm_num

private theorem prime2932031007403 : Nat.Prime 2932031007403 := by
  apply prime_of_cert 2932031007403 3 [2, 3, 7, 7, 43, 127, 337, 5419] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime7 | exact prime43 | exact prime127 | exact prime337 | exact prime5419

private theorem prime61 : Nat.Prime 61 := by norm_num

private theorem prime1321 : Nat.Prime 1321 := by norm_num

private theorem prime768614336404564651 : Nat.Prime 768614336404564651 := by
  apply prime_of_cert 768614336404564651 3 [2, 3, 5, 5, 7, 11, 13, 31, 41, 61, 151, 331, 1321] (by decide +kernel)
  intro q hq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact prime2 | exact prime3 | exact prime5 | exact prime7 | exact prime11 | exact prime13 | exact prime31 | exact prime41 | exact prime61 | exact prime151 | exact prime331 | exact prime1321
private theorem row0 (h : Row 26 25 [2,5]) : False := by
  exact excess (by decide) h
private theorem row1 (h : Row 39 50 [2,5]) : False := by
  have h := step (A := 26) (B := 25) 3 6 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact excess (by decide) h
private theorem row2 (h : Row 13 20 [2,5]) : False := by
  have h := step (A := 7) (B := 10) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4) (B := 5) 7 14 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h
private theorem row3 (h : Row 117 200 [2,5]) : False := by
  have h := step (A := 39) (B := 50) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row4 (h : Row 221 400 [2,5]) : False := by
  have h := step (A := 119) (B := 200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 17) (B := 25) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 18) (B := 25) 17 17 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h
private theorem row5 (h : Row 429 800 [2,5]) : False := by
  have h := step (A := 143) (B := 200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 39) (B := 50) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row6 (h : Row 169 320 [2,5]) : False := by
  have h := step (A := 91) (B := 160) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row7 (h : Row 1677 3200 [2,5]) : False := by
  have h := step (A := 559) (B := 800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 301) (B := 400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43) (B := 50) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22) (B := 25) 43 86 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h
private theorem row8 (h : Row 3341 6400 [2,5]) : False := by
  have h := step (A := 1799) (B := 3200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 257) (B := 400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 129) (B := 200) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43) (B := 50) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22) (B := 25) 43 86 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 2 prime2 (by decide) (by decide) (by decide) h
private theorem row9 (h : Row 6669 12800 [2,5]) : False := by
  have h := step (A := 2223) (B := 3200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row10 (h : Row 533 1024 [2,5]) : False := by
  have h := step (A := 287) (B := 512) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 41) (B := 64) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 21) (B := 32) 41 82 prime41 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h
private theorem row11 (h : Row 26637 51200 [2,5]) : False := by
  have h := step (A := 8879) (B := 12800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4781) (B := 6400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 683) (B := 800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 171) (B := 200) 683 2732 prime683 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row12 (h : Row 53261 102400 [2,5]) : False := by
  have h := step (A := 28679) (B := 51200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4097) (B := 6400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2169) (B := 3200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 723) (B := 800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row13 (h : Row 106509 204800 [2,5]) : False := by
  have h := step (A := 35503) (B := 51200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 19117) (B := 25600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2731) (B := 3200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 683) (B := 800) 2731 10924 prime2731 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 171) (B := 200) 683 2732 prime683 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row14 (h : Row 42601 81920 [2,5]) : False := by
  have h := step (A := 22939) (B := 40960) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3277) (B := 5120) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 339) (B := 512) 29 290 prime29 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 113) (B := 128) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 57) (B := 64) 113 226 prime113 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row15 (h : Row 425997 819200 [2,5]) : False := by
  have h := step (A := 141999) (B := 204800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row16 (h : Row 851981 1638400 [2,5]) : False := by
  have h := step (A := 458759) (B := 819200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 65537) (B := 102400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 32769) (B := 51200) 65537 131074 prime65537 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 10923) (B := 12800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row17 (h : Row 1703949 3276800 [2,5]) : False := by
  have h := step (A := 567983) (B := 819200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 305837) (B := 409600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43691) (B := 51200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 10923) (B := 12800) 43691 174764 prime43691 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row18 (h : Row 681577 1310720 [2,5]) : False := by
  have h := step (A := 367003) (B := 655360) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row19 (h : Row 6815757 13107200 [2,5]) : False := by
  have h := step (A := 2271919) (B := 3276800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1223341) (B := 1638400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 174763) (B := 204800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 43691) (B := 51200) 174763 699052 prime174763 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 10923) (B := 12800) 43691 174764 prime43691 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row20 (h : Row 13631501 26214400 [2,5]) : False := by
  have h := step (A := 7340039) (B := 13107200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1048577) (B := 1638400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 555129) (B := 819200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 185043) (B := 204800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row21 (h : Row 27262989 52428800 [2,5]) : False := by
  have h := step (A := 9087663) (B := 13107200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row22 (h : Row 10905193 20971520 [2,5]) : False := by
  have h := step (A := 5872027) (B := 10485760) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 838861) (B := 1310720) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 420487) (B := 655360) 397 794 prime397 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 10565) (B := 16384) 199 7960 prime199 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h
private theorem row23 (h : Row 109051917 209715200 [2,5]) : False := by
  have h := step (A := 36350639) (B := 52428800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 19573421) (B := 26214400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2796203) (B := 3276800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 699051) (B := 819200) 2796203 11184812 prime2796203 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row24 (h : Row 218103821 419430400 [2,5]) : False := by
  have h := step (A := 117440519) (B := 209715200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 16777217) (B := 26214400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 8475089) (B := 13107200) 97 194 prime97 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h
private theorem row25 (h : Row 436207629 838860800 [2,5]) : False := by
  have h := step (A := 145402543) (B := 209715200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 39655239) (B := 52428800) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row26 (h : Row 174483049 335544320 [2,5]) : False := by
  have h := step (A := 93952411) (B := 167772160) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 13421773) (B := 20971520) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 6837507) (B := 10485760) 53 106 prime53 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2279169) (B := 2621440) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row27 (h : Row 1744830477 3355443200 [2,5]) : False := by
  have h := step (A := 581610159) (B := 838860800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row28 (h : Row 3489660941 6710886400 [2,5]) : False := by
  have h := step (A := 1879048199) (B := 3355443200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 268435457) (B := 419430400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 142112889) (B := 209715200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 47370963) (B := 52428800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row29 (h : Row 6979321869 13421772800 [2,5]) : False := by
  have h := step (A := 2326440623) (B := 3355443200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1252698797) (B := 1677721600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 178956971) (B := 209715200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 9099507) (B := 10485760) 59 1180 prime59 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row30 (h : Row 558345749 1073741824 [2,5]) : False := by
  have h := step (A := 300647711) (B := 536870912) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row31 (h : Row 27917287437 53687091200 [2,5]) : False := by
  have h := step (A := 9305762479) (B := 13421772800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5010795181) (B := 6710886400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 715827883) (B := 838860800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 178956971) (B := 209715200) 715827883 2863311532 prime715827883 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 9099507) (B := 10485760) 59 1180 prime59 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row32 (h : Row 55834574861 107374182400 [2,5]) : False := by
  have h := step (A := 30064771079) (B := 53687091200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4294967297) (B := 6710886400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2150833857) (B := 3355443200) 641 1282 prime641 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 716944619) (B := 838860800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 180911259) (B := 209715200) 107 428 prime107 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row33 (h : Row 111669149709 214748364800 [2,5]) : False := by
  have h := step (A := 37223049903) (B := 53687091200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row34 (h : Row 44667659881 85899345920 [2,5]) : False := by
  have h := step (A := 24051816859) (B := 42949672960) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3435973837) (B := 5368709120) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1730526969) (B := 2684354560) 137 274 prime137 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 576842323) (B := 671088640) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 75240303) (B := 83886080) 23 184 prime23 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row35 (h : Row 446676598797 858993459200 [2,5]) : False := by
  have h := step (A := 148892199599) (B := 214748364800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 40606963527) (B := 53687091200) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row36 (h : Row 893353197581 1717986918400 [2,5]) : False := by
  have h := step (A := 481036337159) (B := 858993459200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 68719476737) (B := 107374182400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 36380899449) (B := 53687091200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12126966483) (B := 13421772800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row37 (h : Row 1786706395149 3435973836800 [2,5]) : False := by
  have h := step (A := 595568798383) (B := 858993459200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 320690891437) (B := 429496729600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 45812984491) (B := 53687091200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 22919382787) (B := 26843545600) 1777 3554 prime1777 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h
private theorem row38 (h : Row 714682558057 1374389534720 [2,5]) : False := by
  have h := step (A := 384829069723) (B := 687194767360) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 54975581389) (B := 85899345920) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5521564943) (B := 8589934592) 229 2290 prime229 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 720204123) (B := 1073741824) 23 184 prime23 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 240068041) (B := 268435456) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 120296677) (B := 134217728) 457 914 prime457 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 229 prime229 (by decide) (by decide) (by decide) h
private theorem row39 (h : Row 7146825580557 13743895347200 [2,5]) : False := by
  have h := step (A := 2382275193519) (B := 3435973836800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row40 (h : Row 14293651161101 27487790694400 [2,5]) : False := by
  have h := step (A := 7696581394439) (B := 13743895347200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1099511627777) (B := 1717986918400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 551894941569) (B := 858993459200) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 183964980523) (B := 214748364800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 47060808971) (B := 53687091200) 43 172 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12834766083) (B := 13421772800) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row41 (h : Row 28587302322189 54975581388800 [2,5]) : False := by
  have h := step (A := 9529100774063) (B := 13743895347200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5131054262957) (B := 6871947673600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 733007751851) (B := 858993459200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 185459792637) (B := 214748364800) 83 332 prime83 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row42 (h : Row 11434920928873 21990232555520 [2,5]) : False := by
  have h := step (A := 6157265115547) (B := 10995116277760) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row43 (h : Row 114349209288717 219902325555200 [2,5]) : False := by
  have h := step (A := 38116403096239) (B := 54975581388800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 20524217051821) (B := 27487790694400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2932031007403) (B := 3435973836800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 733007751851) (B := 858993459200) 2932031007403 11728124029612 prime2932031007403 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 185459792637) (B := 214748364800) 83 332 prime83 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row44 (h : Row 228698418577421 439804651110400 [2,5]) : False := by
  have h := step (A := 123145302310919) (B := 219902325555200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 17592186044417) (B := 27487790694400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 9313510258809) (B := 13743895347200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3104503419603) (B := 3435973836800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row45 (h : Row 457396837154829 879609302220800 [2,5]) : False := by
  have h := step (A := 152465612384943) (B := 219902325555200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row46 (h : Row 182958734861929 351843720888320 [2,5]) : False := by
  have h := step (A := 98516241848731) (B := 175921860444160) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 14073748835533) (B := 21990232555520) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 7062278296531) (B := 10995116277760) 277 554 prime277 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 355654302703) (B := 549755813888) 139 2780 prime139 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h
private theorem row47 (h : Row 1829587348619277 3518437208883200 [2,5]) : False := by
  have h := step (A := 609862449539759) (B := 879609302220800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 328387472829101) (B := 439804651110400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 46912496118443) (B := 54975581388800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 11769566163991) (B := 13743895347200) 283 1132 prime283 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1491916837689) (B := 1717986918400) 71 568 prime71 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row48 (h : Row 3659174697238541 7036874417766400 [2,5]) : False := by
  have h := step (A := 1970324836974599) (B := 3518437208883200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 281474976710657) (B := 439804651110400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 141466698139553) (B := 219902325555200) 193 386 prime193 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 71462558854001) (B := 109951162777600) 97 194 prime97 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 7 prime7 (by decide) (by decide) (by decide) h
private theorem row49 (h : Row 7318349394477069 14073748835532800 [2,5]) : False := by
  have h := step (A := 2439449798159023) (B := 3518437208883200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1313549891316397) (B := 1759218604441600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 187649984473771) (B := 219902325555200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 48003484400267) (B := 54975581388800) 43 172 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 13091859381891) (B := 13743895347200) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row50 (h : Row 585467951558165 1125899906842624 [2,5]) : False := by
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h
private theorem row51 (h : Row 29273397577908237 56294995342131200 [2,5]) : False := by
  have h := step (A := 9757799192636079) (B := 14073748835532800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row52 (h : Row 58546795155816461 112589990684262400 [2,5]) : False := by
  have h := step (A := 31525197391593479) (B := 56294995342131200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 4503599627370497) (B := 7036874417766400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 2384258626254969) (B := 3518437208883200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 794752875418323) (B := 879609302220800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row53 (h : Row 117093590311632909 225179981368524800 [2,5]) : False := by
  have h := step (A := 39031196770544303) (B := 56294995342131200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 21016798261062317) (B := 28147497671065600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3002399751580331) (B := 3518437208883200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 757614890585691) (B := 879609302220800) 107 428 prime107 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row54 (h : Row 46837436124653161 90071992547409920 [2,5]) : False := by
  have h := step (A := 25220157913274779) (B := 45035996273704960) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row55 (h : Row 468374361246531597 900719925474099200 [2,5]) : False := by
  have h := step (A := 156124787082177199) (B := 225179981368524800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 42579487386048327) (B := 56294995342131200) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row56 (h : Row 936748722493063181 1801439850948198400 [2,5]) : False := by
  have h := step (A := 504403158265495559) (B := 900719925474099200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 72057594037927937) (B := 112589990684262400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 36168986890633089) (B := 56294995342131200) 257 514 prime257 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 12056328963544363) (B := 14073748835532800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 3084177176720651) (B := 3518437208883200) 43 172 prime43 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 841139230014723) (B := 879609302220800) 11 44 prime11 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row57 (h : Row 1873497444986126349 3602879701896396800 [2,5]) : False := by
  have h := step (A := 624499148328708783) (B := 900719925474099200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row58 (h : Row 749398977994450537 1441151880758558720 [2,5]) : False := by
  have h := step (A := 403522526612396443) (B := 720575940379279360) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 57646075230342349) (B := 90071992547409920) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5764607576724603) (B := 9007199254740992) 107367629 1073676290 prime107367629 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1921535858908201) (B := 2251799813685248) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 963050038550191) (B := 1125899906842624) 421 842 prime421 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 241903564185593) (B := 281474976710656) 211 844 prime211 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 123233891188887) (B := 140737488355328) 53 106 prime53 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row59 (h : Row 7493989779944505357 14411518807585587200 [2,5]) : False := by
  have h := step (A := 2497996593314835119) (B := 3602879701896396800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1345075088707988141) (B := 1801439850948198400) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 192153584101141163) (B := 225179981368524800) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 96110705496405587) (B := 112589990684262400) 2833 5666 prime2833 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row60 (h : Row 14987979559889010701 28823037615171174400 [2,5]) : False := by
  have h := step (A := 8070450532247928839) (B := 14411518807585587200) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 1152921504606846977) (B := 1801439850948198400) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 610370208321271929) (B := 900719925474099200) 17 34 prime17 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 203456736107090643) (B := 225179981368524800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
private theorem row61 (h : Row 29975959119778021389 57646075230342348800 [2,5]) : False := by
  have h := step (A := 9991986373259340463) (B := 14411518807585587200) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5380300354831952557) (B := 7205759403792793600) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 768614336404564651) (B := 900719925474099200) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 192153584101141163) (B := 225179981368524800) 768614336404564651 3074457345618258604 prime768614336404564651 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 96110705496405587) (B := 112589990684262400) 2833 5666 prime2833 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 13 prime13 (by decide) (by decide) (by decide) h
private theorem row62 (h : Row 11990383647911208553 23058430092136939520 [2,5]) : False := by
  have h := step (A := 6456360425798343067) (B := 11529215046068469760) 13 26 prime13 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 922337203685477581) (B := 1441151880758558720) 7 56 prime7 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 461251233736994791) (B := 720575940379279360) 5581 11162 prime5581 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 57677062190688349) (B := 90071992547409920) 2791 22328 prime2791 (by decide) (by decide) (by decide) (by decide) (by decide) h
  have h := step (A := 5784232597920035) (B := 9007199254740992) 349 3490 prime349 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 5 prime5 (by decide) (by decide) (by decide) h
private theorem row63 (h : Row 119903836479112085517 230584300921369395200 [2,5]) : False := by
  have h := step (A := 39967945493037361839) (B := 57646075230342348800) 3 12 prime3 (by decide) (by decide) (by decide) (by decide) (by decide) h
  exact repeated 3 prime3 (by decide) (by decide) (by decide) h
theorem finite_exclusion {a : ℕ} (hi : a ≤ 63) {S : Finset ℕ}
    (ps : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 5)
    (eqn : (1+2^a)*26*(∏ p ∈ S, (1+p)) = 2^(a+1)*25*(∏ p ∈ S,p)) : False := by
  have start (L R g : ℕ) (hg : 0 < g) (hl : g*L = (1+2^a)*26)
      (hr : g*R = 2^(a+1)*25) : Row L R [2,5] := by
    refine ⟨S, fun p hp => ⟨(ps p hp).1, by simp [(ps p hp).2.1,(ps p hp).2.2]⟩, ?_⟩
    apply Nat.eq_of_mul_eq_mul_left hg
    rw [← mul_assoc, ← mul_assoc, hl, hr]
    exact eqn
  interval_cases a
  · exact row0 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row1 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row2 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row3 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row4 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row5 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row6 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row7 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row8 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row9 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row10 (start _ _ 50 (by decide) (by decide) (by decide))
  · exact row11 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row12 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row13 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row14 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row15 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row16 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row17 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row18 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row19 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row20 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row21 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row22 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row23 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row24 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row25 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row26 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row27 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row28 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row29 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row30 (start _ _ 50 (by decide) (by decide) (by decide))
  · exact row31 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row32 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row33 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row34 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row35 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row36 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row37 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row38 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row39 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row40 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row41 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row42 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row43 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row44 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row45 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row46 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row47 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row48 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row49 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row50 (start _ _ 50 (by decide) (by decide) (by decide))
  · exact row51 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row52 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row53 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row54 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row55 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row56 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row57 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row58 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row59 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row60 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row61 (start _ _ 2 (by decide) (by decide) (by decide))
  · exact row62 (start _ _ 10 (by decide) (by decide) (by decide))
  · exact row63 (start _ _ 2 (by decide) (by decide) (by decide))
end Core25
#print axioms Core25.finite_exclusion

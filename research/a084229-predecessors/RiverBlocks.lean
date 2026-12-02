import OMAStatements.S_oeis_a084229
import OMAReductions.R_mo_94765_R1

/- The decimal block and complement lemmas are due to @AlfredMelson
   (mo-94765.R1). The reflection of a generator across a decimal block
   also occurs in Alekseyev and Sloane, On Kaprekar's Junction Numbers. -/
open OMA.R_mo_94765_R1 (ds_block ds_complement)
open OMA.S_mo_94765 (digitSum)
namespace RiverBlocks

def F (v : ℕ) := v + digitSum v
def generated (e : ℕ) := ∃ v, F v = 9*e+1

/-- Every generator in an aligned decimal block is recovered by reflection. -/
theorem reflect_generator {M e R x : ℕ} (lo : 10^e*M ≤ x)
    (hi : x < 10^e*M+10^e) :
    F x = 10^e*M+10^e+R ↔
      F (10^e-1-(x-10^e*M)) + R + 1 = digitSum M + 9*e := by
  let u := x-10^e*M
  have hu : u < 10^e := by dsimp [u]; omega
  have hx : x=10^e*M+u := by dsimp [u]; omega
  have bits : digitSum x = digitSum M+digitSum u := hx ▸ ds_block e M u hu
  have comp := ds_complement e u hu
  change F x = _ ↔ F (10^e-1-u)+R+1=_
  unfold F
  omega

private theorem mono_pow {u v : ℕ} (h : u ≤ v) : 10^u ≤ 10^v :=
  Nat.pow_le_pow_right (by decide) h

private theorem ds_two (i j : ℕ) : digitSum (10^i+10^j) = 2 := by
  wlog hij : i ≤ j generalizing i j
  · rw [Nat.add_comm]; exact this j i (by omega)
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hij
  have one (u : ℕ) : digitSum (10^u) = 1 := by
    simpa [digitSum] using ds_block u 1 0 (by positivity)
  by_cases hk : k=0
  · subst k
    have h := ds_block i 2 0 (by positivity)
    simp only [Nat.add_zero,Nat.mul_two] at h
    simpa [digitSum] using h
  · have h := ds_block (i+k) 1 (10^i)
      (Nat.pow_lt_pow_right (by decide : 1<10) (by omega))
    rw [Nat.mul_one,Nat.add_comm] at h
    rw [h,one]; decide

/-- Except for narrow exponent gaps near the bottom, existence of a
    predecessor is controlled by one small integer, independently of b,c. -/
theorem predecessor_by_lowest {a b c : ℕ} (ab : a≤b) (bc : b≤c)
    (room : 9*c+1 < 10^a) :
    (∃ x, F x = 10^c+10^b+10^a) ↔ generated a := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le bc
  obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le ab
  have p1 : 10^b*10^d = 10^c := by rw [hd,pow_add]
  have p2 : 10^a*10^u = 10^b := by rw [hu,pow_add]
  have p3 : 10^a*(10^(u+d)+10^u) = 10^c+10^b := by
    rw [Nat.mul_add,pow_add,← Nat.mul_assoc,p2,p1]
  have two := ds_two (u+d) u
  have rootpos : 0 < 10^a := by positivity
  have hp : digitSum (10^d)=1 := by simpa [digitSum] using ds_block d 1 0 (by positivity)
  constructor
  · rintro ⟨x,hit⟩
    have lt : x < 10^c+10^b+10^a := by
      by_contra! h
      have ds0 : digitSum x=0 := by unfold F at hit; omega
      have pos : 0 < x := by omega
      have aux (l : List ℕ) (zero : l.sum=0) : Nat.ofDigits 10 l=0 := by
        induction l with
        | nil => rfl
        | cons i tail ih =>
          simp only [List.sum_cons] at zero
          rw [Nat.ofDigits_cons,ih (by omega)]
          omega
      have van := aux (Nat.digits 10 x) ds0
      rw [Nat.ofDigits_digits] at van
      omega
    by_cases first : x < 10^c
    · have h := (reflect_generator (M:=0) (e:=c) (R:=10^b+10^a) (x:=x) (by simp) (by simpa using first)).mp (by simpa [Nat.add_assoc] using hit)
      have zero : digitSum 0 = 0 := rfl
      omega
    by_cases second : x < 10^c+10^b
    · have h := (reflect_generator (M:=10^d) (e:=b) (R:=10^a) (x:=x)
        (by rw [p1]; omega) (by rwa [p1])).mp (by rwa [p1])
      omega
    have h := (reflect_generator (M:=10^(u+d)+10^u) (e:=a) (R:=0) (x:=x)
      (by rw [p3]; omega) (by rwa [p3])).mp (by simpa [p3] using hit)
    exact ⟨10^a-1-(x-10^a*(10^(u+d)+10^u)),by omega⟩
  · rintro ⟨v,hv⟩
    have vsmall : v < 10^a := by unfold F at hv; omega
    let M := 10^(u+d)+10^u
    let x := 10^a*M + (10^a-1-v)
    have base : 10^a*M ≤ x := by dsimp [x]; omega
    have hi : x < 10^a*M+10^a := by dsimp [x]; omega
    have comp : 10^a-1-(x-10^a*M)=v := by dsimp [x]; omega
    have h := (reflect_generator (M:=M) (e:=a) (R:=0) base hi).mpr
      (by rw [comp]; change F v + 0 + 1 = digitSum (10^(u+d)+10^u) + 9*a; omega)
    exact ⟨x,by simpa [M,p3] using h⟩

theorem excludes_running_total {a b c : ℕ} (ab : a≤b) (bc : b≤c)
    (room : 9*c+1 < 10^a) (bad : ¬ generated a) (t : ℕ) :
    (OMA.S_oeis_a084229.st (t+3)).2 ≠ 10^c+10^b+10^a := by
  intro hit
  exact bad ((predecessor_by_lowest ab bc room).mp ⟨(OMA.S_oeis_a084229.st (t+2)).2,hit⟩)

#print axioms predecessor_by_lowest
#print axioms excludes_running_total
end RiverBlocks

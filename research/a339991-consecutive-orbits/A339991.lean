import OMAStatements.S_oeis_a339991
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Combinatorics.Additive.PluenneckeRuzsa
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
import Mathlib.NumberTheory.Primorial

namespace A339991Lifting
open OMA.S_oeis_a339991 (f)
open Function

def Reaches (u n : ℕ) := ∃ j : ℕ, f^[j] u = n

theorem Reaches.trans {a b c} (ab : Reaches a b) (bc : Reaches b c) : Reaches a c := by
  obtain ⟨i,hi⟩ := ab
  obtain ⟨j,hj⟩ := bc
  exact ⟨j+i, by rw [iterate_add_apply,hi,hj]⟩

theorem zeros (n k : ℕ) : Reaches (2^k*n) n := by
  refine ⟨k,?_⟩
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iterate_succ_apply, pow_succ', mul_assoc]
    have he : Even (2*(2^k*n)) := ⟨2^k*n,by omega⟩
    rw [f,if_pos he,Nat.mul_div_cancel_left _ (by decide : 0 < 2),ih]

theorem lift_one (M b : ℕ) (hM : Odd M) (hb : 0 < b) :
    ∃ c > b, c ≡ 2*b+1 [MOD M] ∧ Reaches c b := by
  let d := M*(2*b+1)
  let k := Nat.totient d
  have ho : Odd (2*b+1) := ⟨b,by omega⟩
  have hdpos : 0 < d := Nat.mul_pos hM.pos (by omega)
  have hk : 0 < k := Nat.totient_pos.mpr hdpos
  have hpow : 2^k ≡ 1 [MOD d] := Nat.ModEq.pow_totient (Nat.coprime_two_left.mpr (hM.mul ho))
  let c := 2^k*(2*b)+1
  have congr : c ≡ 2*b+1 [MOD d] := by
    simpa only [one_mul] using (hpow.mul_right (2*b)).add_right 1
  have hd : 2*b+1 ∣ c := Nat.modEq_zero_iff_dvd.mp
    ((congr.of_dvd (dvd_mul_left _ _)).trans (Nat.modEq_zero_iff_dvd.mpr (dvd_refl _)))
  have hg : 1 < 2^k := one_lt_pow₀ (by decide) hk.ne'
  have hu : 2*b+1 < c := by
    dsimp [c]; have hh := Nat.mul_lt_mul_of_pos_right hg (show 0 < 2*b by omega); omega
  have hp : ¬c.Prime := by
    intro hp
    rcases (Nat.dvd_prime hp).mp hd with hh | hh <;> omega
  have he : ¬Even c := by
    have hc : c = 2*(2^k*b)+1 := by dsimp [c]; ring
    rw [hc]; rintro ⟨x,hx⟩; omega
  have step : f c = 2^(k+1)*b := by
    rw [f,if_neg he,if_neg hp]
    dsimp [c]; rw [pow_succ,mul_assoc]
  refine ⟨c,by omega,congr.of_dvd (dvd_mul_right _ _),?_⟩
  exact (show Reaches c (2^(k+1)*b) from ⟨1,step⟩).trans (zeros _ _)

theorem lift_word (M n : ℕ) (hM : Odd M) (hn : 0 < n) (L v : ℕ) (hv : v < 2^L) :
    ∃ c, n ≤ c ∧ c ≡ 2^L*n+v [MOD M] ∧ Reaches c n := by
  induction L generalizing v with
  | zero =>
    have h : v=0 := by simpa using hv
    subst v
    exact ⟨n,le_rfl,by simp [Nat.ModEq],0,rfl⟩
  | succ L ih =>
    have hm : v/2 < 2^L := by rw [pow_succ] at hv; omega
    obtain ⟨b,hb,hx,hr⟩ := ih (v/2) hm
    have hh := hx.mul_left 2
    by_cases hz : v%2 = 0
    · have he : 2*(2^L*n+v/2) = 2^(L+1)*n+v := by
        rw [pow_succ',mul_assoc,Nat.mul_add]; omega
      refine ⟨2*b,by omega,he ▸ hh,?_⟩
      exact (show Reaches (2*b) b from by simpa using zeros b 1).trans hr
    · obtain ⟨c,hc,hy,hs⟩ := lift_one M b hM (by omega)
      have he : 2*(2^L*n+v/2)+1 = 2^(L+1)*n+v := by
        rw [pow_succ',mul_assoc,Nat.mul_add]; omega
      exact ⟨c,by omega,he ▸ (hy.trans (hh.add_right 1)),hs.trans hr⟩

end A339991Lifting
#print axioms A339991Lifting.lift_one
#print axioms A339991Lifting.lift_word

/-! Full binary subtrees in the inverse orbits of OEIS A339991. -/

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open A339991Lifting (Reaches zeros)
open Function

theorem odd_child (b : ℕ) (hc : ¬ (2*b+1).Prime) : Reaches (2*b+1) b := by
  have ho : ¬ Even (2*b+1) := by rintro ⟨x,hx⟩; omega
  have hs : f (2*b+1) = 2*b := by simp [f,ho,hc]
  exact (show Reaches _ _ from ⟨1,hs⟩).trans (by simpa using zeros b 1)

/-- A small template supplies a proper divisor at each odd node of the large tree. -/
theorem full_tree {t b bound : ℕ} (ht : 0 < t) (hlt : t < b)
    (hit : ∀ p ≤ bound, p.Prime → Odd p → b ≡ t [MOD p]) :
    ∀ j, 2^j*(t+1) ≤ bound → ∀ v < 2^j, Reaches (2^j*b+v) b := by
  intro j
  induction j with
  | zero =>
    intro _ v hv
    have : v = 0 := by simpa using hv
    subst v
    exact ⟨0,by simp⟩
  | succ j ih =>
    intro hbound v hv
    rw [pow_succ'] at hv hbound ⊢
    have hc : v/2 < 2^j := by omega
    have small : 2^j*(t+1) ≤ bound := by
      rw [mul_assoc] at hbound
      omega
    have parent := ih small (v/2) hc
    let c := 2^j*b + v/2
    by_cases hz : v % 2 = 0
    · have eq : 2*2^j*b+v = 2*c := by dsimp [c]; rw [mul_add,mul_assoc]; omega
      rw [eq]
      exact (show Reaches (2*c) c from by simpa using zeros c 1).trans parent
    · let u := 2*(2^j*t+v/2)+1
      have hu : 1 < u := by
        dsimp [u]
        have : 0 < 2^j*t := by positivity
        omega
      have hub : u ≤ bound := by
        dsimp [u]
        simp only [Nat.mul_add,Nat.mul_one, mul_assoc] at hbound ⊢
        omega
      let p := u.minFac
      have hp : p.Prime := Nat.minFac_prime (by omega)
      have hd : p ∣ u := Nat.minFac_dvd u
      have ho : Odd p := by
        apply hp.odd_of_ne_two
        intro he
        rw [he] at hd
        dsimp [u] at hd
        omega
      have hpbound : p ≤ u := Nat.le_of_dvd (by omega) hd
      have congr : 2*c+1 ≡ u [MOD p] :=
        ((((hit p (hpbound.trans hub) hp ho).mul_left (2^j)).add_right (v/2)).mul_left 2).add_right 1
      have hd' := Nat.modEq_zero_iff_dvd.mp (congr.trans (Nat.modEq_zero_iff_dvd.mpr hd))
      have hlt' : u < 2*c+1 := by
        have := Nat.mul_lt_mul_of_pos_left hlt (by positivity : 0 < 2^j)
        dsimp [u,c]; omega
      have notPrime : ¬ (2*c+1).Prime := by
        intro h
        rcases (Nat.dvd_prime h).mp hd' with e|e <;> have := hp.one_lt <;> omega
      have eq : 2*2^j*b+v = 2*c+1 := by dsimp [c]; rw [mul_add,mul_assoc]; omega
      rw [eq]
      exact (odd_child c notPrime).trans parent

/-- Every target is reached by every integer in arbitrarily far intervals
of each prescribed length. The same padding exponent works for the entire tree. -/
theorem arbitrarily_far_runs (n : ℕ) (hn : 0 < n) (h lo : ℕ) :
    ∃ a > lo, ∀ v < 2^h, Reaches (a+v) n := by
  let bound := 2^h*(n+1)
  let k := bound.factorial*(lo+1)
  let b := 2^k*n
  have hk : lo < k := by
    have := Nat.factorial_pos bound
    dsimp [k]; nlinarith
  have hpow : k < 2^k := Nat.lt_two_pow_self
  have hbn : n < b := by
    have := Nat.mul_lt_mul_of_pos_right (show 1 < 2^k by omega) hn
    simpa [b] using this
  have hb : lo < b := by dsimp [b]; nlinarith
  refine ⟨2^h*b,?_,fun v hv => ?_⟩
  · have : 0 < (2:ℕ)^h := by positivity
    nlinarith
  apply (full_tree (bound := bound) hn hbn ?_ h (le_refl _) v hv).trans (zeros n k)
  intro p hpb hp hodd
  have hφ : p.totient ∣ bound.factorial :=
    Nat.dvd_factorial (Nat.totient_pos.mpr hp.pos) ((Nat.totient_le p).trans hpb)
  obtain ⟨q,hq⟩ := dvd_mul_of_dvd_left hφ (lo+1)
  have h2 := Nat.ModEq.pow_totient (Nat.coprime_two_left.mpr hodd)
  have congr : 2^k ≡ 1 [MOD p] := by
    dsimp [k]; rw [hq,pow_mul]
    simpa using h2.pow q
  simpa [b] using congr.mul_right n

end A339991Runs
#print axioms A339991Runs.full_tree
#print axioms A339991Runs.arbitrarily_far_runs

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open A339991Lifting (Reaches zeros)

private theorem twice (b : ℕ) : Reaches (2*b) b := by simpa using zeros b 1

private theorem oneBit {b p : ℕ} (h : p ∣ 2*b+1) (lo : 1 < p) (hi : p < 2*b+1) :
    Reaches (2*b+1) b := by
  have ho : ¬ Even (2*b+1) := by rintro ⟨x,hx⟩; omega
  have hc : ¬ (2*b+1).Prime := by
    intro hp
    rcases (Nat.dvd_prime hp).mp h with e|e <;> omega
  have hs : f (2*b+1) = 2*b := by simp [f,ho,hc]
  exact (show Reaches _ _ from ⟨1,hs⟩).trans (twice b)

/-- Two binary words of equal length return to their source and preserve its residue. -/
theorem block (b e : ℕ) (hb : b % 15 = 10) (he : e < 2) :
    let c := 32*b+5+15*e
    c % 15 = 10 ∧ Reaches c b := by
  dsimp only
  interval_cases e
  · refine ⟨by omega,?_⟩
    have h₁ := (twice (2*b)).trans (twice b)
    have h₂ := (oneBit (b := 2*(2*b)) (p := 3) (by omega) (by decide) (by omega)).trans h₁
    have h₃ := (twice _).trans h₂
    convert (oneBit (p := 5) (b := 2*(2*(2*(2*b))+1))
      (by omega) (by decide) (by omega)).trans h₃ using 1
    ring
  · refine ⟨by omega,?_⟩
    have h₁ := oneBit (b := b) (p := 3) (by omega) (by decide) (by omega)
    have h₂ := (twice _).trans h₁
    have h₃ := (oneBit (b := 2*(2*b+1)) (p := 5) (by omega) (by decide) (by omega)).trans h₂
    convert (twice _).trans ((twice _).trans h₃) using 1
    ring

def walk (b : ℕ) : List Bool → ℕ
  | [] => b
  | e :: tail => walk (32*b+5+15*e.toNat) tail

theorem walk_returns (b : ℕ) (hb : b % 15 = 10) (w : List Bool) :
    walk b w % 15 = 10 ∧ Reaches (walk b w) b := by
  induction w generalizing b with
  | nil => exact ⟨hb,0,rfl⟩
  | cons e w ih =>
    have ⟨hr,hs⟩ := block b e.toNat hb (by cases e <;> decide)
    obtain ⟨hm,hk⟩ := ih _ hr
    exact ⟨hm,hk.trans hs⟩

end A339991Runs
#print axioms A339991Runs.walk_returns

/-! Quantitative support growth for sums of base-32 integers with digits 0 or 1. -/

open scoped Pointwise
namespace A339991Runs
set_option maxRecDepth 8192

section Growth
variable {G : Type*} [AddCommGroup G] [DecidableEq G] [Fintype G]

noncomputable def deficit (S : Finset G) : ℝ := Real.log (Fintype.card G) - Real.log S.card

/-- In a block with 31-fold sumset equal to the full group, the logarithmic
support deficit contracts, uniformly in the initial support. -/
theorem contract (S A : Finset G) (hs : S.Nonempty) (ha : (31 : ℕ) • A = Finset.univ) :
    deficit (S+A) ≤ (30/31 : ℝ)*deficit S := by
  have hr := Finset.pluennecke_ruzsa_inequality_nsmul_add hs A 31
  rw [ha, Finset.card_univ] at hr
  have ht : (Fintype.card G : ℝ) ≤
      (((S+A).card : ℝ) / S.card)^31 * S.card := by
    have h := NNRat.cast_mono (K := ℝ) hr
    push_cast at h
    exact h
  have hspos : 0 < (S.card : ℝ) := by exact_mod_cast hs.card_pos
  have hpos : 0 < (Fintype.card G : ℝ) := by exact_mod_cast Fintype.card_pos
  have hapos : 0 < ((S+A).card : ℝ) := by
    by_contra! h
    have hz : ((S+A).card : ℝ) = 0 := le_antisymm h (by positivity)
    rw [hz] at ht
    norm_num at ht
  have hh := Real.log_le_log hpos ht
  rw [Real.log_mul (by positivity) (ne_of_gt hspos), Real.log_pow,
      Real.log_div (ne_of_gt hapos) (ne_of_gt hspos)] at hh
  unfold deficit
  norm_num at hh ⊢
  linarith

theorem iterated_contract (S A : ℕ → Finset G) (nonempty : ∀ i, (S i).Nonempty)
    (basis : ∀ i, (31 : ℕ) • A i = Finset.univ)
    (step : ∀ i, S (i+1) = S i + A i) (k : ℕ) :
    deficit (S k) ≤ (30/31 : ℝ)^k * deficit (S 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [step, pow_succ', mul_assoc]
    exact (contract _ _ (nonempty k) (basis k)).trans (mul_le_mul_of_nonneg_left ih (by norm_num))

end Growth

variable {m : ℕ}

/-- Subset sums of a block of powers, with an arbitrary starting coefficient. -/
def digits (u : ZMod m) : ℕ → Finset (ZMod m)
  | 0 => 0
  | j+1 => digits u j + {0, (32:ZMod m)^j*u}

private theorem pick_copies (v : ZMod m) :
    ∀ r d : ℕ, d ≤ r → (d : ZMod m)*v ∈ r • ({0,v} : Finset (ZMod m)) := by
  intro r
  induction r with
  | zero =>
    intro d h
    obtain rfl : d = 0 := by omega
    simp
  | succ r ih =>
    intro d h
    rw [succ_nsmul]
    cases d with
    | zero =>
      have hh := Finset.add_mem_add (ih 0 (Nat.zero_le _))
        (show (0:ZMod m) ∈ ({0,v}:Finset _) by simp)
      simpa using hh
    | succ d =>
      have hh := Finset.add_mem_add (ih d (by omega))
        (show v ∈ ({0,v}:Finset _) by simp)
      simpa [Nat.cast_succ,add_mul] using hh

theorem base_expansion (u : ZMod m) :
    ∀ k j : ℕ, j < 32^k → (j : ZMod m)*u ∈ (31 : ℕ) • digits u k := by
  intro k
  induction k with
  | zero =>
    intro j h
    obtain rfl : j = 0 := by simpa using h
    simp [digits]
  | succ k ih =>
    intro j h
    rw [digits, nsmul_add]
    have hpos : 0 < (32:ℕ)^k := by positivity
    have hd : j / 32^k ≤ 31 := by
      have := (Nat.div_lt_iff_lt_mul hpos).mpr (by simpa [pow_succ'] using h :
        j < 32 * 32^k)
      omega
    have low := ih (j%32^k) (Nat.mod_lt _ hpos)
    have high := pick_copies (m := m) ((32:ZMod m)^k*u) 31 (j/32^k) hd
    have hdecomp : (j : ZMod m) =
        (j%32^k : ℕ) + ((j/32^k : ℕ) : ZMod m)*(32:ZMod m)^k := by
      have hh := congrArg (fun z : ℕ => (z : ZMod m)) (Nat.mod_add_div j (32^k)).symm
      simpa only [Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm] using hh
    convert Finset.add_mem_add low high using 1
    rw [hdecomp]
    ring

theorem block_basis [NeZero m] (u : (ZMod m)ˣ) (k : ℕ) (hk : m ≤ 32^k) :
    (31:ℕ) • digits (u : ZMod m) k = Finset.univ := by
  apply Finset.eq_univ_of_forall
  intro x
  let y := x * (↑u⁻¹ : ZMod m)
  have hh := base_expansion (m := m) (u : ZMod m) k y.val ((ZMod.val_lt y).trans_le hk)
  simpa [ZMod.natCast_zmod_val, y, mul_assoc] using hh

theorem digits_append (u : ZMod m) (k d : ℕ) :
    digits u (k+d) = digits u k + digits ((32:ZMod m)^k*u) d := by
  induction d with
  | zero => simp [digits]
  | succ d ih =>
    rw [Nat.add_succ,digits,ih,add_assoc,digits,pow_add]
    rw [show (32:ZMod m)^k * 32^d * u = 32^d * (32^k*u) by ring]

private theorem zero_mem_digits (u : ZMod m) (k : ℕ) : 0 ∈ digits u k := by
  induction k with
  | zero => simp [digits]
  | succ k ih =>
    simpa [digits] using (Finset.add_mem_add ih (show (0:ZMod m) ∈ ({0,32^k*u}:Finset _) by simp))

/-- After this many digits any starting unit gives more than half of all residues. -/
theorem majority [NeZero m] (odd : Odd m) (u : (ZMod m)ˣ) (D J : ℕ)
    (hd : m ≤ 2^D) (hj : D ≤ 2^J) :
    m < 2*(digits (u : ZMod m) (D*(31*(J+1)))).card := by
  have hcop : Nat.Coprime 32 m := by
    change Nat.Coprime (2^5) m
    exact (Nat.coprime_two_left.mpr odd).pow_left 5
  let base := ZMod.unitOfCoprime 32 hcop
  let S := fun i : ℕ => digits (u : ZMod m) (D*i)
  let A := fun i : ℕ => digits ((32 : ZMod m)^(D*i)*(u : ZMod m)) D
  have ne : ∀ i, (S i).Nonempty := fun i => ⟨0,zero_mem_digits _ _⟩
  have basis : ∀ i, (31:ℕ) • A i = Finset.univ := by
    intro i
    have h := block_basis (m := m) (base^(D*i)*u) D
      (hd.trans (Nat.pow_le_pow_left (by decide : 2 ≤ 32) D))
    simpa [base,A,ZMod.coe_unitOfCoprime] using h
  have step : ∀ i, S (i+1) = S i + A i := by
    intro i; simpa [S,A,Nat.mul_succ] using digits_append (u : ZMod m) (D*i) D
  let L := 31*(J+1)
  have h := iterated_contract S A ne basis step L
  have hs : deficit (S 0) = Real.log m := by simp [S,digits,deficit,ZMod.card]
  rw [hs] at h
  have hp : (30/31 : ℝ)^L ≤ (1/2 : ℝ)^(J+1) := by
    dsimp [L]; rw [pow_mul]
    exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have hmpos : 0 < (m : ℝ) := by exact_mod_cast NeZero.pos m
  have hm : Real.log m ≤ (D : ℝ)*Real.log 2 := by
    have hh := Real.log_le_log hmpos (by exact_mod_cast hd : (m:ℝ) ≤ 2^D)
    simpa [Real.log_pow] using hh
  have hD : (D : ℝ) ≤ 2^J := by exact_mod_cast hj
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hm0 : 0 ≤ Real.log m := Real.log_nonneg (by exact_mod_cast (NeZero.one_le : 1 ≤ m))
  have hhalf : deficit (S L) ≤ Real.log 2 / 2 := calc
    deficit (S L) ≤ _ := h
    _ ≤ (1/2 : ℝ)^(J+1) * (2^J * Real.log 2) := by gcongr; exact hm.trans (by gcongr)
    _ = _ := by rw [div_pow,pow_succ]; simp; field_simp; rw [pow_succ]
  have hc : 0 < ((S L).card : ℝ) := by exact_mod_cast (ne L).card_pos
  have hlast : Real.log (m : ℝ) < Real.log (2*((S L).card : ℝ)) := by
    rw [Real.log_mul (by norm_num) hc.ne']
    unfold deficit at hhalf
    rw [ZMod.card] at hhalf
    linarith
  have hh : (m : ℝ) < 2*((S L).card : ℝ) := (Real.log_lt_log_iff hmpos (by positivity)).mp hlast
  exact_mod_cast hh

private theorem full_of_majorities [NeZero m] (S T : Finset (ZMod m))
    (hs : m < 2*S.card) (ht : m < 2*T.card) : S+T = Finset.univ := by
  apply Finset.eq_univ_of_forall
  intro y
  let emb : ZMod m ↪ ZMod m := ⟨fun z => y-z, fun a b e => by simpa using e⟩
  have hsum : (Finset.univ : Finset (ZMod m)).card < S.card+(T.map emb).card := by
    rw [Finset.card_map, Finset.card_univ, ZMod.card]
    omega
  obtain ⟨z,hz⟩ := Finset.inter_nonempty_of_card_lt_card_add_card
    (Finset.subset_univ S) (Finset.subset_univ (T.map emb)) hsum
  obtain ⟨hz,hw⟩ := Finset.mem_inter.mp hz
  obtain ⟨w,hwt,hwz⟩ := Finset.mem_map.mp hw
  exact Finset.mem_add.mpr ⟨z,hz,w,hwt,by rw [← hwz]; exact sub_add_cancel y w⟩

/-- Every residue has a base-32 expansion with digits 0 or 1 modulo any odd modulus.
Take D and J to be ceiling binary logarithms of m and D, respectively. -/
theorem all_residues [NeZero m] (odd : Odd m) (D J : ℕ) (hd : m ≤ 2^D) (hj : D ≤ 2^J) :
    let L := D*(31*(J+1))
    digits (1:ZMod m) (L+L) = Finset.univ := by
  let L := D*(31*(J+1))
  dsimp only
  rw [digits_append]
  apply full_of_majorities
  · exact majority odd 1 D J hd hj
  · have hc : Nat.Coprime 32 m := (Nat.coprime_two_left.mpr odd).pow_left 5
    simpa [ZMod.coe_unitOfCoprime] using majority odd ((ZMod.unitOfCoprime 32 hc)^L) D J hd hj

end A339991Runs
#print axioms A339991Runs.all_residues

open scoped Pointwise
namespace A339991Runs
open A339991Lifting (Reaches zeros lift_word)
set_option maxRecDepth 8192

private def offset : ℕ → ℕ
  | 0 => 0
  | k+1 => 32^k*5 + offset k

private theorem realize {m : ℕ} (k : ℕ) (y : ZMod m) (hy : y ∈ digits 1 k) :
    ∃ w : List Bool, w.length = k ∧ ∀ b : ℕ,
      (walk b w : ZMod m) = 32^k*(b : ZMod m)+(offset k : ZMod m)+15*y := by
  induction k generalizing y with
  | zero =>
    have : y = 0 := by simpa [digits] using hy
    subst y
    exact ⟨[],rfl,by simp [walk,offset]⟩
  | succ k ih =>
    obtain ⟨z,hz,e,he,eq⟩ := Finset.mem_add.mp hy
    obtain ⟨w,hw,hh⟩ := ih z hz
    simp only [Finset.mem_insert, Finset.mem_singleton,mul_one] at he
    rcases he with rfl|rfl
    · refine ⟨false::w,by simp [hw],fun b => ?_⟩
      rw [walk,hh,← eq,offset,pow_succ]
      push_cast
      simp
      ring
    · refine ⟨true::w,by simp [hw],fun b => ?_⟩
      rw [walk,hh,← eq,offset,pow_succ]
      push_cast
      simp
      ring

theorem walk_bounds (w : List Bool) (b : ℕ) :
    32^w.length*b ≤ walk b w ∧ walk b w < 32^w.length*(b+1) := by
  induction w generalizing b with
  | nil => simp [walk]
  | cons e w ih =>
    have h := ih (32*b+5+15*e.toNat)
    have he : e.toNat ≤ 1 := by cases e <;> decide
    simp only [List.length_cons, walk, pow_succ]
    have hlo : 32*b ≤ 32*b+5+15*e.toNat := by omega
    have hhi : 32*b+5+15*e.toNat+1 ≤ 32*(b+1) := by omega
    constructor
    · simpa only [mul_assoc] using (Nat.mul_le_mul_left (32^w.length) hlo).trans h.1
    · simpa only [mul_assoc] using h.2.trans_le (Nat.mul_le_mul_left (32^w.length) hhi)

/-- Every prescribed residue modulo m coprime to 30 is reached at one prescribed
binary depth while staying in the same inverse orbit. -/
theorem navigate {m : ℕ} [NeZero m] (odd : Odd m) (cop : Nat.Coprime 15 m)
    (D J b t : ℕ) (hd : m ≤ 2^D) (hj : D ≤ 2^J) (hb : b % 15 = 10) :
    let K := 2*(D*(31*(J+1)))
    ∃ c : ℕ, 32^K*b ≤ c ∧ c < 32^K*(b+1) ∧ c % 15 = 10 ∧ c ≡ t [MOD m] ∧ Reaches c b := by
  let K := 2*(D*(31*(J+1)))
  let target : ZMod m := t
  let base : ZMod m := 32^K*(b : ZMod m)+(offset K : ZMod m)
  let u := ZMod.unitOfCoprime 15 cop
  let y : ZMod m := (target-base) * ↑u⁻¹
  have ha : digits (1:ZMod m) K = Finset.univ := by
    simpa [K,two_mul] using all_residues odd D J hd hj
  obtain ⟨w,hw,hs⟩ := realize K y (ha ▸ Finset.mem_univ _)
  obtain ⟨hl,hu⟩ := walk_bounds w b
  rw [hw] at hl hu
  have ⟨hr,hh⟩ := walk_returns b hb w
  refine ⟨walk b w,hl,hu,hr,?_,hh⟩
  apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
  rw [hs]
  change base + 15*y = target
  have he : (15:ZMod m) = ↑u := (ZMod.coe_unitOfCoprime 15 cop).symm
  rw [he]
  dsimp only [y]
  rw [mul_left_comm,Units.mul_inv, mul_one]
  abel

end A339991Runs
#print axioms A339991Runs.navigate

namespace A339991Runs
open A339991Lifting (Reaches zeros lift_word)
open Finset

def primes (B : ℕ) := (Nat.primesLE B).filter (7 ≤ ·)
def modulus (B : ℕ) := ∏ p ∈ primes B, p

theorem mem_primes {p B : ℕ} : p ∈ primes B ↔ p.Prime ∧ p ≤ B ∧ 7 ≤ p := by
  simp [primes,Nat.mem_primesLE, and_assoc, and_left_comm]

theorem modulus_pos (B : ℕ) : 0 < modulus B :=
  Finset.prod_pos fun _ hp => (mem_primes.mp hp).1.pos

theorem modulus_le (B : ℕ) : modulus B ≤ 4^B := by
  have hd : modulus B ∣ primorial B := by
    rw [primorial_eq_prod_primesLE]
    exact Finset.prod_dvd_prod_of_subset _ _ _ (Finset.filter_subset _ _)
  exact (Nat.le_of_dvd (primorial_pos _) hd).trans (primorial_le_four_pow _)

theorem moduli_coprime (B : ℕ) : Nat.Coprime 2 (modulus B) ∧ Nat.Coprime 15 (modulus B) := by
  constructor
  · apply Nat.coprime_prod_right_iff.mpr
    intro p hp
    obtain ⟨prime,_,lo⟩ := mem_primes.mp hp
    exact (prime.coprime_iff_not_dvd.mpr (fun h => by have := Nat.le_of_dvd (by decide : 0 < 2) h; omega)).symm
  · apply Nat.coprime_prod_right_iff.mpr
    intro p hp
    obtain ⟨prime,_,lo⟩ := mem_primes.mp hp
    apply (Nat.Coprime.symm _)
    apply prime.coprime_iff_not_dvd.mpr
    intro h
    obtain h|h := prime.dvd_mul.mp (show p ∣ 3*5 from h)
    · have := Nat.le_of_dvd (by decide : 0 < 3) h; omega
    · have := Nat.le_of_dvd (by decide : 0 < 5) h; omega

theorem seed (n : ℕ) (hn : 0 < n) :
    ∃ b : ℕ, 10 < b ∧ b % 15 = 10 ∧ Reaches b n := by
  let a := 2^5*n
  let v := 15 - a%15 + 10
  have hv : v < 2^5 := by dsimp [v]; omega
  obtain ⟨c,_,he,hr⟩ := lift_word 15 n (by decide) hn 5 v hv
  change c % 15 = (a+v)%15 at he
  have hc : c%15=10 := by rw [he]; dsimp [v]; omega
  refine ⟨16*c,by omega,by omega,?_⟩
  exact (zeros c 4).trans hr

/-- Every target has a block of 2^h consecutive predecessors below an explicit bound.
Writing H = 2^h, the logarithm of the bound is O_n(H log(2H)). -/
theorem quantitative_runs (n : ℕ) (hn : 0 < n) :
    ∃ b : ℕ, ∀ h : ℕ, ∃ a : ℕ,
      2^h ≤ a ∧ a+2^h ≤ (b+1)*2^(h+6820*2^h*(h+6)) ∧ ∀ v < 2^h, Reaches (a+v) n := by
  obtain ⟨b,hb,hres,hr⟩ := seed n hn
  refine ⟨b,fun h => ?_⟩
  let H := 2^h
  let B := 11*H
  let m := modulus B
  let D := 2*B
  let J := h+5
  let K := 2*(D*(31*(J+1)))
  have hm : 0 < m := modulus_pos B
  let _ : NeZero m := ⟨hm.ne'⟩
  obtain ⟨hc2,hc15⟩ := moduli_coprime B
  have hd : m ≤ 2^D := by simpa [D,pow_mul] using modulus_le B
  have hj : D ≤ 2^J := by dsimp [D,B,H,J]; rw [pow_add]; omega
  obtain ⟨c,hlo,hhi,h15,hmod,hret⟩ :=
    navigate (m := m) (Nat.coprime_two_left.mp hc2) hc15 D J b 10 hd hj hres
  change 32^K*b ≤ c at hlo
  change c < 32^K*(b+1) at hhi
  have hcb : 10 < c := by
    have : 0 < (32:ℕ)^K := by positivity
    nlinarith
  have he : h+5*K = h+6820*2^h*(h+6) := by dsimp [K,D,B,H,J]; ring
  refine ⟨2^h*c,by nlinarith [show 0<(2:ℕ)^h by positivity],?_,?_⟩
  · rw [← he,pow_add,pow_mul,show (2:ℕ)^5=32 by decide]
    nlinarith [Nat.mul_le_mul_left (2^h) (show c+1 ≤ 32^K*(b+1) by omega)]
  · intro v hv
    apply ((full_tree (bound := B) (t := 10) (by decide) hcb ?_ h (by dsimp [B,H]; omega) v hv).trans hret).trans hr
    intro p hp prime odd
    by_cases large : 7 ≤ p
    · exact hmod.of_dvd (Finset.dvd_prod_of_mem _ (mem_primes.mpr ⟨prime,hp,large⟩))
    · have hdvd : p ∣ 15 := by
        have hne : p ≠ 2 := by rintro rfl; exact (by decide : ¬ Odd 2) odd
        interval_cases p <;> first | decide | contradiction
      exact (show c ≡ 10 [MOD 15] by simpa [Nat.ModEq] using h15).of_dvd hdvd

end A339991Runs
#print axioms A339991Runs.quantitative_runs

namespace A339991Runs
open A339991Lifting (Reaches zeros)

/-- Odd divisors of leaves also certify each proper odd binary prefix:
append zeroes to that prefix to reach a leaf with the same odd divisors. -/
theorem covered_tree (b h : ℕ)
    (cover : ∀ i, 0 < i → i < 2^h → ∃ p, p.Prime ∧ Odd p ∧ p ≤ b ∧ p ∣ 2^h*b+i) :
    ∀ v < 2^h, Reaches (2^h*b+v) b := by
  induction h with
  | zero =>
    intro v hv
    have : v=0 := by simpa using hv
    exact ⟨0,by simp [this]⟩
  | succ h ih =>
    have parent : ∀ v < 2^h, Reaches (2^h*b+v) b := by
      apply ih
      intro i hi hu
      obtain ⟨p,hp,ho,hb,hd⟩ := cover (2*i) (by omega) (by rw [pow_succ']; omega)
      rw [pow_succ',mul_assoc,←mul_add] at hd
      have bad : ¬p ∣ 2 := by
        intro hx
        have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hx
        subst p
        exact (by decide : ¬Odd 2) ho
      exact ⟨p,hp,ho,hb,(hp.dvd_mul.mp hd).resolve_left bad⟩
    intro v hv
    have small : v/2 < 2^h := by rw [pow_succ'] at hv; omega
    let c := 2^h*b+v/2
    have ret := parent _ small
    by_cases even : v%2 = 0
    · have eq : 2^(h+1)*b+v = 2*c := by dsimp [c]; rw [pow_succ',mul_assoc,mul_add]; omega
      rw [eq]
      exact (show Reaches (2*c) c from by simpa using zeros c 1).trans ret
    · have eq : 2^(h+1)*b+v = 2*c+1 := by dsimp [c]; rw [pow_succ',mul_assoc,mul_add]; omega
      obtain ⟨p,hp,_,le,hd⟩ := cover v (by omega) hv
      rw [eq] at hd ⊢
      have bp : b ≤ c := by
        have := Nat.le_mul_of_pos_left b (by positivity : 0 < 2^h)
        dsimp [c]; omega
      exact (odd_child c (fun h => by
        rcases (Nat.dvd_prime h).mp hd with hh|hh <;> have := hp.one_lt <;> omega)).trans ret

/-- A Jacobsthal covering of length 30 H by primes up to z yields H
consecutive predecessors of any target. Its cost depends only on z and log H. -/
theorem transfer_cover (n : ℕ) (hn : 0 < n) :
    ∃ b : ℕ, ∀ h z J t : ℕ, 0 < z → 2*z ≤ 2^J →
      (∀ i, 0 < i → i ≤ 30*2^h → ∃ p, p.Prime ∧ p ≤ z ∧ p ∣ t+i) →
      ∃ a : ℕ, 2^h ≤ a ∧ a+2^h ≤ (b+1)*2^(h+620*z*(J+1)) ∧
        ∀ v < 2^h, Reaches (a+v) n := by
  obtain ⟨b,hb,hres,hret⟩ := seed n hn
  refine ⟨b,fun h z J t hz hJ cover => ?_⟩
  let m := modulus z
  let _ : NeZero m := ⟨(modulus_pos z).ne'⟩
  obtain ⟨c2,c15⟩ := moduli_coprime z
  let H := 2^h
  let K := 2*((2*z)*(31*(J+1)))
  let e := (31-t%30)%30
  have e30 : (t+e)%30=1 := by dsimp [e]; omega
  have eSmall : e < 30 := Nat.mod_lt _ (by decide)
  have unit : (30*H).Coprime m := (c2.mul_left c15).mul_left (c2.pow_left h)
  let u := ZMod.unitOfCoprime (30*H) unit
  let target : ZMod m := (↑u⁻¹ : ZMod m)*(t+e : ℕ)
  have hd : m ≤ 2^(2*z) := by simpa [pow_mul] using modulus_le z
  obtain ⟨c,cl,cu,_,crt,back⟩ := navigate (m := m) (Nat.coprime_two_left.mp c2) c15
    (2*z) J b target.val hd hJ hres
  change 32^K*b ≤ c at cl
  change c < 32^K*(b+1) at cu
  have Kz : z ≤ K := by dsimp [K]; nlinarith
  have zc : z ≤ c := by
    have tpow : K < 2^K := Nat.lt_two_pow_self
    have cmp := Nat.pow_le_pow_left (by decide : 2 ≤ 32) K
    have := Nat.le_mul_of_pos_right (32^K) (by omega : 0 < b)
    omega
  have residue : 30*H*c ≡ t+e [MOD m] := by
    apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
    have hcrt := (ZMod.natCast_eq_natCast_iff _ _ _).mpr crt
    rw [ZMod.natCast_zmod_val] at hcrt
    rw [Nat.cast_mul,hcrt,show ((30*H:ℕ):ZMod m)=↑u from (ZMod.coe_unitOfCoprime _ _).symm]
    simp [target,←mul_assoc]
  have len : h+5*K = h+620*z*(J+1) := by dsimp [K]; ring
  refine ⟨H*c,by dsimp [H]; nlinarith [show 0<(2:ℕ)^h by positivity],?_,fun v hv => ?_⟩
  · rw [←len,pow_add,pow_mul,show (2:ℕ)^5=32 by decide]
    dsimp [H]
    nlinarith [Nat.mul_le_mul_left (2^h) (show c+1 ≤ 32^K*(b+1) by omega)]
  · apply ((covered_tree c h ?_ v hv).trans back).trans hret
    intro i hi hiH
    obtain ⟨p,hp,hpz,hdiv⟩ := cover (e+30*i) (by omega) (by omega)
    rw [←add_assoc] at hdiv
    have cop : ¬p ∣ 30 := by
      intro bad
      have hd' := (Nat.dvd_add_left (dvd_mul_of_dvd_left bad i)).mp hdiv
      have eq : t+e ≡ 1 [MOD 30] := e30
      exact hp.not_dvd_one ((eq.dvd_iff bad).mp hd')
    have large : 7 ≤ p := by
      by_contra! hh
      interval_cases p <;> first | exact cop (by decide) | norm_num at hp
    have hpd : p ∣ m := Finset.dvd_prod_of_mem _ (mem_primes.mpr ⟨hp,hpz,large⟩)
    have lift := (residue.of_dvd hpd).add_right (30*i)
    have div : p ∣ 30*(H*c+i) := by
      simpa only [mul_add,mul_assoc] using (lift.dvd_iff (dvd_refl p)).mpr hdiv
    exact ⟨p,hp,hp.odd_of_ne_two (by omega),hpz.trans zc,(hp.dvd_mul.mp div).resolve_left cop⟩

end A339991Runs
#print axioms A339991Runs.transfer_cover

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open Function

/-- Potential cuts between the orbits of u and u+1, stopping after h binary
levels. At an odd prime either adjacent boundary may fail to coalesce. -/
def oddParents (N : ℕ) := (Finset.range N).filter (fun b => (2*b+1).Prime)

def cuts (M : ℕ) : ℕ → Finset ℕ
  | 0 => Finset.range M
  | h+1 =>
    let P := oddParents (2^h*M)
    P.image (fun b => 2*b) ∪ P.image (fun b => 2*b+1) ∪
      (cuts M h).image (fun b => 2*b+1)

private theorem even_step (b : ℕ) : f (2*b)=b := by
  have hr : Even (2*b) := ⟨b,by omega⟩
  simp [f,hr]

private theorem composite_steps {b : ℕ} (h : ¬ (2*b+1).Prime) :
    f^[2] (2*b+1) = b := by
  have ho : ¬Even (2*b+1) := by rintro ⟨c,hc⟩; omega
  have h₁ : f (2*b+1)=2*b := by simp [f,ho,h]
  change f (f (2*b+1))=b
  rw [h₁,even_step]

/-- Outside the explicit exceptional set both orbits meet in at most 2h
iterations apiece, irrespective of what happens after that meeting. -/
theorem neighbors_meet (M h : ℕ) : ∀ i < 2^h*M, i ∉ cuts M h →
    ∃ a ≤ 2*h, ∃ b ≤ 2*h, f^[a] i = f^[b] (i+1) := by
  induction h with
  | zero => simp [cuts]
  | succ h ih =>
    intro i hi ok
    let j := i/2
    have small : j < 2^h*M := by
      rw [pow_succ',mul_assoc] at hi
      dsimp [j]; omega
    have hp : ¬ (2*j+1).Prime := by
      intro prime
      have mem : j ∈ oddParents (2^h*M) := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr small,prime⟩
      apply ok
      unfold cuts
      apply Finset.mem_union_left
      by_cases even : i%2=0
      · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨j,mem,by dsimp [j]; omega⟩)
      · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨j,mem,by dsimp [j]; omega⟩)
    by_cases even : i%2=0
    · have eq : i = 2*j := by dsimp [j]; omega
      refine ⟨1,by omega,2,by omega,?_⟩
      change f i = f^[2] (i+1)
      rw [eq,even_step,composite_steps hp]
    · have eq : i = 2*j+1 := by dsimp [j]; omega
      have prev : j ∉ cuts M h := fun mem => ok (Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨j,mem,eq.symm⟩))
      obtain ⟨a,ha,b,hb,meet⟩ := ih j small prev
      refine ⟨a+2,by omega,b+1,by omega,?_⟩
      rw [eq,iterate_add_apply,composite_steps hp,iterate_succ_apply,
        show 2*j+1+1=2*(j+1) by omega,even_step]
      exact meet

private theorem parent_count (N : ℕ) : (oddParents N).card ≤ (Nat.primesLE (2*N)).card := by
  let g := fun b : ℕ => 2*b+1
  have inc : (oddParents N).image g ⊆ Nat.primesLE (2*N) := by
    intro x hx
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨le, hp⟩ := Finset.mem_filter.mp hj
    have := Finset.mem_range.mp le
    exact Nat.mem_primesLE.mpr ⟨by dsimp [g]; omega,hp⟩
  have card := Finset.card_le_card inc
  rwa [Finset.card_image_of_injective _ (fun x y (eq : g x = g y) => by dsimp [g] at eq; omega)] at card

/-- A finite bound in terms of actual prime counts. In particular only
O(X/log X) adjacent pairs through X can have disjoint forward orbits. -/
theorem cuts_count (M h : ℕ) : (cuts M h).card ≤
    M+2*∑ j ∈ Finset.range h, (Nat.primesLE (2^(j+1)*M)).card := by
  induction h with
  | zero => simp [cuts]
  | succ h ih =>
    let P := oddParents (2^h*M)
    have b₁ := Finset.card_union_le (P.image (fun j => 2*j)) (P.image (fun j => 2*j+1))
    have b₂ := Finset.card_union_le (P.image (fun j => 2*j) ∪ P.image (fun j => 2*j+1))
      ((cuts M h).image (fun j => 2*j+1))
    have g₁ := Finset.card_image_le (s := P) (f := fun j => 2*j)
    have g₂ := Finset.card_image_le (s := P) (f := fun j => 2*j+1)
    have g₃ := Finset.card_image_le (s := cuts M h) (f := fun j => 2*j+1)
    have bound : P.card ≤ (Nat.primesLE (2^(h+1)*M)).card := by
      simpa only [pow_succ',mul_assoc] using parent_count (2^h*M)
    rw [Finset.sum_range_succ]
    change (P.image _ ∪ P.image _ ∪ (cuts M h).image _).card ≤ _
    omega

end A339991Runs
#print axioms A339991Runs.neighbors_meet
#print axioms A339991Runs.cuts_count

namespace A339991Runs

/-- First odd prime met by deleting trailing binary digits, or zero if none occurs. -/
def anchor (n : ℕ) : ℕ :=
  if n ≤ 1 then 0 else if n % 2 = 1 ∧ n.Prime then n else anchor (n/2)
termination_by n
decreasing_by omega

theorem anchor_le (n : ℕ) : anchor n ≤ n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [anchor]
    split_ifs with small prime
    · omega
    · omega
    · exact (ih (n/2) (by omega)).trans (by omega)

theorem anchor_even (n : ℕ) : anchor (2*n) = anchor n := by
  by_cases small : n=0
  · subst n; rfl
  · rw [anchor,if_neg (by omega),if_neg (by omega)]
    congr 1; omega

theorem anchor_odd (n : ℕ) :
    anchor (2*n+1) = if (2*n+1).Prime then 2*n+1 else anchor n := by
  by_cases small : n=0
  · subst n
    change anchor 1 = if Nat.Prime 1 then 1 else anchor 0
    rw [anchor,if_pos (by decide),if_neg (by decide),anchor,if_pos (by decide)]
  · rw [anchor,if_neg (by omega)]
    simp only [show (2*n+1)%2=1 by omega, true_and, show (2*n+1)/2=n by omega]

theorem even_cut (n : ℕ) : anchor (2*n) ≠ anchor (2*n+1) ↔ (2*n+1).Prime := by
  rw [anchor_even,anchor_odd]
  have := anchor_le n
  split_ifs <;> simp_all
  omega

theorem odd_cut (n : ℕ) : anchor (2*n+1) ≠ anchor (2*n+1+1) ↔
    (2*n+1).Prime ∨ anchor n ≠ anchor (n+1) := by
  rw [show 2*n+1+1=2*(n+1) by omega,anchor_even,anchor_odd]
  have := anchor_le (n+1)
  by_cases prime : (2*n+1).Prime
  · have large := prime.one_lt
    rw [if_pos prime]
    simp [prime]
    omega
  · simp [prime]

/-- Endpoints immediately before or after an odd prime, and their binary lifts. -/
inductive Seam : ℕ → Prop where
  | before (n : ℕ) (h : (2*n+1).Prime) : Seam (2*n)
  | after (n : ℕ) (h : (2*n+1).Prime) : Seam (2*n+1)
  | lift {n : ℕ} (h : Seam n) : Seam (2*n+1)

theorem seam_iff (i : ℕ) : Seam i ↔ anchor i ≠ anchor (i+1) := by
  constructor
  · intro h
    induction h with
    | before n h => exact (even_cut n).mpr h
    | after n h => exact (odd_cut n).mpr (.inl h)
    | lift h ih => exact (odd_cut _).mpr (.inr ih)
  · induction i using Nat.strong_induction_on with
    | h i ih =>
      intro cut
      let n := i/2
      by_cases even : i%2=0
      · have e : i=2*n := by dsimp [n]; omega
        rw [e] at cut ⊢
        exact .before n ((even_cut n).mp cut)
      · have e : i=2*n+1 := by dsimp [n]; omega
        rw [e] at cut ⊢
        rcases (odd_cut n).mp cut with prime|prev
        · exact .after n prime
        · exact .lift (ih n (by dsimp [n]; omega) prev)

theorem seam_forms (i : ℕ) : Seam i ↔ ∃ k p : ℕ, Odd p ∧ p.Prime ∧
    (i+1=2^k*p ∨ i+1=2^k*(p+1)) := by
  constructor
  · intro h
    induction h with
    | before n h => exact ⟨0,2*n+1,⟨n,rfl⟩,h,.inl (by simp)⟩
    | after n h => exact ⟨0,2*n+1,⟨n,rfl⟩,h,.inr (by simp)⟩
    | @lift n h ih =>
      obtain ⟨k,p,hodd,hp,eq⟩ := ih
      refine ⟨k+1,p,hodd,hp,?_⟩
      rcases eq with eq|eq
      · left; rw [pow_succ',mul_assoc,←eq]; omega
      · right; rw [pow_succ',mul_assoc,←eq]; omega
  · rintro ⟨k,p,⟨b,hb⟩,hp,h⟩
    induction k generalizing i with
    | zero =>
      simp only [pow_zero,one_mul] at h
      rcases h with h|h
      · exact (show i=2*b by omega) ▸ Seam.before b (by simpa [hb] using hp)
      · exact (show i=2*b+1 by omega) ▸ Seam.after b (by simpa [hb] using hp)
    | succ k ih =>
      rw [pow_succ'] at h
      simp only [mul_assoc] at h
      have odd : i=2*(i/2)+1 := by rcases h with h|h <;> omega
      have prev : i/2+1=2^k*p ∨ i/2+1=2^k*(p+1) := by
        rcases h with h|h
        · exact .inl (by omega)
        · exact .inr (by omega)
      exact odd ▸ Seam.lift (ih (i/2) prev)

theorem anchor_boundary (i : ℕ) : anchor i ≠ anchor (i+1) ↔
    ∃ k p : ℕ, Odd p ∧ p.Prime ∧ (i+1=2^k*p ∨ i+1=2^k*(p+1)) :=
  (seam_iff i).symm.trans (seam_forms i)

end A339991Runs
#print axioms A339991Runs.anchor_boundary

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open A339991Lifting (Reaches zeros)
open Function

/-- Deleting a binary digit takes at most two actual iterations when the
larger value is even or its odd value is composite. This includes 0 and 1. -/
theorem short_parent (n : ℕ) (ok : n % 2 = 0 ∨ ¬n.Prime) :
    ∃ a ≤ 2, f^[a] n = n/2 := by
  by_cases e : n%2=0
  · have ev : Even n := ⟨n/2, by omega⟩
    exact ⟨1,by omega,by simp [f,ev]⟩
  · have np := ok.resolve_left e
    have odd : ¬Even n := by rintro ⟨a,ha⟩; omega
    have ev : Even (n-1) := ⟨n/2,by omega⟩
    refine ⟨2,by omega,?_⟩
    change f (f n)=n/2
    rw [show f n=n-1 by simp [f,odd,np],show f (n-1)=(n-1)/2 by simp [f,ev]]
    omega

/-- A common anchor implies a genuine meeting under the sequence map. -/
theorem reaches_anchor (n : ℕ) : Reaches n (anchor n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases zero : n=0
    · subst n
      exact ⟨0,by rw [anchor]; decide⟩
    by_cases prime : n%2=1 ∧ n.Prime
    · have large := prime.2.one_lt
      rw [anchor,if_neg (by omega),if_pos prime]
      exact ⟨0,rfl⟩
    · have descend : n%2=0 ∨ ¬n.Prime := by
        by_cases even : n%2=0
        · exact .inl even
        · exact .inr (fun q => prime ⟨by omega,q⟩)
      obtain ⟨a,_,ha⟩ := short_parent n descend
      have reach : Reaches n (n/2) := ⟨a,ha⟩
      by_cases small : n≤1
      · have val : n=1 := by omega
        rw [anchor,if_pos small]
        simpa [val] using reach
      · rw [anchor,if_neg small,if_neg prime]
        exact reach.trans (ih (n/2) (by omega))

/-- If every binary prefix up to height h is safe, all h deletions use
at most 2h actual iterations. -/
theorem reaches_quotient (n h : ℕ)
    (ok : ∀ j < h, (n/2^j)%2=0 ∨ ¬(n/2^j).Prime) :
    ∃ a ≤ 2*h, f^[a] n=n/2^h := by
  induction h with
  | zero => exact ⟨0,by omega,by simp⟩
  | succ h ih =>
    obtain ⟨a,ha,eq⟩ := ih (fun j hj => ok j (by omega))
    obtain ⟨b,hb,eb⟩ := short_parent (n/2^h) (ok h (by omega))
    refine ⟨b+a,by omega,?_⟩
    rw [iterate_add_apply,eq,eb,Nat.div_div_eq_div_mul,pow_succ]

/-- Every starting value in a window reaches the same common ancestor in at
most 2h iterations when the dyadic boundary and odd-prime tests pass. -/
theorem window_meets (n H h : ℕ) (same : (n+H)/2^h=n/2^h)
    (ok : ∀ j < h, ∀ q ∈ Finset.Icc (n/2^j) ((n+H)/2^j),
      q%2=0 ∨ ¬q.Prime) :
    ∀ x ∈ Finset.Icc n (n+H), ∃ a ≤ 2*h, f^[a] x=n/2^h := by
  intro x hx
  obtain ⟨lo,hi⟩ := Finset.mem_Icc.mp hx
  have cmp (j : ℕ) : n/2^j ≤ x/2^j ∧ x/2^j ≤ (n+H)/2^j := And.intro (Nat.div_le_div_right lo)
    (Nat.div_le_div_right hi)
  obtain ⟨a,ha,eq⟩ := reaches_quotient x h (fun j hj => ok j hj _ (Finset.mem_Icc.mpr (cmp j)))
  have bounds := cmp h
  exact ⟨a,ha,by omega⟩

end A339991Runs
#print axioms A339991Runs.reaches_anchor
#print axioms A339991Runs.window_meets

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open Function

/-- All starts whose window may cross a binary cell boundary, or meet an
odd prime in its first h levels of binary prefixes. Including 2 is harmless. -/
def windowCuts (M H h : ℕ) : Finset ℕ :=
  ((Finset.range M ×ˢ Finset.range H).image (fun (b,t) => (b+1)*2^h-1-t)) ∪
  (Finset.range h).biUnion (fun j =>
    ((Nat.primesLE ((2^h*M+H)/2^j)) ×ˢ Finset.range (H+2^j)).image
      (fun (q,t) => q*2^j+t-H))

theorem windowCuts_count (M H h : ℕ) : (windowCuts M H h).card ≤
    M*H + ∑ j ∈ Finset.range h, (Nat.primesLE ((2^h*M+H)/2^j)).card*(H+2^j) := by
  unfold windowCuts
  apply (Finset.card_union_le _ _).trans
  apply Nat.add_le_add
  · exact Finset.card_image_le.trans (by simp)
  · apply (Finset.card_biUnion_le).trans
    apply Finset.sum_le_sum
    intro j _
    exact Finset.card_image_le.trans (by simp)

theorem outside_windowCuts {M H h n : ℕ} (limit : n < 2^h*M)
    (out : n ∉ windowCuts M H h) :
    ∀ x ∈ Finset.Icc n (n+H), ∃ a ≤ 2*h, f^[a] x=n/2^h := by
  let L := 2^h
  have pos : 0 < L := by dsimp [L]; positivity
  have ceil : n < (n/L+1)*L := (Nat.div_lt_iff_lt_mul pos).mp (by omega)
  apply window_meets
  · change (n+H)/L=n/L
    have le := Nat.div_le_div_right (c:=L) (Nat.le_add_right n H)
    by_contra neq
    have cross : (n/L+1)*L ≤ n+H := (Nat.le_div_iff_mul_le pos).mp (by omega)
    have block : n/L<M := (Nat.div_lt_iff_lt_mul pos).mpr (by simpa [L,mul_comm] using limit)
    have d : (n/L+1)*L-1-n < H := by omega
    apply out
    apply Finset.mem_union_left
    apply Finset.mem_image.mpr
    refine ⟨(n/L,(n/L+1)*L-1-n), Finset.mem_product.mpr ⟨Finset.mem_range.mpr block,Finset.mem_range.mpr d⟩,?_⟩
    change (n/L+1)*L-1-((n/L+1)*L-1-n)=n
    omega
  · intro j hj q hq
    by_cases prime : q.Prime
    · exfalso
      obtain ⟨lo,hi⟩ := Finset.mem_Icc.mp hq
      have positive : 0<2^j := by positivity
      have lower : q*2^j ≤ n+H := (Nat.le_div_iff_mul_le positive).mp hi
      have upper : n < (q+1)*2^j := (Nat.div_lt_iff_lt_mul positive).mp (by omega)
      rw [Nat.add_mul,one_mul] at upper
      have qp : q ∈ Nat.primesLE ((2^h*M+H)/2^j) :=
        Nat.mem_primesLE.mpr ⟨hi.trans (Nat.div_le_div_right (by omega)),prime⟩
      have digit : n+H-q*2^j < H+2^j := by omega
      apply out
      apply Finset.mem_union_right
      apply Finset.mem_biUnion.mpr
      refine ⟨j,Finset.mem_range.mpr hj,Finset.mem_image.mpr ?_⟩
      refine ⟨(q,n+H-q*2^j),Finset.mem_product.mpr ⟨qp,Finset.mem_range.mpr digit⟩,?_⟩
      change q*2^j+(n+H-q*2^j)-H=n
      omega
    · exact .inr prime

end A339991Runs
#print axioms A339991Runs.outside_windowCuts
#print axioms A339991Runs.windowCuts_count

namespace A339991Runs

/-- All starts in a finite window have the same anchor exactly when it
contains no adjacent pair with a different anchor. -/
theorem constant_window (n H : ℕ) :
    (∀ x ∈ Finset.Icc n (n+H), anchor x=anchor n) ↔
    ∀ j < H, anchor (n+j)=anchor (n+j+1) := by
  constructor
  · intro same j hj
    exact (same _ (Finset.mem_Icc.mpr ⟨by omega,by omega⟩)).trans
      (same _ (Finset.mem_Icc.mpr ⟨by omega,by omega⟩)).symm
  · intro edges x hx
    obtain ⟨lo,hi⟩ := Finset.mem_Icc.mp hx
    have chain : ∀ j ≤ H, anchor (n+j)=anchor n := by
      intro j
      induction j with
      | zero => simp
      | succ j ih =>
        intro h
        exact (edges j (by omega)).symm.trans (ih (by omega))
    simpa [show n+(x-n)=x by omega] using chain (x-n) (by omega)

/-- Exact prime parametrization of every window containing an anchor change. -/
theorem nonconstant_window (n H : ℕ) :
    (∃ x ∈ Finset.Icc n (n+H), anchor x ≠ anchor n) ↔
      ∃ j < H, ∃ k p : ℕ, Odd p ∧ p.Prime ∧
        (n+j+1=2^k*p ∨ n+j+1=2^k*(p+1)) := by
  classical
  have eq := not_congr (constant_window n H)
  push Not at eq
  constructor
  · intro h
    obtain ⟨j,hj,hcut⟩ := eq.mp h
    exact ⟨j,hj,(anchor_boundary _).mp hcut⟩
  · rintro ⟨j,hj,h⟩
    exact eq.mpr ⟨j,hj,(anchor_boundary _).mpr h⟩

end A339991Runs
#print axioms A339991Runs.nonconstant_window

namespace A339991Runs
open OMA.S_oeis_a339991 (f)
open A339991Lifting (Reaches)

theorem anchor_parent_le (n : ℕ) : anchor (n/2) ≤ anchor n := by
  by_cases e : n%2=0
  · have eq : n=2*(n/2) := by omega
    exact le_of_eq (by conv_rhs => rw [eq,anchor_even])
  · let d := n/2
    have eq : n=2*d+1 := by dsimp [d]; omega
    change anchor d ≤ anchor n
    rw [eq,anchor_odd]
    split_ifs
    · have := anchor_le d; omega
    · rfl

theorem anchor_prefix_le (n h : ℕ) : anchor (n/2^h) ≤ anchor n := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [pow_succ,←Nat.div_div_eq_div_mul]
    exact (anchor_parent_le _).trans ih

theorem anchor_is_prime (n : ℕ) : anchor n=0 ∨ Odd (anchor n) ∧ (anchor n).Prime := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [anchor]
    split_ifs with small prime
    · exact .inl rfl
    · exact .inr ⟨⟨n/2,by omega⟩,prime.2⟩
    · exact ih (n/2) (by omega)

/-- A large odd-prime binary prefix forces a jump at least as large as
the square of that prefix minus one, even if a larger prime is met first. -/
theorem prefix_excursion (n h : ℕ) (odd : Odd (n/2^h)) (hp : (n/2^h).Prime) :
    ∃ m, Reaches n m ∧ (n/2^h)^2-1 ≤ m := by
  let p := n/2^h
  have large : 1<p := hp.one_lt
  obtain ⟨j,hj⟩ := odd
  have self : anchor p=p := by
    rw [anchor,if_neg (by omega),if_pos ⟨by dsimp [p]; omega,hp⟩]
  have bound : p ≤ anchor n := self ▸ anchor_prefix_le n h
  obtain zero|⟨oddA,primeA⟩ := anchor_is_prime n
  · omega
  have neven : ¬ Even (anchor n) := by
    obtain ⟨a,ha⟩ := oddA
    rintro ⟨b,hb⟩; omega
  have jump : f (anchor n)=(anchor n)^2-1 := by simp [f,neven,primeA]
  exact ⟨_,(reaches_anchor n).trans (show Reaches (anchor n) ((anchor n)^2-1) from ⟨1,jump⟩),
    Nat.sub_le_sub_right (Nat.pow_le_pow_left bound _) 1⟩

end A339991Runs
#print axioms A339991Runs.prefix_excursion

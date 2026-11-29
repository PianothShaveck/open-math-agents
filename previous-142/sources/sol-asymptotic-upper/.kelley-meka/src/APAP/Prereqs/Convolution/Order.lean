module

public import APAP.Prereqs.Convolution.Discrete.Defs

import Mathlib.Algebra.Order.Star.Conjneg
import Mathlib.Analysis.Complex.Order
public import Mathlib.Tactic.Positivity

@[expose] public section

open Finset Function Real
open scoped ComplexConjugate NNReal Pointwise

variable {G R : Type*} [Fintype G] [DecidableEq G] [AddCommGroup G]

section OrderedCommSemiring
variable [CommSemiring R] [PartialOrder R] [IsOrderedRing R] {f g : G → R}

lemma ddconv_nonneg (hf : 0 ≤ f) (hg : 0 ≤ g) : 0 ≤ f ∗ᵈ g :=
  fun _a ↦ sum_nonneg fun _x _ ↦ mul_nonneg (hf _) (hg _)

lemma ddconv_apply_nonneg (hf : 0 ≤ f) (hg : 0 ≤ g) (a : G) : 0 ≤ (f ∗ᵈ g) a :=
  ddconv_nonneg hf hg _

variable [StarRing R] [StarOrderedRing R]

lemma dddconv_nonneg (hf : 0 ≤ f) (hg : 0 ≤ g) : 0 ≤ f ○ᵈ g :=
  fun _a ↦ sum_nonneg fun _x _ ↦ mul_nonneg (hf _) <| star_nonneg_iff.2 <| hg _

lemma dddconv_apply_nonneg (hf : 0 ≤ f) (hg : 0 ≤ g) (a : G) : 0 ≤ (f ○ᵈ g) a :=
  dddconv_nonneg hf hg _

end OrderedCommSemiring

section StrictOrderedCommSemiring
variable [CommSemiring R] [PartialOrder R] [IsStrictOrderedRing R] {f g : G → R}

--TODO: Those can probably be generalised to `OrderedCommSemiring` but we don't really care
@[simp] lemma support_ddconv (hf : 0 ≤ f) (hg : 0 ≤ g) :
    support (f ∗ᵈ g) = support f + support g := by
  refine (support_ddconv_subset _ _).antisymm ?_
  rintro _ ⟨a, ha, b, hb, rfl⟩
  rw [mem_support, ddconv_apply_add]
  exact ne_of_gt <| sum_pos' (fun c _ ↦ mul_nonneg (hf _) <| hg _) ⟨0, mem_univ _,
    mul_pos ((hf _).lt_of_ne' <| by simpa using ha) <| (hg _).lt_of_ne' <| by simpa using hb⟩

lemma ddconv_pos (hf : 0 < f) (hg : 0 < g) : 0 < f ∗ᵈ g := by
  rw [Pi.lt_def] at hf hg ⊢
  obtain ⟨hf, a, ha⟩ := hf
  obtain ⟨hg, b, hb⟩ := hg
  refine ⟨ddconv_nonneg hf hg, a + b, ?_⟩
  rw [ddconv_apply_add]
  exact sum_pos' (fun c _ ↦ mul_nonneg (hf _) <| hg _) ⟨0, by simpa using mul_pos ha hb⟩

variable [StarRing R] [StarOrderedRing R]

@[simp]
lemma support_dddconv (hf : 0 ≤ f) (hg : 0 ≤ g) : support (f ○ᵈ g) = support f - support g := by
  simpa [sub_eq_add_neg] using support_ddconv hf (conjneg_nonneg.2 hg)

lemma dddconv_pos (hf : 0 < f) (hg : 0 < g) : 0 < f ○ᵈ g := by
  rw [← ddconv_conjneg]; exact ddconv_pos hf (conjneg_pos.2 hg)

end StrictOrderedCommSemiring

section OrderedCommSemiring
variable [CommSemiring R] [PartialOrder R] [IsOrderedRing R] {f g : G → R} {n : ℕ}

@[simp] lemma iterConv_nonneg (hf : 0 ≤ f) : ∀ {n}, 0 ≤ f ∗ᵈ^ n
  | 0 => fun _ ↦ by dsimp; split_ifs <;> norm_num
  | n + 1 => ddconv_nonneg (iterConv_nonneg hf) hf

end OrderedCommSemiring

section StrictOrderedCommSemiring
variable [CommSemiring R] [PartialOrder R] [IsStrictOrderedRing R] [StarRing R] [StarOrderedRing R]
  {f g : G → R} {n : ℕ}

@[simp] lemma iterConv_pos (hf : 0 < f) : ∀ {n}, 0 < f ∗ᵈ^ n
  | 0 => Pi.lt_def.2 ⟨iterConv_nonneg hf.le, 0, by simp⟩
  | n + 1 => ddconv_pos (iterConv_pos hf) hf

end StrictOrderedCommSemiring

namespace Mathlib.Meta.Positivity
open Lean Meta Qq Function

private meta def evalBinaryConv (conv pos nonneg : Name) : PositivityExt where
  eval {_ α} zα pα? e :=
    match pα? with
    | none => pure .none
    | some pα => do
        let .app (.app op f) g := e | return .none
        unless op.isAppOf conv do return .none
        let f : Q($α) := f
        let g : Q($α) := g
        let rf ← core zα (some pα) f
        let rg ← core zα (some pα) g
        if let (some hf, some hg) := (rf.toPositive, rg.toPositive) then
          try return .positive (← mkAppM pos #[hf, hg])
          catch _ => pure ()
        let some hf := rf.toNonneg | return .none
        let some hg := rg.toNonneg | return .none
        return .nonnegative (← mkAppM nonneg #[hf, hg])

/-- Prove positivity or nonnegativity of discrete convolution. -/
@[positivity _ ∗ᵈ _] meta def evalConv : PositivityExt :=
  evalBinaryConv ``ddconv ``ddconv_pos ``ddconv_nonneg

/-- Prove positivity or nonnegativity of discrete difference convolution. -/
@[positivity _ ○ᵈ _] meta def evalDConv : PositivityExt :=
  evalBinaryConv ``dddconv ``dddconv_pos ``dddconv_nonneg

private lemma iterConv_nonneg_at [CommSemiring R] [PartialOrder R] [IsOrderedRing R]
    {f : G → R} (hf : 0 ≤ f) (n : ℕ) : 0 ≤ f ∗ᵈ^ n := iterConv_nonneg hf

private lemma iterConv_pos_at [CommSemiring R] [PartialOrder R] [IsStrictOrderedRing R]
    [StarRing R] [StarOrderedRing R] {f : G → R} (hf : 0 < f) (n : ℕ) :
    0 < f ∗ᵈ^ n := iterConv_pos hf

/-- Prove positivity or nonnegativity of iterated discrete convolution. -/
@[positivity _ ∗ᵈ^ _] meta def evalIterConv : PositivityExt where
  eval {_ α} zα pα? e :=
    match pα? with
    | none => pure .none
    | some pα => do
        let .app (.app op f) n := e | return .none
        unless op.isAppOf ``iterConv do return .none
        let f : Q($α) := f
        match ← core zα (some pα) f with
        | .positive hf => return .positive (← mkAppM ``iterConv_pos_at #[hf, n])
        | .nonnegative hf => return .nonnegative (← mkAppM ``iterConv_nonneg_at #[hf, n])
        | _ => return .none

variable [CommSemiring R] [PartialOrder R] [IsStrictOrderedRing R] [StarRing R] [StarOrderedRing R]
  {f g : G → R}

example (hf : 0 < f) (hg : 0 < g) : 0 < f ∗ᵈ g := by positivity
example (hf : 0 < f) (hg : 0 ≤ g) : 0 ≤ f ∗ᵈ g := by positivity
example (hf : 0 ≤ f) (hg : 0 < g) : 0 ≤ f ∗ᵈ g := by positivity
example (hf : 0 ≤ f) (hg : 0 ≤ g) : 0 ≤ f ∗ᵈ g := by positivity
example (hf : 0 < f) (hg : 0 < g) : 0 < f ○ᵈ g := by positivity
example (hf : 0 < f) (hg : 0 ≤ g) : 0 ≤ f ○ᵈ g := by positivity
example (hf : 0 ≤ f) (hg : 0 < g) : 0 ≤ f ○ᵈ g := by positivity
example (hf : 0 ≤ f) (hg : 0 ≤ g) : 0 ≤ f ○ᵈ g := by positivity
example (hf : 0 < f) (n : ℕ) : 0 < f ∗ᵈ^ n := by positivity
example (hf : 0 ≤ f) (n : ℕ) : 0 ≤ f ∗ᵈ^ n := by positivity

end Mathlib.Meta.Positivity

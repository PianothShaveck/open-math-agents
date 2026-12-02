import RiverBlocks
open OMA.S_mo_94765 (digitSum)
open OMA.R_mo_94765_R1 (ds_block)
open Finset
open scoped Classical
namespace RiverBlocks

def smallImages (B : ℕ) := (range B).image F

private theorem twice_mod (v : ℕ) : F v%9 = 2*v%9 := by
  have ds := Nat.modEq_nine_digits_sum v
  change v%9 = digitSum v%9 at ds
  unfold F
  omega

private def recoveredRow (group small : ℕ) :=
  9*group + (14 - (5*small)%9)%9

private def coverExponent (B : ℕ) (z : ℕ × ℕ) :=
  let q := recoveredRow z.1 z.2
  (B*q + digitSum q + z.2)/9

theorem attainable_count (k K : ℕ) :
    ((range (10^k*K)).filter generated).card
       ≤ K*(smallImages (10^k)).card := by
  classical
  let B := 10^k
  have Bpos : 0<B := by dsimp [B]; positivity
  have Bmod : B % 9=1 := by
    change 10^k%9=1
    calc
      _ = (10%9)^k%9 := Nat.pow_mod _ _ _
      _ = _ := by norm_num
  let domain := (range K) ×ˢ smallImages B
  have incl : ((range (10^k*K)).filter generated) ⊆
      domain.image (coverExponent B) := by
    intro a ha
    obtain ⟨alt,hgen⟩ := Finset.mem_filter.mp ha
    obtain ⟨v,hv⟩ := hgen
    have amax : a<B*K := mem_range.mp alt
    have vmax : v < B*(9*K) := by
      unfold F at hv
      nlinarith
    let q := v/B
    let r := v%B
    have vparts : B*q+r=v := Nat.div_add_mod _ _
    have rlt : r<B := Nat.mod_lt _ Bpos
    have qlt : q<9*K := (Nat.div_lt_iff_lt_mul Bpos).mpr (by nlinarith)
    have decomp : F v=B*q+digitSum q+F r := by
      have ds : digitSum v=digitSum q+digitSum r := vparts ▸ ds_block k q r rlt
      unfold F; omega
    have vmod := twice_mod v
    have rmod := twice_mod r
    rw [hv] at vmod
    have modid := congrArg (·%9) vparts
    rw [Nat.add_mod,Nat.mul_mod,Bmod] at modid
    have hrow : recoveredRow (q/9) (F r)=q := by
      unfold recoveredRow
      omega
    refine mem_image.mpr ⟨(q/9,F r),Finset.mem_product.mpr ⟨mem_range.mpr (by omega),?_⟩,?_⟩
    · exact mem_image.mpr ⟨r,mem_range.mpr rlt,rfl⟩
    · change (B*recoveredRow (q/9) (F r)+digitSum (recoveredRow (q/9) (F r))+F r)/9=a
      rw [hrow]; omega
  have bound := (card_le_card incl).trans (Finset.card_image_le)
  simpa only [domain,card_product,card_range,B] using bound

#print axioms attainable_count
end RiverBlocks

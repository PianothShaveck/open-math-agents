import FourPrimeShard011
import FourPrimeShard051
import FourPrimeShard101
import FourPrimeShard151
import FourPrimeShard201
import FourPrimeShard251
import FourPrimeShard301
import FourPrimeShard351
import FourPrimeShard401
import FourPrimeShard451
import FourPrimeShard461
import FourPrimeShard462
import FourPrimeShard501
import FourPrimeShard551
import FourPrimeShard601
import FourPrimeShard641
import FourPrimeShard642
import FourPrimeShard701
import FourPrimeShard751
import FourPrimeShard752
import FourPrimeShard801
import FourPrimeShard851
import FourPrimeShard901
import FourPrimeShard951

namespace DivisorDecimalScreen

open OMA.S_oeis_a276465 FourPrimeInterval

private theorem allPrimeRanges : CertifiedRange 11 1000 :=
  certifiedRange_join range_11 <|
  certifiedRange_join range_51 <|
  certifiedRange_join range_101 <|
  certifiedRange_join range_151 <|
  certifiedRange_join range_201 <|
  certifiedRange_join range_251 <|
  certifiedRange_join range_301 <|
  certifiedRange_join range_351 <|
  certifiedRange_join range_401 <|
  certifiedRange_join range_451 <|
  certifiedRange_join range_461 <|
  certifiedRange_join range_462 <|
  certifiedRange_join range_501 <|
  certifiedRange_join range_551 <|
  certifiedRange_join range_601 <|
  certifiedRange_join range_641 <|
  certifiedRange_join range_642 <|
  certifiedRange_join range_701 <|
  certifiedRange_join range_751 <|
  certifiedRange_join range_752 <|
  certifiedRange_join range_801 <|
  certifiedRange_join range_851 <|
  certifiedRange_join range_901 <|
  range_951

private def accepts (width : ℕ) (s : FourPrimeState) : Prop :=
  ¬ ReachesEnd (13-width) width s

private theorem coverage : FourPrimeCoverage accepts where
  start s hv hz := by
    obtain ⟨tasks, hplan, hcheck⟩ := allPrimeRanges hv.2.1 hv.2.2.1
    exact startPlan_sound hplan hcheck hv hz
  step w s _ hw hv hp hz := by
    change ¬ ReachesEnd (13-w) w (s.parent w) at hp
    have fuel : 13-w = (13-(w+1))+1 := by omega
    rw [fuel] at hp
    exact fun h => hp (Or.inr ⟨s,hv,rfl,hz,h⟩)
  short w s _ hw ha hq := by
    change ¬ ReachesEnd (13-w) w s at ha
    have fuel : 13-w = (13-(w+1))+1 := by omega
    rw [fuel] at ha
    exact fun he => ha (Or.inl ⟨hq,he⟩)
  empty s := fun hs => hs trivial

/-- An integral divisor-decimal sum for a positive input coprime to ten
cannot have a support of exactly four primes. -/
theorem four_prime_card_ne_four {n : ℕ} (hn : 0 < n) (cop : n.Coprime 10)
    (h : ∃ z : ℤ, S n = z) : n.primeFactors.card ≠ 4 :=
  four_prime_card_ne_four_of_coverage coverage hn cop h

#print axioms four_prime_card_ne_four

end DivisorDecimalScreen


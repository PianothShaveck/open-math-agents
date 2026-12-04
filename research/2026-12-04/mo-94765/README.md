# Distinguishing decimal digit sums of multiples

Write s(x) for the decimal digit sum. MO94765 asks whether every pair a<b, with neither input divisible by 10, can be distinguished by s(na) and s(nb) at a positive n<b.

## A completed reduction step

The checker accepted `mo-94765.R1.H1.R2.H1.lean` against the existing reduction of @csjune. If exactly one input has all interior digits zero or all interior digits nine, the first 30 multipliers suffice under the step's hypotheses. The proof checks a finite multiplication automaton for arbitrary input length. The signed site submission is [c4d26a0abee4db35468bf48a](https://lefttosolve.com/api/submissions/c4d26a0abee4db35468bf48a).

## A uniform bound

For P a power of ten and u=floor(tx/P), subtracting s(tx) from s((jP+t)x) cancels the last block of digits. The difference is F(u)=s(jx+u)-s(u). When a step from u to v has length at most both (jx mod 10) and 10-(jx mod 10), the interval (u,v] cannot cross a multiple of ten simultaneously with its translate by jx. F strictly increases exactly when the interval crosses a multiple of ten. Thus the number of rises up to t=P recovers floor(x/10). Knowing s(x) then recovers x.

`Forward.lean` proves that some positive n<10b distinguishes every normalized pair, and that n<b suffices for pairs of multiples of 125. The shift argument was developed with Gemini Neon. The endpoint t=P only requires the small multipliers 1 and j+1. The files `Wide.lean` and `UnitProfile.lean` prove independent sufficient conditions at smaller scales from the complementary-profile approach of @thehalvo (Desk #592271, #592300, #592348). All three use the project's merged decimal lemmas from @AlfredMelson.

Run Lean 4.33.1 with the project's `OMAReductions` modules in LEAN_PATH. Each of the three supplemental Lean files can be checked on its own. The original strict bound for arbitrary pairs remains open.

## Subsequent bounds

`Gap.lean` checks the sharper universal bound n<4b and the original bound for all pairs of multiples of 25. For the one-sided gap test, only the larger input needs a shift which detects every rise. The table in `strict_leading` lists whole leading-digit and units-digit classes of b for which the strict bound holds for every smaller a. `ShiftWindow.lean` proves that if b=Q+v, Q<a<b and v(v-1)<Q, the strict bound holds for every normalized b. It also proves a separate result on translated digit sums. `Coprime.md` records the mathematical argument below b for two inputs coprime to ten, including the boundary leading digits 1 and 9.

# Remaining mixed types

The even-pair and last-digit-five theorems do not distinguish every mixed pair. In particular a positive shift scaled by 5 detects carries at multiples of 100 for even x, but has a different interpretation at odd x. A matching value of this scalar statistic alone does not determine parity.

An unformalized suggestion from Gemini Neon for b>8Q uses six pairs of shifts (j,10-j), 2<=j<=7. At t=5 mod 10 the difference of adjacent observable discrepancies includes twice the number of trailing zeros in tx, truncated at log10 Q. For 5 not dividing x, this vanishes for odd x and is positive for even x. Higher carries and boundary terms can interfere, so an effective proof needs an upper bound on the number of affected positions, especially when x is +/-1 modulo 100. The paper five-divisibility argument and its independently tested code are in TypeTest.md; the six-shift parity estimate was not used for any of the certified conclusions.

The submitted mixed-boundary step uses the existing reduction by csjune. Its sibling has two inputs outside the boundary class and is still open. FullEven.lean and Scaled.lean can remove two infinite families from that search, including mixed configurations of decimal *interiors* for two even inputs.

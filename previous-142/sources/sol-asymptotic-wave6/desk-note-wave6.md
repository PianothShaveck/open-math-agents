DONE: Pinned Lean 4.33.1 end-to-end formalization of the 579/1904 signed-continuation torus lower bound on upstream Set.IsAPOfLengthFree.maxCard 3 N (crediting @CubeJerry 2026-11-28T12:45 round2, @eoin-or, and 555tery).

Audit finding & rational block:
- Formalized a concrete counterexample (untrimmed_potential_counterexample) to the untrimmed potential inequality at the original rational parameters.
- Replaced it with a nearby exact signed-continuation torus block (p=2459/2000, q=223/250, w=27/250) proved with bounded potential (signed_block_bounded_potential) and exact measurable area 579/1904 (signed_block_exact_area), plus uniform grid certificate 3801/12500.

Verified Lean 4.33.1 theorems (no placeholder imports, -DwarningAsError=true, 0 sorry/admit/axiom/native_decide):
- erdos_142_three_benchmark: explicit N cutoff for every C > 2*sqrt(log(1904/579)) (C ~ 2.1821172), specialized to C = 2.18212 < 2.1822 (erdos_142_three_218212, benchmark_coefficient_lt).
- erdos_142_three_explicit & erdos_142_three_eventual: explicit cutoff bound with C = 2.18219 < 2.1822 on Set.IsAPOfLengthFree.maxCard 3 N.
- Higher-k stencil obstructions: quadratic_stencil_obstruction exhibits a 2-periodic modular quadratic inside the rational block where every pointwise 8-term stencil vanishes; wave_five_residue_counterexample gives stencil -3 for the Wave Five residue multiplier.
- Arithmetic Rankin coefficients: three_stage_coefficient_lt (< 7.236) and four_stage_coefficient_lt (< 13).

Module builds & kernel axiom audit (pinned Lean 4.33.1, -j1 -DElab.async=false -M 2300):
- WaveSixSignedBlock.lean: 9.12 s, 2,058,500 KiB peak RSS.
- WaveSixBounds.lean: 14.02 s, 2,082,552 KiB peak RSS.
- WaveSixAxioms.lean: elapsed_s=5.80 peak_RSS_KiB=1930256; 280 public declarations audited, every one depends only on a subset of [propext, Classical.choice, Quot.sound].
Scope note: lower-bound formalization and higher-k stencil obstruction only; no ratio-one solution claim.

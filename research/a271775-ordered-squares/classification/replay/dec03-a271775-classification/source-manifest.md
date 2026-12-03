# A271775 classification source manifest

The paths below are relative to the workspace root. Keep the directory
layout so that the replay scripts can locate the prior modules. The Lean
target is `A271775.Multiplicity.classify_written`. Its single parameter,
`FiniteOddCoreNonseeds`, is the part verified by the C++ replay.

## Classification modules

Compile the following modules in the order shown after the dependencies
in the next section.

```text
dec03-a271775-classification/MultiplicityGeometry.lean
dec03-a271775-classification/MultiplicityResidues.lean
dec03-a271775-classification/MultiplicityRanges.lean
dec03-a271775-classification/MultiplicityReduction.lean
dec03-a271775-classification/MultiplicityCones.lean
dec03-a271775-classification/MultiplicityConeData.lean
dec03-a271775-classification/MultiplicityRotationProof.lean
dec03-a271775-classification/MultiplicitySeedCounts.lean
dec03-a271775-classification/MultiplicityEvenCheck.lean
dec03-a271775-classification/MultiplicityTwiceWitnesses.lean
dec03-a271775-classification/MultiplicityEightWitnesses.lean
dec03-a271775-classification/MultiplicityWritten.lean
dec03-a271775-classification/MultiplicityFinal.lean
```

## Local Lean dependencies

These are the transitive sources outside the classification directory.
The only library dependency outside this list is Mathlib with Lean 4.33.1.
The geometry and uniqueness modules below are from the preceding
A271775 results.

```text
dec03-a271775-h2/LegendreThreeSquares.lean
dec03-a271775-h2/Even.lean
dec03-a271775-h2/OddTriangles.lean
dec03-a271775-bridge-final/Rotation.lean
dec03-a271775-bridge-final/Bridge.lean
dec03-a271775-odd/Uniqueness.lean
dec03-a271775-odd/Geometry.lean
dec03-a271775-odd/Masks.lean
dec03-a271775-odd/RotData.lean
dec03-a271775-odd/RotCross.lean
dec03-a271775-odd/RotMod3.lean
dec03-a271775-odd/RotMod7.lean
dec03-a271775-odd/RotMod11.lean
dec03-a271775-odd/RotCones.lean
dec03-a271775-odd/SphereResult.lean
dec03-a271775-odd/GeometryTransfer.lean
dec03-a271775-odd/GeometryComplete.lean
```

## Replay and data generation

The generated Lean data is listed among the modules above. Python 3 can
regenerate it. The C++ replay runs with any C++20 compiler supported by
its shell script. The Markdown proof links the prior account of the
denominator-231 argument in `dec03-a271775-odd/all-odd.txt`.

```text
dec03-a271775-classification/proof.md
dec03-a271775-classification/replay_lean.ps1
dec03-a271775-classification/replay_lean.sh
dec03-a271775-classification/lean-replay.log
dec03-a271775-classification/generate_lean_cones.py
dec03-a271775-classification/generate_even_rows.py
dec03-a271775-classification/geometry.py
dec03-a271775-classification/classify.cpp
dec03-a271775-classification/replay.sh
dec03-a271775-classification/replay.log
```

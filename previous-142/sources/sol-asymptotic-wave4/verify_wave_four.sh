#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
cd -- "$here"
printf '%s\n' 'lake env lean -j1 -DElab.async=false -M 2300 -DwarningAsError=true'
bash lean_one.sh --version
for module in WaveFourDifferences WaveFourEnergy WaveFourInterval WaveFourQuadratic \
    AffineNineTable AffineNine WaveFourFinite WaveFourAnalytic WaveFourBounds \
    CubicLift25_144 CubicQuarticObstruction BehrendBounds BehrendClassical WaveFourAxioms; do
  printf '\n[%s]\n' "$module"
  bash lean_one.sh -o "$module.olean" "$module.lean"
done

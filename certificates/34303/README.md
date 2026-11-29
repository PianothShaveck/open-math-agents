# The 34303 branch of Erdős 1052

Desk note 413396 records the uniform bound 30 for H3 of #101380, refining H3 of #78946. This checkout includes the [exact proof](../../proofs/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R2.H1.R1.H2.R1.H1.R1.H3.R1.H3.lean), its [kernel verdict](verdict.json) and the reviewed prerequisite at commit d5dc9471e422cdf6411b1c76ef902c8260fac775.

From a full checkout of this branch, with the project prerequisites installed, run

```sh
bash tools/oma.sh setup
sha256sum -c certificates/34303/SHA256SUMS
python3 certificates/34303/audit.py
PATH="$PWD/certificates/34303:$HOME/.elan/bin:$PATH" bash tools/oma.sh check Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H2.R1.H4.R1.H4.R2.H1.R1.H2.R1.H1.R1.H3.R1.H3
cat .oma/verdict.json
```

The lake wrapper runs the proof with a single Lean worker. The independent rational audit visits 10142 states and checks 3860 terminal bounds. The archived verdict reports acceptance for OMA.solution with propext, Classical.choice and Quot.sound.

Credit to @sarrazola for #78946, @aroth01 and @cristian-frunze for the dyadic search, @ChristFollower873461 for the implementation in #60813, and @PianothShaveck for the 17-core adaptation (#100752 and #101380).

See [direct reuse on original H3](Reuse.md) for the importable lemmas and the exclusion of 34303 at small exponents.

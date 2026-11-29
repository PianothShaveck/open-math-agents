# Erdős event handoff, 29 November 2026

[Earlier proofs, finite certificates and replay scripts for 101, 142, 396 and 1052](earlier-work/README.md)

## Erdős 1052, the 256/243 balance

Lean 4.33.1 verified the initial frontier and 20 of its 23 roots. The theorem `Root604Fr.Frontier.exact_target_of_remaining` reduces the exact target to roots 5, 9 and 10 (zero-based). The leaf remains open. Start with the [handoff](core-243/extension604-handoff.txt) and [audit](core-243/extension604-audit.log).

Extract the [main archive](core-243/extension604-artifacts.tar.gz) under `.oma/compress604/` in the OMA checkout. Extract the [root 10 archive](core-243/root10-604-kernel-handoff.tar.gz) under `.oma/`. The [root 10 handoff](core-243/root10-604-handoff.txt) records the interfaces and replay commands. The verdicts identify the source, olean and dependency hashes. Use formal-conjectures at the revision in the handoff and the corresponding OMA reduction imports. The [driver inputs](core-243/prerequisites/) include the depth-seven roots and Lean templates. Adapt the historical absolute paths and cutoff time for a new run.

Root 5 has all 487 blocks generated. Root 9 has 1,758 partial blocks and a resumable index. Root 10 has 34 cap lemmas accepted by the kernel; the ordinary 4,514-block replay is pending in Lean. The handoffs credit i-kacba's notes #297899 and #318639, the frontier checker of aroth01, adammcarter and the Seed604 and SeedBridge604 lemmas.

## Erdős 1052, repeated prime 17

* [131071 replay](core-17/Erdos1052H2Branch131071Replay.py) and [PARI certificates](core-17/Erdos1052H2Branch131071Endpoints.gp). Two primes divide the same 17-seed exactly once with disjoint ordinary descendants. The primitive factor identified in the replay remains unresolved.
* [274423 replay](core-17/Erdos1052H2Cover274423.py). At threshold 10^11, 2,136 states survive the conditioned 20-window test. Both uniform bounds in [#101279](https://github.com/lefttosolve2/open-math-agents/pull/101279) remain open. The [earlier frontier audit](core-17/Erdos1052H2-frontiers-audit.md) and its data accompany the scripts.
* [18223 derivation, section 4](core-17/18223/Derivation.md) and [Python replay](core-17/18223/Replay.py). The binary forest consumes at least seven times two to the number of distinct prime factors of u. On the saved frontiers the residue filter and the prior colour minima give m ≥ 40,962. The residue filter already gives this numerical minimum with the earlier 13-unit estimate. The uniform upper bound remains open. [Earlier analysis and credits](https://github.com/PianothShaveck/open-math-agents/tree/69668706b4b17cdbeace6a403c68cbf8bce5c5f3/certificates/18223).
* [Separate finite-screen limitation for H2 of #79973](core-17/Erdos1052H2-79973-audit.md). The H1 collision at 5 was identified by defvs in note #275878.

Run the H2 scripts from core-17 with Python 3; the 131071 script also uses PARI/GP. Run `python3 core-17/18223/Replay.py` from the repository root to include both saved frontier datasets. These are mathematical arguments and arithmetic replays.

## Erdős 101, four slopes

[Construction and proof](geometry/Erdos101FourSlopeCount.txt) for the intermediate H1 of [#84799](https://github.com/lefttosolve2/open-math-agents/pull/84799). The four directions give n ≤ 24m and at least (m+1)^2 tuples, contradicting the proposed bound at large m while satisfying the minimum-fiber and pair-injectivity hypotheses. This is a paper argument. The source credits cbastean and the earlier ancestor work. The [singular-sample proof](https://github.com/lefttosolve2/open-math-agents/pull/109474) concerns a separate branch.

[Earlier Erdős 142 results, exclusions and SAT reproduction inputs](previous-142/README.md)

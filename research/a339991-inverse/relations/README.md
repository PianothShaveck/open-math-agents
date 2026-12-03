# One prime cycle for A339991, A346136 and A346063

The three conjectures concern different maps in the entries of Ya-Ping Lu. They share the same two prime endpoints. Let

\[
p=\lceil (2^{8987})^{1/3}\rceil,\qquad
q=\lfloor (p^2-1)/2^{2086}\rfloor.
\]

Both numbers are prime. The first prime encountered while repeatedly halving \(p^2-1\) and rounding down is \(q\). In the reverse direction, the first prime is \(p=\lfloor(q^2-1)/2^{4815}\rfloor\). The [cycle certificate](https://github.com/PianothShaveck/open-math-agents/blob/81a67b859bfd62484457f7a80ab4320a7ed323c7/proofs/oeis-a339991.lean) checks both primality certificates and every skipped odd prefix. The prime-prefix reduction for A339991 was proposed by @ordinarybob.

| Sequence | Starting value | Consequence |
|---|---|---|
| [A339991](https://oeis.org/A339991) | \(p\) | The original map has first positive return time 10308, always above one, so \(a(p)=-1\). [Lean proof of minimality](OriginalPeriod.lean) |
| [A346136](https://oeis.org/A346136) | Prime number \(p\), at sequence index \(\pi(p)\) | The elementary step in the [OMA statement](https://lefttosolve.com/p/oeis-a346136) takes 2087 steps to reach \(q\) and 4816 to return. Its first positive return time is 6903. The trajectory never reaches a value at most 2, so the proposed stopping time is undefined at this index. |
| [A346063](https://oeis.org/A346063) | \(\pi(p)\) | The prime-index map swaps \(\pi(p)\) and \(\pi(q)\). These are distinct and greater than 1. This refutes the conjecture that every orbit reaches index 1. |

The number 6903 counts each halving. The stopping-time program in the A346136 entry increments its counter only at prime steps. It performs two such steps on every circuit and never exits.

For a Lean 4.33.1 replay, compile the standalone A339991 cycle certificate as `RootResult.lean`. Create a module `CycleData.lean` containing `import RootResult`. Expose the two OMA statement modules from the project, compile `CycleData.lean`, and then compile [PrefixOrbit.lean](PrefixOrbit.lean), [FirstReturn.lean](FirstReturn.lean) and [PrimeIndices.lean](PrimeIndices.lean). The two OMA formal statements are due to @julianibarz and @SudharsanAnimations respectively.

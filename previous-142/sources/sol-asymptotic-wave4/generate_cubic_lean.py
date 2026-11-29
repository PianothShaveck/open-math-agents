#!/usr/bin/env python3
"""Generate the stronger cubic proof from exact circuit witnesses."""

from collections import Counter
from itertools import product
from pathlib import Path

from audit_cubic import circuits, paths


def full_row(row, n):
    weights = dict(row)
    return tuple(weights.get(j, 0) for j in range(n))


def forward_weights(row):
    """Express the circuit as a linear combination of fourth differences."""
    residual = list(row)
    weights = []
    stencil = [1, -4, 6, -4, 1]
    for j in range(5):
        weights.append(residual[j])
        for i, a in enumerate(stencil):
            residual[j+i] -= weights[-1]*a
    assert not any(residual)
    return weights


def lean_array(values):
    return "#[" + ", ".join(map(str, values)) + "]"


rows = [full_row(r, 9) for r in circuits(9, 3)]
weights = {row: forward_weights(row) for row in rows}
caps = (16, 9)
global_candidates = {}
alternating_rows = []
alternating_choices = []
lines = []
for defects in product((-1, 0, 1), repeat=5):
    if not any(defects):
        continue
    rhs = {row: 72*sum(c*d for c, d in zip(weights[row], defects)) for row in rows}
    global_cuts = [row for row in rows if 16*sum(min(0, a) for a in row) >= rhs[row]]
    if global_cuts:
        global_candidates[defects] = global_cuts
    else:
        assert all(a+b == 0 for a, b in zip(defects, defects[1:]))
        for sheet in paths(2, defects):
            for row in rows:
                slack = sum(min(0, a)*caps[b] for a, b in zip(row, sheet))-rhs[row]
                if slack >= 0:
                    if row not in alternating_rows:
                        alternating_rows.append(row)
                    alternating_choices.append(alternating_rows.index(row))
                    lines.append(f"sheet case {defects} {sheet} weights={row} scaled slack={slack}")
                    break
            else:
                raise AssertionError((defects, sheet))

global_cover = []
while global_candidates:
    row, _ = Counter(row for choices in global_candidates.values() for row in choices).most_common(1)[0]
    covered = [d for d, choices in global_candidates.items() if row in choices]
    for defects in covered:
        del global_candidates[defects]
        slack = 16*sum(min(0, a) for a in row)-72*sum(c*d for c,d in zip(weights[row], defects))
        lines.append(f"uniform case {defects} weights={row} scaled slack={slack}")
    global_cover.append(row)

assert len(lines) == 240+32
assert alternating_rows
# The enumeration sees the negative phase first. The Lean table puts it second.
alternating_choices = alternating_choices[16:] + alternating_choices[:16]
Path("cubic-farkas.log").write_text(
    "Q=2, denominator=72, caps=(16,9), density=25/144\n"
    "Excludes 240 uniform-band cases and verifies 32 alternating sheet recurrences.\n"
    "Every row annihilates all degree-at-most-three polynomials. Its slack is exact in units of 1/72.\n"
    + "\n".join(lines) + "\n", encoding="utf-8")

proof = Path("../sol-asymptotic-wave3/CubicLift7_48.lean").read_text()
proof = proof.replace("Erdos142Cubic", "Erdos142CubicWaveFour")
proof = proof.replace("CubicBlock7_48", "CubicBlock25_144")
proof = proof.replace("then 4 else 3", "then 16 else 9")
proof = proof.replace("then 3 else 0", "then 9 else 0")
proof = proof.replace("Fin 8", "Fin " + str(len(alternating_rows))).replace("r < 8", "r < " + str(len(alternating_rows)))
proof = proof.replace("24 * res", "72 * res").replace("24*z", "72*z").replace("24 * z", "72 * z")
proof = proof.replace("z j < 1/6", "z j < 2/9")
proof = proof.replace("cap (b j) ≤ 4", "cap (b j) ≤ 16")
proof = proof.replace("(cap (b j) : ℝ) ≤ 4", "(cap (b j) : ℝ) ≤ 16")
proof = proof.replace("/ 48 = 7/48", "/ 144 = 25/144")
proof = proof.replace("one and minus one. The alternating", "one and minus one. The alternating")
start = proof.index("private def coeffs")
end = proof.index("\nprivate def w", start)
proof = proof[:start] + "private def coeffs : Array (Array ℤ) := #[\n  " + ",\n  ".join(
    lean_array(r) for r in alternating_rows) + "\n]\n\nprivate def choices : Array ℕ := " + lean_array(
        alternating_choices) + "\n" + proof[end:]

start = proof.index("  have hadj (j : Fin 4)")
end = proof.index("  have hpattern", start)
block = []
for j in range(5):
    left = f"z {j+4} - 4*z {j+3} + 6*z {j+2} - 4*z {j+1} + z {j}"
    block += [f"  have e{j} := hk {j}", f"  change {left} = (k {j} : ℝ) at e{j}",
              f"  have b{j} := hband {j}"]
for r, row in enumerate(global_cover):
    w = weights[row]
    bound = 16*sum(min(0, a) for a in row)
    def linear(ty):
        return " + ".join(f"({a})*(k {j} : {ty})" for j,a in enumerate(w) if a)
    assumptions = [f"e{j}" for j,a in enumerate(w) if a]
    assumptions += [f"{'hpos' if a>0 else 'hup'} {j}" for j,a in enumerate(row) if a]
    block += [f"  have cut{r} : ({bound} : ℤ) < 72*({linear('ℤ')}) := by",
              f"    have h : ({bound} : ℝ) < 72*({linear('ℝ')}) := by",
              "      linarith only [" + ", ".join(assumptions) + "]",
              f"    exact_mod_cast h"]
block += ["  have ha : k 0+k 1=0 ∧ k 1+k 2=0 ∧ k 2+k 3=0 ∧ k 3+k 4=0 := by",
          "    have first : k 0 = -1 ∨ k 0 = 0 ∨ k 0 = 1 := by omega",
          "    have next : k 1 = -1 ∨ k 1 = 0 ∨ k 1 = 1 := by omega",
          "    have mid : k 2 = -1 ∨ k 2 = 0 ∨ k 2 = 1 := by omega",
          "    have last : k 3 = -1 ∨ k 3 = 0 ∨ k 3 = 1 := by omega",
          "    rcases first with h0 | h0 | h0 <;> rcases next with h1 | h1 | h1 <;>",
          "      rcases mid with h2 | h2 | h2 <;> rcases last with h3 | h3 | h3 <;> omega",
          "  have hadj (j : Fin 4) : k ⟨j.val+1, by omega⟩ = -k ⟨j.val, by omega⟩ := by",
          "    fin_cases j",
          "    · change k 1 = -k 0; omega",
          "    · change k 2 = -k 1; omega",
          "    · change k 3 = -k 2; omega",
          "    · change k 4 = -k 3; omega"]
proof = proof[:start] + "\n".join(block) + "\n" + proof[end:]
proof = proof.replace("/-- The block lifts every nine-term", "set_option maxHeartbeats 2000000 in\n/-- The block lifts every nine-term")
Path("CubicLift25_144.lean").write_text(proof, encoding="utf-8")
print(f"Cubic lift density 25/144, {len(global_cover)} uniform separators, "
      f"{len(alternating_rows)} sheet separators, {len(lines)} exact exclusions")

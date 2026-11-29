from pathlib import Path
from textwrap import wrap
import re
import sys

root = Path('/home/miste/lefttosolve/open-math-agents')
parent = 'OeisA249609.conjecture.R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1'
name = parent + '.H2.R1'
ns = 'OMA.R_' + name.replace('.', '_')
parent_ns = 'OMA.R_' + parent.replace('.', '_')
reference = (root / 'reductions' / (parent + '.H1.R1.lean')).read_text()
source = Path('/home/miste/lefttosolve/w22-2-hits.txt').read_text().splitlines()
hits = {20: [], 21: []}
cap = int(sys.argv[1])
for record in source:
    k, r = map(int, record.split())
    if k == 20 or r < cap:
        hits[k].append(r)
use21 = bool(hits[21])
modulus = 198450 if use21 else 9450
parent_residues = [399, 443, 525, 1185, 1239, 1395, 1493, 1703, 1785, 1815]
remaining20 = [r for r in range(9450) if r % 1890 in parent_residues and r not in hits[20]]
surviving = [[r for r in range(modulus) if r % 9450 in remaining20
              and r % 1890 in group and r not in hits[21]]
             for group in (parent_residues[:3], parent_residues[3:7], parent_residues[7:])]
covered = len(hits[20]) * (modulus // 9450) + len(hits[21])
total = len(parent_residues) * (modulus // 1890)

def values(xs, indent=2):
    chunks = wrap(', '.join(map(str, xs)), width=96-indent, break_long_words=False)
    return ('\n'+' '*(indent+1)).join(chunks).join(('[' , ']')) if chunks else '[]'

header = f"""import OMAReductions.{parent_ns[4:]}
import Mathlib.Tactic

/-!
Column 20 settles {len(hits[20])} of the 50 lifts modulo 9450 for the exponent family
`3240*q + 209` in the odd branch of the parent reduction.
"""
if use21:
    header += f"""Column 21 settles another {len(hits[21])} lifts modulo 198450, for a total of {covered} of
the {total} lifts modulo 198450.
"""
header += f"""The certificates use PanPapag's periodic-column lemma (PR 5614) and the
digitwise long division and xor folds of the neighboring even branch.
-/

namespace {ns}

"""
start = reference.index('open OMA.')
end = reference.index('private def residues20')
body = reference[start:end]
s = header + body + f'private def residues20 : List ℕ :=\n  {values(hits[20])}\n\n'
s += reference[reference.index('set_option maxRecDepth',end):reference.index('private def remaining1')]
if use21:
    coeff = [1]
    for column in range(21):
        coeff = [(coeff[i-1] if i else 0) - column*(coeff[i] if i < len(coeff) else 0)
                 for i in range(len(coeff)+1)]
    digits = []
    for i, c in enumerate(coeff):
        if c < 0:
            coeff[i+1] -= 1
        digits.append(('true' if c < 0 else 'false', c % 2**64))
    s += 'private def digits21 : List (Bool × ℕ) :=\n'
    s += '  [' + ',\n   '.join(f'({b}, {c})' for b, c in digits) + ']\n\n'
    falling20 = reference[reference.index('set_option maxRecDepth',end):reference.index('private def checkResidues')]
    falling21 = falling20.replace('falling20', 'falling21').replace('digits20', 'digits21')
    falling21 = falling21.replace('1152921504606846976', '18446744073709551616').replace('descFactorial 20', 'descFactorial 21')
    expanded = '0'
    for b, c in reversed(digits):
        expanded = f'({"high" if b == "true" else "low"} {expanded} {c})'
    s += falling21[:falling21.index('    _ = (')] + '\n'.join(wrap(f'    _ = {expanded} := rfl',
         width=105, subsequent_indent='        ', break_long_words=False)) + '\n' + falling21[falling21.index('    _ = _ := by'):]
    # Prove closed batches independently so the kernel does not retain all
    # intermediate numerical normal forms together.
    batches = []
    for r in hits[21]:
        cost = r + 1000
        if not batches or sum(batches[-1]) + 1000 * len(batches[-1]) + cost > 24000:
            batches.append([])
        batches[-1].append(r)
    s += '-- Each batch is checked in a separate lemma to bound peak kernel memory.\n'
    for i, batch in enumerate(batches):
        j = (3240*max(batch)+208).bit_length()-3
        s += f"""set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem check21_{i+1} :
    checkResidues {j} 64 194896477400625 digits21 {batch} = true := by
  decide +kernel

"""
    s += 'private def batches21 : List (List ℕ) :=\n  [' + ',\n   '.join(str(b) for b in batches) + ']\n\n'
    s += """private def residues21 : List ℕ := batches21.flatten

set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem parity21 (r : ℕ) (hr : r ∈ residues21) :
    (Nat.digits 2 (digits21.foldr (divisionStep (3240*r+209-64) 64 194896477400625) (0, 0)).2).count 1 % 2 = 0 := by
  obtain ⟨batch, hbatch, hrow⟩ := List.mem_flatten.mp hr
  simp only [batches21, List.mem_cons, List.not_mem_nil, or_false] at hbatch
"""
    all_rfl = wrap(' | '.join(['rfl'] * len(batches)), width=76)
    s += '  rcases hbatch with ' + '\n    '.join(all_rfl) + '\n'
    s += ''.join(f'  · exact checkResidues_sound check21_{i+1} r hrow\n' for i in range(len(batches))) + '\n'
    s += """set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem hit21 (q : ℕ) (hr : q % 198450 ∈ residues21) :
    OeisA249609.isEvil ((2^(3240*q+209)).choose 21) = true := by
  refine certifyColumn (t:=64) (d:=194896477400625) (l:=321489000) (z:=18) (ds:=digits21)
    (by decide) (by decide) ?_ (by decide) ?_ (by decide) (by decide)
    (by decide) hr parity21
  · rw [show 321489000 = 3061800 * 105 by decide, pow_mul, Nat.pow_mod]
    decide +kernel
  · intro w
    rw [pow_add]
    exact falling21 (2^w) (2^64) (by positivity) (by decide)

"""
s += f'private def remaining20 : List ℕ :=\n  {values(remaining20)}\n\n'
s += f"""private theorem coverage20 (q : ℕ)
    (hq : q % 1890 ∈ ({parent_residues} : List ℕ)) :
    q % 9450 ∈ residues20 ∨ q % 9450 ∈ remaining20 := by
  have finite : ∀ i : Fin 5, ∀ s ∈ ({parent_residues} : List ℕ),
      s + 1890*i.val ∈ residues20 ∨ s + 1890*i.val ∈ remaining20 := by decide +kernel
  have h := finite ⟨(q/1890)%5, Nat.mod_lt _ (by decide)⟩ (q%1890) hq
  dsimp only at h
  rwa [show q%1890 + 1890*((q/1890)%5) = q%9450 by omega] at h

"""
for i, residual in enumerate(surviving, 1):
    s += f'private def remaining{i} : List ℕ :=\n  {values(residual)}\n\n'
if use21:
    s += """set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem coverage21 (q : ℕ) (hq : q % 9450 ∈ remaining20) :
    q % 198450 ∈ residues21 ∨ q % 198450 ∈ remaining1 ∨
      q % 198450 ∈ remaining2 ∨ q % 198450 ∈ remaining3 := by
  have finite : ∀ i : Fin 21, ∀ s ∈ remaining20,
      s + 9450*i.val ∈ residues21 ∨ s + 9450*i.val ∈ remaining1 ∨
        s + 9450*i.val ∈ remaining2 ∨ s + 9450*i.val ∈ remaining3 := by decide +kernel
  have h := finite ⟨(q/9450)%21, Nat.mod_lt _ (by decide)⟩ (q%9450) hq
  dsimp only at h
  rwa [show q%9450 + 9450*((q/9450)%21) = q%198450 by omega] at h

"""
for i in range(1, 4):
    s += f"""def H{i} : Prop :=
  ∀ q : ℕ, q % {modulus} ∈ remaining{i} →
    ∃ k ∈ List.range' 1 (2 ^ (3240*q+209)),
      OeisA249609.isEvil ((2 ^ (3240*q+209)).choose k) = true

"""
s += f"""theorem main : H1 → H2 → H3 → {parent_ns}.H2 := by
  intro h1 h2 h3 q hq
  have hb : 32 ≤ 2^(3240*q+209) :=
    Nat.pow_le_pow_right (by decide : 0 < 2) (show 5 ≤ 3240*q+209 by omega)
  rcases coverage20 q hq with h | h
  · exact witness _ 20 (by decide) (by omega) (hit20 q h)
"""
if use21:
    s += """  rcases coverage21 q h with h21 | hr | hr | hr
  · exact witness _ 21 (by decide) (by omega) (hit21 q h21)
"""
if not use21:
    s += """  have split : ∀ r ∈ remaining20, r ∈ remaining1 ∨ r ∈ remaining2 ∨ r ∈ remaining3 := by
    decide +kernel
  rcases split _ h with hr | hr | hr
"""
s += """  · exact h1 q hr
  · exact h2 q hr
  · exact h3 q hr

"""
s += 'end ' + ns + '\n'
output = root / 'reductions' / (name + '.lean') if 'install' in sys.argv else Path(f'/tmp/w22-2-{cap}.lean')
output.write_text(s)
print(f'{len(hits[20])} column 20; {len(hits[21])} column 21; {covered}/{total} settled; residual group sizes {list(map(len, surviving))}')
print(output)
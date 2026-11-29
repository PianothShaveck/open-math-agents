from pathlib import Path

file = Path('/home/miste/lefttosolve/open-math-agents/reductions/OeisA249609.conjecture.R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.R1.H2.R1.lean')
source = file.read_text()
before = [
    '(v / base) ^^^ (v % base)',
    'rw [Nat.shiftLeft_eq, Nat.one_mul, ih, xor_weight]',
]
after = [
    '(v >>> (8 * 2^j)) ^^^ (v &&& (base - 1))',
    'rw [Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, Nat.one_mul,\n      Nat.and_two_pow_sub_one_eq_mod, ih, xor_weight]',
]
for old, new in zip(before, after):
    assert source.count(old) == 1
    source = source.replace(old, new)
file.write_text(source)
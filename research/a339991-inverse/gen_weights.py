"""Convert the verified byte table into closed Lean numerals for independent kernel checks."""
from pathlib import Path
import sys

root = Path(__file__).resolve().parent
data = Path(sys.argv[1]).read_bytes()
assert len(data) == 255255


def build(first, size, indent):
    if size == 1:
        value = int.from_bytes(data[first * 1024:(first + 1) * 1024], "little")
        return " " * indent + hex(value)
    mid = first + size // 2
    prefix = " " * indent
    return (prefix + f"if n < {mid} then\n" + build(first, size // 2, indent + 2)
            + "\n" + prefix + "else\n" + build(mid, size // 2, indent + 2))


module = """import Std
namespace A339991Basin

private def packed (n : Nat) : Nat :=
""" + build(0, 256, 2) + """

def weight (r : Nat) := (packed (r/1024) >>> (8*(r%1024)))%256

def period : Nat := 255255

def certifiedOdd (x : Nat) : Bool :=
  x%3 == 0 || x%5 == 0 || x%7 == 0 || x%11 == 0 || x%13 == 0 || x%17 == 0

def step (h : Nat → Nat) (r : Nat) : Nat :=
  h ((2*r)%period) + (if certifiedOdd (2*r+1) then h ((2*r+1)%period) else 0)

def localBound (r : Nat) : Bool := 4*weight r ≤ step (step (step weight)) r

theorem weight_le (r : Nat) : weight r ≤ 255 := Nat.le_of_lt_succ (Nat.mod_lt _ (by decide))
theorem seed_weight : weight 183202 = 152 := by decide +kernel
end A339991Basin
"""
(root / "Weights.lean").write_text(module, encoding="utf-8")

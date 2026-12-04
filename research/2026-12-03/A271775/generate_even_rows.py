"""Generate bounded witnesses for the two small even complements."""

from array import array
from math import isqrt
from pathlib import Path


RES7 = {0, 3, 5, 6}
RES8 = {1, 2, 3, 5, 6}
OFFSETS = range(1, 56, 2)


def limit(mode, u):
    term = 4*u if mode == "twice" else u
    gaps = [
        d for d in range(15)
        if (term-d**4) % 7 in RES7
        and (d % 2 == 1 if mode == "twice" else (term-d**4) % 8 in RES8)
    ]
    return (26*gaps[1]**4+3)//4 if mode == "twice" else 26*gaps[1]**4


def pair_table(limit):
    missing = 65535
    first = array("H", [missing]) * (limit+1)
    second = array("H", [missing]) * (limit+1)
    for z in range(isqrt(limit//2)+1):
        for w in range(z, isqrt(limit-z*z)+1):
            r = z*z + w*w
            if first[r] == missing:
                first[r] = z
            elif second[r] == missing:
                second[r] = z
    return first, second


def pack(coords):
    if not all(0 <= x < 1024 for x in coords):
        raise ValueError(f"tuple outside packing range: {coords}")
    return sum(x << (10*i) for i, x in enumerate(coords))


def two(n, table):
    witnesses = []
    for d in range(isqrt(isqrt(n))+1):
        g = d*d
        for y in range((isqrt(2*n-g*g)-g)//2, -1, -1):
            x = y+g
            rem = n-x*x-y*y
            for record in table:
                z = record[rem]
                if z <= y:
                    w = isqrt(rem-z*z)
                    witnesses.append(pack((x,y,z,w,d)))
                    if len(witnesses) == 2:
                        return tuple(witnesses)
    raise ValueError(f"index lacks two witnesses: {n}")


def generate(mode, factor, seeds, seed_term, cut_term, table):
    names = [f"{mode}Block{r}" for r in OFFSETS]
    lines = ["import MultiplicityEvenCheck", "", "namespace A271775.Multiplicity",
             "", "set_option maxHeartbeats 0", "set_option maxRecDepth 32000", ""]
    total = 0
    for name, r in zip(names, OFFSETS):
        pairs = [(0, 0) if u in seeds else two(factor*u, table)
                 for u in range(r, limit(mode, r), 56)]
        total += len(pairs)
        content = [f"({a},{b})" for a, b in pairs]
        lines.append(f"private def {name} : WitnessBlock := ({r},[")
        lines.extend("  " + ",".join(content[i:i+4]) + ("," if i+4 < len(content) else "")
                     for i in range(0, len(content), 4))
        lines.extend(("])", "", f"private theorem {name}_valid :",
                      f"    checkBlock {factor} {cut_term} {seed_term} {name} = true := by decide +kernel", ""))
    lines.extend((f"private def {mode}Rows : List WitnessBlock := [" + ",".join(names) + "]", "",
                  f"private theorem {mode}Keys : {mode}Rows.map Prod.fst = oddOffsets := by decide +kernel",
                  "", f"private theorem {mode}Valid :",
                  f"    {mode}Rows.all (checkBlock {factor} {cut_term} {seed_term}) = true := by",
                  "  simp only [" + f"{mode}Rows,List.all_cons,List.all_nil," + ",".join(
                      f"{name}_valid" for name in names) + ",Bool.and_self]", ""))
    covered = "evenOddCovered" if mode == "twice" else "evenDoubleCovered"
    progresses = "even_odd_progressions_iff" if mode == "twice" else "even_double_progressions_iff"
    necessary = "u ≠ 23" if mode == "twice" else "u ∉ eightCores"
    lines.extend((f"theorem {mode}_finite_nonseeds {{u : ℕ}} (hu : Odd u) (hb : ¬{covered} u)",
                  f"    (hs : {necessary}) : 2 ≤ Nat.card (OrderedFourSquares.Rep ({factor}*u)) := by",
                  f"  exact complete_even_rows {mode}Keys {mode}Valid (({progresses} hu).mpr hb) "
                  + ("(by simpa using hs)" if mode == "twice" else "hs"), "",
                  f"#print axioms {mode}_finite_nonseeds", "", "end A271775.Multiplicity", ""))
    return total, "\n".join(lines)


def main():
    root = Path(__file__).parent
    data = (
        ("twice", 2, {23}, "[23]", "evenOddCut", "MultiplicityTwiceWitnesses.lean"),
        ("eight", 8, {1,3,7,15,31,47,79}, "eightCores", "evenDoubleCut", "MultiplicityEightWitnesses.lean"),
    )
    biggest = max(factor*limit(mode, r) for mode, factor, *_ in data for r in OFFSETS)
    table = pair_table(biggest)
    for mode, factor, seeds, seed_term, cut_term, name in data:
        n, out = generate(mode, factor, seeds, seed_term, cut_term, table)
        (root/name).write_text(out, encoding="utf-8")
        print(f"{mode}: {n} cores")


if __name__ == "__main__":
    main()

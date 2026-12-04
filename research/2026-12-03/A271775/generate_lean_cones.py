"""Generate the Lean certificates for the stronger scales 7 and 9."""

from itertools import product
from pathlib import Path

from geometry import FACES, dot, matrices, subdivide


def cover(q, k, matrix, tri, s, t):
    images = [tuple(dot(row, v) for row in matrix) for v in tri]
    for sign in (-1, 1):
        bounds = [k * (s*x + sign*(y+t*z)) for x, y, z in images]
        if any(b < 0 for b in bounds):
            return False
        if any(q*q*dot(tri[i], tri[j]) > bounds[i]*bounds[j]
               for i in range(3) for j in range(i, 3)):
            return False
    return True


def cells(q, k, choices, vectors, faces):
    masks = tuple(
        frozenset(i for i, v in enumerate(vectors)
                  if all(dot(row, v) % q == 0 for row in matrix))
        for matrix, _, _ in choices
    )
    output = {}

    def visit(tri, face, depth, code):
        covered = set()
        selected = []
        legal = [
            i for i, (matrix, s, t) in enumerate(choices)
            if masks[i] and cover(q, k, matrix, tri, s, t)
        ]
        while legal:
            i = max(legal, key=lambda j: len(masks[j] - covered))
            if masks[i] <= covered:
                break
            covered.update(masks[i])
            selected.append(choices[i])
        if len(covered) == len(vectors):
            output[face, depth, code] = tri, selected
            return
        if depth == 7:
            raise RuntimeError(f"uncovered triangle at q={q}: {tri}")
        for j, child in enumerate(subdivide(tri)):
            visit(child, face, depth + 1, 4*code + j)

    for f, tri in enumerate(faces):
        visit(tri, f, 0, 0)
    return output


def lean_tuple(parts):
    return "(" + ",".join(map(str, parts)) + ")"


def lean_mat(m):
    return lean_tuple(lean_tuple(row) for row in m)


def lean_choice(choice):
    matrix, s, t = choice
    return lean_tuple((lean_mat(matrix), s, t))


def lean_lin(row):
    summands = [f"({a})*{v}" for a, v in zip(row, "abc") if a]
    return "(" + "+".join(summands or ["0"]) + ")"


def combination(a, b, c, signs):
    s, t, u = signs
    return tuple(s*x + t*y + u*z for x, y, z in zip(a, b, c))


def emit_cones(leaves, name, free):
    leaf_names = {key: f"{name}Piece{i}" for i, key in enumerate(leaves)}
    piece_type = "FreePiece" if free else "ModularPiece"
    output = []
    for key, leaf in leaves.items():
        tri, choices = leaf
        rotations = lean_choice(choices[0]) if free else "[" + ",".join(map(lean_choice, choices)) + "]"
        output.append(f"private def {leaf_names[key]} : {piece_type} := ({lean_mat(tri)},{rotations})")
    output.extend(("", f"def {name} : List {piece_type} := [" + ",".join(leaf_names.values()) + "]", ""))
    if free:
        output.extend((f"theorem cone_{name} (a b c : ℤ) (ha : 0 ≤ a) (hc : 0 ≤ c) (hcb : c ≤ b) :",
                       f"    ∃ t ∈ {name}, Cone t.1 (a,b,c) := by", "  by_cases hab : b ≤ a", "  ·"))
    else:
        output.extend((f"theorem cone_{name} (a b c : ℤ) (hc : 0 ≤ c) (hcb : c ≤ b) (hba : b ≤ a) :",
                       f"    ∃ t ∈ {name}, Cone t.1 (a,b,c) := by"))

    def descend(f, d, code, coeff, level):
        indent = " " * level
        key = f, d, code
        if key in leaves:
            cell = leaf_names[key]
            vecs = ",".join(map(lean_lin, coeff))
            output.extend((
                indent + f"refine ⟨{cell},by decide +kernel,{vecs},{1 << d},"
                + "by omega,by omega,by omega,by decide,?_⟩",
                indent + f"ext <;> dsimp [{cell},scale,mix] <;> ring",
            ))
            return
        for j, e in enumerate(coeff):
            o, p = coeff[(j+1) % 3], coeff[(j+2) % 3]
            diag = combination(e, o, p, (1, -1, -1))
            next_weights = (diag, tuple(2*x for x in p), tuple(2*x for x in o))
            output.extend((indent + f"by_cases h{d}_{j} : 0 ≤ {lean_lin(diag)}", indent + "·"))
            descend(f, d+1, 4*code+j, next_weights, level+2)
        center = tuple(combination(*coeff, sig) for sig in ((-1, 1, 1), (1, -1, 1), (1, 1, -1)))
        descend(f, d+1, 4*code+3, center, level)

    descend(0, 0, 0, ((1,-1,0),(0,1,-1),(0,0,1)), 4 if free else 2)
    if free:
        output.extend(("  · by_cases hac : c ≤ a", "    ·"))
        descend(1, 0, 0, ((-1,1,0),(1,0,-1),(0,0,1)), 6)
        output.append("    ·")
        descend(2, 0, 0, ((0,1,-1),(-1,0,1),(1,0,0)), 6)
    return output


def main():
    choices9 = list(product(matrices(9), (-1, 1), (-1, 1)))
    perms7 = sorted({(m[i], m[(i+1) % 3], m[(i+2) % 3])
                     for m in matrices(7) for i in range(3)})
    choices7 = list(product(perms7, (-1, 1), (-1, 1)))
    residues = [v for v in product(range(7), repeat=3) if dot(v, v) % 7 in {0, 3, 5, 6}]
    q9 = cells(9, 3, choices9, [(0, 0, 0)], FACES)
    q7 = cells(7, 5, choices7, residues, FACES[:1])
    layout = [
        "import MultiplicityCones",
        "",
        "namespace A271775.Geometry.Multiplicity",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 32000",
        "",
        "abbrev Choice := Mat × ℤ × ℤ",
        "abbrev FreePiece := Tri × Choice",
        "abbrev ModularPiece := Tri × List Choice",
        "",
        *emit_cones(q9, "freePieces", True),
        "",
        *emit_cones(q7, "modularPieces", False),
        "",
        "end A271775.Geometry.Multiplicity",
    ]
    path = Path(__file__).with_name("MultiplicityConeData.lean")
    path.write_text("\n".join(layout) + "\n", encoding="utf-8")
    print(f"{len(q9)} free pieces, {len(q7)} modular pieces, "
          f"{sum(len(choices) for _, choices in q7.values())} modular choices")


if __name__ == "__main__":
    main()

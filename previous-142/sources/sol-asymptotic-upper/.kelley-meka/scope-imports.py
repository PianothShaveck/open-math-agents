from pathlib import Path
src = Path(".kelley-meka/src/ErdosProblems/Erdos140")
imports = {
    "Endpoint": ["Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics",
                 "Mathlib.Combinatorics.Additive.AP.Three.Defs",
                 "Mathlib.Tactic"],
    "BohrBasic": ["Mathlib.Analysis.Normed.Group.AddCircle", "Mathlib.Algebra.Field.ZMod",
                  "Mathlib.Tactic"],
    "Sifting": ["Mathlib.Algebra.Order.Chebyshev", "Mathlib.Tactic"],
}
for name, selected in imports.items():
    file = src / (name + ".lean")
    text = file.read_text()
    file.write_text(text.replace("import Mathlib\n", "".join(f"import {m}\n" for m in selected)))

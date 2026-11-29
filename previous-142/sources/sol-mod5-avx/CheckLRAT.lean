import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

open Std.Sat
open Std.Tactic.BVDecide.LRAT

def parseDimacs (s : String) : CNF Nat := Id.run do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in s.splitOn "\n" do
    let t := line.trimAscii.toString
    if t.isEmpty || t.startsWith "c" || t.startsWith "p" then
      continue
    let mut cl : CNF.Clause Nat := []
    for tok in t.splitOn " " do
      let tok := tok.trimAscii.toString
      if tok.isEmpty then continue
      match tok.toInt? with
      | some 0 => break
      | some n =>
        if n > 0 then cl := (n.natAbs - 1, true) :: cl
        else cl := (n.natAbs - 1, false) :: cl
      | none => continue
    clauses := clauses.push cl.reverse
  return { clauses }

def main (args : List String) : IO Unit := do
  for base in args do
    let cnfPath := base ++ ".cnf"
    let lratPath := base ++ ".lrat"
    let t0 ← IO.monoMsNow
    let cnfStr ← IO.FS.readFile cnfPath
    let cnf := parseDimacs cnfStr
    let lratBytes ← IO.FS.readBinFile lratPath
    match parseLRATProof lratBytes with
    | .error err =>
      IO.println s!"{base}: PARSE_ERROR {err}"
    | .ok proof =>
      let ok := check proof cnf
      let t1 ← IO.monoMsNow
      IO.println s!"{base}: clauses={cnf.clauses.size} actions={proof.size} check={ok} time={t1 - t0}ms"

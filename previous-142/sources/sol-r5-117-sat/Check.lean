import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

open Std.Sat
open Std.Tactic.BVDecide.LRAT

private def parseDimacs (s : String) : Except String (Nat × CNF Nat) := do
  let mut header : Option (Nat × Nat) := none
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in s.splitOn "\n" do
    let t := line.trimAscii.toString
    if t.isEmpty || t.startsWith "c" then continue
    let words := (t.splitOn " ").filter (!·.isEmpty)
    if header.isNone then
      match words with
      | ["p", "cnf", v, c] =>
        match v.toNat?, c.toNat? with
        | some v, some c => header := some (v, c)
        | _, _ => throw "Invalid DIMACS dimensions"
      | _ => throw "Missing DIMACS header"
    else
      let some (n, _) := header | throw "Missing DIMACS header"
      let "0" :: lits := words.reverse | throw "Clause must end with 0"
      let mut clause : CNF.Clause Nat := []
      for tok in lits do
        let some i := tok.toInt? | throw s!"Invalid literal {tok}"
        if i == 0 || i.natAbs > n then throw s!"Out-of-range literal {i}"
        clause := (i.natAbs - 1, i > 0) :: clause
      clauses := clauses.push clause
  let some (n, count) := header | throw "Missing DIMACS header"
  if clauses.size != count then throw "Incorrect DIMACS clause count"
  return (n, { clauses })

private def cubeUnits (cube : CNF.Clause Nat) : CNF Nat :=
  { clauses := (cube.map fun literal => [literal]).toArray }

private def negateCube (cube : CNF.Clause Nat) : CNF.Clause Nat :=
  cube.map fun (v, b) => (v, !b)

private def blockedCubes (cubes : List (CNF.Clause Nat)) : CNF Nat :=
  { clauses := (cubes.map negateCube).toArray }

private theorem negateCube_eval (a : Nat → Bool) (cube : CNF.Clause Nat) :
    (negateCube cube).eval a = !(cubeUnits cube).eval a := by
  induction cube with
  | nil => simp [negateCube, cubeUnits, CNF.eval]
  | cons l rest ih =>
    rcases l with ⟨v, b⟩
    simp only [cubeUnits, CNF.eval, List.map_cons, List.all_toArray, List.all_cons,
      CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false] at ih ⊢
    simp only [negateCube, List.map_cons, CNF.Clause.eval_cons]
    simp only [negateCube] at ih
    rw [ih]
    cases a v <;> cases b <;> rfl

theorem unsat_of_cubes (root : CNF Nat) (cubes : List (CNF.Clause Nat))
    (cover : (blockedCubes cubes).Unsat)
    (branches : ∀ c ∈ cubes, (root ++ cubeUnits c).Unsat) : root.Unsat := by
  intro a
  cases hroot : root.eval a with
  | false => rfl
  | true =>
    have hc := cover a
    simp only [blockedCubes, CNF.eval, List.all_toArray, List.all_map,
      List.all_eq_false, Function.comp_apply] at hc
    obtain ⟨c, hmem, hfalse⟩ := hc
    have hsat : (cubeUnits c).eval a = true := by
      simpa [negateCube_eval] using hfalse
    have hu := branches c hmem a
    simp [hroot, hsat] at hu

private def cubeConflict (left right : CNF.Clause Nat) : Bool :=
  left.any (fun (v, b) => right.contains (v, !b))

private def disjointCubes : List (CNF.Clause Nat) → Bool
  | [] => true
  | cube :: rest => rest.all (cubeConflict cube) && disjointCubes rest

private theorem cubeConflict_sound (left right : CNF.Clause Nat) (h : cubeConflict left right)
    (a : Nat → Bool) (hl : (cubeUnits left).eval a = true)
    (hr : (cubeUnits right).eval a = true) : False := by
  obtain ⟨⟨v, b⟩, hleft, hright⟩ := List.any_eq_true.mp h
  have hrmem : (v, !b) ∈ right := by simpa using hright
  have hunit (cube : CNF.Clause Nat) (hc : (cubeUnits cube).eval a = true) :
      ∀ lit ∈ cube, a lit.1 = lit.2 := by
    simpa [cubeUnits, CNF.eval, List.all_eq_true] using hc
  have h1 := hunit left hl (v, b) hleft
  have h2 := hunit right hr (v, !b) hrmem
  cases b <;> simp_all

theorem disjointCubes_sound (cubes : List (CNF.Clause Nat)) (h : disjointCubes cubes) :
    cubes.Pairwise (fun left right => ∀ a, (cubeUnits left).eval a = true →
      (cubeUnits right).eval a = true → False) := by
  induction cubes with
  | nil => exact .nil
  | cons cube rest ih =>
    simp only [disjointCubes, Bool.and_eq_true] at h
    exact .cons (fun other member => cubeConflict_sound cube other (List.all_eq_true.mp h.1 other member))
      (ih h.2)

private def parseCubes (s : String) (n : Nat) : Except String (List (CNF.Clause Nat)) := do
  let mut cubes := []
  for line in s.splitOn "\n" do
    let line := line.trimAscii.toString
    if line.isEmpty then continue
    let "0" :: xs := ((line.splitOn " ").filter (!·.isEmpty)).reverse
      | throw "Cube must end with 0"
    let mut cube := []
    for tok in xs do
      let some i := tok.toInt? | throw s!"Invalid cube literal {tok}"
      if i == 0 || i.natAbs > n then throw s!"Out-of-range cube literal {i}"
      let v := i.natAbs - 1
      if cube.any (fun l : Nat × Bool => l.1 == v) then
        throw s!"Repeated cube variable {v + 1}"
      cube := (v, i > 0) :: cube
    cubes := cube.reverse :: cubes
  if cubes.isEmpty then throw "Expected at least one cube"
  return cubes.reverse

private def readCNF (path : String) : IO (Nat × CNF Nat) := do
  let input ← IO.FS.readFile path
  match parseDimacs input with
  | .ok formula => return formula
  | .error message => throw <| IO.userError s!"{path}: {message}"

open Std.Tactic.BVDecide.LRAT.Internal
open Std.Internal.Parsec

/-- Interleave the binary parser with the standard formula checker, retaining only the current action. -/
private def streamBinary (f : DefaultFormula n) (it : ByteArray.Iterator) (steps : Nat) :
    Nat → Except String (Nat × Result)
  | 0 => .ok (steps, .outOfProof)
  | fuel + 1 =>
    if !it.hasNext then
      .ok (steps, .outOfProof)
    else
      match Parser.Binary.parseAction it with
      | .error offset err => .error s!"offset {offset.pos}: {err}"
      | .success next action =>
        match intActionToDefaultClauseAction n action with
        | none => streamBinary f next (steps + 1) fuel
        | some (.addEmpty _ hints) =>
          let (_, ok) := Formula.performRupAdd f Clause.empty hints
          .ok (steps + 1, if ok then .success else .rupFailure)
        | some (.addRup _ c hints) =>
          let (f', ok) := Formula.performRupAdd f c hints
          if ok then streamBinary f' next (steps + 1) fuel
          else .ok (steps + 1, .rupFailure)
        | some (.addRat _ c pivot rupHints ratHints) =>
          if pivot ∈ Clause.toList c then
            let (f', ok) := Formula.performRatAdd f c pivot rupHints ratHints
            if ok then streamBinary f' next (steps + 1) fuel
            else .ok (steps + 1, .rupFailure)
          else streamBinary f next (steps + 1) fuel
        | some (.del ids) => streamBinary (Formula.delete f ids) next (steps + 1) fuel

private theorem streamBinary_sound (f : DefaultFormula n) (it : ByteArray.Iterator)
    (steps fuel count : Nat) (h1 : Formula.ReadyForRupAdd f) (h2 : Formula.ReadyForRatAdd f)
    (h : streamBinary f it steps fuel = .ok (count, .success)) :
    Unsatisfiable (PosFin n) f := by
  fun_induction streamBinary generalizing count
  case case5 =>
    rename_i f _ _ _ _ _ _ _ _ hints _ _ ok hperform
    apply addEmptyCaseSound (rupHints := hints)
    · exact h1
    · have hok : ok = true := by cases ok <;> simp_all
      simpa [hperform] using hok
  case case6 => grind [Unsatisfiable, Liff]
  case case8 => grind [Equisat, Clause.limplies_iff_mem]
  case case11 ih =>
    intro a ha
    apply ih count (by grind) (by grind) h a
    apply Formula.limplies_delete
    exact ha
  all_goals simp_all

private def verifyBinary (cnf : CNF Nat) (bytes : ByteArray) : Except String (Nat × Result) :=
  streamBinary (CNF.convertLRAT cnf) bytes.iter 0 bytes.size

theorem verifyBinary_sound (cnf : CNF Nat) (bytes : ByteArray) (count : Nat)
    (h : verifyBinary cnf bytes = .ok (count, .success)) : cnf.Unsat := by
  apply CNF.unsat_of_convertLRAT_unsat
  exact streamBinary_sound _ _ _ _ _ (CNF.convertLRAT_readyForRupAdd cnf)
    (CNF.convertLRAT_readyForRatAdd cnf) h

theorem unsat_of_binary_cubes (root : CNF Nat) (cubes : List (CNF.Clause Nat))
    (cover : ByteArray) (coverActions : Nat)
    (hcover : verifyBinary (blockedCubes cubes) cover = .ok (coverActions, .success))
    (hbranches : ∀ c ∈ cubes, ∃ bytes count,
      verifyBinary (root ++ cubeUnits c) bytes = .ok (count, .success)) :
    root.Unsat := by
  apply unsat_of_cubes root cubes (verifyBinary_sound _ _ _ hcover)
  intro cube member
  obtain ⟨bytes, count, success⟩ := hbranches cube member
  exact verifyBinary_sound _ bytes count success

private def verify (name : String) (cnf : CNF Nat) (path : String) : IO Bool := do
  let start ← IO.monoMsNow
  let input ← IO.FS.readBinFile path
  let (count, ok) ←
    if input[0]?.getD 0 == 'a'.toUInt8 || input[0]?.getD 0 == 'd'.toUInt8 then
      match verifyBinary cnf input with
      | .ok (count, result) => pure (count, decide (result = .success))
      | .error message => throw <| IO.userError s!"{path}: {message}"
    else
      match parseLRATProof input with
      | .ok proof => pure (proof.size, check proof cnf)
      | .error message => throw <| IO.userError s!"{path}: {message}"
  let elapsed := (← IO.monoMsNow) - start
  IO.println s!"{name} {path}: {cnf.clauses.size} clauses, {count} actions, check={ok}, {elapsed} ms"
  return ok

private def verifyCubes (rootPath cubePath coverPath : String)
    (certificates : Option (List String)) : IO UInt32 := do
  let (n, root) ← readCNF rootPath
  let input ← IO.FS.readFile cubePath
  let cubes ← match parseCubes input n with
    | .ok cubes => pure cubes
    | .error message => throw <| IO.userError s!"{cubePath}: {message}"
  unless disjointCubes cubes do
    IO.eprintln s!"{cubePath}: cubes overlap"
    return 1
  unless ← verify s!"{rootPath} cover" (blockedCubes cubes) coverPath do return 1
  let some proofs := certificates | return 0
  if proofs.length != cubes.length then
    throw <| IO.userError "Expected one LRAT proof per cube"
  for ((cube, proof), i) in (cubes.zip proofs).zipIdx do
    unless ← verify s!"{rootPath} cube {i}" (root ++ cubeUnits cube) proof do return 1
  IO.println s!"{rootPath}: verified UNSAT using {cubes.length} disjoint covering cubes"
  return 0

def main (args : List String) : IO UInt32 := do
  try
    match args with
    | ["--cover", root, units, cover] => verifyCubes root units cover none
    | "--cubes" :: root :: units :: cover :: proofs => verifyCubes root units cover (some proofs)
    | [cnfPath, lratPath] =>
      let (_, cnf) ← readCNF cnfPath
      return if ← verify cnfPath cnf lratPath then 0 else 1
    | _ =>
      throw <| IO.userError "usage: check formula.cnf certificate.lrat | check --cover root.cnf cubes.units cover.lrat | check --cubes root.cnf cubes.units cover.lrat cube0.lrat ..."
  catch e =>
    IO.eprintln e.toString
    return 2

#print axioms unsat_of_cubes

#print axioms verifyBinary_sound
#print axioms unsat_of_binary_cubes
#print axioms disjointCubes_sound

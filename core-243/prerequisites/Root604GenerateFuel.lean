import Mathlib
namespace Seed604
def seedF (O : List ℕ) : Bool := O.any (fun q => q % 3 == 2 && q % (2^34) == 1)
end Seed604
namespace Root604Fr
-- Section 1. The checks, as functions that the kernel evaluates cheaply (recursors and binary operations on
-- numerals; small bodies, so that little is copied at each step).

/-- The odd primes below 1000. -/
def PL : List ℕ := [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593, 599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701, 709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827, 829, 839, 853, 857, 859, 863, 877, 881, 883, 887, 907, 911, 919, 929, 937, 941, 947, 953, 967, 971, 977, 983, 991, 997]

/-- The product of the odd primes below 1000. -/
def PR : ℕ := 9795170322499541715631254099103190523061986195294684111941302664484333158189935330925975824394741160798114779557718009574594764862607633364146141495426324511681365696202008969571005479130696817479735741878598360836121705033559258113830566567596244424494957446078594154339948437568719759669451984047452774875193203553016918293330341769600505817958950019952247532601649874771492996567334907402659237040290603945562955

/-- `powModF v f b e` is `b ^ e % v` when `e < 256 ^ f`. -/
def powModF (v : ℕ) (f b e : ℕ) : ℕ :=
  Nat.rec (motive := fun _ => ℕ → ℕ) (fun _ => Nat.mod 1 v)
    (fun _ ih e => Nat.mod (Nat.mul (Nat.pow (ih (Nat.div e 256)) 256) (Nat.pow b (Nat.mod e 256))) v) f e

/-- Membership in a list, as a computation on numerals. -/
def memF (v : ℕ) (l : List ℕ) : Bool :=
  List.rec (motive := fun _ => Bool) false (fun x _ ih => cond (Nat.beq v x) true ih) l

/-- The number `v` has a proper divisor in the list `L`. -/
def compL (v : ℕ) (L : List ℕ) : Bool :=
  List.rec (motive := fun _ => Bool) false
    (fun q _ ih => cond (Nat.beq (Nat.mod v q) 0) (cond (Nat.blt q v) true ih) ih) L

/-- Fermat's test to the base 3 fails for the number `v` below `2 ^ 64`. -/
def fermatF (v : ℕ) : Bool :=
  cond (Nat.blt v 18446744073709551616) (cond (Nat.beq (powModF v 8 3 (Nat.pred v)) 1) false true) false

/-- A certificate that the number `v` is not prime. -/
def compF (v : ℕ) : Bool :=
  cond (Nat.ble v 997) (compL v [3, 5, 7, 11, 13, 17, 19, 23, 29, 31])
    (cond (Nat.beq (Nat.gcd v PR) 1) (fermatF v) true)

/-- A candidate that needs no attention: certainly not prime, or one of the excluded primes. -/
def deadF (v : ℕ) : Bool :=
  cond (compF v) true (cond (Nat.ble v 661) (memF v [3, 23, 137, 547]) false)

/-- The least `2 ^ i * w` with `i ≥ 1` above `lo` (when `0 < w`). -/
def tOf (lo w : ℕ) : ℕ :=
  Nat.mul (Nat.pow 2 (Nat.succ (Nat.log2 (Nat.div lo w)))) w

/-- One family: its candidate `t - 1` is kept when `lo < t < 2 * lo` and the candidate is not dead. -/
def liveT (lo t : ℕ) (ih : List ℕ) : List ℕ :=
  cond (Nat.blt lo t) (cond (Nat.blt t (Nat.mul 2 lo)) (cond (deadF (Nat.pred t)) ih (Nat.pred t :: ih)) ih) ih

/-- The candidates `2 ^ i * w - 1` in `[lo, 2 * lo - 1)` with `w` in `F` that are not dead. -/
def liveC (lo : ℕ) (F : List ℕ) : List ℕ :=
  List.rec (motive := fun _ => List ℕ) []
    (fun w _ ih => cond (Nat.ble w lo) (liveT lo (tOf lo w) ih) ih) F

/-- The least member of a list, if any. -/
def minF (l : List ℕ) : Option ℕ :=
  List.rec (motive := fun _ => Option ℕ) none
    (fun v _ ih => Option.rec (motive := fun _ => Option ℕ) (some v)
      (fun u => some (cond (Nat.ble v u) v u)) ih) l

/-- The list without the number `y`. -/
def remF (y : ℕ) (l : List ℕ) : List ℕ :=
  List.rec (motive := fun _ => List ℕ) [] (fun v _ ih => cond (Nat.beq v y) ih (v :: ih)) l

/-- The open members that do not divide `y1`. -/
def keepO (y1 : ℕ) (O : List ℕ) : List ℕ :=
  List.rec (motive := fun _ => List ℕ) [] (fun c _ ih => cond (Nat.beq (Nat.mod y1 c) 0) ih (c :: ih)) O

/-- The product of the open members that divide `y1`. -/
def closedG (y1 : ℕ) (O : List ℕ) : ℕ :=
  List.rec (motive := fun _ => ℕ) 1 (fun c _ ih => cond (Nat.beq (Nat.mod y1 c) 0) (Nat.mul c ih) ih) O

/-- One family `w` that stays: it is followed by `y * w` when this is at most `2 ^ 60`. -/
def famK (yw w : ℕ) (ih : List ℕ) : List ℕ :=
  cond (Nat.ble yw 1152921504606846976) (w :: yw :: ih) (w :: ih)

/-- One family `w`: it stays when it is coprime to `G` and not divisible by `t3`. -/
def famT (y G t3 w : ℕ) (ih : List ℕ) : List ℕ :=
  cond (Nat.beq (Nat.gcd w G) 1) (cond (Nat.beq (Nat.mod w t3) 0) ih (famK (Nat.mul y w) w ih)) ih

/-- The families after `y` has entered: those coprime to `G` and not divisible by `t3`, and their multiples
by `y` up to `2 ^ 60`. -/
def famUpd (y G t3 : ℕ) (F : List ℕ) : List ℕ :=
  List.rec (motive := fun _ => List ℕ) [] (fun w _ ih => famT y G t3 w ih) F

/-- The length of a list. -/
def lenF (l : List ℕ) : ℕ :=
  List.rec (motive := fun _ => ℕ) 0 (fun _ _ ih => Nat.succ ih) l

/-- A lower bound for the exponent of `2` in `t` (exact up to 64). -/
def v2F (t : ℕ) : ℕ := Nat.log2 (Nat.gcd t 18446744073709551616)

/-- A lower bound for the exponent of `3` in `t` (exact up to 3). -/
def v3F (t : ℕ) : ℕ :=
  cond (Nat.beq (Nat.mod t 27) 0) 3 (cond (Nat.beq (Nat.mod t 9) 0) 2 (cond (Nat.beq (Nat.mod t 3) 0) 1 0))

/-- The weight of the known members alone is already too large. -/
def upF (K K' Pi S : ℕ) : Bool := Nat.ble (Nat.mul (Nat.mul 2 K) Pi) (Nat.mul K' S)

/-- The comparison of `lowF`, with `p2 = 2 ^ max m m0` and `E` the number of open members plus the ledger. -/
def lowG (K K' S Pi N E p2 : ℕ) : Bool :=
  Nat.blt (Nat.mul (Nat.mul (Nat.mul (Nat.succ p2) K') S) (Nat.pow (Nat.succ N) (Nat.succ E)))
    (Nat.mul (Nat.mul (Nat.mul (Nat.mul (Nat.mul 2 p2) K) Pi) (Nat.pow (Nat.pred N) E)) (Nat.sub N 3))

/-- The weight of the known members together with everything that can still come above `N` is too small. -/
def lowF (K K' m0 nO S Pi N b m : ℕ) : Bool :=
  cond (Nat.ble 5 N) (lowG K K' S Pi N (Nat.add nO b) (Nat.pow 2 (cond (Nat.ble m m0) m0 m))) false

/-- Equality of two lists of numbers, as a computation on numerals. -/
def eqF (s : List ℕ) : List ℕ → Bool :=
  List.rec (motive := fun _ => List ℕ → Bool)
    (fun t => List.rec (motive := fun _ => Bool) true (fun _ _ _ => false) t)
    (fun a _ ih t => List.rec (motive := fun _ => Bool) false (fun b t' _ => cond (Nat.beq a b) (ih t') false) t) s

/-- The lists of a listed state are those of the current state. -/
def inChL (s : List ℕ × List ℕ × List ℕ) (O F l : List ℕ) : Bool :=
  cond (eqF s.1 O) (cond (eqF s.2.1 F) (eqF s.2.2 l) false) false

/-- The numbers of a listed state are those of the current state. A state is `(lo, hi, b, m, S, Pi, O, F, l)`. -/
def inChN (s : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × List ℕ × List ℕ × List ℕ) (S Pi lo hi b m : ℕ) : Bool :=
  cond (Nat.beq s.1 lo) (cond (Nat.beq s.2.1 hi) (cond (Nat.beq s.2.2.1 b) (cond (Nat.beq s.2.2.2.1 m)
    (cond (Nat.beq s.2.2.2.2.1 S) (Nat.beq s.2.2.2.2.2.1 Pi) false) false) false) false) false

/-- The state is one of the listed states. -/
def inChF (Ch : List (ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × List ℕ × List ℕ × List ℕ))
    (O F : List ℕ) (S Pi lo hi b m : ℕ) (l : List ℕ) : Bool :=
  List.rec (motive := fun _ => Bool) false
    (fun s _ ih => cond (inChN s S Pi lo hi b m) (cond (inChL s.2.2.2.2.2.2 O F l) true ih) ih) Ch

/-- The branch in which `y` is a member: the last step, with the new families `F'`. -/
def inB3 (ih : List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool)
    (O F' : List ℕ) (S Pi m y y1 b' : ℕ) : Bool :=
  ih (y :: keepO y1 O) F' (Nat.mul y1 S) (Nat.mul y Pi) y1 (Nat.succ (Nat.mul 2 y)) b' (Nat.add m (v2F y1))
    (liveC y1 F')

/-- The branch in which `y` is a member, with `y1 = y + 1` and the new ledger `b'`. -/
def inB2 (ih : List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool)
    (O F : List ℕ) (S Pi m y y1 b' : ℕ) : Bool :=
  inB3 ih O (famUpd y (closedG y1 O) (Nat.pow 3 (Nat.succ b')) F) S Pi m y y1 b'

/-- The two branches for the least live candidate `y`. -/
def splitB (ih : List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool)
    (O F : List ℕ) (S Pi hi b m : ℕ) (l : List ℕ) (y y1 : ℕ) : Bool :=
  cond (inB2 ih O F S Pi m y y1 (Nat.sub b (v3F y1))) (ih O F S Pi y1 hi b m (remF y l)) false

/-- The step of the search after the three kills: a new window, or the two branches. -/
def stepB (ih : List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool)
    (O F : List ℕ) (S Pi hi b m : ℕ) (l : List ℕ) : Bool :=
  cond (Nat.ble hi 1152921504606846976)
    (Option.rec (motive := fun _ => Bool)
      (ih O F S Pi hi (Nat.pred (Nat.mul 2 hi)) b m (liveC hi F))
      (fun y => splitB ih O F S Pi hi b m l y (Nat.succ y)) (minF l))
    false

/-- The search with fuel `f` from the state `(O, F, S, Pi, lo, hi, b, m, l)`. `O` holds the open members,
`F` the families `3 ^ j * e` up to `2 ^ 60`, `S` and `Pi` the products of the `x + 1` and of the known members
`x`, `lo` is the scan position, `hi` the end of the current window, `l` the live candidates of the window that
are still to be looked at. A state listed in `Ch` is accepted without search. -/
def searchF (K K' m0 : ℕ) (Ch : List (ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × List ℕ × List ℕ × List ℕ))
    (f : ℕ) : List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool :=
  Nat.rec (motive := fun _ => List ℕ → List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → Bool)
    (fun _ _ _ _ _ _ _ _ _ => false)
    (fun _ ih O F S Pi lo hi b m l =>
      cond (inChF Ch O F S Pi lo hi b m l) true
        (cond (upF K K' Pi S) true
          (cond (lowF K K' m0 (lenF O) S Pi lo b m) true
            (cond (b == 0 && !Seed604.seedF O) true (stepB ih O F S Pi hi b m l))))) f

def rootFamilies : List ℕ :=
  let F := [1,3,9,27,81,243]
  let F := famUpd 5 1 (3^5) F
  let F := famUpd 7 1 (3^5) F
  let F := famUpd 11 1 (3^4) F
  let F := famUpd 13 7 (3^4) F
  let F := famUpd 17 1 (3^2) F
  let F := famUpd 19 5 (3^2) F
  famUpd 31 1 (3^2) F
def root0 : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × List ℕ × List ℕ × List ℕ :=
  (32,63,1,0,92897280,50115065,[31,19,17,13,11],rootFamilies,liveC 32 rootFamilies)

end Root604Fr


namespace Root604Fr
structure W where
  O : List ℕ
  F : List ℕ
  S : ℕ
  Pi : ℕ
  lo : ℕ
  hi : ℕ
  b : ℕ
  m : ℕ
  l : List ℕ
  deriving Repr

structure Part where
  size : Nat
  height : Nat
  cuts : List Nat

def stateTerm (w : W) : String := toString (repr (w.lo,w.hi,w.b,w.m,w.S,w.Pi,w.O,w.F,w.l))
partial def certify (out : IO.FS.Handle) (ids : IO.Ref Nat) (cnt : IO.Ref Nat) (w : W) (fuel : Nat) : IO Part := do
  let n ← cnt.get
  cnt.set (n+1)
  if n > 700000 || fuel == 0 then throw (IO.userError "resource stop")
  let result ← if upF 243 256 w.Pi w.S || lowF 243 256 144 w.O.length w.S w.Pi w.lo w.b w.m || (w.b == 0 && !Seed604.seedF w.O) then pure (Part.mk 1 1 []) else do
    if w.hi > 1152921504606846976 then throw (IO.userError "cap stop")
    match minF w.l with
    | none =>
      let a ← certify out ids cnt { w with lo := w.hi, hi := 2*w.hi-1, l := liveC w.hi w.F } (fuel-1)
      pure ⟨a.size+1,a.height+1,a.cuts⟩
    | some y =>
      let b' := w.b-v3F (y+1)
      let F' := famUpd y (closedG (y+1) w.O) (3^(b'+1)) w.F
      let child : W := ⟨y :: keepO (y+1) w.O,F',(y+1)*w.S,y*w.Pi,y+1,2*y+1,b',w.m+v2F (y+1),liveC (y+1) F'⟩
      let a ← certify out ids cnt child (fuel-1)
      let b ← certify out ids cnt { w with lo := y+1, l := remF y w.l } (fuel-1)
      pure ⟨a.size+b.size+1,max a.height b.height+1,a.cuts++b.cuts⟩
  if result.size < 1800 && n != 0 then return result
  let id ← ids.get
  ids.set (id+1)
  let ch := "[" ++ String.intercalate "," (result.cuts.map (fun i => s!"c{i}")) ++ "]"
  out.putStrLn s!"def c{id} : State := {stateTerm w}"
  out.putStrLn s!"theorem e{id} : runFuel {result.height} {ch} c{id} = true := by decide +kernel"
  let oracle := if result.cuts.isEmpty then "by simp" else
    "by intro s hs; simp only [List.mem_cons, List.mem_nil_iff, or_false] at hs; rcases hs with " ++
    String.intercalate " | " (result.cuts.map (fun _ => "rfl")) ++ " <;> first | " ++
    String.intercalate " | " (result.cuts.map (fun i => s!"exact d{i} C"))
  out.putStrLn (s!"theorem d{id}" ++ " {d : ℕ} {P : Finset ℕ} (C : Ctx P d 243 256 144) : Dead P d " ++ s!"c{id} := dead_of_runFuel C {result.height} {ch} ({oracle}) c{id} e{id}")
  out.flush
  IO.println s!"certified chunk generated {id}, size {result.size}, fuel {result.height}"
  return ⟨1,1,[id]⟩
end Root604Fr

def main : IO Unit := do
  let out ← IO.FS.Handle.mk "../compress604/root0-chunks-fuel.lean" IO.FS.Mode.write
  let cnt ← IO.mkRef 0
  let ids ← IO.mkRef 0
  let result ← Root604Fr.certify out ids cnt ⟨[31,19,17,13,11],Root604Fr.rootFamilies,92897280,50115065,32,63,1,0,Root604Fr.liveC 32 Root604Fr.rootFamilies⟩ 2000
  IO.println s!"chunks {← ids.get}, visited {← cnt.get}, root {result.cuts}"

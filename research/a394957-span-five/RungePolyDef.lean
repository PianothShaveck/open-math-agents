import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Field.Rat

namespace PascalSpanFive
namespace Poly

def absEval (upper : ℚ) : List ℚ → ℚ
  | [] => 0
  | c :: cs => |c| + upper*absEval upper cs

def add : List ℚ → List ℚ → List ℚ
  | [], bs => bs
  | a :: as, [] => a :: as
  | a :: as, b :: bs => (a+b) :: add as bs

def scale (a : ℚ) (bs : List ℚ) : List ℚ := bs.map (a*·)

def mul : List ℚ → List ℚ → List ℚ
  | [], _ => []
  | a :: as, bs => add (scale a bs) (0 :: mul as bs)

def sub (as bs : List ℚ) : List ℚ := add as (scale (-1) bs)

structure Monomial where
  c : ℤ
  a : ℕ
  b : ℕ

def integerEval (h m : ℤ) : List Monomial → ℤ
  | [] => 0
  | u :: us => u.c * h^u.a * m^u.b + integerEval h m us

end Poly
end PascalSpanFive

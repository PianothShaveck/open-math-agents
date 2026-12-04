import Dispatch
import DifferentKay
namespace DecimalForward
open OMA.S_mo_94765
theorem even_pair (a b : ℕ) (hab : a<b) (ha : a%10≠0) (hb : b%10≠0) (ea : a%2=0) (eb : b%2=0) : ∃n : ℕ, 0<n ∧ n<b ∧ digitSum (n*a)≠digitSum (n*b) := even_from_different OMA.solution a b hab ha hb ea eb
#print axioms even_pair
end DecimalForward

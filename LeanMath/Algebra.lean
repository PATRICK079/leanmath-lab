module

import Mathlib.Data.Nat.Basic

namespace LeanMath.Algebra

theorem nat_add_commutative (m n : Nat) : m + n = n + m := by
  exact Nat.add_comm m n

theorem nat_add_associative (a b c : Nat) : (a + b) + c = a + (b + c) := by
  exact Nat.add_assoc a b c

end LeanMath.Algebra

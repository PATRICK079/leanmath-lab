module

import Mathlib.Data.Nat.Basic

namespace LeanMath.NumberTheory

theorem nat_le_self (n : Nat) : n ≤ n := by
  exact Nat.le_refl n

theorem nat_lt_successor (n : Nat) : n < Nat.succ n := by
  exact Nat.lt_succ_self n

end LeanMath.NumberTheory

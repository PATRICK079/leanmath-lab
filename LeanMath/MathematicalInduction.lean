import Mathlib.Data.Nat.Basic

namespace LeanMath.MathematicalInduction

theorem zero_add_by_induction : ∀ n : Nat, 0 + n = n := by
  intro n
  induction n with
  | zero =>
      rfl
  | succ n ih =>
      rw [Nat.add_succ, ih]

theorem add_one_by_induction : ∀ n : Nat, n + 1 = Nat.succ n := by
  intro n
  induction n with
  | zero =>
      rfl
  | succ n ih =>
      simpa [Nat.succ_eq_add_one, Nat.add_assoc] using congrArg Nat.succ ih

end LeanMath.MathematicalInduction

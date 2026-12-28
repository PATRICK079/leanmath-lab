# Proof explanations

All examples use natural numbers (`Nat`). A theorem declaration has a name, a list of arguments, and a proposition after the colon. The `by` block contains tactics that construct a proof of that proposition.

## Basic arithmetic

### `zero_add_nat`

Mathematically, adding zero on the left leaves a natural number unchanged: `0 + n = n`. The proof uses Mathlib's `Nat.zero_add` theorem directly. `exact` closes the goal when the supplied term has exactly the required type.

### `add_zero_nat`

This is the right-zero identity `n + 0 = n`. It uses `Nat.add_zero`, again with `exact`. These two theorems are library reuse rather than first-principles proofs; Mathlib has already formalized the natural-number addition laws.

### `equality_refl`

Every term is equal to itself. `rfl` proves equality when both sides reduce to the same expression. This is Lean's computational form of reflexivity.

## Mathematical induction

### `zero_add_by_induction`

The proposition is quantified over `n`. `intro n` fixes an arbitrary natural number, and `induction n` creates:

1. a base case for `n = 0`, proved by `rfl`;
2. an inductive case for `n + 1`, with hypothesis `ih : 0 + n = n`.

In the successor case, applying `congrArg Nat.succ ih` puts `Nat.succ` around both sides of the induction hypothesis. Simplification with `Nat.add_succ` makes that exactly the successor goal.

### `add_one_by_induction`

This proves `n + 1 = Nat.succ n` by induction. The zero case computes directly. In the successor case, the induction hypothesis is lifted through `Nat.succ`; simplification rewrites successor notation and reassociates addition.

The explicit induction scripts expose the base case, induction hypothesis, and inductive step. A shorter library proof could be used, but this form is useful for learning the induction pattern.

## Algebra

`nat_add_commutative` states `m + n = n + m`, and `nat_add_associative` states `(a + b) + c = a + (b + c)`. Both use the established Mathlib theorems `Nat.add_comm` and `Nat.add_assoc`. The `exact` tactic shows that the library result matches the local statement without additional rewriting.

## Number theory and order

`nat_le_self` states reflexivity of `≤`, using `Nat.le_refl`. `nat_lt_successor` states that every natural number is strictly smaller than its successor, using `Nat.lt_succ_self`. These are basic order facts supplied by Mathlib.

## Kernel verification

When `lake build` succeeds, Lean has elaborated each tactic script into proof terms and checked those terms with its trusted kernel. Tactics help search for or construct terms; they do not replace kernel checking.

## Exercises

Try these before looking for a library theorem:

- Prove `∀ n : Nat, n + 0 = n` by induction.
- Prove `∀ n : Nat, Nat.succ n + 1 = Nat.succ (Nat.succ n)` by induction or simplification.
- State and prove that `n ≤ Nat.succ n`.

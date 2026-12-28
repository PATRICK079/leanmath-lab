# AI usage

AI assistance was used as a development aid for this project. In particular, it helped explore Lean 4 syntax, suggest simple proof strategies, identify likely Mathlib theorem names, and diagnose possible elaboration or simplification issues.

AI output was treated as a hypothesis, not as evidence that a theorem is correct. The relevant source files are intended to be checked by Lean, and the final authority is the Lean kernel. A suggested theorem name or proof is not accepted merely because it sounds plausible.

The workflow is:

1. formulate the mathematical statement independently of tactic syntax;
2. ask AI for candidate Lean encodings or proof approaches;
3. inspect the generated statement and proof term carefully;
4. compile with the pinned Lean toolchain and Mathlib dependency;
5. use compiler errors to revise syntax or theorem references;
6. document whether the proof is a direct calculation, an induction, or reuse of an existing theorem.

This repository does not claim that every line was manually authored without assistance. It also does not claim independent verification beyond the checks actually run. Before publication, the author should run `lake update` and `lake build`, read each proof, and record the resulting verification status.

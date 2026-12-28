# LeanMath Lab

**Exploring Formal Mathematics, Lean 4, Mathlib, and AI-Assisted Theorem Proving.**

LeanMath Lab is a hands-on exploration of formal mathematical theorem proving using Lean 4 and Mathlib.

As a Mathematics graduate and Software & AI Engineer, I created this project to explore how mathematical statements can be expressed in a formal language, how proofs are constructed, and how a proof assistant verifies their correctness.

The project uses elementary examples from arithmetic, algebra, mathematical induction, and number theory to develop a practical understanding of Lean 4 and formal verification.

## Objectives

This project explores:

- **Lean 4:** Learning to express mathematical propositions and construct formal proofs.
- **Mathlib:** Exploring existing mathematical definitions, lemmas, and theorems.
- **Formal Verification:** Understanding how Lean checks proof terms through its trusted kernel.
- **Mathematical Reasoning:** Translating familiar mathematical concepts into formally verifiable statements.
- **AI-Assisted Theorem Proving:** Exploring how AI tools can assist with proof generation, syntax discovery, and debugging while relying on Lean for verification.

## Repository Structure

```text
leanmath-lab/
├── README.md
├── lakefile.toml
├── lean-toolchain
├── LeanMath.lean
├── LeanMath/
│   ├── BasicArithmetic.lean
│   ├── MathematicalInduction.lean
│   ├── Algebra.lean
│   └── NumberTheory.lean
└── docs/
    ├── proof-explanations.md
    └── ai-usage.md
```

## Mathematical Topics

| Module | Topics explored |
| --- | --- |
| BasicArithmetic | Natural numbers, arithmetic identities, equality |
| MathematicalInduction | Base cases, induction hypotheses, inductive proofs |
| Algebra | Commutativity and associativity |
| NumberTheory | Natural number ordering and successor properties |

The examples are intentionally elementary. My focus is on understanding how mathematical reasoning translates into Lean syntax and how formal proofs are verified.

## Technology Stack

- Lean 4
- Mathlib
- Lake
- Git and GitHub
- AI-assisted development tools (Codex and ChatGPT)

## Getting Started

Install Lean 4 using [Elan](https://github.com/leanprover/elan).

Clone the repository:

```bash
git clone https://github.com/PATRICK079/leanmath-lab.git
cd leanmath-lab
```

Install dependencies and build the project:

```bash
lake update
lake build
```

To check an individual theorem module:

```bash
lake env lean LeanMath/BasicArithmetic.lean
```

The `lean-toolchain` file specifies the Lean version, while `lakefile.toml` declares the Mathlib dependency.

## AI-Assisted Development

AI played a supporting role throughout this project.

I used Codex and ChatGPT to:

- Explore Lean 4 syntax and proof constructs.
- Generate initial proof attempts.
- Identify potentially useful Mathlib theorems and lemmas.
- Understand proof strategies and mathematical induction.
- Investigate compilation errors and debug proof attempts.

I do not treat AI-generated proofs as automatically correct. Proofs are checked using Lean, and I review the mathematical statements and reasoning to understand what each proof establishes.

This project is also an opportunity to explore an important distinction in AI-assisted theorem proving: a proof can be formally valid while the proposition being proved may not accurately represent the original mathematical intention.

For more details, see [AI Usage](docs/ai-usage.md).

## Verification

The project is designed to avoid unfinished proofs, including `sorry` and `admit`.

The current implementation has been built using Lean `v4.37.1` and Mathlib `v4.37.1`.

**Build status:** Successful, with 381 build jobs.

## Motivation

My academic background is in Mathematics, and my professional experience is in software engineering and building AI-powered applications.

I'm exploring formal theorem proving as an opportunity to bring these interests together, particularly in understanding how AI systems can assist with mathematical reasoning while maintaining rigorous verification.

This repository represents my initial practical exploration of Lean 4, Mathlib, and AI-assisted formal proof development.

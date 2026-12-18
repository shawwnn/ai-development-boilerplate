# Feature Implementation Policy

`docs/engineering/PROJECT-RECIPE.md` governs the overall lifecycle. This document defines the recurring execution loop for feature work.

## FI-01 — Continuous delivery within approved feature scope

- Intent: Deliver readable feature changes in small, independently verifiable phases without repeated approval requests.
- Applicability: Feature implementation after the owner requests a defined feature or approves its scoped plan. Resolve
  material ambiguity and obtain any required architecture or business decision before dependent work.
- Required evidence: Link the user story, approved scope, affected files, phase, checks, diff review, local commit and
  remaining risks in the repository records. State when a check was not applicable or was not run.
- Verification method: Review each phase's actual diff and recorded test, lint, type-check and build results as applicable.
- Exceptions: A phase may exceed the approximately 50-line target when a smaller split would harm correctness or
  clarity. Record the reason, estimate and risk, and obtain owner approval for a cohesion or atomicity exception.

## Execution loop

1. Read `AGENTS.md` and `docs/records/Handoff.md`, then consult relevant recipe sections and specifications. Inspect the working
   tree and preserve unrelated changes. Create or update the user story before changing other files.
2. Define the feature scope, acceptance criteria, dependencies, affected contracts, risks and a sequence of small,
   independently verifiable phases. Use a dedicated feature branch as required by the recipe.
3. Implement one cohesive phase, targeting approximately 50 changed source-code lines. Treat this as a review target,
   not a hard maximum. Keep human-written source lines within 120 characters, subject to the recipe's documented
   exceptions. Choose the simplest readable solution consistent with existing architecture. Avoid unnecessary
   abstractions, dependencies, boilerplate and redundant logic; never compress code to meet the phase target.
4. After each phase, run relevant tests, lint, type checks and builds as applicable. Review the actual diff and resolve
   blocking findings. Record commands, results, skipped checks, limitations and risks in `docs/records/VERIFICATION.md` or the
   implementation record. Update `docs/records/CHANGELOG.md` and `docs/records/Handoff.md`.
5. Once the phase is verified, create a descriptive local commit containing only the approved phase's changes. Record
   its hash and continue to the next phase within the approved feature scope without requesting another phase or
   local-commit approval. Complete the learning-oriented handoff required by the recipe after each phase.

The owner's request to implement a defined feature, or approval of its scoped plan, authorizes routine local phase
commits and progression within that scope. Pause for failed required checks, unresolved blocking findings, material
scope or architecture changes, or decisions the owner must make. Shared external state changes, destructive operations,
pushes, merges and deployments require their separate explicit authorization and safeguards in `AGENTS.md` and the
recipe. Do not treat a local commit as approval for any remote operation.

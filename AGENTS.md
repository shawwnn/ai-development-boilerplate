# Repository Instructions

This repository is a reusable AI-assisted software engineering boilerplate. Read this file first, then read `PROJECT-RECIPE.md` and the relevant documents in `docs/` before making changes.

## Mandatory change workflow

1. Create or update a user story in `docs/USER-STORIES.md` before changing files.
2. Identify the applicable principle, requirement, phase, risks and acceptance criteria.
3. Inspect the repository and preserve unrelated work.
4. Target approximately 50 changed source-code lines per implementation phase. If the work exceeds that target, stop at a clean working boundary and continue in another phase. The target is not a hard ceiling: document justified cohesion or atomicity exceptions, and never minify, pad or artificially split work to game it.
5. Keep human-written source code readable, formatted, syntactically valid and within a 120-character maximum line width. Document justified exceptions for generated files, lockfiles, snapshots, migrations and vendor code.
6. Update `docs/CHANGELOG.md` for every documentation, code, configuration, security, branch, commit or feature change.
7. Run the relevant checks and record actual results in `docs/VERIFICATION.md` or the implementation record.
8. Review the diff and changelog before reporting completion.
9. Obtain explicit approval before committing, pushing or deploying.
10. End every implementation phase with a concise, learning-oriented handoff: recap what changed, briefly explain key jargon, architecture and approach, and offer “Explain further” or an optional A/B quiz instead of defaulting to a long explanation. Surface uncertainty and questionable assumptions; never claim understanding or verification that did not occur.

## Extensible principles

Treat `PROJECT-RECIPE.md` as the methodology source of truth. When adding a new principle, give it a stable ID, define its intent, applicability, required evidence, verification method and exceptions. Update the README index and relevant templates without duplicating the full principle unnecessarily.

When a new principle changes how an agent must plan, implement, verify, document, commit or deliver work, update this `AGENTS.md` in the same phase. Also update the relevant principle document, `docs/CHANGELOG.md`, `docs/USER-STORIES.md` and `docs/VERIFICATION.md`. Before reporting completion, verify the records, commit the complete change locally, and push the approved commit to the configured GitHub remote. If deployment is applicable, record its status and evidence; otherwise mark deployment not applicable.

Keep files cohesive and reasonably small: prefer 150–200 physical lines per file, and require an explanation for files exceeding 250 lines. Prefer functions of approximately 30 lines or fewer. Split a function only when clarity improves; extracted functions should be called by the parent when that preserves the readable control flow. Components and functions must be cohesive, contract-based, implementation-agnostic and reusable across compatible contexts, with explicit inputs, outputs, errors and side effects. Use adapters when contracts differ.

## Delivery traceability

Every change must link: user story → requirements and principles → files → local commit → remote branch or pull request → verification → deployment, or explicitly record that deployment is not applicable.

## Documentation routing

- For UI, UX, visual design, responsive behavior, accessibility or design-system work, read `docs/DESIGN.md` before planning or changing files.
- For the overall engineering methodology, read `PROJECT-RECIPE.md`.
- For security work, read `SECURITY.md`.
- For deferred or out-of-scope work, read `DEFERRED-SCOPE.md`.

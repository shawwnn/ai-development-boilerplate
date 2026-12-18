# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md`, consult relevant recipe
sections and project documents, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-021 / CHANGE-021 — Simplify agent instructions
- Last completed work: Reduced `AGENTS.md` from 106 to 55 lines and routed detailed guidance by task.
  Aligned the recipe, feature policy, handoff and README with contextual reading.
- Files changed: `AGENTS.md`, `PROJECT-RECIPE.md`, `docs/FEATURE-IMPLEMENTATION.md`, `README.md`,
  `Handoff.md` and the story, changelog and verification records.
- Verification: Whitespace, script syntax, governance validation and inline routing checks passed.
  See `docs/VERIFICATION.md` CHANGE-021.
- Current status: Documentation changes verified locally. The owner authorized a local commit and fast-forward
  delivery to `origin/main`. Deployment is not applicable.
- Blockers or risks: Agents must select relevant recipe sections and documents for each task.
- Next action: Commit the scoped changes, push to `origin/main` and verify the remote revision.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

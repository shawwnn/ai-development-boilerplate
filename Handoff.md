# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-019 / CHANGE-019 — Extract the spec-driven lifecycle
- Last completed work: Moved the ten lifecycle steps from recipe section 18 into `SPEC.md` and routed
  agents and readers to it.
- Files changed: `SPEC.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `scripts/validate-governance.sh`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Verification: Whitespace, script syntax, governance validation and lifecycle comparison passed.
  See `docs/VERIFICATION.md` CHANGE-019.
- Current status: Verified locally. The owner authorized a local commit and delivery to `origin/main`.
  The remote matched the base revision at preflight. Deployment is not applicable.
- Blockers or risks: Project-specific requirements still need to be recorded when applying the guide.
- Next action: Commit the scoped changes, fast-forward `origin/main` and record the verified delivery evidence.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

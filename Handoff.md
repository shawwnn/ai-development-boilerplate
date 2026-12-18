# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-014 / CHANGE-014 — feature implementation governance
- Last completed work: Added FI-01 in `docs/FEATURE-IMPLEMENTATION.md` and aligned the agent, recipe and README rules
  for verified local phase commits and progression within defined feature scope.
- Files changed: `docs/FEATURE-IMPLEMENTATION.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `CHANGELOG.md`.
- Verification: Whitespace, script syntax, governance validation and manual policy review passed; see
  `docs/VERIFICATION.md` CHANGE-014. Application tests are not applicable to this documentation change.
- Current status: Documentation verified. Owner authorized a local commit and fast-forward push to `origin/main`;
  both are pending. Deployment is not applicable.
- Blockers or risks: Keep the unrelated `.DS_Store` out of the commit. Stop if the remote moves or the push is not a
  fast-forward.
- Next action: Commit the reviewed documentation, push to `origin/main`, and record the resulting delivery evidence.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

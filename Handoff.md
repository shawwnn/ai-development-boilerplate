# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-020 / CHANGE-020 — Rename and extend the UI design guide
- Last completed work: Renamed `docs/DESIGN.md` to `docs/UI-DESIGN.md`, added the design lifecycle and
  optional UXPeak-inspired review guidance, and updated active routing and validation.
- Files changed: `docs/UI-DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `scripts/validate-governance.sh`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Verification: Whitespace, script syntax, governance validation and a structural lifecycle and routing check
  passed. See `docs/VERIFICATION.md` CHANGE-020.
- Current status: Verified locally on `main`. The owner authorized a commit and integration into `origin/main`.
  The remote base matched `bb4f786` at preflight. Deployment is not applicable.
- Blockers or risks: Historical records retain the old path. Project teams must supply real research and design
  artifacts; the community skill is an optional external reference.
- Next action: Commit the scoped changes and fast-forward `origin/main`, then record delivery evidence.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-12
- Phase: Governance documentation
- Last completed work: Added explicit agent-facing handoff guidance and created the searchable bug-fix library structure
  and boilerplate routing.
- Files changed: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`, `docs/bug-fixes/`, `docs/USER-STORIES.md`,
  `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Verification: Local whitespace and governance checks are recorded in `docs/VERIFICATION.md` CHANGE-013.
- Current status: Implementation committed as `538be0a` and pushed to `origin/main`; deployment is not applicable.
- Blockers or risks: Future agents must update this file so its current-work summary does not become stale.
- Next action: Future agents should read this handoff and use the bug-fix template for each actual bug or error resolved.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

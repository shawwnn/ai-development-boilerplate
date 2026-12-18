# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-018 / CHANGE-018 — REST API design guidance
- Last completed work: Added API-01 through API-08 and routed agents and the recipe to
  `docs/API-DESIGN.md`. A separate skill was omitted to keep the guidance in one place.
- Files changed: `docs/API-DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Verification: Whitespace, script syntax, governance validation and API document structure checks passed.
  See `docs/VERIFICATION.md` CHANGE-018 for evidence.
- Current status: Guidance commit `56a405b` was fast-forwarded to `origin/main`; the remote ref was
  confirmed. This follow-up records delivery evidence. Deployment is not applicable.
- Blockers or risks: No application endpoints were available to test. Contract-specific checks remain
  necessary in projects using the guidance.
- Next action: Verify the delivery-evidence follow-up on `origin/main`, then apply the API checks when
  planning or reviewing resource-oriented HTTP APIs.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-016 / CHANGE-016 — MVP and technology stack record
- Last completed work: Added a separate `TECH-STACK.md` template for MVP scope, actual technology choices and the
  seven requested learning topics. Agents are routed to review it every 15 calendar days in active projects.
- Files changed for US-016: `TECH-STACK.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Verification: Whitespace, script syntax, governance validation and manual consistency checks passed; see
  `docs/VERIFICATION.md` CHANGE-016. Application tests are not applicable.
- Current status: Documentation verified on `main`; owner approved local commit and fast-forward push to
  `origin/main`. Delivery is pending execution.
- Blockers or risks: This template has no actual application stack. Agents check due dates only when invoked. A
  device-only 15-day reminder was scheduled in this Codex thread, but its next run time was not independently
  confirmed. Unrelated `.DS_Store` remains untracked.
- Next action: Commit the reviewed US-016 files, check the remote has not advanced, then push and verify the remote
  ref. When initializing an application project, populate `TECH-STACK.md` from actual code and decisions.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

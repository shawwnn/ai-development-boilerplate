# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md` and
`PROJECT-RECIPE.md`, then keep it current when work is handed off or an implementation phase ends.

`Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-015 / CHANGE-015 — practical engineering principles
- Last completed work: Added DP-01 through DP-07 in `docs/ENGINEERING-PRINCIPLES.md`, corrected misleading shorthand
  for DRY and SOLID, and routed agents and readers to the guidance. The recipe is now v3.2. US-014 policy commit
  `f777d25` was pushed.
- Files changed for US-015: `docs/ENGINEERING-PRINCIPLES.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Verification: Whitespace, script syntax and governance validation passed; definitions and routing were reviewed
  against the linked references. See `docs/VERIFICATION.md` CHANGE-015. Application tests are not applicable.
- Current status: US-015 verified locally; owner authorized a commit and push to `origin/main`, both pending. US-014
  delivery records are complete. Deployment is not applicable to either documentation change.
- Blockers or risks: Exclude unrelated `.DS_Store` from the commit. Stop if `origin/main` moves ahead or the push cannot
  fast-forward. The design guidance has no application-level test evidence or independent human review yet.
- Next action: Review and commit only US-015, push it to `origin/main`, verify the remote and record delivery evidence.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

# Agent Handoff

This is the agent-facing current-work handoff. Agents must read it after `AGENTS.md`, consult relevant recipe
sections and project documents, then keep it current when work is handed off or an implementation phase ends.

`docs/records/Handoff.md` is operational context for agents. It is not a replacement for the human-facing history in
`docs/records/CHANGELOG.md`, and it must not claim verification, approval, commits or deployment that did not happen.

## Current handoff

- Last updated: 2026-12-18
- Phase: US-022 / CHANGE-022 — Organize supporting documents
- Last completed work: Grouped supporting documents by purpose and retained `AGENTS.md` as the only root Markdown.
  Archived the legacy changelog and updated active guidance and governance paths.
- Files changed: `AGENTS.md`, `docs/`, `scripts/validate-governance.sh`.
- Verification: Script syntax, governance validation, whitespace, 19 moved files, active paths and archived
  changelog content checked. See CHANGE-022 in `docs/records/VERIFICATION.md` and BUG-001.
- Current status: Commit `142f321` was fast-forwarded to `origin/main` and the remote ref was confirmed.
  This follow-up records delivery evidence. Deployment is not applicable.
- Blockers or risks: Host display and license recognition remain unverified. The initial sandbox blocked staging,
  and elevated Git access completed the authorized delivery.
- Next action: Use the new document paths for subsequent work and verify host display and license recognition.

## Handoff update format

Update the current handoff with the latest verified state. Include:

1. Last completed work and the implementation phase.
2. Files or components changed and important decisions.
3. Commands or manual checks actually run and their results.
4. Current status, blockers, risks and unresolved limitations.
5. The next concrete action for the receiving agent.

Use links to related stories, bug-fix entries and verification records when they exist. Keep the report concise and
replace stale current-state details rather than accumulating a second changelog here.

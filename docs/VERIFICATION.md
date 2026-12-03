# Verification Record

Record actual checks for each phase. Do not claim a check that was not run.

## Verification template

### [YYYY-MM-DD] [CHANGE-ID] — [Short title]

- User story:
- Scope:
- Commands and checks:
  - `[command]` — passed | failed | skipped | unexecuted
- Manual checks and evidence:
- Findings and remediation:
- Remaining risks:
- Reviewer / approval:
- Status: Pending | Verified | Blocked

## Initial verification

### 2026-12-03 [CHANGE-001] — Establish local agent governance

- Commands and checks:
  - `git diff --check` — passed
- Manual checks: Templates inspected for story, changelog and verification traceability.
- Remaining risks: No automated CI enforcement has been added yet.
- Status: Verified

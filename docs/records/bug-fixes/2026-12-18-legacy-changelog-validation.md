# Bug Fix: Legacy changelog validation path

- Bug-fix ID: BUG-001
- Date: 2026-12-18
- Status: Fixed locally
- Area or component: `scripts/validate-governance.sh` and documentation routing
- Related user story: US-022 in `docs/records/USER-STORIES.md`
- Related changelog entry: CHANGE-022 in `docs/records/CHANGELOG.md`
- Related handoff: Current handoff in `docs/records/Handoff.md`

## Problem and symptoms

- Specific bug or error: The validator checked the old root `CHANGELOG.md` for an unresolved review marker,
  although `docs/CHANGELOG.md` was already the canonical change log.
- Operational symptom: A review marker in the canonical record could be missed while the legacy copy was checked.
- Impact and affected scope: Governance validation for this boilerplate.
- Trigger: Run the original validator with a pending review marker only in the canonical changelog.

## Reason and diagnosis

- Root cause: The validation path was left pointing at the legacy root changelog after the canonical record moved.
- Evidence: The original script referenced root `CHANGELOG.md` for this check while active guidance named the
  canonical record under `docs/`.
- Alternative considered: Maintaining both changelogs as active records would preserve duplicate sources of truth.

## Fix

- Change made: Point the check at `docs/records/CHANGELOG.md` and archive the older changelog unchanged.
- Files changed: `scripts/validate-governance.sh` and the documentation locations in US-022.
- Reason: The validation target now matches the record agents are instructed to update.

## Verification and follow-up

- Checks: `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed.
- Manual evidence: Reviewed the validator path and compared the archive byte for byte with the previous root file.
- Remaining risk: Remote hosting display and license recognition need verification after remote delivery.
- Follow-up: Recheck governance validation after any future path changes.

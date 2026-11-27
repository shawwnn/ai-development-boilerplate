# Change Log

Track each code or documentation update as a reviewable, commit-sized unit. Keep entries chronological, concise and evidence-based.

## Update entry template

Copy this section for every update:

### [YYYY-MM-DD] Update [number] — [short title]

- Status: Planned | In progress | Pending verification | Verified | Approved | Deferred
- Scope: [What this update changes]
- Requirement / issue: [ID or short reference]
- Estimated changed lines: [150–200 target; explain exceptions]
- Files changed:
  - `[path]` — [summary]
- Dependencies: [Previous update, task or external dependency; write “None” if applicable]
- Verification:
  - [Command or manual check] — [passed / failed / skipped / unexecuted]
- Review status: [Not reviewed | Reviewed | Findings remediated]
- Commit flag: `commit-sized`
- Suggested commit message: `[type]: [short description]`
- Risks / limitations: [Known risks, remaining work or “None”]
- Next action: [Next update or approval needed]

## Version history

### 2026-11-27 — Update 002: Add reusable case-study documentation

- Status: Verified
- Scope: Added an agnostic case-study format for portfolio, interview and future decision-making use.
- Requirement / issue: User-requested documentation for problem, solution, outcomes, personal contribution, team contribution, obstacles and imperfect success.
- Estimated changed lines: Approximately 31 documentation lines across two files.
- Files changed:
  - `PROJECT-RECIPE.md` — Expanded the case-study record and added a narrative/interview prompt template.
  - `README.md` — Added case studies to the principles and defaults.
- Dependencies: None
- Verification:
  - Text inspection with `sed` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add reusable case study framework`
- Risks / limitations: Case-study evidence remains dependent on the accuracy and completeness of future project records.
- Next action: Add individual case studies as projects or milestones produce reusable evidence.

### 2026-11-27 — Update 001: Enforce review-sized changes

- Status: Verified
- Scope: Added the 150–200 estimated changed-line target and commit-sized review boundary for each update.
- Requirement / issue: User-requested change-size enforcement and reviewable commit flags.
- Estimated changed lines: Approximately 9 documentation lines across two files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added implementation-size, review-boundary and Git guidance.
  - `README.md` — Added the change-size and commit-approval policies to the defaults table.
- Dependencies: None
- Verification:
  - Text inspection with `sed` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: enforce review-sized updates`
- Risks / limitations: The line target is an estimate and may require an explained exception for unusually large or tightly coupled changes.
- Next action: Record future updates using this changelog format.

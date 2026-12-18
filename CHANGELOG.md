# Change Log

Track each code or documentation update as a reviewable, commit-sized unit. Keep entries chronological, concise and evidence-based.

## Update entry template

Copy this section for every update:

### [YYYY-MM-DD] Update [number] — [short title]

- Status: Planned | In progress | Pending verification | Verified | Approved | Deferred
- Scope: [What this update changes]
- Requirement / issue: [ID or short reference]
- Estimated changed lines: [approximately 50 changed source-code lines per implementation phase; explain exceptions]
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

### 2026-12-18 — Update 016: Add continuous feature execution policy

- Status: Verified; local commit and push pending.
- User story: US-014 — Add a reusable feature implementation policy.
- Scope: Add FI-01 in a dedicated document and align agent, recipe, README and governance records.
- Requirement / issue: Avoid repeated approval requests for verified local phases within a defined feature scope.
- Estimated changed lines: Documentation-only; source-code phase target is not applicable.
- Files changed: `docs/FEATURE-IMPLEMENTATION.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `CHANGELOG.md`.
- Dependencies: Existing phase-gate, Git safety and traceability rules.
- Verification: See `docs/VERIFICATION.md` CHANGE-014.
- Review status: Reviewed; no blocking findings.
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add continuous feature implementation policy`
- Risks / limitations: Separate approval remains required for future pushes, merges, deployments and shared-state writes.
- Next action: Create the owner-authorized local commit and fast-forward push to `origin/main`.

### 2026-12-10 — Update 015: Add concise learning-oriented phase handoffs

- Status: In progress
- User story: US-009 — Make implementation handoffs concise and teachable.
- Scope: Require concise end-of-phase recaps with brief explanations of jargon, architecture, approach and verification, plus optional deeper explanation or an A/B quiz.
- Requirement / issue: Help the owner learn and explain implemented code without defaulting to long, overwhelming handoffs or trusting unexamined assumptions.
- Estimated changed lines: Documentation-only change; implementation source-code target not applicable.
- Files changed:
  - `AGENTS.md` — Added the mandatory learning-oriented handoff.
  - `PROJECT-RECIPE.md` — Added the methodology and implementation-report guidance.
  - `README.md` — Added the policy index entry.
  - Governance records and changelogs — Added traceability and verification evidence.
- Dependencies: Existing context engineering, human accountability and verification requirements.
- Verification:
  - `git diff --check` — passed
  - `bash -n scripts/validate-governance.sh` — passed
  - `bash scripts/validate-governance.sh` — passed
- Review status: Not reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add concise learning handoffs`
- Risks / limitations: Optional quizzes reinforce understanding but do not replace tests, review or other verification.
- Next action: Run checks, review the diff and obtain approval before committing.

### 2026-12-09 — Update 014: Revise source width and implementation phase target

- Status: Verified
- User story: US-008 — Adopt a 120-character width and approximately 50-line phase target.
- Scope: Update agent guidance, engineering recipe, README, editor baseline, validator and governance records to use a 120-character source width and an approximately 50-line source-code phase target.
- Requirement / issue: Keep implementation phases small and independently reviewable without treating the target as a hard ceiling or encouraging artificial code changes.
- Estimated changed lines: Documentation and configuration change; implementation source-code target not applicable to this update.
- Files changed:
  - `AGENTS.md` — Updated the phase-gate target and source-width rule.
  - `PROJECT-RECIPE.md` — Defined the target, clean phase boundaries and documented exceptions.
  - `README.md` — Updated policy and validator descriptions.
  - `.editorconfig` and `scripts/validate-governance.sh` — Updated the 120-character baseline and check.
  - Governance records and changelogs — Added traceability and verification evidence.
- Dependencies: Existing readable-code, phased-delivery and governance requirements.
- Verification:
  - `git diff --check` — passed
  - `bash -n scripts/validate-governance.sh` — passed
  - `bash scripts/validate-governance.sh` — passed
- Review status: Reviewed; no findings
- Commit flag: `commit-sized`
- Suggested commit message: `docs: revise phase target and source width`
- Risks / limitations: The approximately 50-line target is a planning/review target, not an automated hard ceiling; larger cohesive work requires a documented exception or another phase.
- Next action: Obtain explicit approval before committing, pushing or deploying; deployment is not applicable.

### 2026-12-05 — Update 013: Add bounded data-loading guardrails

- Status: Verified
- User story: US-004 — Require bounded data-loading guardrails.
- Scope: Add a technology-neutral rule for limiting repeated data loading and resource growth.
- Requirement / issue: Prevent excessive client memory, DOM growth, cache growth, server calls and database load.
- Estimated changed lines: Within the 200-line phase limit.
- Files changed:
  - `PROJECT-RECIPE.md` — Added guardrails and a reusable data-loading record.
  - `README.md` — Added the principle and default guidance.
  - `docs/USER-STORIES.md` — Added US-004.
  - `docs/CHANGELOG.md` — Recorded the canonical change.
  - `docs/VERIFICATION.md` — Recorded verification evidence.
- Dependencies: Existing scalability, idempotency, observability and verification guidance.
- Verification:
  - `git diff --check` — passed
  - `bash -n scripts/validate-governance.sh` — passed
  - `bash scripts/validate-governance.sh` — passed
- Review status: Reviewed; no findings.
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add bounded data-loading guardrails`
- Risks / limitations: The 20-result example is not a universal memory threshold; projects must set limits appropriate to their data and devices.
- Next action: Pushed to `origin/main`; deployment is not applicable.

### 2026-12-03 — Update 012: Require AGENTS.md updates for new principles

- Status: Verified
- User story: As the project owner, I want new principles to update the agent instructions and be pushed with their documentation, so that Codex and other agents continue applying the latest rules in future projects.
- Scope: Added a mandatory workflow for updating `AGENTS.md`, related records, local commits and the configured GitHub remote when a new principle changes agent behavior.
- Estimated changed lines: Approximately 8 documentation lines across two files.
- Verification: `git diff --check` — passed
- Deployment: Not applicable; documentation-only repository.
- Commit flag: `commit-sized`
- Suggested commit message: `docs: sync agent instructions for new principles`
- Risks / limitations: Remote push requires a configured remote and valid authorization; deployment remains project-dependent.
- Next action: Apply this workflow whenever a new principle is introduced.

### 2026-12-03 — Update 011: Add scalable local agent governance

- Status: Verified
- User story: As the project owner, I want each new project to inherit local instructions and traceability records, so that my principles are applied consistently by Codex and other agents.
- Scope: Added `AGENTS.md`, canonical `docs/CHANGELOG.md`, `docs/USER-STORIES.md` and `docs/VERIFICATION.md`, and linked them from the boilerplate documentation.
- Estimated changed lines: Approximately 105 documentation lines across six files.
- Verification: `git diff --check` — passed
- Deployment: Not applicable; documentation-only repository.
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add scalable local agent governance`
- Risks / limitations: Automated CI enforcement remains a later phase.
- Next action: Add automated checks that validate story and changelog records before merge.

### 2026-12-03 — Update 010: Add idempotency and deduplication guidance

- Status: Verified
- User story: As a system owner, I want retryable requests and duplicate events handled safely, so that repeated delivery or uncertain outcomes do not create duplicate side effects.
- Scope: Added technology-agnostic guidance for idempotency keys, deduplication keys, atomic enforcement, response replay, event delivery, retention, reconciliation and failure-path testing.
- Estimated changed lines: Approximately 35 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added the idempotency and deduplication standard to data modeling and API contracts.
  - `README.md` — Added the concept to engineering principles and policy defaults.
  - `CHANGELOG.md` — Recorded this update.
- Verification:
  - `git diff --check` — passed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add idempotency and deduplication guidance`
- Deployment: Not applicable; this repository contains documentation and no deployable application.
- Risks / limitations: The correct key scope, retention window and reconciliation strategy depend on each system’s business operation and provider guarantees.
- Next action: Apply the checklist to every operation with retries, external side effects or at-least-once event delivery.

### 2026-12-03 — Update 009: Add deferred-scope documentation

- Status: Verified
- User story: As the project owner, I want deferred and out-of-scope work recorded with clear re-entry conditions, so that valuable improvements can be resumed without expanding the current release unexpectedly.
- Scope: Added a dedicated record for good-to-have and out-of-scope work, including boundaries, reasons, risks, dependencies and reconsideration triggers.
- Estimated changed lines: Approximately 50 documentation lines across four files.
- Files changed:
  - `DEFERRED-SCOPE.md` — Added the deferred-scope record and release-review rules.
  - `PROJECT-RECIPE.md` — Added the document to the standard documentation structure.
  - `README.md` — Added deferred-scope policy and guidance.
  - `CHANGELOG.md` — Recorded this update.
- Verification:
  - `git diff --check` — passed
- Commit flag: `commit-sized`
- Deployment: Not applicable; this repository contains documentation and no deployable application.
- Suggested commit message: `docs: track deferred and out of scope work`
- Risks / limitations: Deferred items still require fresh review before implementation because requirements, risks and dependencies may change.
- Next action: Add project-specific deferred items during discovery and each release review.

### 2026-12-02 — Update 008: Require user-story traceability through delivery

- Status: Verified
- User story: As the project owner, I want every change and delivery unit linked to a user story, so that I can trace intent from documentation and implementation through local commit, remote push and deployment.
- Scope: Added mandatory user-story traceability for documentation, code, local changes, commits, feature branches and deployments.
- Estimated changed lines: Approximately 15 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added story requirements, prompt traceability and a user-story record template.
  - `README.md` — Added user-story governance and delivery policy.
  - `CHANGELOG.md` — Recorded this update.
- Verification:
  - `git diff --check` — passed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: require user story traceability`
- Risks / limitations: Deployment evidence is marked not applicable for repositories with no deployable system; deployment still requires an approved target and explicit approval.
- Next action: Include a user story before starting every future change.

### 2026-12-01 — Update 007: Add phased feature and formatting standard

- Status: Verified
- Scope: Added feature-branch, planning, reuse, component-contract, line-width and business-clarification requirements.
- Requirement / issue: User-requested standards for scalable phased implementation and readable code.
- Estimated changed lines: Approximately 16 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added the detailed phased feature implementation standard.
  - `README.md` — Added the standard to the policy table.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: Existing 200-line phase and readable-code policies.
- Verification:
  - `git diff --check` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add phased feature implementation standard`
- Risks / limitations: The exact maximum line width must be selected by each project’s formatter and documented; this boilerplate does not force one language-specific value.
- Next action: Select and configure the formatter line width when initializing each project.

### 2026-12-01 — Update 006: Enforce readable code and 200-line phase boundaries

- Status: Verified
- Scope: Added formatting, syntactic-validity and hard 200 changed-physical-line phase requirements.
- Requirement / issue: User-requested readable code and clean phase boundaries without minifying or collapsing code to game the limit.
- Estimated changed lines: Approximately 10 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added formatting, phase-boundary and syntactic-validity requirements.
  - `README.md` — Updated the change-size policy.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: Existing 150–200-line review and commit policy.
- Verification:
  - `git diff --check` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: enforce readable phased changes`
- Risks / limitations: Physical-line counting must be applied to the actual diff; generated files and unavoidable exceptions require explicit documentation.
- Next action: Apply the rule to every future implementation phase.

### 2026-11-28 — Update 005: Add repeatable security controls and incident response

- Status: Verified
- Scope: Added a reusable security checklist and exposed-credential response process based on the recent provider-key incident scenario.
- Requirement / issue: User-requested prevention and documentation of API-key, environment-variable, webhook-secret and provider-credential incidents.
- Estimated changed lines: Approximately 75 documentation lines across four files.
- Files changed:
  - `SECURITY.md` — Added pre-release controls, credential exposure response, evidence record and references.
  - `PROJECT-RECIPE.md` — Made `SECURITY.md` mandatory and clarified that security cannot be guaranteed at 100%.
  - `README.md` — Added security-by-default guidance and policy.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: Existing repository security and verification policies.
- Verification:
  - `git diff --check` — passed
- Review status: Reviewed; evidence recorded in `docs/VERIFICATION.md` CHANGE-003
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add security controls and incident response`
- Risks / limitations: These controls reduce risk but cannot guarantee prevention of every compromise; project-specific threat modeling and provider capabilities still apply.
- Next action: Run the checklist for each project and enable provider/repository controls such as secret scanning and push protection.

### 2026-11-27 — Update 002: Add reusable case-study documentation

- Status: Verified
- Scope: Added an agnostic case-study format for portfolio, interview and future decision-making use.
- Requirement / issue: User-requested documentation for problem, solution, outcomes, personal contribution, team contribution, obstacles and imperfect success.
- Estimated changed lines: Approximately 31 documentation lines across two files.
- Files changed:
  - `PROJECT-RECIPE.md` — Expanded the case-study record and added a narrative/interview prompt template.
  - `README.md` — Added case studies to the principles and defaults.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: None
- Verification:
  - Text inspection with `sed` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: add reusable case study framework`
- Risks / limitations: Case-study evidence remains dependent on the accuracy and completeness of future project records.
- Next action: Add individual case studies as projects or milestones produce reusable evidence.

### 2026-11-27 — Update 003: Require decomposition of oversized changes

- Status: Verified
- Scope: Required notification and decomposition when a proposed change exceeds the 150–200-line review target.
- Requirement / issue: User-requested smaller independently verifiable steps and separate commits for oversized work.
- Estimated changed lines: Approximately 10 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added owner notification, decomposition and separate-commit requirements.
  - `README.md` — Updated the change-size policy.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: Update 001 change-size policy.
- Verification:
  - Text inspection with `sed` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: decompose oversized changes`
- Risks / limitations: Line estimates are approximate; unusually coupled work may require an explicitly documented exception.
- Next action: Notify the owner and propose a step sequence before implementing oversized work.

### 2026-11-27 — Update 004: Flag debate-driven changes as case-study candidates

- Status: Verified
- Scope: Added a rule to flag meaningful changes shaped by arguments, debates, corrections or trade-off discussions with Codex as possible case studies.
- Requirement / issue: User-requested capture of reusable learning from recurring discussions and decisions with Codex.
- Estimated changed lines: Approximately 8 documentation lines across three files.
- Files changed:
  - `PROJECT-RECIPE.md` — Added the case-study-candidate rule and fields.
  - `README.md` — Added the rule to the case-study policy.
  - `CHANGELOG.md` — Recorded this update.
- Dependencies: Existing case-study framework.
- Verification:
  - Text inspection with `sed` — passed
- Review status: Reviewed
- Commit flag: `commit-sized`
- Suggested commit message: `docs: flag debate-driven case studies`
- Risks / limitations: A flag is a review prompt, not proof that a complete case study or measurable outcome exists.
- Next action: Add the flag whenever a meaningful Codex debate or correction shapes a change.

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

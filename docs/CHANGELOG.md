# Project Change Log

This is the canonical change log for projects created from this boilerplate. Every Codex change must add an entry before completion, including documentation-only, code, configuration, security, branch and feature changes.

## Entry template

### [YYYY-MM-DD] [CHANGE-ID] — [Short title]

- User story: As a [role], I want [capability], so that [value].
- Change type: Documentation | Code | Configuration | Security | Feature | Maintenance
- Scope and summary:
- Principle / requirement IDs:
- Files and components:
- Estimated changed physical lines: [maximum 200 per phase]
- Local commit: `3607b94`
- Remote branch / pull request: `main` → `origin/main` (push pending)
- Verification and evidence:
- Deployment: [Deployed / Not applicable / Pending approval]
- Status: Planned | In progress | Verified | Approved | Deferred
- Risks, limitations and follow-up:

## Version history

### 2026-12-05 [CHANGE-004] — Add bounded data-loading guardrails

- User story: US-004 — Require bounded data-loading guardrails.
- Change type: Documentation
- Scope and summary: Added technology-neutral limits for repeated data loading, including request, cache, retained-data, DOM, memory and server-load boundaries, plus a 100-action stress test.
- Principle / requirement IDs: System-level thinking, non-functional requirements, realistic scalability, idempotency and deduplication, observability, evidence-based verification
- Files and components: `PROJECT-RECIPE.md`, `README.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, root `CHANGELOG.md`
- Estimated changed physical lines: Within the 200-line phase limit.
- Local commit:
- Remote branch / pull request:
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed.
- Deployment: Not applicable; documentation-only repository.
- Status: Verified
- Risks, limitations and follow-up: The 20-result example is a starting point, not a universal memory limit. Each project must define and verify its own numeric caps.

### 2026-12-05 [CHANGE-003] — Add governance validation baseline

- User story: US-003 — Enforce reusable governance verification.
- Change type: Configuration
- Scope and summary: Add a portable local validator, GitHub Actions entry point and formatter baseline; reconcile security verification and document technology-specific deferrals.
- Principle / requirement IDs: Governance, traceability, readable implementation, evidence-based verification, deferred scope
- Files and components: Governance validator, CI workflow, `.editorconfig`, README, changelog, user stories, verification and deferred-scope records
- Estimated changed physical lines: Within the 200-line phase limit.
- Local commit: `87d2c0f`
- Remote branch / pull request: `origin/main` (no pull request)
- Verification and evidence: Recorded in `docs/VERIFICATION.md` CHANGE-003.
- Deployment: Not applicable; documentation and CI configuration only
- Status: Verified
- Risks, limitations and follow-up: Technology-specific formatter and test adapters remain deferred until a generated project selects its stack.

### 2026-12-05 [CHANGE-002] — Standardize readable, reusable and PWA-ready implementation

- User story: As the project owner, I want consistent line width, phase, file, function, component and PWA rules, so that projects remain readable, maintainable and adaptable across compatible contexts.
- Change type: Documentation
- Scope and summary: Formalized the approved 100-character line width, 200 changed-line phase limit, file/function guidance, contract-based component rules and PWA readiness requirements.
- Principle / requirement IDs: Readability, phased delivery, cohesion, contracts, reusability, PWA readiness
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `docs/USER-STORIES.md`, `docs/VERIFICATION.md`, `docs/CHANGELOG.md`
- Estimated changed physical lines: 125
- Verification and evidence: `git diff --check` passed; documentation reviewed for consistency.
- Deployment: Not applicable; documentation-only repository
- Status: Verified
- Risks, limitations and follow-up: Formatter and CI enforcement remain project-initialization work.

### 2026-12-03 [CHANGE-001] — Establish local agent governance

- User story: As the project owner, I want every new project to inherit enforceable instructions and traceability records, so that my principles remain usable and scalable across agents and repositories.
- Change type: Documentation
- Scope and summary: Added repository-local agent instructions, canonical project changelog, user-story records and verification records.
- Principle / requirement IDs: Governance, user-story traceability, changelog verification
- Files and components: `AGENTS.md`, `docs/CHANGELOG.md`, `docs/USER-STORIES.md`, `docs/VERIFICATION.md`
- Estimated changed physical lines: 75
- Verification and evidence: `git diff --check` passed
- Deployment: Not applicable; documentation-only repository
- Status: Verified
- Risks, limitations and follow-up: Future principle additions must update the index and applicable templates.

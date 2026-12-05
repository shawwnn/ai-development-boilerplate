# User Stories

Record the intent behind every change and link it to requirements, principles, commits and verification.

## Story template

### [US-###] [Short title]

- As a [user / owner / operator / maintainer], I want [capability or change], so that [value].
- Context and problem:
- Applicable principles:
- Acceptance criteria:
- Scope and exclusions:
- Files or components:
- Local commit:
- Remote branch / pull request:
- Verification evidence:
- Deployment status:
- Status: Draft | Approved | In progress | Verified | Deferred | Rejected

## Active stories

### [US-001] Establish scalable project governance

- As the project owner, I want local agent instructions and traceability templates, so that new projects consistently apply my engineering principles.
- Applicable principles: Governance, documentation, user-story traceability
- Acceptance criteria: Local instructions exist; every change requires a story and changelog entry; verification is recorded.
- Status: Verified

### [US-002] Standardize readable, reusable and PWA-ready implementation

- As the project owner, I want consistent line width, phase, file, function, component and PWA rules, so that projects remain readable, maintainable and adaptable across compatible contexts.
- Applicable principles: Readability, phased delivery, cohesion, contracts, reusability, PWA readiness
- Acceptance criteria: 100-character source width; 200 changed lines per phase; 150–200-line file preference; 250-line explanation threshold; 30-line function preference; contract-based components; PWA checklist for applicable web projects.
- Status: Verified

### [US-003] Enforce reusable governance verification

- As the project owner, I want local governance checks and a formatter baseline, so that generated projects start with enforceable quality and traceability controls.
- Context and problem: The boilerplate documented governance requirements but did not yet validate its records or provide a portable formatting baseline.
- Applicable principles: Governance, traceability, readable implementation, evidence-based verification, deferred scope
- Acceptance criteria: A local validator checks required governance files and record structure; CI runs it; `.editorconfig` establishes the 100-character baseline; security verification is reconciled; technology-specific limits remain explicitly deferred.
- Scope and exclusions: This phase covers repository-agnostic checks and documentation. It does not select a language formatter, enable remote repository settings, or add application tests.
- Files or components: `scripts/validate-governance.sh`, `.github/workflows/validate-governance.yml`, `.editorconfig`, governance records and README guidance
- Local commit: Pending explicit approval
- Remote branch / pull request: Pending explicit approval
- Verification evidence: `docs/VERIFICATION.md` CHANGE-003; local validator and Git checks passed.
- Deployment status: Not applicable; documentation and CI configuration only
- Status: Verified

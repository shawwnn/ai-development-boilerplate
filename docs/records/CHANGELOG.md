# Project Change Log

This is the canonical change log for projects created from this boilerplate. Every Codex change must add an entry before completion, including documentation-only, code, configuration, security, branch and feature changes.

## Entry template

### [YYYY-MM-DD] [CHANGE-ID] — [Short title]

- User story: As a [role], I want [capability], so that [value].
- Change type: Documentation | Code | Configuration | Security | Feature | Maintenance
- Scope and summary:
- Principle / requirement IDs: [cite applicable IDs such as DP-01 or API-01]
- Files and components:
- Estimated changed physical lines: [approximately 50 changed source-code lines per implementation phase; explain exceptions]
- Local commit: `3607b94`
- Remote branch / pull request: `main` → `origin/main`
- Verification and evidence:
- Deployment: [Deployed / Not applicable / Pending approval]
- Status: Planned | In progress | Verified | Approved | Deferred
- Risks, limitations and follow-up:

## Version history

### 2026-12-18 [CHANGE-022] — Group supporting documents under one root agent guide

- User story: US-022 — Organize supporting documents under one root agent guide.
- Change type: Documentation and configuration
- Scope and summary: Moved supporting documents into engineering, design, project, records and legal directories.
  Kept `AGENTS.md` as the sole root Markdown file. Archived the older changelog and made validation use the active one.
- Principle / requirement IDs: DP-01, DP-02 and recipe section 27.
- Files and components: `AGENTS.md`, `docs/`, `scripts/validate-governance.sh` and the story and evidence records.
- Estimated changed physical lines: File moves and documentation updates. No application source changed.
- Local commit: `142f321` organized the supporting documents. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `142f321`; remote ref confirmed. No pull request.
- Verification and evidence: See CHANGE-022 in `docs/records/VERIFICATION.md` and BUG-001 in the bug-fix library.
- Deployment: Not applicable.
- Status: Verified.
- Risks, limitations and follow-up: Host display and license recognition remain unverified after delivery.
  Historical records retain the paths used when their changes happened.

### 2026-12-18 [CHANGE-021] — Simplify agent instructions

- User story: US-021 — Make agent guidance easier to load and follow.
- Change type: Documentation
- Scope and summary: Reduced `AGENTS.md` from 106 to 55 lines and routed detailed guidance by task. Aligned
  the recipe, feature policy, handoff and README with contextual reading. Moved principle-extension rules to recipe
  section 27.
- Principle / requirement IDs: DP-01, DP-02, FI-01 and recipe sections 3, 16, 20 and 27.
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `docs/FEATURE-IMPLEMENTATION.md`, `README.md`,
  `Handoff.md` and the story, changelog and verification records.
- Estimated changed physical lines: Documentation only. No application source changed.
- Local commit: `3d751ea` simplified the guidance. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `3d751ea` and the remote ref was confirmed.
  No pull request.
- Verification and evidence: See CHANGE-021 in `docs/VERIFICATION.md`.
- Deployment: Not applicable.
- Status: Verified.
- Risks, limitations and follow-up: Task relevance still requires judgment. Detailed rules remain in the recipe and
  linked documents.

### 2026-12-18 [CHANGE-020] — Rename and extend the UI design guide

- User story: US-020 — Rename and extend the UI design guide.
- Change type: Documentation and configuration
- Scope and summary: Renamed `docs/DESIGN.md` to `docs/UI-DESIGN.md`, added the research-to-handoff lifecycle
  and optional UXPeak-inspired review guidance, and updated active routing and validation.
- Principle / requirement IDs: DP-01, FI-01, recipe section 13, accessibility and evidence-based verification.
- Files and components: `docs/UI-DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `scripts/validate-governance.sh`, `Handoff.md` and the story, changelog and verification records.
- Estimated changed physical lines: Documentation plus a small validator update. No application source changed.
- Local commit: `5e6e740` added the guidance and checks. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `5e6e740`; remote ref confirmed. No pull request.
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-020.
- Deployment: Not applicable.
- Status: Verified.
- Risks, limitations and follow-up: Project teams must supply real research and design artifacts. Historical records
  retain the former filename. The community skill is linked as an optional reference and was not installed.

### 2026-12-18 [CHANGE-019] — Extract the spec-driven lifecycle

- User story: US-019 — Extract the spec-driven lifecycle.
- Change type: Documentation and configuration
- Scope and summary: Moved the lifecycle from recipe section 18 to `SPEC.md`. Routed agents and readers to it,
  indexed it in the README and added required-file and reference checks to the governance validator.
- Principle / requirement IDs: DP-01, FI-01, recipe sections 18–20.
- Files and components: `SPEC.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `scripts/validate-governance.sh`, `Handoff.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Estimated changed physical lines: Documentation extraction and four validator lines. No application source changed.
- Local commit: `9a8d6cb` added the extraction. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `9a8d6cb` and the remote ref was confirmed.
  No pull request was used.
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-019.
- Deployment: Not applicable.
- Status: Verified.
- Risks, limitations and follow-up: Project-specific specifications still belong in the relevant project records.

### 2026-12-18 [CHANGE-018] — Route REST API design guidance

- User story: US-018 — Route REST API design guidance.
- Change type: Documentation
- Scope and summary: Added API-01 through API-08 for resource routes, methods, status codes, errors, query
  parameters, compatibility and representations. Routed agents and updated the recipe to v3.3.
- Principle / requirement IDs: API-01 through API-08, DP-01, DP-02, recipe section 11.
- Files and components: `docs/API-DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Estimated changed physical lines: Documentation-only; no source-code lines changed.
- Local commit: `56a405b` added the guidance; this follow-up records delivery evidence.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `56a405b`; remote ref confirmed.
  No pull request.
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-018.
- Deployment: Not applicable.
- Status: Verified; guidance pushed to `origin/main`.
- Risks, limitations and follow-up: Guidance requires contract-specific review. No application endpoints
  were tested and no standalone skill was added.

### 2026-12-18 [CHANGE-017] — Ignore macOS Finder metadata

- User story: US-017 — Keep `.DS_Store` out of Git changes.
- Change type: Configuration
- Scope and summary: Added a repository `.gitignore` rule for `.DS_Store` at any depth. Local files are preserved.
- Principle / requirement IDs: Recipe sections 15 and 23, focused repository maintenance.
- Files and components: `.gitignore`, `Handoff.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`,
  `docs/VERIFICATION.md`.
- Estimated changed physical lines: Two configuration lines; no application source changed.
- Local commit: `59eff04` added the ignore rule and records; delivery evidence follows in Git history.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `59eff04`; remote ref confirmed.
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-017.
- Deployment: Not applicable.
- Status: Verified and pushed to `origin/main`.
- Risks, limitations and follow-up: Ignore rules do not affect files already tracked. No tracked `.DS_Store` was found.

### 2026-12-18 [CHANGE-016] — Add MVP and technology stack review record

- User story: US-016 — Track the MVP stack and learning checkpoints.
- Change type: Documentation
- Scope and summary: Added a separate project stack and MVP record with seven incremental learning checkpoints,
  evidence fields and a 15-calendar-day review cadence. Routed agents through the entry point and recipe.
- Principle / requirement IDs: Recipe sections 6, 8 and 26; single source of truth and evidence-based verification.
- Files and components: `TECH-STACK.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Estimated changed physical lines: Documentation-only change; source-code phase target is not applicable.
- Local commit: `8e2f2cd` (stack record and routing); delivery evidence follows in Git history.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `8e2f2cd`; no pull request.
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-016.
- Deployment: Not applicable; documentation-only change.
- Status: Verified; guidance pushed to `origin/main`.
- Risks, limitations and follow-up: Agent instructions run only when an agent starts work. A separate device-only
  reminder was scheduled in this Codex thread; its execution depends on the local app. Actual technology choices
  belong to each generated project.

### 2026-12-18 [CHANGE-015] — Add practical DRY, KISS and SOLID guidance

- User story: US-015 — Explain DRY, KISS and SOLID as practical design guidance.
- Change type: Documentation
- Scope and summary: Defined DP-01 through DP-07 with applicability, evidence, verification and exceptions. Corrected
  rigid shorthand for single responsibility and open/closed, and added behavioral contract checks for Liskov. Routed
  agents and readers to the dedicated guidance, updated record templates and advanced the recipe to v3.2.
- Principle / requirement IDs: DP-01 through DP-07, documentation routing, evidence-based verification.
- Files and components: `docs/ENGINEERING-PRINCIPLES.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Estimated changed physical lines: Documentation-only change; source-code phase target is not applicable.
- Local commit: `a16876f` (guidance); delivery evidence recorded in a follow-up documentation change.
- Remote branch / pull request: `main` → `origin/main` (fast-forward push; no pull request).
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-015.
- Deployment: Not applicable; documentation-only guidance.
- Status: Verified; guidance commit pushed.
- Risks, limitations and follow-up: Guidance has not been exercised against application code in this repository.

### 2026-12-18 [CHANGE-014] — Add a continuous feature implementation policy

- User story: US-014 — Add a reusable feature implementation policy.
- Change type: Documentation
- Scope and summary: Added FI-01 as a dedicated feature execution policy. Defined the phase loop, checks, diff review,
  local commits and automatic progression within defined feature scope. Reconciled agent, recipe and README approval
  language while retaining separate authorization for remote, destructive and shared-state actions.
- Principle / requirement IDs: FI-01, phased delivery, readability, evidence-based verification, human accountability
- Files and components: `docs/FEATURE-IMPLEMENTATION.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `CHANGELOG.md`
- Estimated changed physical lines: Documentation-only governance update; source-code phase target is not applicable.
- Local commit: `f777d25` (policy); delivery record follows in Git history.
- Remote branch / pull request: `main` → `origin/main` (policy commit pushed; no pull request).
- Verification and evidence: See `docs/VERIFICATION.md` CHANGE-014.
- Deployment: Not applicable; documentation-only governance update.
- Status: Verified; policy commit pushed.
- Risks, limitations and follow-up: Standing authorization applies only to local commits within defined feature scope.

### 2026-12-11 [CHANGE-013] — Separate agent handoffs from human change history and add bug-fix records

- User story: US-013 — Separate agent handoffs from human change history and add bug-fix records.
- Change type: Documentation
- Scope and summary: Added `Handoff.md` as the agent-facing current-work record and explicitly distinguished it from
  the human-facing `docs/CHANGELOG.md`. Added `docs/bug-fixes/` as a searchable wiki-style library with entry rules and
  a reusable template for recording specific bugs, reasons, fixes and verification evidence.
- Principle / requirement IDs: Context engineering, single source of truth, documentation routing,
  evidence-based verification, maintainability, user-story traceability
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`, `docs/bug-fixes/`, `docs/USER-STORIES.md`,
  `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Estimated changed physical lines: Documentation-only change; implementation source-code phase target is not applicable.
- Local commit: `538be0a`
- Remote branch / pull request: `main` → `origin/main` (pushed; no pull request)
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and
  `bash scripts/validate-governance.sh` passed; manual documentation review is recorded in
  `docs/VERIFICATION.md` CHANGE-013.
- Deployment: Not applicable; documentation-only governance update
- Status: Verified
- Risks, limitations and follow-up: The bug-fix index is initially empty; future agents must add and index one entry
  for each actual bug fix or error resolution.

### 2026-12-11 [CHANGE-012] — Make agent safety and challenge rules explicit

- User story: US-012 — Make agent safety and challenge rules explicit.
- Change type: Documentation
- Scope and summary: Added a dedicated hard-rules section to `AGENTS.md`. It requires approval and a concrete plan for
  database or shared-state changes, safeguards destructive actions, requires constructive pushback on flawed or unclear
  plans, keeps Git and deployment actions approval-gated, and requires evidence-backed reporting.
- Principle / requirement IDs: Human accountability, least privilege, recoverability, evidence-based verification,
  constructive challenge, phase-gated delivery
- Files and components: `AGENTS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Estimated changed physical lines: Documentation-only change; implementation source-code phase target is not applicable.
- Local commits: `6727c48`, `0cda01f`, `a9fe331`
- Remote branch / pull request: `main` → `origin/main` (no pull request)
- Verification and evidence: `git diff --check`, `git diff --cached --check`, `bash -n scripts/validate-governance.sh`,
  `bash scripts/validate-governance.sh` and the staged-diff review passed. `git fetch origin main` passed before the
  change; local `HEAD` and `origin/main` matched at `823b679`, so no merge was required. `git push origin main` and
  the post-push remote-equality check passed.
- Deployment: Not applicable; documentation-only governance update
- Status: Verified
- Risks, limitations and follow-up: The rules govern agent behavior; they do not replace project-specific database,
  security or deployment plans.

### 2026-12-11 [CHANGE-011] — Add client-friendly case-study writing instruction

- User story: US-011 — Standardize client-friendly case-study writing.
- Change type: Documentation
- Scope and summary: Added a dedicated instruction under `docs/case-studies` for the existing five-section format. Each
  section now starts with a short client- and HR-friendly TL;DR sentence, followed only by supporting details needed to
  prove or clarify the point.
- Principle / requirement IDs: Documentation routing, evidence-based communication, readability, maintainability,
  case-study traceability
- Files and components: `docs/case-studies/WRITING-INSTRUCTIONS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`,
  `docs/VERIFICATION.md`
- Estimated changed physical lines: Documentation-only change; implementation source-code phase target is not applicable.
- Local commit:
- Remote branch / pull request:
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and
  `bash scripts/validate-governance.sh` passed; manual structure review confirmed the five sections and TL;DR-first
  guidance in `docs/VERIFICATION.md` CHANGE-011.
- Deployment: Not applicable; documentation-only guidance
- Status: Verified
- Risks, limitations and follow-up: No existing case-study content was rewritten; future case studies must apply this
  instruction.

### 2026-12-10 [CHANGE-010] — Refactor agent instructions into a concise entry point

- User story: US-010 — Keep agent instructions concise without losing governance.
- Change type: Documentation
- Scope and summary: Refactored `AGENTS.md` into a concise enforcement and routing map. Preserved mandatory workflow, phase sizing, readability, traceability, approvals, learning-oriented handoffs and document routing while keeping detailed methodology in `PROJECT-RECIPE.md`.
- Principle / requirement IDs: Context engineering, single source of truth, documentation routing, phase-gated delivery, evidence-based verification
- Files and components: `AGENTS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Estimated changed physical lines: 64 lines in `AGENTS.md`; documentation and record changes are not implementation source code.
- Local commit: `6b53d76`
- Remote branch / pull request: `main` → `origin/main`
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; controls and routing reviewed against the prior file and `PROJECT-RECIPE.md`; recorded in `docs/VERIFICATION.md` CHANGE-010.
- Deployment: Not applicable; documentation-only governance update
- Status: Verified
- Risks, limitations and follow-up: Detailed methodology remains intentionally delegated to `PROJECT-RECIPE.md`; future changes to that authority should update routing references if its section structure changes.

### 2026-12-10 [CHANGE-009] — Add concise learning-oriented phase handoffs

- User story: US-009 — Make implementation handoffs concise and teachable.
- Change type: Documentation
- Scope and summary: Added a learning-oriented handoff requirement that leads with a concise recap, briefly explains jargon, architecture and approach, and offers optional deeper explanation or an A/B quiz.
- Principle / requirement IDs: Context engineering, human accountability, evidence-based verification, maintainability
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, root `CHANGELOG.md`
- Estimated changed physical lines: Documentation-only change; implementation source-code target not applicable.
- Local commit:
- Remote branch / pull request:
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; handoff guidance reviewed and recorded in `docs/VERIFICATION.md` CHANGE-009.
- Deployment: Not applicable; documentation-only governance update
- Status: In progress
- Risks, limitations and follow-up: The A/B quiz is optional and supplements, but does not replace, technical verification.

### 2026-12-09 [CHANGE-008] — Revise source width and implementation phase target

- User story: US-008 — Adopt a 120-character width and approximately 50-line phase target.
- Change type: Documentation
- Scope and summary: Updated the repository guidance and portable validator from a 100-character source width and 200-line phase limit to a 120-character maximum and an approximately 50-line source-code phase target. Clarified that the target is not a hard ceiling and must not be gamed through minification, padding or artificial splitting.
- Principle / requirement IDs: Readability, phased delivery, evidence-based verification, maintainability
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `.editorconfig`, `scripts/validate-governance.sh`, governance records and changelogs
- Estimated changed physical lines: Documentation and configuration change; implementation source-code target not applicable to this update.
- Local commit:
- Remote branch / pull request:
- Verification and evidence: `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; policy references reviewed and recorded in `docs/VERIFICATION.md` CHANGE-008.
- Deployment: Not applicable; documentation and governance configuration only
- Status: Verified
- Risks, limitations and follow-up: The approximately 50-line target requires phase planning and review; it is not automatically counted by the validator.

### 2026-12-06 [CHANGE-005] — Route design work to a dedicated guidance document

- User story: As the project owner, I want design guidance separated from general agent instructions, so that design principles are easier to maintain and reliably loaded for design-related work.
- Change type: Documentation
- Scope and summary: Added `docs/DESIGN.md` and routing instructions so design-specific guidance is loaded when UI/UX, accessibility, responsive or design-system work is planned.
- Principle / requirement IDs: Documentation routing, design system, accessibility, component contracts
- Files and components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `docs/DESIGN.md`, `docs/USER-STORIES.md`, `docs/VERIFICATION.md`
- Estimated changed physical lines: 95
- Verification and evidence: `git diff --check` passed; routing and source-of-truth references reviewed.
- Deployment: Not applicable; documentation-only repository
- Status: Verified
- Risks, limitations and follow-up: Other agents may require their own instruction-file adapters; visual design still requires human review where judgment is material.

### 2026-12-06 [CHANGE-006] — Standardize shared page spacing and shell alignment

- User story: As a product owner, I want all routes to inherit one responsive shell-spacing system, so that navigation, titles and content remain aligned as new pages are added.
- Change type: Documentation
- Scope and summary: Added a shared-shell spacing guardrail, responsive starting values, implementation sequence and acceptance criteria.
- Principle / requirement IDs: Design source of truth, responsive layout, reusable components, contract-based composition
- Files and components: `docs/DESIGN.md`, `docs/USER-STORIES.md`, `docs/VERIFICATION.md`, `docs/CHANGELOG.md`
- Estimated changed physical lines: 35
- Verification and evidence: `git diff --check` and `bash scripts/validate-governance.sh` passed; guidance reviewed for one shell source of truth and responsive starting values.
- Deployment: Not applicable; documentation-only repository
- Status: Verified
- Risks, limitations and follow-up: Validate values against the selected reference page and human visual review before using them in an application.

### 2026-12-08 [CHANGE-007] — Add reusable UX flow verification

- User story: As a product owner, I want every important user flow checked from start to completion, so that users can understand the next action, recover from failure and finish tasks on small screens.
- Change type: Documentation
- Scope and summary: Added a reusable UX checklist and verification record for complete flows, decision context, editable work, failure recovery and responsive edge cases.
- Principle / requirement IDs: UX flow, accessibility, responsive design, recoverability, human-assisted verification
- Files and components: `docs/DESIGN.md`, `docs/USER-STORIES.md`, `docs/VERIFICATION.md`, `docs/CHANGELOG.md`
- Estimated changed physical lines: 25
- Verification and evidence: `git diff --check` and `bash scripts/validate-governance.sh` passed; checklist content reviewed.
- Deployment: Not applicable; documentation-only repository
- Status: Verified
- Risks, limitations and follow-up: Actual interaction counts and visual results require project-specific human-assisted verification.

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

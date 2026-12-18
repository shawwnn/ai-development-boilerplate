# User Stories

Record the intent behind every change and link it to requirements, principles, commits and verification.

## Story template

### [US-###] [Short title]

- As a [user / owner / operator / maintainer], I want [capability or change], so that [value].
- Context and problem:
- Applicable principles: [cite relevant stable IDs, e.g. DP-01 or API-01, with a short rationale]
- Acceptance criteria:
- Scope and exclusions:
- Files or components:
- Local commit: `3607b94`
- Remote branch / pull request: `main` → `origin/main`
- Verification evidence: `docs/records/VERIFICATION.md` CHANGE-004; governance validation passed.
- Deployment status:
- Status: Draft | Approved | In progress | Verified | Deferred | Rejected

## Active stories

### [US-022] Organize supporting documents under one root agent guide

- As the repository owner, I want `AGENTS.md` to be the sole root document and supporting documents grouped by
  purpose, so agents and people can find the current guidance and records.
- Context and problem: Guidance is split between the root and `docs/`, and two changelogs overlap.
- Applicable principles: DP-01, DP-02, recipe section 27 and the repository change workflow.
- Acceptance criteria: Keep one root `AGENTS.md`; move supporting documents to the previewed directories; retain
  the older changelog as an archive; update active references and validation; verify routing and file inventory.
- Scope and exclusions: Repository documentation, governance checks and owner-authorized delivery to `origin/main`.
  Preserve historical entries and content. No application code or deployment.
- Files or components: Root documents, `docs/`, `scripts/validate-governance.sh`, `AGENTS.md` and CI routing.
- Local commit: `142f321` organized the supporting documents. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `142f321`; remote ref confirmed. No pull request.
- Verification evidence: CHANGE-022 in `docs/records/VERIFICATION.md` and BUG-001 in the bug-fix library.
- Deployment status: Not applicable.
- Status: Verified.

### [US-021] Make agent guidance easier to load and follow

- As the repository owner, I want a concise `AGENTS.md`, so agents can find the rules needed for each task.
- Context and problem: The entry point repeats recipe details and requires reading the full recipe before every change.
- Applicable principles: DP-01, DP-02, FI-01 and recipe sections 3, 16, 20 and 27.
- Acceptance criteria: Keep safety, approval, traceability and verification rules; route detailed guidance by task.
  Align other mandatory reading instructions, preserve principle-extension requirements and validate active links.
- Scope and exclusions: Documentation, governance verification and owner-authorized local commits and
  fast-forward delivery to `origin/main`. No application changes or deployment.
- Files or components: `AGENTS.md`, `PROJECT-RECIPE.md`, `docs/FEATURE-IMPLEMENTATION.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md` and `docs/VERIFICATION.md`.
- Local commit: `3d751ea` simplified the guidance. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `3d751ea` and the remote ref was confirmed.
  No pull request.
- Verification evidence: CHANGE-021 in `docs/VERIFICATION.md`; governance and routing checks passed.
- Deployment status: Not applicable.
- Status: Verified.

### [US-020] Rename and extend the UI design guide

- As the project owner, I want a UI design lifecycle guide, so agents can plan, validate and implement interfaces
  using consistent evidence and developer-ready specifications.
- Context and problem: `docs/DESIGN.md` covers implementation and UX checks but lacks an explicit artifact lifecycle.
- Applicable principles: DP-01, FI-01, single source of truth, accessibility and evidence-based verification.
- Acceptance criteria: Rename the guide to `docs/UI-DESIGN.md` and update active references. Cover research and
  discovery, ideation, prototyping, testing and handoff, including the requested artifacts. Compare useful
  community UXPeak guidance with existing rules and identify its provenance. Scale artifacts to project needs.
- Scope and exclusions: Documentation, routing and governance checks only. No application changes, external skill
  installation or deployment. The owner authorized fast-forward delivery to `origin/main`. Preserve historical records.
- Files or components: `docs/UI-DESIGN.md`, `docs/DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `scripts/validate-governance.sh`, `Handoff.md` and the story, changelog and verification records.
- Local commit: `5e6e740` added the UI design guide and routing. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `5e6e740`; remote ref confirmed. No pull request.
- Verification evidence: `docs/VERIFICATION.md` CHANGE-020.
- Deployment status: Not applicable.
- Status: Verified.

### [US-019] Extract the spec-driven lifecycle

- As the project owner, I want the SDD lifecycle in `SPEC.md`, so agents can find it through concise references.
- Context and problem: Recipe section 18 contains the lifecycle inline.
- Applicable principles: Single source of truth, DP-01, recipe sections 18–20 and FI-01.
- Acceptance criteria: Move the existing lifecycle to `SPEC.md`, link it from the recipe and agent guidance,
  index it in the README, and verify the references and governance checks.
- Scope and exclusions: Documentation and required-file validation only. Preserve the lifecycle requirements;
  no application behavior, remote delivery or deployment changes.
- Files or components: `SPEC.md`, `PROJECT-RECIPE.md`, `AGENTS.md`, `README.md`,
  `scripts/validate-governance.sh`, `Handoff.md` and the story, changelog and verification records.
- Local commit: `9a8d6cb` extracted the lifecycle. This follow-up records delivery evidence.
- Remote branch / pull request: `origin/main` fast-forwarded to `9a8d6cb` and the remote ref was confirmed.
  No pull request was used.
- Verification evidence: `docs/VERIFICATION.md` CHANGE-019.
- Deployment status: Not applicable.
- Status: Verified.

### [US-018] Route REST API design guidance

- As the project owner, I want reusable REST API guidance, so agents design and review predictable, compatible
  HTTP interfaces consistently across projects.
- Context and problem: Recipe section 11 covers API contracts broadly but does not route agents to specific REST
  conventions for resources, methods, errors, formats and changes.
- Applicable principles: API-01 through API-08, DP-01, DP-02, and recipe section 11.
- Acceptance criteria: Define all eight conventions with applicability, evidence, verification and exceptions. Route
  agents to the guidance from the recipe and entry point, index it in the README, and update traceability templates.
- Scope and exclusions: Documentation and repository checks only. Preserve existing API contracts. The owner
  authorized committing and delivering these changes to `origin/main`. No application or deployment changes.
- Files or components: `docs/API-DESIGN.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Local commit: `56a405b` added the REST guidance and its records.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `56a405b`; remote ref confirmed.
  No pull request. Delivery evidence is recorded in the follow-up documentation commit.
- Verification evidence: `docs/VERIFICATION.md` CHANGE-018.
- Deployment status: Not applicable.
- Status: Verified; guidance pushed to `origin/main`.

### [US-017] Ignore macOS Finder metadata

- As the repository owner, I want `.DS_Store` ignored so Finder metadata stays out of Git changes.
- Context and problem: The root `.DS_Store` is untracked and the repository has no `.gitignore`.
- Applicable principles: Proportionate repository maintenance and focused Git changes from recipe sections 15 and 23.
- Acceptance criteria: Ignore `.DS_Store` at any depth, verify root and nested paths with Git, and preserve local files.
- Scope and exclusions: Add the ignore rule and update records. No deletion, history rewrite or other ignore rules.
- Files or components: `.gitignore`, `Handoff.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Local commit: `59eff04` added the ignore rule and records.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `59eff04`; remote ref confirmed.
- Verification evidence: `docs/VERIFICATION.md` CHANGE-017, Git ignore and governance checks passed.
- Deployment status: Not applicable.
- Status: Verified and pushed to `origin/main`.

### [US-016] Track the MVP stack and learning checkpoints

- As the project owner, I want one current stack and MVP learning record with a 15-day review cadence, so agents and I
  can see what the project uses, what has been verified, and which fundamentals we are learning next.
- Context and problem: The recipe covers MVP and technology selection, but no dedicated record lists the actual stack,
  review date, or the seven requested learning topics. No repository instruction currently checks a review cadence.
- Applicable principles: Single source of truth, incremental learning, evidence-based verification, documentation
  routing and proportionate maintenance; recipe sections 6, 8 and 26.
- Acceptance criteria: Add a reusable stack/MVP record covering folder structure, package management, Git, data
  structures, databases and SQL/ORMs, testing, and client/server interaction; distinguish chosen, proposed, deferred
  and not applicable technologies; record evidence, last review and next due date. Route agents to review it on project
  initialization and when due every 15 calendar days, and keep changes traceable.
- Scope and exclusions: Documentation, agent guidance and a separate local reminder. The boilerplate has no
  application stack to invent. Repository instructions cannot run by themselves between agent sessions.
- Files or components: `TECH-STACK.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`.
- Local commit: `8e2f2cd` added the stack record and routing; delivery evidence follows in Git history.
- Remote branch / pull request: `main` → `origin/main` fast-forwarded to `8e2f2cd`; no pull request.
- Verification evidence: `docs/VERIFICATION.md` CHANGE-016; governance checks and local reminder configuration.
- Deployment status: Not applicable; documentation-only change.
- Status: Verified; guidance pushed to `origin/main`.

### [US-015] Explain DRY, KISS and SOLID as practical design guidance

- As the project owner, I want accurate, reusable guidance for DRY, KISS and SOLID, so agents produce code that is
  readable, maintainable and appropriately extensible.
- Context and problem: The recipe names these principles but does not define them or distinguish them from rigid
  rules. Several proposed shorthand definitions could encourage unnecessary abstractions or incorrect designs.
- Applicable principles: Documentation routing, single source of truth, evidence-based verification and proportionate
  design guidance; new principle IDs DP-01 through DP-07.
- Acceptance criteria: Define each principle with intent, applicability, evidence, verification and exceptions;
  correct misleading shorthand; provide practical review questions and reputable sources. Route agents from the
  recipe and README to one dedicated document, and update the relevant templates and governance records.
- Scope and exclusions: Documentation-only guidance. No application code, skill package, external state, push or
  deployment. Preserve the existing US-014 work and unrelated files.
- Files or components: `docs/ENGINEERING-PRINCIPLES.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `Handoff.md`.
- Local commit: `a16876f` (guidance); delivery evidence recorded in a follow-up documentation change.
- Remote branch / pull request: `main` → `origin/main` (fast-forward push; no pull request).
- Verification evidence: `docs/VERIFICATION.md` CHANGE-015; governance and manual source review passed.
- Deployment status: Not applicable; documentation-only guidance.
- Status: Verified; guidance commit pushed

### [US-014] Add a reusable feature implementation policy

- As the project owner, I want a dedicated feature implementation policy, so agents can deliver approved features
  continuously in small, verified phases without repeated phase or local-commit requests.
- Context and problem: Feature execution rules are spread across the recipe and agent entry point. Existing requirements
  for approval before every phase and commit conflict with the requested standing authorization within approved scope.
- Applicable principles: FI-01 feature execution, phased delivery, readability, evidence-based verification, human
  accountability, traceability and recoverability.
- Acceptance criteria: A dedicated document defines approximately 50-line phases, 120-character source width, simple
  readable code, phase checks, diff review, local commits and automatic progression within approved scope. The recipe,
  agent entry point and README link to it and reconcile conflicting approval language. Push, merge, deployment,
  destructive actions and shared-state writes retain their separate approval gates.
- Scope and exclusions: Documentation and governance only; no application code or deployment. The owner authorized a
  local commit and a fast-forward push to `origin/main` for this change.
- Files or components: `docs/FEATURE-IMPLEMENTATION.md`, `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`,
  `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`, `CHANGELOG.md`.
- Local commit: `f777d25` (policy); delivery record follows in Git history.
- Remote branch / pull request: `main` → `origin/main` (policy commit pushed; no pull request).
- Verification evidence: `docs/VERIFICATION.md` CHANGE-014.
- Deployment status: Not applicable; documentation-only governance update.
- Status: Verified; policy commit pushed.

### [US-013] Separate agent handoffs from human change history and add bug-fix records

- As the project owner, I want agents to read and maintain an explicit `Handoff.md` while keeping `CHANGELOG.md` human-facing, so that agents can resume work reliably without confusing operational context with project history.
- Context and problem: The repository needs a durable agent handoff and a searchable wiki-style library for bug-fix decisions. Existing `docs` content does not yet include a dedicated `docs/bug-fixes` directory.
- Applicable principles: Context engineering, single source of truth, documentation routing, evidence-based verification, maintainability, user-story traceability
- Acceptance criteria: `AGENTS.md` explicitly routes agents to `Handoff.md`; the guidance distinguishes `Handoff.md` as agent-facing and `docs/CHANGELOG.md` as human-facing; agents are required to record their latest work in the handoff; `docs/bug-fixes/` exists with searchable entry guidance and a reusable template requiring the bug or error, fix, reason, evidence and status; governance records are updated.
- Scope and exclusions: Documentation and agent-governance guidance only. Do not invent a historical bug-fix entry, commit, push or deploy.
- Files or components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `Handoff.md`, `docs/bug-fixes/README.md`, `docs/bug-fixes/BUG-FIX-TEMPLATE.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Local commit: `538be0a`
- Remote branch / pull request: `main` → `origin/main` (pushed; no pull request)
- Verification evidence: `docs/VERIFICATION.md` CHANGE-013; documentation structure, wording, whitespace and governance validation reviewed.
- Deployment status: Not applicable; documentation-only governance update
- Status: Verified

### [US-001] Establish scalable project governance

- As the project owner, I want local agent instructions and traceability templates, so that new projects consistently apply my engineering principles.
- Applicable principles: Governance, documentation, user-story traceability
- Acceptance criteria: Local instructions exist; every change requires a story and changelog entry; verification is recorded.
- Status: Verified

### [US-002] Standardize readable, reusable and PWA-ready implementation

- As the project owner, I want consistent line width, phase, file, function, component and PWA rules, so that projects remain readable, maintainable and adaptable across compatible contexts.
- Applicable principles: Readability, phased delivery, cohesion, contracts, reusability, PWA readiness
- Acceptance criteria: 100-character source width; 200 changed lines per phase; 150–200-line file preference; 250-line explanation threshold; 30-line function preference; contract-based components; PWA checklist for applicable web projects. Historical baseline superseded by US-008 for current width and phase-target policy.
- Status: Verified

### [US-008] Adopt a 120-character width and approximately 50-line phase target

- As the project owner, I want implementation phases to target approximately 50 changed source-code lines, so that each phase remains easy to review without turning the target into a mechanical ceiling.
- Context and problem: The prior 100-character and 200-line guidance does not match the owner’s current phase-gating practice. The new rule must encourage small, independently verifiable phases without rewarding minification, artificial splitting or padding.
- Applicable principles: Readability, phased delivery, evidence-based verification, maintainability
- Acceptance criteria: Human-written source lines use a 120-character maximum; implementation phases target approximately 50 changed source-code lines; work that exceeds the target continues in another cleanly verifiable phase unless a documented cohesion or atomicity exception is approved; no minification, artificial splitting or padding is used to meet the target; the editor baseline and source validator use 120 characters.
- Scope and exclusions: Update repository guidance, templates, records and the portable source-width check. This does not impose a universal language formatter or count documentation lines as implementation code.
- Files or components: `AGENTS.md`, `PROJECT-RECIPE.md`, `README.md`, `.editorconfig`, `scripts/validate-governance.sh`, governance records and changelogs
- Local commit:
- Remote branch / pull request:
- Verification evidence: `docs/VERIFICATION.md` CHANGE-008; `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; policy references reviewed.
- Deployment status: Not applicable; documentation and governance configuration only
- Status: Verified

### [US-009] Make implementation handoffs concise and teachable

- As a learning project owner, I want each implementation phase to end with a concise recap and an option to request more detail, so that I can understand and explain the code without being overwhelmed.
- Context and problem: The owner is continuously learning and wants jargon, architecture, approach and implementation decisions explained in plain language. Long explanations should be opt-in, and a short A/B quiz may be offered to reinforce understanding.
- Applicable principles: Context engineering, human accountability, evidence-based verification, maintainability
- Acceptance criteria: Phase handoffs lead with a concise recap; explain the implemented behavior, key jargon, architecture and approach briefly; provide an explicit option such as “Explain further”; offer a short answerable-by-A-or-B quiz when useful; surface uncertainty or questionable assumptions instead of treating the owner’s request as infallible; never imply understanding or verification that did not occur.
- Scope and exclusions: Update agent guidance, the methodology and governance records. This does not require a quiz for every phase or replace technical verification with a quiz.
- Files or components: `AGENTS.md`, `PROJECT-RECIPE.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Local commit:
- Remote branch / pull request:
- Verification evidence: `docs/VERIFICATION.md` CHANGE-009; `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; handoff guidance reviewed.
- Deployment status: Not applicable; documentation-only governance update
- Status: In progress

### [US-010] Keep agent instructions concise without losing governance

- As the project owner, I want `AGENTS.md` to be a concise enforcement map, so that agents load the right rules without maintaining duplicated methodology.
- Context and problem: `AGENTS.md` is short but combines routing, workflow, implementation standards, traceability, approvals and delivery policy. The detailed rules already belong in `PROJECT-RECIPE.md`; the entry point should preserve critical controls while reducing duplication and ambiguity.
- Applicable principles: Context engineering, single source of truth, documentation routing, phase-gated delivery, evidence-based verification
- Acceptance criteria: `AGENTS.md` clearly states authority and read order; preserves mandatory workflow, phase-size and readability guardrails, traceability, approvals, learning-oriented handoffs and document routing; points detailed policy to `PROJECT-RECIPE.md` without weakening it; no critical governance requirement is silently removed; validator and diff checks pass.
- Scope and exclusions: Refactor the repository instruction entry point and update its governance records. Do not remove or materially rewrite methodology from `PROJECT-RECIPE.md`, alter application code, commit, push or deploy.
- Files or components: `AGENTS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Local commit: `6b53d76`
- Remote branch / pull request: `main` → `origin/main`
- Verification evidence: `docs/VERIFICATION.md` CHANGE-010; `git diff --check`, `bash -n scripts/validate-governance.sh` and `bash scripts/validate-governance.sh` passed; mandatory controls and routing reviewed against the prior file and `PROJECT-RECIPE.md`.
- Deployment status: Not applicable; documentation-only governance update
- Status: Verified

### [US-011] Standardize client-friendly case-study writing

- As a project owner, I want a dedicated case-study writing instruction, so that case studies communicate value clearly to clients and HR readers without unnecessary detail.
- Context and problem: Case studies need a consistent five-section structure and a concise opening statement in each section so readers can understand the point before reviewing evidence.
- Applicable principles: Documentation routing, evidence-based communication, readability, maintainability, case-study traceability
- Acceptance criteria: A dedicated instruction exists under `docs/case-studies`; it preserves the five sections Title, Problem, Solution, Outcome and Trade-off(s); every section starts with a short client- and HR-friendly TL;DR sentence; supporting detail is limited to what proves or clarifies the point; examples use evidence-based, plain language.
- Scope and exclusions: Documentation-only guidance and traceability records. This does not rewrite existing case studies, change the engineering recipe, or create a case study from this documentation change.
- Files or components: `docs/case-studies/WRITING-INSTRUCTIONS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Local commit:
- Remote branch / pull request:
- Verification evidence: `docs/VERIFICATION.md` CHANGE-011; `git diff --check`, `bash -n scripts/validate-governance.sh` and
  `bash scripts/validate-governance.sh` passed; manual structure review passed.
- Deployment status: Not applicable; documentation-only guidance
- Status: Verified

### [US-012] Make agent safety and challenge rules explicit

- As the project owner, I want explicit hard rules for database changes, destructive actions and questionable plans, so that agents protect shared state and surface problems before acting.
- Context and problem: Existing methodology requires approval, evidence and constructive challenge, but the entry-point instructions should state these non-negotiable behaviors directly where agents look first.
- Applicable principles: Human accountability, least privilege, recoverability, evidence-based verification, constructive challenge, phase-gated delivery
- Acceptance criteria: `AGENTS.md` has a dedicated hard-rules section; database/schema/data or other externally state-changing work requires explicit owner permission and a concrete plan before execution; destructive or irreversible actions require the same safeguards; agents must push back on incorrect, unsafe or materially ambiguous requests, explain the concern and ask for clarification rather than silently guessing; commit, push, merge and deployment remain approval-gated; verification claims are evidence-based.
- Scope and exclusions: Update the concise agent entry point and its governance records. Do not change the detailed recipe, application code, database state, remote history or deployment behavior beyond the requested local commit and push workflow.
- Files or components: `AGENTS.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md`, `docs/VERIFICATION.md`
- Local commits: `6727c48`, `0cda01f`, `a9fe331`
- Remote branch / pull request: `main` → `origin/main` (no pull request)
- Verification evidence: `docs/VERIFICATION.md` CHANGE-012; whitespace, governance, staged-diff, manual policy, push and final remote synchronization checks passed.
- Deployment status: Not applicable; documentation-only governance update
- Status: Verified

### [US-005] Route design work to a dedicated guidance document

- As the project owner, I want design guidance separated from general agent instructions, so that design principles are easier to maintain and reliably loaded for design-related work.
- Applicable principles: Documentation routing, design system, accessibility, component contracts
- Acceptance criteria: `docs/DESIGN.md` exists; `AGENTS.md` routes design work to it; `PROJECT-RECIPE.md` and `README.md` link to it; design verification is recorded.
- Status: Verified

### [US-006] Standardize shared page spacing and shell alignment

- As a product owner, I want all routes to inherit one responsive shell-spacing system, so that navigation, titles and content remain aligned as new pages are added.
- Applicable principles: Design source of truth, responsive layout, reusable components, contract-based composition
- Acceptance criteria: One approved reference page; one shared shell-spacing token or class; no route-specific outer-padding patches; 16/24/32/48px starting guidance reviewed against the project; all required breakpoints verified.
- Status: Verified

### [US-007] Standardize reusable UX flow verification

- As a product owner, I want every important user flow checked from start to completion, so that users can understand the next action, recover from failure and finish tasks on small screens.
- Applicable principles: UX flow, accessibility, responsive design, recoverability, human-assisted verification
- Acceptance criteria: Full flow is traced; actions and waits are counted; blocked states explain recovery; input is preserved after failure; narrow-screen, keyboard-open, incomplete-input, empty-state and failed-save cases are tested.
- Status: Verified

### [US-003] Enforce reusable governance verification

- As the project owner, I want local governance checks and a formatter baseline, so that generated projects start with enforceable quality and traceability controls.
- Context and problem: The boilerplate documented governance requirements but did not yet validate its records or provide a portable formatting baseline.
- Applicable principles: Governance, traceability, readable implementation, evidence-based verification, deferred scope
- Acceptance criteria: A local validator checks required governance files and record structure; CI runs it; `.editorconfig` establishes the 120-character baseline; security verification is reconciled; technology-specific limits remain explicitly deferred. The original 100-character baseline was superseded by US-008.
- Scope and exclusions: This phase covers repository-agnostic checks and documentation. It does not select a language formatter, enable remote repository settings, or add application tests.
- Files or components: `scripts/validate-governance.sh`, `.github/workflows/validate-governance.yml`, `.editorconfig`, governance records and README guidance
- Local commit: `87d2c0f`
- Remote branch / pull request: `origin/main` (no pull request)
- Verification evidence: `docs/VERIFICATION.md` CHANGE-003; local validator and Git checks passed.
- Deployment status: Not applicable; documentation and CI configuration only
- Status: Verified

### [US-004] Require bounded data-loading guardrails

- As the project owner, I want every data-loading feature to define resource limits, so that repeated user actions cannot cause uncontrolled memory, DOM, client-cache, server, or database growth.
- Context and problem: A user may click, refresh, scroll, or expand a result view repeatedly. The boilerplate needs a simple, technology-neutral rule that requires explicit limits and a burst-interaction test.
- Applicable principles: System-level thinking, non-functional requirements, realistic scalability, idempotency and deduplication, observability, evidence-based verification
- Acceptance criteria: The recipe requires explicit limits for requests, retries, cache, retained data, DOM growth, memory, and server usage; uses 20 cached result sets as an example cap; requires a 100-action stress test; and requires the limits and results to be recorded.
- Scope and exclusions: Documentation and reusable record guidance only. No language-specific runtime helper, application code, or universal memory threshold is added.
- Files or components: `PROJECT-RECIPE.md`, `README.md`, root and docs changelogs, user stories and verification records
- Local commit:
- Remote branch / pull request:
- Verification evidence:
- Deployment status: Not applicable; documentation-only repository
- Status: Verified

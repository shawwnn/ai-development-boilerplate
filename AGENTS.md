# Repository Instructions

This repository is a reusable AI-assisted software engineering boilerplate. Read this file first, then read
`PROJECT-RECIPE.md`, `Handoff.md` and the relevant project documents before making changes.

## Authority and working context

- `PROJECT-RECIPE.md` is the authoritative methodology; it routes SDD work to `SPEC.md`. Do not duplicate its
  detailed rules here.
- Repository documents contain project-specific requirements, decisions, records and verification evidence.
- Inspect the actual repository and working tree before acting. Preserve unrelated user changes.
- Distinguish confirmed facts, assumptions, recommendations, implementation, verification, approval and deployment.
- Never claim an API, capability, test, review or result that was not actually verified.

## Hard rules (non-negotiable)

- Do not change a database, schema, migration, persistent data, permission policy or other shared external state
  without explicit owner permission and a concrete plan covering the exact target, impact, backup or rollback,
  verification and stop conditions. Read-only inspection is not a write authorization.
- Do not perform destructive or irreversible actions—such as deletion, reset, overwrite, force-push, history rewrite,
  credential rotation or deployment—without explicit approval, exact target confirmation and a recoverable plan.
  Prefer reversible operations and stop when the target or recovery path is unclear.
- Push back when a request or plan is incorrect, unsafe, contradictory, or materially ambiguous. Explain the concrete
  concern, identify the missing decision or evidence, and ask focused clarification; never silently guess or implement
  a flawed plan. Present two or three actionable options with trade-offs when owner input is needed.
- A request to implement a defined feature or approval of its scoped plan authorizes local commits and phase
  progression within that scope under `docs/FEATURE-IMPLEMENTATION.md`. Other commits, pushes, merges and deployments
  require separate explicit approval. Before an authorized Git operation, review status and diff, protect unrelated
  changes, and record the result and verification evidence.
- Report only evidence-backed results. Mark assumptions, skipped checks, unresolved risks and deployment status
  explicitly; do not turn an intended action into a claim that it happened.

## Required change workflow

1. Before changing any file, create or update a story in `docs/USER-STORIES.md`.
2. Identify the applicable requirements, principles, phase, risks, scope, exclusions and acceptance criteria.
3. Plan proportionate, incremental work. For feature work, follow the recipe's branch, architecture, reuse and
   phase-gate rules.
4. Implement readable, formatted, syntactically valid code within the repository's 120-character source limit;
   document exceptions for generated files, lockfiles, snapshots, migrations and vendor code.
5. Target approximately 50 changed source-code lines per implementation phase. Continue at a clean boundary when larger;
   document justified cohesion or atomicity exceptions. Never minify, pad or artificially split work to meet the target.
6. Update `docs/CHANGELOG.md` for every documentation, code, configuration, security, branch, commit or feature change.
7. Run relevant checks and record actual commands, results, findings, risks and manual evidence in
   `docs/VERIFICATION.md` or the implementation record.
8. Review the actual diff and changelog before reporting completion. Resolve blocking findings and disclose limitations.
9. Follow `docs/FEATURE-IMPLEMENTATION.md` for local feature commits and automatic progression within approved scope.
   Do not push, merge or deploy without separate explicit approval. Record the local commit and remote/deployment status
   accurately; leave unapproved delivery steps pending.
10. End each implementation phase with a concise learning-oriented handoff: recap the change, explain key jargon,
    architecture and approach briefly, and offer “Explain further” or an optional A/B quiz.

## Agent handoff and documentation records

- `Handoff.md` is the agent-facing current-work record. Every agent must read it before acting and update it with a
  concise report of the latest completed work, files changed, verification, current status, blockers or risks and the
  next action before handing work to another agent or ending an implementation phase.
- `docs/CHANGELOG.md` is the human-facing project history. Keep it updated for every change, but do not use it as a
  substitute for the operational handoff in `Handoff.md`.
- Every bug fix or error resolution must have one searchable entry under `docs/bug-fixes/`. Record the specific
  problem, reason or root cause, fix, affected files, verification, status and related records. Use the library
  instructions and template there; do not invent an entry for a bug that was not actually investigated or fixed.

## Reusable implementation guardrails

- Prefer cohesive files of 150–200 physical lines; explain files over 250 lines. Prefer functions of about 30 lines.
- Components and functions need explicit inputs, outputs, errors and side effects; keep them cohesive, contract-based,
  implementation-agnostic and reusable.
- Split functions only when clarity improves, and use adapters when compatible contracts differ.
- Apply the recipe's requirements, data-loading, architecture, API, security, testing, deployment, reliability and
  maintenance controls proportionately. Relevant detail is in `PROJECT-RECIPE.md`, especially sections 6–8 and
  18–31.
- For code design and review, apply relevant DRY, KISS and SOLID checks from `docs/ENGINEERING-PRINCIPLES.md`;
  justify abstractions against actual requirements rather than enforcing class or interface quotas.
- For new web applications, confirm the frontend choice required by recipe section 8. For UI or UX work, use the design
  routing below. For security work, apply the security checklist rather than making unsupported security claims.

## Traceability and extensible principles

Every change must link: user story → requirements/principles → files → phase → local commit → remote branch or
pull request → verification → deployment, or explicitly record that deployment is not applicable.

When adding a principle, give it a stable ID, intent, applicability, required evidence, verification method and
exceptions. Update the README index and relevant templates without duplicating the full principle. If it changes how
agents plan, implement, verify, document, commit, push or deliver work, update `AGENTS.md`, the relevant principle
document, `PROJECT-RECIPE.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md` and `docs/VERIFICATION.md` in the same
phase. Before reporting that phase complete, follow the applicable commit, push and deployment record rules.

## Documentation routing

- MVP scope, actual technology choices and incremental learning: read `TECH-STACK.md` when starting a project or
  planning stack-dependent work. Review it every 15 calendar days while the project is active; at each agent session,
  check whether its review is due and record evidence or an overdue blocker. The recipe defines the review method.
- Overall methodology, lifecycle, phase gates and records: `PROJECT-RECIPE.md`.
- Spec-driven development, from specification through verification: `SPEC.md`.
- DRY, KISS and SOLID definitions and review evidence: `docs/ENGINEERING-PRINCIPLES.md`.
- Continuous feature implementation, phase checks and local commits: `docs/FEATURE-IMPLEMENTATION.md`.
- UI, UX, visual design, responsive behavior, accessibility or design systems: read `docs/UI-DESIGN.md` before planning
  or changing files. Use its lifecycle and record applicable artifacts and verification evidence.
- REST API design, changes or review: read `docs/API-DESIGN.md` and apply the relevant API-01 through API-08
  checks. Record contract evidence and compatibility decisions.
- Security, privacy, secrets, dependencies, access, CI/CD or incidents: `SECURITY.md`.
- Deferred or out-of-scope work: `DEFERRED-SCOPE.md`.
- Current requirements, plans, decisions, implementation status and evidence: the relevant files under `docs/`.
- Agent handoff: read and update `Handoff.md` for current work status and next action.
- Bug-fix library: read `docs/bug-fixes/README.md` and use `docs/bug-fixes/BUG-FIX-TEMPLATE.md` for each fix.

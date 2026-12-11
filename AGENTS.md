# Repository Instructions

This repository is a reusable AI-assisted software engineering boilerplate. Read this file first, then read
`PROJECT-RECIPE.md` and the relevant project documents before making changes.

## Authority and working context

- `PROJECT-RECIPE.md` is the authoritative methodology; do not duplicate its detailed rules here.
- Repository documents contain project-specific requirements, decisions, records and verification evidence.
- Inspect the actual repository and working tree before acting. Preserve unrelated user changes.
- Distinguish confirmed facts, assumptions, recommendations, implementation, verification, approval and deployment.
- Never claim an API, capability, test, review or result that was not actually verified.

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
9. Do not commit, push or deploy without explicit approval. Before reporting an approved change complete, verify the
   records, create the complete local commit, push the approved commit to the configured remote, and record deployment
   evidence or that deployment is not applicable.
10. End each implementation phase with a concise learning-oriented handoff: recap the change, explain key jargon,
    architecture and approach briefly, and offer “Explain further” or an optional A/B quiz.

## Reusable implementation guardrails

- Prefer cohesive files of 150–200 physical lines; explain files over 250 lines. Prefer functions of about 30 lines.
- Components and functions need explicit inputs, outputs, errors and side effects; keep them cohesive, contract-based,
  implementation-agnostic and reusable.
- Split functions only when clarity improves, and use adapters when compatible contracts differ.
- Apply the recipe's requirements, data-loading, architecture, API, security, testing, deployment, reliability and
  maintenance controls proportionately. Relevant detail is in `PROJECT-RECIPE.md`, especially sections 6–8 and
  18–31.
- For new web applications, confirm the frontend choice required by recipe section 8. For UI or UX work, use the design
  routing below. For security work, apply the security checklist rather than making unsupported security claims.

## Traceability and extensible principles

Every change must link: user story → requirements/principles → files → phase → local commit → remote branch or
pull request → verification → deployment, or explicitly record that deployment is not applicable.

When adding a principle, give it a stable ID, intent, applicability, required evidence, verification method and
exceptions. Update the README index and relevant templates without duplicating the full principle. If it changes how
agents plan, implement, verify, document, commit, push or deliver work, update `AGENTS.md`, the relevant principle
document, `PROJECT-RECIPE.md`, `docs/USER-STORIES.md`, `docs/CHANGELOG.md` and `docs/VERIFICATION.md` in the same
approved phase. Before reporting that phase complete, follow the approved commit, push and deployment record rules.

## Documentation routing

- Overall methodology, lifecycle, phase gates and records: `PROJECT-RECIPE.md`.
- UI, UX, visual design, responsive behavior, accessibility or design systems: read `docs/DESIGN.md` before planning
  or changing files.
- Security, privacy, secrets, dependencies, access, CI/CD or incidents: `SECURITY.md`.
- Deferred or out-of-scope work: `DEFERRED-SCOPE.md`.
- Current requirements, plans, decisions, implementation status and evidence: the relevant files under `docs/`.

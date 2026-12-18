# Repository Instructions

This repository is a reusable AI-assisted software engineering boilerplate.

Read `docs/records/Handoff.md` before acting. Inspect the working tree and preserve unrelated changes.
Use `docs/engineering/PROJECT-RECIPE.md` as the authoritative methodology. Read the sections and project documents relevant to the task.

## Safety and approvals

- Do not change databases, schemas, migrations, persistent data, permissions or other shared external state without
  explicit owner permission and a plan for the exact target, impact, backup or rollback, verification and stop
  conditions.
- Obtain explicit approval, confirm the exact target and plan recovery before destructive or irreversible actions.
  Stop if the target or recovery path is unclear.
- Do not disclose proprietary code or sensitive data to external AI services without authorization.
- Challenge incorrect, unsafe, contradictory or materially ambiguous requests. Explain the concern and missing
  evidence or decision. When owner input is needed, present two or three actionable options with trade-offs.
- Defined feature requests or approved scoped plans authorize local phase commits and progression under
  `docs/engineering/FEATURE-IMPLEMENTATION.md`. Other commits, pushes, merges and deployments need separate approval.
- Before authorized Git operations, review status and diff, protect unrelated changes and record the result.

## Change workflow

1. Before changing any file, create or update a story in `docs/records/USER-STORIES.md`.
2. Identify relevant requirements, principles, scope, exclusions, risks and acceptance criteria. Plan proportionately.
3. Follow the recipe's architecture and implementation guidance. Keep code readable and valid. See recipe
   section 20 for line limits, phase targets and exceptions.
4. Verify the change, review the actual diff and resolve blocking findings. Record commands, results, risks and
   manual evidence in `docs/records/VERIFICATION.md` or the implementation record.
5. Update `docs/records/CHANGELOG.md` and `docs/records/Handoff.md`. Link the story, requirements, files, phase, commit, remote delivery,
   verification and deployment status. Mark pending or inapplicable steps accurately.
6. For feature phases, follow `docs/engineering/FEATURE-IMPLEMENTATION.md` for checks, local commits and progression.

End each implementation phase with a brief recap, key terms and approach, and offer “Explain further” or an
optional A/B quiz.

Report only verified results. Distinguish assumptions, recommendations, implementation, verification, approval and
deployment. Record each actual bug fix or error resolution using `docs/records/bug-fixes/README.md` and its template.

## Read by task

- **Requirements and significant changes** — `docs/engineering/SPEC.md` and recipe sections 6 and 18–19.
- **Architecture and code design** — recipe sections 9–10 and `docs/engineering/ENGINEERING-PRINCIPLES.md`. Apply relevant
  DRY, KISS and SOLID checks proportionately.
- **Feature execution** — `docs/engineering/FEATURE-IMPLEMENTATION.md`.
- **New web applications** — confirm the frontend choice with the owner as described in recipe section 8.
- **UI, UX, accessibility and design systems** — Read `docs/design/UI-DESIGN.md` before planning or changing interfaces.
  Follow its lifecycle and checks.
- **REST APIs** — `docs/engineering/API-DESIGN.md` for API-01 through API-08 checks and contract evidence.
- **Security, privacy, secrets, dependencies, access, CI/CD and incidents** — `docs/engineering/SECURITY.md` and recipe section 22.
- **Deferred work** — `docs/project/DEFERRED-SCOPE.md`.
- **New principles** — recipe section 27 for required evidence and record updates.

At each session check the review date in `docs/project/TECH-STACK.md`. For active projects, review every 15 calendar days
and record evidence or an overdue blocker. Read the stack record when starting a project or planning stack work.

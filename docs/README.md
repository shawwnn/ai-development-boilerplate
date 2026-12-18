# AI-Assisted Software Engineering Boilerplate

A reusable, technology-agnostic engineering playbook for starting and maintaining software projects with AI coding agents such as Codex and Claude Code.

## Background and purpose

This repository originated from a desire to stop repeating the same engineering instructions every time a new project or AI conversation begins. The original development recipe was expanded to incorporate system-level thinking, software architecture, architectural and design patterns, engineering-oriented prompt design, context engineering, and phase-gated quality governance.

The goal is not to prescribe one technology stack or implement every possible best practice. It is to evaluate relevant practices, choose the simplest justified solution, and preserve engineering decisions and verification evidence throughout the project lifecycle.

The playbook is a synthesis of established software engineering practices and personal development policies, not a formally certified industry standard.

## Repository contents

| File | Purpose |
|---|---|
| AGENTS.md | Sole root document and routing guide for agents |
| docs/README.md | Background, usage guide and starter prompts |
| docs/engineering/PROJECT-RECIPE.md | v3.4 engineering methodology and governance |
| docs/engineering/SPEC.md | Spec-driven development lifecycle, from requirements to verified implementation |
| docs/project/TECH-STACK.md | Project MVP, actual technology choices, seven learning checkpoints and 15-day review record |
| docs/engineering/FEATURE-IMPLEMENTATION.md | FI-01 feature execution loop, phase verification and local-commit authorization |
| docs/engineering/ENGINEERING-PRINCIPLES.md | DP-01 through DP-07 guidance for DRY, KISS and SOLID |
| docs/engineering/API-DESIGN.md | API-01 through API-08 REST design and contract review guidance |
| docs/design/UI-DESIGN.md | UI/UX lifecycle, design artifacts, implementation and verification guidance |
| docs/records/Handoff.md | Agent-facing current-work handoff and next-action record |
| docs/records/CHANGELOG.md | Current project change history |
| docs/records/archive/CHANGELOG-LEGACY.md | Preserved older change history |
| docs/records/bug-fixes/ | Searchable wiki-style records of specific bug fixes and error resolutions |
| docs/legal/LICENSE | License text |
| Quality controls | `.editorconfig`, validator script and GitHub Actions workflow |

Run `bash scripts/validate-governance.sh` before requesting review. The workflow uses the same command in CI. The boilerplate intentionally does not select a language-specific formatter or test runner; generated projects must add those adapters during initialization.

## Engineering principles

- System-level thinking: map boundaries, workflows, inputs, outputs, dependencies and failures.
- Software architecture: choose suitable architecture, component responsibilities, data models and API contracts before implementation.
- Design patterns: evaluate appropriate patterns and document significant decisions without overengineering.
- Spec-Driven Development: follow `docs/engineering/SPEC.md` to specify, clarify, plan, decompose, analyze, implement, verify and document.
- DRY, KISS and SOLID: use the definitions, exceptions and review prompts in `docs/engineering/ENGINEERING-PRINCIPLES.md`;
  apply YAGNI, separation of concerns, high cohesion and low coupling where appropriate.
- REST API design: use `docs/engineering/API-DESIGN.md` for resource naming, HTTP semantics, errors, formats and
  compatibility checks. Preserve existing contracts and document exceptions.
- Single Source of Truth: avoid independently maintained copies of authoritative state and business rules.
- Reusability: prefer modular, composable components, shared logic and standalone reusable button primitives.
- Realistic scalability, maintainability, security, privacy and accessibility throughout development.
- Bounded data loading: limit requests, retries, cache, retained data, DOM growth, memory and server load; test 100 rapid actions.
- Context engineering: preserve project knowledge in repository documentation rather than relying on chat history.
- MVP and stack record: initialize `docs/project/TECH-STACK.md` from project evidence and review it every 15 calendar days while
  active; agents check whether it is due when they begin work.
- Prompt design: translate approved requirements and architecture into precise implementation instructions.
- Evidence-based verification: automated tests, mandatory phase-gated code review and human-assisted verification where needed.
- FI-01 feature execution: verify and commit each local phase, then continue within the defined feature scope;
  `docs/engineering/FEATURE-IMPLEMENTATION.md` defines evidence, exceptions and stop conditions.
- Continuous documentation, deployment readiness, monitoring, recovery and maintenance.
- Durable case studies: preserve context, personal contribution, team contributions, obstacles, imperfect success, outcomes and transferable lessons for future portfolios and interviews.
- Security-by-default: run the reusable `docs/engineering/SECURITY.md` checklist for every project and significant change; treat exposed credentials as incidents requiring revocation, rotation, investigation and evidence.
- User-story traceability: attach a user story to every documentation update, code change, commit, local change, feature branch and deployment, then trace it through verification, remote push and release evidence.
- Project-local enforcement: new projects should copy `AGENTS.md`, `docs/records/Handoff.md`, `docs/records/CHANGELOG.md`,
  `docs/records/USER-STORIES.md`, `docs/records/VERIFICATION.md`, `docs/engineering/ENGINEERING-PRINCIPLES.md`, `docs/engineering/API-DESIGN.md`,
  `docs/design/UI-DESIGN.md`, `docs/engineering/SPEC.md`, `docs/project/TECH-STACK.md` and `docs/records/bug-fixes/` so principles and agent context are
  available locally.
- Agent handoffs and change history: agents read and update `docs/records/Handoff.md` for current work; people use
  `docs/records/CHANGELOG.md` for human-facing project history.
- Bug-fix library: every actual bug fix or error resolution gets a searchable entry under `docs/records/bug-fixes/`, with the
  problem, reason or root cause, fix, evidence and status.
- Design routing: read `docs/design/UI-DESIGN.md` for UI, UX, accessibility, responsive behavior and design-system work; keep `AGENTS.md` as the routing layer rather than duplicating detailed design rules.
- PWA readiness: assess installability, manifest, service worker, offline/degraded states, updates, accessibility, security and device behavior for applicable web projects.
- Deferred scope: record good-to-have and out-of-scope work in `docs/project/DEFERRED-SCOPE.md` with the reason, boundary, value, risks, re-entry trigger and smallest next step.
- Idempotency and deduplication: explicitly protect retryable and at-least-once operations from duplicate side effects using scoped keys, atomic enforcement, durable state, reconciliation and failure-path tests.

## Personal development defaults

| Consideration | Policy |
|---|---|
| New web applications | Evaluate and ask the owner to confirm React + Vite or Next.js; explain alternatives if neither fits |
| UI library | shadcn/ui by default when compatible, unless otherwise specified |
| Buttons | Standalone reusable base Button; compose feature-specific behavior as needed |
| Shared logic | Single Source of Truth and appropriate reuse; avoid premature abstraction |
| Data loading | Define resource caps, use 20 cached result sets as an example starting point, and test 100 rapid actions |
| Phase gates | Review every code-changing phase; review specifications and decisions for planning-only phases |
| Learning handoffs | End each implementation phase with a concise recap of changes, jargon, architecture, approach and verification; offer “Explain further” or an optional A/B quiz |
| Agent handoff | Read and update `docs/records/Handoff.md` with the latest verified work, status, risks, blockers and next action |
| Bug-fix records | Add one searchable `docs/records/bug-fixes/` entry for each actual bug fix or error resolution; keep the changelog summary separate |
| Change size and formatting | Use readable, normally formatted code with a 120-character maximum line width; never minify or collapse statements. Target approximately 50 changed source-code lines per implementation phase and continue larger work in the next phase at a clean boundary. The target is not a hard ceiling; document justified cohesion or atomicity exceptions. |
| File and function size | Prefer 150–200 physical lines per file; files over 250 lines require explanation. Prefer functions of approximately 30 lines or fewer and split only when clarity improves |
| Components and functions | Keep them cohesive, contract-based, implementation-agnostic and reusable across compatible contexts; define inputs, outputs, errors and side effects, and use adapters when contracts differ |
| Design guidance | Keep detailed design and UI/UX rules in `docs/design/UI-DESIGN.md` and route to it from `AGENTS.md` |
| Feature phases | Use a dedicated feature branch, document the overall plan and scalability, reuse existing code, keep components contract-based and independently understandable, enforce the configured line-width limit, and present 2–3 business options when owner clarification is needed |
| Verification | Resolve blocking findings and complete required human verification before phase progression |
| Git | A defined feature request or approved scoped plan authorizes verified local phase commits; other commits and every push or merge require separate approval |
| Deployment | Explicit approval before deployment |
| Architecture changes | Justification and approval for significant changes |
| Case studies | Keep technology-agnostic records that separate personal impact from team or organizational outcomes, preserve obstacles and imperfect results, and flag meaningful Codex debates or corrections as candidate entries |
| Security | Use `docs/engineering/SECURITY.md` for repeatable secret, dependency, access, CI/CD, deployment and incident-response checks; never claim 100% security |
| User stories | Every change and delivery unit must include a user story and trace local implementation through commit, remote push, verification and deployment or an explicit not-applicable status |
| Deferred work | Document intentionally deferred or out-of-scope items so they remain bounded, reviewable and easy to resume without silently expanding the current release |
| Idempotency | Define and verify deduplication for retryable requests, concurrent submissions, duplicate events, timeouts, restarts and partial failures |

These are project-owner policies, not universal industry mandates. Apply the recipe proportionately to prototypes, portfolio MVPs, production systems and high-risk applications.

## Development lifecycle

Discovery and feasibility → System-level thinking → Specification and MVP → Technology selection → Architecture and patterns → Repository foundation → Implementation planning → Implementation → Automated verification → Code review and remediation → Human-assisted verification → Documentation and local phase commit → Deployment → Maintenance.

Repeat the implementation and verification cycle for each significant phase. AI self-review is not independent human review. Do not claim tests or verification that have not occurred.

## Repository quality checks

The repository includes a dependency-free governance validator and a GitHub Actions workflow. The validator checks required governance files, traceability records, reconciled review markers, whitespace and 120-character lines in common source-code files. Markdown, lockfiles and JSON are excluded from the source-width check where long lines can be intentional.

## Create the GitHub template repository (one time)

1. Create an empty repository on GitHub named `ai-development-boilerplate` (public or private as preferred).
2. Add the root `AGENTS.md` and the supporting `docs/`, `scripts/` and `.github/` directories, then commit them.
3. Open the repository's Settings → General and enable **Template repository**.
4. Keep this repository as the canonical source for your reusable engineering methodology.

## Start a new project (recommended)

1. Open the template repository on GitHub.
2. Select **Use this template → Create a new repository**.
3. Enter the new project name and choose its visibility.
4. Clone the newly created project repository to your Mac:

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-NEW-PROJECT.git
cd YOUR-NEW-PROJECT
```

Replace the uppercase placeholders with your actual GitHub username and repository name. Open that folder in Codex or your preferred coding agent and submit the initialization prompt below.

The new project has its own Git history and remote. Do not clone the boilerplate and accidentally push project code back to the template repository.

## Master initialization prompt

```text
Read AGENTS.md in the repository root, then docs/README.md and the relevant sections of
docs/engineering/PROJECT-RECIPE.md and docs/engineering/SPEC.md.

Project idea: [Describe the application, target users and desired outcome.]

Inspect the repository, determine the appropriate level of engineering rigor, and ask only for missing project-specific information. Apply system-level thinking, feasibility assessment, requirements engineering, software architecture, design pattern selection, SSOT, reusable components, security and realistic scalability. For a new web application, evaluate and ask me to confirm React + Vite or Next.js; default to shadcn/ui when compatible unless otherwise specified.

Generate a concise AGENTS.md referencing docs/engineering/PROJECT-RECIPE.md, docs/engineering/SPEC.md and the applicable project-specific specifications, architecture decisions, implementation phases, acceptance criteria and verification plans. Keep the recipe as the authoritative methodology rather than duplicating its rules.

Challenge unsupported assumptions, explain significant trade-offs and recommend the simplest maintainable solution. Resolve material decisions before dependent implementation. Follow docs/engineering/FEATURE-IMPLEMENTATION.md for verified local phase commits and progression within the defined feature scope. Obtain separate approval for pushes and deployments. Do not require me to repeat established engineering standards.
```

## Continue a project in a new AI conversation

```text
Read AGENTS.md and docs/records/Handoff.md, then consult the relevant sections of docs/engineering/PROJECT-RECIPE.md and project documents.
For feature work, use docs/engineering/FEATURE-IMPLEMENTATION.md and docs/engineering/SPEC.md as applicable. Inspect the current repository and
working tree. Identify the current phase, feature scope, completed tasks, verification evidence, blockers and next
action. Continue within scope after each verified local phase; obtain separate approval for pushes and deployments.
```

## Use the recipe in an existing project

Copy the supporting `docs/` files needed by the existing project. Preserve its current README and AGENTS.md.
Update its agent guidance to reference the recipe and specification after reviewing conflicting instructions.
Assess the existing architecture before restructuring its codebase.

## Maintain and update the boilerplate

Use `git pull` in your local clone of the **template repository** to retrieve later changes to the canonical recipe. GitHub repositories created from a template do not automatically receive future template updates. For existing projects, review changes to the canonical recipe and deliberately copy or merge the relevant updates; do not overwrite project-specific documentation or approved decisions silently.

Keep project-specific requirements, credentials, proprietary code and implementation records out of the master template. Maintain the version number in docs/engineering/PROJECT-RECIPE.md as the methodology evolves.

## Core principle

Think systematically. Specify clearly. Design intentionally. Reuse responsibly. Implement incrementally. Review every phase. Verify objectively. Document continuously. Maintain responsibly.

# Deferred and Out-of-Scope Work

Use this document to record valuable work that is intentionally not included in the current release or phase. Deferred work is not forgotten work: it remains visible, bounded and easy to reassess when scope, capacity, evidence or priorities change.

## Current release boundary

- Release / phase:
- Date:
- User story for this scope decision: As a [owner / user / operator], I want [current release outcome], so that [value], while deferring [capability] until [trigger or condition].
- Included scope:
- Explicitly deferred or out-of-scope scope:
- Reason:
- Decision owner:
- Reconsideration date or trigger:

## Deferred-item record

### [DS-###] [Short title]

- Status: Deferred | Out of scope | Reconsider | Planned | In progress | Accepted | Rejected
- User story: As a [user / owner / operator], I want [capability], so that [value].
- Why it is valuable:
- Why it is deferred now:
- Current release impact: [What remains intentionally unavailable]
- Scope boundary: [What is explicitly excluded]
- Dependencies and prerequisites:
- Risks of waiting:
- Re-entry trigger:
- Smallest next step:
- Acceptance criteria when reconsidered:
- Related requirements, decisions or case studies:
- Owner and review date:

### [DS-001] Select project-specific formatter and test adapters

- Status: Deferred
- User story: As a project maintainer, I want the generated project to use an appropriate formatter and test runner, so that quality checks match its stack.
- Why it is valuable: Language-aware formatting and tests provide stronger enforcement than a technology-agnostic baseline.
- Why it is deferred now: This repository intentionally supports multiple stacks and contains no application runtime.
- Current release impact: Generated projects must choose and configure their own formatter and test commands.
- Scope boundary: No language-specific formatter, package manager or test dependency is added here.
- Dependencies and prerequisites: Generated project language, package manager and CI platform must be selected.
- Risks of waiting: A new project may begin without automated style or test enforcement.
- Re-entry trigger: During project initialization, before the first implementation phase.
- Smallest next step: Select the formatter, test runner and CI commands for the generated project's stack.
- Acceptance criteria when reconsidered: Formatter and tests run locally and in CI with documented commands and exceptions.
- Related requirements, decisions or case studies: docs/engineering/PROJECT-RECIPE.md sections 15, 18, 21 and 23
- Owner and review date: Project owner; at initialization

### [DS-002] Verify live repository security settings

- Status: Deferred
- User story: As the repository owner, I want GitHub security settings verified, so that remote secret and dependency controls are evidenced.
- Why it is valuable: Local files cannot prove that remote secret scanning, push protection and dependency alerts are enabled.
- Why it is deferred now: This phase only verifies local repository configuration and does not change remote settings.
- Current release impact: Remote security controls remain an explicitly unverified external dependency.
- Scope boundary: No remote repository setting, credential or branch protection rule is changed here.
- Dependencies and prerequisites: Authorized GitHub settings access and a project-specific security review.
- Risks of waiting: A secret or vulnerable dependency could reach the remote repository without provider controls.
- Re-entry trigger: Before the next approved remote release or security review.
- Smallest next step: Inspect GitHub security settings and record evidence in the security implementation record.
- Acceptance criteria when reconsidered: Secret scanning, push protection and dependency controls have documented states and owners.
- Related requirements, decisions or case studies: docs/engineering/SECURITY.md and docs/engineering/PROJECT-RECIPE.md section 22
- Owner and review date: Repository owner; next remote release review

## Release review rules

- Do not describe deferred work as implemented, verified or complete.
- Do not allow deferred items to silently expand the current release.
- Review deferred items at the next planning boundary or stated trigger.
- When reconsidering an item, reassess requirements, architecture, security, accessibility, dependencies, cost and the current product context.
- If accepted, create a new user story and phased implementation plan; do not revive old assumptions without review.
- Record the decision to continue deferring, bring into scope, replace or permanently reject the item.

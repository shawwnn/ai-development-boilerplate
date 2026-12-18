# Spec-Driven Development

This is the detailed SDD lifecycle referenced by `docs/engineering/PROJECT-RECIPE.md` section 18. Apply it to significant changes
at a level of detail proportionate to risk. Keep project-specific requirements and decisions in the relevant
project documents and user stories.

1. Specify requirements and acceptance criteria.
2. Clarify material ambiguities and conflicts.
3. Plan architecture, dependencies, affected modules and risks.
4. Decompose into small dependency-ordered, independently verifiable tasks.
5. Analyze consistency between requirements, architecture, tasks and tests.
6. Implement approved scope incrementally.
7. Run automated verification.
8. Conduct phase-gated code review and remediate findings.
9. Perform required human-assisted verification.
10. Update documentation and, for approved feature scope, advance under `docs/engineering/FEATURE-IMPLEMENTATION.md` once the
    phase is verified. Obtain owner approval where a stop condition requires it.

Scale detail to risk; do not bypass necessary quality gates. Use `docs/engineering/PROJECT-RECIPE.md` sections 6, 9 and 19 for
requirements, architecture and phase review guidance, and `docs/engineering/FEATURE-IMPLEMENTATION.md` for feature execution.

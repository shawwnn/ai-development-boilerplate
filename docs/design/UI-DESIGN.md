# UI Design and UX Lifecycle

Read this document before planning or changing user interface, user experience, visual design, responsive behavior, accessibility or design-system work.

## Design principles

- Define the information architecture, user journeys, navigation and page responsibilities before implementation.
- Design loading, empty, error, success, permission, offline and recovery states intentionally.
- Preserve accessibility through semantic structure, keyboard interaction, visible focus, screen-reader support, sufficient contrast and appropriate labels.
- Use responsive layouts for supported viewport sizes, input methods and device capabilities.
- Avoid misleading controls, simulated functionality presented as real, inaccessible custom interactions and unexplained destructive actions.
- Centralize design tokens for color, typography, spacing, radius, shadows, breakpoints, variants and themes when shared behavior exists.
- Prefer reusable, composable primitives and keep domain behavior outside generic UI components.
- Use a standalone reusable base Button component; feature buttons may compose it with domain-specific behavior.
- Keep components cohesive, contract-based, implementation-agnostic and reusable across compatible contexts.

## Design lifecycle

Use the following sequence for new experiences and significant changes. Scale the artifacts to the risk and
complexity of the work. Reuse existing evidence and designs where appropriate, and record omissions and reasons.
Link artifacts and decisions to the relevant user story. Keep research data private and obtain appropriate consent.
Clearly label assumptions, synthetic personas and untested hypotheses.

### 1. Research and discovery

- Identify target users, their goals, context, constraints and existing workflows. Review available research and
  interview or observe representative users when feasible. Record methods, participants in aggregate and limitations.
- Create or update evidence-based **personas** where distinct user needs matter. Capture goals, behaviors and pain
  points. Treat unvalidated personas as hypotheses.
- Map **user journeys** from entry to completion, including actions, pain points, opportunities and recovery paths.
  Use **affinity diagrams** to group observations into themes when there is enough research to synthesize.
- Write a **problem statement** identifying the user group, unmet need and context. Link it to evidence, desired
  outcomes and a way to assess success. Record unanswered questions before choosing a solution.

### 2. Ideation and structure

- Explore candidate flows and information architecture against the problem statement. Explain the trade-offs and
  select a direction using user needs, feasibility and constraints.
- Produce low- or mid-fidelity **wireframes** for key screens and states. Show page structure, navigation, content
  priority, actions and transitions. Annotate uncertainties and review the flow before visual polish.

### 3. Prototyping and design

- Create **high-fidelity wireframes or mockups** for important flows using realistic content, typography, color,
  spacing and components. Include responsive layouts and relevant loading, empty, error, success and permission states.
- Build an **interactive prototype** when interaction needs validation. Connect key actions, navigation, feedback,
  transitions and recovery paths. Include motion only when it clarifies the interaction and respects reduced motion.
- Review with representative users or stakeholders as appropriate. Record tasks, observations and limitations.
  Separate observed issues from hypotheses, revise the design and retest important uncertainties.

### 4. Testing and developer handoff

- Validate the main task and failure paths on supported devices and input methods. Record usability findings,
  changes and unresolved risks. Use experiments for consequential hypotheses when suitable, and report measured
  outcomes only when evidence exists.
- Provide **UI specifications** linked to the accepted design. Include dimensions, spacing, typography, color roles,
  breakpoints, responsive behavior, components and variants, interaction rules, content, states and accessibility.
- Specify acceptance criteria and link each flow to its story, design artifacts and verification plan. Implement
  using shared components and tokens, then compare the result with the accepted design across target viewports.
  Record discrepancies and obtain human review where visual judgment is material.

### Artifact record

For each applicable artifact, record its link or location, owner, status, evidence or assumptions, and review
outcome in the project’s design or implementation record. Mark deferred or unnecessary artifacts with a reason.

For each developer handoff, record the following details where applicable.

- Story, flow, accepted design link and version.
- Screen sizes, layout dimensions, spacing tokens and responsive rules.
- Component names, variants, content rules, states and interaction behavior.
- Keyboard, focus, screen-reader and reduced-motion expectations.
- Acceptance criteria, verification evidence and open questions.

## UXPeak-inspired review guidance

The [community UXPeak skill](https://github.com/KNkoe/uxpeak-skill/blob/main/SKILL.md) and its
[source notes](https://github.com/KNkoe/uxpeak-skill/blob/main/references/source-notes.md) are optional references.
They are community interpretations of selected public videos. The guidance in this file remains authoritative.
Consult the references for a specific review when useful and check suggestions against project evidence.

- Start with the user, task, context and success measure. Make the primary action and reading order clear through
  layout, type, contrast and spacing. Keep secondary actions available without competing for attention.
- Reduce unnecessary steps, typing and recall. Prefer recognizable labels, reversible defaults and useful context
  at the point of decision. Show progress, costs and consequences before commitment when relevant.
- Keep navigation, icons, color roles and component states consistent. Provide clear feedback and recovery.
  Avoid deceptive urgency, hidden costs and other manipulative patterns.
- For a redesign or visual comparison, explain the meaningful alternatives, their effects on the task and the
  reasons for the chosen direction. Identify what still needs testing.

## Component contract

Each component should define its inputs, outputs, states, errors, side effects and accessibility behavior. It should not need to know the internal implementation of unrelated components. Use an adapter when data or behavior contracts differ. Do not split a component merely to satisfy a file-size limit when splitting would reduce cohesion or increase coupling.

## Shared page spacing and shell alignment

All pages must use one consistent top-level spacing system. Choose one approved reference page as the visual source of truth for header position, menu-button position, title alignment and outer page inset across routes and responsive breakpoints.

Define page spacing once in the shared application shell or layout component. Route headers and page content must inherit it. Do not create separate outer-padding rules for individual routes or page categories. Page components may control internal sections, but must not add compensating outer margins or padding. New pages must inherit the shared shell spacing automatically. Document and approve intentional exceptions before implementation.

Use responsive design tokens rather than a fixed 2px page inset. The boilerplate starting guidance is 16px on compact/mobile viewports, 24px on tablet, 32px on desktop and up to 48px on extra-wide layouts, subject to the approved reference page and project context.

Implementation sequence:

1. Audit routes and identify inconsistent top-level spacing.
2. Select the approved reference page.
3. Create one reusable shell-spacing token or class.
4. Apply it to the shared layout wrapper.
5. Remove route-specific outer-spacing variants.
6. Verify mobile, tablet, desktop and extra-wide viewports.

Acceptance criteria:

- Menu buttons, page titles and content share consistent alignment.
- Future routes inherit spacing without additional outer-layout code.
- The spacing token is documented and the visual result is human-reviewed.

## Design verification

- [ ] Primary, secondary, disabled, loading, destructive and permission states are intentional.
- [ ] Keyboard, focus, screen-reader, contrast and reduced-motion behavior is checked where applicable.
- [ ] Responsive behavior is checked at supported viewport sizes and input methods.
- [ ] Loading, empty, error, success, offline and recovery states are checked.
- [ ] Visual changes are reviewed against the accepted user story and design tokens.
- [ ] PWA install, launch and degraded behavior is checked when the project is PWA-ready.

Record evidence, known limitations, unresolved design decisions and required human review in `docs/records/VERIFICATION.md`.

## Reusable UX checklist

- [ ] Trace the full flow from the user's starting point until they can confirm completion. Count required taps, text entries, scrolls and waits separately.
- [ ] Make the next action obvious for the current state. If progress is blocked, explain why and provide a recovery path.
- [ ] Put decision-making information and actions together at the point of choice. Keep alternatives within reach and ensure the primary flow fits on a small screen.
- [ ] Keep work editable and commitment explicit. Let users review and go back before saving, preserve valid input after failure, and save related changes together.
- [ ] Test a narrow screen, an open keyboard, incomplete input, no available options and a failed save. Confirm users can recover without starting over.

## UX verification record

- User story:
- Starting point and completion state:
- Required taps / text entries / scrolls / waits:
- Narrow-screen and keyboard-open results:
- Incomplete-input, empty-state and failed-save results:
- Recovery behavior and preserved input:
- Human review and evidence:

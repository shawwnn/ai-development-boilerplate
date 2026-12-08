# Design and UI/UX Guidance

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

Record evidence, known limitations, unresolved design decisions and required human review in `docs/VERIFICATION.md`.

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

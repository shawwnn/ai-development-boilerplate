# Practical Engineering Principles

Use these principles as design checks, not quotas for classes, interfaces or abstractions. Apply them in proportion to
the current requirement and the cost of change. For each relevant principle, record the concrete design decision in
the story or implementation record; cite the affected code and verification evidence when code changes.

## DP-01 — DRY (Don't Repeat Yourself)

- Intent: Keep each changeable rule or piece of knowledge in one authoritative place.
- Applicability: Repeated business rules, validation, configuration, schemas or calculations that must stay in sync.
- Required evidence: Identify the shared rule, its owner and every caller; explain an extraction if behavior truly
  changes together.
- Verification: Trace a representative rule change and check that one authoritative edit updates all intended uses.
- Exception: Similar syntax can express different rules. Keep those cases separate until their shared meaning is clear.

DRY concerns duplicated *knowledge*, not every repeated line. A helper that mixes unrelated rules creates coupling.

## DP-02 — KISS (Keep It Simple)

- Intent: Choose the clearest design that satisfies the current requirements, constraints and failure cases.
- Applicability: Every implementation and architecture decision.
- Required evidence: State why a new layer, pattern, dependency or generalization is needed now, if one is added.
- Verification: Review whether a maintainer can follow the main flow and whether tests cover its necessary behavior.
- Exception: A slightly more elaborate solution is justified when a real constraint or verified risk requires it.

Simple means easy to understand and change, not merely short. Do not omit validation, error handling or tests for
brevity, and do not build extension points only for imagined future features.

## SOLID — apply where object contracts and module boundaries matter

SOLID names five related design principles. It is most useful for modules with distinct responsibilities, multiple
implementations or changing dependencies. A small procedural function does not need five corresponding classes.

For example, a checkout module may use a `PaymentGateway` contract with `charge(amount)` returning a receipt or a
documented error. A new provider adapter extends this behavior only if it honors that same contract. The checkout
policy can then depend on the contract rather than a provider SDK. Add this boundary when real provider variation or
testing needs justify it.

### DP-03 — Single Responsibility Principle (S)

- Intent: Keep a module focused on one coherent responsibility, or one reason to change.
- Applicability: Classes, modules, services and functions that combine independent concerns.
- Required evidence: Name the responsibility and the reason it changes; identify unrelated changes it currently owns.
- Verification: Review change history or scenarios to see whether unrelated requirements force edits to the same unit.
- Exception: Related steps may belong together; one class or function is not limited to one statement or one method.

“One class, one function” is not the rule. A class can have several methods serving one responsibility.

### DP-04 — Open/Closed Principle (O)

- Intent: At a proven variation point, allow new behavior through extension while keeping stable clients intact.
- Applicability: An existing contract with multiple supported implementations or recurring variation.
- Required evidence: Name the variation point, the stable contract and a concrete extension case.
- Verification: Add or inspect an implementation and run contract and regression tests for existing behavior.
- Exception: Changing existing code is normal for bugs, evolving requirements and contract changes. Avoid speculative
  plugin systems or inheritance solely to prevent edits.

“Closed” does not mean a codebase can never be modified. It means a useful extension need not rewrite stable behavior.

### DP-05 — Liskov Substitution Principle (L)

- Intent: Any implementation of a parent type or interface must honor the behavior clients rely on.
- Applicability: Inheritance, interface implementations and polymorphic replacements.
- Required evidence: Define the shared contract, including accepted inputs, outputs, errors and important side
  effects.
- Verification: Run the same contract tests against each implementation, including failure and boundary cases.
- Exception: If a child cannot meet the contract, use a separate interface, composition or an explicit adapter.

A replacement must not unexpectedly reject valid inputs, weaken promised results or introduce surprising failures.
Matching method signatures alone does not establish substitutability.

### DP-06 — Interface Segregation Principle (I)

- Intent: Make clients depend only on operations they actually use.
- Applicability: Broad interfaces whose consumers need disjoint capabilities.
- Required evidence: Identify the clients and which methods each needs before splitting an interface.
- Verification: Check that implementations do not require unused methods or throw “not supported” for promised work.
- Exception: A cohesive interface can stay together; many tiny interfaces can make navigation harder.

Prefer focused *client-facing* contracts where they remove real coupling; small size alone is not the goal.

### DP-07 — Dependency Inversion Principle (D)

- Intent: Keep high-level policy independent of low-level details by making both depend on a suitable contract.
- Applicability: Business logic coupled to replaceable storage, providers, frameworks or other external details.
- Required evidence: Identify the policy, detail, contract owner and how the implementation is supplied.
- Verification: Exercise the policy with a test implementation and the real adapter where integration matters.
- Exception: A direct dependency is simpler when replacement is unlikely and the boundary adds no useful separation.

Dependency injection is one way to supply an implementation. It is not the principle itself, and a DI framework is
not required.

## Review prompts

1. Which rule has one owner, and which similar-looking code represents separate decisions? (DP-01)
2. What current requirement justifies each abstraction or dependency? (DP-02)
3. Do responsibilities and variation points match actual reasons to change? (DP-03, DP-04)
4. Can every implementation pass the same behavioral contract, including errors? (DP-05)
5. Do clients use the capabilities they depend on, and does policy remain isolated where needed? (DP-06, DP-07)

## References checked

- [The Pragmatic Programmer, DRY excerpt](https://media.pragprog.com/titles/tpp20/dry.pdf): authoritative knowledge,
  rather than merely identical code.
- [Martin Fowler, Beck Design Rules](https://martinfowler.com/bliki/BeckDesignRules.html) and
  [YAGNI](https://martinfowler.com/bliki/Yagni.html): simple design, duplication and premature abstractions.
- [Microsoft, architectural principles](https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/architectural-principles)
  and [extensible code](https://learn.microsoft.com/en-us/dynamics365/fin-ops-core/dev-itpro/extensibility/writing-extensible-code):
  responsibilities, extension, interfaces and dependency direction.
- [Microsoft, Liskov and inheritance contracts](https://learn.microsoft.com/en-us/archive/msdn-magazine/2011/july/msdn-magazine-cutting-edge-code-contracts-inheritance-and-the-liskov-principle):
  behavioral substitution requires more than a type relationship.

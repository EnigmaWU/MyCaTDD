# Issue: clearly define System, Component, and Module relative to SUT and TestLevel

Imported via `SPEC_importIssue` on 2026-11-30.

## Source

Developer request:

> I want clearly define SYSTEM, COMPONENT, MODULE, to existing SUT and
> UserTesting/SysTesting/UnitTesting

Prior terminology discussion proposed:

> SYSTEM is product-oriented, COMPONENT is feature-oriented, MODULE is
> function-oriented

That statement is input for analysis, not an accepted final definition.

## Classification

- Type: terminology and method-contract refinement.
- Area: CaTDD method vocabulary, architecture/detail-design scope, SUT
  boundaries, and TestLevel semantics.
- Severity: P1 - ambiguity can change SUT declaration, architecture ownership,
  module boundaries, test placement, and review gates.

## Observed Behavior

- `SUT` is clearly defined as the explicitly declared boundary under
  verification.
- `UnitTesting`, `SysTesting`, and `UserTesting` are defined TestLevels.
- `UnitTesting` can use a project-selected `sut_unit_convention`, such as
  `module-interface`, `submodule-interface`, `class`, `header-file`,
  `function`, or `component`.
- `ModuleTesting` is explicitly retired; module-level scope becomes
  `SysTesting` when the module is the declared SUT.
- `SYSTEM`, `COMPONENT`, and `MODULE` are used in architecture templates,
  flows, and commands, but they are not canonically defined as a consistent
  cross-layer vocabulary.
- `MODULE` is currently used for several different ideas, including target
  design boundary, source directory or package, architecture boundary,
  requirement-document scope, and UnitTesting SUT.
- `COMPONENT` appears mainly through C4-style architecture views and test
  comments, without an explicit rule for whether it is logical, architectural,
  feature-facing, or code-facing.
- `SYSTEM` is used for a product under consideration, a composed test SUT, and
  external consuming systems, without one explicit scope rule.

## Expected Behavior

The eventual CaTDD contract should clearly define:

1. `SYSTEM`, `COMPONENT`, and `MODULE` with canonical meanings and boundaries.
2. Their relationship to `SUT`, `UnitTesting`, `SysTesting`, and
   `UserTesting`.
3. Whether `SYSTEM`, `COMPONENT`, and `MODULE` are hierarchical levels,
   orthogonal viewpoints, or project-dependent scopes.
4. Whether one Component may span several Modules, and whether one Module may
   implement several Components.
5. How System and Component boundaries appear in Architecture Design.
6. How Module and internal Component boundaries appear in Detailed Design.
7. How a project declares which boundary becomes the SUT for each TestLevel.
8. How to avoid reusing `module` simultaneously for architecture ownership,
   code packaging, requirement scope, and test scope.

## Open Clarification

- Is `System` the delivered product boundary, one deployable/runtime
  composition, or a project-selected scope that may represent either?
- Is `Component` a logical responsibility boundary independent of Features, or
  should Components normally align with product Features?
- Is `Module` a code/ownership/packaging boundary, and can it be used as the
  `UnitTesting` SUT under the existing `module-interface` convention?
- Is the intended structure a hierarchy such as `System > Component > Module`,
  or should these remain non-interchangeable orthogonal concepts?
- Should `UserTesting` map only to System-level usage, or can it also verify a
  user-visible Module or Component boundary?

## Related Surfaces

- `README_UbiLang.md`
- `README_UbiLang_ZH.md`
- `methodPrompts/CaTDD_methodPrompt.md`
- `methodPrompts/CaTDD_methodPrompt-testStructure.md`
- `methodPrompts/CaTDD_methodPrompt-workflow.md`
- `slashCommands/flows/Px-SpecFlow.md`
- `slashCommands/flows/Px-SpecFlow_ZH.md`
- `slashCommands/templates/README_ArchDesignTemplate.md`
- `slashCommands/templates/README_ArchVerifyDesignTemplate.md`
- `slashCommands/templates/README_DetailDesignTemplate.md`
- `slashCommands/templates/README_DetailVerifyDesignTemplate.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_takeDetailDesign.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_makePlan.md`

## Next Recommended Command

`/SPEC_analyzeIssue`

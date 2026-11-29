---
status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-11-29
analysis_mode: BRAINSTORM
analysis_depth: detailed
generated_todo_story:
  - .catdd/spec/todoUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
project_story_ledger: README_UserStories.md
related_closed_story:
  - .catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md
  - .catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md
---

# Issue: replace PRD CAP/CL terminology with FEAT/EXP and 5W1H expectations

Imported via `SPEC_importIssue` on 2026-11-29.

## Source

Developer request:

> replace CAP/CL with FEAT/EXP(+5W1H)

Developer terminology clarification:

> I want "FEAT" is a total feature such as "RTSP Streaming", "EXP" is specific expection
> such as "H265 encoding video".

Developer hierarchy clarification:

> FEAT is composed many EXPs in 5W1H is best for us now, right?

Prior product-requirements discussion established the intended relationship:

```text
Product source
  -> SPEC_analyzeProductRequire
  -> PRD-FEAT-* total features
       -> PRD-EXP-* specific product expectations
  -> SPEC_analyzeFeature(prd_feature_id = PRD-FEAT-*)
  -> exactly one User Story
  -> relevant Expectations become AC/TP/TC evidence
```

The intended expectation dimensions are:

```text
WHO   = actor, caller, client, operator, or affected product boundary
WHEN  = trigger, lifecycle condition, precondition, or failure condition
WHERE = interface, environment, deployment boundary, or product scope
WHAT  = observable product outcome
WHY   = business value, governing rule, risk, or regulatory reason
HOW   = product-mandated externally observable behavior or constraint only;
        internal implementation design remains outside the PRD
```

5W1H is a completeness lens rather than a requirement that every EXP repeat all
six dimensions mechanically. A FEAT carries the shared WHO/WHERE/WHY identity;
its EXPs specialize WHEN and WHAT plus any changed context or externally binding
HOW.

## Classification

- Type: terminology and contract refactor.
- Area: Living Product Requirements, `SPEC_analyzeProductRequire`,
  `SPEC_analyzeFeature`, related SpecFlow commands, Product Requirements
  template, and CaTDD method guidance.
- Severity: P1 - changes the ubiquitous language and traceability contract used
  to derive User Stories from the PRD.

## Observed Behavior

The current command and method layer uses:

- `PRD-CAP-*` for a stable feature capability.
- `PRD-CL-*` for an atomic source clause with an explicit disposition.
- `prd_feature_id` to pass a selected `PRD-CAP-*` into `SPEC_analyzeFeature`.

The current wording mixes “CAP”, “Feature ID”, “Stable Capability”, and
`prd_feature_id`, while `PRD-CL-*` functions as an all-obligation source ledger.
This no longer expresses the agreed product model clearly: a total Feature is
composed of specific Expectations.

## Expected Behavior

1. Replace `PRD-CAP-*` with `PRD-FEAT-*` for a total product feature.
2. Replace `PRD-CL-*` with `PRD-EXP-*` for a specific product expectation owned
   by a `PRD-FEAT-*`.
3. Model one Feature as containing many Expectations.
4. Let an Expectation express the relevant 5W1H dimensions, including HOW only
   when that HOW is an externally binding product behavior or constraint.
5. Make `SPEC_analyzeProductRequire` produce the `PRD-FEAT-*` /
   `PRD-EXP-*` hierarchy and 5W1H expectation guidance.
6. Make `SPEC_analyzeFeature` accept one current `PRD-FEAT-*` through
   `prd_feature_id` and create exactly one independently testable User Story.
7. Trace relevant `PRD-EXP-*` expectations into the generated story and its
   CaTDD AC evidence without copying unrelated PRD content.
8. Synchronize all affected terminology and contracts under `slashCommands/`
   and `methodPrompts/`, including the Product Requirements template, SpecFlow
   flow guidance, and command validation expectations.
9. Preserve source conservation. Do not silently drop source obligations that
   are not naturally product Expectations, such as architecture drivers,
   exclusions, constraints, assumptions, or open questions.

## Requested Boundary

The developer requested changes only in:

- `slashCommands/**`
- `methodPrompts/**`

Do not update `devBooks/`, `refDocs/`, `introWeb/`, `playKata/`, or unrelated
project documentation as part of this issue. Any required consumer outside the
requested boundary must be reported rather than silently modified.

## Open Clarification

- Should every existing `PRD-CL-*` source clause become `PRD-EXP-*`, or should
  non-expectation obligations remain in a separate source-obligation ledger or
  receive another explicit type such as `PRD-REQ-*`?
- Do existing populated PRDs require labeled legacy aliases from
  `PRD-CAP-*`/`PRD-CL-*` to their new identities, or does this refactor apply
  only to newly generated PRDs?
- Should the 5W1H fields appear as dedicated template columns for every EXP, or
  as structured guidance with only relevant dimensions materialized per EXP?

## Related Surfaces

- `methodPrompts/CaTDD_methodPrompt.md`
- `methodPrompts/CaTDD_methodPrompt-workflow.md`
- `methodPrompts/CaTDD_methodPrompt-testStructure.md`
- `methodPrompts/README_UserGuide.md`
- `methodPrompts/README_UserGuide_ZH.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_reviewUserStory.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_updateUserStory.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_takeDetailDesign.md`
- `slashCommands/flows/Px-SpecFlow.md`
- `slashCommands/flows/Px-SpecFlow_ZH.md`
- `slashCommands/templates/README_ProductRequirementsTemplate.md`
- `slashCommands/tests/README_ProductRequirementsDetailDesign.md`
- `slashCommands/tests/product_requirements_contract.sh`

## Next Recommended Command

`/SPEC_commitPreStoryWorks`

## Resolved Analysis Decision

The developer clarified that `Expectation` is the correct product-level term and
that resolved product obligations of every kind become `PRD-EXP-*`, including
constraints, quality targets, exclusions, and evidence-backed architecture
drivers. A separate `PRD-REQ-*` peer is not part of the current model.

An EXP remains a resolved obligation. Unresolved questions stay as questions,
and internal implementation choices remain non-binding solution candidates.
After resolution, those items may become an EXP or an explicit exclusion.

The producer and consumer changes were kept in one story because
`SPEC_analyzeProductRequire` and `SPEC_analyzeFeature` must move to the same
FEAT/EXP contract atomically. A split would leave a transiently incompatible
PRD-to-story interface.

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer | Requested replacement of CAP/CL with FEAT/EXP plus 5W1H and invoked `SPEC_importIssue`. | Import as a pending terminology and contract issue. | Established the initial issue and requested source surfaces. |
| 2 | CodeAgent | Proposed preserving a separate source-obligation ledger or `PRD-REQ-*` for constraints, drivers, exclusions, assumptions, and questions. | Developer asked why those were not Expectations. | Reopened the semantic classification. |
| 3 | Developer | Explained that a total Feature owns specific Expectations and that the two-level model should remain simple. | Resolved product obligations can be EXPs; unresolved questions are not approved EXPs. | Removed `PRD-REQ-*` as a peer from the current model. |
| 4 | Developer | Asked whether Expectation is therefore the correct ubiquitous term. | Confirmed yes. | Established `Feature -> Expectation` as the canonical PRD hierarchy. |
| 5 | CodeAgent | Compared one atomic producer/consumer story with a producer/consumer split. | No split requested; evidence requires both sides to use the same IDs together. | Selected one story with 4 Typical plus Edge, Misuse, and Fault ACs. |
| 6 | CodeAgent | Resolved scoped template and migration questions using the imported issue evidence. | Use relevant 5W1H rather than repetitious empty fields; defer populated external-PRD migration. | Story marked Ready without an open blocking question. |

# SPEC_analyzeProductRequire

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow
[Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Resolve
once and reject multiple populated or conflicting metaspec roots. Route that
migration condition to `HARNESS_migrateMetaspec`.

## Purpose

Create or evolve the living Product Requirements root through `decompose`,
`next_wave`, and `reconcile_delta`. This command MUST NOT create or register
`todoUS` stories or write `README_UserStories.md`.

## CoT Pattern

**ReACT + ToT** — reason, act, and verify the Product Requirements model.
Default `analysis_mode: BRAINSTORM`.

## Inputs

- `pending_product_require` or the resolved living PRD root.
- `prd_operation`: `decompose | next_wave | reconcile_delta`, default
  `decompose`.
- `target_wave`: optional Waiting Room target.
- `analysis_mode`: `BRAINSTORM | AUTONOMOUS`.
- `projectContext_file`.
- `execution_mode`: `manualMode | autonomousMode`.

## Orientation Guard

PRD intake and analysis are requirements work. If `execution_mode:
autonomousMode` is supplied, the command MUST halt and require `manualMode`
before continuing.

`analysis_mode: AUTONOMOUS` is explicit opt-in only. It MUST NOT switch the
story lifecycle to `autonomousMode`.

## Proportionality

- Route a single-slice Rabbit input to `SPEC_analyzeFeature` or
  `SPEC_analyzeIssue`.
- Route already-formalized `US-*` input to `SPEC_importUserStory`.
- Do not force Elephant ceremony onto a Rabbit slice.
- For multi-capability seed or draft input in BRAINSTORM mode, use a five-module
  recursive option tree with `3-5` ranked choices per module.
- `DontCare` delegates to an explicit `projectContext.md` default.
- `DontKnow` records a blocking Pink Question.

## Living PRD Root

Resolve the output root in this order:

1. explicit `custom_prd_file`, which takes precedence over `custom_prd_dir`;
2. `<custom_prd_dir>/README_ProductRequirements.md`;
3. project-root `README_ProductRequirements.md` as the default.

A configured directory root is also the progressive-disclosure index. Its linked
supporting files and subdirectories remain part of the living PRD.

Configured paths MUST remain inside the repository. An invalid
`custom_prd_file` or `custom_prd_dir`, an unreadable living PRD, or a path that
escapes the repository or `metaspec_root`, including traversal such as `..`,
MUST be rejected before mutation.

## Decompose

`decompose` creates or updates the living PRD from the pending intake. Seed it
from `README_ProductRequirementsTemplate.md` and include:

- PAM goals;
- Event / Non-Event -> BUC -> Brown Cow essence -> PUC boundaries;
- glossary, data dictionary, and Event-CRUD checks;
- the atomic clause and fit-criterion ledger;
- cross-story workflow invariants;
- the six-axis Hidden NFR Sweep;
- the requirement Dependency DAG and Waiting Room;
- Open Issues;
- Candidate Solution Ideas and Brownfield Touchpoints.

Every source clause and fit criterion MUST have exactly one disposition:
`MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`.
The ledger MUST preserve 100% conservation. If conservation is below 100%,
completion MUST NOT occur; preserve the gap and ASK the developer.

Premature HOW hints in Candidate Solution Ideas are non-binding and MUST NOT
become `todoUS` acceptance criteria.

## Next Wave

`next_wave` MUST read current brownfield `projectContext.md` and project README
surfaces. It MUST update only Waiting Room and wave state in the living PRD and
MUST NOT create a story.

If the living PRD is absent, route to `decompose` or ASK. Do not synthesize a
missing baseline.

## Reconcile Delta

`reconcile_delta` compares an imported revision with the living PRD and
classifies each clause and feature as:

- `UNCHANGED`;
- `ADDED`;
- `MODIFIED`;
- `RETIRED`.

It MUST preserve registered `StoryIdAlias` and `CreatedAt` values. A Story ID or
StoryIdAlias collision MUST stop processing before mutation. A missing historical
CreatedAt MUST NOT be invented; stop and request reconciliation.

`reconcile_delta` updates the living PRD and MUST NOT create a story.

## Story Handoff

PRD analysis selects no stories. A developer must separately invoke
`SPEC_analyzeFeature` with a current `PRD-CAP-*` feature ID.

## Open Issues and Blocking Questions

Record blocking questions and fit conflicts in Open Issues. A blocked feature
MUST NOT become a Ready story. Preserve the living PRD while waiting for a
developer decision.

## Archive

For `decompose` and `reconcile_delta`, archive the analyzed intake under
`<metaspec_root>/analyzedNews/` with normalized metadata and a mandatory
`## Chat History` section.

## Output Contract

- One configured living PRD root.
- Stable `PRD-CAP-*` feature IDs and `PRD-CL-*` clause IDs.
- A complete 100% clause and fit-criterion ledger.
- Wave state and a Waiting Room.
- Open Issues and non-binding solution quarantine.
- No new story and no story-ledger write.

## Method References

- [methodPrompts README](../../../methodPrompts/README.md)
- [Product Requirements semantics](../../../methodPrompts/CaTDD_methodPrompt.md#product-requirements)
- [Product Requirements workflow](../../../methodPrompts/CaTDD_methodPrompt-workflow.md#product-requirements-workflow)

## Conflict Guard

Reject `abortUS/*` input without writes and route it to
`SPEC_analyzeAbortedUserStory`. Reject autonomous story execution at the
requirements boundary.

Deferred surfaces remain unchanged: installers, adapters, `agentSkills/`,
`codeAgents/`, VS Code extensions, product-root README SPEC files, and scripts
outside `slashCommands/tests/`.

ONE-MORE-THING: ask developer if something not sure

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

- Record a `justification` for every profile choice from source scope,
  `uncertainty`, and `downstream impact`.
- Rabbit inputs MUST use the breakout route: a single-slice feature goes to
  `SPEC_analyzeFeature`; a defect or support slice goes to `SPEC_analyzeIssue`.
  Rabbit MUST NOT receive full Product Requirements ceremony.
- Horse inputs MUST use `proportional` Product Requirements analysis.
- Elephant inputs MUST use the `complete` quality pipeline below.
- Route already-formalized `US-*` input to `SPEC_importUserStory`.
- For multi-capability seed or draft input in BRAINSTORM mode, use a five-module
  recursive option tree with `3-5` ranked choices per module.
- Every unresolved node MUST present `three-to-five` ranked `closed-form`
  options with `consequences`. A node with `fewer than three` options is not
  valid closed-form elicitation.
- `DontCare` delegates to an exact `projectContext.md` `default` and records its
  `provenance`.
- `DontKnow` creates a `blocking Pink Question` with an explicit `decision
  owner`.

## Refined Analysis Pipeline

For Horse or Elephant analysis, execute these steps in order.

### 1. Stakeholders and Volere Boundaries

Record PAM goals, a stakeholder map that includes `negative stakeholders` and
`adjacent systems`, and the
`Event / Non-Event -> BUC -> Brown Cow essence -> PUC` boundary. Every boundary
stage MUST retain its `source evidence`.

After boundary discovery, evaluate these five probe families:

| Probe Family | Required Result |
| --- | --- |
| Non-Event | Evidence-backed absence/refusal behavior or `not applicable` with rationale |
| Event-CRUD | Create/read/update/delete disposition or `not applicable` with rationale |
| custodial process | Custodial behavior disposition or `not applicable` with rationale |
| migration | Migration behavior disposition or `not applicable` with rationale |
| new-problem | New-problem behavior disposition or `not applicable` with rationale |

Each probe MUST record either a source-backed result or an explicit `not
applicable` disposition with source/domain `rationale`.

### 2. Five Elicitation Modules

Use these exact modules in order:

1. `Objectives and Actors`
2. `Capabilities and Boundaries`
3. `Rules and Data`
4. `Hidden NFRs`
5. `Slicing and MVP Scope`

After each completed module, write a `PRD-DEC` checkpoint in the living PRD.
The checkpoint MUST have a stable `Checkpoint ID`, the accepted decision,
`Provenance`, Pink Question and decision owner, `Downstream Modules`, status
`FROZEN` or `REOPENED`, and a `Reopen Reference` when applicable. The living PRD
is the authoritative checkpoint record; analyzed `Chat History` is an `audit`
narrative that cites the same `PRD-DEC` identifier.

Reopening a frozen preference requires an explicit `developer decision`, the
`prior checkpoint`, and the affected `downstream modules`. Frozen state MUST NOT
change by silent mutation.

### 3. Hidden Assumption Sweep

Inspect all six mandatory axes:

- `Performance`
- `Security`
- `Scalability`
- `Usability`
- `Reliability`
- `Domain`

Every finding MUST have an `owner` and a destination surface such as
architecture, detail design, `project-context`, or an Open Issue. Every axis
MUST record either a finding or an explicit `no finding` disposition.
`compatibility` and `operability` remain `supplemental` checks where relevant;
they MUST NOT replace or reduce the six mandatory axes.

### 4. Ten-Test Quality Gateway

Every candidate product requirement MUST be evaluated by all ten checks:

| Check | Required Question |
| --- | --- |
| within scope | Does the requirement belong to the selected product scope? |
| relevant | Does it serve a stakeholder or boundary goal? |
| complete | Is the complete obligation stated? |
| meaningful | Is the requirement consequential to product behavior? |
| testable fit criterion | Is Sat/Dissat observable? |
| consistent terminology | Does it use the canonical domain language? |
| viable | Can the requirement be satisfied within accepted constraints? |
| requirement-versus-solution | Is it product intent rather than premature HOW? |
| no gold plating | Does it avoid unsupported extras? |
| no unapproved creep | Does it avoid unapproved scope expansion? |

Each affected clause MUST record `Originator`, `Sat/Dissat`, and explicit
`Conflicts`. A `failed` check remains visible and blocks completion unless the
developer records an approved disposition.

An unresolved `Quality Gateway` failure, a `missing disposition`, an unowned
`hidden assumption`, or an open `Pink Question` MUST remain visible and MUST NOT
let the living PRD be marked `complete` or a feature be marked `ready`.

### 5. Functionality, Invariant, and Tail-Rule Index

Create a `Functionality and Invariant Index` with stable functionality and
invariant IDs, intent, `evidence span`, `domain terms`, and cross-story
workflow/state invariants.

Extract each lower-level source obligation into the `tail-rule` ledger as an
`atomic` item with source evidence, disposition, and target. Tail-rule
dispositions MUST conserve exactly `100%` of source obligations through
`conservation`. If conservation is `below 100%`, completion `MUST NOT` occur:
preserve the gap and ASK the developer.

### 6. Product Obligation and Interface Separation

Keep observable `product obligation` outcomes in `youWantR`. Preserve a
source-backed `observable product` requirement even when it has `without` a
committed `interface contract`.

Exact endpoint, API, CLI, signature, protocol, and exception details are
candidate interface information only. They are `non-binding` and MUST be routed
to `architecture/detail design`; analysis MUST NOT `invent` missing detail or
place it in product `acceptance`.

### 7. Adversarial and Verification Handoff

For every Misuse or Failure candidate, require `product evidence` and verify its
`SUT` against `projectContext.md` and the current `architecture boundary`.
Explicitly `exclude` or `route` ungrounded and wrong-SUT candidates. A
`legitimate`, source-backed adversarial candidate MUST NOT be `discard`ed merely
for being adversarial.

The selected-feature handoff MUST preserve relevant clauses and invariants,
domain terms, and evidence spans. It MUST identify applicable `UnitTesting`,
CLI/API `SysTesting`, and artifact/workflow `UserTesting` obligations for the
`selected feature` without copying unrelated PRD content.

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
- negative stakeholders and adjacent systems;
- Event / Non-Event -> BUC -> Brown Cow essence -> PUC boundaries;
- the five probe dispositions;
- glossary, data dictionary, and Event-CRUD checks;
- the ten-test Quality Gateway results, Originator, Sat/Dissat, and Conflicts;
- five-module decisions and PRD-DEC checkpoints;
- the atomic clause and fit-criterion ledger;
- the Functionality and Invariant Index and atomic tail-rule ledger;
- cross-story workflow invariants;
- the six-axis Hidden NFR Sweep with owner and destination;
- Product Obligation and Candidate Interface separation;
- selected-feature UnitTesting, SysTesting, and UserTesting obligations;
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

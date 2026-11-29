# Px-SpecFlow Product Requirements Detail Design

This is the source-level detailed design for the Product Requirements command
contract. It currently extends
`US-specDeveloper-supportProductRequirementsInSpecFlow`
(`US-261118.221254`) with the PRD-analysis quality refinements in
`US-catddMaintainer-improveProductRequirementAnalysisQuality`
(`US-261128.162112`) and the FEAT/EXP language refinement in
`US-catddMaintainer-normalizePrdFeatureExpectationLanguage`
(`US-261129.212225`). It is intentionally located under `slashCommands/tests/`
because these stories are restricted to source changes under `slashCommands/`
and `methodPrompts/`.

## Story Context

- Active requirements: [FEAT/EXP Living PRD Story](../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md)
- Active task plan: [FEAT/EXP Living PRD Tasks](../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory-Tasks.md)
- Completed refinement story: [PRD Quality Refinement Story](../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md)
- Completed refinement tasks: [PRD Quality Refinement Tasks](../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory-Tasks.md)
- Completed baseline requirements: [PRD-Feature Story](../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md)
- Completed baseline task plan: [PRD-Feature Story Tasks](../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory-Tasks.md)
- Authoritative verification design: [Product Requirements Verification Design](README_DetailVerifyDesign.md)
- SUT: `slashCommands` command contracts plus `methodPrompts` Product Requirements semantics
- Test level and scope: `UnitTesting`; predecessor TPs use `realSysRtm`, while
  the active FEAT/EXP slice requires only `mockSysRtm`
- Executable oracle: `slashCommands/tests/product_requirements_contract.sh`

## Implementation Outcome

The implementation MUST let a CodeAgent:

1. import a Markdown PRD into a pending Product Requirements artifact without
   synthesizing stories or acceptance criteria;
2. create or evolve the living Product Requirements model through
   `decompose`, `next_wave`, and `reconcile_delta`;
3. select one stable `PRD-FEAT-*` feature and materialize exactly one traceable
   `todoUS` story through `SPEC_analyzeFeature`;
4. preserve the difference between living `youWantR`, temporal `metaspec`, and
   the project-wide story ledger.
5. qualify PRD intent through the Volere-derived boundary model and ten-test
   requirements Quality Gateway;
6. execute the five closed-form elicitation modules with three-to-five ranked
   choices, explicit `DontCare`/`DontKnow` semantics, and frozen checkpoints;
7. sweep the six HiddenLens axes and route every assumption or Pink Question to
   an explicit owning surface;
8. maintain a Functionality and Invariant Index plus a 100%-conserved atomic
   tail-rule ledger;
9. separate product `youWantR` obligations from non-binding candidate interface
   contracts and preserve relevance-scoped downstream verification surfaces.
10. model each total feature as `PRD-FEAT-*` and its resolved product
    obligations as owned `PRD-EXP-*` expectations with relevant 5W1H content;
11. preserve every raw source obligation through EXP ownership or an explicit
    unresolved, deferred, excluded, or non-binding disposition;
12. pass one current `PRD-FEAT-*` to `SPEC_analyzeFeature` and produce exactly
    one User Story that traces only relevant `PRD-EXP-*` evidence.

## Artifact Ownership

| Artifact | Owner | Responsibility |
| --- | --- | --- |
| `methodPrompts/CaTDD_methodPrompt.md` | Method layer | Define Product Requirements semantics and links to verification-design principles |
| `methodPrompts/CaTDD_methodPrompt-workflow.md` | Method layer | Define PRD intake, evolution, and selected-feature handoff in the method workflow |
| `methodPrompts/CaTDD_methodPrompt-testStructure.md` | Method layer | Define trace from `PRD-FEAT-*` / `PRD-EXP-*` evidence into Story/AC/TP/TC artifacts |
| `methodPrompts/README_UserGuide.md` and `_ZH.md` | Method guides | Explain the method-level Product Requirements lifecycle |
| `slashCommands/README_UserGuide.md` and `_ZH.md` | Command guides | Explain the FEAT/EXP command workflow and selected-feature handoff without redefining method semantics |
| `slashCommands/templates/README_ProductRequirementsTemplate.md` | Command layer | Provide all required living-PRD sections and a working usage example |
| `SPEC_importProductRequire.md` | Command layer | Preserve source intake without analysis |
| `SPEC_analyzeProductRequire.md` | Command layer | Decompose, advance waves, and reconcile PRD revisions |
| `SPEC_analyzeFeature.md` | Command layer | Resolve `pending_feature` or `prd_feature_id` and create one story |
| `Px-SpecFlow.md` and `_ZH.md` | Command layer | Route PRD work through the lifecycle |
| Companion `SPEC_*` commands | Command layer | Detect and synchronize the living PRD when present |
| `slashCommands/tests/README_DetailVerifyDesign.md` | Verification design | Own FEAT/EXP TP definitions, AC ownership, discovery dispositions, and planned TCs |
| `product_requirements_contract.sh` | Verification | Prove required source contracts and prohibited-path constraints |

`README_UserStories.md` remains the sole story/AC status registry. The living
PRD is the macro `youWantR` source, not a second story registry.

## Command Interfaces

### `SPEC_importProductRequire`

| Element | Contract |
| --- | --- |
| Inputs | `prd_source`, optional `target_pending_file`, `import_mode`, `prd_maturity`, `prd_source_kind`, `projectContext_file`, `execution_mode` |
| Preconditions | One resolved `metaspec_root`; readable Markdown or converted Markdown; input remains inside the repository |
| Output | `<metaspec_root>/pendingNews/*-ProductRequire.md` with preserved source trace, maturity/source-kind metadata, literal structural inventory, and the reported output path/mode |
| Side effects | Write the pending artifact only; never create a story, AC, design, or living PRD |
| Failure | Invalid source path/type, unresolved workspace, unreadable input, or path escape: stop with zero partial writes |
| Next | `SPEC_analyzeProductRequire` |

### `SPEC_analyzeProductRequire`

| Element | Contract |
| --- | --- |
| Inputs | `pending_product_require` or the resolved living PRD root; `prd_operation`; optional `target_wave`; `analysis_mode`; `projectContext_file`; `execution_mode` |
| Preconditions | Resolved workspace; valid configured PRD root; existing PRD root for `next_wave` and `reconcile_delta`; `execution_mode: manualMode` |
| `decompose` output | Living PRD, analyzed input archive with chat history, stable `PRD-FEAT-*` and owned `PRD-EXP-*` registers, source-obligation dispositions, Volere boundaries and Quality Gateway results, five-module decisions and checkpoints, six-axis assumptions, Functionality/Invariant Index, 100%-conserved tail-rule ledger, wave DAG, Waiting Room, open issues, product/interface obligation split, and solution quarantine |
| `next_wave` output | Updated PRD wave state only |
| `reconcile_delta` output | `UNCHANGED` / `ADDED` / `MODIFIED` / `RETIRED` ledger plus updated PRD and analyzed revision |
| Side effects | Never create or register `todoUS` stories |
| Failure | Missing PRD for an update operation, invalid custom path, workspace drift, unresolved blocking question, failed Quality Gateway item without an approved disposition, unowned hidden assumption, or tail-rule conservation below 100%: stop and preserve existing evidence |
| Next | `SPEC_analyzeFeature` when the developer explicitly selects a `PRD-FEAT-*` ID |

### `SPEC_analyzeFeature`

| Element | Contract |
| --- | --- |
| Inputs | Existing `pending_feature`, selected `prd_feature_id`, or both; project context; analysis mode |
| Precedence | `prd_feature_id` wins; the pending feature remains untouched |
| Output | One independently testable `todoUS/*-UserStory.md` registered in `README_UserStories.md`, with blocking questions preserved and unrelated PRD content excluded |
| Trace | Link exactly one selected `PRD-FEAT-*`, its relevant `PRD-EXP-*` expectations, fit criteria, invariants, evidence spans, and the living PRD revision |
| Side effects | Must not mutate or relocate the living PRD |
| Failure | Unknown or retired feature ID: stop before story, ledger, or lane writes |
| Next | Normal `SPEC_openUserStory` readiness route |

### Architecture and Companion Commands

- `SPEC_takeArchDesign` and `SPEC_reviewArchDesign` MUST support
  `architecture_scope: verification_only` without requiring product C4 views.
- `SPEC_updateUserStory`, `SPEC_reviewUserStory`, `SPEC_takeDetailDesign`,
  `SPEC_commitPreStoryWorks`, `SPEC_whatsNextTask`, and `SPEC_showMeStatus`
  MUST recognize the configured living PRD when present.
- Companion commands MUST consume PRD trace and MUST NOT redefine Product
  Requirements semantics.

## Refined PRD Analysis Contract

The command uses this ordered quality pipeline after formality selection:

1. **Boundary and stakeholder qualification** — record PAM goals, a stakeholder
   map including negative stakeholders and adjacent systems, and
   `Business Event -> BUC -> Brown Cow essence -> PUC` boundaries.
2. **Five-module elicitation** — execute Objectives and Actors; Capabilities and
   Boundaries; Rules and Data; Hidden NFRs; and Slicing and MVP Scope.
3. **Hidden Assumption Sweep** — inspect Performance, Security, Scalability,
   Usability, Reliability, and Domain, then route each finding to an owner.
   Compatibility and operability remain supplemental checks where applicable;
   they MUST NOT replace or reduce the six mandatory axes.
4. **Volere Quality Gateway** — evaluate every candidate requirement against
   within scope, relevant, complete, meaningful, testable fit criterion,
   consistent terminology, viable, requirement-versus-solution, no gold
   plating, and no unapproved creep.
5. **Index and conservation** — build the Functionality and Invariant Index,
   extract atomic tail rules, and prove 100% disposition conservation.
6. **Obligation ownership** — keep observable product obligations in the PRD
   and route exact API, CLI, signature, protocol, and exception contracts to
   architecture/detail-design candidates.
7. **Feature and Expectation normalization** — assign every resolved product
   obligation to one typed `PRD-EXP-*` under one owning `PRD-FEAT-*`; preserve
   every raw source obligation through an EXP relation or an explicit non-EXP
   disposition.

### Method-Owned Terminology

The method layer MUST define and use these canonical terms consistently:

| Term | Required meaning |
| --- | --- |
| `PRD-FEAT-*` | Stable identity for one total product feature; the only PRD story-selection unit |
| `PRD-EXP-*` | Stable identity for one resolved product expectation owned by exactly one Feature |
| `PAM` | Persona/actor-to-goal model with an observable success measure |
| `Business Event` / `Non-Event` | A trigger the product must serve or an absent/refused event the product must preserve |
| `BUC` | Business Use Case at the business-work boundary |
| `Brown Cow essence` | Essence of the business outcome that remains true independently of a chosen product implementation |
| `PUC` | Product Use Case at the product boundary |
| `Originator` | Source role, stakeholder, or artifact that supplied the clause |
| `Sat/Dissat` | Fit criterion identifying satisfaction and dissatisfaction states |
| `Pink Question` | Blocking question for a `DontKnow` selection or unresolved conflict |
| `DontCare` | Delegation to an explicit `projectContext.md` default with provenance |
| `DontKnow` | Unresolved decision that blocks affected PRD completion |

The command, template, and guides MUST reference this method-owned meaning
rather than create local synonyms.

## FEAT/EXP and 5W1H Data Contract

The living PRD has two primary product identities:

```text
PRD-FEAT-* 1 ── N PRD-EXP-*
```

`PRD-FEAT-*`, `PRD-EXP-*`, `PRD-REQ-*`, and `PRD-BEH-*` MUST NOT remain
canonical peer identities. Historical CAP/CL identities may appear only in an
explicit migration alias or provenance field and MUST NOT be silently rewritten.

### Feature Record

| Field | Requirement |
| --- | --- |
| `Feature ID` | Stable `PRD-FEAT-*`; never reused for a different meaning |
| `Feature` | Total product capability, such as `RTSP Streaming` |
| `Intent / Brown Cow essence` | Product outcome that remains meaningful independent of implementation |
| Shared `WHO` | Primary actor, caller, operator, or product boundary served |
| Shared `WHERE` | Product scope, interface, environment, or deployment boundary |
| Shared `WHY` | Business value, governing rule, risk, or regulatory rationale |
| `Source Evidence` | Exact source span or traceable archive reference |
| `Wave / Dependencies / State` | Current delivery wave, dependency relation, and Waiting Room state |
| `Legacy Aliases` | Zero or more explicit historical CAP/CL mappings from the Legacy Identity Mapping table; never a second canonical identity |

### Expectation Record

| Field | Requirement |
| --- | --- |
| `EXP ID` | Stable `PRD-EXP-*`; allocated without reuse |
| `Feature ID` | Exactly one owning `PRD-FEAT-*` |
| `Expectation Type` | `Functional`, `Quality`, `Constraint`, `ArchitectureDriver`, `Boundary`, `Exclusion`, `Interface`, or `Operational` |
| `WHO` | Actor/caller affected by this specific expectation; inherits Feature context only when explicitly stated |
| `WHEN` | Trigger, lifecycle condition, precondition, or failure condition |
| `WHERE` | Interface/environment/scope where the expectation applies |
| `WHAT` | Observable product outcome; required for every EXP |
| `WHY` | Source-backed rationale; required when the source supplies one |
| `Product HOW` | Externally binding behavior or constraint only; otherwise `none` and any implementation idea enters candidate-solution quarantine |
| `Source Evidence` | Exact source span proving the expectation or classification |
| `Fit Criterion` | Quantitative or observable Sat/Dissat condition |
| `Disposition` | `MATERIALIZED`, `WAITING_ROOM`, or approved `EXCLUDED`, matching the conserved source ledger |
| `Open Reference` | Link to `PRD-ISSUE-*`, decision checkpoint, or migration alias when applicable |
| `Legacy Aliases` | Zero or more explicit historical CAP/CL mappings from the Legacy Identity Mapping table |

`WHAT`, `Feature ID`, `Source Evidence`, and `Disposition` are mandatory.
`WHO`, `WHEN`, `WHERE`, `WHY`, and product-binding `HOW` MUST be populated when
relevant. An irrelevant dimension MUST be represented as `N/A` with enough
context to distinguish it from an omitted requirement.

5W1H is a completeness lens, not a demand for repetitive prose. A Feature may
carry shared `WHO`/`WHERE`/`WHY`; its EXPs specialize `WHEN`, `WHAT`, and any
changed context. Internal design belongs in
`## Candidate Solution Ideas and Brownfield Touchpoints`, not in the EXP.

### Source Conservation

The source-obligation ledger remains independent of product identity. Each raw
obligation uses a stable `PRD-TAIL-*` identity and the following authoritative
fields:

| Field | Requirement |
| --- | --- |
| `Source Obligation ID` | Stable `PRD-TAIL-*` allocated once and never reused |
| `Source Text / Fit Criterion` | Atomic source obligation and its exact observable criterion |
| `Source Evidence` | Source path, section, page, or archive span |
| `Disposition` | Exactly one of `MATERIALIZED_EXP`, `WAITING_ROOM_EXP`, `OPEN_QUESTION`, `DEFERRED`, `EXCLUDED`, `NON_BINDING`, or `ALTERNATE_OWNER` |
| `EXP IDs` | One or more `PRD-EXP-*` when disposition is `MATERIALIZED_EXP` or `WAITING_ROOM_EXP`; otherwise `none` |
| `Open Reference` | Required `PRD-ISSUE-*` or decision checkpoint for `OPEN_QUESTION` or `DEFERRED`; otherwise `none` |
| `Candidate Reference` | Required candidate-solution row for `NON_BINDING`; otherwise `none` |
| `Alternate Owner` | Required owner surface for `ALTERNATE_OWNER`; otherwise `none` |
| `Conservation Count` | Always `1`; the sum over all source rows MUST equal the declared total |

Each raw obligation row retains its source evidence and maps to:

- one or more `PRD-EXP-*` identities when resolved as a product obligation;
- `PRD-ISSUE-*` while unresolved;
- an approved exclusion/deferral disposition;
- a non-binding candidate-solution reference; or
- another explicit non-product owner with rationale.

This preserves exactly 100% source disposition conservation without introducing
a competing `PRD-REQ-*` product hierarchy.

### Legacy Identity Mapping

Historical CAP/CL references are stored only in the living PRD's
`## Legacy Identity Mappings` table:

| Field | Requirement |
| --- | --- |
| `Legacy ID` | Original `PRD-CAP-*` or `PRD-CL-*` value, preserved verbatim |
| `Canonical ID` | Current `PRD-FEAT-*` or `PRD-EXP-*` identity |
| `Kind` | `FEAT_ALIAS` or `EXP_ALIAS` |
| `Alias Revision` | Monotonic integer for this legacy identity's mapping history |
| `Source Revision` | Imported revision or archive that supplied the historical identity |
| `Mapping Owner` | Role responsible for validating and retaining the mapping |
| `Status` | `ACTIVE_ALIAS`, `RETIRED`, or `SUPERSEDED_WITH_LINEAGE` |

Normalization rules:

- The row key is `(Legacy ID, Alias Revision)`; the latest revision is the
  current mapping state.
- At most one row with `ACTIVE_ALIAS` status may exist for one `Legacy ID`.
- A legacy ID maps to at most one canonical ID at a time; a collision MUST stop
  reconciliation.
- A canonical ID MAY retain multiple distinct legacy aliases when every source
  and identity is explicit.
- Alias rows are append-only for historical evidence. A status change appends a
  new `Alias Revision`; the latest revision is current. Retirement never
  deletes or reuses the old string.
- A legacy ID MUST NOT be accepted as a current story-selection input; the
  caller receives the canonical ID or a migration diagnostic.
- `reconcile_delta` MUST carry unchanged aliases forward, add aliases only with
  source evidence, and preserve existing canonical IDs and creation provenance.

## Data and Invariants

| Element | Owner | Invariant |
| --- | --- | --- |
| `<metaspec_root>` | Project context | Exactly one supported root is resolved for a command invocation |
| Living PRD root | Living `youWantR` | `custom_prd_file` wins; otherwise custom directory root; otherwise project-root default |
| `PRD-FEAT-*` | Living PRD | Stable total-feature identity; one selected current FEAT can create one story |
| `PRD-EXP-*` | Living PRD | One resolved expectation owned by exactly one FEAT; unresolved questions, internal design choices, and raw source rows do not become EXPs merely by being classified |
| Quality Gateway results | Living PRD | Every candidate requirement has all ten results; an unresolved failure blocks completion |
| Elicitation checkpoints | Living PRD (authoritative); analyzed `## Chat History` (audit) | After each module, the living PRD records a frozen `PRD-DEC-*` checkpoint with the accepted preferences, default provenance, Pink Questions, status, and affected downstream modules; Chat History records the dialogue and references the checkpoint ID |
| Hidden assumptions | Living PRD or owned design/context surface | Every six-axis assumption has one owner, disposition, and next action |
| Functionality and Invariant Index | Living PRD | Functionality/invariant IDs, intent, domain terms, and source evidence spans remain stable |
| Source-obligation ledger | Living PRD | Every atomic `PRD-TAIL-*` row has exactly one allowed disposition, the required target/reference fields, and conservation count `1` |
| Source conservation total | Living PRD | The sum of all source-row conservation counts equals the declared source total and exactly 100% of obligations |
| FEAT/EXP containment | Living PRD | One Feature owns one or more Expectations; every EXP has exactly one owning Feature |
| Source-to-EXP trace | Living PRD | Every resolved product obligation maps to at least one EXP; every non-EXP source row has an explicit unresolved, deferred, excluded, non-binding, or alternate-owner disposition |
| Product/interface split | Living PRD plus downstream design | Product outcomes remain in `youWantR`; exact interface contracts are non-binding candidates |
| Verification-surface handoff | Living PRD to story/design | Selected-feature extraction preserves only relevant Unit, CLI/API Sys, and workflow User obligations |
| `raw PRD archive` | `<metaspec_root>/analyzedNews/` | Preserve raw input plus mandatory `## Chat History` |
| `Story ID` / `StoryIdAlias` / `CreatedAt` | `README_UserStories.md` | Preserve identity across revisions and lifecycle moves |
| Local test | `slashCommands/tests/` | No network, runtime execution, source mutation, or out-of-scope writes |

### Elicitation Checkpoint Record

The living PRD owns the current checkpoint state. Its progressive-disclosure
tables MUST include a stable checkpoint identifier and these fields:

| Field | Required meaning |
| --- | --- |
| `Checkpoint ID` | Stable `PRD-DEC-*` identifier used by later modules and archive history |
| `Module` | One of the five named elicitation modules |
| `Decision / Option` | Accepted ranked option or explicit `DontCare`/`DontKnow` outcome |
| `Provenance` | Source evidence or exact `projectContext.md` default used by `DontCare` |
| `Pink Question` | Blocking question and owner for `DontKnow`; `none` when resolved |
| `Downstream Modules` | Later modules whose decisions depend on this checkpoint |
| `Status` | `FROZEN` or `REOPENED` |
| `Reopen Reference` | Explicit later developer decision and affected checkpoints when status is `REOPENED` |

The analyzed `## Chat History` is an audit narrative, not a competing state
authority. It MUST cite the same `PRD-DEC-*` identifiers used by the living PRD.

## Behavior and Failure Design

| Scenario | Expected Behavior | Category |
| --- | --- | --- |
| Readable Markdown PRD is imported | Preserve source and inventory; create no stories | Typical |
| Import metadata is recorded | Record maturity, source kind, structural inventory, output path, selected mode, and next command | Typical |
| Valid PRD is decomposed | Create living PRD and archive; no stories | Typical |
| A selected current PRD feature is analyzed | Create one traceable story; leave PRD unchanged | Typical |
| `next_wave` runs | Read brownfield context, update Waiting Room/wave state, and create no story | Typical |
| `reconcile_delta` runs | Classify all four delta states, preserve `StoryIdAlias` / `CreatedAt`, update the PRD, and create no story | Typical |
| Selected PRD feature has blocking questions | Preserve those questions in the generated story and do not mark it Ready | Typical |
| Single-feature Rabbit input reaches PRD analysis | Route to feature/issue analysis without forcing Elephant ceremony | Edge |
| Already-structured US input reaches PRD analysis | Route to `SPEC_importUserStory` | Edge |
| Seed/draft input needs discovery | Use five recursive modules, 3–5 ranked options, `DontCare`, and blocking `DontKnow` Pink Questions | Edge |
| PRD mixes business intent with implementation hints | Lift outcomes above the Brown Cow line; quarantine `HOW` as non-binding and exclude it from story ACs | Edge |
| `abortUS` input is supplied | Reject and route to `SPEC_analyzeAbortedUserStory` | Misuse |
| Story autonomy requests PRD analysis | Force `manualMode`; keep `analysis_mode: AUTONOMOUS` opt-in only without switching story lifecycle | Misuse |
| Story/alias collision or path escape occurs | Stop before writes and request reconciliation | Misuse |
| Unknown or retired feature ID is supplied | Reject before any story write | Misuse |
| Workspace, root readability, or configured-root precondition fails | Stop with zero partial writes | Fault |
| Blocking PRD questions or incomplete clause ledger exist | Preserve gaps and ask; block completion below 100 percent conservation | Fault |
| Horse/Elephant source lacks one of the five probe dispositions | Record evidence or explicit `not applicable` rationale for each probe family | Typical |
| Candidate requirement fails a Quality Gateway check | Preserve the failed check and block completion unless an approved exception is recorded | Fault |
| Unresolved elicitation node has fewer than three options | Do not accept the prompt as valid closed-form elicitation; the Typical scenario violates the 3-5 option contract | Typical |
| `DontCare` lacks a project default or `DontKnow` lacks an owner | Keep the node blocking and visible | Edge |
| Frozen module preference is reopened | Record the explicit new decision and affected downstream modules | Edge |
| HiddenLens axis has no finding | Record an explicit no-finding disposition for that axis | Typical |
| Tail-rule ledger total is below 100 percent | Preserve missing obligations and block completion | Fault |
| Shared requirement identity is combined with source-backed interface detail | Keep the product outcome and quarantine interface detail as a non-binding candidate | Misuse |
| Misuse/Failure candidate is ungrounded or owned by another SUT | Exclude or route it to the correct owner; do not attach it to the selected feature | Misuse |
| Selected feature has unrelated PRD content nearby | Exclude unrelated clauses unless an invariant or evidence span proves relevance | Edge |
| Current Feature owns multiple Expectations | Keep FEAT as the story-selection unit and trace all relevant EXPs into one story | Typical |
| Resolved constraint, quality, driver, boundary, exclusion, or operational obligation is classified | Create a typed EXP under its owning FEAT with relevant 5W1H and source evidence | Edge |
| Unresolved question or internal implementation idea is encountered | Keep it as `PRD-ISSUE-*` or a non-binding candidate; do not convert it into an approved EXP | Edge |
| Proposed model retains CAP/CL as canonical, adds a competing product key, or treats one EXP as one story | Reject the proposal and require FEAT/EXP with explicit dispositions | Misuse |
| Authorized source surfaces disagree on FEAT/EXP or legacy identity is silently changed | Fail with a diagnostic naming the contradictory surface and preserve historical identities | Fault |
| Source contract lacks a required mechanism or reaches an excluded path | Fail with a diagnostic naming the missing/contradictory obligation | Fault |

## Implementation Sequence

1. Extend method-layer Product Requirements semantics with FEAT, EXP,
   expectation types, 5W1H, conservation, and selected-feature handoff rules.
2. Extend the living-PRD template with Feature and Expectation registers,
   source-to-EXP conservation, and migration-only legacy identity guidance.
3. Make `SPEC_analyzeProductRequire` emit typed EXPs and preserve existing
   `decompose` / `next_wave` / `reconcile_delta` behavior.
4. Make `SPEC_analyzeFeature` accept one current FEAT and trace only relevant
   EXPs, fit criteria, invariants, evidence, and verification obligations.
5. Synchronize method and slash command guides, flows, companion commands,
   template, and detail verification surfaces within the authorized boundary.
6. Reconcile the local source-contract test skeleton and implementation for the
   30 atomic FEAT/EXP TPs in RED/GREEN order.
7. Re-run the predecessor contract and repository validation to prove that the
   refinement is additive and does not regress the baseline workflow.

## Verification Handoff

[Product Requirements Verification Design](README_DetailVerifyDesign.md)
owns the authoritative TP definitions, AC ownership, planned covering TC IDs,
category routing, and discovery-gate evidence.

## Requirement Refinement Trace

| Active AC | Design resolution | Planned TPs |
| --- | --- | --- |
| `US-261128.162112-AC-Typical-01` | Volere boundaries, five probe dispositions, ten Quality Gateway checks, and clause provenance | `TP-056..058` |
| `US-261128.162112-AC-Typical-02` | Five modules, ranked options, `DontCare`/`DontKnow`, checkpoint freeze, and six-axis routing | `TP-059..062` |
| `US-261128.162112-AC-Typical-03` | Functionality/Invariant Index and 100%-conserved tail-rule ledger | `TP-063..064` |
| `US-261128.162112-AC-Typical-04` | Exact command/method/template/guide/test synchronization and scope boundary | `TP-065..066` |
| `US-261128.162112-AC-Edge-01` | Rabbit/Horse/Elephant selection and breakout routing | `TP-067` |
| `US-261128.162112-AC-Edge-02` | Preference provenance and explicit reopening with downstream impact | `TP-068` |
| `US-261128.162112-AC-Edge-03` | Relevance-scoped story extraction and Unit/Sys/User obligation handoff | `TP-069..070` |
| `US-261128.162112-AC-Misuse-01` | Premature interface contract quarantine and no invention | `TP-071` |
| `US-261128.162112-AC-Misuse-02` | Grounded Misuse/Failure ownership and SUT routing | `TP-072` |
| `US-261128.162112-AC-Fault-01` | Incomplete gates, missing dispositions, and owner gaps block completion | `TP-073` |
| `US-261128.162112-AC-Fault-02` | Source-contract drift produces an explicit failing diagnostic | `TP-074` |
| `US-261129.212225-AC-Typical-01` | Canonical FEAT/EXP hierarchy, one-to-many containment, and 5W1H/product-HOW rules | `TP-086..090` |
| `US-261129.212225-AC-Typical-02` | Feature/Expectation registers, source-ledger schema, and exact conservation total | `TP-091..094` |
| `US-261129.212225-AC-Typical-03` | One selected FEAT creates one story, traces relevant EXPs, preserves the PRD, and rejects unknown FEAT/unrelated content | `TP-095..099` |
| `US-261129.212225-AC-Typical-04` | Synchronized authorized surfaces, EN/ZH parity, and a scoped contract check | `TP-100..102` |
| `US-261129.212225-AC-Edge-01` | Typed obligations, unresolved questions, internal HOW separation, and migration-only aliases | `TP-103..107` |
| `US-261129.212225-AC-Misuse-01` | Canonical CAP/CL, competing keys, unresolved promotion, and per-EXP stories are rejected | `TP-108..111` |
| `US-261129.212225-AC-Fault-01` | Missing surfaces, conservation failure, alias collision/rewrite, and failed contract checks block completion | `TP-112..115` |

## Review Feedback Resolution

| Finding | Design resolution |
| --- | --- |
| `SKEL-REV-01` | Add TP-016 for automatic import-mode threshold selection while retaining TP-001 for general lossless intake |
| `SKEL-REV-02` | Add TP-017 through TP-019 for explicit file, configured directory root, and project-root precedence |
| `SKEL-REV-03` | Add TP-020 through TP-022 for pending-feature-only, PRD-feature-only, and both-input precedence |
| `SKEL-REV-04` | Add TP-023 through TP-025 for abort input, autonomous requirements, and Faux-Agile rejection; add TP-026 through TP-028 for collision, missing timestamp, and path escape |
| `SKEL-REV-05` | Add TP-029 through TP-032 for workspace drift, missing PRD root, invalid configured root, and unconverted binary input |
| `SKEL-REV-06` | Resolved by `SPEC_designTests`: the executable skeleton guard was removed; the design output is comment-only and awaits `TEST_reviewFuncTestsSkeleton` |
| `DD-REV-03` | Retire aggregate TP-002, TP-003, TP-011, TP-012, and TP-014 with explicit replacement lineage; add TP-033 through TP-036 for previously bundled non-overlapping obligations |
| `DD-REV-04` | Remove TP-009..010 from Typical routing and remove excluded TP-002 from the Template submodule ownership; Edge and active submodule coverage now match the authoritative ledger |
| `SKEL-REV-07` | Add TP-043..047 for canonical source delivery, template sections, Usage Example, flow/guide/mirror integration, and source-boundary checks; reassign Template coverage from TP-010 to TP-044..045 |
| `SKEL-REV-08` | Retain TP-001 for lossless no-side-effect intake and add TP-037..038 for exact metadata, inventory, supported inputs/modes, output path, and handoff reporting; expand TP-016 for multi-artifact auto-selection |
| `SKEL-REV-09` | Retire aggregate TP-004 and add TP-041..042 for `next_wave` brownfield behavior and atomic `reconcile_delta` classification/identity preservation |
| `SKEL-REV-10` | Add TP-039..040 for blocker preservation and unrelated-content exclusion; identify TC-024 for trace correction so TP-036 remains covered only by TC-039 |
| `SKEL-REV-11` | Retire TP-009, TP-010, and TP-024; add TP-048..055 for exact option-tree behavior, non-binding quarantine, non-PRD coexistence, mode boundaries, unreadable PRD roots, and below-100-percent conservation blocking |
| `REQ-ADV-01` | Added method-owned terminology definitions for PAM, Business Event/Non-Event, BUC, Brown Cow essence, PUC, Originator, Sat/Dissat, Pink Question, `DontCare`, and `DontKnow`; command/template/guides MUST reference those meanings |
| `DD-REF-REV-01` | Made the living PRD the authoritative `PRD-DEC-*` checkpoint store and the analyzed Chat History an audit reference |
| `DD-REF-REV-02` | Added one-primary-verification-unit ownership for every TP and separated supporting/inspected surfaces |
| `DD-REF-REV-03` | Reclassified the fewer-than-three-options scenario as `Typical`, matching `AC-Typical-02` and `TP-059` |
| `DD-REF-REV-04` | Recorded the six HiddenLens axes as mandatory and compatibility/operability as supplemental checks where applicable |
| `US-261129.212225-REQ-ADV-01` | Expanded the active design surface to include `methodPrompts/README_UserGuide(_ZH).md`, `slashCommands/README_UserGuide(_ZH).md`, and `slashCommands/tests/README_DetailVerifyDesign.md`; TP-100..102 verify cross-surface synchronization |
| `US-261129.212225-REQ-ADV-02` | Preserved project-context and installed-mirror CAP/CL terminology as an explicit deferred consumer-reconciliation risk; no repository-wide migration is claimed |
| `DD-REV-01` | Retired aggregate TP-075..085 before materialization and replaced them with one-condition TPs TP-086..115; unknown/retired FEAT and unrelated-content cases now have Misuse-owned test points while remaining owned by AC-Typical-03 |
| `DD-REV-02` | Assigned exactly one primary verification unit to every new TP and synchronized the Submodule Verification Strategy with the supporting-surface table |
| `DD-REV-03` | Added the authoritative `PRD-TAIL-*` source-obligation schema, seven allowed dispositions, target/reference requirements, and a per-row conservation count |
| `DD-REV-04` | Added the Legacy Identity Mapping table with normalized alias format, uniqueness, append-only lineage, canonical-only story input, and `reconcile_delta` preservation rules |

Affected skeleton reconciliation completed by `SPEC_designTests`:

- Retire active TCs `TC-007`, `TC-009`, `TC-012`, `TC-013`, and `TC-027`
  behind their superseded aggregate TPs.
- Narrow `TC-001` to TP-001's lossless/no-downstream-side-effect oracle.
- Extend `TC-019` for the multi-artifact automatic-mode branch.
- Remove TP-036 assertions and trace ambiguity from `TC-024`; `TC-039`
  remains the sole covering TC for TP-036.
- Add TC declarations `TC-040..058` for TP-037..055.

Planned skeleton reconciliation for the active FEAT/EXP slice:

- Retire unmaterialized `TC-078..088` with their aggregate `TP-075..085`.
- Materialize `TC-089..118` for atomic `TP-086..115` after
  `SPEC_reviewDetailDesign` passes.
- Verify that every new TP has exactly one owning AC and exactly one covering
  TC, with no IDs reused from the retained `TC-001..077` set.
- Reconcile the full contract test so retained predecessor assertions remain
  GREEN while the added FEAT/EXP assertions transition from RED to GREEN.

## Open Questions

- None. Project context, installed mirrors, and populated external-PRD
  migration remain approved deferrals outside this story's source boundary.

# Px-SpecFlow Product Requirements Detail Design

This is the source-level detailed design for
`US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`).
It is intentionally located under `slashCommands/tests/` because this story is
restricted to source changes under `slashCommands/` and `methodPrompts/`.

## Story Context

- Authoritative requirements: [PRD-Feature Story](../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md)
- Active task plan: [PRD-Feature Story Tasks](../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory-Tasks.md)
- Authoritative verification design: [Product Requirements Verification Design](README_DetailVerifyDesign.md)
- SUT: `slashCommands` command contracts plus `methodPrompts` Product Requirements semantics
- Test level and scope: `UnitTesting` / `realSysRtm`
- Executable oracle: `slashCommands/tests/product_requirements_contract.sh`

## Implementation Outcome

The implementation MUST let a CodeAgent:

1. import a Markdown PRD into a pending Product Requirements artifact without
   synthesizing stories or acceptance criteria;
2. create or evolve the living Product Requirements model through
   `decompose`, `next_wave`, and `reconcile_delta`;
3. select one stable `PRD-CAP-*` feature and materialize exactly one traceable
   `todoUS` story through `SPEC_analyzeFeature`;
4. preserve the difference between living `youWantR`, temporal `metaspec`, and
   the project-wide story ledger.

## Artifact Ownership

| Artifact | Owner | Responsibility |
| --- | --- | --- |
| `methodPrompts/CaTDD_methodPrompt.md` | Method layer | Define Product Requirements semantics and links to verification-design principles |
| `methodPrompts/CaTDD_methodPrompt-workflow.md` | Method layer | Define PRD intake, evolution, and selected-feature handoff in the method workflow |
| `methodPrompts/CaTDD_methodPrompt-testStructure.md` | Method layer | Define trace from `PRD-CAP-*` / `PRD-CL-*` evidence into Story/AC/TP/TC artifacts |
| `methodPrompts/README_UserGuide.md` and `_ZH.md` | Method guides | Explain the method-level Product Requirements lifecycle |
| `slashCommands/templates/README_ProductRequirementsTemplate.md` | Command layer | Provide all required living-PRD sections and a working usage example |
| `SPEC_importProductRequire.md` | Command layer | Preserve source intake without analysis |
| `SPEC_analyzeProductRequire.md` | Command layer | Decompose, advance waves, and reconcile PRD revisions |
| `SPEC_analyzeFeature.md` | Command layer | Resolve `pending_feature` or `prd_feature_id` and create one story |
| `Px-SpecFlow.md` and `_ZH.md` | Command layer | Route PRD work through the lifecycle |
| Companion `SPEC_*` commands | Command layer | Detect and synchronize the living PRD when present |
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
| `decompose` output | Living PRD, analyzed input archive with chat history, stable feature/clause IDs, wave DAG, Waiting Room, open issues, and solution quarantine |
| `next_wave` output | Updated PRD wave state only |
| `reconcile_delta` output | `UNCHANGED` / `ADDED` / `MODIFIED` / `RETIRED` ledger plus updated PRD and analyzed revision |
| Side effects | Never create or register `todoUS` stories |
| Failure | Missing PRD for an update operation, invalid custom path, workspace drift, unresolved blocking question, or clause conservation below 100%: stop and preserve existing evidence |
| Next | `SPEC_analyzeFeature` when the developer explicitly selects a `PRD-CAP-*` ID |

### `SPEC_analyzeFeature`

| Element | Contract |
| --- | --- |
| Inputs | Existing `pending_feature`, selected `prd_feature_id`, or both; project context; analysis mode |
| Precedence | `prd_feature_id` wins; the pending feature remains untouched |
| Output | One independently testable `todoUS/*-UserStory.md` registered in `README_UserStories.md`, with blocking questions preserved and unrelated PRD content excluded |
| Trace | Link selected `PRD-CAP-*`, relevant `PRD-CL-*`, fit criteria, and the living PRD revision |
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

## Data and Invariants

| Element | Owner | Invariant |
| --- | --- | --- |
| `<metaspec_root>` | Project context | Exactly one supported root is resolved for a command invocation |
| Living PRD root | Living `youWantR` | `custom_prd_file` wins; otherwise custom directory root; otherwise project-root default |
| `PRD-CAP-*` | Living PRD | Stable feature identity; unknown/retired IDs cannot create stories |
| `PRD-CL-*` | Living PRD | Every source clause has one explicit disposition |
| `raw PRD archive` | `<metaspec_root>/analyzedNews/` | Preserve raw input plus mandatory `## Chat History` |
| `Story ID` / `StoryIdAlias` / `CreatedAt` | `README_UserStories.md` | Preserve identity across revisions and lifecycle moves |
| Local test | `slashCommands/tests/` | No network, runtime execution, source mutation, or out-of-scope writes |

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

## Implementation Sequence

1. Add method-layer Product Requirements semantics and trace rules.
2. Add the living-PRD template and its usage example.
3. Add the two Product Requirements commands.
4. Extend `SPEC_analyzeFeature` for `prd_feature_id`.
5. Update only the affected Px-SpecFlow flow, command catalog, guides, and
   companion-command references.
6. Add and execute the local source-contract test in RED/GREEN order.

## Verification Handoff

[Product Requirements Verification Design](README_DetailVerifyDesign.md)
owns the authoritative TP definitions, AC ownership, planned covering TC IDs,
category routing, and discovery-gate evidence.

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

Affected skeleton reconciliation completed by `SPEC_designTests`:

- Retire active TCs `TC-007`, `TC-009`, `TC-012`, `TC-013`, and `TC-027`
  behind their superseded aggregate TPs.
- Narrow `TC-001` to TP-001's lossless/no-downstream-side-effect oracle.
- Extend `TC-019` for the multi-artifact automatic-mode branch.
- Remove TP-036 assertions and trace ambiguity from `TC-024`; `TC-039`
  remains the sole covering TC for TP-036.
- Add TC declarations `TC-040..058` for TP-037..055.

## Open Questions

- None. Root design documents and runtime implementation remain approved
  deferrals.

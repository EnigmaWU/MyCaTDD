# TASKs: Support Living Product Requirements and PRD-Feature Story Handoff in `Px-SpecFlow`

Paired with [20261118-prd-specflow-support-UserStory.md](20261118-prd-specflow-support-UserStory.md).

---

## Active Story

- **ID:** `US-specDeveloper-supportProductRequirementsInSpecFlow`
- **StoryIdAlias:** `US-261118.221254`
- **CreatedAt:** `2026-11-18T22:12:54+08:00`
- **State:** `done / CLOSED`
- **Priority:** `P0 Functional` / `Typical`
- **Branch:** `main`
- **Execution Mode:** `autonomousMode (active)`
- **Source:** `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md`
- **Project Story Ledger:** `README_UserStories.md`

The developer narrowed this story on `2026-11-28` to canonical product and method
changes in `slashCommands/` and `methodPrompts/`.

---

## Planning Scope Guard

| Boundary | Decision |
| --- | --- |
| Allowed product/method writes | `slashCommands/**` and `methodPrompts/**` only |
| Installed copies | Do not edit `.catdd/slashCommands/**` or `.catdd/methodPrompts/**`; refresh them later only under a separately authorized installation step |
| Excluded product surfaces | Installers, `agentSkills/`, `codeAgents/`, VS Code extension, product project-root `README*` docs, reference books, and runtime CLI implementation |
| Verification scripts | Existing scripts may be executed read-only, but this plan does not authorize edits under `scripts/` |
| Lifecycle writes | The active story, this task plan, and `README_UserStories.md` are SpecCoding lifecycle artifacts governed by their owning `SPEC_*` commands; they are not product writes |

The developer confirmed the no-touch restriction applies to product changes,
not SpecCoding lifecycle state. Execution verification uses one dependency-free
`UnitTesting` contract under `slashCommands/tests/`; `SysTesting` and runtime
behavior remain deferred.

---

## Current Readiness

| Prerequisite | Status | Evidence or gap |
| --- | --- | --- |
| Lifecycle state | Completed | Story and tasks moved to `.catdd/spec/doneUS/`; branch is `main` |
| Intent alignment | Satisfied | Developer directed that only `slashCommands/` and `methodPrompts/` product/method changes are in scope |
| Requirement surfaces | Reviewed `PASS` (advisory) | `SPEC_reviewUserStory = PASS`; 15 active and 4 superseded ACs, unique IDs, evidence/ledger parity verified; `AC-Typical-11` authorizes the local contract test; advisory `REQ-ADV-01` asks design to replace generic traces with exact source checks |
| Architecture design | Skipped | `AC-Typical-08` defines future command behavior; this story changes no product module, runtime, dependency, deployment, or architecture boundary |
| Detail design | Reviewed `PASS` (advisory) | `SPEC_reviewDetailDesign = PASS` after `DD-REV-05`; verification design has 45 active TPs and 10 explicitly superseded TPs across all 15 active ACs; `DD-ADV-01..02` guide skeleton provenance and template assertions |
| Test skeletons | Reviewed `PASS` (advisory) | 45 active TCs plus 10 historical TCs; complete source references, P0 metadata, and 8 handoff slices |
| Test & product implementation | `GREEN` verified | 45/45 contract TCs pass; Product Requirements template, commands, method semantics, flow, and companion integration implemented; required repository checks pass |

---

## Work Orientation

- **Current Orientation:** `implementation-oriented`
- **Autonomous Boundary Status:** implementation-oriented and explicitly unlocked by the developer for continuous execution through close
- **Summary:** All 45 active source-contract TCs are GREEN, the verified
  pre-close commit is `f40a7df`, the story is closed, and post-close commit
  `56c3d93` captured the lifecycle/meta state. Merge is auto-skipped on `main`.

---

## EPIC Specification Sufficiency

| EPIC Category | Dimension | Disposition | Evidence / Affected IDs | Owner / Next Action |
| --- | --- | --- | --- | --- |
| **Expressive (E)** | `E1 Unambiguous` | `satisfied` | Requirement and detail-design reviews passed; architecture applicability is explicitly skipped | close gate |
| **Expressive (E)** | `E2 Singular` | `satisfied` | One cohesive source-contract capability with bounded command and method ownership | close gate |
| **Expressive (E)** | `E3 Verifiable` | `satisfied` | All 15 active ACs map to 45 active TPs and GREEN TCs; 10 superseded identities retain explicit lineage | close gate |
| **Precise (P)** | `P1 Dependency Control` | `satisfied` | Workspace, path, identity, source, and test dependencies are explicit and verified | close gate |
| **Precise (P)** | `P2 Complete` | `satisfied` | Typical/Edge/Misuse/Fault coverage is complete and GREEN across all 15 active ACs | close gate |
| **Interpretable (I)** | `I1 Conforming` | `satisfied` | Verification design and test file contain the synchronized 45-TC topology and 10 historical declarations | close gate |
| **Interpretable (I)** | `I2 Consistent` | `satisfied` | Story, detail design, ledger, test skeleton, implemented bodies, and source contracts agree | close gate |
| **Interpretable (I)** | `I3 Comprehensible` | `satisfied` | Canonical commands, template, method semantics, flow, guides, and companion documentation are implemented and cross-linked | close gate |
| **Compartmentalized (C)** | `C1 Scope Discipline` | `satisfied` | Source-only writes and explicit excluded surfaces remain enforced | `SPEC_designTests` |
| **Compartmentalized (C)** | `C2 Implementation Planning` | `satisfied` | Ordered RED/GREEN slices, reviews, validation, commit, and closure gates are synchronized | close gate |

### Cross-Artifact Semantic-Delta Matrix

| Source Obligation | Story / Guide | Method Prompt | Slash Command | Verification Design | Gate Status |
| --- | --- | --- | --- | --- | --- |
| `US-261118.221254-AC-Typical-01` | PRD intake and metadata are defined | `KEPT` into method design | `DETAILED` into import command | `DETAILED`: TP-001, TP-016, TP-037..038 / planned TC-001, TC-019, TC-040..041 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-04` | Historical packaging contract | `EXCLUDED` (approved supersession) | Installer/adapter surfaces deferred | N/A | `PASS` |
| `US-261118.221254-AC-Typical-05` | Living PRD root and conservation are defined | `DETAILED` into method and command contracts | `DETAILED` into analysis/evidence behavior | `DETAILED`: TP-017..019, TP-033..035 / TC-020..022, TC-036..038 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-06` | Selected-feature story handoff is defined | `DETAILED` into method and command contracts | `DETAILED` into precedence, blocker, and trace behavior | `DETAILED`: TP-020..022, TP-036, TP-039..040 / TC-023..025, TC-039, planned TC-042..043 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-07` | Wave advancement and delta evolution are defined | `DETAILED` into method and command contracts | `DETAILED` into atomic wave/delta behavior | `DETAILED`: TP-034, TP-041..042 / TC-037, planned TC-044..045 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-08` | Verification-only command behavior is defined once | `EXCLUDED` for this story’s own architecture, retained as command behavior | `DETAILED` into architecture-command support | `KEPT`: TP-005 / TC-008 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-09` + story completion | Full source delivery, mirror parity, and scope boundaries are explicit | `KEPT` | `DETAILED` into source inventory and path ownership | `DETAILED`: TP-043..047 / planned TC-046..050 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-10` | Method-layer ownership is explicit | `DETAILED` into method-source ownership | `DETAILED` into command-reference obligations | `KEPT`: TP-007 / TC-010 | `PASS` (GREEN) |
| `US-261118.221254-AC-Typical-11` | Executable local source-contract test is required | `DETAILED` into local test strategy | `DETAILED` to the fixed test path | `KEPT`: TP-008 / TC-011 | `PASS` (GREEN) |
| `US-261118.221254-AC-Edge-01..02` | Proportionality, option-tree elicitation, and solution quarantine are defined | `DETAILED` into method guidance | `DETAILED` into atomic branch contracts | `DETAILED`: TP-048..051 / planned TC-051..054 | `PASS` (GREEN) |
| `US-261118.221254-AC-Misuse-01..03` | Misuse and orientation behavior are defined | `DETAILED` into guards | `DETAILED` into zero-write failure contracts | `DETAILED`: TP-013, TP-023, TP-025..028, TP-052..053 / TC-016, TC-026, TC-028..031, planned TC-055..056 | `PASS` (GREEN) |
| `US-261118.221254-AC-Fault-02..03` | Workspace, readability, and completeness failures are defined | `DETAILED` into failure guidance | `DETAILED` into safe-stop contracts | `DETAILED`: TP-015, TP-029..032, TP-054..055 / TC-018, TC-032..035, planned TC-057..058 | `PASS` (GREEN) |

---

## Trajectory

| # | Date | Command / Gate | Verdict / Evidence / Commit | Plan Delta -> Next Command |
| --- | --- | --- | --- | --- |
| 1 | 2026-11-28 | `SPEC_openUserStory` + developer scope decision + `SPEC_makePlan` | Story is OPEN in `doingUS`; developer limited product/method changes to `slashCommands/` and `methodPrompts/`; no commit | Initialized requirement-first checklist, write guard, slices, and commit plan -> `SPEC_updateUserStory` |
| 2 | 2026-11-28 | `SPEC_updateUserStory` + `SPEC_reviewUserStory` | `review_verdict = REVISE`; finding IDs `REQ-REV-01` (lifecycle-artifact scope contradiction) and `REQ-REV-02` (verification evidence impossible without outside-scope tests); `Attempt 1 of 3`; no commit | Recorded both blocking findings and bounded requirement rework -> `SPEC_updateUserStory` |
| 3 | 2026-11-28 | `SPEC_updateUserStory` (rework) + `SPEC_updateMadePlan` | Requirement docs now distinguish lifecycle artifacts from product writes and defer executable UnitTesting/SysTesting; story/ledger contain 14 active plus 4 superseded ACs; no commit | Synchronized readiness, EPIC, checklists, and source-only verification plan -> `SPEC_reviewUserStory` |
| 4 | 2026-11-28 | `SPEC_reviewUserStory` + `SPEC_updateMadePlan` | `review_verdict = PASS`; severity `advisory`; `REQ-ADV-01` asks for exact source-check traces before closure; 18 unique AC IDs and complete evidence shape verified; no commit | Requirement tasks checked; orientation changed to `design-oriented`; next required gate is verification-only architecture -> `SPEC_takeArchDesign` |
| 5 | 2026-11-28 | `SPEC_whatsWrong` diagnosis + `SPEC_updateMadePlan` | `plan_drift = PF-01`; `AC-Typical-08` describes command capability, not an architecture change in this source-only story; no root architecture artifact or runtime boundary changes; no commit | `SPEC_takeArchDesign` and `SPEC_reviewArchDesign` marked `[x] Skipped`; source-level detail design selected -> `SPEC_takeDetailDesign` |
| 6 | 2026-11-28 | `SPEC_updateUserStory` + `SPEC_reviewUserStory` + `SPEC_updateMadePlan` | `review_verdict = PASS`; `AC-Typical-11` and `RULE-15` authorize one local executable contract test; story/ledger contain 15 active plus 4 superseded ACs; severity `advisory`; no commit | Requirement tasks rechecked; test strategy unblocked; source-level detail design remains the next gate -> `SPEC_takeDetailDesign` |
| 7 | 2026-11-28 | `SPEC_updateDetailDesign` + `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = PASS` after `DD-REV-01`/`DD-REV-02`; 15 TPs and 15 planned TCs carry `UnitTesting`/`realSysRtm`; no commit | Detail-design gates checked; orientation changed to `implementation-oriented`; execution remains `manualMode`; next is P0 skeleton design -> `SPEC_designTests` |
| 8 | 2026-11-28 | `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = PASS` after `DD-REV-03`; 31 active TPs and 5 superseded aggregate TPs; 36 unique TP/TC identities; no commit | Design artifacts rechecked; plan synchronized to atomic TP coverage; next is expanded P0 skeleton design -> `SPEC_designTests` |
| 9 | 2026-11-28 | `SPEC_designTests` + `TEST_reviewFuncTestsSkeleton` | Initial skeleton expanded to 31 active TCs plus 5 historical aggregate TCs; `review_verdict = REVISE`, findings `SKEL-REV-07..11`, `Attempt 1 of 3`; no commit | Routed incomplete source-delivery, import, wave/delta, handoff, and edge/fault oracles to `SPEC_updateDetailDesign` -> `SPEC_updateDetailDesign` |
| 10 | 2026-11-28 | `SPEC_updateDetailDesign` + `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = PASS` after `DD-REV-05`, severity `advisory`, advisories `DD-ADV-01..02`; verification design now has 45 active TPs and 10 excluded TPs across 15 active ACs; no commit | Marked detail gate satisfied; synchronized EPIC and semantic-delta evidence; skeleton reconciliation requires 19 new TCs and 5 retirements -> `SPEC_designTests` |
| 11 | 2026-11-28 | `SPEC_designTests` rework + `TEST_reviewFuncTestsSkeleton` + autonomous `TEST_tellMeNextImplTest`/`SPEC_implTests` | Skeleton reconciled to 45 active TCs and 10 historical TCs; skeleton review `PASS`; all 45 executable bodies produced meaningful RED with `passed=0 failed=45`; no commit | Recorded complete four-phase test bodies, companion test README, and P0-first RED evidence -> `SPEC_reviewImplTests` |
| 12 | 2026-11-28 | `SPEC_reviewImplTests` (pre-code mechanics) + `SPEC_implProductCodes` | All 45 bodies preserve US/AC/TP/TC trace, `SETUP/BEHAVIOR/VERIFY/CLEANUP`, `VERIFY_KEYPOINT_*`, and test README gates; source contracts implemented only under `slashCommands/` and `methodPrompts/`; no commit | Added PRD template, intake/analysis commands, selected-feature handoff, method semantics, flow, guides, and companion integration -> `SPEC_reviewProductCodes` |
| 13 | 2026-11-28 | `SPEC_reviewProductCodes` + `SPEC_reviewImplTests` (post-code) + validation suite | Product review `PASS`; `product_requirements_contract.sh` reports `passed=45 failed=0`; README mirror, documentation contract, slash-command completeness, and installer regression checks pass; no commit | All implementation gates are GREEN; route to scoped pre-close commit and closure -> `SPEC_commitStoryWorks` |
| 14 | 2026-11-28 | `SPEC_commitStoryWorks` (`pre_close`) + `SPEC_updateMadePlan` | Pre-close story commit `f40a7df` contains only verified story-scope source, tests, method, flow, guide, and lifecycle artifacts; unrelated working-tree changes excluded | Recorded commit evidence and selected closure -> `SPEC_closeUserStory` |
| 15 | 2026-11-28 | `SPEC_closeUserStory` | Story and tasks moved to `.catdd/spec/doneUS/`; story-specific links normalized; `README_UserStories.md` marked DONE with all active ACs satisfied; `commit_ref = f40a7df`; CI-equivalent verification GREEN | `close_commit_required = yes` -> `SPEC_commitStoryWorks` (`post_close`) |
| 16 | 2026-11-28 | `SPEC_updateProjectContext` | Recorded the CORE living-PRD lifecycle rule, REFERENCE routes, and focused test command; lifecycle inventory contained the story in `doneUS` and no active `doingUS` story; `AGENTS.md` surface inventory unchanged; context 123 lines | Project-context close gate satisfied; post-close commit remains required -> `SPEC_commitStoryWorks` (`post_close`) |
| 17 | 2026-11-28 | Final `SPEC_reviewImplTests` post-close trace audit | Test/source links normalized to `doneUS`; strengthened delivery assertions re-ran `passed=45 failed=0`; no active duplicate story remains in `doingUS/`; no unresolved review finding | Close-generated trace/test updates are ready for the post-close commit -> `SPEC_commitStoryWorks` (`post_close`) |
| 18 | 2026-11-28 | `SPEC_commitStoryWorks` (`post_close`) + `SPEC_updateMadePlan` | Post-close commit `close_commit_ref = 56c3d93` captured the `doneUS` move, story DONE/AC statuses, project context, and normalized trace links; branch remains `main` | Closure complete; dedicated-branch merge is auto-skipped; learning checkpoint is non-blocking -> no lifecycle command |

---

## Task Checklist

### Phase 1: Intake, Opening, and Intent

- [x] **SPEC_openUserStory** — Story is active in `.catdd/spec/doingUS/` on branch `main`; Trajectory row 1.
- [x] **SPEC_clearStoryIntent** — Developer explicitly narrowed product/method writes to `slashCommands/` and `methodPrompts/`; all other product surfaces are excluded; Trajectory rows 1 and 5.
- [x] **SPEC_makePlan** — Created this task artifact, classified the work as `requirement-oriented`, and locked `manualMode`; Trajectory row 1.

### Phase 2: Requirements and Design Gates

- [x] **SPEC_updateUserStory** — Scope reconciliation and `REQ-REV-01` / `REQ-REV-02` rework completed; accepted by Trajectory row 4.
- [x] **REQ-REV-01** — Lifecycle-artifact exception is explicit across scope, rule, examples, AC, and ledger; requirement review passed; Trajectory rows 2-4.
- [x] **REQ-REV-02** — Source-only delivery was made explicit; `AC-Typical-11` later restores a local executable `UnitTesting` contract while `SysTesting` remains deferred. Rechecked by Trajectory row 6.
- [x] **SPEC_reviewUserStory** — Re-review returned `PASS` with advisory `REQ-ADV-01`, recorded in Trajectory row 4.
- [x] **SPEC_updateMadePlan** — Recorded the prior `REVISE`, bounded rework evidence, refreshed EPIC sufficiency, and routed to re-review in Trajectory rows 2-3.
- [x] **SPEC_updateMadePlan** — Recorded requirement `PASS`, checked requirement tasks, and changed orientation to `design-oriented` in Trajectory row 4.
- [x] **SPEC_updateMadePlan** — Corrected plan drift in Trajectory row 5 after architecture applicability was challenged.
- [x] **REQ-ADV-01** — Exact read-only source checks now cover all 45 active TCs and report 45/45 GREEN; Trajectory row 13.
- [x] **SPEC_takeArchDesign** / **SPEC_updateArchDesign** — `Skipped`: this story changes only source contracts and does not change product modules, runtime placement, dependencies, deployment, or an architecture boundary. `AC-Typical-08` remains a command-behavior requirement; Trajectory row 5.
- [x] **SPEC_reviewArchDesign** — `Skipped`: no architecture artifact or verification-topology change exists for this story to review; Trajectory row 5.
- [x] **SPEC_takeDetailDesign** — Created [Product Requirements Detail Design](../../../slashCommands/tests/README_ProductRequirementsDetailDesign.md) and [Verification Design](../../../slashCommands/tests/README_DetailVerifyDesign.md) within the allowed tree; Trajectory row 7.
- [x] **SPEC_updateDetailDesign** — Addressed `DD-REV-01..05` across the design and skeleton-review rework cycles; latest evidence in Trajectory row 10.
- [x] **SKEL-REV-07..11** — The P0 test review findings are addressed by atomic TPs, explicit supersession, Template ownership correction, and planned skeleton reconciliation; evidenced by Trajectory rows 9-10.
- [x] **SPEC_reviewDetailDesign** — Latest re-review returned `PASS` after `DD-REV-05` with 45 active TPs, 10 explicit supersessions, and no unknown or violated source transformation; Trajectory row 10.
- [x] **SPEC_updateMadePlan** — Recorded detail-design `PASS`, expanded EPIC consistency evidence, and selected 45-TP skeleton reconciliation in Trajectory rows 7-10.
- [x] **DD-ADV-01** — TC-047 enumerates the template sections and TC-048 checks the documented `## Usage Example` source heading; GREEN in Trajectory row 13.
- [x] **DD-ADV-02** — Template/delivery test declarations cite story Scope, Completion Conditions, detail design, and the task plan; GREEN in Trajectory row 13.

### Phase 3: Ordered Implementation Slices

These slices are ordered by dependency. Every write target below is inside the
developer-approved source trees.

- [x] **SPEC_designTests** — Reconciled the skeleton to all 45 active TPs/TCs and 10 historical TCs; Trajectory row 11.
- [x] **TEST_reviewFuncTestsSkeleton** — `PASS` after all skeleton-contract findings were resolved; Trajectory row 11.
- [x] **SPEC_implTests** — Implemented all 45 active four-phase TC bodies and captured `passed=0 failed=45` meaningful RED; Trajectory row 11.
- [x] **IMPL-REV-01** — Tightened TC-001’s semantic assertions and re-reviewed; Trajectory row 12.
- [x] **SPEC_reviewImplTests** (pre-code) — 45 test bodies align with their skeleton trace and companion README gates; Trajectory row 12.
- [x] **SPEC_implProductCodes** — Implemented Slices A through E within only `slashCommands/` and `methodPrompts/`; Trajectory row 12.
- [x] **SPEC_reviewProductCodes** — Product review `PASS`; source behavior maps to reviewed requirement and verification design; Trajectory row 13.
- [x] **SPEC_reviewImplTests** (post-code) — All source-contract TCs are GREEN and unchanged in meaning; Trajectory row 13.

#### P0 TC Execution Groups

- [x] **Typical / import contract**: `TP-001`, `TP-016`, `TP-037..038` -> `TC-001`, `TC-019`, `TC-040..041`; GREEN.; Trajectory row 13
- [x] **Typical / configured living PRD**: `TP-017..019`, `TP-033..035` -> `TC-020..022`, `TC-036..038`; GREEN.; Trajectory row 13
- [x] **Typical / selected-feature handoff**: `TP-020..022`, `TP-036`, `TP-039..040` -> `TC-023..025`, `TC-039`, `TC-042..043`; GREEN.; Trajectory row 13
- [x] **Typical / wave and delta evolution**: `TP-034`, `TP-041..042` -> `TC-037`, `TC-044..045`; GREEN.; Trajectory row 13
- [x] **Typical / architecture, ownership, and source delivery**: `TP-005`, `TP-007..008`, `TP-043..047` -> `TC-008`, `TC-010..011`, `TC-046..050`; GREEN.; Trajectory row 13
- [x] **Edge / proportionality and quarantine**: `TP-048..051` -> `TC-051..054`; GREEN.; Trajectory row 13
- [x] **Misuse / caller and orientation guards**: `TP-013`, `TP-023`, `TP-025..028`, `TP-052..053` -> `TC-016`, `TC-026`, `TC-028..031`, `TC-055..056`; GREEN.; Trajectory row 13
- [x] **Fault / workspace, readability, and completeness**: `TP-015`, `TP-029..032`, `TP-054..055` -> `TC-018`, `TC-032..035`, `TC-057..058`; GREEN.; Trajectory row 13

- [x] **[P] Slice A: Method contract in `methodPrompts/`**; Trajectory rows 12-13
  - Add the living PRD as the macro `youWantR` model and distinguish project-root
    PRD state from temporal `<metaspec_root>` state.
  - Define `PRD-CAP-*`, `PRD-CL-*`, fit criteria, waves, open issues, and solution
    quarantine ownership.
  - Define the handoff `PRD feature -> SPEC_analyzeFeature -> todoUS story`.
  - Preserve `StoryIdAlias`, `CreatedAt`, CaTDD-AC trace, and the rule that PRD
    operations never create `todoUS` stories directly.
  - Name every required method source and its cross-reference responsibility so
    `TP-007` and `TP-043` are directly inspectable.
  - Update only affected method files and method-layer guides under
    `methodPrompts/`; no root `README_UbiLang.md` edit.

- [x] **[P] Slice B: Canonical template in `slashCommands/templates/`**; Trajectory rows 12-13
  - Add `README_ProductRequirementsTemplate.md`.
  - Include `## Usage Example` and these exact required sections: PAM goals,
    BUC/PUC boundary, glossary/data dictionary plus CRUD and Non-Event checks,
    clause/fit-criterion ledger, cross-story workflow invariants, hidden NFR
    sweep, wave DAG/Waiting Room, open issues, and candidate-solution
    quarantine/brownfield touchpoints.
  - Keep source clause disposition conservation at 100%.

- [x] **Slice C: PRD intake and analysis commands**; Trajectory rows 12-13
  - Add `slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md`.
  - Add `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`
    covering `decompose`, `next_wave`, and `reconcile_delta`.
  - Record maturity, source kind, literal source inventory, accepted source
    kinds/modes, output path, selected mode, and next command for intake.
  - For `next_wave`, require current brownfield context and wave-state updates;
    for `reconcile_delta`, require all four delta classifications plus
    `StoryIdAlias` / `CreatedAt` preservation.
  - Enforce workspace resolution, in-repository PRD-root precedence, identity
    preservation, root readability, below-100-percent conservation blocking,
    `manualMode` orientation guard, and zero-write failure paths.

- [x] **Slice D: Feature handoff**; Trajectory rows 12-13
  - Update `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md`.
  - Preserve `pending_feature`; add `prd_feature_id`; make the PRD ID take
    precedence when both exist; trace the generated story to relevant
    `PRD-CAP-*`, `PRD-CL-*`, and fit-criterion identities.
  - Preserve blocking questions and exclude unrelated PRD content from the
    materialized story.

- [x] **Slice E: Slash-command flow and companion contracts**; Trajectory rows 12-13
  - Update `slashCommands/flows/Px-SpecFlow.md` and `_ZH.md` with heading parity.
  - Update only affected files under
    `slashCommands/commands/Px-SpecFlow/README.md`,
    `slashCommands/SPEC_slashCommandTemplate.md`,
    `slashCommands/commands/Px-SpecFlow/SPEC_updateUserStory.md`,
    `SPEC_reviewUserStory.md`, `SPEC_takeArchDesign.md`,
    `SPEC_takeDetailDesign.md`, `SPEC_commitPreStoryWorks.md`,
    `SPEC_whatsNextTask.md`, and `SPEC_showMeStatus.md` when the PRD root is
    present.
  - Update slash-command guides and internal templates under `slashCommands/`
    only; do not edit project-root README surfaces.
  - Verify changed EN/ZH headings remain aligned and no prohibited inline table
    `<br>` markup is introduced.

- [x] **Slice F: Source-contract verification for the narrowed scope**; Trajectory rows 12-13
  - Verify P0 Typical, Edge, Misuse, and Fault source obligations for all 15
    active ACs.
  - Implement and execute
    `slashCommands/tests/product_requirements_contract.sh` through RED and GREEN
    for all 45 active TPs/TCs, including the five superseded-TC retirements.
  - Keep the test dependency-free and do not execute product runtime behavior.
- [ ] **Deferred verification follow-up**
  - Record executable SysTesting and product-runtime behavior as a separate
    future story if the developer later authorizes that scope.

### Phase 4: Commit, Closure, and Merge

- [x] **SPEC_commitStoryWorks** (`pre_close`) — Commit `f40a7df` contains only verified story-scope changes; Trajectory row 14.
- [x] **SPEC_closeUserStory** — Story/tasks moved to `doneUS`, links and project ledger synchronized, all close gates passed; Trajectory row 15.
- [x] **SPEC_updateProjectContext** — Added the stable PRD lifecycle convention, canonical retrieval route, and focused validation command; 123-line budget; Trajectory row 16.
- [x] **SPEC_commitStoryWorks** (`post_close`) — Close-generated lifecycle/meta changes committed as `56c3d93`; Trajectory row 18.
- [x] **SPEC_mergeWorks** — `Auto-skipped` while work stays on `main`; Trajectory rows 1-18.

---

## Commit Plan

- **Pre-Story Commit (`pre_story_commit`):** `no`; intake/analysis predates this manual story span.
- **Single Story Squash (`single_story_commit`):** `no`; retain verified implementation boundaries in manual mode.
- **Story-Span Closing Command:** `SPEC_commitStoryWorks` (`pre_close`, then `post_close` if closure changes lifecycle artifacts).

| Step Boundary | Policy (`commit_step`) | Gate Condition | Recorded `commit_ref` / Status |
| --- | --- | --- | --- |
| `SPEC_designTests` | `optional` | Skeleton review passed; no intermediate commit selected in this autonomous span | `skipped` |
| `SPEC_implTests` | `optional` | Valid RED evidence captured; no intermediate commit selected | `skipped` |
| `SPEC_implProductCodes` | `optional` | GREEN verified; no intermediate commit selected | `skipped` |
| `SPEC_commitStoryWorks` (`pre_close`) | `yes` | All review and validation gates GREEN; only explicit story-scope files staged | `f40a7df` |
| `SPEC_commitStoryWorks` (`post_close`) | `yes` | Close generated `doingUS -> doneUS` and ledger/status changes | `56c3d93` |
| `SPEC_refactTests` | `no` | No refactor checkpoint is scheduled in the current `manualMode` plan | `deferred` |

No commit boundary is planned for requirement review, architecture review,
detail-design review, or planning because those gates do not themselves produce
the implementation slices being committed.

---

## Candidate Next Steps

| Candidate | Decision | Rationale |
| --- | --- | --- |
| `SPEC_mergeWorks` | Auto-skipped | Story span stayed on `main`; no dedicated branch exists |
| `SPEC_commitStoryWorks` (`post_close`) | Completed | Close-generated lifecycle and ledger changes are committed as `56c3d93` |
| `SPEC_closeUserStory` | Completed | Story closed under Trajectory row 15 |
| `SPEC_commitStoryWorks` (`pre_close`) | Completed | Verified story-scope commit `f40a7df` |
| `SPEC_designTests` | Completed | 45 active TCs and 10 historical TCs are reconciled and reviewed |
| `SPEC_updateMadePlan` | Completed | RED/GREEN implementation and review evidence is synchronized through Trajectory row 13 |
| `SPEC_takeDetailDesign` / `SPEC_updateDetailDesign` | Completed | Source-level detail design passed review |
| `SPEC_takeArchDesign` | Skipped | No product architecture boundary or runtime change; only source contracts change |
| `SPEC_updateUserStory` | Not selected | Requirement and implementation traces are consistent |
| `SPEC_implTests` | Completed | All 45 active test cases are implemented |
| `SPEC_implProductCodes` | Completed | All source contracts pass the focused suite |

## Rejected Next Steps

| Candidate | Reason rejected now |
| --- | --- |
| `SPEC_updateMadePlan` | The current plan is synchronized through Trajectory row 13 |
| `SPEC_takeArchDesign` | Not applicable to a source-only contract change; selecting it created `PF-01` plan drift |
| `SPEC_implTests` | Completed; no additional test bodies remain |
| `SPEC_implProductCodes` | Completed; no implementation work remains |
| `SPEC_commitStoryWorks` (`pre_close`) | Completed as `f40a7df` |

## Selected Next Command

### No lifecycle command

The story is closed and committed. The only remaining action is the
non-blocking learning checkpoint.

Suggested inputs:

```text
/HARNESS_evolveHarness
evolution_mode: auto
```

## Blockers and Open Questions

- No blocking design question remains.
- Unrelated existing working-tree changes remain untouched.
- Ten superseded TP/TC identities remain intentionally inactive lineage.
- SysTesting and product-runtime behavior remain deferred.
- The story is fully closed; no lifecycle blocker remains.

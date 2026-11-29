# TASKs: Normalize Living PRD Language to Feature and Expectation

Paired with [20261129-normalize-prd-feature-expectation-language-UserStory](20261129-normalize-prd-feature-expectation-language-UserStory.md).

---

## Active Story

- **ID:** `US-catddMaintainer-normalizePrdFeatureExpectationLanguage`
- **StoryIdAlias:** `US-261129.212225`
- **CreatedAt:** `2026-11-29T21:22:25+08:00`
- **State:** `doing / OPEN`
- **Priority:** P0 Functional / Typical
- **Branch:** `main`
- **Execution Mode:** `autonomousMode (active)` by explicit developer request after design lock
- **Source:** `.catdd/spec/analyzedNews/20261129-replace-prd-cap-cl-with-feat-exp-5w1h-Issue.md`
- **Project Story Ledger:** `README_UserStories.md`

The registered story identity and all category-qualified AC identities are
preserved. Authoritative TP definitions will live in the later verification
design; this plan tracks execution and evidence only.

---

## Current Readiness

| Prerequisite | Status | Evidence or gap |
| --- | --- | --- |
| Lifecycle state | Satisfied | Story moved to `.catdd/spec/doingUS/`; no other active story; continuing on `main`. |
| Intent alignment | Satisfied | Developer confirmed FEAT/EXP semantics, resolved-obligation coverage, 5W1H use, unsolved-question handling, and one selected FEAT per story. |
| Requirement surfaces | Reviewed `PASS` (advisory) | 7/7 AC and ledger parity verified; `REQ-ADV-01..02` recorded without blocking requirement revision. |
| Architecture design | Skipped / `N/A` | Source-only method/command terminology and contract change; no runtime, deployment, module, or state-boundary change. |
| Detail design | Reviewed `PASS` (advisory) | `DD-REV-01..04` verified resolved; 7 ACs, 30 atomic TPs, and 30 planned TCs; `DD-ADV-01..02` accepted as non-blocking advisories. |
| Test skeletons | Reviewed `PASS` | 30 unique TPs map one-to-one to 30 reviewed TC skeletons across Typical, Edge, Misuse, and Fault; no executable bodies at review time. |
| Test and product implementation | GREEN verified / reviews PASS | Product and post-code test reviews are `PASS`; all 94 TCs are GREEN. |

---

## Work Orientation

- **Current Orientation:** `implementation-oriented`
- **Autonomous Boundary Status:** implementation-oriented gate is satisfied;
  `autonomousMode` is active by explicit developer request.
- **Summary:** Requirements and detailed design are PASS, and all 30 P0
  skeletons passed review. Proceed with RED test implementation, product/source
  implementation, both reviews, and closure checks autonomously.

---

## EPIC Specification Sufficiency

| EPIC Category | Dimension | Disposition | Evidence / Affected IDs | Owner / Next Action |
| --- | --- | --- | --- | --- |
| **Expressive (E)** | `E1 Unambiguous` | `satisfied` | Requirement review `PASS`; FEAT/EXP definitions and all 7 AC outcomes use explicit `MUST`/`MUST NOT` | `SPEC_updateDetailDesign` |
| **Expressive (E)** | `E2 Singular` | `satisfied` | One atomic FEAT/EXP producer-consumer contract; review confirmed singular scope | `SPEC_updateDetailDesign` |
| **Expressive (E)** | `E3 Verifiable` | `satisfied` | 30 four-phase TCs and 64 retained TCs are GREEN after product implementation | `SPEC_reviewImplTests` |
| **Precise (P)** | `P1 Dependency Control` | `satisfied` | Review accepted cross-layer dependencies, conservation, migration deferral, and `PAM` risk | `SPEC_updateDetailDesign` |
| **Precise (P)** | `P2 Complete` | `satisfied` | P0 categories and 30 source-contract TCs are implemented and reviewed | `SPEC_implProductCodes` |
| **Interpretable (I)** | `I1 Conforming` | `satisfied` | Every active TP has one owning AC, one primary unit, and one implemented/reviewed TC | `SPEC_implProductCodes` |
| **Interpretable (I)** | `I2 Consistent` | `satisfied` | FEAT/EXP, source ledger, legacy aliases, TP ownership, and verification design are internally consistent; external CAP/CL consumers remain an accepted `DD-ADV-02` deferral | `SPEC_reviewImplTests` |
| **Interpretable (I)** | `I3 Comprehensible` | `satisfied` | Data schemas, migration rules, failure behavior, and the 30-TP discovery ledger are explicit | `SPEC_reviewImplTests` |
| **Compartmentalized (C)** | `C1 Scope Discipline` | `satisfied` | Requirement review accepted the `slashCommands/**` and `methodPrompts/**` boundary | `SPEC_reviewDetailDesign` |
| **Compartmentalized (C)** | `C2 Implementation Planning` | `satisfied` | All reviewed AC/TP/TC slices are implemented and GREEN; post-code review and step commit remain | `SPEC_reviewImplTests` |

### Cross-Artifact Semantic-Delta Matrix (`EPIC I2.3 / Transformation Preservation`)

| Source Obligation | Story / Guide | ArchDesign / UbiLang | DetailDesign / VerifyDesign (`TP`) | Test Design Skeleton (`US/AC/TC`) | ImplTest Body | Gate Status |
| --- | --- | --- | --- | --- | --- | --- |
| `US-261129.212225-AC-Typical-01` | `KEPT`: canonical FEAT/EXP hierarchy, review PASS | `N/A`: source-only contract | `DETAILED`: TP-086..090 | `KEPT`: TC-089..093 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Typical-02` | `KEPT`: conserved FEAT/EXP PRD output, review PASS | `N/A`: source-only contract | `DETAILED`: TP-091..094 | `KEPT`: TC-094..097 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Typical-03` | `KEPT`: FEAT-to-story handoff, review PASS | `N/A`: source-only contract | `DETAILED`: TP-095..099 | `KEPT`: TC-098..102 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Typical-04` | `KEPT`: synchronized contract surfaces, review PASS | `N/A`: source-only contract | `DETAILED`: TP-100..102 | `KEPT`: TC-103..105 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Edge-01` | `KEPT`: resolved obligation classification, review PASS | `N/A`: source-only contract | `DETAILED`: TP-103..107 | `KEPT`: TC-106..110 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Misuse-01` | `KEPT`: reject synonym drift and overloading, review PASS | `N/A`: source-only contract | `DETAILED`: TP-108..111 | `KEPT`: TC-111..114 implemented | `GREEN` | `PASS` |
| `US-261129.212225-AC-Fault-01` | `KEPT`: block contract/conservation failure, review PASS | `N/A`: source-only contract | `DETAILED`: TP-112..115 | `KEPT`: TC-115..118 implemented | `GREEN` | `PASS` |

---

## Trajectory

| # | Date | Command / Gate | Verdict / Evidence / Commit | Plan Delta -> Next Command |
| --- | --- | --- | --- | --- |
| 1 | 2026-11-29 | `SPEC_openUserStory` + `SPEC_makePlan` | Story opened on `main`; pre-story baseline `9f69450`; initial orientation `requirement-oriented` | Initialized task checklist and commit plan -> `SPEC_reviewUserStory` |
| 2 | 2026-11-29 | `SPEC_reviewUserStory` + `SPEC_updateMadePlan` | `review_verdict = PASS`; severity `advisory`; 7/7 AC and ledger parity; `REQ-ADV-01..02`; requirement update skipped; architecture `N/A`; merge auto-skipped on `main`; no commit | Checked requirement gate; expanded existing detail-design surfaces -> `SPEC_updateDetailDesign` |
| 3 | 2026-11-29 | `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = REVISE`; severity `blocking`; `DD-REV-01` aggregate TPs/category routing, `DD-REV-02` contradictory TP primary units, `DD-REV-03` incomplete source-conservation schema, `DD-REV-04` missing legacy-alias storage contract; `Attempt 1 of 3`; no commit | Test design blocked; bounded detail-design rework expanded -> `SPEC_updateDetailDesign` |
| 4 | 2026-11-29 | `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = PASS`; severity `advisory`; `DD-REV-01..04` resolved; 7 ACs / 30 atomic TPs / 30 planned TCs; `DD-ADV-01..02` accepted; design changed without commit | Detail gate locked; orientation changed to `implementation-oriented`; `manualMode` retained; expanded P0 AC/TC design slices -> `SPEC_designTests` |
| 5 | 2026-11-29 | `SPEC_designTests` + `TEST_reviewFuncTestsSkeleton` + `SPEC_updateMadePlan` | `review_verdict = PASS`; 30/30 unique TC skeletons, 30/30 unique TP links, complete trace/status/oracle metadata, four P0 categories, no executable bodies; no commit | Skeleton gate passed; autonomousMode activated by developer request; next is RED test implementation -> `SPEC_implTests` |
| 6 | 2026-11-29 | `SPEC_implTests` + pre-code `SPEC_reviewImplTests` + `SPEC_updateMadePlan` | `review_verdict = PASS`; 30 four-phase bodies; RED=28, pre-existing GREEN=2; retained GREEN=64; no test drift; full result `passed=66 failed=28`; no commit | Test slice locked for product-source implementation -> `SPEC_implProductCodes` |
| 7 | 2026-11-29 | `SPEC_implProductCodes` + `SPEC_reviewProductCodes` + `SPEC_updateMadePlan` | `review_verdict = PASS`; severity `advisory`; FEAT/EXP method/template/commands/flows/guides synchronized; full suite `passed=94 failed=0`; no blocking product finding | Product implementation locked; post-code test review required before product step commit -> `SPEC_reviewImplTests` |
| 8 | 2026-11-29 | Post-code `SPEC_reviewImplTests` + `SPEC_updateMadePlan` | `review_verdict = PASS`; severity `advisory`; 30/30 FEAT/EXP TCs GREEN and aligned; retained 64 GREEN; companion README current; no broken or unresolved tests; no commit | Product-code step commit is ready -> `SPEC_commitStepWorks` |
| 9 | 2026-11-29 | `SPEC_commitStepWorks` × 3 | Step commits recorded: `SPEC_designTests` = `26a0bb2`, `SPEC_implTests` = `f3c8a3a`, `SPEC_implProductCodes` = `17f5957`; no verification drift | All planned step boundaries committed -> `SPEC_commitStoryWorks` (`pre_close`) |

---

## Task Checklist

### Phase 1: Intake, Opening, and Intent

- [x] **SPEC_openUserStory** — Moved the story and synchronized the project ledger.
- [x] **SPEC_clearStoryIntent** — Skipped: developer dialogue already fixed the FEAT/EXP semantics, scope, non-goals, and acceptance intent.
- [x] **SPEC_makePlan** — Created this paired task artifact, classified the orientation, selected the next gate, and recorded the commit plan.

### Phase 2: Requirements and Design Gates

- [x] **SPEC_updateUserStory** — Skipped: no new requirement semantics beyond the accepted story; user-guide CAP/CL text is an implementation surface under AC-Typical-04, not a new requirement.
- [x] **SPEC_reviewUserStory** — `PASS` with advisory `REQ-ADV-01..02`; 7/7 AC and ledger parity verified; Trajectory row 2.
- [x] **SPEC_updateMadePlan** — Recorded the PASS verdict, accepted scope, advisories, architecture `N/A`, and design surfaces; Trajectory row 2.
- [x] **SPEC_takeArchDesign** / **SPEC_updateArchDesign** — Skipped: source-only command/method terminology change; no runtime, deployment, module, or state boundary changes.
- [x] **SPEC_reviewArchDesign** — `N/A`: architecture design is not required when no architecture boundary changes; skip rationale recorded in Trajectory row 2.
- [x] **SPEC_updateDetailDesign** — Rework attempt 1 resolved `DD-REV-01..04`; evidence is in Trajectory row 4.
  - [x] **DD-REV-01** — Replaced aggregate TPs with 30 atomic TPs and corrected category routing.
  - [x] **DD-REV-02** — Assigned one consistent primary unit to every active TP.
  - [x] **DD-REV-03** — Added the complete `PRD-TAIL-*` source-obligation schema and conservation rules.
  - [x] **DD-REV-04** — Added revisioned legacy-alias storage and reconciliation rules.
- [x] **SPEC_reviewDetailDesign** — Re-review `PASS` with advisory `DD-ADV-01..02`; all prior blocking findings resolved; Trajectory row 4.
- [x] **SPEC_updateMadePlan** — Locked detail design, transitioned orientation, expanded P0 AC/TC slices, and retained `manualMode`; Trajectory row 4.

### Phase 3: Test-First Implementation and Review Slices

- [x] **SPEC_designTests** — Designed all P0 skeletons with exact TP/TC ownership; `TEST_reviewFuncTestsSkeleton = PASS`.
  - [x] **Slice T01** — `AC-Typical-01`, `TP-086..090`, `TC-089..093`.
  - [x] **Slice T02** — `AC-Typical-02`, `TP-091..094`, `TC-094..097`.
  - [x] **Slice T03** — `AC-Typical-03`, `TP-095..099`, `TC-098..102`.
  - [x] **Slice T04** `[P]` — `AC-Typical-04`, `TP-100..102`, `TC-103..105`.
  - [x] **Slice E01** — `AC-Edge-01`, `TP-103..107`, `TC-106..110`.
  - [x] **Slice M01** — `AC-Misuse-01`, `TP-108..111`, `TC-111..114`.
  - [x] **Slice F01** — `AC-Fault-01`, `TP-112..115`, `TC-115..118`.
- [x] **SPEC_updateMadePlan** — Recorded skeleton PASS, enabled autonomousMode, and locked deterministic step commits; Trajectory row 5.
- [x] **SPEC_implTests** — Implemented all `TC-089..118` in four phases; semantic RED verified.
- [x] **SPEC_reviewImplTests** (pre-code) — `PASS` advisory; 30 aligned bodies, RED=28, pre-existing GREEN=2, companion README synchronized; Trajectory row 6.
- [x] **SPEC_implProductCodes** — Implemented the FEAT/EXP method, commands, template, flows, and contract assertions; all target tests are GREEN.
- [ ] **SPEC_refactTests** — Optional GREEN no-behavior-change test cleanup.
- [x] **SPEC_reviewProductCodes** — `PASS` advisory; correctness, traceability, minimality, and quality risk reviewed; Trajectory row 7.
- [x] **SPEC_reviewImplTests** (post-code) — `PASS` advisory; 30/30 FEAT/EXP TCs GREEN, retained 64 GREEN, no test drift; Trajectory row 8.

### Phase 4: Commit, Closure, and Merge

- [ ] **SPEC_commitStoryWorks** (`pre_close`) — Commit the verified story span.
- [ ] **SPEC_closeUserStory** — Verify no plan drift, move story/tasks to `doneUS`, and synchronize the ledger.
- [ ] **SPEC_commitStoryWorks** (`post_close`) — Commit close-generated lifecycle/meta changes when required.
- [x] **SPEC_mergeWorks** — Auto-skipped: continuing on `main`.

---

## Commit Plan

- **Pre-Story Commit (`pre_story_commit`):** `yes` (`9f69450`)
- **Single Story Squash (`single_story_commit`):** `yes`
- **Story-Span Closing Command:** `SPEC_commitStoryWorks` (`pre_close`, then
  `post_close` if close changes files)

`autonomousMode` took every planned deterministic step boundary. The final
story-span commit follows the two completed review gates.

| Step Boundary | Policy (`commit_step`) | Gate Condition | Recorded `commit_ref` / Status |
| --- | --- | --- | --- |
| `SPEC_designTests` | `yes` | `TEST_reviewFuncTestsSkeleton = PASS` | `26a0bb2` |
| `SPEC_implTests` | `yes` | Pre-code `SPEC_reviewImplTests = PASS` with valid RED evidence | `f3c8a3a` |
| `SPEC_implProductCodes` | `yes` | Product-code review `PASS` and post-code `SPEC_reviewImplTests = PASS` with GREEN evidence | `17f5957` |
| `SPEC_refactTests` | `optional` | Post-refactor `SPEC_reviewImplTests = PASS` with GREEN evidence | skipped unless test cleanup is needed |

---

## Candidate Next Steps

| Candidate | Decision | Rationale |
| --- | --- | --- |
| `SPEC_commitStoryWorks` (`pre_close`) | Selected | All planned step commits, reviews, and GREEN evidence are complete. |
| `SPEC_closeUserStory` | Rejected for now | The verified story span must be committed first. |
| `SPEC_refactTests` | Rejected | No test cleanup need remains. |
| `SPEC_implProductCodes` | Completed | Product/source implementation passed review and was committed. |
| `SPEC_designTests` | Completed | Skeleton design and review passed and was committed. |
| `SPEC_reviewUserStory` | Rejected | It would add a redundant requirements gate after design approval. |

## Rejected Next Steps

| Candidate | Reason rejected now |
| --- | --- |
| `SPEC_implTests` | Completed and committed; repeating it would overwrite reviewed bodies without a test-review finding. |
| `SPEC_designTests` | Repeating skeleton design without a review finding adds no evidence. |
| `SPEC_reviewUserStory` | Detail design and skeleton readiness already passed. |
| `SPEC_closeUserStory` | The story span is not yet committed. |

## Selected Next Command

### `/SPEC_commitStoryWorks`

Commit the complete verified story span from opened requirements through GREEN
product implementation, including design and lifecycle artifacts, then run
`SPEC_closeUserStory`.

## Blockers and Open Questions

No blocker prevents `/SPEC_commitStoryWorks`. `DD-ADV-01` requires
story-qualified review IDs in downstream evidence; `DD-ADV-02` keeps project
context and installed CAP/CL mirrors outside this implementation. `PROD-ADV-01`
preserves the same external deferral, and `PROD-ADV-02` defers `PAM` cleanup.

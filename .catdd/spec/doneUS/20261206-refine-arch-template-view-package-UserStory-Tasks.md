# TASKs: Refine Architecture Template and Commands with View-Set Selection, View Packets, and Documentation Roadmaps

Paired with [20261206-refine-arch-template-view-package-UserStory](20261206-refine-arch-template-view-package-UserStory.md).

---

## Active Story

- **ID:** `US-catddMaintainer-refineArchTemplateViewPackage`
- **StoryIdAlias:** `US-261206.214402`
- **CreatedAt:** `2026-12-06T21:44:02+08:00`
- **State:** `done / CLOSED` (post-close commit & branch merge pending)
- **Priority:** P1 (`P0 Functional` / `Typical`)
- **Branch:** `feat/refine-arch-template-view-package`
- **Execution Mode:** `manualMode`
- **Source:** `.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md`
- **Project Story Ledger:** `README_UserStories.md`

Registered identity (`US-catddMaintainer-refineArchTemplateViewPackage` / `US-261206.214402` / `2026-12-06T21:44:02+08:00`) and all 9 category-qualified CaTDD-AC IDs are preserved from the story registry. Every CaTDD-AC has `From / Given / When / Then / Counter` with source-backed `EX-*`/`CEX-*` and `RULE-*` evidence (zero unresolved `AskWhy` blockers). Authoritative TP definitions and ownership live in `slashCommands/tests/README_ArchTemplateViewPackageDetailVerifyDesign.md`; this task artifact tracks execution, gates, and commit boundaries only.

---

## Current Readiness

| Prerequisite | Status | Evidence or gap |
| --- | --- | --- |
| Lifecycle state | Closed (`doneUS`) | Story and paired tasks moved from `.catdd/spec/doingUS/` to `.catdd/spec/doneUS/` on branch `feat/refine-arch-template-view-package` (`commit_ref = 2ca2d5f`); `README_UserStories.md` synced to `DONE` (`9/9` ACs `done`); `.catdd/spec/doingUS/` and `.catdd/spec/suspendUS/` are empty; awaiting `post_close` commit and branch merge. |
| Intent alignment | Satisfied (Skipped) | All 5 scope and design decisions (`Candidate A`, `1a` + 5 view sets with pros/cons/applicable scope, `2a` inline default + complexity split rule, `3b` two-tier roadmap across `README_Template.md` + `README_ArchDesignTemplate.md`, `4a` unified correspondence + optional pairwise, `methodPrompts/` and sibling `20261206` issues out of scope) were confirmed interactively with the developer in `BRAINSTORM` mode (`analyzedNews` `## Chat History`). |
| Requirement surfaces | Reviewed `PASS` (advisory) | `SPEC_reviewUserStory` passed on 2026-12-08 with 9/9 AC and `README_UserStories.md` parity, complete `From / Given / When / Then / Counter` evidence, normative vocabulary, and `EPIC E3.4` completion conditions; advisories `REQ-ADV-01..04` handed off to detail design. |
| Architecture design | Skipped / `N/A` | Confirmed source-only portable template and slash-command contract refinement (no runtime, deployment, state, or module architecture boundary change); skip logged in `## Trajectory` Row 3. |
| Detail design | Reviewed `PASS` (advisory) | Rework Attempt 1 resolved `DD-REV-01` (Option A visible `When / Where / Why` in both templates + `TP-26..27`), `DD-REV-02` (narrowed `TP-24` to isolated mutated-fixture failure + split live 5-script regression into `TP-28`), and `DD-ADV-01`; `SPEC_reviewDetailDesign` re-review returned `PASS` on 2026-12-08 (`9/9` ACs, `28` atomic draft P0 TPs `TP-01..TP-28`, `0 QUESTION`, `test_documentation_contract.sh` PASS); advisory `DD-ADV-02` recorded for pre-existing regression TCs (`TC-17`, `TC-24`, `TC-25`, `TC-28`). |
| Test skeletons | Reviewed `PASS` (advisory) | `SPEC_designTests` materialized 28 P0 comment-only skeletons (`US-261206.214402-TC-01..TC-28`) in `slashCommands/tests/arch_template_view_package_contract.sh` + companion `arch_template_view_package_contract_readme.md` and reconciled `discovery_ledger` (`DESIGNED 28 / GAP 0`); `TEST_reviewFuncTestsSkeleton` returned `PASS` (`cardinality_gate = PASS`, `discovery_status = PASS`, `ready_for_implementation = yes`; advisories `SKEL-ADV-01..03` handed off to `SPEC_implTests`). |
| Test & product implementation | GREEN & Reviewed `PASS` (post-code) | `SPEC_implProductCodes` delivered all 6 Candidate A files (`1` of `3` bounded correction attempts; `SUMMARY: passed=28 failed=0`, `69/69` `VERIFY_KEYPOINT`s passing, all 6 repository validators `PASS`, `HYGIENE_ISSUES=0`, zero out-of-scope edits); `SPEC_reviewProductCodes` returned `PASS` (`PROD-ADV-01..02`) and post-code `SPEC_reviewImplTests` returned `PASS` (`BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `PHASE_AUDIT: total_fns=28 violations=0`, `test-case-with-readme` refreshed); ready for Phase 4 `SPEC_commitStoryWorks` (`pre_close`). |

---

## Work Orientation

- **Current Orientation:** `completed` (awaiting `post_close` commit and `feat/refine-arch-template-view-package -> main` merge)
- **Autonomous Boundary Status:** Story implementation, reviews, pre-close commit (`2ca2d5f`), and `SPEC_closeUserStory` archival (`doingUS -> doneUS`) are complete (`manualMode` active).
- **Summary:** All 9 P0 ACs (`28/28` TCs, `69/69` `VERIFY_KEYPOINT`s) and all 6 repository validation suites are `GREEN`, pre-close commit `2ca2d5f` landed cleanly, and story/tasks moved to `.catdd/spec/doneUS/` with normalized `doneUS/` trace links and synced `README_UserStories.md`. Remaining checkpoints: `/SPEC_commitStoryWorks` (`post_close`), then `/SPEC_mergeWorks`.

---

## EPIC Specification Sufficiency

| EPIC Category | Dimension | Disposition (`satisfied / partial / gap / question / N/A`) | Evidence / Affected IDs | Owner / Next Action |
| --- | --- | --- | --- | --- |
| **Expressive (E)** | `E1 Unambiguous` | `satisfied` | `SPEC_reviewUserStory = PASS`, `SPEC_reviewDetailDesign = PASS`, `TEST_reviewFuncTestsSkeleton = PASS`, `SPEC_reviewProductCodes = PASS`, post-code `SPEC_reviewImplTests = PASS`; all 9 ACs, Option A `When / Where / Why` applicability, `MAY` split heuristics vs. `MUST` post-split invariants, and 28 normative `@[Expect]` oracles are explicit and verified | `none` |
| **Expressive (E)** | `E2 Singular` | `satisfied` | Atomic Candidate A scope (`6` product files, `+183/-77` lines), 9 distinct P0 ACs, 28 single-unit atomic P0 TPs (`TP-01..TP-28`), and 28 1:1 `GREEN` TCs (`TC-01..TC-28`) with zero duplication | `none` |
| **Expressive (E)** | `E3 Verifiable` | `satisfied` | `SPEC_reviewProductCodes = PASS` + post-code `SPEC_reviewImplTests = PASS`: genuine RED (`4/28`) -> GREEN (`28/28`, `69/69` `VERIFY_KEYPOINT`s) with zero test-code mutations to manufacture pass, `PHASE_AUDIT: total_fns=28 violations=0`, and all 6 repo validators `PASS` | `SPEC_commitStoryWorks` |
| **Precise (P)** | `P1 Dependency Control` | `satisfied` | All compatibility invariants (`test_readme_templates.sh`, `product_requirements_contract.sh` `94/94` including TC-008 `verification_only` + `C4`, `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, `check_readme_mirror.sh`, `test_specflow_take_plan.sh`, `K-SEC-01`/`K-SEC-03` offline safety, zero `methodPrompts/` edits) verified `PASS` | `none` |
| **Precise (P)** | `P2 Complete` | `satisfied` | Mandatory P0 test & product set (`Typical` 16, `Edge` 4, `Misuse` 4, `Fault` 4) `28/28 GREEN` across all 9 ACs; P1/P2/P3 exclusions justified against `Story Completion Conditions (EPIC E3.4)` | `none` |
| **Interpretable (I)** | `I1 Conforming` | `satisfied` | Conforms to `SpecTodoUserStoryTemplate.md`, `SpecDoingUserStoryTasksTemplate.md`, `README_DetailDesignTemplate.md`, `README_DetailVerifyDesignTemplate.md`, CaTDD 4-phase test layout + `VERIFY_KEYPOINT` contract, `test-case-with-readme` companion README, and Markdown table hygiene (`HYGIENE_ISSUES=0`) | `none` |
| **Interpretable (I)** | `I2 Consistent` | `satisfied` | `SPEC_reviewProductCodes = PASS` + post-code `SPEC_reviewImplTests = PASS`: `9/9` Semantic-Delta Matrix rows `KEPT` (`0 VIOLATED`, `0 UNKNOWN`), `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, exact `@[Status]` parity (`29 GREEN / 0 RED / 0 TODO`, `FFFD=0`), `test_documentation_contract.sh` PASS | `none` |
| **Interpretable (I)** | `I3 Comprehensible` | `satisfied` | Visible Option A `When / Where / Why` applicability, 5-view-set pros/cons/scope table, 8-element view packet, two-tier roadmaps, unified/pairwise correspondence, and grounded companion `arch_template_view_package_contract_readme.md` complete (`HYGIENE_ISSUES=0`) | `none` |
| **Compartmentalized (C)** | `C1 Scope Discipline` | `satisfied` | `SPEC_reviewProductCodes = PASS` confirmed strict Candidate A boundary (`methodPrompts/**`, installers, `.github`/`.agents`/`.catdd` adapters, legacy `README_UserStories.md` rows, and sibling `20261206` issues untouched) | `none` |
| **Compartmentalized (C)** | `C2 Implementation Planning` | `satisfied` | `SPEC_updateMadePlan` recorded `SPEC_implProductCodes`, `SPEC_reviewProductCodes = PASS`, and post-code `SPEC_reviewImplTests = PASS` in Trajectory row 8, completing Phase 3 and routing to Phase 4 `SPEC_commitStoryWorks` (`pre_close`) | `SPEC_commitStoryWorks` |

### Cross-Artifact Semantic-Delta Matrix (`EPIC I2.3 / Transformation Preservation`)

| Source Obligation (`US/AC/ASR`) | Story / Guide | ArchDesign / UbiLang | DetailDesign / VerifyDesign (`TP`) | Test Design Skeleton (`US/AC/TC`) | ImplTest Body (`SETUP/BEHAVIOR/VERIFY`) | Gate Status |
| --- | --- | --- | --- | --- | --- | --- |
| `US-261206.214402-AC-Typical-01` | `KEPT`: review `PASS` (advisory); `EX-01`, `EX-02`, `RULE-01..03` | `N/A`: source-only contract | `DETAILED`: `TP-01..03` (`DESIGNED`; `SPEC_reviewDetailDesign = PASS`) | `KEPT`: `TC-01..03` (`TEST_reviewFuncTestsSkeleton = PASS`; `SKEL-ADV-02` on `TC-01`) | `KEPT`: `TC-01..03` (`GREEN/PASSED`; `SKEL-ADV-02` verified; `IMPL-ADV-01` optional) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Typical-02` | `KEPT`: review `PASS` (`REQ-ADV-01`); `EX-02`, `EX-03`, `RULE-04`, `RULE-05`, `RULE-08` | `N/A`: source-only contract | `DETAILED`: `TP-04..06` (`DESIGNED`; `DD-ADV-01` resolved) | `KEPT`: `TC-04..06` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-04..06` (`GREEN/PASSED`; 8-element schema, inline/split invariants, Detail/Verify links) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Typical-03` | `KEPT`: review `PASS` (advisory); `EX-03`, `EX-04`, `RULE-06`, `RULE-07` | `N/A`: source-only contract | `DETAILED`: `TP-07..08` (`DESIGNED`; `SPEC_reviewDetailDesign = PASS`) | `KEPT`: `TC-07..08` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-07..08` (`GREEN/PASSED`; `N/A because` / `TBD by` discipline & Unified Correspondence table) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Typical-04` | `KEPT`: review `PASS` (advisory); `EX-05`, `RULE-09` | `N/A`: source-only contract | `DETAILED`: `TP-09..10`, `TP-26..27` (`DESIGNED`; `DD-REV-01` Option A resolved) | `KEPT`: `TC-09..10`, `TC-26..27` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-09..10`, `TC-26..27` (`GREEN/PASSED`; two-tier roadmaps & Option A visible `When/Where/Why`) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Typical-05` | `KEPT`: review `PASS` (`REQ-ADV-02`, `REQ-ADV-04`); `EX-01`, `EX-02`, `EX-06`, `RULE-01`, `RULE-04`, `RULE-06`, `RULE-07`, `RULE-09`, `RULE-10` | `N/A`: source-only contract | `DETAILED`: `TP-11..14` (`DESIGNED`; `SPEC_reviewDetailDesign = PASS`) | `KEPT`: `TC-11..14` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-11..14` (`GREEN/PASSED`; 3 `SPEC_*ArchDesign` commands, 10 legacy headings + line-anchored additive `test_readme_templates.sh` checks) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Edge-01` | `KEPT`: review `PASS` (`REQ-ADV-01`); `EX-02`, `EX-06`, `RULE-02`, `RULE-03`, `RULE-05` | `N/A`: source-only contract | `DETAILED`: `TP-15..16` (`DESIGNED`; `SPEC_reviewDetailDesign = PASS`) | `KEPT`: `TC-15..16` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-15..16` (`GREEN/PASSED`; justified non-C4 view sets & `linked-file` master-index acceptance) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Edge-02` | `KEPT`: review `PASS` (`REQ-ADV-04`); `EX-04`, `EX-06`, `RULE-07`, `RULE-10` | `N/A`: source-only contract | `DETAILED`: `TP-17..18` (`DESIGNED`; `DD-ADV-02`: `TC-17` pre-existing regression) | `KEPT`: `TC-17..18` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-17..18` (`GREEN/PASSED`; `IMPL-ADV-02` Conflict Guard wording applied + optional pairwise tables) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Misuse-01` | `KEPT`: review `PASS` (advisory); `CEX-01..04`, `RULE-01`, `RULE-04`, `RULE-06`, `RULE-08` | `N/A`: source-only contract | `DETAILED`: `TP-19..22` (`DESIGNED`; `SPEC_reviewDetailDesign = PASS`) | `KEPT`: `TC-19..22` (`TEST_reviewFuncTestsSkeleton = PASS`) | `KEPT`: `TC-19..22` (`GREEN/PASSED`; 4 per-gate `REVISE -> SPEC_updateArchDesign` bullets verified) | `PASS` (ready for `SPEC_commitStoryWorks`) |
| `US-261206.214402-AC-Fault-01` | `KEPT`: review `PASS` (`REQ-ADV-03`, `REQ-ADV-04`); `CEX-01`, `CEX-05`, `RULE-10`, `RULE-11` | `N/A`: source-only contract | `DETAILED`: `TP-23..25`, `TP-28` (`DESIGNED`; `DD-REV-02` resolved; `DD-ADV-02`: `TC-24..25, TC-28` pre-existing regression) | `KEPT`: `TC-23..25`, `TC-28` (`TEST_reviewFuncTestsSkeleton = PASS`; `SKEL-ADV-01` on `TC-25`, `SKEL-ADV-03` on `TC-23`) | `KEPT`: `TC-23..25`, `TC-28` (`GREEN/PASSED`; `SKEL-ADV-01` & `SKEL-ADV-03` verified; all 6 repo validators exit `0`) | `PASS` (ready for `SPEC_commitStoryWorks`) |

---

## Trajectory

| # | Date | Command / Gate | Verdict / Evidence / Commit | Plan Delta -> Next Command |
| --- | --- | --- | --- | --- |
| 1 | 2026-12-08 | `SPEC_openUserStory` + `SPEC_makePlan` | Story opened on branch `feat/refine-arch-template-view-package` (`manualMode`); `README_UserStories.md` synced (`DOING`, 9 P0 ACs); intent already aligned in `BRAINSTORM` (`analyzedNews` Chat History); initial orientation `requirement-oriented`; commit: none | Initialized task checklist, Stage 2 EPIC sufficiency ledger, and commit plan -> `SPEC_reviewUserStory` |
| 2 | 2026-12-08 | `SPEC_whatsWrong` (excursion & return) | Read-only VibeCoding investigation of `## Trajectory` mid-file placement in `SpecDoingUserStoryTasksTemplate.md`; active story and tasks remained frozen with zero product edits; logged in `.catdd/spec/WorkingProcessLog.md` and routed via `SPEC_importIssue` to `.catdd/spec/pendingNews/20261208-move-tasks-trajectory-to-tail-append-Issue.md`; commit: none | Active story unchanged; resumed SpecCoding -> `SPEC_reviewUserStory` |
| 3 | 2026-12-08 | `SPEC_reviewUserStory` + `SPEC_updateMadePlan` | `review_verdict = PASS` (`severity: advisory`); 9/9 AC & `README_UserStories.md` parity verified; `From / Given / When / Then / Counter`, normative language, and `EPIC E3.4` completion conditions passed; advisories `REQ-ADV-01..04` handed off to detail design; architecture design confirmed `Skipped / N/A` (source-only template & slash-command contract refinement); commit: none | Checked `[x]` `SPEC_reviewUserStory`, `[x]` `SPEC_takeArchDesign` (`Skipped / N/A`), `[x]` `SPEC_reviewArchDesign` (`N/A`); transitioned orientation to `design-oriented` and expanded concrete detail/verify design artifacts -> `SPEC_takeDetailDesign` |
| 4 | 2026-12-08 | `SPEC_takeDetailDesign` + `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = REVISE` (`severity: blocking`, `Attempt 1 of 3`); authored `slashCommands/tests/README_ArchTemplateViewPackageDetailDesign.md` & `README_ArchTemplateViewPackageDetailVerifyDesign.md` (`test_documentation_contract.sh` PASS); findings: `DD-REV-01` (missing `WHEN / WHERE / WHY` template applicability contract & TP; developer locked **Option A**: visible `When / Where / Why` guidance in both `README_ArchDesignTemplate.md` and `README_Template.md` + atomic TP), `DD-REV-02` (ambiguous `"or"` setup bundling two obligations in `TP-24`), advisory `DD-ADV-01` (explicit advisory split heuristics vs. mandatory post-split invariants); commit: none | Checked `[x]` initial `SPEC_takeDetailDesign`; kept orientation `design-oriented` and `SPEC_designTests` blocked; added bounded `SPEC_updateDetailDesign` rework tasks (`Attempt 1 of 3`) -> `SPEC_updateDetailDesign` |
| 5 | 2026-12-08 | `SPEC_updateDetailDesign` + `SPEC_reviewDetailDesign` + `SPEC_updateMadePlan` | `review_verdict = PASS` (`severity: advisory`); Rework Attempt 1 resolved `DD-REV-01` (Option A visible `When / Where / Why` in both templates + `TP-26..27`), `DD-REV-02` (narrowed `TP-24` to isolated mutated-fixture failure + split live 5-script validation into `TP-28`), and `DD-ADV-01`; `9/9` ACs and `28` atomic P0 TPs (`TP-01..TP-28`, `0 QUESTION`, `UnitTesting`/`mockSysRtm`); `test_documentation_contract.sh` PASS; advisory `DD-ADV-02` recorded for pre-existing regression TCs (`TC-17`, `TC-24`, `TC-25`, `TC-28`); commit: none | Checked `[x]` `SPEC_updateDetailDesign`, `[x]` `SPEC_reviewDetailDesign`, `[x]` Phase-2 `SPEC_updateMadePlan`; transitioned orientation to `implementation-oriented` (`manualMode` retained) and expanded Part 2.b P0 `US/AC/TP/TC` execution slices -> `SPEC_designTests` |
| 6 | 2026-12-08 | `SPEC_designTests` + `TEST_reviewFuncTestsSkeleton` + `SPEC_updateMadePlan` | `review_verdict = PASS` (`severity: advisory`); `cardinality_gate = PASS` (`1 US -> 9 ACs -> 28 unique TPs -> 28 unique TCs -> 28 @[Trace]` rows); `discovery_status = PASS` (`DESIGNED 28 / QUESTION 0 / GAP 0`); `ready_for_implementation = yes`; 28 comment-only skeletons in `slashCommands/tests/arch_template_view_package_contract.sh` + companion `arch_template_view_package_contract_readme.md` (`0` executable bodies, `sh -n` clean, `test_documentation_contract.sh` PASS); advisories `SKEL-ADV-01..03` handed off to `SPEC_implTests`; commit: none (`optional` in `manualMode`) | Checked `[x]` `SPEC_designTests` (slices `T01..T05`, `E01..E02`, `M01`, `F01`) and `[x]` post-skeleton `SPEC_updateMadePlan`; expanded concrete `SPEC_implTests` execution slices (`TC-01..TC-28`) with `DD-ADV-02` & `SKEL-ADV-01..03` guardrails -> `SPEC_implTests` |
| 7 | 2026-12-17 | `SPEC_implTests` + `SPEC_reviewImplTests` (pre-code) + `SPEC_updateMadePlan` | `review_verdict = PASS` (`severity: advisory`); implemented POSIX shell runner + all 28 four-phase TCs (`TC-01..TC-28`; `PHASE_AUDIT: total_fns=28 violations=0`, `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `SKEL-ADV-01..03` applied) + updated companion `arch_template_view_package_contract_readme.md` (`test-case-with-readme` PASS, `test_documentation_contract.sh` PASS); Semantic Falsification Gate `PASS` (`SUMMARY: passed=4 failed=24`, `fail_keypoints=24`, `broken_tcs=0`; `TC-17`, `TC-24`, `TC-25`, `TC-28` pre-existing `🟢 GREEN` per `DD-ADV-02`; zero product files touched); advisories `IMPL-ADV-01..02` recorded and `PLAN-HYGIENE-01` splice cleanup applied; commit: none (`optional` in `manualMode`) | Checked `[x]` `SPEC_implTests` (all 5 sub-tasks), `[x]` pre-code `SPEC_reviewImplTests`, and `[x]` pre-code `SPEC_updateMadePlan`; updated Semantic-Delta Matrix (`9/9 KEPT`), repaired `PLAN-HYGIENE-01` splices, and locked Candidate A `SPEC_implProductCodes` plan -> `SPEC_implProductCodes` |
| 8 | 2026-12-17 | `SPEC_implProductCodes` + `SPEC_reviewProductCodes` + `SPEC_reviewImplTests` (post-code) + `SPEC_updateMadePlan` | Delivered all 6 Candidate A files (`+183/-77` lines, `1` of `3` bounded correction attempts; zero executable test lines altered to reach GREEN); `SPEC_reviewProductCodes = PASS` (`severity: advisory`, `PROD-ADV-01..02`, `HYGIENE_ISSUES=0`, zero out-of-scope edits); post-code `SPEC_reviewImplTests = PASS` (`severity: advisory`; `SUMMARY: passed=28 failed=0`, `69/69` `VERIFY_KEYPOINT`s, `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `PHASE_AUDIT: total_fns=28 violations=0`, `FFFD=0`, `green_status_lines=29`, `test-case-with-readme` refreshed); all 6 repo validators `PASS` (`test_readme_templates.sh`, `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, `check_readme_mirror.sh`, `test_specflow_take_plan.sh`, `product_requirements_contract.sh` `94/94`); optional `SPEC_refactTests` skipped (`IMPL-ADV-01` deferred); commit: none (`optional` in `manualMode`, rolling into `SPEC_commitStoryWorks`) | Checked `[x]` `SPEC_implProductCodes` (all 5 sub-tasks), `[x]` `SPEC_refactTests` (`Skipped — optional`), `[x]` `SPEC_reviewProductCodes`, `[x]` post-code `SPEC_reviewImplTests`, and `[x]` post-code `SPEC_updateMadePlan`; updated Semantic-Delta Matrix (`9/9 GREEN/PASSED`) -> `SPEC_commitStoryWorks` (`pre_close`) |
| 9 | 2026-12-17 | `SPEC_commitStoryWorks` (`pre_close`) + `SPEC_closeUserStory` | Committed 14 in-scope story-span files on `feat/refine-arch-template-view-package` (`commit_ref = 2ca2d5f`, pre-commit `[mirror-check] PASSED`); verified all close gates (`EPIC E3.4` completion conditions, `no plan_drift`, `suspendUS` empty, `28/28` GREEN, 6 repo validators `PASS`); moved story and tasks `doingUS -> doneUS`, normalized story-specific links across `analyzedNews`, `README_UserStories.md`, detail/verify design docs, and test `@[SourceSPEC]` comments to `doneUS/`, marked all 9 ACs `done`, classified `projectContext.md` impact as `minor`; `close_commit_required = yes` | Checked `[x]` `SPEC_commitStoryWorks` (`pre_close = 2ca2d5f`) and `[x]` `SPEC_closeUserStory` -> `SPEC_commitStoryWorks` (`post_close`), then `SPEC_mergeWorks` |

---

## Task Checklist

### Phase 1: Intake, Opening, and Intent

- [x] **SPEC_openUserStory** — Moved story to `.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md` on dedicated branch `feat/refine-arch-template-view-package` and synced `README_UserStories.md`.
- [x] **SPEC_clearStoryIntent** — Skipped: mutual intent, Candidate A scope, 5 view sets (`1a`), inline/split packaging (`2a`), two-tier roadmap (`3b`), unified correspondence (`4a`), and out-of-scope boundaries were explicitly aligned with the developer during `BRAINSTORM` analysis (`analyzedNews` `## Chat History`).
- [x] **SPEC_makePlan** — Created initial `20261206-refine-arch-template-view-package-UserStory-Tasks.md`, classified orientation (`requirement-oriented`), evaluated ToT branches, and locked commit plan.

### Phase 2: Requirements & Design Gates

- [x] **SPEC_updateUserStory** — Skipped: `README_UserStories.md` already reflects `DOING` state and all 9 P0 CaTDD-ACs with source-backed `From` evidence, and no project/layer `README_UserGuide.md` requirement surface requires pre-design updates (confirmed in Trajectory row 3).
- [x] **SPEC_reviewUserStory** — `PASS` (`severity: advisory`; 9/9 AC & ledger parity verified; `REQ-ADV-01..04` handed to detail design; Trajectory row 3).
- [x] **SPEC_updateMadePlan** — Reconciled `SPEC_whatsWrong` excursion (Trajectory row 2), recorded `SPEC_reviewUserStory = PASS` and `Skipped / N/A` architecture confirmation (Trajectory row 3), transitioned orientation to `design-oriented`, and expanded concrete detail-design surfaces.
- [x] **SPEC_takeArchDesign** / **SPEC_updateArchDesign** — Skipped (`N/A`: source-only portable template and slash-command contract refinement; no runtime, deployment, state, or module architecture boundary change; Trajectory row 3).
- [x] **SPEC_reviewArchDesign** — `N/A` (architecture design skipped; rationale logged in Trajectory row 3).
- [x] **SPEC_takeDetailDesign** — Authored initial `slashCommands/tests/README_ArchTemplateViewPackageDetailDesign.md` and `slashCommands/tests/README_ArchTemplateViewPackageDetailVerifyDesign.md` (25 draft TPs; `test_documentation_contract.sh` PASS; Trajectory row 4).
  - [x] Created `slashCommands/tests/README_ArchTemplateViewPackageDetailDesign.md` specifying section schemas, `REQ-ADV-01..04` resolutions, and `SPEC_{take,update,review}ArchDesign.md` deltas.
  - [x] Created `slashCommands/tests/README_ArchTemplateViewPackageDetailVerifyDesign.md` with source-first behavior inventory, P0-P3 sweeps, and `discovery_ledger` (`TP-01..25`).
- [x] **SPEC_updateDetailDesign** *(Rework Attempt 1 of 3 — verified `PASS` in Trajectory row 5)*:
  - [x] **DD-REV-01 (Option A locked by developer)** — Added visible `## When, Where, and Why` applicability table to `README_ArchDesignTemplate.md` spec (`§1`), 3-bullet `When / Where / Why` applicability header to `README_Template.md` spec (`§2`), and atomic single-unit `TP-26` & `TP-27`.
  - [x] **DD-REV-02** — Narrowed `US-261206.214402-TP-24` strictly to isolated `mktemp -d` negative-mutation failure on `scripts/test_readme_templates.sh`, and split live 5-script repository regression validation into atomic `US-261206.214402-TP-28`.
  - [x] **DD-ADV-01** — Separated Advisory Complexity Split Heuristics (`MAY`) from Mandatory Post-Split Structural Invariants (`MUST`) in `§1` and `TP-05`.
- [x] **SPEC_reviewDetailDesign** *(Re-review after Rework Attempt 1)* — `PASS` (`severity: advisory`; `DD-REV-01..02` & `DD-ADV-01` resolved, `9/9` ACs `PASS`, `28` atomic draft P0 TPs `0 QUESTION`, advisory `DD-ADV-02`; Trajectory row 5).
- [x] **SPEC_updateMadePlan** — Locked detail design, transitioned orientation to `implementation-oriented` (`manualMode` retained), and expanded Part 2.b into 9 ordered P0 `US/AC/TP/TC` execution slices (Trajectory row 5).

### Phase 3: Test-First Implementation & Review Slices (Part 2.b)

- [x] **SPEC_designTests** — Materialized all 28 P0 Functional comment-alive skeletons (`US-261206.214402-TC-01..TC-28`) in `slashCommands/tests/arch_template_view_package_contract.sh` + companion `slashCommands/tests/arch_template_view_package_contract_readme.md`, reconciled `discovery_ledger` (`DESIGNED 28 / GAP 0`), and passed `TEST_reviewFuncTestsSkeleton = PASS` (`severity: advisory`, `SKEL-ADV-01..03`; Trajectory row 6):
  - [x] **Slice T01 (Typical — View Selection)** — `AC-Typical-01`: `TP-01..03` -> `TC-01..03`.
  - [x] **Slice T02 (Typical — View Packet & Packaging)** `[P]` — `AC-Typical-02`: `TP-04..06` -> `TC-04..06`.
  - [x] **Slice T03 (Typical — Placeholders & Correspondence)** `[P]` — `AC-Typical-03`: `TP-07..08` -> `TC-07..08`.
  - [x] **Slice T04 (Typical — `When/Where/Why` & Two-Tier Roadmap)** `[P]` — `AC-Typical-04`: `TP-09..10`, `TP-26..27` -> `TC-09..10`, `TC-26..27`.
  - [x] **Slice T05 (Typical — Commands & Legacy Compatibility)** `[P]` — `AC-Typical-05`: `TP-11..14` -> `TC-11..14`.
  - [x] **Slice E01 (Edge — Non-C4 & Linked-File Split)** — `AC-Edge-01`: `TP-15..16` -> `TC-15..16`.
  - [x] **Slice E02 (Edge — `verification_only` & Pairwise Tables)** `[P]` — `AC-Edge-02`: `TP-17..18` -> `TC-17..18`.
  - [x] **Slice M01 (Misuse — `SPEC_reviewArchDesign` Gates)** — `AC-Misuse-01`: `TP-19..22` -> `TC-19..22`.
  - [x] **Slice F01 (Fault — Drift, Regression, Scope & Offline Safety)** — `AC-Fault-01`: `TP-23..25`, `TP-28` -> `TC-23..25`, `TC-28`.
- [x] **SPEC_updateMadePlan** — Recorded `SPEC_designTests` + `TEST_reviewFuncTestsSkeleton = PASS` (`SKEL-ADV-01..03`) in Trajectory row 6 and expanded concrete `SPEC_implTests` execution slices before implementation.
- [x] **SPEC_implTests** — Implemented POSIX shell harness (`VERIFY_KEYPOINT`, `CATDD_TEST_CASE` filter, `SUMMARY: passed=X failed=Y`) and all 28 four-phase (`SETUP -> BEHAVIOR -> VERIFY -> CLEANUP`) TCs (`TC-01..TC-28`) in `slashCommands/tests/arch_template_view_package_contract.sh`, updated companion `arch_template_view_package_contract_readme.md`, and verified semantic `🔴 RED` (`passed=4 failed=24`, `fail_keypoints=24`, `broken_tcs=0`; Trajectory row 7):
  - [x] **Impl P0-TYP-01..05** — Implemented `TC-01..TC-14`, `TC-26..TC-27` (`SKEL-ADV-02` section-scoped C4 absence applied on `TC-01`).
  - [x] **Impl P0-EDGE-01..02** — Implemented `TC-15..TC-18` (`TC-17` pre-existing `🟢 GREEN` per `DD-ADV-02`).
  - [x] **Impl P0-MISUSE-01** — Implemented `TC-19..TC-22` (per-gate `REVISE -> SPEC_updateArchDesign` isolation under `### Builtin Skill Gates`).
  - [x] **Impl P0-FAULT-01** — Implemented `TC-23..TC-25`, `TC-28` (`SKEL-ADV-01` comment-stripped scan on `TC-25`; `SKEL-ADV-03` clean-pass + mutated-fail drift check on `TC-23`; `TC-24`, `TC-25`, `TC-28` pre-existing `🟢 GREEN` per `DD-ADV-02`).
  - [x] **RED Run Verification** — Executed `sh slashCommands/tests/arch_template_view_package_contract.sh` (`SUMMARY: passed=4 failed=24`, `fail_keypoints=24`, `broken_tcs=0`, `PHASE_AUDIT: total_fns=28 violations=0`).
- [x] **SPEC_reviewImplTests** (pre-code) — `PASS` (`severity: advisory`; `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `PHASE_AUDIT: total_fns=28 violations=0`, Anti-Test-Theater & Semantic Falsification Gate `PASS`, `test-case-with-readme` companion README `PASS`, `0` product files touched; advisories `IMPL-ADV-01..02` & `PLAN-HYGIENE-01`; Trajectory row 7).
- [x] **SPEC_updateMadePlan** — Recorded pre-code `SPEC_reviewImplTests = PASS` in Trajectory row 7, updated Semantic-Delta Matrix (`9/9 KEPT`), repaired `PLAN-HYGIENE-01` splices, and locked Candidate A `SPEC_implProductCodes` plan.
- [x] **SPEC_implProductCodes** — Implemented minimal Candidate A source changes (`+183/-77` lines across 6 files, `1` of `3` bounded correction attempts, turning all 28 TCs `GREEN/PASSED`; Trajectory row 8):
  - [x] Refined `slashCommands/templates/README_ArchDesignTemplate.md` (Option A `## When, Where, and Why`, Tier-2 `## Architecture Documentation Roadmap`, `## View-Set Selection and Packaging` with 5-view-set Pros/Cons/Scope comparison + Stakeholder-Concern-View matrix + `MAY` split heuristics / `MUST` master-index & placeholder/linking rules, view-set-neutral 8-element View Packet slots, `## Cross-View Element Correspondence` unified + optional pairwise tables, updated `## Inter-View Consistency Checks` / `## Usage Example` / `## Review Checklist`, and all 10 legacy CaTDD headings/tokens preserved).
  - [x] Updated `slashCommands/templates/README_Template.md` (Option A 3-bullet `When / Where / Why` header + compact file-level `Primary Readers & Questions Answered` column in `## SPEC Docs`, preserving `WHAT`/`WHY` `## Maintenance Rule` with zero view-packet duplication).
  - [x] Synchronized `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, and `SPEC_reviewArchDesign.md` (including `IMPL-ADV-02` `verification_only` Conflict Guard wording, preserved skill wirings & Semantic-Delta Matrix / Trajectory handoff, and 5 Builtin Skill Gates with explicit `REVISE -> SPEC_updateArchDesign`).
  - [x] Appended 6 additive assertions to `scripts/test_readme_templates.sh` (`grep -Fxq` for the 5 new architecture headings + `grep -Fq` for `Primary Readers & Questions Answered`) without removing any legacy checks.
  - [x] Verified `arch_template_view_package_contract.sh` (`SUMMARY: passed=28 failed=0`, `69/69` `VERIFY_KEYPOINT`s, `FFFD=0`, `29` GREEN `@[Status]` comments + refreshed companion README) and all 6 repository validators (`test_readme_templates.sh`, `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, `check_readme_mirror.sh`, `test_specflow_take_plan.sh`, `product_requirements_contract.sh` `94/94`) with `HYGIENE_ISSUES=0` and zero out-of-scope edits.
- [x] **SPEC_refactTests** *(optional — Skipped: 28/28 GREEN with zero blocking defects and clean 4-phase layout; advisory `IMPL-ADV-01` deferred; still runnable before commit if explicitly opted in; Trajectory row 8)*.
- [x] **SPEC_reviewProductCodes** — `PASS` (`severity: advisory`; correctness, 9-AC traceability, rendered table hygiene `HYGIENE_ISSUES=0`, minimality, and strict Candidate A scope verified; advisories `PROD-ADV-01..02`; Trajectory row 8).
- [x] **SPEC_reviewImplTests** (post-code) — `PASS` (`severity: advisory`; `SUMMARY: passed=28 failed=0`, `69/69` `VERIFY_KEYPOINT`s, `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `PHASE_AUDIT: total_fns=28 violations=0`, `FFFD=0`, `test-case-with-readme` refreshed; Trajectory row 8).
- [x] **SPEC_updateMadePlan** — Recorded `SPEC_implProductCodes`, `SPEC_reviewProductCodes = PASS`, and post-code `SPEC_reviewImplTests = PASS` in Trajectory row 8, completing Phase 3 and routing to Phase 4 `SPEC_commitStoryWorks` (`pre_close`).

### Phase 4: Commit, Closure, and Merge
x] **SPEC_commitStoryWorks** (`pre_close`) — Committed verified 14-file story span on `feat/refine-arch-template-view-package` (`commit_ref = 2ca2d5f`; strictly scoped per `PROD-ADV-02`; Trajectory row 9).
- [x] **SPEC_closeUserStory** — Verified close gates (`no plan_drift`, `EPIC E3.4`, `suspendUS` empty), moved story and tasks to `.catdd/spec/doneUS/`, normalized story-specific links to `doneUS/`, and synced `README_UserStories.md` (`9/9` ACs `done`, `Active Story: None`; Trajectory row 9; `close_commit_required = yes`).
- [ ] **SPEC_commitStoryWorks** (`post_close`) — Commit close-generated lifecycle/meta changes (`close_commit_required = yes`).
- [ ] **SPEC_mergeWorks** — Merge `feat/refine-arch-template-view-package` into `main` when integration is ready.

---

## Commit Plan

- **Pre-Story Commit (`pre_story_commit`):** `no` (intake/analysis was completed prior to opening without a separate pre-story commit; analyzed archive and ledger updates traveled with the story span on `feat/refine-arch-template-view-package`)
- **Single Story Squash (`single_story_commit`):** `no` (in `manualMode`, optional Part 2.b step commits rolled into `pre_close` commit `2ca2d5f`; post-close lifecycle changes will commit via `SPEC_commitStoryWorks` `post_close`)
- **Story-Span Closing Command:** `SPEC_commitStoryWorks` (`pre_close = 2ca2d5f`; `post_close = pending`)

Requirement-oriented and design-oriented spans, as well as no-op review/planning steps, do not require step commits (`commit_step = no`). Part 2.b deterministic implementation checkpoints remain `optional` in `manualMode`:

| Step Boundary | Policy (`commit_step`) | Gate Condition | Recorded `commit_ref` / Status |
| --- | --- | --- | --- |
| `SPEC_reviewUserStory` / `SPEC_takeDetailDesign` / `SPEC_reviewDetailDesign` (requirement & design spans / no-op gates) | `no` | N/A — spans close via `SPEC_commitStoryWorks` or wait for Part 2.b implementation | `skipped` |
| `SPEC_designTests` | `optional` | `TEST_reviewFuncTestsSkeleton = PASS` | `optional — rolled into pre_close commit 2ca2d5f` |
| `SPEC_implTests` | `optional` | Pre-code `SPEC_reviewImplTests = PASS` (valid semantic RED) | `optional — rolled into pre_close commit 2ca2d5f` |
| `SPEC_implProductCodes` | `optional` | `SPEC_reviewProductCodes = PASS` + post-code `SPEC_reviewImplTests = PASS` (all checks GREEN) | `optional — committed in pre_close commit 2ca2d5f` |
| `SPEC_refactTests` | `optional` | Post-refactor `SPEC_reviewImplTests = PASS` (GREEN) | `optional — skipped (28/28 GREEN; IMPL-ADV-01 deferred)` |

---

## Candidate Next Steps

| Candidate | Decision | Rationale |
| --- | --- | --- |
| `SPEC_commitStoryWorks` (`post_close`) | **Selected** | `SPEC_closeUserStory` generated lifecycle/meta edits (`doingUS -> doneUS` moves, `doneUS/` link normalization, and `README_UserStories.md` `DONE` sync), so `close_commit_required = yes` must be committed before closure is finalized. |
| `SPEC_mergeWorks` | Sequenced next | Dedicated branch `feat/refine-arch-template-view-package` must integrate into `main` after `post_close` commit completes. |
| `SPEC_updateProjectContext` | Optional reminder (`minor`) | Project-context impact is `minor` (lifecycle file movement/link normalization only; no project-wide rule changed). |

## Rejected Next Steps

| Candidate | Reason rejected now |
| --- | --- |
| `SPEC_mergeWorks` | Blocked behind committing close-generated lifecycle changes via `SPEC_commitStoryWorks` (`post_close`). |

## Selected Next Command

### `/SPEC_commitStoryWorks` (`post_close`)

Commit the close-generated lifecycle and trace-normalization changes on `feat/refine-arch-template-view-package` (`close_commit_required = yes`), then run `/SPEC_mergeWorks` to integrate `feat/refine-arch-template-view-package` into `main`.

## Blockers and Open Questions

- No blocker prevents `/SPEC_commitStoryWorks` (`post_close`) followed by `/SPEC_mergeWorks`.
- Commit scoping hygiene (`PROD-ADV-02`): keep unrelated local files strictly unstaged/uncommitted (`.gitignore`, `workAgents/`, and 6 unrelated `.catdd/spec/pendingNews/2026120*.md` issues
- Commit scoping hygiene (`PROD-ADV-02`): keep unrelated local files strictly unstaged/uncommitted (`.gitignore`, `workAgents/`, and 6 unrelated `.catdd/spec/pendingNews/2026120*.md` issues including `20261208-add-fitness-for-purpose-architecture-documentation-review-Issue.md` and `20261208-move-tasks-trajectory-to-tail-append-Issue.md`).

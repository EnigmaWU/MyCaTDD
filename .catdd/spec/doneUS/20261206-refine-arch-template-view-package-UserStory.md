# Refine Architecture Template and Commands with View-Set Selection, View Packets, and Documentation Roadmaps

> **Story ID:** US-catddMaintainer-refineArchTemplateViewPackage | **State:** done | **Priority:** P1
> **StoryIdAlias:** US-261206.214402
> **CreatedAt:** 2026-12-06T21:44:02+08:00
> **Source:** `.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Active Work Status

- **Status:** DONE on 2026-12-17 through `/SPEC_closeUserStory` (opened 2026-12-08 via `/SPEC_openUserStory`).
- **Execution mode:** `manualMode` (default).
- **Branch strategy:** Dedicated branch `feat/refine-arch-template-view-package` created from `main` per developer decision.
- **Traceability:** Story ID (`US-catddMaintainer-refineArchTemplateViewPackage`), StoryIdAlias (`US-261206.214402`), CreatedAt (`2026-12-06T21:44:02+08:00`), source archive (`.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md`), and all 9 CaTDD-AC identities preserved from `todoUS/`.
- **Task plan:** `.catdd/spec/doneUS/20261206-refine-arch-template-view-package-UserStory-Tasks.md` (updated through closure; orientation `completed`).
- **Requirement review:** `PASS` on 2026-12-08 (`severity: advisory`; `REQ-ADV-01..04` handed off to detail design).
- **Design route:** Source-only detail design (`SPEC_takeDetailDesign`); architecture design confirmed `Skipped / N/A`.
- **Detail design:** Rework Attempt 1 updated `slashCommands/tests/README_ArchTemplateViewPackageDetailDesign.md` and `slashCommands/tests/README_ArchTemplateViewPackageDetailVerifyDesign.md` on 2026-12-08 via `/SPEC_updateDetailDesign` — resolved `DD-REV-01` (Option A visible `When / Where / Why` guidance in both templates + `TP-26..27`), `DD-REV-02` (narrowed `TP-24` to isolated mutated-fixture failure and split live 5-script regression into `TP-28`), and `DD-ADV-01` (advisory split heuristics vs. mandatory post-split invariants); 28 atomic P0 TPs (`TP-01..TP-28`), `0 QUESTION`.
- **Detail-design review:** Re-review `PASS` on 2026-12-08 (`severity: advisory`; `DD-REV-01..02` & `DD-ADV-01` resolved, `9/9` ACs `PASS`, advisory `DD-ADV-02` recorded for pre-existing regression TCs `TC-17`, `TC-24`, `TC-25`, `TC-28`).
- **Test skeletons:** 28 P0 comment-only skeletons (`US-261206.214402-TC-01..TC-28`) designed on 2026-12-08 via `/SPEC_designTests` in `slashCommands/tests/arch_template_view_package_contract.sh` + companion `arch_template_view_package_contract_readme.md`; `discovery_ledger` reconciled (`DESIGNED 28 / GAP 0`); `TEST_reviewFuncTestsSkeleton = PASS` (`severity: advisory`, `ready_for_implementation = yes`, advisories `SKEL-ADV-01..03`).
- **Test implementation (RED):** All 28 four-phase POSIX shell TCs (`TC-01..TC-28`) implemented via `/SPEC_implTests` with valid semantic RED (`SUMMARY: passed=4 failed=24`, `fail_keypoints=24`, `broken_tcs=0`; `TC-17`, `TC-24`, `TC-25`, `TC-28` pre-existing `🟢 GREEN` per `DD-ADV-02`); pre-code `/SPEC_reviewImplTests` returned `PASS` on 2026-12-17 (`severity: advisory`, `BIDIRECTIONAL_TRACE_PARITY=EXACT_MATCH_28`, `PHASE_AUDIT: total_fns=28 violations=0`, `IMPL-ADV-01..02`).
- **Product implementation & post-code reviews (GREEN):** Candidate A changes delivered across `README_ArchDesignTemplate.md`, `README_Template.md`, `SPEC_{take,update,review}ArchDesign.md`, and `scripts/test_readme_templates.sh` via `/SPEC_implProductCodes` (`1` of `3` bounded correction attempts; `SUMMARY: passed=28 failed=0`, `69/69` `VERIFY_KEYPOINT`s, all 6 repo validators `PASS`, `HYGIENE_ISSUES=0`, zero out-of-scope edits); `/SPEC_reviewProductCodes` returned `PASS` (`PROD-ADV-01..02`) and post-code `/SPEC_reviewImplTests` returned `PASS` on 2026-12-17 (`test-case-with-readme` refreshed).
- **Pre-close commit:** `2ca2d5f` (`feat/refine-arch-template-view-package`, 14 story-span files).
- **Closure:** Story and paired tasks moved from `doingUS/` to `doneUS/` on 2026-12-17; story-specific links normalized to `doneUS/`; all 9 P0 ACs marked `done` in `README_UserStories.md`.
- **Post-close commit:** Pending (`/SPEC_commitStoryWorks` with `commit_checkpoint = post_close`).
- **Merge:** Pending (`/SPEC_mergeWorks` to integrate `feat/refine-arch-template-view-package` into `main`).
- **Next step:** `SPEC_commitStoryWorks` (`post_close`), then `SPEC_mergeWorks`.

---

## Story Statement

**As a** CaTDD maintainer and architecture author,
**I want** `README_ArchDesignTemplate.md`, `README_Template.md`, and the coupled `SPEC_takeArchDesign` / `SPEC_updateArchDesign` / `SPEC_reviewArchDesign` commands to replace hardcoded C4-only architecture views with a view-set-neutral stakeholder/concern selection model (including a five-view-set pros/cons/applicable-scope comparison with C4 as recommended starter for ordinary software-centric systems), standardized view packets (inline default with complexity-based linked-file split), explicit `N/A because ...` / `TBD by ...` placeholder discipline, unified cross-view element correspondence, and a two-tier documentation roadmap,
**So that** architecture documents produced through CaTDD remain fit for purpose across diverse system domains without notation ambiguity, missing cross-view mappings, duplicated DetailDesign contracts, or template-versus-command drift.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Candidate A confirmed by developer: `README_ArchDesignTemplate.md`, `README_Template.md`, `SPEC_{take,update,review}ArchDesign.md`, and template/contract tests; `methodPrompts/`, installer/adapters, and sibling `DocSwArch` issues explicitly out of scope. |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Concrete template sections, view-set comparison table, view-packet required fields, placeholder syntax (`N/A because ...`, `TBD by <owner/date or milestone>`), unified correspondence table, two-tier roadmap columns, command review gates, and contract test assertions. |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | `EX-01..EX-06`, `CEX-01..CEX-05`, 5 Typical + 2 Edge + 1 Misuse + 1 Fault CaTDD-ACs covering C4 starter, non-C4 selection, split view packets, `verification_only` scope, blank-section misuse, and contract drift. |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every AC traces to explicit `EX-*`/`CEX-*` and `RULE-*` rows grounded in the imported issue, *Documenting Software Architectures* (2e), repo inspection, and BRAINSTORM developer decisions. |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Compatibility with `scripts/test_readme_templates.sh`, `slashCommands/tests/product_requirements_contract.sh` (`verification_only` + `C4` check), `scripts/test_documentation_contract.sh`, and sibling `20261206` pending issues are explicitly tracked. |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | Defined in `## Story Completion Conditions (EPIC E3.4)` below. |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | `US-catddMaintainer-refineArchTemplateViewPackage` / `US-261206.214402` (`2026-12-06T21:44:02+08:00`) registered in `README_UserStories.md`; all 9 ACs use category-qualified IDs. |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | All 5 BRAINSTORM clarification questions (scope, C4 + pros/cons/scope, packaging, roadmap placement `3b`, correspondence format `4a`, view-set list, `methodPrompts/` boundary) answered by developer. |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | Keeps tightly coupled templates and `SPEC_*ArchDesign` commands atomic while deferring behavior semantics, view refinement/descriptive completeness, and provided/required interfaces to their existing sibling issues. |
| Ready decision | Stage 1 Sufficiency Gate | Ready | Complete, bounded, source-backed, zero open blocking questions, and directly verifiable via source-contract tests. |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 8 | Upgrades CaTDD's core architecture specification template and commands with industry-standard Views-and-Beyond discipline so architecture specs scale beyond ordinary C4 web apps into embedded, media, and multi-viewpoint systems. |
| User Value | 8 | Gives developers, architects, reviewers, and CodeAgents explicit guidance on choosing view sets, authoring readable view packets, tracing elements across views, and navigating SPEC docs by reader/question. |
| Cost / Effort | 5 | Scoped cleanly to two templates, three `SPEC_*ArchDesign` commands, and repository template/contract tests; no runtime code, installer changes, or `methodPrompts/` edits. |
| Risk / Complexity | 4 | Main risk is breaking existing assertions in `scripts/test_readme_templates.sh` or `slashCommands/tests/product_requirements_contract.sh`, which are local and immediately checkable. |

**Priority Score:** (8 + 8) / (5 + 4) = **1.78** | **Priority:** P1

---

## Mode Decision

| Decision | Value | Rationale |
| --- | --- | --- |
| `analysis_mode` | `BRAINSTORM` | Default mode applied; the imported issue explicitly contained 4 open clarification questions plus a scope-alignment choice between template-only and template+commands. |
| `analysis_depth` | `detailed` | Spans architecture templates, overview template, three architecture lifecycle commands, and existing contract test invariants. |
| `execution_mode` | `manualMode` | Executed interactively with the developer in the current SpecCoding session. |
| Clarification outcome | Resolved | Developer chose Candidate A, `1a` (C4 as recommended starter + 5 view sets with pros/cons/scope), `2a` (inline view packets + complexity split rule), `3b` (two-tier documentation roadmap across `README_Template.md` and `README_ArchDesignTemplate.md`), `4a` (unified correspondence table + optional pairwise), and confirmed `methodPrompts/` stays out of scope. |
| Story-shape decision | One atomic story (Candidate A) | Templates and `SPEC_{take,update,review}ArchDesign.md` must move together; changing only the template would leave `SPEC_takeArchDesign` and `SPEC_reviewArchDesign` contradicting the template by demanding C4-only views. |

---

## Issue Analysis & Insights

### Evidence Inventory

| Source | Facts Found | Confidence | Gap |
| --- | --- | --- | --- |
| `.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md` (citing *Documenting Software Architectures*, 2e, pp. 36-45, 315-396) | Captures 9 expected refinements: view-set neutrality, stakeholder/concern/view depth & exclusion matrix, C4 as candidate view set, standardized view packets, `N/A because ...` / `TBD by ...` placeholder discipline, cross-view correspondence, documentation roadmap, linking rather than duplicating interface/behavior specs, and preserving CaTDD ADR/fitness/review invariants. | high | Initial 4 open clarifications resolved in BRAINSTORM. |
| `slashCommands/templates/README_ArchDesignTemplate.md` | Contains strong CaTDD sections (Core System Concepts & Bounded Contexts, Characteristic Derivation, ASRs, Tactics/Tradeoffs, Quanta, Px-SpecFlow Surface Coverage, Embedded/Media points, ADRs, Fitness Functions, Risks, Usage Example), but hardcodes C4 Level 1/2/3 + Runtime + Deployment under `## Architecture Views` and `## Review Checklist`, with no view-selection matrix, no view-packet template, no placeholder rule, no cross-view correspondence table, and no documentation roadmap. | high | None. |
| `slashCommands/templates/README_Template.md` | Has `## SPEC Docs` table (`File` / `Purpose`) focused on WHAT/WHY and links; currently lacks a compact reader/questions-answered routing index. | high | None. |
| `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` | Explicitly mandate Mermaid-renderable C4-style views in CoT instructions, Builtin Skill Checklist, Output Contract, and Review Checklist; `SPEC_updateArchDesign.md` lacks explicit view-packet/correspondence/roadmap alignment. | high | Must be synchronized with the template in Candidate A. |
| `scripts/test_readme_templates.sh` | Asserts exact section headings in `README_ArchDesignTemplate.md` (`Core System Concepts & Bounded Contexts`, `Architecture Characteristic Derivation`, `Architecture Quanta`, `Gated CaTDD Lenses / Categories`, `Architecture Fitness Functions`, `Verification Route`, `Embedded software`, `digital video/audio`, `Usage Example`) and skill wiring in `SPEC_takeArchDesign` / `SPEC_reviewArchDesign`. | high | All existing assertions must remain GREEN; new assertions needed for view-set selection, view packets, placeholders, correspondence, and roadmaps. |
| `slashCommands/tests/product_requirements_contract.sh` | Lines 1162-1165 assert `SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` contain `architecture_scope`, `verification_only`, `product`, and `C4`. | high | `verification_only` conflict guard must keep its semantics and wording compatible with this check. |
| `methodPrompts/**` search | Zero C4 hardcoding exists in `methodPrompts/`; `CaTDD_methodPrompt-testPointDiscovery.md` already describes viewpoints in a view-set-neutral way. | high | Confirmed out of scope by developer. |
| Sibling `pendingNews/20261206-*` issues | Three sibling issues from the same book cover (1) behavior documentation & temporal interaction semantics, (2) view refinement & descriptive completeness, and (3) provided vs. required interface contracts in `README_DetailDesignTemplate.md`. | high | Explicitly kept in Non-goals to avoid overlapping work. |

### Observed vs Expected Delta

| Area | Observed | Expected |
| --- | --- | --- |
| View-set structure | `README_ArchDesignTemplate.md` fixes C4 Level 1/2/3 + Runtime + Deployment as the organizing view structure; `SPEC_takeArchDesign` and `SPEC_reviewArchDesign` enforce C4-style views by default. | Outer template and commands are view-set-neutral; a stakeholder/concern/view candidate matrix records depth (`none`/`overview`/`moderate`/`detailed`) and excluded-view rationale; a 5-view-set comparison table lists pros, cons, and applicable scope with C4 as recommended starter for ordinary software-centric systems. |
| Per-view structure | Each view is a bare Mermaid block with no audience, notation key, catalog, context, interface/behavior links, variability guide, or rationale. | Every selected view uses a standardized view packet (inline by default, with an explicit complexity-based split rule to linked view-packet files). |
| Missing/unknown info | Omitted sections or unknown values have no standard marker and are often left blank or silently dropped. | Omitted view sections MUST use `N/A because ...`; unknown facts MUST use `TBD by <owner/date or milestone>`. |
| Cross-view mapping | `Inter-View Consistency Checks` checks semantic agreement at check-row level without mapping element identities across views. | A unified cross-view element correspondence table maps canonical concept/module, runtime element, deployment/install unit, and other selected view elements, with optional pairwise tables for complex many-to-many relations. |
| Reader navigation | No documentation roadmap guides readers from their role and question to specific view packets or SPEC docs. | Two-tier roadmap (`3b`): compact reader/questions-answered index column in `README_Template.md` `## SPEC Docs`, plus detailed Architecture Documentation Roadmap in `README_ArchDesignTemplate.md`. |
| Interface/behavior ownership | Risk of duplicating interface signatures or behavior traces inside architecture views. | View packets explicitly link to authoritative `README_DetailDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` / `README_StateDesign.md` surfaces instead of duplicating detail. |

### Root-Cause Hypotheses and Disconfirming Checks

| # | Hypothesis | Confidence | Disconfirming Check |
| --- | --- | --- | --- |
| 1 | `README_ArchDesignTemplate.md` was originally bootstrapped around C4 diagrams as a convenient Mermaid shorthand, coupling the outer document structure to one notation/view set before stakeholder-driven view selection was formalized. | high | Inspect `README_ArchDesignTemplate.md` lines 111-155 and `SPEC_takeArchDesign.md` lines 15, 98: both name C4 Level 1-3 directly without a view-selection gate. |
| 2 | Without a mandatory view-packet schema (notation key, element/relation catalog, context, rationale) and explicit `N/A`/`TBD` markers, AI-generated Mermaid diagrams silently hide ambiguous box/arrow semantics and unverified omissions. | high | Compare existing Mermaid blocks in `README_ArchDesignTemplate.md` against the Views-and-Beyond view-packet template (pp. 337-355). |
| 3 | Updating only `README_ArchDesignTemplate.md` without updating `SPEC_{take,update,review}ArchDesign.md` would create an immediate contract conflict where commands still enforce C4-only views and ignore view-packet/correspondence/roadmap review gates. | high | Inspect `SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` checklists: both explicitly check for C4-style views and omit view-packet / correspondence / roadmap gates. |

### Affected Users and Surfaces

- CaTDD maintainers maintaining portable SpecCoding templates and `Px-SpecFlow` commands.
- Architects and developers authoring `README_ArchDesign.md` and project-root `README.md` via `SPEC_takeArchDesign` and `SPEC_updateArchDesign`.
- Reviewers and CodeAgents gating architecture quality via `SPEC_reviewArchDesign`.
- Project newcomers, integrators, QA engineers, and operators navigating SPEC documentation via the two-tier documentation roadmap.
- Maintainers running `scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh`, `scripts/test_slashcommands_complete.sh`, and `slashCommands/tests/product_requirements_contract.sh`.

### Hidden Assumptions and Implied Requirements

- Existing CaTDD architecture sections (`Core System Concepts & Bounded Contexts`, `Module Context`, `Consuming-System Context`, `Architecture Characteristic Derivation`, `Architecturally Significant Requirements`, `Tactics and Tradeoffs`, `Architecture Quanta`, `Px-SpecFlow Architecture-Oriented Coverage`, `Module Boundaries`, `Dependencies`, `Data Flow`, `Inter-View Consistency Checks`, `Embedded and Digital Media Architecture Points`, `Key Decisions`, `Architecture Fitness Functions`, `Risks and Constraints`, `Usage Example`, `Review Checklist`) MUST be preserved and integrated cleanly rather than replaced.
- `README_Template.md` MUST preserve its `WHAT`/`WHY` ownership rule (`## Maintenance Rule`); adding a compact reader/questions-answered column to `## SPEC Docs` MUST stay file-level and never duplicate view-packet internals owned by `README_ArchDesignTemplate.md`.
- `SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` MUST preserve the `architecture_scope: verification_only` conflict guard and keep `slashCommands/tests/product_requirements_contract.sh` passing (including its `C4` token check in the `verification_only` guard).
- Any Markdown links added inside `slashCommands/**` MUST obey `scripts/test_documentation_contract.sh` link-label hygiene (no `.md` in link text, no path-as-label, no ambiguous duplicate labels).
- No inline HTML tags (`<br>`, etc.) in Markdown tables so documentation stays clean and lint-safe.

### Insight Map

| Insight Type | Insight | Confidence | Acceptance Destination |
| --- | --- | --- | --- |
| Requirement | View selection must precede diagramming: outer template must be view-set-neutral, compare 5 candidate view sets with pros/cons/applicable scope (C4 as recommended starter for ordinary software-centric systems), and record depth + excluded-view rationale per stakeholder/concern. | high | `AC-Typical-01`, `AC-Edge-01` |
| Requirement | Every selected view needs a complete view packet (purpose/audience, primary presentation, notation key, element/relation catalog, context, interface/behavior links, variability guide, rationale) with inline default and explicit complexity-based split rule. | high | `AC-Typical-02`, `AC-Edge-01`, `AC-Misuse-01` |
| Architecture/design | `N/A because ...` and `TBD by <owner/date or milestone>` eliminate silent omissions; a unified cross-view element correspondence table (plus optional pairwise tables) makes cross-view traceability explicit. | high | `AC-Typical-03`, `AC-Edge-02`, `AC-Misuse-01` |
| Architecture/design | Two-tier documentation roadmap (`3b`) lets readers route from project root `README.md` to the right SPEC doc, and from `README_ArchDesign.md` to the right view packet without duplicating view details at project root. | high | `AC-Typical-04` |
| Process | `SPEC_takeArchDesign`, `SPEC_updateArchDesign`, and `SPEC_reviewArchDesign` must be updated atomically with the templates to prevent template-versus-command contradiction. | high | `AC-Typical-05`, `AC-Fault-01` |
| Test | Contract tests must verify both the new template/command contracts and zero regressions across existing `test_readme_templates.sh`, `product_requirements_contract.sh`, and `test_documentation_contract.sh`. | high | `AC-Typical-05`, `AC-Edge-02`, `AC-Fault-01` |
| Risk | Overlapping with sibling `DocSwArch` issues (behavior temporal semantics, view refinement/descriptive completeness, DetailDesign provided/required interfaces) would bloat this story. | high | `Non-goals` & `Sub-UserStory Candidates` |

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-refineArchTemplateViewPackage` | Refine architecture template, overview SPEC index, and `SPEC_*ArchDesign` commands with view-set selection, view packets, correspondence, and two-tier roadmap | Imported issue + BRAINSTORM decisions |
| Blue Rule | `RULE-01` | The outer `README_ArchDesignTemplate.md` structure MUST be view-set-neutral; no single view set may be hardcoded as the only valid view structure. | Expected Behavior #1 |
| Blue Rule | `RULE-02` | Before drafting views, architecture authoring MUST record a stakeholder/concern/view candidate matrix specifying required depth (`none`, `overview`, `moderate`, or `detailed`) and explicit excluded-view rationale. | Expected Behavior #2 |
| Blue Rule | `RULE-03` | The template MUST include a candidate view-set comparison table documenting **pros, cons, and applicable scope** for five view sets: **C4** (recommended starter for ordinary software-centric systems), **Views & Beyond (Module / C&C / Allocation)**, **Rozanski & Woods Viewpoints**, **Kruchten 4+1**, and **Embedded / Digital-Media Pipeline-Hardware-RTOS**. | Expected Behavior #3 + Developer decision `1a` |
| Blue Rule | `RULE-04` | Every selected view MUST be packaged as a view packet containing: purpose & intended readers, primary presentation, notation key (element and relationship semantics), element & relationship catalog, context, links to authoritative interface/behavior DetailDesign or VerifyDesign surfaces, variability guide (when variation points exist), and rationale. | Expected Behavior #4 |
| Blue Rule | `RULE-05` | View packets MUST default to inline sections inside `README_ArchDesign.md`, with an explicit complexity-based split rule allowing linked external view-packet files when single-file length or team ownership warrants splitting. | Developer decision `2a` |
| Blue Rule | `RULE-06` | Omitted view sections MUST be marked `N/A because <reason>`, and unknown architecture information MUST be marked `TBD by <owner/date or milestone>`; silent blank sections are forbidden. | Expected Behavior #5 |
| Blue Rule | `RULE-07` | Architecture views MUST maintain a unified cross-view element correspondence table mapping canonical concept/module, runtime component, deployment/install unit, and other selected view elements, and MAY add supplementary pairwise mapping tables for complex many-to-many mappings. | Expected Behavior #6 + Developer decision `4a` |
| Blue Rule | `RULE-08` | Interface and behavior specifications MUST be linked to their authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` surfaces rather than duplicated inside architecture view packets. | Expected Behavior #8 |
| Blue Rule | `RULE-09` | Documentation navigation uses a two-tier roadmap (`3b`): `README_Template.md` `## SPEC Docs` carries a compact file-level reader/questions-answered index without breaking `README.md` WHAT/WHY focus, while `README_ArchDesignTemplate.md` carries the detailed Architecture Documentation Roadmap mapping reader roles and questions to view packets and SPEC docs. | Expected Behavior #7 + Developer decision `3b` |
| Blue Rule | `RULE-10` | `SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, and `SPEC_reviewArchDesign.md` MUST align with the refined templates while preserving existing CaTDD architecture sections, ADR/fitness/review-gate contracts, and the `architecture_scope: verification_only` guard. | Expected Behavior #9 + Candidate A |
| Blue Rule | `RULE-11` | `methodPrompts/`, installer/adapter regeneration, and the three sibling `20261206` `DocSwArch` issues remain out of scope for this story. | Developer confirmation + scope discipline |
| Green Example | `EX-01` | Ordinary SaaS/CLI software project selects C4 from the 5-view-set comparison table as starter, sets Context=`overview`, Container=`moderate`, Component=`detailed`, Runtime=`moderate`, Deployment=`overview`, and records why an Allocation-work-assignment view is `none` (`N/A because single small team`). | `AC-Typical-01`, `AC-Typical-05` |
| Green Example | `EX-02` | Embedded media pipeline project selects Embedded/Digital-Media Pipeline-Hardware-RTOS + Views & Beyond Allocation views instead of C4, justifies why C4 Container is `none`, and authors inline view packets with explicit notation keys (solid arrow = DMA ring transfer, dashed arrow = control IPC) and element catalogs. | `AC-Typical-01`, `AC-Typical-02`, `AC-Edge-01` |
| Green Example | `EX-03` | A view packet has no variation points yet and an unresolved cluster-sizing limit: the author marks Variability Guide as `N/A because single static deployment profile in v1` and records the sizing cell as `TBD by InfraLead / 2026-12-20`, while linking detailed API signatures to `README_DetailDesign.md`. | `AC-Typical-02`, `AC-Typical-03` |
| Green Example | `EX-04` | Unified cross-view correspondence table maps `PaymentRouter` (module) <-> `checkout-worker` (runtime process) <-> `k8s-checkout-deploy` (deployment unit) <-> `Q-02` (quantum); for a complex many-to-many media graph, the author adds an optional pairwise Module-to-Task table beneath it. | `AC-Typical-03`, `AC-Edge-02` |
| Green Example | `EX-05` | A new operator opens project-root `README.md` `## SPEC Docs`, sees which SPEC doc answers deployment/recovery questions, follows the link to `README_ArchDesign.md`, and uses its Architecture Documentation Roadmap to jump directly to View Packet `V-03 (Deployment)` and `README_DiagnosisDesign.md`. | `AC-Typical-04` |
| Green Example | `EX-06` | A large multi-team platform triggers the complexity split rule, stores view packets in linked `docs/arch/view-V01-*.md` files referenced from `README_ArchDesign.md`, and passes `SPEC_reviewArchDesign`; separately, a verification-only story runs `SPEC_takeArchDesign` with `architecture_scope: verification_only` and updates only `README_ArchVerifyDesign.md` without product view packets. | `AC-Typical-05`, `AC-Edge-01`, `AC-Edge-02` |
| Green Counter-Example | `CEX-01` | Template or `SPEC_takeArchDesign` mandates C4 Level 1/2/3 without stakeholder/concern selection or rejects a justified non-C4 view set. | `AC-Misuse-01`, `AC-Fault-01` |
| Green Counter-Example | `CEX-02` | A view packet contains a Mermaid diagram with unlabeled arrows, no notation key, and no element/relationship catalog. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-03` | An author leaves Variability Guide blank instead of `N/A because ...`, or writes bare `TBD` with no owner/date/milestone. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-04` | An architecture view packet copies full REST JSON schemas and state transition tables from `README_DetailDesign.md` / `README_StateDesign.md` instead of linking to them. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-05` | Template refinement removes or renames an existing heading checked by `scripts/test_readme_templates.sh`, breaks `product_requirements_contract.sh` (`verification_only` + `C4` guard), or modifies `methodPrompts/` outside story scope. | `AC-Fault-01` |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
    S[Stakeholders and Concerns] --> M[View-Set Selection Matrix plus 5-View-Set Pros-Cons-Scope Table]
    M --> D{Selected View Depth}
    D -- none --> EX[Record Excluded-View Rationale: N/A because ...]
    D -- overview / moderate / detailed --> P{Packaging Complexity}
    P -- default --> IN[Inline View Packet in README_ArchDesign.md]
    P -- complex multi-view --> SP[Linked External View-Packet Files]
    IN --> VP[View Packet: Purpose, Presentation, Notation Key, Catalog, Context, Detail/Verify Links, Variability, Rationale]
    SP --> VP
    VP --> PL[Apply Placeholder Discipline: N/A because ... / TBD by owner-date]
    PL --> COR[Unified Cross-View Element Correspondence plus Optional Pairwise Tables]
    COR --> RM[Two-Tier Documentation Roadmap: README.md SPEC Index + README_ArchDesign.md Roadmap]
    RM --> REV[SPEC_reviewArchDesign Gate]
    REV -- PASS --> NEXT[SPEC_takeDetailDesign]
    REV -- REVISE --> UPD[SPEC_updateArchDesign]
    UPD --> REV
    REV -- ASK --> DEV[Developer Clarification]
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | `architecture_scope: verification_only` bypasses product `README_ArchDesign.md` view-packet authoring. | Resolved (`RULE-10`, `AC-Edge-02`): `verification_only` routes directly to `README_ArchVerifyDesign.md` without product view packets or C4 views. |
| 2 | Multi-file split view packets could drift from the main `README_ArchDesign.md` correspondence table and roadmap. | Resolved (`RULE-05`, `RULE-07`, `AC-Edge-01`): `README_ArchDesign.md` remains the authoritative index owning the view-selection matrix, unified correspondence table, and roadmap that link to each split view-packet file. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Imported architecture refinement issue | input | Markdown issue | yes | `.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md` | Developer / `SPEC_importIssue` | Story analysis & design | Preserves source book references and BRAINSTORM Chat History |
| Candidate view-set comparison table | output | Markdown table in `README_ArchDesignTemplate.md` | yes | 5 view sets (C4 starter, Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded/Digital-Media) with pros, cons, applicable scope | `README_ArchDesignTemplate.md` | Architects, `SPEC_takeArchDesign` | Must present C4 as recommended starter for ordinary software-centric systems without forcing it |
| Stakeholder/concern/view candidate matrix | output | Markdown table in `README_ArchDesignTemplate.md` | yes | Depth enum: `none`, `overview`, `moderate`, `detailed`; excluded-view rationale required when `none` | `SPEC_takeArchDesign` / author | `SPEC_reviewArchDesign` | Every stakeholder concern maps to selected views or explicit exclusion |
| Standardized view packet | output | Markdown section (inline default) or linked Markdown file (complex split) | yes (for every non-`none` view) | 8 required elements: purpose & readers, primary presentation, notation key, element/relation catalog, context, interface/behavior links, variability guide, rationale | `SPEC_takeArchDesign` / `SPEC_updateArchDesign` | `SPEC_reviewArchDesign`, readers | Missing fields MUST use `N/A because ...`; unknown facts MUST use `TBD by <owner/date or milestone>` |
| Cross-view correspondence table | output | Unified Markdown table (+ optional pairwise tables) | yes (when >=2 views selected) | Maps canonical concept/module <-> runtime element <-> deployment/install unit <-> other selected views | `SPEC_takeArchDesign` / `SPEC_updateArchDesign` | `SPEC_reviewArchDesign`, `SPEC_takeDetailDesign` | Element names agree across selected views |
| Two-tier documentation roadmap | output | Compact file-level column in `README_Template.md` + detailed table in `README_ArchDesignTemplate.md` | yes | Reader role + questions answered -> SPEC file (`README_Template.md`) or view packet / SPEC doc (`README_ArchDesignTemplate.md`) | Template & authoring commands | Project readers, reviewers | `README_Template.md` stays file-level WHAT/WHY + routing; no view-packet duplication |
| Aligned architecture slash commands | output | Markdown command specs | yes | `slashCommands/commands/Px-SpecFlow/SPEC_{take,update,review}ArchDesign.md` | Maintainer | CodeAgents, `Px-SpecFlow` | Preserve `architecture_scope: verification_only` and existing review-gate contracts |
| Template & command contract tests | output | Shell contract assertions | yes | `scripts/test_readme_templates.sh` + local/repo contract checks | Maintainer | CI / validation surface | Must pass alongside `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, and `product_requirements_contract.sh` |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261206.214402-AC-Typical-01: View-Set-Neutral Selection Matrix and Five-View-Set Comparison Table

- **FROM**
  - **Example:** `EX-01`, `EX-02`
  - **Rule:** `RULE-01`, `RULE-02`, `RULE-03`
- **GIVEN** `slashCommands/templates/README_ArchDesignTemplate.md`
- **WHEN** the architecture template is refined for stakeholder-driven view selection
- **THEN** the outer template structure `MUST` be view-set-neutral; it `MUST` provide a stakeholder/concern/view candidate matrix recording selected views, required depth (`none`, `overview`, `moderate`, or `detailed`), and excluded-view rationale; and it `MUST` include a candidate view-set comparison table documenting pros, cons, and applicable scope for C4 (recommended starter for ordinary software-centric systems), Views & Beyond (Module / C&C / Allocation), Rozanski & Woods Viewpoints, Kruchten 4+1, and Embedded / Digital-Media Pipeline-Hardware-RTOS
- **COUNTER** Hardcoding C4 Level 1/2/3 as the template's sole organizing view structure, or omitting view-set pros/cons/applicable scope, depth levels, or excluded-view rationale, `MUST NOT` pass

**Open Questions:** None

#### US-261206.214402-AC-Typical-02: Standardized View-Packet Structure and Inline-Default Packaging Rule

- **FROM**
  - **Example:** `EX-02`, `EX-03`
  - **Rule:** `RULE-04`, `RULE-05`, `RULE-08`
- **GIVEN** a selected architecture view in `slashCommands/templates/README_ArchDesignTemplate.md`
- **WHEN** an architecture author instantiates view documentation from the template
- **THEN** the template `MUST` define a standardized view packet containing purpose and intended readers, primary presentation, notation key with explicit element and relationship semantics, element and relationship catalog, context, links to authoritative interface and behavior DetailDesign/VerifyDesign surfaces instead of duplicating them, variability guide when variation points exist, and rationale; view packets `MUST` default to inline sections in `README_ArchDesign.md` with an explicit complexity-based rule allowing split linked view-packet files
- **COUNTER** Bare diagram sections lacking notation key/catalog/rationale, mandatory multi-file boilerplate for simple systems, or duplicating authoritative `README_DetailDesign.md` interface/behavior specs inside architecture view packets `MUST NOT` pass

**Open Questions:** None

#### US-261206.214402-AC-Typical-03: Placeholder Discipline and Unified Cross-View Element Correspondence

- **FROM**
  - **Example:** `EX-03`, `EX-04`
  - **Rule:** `RULE-06`, `RULE-07`
- **GIVEN** an architecture document with multiple selected views and optional or not-yet-resolved sections
- **WHEN** the author populates views and cross-view mappings using `README_ArchDesignTemplate.md`
- **THEN** omitted view sections `MUST` be marked `N/A because <reason>` and unknown architecture information `MUST` be marked `TBD by <owner/date or milestone>` rather than left blank; and the template `MUST` provide a unified cross-view element correspondence table mapping canonical concept/module, runtime component, deployment/install unit, and other selected views, with optional pairwise tables permitted for complex many-to-many mappings
- **COUNTER** Silent blank template cells, unowned bare `TBD` placeholders without owner/date/milestone, or views that rely only on high-level consistency prose without element-level correspondence `MUST NOT` pass

**Open Questions:** None

#### US-261206.214402-AC-Typical-04: Two-Tier Documentation Roadmap Across Overview and Architecture Templates

- **FROM**
  - **Example:** `EX-05`
  - **Rule:** `RULE-09`
- **GIVEN** `slashCommands/templates/README_Template.md` and `slashCommands/templates/README_ArchDesignTemplate.md`
- **WHEN** documentation navigation guidance is added across both templates
- **THEN** `README_Template.md` `## SPEC Docs` `MUST` add a compact file-level reader/questions-answered index column while keeping `README.md` focused on WHAT/WHY, ownership, public behavior, and links, and `README_ArchDesignTemplate.md` `MUST` provide the detailed Architecture Documentation Roadmap mapping reader roles and questions to specific view packets and SPEC design documents
- **COUNTER** Duplicating view-packet internals inside `README_Template.md`, breaking the `README.md` WHAT/WHY maintenance boundary, or omitting either roadmap tier `MUST NOT` pass

**Open Questions:** None

#### US-261206.214402-AC-Typical-05: Synchronize `SPEC_*ArchDesign` Commands and Preserve Existing CaTDD Contracts

- **FROM**
  - **Example:** `EX-01`, `EX-02`, `EX-06`
  - **Rule:** `RULE-01`, `RULE-04`, `RULE-06`, `RULE-07`, `RULE-09`, `RULE-10`
- **GIVEN** `SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, `SPEC_reviewArchDesign.md`, both templates, and repository contract tests
- **WHEN** the architecture template and command refinement is complete
- **THEN** all three `SPEC_*ArchDesign` commands `MUST` align authoring, revision, and review gates with view-set selection, view packets, `N/A because ...` / `TBD by ...` placeholder discipline, unified cross-view correspondence, and documentation roadmap rules; existing CaTDD traceability, Core System Concepts & Bounded Contexts, Characteristic Derivation, ASRs, Tactics/Tradeoffs, Quanta, Px-SpecFlow Surface Coverage, Embedded/Digital-Media points, ADRs, Fitness Functions, Risks, and `Usage Example` sections `MUST` remain intact and verified by automated template and contract checks
- **COUNTER** Leaving `SPEC_takeArchDesign` or `SPEC_reviewArchDesign` enforcing C4-only views, dropping existing CaTDD sections checked by `scripts/test_readme_templates.sh`, or shipping unverified template/command edits `MUST NOT` pass

**Open Questions:** None

### Edge (ValidFunc)

#### US-261206.214402-AC-Edge-01: Accept Justified Non-C4 View Sets and Linked Multi-File View Packets

- **FROM**
  - **Example:** `EX-02`, `EX-06`
  - **Rule:** `RULE-02`, `RULE-03`, `RULE-05`
- **GIVEN** a project whose stakeholders and concerns select a non-C4 view set (such as Views & Beyond Module/C&C/Allocation or Embedded/Digital-Media Pipeline-Hardware-RTOS) or split complex view packets into linked external files referenced from `README_ArchDesign.md`
- **WHEN** the architecture is authored via `SPEC_takeArchDesign` and reviewed via `SPEC_reviewArchDesign`
- **THEN** the commands `MUST` accept the non-C4 view set and linked view-packet files whenever the selection matrix records depth and excluded-view rationale, each linked packet satisfies the required view-packet structure, and `README_ArchDesign.md` maintains the unified correspondence table and documentation roadmap
- **COUNTER** Rejecting a valid non-C4 architecture or linked view-packet layout solely because it does not use inline C4 Level 1/2/3 diagrams `MUST NOT` occur

**Open Questions:** None

#### US-261206.214402-AC-Edge-02: Preserve `verification_only` Scope Guard and Optional Pairwise Mapping Tables

- **FROM**
  - **Example:** `EX-04`, `EX-06`
  - **Rule:** `RULE-07`, `RULE-10`
- **GIVEN** an invocation of `SPEC_takeArchDesign` or `SPEC_reviewArchDesign` with `architecture_scope: verification_only`, or a complex product architecture requiring pairwise cross-view mappings
- **WHEN** scope guards or cross-view correspondence checks run
- **THEN** `architecture_scope: verification_only` `MUST` remain scoped strictly to `README_ArchVerifyDesign.md` without requiring product C4 views, view packets, or `README_ArchDesign.md` (preserving `slashCommands/tests/product_requirements_contract.sh` compatibility), and complex product architectures `MAY` supplement the unified correspondence table with explicit pairwise mapping tables
- **COUNTER** Forcing product view-packet checks under `verification_only`, breaking the `product_requirements_contract.sh` guard check, or forbidding supplementary pairwise mapping tables `MUST NOT` occur

**Open Questions:** None

### Misuse (InvalidFunc)

#### US-261206.214402-AC-Misuse-01: Reject Unjustified C4 Defaulting, Silent Blanks, Notationless Views, or Duplicated Detail Specs

- **FROM**
  - **Example:** `CEX-01`, `CEX-02`, `CEX-03`, `CEX-04`
  - **Rule:** `RULE-01`, `RULE-04`, `RULE-06`, `RULE-08`
- **GIVEN** an architecture document or draft that hardcodes C4 without stakeholder/concern selection, omits a selected view packet's notation key or element/relationship catalog, leaves omitted/unknown fields blank instead of `N/A because ...` / `TBD by <owner/date or milestone>`, or duplicates authoritative `README_DetailDesign.md` interface/behavior definitions instead of linking to them
- **WHEN** `SPEC_reviewArchDesign` evaluates the architecture artifact
- **THEN** `SPEC_reviewArchDesign` `MUST` return `review_verdict = REVISE` with `rework_route = SPEC_updateArchDesign`, citing the offending section and the concrete pass condition
- **COUNTER** A view packet that explicitly records `N/A because ...` for inapplicable sections, `TBD by <owner/date or milestone>` for open architecture unknowns, a clear notation key and catalog, and links to authoritative DetailDesign/VerifyDesign docs remains eligible for `PASS`

**Open Questions:** None

### Fault (InvalidFunc)

#### US-261206.214402-AC-Fault-01: Block Completion on Template/Command Drift, Broken Repository Checks, or Scope Violation

- **FROM**
  - **Example:** `CEX-01`, `CEX-05`
  - **Rule:** `RULE-10`, `RULE-11`
- **GIVEN** an implementation attempt where `README_ArchDesignTemplate.md`, `README_Template.md`, and `SPEC_{take,update,review}ArchDesign.md` disagree on view-set neutrality, packaging, or roadmap contracts, where `scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh`, `scripts/test_slashcommands_complete.sh`, or `slashCommands/tests/product_requirements_contract.sh` fails, or where edits spill into out-of-scope `methodPrompts/` or sibling `DocSwArch` issue surfaces
- **WHEN** validation or review runs before story closure
- **THEN** verification `MUST` fail observably, identify the drifting file, broken check, or scope violation, preserve prior valid contracts, and block completion until reconciled
- **COUNTER** A synchronized in-scope update to the templates, three `SPEC_*ArchDesign` commands, and contract tests passing all repository validation commands may complete

**Open Questions:** None

TP/TC references are not definitions. Reconcile each TP's owning AC and covering TC rather than inferring links from numeric suffixes; authoritative TP definitions and links stay in verification design.

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `RULE-01` | Outer `README_ArchDesignTemplate.md` structure is view-set-neutral. | Constraint | Replace fixed C4 Level 1/2/3 top-level view headings with generic view-packet slots driven by view selection. |
| `RULE-02` | View selection is driven by stakeholder concerns with explicit depth (`none`, `overview`, `moderate`, `detailed`) and excluded-view rationale. | ActionEnabler | Add a Stakeholder/Concern/View Candidate Selection Matrix before the Architecture Views section. |
| `RULE-03` | Five candidate view sets (C4 starter, Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded/Digital-Media) are compared by pros, cons, and applicable scope. | Fact | Embed a compact candidate view-set comparison table explaining strengths, weaknesses, and applicable domains, noting C4 as recommended starter for ordinary software-centric systems. |
| `RULE-04` | Every selected view uses an 8-element standardized view packet (purpose/readers, primary presentation, notation key, element/relation catalog, context, interface/behavior links, variability guide, rationale). | Constraint | Provide a reusable view-packet template block and enforce it in `SPEC_takeArchDesign` and `SPEC_reviewArchDesign`. |
| `RULE-05` | View packets live inline in `README_ArchDesign.md` by default and split into linked files only when complexity warrants. | ActionEnabler | Document the default inline layout and explicit complexity-based split rule (keeping `README_ArchDesign.md` as index). |
| `RULE-06` | Omitted sections use `N/A because ...`; unknown facts use `TBD by <owner/date or milestone>`. | Constraint | Require explicit markers in the template and fail silent blanks in `SPEC_reviewArchDesign`. |
| `RULE-07` | Cross-view correspondence uses a unified table by default, with optional pairwise tables for complex many-to-many relations. | Constraint | Add a Unified Cross-View Element Correspondence table alongside `Inter-View Consistency Checks` and note optional pairwise tables. |
| `RULE-08` | Architecture views link to authoritative DetailDesign / VerifyDesign / StateDesign interface and behavior docs rather than duplicating them. | Constraint | Include an explicit interface/behavior link slot in each view packet and flag duplication in `SPEC_reviewArchDesign`. |
| `RULE-09` | Documentation navigation uses a two-tier roadmap (`3b`): file-level reader/question index in `README_Template.md` and detailed view-packet/SPEC roadmap in `README_ArchDesignTemplate.md`. | ActionEnabler | Add a compact reader/questions-answered column to `README_Template.md` `## SPEC Docs` and a detailed Architecture Documentation Roadmap section to `README_ArchDesignTemplate.md`. |
| `RULE-10` | `SPEC_{take,update,review}ArchDesign.md` and templates stay synchronized without breaking existing CaTDD sections or `architecture_scope: verification_only`. | Constraint | Update all three commands and extend template/contract tests while keeping existing validation suites GREEN. |
| `RULE-11` | `methodPrompts/`, installer/adapter regeneration, and sibling `20261206` `DocSwArch` issues are outside this story. | Constraint | Enforce strict edit boundary and track sibling/deferred work explicitly. |

**Business Rule Decision:** All rules explicit and confirmed with the developer in BRAINSTORM.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Define behavior documentation and temporal interaction semantics (`pendingNews/20261206-define-behavior-documentation-temporal-interaction-contract-Issue.md`) | P1 Design (`State` / `Interaction`) | Already tracked as a separate sibling issue in `pendingNews/`; covers temporal/state behavior models rather than outer view-package structure. | Keep separate; analyze via its own `SPEC_analyzeIssue` | deferred |
| Define architecture view refinement and descriptive completeness (`pendingNews/20261206-define-view-refinement-descriptive-completeness-Issue.md`) | P1 Design (`Capability` / `Interaction`) | Already tracked as a separate sibling issue in `pendingNews/`; covers decomposition vs. implementation refinement and descriptive completeness rules. | Keep separate; analyze via its own `SPEC_analyzeIssue` | deferred |
| Strengthen provided and required interface documentation (`pendingNews/20261206-refine-interface-provided-required-contract-Issue.md`) | P0 Functional / P1 Design | Already tracked as a separate sibling issue in `pendingNews/`; targets `README_DetailDesignTemplate.md` and `SPEC_*DetailDesign`. | Keep separate; analyze via its own `SPEC_analyzeIssue` | deferred |
| Refresh installed `.catdd/`, Copilot prompts, and Codex skill adapters after template/command changes | P2 Compatibility / Packaging | Packaging/self-install refresh is an operational follow-up once source templates and commands pass review; not part of the portable source-contract repair itself. | Defer to post-merge/install refresh task or `installCaTDD.sh` run | deferred |

**Split Decision:** Keep as one atomic story (Candidate A) for templates + `SPEC_{take,update,review}ArchDesign.md` + contract tests; keep the three sibling `DocSwArch` issues and packaging refresh separate.

---

## Scope

### In scope

- `slashCommands/templates/README_ArchDesignTemplate.md`: view-set-neutral outer structure, 5-view-set pros/cons/applicable-scope comparison table (C4 as recommended starter for ordinary software-centric systems), stakeholder/concern/view candidate selection matrix (depth + excluded-view rationale), standardized 8-element view packet (inline default + complexity-based linked-file split rule), `N/A because ...` / `TBD by <owner/date or milestone>` placeholder discipline, unified cross-view element correspondence table (+ optional pairwise note), detailed Architecture Documentation Roadmap, interface/behavior linking rule, and updated `Review Checklist` & `Usage Example` preserving all existing CaTDD sections.
- `slashCommands/templates/README_Template.md`: add compact file-level reader/questions-answered index column in `## SPEC Docs` while preserving `README.md` WHAT/WHY focus and maintenance rule.
- `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, and `SPEC_reviewArchDesign.md`: align authoring, revision, builtin fallback checklists/gates, review checklists, and worked examples with view-set selection, view packets, placeholder discipline, unified cross-view correspondence, and documentation roadmaps while preserving `architecture_scope: verification_only` and existing review-gate contracts.
- Template and source-contract verification tests (`scripts/test_readme_templates.sh` and/or `slashCommands/tests/` contract tests) covering all 9 P0 ACs without breaking existing repository checks.

### Non-goals

- Modifying `methodPrompts/**` (confirmed out of scope; `methodPrompts/` contains no C4 hardcoding).
- Defining detailed temporal/trace/state behavior semantics (owned by sibling issue `20261206-define-behavior-documentation-temporal-interaction-contract-Issue.md`).
- Defining view refinement lineage or descriptive completeness contracts (owned by sibling issue `20261206-define-view-refinement-descriptive-completeness-Issue.md`).
- Restructuring `README_DetailDesignTemplate.md` for provided vs. required interfaces (owned by sibling issue `20261206-refine-interface-provided-required-contract-Issue.md`).
- Rewriting existing project-root or module `README_ArchDesign.md` instances or `devBooks/` / `refDocs/` documents.
- Regenerating installed `.catdd/` or IDE/agent adapter directories (`.github/prompts/`, `.agents/skills/`) unless explicitly requested in a separate install/refresh step.

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` (source-contract verification of portable templates and `SPEC_*ArchDesign` command contracts) |
| **Required `TestScope` & Environment** | `mockSysRtm` (`testPassOnMock`) via deterministic offline shell contract tests operating on repository files and temporary copies only (no network, LLM runtime, or live IDE host required); `realSysRtm` is `N/A` because the SUT is portable Markdown template and slash-command specification artifacts |
| **Required CaTDD Categories** | Mandatory `P0 Functional` (`Typical`, `Edge`, `Misuse`, `Fault`); `P1`/`P2`/`P3` not required for this documentation/contract refinement |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md`, `slashCommands/templates/README_ArchDesignTemplate.md`, `slashCommands/templates/README_Template.md`, `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, `SPEC_reviewArchDesign.md`, story detail/verify design doc, and executable contract test with companion readme |
| **Not-Done Conditions (`MUST NOT close if`)** | Any of the 9 P0 ACs lacks GREEN test coverage; `scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh`, `scripts/test_slashcommands_complete.sh`, `scripts/check_readme_mirror.sh`, or `slashCommands/tests/product_requirements_contract.sh` fails; any in-scope template/command contradicts another on view-set neutrality, packaging, or roadmap; or `methodPrompts/` / sibling-issue surfaces are unexpectedly mutated |
| **Approved Deferrals** | Sibling `DocSwArch` issues (`behavior-documentation`, `view-refinement`, `provided-required-interface`), `methodPrompts/` changes, and `.catdd/` self-install adapter refresh are explicitly deferred |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | `slashCommands/tests/product_requirements_contract.sh` checks that `SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` contain the literal token `C4` alongside `architecture_scope`, `verification_only`, and `product`. | High | Preserve the `verification_only` guard wording ("without requiring product C4 or view-packet architecture views") and run `sh slashCommands/tests/product_requirements_contract.sh` before closing. |
| 2 | `scripts/test_readme_templates.sh` checks exact headings in `README_ArchDesignTemplate.md` and skill references in `SPEC_takeArchDesign.md` / `SPEC_reviewArchDesign.md`. | High | Keep every existing required heading and skill reference intact; extend `test_readme_templates.sh` (or paired contract test) strictly additively. |
| 3 | Adding a view-set comparison table, selection matrix, view-packet skeleton, unified correspondence table, and detailed roadmap could bloat `README_ArchDesignTemplate.md` and dilute readability for CodeAgents. | Medium | Keep each added table compact, crisp, and copy-instantiable; avoid verbose prose duplication and keep `README_Template.md` strictly file-level (`3b`). |
| 4 | New Markdown links in `slashCommands/**` could fail `scripts/test_documentation_contract.sh` if labels include `.md`, paths, or ambiguous duplicates. | Medium | Follow clean readable link labels and run `bash scripts/test_documentation_contract.sh` on every edit. |
| 5 | Assumption: `SPEC_takeArchDesign`, `SPEC_updateArchDesign`, and `SPEC_reviewArchDesign` have no EN/ZH mirror pairs under `slashCommands/commands/Px-SpecFlow/` (verify during detail design). | Low | Run `bash scripts/check_readme_mirror.sh` during verification to confirm zero mirror drift. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Scope choice: Candidate A (template + aligned `SPEC_{take,update,review}ArchDesign.md` + tests) vs. Candidate B (template only)? | Stage 0.2 ToT comparison | yes | Developer answered: **Candidate A** | answered |
| 2 | C4 positioning and candidate view-set list: C4 as recommended starter (`1a`) vs. equal candidate (`1b`), and which candidate view sets to compare? | Imported issue Open Clarification #1 | yes | Developer answered: **`1a` with each view set's pros, cons, and applicable scope (优缺点和适用范围)** across C4, Views & Beyond, Rozanski & Woods, Kruchten 4+1, and Embedded/Digital-Media | answered |
| 3 | View-packet packaging: inline default + complexity split rule (`2a`) vs. inline only (`2b`)? | Imported issue Open Clarification #2 | yes | Developer answered: **`2a`** (inline default, explicit complexity-based split rule) | answered |
| 4 | Documentation roadmap placement: `README_ArchDesignTemplate.md` only (`3a`) vs. both `README_Template.md` compact index + `README_ArchDesignTemplate.md` detailed roadmap (`3b`)? | Imported issue Open Clarification #3 | yes | Developer answered: **`3b`** | answered |
| 5 | Cross-view correspondence format: unified table + optional pairwise (`4a`) vs. pairwise only (`4b`), and should `methodPrompts/` stay out of scope? | Imported issue Open Clarification #4 + Stage 0.1 evidence | yes | Developer answered: **`4a`** and **`methodPrompts/` stays out of scope** | answered |

**Gate:** All 5 blocking acceptance questions are answered. This story is **READY** for `SPEC_openUserStory`.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-MODAL` | Original issue used `"Should"` in 4 open clarification bullets and `"suitable software-centric systems"` without defining C4's starter role or candidate comparison criteria. | Source issue `Expected Behavior` / `Open Clarification` | Resolved in BRAINSTORM (`1a`, `2a`, `3b`, `4a`); all mandatory CaTDD-AC outcomes use controlled `MUST` / `MUST NOT` / `MAY` vocabulary (`EPIC E1.4`). |
| 2 | `SMELL-BOUND` | Original issue said `"complex projects"` for multi-document view-packet splitting and `"concise documentation roadmap"` without explicit boundary criteria. | Source issue `Expected Behavior` #7 / `Open Clarification` #2 | Resolved in `RULE-05` / `RULE-09`: inline is default, split triggers when single-file length or multi-team view ownership warrants linked files with `README_ArchDesign.md` remaining the master index; `README_Template.md` stays strictly file-level (`## SPEC Docs`) while `README_ArchDesignTemplate.md` owns view-packet routing. Exact split-threshold heuristics will be codified cleanly in detail design without inventing arbitrary hard line-count mandates. |

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md` |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language | `README_UbiLang.md` |
| Sibling pending `DocSwArch` issues (out of scope) | `.catdd/spec/pendingNews/20261206-define-behavior-documentation-temporal-interaction-contract-Issue.md`, `.catdd/spec/pendingNews/20261206-define-view-refinement-descriptive-completeness-Issue.md`, `.catdd/spec/pendingNews/20261206-refine-interface-provided-required-contract-Issue.md` |
| Primary target templates | `slashCommands/templates/README_ArchDesignTemplate.md`, `slashCommands/templates/README_Template.md` |
| Primary target commands | `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`, `slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md`, `slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md` |
| This story ID | `US-catddMaintainer-refineArchTemplateViewPackage` (`US-261206.214402`) |

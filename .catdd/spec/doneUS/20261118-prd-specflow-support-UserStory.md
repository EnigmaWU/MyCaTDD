# Support Living Product Requirements and PRD-Feature Story Handoff in `Px-SpecFlow`

> **Story ID:** US-specDeveloper-supportProductRequirementsInSpecFlow | **State:** done | **Priority:** P0
> **StoryIdAlias:** US-261118.221254
> **CreatedAt:** 2026-11-18T22:12:54+08:00
> **Source:** `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Active Work Status

- **Status:** CLOSED (`done`).
- **Opened by:** `/SPEC_openUserStory` on `2026-11-19` (`execution_mode: manualMode`).
- **Lifecycle transition:** `.catdd/spec/todoUS/` -> `.catdd/spec/doingUS/` -> `.catdd/spec/doneUS/`.
- **Branch:** `main` (developer chose to stay on the current branch on `2026-11-28`).
- **Scope boundary:** Product and method changes are limited to `slashCommands/**` and `methodPrompts/**`, including a local executable contract test under `slashCommands/tests/`. Installers, generated adapters, `agentSkills/`, `codeAgents/`, VS Code extensions, product project-root README SPEC docs, and scripts outside `slashCommands/tests/` are deferred. SpecCoding lifecycle artifacts written by `SPEC_*` commands, including the active story, task plan, and `README_UserStories.md`, are lifecycle state and remain allowed.
- **Closure evidence:** Pre-close commit `f40a7df`; post-close commit `56c3d93`; local contract suite `45/45 GREEN`; all required repository checks passed.

---

## Story Statement

**As a** SpecCoding developer or product owner building or evolving a multi-capability software product with CaTDD `Px-SpecFlow`,
**I want** portable command and method-source contracts for `SPEC_importProductRequire` and `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`) to create and evolve a living PRD root (`README_ProductRequirements.md` by default, configurable through `projectContext.md`) that preserves macro `youWantR`, progressive-disclosure support files, and stable `PRD-CAP-*` feature IDs, then pass a selected feature ID to `SPEC_analyzeFeature` to create the corresponding `todoUS/*-UserStory.md`, with implementation and its executable contract test confined to `slashCommands/` and `methodPrompts/`,
**So that** `youWantR` in `SPEC = youWantR + iWhyD + aiHowC` preserves complete product intent without 90–99% tail-rule evaporation, premature `HOW` pollution, or upfront Waterfall "Markdown Madness", while only explicitly selected PRD features become registered user stories in `README_UserStories.md`.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Macro `youWantR` living PRD surface (`README_ProductRequirements.md`) + `SPEC_importProductRequire` + `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`), confirmed across multi-turn `BRAINSTORM` |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Portable template and command files under `slashCommands/`, method semantics under `methodPrompts/`, and an executable source-contract test under `slashCommands/tests/` |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | 15 active P0 CaTDD-ACs across `Typical` (8), `Edge` (2), `Misuse` (3), and `Fault` (2), plus 4 explicitly superseded AC identities; backed by `EX-01..EX-15` and `CEX-01..CEX-08` |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every `From` cites concrete `EX-*`/`CEX-*` and `RULE-*` grounded in 9 PRD+LLM papers (`PRD_with_LLM_vs_CaTDD.md`), 2 practitioner critiques, Volere 3e (`Mastering-the-Requirements-Process-3e_vs_CaTDD.md`), and developer `BRAINSTORM` decisions |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Explicit handling of workspace resolution, source-layer ownership, a local contract test, and `Rabbit / Horse / Elephant` proportionality |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | `## Story Completion Conditions` requires the method contract, PRD template and commands, PRD-ID feature handoff, flow integration, and RED-to-GREEN local contract-test evidence |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | Registered `US-specDeveloper-supportProductRequirementsInSpecFlow` / `US-261118.221254` in `README_UserStories.md`; historical IDs are preserved and current AC IDs remain qualified |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | All 12 `Initial Acceptance Questions` resolved with developer confirmation; the revised requirement contract still requires `SPEC_reviewUserStory` before implementation |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | Cohesive two-layer source slice: method semantics in `methodPrompts/` and command/template/flow contracts in `slashCommands/`; every unrelated product surface is explicitly deferred |
| Ready decision | Stage 1 Sufficiency Gate | Ready (historical) | Original story passed pre-open readiness; the clarified contract is now being updated and must pass `SPEC_reviewUserStory` before design |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | Completes the missing macro `youWantR` pillar in `SPEC = youWantR + iWhyD + aiHowC`, enabling CaTDD to govern real-world multi-feature PRDs from discovery through evolution. |
| User Value | 9 | Eliminates manual multi-story PRD slicing, prevents 90–99% tail-rule loss (`Zero2Repo`), and avoids Spec-Kit/Kiro "Markdown Madness" via wave-gated `Waiting Room` materialization. |
| Cost / Effort | 4 | Requires method-source updates, 1 new README template, 2 new `SPEC_*` command files, and coordinated updates inside `slashCommands/` for the flow, companion commands, templates, and EN/ZH guides. |
| Risk / Complexity | 3 | Well-bounded by existing `Px-SpecFlow` command/template patterns; unrelated adapter, installer, CLI, and packaging work is deferred. |

**Priority Score:** (9 + 9) / (5 + 3) = **2.25** | **Priority:** P0

---

## Example Mapping

`EX-02` through `EX-05` preserve superseded story-materialization and packaging behavior only. Current behavior is represented by `EX-08` through `EX-15`.

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-specDeveloper-supportProductRequirementsInSpecFlow` | Support living `README_ProductRequirements.md` and `SPEC_import/analyzeProductRequire` in `Px-SpecFlow` | Analyzed feature `20261118-prd-specflow-support-Feature.md` |
| Blue Rule | `RULE-01` | `SPEC_importProductRequire` (`Linear` CoT, Flash Speed) performs lossless intake into `<metaspec_root>/pendingNews/*-ProductRequire.md` with `import_mode: inline \| subagent \| auto` (defaulting `auto` to `subagent` for long/multimodal PRDs `>120` lines or `>8KB`), recording `prd_maturity` (`seed \| draft \| baseline \| revision`), `prd_source_kind` (`prd \| brd \| srs \| rfp \| product_brief`), and a literal structural inventory without synthesizing `US-*` or `AC-*`. | `AC-Typical-01`, `AC-Misuse-01` |
| Blue Rule | `RULE-02` | `SPEC_analyzeProductRequire` (`ReACT + ToT` CoT, High Performance escalating to SOTA when architecture-shaping) defaults to `analysis_mode: BRAINSTORM` using a 5-module recursive closed-form option tree (3–5 ranked options + `DontCare` [`projectContext` default] + `DontKnow` [`Pink Question`]), and enforces `Rabbit / Horse / Elephant` proportionality (routing single-feature `Rabbit` inputs to `SPEC_analyzeFeature`/`SPEC_analyzeIssue` and already-structured `US-*` docs to `SPEC_importUserStory`). | `AC-Typical-02`, `AC-Edge-01` |
| Blue Rule | `RULE-03` | `README_ProductRequirements.md` (seeded from `slashCommands/templates/README_ProductRequirementsTemplate.md`) is the living macro `youWantR` SPEC surface holding: `PAM` Goals, Work/Product Boundary (`Event + Non-Event -> BUC -> Brown Cow Essence -> PUC`), Domain Glossary & Data Dictionary + Event-CRUD Matrix, Atomic PRD Clause & Fit-Criterion Ledger (`100%` disposition conservation + `Originator` + `Sat/Dissat` + `Conflicts`), Cross-Story Workflow Invariants, 6-Axis Hidden NFR Sweep (`W(R) \setminus E(R)`), Requirement Dependency DAG (`Wave 1` vs. Volere `#26 Waiting Room` Waves `2..K`), and Volere `#27 Candidate Solution Ideas & Brownfield Touchpoints` (`REUSE / EXTEND / NEW` quarantined for `iWhyD`). | `AC-Typical-02`, `AC-Edge-02`, `AC-Fault-01` |
| Blue Rule | `RULE-04` | `SPEC_analyzeProductRequire` classifies features into progressive waves in the living PRD; Wave 1 is the initial focus and Waves `2..K` remain in `Waiting Room` until `prd_operation: next_wave`. Wave operations update PRD state only. `SPEC_analyzeFeature` creates a `todoUS` story only for an explicitly selected `PRD-CAP-*` ID, tracing its relevant `PRD-CL-*` clauses and fit criteria. | `AC-Typical-05`, `AC-Typical-06`, `AC-Typical-07`, `AC-Fault-03` |
| Blue Rule | `RULE-05` | `SPEC_analyzeProductRequire` with `prd_operation: reconcile_delta` diffs an imported PRD revision against the living PRD (`UNCHANGED`, `ADDED`, `MODIFIED`, `RETIRED`) without creating `todoUS` stories; any selected changed feature is materialized only through `SPEC_analyzeFeature`, preserving registered `StoryIdAlias` and `CreatedAt` across `doneUS`/`doingUS`/`todoUS`. Downstream `SPEC_*` commands keep the configured living PRD synchronized when present. | `AC-Typical-07`, `AC-Misuse-02`, `AC-Fault-02` |
| Blue Rule | `RULE-06` | `scripts/installCaTDD.sh`, `scripts/installCaTDD4Custom.sh`, and `agentSkills/makeSkill.sh` expose thin adapters and packaged templates for `SPEC_importProductRequire`, `SPEC_analyzeProductRequire`, and `README_ProductRequirementsTemplate.md`, while all EN/ZH mirrors (`Px-SpecFlow_ZH.md`, `README_UbiLang_ZH.md`, `slashCommands/README_UserGuide_ZH.md`) preserve heading parity. | `AC-Typical-04` |
| Blue Rule | `RULE-07` | Orientation & mode safety invariants hold: PRD intake and analysis belong to requirements work and `MUST` halt `execution_mode: autonomousMode` back to `manualMode`; command-level `analysis_mode: AUTONOMOUS` is opt-in only and never switches the story lifecycle to `autonomousMode`; `abortUS/*` inputs are forbidden and route to `SPEC_analyzeAbortedUserStory`. | `AC-Edge-01`, `AC-Misuse-01` |
| Blue Rule | `RULE-08` | Anti-"Faux Agile" & conditional macro-surface rule: standalone `todoUS` stories `MUST` state observable user/caller outcomes (never internal DB/DTO plumbing tasks or embedded implementation code), and `README_ProductRequirements.md` is conditional (`MUST` when a project uses PRD workflows, optional for small non-PRD `Rabbit` repos while `README_UserStories.md` stays universally mandatory). | `AC-Edge-02`, `AC-Misuse-01` |
| Blue Rule | `RULE-09` | Workspace resolution (`MetaspecWorkspaceResolution.md`), `StoryIdAlias` uniqueness, and constitutional security invariants (`K-SEC-01..04`) hold across all file paths, multimodal conversions, and registry writes. | `AC-Misuse-02`, `AC-Fault-02` |
| Blue Rule | `RULE-10` | `projectContext.md` may configure `custom_prd_file` or `custom_prd_dir`: explicit file wins, otherwise the directory contains root `README_ProductRequirements.md`, otherwise use the project-root default. A directory PRD uses that root file to progressively disclose supporting files and subdirectories; configured paths must remain inside the repository. | `AC-Typical-05`, `AC-Misuse-02`, `AC-Fault-03` |
| Blue Rule | `RULE-11` | `SPEC_analyzeFeature` continues to accept the existing `pending_feature` from `SPEC_importFeature` and additionally accepts a selected `prd_feature_id` from the living PRD. If both are supplied, `prd_feature_id` takes precedence and `pending_feature` remains untouched. For the PRD source, an unknown or retired ID is rejected before any story or ledger write. | `AC-Typical-06`, `AC-Misuse-03` |
| Blue Rule | `RULE-12` | When a story changes verification topology but not product module boundaries, runtime placement, or deployment, `SPEC_takeArchDesign` supports `architecture_scope: verification_only`: it creates/updates `README_ArchVerifyDesign.md` without requiring product C4 views or creating/updating `README_ArchDesign.md`. `SPEC_reviewArchDesign` reviews that verification-only artifact without requiring product architecture views. The default `architecture_scope: product` retains the full architecture-document contract. | `AC-Typical-08` |
| Blue Rule | `RULE-13` | Product and method changes for this story are confined to `slashCommands/**` and `methodPrompts/**`, including local contract tests under `slashCommands/tests/**`. Installers, adapters, `agentSkills/`, `codeAgents/`, extensions, product project-root README SPEC docs, and scripts outside `slashCommands/tests/` are deferred and MUST NOT be modified. SpecCoding lifecycle artifacts remain writable only through their owning `SPEC_*` commands. | `AC-Typical-09` |
| Blue Rule | `RULE-14` | `methodPrompts/` owns the language-agnostic Product Requirements semantics: the PRD as macro `youWantR`, stable PRD identities, clause/wave evolution, feature-to-story handoff, and traceability rules. `slashCommands/` owns portable command procedure, inputs, outputs, and conflict guards and MUST reference the method contract rather than redefining its semantics. | `AC-Typical-10` |
| Blue Rule | `RULE-15` | A source-contract story MAY use one executable, dependency-free POSIX shell test under `slashCommands/tests/` to prove the required Markdown files, headings, IDs, reference links, and prohibited-path constraints. The test `MUST` be RED before implementation and GREEN after it, and `MUST NOT` modify or execute product runtime behavior. | `AC-Typical-11` |
| Green Example | `EX-01` | Developer imports a 450-line converted-Markdown fintech PRD via `/SPEC_importProductRequire`; `import_mode=auto` selects `subagent`, writes `.catdd/metaspec/pendingNews/20261118-merchant-settlement-ProductRequire.md` with verbatim text, `prd_maturity: draft`, section/persona/TBD inventory, zero synthesized stories, and `next_command = SPEC_analyzeProductRequire`. | `AC-Typical-01` |
| Green Example | `EX-02` | Developer runs `/SPEC_analyzeProductRequire` (`prd_operation: decompose`, `analysis_mode: BRAINSTORM`); after 5-module option-tree Q&A, command creates `README_ProductRequirements.md` with 18 conserved `PRD-CL-*` clauses, 3 cross-story invariants, CRUD/Non-Event checks, Wave 1 (2 MVP stories) materialized in `todoUS/` + `README_UserStories.md`, Waves 2–3 (6 slices) stored in `Waiting Room`, Redis implementation hints quarantined in `Candidate Solution Ideas`, and raw PRD + `## Chat History` archived in `analyzedNews/20261118-merchant-settlement-ProductRequire.md`. | `AC-Typical-02` |
| Green Example | `EX-03` | After Wave 1 stories close in `doneUS/`, developer runs `/SPEC_analyzeProductRequire` with `prd_operation: next_wave` (`target_wave: Wave-2`); command reads `README_ProductRequirements.md` + updated `projectContext.md`/`README_ArchDesign.md`, materializes the 3 Wave-2 `todoUS/*-UserStory.md` stories with brownfield `REUSE/EXTEND` links, updates `README_UserStories.md` and Wave-2 status in `README_ProductRequirements.md`. | `AC-Typical-03` |
| Green Example | `EX-04` | Stakeholder delivers `PRD v2` changing settlement fee rounding and retiring CSV export; developer imports it via `/SPEC_importProductRequire` (`prd_maturity: revision`) and runs `/SPEC_analyzeProductRequire` (`prd_operation: reconcile_delta`), which classifies clauses `UNCHANGED`/`MODIFIED`/`ADDED`/`RETIRED`, keeps closed Wave-1 `StoryIdAlias` intact, spawns a delta story for fee rounding, retires the unmaterialized CSV slice in `Waiting Room`, updates `README_ProductRequirements.md`, and archives `v2` + `## Chat History` in `analyzedNews/`. | `AC-Typical-03` |
| Green Example | `EX-05` | Running `scripts/installCaTDD.sh` for `ChatCopilotLocal`, `ChatCopilotAgentHost`, and `Codex` generates `SPEC_importProductRequire.prompt.md` / `spec-import-product-require` and `SPEC_analyzeProductRequire.prompt.md` / `spec-analyze-product-require`, copies `README_ProductRequirementsTemplate.md`, and passes all 22 `scripts/test_*.sh` + `scripts/check_readme_mirror.sh`. | `AC-Typical-04` |
| Green Example | `EX-06` | Developer passes a 10-line single-endpoint tweak to `SPEC_analyzeProductRequire`, which detects a `Rabbit` single-feature input and recommends `SPEC_analyzeFeature`; conversely, for a 1-paragraph greenfield `seed` brief spanning 4 capabilities, it runs the 5-module option tree (`DontCare` -> `projectContext` default, `DontKnow` -> `Pink Question`). | `AC-Edge-01` |
| Green Example | `EX-07` | Draft PRD says `"Store retry_count BIGINT in PostgreSQL and use Kafka consumer group"`; `SPEC_analyzeProductRequire` lifts the `youWantR` obligation above the Brown Cow line ("preserve retry limit across process restarts") and quarantines PostgreSQL/Kafka hints into `README_ProductRequirements.md` `## Candidate Solution Ideas & Tech Constraints` for `SPEC_takeArchDesign`. | `AC-Edge-02` |
| Green Counter-Example | `CEX-01` | Caller invokes `SPEC_analyzeProductRequire` on `.catdd/metaspec/abortUS/20260901-foo-UserStory.md` or with `execution_mode: autonomousMode` expecting headless PRD approval; command stops immediately, routes `abortUS` to `SPEC_analyzeAbortedUserStory`, and forces `manualMode` at the orientation boundary. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-02` | During `reconcile_delta`, an updated clause tries to overwrite an already-closed story's `StoryIdAlias` or write to `../../outside/README_ProductRequirements.md`; command halts before mutation and blocks registration/path escape. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-03` | Historical behavior: a blocked Wave-1 story was written by ProductRequire analysis. Retained only as evidence for superseded `AC-Fault-01`; current blocker behavior is `CEX-05` / `AC-Fault-03`. | Superseded `AC-Fault-01` |
| Green Counter-Example | `CEX-04` | Both `.catdd/metaspec/` and `.catdd/spec/` are populated (or `prd_operation: next_wave` is called when `README_ProductRequirements.md` does not exist, or raw `.pdf` was not converted to Markdown first); command halts with zero partial writes and names `HARNESS_migrateMetaspec` / `decompose` / PDF-to-MD conversion. | `AC-Fault-02` |
| Green Example | `EX-08` | Developer analyzes a multi-capability PRD; `SPEC_analyzeProductRequire` preserves all clauses and fit criteria in the configured living PRD root. With no override it writes project-root `README_ProductRequirements.md`; with `custom_prd_file` it uses that explicit file; otherwise `custom_prd_dir` contains the root `README_ProductRequirements.md` and linked supporting files/subdirectories for progressive disclosure. It archives the raw intake and creates no `todoUS` story. | `AC-Typical-05` |
| Green Example | `EX-09` | A standalone feature follows `SPEC_importFeature` -> `pendingNews/*-Feature.md` -> `SPEC_analyzeFeature(pending_feature)` as before. For PRD-backed work, the developer instead selects `PRD-CAP-SETTLEMENT-01` from the living PRD and invokes `SPEC_analyzeFeature(prd_feature_id)`. Both routes create a traceable story; the PRD route links the selected capability and relevant `PRD-CL-*` clauses/fit criteria without copying unrelated PRD sections. | `AC-Typical-06` |
| Green Example | `EX-11` | A caller supplies both a valid `pending_feature` and `prd_feature_id`. `SPEC_analyzeFeature` analyzes the PRD feature because `prd_feature_id` takes precedence and leaves the pending feature file untouched. | `AC-Typical-06` |
| Green Example | `EX-12` | The active story changes SpecFlow verification topology (`SysTesting` evidence ownership) but not product module boundaries, runtime, or deployment. The developer invokes `SPEC_takeArchDesign` with `architecture_scope: verification_only`; it creates/updates `README_ArchVerifyDesign.md` with environments, peer credibility, evidence ownership, and system-scope quality scenarios, without requiring product C4 views or creating/updating `README_ArchDesign.md`. `SPEC_reviewArchDesign` gates that verification design under the same scope. | `AC-Typical-08` |
| Green Example | `EX-10` | After Wave 1 closes, `next_wave` updates the PRD's Waiting Room/wave state without creating stories. A PRD revision reconciled with `reconcile_delta` updates clause statuses and preserves story identities; the developer separately invokes `SPEC_analyzeFeature` with a selected feature ID to create a delta story. | `AC-Typical-07` |
| Green Counter-Example | `CEX-05` | PRD contains conflicting fit criteria and unanswered blocking questions; `SPEC_analyzeProductRequire` records the issues in the living PRD and halts via `ONE-MORE-THING` without creating `todoUS`. A later `SPEC_analyzeFeature` call for the blocked feature cannot mark its story Ready. | `AC-Fault-03` |
| Green Counter-Example | `CEX-06` | Developer invokes `SPEC_analyzeFeature` with a `prd_feature_id` that is unknown or retired in the resolved living PRD. The command reports the invalid ID, asks for a current feature ID, and makes no story, ledger, or lane changes. | `AC-Misuse-03` |
| Green Example | `EX-13` | The developer implements this story only in `slashCommands/` and `methodPrompts/`. The PRD template, commands, flow references, templates, guides, and a local contract test are updated in place; installers, generated adapters, skill packages, CLI files, extensions, product root README SPEC docs, and scripts outside `slashCommands/tests/` remain unchanged. SpecCoding commands may update lifecycle state. | `AC-Typical-09` |
| Green Example | `EX-14` | A contributor reads `methodPrompts/` and can explain the living PRD, stable `PRD-CAP-*` and `PRD-CL-*` identities, wave and delta semantics, solution quarantine, and selected-feature-to-story handoff without relying on command-specific prose. Each `SPEC_*` command then implements its procedure and points back to the method contract. | `AC-Typical-10` |
| Green Example | `EX-15` | The developer first adds `slashCommands/tests/product_requirements_contract.sh`; it fails because the Product Requirements commands/template and method contract are absent. After implementing only the allowed sources, the same test passes and checks the required files, headings, IDs, links, and prohibited excluded-path references. | `AC-Typical-11` |
| Green Counter-Example | `CEX-07` | A proposed Product Requirements product change edits an installer, an adapter, `agentSkills/`, a CLI file, a VS Code extension, a product project-root README SPEC document, or a script outside `slashCommands/tests/`. The proposal is deferred. A separate `SPEC_updateUserStory` lifecycle update is not a counter-example. | `AC-Typical-09` |
| Green Counter-Example | `CEX-08` | A proposed “test” executes product runtime behavior, changes files, requires a network dependency, or lives outside `slashCommands/tests/`; it is rejected or deferred rather than presented as the source-contract test. | `AC-Typical-11` |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
    Input["PRD Input (Seed Brief / Draft PRD / Revision / PDF->MD)"] --> Import["SPEC_importProductRequire (Linear, import_mode: auto)"]
    Import --> Pending["<metaspec_root>/pendingNews/*-ProductRequire.md"]
    Pending --> OpGate{"SPEC_analyzeProductRequire: prd_operation?"}

    OpGate -- "Right-size / Boundary Check" --> RouteOther{"Rabbit 1-slice, US-* doc, or abortUS?"}
    RouteOther -- "Rabbit 1-slice" --> ToFeat["Route to SPEC_analyzeFeature / SPEC_analyzeIssue"]
    RouteOther -- "Structured US-*" --> ToImportUS["Route to SPEC_importUserStory"]
    RouteOther -- "abortUS/*" --> ToAbort["Stop & Route to SPEC_analyzeAbortedUserStory"]

    OpGate -- "decompose (Initial PRD)" --> Tree["Stage 0: 5-Module Option-Tree BRAINSTORM + ToT Wave Slicing"]
    Tree --> Macro["Phase A: PAM Goals + Event/Non-Event/BUC/PUC + 100% Clause & Fit-Criterion Ledger + Workflow Invariants + 6-Axis Hidden NFRs + CRUD Matrix + #27 Solution Quarantine"]
    Macro --> LivingPRD["Create/Update configured PRD root (default README_ProductRequirements.md; Wave 1 + #26 Waiting Room Waves 2..K)"]
    Macro --> Archive["Move Raw PRD + ## Chat History to <metaspec_root>/analyzedNews/*-ProductRequire.md"]
    LivingPRD --> GateCheck{"Blocking Pink Qs or Fit Conflicts?"}
    GateCheck -- "YES" --> BlockedPRD["Record Open Issues in PRD + ONE-MORE-THING Halt"]
    GateCheck -- "NO (100% Conserved)" --> FeatureIDs["Expose stable PRD-CAP-* feature IDs; no todoUS generated"]
    FeatureIDs --> SelectFeature["Developer selects a PRD feature ID"]
    SelectFeature --> AnalyzeFeature["SPEC_analyzeFeature(prd_feature_id)"]
    AnalyzeFeature --> ReadyUS["Create traceable todoUS + register in README_UserStories.md"]

    OpGate -- "next_wave (After Prior Wave Closes)" --> ReadWave["Read README_ProductRequirements.md Waiting Room + Current Brownfield Context"]
    ReadWave --> FeatureIDs

    OpGate -- "reconcile_delta (PRD v1 -> v2)" --> DiffPRD["Diff Clauses (UNCHANGED / ADDED / MODIFIED / RETIRED) Preserving Existing StoryIdAlias"]
    DiffPRD --> LivingPRD

    ReadyUS --> PreCommit["SPEC_commitPreStoryWorks -> SPEC_openUserStory"]
    PreCommit --> SyncLoop["Downstream Sync: SPEC_updateUserStory / SPEC_reviewUserStory / SPEC_takeArchDesign"]
    SyncLoop --> LivingPRD
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | Where does the living product specification live if `.catdd/metaspec/analyzedNews/` is an immutable intake archive? | Resolved with developer: project-root `README_ProductRequirements.md` (seeded from `README_ProductRequirementsTemplate.md`) holds the living macro `youWantR` PRD model, while `analyzedNews/*-ProductRequire.md` preserves each raw intake snapshot + `## Chat History`. |
| 2 | How do we avoid dumping stale `todoUS/*.md` files upfront without losing low-frequency PRD clauses? | Resolved with developer: conserve all clauses and Waves `2..K` in the living PRD; `next_wave` updates PRD wave state, while only explicitly selected `PRD-CAP-*` features passed to `SPEC_analyzeFeature` create `todoUS`. |
| 3 | How are mid-project `PRD v1 -> v2` revisions handled without breaking closed/active `StoryIdAlias` identities? | Resolved with developer: `reconcile_delta` updates the living PRD's clause/feature states without creating stories or re-minting IDs; selected feature IDs are separately passed to `SPEC_analyzeFeature`. |
| 4 | How should projects configure the living PRD root and supporting files? | Resolved with developer: `custom_prd_file` takes precedence; otherwise `custom_prd_dir` contains root `README_ProductRequirements.md` and supporting files/subdirectories for progressive disclosure; otherwise use project-root `README_ProductRequirements.md`. |
| 5 | Should PRD analysis or feature analysis create user stories? | Resolved with developer: ProductRequire analysis creates/evolves only the living PRD; `SPEC_analyzeFeature` creates a `todoUS` story from a selected PRD feature ID. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `prd_source` | input | Markdown file, URL, brief text, or converted `.pdf`/`.docx` MD | yes (for import) | Readable UTF-8 Markdown/text inside approved scope | Developer / PM / Conversion skill | `SPEC_importProductRequire` | Raw binary `.pdf`/`.docx` -> convert to MD first |
| `prd_maturity` | input | enum string | no | `seed \| draft \| baseline \| revision` (default: `draft`) | Developer / `SPEC_importProductRequire` | `pendingNews/*-ProductRequire.md`, `SPEC_analyzeProductRequire` | Outside enum -> reject / ask |
| `prd_source_kind` | input | enum string | no | `prd \| brd \| srs \| rfp \| product_brief` (default: `prd`) | Developer / `SPEC_importProductRequire` | `pendingNews/*-ProductRequire.md` | Outside enum -> reject / ask |
| `import_mode` | input | enum string | no | `inline \| subagent \| auto` (default: `auto`; `>120` lines or `>8KB` -> `subagent`) | Caller | `SPEC_importProductRequire` | Subagent remains strictly import-only |
| `prd_operation` | input | enum string | no | `decompose \| next_wave \| reconcile_delta` (default: `decompose`) | Caller | `SPEC_analyzeProductRequire` | `next_wave` / `reconcile_delta` require an existing configured PRD root |
| `custom_prd_file` | projectContext setting | Repository-relative file path | no | Explicit living PRD root; takes precedence over `custom_prd_dir`; must remain inside the repository | Developer / `projectContext.md` | `SPEC_analyzeProductRequire` and downstream readers | Reject path escape or invalid file target before mutation |
| `custom_prd_dir` | projectContext setting | Repository-relative directory | no | Contains root `README_ProductRequirements.md` plus linked supporting files/subdirectories for progressive disclosure; used only when `custom_prd_file` is absent | Developer / `projectContext.md` | `SPEC_analyzeProductRequire` and downstream readers | Reject path escape or invalid directory before mutation |
| Living PRD root | output (`youWantR`) | `README_ProductRequirements.md` or configured root file | yes for PRD flows | Conserved `PRD-CAP-*`, `PRD-CL-*`, `PRD-INV-*`, `PRD-NFR-*`, CRUD/Non-Event tables, wave DAG/Waiting Room, and solution quarantine | `SPEC_analyzeProductRequire`, `SPEC_updateUserStory` | Developers, review/design commands, and `SPEC_analyzeFeature` | Default project-root file; custom file wins over custom directory; custom directory contains the default root filename |
| `<metaspec_root>/analyzedNews/*-ProductRequire.md` | output (archive) | Team-shared Markdown | yes for `decompose` / `reconcile_delta` | Normalized analyzed metadata, source/PRD-root trace, and mandatory `## Chat History`; no generated-story claim | `SPEC_analyzeProductRequire` | Audit & traceability | Never archived without `## Chat History` |
| `pending_feature` | input to feature analysis | `<metaspec_root>/pendingNews/*-Feature.md` path | supported existing source | Standalone feature imported with `SPEC_importFeature`; remains supported when PRD-backed analysis is added; ignored and left untouched when `prd_feature_id` is also supplied | `SPEC_importFeature` | `SPEC_analyzeFeature` | Preserve existing pending-to-analyzed archive behavior when selected as the input |
| `prd_feature_id` | input to feature analysis | Stable `PRD-CAP-*` identifier | optional alternative source; takes precedence if both inputs are supplied | Selects one feature from the living PRD; story traces to the feature and relevant `PRD-CL-*` / fit-criterion IDs | Developer / living PRD | `SPEC_analyzeFeature` | Unknown or retired ID: report and ask for a valid ID before any story, ledger, or lane writes; blocked valid IDs remain blocked per `AC-Fault-03` |
| `architecture_scope` | input to architecture design/review | enum string | no | `product` (default) or `verification_only` | Developer / active story | `SPEC_takeArchDesign`, `SPEC_reviewArchDesign` | `verification_only` is valid only when product module boundaries, runtime placement, and deployment do not change; otherwise use `product` |
| `<metaspec_root>/todoUS/*-UserStory.md` | output (story slice) | Team-shared Markdown (`SpecTodoUserStoryTemplate.md`) | yes for a selected feature | Registered `US-<who>-<doWhat>` + `StoryIdAlias`; `From` links to `prd_feature_id` and relevant clause/fit IDs; user-facing slices include public-entrypoint `SysTesting`/`UserTesting` completion conditions | `SPEC_analyzeFeature` | `SPEC_openUserStory` | Preserve blockers from the selected PRD feature; ProductRequire analysis never writes this lane |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261118.221254-AC-Typical-01: Lossless PRD Intake via `SPEC_importProductRequire`

- **FROM**
  - **Example:** `EX-01`
  - **Rule:** `RULE-01`
- **GIVEN**
  - A resolved `metaspec_root` workspace and a readable Markdown or converted-Markdown PRD, BRD, SRS, RFP, or product brief input
- **WHEN**
  - `SPEC_importProductRequire` is invoked with `prd_source` and `import_mode` (`inline | subagent | auto`, defaulting `auto` to `subagent` for long-form `>120`-line / `>8KB` or multi-artifact inputs)
- **THEN**
  - The command `MUST` preserve the source text/sections verbatim (or with traceable links), record `prd_maturity` (`seed | draft | baseline | revision`), `prd_source_kind`, and a literal structural inventory (headings, stated personas/actors, stated goals/metrics, and explicit `TBD` markers) in `<metaspec_root>/pendingNews/*-ProductRequire.md`, `MUST NOT` synthesize user stories, acceptance criteria, or architecture decisions, and `MUST` report the output path, mode used, and `next_command = SPEC_analyzeProductRequire`.
- **COUNTER**
  - Generating `todoUS/*-UserStory.md` files or inventing unstated requirements inside `SPEC_importProductRequire` `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-02: Macro-to-Wave-1 PRD Decomposition into `README_ProductRequirements.md`, `analyzedNews/`, and `todoUS/`

> **Superseded on 2026-11-28:** This historical acceptance contract made `SPEC_analyzeProductRequire` create `todoUS` stories. Replaced by `US-261118.221254-AC-Typical-05` and `US-261118.221254-AC-Typical-06`; retain this ID and original wording for traceability only.

- **FROM**
  - **Example:** `EX-02`
  - **Rule:** `RULE-02`, `RULE-03`, `RULE-04`
- **GIVEN**
  - A pending `<metaspec_root>/pendingNews/*-ProductRequire.md` file and resolved `projectContext.md`
- **WHEN**
  - `SPEC_analyzeProductRequire` runs with `prd_operation: decompose` (in default `BRAINSTORM` mode or explicit opt-in `AUTONOMOUS` mode) and default `wave_scope: wave_1`
- **THEN**
  - The command `MUST` create or update project-root `README_ProductRequirements.md` (seeded from `slashCommands/templates/README_ProductRequirementsTemplate.md`) containing `PAM` goals, Work/Product boundary (`Event + Non-Event -> BUC -> Brown Cow Essence -> PUC`), glossary/data dictionary + Event-CRUD completeness matrix, an Atomic PRD Clause & Fit-Criterion Ledger proving `100%` clause disposition conservation (`MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`), cross-story workflow invariants, a 6-axis hidden NFR assumption sweep, the Requirement Dependency DAG (`Wave 1` vs. `Waiting Room` Waves `2..K`), and quarantined candidate solution ideas; `MUST` move the raw PRD to `<metaspec_root>/analyzedNews/*-ProductRequire.md` with normalized metadata and a mandatory `## Chat History` section; and `MUST` materialize only the approved `wave_scope` (`Wave 1` by default) into `<metaspec_root>/todoUS/*-UserStory.md` (requiring public-entrypoint `SysTesting`/`UserTesting` completion conditions for user-facing slices) registered in `README_UserStories.md`.
- **COUNTER**
  - Dumping unrequested Wave `2..K` stories into `todoUS/` upfront or summarizing away low-frequency PRD tail clauses without ledger disposition `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-03: Just-in-Time `next_wave` Materialization, `reconcile_delta` Evolution, and Downstream `Px-SpecFlow` Synchronization

> **Superseded on 2026-11-28:** This historical acceptance contract made `next_wave` and `reconcile_delta` create `todoUS` stories. Replaced by `US-261118.221254-AC-Typical-07`; retain this ID and original wording for traceability only.

- **FROM**
  - **Example:** `EX-03`, `EX-04`
  - **Rule:** `RULE-04`, `RULE-05`
- **GIVEN**
  - Project-root `README_ProductRequirements.md` and `README_UserStories.md` exist in the repository
- **WHEN**
  - `SPEC_analyzeProductRequire` runs with `prd_operation: next_wave` (for a `Waiting Room` wave) or `prd_operation: reconcile_delta` (for an imported PRD revision), OR downstream `SPEC_updateUserStory`, `SPEC_reviewUserStory`, `SPEC_takeArchDesign`, `SPEC_takeDetailDesign`, `SPEC_commitPreStoryWorks`, `SPEC_whatsNextTask`, or `SPEC_showMeStatus` executes
- **THEN**
  - `next_wave` `MUST` re-read current brownfield `projectContext.md` and `README*` surfaces (`REUSE / EXTEND / NEW`), materialize the target wave's `todoUS/*-UserStory.md` slices, and update wave status in `README_ProductRequirements.md` and `README_UserStories.md`; `reconcile_delta` `MUST` classify PRD clause changes as `UNCHANGED`, `ADDED`, `MODIFIED`, or `RETIRED` while preserving existing `StoryIdAlias` and `CreatedAt` mappings across `doneUS`/`doingUS`/`todoUS`, updating `README_ProductRequirements.md`, archiving the revision + `## Chat History` to `analyzedNews/`, and emitting only delta `todoUS` slices or `REVISE` flags; and downstream `SPEC_*` commands `MUST` recognize, synchronize, review, consume, and commit `README_ProductRequirements.md` alongside `README_UserStories.md` when present.
- **COUNTER**
  - Re-running full greenfield decomposition over an existing PRD in a way that duplicates closed stories or mutates accepted `StoryIdAlias` tokens `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-04: Thin Adapter Generation, Skill Packaging, Bilingual Mirrors, and Contract Verification

> **Superseded on 2026-11-28:** This historical contract required installer and adapter changes outside the developer-approved source scope. Replaced by `US-261118.221254-AC-Typical-09`. Retain this ID and original wording for traceability only.

- **FROM**
  - **Example:** `EX-05`
  - **Rule:** `RULE-06`
- **GIVEN**
  - `README_ProductRequirementsTemplate.md`, `SPEC_importProductRequire.md`, `SPEC_analyzeProductRequire.md`, and updated `Px-SpecFlow` / `UbiLang` / guide documents exist in `MyCaTDD`
- **WHEN**
  - `scripts/installCaTDD.sh`, `scripts/installCaTDD4Custom.sh`, `agentSkills/makeSkill.sh`, `scripts/check_readme_mirror.sh`, and the `scripts/test_*.sh` validation suite execute
- **THEN**
  - All supported target code-agent installers and skill packagers `MUST` generate thin wrappers and copy `README_ProductRequirementsTemplate.md` dynamically, EN/ZH mirrored documents (`Px-SpecFlow`, `README_UbiLang`, `slashCommands/README_UserGuide`, etc.) `MUST` maintain exact heading-level parity, and `check_readme_mirror.sh` plus the `scripts/test_*.sh` suite `MUST` exit `0`.
- **COUNTER**
  - Missing adapter wrappers, missing `## Usage Example` in `README_ProductRequirementsTemplate.md`, or EN/ZH heading drift `MUST` fail the contract scripts with non-zero exit codes.

**Open Questions:** None

#### US-261118.221254-AC-Typical-05: Create and Evolve the Configured Living PRD Root Without Creating Stories

- **FROM**
  - **Example:** `EX-08`
  - **Rule:** `RULE-03`, `RULE-04`, `RULE-10`
- **GIVEN**
  - A pending PRD intake, resolved project context, and valid in-repository configured PRD paths if present
- **WHEN**
  - `SPEC_analyzeProductRequire` runs `decompose`, `next_wave`, or `reconcile_delta`
- **THEN**
  - The command `MUST` create or update the living PRD root using this precedence: `custom_prd_file` if configured; otherwise `<custom_prd_dir>/README_ProductRequirements.md` if configured; otherwise project-root `README_ProductRequirements.md`. A directory-based PRD `MUST` use its `README_ProductRequirements.md` as the root/index and link supporting files/subdirectories for progressive disclosure. The living PRD `MUST` conserve source clauses and fit criteria and hold feature IDs, wave state, issues, and solution quarantine. The command `MUST` archive raw input plus `## Chat History` for applicable operations and `MUST NOT` create or register `todoUS` stories.
- **COUNTER**
  - `SPEC_analyzeProductRequire` directly writing `todoUS` or `README_UserStories.md`, silently ignoring configured paths, or traversing outside the repository `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-06: Materialize a Selected PRD Feature Through `SPEC_analyzeFeature`

- **FROM**
  - **Example:** `EX-09`
  - **Rule:** `RULE-02`, `RULE-04`, `RULE-10`
- **GIVEN**
  - A standalone feature file in `<metaspec_root>/pendingNews/` produced by `SPEC_importFeature`, a selected `PRD-CAP-*` feature ID in the living PRD root, or both inputs
- **WHEN**
  - The developer invokes `SPEC_analyzeFeature` with `pending_feature`, `prd_feature_id`, or both
- **THEN**
  - `SPEC_analyzeFeature` `MUST` preserve the existing `pending_feature` workflow and create one independently testable `todoUS` story from the selected source, register it in `README_UserStories.md`, and trace its `From` evidence. When `prd_feature_id` is supplied, it `MUST` take precedence over `pending_feature`, and the unused pending feature file `MUST` remain untouched. PRD-backed trace `MUST` include the selected feature ID and relevant `PRD-CL-*` / fit-criterion IDs. The command `MUST` preserve blocking questions and `MUST NOT` copy unrelated PRD content or change/move the living PRD root.
- **COUNTER**
  - ProductRequire analysis directly creating stories, breaking the existing `pending_feature` workflow, or PRD-backed feature analysis losing feature/clause trace `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-07: Advance PRD Waves and Reconcile Revisions Without Implicit Story Creation

- **FROM**
  - **Example:** `EX-10`
  - **Rule:** `RULE-04`, `RULE-05`
- **GIVEN**
  - An existing living PRD root with wave and stable feature/clause IDs
- **WHEN**
  - `SPEC_analyzeProductRequire` runs `next_wave` or `reconcile_delta`
- **THEN**
  - `next_wave` `MUST` update the PRD's Waiting Room/wave state using current brownfield context. `reconcile_delta` `MUST` classify `UNCHANGED`, `ADDED`, `MODIFIED`, and `RETIRED` clauses/features, preserve registered `StoryIdAlias` / `CreatedAt` values, update the living PRD, and archive the revision plus `## Chat History`. Neither operation `MUST` create or register a `todoUS` story; a selected feature is materialized only by a separate `SPEC_analyzeFeature` invocation with its PRD feature ID.
- **COUNTER**
  - Re-running full decomposition in a way that duplicates stories or mutates accepted identities `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-08: Verification-Only Architecture Design for Test-Topology Changes

- **FROM**
  - **Example:** `EX-12`
  - **Rule:** `RULE-12`
- **GIVEN**
  - An active story changes the verification topology but does not change product module boundaries, runtime placement, or deployment
- **WHEN**
  - The developer invokes `SPEC_takeArchDesign` with `architecture_scope: verification_only`, followed by `SPEC_reviewArchDesign` with the same scope
- **THEN**
  - `SPEC_takeArchDesign` `MUST` create or update `README_ArchVerifyDesign.md` with the system SUT boundary, TestLevel/runtime environment matrix, peer/double credibility, system-scope quality scenarios, quadrant/evidence ownership, and pending detail-TP promotion. It `MUST NOT` require product C4 views or create/update `README_ArchDesign.md` for this verification-only scope. `SPEC_reviewArchDesign` `MUST` review the verification design without requiring product C4 views or a product architecture document. With `architecture_scope: product` (the default), the full `README_ArchDesign.md` contract remains in force.
- **COUNTER**
  - A story that changes product module boundaries, runtime placement, or deployment `MUST` use `architecture_scope: product` and satisfy the full architecture-view contract; verification-only scope `MUST NOT` hide those changes.

**Open Questions:** None

#### US-261118.221254-AC-Typical-09: Canonical Source-Only Slash-Command Delivery

- **FROM**
  - **Example:** `EX-13`
  - **Rule:** `RULE-13`
- **GIVEN**
  - The active story requires Product Requirements command and template behavior, and the developer limits product/method writes to `slashCommands/**` and `methodPrompts/**`
- **WHEN**
  - The story is implemented and verified
- **THEN**
  - `slashCommands/` `MUST` contain the PRD template, Product Requirements intake and analysis commands, the `SPEC_analyzeFeature` PRD-feature handoff, and the required flow, command-catalog, template, and EN/ZH guide updates. `methodPrompts/` `MUST` contain the corresponding method contract. Verification `MUST` use the local source-contract test authorized by `AC-Typical-11`. Installers, adapters, `agentSkills/`, `codeAgents/`, VS Code extensions, product project-root README SPEC docs, and scripts outside `slashCommands/tests/` `MUST` remain unchanged, while `SPEC_*` lifecycle artifacts remain governed by their owning commands.
- **COUNTER**
  - A change that edits any deferred product surface, omits a canonical `slashCommands/` or `methodPrompts/` source, or claims closure without traceable existing-check evidence `MUST NOT` be accepted for this story.

**Open Questions:** None

#### US-261118.221254-AC-Typical-10: Method-Layer Ownership of Product Requirements Semantics

- **FROM**
  - **Example:** `EX-14`
  - **Rule:** `RULE-14`
- **GIVEN**
  - The Product Requirements capability introduces a living PRD, stable PRD identities, wave/delta evolution, and selected-feature story handoff
- **WHEN**
  - Contributors implement or invoke the related `SPEC_*` commands
- **THEN**
  - `methodPrompts/` `MUST` define the language-agnostic meaning and artifact ownership for the PRD as macro `youWantR`, `PRD-CAP-*` / `PRD-CL-*` trace, wave and delta evolution, solution quarantine, identity preservation, and feature-to-story handoff. `slashCommands/` `MUST` define command inputs, outputs, procedure, and conflict guards and reference the method contract without introducing contradictory Product Requirements semantics.
- **COUNTER**
  - Defining competing PRD semantics in `slashCommands/` alone, omitting the method-layer contract, or allowing Product Requirements analysis to create `todoUS` stories directly `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Typical-11: Executable Local Source-Contract Verification

- **FROM**
  - **Example:** `EX-15`
  - **Rule:** `RULE-15`
- **GIVEN**
  - The Product Requirements source files and method contract are missing before implementation, and the approved write boundary includes `slashCommands/tests/`
- **WHEN**
  - `slashCommands/tests/product_requirements_contract.sh` runs before and after source implementation
- **THEN**
  - The test `MUST` initially fail on missing required Markdown files, headings, stable IDs, or required references; after implementation it `MUST` pass without network access, product runtime execution, or mutations outside its temporary test area; and it `MUST` verify that excluded directories remain outside the expected implementation surface.
- **COUNTER**
  - A test that passes before the source exists, requires a network/product runtime, performs source-tree mutations, or is placed outside `slashCommands/tests/` `MUST NOT` count as valid RED/GREEN evidence.

**Open Questions:** None

### Edge (ValidFunc)

#### US-261118.221254-AC-Edge-01: Proportionality Routing (`Rabbit` / Structured `US-*`) and 5-Module Decision-Tree `seed` Elicitation

- **FROM**
  - **Example:** `EX-06`
  - **Rule:** `RULE-02`, `RULE-07`
- **GIVEN**
  - A pending input is either (a) a small single-slice `Rabbit` feature/defect (`<= 1` functional area and `<= 5` scenarios), (b) an already-formalized `US-*` / `AC-*` specification, or (c) a rough `prd_maturity: seed` product brief
- **WHEN**
  - `SPEC_analyzeProductRequire` runs Stage 0 intake and proportionality checks
- **THEN**
  - The command `MUST` recommend routing single-slice `Rabbit` inputs to `SPEC_analyzeFeature` / `SPEC_analyzeIssue` and already-formalized `US-*` inputs to `SPEC_importUserStory` instead of forcing heavyweight PRD ceremony, and for multi-capability `seed` / `draft` PRDs in `BRAINSTORM` mode `MUST` elicit clarifications through a 5-module recursive closed-form option tree (3–5 ranked options + `DontCare` delegating to `projectContext.md` defaults + `DontKnow` recording a blocking `Pink Question`).
- **COUNTER**
  - Unstructured open-ended multi-question prose dumps or forcing 27-section `Elephant` ceremony onto a single small tweak `MUST NOT` occur.

**Open Questions:** None

#### US-261118.221254-AC-Edge-02: Brown Cow Solution Quarantine (`Volere #27`) and Conditional `README_ProductRequirements.md` Coexistence

- **FROM**
  - **Example:** `EX-07`
  - **Rule:** `RULE-03`, `RULE-08`
- **GIVEN**
  - Either (a) a raw PRD mixes business needs (`What`) with premature implementation suggestions (`How`: SQL schemas, queue vendors, class names), OR (b) an existing repository uses only `SPEC_importIssue` / `SPEC_importFeature` without `README_ProductRequirements.md`
- **WHEN**
  - `SPEC_analyzeProductRequire` extracts requirements OR `SPEC_updateUserStory` / `SPEC_reviewUserStory` / `SPEC_takeDetailDesign` runs in a non-PRD repository
- **THEN**
  - `SPEC_analyzeProductRequire` `MUST` lift behavioral obligations above the Brown Cow line into `youWantR` stories/ACs while quarantining premature `How` hints inside `README_ProductRequirements.md` (`## Candidate Solution Ideas & Tech Constraints`) as non-binding inputs for `SPEC_takeArchDesign` / `SPEC_takeDetailDesign`; and in repositories that have not adopted PRD workflows, `README_ProductRequirements.md` `MUST` remain optional without breaking `README_UserStories.md`-only flows.
- **COUNTER**
  - Copying implementation code blocks into `todoUS` `CaTDD-AC`s ("Double Code Review") or failing non-PRD `Rabbit` projects for lacking `README_ProductRequirements.md` `MUST NOT` occur.

**Open Questions:** None

### Misuse (InvalidFunc)

#### US-261118.221254-AC-Misuse-01: Forbidden `abortUS` Input, Invalid `autonomousMode` Orientation, and "Faux Agile" Plumbing Stories Rejected

- **FROM**
  - **Example:** `CEX-01`
  - **Rule:** `RULE-01`, `RULE-07`, `RULE-08`
- **GIVEN**
  - A caller passes `<metaspec_root>/abortUS/*` artifacts to `SPEC_importProductRequire` / `SPEC_analyzeProductRequire`, OR invokes PRD intake/analysis expecting `execution_mode: autonomousMode` to bypass human requirements review, OR attempts to emit internal technical-plumbing tasks ("create table X", "add DTO Y") as standalone non-SDK user stories
- **WHEN**
  - Command boundary, orientation, and story-singularity guards run
- **THEN**
  - The command `MUST` stop immediately on `abortUS/*` inputs and route to `SPEC_analyzeAbortedUserStory`, `MUST` halt `execution_mode: autonomousMode` at the requirements orientation boundary and force `manualMode` (requiring explicit developer opt-in even for local `analysis_mode: AUTONOMOUS`), and `MUST` reject "Faux Agile" plumbing items as standalone `todoUS` stories (routing technical tasks to downstream `doingUS/*-UserStory-Tasks.md` and `README_DetailDesign.md`).
- **COUNTER**
  - Valid user/caller-valued PRD slices under `manualMode` proceed normally.

**Open Questions:** None

#### US-261118.221254-AC-Misuse-02: Story/Alias Identity Collisions and Path-Escape Attempts Rejected (`K-SEC-01`)

- **FROM**
  - **Example:** `CEX-02`
  - **Rule:** `RULE-05`, `RULE-09`
- **GIVEN**
  - A PRD slice or `reconcile_delta` update collides with an existing `Story ID` or `StoryIdAlias` in `README_UserStories.md`, lacks a verified historical `CreatedAt` instant on migration, or specifies a target path escaping the repository / `metaspec_root` (`K-SEC-01` / `CWE-22`)
- **WHEN**
  - Registry reconciliation and path boundary checks run
- **THEN**
  - The command `MUST` stop before archiving raw inputs or writing `todoUS` / `README_ProductRequirements.md`, reject any out-of-bounds path, and ask the developer to reconcile the identity conflict instead of manufacturing timestamps, renumbering accepted aliases, or overwriting historical `doneUS` identities.
- **COUNTER**
  - Unique `US-<whoName>-<doWhat>` IDs, verified `+08:00` `StoryIdAlias` tokens, and valid in-repo relative paths pass validation.

**Open Questions:** None

#### US-261118.221254-AC-Misuse-03: Unknown or Retired PRD Feature IDs Are Rejected Without Writes

- **FROM**
  - **Example:** `CEX-06`
  - **Rule:** `RULE-11`
- **GIVEN**
  - A developer selects a `prd_feature_id` that is unknown or marked retired in the resolved living PRD
- **WHEN**
  - `SPEC_analyzeFeature` evaluates the PRD-backed input
- **THEN**
  - The command `MUST` report that the ID is unknown or retired, request a current `PRD-CAP-*` ID, and stop before creating a `todoUS` story, changing `README_UserStories.md`, or moving files between lifecycle lanes.
- **COUNTER**
  - A current, non-retired PRD feature ID proceeds to normal feature analysis; standalone `pending_feature` analysis remains supported.

**Open Questions:** None

### Fault (InvalidFunc)

#### US-261118.221254-AC-Fault-01: Unresolved Blocking Questions, Fit-Criterion Conflicts, or `<100%` Clause Conservation Block `Ready` State

> **Superseded on 2026-11-28:** This historical acceptance contract marked stories generated by ProductRequire analysis as Blocked. ProductRequire analysis no longer creates stories; see `US-261118.221254-AC-Fault-03`.

- **FROM**
  - **Example:** `CEX-03`
  - **Rule:** `RULE-03`, `RULE-04`
- **GIVEN**
  - An analyzed PRD contains unanswered blocking `Pink Questions` (`DontKnow` / missing actor, value, or `AskWhy` provenance), mutually incompatible Fit Criteria (`Conflicts`), unhandled Non-Event/CRUD gaps, or any PRD clause lacking an explicit disposition in `README_ProductRequirements.md`
- **WHEN**
  - `SPEC_analyzeProductRequire` evaluates the Stage 1 EPIC `## Story Readiness Snapshot` and PRD Completeness Gate
- **THEN**
  - The command `MUST` record every conflict, ambiguity warning, and open question in `README_ProductRequirements.md` (`Open Issues`) and the affected `todoUS/*-UserStory.md` (`Initial Acceptance Questions`), `MUST` mark affected `todoUS` stories `Blocked` / NOT ready for `SPEC_openUserStory`, `MUST` block archival/completion if clause conservation is `<100%`, and `MUST` halt on `ONE-MORE-THING` rather than inventing thresholds or silently dropping rules.
- **COUNTER**
  - Slices whose clauses are `100%` conserved with zero blocking questions or unresolved conflicts are marked `Ready` for `SPEC_openUserStory`.

**Open Questions:** None

#### US-261118.221254-AC-Fault-02: Workspace Drift, Missing Resolved PRD Root, or Unconverted Binary Inputs Handled Safely

- **FROM**
  - **Example:** `CEX-04`
  - **Rule:** `RULE-05`, `RULE-09`
- **GIVEN**
  - Multiple metaspec roots (`.catdd/metaspec`, `.agents/metaspec`, `.catdd/spec`) are simultaneously populated or disagree with `projectContext.md`, OR `SPEC_analyzeProductRequire` is called with `next_wave` / `reconcile_delta` when the resolved living PRD root is absent or unreadable, OR a configured `custom_prd_dir` / `custom_prd_file` is invalid, OR `SPEC_importProductRequire` receives an unconverted/unreadable binary `.pdf`/`.docx`
- **WHEN**
  - Workspace resolution and input precondition checks execute
- **THEN**
  - The command `MUST` abort cleanly with zero partial writes or lane moves, route multi-workspace drift to `HARNESS_migrateMetaspec`, route a missing resolved PRD root to `prd_operation: decompose` (or `ASK`), reject invalid configured roots, and require converting `.pdf`/`.docx` sources to Markdown (via document conversion skills/tools) before deterministic import.
- **COUNTER**
  - A single valid `metaspec_root`, an existing resolved PRD root (for `next_wave`/`reconcile_delta`), valid in-repository configured paths, and readable Markdown inputs proceed normally.

**Open Questions:** None

#### US-261118.221254-AC-Fault-03: PRD Gaps Block Story Materialization Without Losing the PRD

- **FROM**
  - **Example:** `CEX-05`
  - **Rule:** `RULE-03`, `RULE-04`, `RULE-10`
- **GIVEN**
  - A PRD has blocking questions, conflicting fit criteria, incomplete clause disposition, or a selected feature marked blocked
- **WHEN**
  - `SPEC_analyzeProductRequire` analyzes the PRD or `SPEC_analyzeFeature` receives the affected PRD feature ID
- **THEN**
  - `SPEC_analyzeProductRequire` `MUST` preserve the gaps in the living PRD and halt for unresolved developer decisions without creating `todoUS`. `SPEC_analyzeFeature` `MUST NOT` mark an affected story Ready while its selected feature has unresolved blocking issues. Clause conservation below 100% `MUST` block completion, and the command `MUST` ask rather than invent requirements.
- **COUNTER**
  - A fully conserved PRD feature with no blocking questions or fit conflicts may produce a Ready story through `SPEC_analyzeFeature`.

**Open Questions:** None

TP/TC references are not definitions. Reconcile each TP's owning AC and covering TC rather than inferring links from numeric suffixes; authoritative TP definitions and links stay in verification design.

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `BR-01` | `SPEC = youWantR + iWhyD + aiHowC` is the living product/engineering specification, whereas `<metaspec_root>/` holds temporal process control and provenance (`metaspec`). | Fact | Store the living macro PRD in project-root `README_ProductRequirements.md` (`youWantR`), while keeping raw PRD snapshots + `## Chat History` in `<metaspec_root>/analyzedNews/*-ProductRequire.md`. |
| `BR-02` | Every explicit functional, boundary, data, and error clause in an analyzed PRD `MUST` be conserved (`100%` disposition accounting across `MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`). | Constraint | Include an enumerated Atomic PRD Clause & Fit-Criterion Ledger in `README_ProductRequirementsTemplate.md` and gate `SPEC_analyzeProductRequire` against silent summarization loss (`Zero2Repo` law). |
| `BR-03` | Product boundaries (`PUC`) and `@[SUT]` slices derive from Business Events, Non-Events, Data CRUD checks, and Brown Cow essence (`What` above the line), while premature `How` implementation hints belong in a separate solution quarantine (`Volere #27`). | Constraint | Separate `youWantR` obligations from `## Candidate Solution Ideas & Tech Constraints` in `README_ProductRequirements.md` and ban implementation code / fake DB-plumbing stories in `todoUS/`. |
| `BR-04` | Progressive PRD disclosure (Wave 1 focus; Waves `2..K` held in `Waiting Room`) avoids upfront full-backlog generation and improves reviewability. | Inference | `SPEC_analyzeProductRequire` updates wave state in the PRD; the developer selects a `PRD-CAP-*` feature and `SPEC_analyzeFeature` creates its story just in time. |
| `BR-05` | User-facing PRD-derived stories require public-entrypoint verification (`SysTesting` / `UserTesting`) in addition to `UnitTesting` so internal helper tests cannot mask unwired entrypoints (`FeatureLoop` 75.3% verification gap). | Constraint | Require `SPEC_analyzeFeature` to populate public-entrypoint `SysTesting`/`UserTesting` obligations in `## Story Completion Conditions (EPIC E3.4)` for user-facing selected features. |
| `BR-06` | `README_UserStories.md` is universally mandatory across all SpecCoding repositories, whereas `README_ProductRequirements.md` is conditionally mandatory when PRD workflows are used and optional in small `Rabbit` repositories. | Constraint | Keep `README_UserStories.md` as the single Story/AC identity registry and guard downstream `SPEC_*` commands so `README_ProductRequirements.md` is synchronized when present without breaking non-PRD repos. |
| `BR-07` | This story separates stable method semantics from portable command procedure. | Constraint | Put language-agnostic Product Requirements meaning in `methodPrompts/`; keep `SPEC_*` procedure, input/output, and conflict guards in `slashCommands/` with references back to the method source. |
| `BR-08` | Delivery scope is an observable contract, not an implementation preference. | Constraint | Modify only `slashCommands/**` and `methodPrompts/**`; preserve deferred surfaces unchanged and report them as deferrals rather than silently including them. |
| `BR-09` | Source-only documentation changes still need deterministic RED/GREEN evidence when a practical local contract test exists. | Constraint | Use one POSIX shell contract test inside `slashCommands/tests/`; it verifies source structure and traceability without pretending to execute product runtime behavior. |

**Business Rule Decision:** all rules explicit

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Built-in `.pdf` / `.docx` / `.epub` binary parser inside shell installer scripts | `P1 Capability` | `slashCommands` is plain Markdown and code-agent-agnostic; binary conversion belongs to agent document-conversion skills (`convert-pdf-to-md`, etc.) before/during intake | Keep outside `slashCommands` core; reference conversion skills as optional pre-step | excluded |
| Runnable `specCodeAgentCLI` TypeScript/Node execution of `SPEC_import/analyzeProductRequire` | `P0 Functional` | The developer restricted this story to `slashCommands/` and `methodPrompts/`; CLI runtime and its design surfaces are outside scope | Defer execution and CLI contract changes to a separate CLI story | deferred |
| Dedicated VS Code extension UI panel for visual PRD Wave / Waiting Room graph | `P1 Interaction` | `plugExtentions/VSCode:v0.1` (`US-261115.105903`) is scoped to `install/update/diagnose` + `SPEC/TEST/HARNESS` status | Defer to `plugExtentions/VSCode` `v0.2+` | deferred |
| Additional book comparative studies (*Shape Up*, *The PRFAQ Framework*, *Discover to Deliver*) | Reference research | Research artifacts under `refDocs/books/` are independent reference studies and do not block `Px-SpecFlow` PRD support | Add incrementally whenever new digital books are placed in `refDocs/` | deferred |

**Split Decision:** keep the method contract, `README_ProductRequirementsTemplate.md`, `SPEC_importProductRequire`, `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`), and `slashCommands/` flow/command integration together as one cohesive source-layer story. Installer, adapter, skill packaging, CLI, extension, root-document, and script updates are separate follow-up work.

---

## Scope

### In scope

- Define Product Requirements method semantics and artifact ownership in `methodPrompts/`, including the living PRD as macro `youWantR`, PRD identities, waves, delta evolution, solution quarantine, identity preservation, and selected-feature story handoff.
- Create `slashCommands/tests/product_requirements_contract.sh` as a dependency-free POSIX shell contract test with a stable SUT declaration and assertions covering all required source artifacts.
- Create `slashCommands/templates/README_ProductRequirementsTemplate.md` with `## Usage Example` and the required requirements-engineering sections.
- Create `slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md` and `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md` supporting `decompose`, `next_wave`, and `reconcile_delta`.
- Extend `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md` to accept a selected `PRD-CAP-*` feature ID and create one traceable `todoUS` story without changing or moving the PRD.
- Wire the behavior across only the relevant files under:
  - `slashCommands/flows/`
  - `slashCommands/commands/Px-SpecFlow/`
  - `slashCommands/templates/`
  - `slashCommands/README*.md`
- Preserve EN/ZH heading parity for the `slashCommands/` surfaces that are changed.
- Execute existing repository checks read-only where they verify command completeness, Markdown contracts, and methodology consistency.

### Non-goals

- Replacing `README_UserStories.md` as the mandatory Story ID / `StoryIdAlias` / `CaTDD-AC` status registry.
- Requiring small non-PRD (`Rabbit`) repositories to create `README_ProductRequirements.md` when they only process isolated issues or features.
- Dumping all Wave `1..K` user stories into `todoUS/` upfront without wave gating.
- Editing installers, generated adapters, `agentSkills/`, `codeAgents/`, VS Code extensions, product project-root README SPEC docs, `refDocs/`, or scripts outside `slashCommands/tests/` as part of this story. The active story, task plan, and `README_UserStories.md` are SpecCoding lifecycle artifacts and are exempt when updated by their owning `SPEC_*` commands.
- Implementing runnable TypeScript CLI code or extension UI behavior.

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` for the `slashCommands` + `methodPrompts` source-contract SUT through `slashCommands/tests/product_requirements_contract.sh`; executable `SysTesting` and product-runtime behavior remain deferred |
| **Required `TestScope` & Environment** | `realSysRtm` against the local repository filesystem in POSIX shell; no network access, product runtime execution, source-tree mutation, or writes outside a temporary test directory |
| **Required CaTDD Categories** | Mandatory `P0 Functional` set (`Typical`, `Edge`, `Misuse`, `Fault`) covering all 15 active `US-261118.221254-AC-*` acceptance criteria; the 4 superseded AC identities remain traceable but are not current behavior |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md` as lifecycle trace, the method prompts named in `## Traceability`, `slashCommands/tests/product_requirements_contract.sh`, `slashCommands/templates/README_ProductRequirementsTemplate.md`, the Product Requirements commands, `SPEC_analyzeFeature.md`, relevant `Px-SpecFlow` flow files, and relevant slash-command catalog/template/README surfaces |
| **Not-Done Conditions (`MUST NOT close if`)** | The local contract test is absent or not initially RED, any of the 15 active P0 ACs lacks source verification, the method layer omits Product Requirements semantics, `README_ProductRequirementsTemplate.md` lacks `## Usage Example`, ProductRequire analysis creates `todoUS`, PRD feature-ID traceability is lost, unknown/retired PRD feature IDs cause writes, configured paths escape the repository, changed EN/ZH slash-command heading mirrors drift, an existing required check fails, inline HTML `<br>` appears in Markdown tables, any deferred product surface is modified, or developer-approved commits are missing |
| **Approved Deferrals** | Executable `SysTesting`, installer and adapter generation, `agentSkills/` packaging, CLI runtime and usage-design changes, VS Code extension PRD wave viewer, product project-root README SPEC updates, scripts outside `slashCommands/tests/`, and future `refDocs/books/` comparative studies |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | Existing tests may expect root-document, installer, or runtime Product Requirements coverage that this source-only story intentionally defers. | Medium | Report those failures as explicit scope gaps; do not modify `scripts/`, product root README docs, installers, adapters, or runtime test surfaces. Use only the local contract test under `slashCommands/tests/`. |
| 2 | `Px-SpecFlow.md` and `Px-SpecFlow_ZH.md` may require exact heading-count parity inside `slashCommands/`. | High | Update the two flow files in lockstep and verify their title/heading parity using existing read-only checks. Root `README_UbiLang*` documents are outside this story. |
| 3 | Overloading `README_ProductRequirementsTemplate.md` with all 27 Volere sections verbatim would recreate "Markdown Madness". | Medium | Keep `README_ProductRequirementsTemplate.md` high-signal and compact (8 focused tables/sections + `## Usage Example`), scaling ceremony by `Rabbit / Horse / Elephant` profile. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Should PRD commands be named intuitively (`SPEC_importDraftPRD` / `SPEC_analyzeProductRequireDocument`) or named after deep research into PRD + LLM & requirements engineering? | Developer (`BRAINSTORM` Turn 2–5) | yes | Research synthesis (`PRD_with_LLM_vs_CaTDD.md` + Volere 3e) & Developer | answered: Drop `Draft` (keep `prd_maturity` as input); lock canonical names after research |
| 2 | Where should the living PRD live given `.catdd/metaspec` is progress `metaspec` while `SPEC = youWantR + iWhyD + aiHowC`? | Developer (`BRAINSTORM` Turn 8) | yes | Developer architectural insight | answered: Project-root `README_ProductRequirements.md` holds the living macro `youWantR` PRD; `README_UserStories.md` realizes/supports it via traceable slices; `analyzedNews/` archives raw inputs + `## Chat History` |
| 3 | Exact canonical filenames and slash command names? | CodeAgent (`BRAINSTORM` Turn 8–9) | yes | Developer (`BRAINSTORM` Turn 9) | answered: `README_ProductRequirements.md` (`README_ProductRequirementsTemplate.md`) + `SPEC_importProductRequire` + `SPEC_analyzeProductRequire` |
| 4 | Should we use a 2-command symmetric topology or 3-command topology (`+ SPEC_slicePRD`)? | Step 1 Feature Tree & Command Topology | yes | Developer (`BRAINSTORM` Turn 9 & Q2) | answered: 2-command symmetric pair (`SPEC_importProductRequire` + `SPEC_analyzeProductRequire`) |
| 5 | Which operations should `SPEC_analyzeProductRequire` cover (`decompose` only vs. `decompose + next_wave + reconcile_delta`)? | Step 3 Scenario discovery (`BRAINSTORM` Q2) | yes | Developer (`BRAINSTORM` Q2) | answered: Full lifecycle (`decompose` + `next_wave` + `reconcile_delta`) |
| 6 | Should this capability be implemented directly in place or executed through a `Px-SpecFlow` story in `.catdd/spec/` first? | Process governance (`BRAINSTORM` Q1) | yes | Developer (`BRAINSTORM` Q1) | answered: Run via SpecFlow story first (`.catdd/spec/` + `README_UserStories.md`) |
| 7 | Where should a project place the living PRD and its supporting documents? | Developer (`2026-11-28` clarification) | yes | Developer | answered: `custom_prd_file` wins; otherwise `custom_prd_dir` contains root `README_ProductRequirements.md` plus progressively disclosed supporting files/subdirectories; otherwise use the project-root default. |
| 8 | Which command creates a `todoUS` story from a PRD feature? | Developer (`2026-11-28` clarification) | yes | Developer | answered: `SPEC_analyzeProductRequire` creates/evolves only the PRD; `SPEC_analyzeFeature` consumes a selected PRD feature ID and creates the story. |
| 9 | How does `SPEC_analyzeFeature` support PRD feature IDs without removing its existing imported-feature input? | Developer (`2026-11-28` clarification) | yes | Developer | answered: retain `pending_feature` from `SPEC_importFeature` and add `prd_feature_id` as another source; if both are supplied, `prd_feature_id` wins and the pending file remains untouched. |
| 10 | What happens when a PRD feature ID is unknown or retired? | Developer (`2026-11-28` clarification) | yes | Developer | answered: reject before writes, report the invalid/retired ID, and ask for a valid current ID. |
| 11 | Which implementation surfaces are authorized for this story? | Developer (`2026-11-28` scope decision) | yes | Developer | answered: only `slashCommands/` and `methodPrompts/`; installer, adapter, skill packaging, CLI, extension, root README, reference-document, and script changes are deferred. |
| 12 | How can a source-only story satisfy RED/GREEN without widening the write boundary? | Developer (`2026-11-28` clarification) | yes | Developer | answered: allow one dependency-free executable contract test under `slashCommands/tests/`; it verifies Markdown source structure and traceability without executing product runtime behavior or changing files outside that allowed tree. |

**Gate:** All pre-open and scope questions are answered. The requirement update is synchronized with the project ledger; run `SPEC_reviewUserStory` before implementation proceeds.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-MODAL` | Conflating `PRD` with `SPEC` (`ProductSpec`) vs. `youWantR` | Initial naming exploration | Resolved via `README_UbiLang.md` (`SPEC = youWantR + iWhyD + aiHowC`): named `README_ProductRequirements.md` and `SPEC_import/analyzeProductRequire` to stay strictly in `youWantR` without synonym drift. |
| 2 | `SMELL-BOUND` | Unbounded upfront story fan-out (`1 PRD -> N todoUS`) causing review overload | Naive PRD decomposition | Bounded explicitly: all features and clauses remain traceable in the living PRD; `next_wave` updates PRD wave state, and only a developer-selected `PRD-CAP-*` passed to `SPEC_analyzeFeature` creates a story. |
| 3 | `SMELL-BRANCH` | Unstated behavior on mid-project PRD edits (`v1 -> v2`), single-feature `Rabbit` inputs, or `abortUS` misuse | Lifecycle edge/error paths | Bound explicitly across `AC-Typical-07` (`reconcile_delta`), `AC-Edge-01` (`Rabbit` / `US-*` routing), `AC-Misuse-01..02`, and `AC-Fault-02..03` with `MUST` / `MUST NOT` predicates. |

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md` |
| Research synthesis (9 PRD+LLM papers + 2 SDD blogs) | `refDocs/papers/PRD_with_LLM_vs_CaTDD.md`, `refDocs/papers/PRD_with_LLM_vs_CaTDD_ZH.md` |
| Requirements engineering book study (Volere 3e) | `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md`, `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD_ZH.md` |
| Existing intake/analysis baseline | `slashCommands/commands/Px-SpecFlow/SPEC_importIssue.md`, `slashCommands/commands/Px-SpecFlow/SPEC_importFeature.md`, `slashCommands/commands/Px-SpecFlow/SPEC_importUserStory.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeIssue.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md` |
| SpecFlow lifecycle & template baseline | `slashCommands/flows/Px-SpecFlow.md`, `slashCommands/SPEC_slashCommandTemplate.md`, `slashCommands/templates/README_UserStoriesTemplate.md` |
| Method source of truth | `methodPrompts/CaTDD_methodPrompt.md`, `methodPrompts/CaTDD_methodPrompt-workflow.md`, `methodPrompts/CaTDD_methodPrompt-testStructure.md`, and relevant method guides |
| Local contract verification | `slashCommands/tests/product_requirements_contract.sh` |
| Scope decision | Developer instruction on `2026-11-28`: only `slashCommands/` and `methodPrompts/` may change |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language reference | `README_UbiLang.md`, `README_UbiLang_ZH.md` (consume only; do not modify in this story) |
| Parent story | None (root capability story for macro `youWantR` PRD support) |
| Sub-UserStory candidates | Recorded in `## Sub-UserStory Candidates` (`deferred` / `excluded`) |
| This story ID / Alias | `US-specDeveloper-supportProductRequirementsInSpecFlow` / `US-261118.221254` |

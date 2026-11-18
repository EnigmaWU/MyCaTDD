# Support Living Product Requirements (`README_ProductRequirements.md` & `SPEC_import/analyzeProductRequire`) in `Px-SpecFlow`

> **Story ID:** US-specDeveloper-supportProductRequirementsInSpecFlow | **State:** todo | **Priority:** P0
> **StoryIdAlias:** US-261118.221254
> **CreatedAt:** 2026-11-18T22:12:54+08:00
> **Source:** `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Story Statement

**As a** SpecCoding developer or product owner building or evolving a multi-capability software product with CaTDD `Px-SpecFlow`,
**I want** portable `SPEC_importProductRequire` and `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`) commands paired with a living project-root `README_ProductRequirements.md` SPEC surface (`slashCommands/templates/README_ProductRequirementsTemplate.md`) that capture raw/multimodal PRD inputs, maintain a Volere-and-research-grounded living macro `youWantR` model (`PAM` goals, `Event -> BUC -> PUC` boundary, 100% clause & Fit-Criterion conservation, cross-story workflow invariants, 6-axis hidden NFR assumptions, `Waiting Room` Waves `2..K`, and quarantined solution hints), and materialize wave-scoped `todoUS/*-UserStory.md` slices registered in `README_UserStories.md`,
**So that** `youWantR` in `SPEC = youWantR + iWhyD + aiHowC` preserves complete product intent without 90–99% tail-rule evaporation, premature `HOW` pollution, or upfront Waterfall "Markdown Madness", while keeping `README_ProductRequirements.md` and `README_UserStories.md` synchronized across waves and PRD revisions.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Macro `youWantR` living PRD surface (`README_ProductRequirements.md`) + `SPEC_importProductRequire` + `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`), confirmed across multi-turn `BRAINSTORM` |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Portable template & command files, adapter generation via `installCaTDD*.sh` & `makeSkill.sh`, EN/ZH flow/guide mirrors, and deterministic bash contract assertions in `scripts/test_*.sh` |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | 10 atomic P0 CaTDD-ACs across `Typical` (4), `Edge` (2), `Misuse` (2), and `Fault` (2) backed by `EX-01..EX-07` and `CEX-01..CEX-04` |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every `From` cites concrete `EX-*`/`CEX-*` and `RULE-*` grounded in 9 PRD+LLM papers (`PRD_with_LLM_vs_CaTDD.md`), 2 practitioner critiques, Volere 3e (`Mastering-the-Requirements-Process-3e_vs_CaTDD.md`), and developer `BRAINSTORM` decisions |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Explicit handling of `test_readme_templates.sh`, `check_readme_mirror.sh`, `test_specflow_*.sh`, workspace resolution, and `Rabbit / Horse / Elephant` proportionality |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | `## Story Completion Conditions` requires template, both `SPEC_*` commands, flow/doc/UbiLang updates, adapter generation, and 100% green `scripts/test_*.sh` + `check_readme_mirror.sh` |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | Registered `US-specDeveloper-supportProductRequirementsInSpecFlow` / `US-261118.221254` in `README_UserStories.md` and qualified `US-261118.221254-AC-*` IDs |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | All 6 `Initial Acceptance Questions` resolved with developer confirmation |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | Cohesive portable SpecFlow command + template + test-contract slice inside `slashCommands/`, docs, and `scripts/`; runnable `specCodeAgentCLI` binary and GUI extensions remain out of scope |
| Ready decision | Stage 1 Sufficiency Gate | Ready | All blocking questions answered and registered in `README_UserStories.md`; ready for `SPEC_openUserStory` |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | Completes the missing macro `youWantR` pillar in `SPEC = youWantR + iWhyD + aiHowC`, enabling CaTDD to govern real-world multi-feature PRDs from discovery through evolution. |
| User Value | 9 | Eliminates manual multi-story PRD slicing, prevents 90–99% tail-rule loss (`Zero2Repo`), and avoids Spec-Kit/Kiro "Markdown Madness" via wave-gated `Waiting Room` materialization. |
| Cost / Effort | 5 | Requires 1 new README template, 2 new `SPEC_*` command files, coordinated updates across `Px-SpecFlow` (EN/ZH), `UbiLang` (EN/ZH), guides, companion `SPEC_*` commands, installers, and bash contract tests. |
| Risk / Complexity | 3 | Well-bounded by existing `Px-SpecFlow` command/template patterns and comprehensive deterministic `scripts/test_*.sh` regression suites. |

**Priority Score:** (9 + 9) / (5 + 3) = **2.25** | **Priority:** P0

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-specDeveloper-supportProductRequirementsInSpecFlow` | Support living `README_ProductRequirements.md` and `SPEC_import/analyzeProductRequire` in `Px-SpecFlow` | Analyzed feature `20261118-prd-specflow-support-Feature.md` |
| Blue Rule | `RULE-01` | `SPEC_importProductRequire` (`Linear` CoT, Flash Speed) performs lossless intake into `<metaspec_root>/pendingNews/*-ProductRequire.md` with `import_mode: inline \| subagent \| auto` (defaulting `auto` to `subagent` for long/multimodal PRDs `>120` lines or `>8KB`), recording `prd_maturity` (`seed \| draft \| baseline \| revision`), `prd_source_kind` (`prd \| brd \| srs \| rfp \| product_brief`), and a literal structural inventory without synthesizing `US-*` or `AC-*`. | `AC-Typical-01`, `AC-Misuse-01` |
| Blue Rule | `RULE-02` | `SPEC_analyzeProductRequire` (`ReACT + ToT` CoT, High Performance escalating to SOTA when architecture-shaping) defaults to `analysis_mode: BRAINSTORM` using a 5-module recursive closed-form option tree (3–5 ranked options + `DontCare` [`projectContext` default] + `DontKnow` [`Pink Question`]), and enforces `Rabbit / Horse / Elephant` proportionality (routing single-feature `Rabbit` inputs to `SPEC_analyzeFeature`/`SPEC_analyzeIssue` and already-structured `US-*` docs to `SPEC_importUserStory`). | `AC-Typical-02`, `AC-Edge-01` |
| Blue Rule | `RULE-03` | `README_ProductRequirements.md` (seeded from `slashCommands/templates/README_ProductRequirementsTemplate.md`) is the living macro `youWantR` SPEC surface holding: `PAM` Goals, Work/Product Boundary (`Event + Non-Event -> BUC -> Brown Cow Essence -> PUC`), Domain Glossary & Data Dictionary + Event-CRUD Matrix, Atomic PRD Clause & Fit-Criterion Ledger (`100%` disposition conservation + `Originator` + `Sat/Dissat` + `Conflicts`), Cross-Story Workflow Invariants, 6-Axis Hidden NFR Sweep (`W(R) \setminus E(R)`), Requirement Dependency DAG (`Wave 1` vs. Volere `#26 Waiting Room` Waves `2..K`), and Volere `#27 Candidate Solution Ideas & Brownfield Touchpoints` (`REUSE / EXTEND / NEW` quarantined for `iWhyD`). | `AC-Typical-02`, `AC-Edge-02`, `AC-Fault-01` |
| Blue Rule | `RULE-04` | `SPEC_analyzeProductRequire` defaults `wave_scope` to `wave_1` (Walking Skeleton / MVP): only the selected wave is materialized into `todoUS/*-UserStory.md` and registered in `README_UserStories.md` (with `FROM` tracing to `PRD-*` IDs and user-facing slices declaring public-entrypoint `SysTesting`/`UserTesting` in `## Story Completion Conditions`), while Waves `2..K` remain in `README_ProductRequirements.md` `Waiting Room` until `prd_operation: next_wave` is invoked, and raw input + mandatory `## Chat History` is archived to `<metaspec_root>/analyzedNews/*-ProductRequire.md`. | `AC-Typical-02`, `AC-Typical-03`, `AC-Fault-01` |
| Blue Rule | `RULE-05` | `SPEC_analyzeProductRequire` with `prd_operation: reconcile_delta` diffs an imported PRD revision against `README_ProductRequirements.md` and `README_UserStories.md` (`UNCHANGED`, `ADDED`, `MODIFIED`, `RETIRED`), preserving registered `StoryIdAlias` and `CreatedAt` across `doneUS`/`doingUS`/`todoUS`; meanwhile `SPEC_updateUserStory`, `SPEC_reviewUserStory`, `SPEC_takeArchDesign`, `SPEC_takeDetailDesign`, `SPEC_commitPreStoryWorks`, `SPEC_whatsNextTask`, and `SPEC_showMeStatus` keep `README_ProductRequirements.md` synchronized when present. | `AC-Typical-03`, `AC-Misuse-02`, `AC-Fault-02` |
| Blue Rule | `RULE-06` | `scripts/installCaTDD.sh`, `scripts/installCaTDD4Custom.sh`, and `agentSkills/makeSkill.sh` expose thin adapters and packaged templates for `SPEC_importProductRequire`, `SPEC_analyzeProductRequire`, and `README_ProductRequirementsTemplate.md`, while all EN/ZH mirrors (`Px-SpecFlow_ZH.md`, `README_UbiLang_ZH.md`, `slashCommands/README_UserGuide_ZH.md`) preserve heading parity. | `AC-Typical-04` |
| Blue Rule | `RULE-07` | Orientation & mode safety invariants hold: PRD intake and analysis belong to requirements work and `MUST` halt `execution_mode: autonomousMode` back to `manualMode`; command-level `analysis_mode: AUTONOMOUS` is opt-in only and never switches the story lifecycle to `autonomousMode`; `abortUS/*` inputs are forbidden and route to `SPEC_analyzeAbortedUserStory`. | `AC-Edge-01`, `AC-Misuse-01` |
| Blue Rule | `RULE-08` | Anti-"Faux Agile" & conditional macro-surface rule: standalone `todoUS` stories `MUST` state observable user/caller outcomes (never internal DB/DTO plumbing tasks or embedded implementation code), and `README_ProductRequirements.md` is conditional (`MUST` when a project uses PRD workflows, optional for small non-PRD `Rabbit` repos while `README_UserStories.md` stays universally mandatory). | `AC-Edge-02`, `AC-Misuse-01` |
| Blue Rule | `RULE-09` | Workspace resolution (`MetaspecWorkspaceResolution.md`), `StoryIdAlias` uniqueness, and constitutional security invariants (`K-SEC-01..04`) hold across all file paths, multimodal conversions, and registry writes. | `AC-Misuse-02`, `AC-Fault-02` |
| Green Example | `EX-01` | Developer imports a 450-line converted-Markdown fintech PRD via `/SPEC_importProductRequire`; `import_mode=auto` selects `subagent`, writes `.catdd/metaspec/pendingNews/20261118-merchant-settlement-ProductRequire.md` with verbatim text, `prd_maturity: draft`, section/persona/TBD inventory, zero synthesized stories, and `next_command = SPEC_analyzeProductRequire`. | `AC-Typical-01` |
| Green Example | `EX-02` | Developer runs `/SPEC_analyzeProductRequire` (`prd_operation: decompose`, `analysis_mode: BRAINSTORM`); after 5-module option-tree Q&A, command creates `README_ProductRequirements.md` with 18 conserved `PRD-CL-*` clauses, 3 cross-story invariants, CRUD/Non-Event checks, Wave 1 (2 MVP stories) materialized in `todoUS/` + `README_UserStories.md`, Waves 2–3 (6 slices) stored in `Waiting Room`, Redis implementation hints quarantined in `Candidate Solution Ideas`, and raw PRD + `## Chat History` archived in `analyzedNews/20261118-merchant-settlement-ProductRequire.md`. | `AC-Typical-02` |
| Green Example | `EX-03` | After Wave 1 stories close in `doneUS/`, developer runs `/SPEC_analyzeProductRequire` with `prd_operation: next_wave` (`target_wave: Wave-2`); command reads `README_ProductRequirements.md` + updated `projectContext.md`/`README_ArchDesign.md`, materializes the 3 Wave-2 `todoUS/*-UserStory.md` stories with brownfield `REUSE/EXTEND` links, updates `README_UserStories.md` and Wave-2 status in `README_ProductRequirements.md`. | `AC-Typical-03` |
| Green Example | `EX-04` | Stakeholder delivers `PRD v2` changing settlement fee rounding and retiring CSV export; developer imports it via `/SPEC_importProductRequire` (`prd_maturity: revision`) and runs `/SPEC_analyzeProductRequire` (`prd_operation: reconcile_delta`), which classifies clauses `UNCHANGED`/`MODIFIED`/`ADDED`/`RETIRED`, keeps closed Wave-1 `StoryIdAlias` intact, spawns a delta story for fee rounding, retires the unmaterialized CSV slice in `Waiting Room`, updates `README_ProductRequirements.md`, and archives `v2` + `## Chat History` in `analyzedNews/`. | `AC-Typical-03` |
| Green Example | `EX-05` | Running `scripts/installCaTDD.sh` for `ChatCopilotLocal`, `ChatCopilotAgentHost`, and `Codex` generates `SPEC_importProductRequire.prompt.md` / `spec-import-product-require` and `SPEC_analyzeProductRequire.prompt.md` / `spec-analyze-product-require`, copies `README_ProductRequirementsTemplate.md`, and passes all 22 `scripts/test_*.sh` + `scripts/check_readme_mirror.sh`. | `AC-Typical-04` |
| Green Example | `EX-06` | Developer passes a 10-line single-endpoint tweak to `SPEC_analyzeProductRequire`, which detects a `Rabbit` single-feature input and recommends `SPEC_analyzeFeature`; conversely, for a 1-paragraph greenfield `seed` brief spanning 4 capabilities, it runs the 5-module option tree (`DontCare` -> `projectContext` default, `DontKnow` -> `Pink Question`). | `AC-Edge-01` |
| Green Example | `EX-07` | Draft PRD says `"Store retry_count BIGINT in PostgreSQL and use Kafka consumer group"`; `SPEC_analyzeProductRequire` lifts the `youWantR` obligation above the Brown Cow line ("preserve retry limit across process restarts") and quarantines PostgreSQL/Kafka hints into `README_ProductRequirements.md` `## Candidate Solution Ideas & Tech Constraints` for `SPEC_takeArchDesign`. | `AC-Edge-02` |
| Green Counter-Example | `CEX-01` | Caller invokes `SPEC_analyzeProductRequire` on `.catdd/metaspec/abortUS/20260901-foo-UserStory.md` or with `execution_mode: autonomousMode` expecting headless PRD approval; command stops immediately, routes `abortUS` to `SPEC_analyzeAbortedUserStory`, and forces `manualMode` at the orientation boundary. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-02` | During `reconcile_delta`, an updated clause tries to overwrite an already-closed story's `StoryIdAlias` or write to `../../outside/README_ProductRequirements.md`; command halts before mutation and blocks registration/path escape. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-03` | PRD contains conflicting Fit Criteria (`PRD-NFR-01`: synchronous cross-region audit write on every call vs. `PRD-NFR-02`: `p99 <= 5ms` offline-capable latency) and 2 unanswered blocking `Pink Questions`; `SPEC_analyzeProductRequire` records the conflict in `README_ProductRequirements.md`, marks generated Wave-1 `todoUS` `Blocked` (NOT ready for `SPEC_openUserStory`), and halts via `ONE-MORE-THING`. | `AC-Fault-01` |
| Green Counter-Example | `CEX-04` | Both `.catdd/metaspec/` and `.catdd/spec/` are populated (or `prd_operation: next_wave` is called when `README_ProductRequirements.md` does not exist, or raw `.pdf` was not converted to Markdown first); command halts with zero partial writes and names `HARNESS_migrateMetaspec` / `decompose` / PDF-to-MD conversion. | `AC-Fault-02` |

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
    Macro --> LivingPRD["Create/Update Project-Root README_ProductRequirements.md (Wave 1 + #26 Waiting Room Waves 2..K)"]
    Macro --> Archive["Move Raw PRD + ## Chat History to <metaspec_root>/analyzedNews/*-ProductRequire.md"]
    LivingPRD --> GateCheck{"Blocking Pink Qs or Fit Conflicts?"}
    GateCheck -- "YES" --> BlockedUS["Write Wave 1 todoUS Marked Blocked + ONE-MORE-THING Halt"]
    GateCheck -- "NO (100% Conserved)" --> ReadyUS["Write Wave 1 todoUS Marked Ready + Register in README_UserStories.md"]

    OpGate -- "next_wave (After Prior Wave Closes)" --> ReadWave["Read README_ProductRequirements.md Waiting Room + Current Brownfield Context"]
    ReadWave --> ReadyUS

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
| 2 | How do we avoid dumping 20 stale `todoUS/*.md` files upfront ("Markdown Madness") without losing Wave `2..K` clauses ("90–99% near-miss")? | Resolved via `PRD_with_LLM_vs_CaTDD.md` + Volere `#26`: conserve 100% of clauses and Waves `2..K` inside `README_ProductRequirements.md` (`Waiting Room`), materialize `wave_1` by default, and materialize later waves Just-in-Time via `prd_operation: next_wave`. |
| 3 | How are mid-project `PRD v1 -> v2` revisions handled without breaking closed/active `StoryIdAlias` identities? | Resolved with developer (`Full lifecycle`): `prd_operation: reconcile_delta` classifies clause deltas against `README_ProductRequirements.md` and `README_UserStories.md` without re-minting accepted `StoryIdAlias` mappings. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `prd_source` | input | Markdown file, URL, brief text, or converted `.pdf`/`.docx` MD | yes (for import) | Readable UTF-8 Markdown/text inside approved scope | Developer / PM / Conversion skill | `SPEC_importProductRequire` | Raw binary `.pdf`/`.docx` -> convert to MD first |
| `prd_maturity` | input | enum string | no | `seed \| draft \| baseline \| revision` (default: `draft`) | Developer / `SPEC_importProductRequire` | `pendingNews/*-ProductRequire.md`, `SPEC_analyzeProductRequire` | Outside enum -> reject / ask |
| `prd_source_kind` | input | enum string | no | `prd \| brd \| srs \| rfp \| product_brief` (default: `prd`) | Developer / `SPEC_importProductRequire` | `pendingNews/*-ProductRequire.md` | Outside enum -> reject / ask |
| `import_mode` | input | enum string | no | `inline \| subagent \| auto` (default: `auto`; `>120` lines or `>8KB` -> `subagent`) | Caller | `SPEC_importProductRequire` | Subagent remains strictly import-only |
| `prd_operation` | input | enum string | no | `decompose \| next_wave \| reconcile_delta` (default: `decompose`) | Caller | `SPEC_analyzeProductRequire` | `next_wave` / `reconcile_delta` require existing `README_ProductRequirements.md` |
| `wave_scope` | input | enum / wave ID | no | `wave_1 \| wave_<k> \| selected \| all` (default: `wave_1`) | Developer / `SPEC_analyzeProductRequire` | Story materializer | `all` requires explicit developer confirmation when `>4` slices |
| `README_ProductRequirements.md` | output (living `youWantR` SPEC) | Project-root Markdown (from `README_ProductRequirementsTemplate.md`) | yes (for PRD flows) | Conserved `PRD-CAP-*`, `PRD-CL-*`, `PRD-INV-*`, `PRD-NFR-*`, CRUD/Non-Event tables, Wave DAG + `Waiting Room`, `#27` Solution Quarantine | `SPEC_analyzeProductRequire`, `SPEC_updateUserStory` | Developers, `SPEC_reviewUserStory`, `SPEC_takeArchDesign`, `SPEC_takeDetailDesign` | Conditional in non-PRD `Rabbit` repos; `100%` clause disposition conservation |
| `<metaspec_root>/analyzedNews/*-ProductRequire.md` | output (archive) | Team-shared Markdown | yes (for `decompose` / `reconcile_delta`) | Normalized `status: analyzed` metadata + forward links (`readme_product_requirements`, `generated_todo_stories`, `project_story_ledger`) + mandatory `## Chat History` | `SPEC_analyzeProductRequire` | Audit & traceability | Never archived without `## Chat History` |
| `<metaspec_root>/todoUS/*-UserStory.md` | output (story slices) | Team-shared Markdown (`SpecTodoUserStoryTemplate.md`) | yes (per materialized slice) | Registered `US-<who>-<doWhat>` + `StoryIdAlias`, `FROM` linked to `PRD-*` IDs, public-entrypoint `SysTesting`/`UserTesting` completion condition on user-facing slices | `SPEC_analyzeProductRequire` | `SPEC_openUserStory` | Marked `Blocked` if open Pink Questions or Fit conflicts remain |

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

### Fault (InvalidFunc)

#### US-261118.221254-AC-Fault-01: Unresolved Blocking Questions, Fit-Criterion Conflicts, or `<100%` Clause Conservation Block `Ready` State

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

#### US-261118.221254-AC-Fault-02: Workspace Configuration Drift, Missing `README_ProductRequirements.md` on `next_wave`/`reconcile_delta`, or Unconverted Binary Inputs Handled Safely

- **FROM**
  - **Example:** `CEX-04`
  - **Rule:** `RULE-05`, `RULE-09`
- **GIVEN**
  - Multiple metaspec roots (`.catdd/metaspec`, `.agents/metaspec`, `.catdd/spec`) are simultaneously populated or disagree with `projectContext.md`, OR `SPEC_analyzeProductRequire` is called with `next_wave` / `reconcile_delta` when `README_ProductRequirements.md` is absent, OR `SPEC_importProductRequire` receives an unconverted/unreadable binary `.pdf`/`.docx`
- **WHEN**
  - Workspace resolution and input precondition checks execute
- **THEN**
  - The command `MUST` abort cleanly with zero partial writes or lane moves, route multi-workspace drift to `HARNESS_migrateMetaspec`, route missing `README_ProductRequirements.md` to `prd_operation: decompose` (or `ASK`), and require converting `.pdf`/`.docx` sources to Markdown (via document conversion skills/tools) before deterministic import.
- **COUNTER**
  - A single valid `metaspec_root`, an existing `README_ProductRequirements.md` (for `next_wave`/`reconcile_delta`), and readable Markdown inputs proceed normally.

**Open Questions:** None

TP/TC references are not definitions. Reconcile each TP's owning AC and covering TC rather than inferring links from numeric suffixes; authoritative TP definitions and links stay in verification design.

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `BR-01` | `SPEC = youWantR + iWhyD + aiHowC` is the living product/engineering specification, whereas `<metaspec_root>/` holds temporal process control and provenance (`metaspec`). | Fact | Store the living macro PRD in project-root `README_ProductRequirements.md` (`youWantR`), while keeping raw PRD snapshots + `## Chat History` in `<metaspec_root>/analyzedNews/*-ProductRequire.md`. |
| `BR-02` | Every explicit functional, boundary, data, and error clause in an analyzed PRD `MUST` be conserved (`100%` disposition accounting across `MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`). | Constraint | Include an enumerated Atomic PRD Clause & Fit-Criterion Ledger in `README_ProductRequirementsTemplate.md` and gate `SPEC_analyzeProductRequire` against silent summarization loss (`Zero2Repo` law). |
| `BR-03` | Product boundaries (`PUC`) and `@[SUT]` slices derive from Business Events, Non-Events, Data CRUD checks, and Brown Cow essence (`What` above the line), while premature `How` implementation hints belong in a separate solution quarantine (`Volere #27`). | Constraint | Separate `youWantR` obligations from `## Candidate Solution Ideas & Tech Constraints` in `README_ProductRequirements.md` and ban implementation code / fake DB-plumbing stories in `todoUS/`. |
| `BR-04` | Progressive wave materialization (`Wave 1` materialized first; Waves `2..K` held in `Waiting Room`) outperforms upfront full-backlog generation in both agent pass rate (`FeatureLoop` 64.1% vs. 40.3%) and human reviewability. | Inference | Default `wave_scope` to `wave_1` in `SPEC_analyzeProductRequire` (`decompose`) and provide `prd_operation: next_wave` for Just-in-Time brownfield materialization. |
| `BR-05` | User-facing PRD slices require public-entrypoint verification (`SysTesting` / `UserTesting`) in addition to `UnitTesting` so internal helper tests cannot mask unwired entrypoints (`FeatureLoop` 75.3% verification gap). | Constraint | Require `SPEC_analyzeProductRequire` to populate public-entrypoint `SysTesting`/`UserTesting` obligations in `## Story Completion Conditions (EPIC E3.4)` for user-facing slices. |
| `BR-06` | `README_UserStories.md` is universally mandatory across all SpecCoding repositories, whereas `README_ProductRequirements.md` is conditionally mandatory when PRD workflows are used and optional in small `Rabbit` repositories. | Constraint | Keep `README_UserStories.md` as the single Story/AC identity registry and guard downstream `SPEC_*` commands so `README_ProductRequirements.md` is synchronized when present without breaking non-PRD repos. |

**Business Rule Decision:** all rules explicit

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Built-in `.pdf` / `.docx` / `.epub` binary parser inside shell installer scripts | `P1 Capability` | `slashCommands` is plain Markdown and code-agent-agnostic; binary conversion belongs to agent document-conversion skills (`convert-pdf-to-md`, etc.) before/during intake | Keep outside `slashCommands` core; reference conversion skills as optional pre-step | excluded |
| Runnable `specCodeAgentCLI` TypeScript/Node execution of `SPEC_import/analyzeProductRequire` | `P0 Functional` | `specCodeAgentCLI` is currently UsageDesign-only; update its `README_UsageDesign.md` contract in this story and defer runtime code to the CLI implementation story | Defer runtime execution to `specCodeAgentCLI` implementation story | deferred |
| Dedicated VS Code extension UI panel for visual PRD Wave / Waiting Room graph | `P1 Interaction` | `plugExtentions/VSCode:v0.1` (`US-261115.105903`) is scoped to `install/update/diagnose` + `SPEC/TEST/HARNESS` status | Defer to `plugExtentions/VSCode` `v0.2+` | deferred |
| Additional book comparative studies (*Shape Up*, *The PRFAQ Framework*, *Discover to Deliver*) | Reference research | Research artifacts under `refDocs/books/` are independent reference studies and do not block `Px-SpecFlow` PRD support | Add incrementally whenever new digital books are placed in `refDocs/` | deferred |

**Split Decision:** keep `README_ProductRequirementsTemplate.md` + `SPEC_importProductRequire` + `SPEC_analyzeProductRequire` (`decompose`, `next_wave`, `reconcile_delta`) + `Px-SpecFlow`/adapter/test wiring together as one cohesive SpecFlow capability story so the intake/analysis pair, living `youWantR` template, and contract tests land atomically without broken intermediate references.

---

## Scope

### In scope

- Create `slashCommands/templates/README_ProductRequirementsTemplate.md` (with `## Usage Example` and Volere + LLM-research-grounded sections).
- Create `slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md` (`Linear` CoT) and `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md` (`ReACT + ToT` CoT supporting `decompose`, `next_wave`, and `reconcile_delta`).
- Wire `README_ProductRequirements.md` and `SPEC_import/analyzeProductRequire` across:
  - `slashCommands/flows/Px-SpecFlow.md` and `slashCommands/flows/Px-SpecFlow_ZH.md` (preserving EN/ZH heading parity)
  - `slashCommands/commands/Px-SpecFlow/README.md` and `slashCommands/SPEC_slashCommandTemplate.md`
  - Companion commands: `SPEC_updateUserStory.md`, `SPEC_reviewUserStory.md`, `SPEC_takeArchDesign.md`, `SPEC_takeDetailDesign.md`, `SPEC_commitPreStoryWorks.md`, `SPEC_whatsNextTask.md`, `SPEC_showMeStatus.md`
  - Root & guide docs: `slashCommands/templates/README_Template.md`, `README_UbiLang.md`, `README_UbiLang_ZH.md`, `README_UbiLangUSER.md`, `slashCommands/README_UserGuide.md`, `slashCommands/README_UserGuide_ZH.md`, `AGENTS.md`, `.github/instructions/catdd.instructions.md`, `codeAgents/specCodeAgentCLI/README_UsageDesign.md`, `agentSkills/user-story-centered-spec-coding/SKILL.md`, and relevant `devBooks/Action*` command tables if applicable
- Verify dynamic adapter generation and packaging in `scripts/installCaTDD.sh`, `scripts/installCaTDD4Custom.sh`, and `agentSkills/makeSkill.sh` (plus refreshing local gitignored `.catdd/` / `.github/prompts/` / `.agents/skills/` if installed locally).
- Extend and pass repository bash contract tests (`scripts/test_readme_templates.sh`, `scripts/test_specflow_execution_modes.sh`, `scripts/test_specflow_artifact_policy.sh`, `scripts/test_specflow_speckit_refinements.sh`, `scripts/test_specflow_commit_spans.sh`, `scripts/test_slashcommands_cot.sh`, `scripts/test_metaspec_workspace.sh`, `scripts/test_installCaTDD.sh`, `scripts/test_installCaTDD4Custom.sh`, `scripts/test_makeSkill_specCoding.sh`, `scripts/check_readme_mirror.sh`, `scripts/test_documentation_contract.sh`).

### Non-goals

- Replacing `README_UserStories.md` as the mandatory Story ID / `StoryIdAlias` / `CaTDD-AC` status registry.
- Requiring small non-PRD (`Rabbit`) repositories to create `README_ProductRequirements.md` when they only process isolated issues or features.
- Dumping all Wave `1..K` user stories into `todoUS/` upfront without wave gating.
- Implementing runnable TypeScript CLI code under `codeAgents/specCodeAgentCLI/`.

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` + `SysTesting` via executable bash contract & integration test scripts under `scripts/` verifying template structure, CoT structure, workspace resolution, SpecFlow policy/modes/commits, skill packaging, and fresh/refresh `installCaTDD*.sh` installations |
| **Required `TestScope` & Environment** | `realSysRtm` + `mockSysRtm` local POSIX/zsh/bash execution in `MyCaTDD` and temporary target directories (`mktemp -d`) across all 22 `scripts/test_*.sh` suites + `scripts/check_readme_mirror.sh` |
| **Required CaTDD Categories** | Mandatory `P0 Functional` set (`Typical`, `Edge`, `Misuse`, `Fault`) covering all 10 `US-261118.221254-AC-*` acceptance criteria in verification design and executable contract tests |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md`, `slashCommands/templates/README_ProductRequirementsTemplate.md`, `slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`, `slashCommands/flows/Px-SpecFlow.md` (+ `_ZH.md`), `README_UbiLang.md` (+ `_ZH.md`), `slashCommands/README_UserGuide.md` (+ `_ZH.md`), `AGENTS.md`, `.github/instructions/catdd.instructions.md`, `codeAgents/specCodeAgentCLI/README_UsageDesign.md`, and `agentSkills/user-story-centered-spec-coding/SKILL.md` |
| **Not-Done Conditions (`MUST NOT close if`)** | Any of the 10 P0 ACs lacks verification coverage, `README_ProductRequirementsTemplate.md` lacks `## Usage Example`, `SPEC_import/analyzeProductRequire.md` fails `test_slashcommands_cot.sh` or `test_metaspec_workspace.sh`, EN/ZH heading mirror parity fails (`check_readme_mirror.sh` or `Px-SpecFlow_ZH.md` heading count check), any `scripts/test_*.sh` script fails, inline HTML `<br>` appears in Markdown tables, or developer-approved commits are missing |
| **Approved Deferrals** | Runnable `specCodeAgentCLI` binary implementation, VS Code extension PRD wave viewer, and future `refDocs/books/` comparative studies |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | `scripts/test_readme_templates.sh` requires every `required_pairs` entry (`README_*.md`) to appear in both `Px-SpecFlow.md` AND `SPEC_takeDetailDesign.md`. | Medium | Document `README_ProductRequirements.md` in `Px-SpecFlow.md` (`3. General & Requirements`) and list it in `SPEC_takeDetailDesign.md` as an upstream `youWantR` SPEC surface consumed (never redefined into `HOW`) by detail design, then register the pair in `test_readme_templates.sh`. |
| 2 | `test_specflow_execution_modes.sh`, `test_specflow_agent_surfaces.sh`, `test_specflow_vibe_coding_switch.sh`, and `test_review_class_consistency.sh` assert exact heading-count parity between `Px-SpecFlow.md` and `Px-SpecFlow_ZH.md`, while `check_readme_mirror.sh` asserts exact heading-level parity across 13 EN/ZH README pairs. | High | Update `Px-SpecFlow.md` and `Px-SpecFlow_ZH.md` (and `README_UbiLang.md` / `_ZH.md`, `slashCommands/README_UserGuide.md` / `_ZH.md`) in lockstep and run all parity scripts immediately. |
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

**Gate:** This story is READY for `SPEC_openUserStory` — all 6 blocking acceptance questions are answered and recorded in `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md`.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-MODAL` | Conflating `PRD` with `SPEC` (`ProductSpec`) vs. `youWantR` | Initial naming exploration | Resolved via `README_UbiLang.md` (`SPEC = youWantR + iWhyD + aiHowC`): named `README_ProductRequirements.md` and `SPEC_import/analyzeProductRequire` to stay strictly in `youWantR` without synonym drift. |
| 2 | `SMELL-BOUND` | Unbounded upfront story fan-out (`1 PRD -> N todoUS`) causing review overload | Naive PRD decomposition | Bounded explicitly: `wave_scope` defaults to `wave_1`, `>4` simultaneous slices require explicit developer confirmation, and `100%` of PRD clauses are conserved in `README_ProductRequirements.md` (`Waiting Room` for Waves `2..K`). |
| 3 | `SMELL-BRANCH` | Unstated behavior on mid-project PRD edits (`v1 -> v2`), single-feature `Rabbit` inputs, or `abortUS` misuse | Lifecycle edge/error paths | Bound explicitly across `AC-Typical-03` (`reconcile_delta`), `AC-Edge-01` (`Rabbit` / `US-*` routing), `AC-Misuse-01..02`, and `AC-Fault-01..02` with `MUST` / `MUST NOT` predicates. |

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261118-prd-specflow-support-Feature.md` |
| Research synthesis (9 PRD+LLM papers + 2 SDD blogs) | `refDocs/papers/PRD_with_LLM_vs_CaTDD.md`, `refDocs/papers/PRD_with_LLM_vs_CaTDD_ZH.md` |
| Requirements engineering book study (Volere 3e) | `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md`, `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD_ZH.md` |
| Existing intake/analysis baseline | `slashCommands/commands/Px-SpecFlow/SPEC_importIssue.md`, `slashCommands/commands/Px-SpecFlow/SPEC_importFeature.md`, `slashCommands/commands/Px-SpecFlow/SPEC_importUserStory.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeIssue.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md` |
| SpecFlow lifecycle & template baseline | `slashCommands/flows/Px-SpecFlow.md`, `slashCommands/SPEC_slashCommandTemplate.md`, `slashCommands/templates/README_UserStoriesTemplate.md` |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language | `README_UbiLang.md`, `README_UbiLang_ZH.md` |
| Parent story | None (root capability story for macro `youWantR` PRD support) |
| Sub-UserStory candidates | Recorded in `## Sub-UserStory Candidates` (`deferred` / `excluded`) |
| This story ID / Alias | `US-specDeveloper-supportProductRequirementsInSpecFlow` / `US-261118.221254` |

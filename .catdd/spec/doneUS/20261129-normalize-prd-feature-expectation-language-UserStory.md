# Normalize Living PRD Language to Feature and Expectation

> **Story ID:** US-catddMaintainer-normalizePrdFeatureExpectationLanguage | **State:** done | **Priority:** P0
> **StoryIdAlias:** US-261129.212225
> **CreatedAt:** 2026-11-29T21:22:25+08:00
> **Source:** `.catdd/spec/analyzedNews/20261129-replace-prd-cap-cl-with-feat-exp-5w1h-Issue.md`
> **Related Closed Stories:** `US-catddMaintainer-improveProductRequirementAnalysisQuality`, `US-specDeveloper-supportProductRequirementsInSpecFlow`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Active Work Status

- **Status:** DONE on 2026-11-29 through `/SPEC_closeUserStory`.
- **Execution mode:** `autonomousMode (active)` by explicit developer request after requirements and design were locked.
- **Branch strategy:** continue on `main`; no dedicated branch was created or switched.
- **Traceability:** Story ID, StoryIdAlias, CreatedAt, source archive, and all 7 CaTDD-AC identities are preserved from `todoUS/`.
- **Task plan:** `.catdd/spec/doneUS/20261129-normalize-prd-feature-expectation-language-UserStory-Tasks.md`.
- **Requirement review:** `PASS` on 2026-11-29 with advisory severity; findings `REQ-ADV-01..02`.
- **Design route:** source-only detail revision; architecture is `N/A`.
- **Detail design:** Rework attempt 1 updated the design on 2026-11-29 with a `PRD-TAIL-*` source-obligation schema, normalized legacy mapping table, one-primary-unit assignment, and 30 atomic TPs (`TP-086..115`) with planned TCs (`TC-089..118`).
- **Superseded design:** Aggregate `TP-075..085` and planned `TC-078..088` are retained as explicit supersession history and retired before materialization.
- **Detail-design review:** Re-review `PASS` on 2026-11-29 with advisory severity; `DD-REV-01..04` are resolved.
- **Test skeletons:** 30 atomic P0 TCs reviewed `PASS`; cardinality, discovery, category order, and source trace are complete.
- **Test implementation:** Pre-code review `PASS`; 28 meaningful RED, 2 pre-existing GREEN, and 64 retained GREEN.
- **Product implementation:** `PASS`; all 94 source-contract TCs are GREEN with no blocking product finding.
- **Post-code test review:** `PASS`; all 30 FEAT/EXP TCs remain aligned and GREEN.
- **Plan state:** Detail gate locked; orientation `implementation-oriented`, execution `autonomousMode (active)`.
- **Implementation step commits:** `SPEC_designTests = 26a0bb2`; `SPEC_implTests = f3c8a3a`; `SPEC_implProductCodes = 17f5957`.
- **Pre-close commit:** `b7457f3`.
- **Step commits:** `26a0bb2`, `f3c8a3a`, `17f5957`.
- **Verification:** `SUMMARY: passed=94 failed=0`; documentation, slash-command completeness, README mirror, installer, and artifact-policy checks `PASS`.
- **Closure:** Story and paired tasks moved to `doneUS`; all 7 ACs are done.
- **Post-close commit:** `63ae3b5`.
- **Merge:** auto-skipped; work remained on `main`.
- **Implementation status:** complete.

---

## Story Statement

**As a** CaTDD maintainer and product-requirements analyst,
**I want** the Living PRD contract to use `PRD-FEAT-*` total features,
`PRD-EXP-*` expectations, and relevant 5W1H dimensions consistently across
the method and command layers,
**So that** product intent has one unambiguous hierarchy, every resolved source
obligation remains conserved, and feature analysis receives a stable
feature-to-expectation handoff.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Normalize CAP/CL into FEAT/EXP within `slashCommands/**` and `methodPrompts/**` only |
| Observable & measurable outcome exists | `E3 Verifiable` | yes | Canonical documents use FEAT/EXP, the source contract test passes, and no canonical CAP/CL model remains |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | RTSP feature/H.265 expectation examples plus conservation, migration, misuse, and drift cases |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Each AC cites the imported issue, developer clarification, or existing method/command contract |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Cross-layer synchronization, source conservation, legacy compatibility, and 5W1H verbosity are recorded |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | See Story Completion Conditions |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | New Story ID is unique; alias and AC IDs use the canonical format |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | Developer confirmed resolved constraints, exclusions, and drivers are Expectations; unresolved questions remain questions |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | The producer and consumer contracts must change atomically; splitting would create an intentionally inconsistent interface |
| Ready decision | Stage 1 Sufficiency Gate | Ready | One bounded terminology/contract capability with testable acceptance |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | A stable product language is foundational to PRD authoring and story generation. |
| User Value | 9 | Product analysts and CodeAgents can distinguish total features from individual expectations without CAP/CL synonym drift. |
| Cost / Effort | 6 | The change spans command, template, method, flow, guide, and contract-test surfaces. |
| Risk / Complexity | 5 | Mixed producer/consumer terminology or lost source obligations can corrupt the handoff. |

**Priority Score:** (9 + 9) / (6 + 5) = **1.64** | **Priority:** P0

## Mode Decision

| Decision | Value | Rationale |
| --- | --- | --- |
| `analysis_mode` | `BRAINSTORM` | The command default applies because the developer did not request `AUTONOMOUS`; the semantics were refined through developer dialogue before drafting. |
| `analysis_depth` | `detailed` | The change crosses producer, consumer, template, method, flow, and local contract-test boundaries. |
| `execution_mode` | `manualMode` | The command was invoked interactively in the current SpecCoding session. |
| Clarification outcome | Resolved | The developer confirmed that every resolved product obligation is an EXP and that unresolved questions are not yet EXPs. |
| Story-shape decision | One atomic story | `SPEC_analyzeProductRequire` and `SPEC_analyzeFeature` must change together to avoid an intermediate FEAT/CL-to-EXP mismatch. |

---

## Issue Analysis & Insights

### Evidence Inventory

| Source | Facts Found | Confidence | Gap |
| --- | --- | --- | --- |
| Developer conversation and imported issue | `FEAT` means a total product feature; `EXP` means a specific expected product obligation. | high | None after clarification |
| Developer conversation | Constraints, quality targets, exclusions, and evidence-backed architecture drivers are resolved obligations and therefore EXPs. | high | Unresolved assumptions and questions retain a separate lifecycle state |
| Developer conversation | One Feature contains many Expectations, and one selected Feature should produce one User Story. | high | None |
| `methodPrompts/CaTDD_methodPrompt.md` | Current canonical terms are `PRD-CAP-*` and `PRD-CL-*`. | high | Must change in authorized method sources |
| `SPEC_analyzeProductRequire` and PRD template | Current output preserves CAP/CL IDs and a 100% clause/fit-criterion ledger. | high | Must preserve conservation while changing the relation to FEAT/EXP |
| `SPEC_analyzeFeature` and `Px-SpecFlow` | Current story handoff accepts `prd_feature_id` as a CAP ID and extracts relevant CL rows. | high | Must become FEAT/EXP handoff |
| `slashCommands/tests/product_requirements_contract.sh` | Existing local tests encode CAP/CL terms and source conservation. | high | Test contract must move with the semantics |
| Repository PRD search | No populated root `README_ProductRequirements.md` was found. | medium | External user PRDs may still need a separate migration |

### Observed vs Expected Delta

| Area | Observed | Expected |
| --- | --- | --- |
| Product language | CAP is called a stable capability while prose also says feature; CL is an undifferentiated source clause. | FEAT is the total product feature; EXP is a resolved expectation owned by a FEAT. |
| Product decomposition | CAP and CL are separate identifier families with implicit relation. | FEAT explicitly owns one or more EXP records with relevant 5W1H. |
| Source conservation | CL carries every source obligation through a disposition. | The source ledger still conserves every obligation, but resolved items become typed EXPs and unresolved/non-binding items retain explicit dispositions. |
| Story generation | `SPEC_analyzeFeature` accepts a CAP and extracts CL clauses. | It accepts a FEAT and extracts only its owned/relevant EXPs plus fit, invariant, evidence, and verification traces. |
| Method and command surfaces | Multiple sources contain CAP/CL terminology. | All authorized sources use one FEAT/EXP contract and one local test enforces consistency. |

### Root-Cause Hypotheses and Disconfirming Checks

| # | Hypothesis | Confidence | Disconfirming Check |
| --- | --- | --- | --- |
| 1 | CAP accumulated feature meaning while CL accumulated every kind of source obligation, causing synonym and abstraction drift. | high | Search the method/template for collisions between “capability,” “feature,” `prd_feature_id`, and clause/obligation meanings. |
| 2 | The existing generic CL ledger obscures which items are product expectations versus unresolved decision state. | high | Compare resolved, open-question, excluded, and candidate-solution example records. |
| 3 | An incomplete surface migration would let the PRD producer and story consumer disagree. | high | Run the local Product Requirements contract test and audit all in-scope canonical references together. |

### Affected Users and Surfaces

- CaTDD maintainers authoring Product Requirements semantics.
- Product analysts using `SPEC_analyzeProductRequire`.
- Developers selecting a Feature for `SPEC_analyzeFeature`.
- CodeAgents reading `slashCommands/` and `methodPrompts/` as their only portable contract.
- English and Chinese flow readers who require equivalent terminology.
- Maintainers executing `slashCommands/tests/product_requirements_contract.sh`.

### Hidden Assumptions and Implied Requirements

- A Feature is the story-selection unit; Expectations are not independently selected as stories.
- An EXP may represent functional, quality, constraint, boundary, exclusion, or operational obligations.
- An EXP needs source evidence and an owning Feature.
- Every raw source obligation still needs a disposition even when it is not yet an approved EXP.
- Legacy IDs must remain traceable but do not remain the canonical model.
- Internal architecture or interface choices do not become product-binding HOW unless the product expectation requires them.

### Insight Map

| Insight Type | Insight | Confidence | Acceptance Destination |
| --- | --- | --- | --- |
| Requirement | `FEAT` and `EXP` replace CAP/CL as the canonical hierarchy. | high | Typical-01 and Typical-02 |
| Requirement | Source conservation remains mandatory despite the model change. | high | Typical-02 and Fault-01 |
| Requirement | The selected Feature, not each EXP, creates one story. | high | Typical-03 |
| Design | The PRD needs a Feature register plus an owned Expectation register with relevant 5W1H. | high | Typical-01 and Typical-02 |
| Design | Expectation type preserves broad EXP coverage without another top-level product key. | high | Edge-01 |
| Test | A local contract test must detect remaining CAP/CL canonical text and producer-consumer drift. | high | Typical-04 and Fault-01 |
| Risk | Literal renaming can preserve old semantics and hide lost obligations. | high | Misuse-01 and Fault-01 |
| Process | Method and command changes must be synchronized in one story. | high | Typical-04 and split decision |
| Follow-up | Populated external-PRD migration requires a separate evidence-driven migration. | medium | Sub-UserStory Candidates |

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-normalizePrdFeatureExpectationLanguage` | Normalize the PRD model to Feature and Expectation with 5W1H | Imported issue |
| Blue Rule | `RULE-01` | `PRD-FEAT-*` identifies a total product feature. | Developer terminology decision |
| Blue Rule | `RULE-02` | `PRD-EXP-*` identifies one specific expectation owned by one Feature. | Developer terminology decision |
| Blue Rule | `RULE-03` | Every resolved product obligation becomes an EXP, including functional, quality, constraint, evidence-backed architecture-driver, boundary, exclusion, and operational expectations. | Developer clarification |
| Blue Rule | `RULE-04` | Each EXP uses relevant WHO, WHEN, WHERE, WHAT, WHY, and product-binding HOW dimensions; 5W1H is a completeness lens, not mandatory repetition. | Developer direction |
| Blue Rule | `RULE-05` | One selected `PRD-FEAT-*` is passed to `SPEC_analyzeFeature` and produces one independently testable User Story. | Existing feature handoff plus new terminology |
| Blue Rule | `RULE-06` | Every raw source obligation must map to one or more EXPs or an explicit unresolved, excluded, deferred, or non-binding disposition. | Existing 100% source-conservation invariant |
| Blue Rule | `RULE-07` | Replace CAP/CL as canonical PRD terminology only within `slashCommands/**` and `methodPrompts/**`; historical identities require explicit migration references and are never silently renumbered. | Requested scope and traceability policy |
| Blue Rule | `RULE-08` | Unresolved questions and internal implementation choices are not EXPs until accepted as product obligations. | Developer clarification plus requirement-versus-solution gate |
| Green Example | `EX-01` | `PRD-FEAT-007 — RTSP Streaming` owns EXPs for session establishment, H.265 delivery without transcoding, unsupported-codec rejection, and a two-second session target. | Developer source example |
| Green Example | `EX-02` | A constraint such as offline operation and an exclusion such as “RTMP is not offered” can both be EXP types with distinct WHO/WHEN/WHERE/WHAT/WHY content. | Developer clarification |
| Green Example | `EX-03` | A source clause ledger disposition maps each raw obligation to its owning FEAT/EXP or to an explicit open/deferred/excluded destination. | Existing conservation contract |
| Green Example | `EX-04` | Selecting `PRD-FEAT-007` produces one story whose `FROM` trace references only the relevant `PRD-EXP-*` rows and fit criteria. | Existing selected-feature handoff |
| Green Counter-Example | `CEX-01` | Rename only `PRD-CAP-*` to `PRD-FEAT-*` while leaving `PRD-CL-*` or CAP/CL synonyms as the canonical model. | Rejected partial refactor |
| Green Counter-Example | `CEX-02` | Convert an unresolved assumption or open question into an approved EXP without developer evidence. | Rejected intent invention |
| Green Counter-Example | `CEX-03` | Treat every EXP as a separate User Story or copy unrelated PRD rows into the selected Feature's story. | Rejected handoff behavior |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
    A[Product source] --> B[SPEC_analyzeProductRequire]
    B --> C{Living source obligation}
    C -- Resolved product obligation --> D[PRD-EXP under one PRD-FEAT]
    C -- Unresolved --> E[Question or explicit unresolved disposition]
    C -- Non-binding solution hint --> F[Candidate solution quarantine]
    D --> G[Feature and Expectation registers with relevant 5W1H]
    G --> H[Select one PRD-FEAT]
    H --> I[SPEC_analyzeFeature]
    I --> J[Exactly one User Story]
    D --> K[Relevant PRD-EXP trace into AC FROM evidence]
    J --> K
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | Not every source sentence is immediately a resolved product obligation. | Resolved: preserve every source row, but use an explicit unresolved/deferred/excluded/non-binding disposition until acceptance. |
| 2 | A FEAT may have many EXPs. | Resolved: FEAT remains the story-selection unit; EXPs are acceptance evidence, not separate story requests. |
| 3 | HOW may expose implementation instead of product intent. | Resolved: retain HOW only when it is an externally binding product behavior or constraint. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Imported terminology issue | input | Markdown issue | yes | `.catdd/spec/pendingNews/*-Issue.md` | Developer / `SPEC_importIssue` | Analysis | Source and prior decisions preserved |
| Existing PRD contracts | input | Markdown/shell contract sources | yes | Current `slashCommands/**`, `methodPrompts/**`, and local `slashCommands/tests/**` | Repository | Normalization work | Inventory all canonical CAP/CL references |
| Feature register | output | Markdown table or structured rows | yes | `PRD-FEAT-*`, total feature, wave/dependency state | `SPEC_analyzeProductRequire` | PRD owner and `SPEC_analyzeFeature` | One selected FEAT can create one story |
| Expectation register | output | Markdown table or structured records | yes | `PRD-EXP-*`, owning FEAT, expectation type, relevant 5W1H, source/fit evidence, disposition | `SPEC_analyzeProductRequire` | PRD review and selected-feature extraction | Every resolved obligation is conserved |
| Selected-feature story | output | User story artifact | conditional | Exactly one story per selected `PRD-FEAT-*` | `SPEC_analyzeFeature` | Story lifecycle | Relevant EXP trace only; no unrelated PRD copy |
| Updated contract surfaces | output | Markdown and shell contract checks | yes | Only authorized root command/method/test paths | CodeAgent | Maintainers and installers of future versions | No contradictory CAP/CL or FEAT/EXP semantics |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261129.212225-AC-Typical-01: Define the Canonical Feature and Expectation Hierarchy

- **FROM**
  - **Example:** `EX-01`, `EX-02`
  - **Rule:** `RULE-01`, `RULE-02`, `RULE-03`, `RULE-04`
- **GIVEN** the current CaTDD method and command vocabulary
- **WHEN** the Living PRD contract is normalized
- **THEN** it `MUST` define `PRD-FEAT-*` as one total product feature and
  `PRD-EXP-*` as a specific expectation owned by one Feature; it `MUST` state
  that one Feature contains many Expectations, every resolved product
  obligation becomes an EXP, and each EXP uses the relevant 5W1H dimensions,
  with HOW retained only when product-binding
- **COUNTER** Leaving CAP/CL as canonical alternatives, inventing a third peer
  product type, or mechanically requiring all six dimensions on every EXP
  `MUST NOT` pass

#### US-261129.212225-AC-Typical-02: Produce a Conserved Feature/Expectation PRD

- **FROM**
  - **Example:** `EX-01`, `EX-02`, `EX-03`
  - **Rule:** `RULE-02`, `RULE-04`, `RULE-06`
- **GIVEN** a product source analyzed by `SPEC_analyzeProductRequire`
- **WHEN** the command creates or evolves the living PRD
- **THEN** it `MUST` produce `PRD-FEAT-*` features and owned `PRD-EXP-*`
  expectations with relevant 5W1H content, source evidence, fit criteria,
  expectation type, and an explicit disposition for every raw source
  obligation
- **COUNTER** Emitting CAP/CL IDs, recording an EXP without an owning FEAT,
  converting unresolved intent into an approved EXP, or losing a source
  obligation without a disposition `MUST NOT` pass

#### US-261129.212225-AC-Typical-03: Keep Feature-to-Story Handoff One-to-One

- **FROM**
  - **Example:** `EX-01`, `EX-04`
  - **Rule:** `RULE-05`, `RULE-06`
- **GIVEN** a living PRD containing current `PRD-FEAT-*` and `PRD-EXP-*`
  identities
- **WHEN** the developer invokes `SPEC_analyzeFeature` with one
  `prd_feature_id: PRD-FEAT-*`
- **THEN** the command `MUST` create and register exactly one independently
  testable User Story, trace only the selected Feature's relevant Expectations,
  fit criteria, invariants, evidence spans, and verification obligations, and
  stop on an unknown or retired FEAT
- **COUNTER** Creating one story per EXP, accepting CAP as the canonical input,
  copying unrelated PRD content, or mutating the living PRD `MUST NOT` pass

#### US-261129.212225-AC-Typical-04: Synchronize All Authorized Contract Surfaces

- **FROM**
  - **Example:** `EX-03`, `EX-04`
  - **Rule:** `RULE-01`, `RULE-07`, `RULE-08`
- **GIVEN** the required Product Requirements command, template, flow, guide,
  method, and local source-contract surfaces
- **WHEN** the terminology implementation is complete
- **THEN** all applicable files under `slashCommands/**` and
  `methodPrompts/**` `MUST` use the same FEAT/EXP hierarchy and 5W1H semantics,
  and their local contract test `MUST` verify the synchronized contract
- **COUNTER** A command-only rename, contradictory method semantics, English/
  Chinese flow drift, or stale canonical CAP/CL instructions `MUST NOT` pass

### Edge (ValidFunc)

#### US-261129.212225-AC-Edge-01: Classify Resolved Obligations Without Overloading EXP

- **FROM**
  - **Example:** `EX-02`, `EX-03`
  - **Rule:** `RULE-03`, `RULE-04`, `RULE-08`
- **GIVEN** a resolved source obligation expressed as a functional behavior,
  quality target, platform constraint, evidence-backed architecture driver,
  boundary, exclusion, or operational expectation
- **WHEN** `SPEC_analyzeProductRequire` assigns it in the living PRD
- **THEN** it `MUST` be represented as a typed `PRD-EXP-*` under its owning
  Feature and retain relevant 5W1H plus source evidence, while unresolved
  questions remain questions and internal implementation choices remain
  non-binding solution candidates
- **COUNTER** Treating only happy-path functional behavior as an EXP, promoting
  an internal design choice to HOW, or silently deleting a constraint or
  exclusion `MUST NOT` pass

### Misuse (InvalidFunc)

#### US-261129.212225-AC-Misuse-01: Reject Synonym Drift and Semantic Overloading

- **FROM**
  - **Example:** `CEX-01`, `CEX-02`, `CEX-03`
  - **Rule:** `RULE-01`, `RULE-02`, `RULE-03`, `RULE-08`
- **GIVEN** a proposed definition or template that still presents CAP/CL as
  canonical, adds a competing `PRD-REQ-*` or `PRD-BEH-*` product key, treats an
  unresolved question as an approved EXP, or interprets one EXP as one story
- **WHEN** the PRD contract is reviewed
- **THEN** review `MUST` reject the proposal and require the FEAT/EXP model
  with explicit dispositions and one selected FEAT per User Story
- **COUNTER** FEAT, EXP, fit criteria, invariants, verification obligations, and
  quarantined solution candidates remain legitimate complementary records

### Fault (InvalidFunc)

#### US-261129.212225-AC-Fault-01: Block Completion on Contract or Conservation Failure

- **FROM**
  - **Example:** `CEX-01`, `CEX-02`, `CEX-03`
  - **Rule:** `RULE-06`, `RULE-07`, `RULE-08`
- **GIVEN** a required in-scope surface still describes CAP/CL as canonical,
  the local source-contract check fails, source obligations are unaccounted
  for, or a legacy identity is silently rewritten
- **WHEN** implementation or review attempts to finish the story
- **THEN** completion `MUST` stop, identify the contradictory surface or lost
  obligation, preserve prior artifacts and legacy identities, and require an
  explicit migration or reconciliation decision
- **COUNTER** A synchronized, tested FEAT/EXP contract with complete source
  dispositions may complete

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `RULE-01` | `PRD-FEAT-*` means one total product feature. | Fact | Feature register and command inputs use FEAT IDs |
| `RULE-02` | `PRD-EXP-*` means one specific expectation owned by a Feature. | Fact | Expectation register links each EXP to exactly one FEAT |
| `RULE-03` | Every resolved product obligation is an EXP, regardless of its requirement type. | Constraint | Record expectation type and disposition |
| `RULE-04` | EXPs express relevant 5W1H dimensions; HOW must be product-binding. | ActionEnabler | Provide 5W1H structure without forcing empty repetition |
| `RULE-05` | One selected FEAT produces exactly one independently testable story. | Constraint | Keep EXPs as story evidence, not story requests |
| `RULE-06` | Source conservation remains exactly 100%. | Constraint | Map every source obligation to EXP or explicit non-EXP disposition |
| `RULE-07` | CAP/CL are replaced only within authorized source layers; legacy IDs are not silently changed. | Constraint | Synchronize commands, methods, flows, guides, template, and contract test |
| `RULE-08` | Questions and internal implementation choices are not EXPs until accepted or made product-binding. | Inference | Preserve unresolved state and solution quarantine |

**Business Rule Decision:** All rules are explicit from the developer clarification,
the existing source-conservation contract, and the requested implementation
boundary.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Migration of populated external PRDs from CAP/CL to FEAT/EXP | P0 Functional / Edge | This repository has no populated `README_ProductRequirements.md`; the current story governs the reusable source contract | Create a follow-up migration story when a real PRD needs conversion | deferred |
| Clarify the ambiguous `PAM` acronym | P1 Design / Configuration | The FEAT/EXP change does not require altering the established PAM project-goal field | Open a separate terminology issue after this story | deferred |
| Add further Product Requirements viewpoints | P1/P2 Design / Quality | Outside CAP/CL replacement and 5W1H normalization | Evaluate separately through Product Requirements evolution | deferred |

**Split Decision:** Keep the FEAT/EXP producer and consumer contract in one
story. Splitting it would leave `SPEC_analyzeProductRequire` and
`SPEC_analyzeFeature` using incompatible canonical IDs during the intermediate
delivery.

---

## Scope

### In scope

- Product Requirements semantics in `methodPrompts/CaTDD_methodPrompt.md`
- Product Requirements workflow and traceability guidance in
  `methodPrompts/CaTDD_methodPrompt-workflow.md` and
  `methodPrompts/CaTDD_methodPrompt-testStructure.md`
- English and Chinese method user guides where current CAP/CL terminology
  appears
- `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md`
- Affected Product Requirements companion/default commands where CAP/CL
  terminology appears
- English and Chinese `Px-SpecFlow` command-flow mirrors
- `slashCommands/templates/README_ProductRequirementsTemplate.md`
- Product Requirements detail-design/contract documentation and
  `slashCommands/tests/product_requirements_contract.sh`

### Non-goals

- Editing `devBooks/`, `refDocs/`, `introWeb/`, `playKata/`, installed
  `.catdd/slashCommands/` or `.catdd/methodPrompts/` mirrors, installers,
  adapters, `agentSkills/`, `codeAgents/`, or unrelated project documentation
- Automatically migrating any populated external PRD or silently renaming
  historical PRD identities
- Introducing `PRD-REQ-*`, `PRD-BEH-*`, or CAP/CL as alternate product keys
- Replacing CaTDD AC syntax, the `@[Expect]` test oracle, or the
  `From / Given / When / Then / Counter` contract

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` for the local source-contract shell test and Markdown contract assertions |
| **Required `TestScope` & Environment** | `mockSysRtm` sufficient; no product runtime, network, installer, or external PRD is required |
| **Required CaTDD Categories** | P0 Typical, Edge, Misuse, and Fault |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md`, authorized command/template/flow/method sources, and `slashCommands/tests/product_requirements_contract.sh` |
| **Not-Done Conditions (`MUST NOT close if`)** | Canonical CAP/CL instructions remain in scope, FEAT/EXP producer and consumer contracts disagree, unresolved questions become approved EXPs, source conservation regresses, or an AC lacks planned TC evidence |
| **Approved Deferrals** | Populated external-PRD migration, `PAM` acronym clarification, and any installer/mirror synchronization outside the requested source boundary |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | A literal rename can leave old semantics behind. | High | Replace CAP/CL as canonical concepts, not only identifier strings, and test the complete producer-consumer flow. |
| 2 | Treating EXP as a synonym for functional behavior could lose quality, constraints, exclusions, or operational expectations. | High | Record an expectation type and verify resolved obligations of every kind. |
| 3 | A mandatory six-field template may become repetitive and cause fake or sparse entries. | Medium | Require relevant 5W1H with explicit rationale for inapplicable dimensions. |
| 4 | Existing external PRDs may use CAP/CL. | Medium | Preserve legacy identities through explicit migration references; defer automatic migration. |
| 5 | Method and command layers may drift during a multi-surface edit. | High | Use one source-contract test and a final repository-wide in-scope terminology audit. |
| 6 | The existing `PAM` acronym has an external Volere-name collision. | Medium | Keep it out of this story's acceptance semantics and track a separate clarification candidate. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Do constraints, quality targets, exclusions, and evidence-backed architecture drivers count as Expectations? | Source-conservation conflict | no | Developer clarification: resolved product obligations are EXPs | answered: yes |
| 2 | Should unresolved questions or internal design choices become EXPs? | Ambiguity hunt | no | Developer clarification and requirement-versus-solution gate | answered: no; retain explicit unresolved/quarantine disposition |
| 3 | Is one EXP one User Story? | Handoff design | no | Existing selected-feature contract plus developer hierarchy | answered: no; one selected FEAT creates one story |
| 4 | Must every EXP repeat all 5W1H fields? | Template design | no | Developer direction plus established research guidance | answered: no; use all dimensions as a lens and materialize relevant content |

**Gate:** This story is READY for `SPEC_openUserStory`; no blocking acceptance
question remains.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question / Resolution |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-VAGUE` | “replace CAP/CL” | Source request | Resolved: replace them as canonical source-contract terminology only within `slashCommands/**` and `methodPrompts/**`; preserve history through explicit references. |
| 2 | `SMELL-MODAL` | “Expectation” could mean any statement | Source clarification | Resolved: an EXP is a resolved product obligation; unresolved and non-binding items stay outside the EXP ledger. |
| 3 | `SMELL-BOUND` | “5W1H” could imply mandatory exhaustive prose | Source request | Resolved: use relevant dimensions and keep HOW only when externally binding. |
| 4 | `SMELL-BRANCH` | Legacy identity behavior is unspecified | Traceability | Resolved for this scope: no populated in-repo PRD; external migration is deferred and silent rewriting is forbidden. |

---

## Requirement Review

- **Review date:** 2026-11-29
- **Review result:** `PASS`
- **Severity:** `advisory`
- **Intent alignment:** PASS
- **Story identity and lifecycle trace:** PASS
- **CaTDD-AC evidence shape:** PASS
- **Normative and ubiquitous-language check:** PASS within the authorized
  `slashCommands/**` and `methodPrompts/**` boundary
- **Story completion conditions:** PASS
- **Project story ledger parity:** PASS
- **Next command:** `SPEC_updateMadePlan`

### Requirement Review Findings

1. **REQ-ADV-01 - Plan wording must preserve in-scope guide surfaces:** The task
   plan's skipped `SPEC_updateUserStory` row says that no authorized
   `README_UserGuide` surface is in scope, but the story explicitly includes
   English and Chinese method user guides and AC-Typical-04 covers all
   applicable `slashCommands/**` and `methodPrompts/**` surfaces. The next
   `SPEC_updateMadePlan` pass must remove the contradictory wording and expand
   design/test tasks to include `methodPrompts/README_UserGuide(_ZH).md`,
   `slashCommands/README_UserGuide(_ZH).md`, and
   `slashCommands/tests/README_DetailVerifyDesign.md` where CAP/CL terminology
   remains applicable. This is advisory because the requirement and AC already
   include those surfaces.
2. **REQ-ADV-02 - Out-of-scope consumers must remain visibly deferred:** The
   repository-wide inventory still finds CAP/CL terminology in
   `.catdd/spec/projectContext.md` and installed `.catdd/` mirrors. These are
   outside the developer-approved source boundary, but the story, task plan,
   and closure evidence must not claim a repository-wide or installed-product
   migration. `SPEC_updateMadePlan` should make their follow-up status explicit
   before design work begins.

### Review Checks

- [x] Story ID `US-catddMaintainer-normalizePrdFeatureExpectationLanguage`,
  alias `US-261129.212225`, and `CreatedAt` match the registry.
- [x] All 7 alias-qualified AC IDs appear once in the story and once in the
  project ledger.
- [x] Every AC contains `FROM / GIVEN / WHEN / THEN / COUNTER`.
- [x] Every `FROM` resolves to at least one declared `EX-*`, `CEX-*`, or
  `RULE-*` item.
- [x] Mandatory AC outcomes use `MUST` or `MUST NOT`.
- [x] P0 Typical, Edge, Misuse, and Fault coverage is present.
- [x] All six Story Completion Conditions are explicit.
- [x] The ledger path resolves to this active story and the AC statuses remain
  `todo`, consistent with not-yet-started implementation.
- [x] The intentional exclusion of project context and installed mirrors is
  accepted as a non-blocking deferral, subject to `REQ-ADV-02`.

---

## Detail Design Review

- **Review date:** 2026-11-29
- **Review result:** `REVISE`
- **Severity:** `blocking`
- **Rework route:** `SPEC_updateDetailDesign`
- **Attempt:** `1 of 3`
- **Next bookkeeping command:** `SPEC_updateMadePlan`
- **Test design:** blocked until a revised detail design passes review

### Detail Design Review Findings

1. **DD-REV-01 - Aggregate test points violate atomic discovery:** In
   `slashCommands/tests/README_DetailVerifyDesign.md`, `TP-080` combines an
   unknown-FEAT rejection with per-EXP-story rejection, unrelated-content
   exclusion, and living-PRD immutability. `TP-076`, `TP-077`, `TP-082`,
   `TP-083`, `TP-084`, and `TP-085` similarly bundle multiple independently
   observable conditions. `TP-080` also routes an unknown/retired FEAT
   rejection through `Typical` despite the failure belonging to the
   misuse/fault lens. Each TP MUST describe one specific condition and
   observable obligation, have exactly one owning AC and one covering TC, and
   use the category matching that condition.
2. **DD-REV-02 - TP primary-unit ownership contradicts itself:** The Submodule
   Verification Strategy lists `TP-077` as owned by the Template unit and
   `TP-083..084` as owned by the Method contract, while the per-TP support
   table assigns `TP-077` to Command contracts and `TP-083` to Command
   contracts. Every TP MUST name one primary verification unit consistently
   across both tables; supporting surfaces MUST remain secondary.
3. **DD-REV-03 - Source-conservation schema is not complete enough to test:**
   The detail design requires raw obligations to map to EXP identities,
   unresolved issues, approved exclusions/deferrals, non-binding candidates,
   or alternate owners, but it does not define one authoritative source-ledger
   row schema or its allowed disposition values. The existing Tail Rule Ledger
   enum is insufficient. The design MUST define stable source-row identity,
   source evidence, EXP links, non-EXP disposition, owner/question/candidate
   reference, and the conservation count used by the contract test.
4. **DD-REV-04 - Legacy migration aliases have no testable storage contract:**
   The design forbids silent CAP/CL rewriting and requires legacy identities
   to survive migration, but the Feature and Expectation records define no
   field that stores a legacy alias, provenance, retirement mapping, or
   migration-owner reference. The design MUST define where allowed aliases
   live, their normalized format, uniqueness constraints, and how
   `reconcile_delta` preserves rather than reuses historical identities.

### Review Checks

- [x] Story, source issue, task plan, and registered identity agree.
- [x] All 7 ACs have explicit FEAT/EXP design intent.
- [x] The Feature, Expectation, expectation-type, and 5W1H field model is
  explicit.
- [x] Source conservation remains a stated invariant.
- [x] One current FEAT is constrained to one story with relevant EXP trace.
- [x] Architecture is correctly `N/A` for this source-only design.
- [x] `README_DetailVerifyDesign.md` exists and contains a behavior inventory,
  discovery ledger, and Discovery Gate report.
- [x] All proposed TPs have `UnitTesting`, `mockSysRtm`, one planned TC, and a
  registered owning AC.
- [ ] TP atomicity and category routing are acceptable.
- [ ] Every TP has one consistent primary verification unit.
- [ ] Source-ledger and legacy-alias schemas are complete enough for focused
  TCs.

### Detail-Design Rework Attempt 1

| Finding | Status | Changed evidence |
| --- | --- | --- |
| `DD-REV-01` | Verified by re-review | Aggregate `TP-075..085` are retained as `EXCLUDED`; `TP-086..115` define 30 one-condition TPs with one planned TC each and category-correct unknown-FEAT/mutation routing |
| `DD-REV-02` | Verified by re-review | Each active TP has exactly one primary verification unit; the submodule strategy and supporting-surface tables now agree |
| `DD-REV-03` | Verified by re-review | Added the `PRD-TAIL-*` source-obligation schema with seven dispositions, disposition-specific targets, per-row conservation count, and exact-total invariant |
| `DD-REV-04` | Verified by re-review | Added append-only Legacy Identity Mapping rows keyed by `(Legacy ID, Alias Revision)` with uniqueness, provenance, retirement lineage, canonical-only story input, and `reconcile_delta` rules |

**Gate:** This interim gate was satisfied by the re-review below.

---

## Detail Design Re-review

- **Review date:** 2026-11-29
- **Review result:** `PASS`
- **Severity:** `advisory`
- **Attempt:** re-review after rework attempt `1 of 3`
- **Resolved findings:** `DD-REV-01..04`
- **Next command:** `SPEC_updateMadePlan`
- **Test design:** enabled only after the plan update locks the design gate and
  expands concrete AC/TP/TC slices

### Re-review Findings

1. **DD-ADV-01 - Qualify review identifiers in downstream references:** The
   detailed design retains predecessor finding IDs with the same
   `DD-REV-*` shape. Future test and closure evidence SHOULD use
   `US-261129.212225-<finding-id>` when referring to this story's findings.
   The current story-scoped context is unambiguous, so this is advisory.
2. **DD-ADV-02 - Preserve the consumer deferral:** Project context and installed
   mirrors still use CAP/CL. They remain explicitly outside this source-only
   story and MUST NOT be reported as migrated by this implementation.

### Re-review Checks

- [x] FEAT/EXP is the only canonical product hierarchy.
- [x] EXP ownership, expectation types, and relevant 5W1H are explicit.
- [x] The `PRD-TAIL-*` source ledger has a testable schema, complete
  disposition-specific references, and an exact conservation total.
- [x] Legacy aliases have an append-only, revisioned mapping schema with
  uniqueness, provenance, retirement, and reconciliation rules.
- [x] One selected FEAT produces one story that traces only relevant EXPs.
- [x] All 7 active ACs have complete TP coverage.
- [x] All 30 active TPs are atomic, uniquely identified, category-routed, and
  assigned exactly one primary verification unit and one planned TC.
- [x] Aggregate `TP-075..085` and planned `TC-078..088` are retained as
  supersession history and are not active coverage.
- [x] Test scope is correctly `UnitTesting / mockSysRtm`; no runtime promotion
  is required.
- [x] Architecture is correctly `N/A`; no approved runtime or module boundary
  is changed.
- [x] API/schema, failure behavior, source conservation, migration identity, and
  AC-to-skeleton readiness are explicit.
- [x] No sensitive credential, destructive tool, or unapproved sandbox
  behavior is introduced by this source-only contract change.

### EPIC Dispositions

| Dimension | Disposition | Evidence |
| --- | --- | --- |
| `E3 Verifiable` | `satisfied` | 7 ACs map to 30 atomic TPs and 30 planned TCs with source-backed oracles |
| `P1 Dependency Control` | `satisfied` | Source, command, template, guide, detail-verification, migration, and test dependencies are explicit |
| `P2 Complete` | `satisfied` | P0 Typical, Edge, Misuse, and Fault coverage is complete for the declared scope |
| `I2 Consistent` | `satisfied` | FEAT/EXP, source-ledger, TP ownership, and legacy-alias semantics are internally consistent |
| `I3 Comprehensible` | `satisfied` | Data schemas, mapping rules, failure behavior, and trace tables are explicit |
| `C2 Implementation Planning` | `satisfied` | The next plan update can expand `TC-089..118` without changing design meaning |

### Cross-Artifact Semantic-Delta Matrix

| Source Obligation | Story / Guide | ArchDesign / UbiLang | DetailDesign / DetailVerifyDesign | Test Design Skeleton | ImplTest Body | Gate Status |
| --- | --- | --- | --- | --- | --- | --- |
| `US-261129.212225-AC-Typical-01` | `KEPT` | `N/A` | `DETAILED`: `TP-086..090` | Pending `TC-089..093` | Pending | `PASS` |
| `US-261129.212225-AC-Typical-02` | `KEPT` | `N/A` | `DETAILED`: `TP-091..094` | Pending `TC-094..097` | Pending | `PASS` |
| `US-261129.212225-AC-Typical-03` | `KEPT` | `N/A` | `DETAILED`: `TP-095..099` | Pending `TC-098..102` | Pending | `PASS` |
| `US-261129.212225-AC-Typical-04` | `KEPT` | `N/A` | `DETAILED`: `TP-100..102` | Pending `TC-103..105` | Pending | `PASS` |
| `US-261129.212225-AC-Edge-01` | `KEPT` | `N/A` | `DETAILED`: `TP-103..107` | Pending `TC-106..110` | Pending | `PASS` |
| `US-261129.212225-AC-Misuse-01` | `KEPT` | `N/A` | `DETAILED`: `TP-108..111` | Pending `TC-111..114` | Pending | `PASS` |
| `US-261129.212225-AC-Fault-01` | `KEPT` | `N/A` | `DETAILED`: `TP-112..115` | Pending `TC-115..118` | Pending | `PASS` |

**Gate:** Detail design is approved for implementation planning. Test skeletons
remain pending until `SPEC_updateMadePlan` locks this gate and expands the
`TC-089..118` execution slices.

---

## Test Implementation Review (Pre-Code)

- **Review date:** 2026-11-29
- **Review result:** `PASS`
- **Severity:** `advisory`
- **Implemented TCs:** `TC-089..118`
- **Verified RED:** 28 TCs fail on missing FEAT/EXP product/source behavior.
- **Pre-existing GREEN:** `TC-100` and `TC-102` verify PRD non-mutation and
  unrelated-content exclusion behaviors that already exist.
- **Verification:** `SUMMARY: passed=66 failed=28`
- **Next command:** `SPEC_updateMadePlan`, then `SPEC_commitStepWorks`

### Test Review Findings

No implementation-skeleton drift and no blocking test defect was found.

### Test Review Checks

- [x] All 30 implemented tests preserve their US/AC/TP/TC metadata and trace
  rows.
- [x] Every implemented test has `SETUP`, `BEHAVIOR`, `VERIFY`, and `CLEANUP`.
- [x] Key oracles use `VERIFY_KEYPOINT` checks.
- [x] P0 category order is Typical, Edge, Misuse, Fault.
- [x] The 28 RED results fail on absent FEAT/EXP contract behavior rather than
  missing fixtures, syntax errors, or environment failures.
- [x] The two green results cover already-implemented regression obligations and
  remain valid.
- [x] `product_requirements_contract_readme.md` contains grounded Purpose,
  Status, Covered, and Manual sections using the builtin fallback because the
  `test-case-with-readme` skill is unavailable in this session.
- [x] The full suite retains all 64 predecessor GREEN tests.

---

## Product Code Review

- **Review date:** 2026-11-29
- **Review result:** `PASS`
- **Severity:** `advisory`
- **Verification:** `SUMMARY: passed=94 failed=0`
- **Next command:** `SPEC_updateMadePlan`, then post-code
  `SPEC_reviewImplTests`

### Correctness

The method, PRD template, Product Requirements analysis command, selected
FEAT-to-story handoff, companion command references, and bilingual guides use
the same FEAT/EXP model. All 30 new TCs pass, and the 64 predecessor TCs remain
GREEN.

### Traceability

- `TP-086..090` / `TC-089..093` -> `AC-Typical-01`
- `TP-091..094` / `TC-094..097` -> `AC-Typical-02`
- `TP-095..099` / `TC-098..102` -> `AC-Typical-03`
- `TP-100..102` / `TC-103..105` -> `AC-Typical-04`
- `TP-103..107` / `TC-106..110` -> `AC-Edge-01`
- `TP-108..111` / `TC-111..114` -> `AC-Misuse-01`
- `TP-112..115` / `TC-115..118` -> `AC-Fault-01`

### Minimality

Changes are limited to the authorized `methodPrompts/**` and
`slashCommands/**` source surfaces plus lifecycle artifacts. No installer,
adapter, `agentSkills/`, `codeAgents/`, extension, or unrelated project
documentation was changed.

### Findings

No blocking product-code finding remains.

1. **PROD-ADV-01 - Preserve accepted consumer deferral:** Project context and
   installed `.catdd/` mirrors still use CAP/CL by design. This story MUST NOT
   claim they were migrated.
2. **PROD-ADV-02 - Keep `PAM` follow-up separate:** The pre-existing
   Persona/Actor-versus-Volere acronym collision remains documented as a
   separate follow-up candidate and does not affect FEAT/EXP acceptance.

---

## Test Implementation Review (Post-Code)

- **Review date:** 2026-11-29
- **Review result:** `PASS`
- **Severity:** `advisory`
- **Verification:** `SUMMARY: passed=94 failed=0`
- **FEAT/EXP TCs:** `TC-089..118` all `🟢 GREEN/PASSED`
- **Next command:** `SPEC_updateMadePlan`, then `SPEC_commitStepWorks`

### Findings

No blocking test-alignment finding remains.

### Post-Code Checks

- [x] Every FEAT/EXP TC remains aligned with its owning AC and TP.
- [x] All four-phase sections remain intact.
- [x] Green status markers match the executed 94/0 result.
- [x] No unresolved RED, ISSUES, or BLOCKED marker remains.
- [x] The two pre-existing GREEN tests remain covered after implementation.
- [x] The companion test README reports the final suite and manual command.
- [x] P0 ordering remains Typical, Edge, Misuse, Fault.
- [x] Assertions exercise the actual source contract rather than mock echoes.
- [x] The `test-case-with-readme` skill is unavailable in this session, so its
  builtin Purpose/Status/Covered/Manual gates were applied successfully.

---

## Traceability

| From -> To | Link |
| --- | --- |
| This story -> Raw input and `## Chat History` | `.catdd/spec/analyzedNews/20261129-replace-prd-cap-cl-with-feat-exp-5w1h-Issue.md` |
| Project story index | `README_UserStories.md` |
| Product Requirements method owner | `methodPrompts/CaTDD_methodPrompt.md#product-requirements` |
| Product Requirements commands | `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`, `slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md` |
| Product Requirements template | `slashCommands/templates/README_ProductRequirementsTemplate.md` |
| Source contract evidence | `slashCommands/tests/product_requirements_contract.sh` |
| Predecessor quality story | `.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md` |

## Closure

- Closed on 2026-11-29 after requirement, detail-design, product-code, and
  post-code test reviews.
- All 7 acceptance criteria are `done`.
- All 30 FEAT/EXP source-contract TCs and the 64 predecessor TCs pass:
  `SUMMARY: passed=94 failed=0`.
- Project-context and installed-mirror CAP/CL terminology remain explicitly
  delegated to developer follow-up.

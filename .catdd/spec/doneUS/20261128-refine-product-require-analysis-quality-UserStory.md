# Improve Product Requirement Analysis Quality in `SPEC_analyzeProductRequire`

> **Story ID:** US-catddMaintainer-improveProductRequirementAnalysisQuality | **State:** done | **Priority:** P0
> **StoryIdAlias:** US-261128.162112
> **CreatedAt:** 2026-11-28T16:21:12+08:00
> **Source:** `.catdd/spec/analyzedNews/20261128-refine-product-require-analysis-quality-Issue.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Active Work Status

- **Status:** CLOSED on 2026-11-29 through `/SPEC_closeUserStory`.
- **Execution mode:** `autonomousMode` (active by explicit developer request).
- **Branch strategy:** no dedicated branch was created or switched; the story remained on `main`.
- **Traceability:** Story ID, StoryIdAlias, CreatedAt, source archive, and all CaTDD-AC identities are preserved through `todoUS/ -> doingUS/ -> doneUS/`.
- **Task plan:** `.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory-Tasks.md`.
- **Requirement review rework:** Applied `REQ-REV-01..05` on 2026-11-29 without changing any Story ID or AC ID; the ledger path, conditional acceptance outcomes, business-rule modals, checkpoint evidence, and completion doc surfaces were reconciled.
- **Requirement review:** `SPEC_reviewUserStory = PASS` on 2026-11-29 with advisory `REQ-ADV-01`.
- **Detail design:** `SPEC_reviewDetailDesign = PASS` on 2026-11-29 after resolving `DD-REF-REV-01..04`.
- **Test skeletons:** `TEST_reviewFuncTestsSkeleton = PASS`; all 19 TCs were subsequently implemented.
- **Implementation:** product-code review and post-code test review pass.
- **Verification:** `product_requirements_contract.sh = 64/64 GREEN`; README mirror, documentation, slash-command, and installer checks pass.
- **Pre-close commit:** `c5de285`.
- **Closure verification:** all 11 ACs verified; `product_requirements_contract.sh = 64/64 GREEN`; required repository checks pass.
- **Closure commit checkpoint:** pending `SPEC_commitStoryWorks` with `commit_checkpoint: post_close`.

---

## Story Statement

**As a** CaTDD maintainer improving the portable Product Requirements workflow,
**I want** `SPEC_analyzeProductRequire`, its method semantics, PRD template, and local source-contract test to enforce the selected Volere, Interactive Oversight/HiddenLens, SeGa/Spec-Driven PBT, and PRDBench/Zero2Repo quality mechanisms,
**So that** a CaTDD project can produce a complete, testable, traceable living PRD without silently dropping tail rules, inventing hidden requirements, or prematurely turning product obligations into interface contracts.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | The actor, three selected refinement groups, and `slashCommands/**` plus `methodPrompts/**` delivery boundary are explicit in the analyzed issue |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Named mandatory sections, ontology, option behavior, conservation total, obligation ownership, and source-contract checks can be inspected |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | `EX-01..EX-10`, `CEX-01..CEX-05`, and P0 Typical/Edge/Misuse/Fault scenarios distinguish valid from invalid analysis |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every AC traces to a source-backed example and rule derived from the issue and its cited research records |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Existing command behavior, `projectContext.md`, method ownership, and downstream architecture/detail-design ownership are explicit |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | The source contract must be RED before implementation, GREEN afterward, and the required Markdown surfaces and local checks are named |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | Story ID, StoryIdAlias, example/rule IDs, and category-qualified AC IDs are registered |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | The source supplies the required behavior; one non-blocking compatibility clarification preserves existing checks |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | All three refinement groups feed one PRD-analysis quality pipeline and share the same command/template/method/test surfaces |
| Ready decision | Stage 1 Sufficiency Gate | Ready | The story is bounded, source-backed, and independently verifiable through a local source-contract test |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | Improves the macro `youWantR` surface that governs every PRD-backed feature and downstream story in `Px-SpecFlow`. |
| User Value | 9 | Gives maintainers and product owners explicit elicitation, completeness, ownership, and traceability gates instead of relying on implicit analyst judgment. |
| Cost / Effort | 5 | Requires coordinated command, method, template, and contract-test changes within one bounded source slice. |
| Risk / Complexity | 3 | The research mechanisms are already selected, and delivery is limited to Markdown contracts plus a local source-contract test. |

**Priority Score:** (9 + 9) / (5 + 3) = **2.25** | **Priority:** P0

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-improveProductRequirementAnalysisQuality` | Strengthen PRD analysis quality with three selected research-backed gates | Analyzed issue `20261128-refine-product-require-analysis-quality-Issue.md` |
| Blue Rule | `RULE-01` | Use PAM goals, a stakeholder map with negative stakeholders and adjacent systems, `Business Event -> BUC -> Brown Cow -> PUC`, and Non-Event/Event-CRUD/custodial/migration/new-problem probes to establish product intent and boundaries. | `AC-Typical-01`, `AC-Edge-01` |
| Blue Rule | `RULE-02` | Every candidate product requirement MUST pass the ten Volere Quality Gateway checks and record `Originator`, `Sat/Dissat`, and explicit `Conflicts`; failures remain visible and cannot be treated as complete. | `AC-Typical-01`, `AC-Fault-01` |
| Blue Rule | `RULE-03` | Rabbit/Horse/Elephant formality profiles are selected from source evidence, and breakout conditions route under-sized inputs to the correct command rather than forcing PRD ceremony. | `AC-Edge-01` |
| Blue Rule | `RULE-04` | BRAINSTORM uses five named elicitation modules with three-to-five ranked closed-form options per unresolved node; `DontCare` delegates explicitly to `projectContext.md`, and `DontKnow` creates a blocking Pink Question. | `AC-Typical-02`, `AC-Edge-02`, `AC-Fault-01` |
| Blue Rule | `RULE-05` | Preferences propagate into later modules and are frozen at review checkpoints; reopening requires an explicit developer decision rather than silent re-elicitation. | `AC-Edge-02` |
| Blue Rule | `RULE-06` | A mandatory Hidden Assumption Sweep covers Performance, Security, Scalability, Usability, Reliability, and Domain, routing each assumption or Pink Question to the owning design or project-context surface. | `AC-Typical-02`, `AC-Fault-01` |
| Blue Rule | `RULE-07` | The PRD includes a Functionality and Invariant Index with stable functionality IDs, intent, source evidence spans, domain terms, and cross-story workflow/state invariants. | `AC-Typical-03` |
| Blue Rule | `RULE-08` | Atomic tail rules are extracted and dispositioned with 100% conservation; no source obligation may disappear or be omitted from the accounting total. | `AC-Typical-03`, `AC-Fault-01` |
| Blue Rule | `RULE-09` | Product `youWantR` obligations remain separate from candidate interface contracts; exact API, CLI, signature, and exception details belong to architecture/detail design and MUST NOT be embedded as PRD acceptance. | `AC-Typical-04`, `AC-Misuse-01` |
| Blue Rule | `RULE-10` | Downstream story extraction is relevance-scoped to the selected functionality, its clauses/invariants, and their evidence spans, while preserving applicable `UnitTesting`, CLI/API `SysTesting`, and workflow `UserTesting` obligations. | `AC-Edge-03` |
| Blue Rule | `RULE-11` | Misuse and Failure candidates must be grounded in product evidence, and their SUT ownership must be checked against `projectContext.md` and architecture boundaries. | `AC-Misuse-02` |
| Blue Rule | `RULE-12` | The command, method semantics, PRD template, and local contract test stay synchronized; unrelated adapters, installers, runtime layers, and project-root documentation remain untouched. | `AC-Typical-04`, `AC-Fault-02` |
| Green Example | `EX-01` | A draft payment-settlement PRD names customer, finance operator, bank adapter, and regulator interests. The analyzer records negative stakeholders, performs all ten Quality Gateway checks, and records Sat/Dissat plus a conflict between "instant settlement" and "manual review". | `AC-Typical-01` |
| Green Example | `EX-02` | A seed brief spanning onboarding, settlement, and reporting is analyzed through the five modules; each unresolved node receives three ranked options, and the selected preference is carried into the next module. | `AC-Typical-02` |
| Green Example | `EX-03` | A PRD contains three lower-level tail statements inside one broad paragraph. Each becomes an atomic tail-rule entry with source evidence, and the Functionality and Invariant Index links the same spans to stable functionality and invariant IDs. | `AC-Typical-03` |
| Green Example | `EX-04` | The source says refunds must be auditable and operationally reversible. The PRD keeps those obligations as product outcomes; a possible `POST /refunds/reverse` contract and exception mapping are recorded as candidates for later design, not accepted PRD details. | `AC-Typical-04` |
| Green Example | `EX-05` | A single-endpoint defect note is classified as Rabbit and routed to `SPEC_analyzeIssue`/`SPEC_analyzeFeature`; a cross-capability baseline is classified as Elephant and uses the full analysis pipeline. | `AC-Edge-01` |
| Green Example | `EX-06` | The developer answers `DontCare` for reporting latency; the analyzer records the exact `projectContext.md` default as provenance. For regulatory retention, `DontKnow` creates a blocking Pink Question with an owner. | `AC-Edge-02` |
| Green Example | `EX-07` | Selecting `PRD-CAP-SETTLEMENT-01` extracts only its relevant clauses, invariants, evidence spans, and applicable Unit/Sys/User verification obligations. | `AC-Edge-03` |
| Green Example | `EX-08` | A caller-supplied "must throw `ERR_REFUND_409`" statement is classified as a candidate interface obligation and routed to architecture/detail design; the PRD retains the observable product obligation that conflicting refunds MUST be rejected. | `AC-Misuse-01` |
| Green Example | `EX-09` | A proposed misuse case claims unauthenticated callers can invoke an internal helper, but `projectContext.md` shows that helper is not a SUT boundary. The candidate is marked ungrounded or routed to the owning module instead of being attached to the feature SUT. | `AC-Misuse-02` |
| Green Example | `EX-10` | The local contract test checks the command, method, template, and test surfaces for every selected mechanism and confirms that prohibited interface-detail and unrelated-path behavior is rejected. | `AC-Typical-04`, `AC-Fault-02` |
| Green Counter-Example | `CEX-01` | A PRD marks itself complete while a Quality Gateway item fails, a tail rule lacks disposition, a `DontKnow` remains open, or a hidden assumption lacks an owner. Completion MUST stop. | `AC-Fault-01` |
| Green Counter-Example | `CEX-02` | A source has no interface contract, but the analyzer invents an exact endpoint, signature, or exception name and places it in the living PRD as binding. This MUST be rejected as premature `HOW`. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-03` | `DontCare` is used without a `projectContext.md` default, or a review checkpoint is silently reopened by changing an earlier preference. The analyzer MUST preserve the gap or require an explicit developer decision. | `AC-Edge-02` |
| Green Counter-Example | `CEX-04` | A Misuse/Failure candidate has no source evidence or violates the SUT boundary. It MUST NOT be attached to a story as accepted verification intent. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-05` | A required method/template/test surface is missing or contradictory after an attempted update. The source contract MUST remain RED and the story MUST NOT close. | `AC-Fault-02` |

**Example Mapping Decision:** Ready — the selected mechanisms are represented by concrete examples and invalid alternatives.

---

## Visual Model

```mermaid
flowchart TD
    Source["Raw PRD / seed / revision"] --> Formality{"Rabbit / Horse / Elephant"}
    Formality -- "Rabbit" --> Route["Route to issue or feature analysis"]
    Formality -- "Horse / Elephant" --> Modules["Five elicitation modules<br/>closed options + DontCare / DontKnow"]
    Modules --> Sweep["Six-axis Hidden Assumption Sweep"]
    Sweep --> Volere["Volere boundary model +<br/>10-test Quality Gateway"]
    Volere --> Index["Functionality & Invariant Index"]
    Index --> Tail["Atomic tail-rule ledger<br/>100% conservation"]
    Tail --> Split["Product obligation vs<br/>candidate interface contract"]
    Split --> PRD["Living PRD with evidence spans<br/>and routed open issues"]
    PRD --> Select["Developer selects PRD-CAP-*"]
    Select --> Scope["Relevance-scoped story extraction<br/>Unit / Sys / User obligations"]
    Scope --> Gate{"All required gates complete?"}
    Gate -- "No" --> Preserve["Preserve gaps and Pink Questions;<br/>do not claim complete"]
    Gate -- "Yes" --> Downstream["SPEC_analyzeFeature handoff"]
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | The selected HiddenLens axes differ from the current template's compatibility/operability wording. | Non-blocking decision: the six selected axes are mandatory; existing compatibility/operability checks MAY remain supplemental so no prior capability is lost. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Raw product source | input | Markdown/text PRD, seed, brief, or revision | yes for analysis | Existing command-supported source kinds | Product owner / developer | `SPEC_analyzeProductRequire` | Preserve source evidence and clause boundaries |
| `projectContext.md` defaults and SUT convention | input | Repository Markdown | yes when defaults or SUT ownership are invoked | Existing project context | Project owner | Elicitation and assumption routing | `DontCare` without a recorded default is invalid |
| Formality profile | decision | `Rabbit \| Horse \| Elephant` | yes | Selected from source scope and breakout conditions | Analyzer + developer | Analysis pipeline | Under-sized inputs route to the correct command |
| Elicitation module record | output | Five named modules | yes for Horse/Elephant BRAINSTORM | Objectives/Actors; Capabilities/Boundaries; Rules/Data; Hidden NFRs; Slicing/MVP | Analyzer + developer | Living PRD and Chat History | Three-to-five ranked options per unresolved node |
| Preference or Pink Question | output | Decision record | yes per unresolved node | Selected option, `DontCare` with default provenance, or blocking `DontKnow` | Developer | Later modules and review gate | Frozen after review unless explicitly reopened |
| Quality Gateway result | output | Ten named checks | yes | Pass, fail, or explicitly approved exception per check | Analyzer | PRD completion gate | A binding unresolved failure blocks completion |
| Hidden assumption record | output | Six-axis assumption or question | yes | Performance, Security, Scalability, Usability, Reliability, Domain | Analyzer + developer | Owning design/project-context surface | Every item has an owner and disposition |
| Functionality and Invariant Index | output | Stable ID table | yes | Functionality intent, PRD evidence span, domain terms, workflow/state invariants | Analyzer | Downstream story extraction | IDs and evidence spans remain stable |
| Tail-rule ledger | output | Atomic source obligations | yes | Dispositioned and counted | Analyzer | Product/interface split and traceability | Total disposition MUST equal 100% |
| Product obligation | output (`youWantR`) | Observable product outcome | yes when sourced | No exact premature interface contract | Analyzer | Living PRD | Source evidence resolves every obligation |
| Candidate interface obligation | output | Architecture/detail-design candidate | no | Endpoint, CLI, signature, exception mapping, protocol detail | Analyzer | Architecture/detail design | Non-binding until downstream design |
| Verification obligation slice | output | Unit, CLI/API Sys, or workflow User | no | Applicable to selected functionality | Analyzer | `SPEC_analyzeFeature` and verification design | Remains attached to relevant evidence |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261128.162112-AC-Typical-01: Enforce Volere Completeness and the Ten-Test Quality Gateway

- **FROM**
  - **Example:** `EX-01`
  - **Rule:** `RULE-01`, `RULE-02`
- **GIVEN**
  - A Horse or Elephant product source containing personas, goals, stakeholders, business events, domain data, and fit criteria
- **WHEN**
  - `SPEC_analyzeProductRequire` performs boundary discovery and requirement qualification
- **THEN**
  - The analysis `MUST` record PAM goals, a stakeholder map including negative stakeholders and adjacent systems, and `Business Event -> BUC -> Brown Cow essence -> PUC` boundaries using source evidence.
  - The analysis `MUST` evaluate Non-Events, Event-CRUD completeness, custodial processes, migration, and new-problem paths.
  - For each of those five probe families, the living PRD `MUST` record either the evidence-backed result or an explicit `not applicable` disposition with its source/domain rationale.
  - Every candidate product requirement `MUST` be evaluated by the ten Quality Gateway checks: within scope, relevant, complete, meaningful, testable fit criterion, consistent terminology, viable, requirement-versus-solution, no gold plating, and no unapproved creep.
  - The living PRD `MUST` record `Originator`, `Sat/Dissat`, and explicit `Conflicts` for affected clauses.
- **COUNTER**
  - Recording only a happy-path actor narrative, omitting negative stakeholders or Non-Events, or treating failed Quality Gateway checks as complete `MUST NOT` occur.

**Open Questions:** None

#### US-261128.162112-AC-Typical-02: Execute Five Elicitation Modules and the Six-Axis Hidden Assumption Sweep

- **FROM**
  - **Example:** `EX-02`
  - **Rule:** `RULE-04`, `RULE-05`, `RULE-06`
- **GIVEN**
  - A multi-capability seed or draft analyzed in BRAINSTORM mode
- **WHEN**
  - The analyzer conducts requirement elicitation
- **THEN**
  - The command `MUST` name and execute these five modules: Objectives and Actors; Capabilities and Boundaries; Rules and Data; Hidden NFRs; and Slicing and MVP Scope.
  - Each unresolved node `MUST` present three-to-five ranked closed-form options with consequences.
  - A `DontCare` response `MUST` record the exact `projectContext.md` default and its provenance; a `DontKnow` response `MUST` create a blocking Pink Question with a decision owner.
  - Confirmed preferences `MUST` propagate to later modules and become frozen at a checkpoint written after each completed module and before a later module consumes that module's outputs.
  - Each checkpoint record `MUST` contain accepted preferences, `DontCare` default provenance, blocking Pink Questions, and the downstream modules affected by those decisions.
  - Reopening a frozen preference `MUST` record a new explicit developer decision and its downstream impact.
  - A mandatory Hidden Assumption Sweep `MUST` cover Performance, Security, Scalability, Usability, Reliability, and Domain, and each finding `MUST` be routed to the owning architecture, detail-design, project-context, or open-question surface.
- **COUNTER**
  - Open-ended chat dumps, fewer than three options for an unresolved node, `DontCare` without a recorded default, `DontKnow` treated as approval, or silent preference changes after review `MUST NOT` count as valid elicitation.

**Open Questions:** None

#### US-261128.162112-AC-Typical-03: Build the Functionality/Invariant Index and Conserve Every Tail Rule

- **FROM**
  - **Example:** `EX-03`
  - **Rule:** `RULE-07`, `RULE-08`
- **GIVEN**
  - A product source whose requirements span multiple features and contain lower-level tail statements
- **WHEN**
  - The analyzer decomposes the source into the living PRD
- **THEN**
  - The living PRD `MUST` include a Functionality and Invariant Index with stable functionality IDs and intent, source evidence spans, domain terms, and cross-story workflow/state invariants.
  - Every extracted tail rule `MUST` be atomic and have a disposition plus trace to its functionality, clause, invariant, or owned follow-up surface.
  - The tail-rule disposition total `MUST` conserve 100% of source obligations.
- **COUNTER**
  - Summarizing multiple tail rules into an untraceable blob, losing a source obligation from the accounting total, or claiming completion below 100% conservation `MUST NOT` occur.

**Open Questions:** None

#### US-261128.162112-AC-Typical-04: Synchronize Command, Method, Template, and Contract-Test Surfaces

- **FROM**
  - **Example:** `EX-04`, `EX-10`
  - **Rule:** `RULE-09`, `RULE-12`
- **GIVEN**
  - The selected quality mechanisms must be portable across CaTDD projects
- **WHEN**
  - The story is implemented
- **THEN**
  - `SPEC_analyzeProductRequire` `MUST` define executable analysis procedure, inputs, outputs, conflict guards, and completion gates; `methodPrompts/` `MUST` own the language-agnostic quality semantics; and the PRD template `MUST` expose the required tables and headings.
  - The local source-contract test under `slashCommands/tests/` `MUST` verify all selected mechanisms and the product/interface ownership boundary without network use or product-runtime mutation.
  - Product `youWantR` obligations `MUST` remain separate from candidate interface contracts, which `MUST` be routed to architecture/detail design and remain non-binding in the PRD.
  - Changes `MUST` stay within `slashCommands/**` and `methodPrompts/**`, excluding lifecycle artifacts owned by `SPEC_*`.
- **COUNTER**
  - Updating only the command prose while leaving the method/template/test inconsistent, or editing unrelated adapters/installers/runtime layers, `MUST NOT` be accepted.

**Open Questions:** None

### Edge (ValidFunc)

#### US-261128.162112-AC-Edge-01: Choose the Right Formality Profile and Break Out When the Input Is Under-Sized

- **FROM**
  - **Example:** `EX-05`
  - **Rule:** `RULE-01`, `RULE-03`
- **GIVEN**
  - A product input may be a single defect/feature note, a moderate multi-step product increment, or a cross-capability baseline
- **WHEN**
  - The analyzer selects Rabbit, Horse, or Elephant formality
- **THEN**
  - The selected profile `MUST` be justified from source scope, uncertainty, and downstream impact, and the matching evidence depth `MUST` be applied.
  - A Rabbit input `MUST` break out to `SPEC_analyzeIssue` or `SPEC_analyzeFeature`; a Horse input `MUST` use proportional PRD analysis; an Elephant input `MUST` use the complete quality pipeline.
- **COUNTER**
  - Forcing the full PRD ceremony onto a single small slice, or treating an Elephant brief as a Rabbit note, `MUST NOT` occur.

**Open Questions:** None

#### US-261128.162112-AC-Edge-02: Preserve DontCare, DontKnow, and Review-Checkpoint Semantics

- **FROM**
  - **Example:** `EX-06`
  - **Rule:** `RULE-04`, `RULE-05`
- **GIVEN**
  - An unresolved elicitation node reaches a developer decision point
- **WHEN**
  - The developer selects `DontCare`, selects `DontKnow`, or later reopens a frozen preference
- **THEN**
  - `DontCare` `MUST` cite an existing explicit `projectContext.md` default; `DontKnow` `MUST` create a blocking Pink Question and prevent completion of affected PRD scope; reopening `MUST` record an explicit developer decision and downstream impact.
- **COUNTER**
  - Inventing a default, treating a missing answer as approval, or overwriting a frozen choice without a recorded decision `MUST NOT` occur.

**Open Questions:** None

#### US-261128.162112-AC-Edge-03: Extract Relevance-Scoped Stories and Verification Obligations

- **FROM**
  - **Example:** `EX-07`
  - **Rule:** `RULE-07`, `RULE-10`
- **GIVEN**
  - The developer selects one current `PRD-CAP-*` functionality from a larger living PRD
- **WHEN**
  - The selected functionality is passed to downstream story analysis
- **THEN**
  - The extracted story slice `MUST` include only the selected functionality, relevant clauses/invariants, domain terms, and their evidence spans.
  - The handoff `MUST` identify applicable `UnitTesting`, CLI/API `SysTesting`, and artifact/workflow `UserTesting` obligations without copying unrelated PRD content.
- **COUNTER**
  - Copying the whole PRD into a story, dropping an applicable verification surface, or attaching another capability's invariant `MUST NOT` occur.

**Open Questions:** None

### Misuse (InvalidFunc)

#### US-261128.162112-AC-Misuse-01: Reject Premature Interface Contracts as Product Acceptance

- **FROM**
  - **Example:** `EX-08`
  - **Rule:** `RULE-09`
- **GIVEN**
  - Source text or a caller supplies an exact endpoint, CLI syntax, function signature, protocol constant, or exception identifier as a product requirement
- **WHEN**
  - `SPEC_analyzeProductRequire` classifies the obligation
- **THEN**
  - The PRD `MUST` preserve the observable product obligation and record the exact interface detail, if relevant, as a non-binding candidate for architecture/detail-design ownership.
  - The analyzer `MUST NOT` invent missing interface details or place candidate contracts into PRD acceptance evidence.
- **COUNTER**
  - A source-backed product obligation about observable behavior remains valid even when no interface contract exists; it `MUST NOT` be rejected solely because implementation detail is absent.

**Open Questions:** None

#### US-261128.162112-AC-Misuse-02: Reject Ungrounded or Wrong-SUT Misuse/Failure Candidates

- **FROM**
  - **Example:** `EX-09`
  - **Rule:** `RULE-06`, `RULE-11`
- **GIVEN**
  - The analysis proposes a Misuse or Failure candidate for a selected functionality
- **WHEN**
  - The candidate is checked against product evidence, `projectContext.md`, and architecture boundaries
- **THEN**
  - The candidate `MUST` cite grounded product evidence and the correct SUT boundary, or be explicitly marked ungrounded and excluded from accepted obligations.
  - A candidate owned by another module or design surface `MUST` be routed to that owner.
- **COUNTER**
  - A legitimate source-backed misuse candidate that stays within the declared SUT `MUST NOT` be discarded merely because it is adversarial.

**Open Questions:** None

### Fault (InvalidFunc)

#### US-261128.162112-AC-Fault-01: Preserve Incomplete Gates and Block False Completion

- **FROM**
  - **Example:** `CEX-01`
  - **Rule:** `RULE-02`, `RULE-04`, `RULE-06`, `RULE-08`
- **GIVEN**
  - A Quality Gateway item fails, a tail rule lacks disposition, a `DontKnow` Pink Question remains open, or a hidden assumption lacks an owner
- **WHEN**
  - The analyzer evaluates PRD completeness
- **THEN**
  - The living PRD `MUST` preserve the failed check, missing disposition, Pink Question, assumption, source span, and owning next action.
  - The command `MUST NOT` claim complete analysis or mark affected functionality ready for downstream story creation.
- **COUNTER**
  - A fully dispositioned PRD with all required checks passing and no blocking question may complete normally.

**Open Questions:** None

#### US-261128.162112-AC-Fault-02: Keep the Source Contract RED When Required Surfaces Drift

- **FROM**
  - **Example:** `CEX-05`
  - **Rule:** `RULE-12`
- **GIVEN**
  - The command, method semantics, PRD template, or local contract test is missing a selected mechanism, contradicts another required surface, or reaches a prohibited path
- **WHEN**
  - The local `slashCommands/tests/product_requirements_contract.sh` contract executes
- **THEN**
  - The contract `MUST` fail with an observable diagnostic naming the missing or contradictory requirement, and the story `MUST NOT` close.
- **COUNTER**
  - The same contract may pass only when all required surfaces are synchronized and no prohibited-scope change is present.

**Open Questions:** None

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `BR-01` | A product requirement result `MUST NOT` be marked complete until the selected quality and conservation gates pass. | Constraint | Analyze and preserve every gate result |
| `BR-02` | Research mechanisms `MUST` supplement, and `MUST NOT` redefine, CaTDD Product Requirements semantics. | Constraint | Keep method ownership and command references aligned |
| `BR-03` | A hidden assumption `MUST NOT` become actionable until it has an owner and downstream surface. | ActionEnabler | Route every finding |
| `BR-04` | Product intent `MUST` remain independent of a particular interface contract. | Fact | Separate product obligations from candidate `HOW` |
| `BR-05` | A selected functionality `MUST` own only its relevant evidence slice. | Constraint | Scope downstream story extraction |
| `BR-06` | A `DontCare` answer `MUST` be valid only when delegated to an explicit project default with recorded provenance. | Constraint | Record default provenance |
| `BR-07` | A `DontKnow` answer `MUST` remain blocking until the decision owner resolves it. | Constraint | Create and preserve Pink Question |
| `BR-08` | Misuse and Failure candidates `MUST` follow the declared SUT boundary and grounding evidence. | Constraint | Validate ownership before downstream use |

**Business Rule Decision:** All rules are explicit in the analyzed issue and its cited research records.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Update installed `.catdd/` copies, generated adapters, skills, or installers | P3 Addons / Deployment | Outside the user-confirmed `slashCommands/**` and `methodPrompts/**` scope | Defer to the normal install/refresh process | deferred |
| Add a runtime NLP evaluator that grades arbitrary PRD prose | P2 Quality / Diagnosis | The selected issue calls for portable command contracts and source-contract verification, not a new runtime service | Create only after a separate product decision | deferred |

**Split Decision:** Keep as one story. The three research groups form one cohesive PRD-analysis quality pipeline and share the same command, method, template, and contract-test surfaces.

---

## Scope

### In scope

- `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`
- Directly referenced Product Requirements templates and catalog/guide surfaces under `slashCommands/**`
- Language-agnostic Product Requirements semantics under `methodPrompts/**`
- Local source-contract verification under `slashCommands/tests/**`
- Story, task-plan, review, commit, and closure artifacts written only through their owning `SPEC_*` commands

### Non-goals

- Reopening or modifying the closed `US-specDeveloper-supportProductRequirementsInSpecFlow` story
- Editing installed copies under `.catdd/slashCommands/` or `.catdd/methodPrompts/`
- Editing installers, generated adapters, `agentSkills/`, `codeAgents/`, extensions, sample projects, or unrelated product-root documentation
- Making `SPEC_analyzeProductRequire` create user stories or write `README_UserStories.md`
- Embedding exact API, CLI, signature, protocol, or exception contracts in product acceptance

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` source-contract coverage only; no product runtime behavior is introduced by this story |
| **Required `TestScope` & Environment** | `realSysRtm` local POSIX shell execution with no network, no product-runtime mutation, and deterministic file checks |
| **Required CaTDD Categories** | P0 Typical, Edge, Misuse, and Fault |
| **Required SPEC & Doc Surfaces** | `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md`; `slashCommands/commands/Px-SpecFlow/README.md`; `slashCommands/templates/README_ProductRequirementsTemplate.md`; `slashCommands/README_UserGuide.md`; `slashCommands/README_UserGuide_ZH.md`; `methodPrompts/CaTDD_methodPrompt.md`; `methodPrompts/CaTDD_methodPrompt-workflow.md`; `methodPrompts/README_UserGuide.md`; `methodPrompts/README_UserGuide_ZH.md`; `slashCommands/tests/product_requirements_contract.sh` |
| **Not-Done Conditions (`MUST NOT close if`)** | Any selected mechanism is absent or contradictory; any required source-contract TC is missing or RED; product/interface obligations remain conflated; a required gate can falsely report completion; or changes reach a deferred surface |
| **Approved Deferrals** | Installed copies, adapters, skills, installers, runtime evaluators, and unrelated documentation remain deferred as listed above |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | Adding many named checks may make the command too long to execute reliably. | Medium | Express each gate as an ordered table or checklist with observable outputs and keep detailed technique references in `methodPrompts/`. |
| 2 | The six HiddenLens axes may appear to remove existing compatibility/operability checks. | Low | Keep the six selected axes mandatory and permit compatibility/operability as supplemental checks where already relevant. |
| 3 | Research mechanisms may be mirrored in both method and command with divergent semantics. | Medium | Let `methodPrompts/` own semantics and make `slashCommands/` reference and operationalize them. |
| 4 | Source-contract tests can prove presence but not every semantic judgment by an LLM. | Medium | Test every explicit term, section, negative guard, conservation rule, and ownership boundary; require downstream reviews to assess semantic consistency. |
| 5 | A large tail-rule ledger may encourage low-value decomposition. | Low | Define atomicity by independently dispositionable source obligation, not by sentence length. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Should compatibility and operability remain supplemental checks while the selected HiddenLens six axes become mandatory? | Model gap analysis | no | Developer can confirm during design; this story preserves both capabilities | answered by conservative scope decision |

**Gate:** No blocking acceptance question remains. This story is READY for `SPEC_openUserStory`.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-VAGUE` | "across Performance, Security, Scalability, Usability, Reliability, and Domain concerns" could permit rewriting the route owners as surface names change. | Hidden NFR Sweep | None blocking: preserve the six selected axis names and route each finding to an explicit current owner recorded by the project. |
| 2 | `SMELL-BOUND` | "higher-quality living PRD" is intentionally decomposed into named, inspectable gates. | Story statement | None blocking: acceptance is defined by the checklist, ontology, conservation, ownership, and test evidence above. |

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261128-refine-product-require-analysis-quality-Issue.md` |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language | `README_UbiLang.md` |
| Related closed story | `.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md` |
| Primary target command | `slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md` |
| Product Requirements template | `slashCommands/templates/README_ProductRequirementsTemplate.md` |
| Localized and general usage guidance | `slashCommands/README_UserGuide.md`; `slashCommands/README_UserGuide_ZH.md` |
| Method semantics | `methodPrompts/CaTDD_methodPrompt.md#product-requirements` |
| Method workflow | `methodPrompts/CaTDD_methodPrompt-workflow.md#product-requirements-workflow` |
| Source contract | `slashCommands/tests/product_requirements_contract.sh` |
| Research evidence | `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md`; `refDocs/papers/2602.04210v2_InteractivePRD_vs_CaTDD.md`; `refDocs/papers/2604.23509v3_SeGa_vs_CaTDD.md`; `refDocs/papers/2510.24358v3_PRDBench_vs_CaTDD.md`; `refDocs/papers/PRD_with_LLM_vs_CaTDD.md` |
| This story ID | `US-catddMaintainer-improveProductRequirementAnalysisQuality` (`US-261128.162112`) |

---

## Abort Evidence

Not applicable; this story analyzes a new pending issue rather than correcting an aborted UserStory.

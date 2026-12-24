# Enforce Process-Isolation Preflight for All SysTesting

> **Story ID:** US-catddMaintainer-enforceSysTestingProcessIsolation | **State:** todo | **Priority:** P1
> **StoryIdAlias:** US-261224.225248
> **CreatedAt:** 2026-12-24T22:52:48+08:00
> **Source:** `.catdd/spec/analyzedNews/20261224-add-standalone-http-service-process-isolation-concurrency-guidance-Issue.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Story Statement

**As a** CaTDD maintainer,
**I want** every `SysTesting` and `UserTesting` test design to perform a process-isolation preflight first—for every SUT technology, not only HTTP services—with explicit Python high-risk checks and mandatory enforcement in the P0/P1/P2 test-design review gates and implementation review,
**So that** CaTDD never reports fake concurrency, performance, robustness, or system-runtime evidence when clients, fake servers, or dependency doubles share the SUT's process, event loop, scheduler, or failure domain, while legitimate in-process `UnitTesting` contract tests remain valid.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Developer selected Candidate A (full cross-layer repair) and expanded the rule to **all `SysTesting`**, not only HTTP services; Python SUTs remain an explicit high-risk profile. |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Required `@[ProcessTopology]` metadata, `process_isolation_gate` output, separate-process conditions, review verdict mapping, Python anti-pattern checklist, and deterministic contract assertions. |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | `EX-01..EX-08` and `CEX-01..CEX-09` cover HTTP/non-HTTP standalone processes, Python traps, in-process composition/UnitTesting, double/TestScope semantics, review gates, implementation drift, and source faults. |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every AC traces to `EX-*/CEX-*` and `RULE-*` grounded in the analyzed issue, current method/templates/commands, and repository contract tests. |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Applies to all SysTesting/UserTesting; `mockSysRtm` remains valid with separate-process doubles; in-process UnitTesting remains valid; existing method/review contracts must stay GREEN. |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | Defined in `## Story Completion Conditions (EPIC E3.4)` below. |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | `US-catddMaintainer-enforceSysTestingProcessIsolation` / `US-261224.225248` (created `2026-12-24T22:52:48+08:00`) is registered in `README_UserStories.md`; all 10 P0 ACs use category-qualified IDs. |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | Developer confirmed Candidate A, all-SysTesting scope, all relevant review gates, Python high-risk coverage, and implementation-drift review; remaining items are implementation details or deferred migrations. |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | Candidate A is intentionally one atomic cross-layer contract so method prompts, templates, UbiLang, and review gates cannot drift; historical test migration is deferred. |
| Ready decision | Stage 1 Sufficiency Gate | Ready | Complete, bounded, source-backed, and directly verifiable through repository source-contract tests. |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | Prevents false system-level evidence and bug-testing gaps that can hide concurrency, performance, and robustness defects in service and process-based systems. |
| User Value | 8 | Gives test authors and reviewers one explicit, consistent topology rule instead of relying on implicit conventions that vary by language and framework. |
| Cost / Effort | 7 | Requires synchronized edits to method prompts, four language templates, verification-design templates, UbiLang, P0/P1/P2 review gates, implementation review, and contract tests. |
| Risk / Complexity | 6 | Over-broad application could reject legitimate in-process UnitTesting; under-application could leave Python/HTTP/non-HTTP gaps. |

**Priority Score:** (9 + 8) / (7 + 6) = **1.31** | **Priority:** P1

---

## Mode Decision

| Decision | Value | Rationale |
| --- | --- | --- |
| `analysis_mode` | `BRAINSTORM` | Default mode applied; the issue required a scope choice and a clarification on HTTP-only versus all-SysTesting scope. |
| `analysis_depth` | `detailed` | The gap spans method semantics, test-structure metadata, verification-design ownership, P0/P1/P2 test-design review gates, implementation review, UbiLang, and contract tests. |
| `execution_mode` | `manualMode` | Executed interactively with the developer in the current SpecCoding session. |
| Clarification outcome | Resolved | Developer answered: `1) yes A; 2) all SysTesting MUST consider process-isolation rule first, not just HTTP-service`. Python remains a mandatory high-risk profile. |
| Story-shape decision | One atomic story (Candidate A) | The method rule, skeleton metadata, verification templates, review gates, implementation review, and contract tests must change together; a review-only slice would leave method/template drift. |

---

## Issue Analysis & Insights

### Evidence Inventory

| Source | Facts Found | Confidence | Gap |
| --- | --- | --- | --- |
| `.catdd/spec/analyzedNews/20261224-add-standalone-http-service-process-isolation-concurrency-guidance-Issue.md` | Captures the developer's original question, the Python-specific bug-testing concern, and the follow-up requirement that `SysTesting` test-design reviews check standalone execution of tests and doubles. | high | Candidate selection and scope expansion resolved in BRAINSTORM. |
| `methodPrompts/CaTDD_methodPrompt4Cat-Concurrency.md` | Concurrency names threads, tasks, processes, clients, and callbacks and requests deterministic barriers/race evidence, but never requires separate OS processes for clients/doubles. | high | None. |
| `methodPrompts/CaTDD_methodPrompt4Cat-Performance.md` and `methodPrompts/CaTDD_methodPrompt4Cat-Robust.md` | Both require defined measurement/soak environments and warn against host/sanitizer or single-run conclusions, but neither defines process topology or process-isolation review. | high | None. |
| `methodPrompts/CaTDD_methodPrompt-testStructure.md` | `TestLevel` (`UnitTesting`/`SysTesting`/`UserTesting`) and `TestScope` (`mockSysRtm`/`realSysRtm`) define scope axes, but the comment skeleton has no process-topology field and no separate-process rule. | high | None. |
| `methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md` | `SMELL-RACE` asks for concurrency model/locking/capacity, and the microservice profile asks for lifecycle/pool/workload details, but no universal process-topology preflight exists. | high | None. |
| `methodPrompts/CaTDD_methodPrompt-workflow.md` | States that a mock never proves the real system and that `realSysRtm` adds evidence, but does not equate real system evidence with separate OS processes or cover process residence. | high | None. |
| `slashCommands/templates/README_ArchVerifyDesignTemplate.md` and `README_DetailVerifyDesignTemplate.md` | Architecture verification owns `SysTesting`/`UserTesting` strategy, target environments, and double credibility; detail verification routes TP rows. Neither template has a process-topology/isolation gate. | high | None. |
| `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, `TEST_reviewQualityTestsSkeleton` | All three review gates audit source evidence, cardinality/discovery, test-level/environment metadata, and verdicts, but do not require or report a process-isolation decision before PASS. | high | None. |
| `TEST_reviewImplTestCase` | Compares one implemented TC with its skeleton and detects drift, but has no process-topology comparison requirement. | high | None. |
| `README_UbiLang.md` / `README_UbiLang_ZH.md` | `review_verdict` lists sub-gates such as `cardinality_gate`, `discovery_status`, and `ready_for_implementation`; no `process_isolation_gate` or `ProcessTopology` term exists yet. | high | EN/ZH definitions must remain aligned if new canonical terms are introduced. |
| `scripts/test_review_class_consistency.sh` and `scripts/test_methodPrompts_consistency.sh` | Existing offline contract suites verify review verdicts, sub-gates, method/template invariants, and Python/template structure; they have no process-isolation assertions. | high | New deterministic checks are required. |

### Observed vs Expected Delta

| Area | Observed | Expected |
| --- | --- | --- |
| Scope | Discussion starts with standalone HTTP services; current rules are effectively silent for all `SysTesting`. | Every `SysTesting` (and `UserTesting` as a `SysTesting` scope) runs the process-isolation preflight; HTTP is one example, not the boundary. |
| Process topology | `TestLevel` and `TestScope` describe how much SUT/runtime is present, but not where the test runner, client, and doubles execute. | Skeleton and verification design record SUT process model, runner/client process, doubles/peers, shared process/event loop/scheduler/failure domain, and isolation result. |
| Standalone-process SUT | An in-process client or fake server can pass without a rule forbidding the shared process/failure domain. | For a standalone-process SUT, tests/clients and doubles `MUST` be in separate OS processes; shared process or event loops fail the process-isolation gate for `SysTesting` evidence. |
| In-process SUT | No explicit path exists to distinguish an in-process component/library composition from a standalone service. | In-process composition `MAY` record `N/A because <reason>`; `UnitTesting` in-process clients/doubles remain valid, but cannot be labeled or reported as standalone `SysTesting` evidence. |
| Python SUT | No Python-specific process-isolation anti-pattern is called out. | Explicit Python review checks ASGI/WSGI in-process clients, fake HTTP servers, same-event-loop asyncio/trio/anyio tasks, shared interpreter/threads, monkeypatched network boundaries, and interpreter/GIL/free-threaded/runtime metadata. |
| `mockSysRtm` / `realSysRtm` | The scopes describe dependency replacement vs real runtime, not process placement. | `mockSysRtm` does not permit same-process doubles for a standalone-process SUT; `realSysRtm` cannot be claimed while using in-process substitutes. |
| Review gates | P0/P1/P2 gates check cardinality/discovery/source evidence and report `review_verdict`, but may pass without process topology. | All three gates evaluate process isolation first and report `process_isolation_gate`; any fail/block prevents PASS and `ready_for_implementation: yes`. |
| Implementation review | `TEST_reviewImplTestCase` detects assertion and oracle drift but not process-residence drift. | It `MUST` detect when an implemented TC changes the declared client/double process topology and route the conflict. |
| Contract protection | Existing tests protect review-verdict vocabulary and general template structure, but not this cross-layer rule. | Deterministic source-contract tests cover method prompts, templates, UbiLang, P0/P1/P2 review gates, implementation review, and Python anti-patterns. |

### Root-Cause Hypotheses and Disconfirming Checks

| # | Hypothesis | Confidence | Disconfirming Check |
| --- | --- | --- | --- |
| 1 | CaTDD treats process topology as an implementation detail of the test, leaving category prompts to assert correctness/measurement without a process-boundary precondition. | high | `CaTDD_methodPrompt4Cat-Concurrency`, `Performance`, and `Robust` describe actors/resources/environments but never require separate processes for test clients/doubles. |
| 2 | `TestLevel` and `TestScope` solve two different axes (assembly depth and runtime substitution), but not the process/failure-domain axis; reviewers therefore lack a required field. | high | `testStructure` defines both axes and no process-topology metadata; `README_ArchVerifyDesignTemplate` has an environment matrix but no process-isolation field. |
| 3 | `mockSysRtm` is easily misread as "mocks can live anywhere," even though it only says peers/dependencies/runtime are replaced by doubles. | medium | Current `mockSysRtm` definition does not mention process placement; the issue's developer explicitly raised fake concurrency. |
| 4 | Python's convenient in-process test clients and event-loop fakes make false concurrency especially easy to miss when review only reads green results. | medium | Python implementation template and concurrency examples mention asyncio/locks but no process boundary; `TEST_review*TestsSkeleton` currently has no Python topology audit. This remains a method gap until reproduced in a concrete project test suite. |
| 5 | Updating only one review command or only HTTP documentation would leave P0/P1/P2 and non-HTTP gaps. | high | `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, `TEST_reviewQualityTestsSkeleton`, and `TEST_reviewImplTestCase` are separate command files with no shared process rule. |

### Issue Insight Map

| Insight Type | Insight | Evidence | Confidence | Disposition |
| --- | --- | --- | --- | --- |
| Requirement insight | The missing requirement is a universal `SysTesting` process-isolation preflight, with `@[ProcessTopology]` and `process_isolation_gate` as explicit observable outputs. | Developer decision + current method gaps | high | `AC-Typical-01..05` |
| Architecture/design insight | Separate process placement is part of the verification architecture: SUT, test runner/client, doubles, OS scheduler/event loop, memory, and failure domain must be explicit. | `README_ArchVerifyDesignTemplate` and DDD/service boundaries | high | `AC-Typical-03`, `AC-Edge-01..02` |
| Test insight | Current review gates can PASS an in-process standalone-service test because they check source links/cardinality but not topology; implementation review also cannot catch process-residence drift. | P0/P1/P2 review commands and `TEST_reviewImplTestCase` | high | `AC-Typical-04..05` |
| Risk insight | Python SUTs can hide process/network concurrency behind in-process ASGI/WSGI clients, same-loop async tasks, fake servers, and monkeypatched boundaries; language tools do not replace process isolation. | Developer Python emphasis + current Python template/concurrency guidance | high | `AC-Typical-02`, `AC-Misuse-01..02` |
| Process insight | Method prompts, skeleton metadata, verification templates, UbiLang, review gates, implementation review, and contract tests must change together or the rule will be unverifiable or contradictory. | Repository structure and contract scripts | high | One atomic Candidate-A story |

### Affected Users and Surfaces

- CaTDD maintainers owning method prompts, templates, review gates, and contract checks.
- Test designers and CodeAgents authoring `SysTesting`/`UserTesting` skeletons.
- Reviewers executing P0/P1/P2 design-skeleton reviews and implementation test-case review.
- Python service teams and, by the same rule, C++/Rust/TypeScript/Go and other service or process-based SUT teams.
- Canonical method surfaces: `methodPrompts/CaTDD_methodPrompt.md`, `testStructure`, `testPointDiscovery`, `workflow`, `categorySemantics`, `Concurrency`, `Performance`, `Robust`, and the standalone user guide.
- Skeleton templates: all four `methodPrompts/CaTDD_designAndImplTemplate.*` files, especially the Python template.
- Verification templates: `README_ArchVerifyDesignTemplate.md` and `README_DetailVerifyDesignTemplate.md`.
- Review commands: `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, `TEST_reviewQualityTestsSkeleton`, and `TEST_reviewImplTestCase`.
- Canonical definitions: `README_UbiLang.md` / `README_UbiLang_ZH.md` if `ProcessTopology` or `process_isolation_gate` becomes a canonical term.
- Contract tests: `scripts/test_review_class_consistency.sh`, `scripts/test_methodPrompts_consistency.sh`, and any dedicated process-isolation contract check.

### Hidden Assumptions and Implied Requirements

- The rule applies to **all `SysTesting`**, and `UserTesting` inherits it because `UserTesting` is defined as a `SysTesting` scope oriented to usage scenarios.
- A standalone-process SUT includes HTTP services, daemons, workers, CLI services, broker consumers, embedded processes, and any other independently launched process; HTTP is not a special-case boundary.
- "Tests and doubles in standalone processes" means the test runner/client actors and dependency doubles do not execute inside the SUT's process, event loop, scheduler, memory space, or failure domain.
- `mockSysRtm` remains valid; its doubles may still be fakes/stubs/simulators, but for a standalone-process SUT those doubles must be independent processes when the test is claimed as `SysTesting` evidence.
- In-process `UnitTesting` and in-process component concurrency tests remain valid; they must not be relabeled as standalone-service `SysTesting` evidence.
- In-process composition `SysTesting` is allowed only when the SUT has no standalone process and the preflight records `N/A because <reason>`.
- Python anti-patterns are explicit examples, not an exhaustive technology allowlist; C++/Rust sanitizers, race detectors, Loom-style exploration, and compile-time guarantees are supplemental evidence and cannot waive process isolation.
- Any new canonical term must be synchronized in `README_UbiLang.md` and `README_UbiLang_ZH.md`; issue A's `README_UbiLangUSER.md` and `CaTDD_UbiLang.md` remain out of scope.
- Existing `review_verdict` values (`PASS`, `REVISE`, `BLOCKED`, `ASK`) and the Review Gate Contract remain the governing verdict model; `process_isolation_gate` is a sub-gate, not a new verdict vocabulary.

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-enforceSysTestingProcessIsolation` | Enforce process-isolation preflight for every `SysTesting`/`UserTesting` design and review gate, with explicit Python high-risk coverage | Analyzed issue + developer decisions |
| Blue Rule | `RULE-01` | Every `SysTesting` and `UserTesting` (as a `SysTesting` scope) must run process-isolation preflight first, across every SUT technology, not only HTTP services. | Developer decision #2 |
| Blue Rule | `RULE-02` | A standalone-process SUT requires the test runner/client and all dependency/workload doubles to execute in independent OS processes outside the SUT process, event loop, scheduler, memory, and failure domain. | Issue + Concurrency/Quality evidence |
| Blue Rule | `RULE-03` | An in-process component/library SUT must still record process topology and use `N/A because <reason>` where no process boundary exists; it cannot claim process/network isolation. | Valid non-standalone edge case |
| Blue Rule | `RULE-04` | In-process clients/doubles remain valid only for explicitly classified `UnitTesting` or deterministic contract tests; they must not be reported as standalone-process `SysTesting` evidence. | TestLevel boundary |
| Blue Rule | `RULE-05` | `mockSysRtm` does not exempt process isolation; a fake/stub/simulator double must still be in a separate process for standalone-process `SysTesting`. `realSysRtm` cannot be claimed with in-process substitutes. | TestScope semantics + workflow |
| Blue Rule | `RULE-06` | Every `SysTesting`/`UserTesting` skeleton must declare `@[ProcessTopology]`: SUT process model, test runner/client process, doubles/peers, shared scheduler/event loop/failure domain, and isolation outcome. | Test-structure change |
| Blue Rule | `RULE-07` | `README_ArchVerifyDesign.md` owns `SysTesting` process topology and double/failure-domain credibility; `README_DetailVerifyDesign.md` records/promotes the TP topology and references the owning architecture row. | Verification-design ownership |
| Blue Rule | `RULE-08` | `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, and `TEST_reviewQualityTestsSkeleton` must evaluate process isolation first, report `process_isolation_gate` (`PASS` / `FAIL` / `BLOCKED` / `N/A`), and block `PASS`/`ready_for_implementation: yes` on any failure or block. | Review-gate requirement |
| Blue Rule | `RULE-09` | `TEST_reviewImplTestCase` must compare implemented client/double process placement with the declared topology and report any drift without silently choosing truth. | End-to-end drift guard |
| Blue Rule | `RULE-10` | Python SUTs require explicit checks for in-process ASGI/WSGI clients, fake HTTP servers, same-event-loop asyncio/trio/anyio tasks, shared interpreter/threads, and monkeypatched network boundaries, plus interpreter/runtime/build/event-loop metadata. | Developer Python emphasis |
| Blue Rule | `RULE-11` | C++/Rust/TypeScript/Go and other languages follow the same process-isolation rule; sanitizers, race detectors, Loom-style exploration, and compile-time safety are supplemental, not waivers. | Language-neutral scope + Python profile |
| Blue Rule | `RULE-12` | Method prompts, templates, UbiLang, review commands, implementation review, and deterministic contract tests must remain synchronized; issue A USER vocabulary and unrelated semantics remain out of scope. | Candidate A + scope discipline |
| Green Example | `EX-01` | A standalone Python HTTP-service SUT at `sysTesting` runs in its own OS process; the test runner/client is an external process and the fake peer is a separate subprocess; `mockSysRtm` uses those separate process doubles; `@[ProcessTopology]` records all placements and `process_isolation_gate: PASS`. | `AC-Typical-01`, `AC-Typical-03` |
| Green Example | `EX-02` | A Python service test uses an in-process ASGI/WSGI test client, a same-loop asyncio fake server, or a monkeypatched network boundary inside the SUT process; review detects the shared interpreter/event loop, sets `process_isolation_gate: FAIL`, `review_verdict: REVISE`, and `ready_for_implementation: no`. | `AC-Typical-02`, `AC-Misuse-01` |
| Green Example | `EX-03` | A non-HTTP standalone daemon/worker/CLI service (Python or another language) at `SysTesting` uses a separate test process and separate mock dependency processes; the preflight applies even though there is no HTTP endpoint. | `AC-Typical-01`, `AC-Edge-02` |
| Green Example | `EX-04` | A Python package's internal synchronization primitive is tested at `UnitTesting` with in-process threads/tasks and an in-process fake; topology is recorded as in-process and `process_isolation_gate: N/A because UnitTesting/in-process composition`, with no standalone-service claim. | `AC-Typical-02`, `AC-Edge-01` |
| Green Example | `EX-05` | A `mockSysRtm` test uses a separate-process fake peer and remains valid for system-scope double testing; a `realSysRtm` test uses a real peer process. Labeling an in-process fake as `realSysRtm` is rejected. | `AC-Typical-03`, `AC-Misuse-01` |
| Green Example | `EX-06` | A C++ or Rust standalone service has a separate client/test-runner process and fake dependency process; TSan/ASan, Loom-style model checking, or Rust's compile-time safety are recorded as supporting evidence but do not waive separate-process SysTesting. | `AC-Typical-02`, `AC-Edge-02` |
| Green Example | `EX-07` | Each P0, P1, and P2 test-design review report prints `process_isolation_gate` alongside `review_verdict` and `ready_for_implementation`; a `FAIL` or `BLOCKED` gate makes the review non-PASS and routes the topology repair. | `AC-Typical-04`, `AC-Typical-05` |
| Green Example | `EX-08` | A skeleton declares a separate fake peer process, but the implemented TC uses an in-process mock; `TEST_reviewImplTestCase` reports the topology drift, cites the declaration/implementation lines, and routes the conflict for a design or test fix. | `AC-Typical-05` |
| Green Counter-Example | `CEX-01` | A Python standalone HTTP service uses an in-process test client and same-event-loop fake server; tests pass but `process_isolation_gate: FAIL` because process/network concurrency is not real. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-02` | A non-HTTP daemon/worker uses the same-process mocker, or guidance is interpreted as HTTP-only; the topology gate must still fail. | `AC-Misuse-01`, `AC-Edge-02` |
| Green Counter-Example | `CEX-03` | A `SysTesting` skeleton omits `@[ProcessTopology]` or a review omits `process_isolation_gate`; `mockSysRtm` is misused as a same-process exemption. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-04` | A test declares `realSysRtm` while the SUT, client, or doubles share a process/event loop/memory/failure domain. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-05` | A P0/P1/P2 review returns `PASS` / `ready_for_implementation: yes` while the process-isolation gate failed or was not run. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-06` | A skeleton declares separate-process doubles but the implemented test silently switches to an in-process mock with no finding. | `AC-Misuse-02` |
| Green Counter-Example | `CEX-07` | The rule is applied to a valid in-process `UnitTesting` concurrent test and incorrectly rejected as if it were standalone `SysTesting`. | `AC-Edge-01` |
| Green Counter-Example | `CEX-08` | Only P1/P2 review gates or only HTTP guidance are updated, leaving P0 `SysTesting` or non-HTTP SUTs unguarded. | `AC-Misuse-02`, `AC-Edge-02` |
| Green Counter-Example | `CEX-09` | Architecture/detail topology evidence is missing or contradictory, a required review input is unavailable, or a deterministic contract check fails. | `AC-Fault-01` |
| Pink Question | `Q-01` | Is the rule limited to standalone HTTP services? | Resolved: all `SysTesting`, with HTTP only one example. |
| Pink Question | `Q-02` | Does `mockSysRtm` permit same-process clients/doubles? | Resolved: no; process isolation is independent of double type. |
| Pink Question | `Q-03` | Do all P0/P1/P2 test-design review gates enforce it? | Resolved: yes when `SysTesting`/`UserTesting` is in scope. |
| Pink Question | `Q-04` | Is Python a separate rule or an explicit high-risk example? | Resolved: language-neutral rule plus an explicit Python anti-pattern profile. |
| Pink Question | `Q-05` | Must implementation review catch topology drift? | Resolved: yes via `TEST_reviewImplTestCase`. |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
  A["Review declared scope and TestLevel"] --> B{"Is SysTesting or UserTesting in scope?"}
  B -->|"No"| C["Continue normal UnitTesting review"]
  B -->|"Yes"| D["Process-isolation preflight first: read @[ProcessTopology] and architecture verification topology"]
  D --> E{"Is SUT a standalone OS process?"}
  E -->|"Yes"| F{"Are test runner/client and all doubles in separate OS processes from SUT?"}
  F -->|"No"| G["process_isolation_gate: FAIL or BLOCKED; review_verdict non-PASS; ready_for_implementation: no"]
  F -->|"Yes"| H["Record PASS and continue evidence review"]
  E -->|"No / in-process composition"| I["Record N/A because reason; do not claim process/network isolation"]
  I --> J["Continue scoped review; flag any standalone-process claim"]
  H --> K{"Python SUT?"}
  K -->|"Yes"| L["Audit ASGI/WSGI/in-process fake/same-loop tasks/shared interpreter and record runtime metadata"]
  K -->|"No"| M["Record language/runtime facts; sanitizers/tools are supplemental only"]
  L --> N["Report process_isolation_gate with review_verdict and ready_for_implementation"]
  M --> N
  G --> N
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | The exact encoded syntax of `@[ProcessTopology]` is not fixed in this analysis story. | Detail design must choose a canonical, parseable format while preserving all required topology facts. |
| 2 | Historical test skeletons do not yet contain `@[ProcessTopology]`. | Bulk migration of existing project tests is deferred; any current `SysTesting` scope being reviewed must record the topology or remain non-PASS. |
| 3 | `process_isolation_gate` is a new sub-gate name and may need canonical UbiLang definitions. | Design must synchronize `README_UbiLang.md` / `README_UbiLang_ZH.md` and contract checks if the term is promoted as canonical. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `TestLevel` | input | enum | yes | `UnitTesting` / `SysTesting` / `UserTesting` | Test skeleton / verification design | Process-isolation preflight | Determines whether the rule applies; `UserTesting` inherits `SysTesting` scope. |
| `TestScope` | input | enum | yes | `mockSysRtm` / `realSysRtm` | Test skeleton / verification design | Process-isolation preflight | Does not waive process isolation; replacement semantics are separate from process residence. |
| `@[ProcessTopology]` | output | metadata/structured declaration | yes for `SysTesting`/`UserTesting` | SUT process model; runner/client process; doubles/peers; shared domain; isolation outcome | Test author / design command | Review gates / `TEST_reviewImplTestCase` | Must be explicit; missing or contradictory topology blocks review. |
| `process_isolation_gate` | output | review sub-gate | yes when `SysTesting`/`UserTesting` is in scope | `PASS` / `FAIL` / `BLOCKED` / `N/A` | P0/P1/P2 test-design review commands | `review_verdict` / implementation review | `FAIL` → non-PASS review; `BLOCKED` → blocked; `PASS` or justified `N/A` required for ready yes. |
| `review_verdict` | output | enum | yes | `PASS` / `REVISE` / `BLOCKED` / `ASK` | Every review command | Lifecycle routing | Existing verdict model remains authoritative; process gate feeds it. |
| `ready_for_implementation` | output | enum | yes for implementation-facing reviews | `yes` / `no` | Review command | SpecFlow / test execution | Must be `no` when process isolation fails or is blocked. |
| Python runtime metadata | input | structured evidence | yes for Python SUTs | Interpreter implementation/version/build; event loop/thread model; relevant runtime config | Test environment | Reviewer | Required to assess Python-specific anti-patterns; no invented thresholds. |
| Contract tests | output | offline shell checks | yes | `scripts/test_review_class_consistency.sh`, `scripts/test_methodPrompts_consistency.sh`, and/or dedicated process-isolation contract test | Maintainer | CI / reviewers | Must deterministically verify cross-layer rule presence and verdict semantics. |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261224.225248-AC-Typical-01: Process-Isolation Preflight Runs First for Every SysTesting Scope

- **FROM**
  - **Example:** `EX-01`, `EX-03`
  - **Rule:** `RULE-01`, `RULE-02`
- **GIVEN**
  - A test design or review declares `@[TestLevel]: SysTesting` or `@[TestLevel]: UserTesting`
  - **AND** the SUT may be a standalone OS process of any technology (HTTP service, daemon, worker, CLI service, broker consumer, embedded process, or other independently launched process)
- **WHEN**
  - The test design/review evaluates the SUT boundary and before it accepts or approves system-level evidence
- **THEN**
  - Process-isolation preflight `MUST` run before evidence approval and identify whether the SUT is a standalone OS process or an in-process composition
  - When the SUT is a standalone OS process, the test runner/client and every dependency/workload double `MUST` execute in independent OS processes from the SUT and `MUST NOT` share the SUT process, event loop, scheduler, memory space, or failure domain
  - The topology `MUST` be recorded in the skeleton and verification design, and the rule `MUST` apply to HTTP and non-HTTP SUTs alike
- **COUNTER**
  - A client, fake server, or dependency double sharing a standalone SUT's process, event loop, scheduler, memory, or failure domain `MUST NOT` pass as `SysTesting` evidence; limiting the rule to HTTP services `MUST NOT` pass

**Open Questions:** None

#### US-261224.225248-AC-Typical-02: Python High-Risk Profile and Language-Neutral Rule

- **FROM**
  - **Example:** `EX-02`, `EX-04`, `EX-06`
  - **Rule:** `RULE-10`, `RULE-11`
- **GIVEN**
  - A Python SUT declaring `SysTesting`/`UserTesting`, or any C++/Rust/TypeScript/Go/other-language SUT with a standalone-process boundary
- **WHEN**
  - Process-isolation guidance is applied in design and review
- **THEN**
  - Python review `MUST` explicitly check for in-process ASGI/WSGI test clients, fake HTTP servers, same-event-loop asyncio/trio/anyio tasks, shared interpreter/threads, and monkeypatched network/dependency boundaries
  - Python review `MUST` record interpreter implementation/version/build, event-loop/thread model, and relevant runtime configuration, and `MUST` treat in-process Python clients/doubles as invalid standalone-process `SysTesting` evidence
  - The same process-isolation rule `MUST` apply to every language; sanitizers, race detectors, Loom-style exploration, and compile-time safety evidence `MAY` support but `MUST NOT` replace separate-process evidence
- **COUNTER**
  - Passing an in-process Python client or fake server as standalone-service `SysTesting` evidence, or waiving process isolation because a language tool/sanitizer/type system exists `MUST NOT` pass

**Open Questions:** None

#### US-261224.225248-AC-Typical-03: Process-Topology Metadata, Verification Design, and Canonical Definitions

- **FROM**
  - **Example:** `EX-01`, `EX-05`, `EX-07`
  - **Rule:** `RULE-05`, `RULE-06`, `RULE-07`
- **GIVEN**
  - The common test skeleton, verification-design templates, method prompts, and UbiLang
- **WHEN**
  - The maintainer updates the authoring and verification-design surfaces
- **THEN**
  - The common skeleton `MUST` include `@[ProcessTopology]` and require it for `SysTesting`/`UserTesting`, capturing SUT process model, test runner/client process, doubles/peers, shared scheduler/event loop/failure domain, and isolation outcome
  - `README_ArchVerifyDesignTemplate.md` `MUST` own the `SysTesting` process-topology/isolation strategy and double/failure-domain credibility; `README_DetailVerifyDesignTemplate.md` `MUST` record or reference the promoted TP topology
  - `mockSysRtm` `MUST NOT` be treated as permission to share the SUT process; `realSysRtm` `MUST NOT` be claimed with in-process substitutes
  - If `ProcessTopology` or `process_isolation_gate` is introduced as a canonical term, `README_UbiLang.md` and `README_UbiLang_ZH.md` `MUST` define it consistently with `review_verdict`
- **COUNTER**
  - Omitting `@[ProcessTopology]`, using `mockSysRtm` as a same-process exemption, claiming `realSysRtm` with in-process fakes, or allowing EN/ZH UbiLang drift `MUST NOT` pass

**Open Questions:** None

#### US-261224.225248-AC-Typical-04: All P0/P1/P2 Test-Design Review Gates Enforce the Preflight First

- **FROM**
  - **Example:** `EX-05`, `EX-07`
  - **Rule:** `RULE-08`
- **GIVEN**
  - `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, or `TEST_reviewQualityTestsSkeleton` reviews a scope containing `SysTesting`/`UserTesting`
- **WHEN**
  - The test-design review gate evaluates the skeleton set
- **THEN**
  - The gate `MUST` evaluate process isolation before accepting or approving system-level evidence and `MUST` report `process_isolation_gate` as `PASS`, `FAIL`, `BLOCKED`, or `N/A`
  - `process_isolation_gate: FAIL` `MUST` produce a non-`PASS` `review_verdict` (`REVISE`, or `BLOCKED` where evidence is unavailable); `process_isolation_gate: BLOCKED` `MUST` produce `BLOCKED`; `ready_for_implementation: yes` `MUST` require `PASS` or a justified `N/A`
  - All three review gates `MUST` apply the same process-isolation meaning, and `N/A` `MAY` apply only when no `SysTesting`/`UserTesting` exists in the declared scope or the SUT is explicitly an in-process composition with a recorded reason
- **COUNTER**
  - Returning `PASS`/`ready_for_implementation: yes` while the process-isolation gate failed, was omitted, or was not applied to all P0/P1/P2 review gates `MUST NOT` pass

**Open Questions:** None

#### US-261224.225248-AC-Typical-05: Implementation Review and Deterministic Contract Tests Prevent Drift

- **FROM**
  - **Example:** `EX-07`, `EX-08`
  - **Rule:** `RULE-09`, `RULE-12`
- **GIVEN**
  - An implemented `SysTesting`/`UserTesting` test case and the repository contract-test suite
- **WHEN**
  - `TEST_reviewImplTestCase` reviews the implemented TC or the maintainer runs the contract checks
- **THEN**
  - `TEST_reviewImplTestCase` `MUST` compare the implemented client/double process placement with the declared `@[ProcessTopology]` and `MUST` report drift, citing the declaration and implementation lines, without silently deciding whether design or implementation is truth
  - Deterministic repository contract tests `MUST` verify the universal method rule, `@[ProcessTopology]`, verification templates, UbiLang definitions, all P0/P1/P2 review-gate rules, implementation-review drift rule, and Python anti-pattern checks
  - Existing review-verdict, method, template, and mirror invariants `MUST` remain GREEN after the changes
- **COUNTER**
  - An implementation silently changing the declared process topology without a review finding, or a change missing the cross-layer contract checks or breaking existing validators, `MUST NOT` pass

**Open Questions:** None

### Edge (ValidFunc)

#### US-261224.225248-AC-Edge-01: In-Process Composition and UnitTesting Remain Valid

- **FROM**
  - **Example:** `EX-04`
  - **Rule:** `RULE-03`, `RULE-04`
- **GIVEN**
  - The SUT is explicitly an in-process component/library composition with no standalone OS-process boundary, or the test is explicitly `@[TestLevel]: UnitTesting` with in-process clients/doubles
- **WHEN**
  - Process-isolation preflight runs for the declared scope
- **THEN**
  - The preflight `MUST` record the in-process topology and use `N/A because <reason>` where no process boundary exists
  - `UnitTesting` `MAY` use in-process ASGI/WSGI clients, same-event-loop tasks, and in-process fakes for deterministic contract tests, provided the evidence is not reported as standalone-service process/network concurrency and is not mislabeled `SysTesting`
- **COUNTER**
  - Rejecting a valid in-process `UnitTesting` contract test as if it were `SysTesting` `MUST NOT` occur; silently passing an in-process `SysTesting` scope without a recorded `N/A because <reason>` `MUST NOT` pass

#### US-261224.225248-AC-Edge-02: Non-HTTP Standalone Processes and Other Languages Are Covered

- **FROM**
  - **Example:** `EX-03`, `EX-06`
  - **Rule:** `RULE-01`, `RULE-02`, `RULE-11`
- **GIVEN**
  - A standalone-process SUT is a daemon, worker, CLI service, broker consumer, embedded process, or C++/Rust/TypeScript/Go/other-language service rather than an HTTP/Python service
- **WHEN**
  - `SysTesting` preflight and review run
- **THEN**
  - The same separate-process rule `MUST` apply; HTTP and Python `MUST NOT` be treated as the only triggers
  - Language-specific sanitizer, race-detector, model-checking, or compile-time safety evidence `MAY` supplement but `MUST NOT` replace the separate-process requirement
- **COUNTER**
  - Treating the rule as HTTP-only or Python-only, or allowing a language tool to waive process isolation, `MUST NOT` pass

### Misuse (InvalidFunc)

#### US-261224.225248-AC-Misuse-01: In-Process Fake Concurrency in Standalone SysTesting Is Rejected

- **FROM**
  - **Example:** `CEX-01` through `CEX-04`
  - **Rule:** `RULE-02`, `RULE-05`, `RULE-10`
- **GIVEN**
  - A standalone-process `SysTesting` test uses an in-process client or fake server, shares the SUT event loop/process/scheduler/failure domain, or labels an in-process fake as `realSysRtm` / system evidence
- **WHEN**
  - The test-design review evaluates the skeleton and topology
- **THEN**
  - The review `MUST` return `process_isolation_gate: FAIL`, a non-`PASS` `review_verdict` (`REVISE` or `BLOCKED` as applicable), and `ready_for_implementation: no`, citing the offending topology and required correction
  - For Python SUTs, the finding `MUST` identify the in-process client/fake/event-loop/shared-interpreter pattern and require process-isolated evidence
- **COUNTER**
  - A green in-process HTTP/Python test reported as standalone `SysTesting` evidence `MUST NOT` pass; valid `UnitTesting` or justified in-process-composition `N/A` cases `MUST NOT` be rejected

#### US-261224.225248-AC-Misuse-02: Missing Topology, Incomplete Gate Coverage, or Implementation Drift Is Rejected

- **FROM**
  - **Example:** `CEX-03`, `CEX-05`, `CEX-06`, `CEX-08`
  - **Rule:** `RULE-06`, `RULE-08`, `RULE-09`
- **GIVEN**
  - A `SysTesting` skeleton omits `@[ProcessTopology]`, a review omits `process_isolation_gate`, only P1/P2 or only HTTP guidance was updated, `mockSysRtm` is used as a same-process waiver, or implementation topology differs from the declared topology
- **WHEN**
  - Review gates or contract checks run
- **THEN**
  - The review `MUST` reject the gap with a non-`PASS` verdict and no `ready_for_implementation: yes`, cite the missing/misrouted topology or gate, and route the repair to the owning design or implementation command
  - `N/A` `MUST` require an explicit reason and `MUST NOT` be used to silently bypass an in-scope standalone-process `SysTesting`
- **COUNTER**
  - An omitted topology, omitted sub-gate, incomplete P0/P1/P2 coverage, HTTP-only scope, or implementation-drift path `MUST NOT` receive `PASS`/`ready_for_implementation: yes`

### Fault (InvalidFunc)

#### US-261224.225248-AC-Fault-01: Missing or Contradictory Topology Evidence Blocks Approval

- **FROM**
  - **Example:** `CEX-09`
  - **Rule:** `RULE-12`
- **GIVEN**
  - Required architecture/detail verification topology evidence is missing or contradictory, a required review input is unavailable, or a deterministic contract check fails
- **WHEN**
  - A reviewer or maintainer attempts to approve or complete the `SysTesting` design
- **THEN**
  - Completion `MUST` stop, report `BLOCKED`/`REVISE` with the missing or conflicting source or failed invariant, preserve the last accepted artifacts, and refuse `ready_for_implementation: yes` or closure until reconciled
- **COUNTER**
  - A clear, consistent topology with passing contract checks `MAY` approve the declared scope

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `RULE-01` | Every `SysTesting` and `UserTesting` scope runs process-isolation preflight first, regardless of SUT technology; HTTP is only one example. | Constraint | Make process-isolation preflight a universal SysTesting precondition in method prompts and review gates. |
| `RULE-02` | For a standalone-process SUT, the test runner/client and every dependency/workload double execute in independent OS processes outside the SUT's process, event loop, scheduler, memory, and failure domain. | Constraint | Encode separate-process topology in skeleton metadata, verification designs, and review findings. |
| `RULE-03` | An in-process component/library SUT records process topology and uses `N/A because <reason>` where no process boundary exists; it cannot claim process/network isolation. | ActionEnabler | Provide a valid non-standalone path without silently omitting the preflight. |
| `RULE-04` | In-process clients/doubles remain valid only for explicitly classified `UnitTesting` or deterministic contract tests and must not be reported as standalone-process `SysTesting` evidence. | Constraint | Preserve fast deterministic unit tests while preventing TestLevel misuse. |
| `RULE-05` | `mockSysRtm` does not waive process isolation; fake/stub/simulator doubles for standalone SysTesting must still be separate processes. `realSysRtm` must not be claimed with in-process substitutes. | Constraint | Separate double type from process residence in TestScope guidance. |
| `RULE-06` | Every `SysTesting`/`UserTesting` skeleton declares `@[ProcessTopology]` with SUT process model, runner/client process, doubles/peers, shared domain, and isolation outcome. | Constraint | Add a canonical skeleton field and require it in review. |
| `RULE-07` | `README_ArchVerifyDesign.md` owns `SysTesting` process topology and double/failure-domain credibility; `README_DetailVerifyDesign.md` records or references the promoted TP topology. | Constraint | Add process-topology ownership to architecture/detail verification templates. |
| `RULE-08` | P0/P1/P2 test-design review gates evaluate process isolation first and report `process_isolation_gate`; `FAIL`/`BLOCKED` prevents `PASS` and `ready_for_implementation: yes`. | Constraint | Add process-isolation sub-gate to `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, and `TEST_reviewQualityTestsSkeleton`. |
| `RULE-09` | `TEST_reviewImplTestCase` compares implemented client/double process placement with the declared topology and reports drift. | Constraint | Add process-residence consistency to implementation review. |
| `RULE-10` | Python SUTs receive explicit anti-pattern checks for in-process ASGI/WSGI clients, fake HTTP servers, same-loop async tasks, shared interpreter/threads, and monkeypatched network boundaries, plus runtime metadata capture. | Constraint | Add Python-specific high-risk guidance to method prompts, Python template, and review gates. |
| `RULE-11` | C++/Rust/other-language SUTs follow the same rule; sanitizers, race detectors, model checkers, and compile-time safety are supplemental, not waivers. | Fact | State the language-neutral rule and limit tool evidence to supporting proof. |
| `RULE-12` | Method prompts, templates, UbiLang, review commands, implementation review, and contract tests remain synchronized; issue A USER vocabulary and unrelated semantics remain out of scope. | Constraint | Keep the cross-layer contract verifiable and bounded. |

**Business Rule Decision:** All rules explicit and confirmed by the developer's Candidate-A and all-SysTesting decisions.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Migrate every historical project skeleton and verification design to `@[ProcessTopology]` | P2 Compatibility / P1 Capability | The main story changes the method, authoring templates, review gates, and contract tests; mass migration of old project files is separate operational work. | Open a migration follow-up after the rule lands; current scopes under review must comply or remain non-PASS. | deferred |
| Add language-specific topology profiles for C++ and Rust | P1 Design / Capability | The generic all-language rule is in the main story; specialized profiles would duplicate the universal process-isolation meaning unless a concrete platform need emerges. | Defer; extend only if project evidence requires language-specific checklists. | deferred |
| Add a reusable process-orchestration harness or container template | P2 Quality / Robust or P1 Capability | Process isolation can be implemented with language test runners, subprocesses, containers, or external launchers; the method should not mandate one tool. | Defer as a separate tooling/example candidate. | deferred |

**Split Decision:** Keep Candidate A as one atomic cross-layer story. Splitting method guidance from review enforcement would create an intermediate state where tests can still receive PASS from the old gates.

---

## Scope

### In scope

- Canonical method guidance: `CaTDD_methodPrompt.md`, `testStructure`, `testPointDiscovery`, `workflow`, `categorySemantics`, `Concurrency`, `Performance`, `Robust`, and the standalone user guide (with EN/ZH parity where mirrored).
- Skeleton/implementation templates: `methodPrompts/CaTDD_designAndImplTemplate.{cxx,ts,py,go}`, including Python-specific anti-pattern and runtime-metadata guidance.
- Verification-design templates: `README_ArchVerifyDesignTemplate.md` and `README_DetailVerifyDesignTemplate.md`.
- Review commands: `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, `TEST_reviewQualityTestsSkeleton`, and `TEST_reviewImplTestCase`.
- Canonical definitions in `README_UbiLang.md` / `README_UbiLang_ZH.md` for any new `ProcessTopology` or `process_isolation_gate` terms.
- Deterministic repository contract tests for the complete cross-layer rule.
- Story/issue lifecycle registration and archive traceability.

### Non-goals

- Modifying issue A's `README_UbiLangUSER.md`, `CaTDD_UbiLang.md`, or installation flow.
- Changing the core category meanings of Concurrency, Performance, or Robust.
- Banning in-process `UnitTesting` or `mockSysRtm` tests; they remain valid when not claimed as standalone-process `SysTesting` evidence.
- Requiring a particular process-isolation tool, language library, container, or OS.
- Bulk-migrating every historical skeleton/verification-design artifact.
- Changing installer scripts, generated adapters, or unrelated template/command behavior.

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` — deterministic offline source-contract verification of method prompts, templates, review gates, and UbiLang definitions. |
| **Required `TestScope` & Environment** | `mockSysRtm` (`testPassOnMock`) sufficient: repository files and temporary copies only, no network/LLM/product runtime. `realSysRtm` is `N/A` because the SUT is the method/template contract. |
| **Required CaTDD Categories** | Mandatory P0 Functional: `Typical`, `Edge`, `Misuse`, `Fault`. P1/P2/P3 not required for this source-contract refinement. |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md`, `methodPrompts/` surfaces listed in Scope, four `CaTDD_designAndImplTemplate.*` files, `README_ArchVerifyDesignTemplate.md`, `README_DetailVerifyDesignTemplate.md`, four review command files, `README_UbiLang.md` / `README_UbiLang_ZH.md` for canonical new terms, `scripts/test_review_class_consistency.sh`, `scripts/test_methodPrompts_consistency.sh`, and/or a dedicated process-isolation contract test. |
| **Not-Done Conditions (`MUST NOT close if`)** | Any of the 10 P0 ACs lacks GREEN evidence; only HTTP or Python scope is enforced; P0/P1/P2 review coverage is incomplete; `@[ProcessTopology]` or `process_isolation_gate` is missing from the contract; Python anti-patterns are unverified; valid in-process `UnitTesting` is banned; existing review/method/mirror tests fail; or issue A/out-of-scope files are modified. |
| **Approved Deferrals** | Historical project-skeleton migration, language-specific C++/Rust profiles, process-orchestration tooling/examples, issue A USER vocabulary/install work, and installer/adapter refresh. |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | Applying the rule too broadly could reject valid in-process `UnitTesting` or in-process component concurrency tests. | High | Make the rule TestLevel-aware: `SysTesting` preflight always runs; `UnitTesting` remains valid; in-process composition uses `N/A because <reason>`. |
| 2 | `mockSysRtm` may be misread as a process-sharing permission. | High | State explicitly in method prompts, templates, and review gates that `mockSysRtm` controls replacement, not process isolation. |
| 3 | Python frameworks and async libraries vary widely; an example list could become stale or incomplete. | Medium | Make the rule principle-based ("same process/event loop/interpreter/failure domain") and list common ASGI/WSGI/asyncio/trio/anyio patterns as examples, not an allowlist. |
| 4 | Cross-layer changes can drift between method prompts, templates, review commands, UbiLang, and tests. | High | Use deterministic contract tests that assert every required surface and common vocabulary; preserve EN/ZH mirror checks. |
| 5 | Existing repo tests may assume the current `cardinality_gate`/`discovery_status` wording and exact section layouts. | High | Extend the existing review/method consistency scripts without breaking their existing assertions; run all affected validators before closure. |
| 6 | Reviewers may lack concrete process-topology evidence and be forced to guess. | High | Require the skeleton/verification design to declare `@[ProcessTopology]`; missing or contradictory evidence yields `BLOCKED`/`REVISE`, never an assumed PASS. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Is the rule HTTP-only or all `SysTesting`? | Scope/ToT review | no | Developer decision | answered: all `SysTesting`, not just HTTP. |
| 2 | Does `mockSysRtm` allow same-process clients/doubles? | TestScope review | no | Developer decision + method contract | answered: no; process isolation is independent of double type. |
| 3 | Which test-design review gates enforce the check? | Review-gate analysis | no | Developer decision | answered: all P0/P1/P2 `TEST_review*TestsSkeleton` gates when `SysTesting`/`UserTesting` is in scope. |
| 4 | Is Python a separate rule or high-risk profile? | Python risk analysis | no | Developer decision | answered: language-neutral rule plus explicit Python high-risk anti-patterns and runtime metadata. |
| 5 | Should implementation review catch topology drift? | End-to-endness review | no | Developer decision | answered: yes, `TEST_reviewImplTestCase` must check implemented vs declared topology. |
| 6 | Is in-process `UnitTesting` still allowed? | Edge-case review | no | Method prompt | answered: yes, explicit `UnitTesting` may use in-process clients/doubles and must not be mislabeled `SysTesting`. |

**Gate:** This story is READY for `SPEC_openUserStory`: all blocking acceptance questions are answered; deferred work is explicit.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-VAGUE` | `Mocker` / `reviewTestDesigns` | Imported issue | Resolved: use CaTDD's existing double/peer vocabulary and name the exact P0/P1/P2 review commands, plus `TEST_reviewImplTestCase` for implementation consistency. |
| 2 | `SMELL-BOUND` | `standalone process` | Imported issue | Resolved: an independent OS process outside the SUT process/event loop/scheduler/memory/failure domain; exact `@[ProcessTopology]` encoding follows the design. |
| 3 | `SMELL-MODAL` | `consider process-isolation rule first` | Developer clarification | Resolved: make it a mandatory first-class preflight gate, not an advisory suggestion; use `MUST`/`MUST NOT` in ACs. |
| 4 | `SMELL-BRANCH` | Missing valid in-process and failure branches | Initial issue | Resolved by `AC-Edge-01`, `AC-Edge-02`, `AC-Misuse-01`, `AC-Misuse-02`, and `AC-Fault-01`. |
| 5 | `SMELL-ACTOR` | Passive `when do reviewTestDesigns` | Imported issue | Resolved: named maintainer/test author/reviewer actors and exact review commands own the gate. |
| 6 | `SMELL-STATE` | Lifecycle/scope state of a SysTesting design | TestLevel/verification design | Resolved: topology is declared at authoring, enforced in P0/P1/P2 review, rechecked in implementation review, and preserved through verification design. |
| 7 | `SMELL-RACE` | Shared scheduler/event loop/failure domain | Python/process discussion | Resolved: shared process, event loop, scheduler, memory, and failure domain are explicit fail conditions for standalone-process SysTesting. |

No unresolved ambiguity warnings remain.

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261224-add-standalone-http-service-process-isolation-concurrency-guidance-Issue.md` |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language | `README_UbiLang.md` |
| Parent story | `N/A — top-level story` |
| Related deferred scope | `README_UbiLangUSER.md` / `CaTDD_UbiLang.md` (issue A, explicitly out of scope) |
| This story ID | `US-catddMaintainer-enforceSysTestingProcessIsolation` / `US-261224.225248` |


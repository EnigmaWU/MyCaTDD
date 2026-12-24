---
status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-12-24
analysis_mode: BRAINSTORM
analysis_depth: detailed
analysis_candidate: A — Full cross-layer repair; all SysTesting
generated_todo_story:
  - .catdd/spec/todoUS/20261224-enforce-systesting-process-isolation-UserStory.md
project_story_ledger: README_UserStories.md
related_story: .catdd/spec/todoUS/20261224-enforce-systesting-process-isolation-UserStory.md
---

# Issue: define process-isolation guidance for standalone HTTP-service concurrency tests, with Python-specific risk

Imported via `SPEC_importIssue` on 2026-12-24.

- Import mode: `inline`
- Execution mode: `manualMode`
- Resolved `metaspec_root`: `.catdd/spec`

## Source

Developer question (verbatim):

> when SUT is standalone HTTP service, does CaTDD explicit mentioned that Client and Mocker MUST in standalone process, to avoid "fake concurrency" ?

Developer import instruction (verbatim):

> [$spec-import-issue](/Users/enigmawu/.agents/skills/spec-import-issue/SKILL.md) yes, import this GAP as issue first, expecifically when SUT in in Python, MUST care this GAP will cause BUG TESTING

Follow-up clarification (verbatim):

> and SysTesting MUST check Tests and Doubles are MUST in standalone processs when do reviewTestDesigns

Repository context reviewed during the preceding discussion:

- CaTDD's Concurrency category is phrased language-agnostically and covers threads, tasks, processes, clients, and callbacks ([Concurrency prompt](../../methodPrompts/CaTDD_methodPrompt4Cat-Concurrency.md)).
- `SysTesting` and `mockSysRtm`/`realSysRtm` define test level and runtime-scope vocabulary, but do not explicitly require separate OS processes for HTTP clients and mockers ([test-structure contract](../../methodPrompts/CaTDD_methodPrompt-testStructure.md)).
- The architecture verification template requires a `Target Runtime Environment Matrix` and a `Peer, Dependency, and Double Credibility` table, including known blind spots ([README_ArchVerifyDesignTemplate.md](../../slashCommands/templates/README_ArchVerifyDesignTemplate.md)).
- CaTDD states that a mock never proves the real system and that `realSysRtm` adds system-runtime evidence ([workflow closure rules](../../methodPrompts/CaTDD_methodPrompt-workflow.md)).
- The microservice discovery profile discusses service lifecycles, pools, concurrent ownership, and workload budgets, but does not state the process-isolation rule requested here ([test-point discovery](../../methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md)).
- The current test-design review gates do not explicitly enforce separate-process execution for `SysTesting`. `TEST_reviewDesignTestsSkeleton` covers P1 design skeletons, and `TEST_reviewQualityTestsSkeleton` covers P2 quality skeletons; both currently check source-backed TestEvidenceChain, test-level/environment metadata, and review verdicts, but not that clients and doubles run as independent OS processes.

## Classification

- Type: `research` (method-contract and verification-guidance gap).
- Area: Concurrency, Performance, Robust, SysTesting, TestScope, dependency-double credibility, and microservice/HTTP-service verification guidance.
- Special emphasis: Python-based HTTP-service SUTs are a high-risk case that `MUST` be explicitly called out.

## Observed Behavior

CaTDD currently has no explicit rule equivalent to:

> When the SUT is a standalone HTTP service, the client and mocker `MUST` run in separate OS processes, so concurrent/load/robustness tests do not become "fake concurrency."

The current method allows in-process doubles under `mockSysRtm` and requires double-credibility/blind-spot analysis, but it does not state when a client or mock server must cross a real process boundary. A test author can therefore place the SUT, HTTP client, and mock dependency in the same process or event loop and still satisfy the current general category language without an explicit warning that this may not exercise real service/process/network concurrency.

This gap is especially important for a **Python SUT**, where an in-process test client, asyncio task group, thread, or local fake server may share the interpreter process, event loop, scheduler, memory, and failure domain with the SUT. Depending on the interpreter/build and test design, that setup can hide:

- differences between Python threads/tasks and independent HTTP client processes;
- GIL or free-threaded-runtime effects and serialized execution;
- event-loop scheduling, blocking, cancellation, and timeout behavior;
- socket/network backpressure, connection pooling, keep-alive, and request concurrency;
- server worker/process boundaries and real dependency-process failure modes;
- realistic resource contention and residue during sustained/soak operation.

A green in-process Python concurrency test can therefore create false confidence or be a **bug-testing gap** when the product claim concerns a standalone HTTP service.

## Expected Behavior

CaTDD should explicitly distinguish between:

1. deterministic in-process synchronization/contract tests that may use an in-process client or fake server, and
2. standalone HTTP-service concurrency, performance, or robustness evidence that requires real process/network boundaries.

At minimum, the refined guidance should address:

- When a test-design review evaluates a `SysTesting` skeleton for a standalone HTTP-service SUT, the review `MUST` check that the test harness/client and all dependency doubles (mock/fake HTTP server, peer simulator, workload driver, or recorded-service substitute) run in independent standalone OS processes from the SUT, unless the design explicitly records a narrow, approved exception.
- A `SysTesting` review `MUST` reject an in-process client/double setup for standalone-service concurrency, performance, or robustness evidence: the review gates `MUST` return a non-`PASS` verdict (`REVISE` or `BLOCKED`, per the missing-evidence decision) and cite the offending test/double/process topology.
- The check `MUST` be wired into `TEST_reviewDesignTestsSkeleton` for P1 Concurrency and `TEST_reviewQualityTestsSkeleton` for P2 Performance and Robust, and into any other `TEST_review*TestsSkeleton` gate whose declared scope includes `SysTesting`.
- The review `MUST` compare the declared `TestLevel`, `TestScope`, process topology, and environment metadata; an in-process `UnitTesting` or `mockSysRtm` contract test `MAY` remain valid only when it is not represented as standalone HTTP-service concurrency/performance/robustness evidence.
- When the SUT is a standalone HTTP service and the test claims service-level concurrency, network concurrency, sustained load, or process-level robustness, HTTP clients and dependency/workload doubles `MUST` run outside the SUT process;
- An in-process client/mocker `MAY` remain valid for a clearly scoped `UnitTesting` or deterministic contract-isolation test, but its evidence `MUST NOT` be reported as proof of standalone-service process/network concurrency;
- The verification design `MUST` state whether client, SUT, and mocker share a process, event loop, scheduler, or failure domain, and record the blind spot and required real-runtime verification when they do;
- Python SUT guidance `MUST` explicitly warn about same-process asyncio/threading test clients, in-process fake HTTP servers, shared event loops, and GIL/interpreter/runtime effects that can make concurrency evidence unrealistically deterministic; `TEST_reviewDesignTestsSkeleton` and `TEST_reviewQualityTestsSkeleton` `MUST` explicitly check for these Python anti-patterns;
- The rule `MUST` identify the appropriate `TestLevel` and `TestScope` for the claimed evidence, including the role of `realSysRtm` for standalone-service verification.

This import records the requested gap and expected direction only. The final wording, placement, and taxonomy of any new terms or checks belong to `SPEC_analyzeIssue`.

## Import Boundary

This import does not:

- analyze the gap or create a user story, acceptance criteria, or test cases;
- modify `methodPrompts/`, `slashCommands/`, templates, or existing project artifacts;
- decide whether the future rule is a general HTTP-service rule, a Python-specific profile, or both;
- commit the pending issue.

## Open Clarification

- Should the process-isolation rule apply to every standalone HTTP-service `SysTesting` case, or only when the test claims concurrency/performance/robustness?
- Should all `TEST_review*TestsSkeleton` gates enforce the process-isolation check whenever `SysTesting` is in scope, or only the P1 Concurrency and P2 Performance/Robust reviews?
- Is `Mocker` intended to mean any peer/dependency double (fake server, stub, simulator, recorded service), or a specific CaTDD term that should be defined first?
- Should in-process `ASGI`/WSGI test clients be allowed for deterministic `UnitTesting`/contract tests while being explicitly prohibited as evidence for standalone-service concurrency?
- Should Python receive a dedicated language-profile section, or should the rule be language-neutral with Python as a mandatory example and risk warning?
- Which `TestScope`/`realSysRtm` rule should determine when separate processes and real network evidence are required?

## Related Surfaces

- `methodPrompts/CaTDD_methodPrompt4Cat-Concurrency.md`
- `methodPrompts/CaTDD_methodPrompt4Cat-Performance.md`
- `methodPrompts/CaTDD_methodPrompt4Cat-Robust.md`
- `methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md`
- `methodPrompts/CaTDD_methodPrompt-testStructure.md`
- `methodPrompts/CaTDD_methodPrompt-workflow.md`
- `slashCommands/templates/README_ArchVerifyDesignTemplate.md`
- `slashCommands/templates/README_DetailVerifyDesignTemplate.md`
- `slashCommands/templates/README_UsageDesignMicroServiceTemplate.md`
- `slashCommands/commands/P1-DesignTestsFlow/TEST_reviewDesignTestsSkeleton.md`
- `slashCommands/commands/P2-QualityTestsFlow/TEST_reviewQualityTestsSkeleton.md`
- `slashCommands/commands/P0-FuncTestsFlow/TEST_reviewFuncTestsSkeleton.md`

## Next Recommended Command

`/SPEC_commitPreStoryWorks` (optional pre-story checkpoint) or `/SPEC_openUserStory` with `.catdd/spec/todoUS/20261224-enforce-systesting-process-isolation-UserStory.md`

## Resolved Analysis Decision

1. **Candidate A confirmed:** Implement the full cross-layer process-isolation repair rather than a review-only or HTTP-only slice.
2. **Universal scope:** Every `SysTesting` and `UserTesting` (as a `SysTesting` scope) must run process-isolation preflight first, across all SUT technologies; HTTP is one example, not the boundary.
3. **Standalone-process rule:** When the SUT is a standalone OS process, the test runner/client and all dependency/workload doubles must execute in independent OS processes outside the SUT's process, event loop, scheduler, memory, and failure domain.
4. **In-process boundary:** Explicit `UnitTesting` with in-process clients/doubles remains valid; an in-process composition `SysTesting` must record `@[ProcessTopology]` and `N/A because <reason>` where no process boundary exists.
5. **Review enforcement:** `TEST_reviewFuncTestsSkeleton`, `TEST_reviewDesignTestsSkeleton`, and `TEST_reviewQualityTestsSkeleton` must evaluate process isolation first and report `process_isolation_gate`; `FAIL`/`BLOCKED` prevents PASS and `ready_for_implementation: yes`. `TEST_reviewImplTestCase` must detect implementation topology drift.
6. **Python high-risk profile:** Language-neutral rule plus explicit Python checks for in-process ASGI/WSGI clients, fake HTTP servers, same-event-loop asyncio/trio/anyio tasks, shared interpreter/threads, monkeypatched network boundaries, and interpreter/runtime/build metadata.
7. **Cross-layer ownership:** Method prompts, all four skeleton templates, architecture/detail verification templates, UbiLang, review commands, and deterministic contract tests must move together. Issue A's `README_UbiLangUSER.md` / `CaTDD_UbiLang.md` work remains out of scope.

Registered story identity: `US-catddMaintainer-enforceSysTestingProcessIsolation` (`US-261224.225248`, `CreatedAt: 2026-12-24T22:52:48+08:00`) in `README_UserStories.md`.

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer / CodeAgent | Asked whether CaTDD explicitly requires Client and Mocker to run in standalone processes for a standalone HTTP-service SUT to avoid `fake concurrency`. | CodeAgent checked the method, templates, and review commands and found no explicit rule. | Identified a method-contract and verification-guidance gap. |
| 2 | Developer / `SPEC_importIssue` | Requested importing the gap as an issue, specifically emphasizing that Python SUTs must care because this will cause bug testing. | Imported into `pendingNews` with Python high-risk context. | Established Python as mandatory risk emphasis, not a limitation of the rule. |
| 3 | Developer | Added that `SysTesting` must check that tests and doubles are in standalone processes when test designs are reviewed. | CodeAgent amended the issue to require all test-design review gates to check it. | Expanded the expected behavior into P0/P1/P2 review enforcement. |
| 4 | CodeAgent / Developer | Presented Candidate A-D and asked whether the rule applies only to HTTP/concurrency/performance/robust or all `SysTesting`. | Developer answered: `1) yes A; 2) all SysTesting MUST consider process-isolation rule first, not just HTTP-service`. | Selected full cross-layer repair and universal `SysTesting` scope; HTTP remains one example and Python remains an explicit high-risk profile. |
| 5 | CodeAgent | Completed ReACT/ToT analysis, defined `@[ProcessTopology]` and `process_isolation_gate`, created 10 P0 ACs, registered `US-catddMaintainer-enforceSysTestingProcessIsolation` / `US-261224.225248`, and archived the issue. | Story readiness passed with no blocking questions. | Ready for optional pre-story commit, then `SPEC_openUserStory`. |

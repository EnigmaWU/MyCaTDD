# CaTDD Standalone User Guide

Comment-alive Test-Driven Development for developers and CodeAgents using `methodPrompts/` without the rest of this repository.

CaTDD was invented by EnigmaWU. IOC is the PlayKata module and proving ground that helped CaTDD evolve from an idea into a reusable methodology.

## Who

Use this guide if you are one of these readers:

- A developer who copied only `methodPrompts/` into a target project.
- A CodeAgent that receives `methodPrompts/` as its method source of truth.
- A maintainer who wants to apply CaTDD manually before using `slashCommands` or installers.
- A team member learning how to turn comments into living verification design.

## What

CaTDD means Comment-alive Test-Driven Development.

The core idea is:

```text
Comments is Verification Design.
LLM Generates Code.
Iterate Forward Together.
```

In CaTDD, structured comments are not passive documentation. They are the verification design that humans and LLMs use to create, review, implement, and evolve tests.

The minimum design chain is:

```text
US: User Story -> why the behavior matters
CaTDD-AC: evidence-backed acceptance criterion -> FROM / GIVEN / WHEN / THEN / COUNTER
TC: Test Case -> how to verify it concretely
```

## When

Use standalone `methodPrompts/` when:

- You want to start CaTDD in a project without installing code-agent adapters.
- You need a stable method reference for manual design work.
- You want to give a CodeAgent enough method context to design US/AC/TC skeletons.
- You are writing new tests, converting existing tests, or reviewing test design quality.

Do not treat this guide as a replacement for project-specific product intent. If business behavior, acceptance criteria, or risk priority is unclear, ask the developer or product owner.

## Where

Place `methodPrompts/` at the root of the target project, or keep this directory somewhere the developer and CodeAgent can read.

Expected standalone layout:

```text
methodPrompts/
  README.md
  README_ZH.md
  README_UserGuide.md
  README_UserGuide_ZH.md
  CaTDD_methodPrompt.md
  CaTDD_methodPrompt-categorySemantics.md
  CaTDD_methodPrompt-testPointDiscovery.md
  CaTDD_methodPrompt-workflow.md
  CaTDD_methodPrompt-testStructure.md
  CaTDD_methodPrompt-fileNaming.md
  CaTDD_methodPrompt-agentWorkflow.md
  CaTDD_methodPrompt-troubleshooting.md
  CaTDD_methodPrompt-examples.md
  CaTDD_methodPrompt4Cat-Typical.md
  CaTDD_methodPrompt4Cat-Edge.md
  CaTDD_methodPrompt4Cat-Misuse.md
  CaTDD_methodPrompt4Cat-Fault.md
  CaTDD_methodPrompt4Cat-State.md
  CaTDD_methodPrompt4Cat-Capability.md
  CaTDD_methodPrompt4Cat-Interaction.md
  CaTDD_methodPrompt4Cat-Concurrency.md
  CaTDD_methodPrompt4Cat-Performance.md
  CaTDD_methodPrompt4Cat-Robust.md
  CaTDD_methodPrompt4Cat-Compatibility.md
  CaTDD_methodPrompt4Cat-Configuration.md
  CaTDD_methodPrompt4Cat-Diagnosis.md
  CaTDD_methodPrompt4Cat-Security.md
  CaTDD_methodPrompt4Cat-DemoExample.md
  CaTDD_designAndImplTemplate.cxx
  CaTDD_designAndImplTemplate.ts
  CaTDD_designAndImplTemplate.py
  CaTDD_designAndImplTemplate.go
```

## Why

Standalone `methodPrompts/` should be useful by itself.

A developer who only receives this directory should still be able to:

- Understand CaTDD's method intent.
- Pick the right category prompt.
- Draft US/AC/TP/TC verification design.
- Ask an LLM to generate tests from comments.
- Keep comments alive as tests and production code evolve.

This file exists so users do not need the repo-level guide, slide deck, installers, `slashCommands`, or `agentSkills` package to begin using the method.

## How

Follow this workflow when starting a CaTDD test file.

1. Read `README.md` to choose the relevant method prompt.
2. Read `CaTDD_methodPrompt.md` as the main method entry.
3. Read the needed `CaTDD_methodPrompt-*.md` subtopic for detailed guidance.
4. Copy `CaTDD_designAndImplTemplate.cxx`, `CaTDD_designAndImplTemplate.ts`, `CaTDD_designAndImplTemplate.py`, or `CaTDD_designAndImplTemplate.go`, or adapt its section structure to your language.
5. Declare SUT, in-scope classes, domain profile(s), test level, and execution environment. Inventory source obligations before treating existing tests as coverage. Capture Stage-0 examples and questions through Example Mapping.
6. Use [CaTDD_methodPrompt-testPointDiscovery](CaTDD_methodPrompt-testPointDiscovery.md) for the applicable P0/P1/P2/P3 sweeps. Record authoritative TPs, their owning ACs, covering TCs or draft gaps, and source evidence in the verification-design document's `discovery_ledger` (`README_DetailVerifyDesign.md` in SpecFlow). Test comments reference this ledger rather than duplicate its definitions.
7. Classify drafts by verification lens, not rule type, domain, or priority. Use the priority order below for execution, adjusted by risk.
8. Resolve the registered Story ID/StoryIdAlias/CreatedAt pair under [Project-Wide Traceability IDs](CaTDD_methodPrompt-testStructure.md#project-wide-traceability-ids). Write each CaTDD-AC with `FROM / GIVEN / WHEN / THEN / COUNTER`; `FROM` must resolve at least one Example or Rule, otherwise ask `AskWhy` and save the human answer. Write TC comments with alias-qualified AC/TP/TC references, complete TP lists, and trace rows before implementing code; US/CaTDD-AC and TP definitions stay in their authoritative documents.
9. Independently review source -> ledger -> US/AC/TP/TC and back. In a complete design, require each US to have at least one AC, each AC to have at least one TP, each TP to map to exactly one TC, and each TC to cover one or more TPs. Unassigned draft TPs block completion. Require both cardinality and the Discovery Gate to pass with `ready_for_implementation: yes` for the declared scope; then write one failing test for the next TC.
10. Implement only enough production code to pass that TC.
11. Update TC status markers and keep the comments synchronized with behavior.
12. Repeat one TC at a time.

### Domain and verification scope

CaTDD primarily serves **Embedded Linux**, secondarily **Microservices**, and thirdly **LLM Agents**. This is usage emphasis, not a historical lineage or a mandatory technology stack. Select relevant profiles; do not assume every embedded component contains kernel code or every agent supports multiple providers.

- For embedded work, distinguish user-space/kernel/device boundaries and host, simulator, target-board, or HIL evidence. A host fixture or sanitizer run does not establish hardware behavior or target timing.
- Record `verification_method` (automated, manual, or hybrid), execution environment, expected observation, and evidence capture. Exact policies/fields and documented manual observations are valid oracles; only numeric budgets require numeric thresholds.
- Keep routing separate from disposition. An unresolved in-scope handoff stays GAP/QUESTION with a destination and owner; REFERRED is for accepted out-of-scope handoffs, not covered behavior. Scope changes require explicit approval.

## Product Requirements

The living Product Requirements root is the method-level macro `youWantR`
surface. It retains stable `PRD-FEAT-*` total Features and owned `PRD-EXP-*`
Expectations, fit
criteria, waves, open issues, and non-binding solution hints. Commands evolve
the PRD through `decompose`, `next_wave`, and `reconcile_delta`; they do not
create stories. A selected PRD feature is handed to `SPEC_analyzeFeature`.

The analysis contract uses five closed-form elicitation modules, a six-axis
Hidden Assumption Sweep, the ten-test Quality Gateway, stable `PRD-DEC-*`
checkpoints, a Functionality and Invariant Index, atomic source-obligation conservation,
and separate Product Obligation versus Candidate Interface records. `DontCare`
delegates to an explicit project-context default; `DontKnow` remains a blocking
Pink Question until its decision owner resolves it.

## Usage Example

Run these commands from a target project that contains `methodPrompts/`:

```bash
mkdir -p Test
# C++ target
cp methodPrompts/CaTDD_designAndImplTemplate.cxx Test/test_your_feature_funcValidTypical.cxx
# TypeScript target
cp methodPrompts/CaTDD_designAndImplTemplate.ts Test/test_your_feature_funcValidTypical.ts
# Python target
cp methodPrompts/CaTDD_designAndImplTemplate.py Test/test_your_feature_funcValidTypical.py
# Go target
cp methodPrompts/CaTDD_designAndImplTemplate.go Test/test_your_feature_funcValidTypical_test.go
```

Use `test_{feature}_{category}.<ext>` for category-specific files, such as `test_your_feature_funcValidTypical.cxx`, `test_your_feature_funcValidTypical.ts`, or `test_your_feature_funcInvalidMisuse.py`. Choose `{feature}` from the module interface's usage scenarios and use the CaTDD category filename tokens from `CaTDD_methodPrompt.md`.

For each `{feature}`, create or preserve all CaTDD category files. If a category has no applicable test points, mark that file with `@[NoTestPoints]: <reason>` instead of silently omitting it.

Keep each test point in the category that matches its verification lens. P0 proves the external contract, P1 proves the internal design model, P2 proves the operating envelope, and P3 proves the learning surface. Risk may move a category earlier in execution order, but it does not rename the category. If a category lacks a source-of-truth artifact, ask for the missing design or mark `@[NoTestPoints]: <reason>`.

Then ask your CodeAgent or use the method prompts manually:

```text
Read methodPrompts/README_UserGuide.md and methodPrompts/CaTDD_methodPrompt.md.
Before drafting, apply methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md.
Declare the SUT, class scope, applicable domain profiles, and test environment.
Build the source inventory and use Example Mapping plus the applicable sweeps.
Use OOPSI/business-rule aids only for suitable functional sources; never infer
limits, recovery policies, or technologies from domain examples.
Use methodPrompts/CaTDD_methodPrompt4Cat-Typical.md to fill the Typical skeleton in Test/test_your_feature_funcValidTypical.cxx or Test/test_your_feature_funcValidTypical.ts.
Preserve US/AC/TC traceability and leave unclear product intent as questions.
Keep the authoritative inventory and discovery_ledger in verification design.
Use registered StoryIdAlias prefixes for new AC/TP/TC IDs and explicit links.
Test comments define TCs and reference TPs; they are not another TP authority.
Record verification_method, execution environment, observable oracle, and
evidence capture for each candidate; keep handoff routing separate from status.
Review sources independently of existing tests; report discovery_status,
ready_for_implementation, exclusions, referrals, and residual risks separately.
```

Expected result:

- `Test/test_your_feature_funcValidTypical.cxx` or `Test/test_your_feature_funcValidTypical.ts` has an OVERVIEW section.
- It has a UNIT TESTING DESIGN section with US/AC/TC comments.
- It has a UNIT TESTING IMPLEMENTATION section ready for Red-Green TDD.
- It has TODO/TRACKING status markers for the selected TCs.
- It links source rules and discovery dimensions to ledger rows with DESIGNED, QUESTION, EXCLUDED, REFERRED, or GAP evidence. Accounted-for points are not automatically covered.
- Unresolved in-scope source/oracle questions and uncovered obligations prevent readiness. Missing-source `@[NoTestPoints]` is BLOCKED, not proof of inapplicability.

For a self-contained exercise that exposes missing scenarios despite valid US/AC/TC links, use the [exporter review example](CaTDD_methodPrompt-testPointDiscovery.md#usage-example). The method aims to reduce omissions; it does not guarantee that no deployment bugs remain. Feed escaped bugs back into discovery questions, not just additional TC counts.

## Priority Framework

Use this default priority order unless project risk says otherwise.

| Priority | Class | Categories | Purpose |
| --- | --- | --- | --- |
| P0 | P0 Functional | Typical -> Edge -> Misuse -> Fault | Prove valid behavior works and invalid behavior fails well. |
| P1 | P1 Design | State -> Capability -> Interaction -> Concurrency | Prove lifecycle, capacity, collaborator interaction, and thread-safety design behavior. |
| P2 | P2 Quality | Performance -> Robust -> Compatibility -> Configuration -> Diagnosis -> Security | Prove quality attributes, environment variation, diagnostic evidence, and protection properties. |
| P3 | P3 Addons | Demo/Example | Prove documentation-oriented examples and onboarding flows. |

## Method Prompt Map

| Need | Use |
| --- | --- |
| Start from the main method entry | `CaTDD_methodPrompt.md` |
| Classify test points and keep category identity stable | `CaTDD_methodPrompt-categorySemantics.md` |
| Discover source-backed test points with multi-class sweeps, domain archetypes, and quadrant checks | `CaTDD_methodPrompt-testPointDiscovery.md` |
| Follow Stage-0, Stage-1, RED/GREEN, and quality gates | `CaTDD_methodPrompt-workflow.md` |
| Build US/AC/TC comments, coverage matrices, and tracking blocks | `CaTDD_methodPrompt-testStructure.md` |
| Apply canonical `test_{feature}_{category}.<ext>` naming | `CaTDD_methodPrompt-fileNaming.md` |
| Guide CodeAgent execution checkpoints | `CaTDD_methodPrompt-agentWorkflow.md` |
| Recover from design, test, or category blockers | `CaTDD_methodPrompt-troubleshooting.md` |
| Review concrete category placement examples | `CaTDD_methodPrompt-examples.md` |
| Design core happy-path behavior | `CaTDD_methodPrompt4Cat-Typical.md` |
| Design valid edge cases, limits, and boundary values | `CaTDD_methodPrompt4Cat-Edge.md` |
| Design invalid caller behavior or wrong API usage | `CaTDD_methodPrompt4Cat-Misuse.md` |
| Design dependency, resource, or environment failure handling | `CaTDD_methodPrompt4Cat-Fault.md` |
| Design lifecycle and finite-state-machine verification | `CaTDD_methodPrompt4Cat-State.md` |
| Design capacity and maximum ability verification | `CaTDD_methodPrompt4Cat-Capability.md` |
| Design collaborator sequence, orchestration, or handoff verification | `CaTDD_methodPrompt4Cat-Interaction.md` |
| Design thread-safety or race-condition verification | `CaTDD_methodPrompt4Cat-Concurrency.md` |
| Design latency, throughput, or resource-use checks | `CaTDD_methodPrompt4Cat-Performance.md` |
| Design stress, repetition, soak, or stability checks | `CaTDD_methodPrompt4Cat-Robust.md` |
| Design cross-platform, version, or integration checks | `CaTDD_methodPrompt4Cat-Compatibility.md` |
| Design feature-flag, configuration, or environment variation | `CaTDD_methodPrompt4Cat-Configuration.md` |
| Design observability, diagnostic evidence, or failure explainability | `CaTDD_methodPrompt4Cat-Diagnosis.md` |
| Design protection-property checks under a threat model or policy | `CaTDD_methodPrompt4Cat-Security.md` |
| Design documentation-oriented demos and examples | `CaTDD_methodPrompt4Cat-DemoExample.md` |
| Start a C++ test file from a complete skeleton | `CaTDD_designAndImplTemplate.cxx` |
| Start a TypeScript test file from a complete skeleton | `CaTDD_designAndImplTemplate.ts` |
| Start a Python test file from a complete skeleton | `CaTDD_designAndImplTemplate.py` |
| Start a Go test file from a complete skeleton | `CaTDD_designAndImplTemplate.go` |

## Comment Skeleton

Every category skeleton should preserve this minimum shape:

```text
//=================================================================================================
// [Class] / [Category] Design Skeleton
//=================================================================================================
// @[SUT]: [Declared SUT matching file overview]
// @[TestLevel]: UnitTesting (or SysTesting / UserTesting)
// @[Class]: P0 Functional / ValidFunc
// @[Category]: Typical
// @[Intent]: What this category proves for this component
// @[UseWhen]: When this category applies
// @[AvoidWhen]: When to move the scenario to another category
// @[US]: User Story IDs covered by this category
// @[AC]: CaTDD-AC IDs covered by this category
// @[TC]: Test Cases, status, and expected TDD next action
//=================================================================================================
```

## Status Markers

Use explicit status markers so humans and CodeAgents can continue work safely. The glyph is the canonical rendering; the word form is the accepted alias for text-only surfaces such as CI logs and plain-text reports.

| Marker | Alias | Meaning | Next action |
| --- | --- | --- | --- |
| ⚪ | TODO/PLANNED | Designed but not implemented | Write the failing test. |
| 🔴 | RED/FAILING | Test exists, runs cleanly, and fails on the expected domain assertion | Implement production code. |
| 🟢 | GREEN/PASSED | Test passes | Refactor or pick the next TC. |
| ⚠️ BROKEN_TEST | BROKEN_TEST | Test fails for the wrong reason: syntax error, missing import, or fixture crash | Repair the test harness before generating production code. |
| ⚠️ ISSUES | ISSUES | Known problem needs attention | Diagnose and fix before declaring done. |
| 🚫 BLOCKED | BLOCKED | Cannot proceed: missing dependency, unresolved source, or unclear product intent | Ask or unblock before continuing. |

Marker rules:

- `RED/IMPLEMENTED` is a superseded alias. A test that exists but has not executed is not RED; use `🔴 RED/FAILING` only with Semantic Falsification Gate evidence.
- `✅` is not a status of its own. It may appear only as a confirmation suffix for `🟢 GREEN/PASSED`.
- Category legend icons must not reuse status glyphs. A `⚠️` or `🚫` in a category list contradicts this table.
- Discovery gate results (`PASS | GAPS | BLOCKED`) are not the ledger dispositions (`DESIGNED | QUESTION | EXCLUDED | REFERRED | GAP`); neither replaces a TC marker.
- Markers are not coverage. Coverage counts `DESIGNED` ledger rows only; `QUESTION`, `EXCLUDED`, `REFERRED`, and `GAP` are reported separately as the reasons an obligation is not covered.
- `CLOSED` is the closure predicate for one test case: designed, US/AC-linked, and passing at `@[TestScope]: mockSysRtm` at its declared `@[TestLevel]`, with the Anti-Test-Theater Rule satisfied. Its evidence token is `testPassOnMock`, and a `mockSysRtm` result is never reported as system-verified. Canonical definitions live in [README_UbiLang](../README_UbiLang.md).

## Quality Checklist

Before calling a CaTDD design complete, verify:

- Every in-scope source behavior, model rule, quality predicate, guide outcome, and applicable discovery dimension has ledger evidence, not just a populated category file.
- An independent source-first Discovery Gate passes; questions, scope exclusions, sampling limits, and higher-level/P1/P2 referrals remain explicit.
- Each TC links back to at least one AC and US.
- Category names match the method prompt map.
- Applicable P0/P1/P2/P3 sweeps are reconciled for the declared scope; execution priority does not exempt in-scope design or quality obligations.
- Each implemented test follows SETUP -> BEHAVIOR -> VERIFY -> CLEANUP.
- Each test focuses on one behavior and uses a small number of key assertions.
- Comments and code agree after implementation.
- Open questions are explicit instead of silently guessed.

## Next Step

For manual work, continue with `CaTDD_methodPrompt.md` and the category-specific prompt that matches your next test design need.

For automated or semi-automated workflows, add the repository's `slashCommands/` layer later. It is useful, but not required for standalone `methodPrompts/` adoption.
